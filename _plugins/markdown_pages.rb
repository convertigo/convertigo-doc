# Publishes a clean Markdown copy of each documentation page next to its HTML:
#   /operating-guide/appendixes/  ->  /operating-guide/appendixes/index.md
# and one index of all the objects of the reference manual:
#   /reference-manual/objects.md
require "set"
require "uri"

module ConvertigoDoc
  module MarkdownPages
    PUBLIC_BASE = %r{\Ahttps?://(?:www|doc)\.convertigo\.com/documentation/latest(?=/)}
    CODE = /(^ *```.*?^ *```[^\n]*$|`[^`\n]+`)/m

    def self.published?(page)
      page.path.end_with?(".md") && page.url.end_with?("/") && page.data["search"] != "exclude"
    end

    # Text of the page once Liquid has been applied, before the conversion to HTML.
    def self.source(site, page, content)
      content = content.gsub(/\{%-?\s*highlight\s+(\w+)[^%]*%\}[ \t]*\n?/, "\n```\\1\n").gsub(/\s*\{%-?\s*endhighlight[^%]*%\}/, "\n```\n")
      return content unless content.match?(/\{[{%]/)
      payload = site.site_payload
      payload["page"] = page.to_liquid
      site.liquid_renderer.file("#{page.path}.markdown").parse(content)
          .render!(payload, :registers => { :site => site, :page => payload["page"] })
    end

    def self.absolute(site, page, link, urls)
      link = link.strip.sub(PUBLIC_BASE, site.config["url"])
      return link if link.empty? || link.match?(/\A(?:#|mailto:|data:|javascript:)/)
      target = URI.join(site.config["url"] + page.url, link).to_s
      path, anchor = target.split("#", 2)
      path += "/" if urls.include?(path.delete_prefix(site.config["url"]) + "/")
      path += "index.md" if urls.include?(path.delete_prefix(site.config["url"]))
      anchor ? "#{path}##{anchor}" : path
    rescue URI::Error
      link
    end

    def self.clean(text)
      text.gsub(%r{<figure class="highlight">.*?</figure>}m) { |code| "<pre><code>#{code.gsub(/<[^>]+>/, "").strip}</code></pre>" }
          .gsub(%r{<figure>.*?</figure>}m) do |figure|
        caption = figure[%r{<figcaption>(.*?)</figcaption>}m, 1].to_s.strip
        image = "![#{figure[/alt="([^"]*)"/, 1]}](#{figure[/<img[^>]*src="([^"]*)"/, 1]})"
        caption.empty? ? image : "#{image} *#{caption}*"
      end
          .gsub(%r{<i\s+class="[^"]*">\s*</i>\s*}, "")
          .gsub(%r{<div[^>]*role="alert">\s*<b>(\w+): ?</b>\s*}, "\n**\\1:** ")
          .gsub(%r{</?div[^>]*>}, "")
    end

    def self.convert(site, page, content, urls)
      body = source(site, page, content).split(CODE).each_with_index.map do |part, i|
        next part if i.odd?
        clean(part)
          .gsub(/(\]\()([^()\s]+(?:\([^()\s]*\)[^()\s]*)*)/) { Regexp.last_match(1) + absolute(site, page, Regexp.last_match(2), urls) }
          .gsub(/((?:href|src)=)(["'])(.*?)\2/) { "#{Regexp.last_match(1)}\"#{absolute(site, page, Regexp.last_match(3), urls)}\"" }
      end.join
      "# #{page.data["title"]}\n\nSource: #{site.config["url"]}#{page.url}\n\n#{body.gsub(/\n{3,}/, "\n\n").strip}\n"
    end

    def self.objects_index(site, pages, sentences)
      root = "/reference-manual/convertigo-objects/"
      titles = pages.to_h { |page| [page.url, page.data["title"]] }
      groups = pages.select { |page| page.data["ObjClass"] }.group_by { |page| page.url.sub(%r{[^/]+/\z}, "") }
      out = +"# Index of the Convertigo objects\n\nOne line per object of the reference manual, by category.\n"
      groups.sort_by { |parent, _| [parent.include?("/legacy/") ? 1 : 0, parent] }.each do |parent, objects|
        steps = parent.delete_prefix(root).split("/")
        names = steps.each_index.map { |i| titles["#{root}#{steps[0..i].join("/")}/"] || steps[i] }
        out << "\n## #{names.empty? ? "Objects" : names.join(" / ")}\n\n"
        objects.sort_by { |page| page.data["title"].to_s.downcase }.each do |page|
          sentence = sentences[page.url]
          out << "- [#{page.data["title"]}](#{site.config["url"]}#{page.url}index.md)#{": #{sentence}" unless sentence.empty?}\n"
        end
      end
      out
    end
  end
end

# The content is kept before the rendering, which replaces it with HTML.
Jekyll::Hooks.register :site, :pre_render do |site|
  pages = site.pages.select { |page| ConvertigoDoc::MarkdownPages.published?(page) }
  site.config["markdown_sources"] = pages.to_h { |page| [page, page.content.dup] }
end

Jekyll::Hooks.register :site, :post_write do |site|
  sources = site.config["markdown_sources"]
  urls = sources.keys.map(&:url).to_set
  sentences = sources.to_h do |page, content|
    [page.url, content[/^\#{5} +(.+)$/, 1].to_s.gsub(/<[^>]+>/, " ").gsub(/\s+/, " ").strip]
  end
  sources.each do |page, content|
    target = site.in_dest_dir(page.url, "index.md")
    File.write(target, ConvertigoDoc::MarkdownPages.convert(site, page, content, urls))
  end
  File.write(site.in_dest_dir("reference-manual", "objects.md"),
             ConvertigoDoc::MarkdownPages.objects_index(site, sources.keys, sentences))
end
