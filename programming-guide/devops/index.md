---
title: DevOps
keywords: pages, authoring, exclusion, frontmatter
last_updated: 26/12/2026
summary: "Share Convertigo projects in Git, build archives with Gradle, and deploy back ends and NGX applications from CI."
sidebar: c8o_sidebar
permalink: /programming-guide/devops/
---
Convertigo Platform enables collaborative development and DevOps operations using Continuous Integration techniques. DevOps is usually a set of tasks that can be described this way :
 
__Coding__ : code development and review, source code management tools, code merging.
 
Convertigo enables coding using Low Code technologies. You can have more information on collaborative development & source control / code merging [here](#collaborative-development).
 
__Building__ : continuous integration tools, build status.
 
On Convertigo platform building can be made manually or using Continuous integration tools. More information on this [here](#integrating-in-ci).
 
__Testing__ : continuous testing tools that provide quick and timely feedback on business risks
 
__Packaging__ : artifact repository, application pre-deployment staging. 
 
On Convertigo platform application packaging is done using the .CAR (Convertigo ARchive) format. This can be done manually by simply exporting a project from the Studio, or using Continuous Integration: see [here](#integrating-in-ci).
 
__Releasing__ : change management, release approvals, release automation.
 
On Convertigo platform, release is simply done by deploying projects on a Convertigo server. This can be done manually using the studio's deploy menu or by using Continuous Integration as described [here](#integrating-in-ci).
 
__Configuring__ : infrastructure configuration and management, infrastructure as code tools.
 
On Convertigo platform, configuration and environment settings are done via the Administration console. More information on this [here](../../operating-guide/using-convertigo-administration-console).
 
__Monitoring__ : applications performance monitoring, end-user experience
 
On Convertigo platform, performance monitoring is done via the Administration console. More information on this [here](../../operating-guide/using-convertigo-administration-console).
 
## Collaborative development
Convertigo Platform hosts applications and APIs described in Convertigo projects.
 
Projects are isolated folders containing Low Code objects descriptions and application resources.
 
Low Code objects descriptions are based on YAML format: it's human readable and VCS friendly. The Studio is shipped with a Git plugin, the most used VCS today.
 
### Importing git projects
You can retrieve a Convertigo project with any standard git client.
 
This is the way to import a project using a git URL. We consider the project starts at the git repository root.
 
The simplest way is to use the Import project button from the **Projects** view toolbar:
 
![Import project button](../../images/pguide_img/devops/toolbar_import.png)
 
This wizard __Clone and Import__ at once:
 
![Import project wizard](../../images/pguide_img/devops/wizard_import.png)
 
* The __Project name__ must be known. If you do not know this name, you can view the **c8oProject.yaml** file in the Git Repository and look at the head of the file:
```
↑convertigo: 8.0.0.m006
↓projectName [core.Project]: 
```
The project name is at the 2nd line, in this case 'projectName'. In a project saved in [standard YAML](#project-file-format-85), the first line is `convertigo: 8.5.0.m006`.
 
* __Git or http URL__ can be a `git://` or a `http(s)://` URL of the repository.
* The __Project Path__ is needed if the Convertigo project isn't at the repository root, to specify its sub folder.
* The __Git branch__ allows to specify the branch to clone. If not specified, the default repository branch is used.
* The __Project remote URL__ is the contraction of all previous settings in one String and can be used to be shared easily.
 
Once the __Finish__ button is pressed, the repository is automatically cloned into `<workspace>/git/<repo name>` and imported as a Convertigo project.
 
The project is linked to the repository. You can see it thanks to the project icon decoration and all options available inside the __Team__ menu:
 
![Team menu](../../images/pguide_img/devops/team_menu.png)
 
### Importing a project from the Marketplace (8.4+)

The [Convertigo Marketplace](https://marketplace.convertigo.com/) lists libraries, samples and
application starters. The Studio opens it in a view and installs a project in one click:

1. Open the **Convertigo** menu, then **Open the Marketplace**.
2. Search for a project, and open its page.
3. Click its install button. The Studio imports the project, then selects it in the
   **Projects** view.

The wizards of the **File > New** menu open the same view on a selection: **Convertigo App
Starters from Marketplace**, **Convertigo Libraries from Marketplace** and **Convertigo
Samples from Marketplace**.

To use a library in your application, add it to the references of your project.

If your company has its own Marketplace, set its address in the preferences of the Studio,
in **Marketplace View URL**.

### Using the Staging & Commit views
 
After modifications are done and saved in your Convertigo project, the __Git Staging view__ shows current modifications. Files with `?` are new, with `>` are modified and with `x` are deleted.
 
* The __unstaged__ part contains modified files since the last local repository state. They have to be reviewed and moved to the __Staged Changes__ part, using drag-n-drop or menu.
 
* The __Staged Changes__ part contains file changes ready to be committed to the local repository.
 
![Team menu](../../images/pguide_img/devops/git_staging.png)
 
Using menu or double-click, you can compare changes for a given file, with a side-by-side comparator. Convertigo objects properties are human readable in the YAML format and you can check your change is really here:
 
![Team menu](../../images/pguide_img/devops/git_compare.png)
 
Once all needed files are in the __Staged Changes__ part and a comment is added, you can Commit (local), then Push (to remote) your modifications.
 
Take care to stage the `c8oProject.yaml` and other `yaml` listed because they refer to each other. If you miss one, you could commit orphan code.
 
Don't forget, a commit is local and has to be pushed to the remote git repository, so use the __Push__ button or the option from the project menu.
 
### Sharing git project
 
If you start a new project or have an existing one, you can share it with git using the Convertigo Studio.
 
First, you have to create a local repository. Open the right-click menu on your project and select __Team > Share Project...__.
 
![Share menu](../../images/pguide_img/devops/share_menu.png)
 
A wizard opens. You have to check __Use or create repository in parent folder of project__, select your project below, then press the __Create Repository__ button and finally the __Finish__ button.
 
![Share wizard](../../images/pguide_img/devops/share_wizard.png)
 
You are ready for the initial commit. Write a comment and stage all your project files. A recommended `.gitignore` is ready to skip unnecessary files and folders.
 
![Share wizard](../../images/pguide_img/devops/initial_commit.png)
 
Before pushing your project, you have to create a git repository (github, bitbucket, gitlab ...) and copy the URL to your clipboard.
 
Click the __Commit and Push__ button. The next wizard reads the clipboard to initialize the git URL.
 
![Push project](../../images/pguide_img/devops/push_project.png)
 
Click __Preview >__ button and follow the wizard to the end. If successful, you can Fetch/Push your project with that remote repository.
 
### Organizing projects and objects with tags (8.5+)

Tags group the projects of a workspace, or the objects of a project, without moving or renaming
them. A project or an object can have several tags. In a project, you can tag the sequences, the
transactions, and the pages, shared components and shared actions of an NGX application.

In the **Projects** view of the Studio:

1. Select one or several objects, and right-click them.
2. Choose **Tags > Object tags...**, or **Tags > Project tags...** for projects.
3. Check the tags, or type a new name and click **Create tag**.

The **Tags** menu also contains:

| Menu | Use |
| --- | --- |
| **Group by tags** | Shows the tree by tags. An object with two tags appears twice, but it is the same object. The objects without tag are under **Untagged**. |
| **Display tags** | Shows or hides the tags next to the names. Shown by default. |
| **Edit tag...** (on a tag of the grouped tree) | Changes the name, the color, the description and the members of the tag, or deletes it. The objects are kept. |
| **Create tag from references...** (on a project) | Creates a tag for a project and the projects it references. |

The tree is not grouped by default: uncheck **Group by tags** to return to it.

#### Where the tags are saved

| Tags | File | Shared with your team |
| --- | --- | --- |
| Object tags | `_c8oProject/tags.json` in the project, when you save the project | Yes, with Git and the `.car` archive |
| Project tags | `studio/tags.json` in the Convertigo workspace, at once | No, unless you share them |

To share a project tag, edit it, open **Sharing** and check **Share with other workspaces**. Then save
each project of the tag: the tag is written in their files.

Tags do not change how a project runs, and do not require Convertigo 8.5 on the server.

{{site.data.alerts.important}}
A Studio older than 8.4.6 deletes the <code>tags.json</code> file of a project when it saves the project. Before you commit, restore it with <code>git restore _c8oProject/tags.json</code>. Since 8.4.6, a Studio 8.4 keeps this file, but does not show the tags.
{{site.data.alerts.end}}

### Project file format (8.5+)

Before Convertigo 8.5, the project files look like YAML, but a YAML tool can write them in a way
the Studio does not read. Convertigo 8.5 adds a format in standard YAML, which editors,
formatters and scripts can read and write.

| Project | Format of its files |
| --- | --- |
| New project created with 8.5 | Standard YAML |
| Older project opened with 8.5 | Its former format, also when you save or export it |
| Older project that uses an object or a property that requires 8.5 | Standard YAML from the next save |

In a project saved by the Studio, the first line of `c8oProject.yaml` tells the format:

```yaml
convertigo: 8.5.0.m006
↓MyProject [core.Project]:
  version: 1.0.0
  ↓Hello [sequences.GenericSequence]: sequences/Hello.yaml
```

It starts with `convertigo:` in standard YAML, and with `↑convertigo:` in the former format.

#### Converting a project

Convertigo 8.4 and older versions cannot open a project in standard YAML. Convert a project
when all its developers and servers use 8.5:

1. Commit the project to Git.
2. In the **Projects** view, right-click the project and choose **Convert to standard YAML...**.
3. Confirm. The Studio saves the project in the new format.
4. Commit the changed files together, without any other change.

The menu is disabled for a project already in standard YAML. No command converts a project
back: to return to the former format, restore the commit of step 1.

On a server, the `projects.ConvertYaml` service of the
[Administration API](../../operating-guide/administration-api/) converts a deployed project. Send
it a POST request with the `projectName` parameter.

#### Editing the files with other tools

In standard YAML, you can add comments, quotes or a `---` line. The next save from the Studio
writes the files again, without your comments. The project is refused, with an error that gives the
line, when a file:

- contains the same key twice in an object;
- uses YAML anchors and aliases, or custom tags;
- contains several documents, or is cut in the middle of a value.

A file cut between two entries can still be read, without the missing objects: check the changes in Git.

For the message of an 8.4 server that receives such a project, see
[Project saved by Convertigo 8.5](../../operating-guide/using-convertigo-administration-console/#project-saved-by-convertigo-85).

### Versioning and releases

For library compatibility branches, project versions, immutable dependency tags and tag-triggered CI releases, see [Versioning and release best practices](./versioning-and-releases/).

### Updating referenced projects automatically

A project can reference another project by its Git address. By default, the server clones it once, and keeps the same commit afterwards.

To follow its branch, select the reference in the __Projects__ view of the Studio, open the editor of its project name, and check __Auto reset/pull__. The address then ends with `autoPull=true`:

```
lib_Common=https://github.com/my-company/lib_Common.git:branch=main:autoPull=true
```

Each time the server loads the project that contains the reference, it fetches the branch and resets its copy to the last commit. Know the consequences before you use it:

* changes made in this copy on the server are lost;
* a push on the branch reaches the server without a new deployment.

The Studio never updates your copy this way: pull it with the __Team__ menu. Since Convertigo 8.5, neither does a server where projects can be edited with the web Studio. For a production server, prefer a reference to a tag, as described in [Versioning and release best practices](./versioning-and-releases/).

### Referencing a project over SSH

The address of a referenced project can also be an SSH address:

```
lib_Common=git@github.com:my-company/lib_Common.git:branch=main
```

Convertigo reads the private key and the `known_hosts` file in the `.ssh` folder of the account that runs it: `/home/convertigo/.ssh` in the Docker image. This folder is not in the workspace: mount it in the container, readable by the `convertigo` user only. Without the key of the Git server in `known_hosts`, the clone fails with the message `Server key did not validate`.

### Generating the readme of a project

The Studio can write the documentation of a project from the comments of its objects:

1. Fill the __Comment__ property of the project, its sequences, their variables and its shared components.
2. Right-click the project and choose __Generate readme.md__. The first time, the Studio asks if it must update this file at each save of a project.

The Studio writes three files at the root of the project:

| File | Use |
| --- | --- |
| `readme.md` | The page displayed by GitHub or GitLab. Do not edit it: the next generation overwrites it. |
| `readme.ftl` | The [FreeMarker](https://freemarker.apache.org/) template of `readme.md`. The Studio creates it once, then keeps your changes. The `show` values at the top of the file choose the sections. |
| `project.md` | A description of all the objects of the project. The Studio also writes it at each save of the project. |

To change your answer later, open __Convertigo > Studio__ in the preferences of the Studio and use __Auto update Readme on save__. When it is checked, the __Generate readme.md__ menu is disabled.

## Restricting project files served over HTTP

Files stored in a project folder are served over HTTP under `/convertigo/projects/<ProjectName>/`. The engine already refuses to serve project descriptors (`c8oProject.yaml`, `_c8oProject`), the `libs` and `.git` folders and the `_private` folder.

Since 8.4.7, Eclipse `.project` files and `.settings` directories are also hidden,
at the project root and in nested folders. Requests for them return HTTP 404,
even without a `.httpignore` file. A negation rule in `.httpignore` cannot expose
these metadata files.

Since Convertigo 8.4.4, a project can also contain a `.httpignore` file at its root to hide additional files and directories. It uses the same pattern syntax as a `.gitignore` file (one pattern per line, `#` comments, `*` and `**` wildcards, trailing `/` for directories, `!` to negate a pattern). Matching files, and everything under a matching directory, are answered with an HTTP 404 error. The `.httpignore` file itself is never served.

For example:

```
# never serve documentation sources and test data
docs/
*.md
fixtures/**/*.json
```

The file is read again automatically when it changes, so no project reload is needed. It is part of the project and can be committed to Git and shipped in the `.car` archive.

## Eclipse metadata in archives and Git (8.4.7+)

The Studio's `.project` description and `.settings` preferences belong to the
local Eclipse workspace. Convertigo excludes them from exported `.car` archives,
including metadata in nested folders, regardless of the export options.

Older archives containing Eclipse metadata remain importable. Importing a
project under another name updates its Eclipse description to the new name and
preserves its preferences. The Studio creates missing project descriptions when
opening projects and restores a missing description for a project already
registered in the workspace.

Since 8.4.8, **Reload your project** in the Studio project context menu reopens
the existing Eclipse project at the same location and keeps its workspace
properties. When Studio registers the folder `<workspace>/<project name>`, it
uses Eclipse's default project location. Projects stored elsewhere keep their
own location.

The Studio project templates supply Git ignore rules for `.project` and
`.settings`. Existing projects keep their own `.gitignore`; the engine does not
rewrite it. For an older project, check that the root metadata is ignored:

```text
/.project
/.settings/
```

Ignore rules do not remove files already tracked by Git. If these files were
committed, remove them from Git tracking while keeping the local copies. The
archive and HTTP exclusions apply independently of the project's Git rules.

## Setting up gradle tasks
 
To enable __Continuous Integration__ build, you have to add __Gradle__ resources to your Convertigo project. Gradle is a tool used to build projects and to run tasks.
 
To integrate configuration files, do a right click on your project and inside the __Continuous Integration__ menu you can choose Gradle files only, or also add configuration for GitHub Actions, GitLab or CircleCI.
 
![CI menu](../../images/pguide_img/devops/ci_menu.png)
 
You can see Gradle files in the __Project Explorer__ view:
 
![Gradle files](../../images/pguide_img/devops/gradle_files.png)
 
The `build.gradle` file is the key file to open. It's self-documented, with available options to be edited or used as command line arguments. [See the online full version](https://github.com/convertigo/convertigo-common-resources/blob/8.5.x/gradle/build.gradle):
 
![Gradle configuration](../../images/pguide_img/devops/gradle_conf.png)
 
The project also contains `gradlew`. This is a standalone version of Gradle ready to use in your project.
 
It only needs Java in your shell: version 17 or later for Convertigo 8.4, version 25 for Convertigo 8.5. It runs on Windows (`gradlew.bat`), Linux and macOS (`./gradlew`).
 
Here is the command to list all available tasks:
 
![Gradlew tasks](../../images/pguide_img/devops/gradlew_tasks.png)
 
## Integrating in CI
 
Thanks to the __Continuous Integration__ menu on a project, you can load template CI configuration for __GitHub Actions__, __GitLab__ or __CircleCI__. If your project already contains a different `build.gradle`, `settings.gradle` or CI configuration file, the Studio keeps it next to the new one, with the date and `.bak` at the end of its name.
 
### GitHub Actions
 
__GitHub Actions__ is the CI integrated with GitHub and shares the same administration interface. Of course your git repository must be on GitHub. 
 
Once __Update GitHub Actions and Gradle__ from the __Continuous Integration__ menu, the `.github/workflows/build-and-release.yml` file is created.
 
It can be edited from the __Project Explorer__ view but it can be hidden the first time. You have to remove the filter to see file or folder starting with a dot.
 
Reveal the `.github` folder using the 3-dots menu and `Filters and Customization...` and uncheck the `.* resources` entry.
 
Now you can open and edit the `.github/workflows/build-and-release.yml` configuration file. [See the online full version](https://github.com/convertigo/convertigo-common-resources/blob/8.5.x/github-actions/build-and-release.yml):
 
![GitHub Actions yml](../../images/pguide_img/devops/github_actions_yml.png)
 
The file is self-documented and must be edited.
 
Instead of putting your secrets like password in this file, you should configure them on your GitHub interface. See GitHub documentation about secrets [here](https://docs.github.com/en/actions/security-guides/encrypted-secrets).
 
### GitLab

Choose __Update GitLab and Gradle__ in the __Continuous Integration__ menu of your project. The Studio adds the Gradle files and the `.gitlab-ci.yml` file. [See the online full version](https://github.com/convertigo/convertigo-common-resources/blob/8.5.x/gitlab/gitlab-ci.yml).

In GitLab, open __Settings > CI/CD > Variables__ of your repository and declare:

| Variable | Value |
| --- | --- |
| `C8O_SERVER` | The address of your Convertigo server, for example `https://<myhost>/convertigo` |
| `C8O_USER` | The server administrator, or a user with the `PROJECTS_CONFIG` role |
| `C8O_PASSWORD` | The password of this user. Mask this variable. |

Then push your project:

* on a branch, the pipeline builds the `.car` archive, deploys it on `C8O_SERVER` and keeps the archive as an artifact;
* on a tag, it does the same, then creates a GitLab release with a link to the archive.

To deploy the tags on another server, also declare `C8O_SERVER_PROD`, `C8O_USER_PROD` and `C8O_PASSWORD_PROD`. The variables you do not declare keep the value of the first three.

To build without deploying, edit `.gitlab-ci.yml`: replace the `deploy` task by `car`.

### CircleCI
 
__CircleCI__ is a popular CI. It can be configured with many git repositories. 
 
Once __Update CircleCI and Gradle__ from the __Continuous Integration__ menu, the `.circleci/config.yml` file is created.
 
It can be edited from the __Project Explorer__ view but it can be hidden the first time. You have to remove the filter to see file or folder starting with a dot.
 
Reveal the `.circleci` folder using the 3-dots menu and `Filters and Customization...` and uncheck the `.* resources` entry.
 
Now you can open and edit the `.circleci/config.yml` configuration file. [See the online full version](https://github.com/convertigo/convertigo-common-resources/blob/8.5.x/circleci/config.yml):
 
![CircleCI yml](../../images/pguide_img/devops/circleci_yml.png)
 
The file is self-documented and must be edited.
 
Instead of putting your secrets like password in the file, you should configure them on your CircleCI interface.
 
### Private Git references in a CI (8.5+)
 
A project can reference other projects by their SSH address, such as `git@github.com:my-company/lib_Common.git`. A CI often has no SSH key, but a temporary token for HTTPS.
 
Since Convertigo 8.5, the engine applies the `url.<base>.insteadOf` rules of the Git configuration when it clones a referenced project. Add the rule before the Gradle command, without changing the project:
 
```bash
git config --global url."https://x-access-token:${TOKEN}@github.com/".insteadOf "git@github.com:"
```
 
* This needs version 8.5 of the Convertigo Gradle plugin.
* The rule is read from the `.gitconfig` file of the account that runs the engine. In the Docker image of the server, it is `/home/convertigo/.gitconfig`.
* The cloned repository keeps the address written in the project: the token is not written in it.
* A repository already cloned with either address is used again.
 
Without any rule, the engine uses the address of the reference, as before.
 
### Other Continuous CI/CD Pipelines
 
This mechanism can apply to any other CI/CD platform such as Jenkins, Azure Pipelines, etc. They all use a configuration file that you add to your project. Read documentation about the CI/CD platform you want to use to create this file and use the Convertigo Gradle commands to perform the tasks you need.
 
## Building iOS & Android apps
 
If your project is configured with Gradle, it's ready to build native mobile applications. The target Gradle task is __localBuild__.
 
Your project must have one or more __Platforms__ objects declared. New mobile projects are configured with an __Android__ and an __iOS__ platform:
 
![Platforms objects](../../images/pguide_img/devops/platform_objects.png)
 
Mobile builds are __Cordova__ based. Each platform has its configuration file, visible in the __Project Explorer__ view: `DisplayObjects/platforms/<platform name>/config.xml`.
 
During the build, Convertigo replaces variables in this file, for example:
 
| Variable | Value |
| --- | --- |
| `$(ApplicationID)$`, `$(ApplicationName)$`, `$(ApplicationVersion)$` | The identifier, the name and the version of the application |
| `$(EndpointScheme)$`, `$(EndpointHostname)$` | The scheme (`https`) and the host name of the server that the application calls |
 
The template of a new project uses them. An older project keeps its own `config.xml`: add the variables by hand if you need them.
 
An iOS platform can only be built on macOS; the other ones can be built on any system. You can restrict which platform to build using the __-Pconvertigo.localBuild.platforms__ parameter, with the names separated by commas, or edit the value in the __build.gradle__:
 
```
./gradlew localBuild -Pconvertigo.localBuild.platforms=Android
```
 
### Android build
 
The default build mode is __debug__ and doesn't need signing configuration.
 
If you need a __release__ build, enable this mode in the __build.gradle__ or add the `-Pconvertigo.localBuild.mode=release`. You also have to configure your signing key.
 
You can use __Android Studio__ to [generate your signing key](https://developer.android.com/studio/publish/app-signing#generate-key).
 
You will obtain a `.keystore` file, with a __keystore password__, a certificate __alias__ and a certificate __password__.
 
All can be added to your __build.gradle__ but for security reasons, we recommend passing them as __gradlew__ parameters, from the secrets of your CI:
 
```
./gradlew localBuild -Pconvertigo.localBuild.mode=release \
  -Pconvertigo.localBuild.androidKeystore=android.keystore \
  -Pconvertigo.localBuild.androidKeystorePassword="$ANDROID_KS_PASSWORD" \
  -Pconvertigo.localBuild.androidAlias=MyAlias \
  -Pconvertigo.localBuild.androidPassword="$ANDROID_PASSWORD"
```
 
### iOS build
 
The default build mode is __debug__ and you have to configure your signing key.
 
If you need a __release__ build, enable this mode in the __build.gradle__ or add the `-Pconvertigo.localBuild.mode=release`. You also have to configure your signing key.
 
macOS code signing must be configured for your CI. With GitHub Actions, see [Signing Xcode applications](https://docs.github.com/en/actions/how-tos/deploy/deploy-to-third-party-platforms/sign-xcode-applications).
 
Once configured, you have to configure __Provisioning Profile__ file path and the __iOS Sign Identity__.
 
```
./gradlew localBuild -Pconvertigo.localBuild.mode=release \
  -Pconvertigo.localBuild.iosProvisioningProfile=ios.mobileprovision \
  -Pconvertigo.localBuild.iosSignIdentity="iPhone Distribution"
```
 
 
