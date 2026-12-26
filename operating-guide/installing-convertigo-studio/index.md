---
title: Installing Convertigo Studio
keywords: pages, authoring, exclusion, frontmatter
last_updated: 26/12/2026
summary: "Install Convertigo Studio on Windows, Linux or macOS, complete the setup wizard, and find the local Dashboard and Administration Console."
sidebar: c8o_sidebar
permalink: /operating-guide/installing-convertigo-studio/
---
Download the package for your operating system from the [Convertigo Studio download page](https://www.convertigo.com/developers/download-low-code-studio).
The package includes the Eclipse-based Studio, a Java runtime and an embedded
Convertigo Server. You can build and test your first project in Studio.

For an existing installation, see [Upgrade Studio from 8.4 to 8.5](../upgrading-to-85/#upgrade-studio).

## General purpose and packages

{% assign studio_minor = site.data.sidebars.c8o_sidebar.entries[0].version | split: '.' | slice: 1 | first | plus: 0 %}

| System | Package |
| --- | --- |
| Windows 10 or 11 (64-bit) | Windows `.exe` installer |
| Linux (64-bit) | Linux `.tar.gz` archive |
{% if studio_minor >= 5 -%}
| macOS 13.5 or later | `.dmg` for Apple silicon or Intel |
{% else -%}
| macOS | `.pkg` for Apple silicon or Intel |
{% endif %}

## Convertigo Studio installation

### Installing Convertigo Studio on Windows

Run the **Studio** installer, follow the wizard, then launch Convertigo Studio
from the Start menu or the shortcut created by the installer.

### Installing Convertigo Studio on Linux

Extract the archive into a directory you can write to, then run `ConvertigoStudio`
from the extracted directory.

<a id="installing-convertigo-studio-on-mac-os"></a>

### Installing Convertigo Studio on macOS

{% if studio_minor >= 5 %}
1. Open the disk image for your Mac's processor.
2. Drag the application to **Applications** or another folder you can write to.
3. Eject the disk image and open the copy you just made.

#### Several versions on the same Mac (8.5+)

The 8.5 application includes its version in its name and can live alongside 8.4.
To keep two copies with the same name, put them in different folders. To run both
at once, use different [embedded server ports](#changing-convertigo-studio-default-ports).
{% else %}
1. Open the `.pkg` for your Mac's processor.
2. Follow the installer, then open **ConvertigoStudio** from **Applications**.
{% endif %}

### Finish installing and configuring Convertigo Studio at first start

#### Configure Convertigo Studio at first startup

<a id="to-start-and-configure-convertigo-studio-on-windowslinuxmac-os"></a>

1. In the workspace launcher, choose a folder you can write to and open it. Use
   a separate workspace for each Studio instance you run at the same time.
2. In the setup wizard, accept the license terms if prompted. Confirm where
   Studio will keep its configuration, then set the proxy if your network
   requires one. Use **Check connection** on the proxy page and continue.
3. On **Register or Login now**, follow the registration or sign-in steps. If
   you already have a Personal Studio Configuration (PSC), use **I want to
   paste my PSC** in the wizard. A PSC is a text that contains your registration and
   the servers you can deploy to. Keep it private.
4. Review the summary and click **Finish**. When the **Projects** view opens,
   follow [Build your first REST API](../../programming-guide/first-rest-api/).

If Windows asks whether Convertigo Studio can use the network, click **Allow access**.

### Convertigo studio default configuration

After you installed Convertigo Studio, you may want to use or change the default access URLs to the embedded engine, the default accounts or the default workspace location. This section presents all the needed information about Convertigo Studio default configurations.

- [Convertigo Studio default configurations and access URLs](#convertigo-studio-default-configurations-and-access-urls)
- [Changing Convertigo Studio default configurations](#changing-convertigo-studio-default-configurations)

#### Convertigo Studio default configurations and access URLs

- [Convertigo Studio default workspace](#convertigo-studio-default-workspace)
- [Convertigo Studio default ports](#convertigo-studio-default-ports)
- [Convertigo Studio Administration Console URLs](#convertigo-studio-administration-console-urls)
- [Convertigo Studio Dashboard URLs](#convertigo-studio-dashboard-urls)
- [Convertigo Studio default accounts](#convertigo-studio-default-accounts)

##### Convertigo Studio default workspace

Convertigo Studio workspace launcher popup sets by default the projects workspace directory in the user’s home directory, as a workspace folder. On Windows, It gives a path of the following form: C:/Users/me/workspace 

{{site.data.alerts.note}}For more information on Convertigo workspace and projects workspace,  <a href="../appendixes/#convertigo-workspace">see Appendix Convertigo workspace</a>.{{site.data.alerts.end}}

##### Convertigo Studio default ports

Convertigo Studio and its embedded tomcat are installed by default to listen on the following ports:

- *18080* for HTTP,
- *18081* for HTTPS (Convertigo Studio enables HTTPS by default after installation).

##### Convertigo Studio Administration Console URLs

Open <http://localhost:18080/convertigo/admin/> or
<https://localhost:18081/convertigo/admin/> with the Studio running. Use the
actual ports shown by your Studio if they differ. See the
[Administration Console guide](../using-convertigo-administration-console/).

<a id="convertigo-studio-test-platform-urls"></a>

##### Convertigo Studio Dashboard URLs

Open <http://localhost:18080/convertigo/dashboard/> or
<https://localhost:18081/convertigo/dashboard/>. The Dashboard lists the
projects loaded by Studio. Select one to run its public Sequences and see its
application. See [Using Convertigo Dashboard](../using-convertigo-dashboard/).

##### Convertigo Studio default accounts

Convertigo Studio declares by default the following accounts:

- **administrator** account, which user ID/password is *admin/admin*, used to access the Administration Console and the Dashboard,
- no **tester** account is defined by default, you access the Dashboard as **anonymous** user. 
{{site.data.alerts.note}}
For more information about Dashboard accounts and access, see [Using Convertigo Dashboard](../using-convertigo-dashboard/).
{{site.data.alerts.end}}

#### Changing Convertigo Studio default configurations

- [Changing Convertigo Studio default workspace](#changing-convertigo-studio-default-workspace)
- [Changing Convertigo Studio default ports](#changing-convertigo-studio-default-ports)
- [Changing Convertigo Studio default administration account](#changing-convertigo-studio-default-administration-account)
- [Changing Convertigo Studio default tester account](#changing-convertigo-studio-default-tester-account)

##### Changing Convertigo Studio default workspace

The Convertigo Studio projects workspace can be changed using the following procedure.

To change the Convertigo Studio workspace directory

**1**. If not running, launch the Convertigo Studio. On Windows, if you choose to create shortcuts during the installation wizard, simply access the shortcut that is on your desktop and double-click on it to launch Convertigo Studio. Otherwise, use the Start menu to launch Convertigo Studio.

On Linux or macOS, open Studio from the location you chose during installation.

**2**. Once started, open the **File** menu, select **Switch Workspace**, then **Other**...
{% include image.html file="guide_img/c8ostudio_default7.PNG" caption="Figure 2 - 53: Switching workspace" %}

This re-opens the Workspace launcher popup window:
{% include image.html file="guide_img/c8ostudio_default8.PNG" caption="Figure 2 - 54: Workspace launcher popup window" %}

**3**. Change the **Workspace** path value, possibly using the **Browse...** button, to specify the location of the workspace directory you want to use.

**4**. Expand **Copy Settings**:
{% include image.html file="guide_img/c8ostudio_default9.PNG" caption="Figure 2 - 55: Expended Copy Settings category" %}

These checkboxes allow you to configure which settings of your current Eclipse workspace will be transferred to your new workspace:

- Workbench Layout: Opened views, their size, and selected perspectives.
- Working Sets: The user defined working sets.

**5**. Check the appropriate checkboxes for your configuration and click on **OK**.

Convertigo Studio closes and restarts.

At startup, in the case of a workspace path pointing to an empty folder, a not existing folder, or a Convertigo workspace that was created with a Convertigo prior to version 6.2.0, the Convertigo Studio starting wizard is launched.

**6**. If the wizard opens, follow [Configure Convertigo Studio at first startup](#configure-convertigo-studio-at-first-startup).

**7**. Otherwise, in the case of a workspace path pointing to a Convertigo workspace that was created with a Convertigo from version 6.2.0, the workspace is loaded in Convertigo Studio and reused as is.

##### Changing Convertigo Studio default ports

Convertigo Studio ports can be changed.

- The HTTP port can be changed following the procedure To change the Convertigo Studio HTTP port.
- The HTTPS port of the Convertigo Studio will always be the HTTP port+1.

##### To change the Convertigo Studio HTTP port

1. Open the Administration Console and go to **Config > Main Parameters**.
2. In **Convertigo Server local URL**, set the port you want, for example
   `http://localhost:18100/convertigo`. Save the configuration.
3. Restart Studio. For this example, the Dashboard is at
   <http://localhost:18100/convertigo/dashboard/>. The HTTPS port is one higher.
   If the selected HTTP port is in use, Studio tries the next free port.

##### Changing Convertigo Studio default administration account

The Convertigo Studio **administrator** account can be changed using the following procedure.

##### To change the Convertigo Studio administrator account

**1**. Access the Configuration page of the Administration Console following the procedure [To access Configuration page in the Administration Console](../using-convertigo-administration-console/#to-access-configuration-page-in-the-administration-console).

**2**. Open the Accounts and Security category following the procedure [To access a configuration category in the Configuration page](../using-convertigo-administration-console/#to-access-a-configuration-category-in-the-configuration-page).

The Accounts category opens:
{% include image.html file="guide_img/c8ostudio_default16.PNG" caption="Figure 2 - 60: Accounts category" %}

**3**. Enter the administrator username and password in the **Admin username** and **Admin password** fields.

**4**. Click on the **Update configuration** button located on the top (or bottom) of the Configuration page:
{% include image.html file="guide_img/c8ostudio_default17.PNG" caption="Figure 2 - 61: Setting Admin account parameters and updating configuration" %}

A pop-in appears to confirm that the new parameters have been taken into account:
{% include image.html file="guide_img/c8ostudio_default18.PNG" caption="Figure 2 - 62: Confirmation pop-in" %}

**5**. Click on the **Ok** button to close the pop-in.

You are still authenticated in the Administration Console, even if the **administrator** account has changed. The new account credentials will be needed only when authenticating again in the platform.

##### Changing Convertigo Studio default tester account

<a id="to-declare-or-change-the-convertigo-studio-tester-account"></a>

Studio permits anonymous Dashboard access by default. In the Administration
Console, open **Config > Accounts and Security** and clear **Allow anonymous access to
/dashboard** to require sign-in. In **Roles**, create a user and grant the
Dashboard access level needed for testing. See [Roles](../using-convertigo-administration-console/#roles).

## Convertigo Studio uninstallation

To uninstall the Convertigo Studio, simply delete the Convertigo folder.
On Windows, nothing was added to registry or in the system folder.
Default installation folder is C:\Users\<your_user_name>\Convertigo
On Linux, remove the Convertigo Studio folder.
On macOS, move the Convertigo Studio application to the Trash.
