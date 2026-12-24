# The category pages of the reference manual are generated as bare lists of links.
# This adds, after each link, the first sentence of the target page, so that the
# list tells a reader (and a search engine) what each object is for.
module ConvertigoDoc
  LIST_ITEM = /^(\* \[[^\]]+\]\()([^):]+\/)(\))\s*$/

  # First sentence of an object page: the leading "#####" heading.
  def self.first_sentence(page)
    page.content.to_s[/^\#{5} +(.+)$/, 1].to_s.gsub(/<[^>]+>/, " ").gsub(/\s+/, " ").strip
  end

  class CategoryDescriptions < Jekyll::Generator
    def generate(site)
      by_url = site.pages.to_h { |page| [page.url, page] }
      site.pages.each do |page|
        next unless page.url.start_with?("/reference-manual/") && page.data["ObjClass"].nil?
        next unless page.content.to_s.match?(LIST_ITEM)
        page.content = page.content.gsub(LIST_ITEM) do |line|
          target = by_url[page.url + Regexp.last_match(2)]
          sentence = target ? ConvertigoDoc.first_sentence(target) : ""
          sentence.empty? ? line : "#{line.rstrip}: #{sentence}"
        end
      end
    end
  end
end
