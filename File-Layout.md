<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

> [!IMPORTANT]
> This page is based on the "per table" file layout put in place during the development of VPinball 10.8.1. The older 10.8.0 structure is not covered in detail here.

> [!NOTE]
> This page expands upon the official [File Layout Documentation](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md#tables-folder-organization) on VPinball's Github with more details and examples. In the event of a discrepancy between that page and this one, the former is likely correct.

> [!NOTE]
> This page needs to be updated for the new pinmame memmaps/gamedefs folders ([Github commit reference](https://github.com/vpinball/vpinball/commit/ad49e2cb350c6f51c2da017ebcfd0ec6b4819056))

## Table of Contents
- [VPinball's Structure](#vpinballs-structure)
- [VPinball Table File Types](#vpinball-table-file-types)
- [File Management on Mobile Platforms](#file-management-on-mobile-platforms)
- [Configuration Folder Organization](#configuration-folder-organization)
  - [The `VPinballX.ini` Settings File](#the-vpinballxini-settings-file)
  - [The `vpinball.log` File](#the-vpinballlog-file)
  - [The `directoutputconfig` DOF Subdirectory](#the-directoutputconfig-dof-subdirectory)
- [Table Folder Organization](#table-folder-organization)
  - [The Main Table Folder](#the-main-table-folder)
    - [The `.vpx` Table File](#the-vpx-table-file)
    - [The `.ini` Settings Override File](#the-ini-settings-override-file)
    - [The `.vbs` Sidecar Script](#the-vbs-sidecar-script)
    - [The `.nix` Nixie Plugin Layout File](#the-nix-nixie-plugin-layout-file)
    - [The `.directb2s` Backglass File](#the-directb2s-backglass-file)
    - [The `Table Name (Manufacturer Year).info` File](#miscfiles)
    - [The `Installation.txt` File](#miscfiles)
    - [The `Rulesheet.pdf` File](#miscfiles)
  - [The `altsound` Subdirectory](#the-altsound-subdirectory)
  - [The `cache` Subdirectory](#the-cache-subdirectory)
  - [The `medias` Subdirectory](#the-medias-subdirectory)
  - [The `music` Subdirectory](#the-music-subdirectory)
  - [The `pinmame` Subdirectory](#the-pinmame-subdirectory)
    - [The `pinmame/roms` Subdirectory](#the-pinmameroms-subdirectory)
    - [The `pinmame/nvram` Subdirectory](#the-pinmamenvram-subdirectory)
    - [The `pinmame/cfg` Subdirectory](#the-pinmamecfg-subdirectory)
    - [The `pinmame/altcolor` Subdirectory](#the-pinmamealtcolor-subdirectory)
    - [The `pinmame/altsound` Subdirectory](#the-pinmamealtsound-subdirectory)
    - [The `pinmame/alias.txt` File](#the-pinmamealiastxt-file)
  - [The `pupvideos` Subdirectory](#the-pupvideos-subdirectory)
  - [The `scripts` Subdirectory](#the-scripts-subdirectory)
  - [The `serum` DMD Colorization Subdirectory](#the-serum-DMD-Colorization-subdirectory)
  - [The `<Table Name.UltraDMD>` Subdirectory](#the-table-nameultradmd-subdirectory)
  - [The `user` Subdirectory](#the-user-subdirectory)
  - [The `vni` DMD Colorization Subdirectory](#the-vni-DMD-Colorization-subdirectory)

VPinball started in the 2000's as a Windows only all-in-one application with a simple file layout scheme: put everything in a global folder mixing all types of assets together. The growth of the ecosystem over the years added a lot of new components and optional features, multiple front ends, thousands of tables, and cross-platform support that rendered this file layout scheme obsolete. A more organized layout was developed during the 10.8.1 development cycle to address this.

> [!TIP]
> For ease of transition from existing installations, the legacy file layout is still supported but discouraged: support for it will likely be dropped at some point.

## VPinball's Structure

VPinball is structured into three parts: the main application, the configuration files, and the table-related data. They parts are located on each host platform as follows:
- The main application
  - Windows: `C:\Program Files\...`
  - MacOS: `/Applications/VPinballX_BGFX.app/`
  - Linux: dependent on how your distro has packaged it or where you self-installed it
  - iOS, Android & Meta Quest: system application folder (not directly accessible)
<a name="configlocation"></a>
- The configuration and log files [discussed here](#configuration-folder-organization)
  - Windows: `C:\Users\<username>\AppData\Roaming\VPinballX\<version>`
  - MacOS: `/Users/<username>/Library/Application Support/VPinballX/<version>`
  - Linux: `/home/<username>/.local/share/VPinballX/<version>`
  - Android & Meta Quest: `/data/data/org.vpinball.vpinball_bgfx/files/<version>`
  - iOS: preferences are stored in the app's Documents directory
  - Web: the browser's site storage (IndexedDB)
- The table and table-related data [discussed here](#table-folder-organization)
  - Windows: name and location are the user's choice, but often within `C:\Users\<username>\Documents\...`
  - MacOS: name and location are the user's choice, but often within `/Users/<username>/Documents`
  - Linux: name and location are the user's choice
  - Android & Meta Quest: `/data/data/org.vpinball.vpinball_bgfx/files/`
  - iOS: in the app's Documents directory
  - Web: a table folder or file opened from the page is copied into browser memory for the session; Chrome and Edge write changes back to the opened folder when the table closes

> [!NOTE]
> Starting with VPX 10.8.1, the configuration files are stored in a subdirectory per minor version, that is to say `10.8`, `10.9`, etc. This allows the installation of multiple minor versions on the same system without settings conflicts.
>
> The configuration file directory location can also be specified on the command line with the `-PrefPath [path]` option should you prefer another location. Most VPinball frontends will support this custom configuration file path as well.


## VPinball Table File Types

VPinball supports a number of different file types as of the 10.8.1 development cycle:
- `.vpx` is the original "Visual Pinball 10" format that most tables are distributed in. It is a [Windows Compound Binary Format](https://en.wikipedia.org/wiki/Compound_File_Binary_Format) that contains data in various formats derived from multiple sources combined into one file. This format and the Component Object Model it is built on are Microsoft technologies, so non-Windows platforms use [POLE](https://dimin.net/software/pole/) to load them and wrap various interfaces to the file.
- `.vpz` is a new open alternative format that holds the complete table definition and all of its assets in standard, easily editable formats. It is a zip file vs the binary `.vpx` file meant for easy diffing, hand editing, and interoperability with digital content creation tools. Note that VPinball can also work with an unzipped version of this format with the contents in their own directory but this takes substantially more storage space. The full definition of the `.vpz` format is documented in [the VPinball repo](https://github.com/vpinball/vpinball/blob/master/docs/VPZ%20File%20Format.md). 
- `.vpxz` is also a zip archive and is only used on mobile. This is a `.zip` file of not only the table but all other assets such as ROMs and sidecar scripts. It was created to simplify the process of transferring everything needed to get a table installed on a mobile devices when full access to the filesystem is not easily available. Examples of how `.vpxz` files are used are documented on the wiki [here](Optimizations-For-iOS-Etc/#scenario-3-generating-your-own-optimized-settings).

You can convert between the various file types using [vpxtool](https://github.com/francisdb/vpxtool#table-packs).

## File Management on Mobile Platforms

To simplify file management, VPX includes a **built-in web server** on all mobile platforms. Enable it in settings to upload tables and transfer files from any browser on the same network.
- On Android, on first launch, VPX copies required assets from the APK to the app's internal storage, typically: `/data/data/org.vpinball.vpinball_bgfx/files/assets/`
- On iOS, to provide additional user-friendly file access:
  - The Documents folder is accessible via the **Files app** on the device
  - When connected to a Mac, files can be transferred through **Finder**

## Configuration Folder Organization

The following tree is an example of the files organized within the configuration folder.

```
<VPX Version Number>     <= VPX keeps a separate directory per minor version e.g. `10.8`
├── VPinballX.ini        <= The global settings file
├── vpinball.log         <= The log file capturing information, warning, and error messages generated as VPX runs
├── directoutputconfig/  <= All DOF related files are located here
│   └── ...
```

The following subsections will explain this tree in more detail.

### The `VPinballX.ini` Settings File

VPinball is a very flexible game engine with thousands of settings, allowing it to be used in a wide variety of use cases ranging from desktop computers, virtual reality headsets, pinball cabinets, mobile phones, mini-pinball devices based on single board computers, etc.

`VPinballX.ini` is the VPinball settings file. All of the user's settings for things like Display Configuration, Sound Setup, Point of View settings etc are stored within this file. Previous versions of VPinball stored its settings in the Windows Registry but that created a number of issues. The new approach

  - allows per table override settings,
  - allows easier editing (manually or by a third party application) given that it is simply a structured text file,
  - allows the use of different settings by specifying a custom ini file on the command line as shown in [the VPX documentation](https://github.com/vpinball/vpinball/blob/master/docs/Command%20Line.md),
  - provides settings that are the same and can be shared between different platforms (Windows, Linux, Mac, Android, iOS,...),
  - allows one to see all the available settings at once
  - allows easier collaboration by being able to share the setting file with bug reports.

Related settings are grouped together in sections with names surrounded by square brackets e.g. `[Player]`. A snippet from that section of the file looks like this:

```
[Player]
; Backglass Volume: Main volume for music and sound played from the backglass speakers [Default: 100 in 0 .. 100]
MusicVolume = 

; Playfield Volume: Main volume for mechanical sounds coming from the playfield [Default: 100 in 0 .. 100]
SoundVolume = 

; Enable Backglass: Enable/Disable backglass game sound & music [Default: 1]
PlayMusic = 
<snip>
```

When a property is not defined (nothing after the `=` sign, VPinball will use the default value for it. Music Volume is thus set to 100% by default. If the Music Volume was adjusted in the LiveUI to 75% and the change was saved globally, this file would be updated to reflect that.

```
[Player]
; Backglass Volume: Main volume for music and sound played from the backglass speakers [Default: 100 in 0 .. 100]
MusicVolume = 75
```

If you chose instead to save the change for the specific table you were playing at the time, this file would *not* change. Instead, you would see the snippet above in a [settings override file](#the-ini-settings-override-file).

> [!NOTE]
> An override file in the table directory will *always* take precedence over the global configuration file.

If you need to reset all settings to their default, just delete the file and it will be recreated the next time VPinball runs. Note that VPinball will migrate new settings to an older file if it can't find the setting it is looking for.

VPinball also supports table content stored on a NAS serving multiple devices with different per-table override files [as discussed here](#profiles).

### The `vpinball.log` File

> [!TIP]
> VPinball's log file can be *incredibly* useful at times, like letting you know when [you're missing a ROM](#missingroms). Check the log anytime you're trying to diagnose a problem.

Logging is handled by a Logging Plugin built into VPinball that is enabled by default. You probably also want to enable `Log Script Output` to capture possible script error messages, as well as `Reset Log on Play` to clear the log each time a new table is played.

![Logging Settings](img/general/LoggingSettings.jpg)

The log is a simple text file that can easily be drag and dropped into a Discord chat or Github issue. Have it handy when you're looking for support.

### The `directoutputconfig` DOF Subdirectory

The `directoutputconfig` subdirectory contains all of the files required by the Direct Output Framework plugin included in VPinball since 10.8.1. The files within this directory very much depend on your setup so this wiki has [a dedicated page for DOF and its various files](DOF-‐-The-Direct-Output-Framework).

If you aren't using DOF (and you'll know what it is if you do), you won't have this directory on your system.

## Table Folder Organization

A Visual Pinball X table may come as a single `.vpx` file, but it will usually benefit from additional companion files: table overide ini file, backglass file, pupvideo folder, DMD colorization, music, etc. Therefore, it is preferred to store **each table in its own folder** along with its companion files.

Moreover, to simplify and unify the way things are managed between the VPX application, the core plugins and third-party components, a common file search scheme is defined, based on a **folder per table** logic. Companion files are searched following these 3 steps:
- first search along the table file, with a name matching the played table file,
- then search along the table file, with a name matching the name of the folder containing the played table file,
- finally, eventually search in a custom legacy folder (custom behavior is defined by each component).

Game-driven content (DMD colorizations, pinup videos, ...) is bound to a controller, which advertises the game it emulates with a unique id of the form `namespace::gameId` (for example `pinmame::afm_113`). To keep several controllers for the same game id from colliding, each content plugin searches its base folder under an optional intermediate namespace folder first (`base/namespace/gameId/...`), then directly (`base/gameId/...`). This applies to the `serum`, `vni` and `pupvideos` plugins: for example a `pinmame::afm_113` controller would be served by `serum/pinmame/afm_113/` before `serum/afm_113/`. The legacy `pinmame/altcolor` folder is inherently pinmame-scoped, so it is only searched for `pinmame::` games, directly as `pinmame/altcolor/gameId/...`.

<a name="tree"></a>
The following tree is an example of this file organization:
```
Table Name (Manufacturer Year)/              <= We created a dedicated folder to hold all the files for this table
├── Table file v1.1.vpx                      <= This is the main VPX file
├── Table file v1.1.ini                      <= This file holds the table setting overrides
├── Table file v1.1.vbs                      <= For some reason, we decided to override the table script by a custom script
├── Table file v1.1.nix                      <= Nixie plugin will use this layout file if present (otherwise defaulting to its bundled layouts folder)
├── Table file v1.0.vpx                      <= For example, we decided to keep an older version for reference
├── Table Name (Manufacturer Year).directb2s <= We chose to name the backglass after the folder name, as it is shared between all table versions
├── Table Name (Manufacturer Year).info      <= This is an information file to store frontend datas, we decided to name after the folder name (not directly linked to VPX, see below)
├── Installation.txt                         <= Additional file the table authors decided to include
├── Rulesheet.pdf                            <= Additional file the table authors decided to include
├── Fontfile.ttf                             <= Additional fonts, typically user supplied that might be required by the table
├── altsound/                                <= AltSound plugin will look here for altsound files
│   └── xxx/
│       └── ...
├── cache/                                   <= Information cached by VPX for smoother play is stored here
│   └── ...
├── medias/                                  <= This is a common folder to store frontend files (not directly linked to VPX, see below)
│   ├── (Backglass) Table Name (Manufacturer Year).mp4
│   ├── (Playfield) Table Name (Manufacturer Year).mp4
│   ├── (Wheel) Table Name (Manufacturer Year).apng
│   └── ...
├── music/                                   <= Folder from which music are loaded when script use the PlayMusic command
│   ├── Multiball Theme.ogg
│   └── ...
├── pinmame/                                 <= PinMAME plugin will look here for rom, nvram, config, and alias files
│   ├── roms/
│   │   ├── xxx.zip
│   │   └── yyy.zip
│   ├── nvram/
│   │   ├── xxx.nv
│   │   └── yyy.nv
│   ├── cfg/
│   │   ├── default.cfg
│   │   ├── xxx.cfg
│   │   └── yyy.cfg
│   ├── altcolor/
│   |   ├── xxx/
│   │   |   ├── <romname>.pal
│   │   |   └── <romname>.vni
│   │   |   (or alternatively)
│   │   |   ├── pin2dmd.pal
│   │   |   └── pinmame.vni
│   ├── altsound/
│   |   ├── xxx/
│   |   |   └── ...
│   └── alias.txt
├── pupvideos/                               <= PinUp Player plugin will look here for pinup videos
│   └── xxx/
│       └── ...
├── scripts/                                 <= When a table loads additional script, they are searched here as well as in core script folder
│   └── ...
├── serum/                                   <= Serum plugin will look here for colorization files
│   └── xxx/
│       └── xxx.crz (or .cromc)
├── Table Name.UltraDMD/                     <= Folder with FlexDMD or UltraDMD content (name is directly defined in the table script)
│   └── ...
├── user/                                    <= VPX stores values saved from script in this folder
│   └── VPReg.stg
└── vni/                                     <= VNI plugin will look here for colorization files
    └── xxx/
        ├── xxx.pal
        └── xxx.vni
```

<a name="miscfiles"></a>
`Table Name (Manufacturer Year).info`, `Installation.txt`, and `Rulesheet.pdf` are pretty basic and are summarized below.

- `Table Name (Manufacturer Year).info` is named after the table folder and contains bookkeeping information collected by VPinball itself and by Vpinball frontends should they choose do do so. For example, a few quick runs of [Airborne Avenger (Atari 1977) 1.00](https://www.vpforums.org/index.php?app=downloads&showfile=17001) resulted in a file `Airborne Avenger (Atari 1977) V1.00.info` with the content shown below. Frontends like [VPinFE](https://github.com/vpinfe/vpinfe) use it more extensively to keep track of [IPDB](https://www.ipdb.org/?__cf_chl_tk=2e7gKWXPfWOiTPBtNqhgqwVJskSyLQIfNe0Xh7Oaub8-1792202997-1.0.1.1-imILXZp8qx3oP1diRT85UmTTUfSsiMIfrY7mcHC3FOw) information, user ratings, and the like. There is no need for you to manage this file yourself.

```
{
	"VPX": {
		"Version": "V1.00",
		"RunCount": 2,
		"LastRun": "2026-10-17T01:32:24Z",
		"RunTime": 42
	}
}
```

- `Installation.txt` contains any installation-related information that table authors might choose to include
- `Rulesheet.pdf` similarly contains any rules-related information that table authors might choose to include
- `Fontfile.ttf` is one or more fonts required by the table that are usually up to the user to install. See [this section of the wiki](Table-Fixes-&-Performance-Optimizations#some-tables-have-missing-or-incorrect-fonts-for-the-pup--dmd-display) for more details.

The following subsections will explain the rest of this tree in more detail.

### The Main Table Folder

Excluding subdirectories, the files within the main table folder are as follows:

```
Table Name (Manufacturer Year)/              <= We created a dedicated folder to hold all the files for this table
├── Table file v1.1.vpx                      <= This is the main VPX file
├── Table file v1.1.ini                      <= This file holds the table setting overrides
├── Table file v1.1.vbs                      <= For some reason, we decided to override the table script by a custom script
├── Table file v1.1.nix                      <= Nixie plugin will use this layout file if present (otherwise defaulting to its bundled layouts folder)
├── Table file v1.0.vpx                      <= For example, we decided to keep an older version for reference
├── Table Name (Manufacturer Year).directb2s <= We chose to name the backglass after the folder name, as it is shared between all table versions
├── Table Name (Manufacturer Year).info      <= This is an information file to store frontend datas, we decided to name after the folder name (not directly linked to VPX, see below)
```

Each of these files will be discussed in their own subsection, followed by the subdirectories contained within.

#### The `.vpx` Table File

Think of the `.vpx` file as "the table" or "the game". A `.vpx` file contains a table's artwork, sounds, layout,and scripting in a compressed format used by the latest version of Visual Pinball - Visual Pinball X. They are the product of a lot of hard work from the many talented creators in the virtual pinball community and we greatly appreciate their efforts.

The VPinball program you installed on your machine does not include any tables besides a simple example. You'll need to download these tables separately. Fortunately, the [Virtual Pinball Spreadsheet](https://virtualpinballspreadsheet.github.io/) has your back. It has a searchable index of over 5500 tables at time of writing, with more being created all the time. Take a look around, find something you like, and download it to your machine. Note that any table with a `.zip` extension will need to be extracted before VPinball will recognize it.

Having said that, some tables will require other files besides the `.vpx` file itself to run. For example, any table that emulates an original machine's CPU and audio hardware via [Pinmame](https://github.com/vpinball/pinmame) (e.g. [AC/DC Luci](https://vpuniverse.com/files/file/12471-acdc-luci-stern-2013-vpw-mod/), [The Addams Family](https://vpuniverse.com/files/file/20654-the-addams-family-bally-1992-2441vpx/), [Black Knight 2000](https://vpuniverse.com/files/file/9054-black-knight-2000-williams-1989-w-vr-room/), etc) *must* have the original ROM files to run as discussed [here](#roms).

<a name="settings"></a>
#### The `.ini` Settings Override File

VPinball's settings system is based on two files:
- the global settings file, named `VPinballX.ini` and stored in [the configuration file directory](#configlocation)
- an optional table override `.ini` file which is loaded and applied when playing a table, named against the table filename or containing folder. The table override file allows the user to tweak a few settings for playing a given table by overriding the settings defined in the global settings.

All the settings can be adjusted using the in-game UI, available when playing by pressing `F12`. When clicking the Save button (floppy disk image in top right corner of the window), the user is asked whether the modifications should be saved as global preferences or as table overrides.

![Save Settings](img/general/SaveSettings.jpg)

![Save Choices](img/general/SaveChoices.jpg)

Settings that have been overridden for the played table can be identified by a circle & dot icon in the in-game UI.

For advanced uses, it is possible to specify the global and table override ini files on the command line.

> [!TIP]
> Run VPinball with `-help` from within a terminal to see all supported command line parameters e.g. `VPinballX_BGFX -help` for the BGFX version.

<a name="profiles"></a>
Advanced users can also take advantage of VPinball's support for profiles. The `[Global]` section of the main `VPinballX.ini` file contains a `ProfileName` parameter that can be used to distinguish between multiple per-table override files within the Table directory. 

```
[Global]
<snip>
ProfileName =
...
```

Where might this be useful? Consider the use case of a collection of tables living on a NAS that is serving multiple devices on a network e.g. a laptop, a mobile device, and a pincab. If that device had a line like

```
ProfileName = MyLaptop
```

in its `VPinballX.ini` file , then the per table ini file for a table like `AC-DC LUCI Premium VR (Stern 2013)` with a table file `AC-DC LUCI Premium VR (Stern 2013) v1.1.3.vpx` would be named `AC-DC LUCI Premium VR (Stern 2013) v1.1.3MyLaptop.ini`. Another device with a different or blank `ProfileName` would ignore this settings file entirely as it is specific to `MyLaptop`.

> [!NOTE]
> `ProfileName` is not available from the LiveUI and must be manually edited in the `VPinballX.ini` file.

More details on the Profile feature are contained in [this Github commit](https://github.com/vpinball/vpinball/pull/4000).

#### The `.vbs` Sidecar Script

The `.vbs` "sidecar" script is a complete Visual Basic script file for the table that, if present, will override the VBScript file contained within the main `.vpx` file. There are a number of reasons why the original script might need to be overridden:
- an older table might have issues running on newer versions of VPinball that can be fixed with some tweaks to the script
- a table might not run properly on systems other than Windows without script changes
- you want to tweak the script yourself based on some tips in the table documentation.

A good example of a table needing a tweak to run on the latest version of VPinball is [Blood Machines 2.0](https://vpuniverse.com/files/file/9847-blood-machines-vpw-original) discussed in [this Github issue](https://github.com/vpinball/vpinball/issues/3900). Basically, Blood Machines has some hardcoded file paths that cause issues. Another example is [AC/DC Luci v1.1.3](https://vpuniverse.com/files/file/12471-acdc-luci-stern-2013-vpw-mod/) where the lighting looks bad on current VPinball implementations.

The [VPX Standalone Scripts repo on Github](https://github.com/jsm174/vpx-standalone-scripts) contains table patches for a large number of tables and is often referred to on forums and in Discord. To install a patched table script from that repo using Blood Machines 2.0 as an example:
- browse to the [VPX Standalone Scripts repo on Github](https://github.com/jsm174/vpx-standalone-scripts)
- search for a folder that is *an exact match* with the table name *and* the table version you are trying to patch. Patches are **not** compatible across different names and / or versions. For our example, click on the folder named [`Blood Machines 2.0`](https://github.com/jsm174/vpx-standalone-scripts/tree/master/Blood%20Machines%202.0). You should see something like this:

![Blood Machine 2.0 Patches](img/general/BloodMachinesPatches.jpg)

- click on [Blood Machines 2.0.vbs](https://github.com/jsm174/vpx-standalone-scripts/blob/master/Blood%20Machines%202.0/Blood%20Machines%202.0.vbs) and you'll see something like the window below. **Ignore** the `.original` file. **Ignore** the `.patch` file.

![Blood Machines 2.0 Raw File Access](img/general/BloodMachinesRaw.jpg)

- click on the Down arrow button icon next to the pencil icon to download the file as raw text. Save the file *in the same directory* as the table's `.vpx` file. The two file names should be *exactly* the same with only the extension being different. If you have to manually change one or the other, the two are likely incompatible and the sidecar file won't work. The one exception is if at some point you manually renamed the `.vpx` file yourself. Your table directory should look like this

```
Blood Machines (Original 2022)
├── Blood Machines 2.0.vbs
├── Blood Machines 2.0.vpx
... any other files ...
```

After running through these steps, give the table a try. VPinball should automatically pick up the sidecar `.vbs` file and override that contained within the `.vpx` file.

<a name="extractvbs"></a>
Should you wish to extract the VBScript `.vbs` file from the `.vpx` file so you can make your own changes, you can do so from the command line with the `-extractvbs` parameter and the path to the table. Here's an example for [Getaway - High Speed II](https://vpuniverse.com/files/file/12070-the-getaway-high-speed-ii-mod/) using the BGFX version of VPX on Linux:

```
./VPinballX_BGFX -extractvbs "/bigdisk/dk/games/vpinball/The Getaway - High Speed II (Williams 1992)/Getaway_(Williams 1992)_mod_1.0.vpx"
```

VPX will extract the `Getaway_(Williams 1992)_mod_1.0.vbs` script file and place it alongside the `Getaway_(Williams 1992)_mod_1.0.vpx` table file.

#### The `.nix` Nixie Plugin Layout File

TODO

#### The `.directb2s` Backglass File

TODO

<a name="altsound"></a>
### The `altsound` Subdirectory

As its name implies, VPinball supports alternate sound sets that change things up from the original, provide callouts in other languages, etc. This snippet from the [file layout tree](#tree) shows the Altsound file location expected by the latest version of VPinball:

```
Table Name (Manufacturer Year)/
|   altsound
│   └── xxx/
│       └── ...
```

Their usage is straightforward:
- download an Altsound set for a table you already have set up
- extract the files in the archive so the new audio files are in the `altsound/<romname>` directory within the table directory.

Let's work through an example of installing an Altsound file for [Terminator 2 (Williams 1991) g5k](https://vpuniverse.com/files/file/8179-terminator-2-williams-1991-g5k/).

- Ensure you have Altsound Plugin support enabled within VPinball: `F12` -> `Plugin Settings` -> `Altsound` -> Enable -> Save changes -> Save globally
- Assuming you already have the table itself working, create a `altsound` directory within the `Terminator 2 - Judgement Day (Williams 1991)` table directory
- Head over to the [Virtual Pinball Spreadsheet](https://virtualpinballspreadsheet.github.io/) and search for "Terminator 2 - Judgement Day". Select the table found in the search result
- Scroll down to the "Alt. Sound" section of the page and you should see a link to Chrispring's version on VPU. Click that link to be redirected

![T2 Altsound link](img/general/T2_AltsoundLink.jpg)

- Download [the Altsound file from VPUniverse](https://vpuniverse.com/files/file/21723-terminator-2-williams-1991-altsound/) and open the archive
- The archive will contain a folder `t2_l8` with all the altsound `.ogg` files within. Drag **that folder and all of its contents** into the `altsound` directory you created earlier. The table's ROM is also named `t2_l8` so this is where VPinbal will be searching for the altsound files.

When you're done, your table directory should look something like this:

```
Terminator 2 - Judgement Day (Williams 1991)
├── Terminator 2 (Williams 1991) g5k 1.25.vpx
└── altsound/
    └── t2_l8/
        ├── 0x0002-wait_1.ogg
        ├── 0x0003-1_ball_lock.ogg
        ├── 0x0004-multiball_restart_discount.ogg
        ├── <snip>
... any other files ...
```

After running through these step and firing up the table, VPinball should automatically pick up the alternate sound files in the `altsound/t2_l8` directory and you should hear all new background music, sound effects, and voice clips.

VPinball *also* support [a fallback location for altsound files](#the-pinmamealtsound-subdirectory) in `pinmame/altsound` at time of writing *but* this may break in the future if fallback support is removed.

### The `cache` Subdirectory

The `cache` directory is used  for caching data to improve performance. At time of writing, it is only used to store the list of textures which are used by each table during play. This allows for preloading of the needed textures in subsequent runs, limiting stutters during play.

```
Table Name (Manufacturer Year)/
├── cache/
│   └── ...
```

VPX manages the contents of this directory itself so just let it do its thing. In fact, it is safe to delete the `cache` directly entirely: VPX will simply regenerate it the next time the table is played.

> [!TIP]
> If you see corruption or missing textures on some parts of the table, try deleting the `cache` directory. This problem pops up for some people now and then when upgrading from an older build. The cache can be permanently disabled by searching for `CacheMode` in the `VPinballX.ini` file and setting it to `CacheMode = 0` 

### The `medias` Subdirectory

This subdirectory is reserved for frontends like [VPinFE](https://github.com/superhac/vpinfe) to store files and is *not* used by VPX itself.

```
Table Name (Manufacturer Year)/
├── medias/
│   ├── (Backglass) Table Name (Manufacturer Year).mp4
│   ├── (Playfield) Table Name (Manufacturer Year).mp4
│   ├── (Wheel) Table Name (Manufacturer Year).apng
│   └── ...
```

VPinball *suggests* a file structure like that above but the frontend is free to use its own naming convention within this folder: VPinball doesn't use the `medias` directory itself so it doesn't care what the frontend chooses to do. Refer to the [VPinball File Layout docs](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md#zero-install-table-deployment-guidelines) for more details on the suggested guidelines for this directory if you're interested.

### The `music` Subdirectory

The music directory is only necessary for those small number of tables where the music is not provided with the table itself.

```
Table Name (Manufacturer Year)/
├── music/                                   <= Folder from which music are loaded when script use the PlayMusic command
│   ├── Multiball Theme.ogg
│   └── ...
```

Most often, the music is a separate soundtrack available for purchase, as is the case for [Blood Machines](https://virtualpinballspreadsheet.github.io/games?game=Iox4EmTcwu) and [Total Nuclear Annihilation](https://virtualpinballspreadsheet.github.io/games?game=Tr4QuA4p).

To enjoy these soundtracks in the table, you will need to
- purchase the music
- create the `music` folder within the table directory and any necessary subdirectories that might be called up in the table instructions or specified within the table script (look [here](#extractvbs) to learn how to extract the table script if necessary)
- copy the music files into that directory
- rename the files as required according to the table instructions or script. Do this carefully, because the file and directory names need to match the script *exactly*. Case can sometimes be important so get that correct as well.

Let's look at an example using [Blood Machines 2.0](https://vpuniverse.com/files/file/9847-blood-machines-vpw-original-2022/). The instructions for music files and their locations are contained within the `.vpx` file so we need to extract the `.vbs` script file from it. That looks like this on Linux but would be similar on other platforms.

```
./VPinballX_BGFX -extractvbs "/bigdisk/dk/games/vpinball/Blood Machines (Original 2022)/Blood Machines 2.0.vpx"
```

Open the `.vbs` file in a text editor and you'll find:

```
'This should point to the path where all the original sound track music is placed
'dim MusicDirectory : MusicDirectory = "C:\Visual Pinball\Music\Blood Machines OST\"
dim MusicDirectory
'if VersionMinor => 8 Then
'	MusicDirectory = musicdirectory("Blood Machines OST")	'this not working right now
'Else
	MusicDirectory = GetMusicFolder & "\Blood Machines OST\"
'end if

'The songs placed in the directory must bedefined here. The filenames must be correct and in this order
dim Songs(13)
Songs(1) = "Carpenter Brut - BLOOD MACHINES OST - 01 Intro.mp3"
Songs(2) = "Carpenter Brut - BLOOD MACHINES OST - 02 Blood Machines Theme.mp3"
Songs(3) = "Carpenter Brut - BLOOD MACHINES OST - 03 Attack Of The Amazons.mp3"
Songs(4) = "Carpenter Brut - BLOOD MACHINES OST - 04 The Ceremony.mp3"
Songs(5) = "Carpenter Brut - BLOOD MACHINES OST - 05 Mima.mp3"
Songs(6) = "Carpenter Brut - BLOOD MACHINES OST - 06 Souls Wreck.mp3"
Songs(7) = "Carpenter Brut - BLOOD MACHINES OST - 07 Touchdown.mp3"
Songs(8) = "Carpenter Brut - BLOOD MACHINES OST - 08 Heart Ship.mp3"
Songs(9) = "Carpenter Brut - BLOOD MACHINES OST - 09 The Last Ceremony.mp3"
Songs(10) = "Carpenter Brut - BLOOD MACHINES OST - 10 Bloody Kisses - The Swift.mp3"
Songs(11) = "Carpenter Brut - BLOOD MACHINES OST - 11 Lago's Sleep.mp3"
Songs(12) = "Carpenter Brut - BLOOD MACHINES OST - 12 Grand Final.mp3"
Songs(13) = "Carpenter Brut - BLOOD MACHINES OST - 13 Gone Now (Feat. Pencey Sloe).mp3"
```

The tick marks (`'`) at the start of a line comments it out so the important two lines at the top are just

```
dim MusicDirectory
MusicDirectory = GetMusicFolder & "\Blood Machines OST\"
```

The second line translates to `<default music folder>\Blood Machines OST\` so all the `.mp3` files need to be in `music\Blood Machines OST`. Create that directory.

The file names for each track are given in the script so copy the files into the `music\Blood Machines OST\` folder you created and make sure you get the names correct. It should look like this when you are done.

```
Blood Machines (Original 2022)
<snip>
├── music/
│   └──  Blood Machines OST
│        ├── Carpenter Brut - BLOOD MACHINES OST - 01 Intro.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 02 Blood Machines Theme.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 03 Attack Of The Amazons.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 04 The Ceremony.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 05 Mima.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 06 Souls Wreck.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 07 Touchdown.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 08 Heart Ship.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 09 The Last Ceremony.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 10 Bloody Kisses - The Swift.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 11 Lago's Sleep.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 12 Grand Final.mp3
│        ├── Carpenter Brut - BLOOD MACHINES OST - 13 Gone Now (Feat. Pencey Sloe).mp3
```

Besides the `music` subdirectory in the table folder, [VPinball supports *four* (!) more fallback paths](https://github.com/vpinball/vpinball/pull/4260/changes/38975d701a3e6023d22349bc88a0c393ccc557ff) when searching for music files that some tables still rely on:

- the absolute file path coded in the table's `.vbs` script
- the `music` folder in a subdirectory of the application's directory
- the table folder (e.g. `.mp3` files in `Blood Machines (Original 2022)`),
- the 'music' folder of a default install (e.g. `.mp3` files in `C:\Visual Pinball\music` on Windows, `~/.vpinball/music` on other platforms)

### The `pinmame` Subdirectory

The `pinmame` subdirectory is the second most important folder in the table directory structure.

```
Table Name (Manufacturer Year)/
├── pinmame/
│   ├── roms/
│   │   ├── xxx.zip
│   │   └── yyy.zip
│   ├── nvram/
│   │   ├── xxx.nv
│   │   └── yyy.nv
│   ├── cfg/
│   │   ├── default.cfg
│   │   ├── xxx.cfg
│   │   └── yyy.cfg
│   ├── altcolor/
│   │   ├── xxx.zip
│   │   └── yyy.zip
│   └── alias.txt
```

Tables that are recreations of real machines use [PinMAME](https://github.com/vpinball/pinmame) to emulate the electronic hardware and run the same code as the originals. If you are familiar with [MAME](https://www.mamedev.org/), PinMAME is the pinball equivalent. PinMAME is in fact built as an add-on to the historic MAME 0.76 source code.

<a name="roms"></a>
#### The `pinmame/roms` Subdirectory

> [!NOTE]
> One of the most common VPinball questions is "where do my ROMs go?" They go into this directory.
>
> Missing ROMs are also the #1 cause of new VPinball users finding that some tables work and some tables don't. The ones that don't work end up being PinMAME-based tables (those that require ROMs to emulate the original hardware) that either don't have the ROMs  installed or have them in the wrong spot.

The `roms` subdirectory within `pinmame` contains the emulated machine's original program code in `.zip` format. VPinball *does not ship with ROMs* so you'll need to track them down for yourself. Thankfully, the [Virtual Pinball Spreadsheet](https://virtualpinballspreadsheet.github.io/) will often provide a link to a table's ROM, often from sites like VPUniverse, VPForums, and Archive.org.

Generally speaking, there is one zipped ROM file per table unless you have [specified an alias](#aliastxt). The name of the ROM is *completely unrelated* to the name of the table. For example, [Black Knight 2000 (Williams 1989)](https://virtualpinballspreadsheet.github.io/games?game=8ND2ag4u) has a VPX file named something like `Black Knight 2000 (Williams 1989) w VR Room v2.0.2.vpx` and a ROM named `bk2k_l4.zip`.

<a name="missingroms"></a>
*If a PinMAME-based game is not running after repeated attempts*, chances are VPinball can't find the correct ROMs. In the case of Black Knight, VPinball will display the message `Failed to start emulation of rom 'bk2k_l4'` on the playfield display and the table will appear frozen. The `vpinball.log` file in the [config directory](#configdir) will also show `NOT FOUND` messages like these:
```
2026-09-06 14:01:14.481 ERROR [33755] [PinMAME:PinMAME::OnLogMessage@235] display_rom_load_results():
bk2k_u26.l4  NOT FOUND
bk2k_u27.l4  NOT FOUND
bk2k_u21.l1  NOT FOUND
bk2k_u22.l1  NOT FOUND
SOUND WAS DISABLED DUE TO PROBLEMS WITH SOUND ROMS
ERROR: required files are missing, the game cannot be run.
```

If a PinMAME-based table freezes the first time you try to run it but works fine on subsequent runs, that is expect behavior as discussed in [the NVRAM section](#the-pinmamenvram-subdirectory).

> [!IMPORTANT]
> **Never** unzip the ROM files! VPinball expects to find them zipped and won't be able to find them otherwise. For the same reason, **never** rename the ROM files: the ROM file name is specified within the PinMAME source code and can't be user-specified.

#### The `pinmame/nvram` Subdirectory

PinMAME emulation of the real machine's hardware includes that of any non-volatile RAM (NVRAM) in that machine as required. The `nvram` subdirectory within `pinmame` then contains a file representing that data across runs. This type of data includes service menu settings, high scores, number of credits, etc.

The name of the file will be the same as that of the ROM but with an `.nv` extension. Using [Black Knight 2000 (Williams 1989)](https://virtualpinballspreadsheet.github.io/games?game=8ND2ag4u), as an example, VPinball will require a ROM named `bk2k_l4.zip` and will create a file in the `nvram` subdirectory named `bk2k_l4.nv`. There is one `.nv` file per table unless you have [specified an alias](#aliastxt). **With some important exceptions discussed below, VPinball manages this file for you automatically so just let it do its thing and don't worry about it. Deleting the file effectively resets the machine to factory defaults.

> [!IMPORTANT]
> The first time you run many PinMAME-based tables, VPinball will lock up as soon as the main playfield is displayed because the `.nv` NVRAM file did not exist. Exit VPinball and try the table again. VPinball should create a default `.nv` file in the `nvram` subdirectory that allows it to start up successfully the second time. If VPinball locks up every time, [you might not have the ROMS installed correctly](#missingroms).

Some machines require you to provide a preinitialized `.nv` file in the `nvram` folder or they will not accept coins. These machines include:

- Bally 103 & 6803 MPU-based machines
- Gottlieb System 3 Machines
- Some machines from Inder, Mr. Game, and Spinball S.A.L.

A complete archive of preinitialized NVRAM files is available [at this link](files/bally_6803_gts3_nvram.zip). Place the appropriate `.nv` file in the `pinmame/nvram` subdirectory, overwriting any existing file if necessary. Credit to [@destruk from VPForums](https://www.vpforums.org/index.php?app=downloads&showfile=1362), the original source of this file that includes:

| **Gottlieb System 3** | **Bally 6803** |
| :--- | :--- |
| Barb Wire | Atlantis |
| Bell Ringer | Black Belt |
| Big Hurt | Blackwater 100 |
| Cactus Jack | City Slicker |
| Car Hop | Dungeons & Dragons |
| Carribean Cruise | Escape from the Lost World |
| Class of 1812 | Hardbody |
| Cue Ball Wizard | Heavy Metal Meltdown |
| Deadly Weapon | MotorDome |
| Freddy: A Nightmare on Elm Street | Party Animal |
| Gladiators | Special Force |
| Hoops | Strange Science |
| Lights, Camera, Action | Truck Stop |
| machinaZOIS Virtual Training Center |  |
| Mario Andretti | **Bally MPU-133** |
| Nudge It | Midnight Marauders |
| Operation Thunder |  |
| Rescue 911 | **Inder** |
| Shaq Attaq | Bushido (plus alternate A) |
| Silver Slugger |  |
| Stargate (Original plus V.1 to V.4) | **Mr. Game** |
| Street Fighter 2 & V2 | Dakar |
| Super Mario Brothers plus Mushroom World | Motor Show |
| Surf'n Safari | World Cup 90 |
| Teed Off |  |
| Title Fight | **Spinball S.A.L.** |
| Vegas | Mach 2 |
| Waterworld | Jolly Park |
| Wipeout |  |
| World Challenge Soccer |  |

#### The `pinmame/cfg` Subdirectory

TODO

<a name="altcolor"></a>
#### The `pinmame/altcolor` Subdirectory

TODO

#### The `pinmame/altsound` Subdirectory

The `pinmame/altsound` directory is a fallback to the `altsound` directory inside the table folder. See [the `altsound` section](#altsound) for details on how to get Altsound working in general. If for whatever reason you choose to store your Altsound files in the `pinmame\altsound` folder instead of the `altsound` folder, the example for [Terminator 2 - Judgement Day](https://vpuniverse.com/files/file/8179-terminator-2-williams-1991-g5k/) given in [the altsound section](#altsound) would look like this:

```
Terminator 2 - Judgement Day (Williams 1991)
├── Terminator 2 (Williams 1991) g5k 1.25.vpx
└── pinmame
    └── altsound/
        └── t2_l8/
            ├── 0x0002-wait_1.ogg
            ├── 0x0003-1_ball_lock.ogg
            ├── 0x0004-multiball_restart_discount.ogg
            ├── <snip>
... any other files ...
```

The choice of `pinmame/altsound` vs just `altsound` is up to you, but the latter is *probably* the better option. The `pinmame/altsound` location is a fallback directory and there is a chance that support for it could be removed in the future.

<a name="aliastxt"></a>
#### The `pinmame/alias.txt` File

> [!NOTE]
> The multi-line `vpmalias.txt` file that was supported in VPX 10.8.0 that used a separate VPinmame install is no longer supported by the newer "Standalone" versions of VPinball that use the built in libpinmame plugin. `vpmalias.txt` has been replaced by this per-table folder single-line `alias.txt` version described here ([Reference](https://github.com/vpinball/vpinball/issues/3911#issuecomment-5559230492)). Tables that automated the addition of an entry to the `vpmalias.txt` file like [Mass Effect Version 1.0.7](https://vpuniverse.com/files/file/31142-mass-effect/) won't work unless you manually create the `alias.txt` file yourself. Tables like [Godzilla Limited Edition Dual Table Pup](https://vpuniverse.com/files/file/19062-godzilla-limited-edition-dual-table-pup-marty02/) that instructed manual addtions to `vpmalias.txt` must also be adjusted accordingly.

The `alias.txt` file within the `pinmame` directory is used if you want to use the same ROM with different settings for different tables. But why would you want to do this? A prime example is the table [Mass Effect](https://vpuniverse.com/files/file/31142-mass-effect/). Mass Effect is a reskin of JP Salas' [Attack from Mars](https://www.vpforums.org/index.php?app=downloads&showfile=11603) and both of them use a ROM named `afm_113b`. The problem is that any changes to the [NVRAM](#the-pinmamenvram-subdirectory) or [Config](#the-pinmamecfg-subdirectory) settings on one table could in some cases interfere with the other table.

To work around this, Mass Effect's table script specifies a ROM named `afm_113b_me` that *doesn't actually exist*. Instead it depends on an `alias.txt` file with this single line in it:

```
afm_113b_me,afm_113b
```

When Mass Effect runs, VPinball will see that it asks for the `afm_113b_me` ROM but it will provide the game with the real `afm_113b` ROM instead. Also, VPinball will respect the original `afm_113b_me` ROM name when it comes to NVRAM and Config directories so that the two tables won't interfere with each other's settings.

<a name="pup"></a>
### The `pupvideos` Subdirectory

TODO

### The `scripts` Subdirectory

If a table contains multiple `.vbs` scripts, the ones external to the table's `.vpx` file go into this directory. Filenames of these additional scripts are left up to the table creators.

```
Table Name (Manufacturer Year)/
<snip>
├── scripts/
│   └── ...
```

One use case for a table using multiple `.vbs` scripts is source control during table development. A barebones script lives inside the VPX file (or an extracted vpx directory) and the full table script lives in the `scripts` directory. If the script changes, the VPX file doesn't need to change and vice versa. The script can also be broken up structurally into multiple files within that directory (or subdirectories). Most creators nowadays combine these scripts when the table is released so everything ends up in the table's main `.vpx` file. As a result, tables with scripts external to the `.vpx` file are relatively rare.

To manage tables that have additional scripts in the the downloaded `.zip` file, you will need to:
- download the table and extract it into its directory
- create the `scripts` folder within the table directory
- move any separate scripts to the `scripts` folder

Let's look at an example using [Airborne Avenger (Atari 1977) 1.00](https://www.vpforums.org/index.php?app=downloads&showfile=17001). The `.zip` contains the files `Airborne Avenger (Atari 1977) V1.00.vpx` and `Atari1b.vbs`. You'll also need to download [the ROM file](https://vpuniverse.com/files/file/1160-airborne-avenger/) and [place it appropriately in the table directory](#roms) as well. When you're done, a minimal setup will look like this:

```
Airborne Avenger (Atari 1977)/
├── Airborne Avenger (Atari 1977) V1.00.vpx
├── pinmame/
│   ├── roms/
│   │   ├── aavenger.zip
├── scripts/
│   └── Atari1b.vbs
```

Having said all that, VPinball supports a fallback (at least for now) where extra scripts can be placed alongside the `.vpx` file in the main table directory. So this works too, but it is probably best to put `Atari1b.vbs` in the `scripts` folder in case the fallback path is removed in the future.

```
Airborne Avenger (Atari 1977)/
├── Airborne Avenger (Atari 1977) V1.00.vpx
├── Atari1b.vbs
├── pinmame/
│   ├── roms/
│   │   ├── aavenger.zip
```

<a name="serum"></a>
### The `serum` DMD Colorization Subdirectory
VPinball supports a number of DMD colorization schemes that bring multiple colors to what were originally monochromatic displays. Serum is the newest of the three possible DMD colorization schemes besides the open [VNI](#vni) format and the closed `PAC` format and brings numerous advantages over the other two. Serum is:
- completely open source with no license keys required, unlike the PAC format
- actively developed
- 65K color support
- low in memory usage (when using the compressed `.cromc` format vs the original `.crz` format) [Reference](https://vpuniverse.com/forums/topic/14058-serum-has-swapped-to-cromc-files-why/)

This snippet from the [file layout tree](#tree) shows the Serum file locations expected by the latest version of VPinball:

```
Table Name (Manufacturer Year)/
├── serum/
    └── xxx/
        └── xxx.crz (or .cromc)
```

Let's work through an example of installing a Serum colorization file for [AC/DC Luci](https://vpuniverse.com/files/file/12471-acdc-luci-stern-2013-vpw-mod/).

- Ensure you have Serum Plugin support enabled within VPinball: `F12` -> `Plugin Settings` -> `Serum` -> Enable -> Save changes -> Save globally
- Assuming you already have the table itself working, create a `serum` directory within the AC/DC Luci table directory
- AC/DC's ROM is named `acd_170h` so create a subdirectory of that name within the `serum` directory
- Head over to the [Virtual Pinball Spreadsheet](https://virtualpinballspreadsheet.github.io/) and search for "AC/DC Luci Premium". Select the table found in the search result
- Scroll down to the "Colored Roms" section of the page and you should see a link to the Serum file `acd_170h.cROMc` on VPU. Click that link to be redirected

![AC/DC Serum link](img/general/ACDC_SerumLink.jpg)

- Download [the file from VPUniverse](https://vpuniverse.com/files/file/17697-acdc-stern-2012-sd-65k-colors/) and save it to the `serum/acd_170h` directory you created earlier

When you're done, your table directory should look something like this:

```
AC-DC LUCI Premium VR (Stern 2013)
├── AC-DC LUCI Premium VR (Stern 2013) v1.1.3.vpx
└── serum/
    └── acd_170h/
        └── acd_170h.cromc
... any other files ...
```

After running through these steps, give the table a try. VPinball should automatically pick up the files in the `serum` directory and you should be greeted with a colorized DMD display.

![AC/DC Luci Colorized DMD via Serum](https://vpuniverse.com/screenshots/monthly_2023_12/youshookme.gif.15d3e7b211687dde35001631f54d3741.gif)

VPinball *also* support a fallback location for Serum files in `pinmame/altcolor` at time of writing *but* this may break in the future if fallback support is removed.

```
AC-DC LUCI Premium VR (Stern 2013)
├── AC-DC LUCI Premium VR (Stern 2013) v1.1.3.vpx
├── pinmame/
    └── altcolor/
        └── acd_170h/
            └── acd_170h.cromc
... any other files ...
```

### The `<Table Name.UltraDMD>` Subdirectory

This subdirectory contains any FlexDMD or UltraDMD content that the table might include. **Note**: its name is directly defined in the table script and *not* necessarily the same as the name of the table file.

```
Table Name (Manufacturer Year)/
├── Table Name.UltraDMD/
│   └── ...
```

Let's take [America's Most Haunted](https://vpuniverse.com/files/file/27073-americas-most-haunted-nfozzy/) as an example. Downloading the table and opening the `.zip` file shows it contains a directory `America's Most Haunted.UltraDMD` folder containing 667 (!) files.

![America's Most Haunted .zip Archive](img/general/HauntedArchive.jpg)

Note that the directory name is different from both the `.zip` archive name `America's Most Haunted (Spooky Pinball 2014) LW 1.0.1.zip` and the table name `America's Most Haunted (Spooky Pinball 2014) LW.vpx`. The game's `.vbs` script is coded to look for the specific name `America's Most Haunted.UltraDMD` so it finds it just fine. So all you have to do is extract the archive as-is into the table folder and leave the directory name `America's Most Haunted.UltraDMD` alone.

When you're done, you should have something that looks like this:

```
America's Most Haunted (Spooky Pinball 2014)/
├── America's Most Haunted (Spooky Pinball 2014) LW.vpx
<snip PinMAME & music directories plus other ancillary files>
├── America's Most Haunted.UltraDMD/
│   ├── AB1.gif
|   ├── AB2.gif
|   ├── ...
```

### The `user` Subdirectory

When a `.vbs` table script needs to store information of some kind, it ends up in this directory. This *does not* include values written to NVRAM via PinMAME.

```
Table Name (Manufacturer Year)/
├── user/
│   └── ...
```

The `user` directory sees a variety of uses including:
- storing settings that would have been originally written to the Windows registry in VPX 10.8.0 and before. Now that VPinball is cross-platform, VPX saves the values to a `VPReg.ini` text file instead for both PinMAME (e.g. [Tales of the Arabian Nights (Williams 1996)](https://virtualpinballspreadsheet.github.io/games?game=3CvHz8Fa)) and non-PinMAME based tables (e.g. [Big Trouble in Little China (Original 2026)](https://virtualpinballspreadsheet.github.io/games?game=njaR7FTf1J)).
- storing settings and high score information on original (non-PinMAME) based tables like [SpongeBob's Bikini Bottom](https://virtualpinballspreadsheet.github.io/games?game=OgtWKSmg). Filenames are left up to the table creators.
- storing LUT values (e.g. [KISS (Stern 2015)](https://virtualpinballspreadsheet.github.io/games?game=_dOxi60nms)).

The contents of the `user` directory are completely managed by VPinball so you don't need to worry about it.

<a name="vni"></a>
### The `vni` DMD Colorization Subdirectory

As discussed in the section on [Serum](#serum),VPinball supports a number of DMD colorization schemes that bring multiple colors to what were originally monochromatic displays. VNI is an older method originally designed for the [Pin2DMD project](https://pin2dmd.com) that delivered a full color LED DMD controller for real and virtual pinball machines. The VNI approach always requires two files: a `.pal` file and a `.vni` file. We won't talk much more about the format on this page because the wiki has [a dedicated section on the Altcolor page](Altcolor#vni-plugin) dedicated to it and all of the openly available tables it supports.

This snippet from the [file layout tree](#tree) shows the file locations expected by the latest version of VPinball:

```
Table Name (Manufacturer Year)/
└── vni/
    └── xxx/
        ├── xxx.pal
        └── xxx.vni
```

The trick is that you'll often find VNI colorization files as `pin2dmd.pal` and `pin2dmd.vni` so some renaming may be in order for some tables. An example of this is [Monster Bash (Williams 1998) VPWmod](https://vpuniverse.com/files/file/9091-monster-bash-williams-1998-vpwmod/). Let's use that table as an example.

- Ensure you have VNI Plugin support enabled within VPinball: `F12` -> `Plugin Settings` -> `VNI` -> Enable -> Save changes -> Save globally
- Assuming you already have the table itself working, create a `vni` directory within the Monster Bash table directory
- Monster Bash's ROM is named `mb_106b` so create a subdirectory of that name within the `vni` directory
- Head over to the wiki's [VNI Plugin section on the Altcolor page](Altcolor#tested-pal--vni-combinations) and click on [Monster Bash](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/mb_106b/mb_106b/). Save the `pin2dmd.pal` and the `pin2dmd.vni` files to the `vni/mb106_b` directory
- rename `pin2dmd.pal` to `mb106_b.pal` (skip this step if the file for your table is already named after the ROM)
- rename `pin2dmd.vni` to `mb106_b.vni` (skip this step if the file for your table is already named after the ROM)

When you're done, your table directory should look something like this:

```
Monster Bash (Williams 1998)
├── Monster Bash (Williams 1998) VPWmod v1.0.vpx
└── vni/
    └── mb_106b/
        ├── mb_106b.pal
        └── mb_106b.vni
... any other files ...
```

After running through these steps, give the table a try. VPinball should automatically pick up the files in the `vni` directory and you should be greeted with a colorized DMD display.

![Monster Bash Colorized DMD via VNI](https://github.com/user-attachments/assets/e35582fe-89a4-4134-8c5c-916581029f3c)

Having said all that, VPinball *does* support `pin2dmd` file names at time of writing *but* this may break in the future if fallback support is removed.

```
Monster Bash (Williams 1998)
├── Monster Bash (Williams 1998) VPWmod v1.0.vpx
└── vni/
    └── mb_106b/
        ├── pin2dmd.pal
        └── pin2dmd.vni
... any other files ...
```

Ditto this layout...

```
Monster Bash (Williams 1998)
├── Monster Bash (Williams 1998) VPWmod v1.0.vpx
├── pinmame/
    └── altcolor/
        └── mb_106b/
            ├── mb_106b.pal
            └── mb_106b.vni
... any other files ...
```

... and this one

```
Monster Bash (Williams 1998)
├── Monster Bash (Williams 1998) VPWmod v1.0.vpx
├── pinmame/
    └── altcolor/
        └── mb_106b/
            └── pin2dmd.pal
            └── pin2dmd.vni
... any other files ...
```