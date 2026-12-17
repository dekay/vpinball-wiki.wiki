<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

## Table of Contents
- [Troubleshooting](#Troubleshooting)
  - [Ball Stutter or Low FPS Issues](#ball-stutter-or-low-fps-issues)
- [General Fixes](#general-fixes)
  - [Some Tables Lock Up After The Main Playfield is Displayed](#some-tables-lock-up-after-the-main-playfield-is-displayed)
  - [Some Tables Lock Up a Moment After The Main Playfield is Displayed](#some-tables-lock-up-a-moment-after-the-main-playfield-is-displayed)
  - [Sound Doesn't Work on Some Tables](#sound-doesnt-work-on-some-tables)
  - [A Few Tables Won't Accept Coins](#a-few-tables-wont-accept-coins)
  - [Some Tables Have Missing or Incorrect Fonts for the PUP / DMD Display](#some-tables-have-missing-or-incorrect-fonts-for-the-pup--dmd-display)
- [Table Specific Fixes](#table-specific-fixes)
  - [AC/DC Luci Various Issues Audio](#acdc-luci-various-issues)
  - [Firepower Sounds Replaced by Bells and Chimes](#firepower-sounds-replaced-by-bells-and-chimes)
  - [Theatre of Magic U22 Error](#theatre-of-magic-u22-error)
- [Performance Optimizations](#performance-optimizations)
  - [AI Optimized Table Scripts](#ai-optimized-table-scripts)
  - [Texture Caching](#texture-caching)
  - [`.vpx` File Size Optimizations](#vpx-file-size-optimizations)

## Troubleshooting

### General Tips

<a name="logfile"></a>
The `vpinball.log` file is your best friend when it comes to general troubleshooting. Start there whenever you're trying to diagnose a problem. The log file itself is [discussed here](File-Layout#the-vpinballlog-file) and [it can be found here](File-Layout#vpinballs-structure) with the other VPinball configuration files. If you are using [DOF](DOF-%E2%80%90-The-Direct-Output-Framework), it also generates a log file named `DirectOutput.log` that can be found within the `directoutputconfig` folder of the [Configuration directory](File-Layout#configlocation) on your system.

<a name="deleteyourini"></a>
If you are having a strange problem that nobody else seems to have and you just can't figure it out, try deleting your `VPinballX.ini` file [located here](File-Layout#vpinballs-structure) after making a backup. A missing, stale, or bad value can creep into this file now and then, causing weird behavior.

The usual PC troubleshooting steps also apply: reboot your PC in case a new update is causing problems, check that you've excluded your VPinball-related directories in Windows Defender or other virus scanner you might be using, etc.

## Ball Stutter or Low FPS Issues

> [!IMPORTANT]
> This page is still a work in progress. A more detailed writeup is provided in [this gist by jsm174](https://gist.github.com/jsm174/5604368e884becd1c89875baefd1cef0)

### Recommended Settings

These are the recommended settings for a number of different setups. Use this as a starting point for getting the most out of VPinball. 

> [!TIP]
> Setting the `Playfield Display Settings` -> `Display Mode` to `Borderless Fullscreen` (the default) has less latency than setting it to `Windowed`. @Dioskilos [mentioned on Discord](https://discord.com/channels/652274650524418078/701756448887144499/1582874394085163030) that their real world measurements showed substantial reductions in flipper latency when set up this way in their cabinet.

| Platform / GPU | Backend | Synchronization | Max. Prerendered Frames | Notes |
|---|---|---|---|---|
| Windows 11, NVIDIA, single screen | Default (Direct3D 12) | Frame Pacing | 1 | |
| Windows, NVIDIA, **several screens with G-Sync or G-SYNC Compatible** | **Direct3D 11** or **Vulkan** | Frame Pacing | 1 | Direct3D 12 can drop to ~60 fps in this setup. See below](#nvidiasettings)|
| Windows 11, AMD / Intel | Default | Frame Pacing | 1 | |
| Windows 10, multi-screen with different refresh rates | any | Frame Pacing | 1 | may be capped at the slower screen's rate, see below |
| Linux, NVIDIA (proprietary driver) | Default (Vulkan) | Frame Pacing | 1 | |
| Linux, **AMD / Intel (Mesa)**, Wayland | Default (Vulkan) | Frame Pacing | **2** | [**Read this**](Linux#setting-up-frame-pacing-important) for additional setup required for smooth play; on older builds use Vertical Sync instead |
| Linux, **AMD / Intel / NVK (Mesa)**, Wayland | Default (Vulkan) | Frame Pacing | **2** | [**Read this**](Linux#setting-up-frame-pacing-important) |
| macOS | Metal (default) | Frame Pacing | 1 | Some people have issues with playfields locked to 60 fps with multiple screens. Issue under investigation |

**Note**: At time of writing, VPinball [does not support rendering ancillary windows on a second GPU](https://github.com/vpinball/vpinball/issues/4727)

**Also check your GPU driver settings.** VPX should be in charge of syncing. In the Nvidia app or Nvidia Control Panel, `Vertical Sync` should be `Use the 3D application setting` (the default). If it's forced off, Frame Pacing can't hold the playfield to the refresh rate: one cabinet went to 350 fps on a 120 Hz screen.

> [!TIP]
> Don't be afraid to experiment with different settings, especially when it comes to your choice of backend on Windows.

<a name="nvidiasettings"></a>


Are you on Windows and using an Nvidia GPU? Try going in to the Nvidia 3D settings and ensure that `Monitor Technology` is set to `Fixed Refresh` and **not** `Gsync compatible`. The `Vertical sync` setting set to `On` also seems to help but the former setting is the key. ([ Discord reference](https://discord.com/channels/652274650524418078/1076655472846831667/1578741076561363085).

TODO FINISH

## General Fixes

These are general fixes that might apply to a large number of tables.

### Some Tables Lock Up After The Main Playfield is Displayed

You are probably missing the ROMs that some tables require to run properly. This is the #1 problem users new to VPinball run in to. See [this page](File-Layout#the-pinmameroms-subdirectory) for everything you need to know about finding and installing ROMs for your tables.

### Some Tables Lock Up a Moment After The Main Playfield is Displayed

You might have seen `Factory Settings Restored` and `Bookkeeping Totals Cleared` on the DMD display just before it locked up. This is expected behavior. Some tables create a Nonvolatile RAM (NVRAM) file on first run and hang at this point.

The solution is simply to exit VPinball and restart the table. The table will pick up the NVRAM file created on first run and play normally after that. Examples of tables that do this are Medieval Madness, The Addams Family, and Terminator 2. See [this writeup on NVRAM](File-Layout#the-pinmamenvram-subdirectory) for more details.

### Sound Doesn't Work on Some Tables

You are probably missing the Sound ROMs used by some PinMAME based tables, especially those that use sampled audio *and* call up a bugfixed ROM instead of the ROM that shipped with the original release of the table. [White Water (Williams 1993)](https://virtualpinballspreadsheet.github.io/games?game=LJRH3fKk) is a classic example of this, and whether you run into this problem depends on where you got your ROM from and how they are stored on your system.

Check out [this wiki page](Sound#missing-sound-in-some-tables) for the fix.

### A Few Tables Won't Accept Coins

In contrast to the above, some tables require you to provide a preinitialized `.nv` file in the table's `nvram` folder or they will not accept coins but seem fine otherwise. These machines include some early Bally and Gottlieb systems along with a few others. See [this writeup on NVRAM](File-Layout#the-pinmamenvram-subdirectory) for a complete archive of preinitialized NVRAM files, how to install them, and what tables require this in the first place.

### Some Tables Have Missing or Incorrect Fonts for the PUP / DMD Display

You are probably missing a font file. Check the [vpinball.log file](#logfile) for font related messages. If VPinball can't find the DMD font it is looking for, it will fall back to the open source Liberation Sans Regular font. If the PUP font cannot be found, you might not see any text at all.

The fix for DMD's is to track down the missing font and install it alongside the `.vpx` table file. A common font used for DMD's is  `Digital-7Italic-Italic.ttf` that [you can download from dafont.com](https://www.dafont.com/digital-7.font). That font installed for [Spongebob's Bikini Bottom](https://virtualpinballspreadsheet.github.io/games?game=OgtWKSmg) will look like this:

```
SpongeBob's Bikini Bottom (Original 2021)
├── Digital-7Italic-Italic.ttf
├── SpongeBob's Bikini Bottom Pinball VPW 2.1.vpx
├── <snip other files>
```

You'll need to go through a similar exercise for PUP. Generally speaking, they will often go into a dedicated `fonts` subfolder within the `pupvideos` folder in [the 10.8.1+ file layout scheme](File-Layout#the-pupvideos-subdirectory) like so:

```
Table Name (Manufacturer Year)/
├── Table file v1.1.vpx
├── pupvideos/
│   └── fonts/
│       ├── <font1.ttf>
│       ├── <font2.ttf>
│       └── <snip other fonts>
├── <snip other files>
```

## Table Specific Fixes

### AC/DC Luci Various Issues

> [!Important]
> [Version 1.3 of this table has been released](https://vpuniverse.com/files/file/12471-acdc-luci-stern-2013-vpw-mod) that should fix all known issues that were present in Version 1.1.3. The information below will be kept around until these fixes have been verified.

There is a strange buzzing sound on this table when using SSF that @yacuthulluzan on [the VPUniverse Forums](https://vpuniverse.com/files/file/12471-acdc-luci-stern-2013-vpw-mod/page/7/?tab=comments#findComment-74597) tracked down to the `Relay_Flash_Off.wav` and `Relay_Flash_On.wav` audio samples. 

If you are on Windows, you can open the Sound Manager in the editor with `F2`, delete the two samples, and save the file.

Another way to do fix this on any OS is to comment them out in the `.vbs` file using the `'` mark at the start of each line where they are called up:

```
Sub Sound_Flash_Relay(toggle, obj)
    Select Case toggle
        Case 1
            ' PlaySoundAtLevelStatic ("Relay_Flash_On"), 0.025*RelayFlashSoundLevel, obj
        Case 0
            ' PlaySoundAtLevelStatic ("Relay_Flash_Off"), 0.025*RelayFlashSoundLevel, obj
    End Select
End Sub
```

The edited script should keep the identical name to the `.vpx` file with only the extensions different. Save the script in the same directory as the table and VPX will preferentially use this "sidecar script" as discussed [here](File-Layout#the-vbs-sidecar-script). That link also documents how to extract the script for editing in the first place

As user @tjaf [pointed out](https://vpuniverse.com/files/file/12471-acdc-luci-stern-2013-vpw-mod/page/7/?tab=comments#findComment-74691), "it is odd because playing those sounds in the sounds manager, they sound just fine and nothing like the buzz I hear during gameplay."

### Firepower Sounds Replaced by Bells and Chimes

Firepower has two DIP switches for setting up its sound configuration. What you almost certainly want are the awesome "Defender-like" sound effects playing in the background. If you hear bells and chimes instead, enable `Sound - DIP 1` and `Sound - DIP 2` from within the LiveUI via `Table` -> `Table Options`. 

References: [this VPForums post](https://www.vpforums.org/index.php?showtopic=52143) and [this Github issue](https://github.com/vpinball/vpinball/issues/4722).

### Theatre of Magic U22 Error

Theatre of Magic reports the error

```INCORRECT U22 FOR THIS GAME```

[This is a known issue](https://vpuniverse.com/forums/topic/9390-theatre-of-magic-tables-not-running-rom-problem/#findComment-75800) for the `tom_14hb` ROM used by this table.

The easiest fix is to enable `Cheat Mode` in the PinMAME Plugin settings from the LiveUI to disable the ROM check that causes the issue. There are no downsides to having `Cheat Mode` enabled so it is safe to save this change globally for all tables.

![Cheat Mode in PinMAME Plugin](img/general/EnableCheats.jpg)

Alternatively, [you can run the `tom_13` ROM instead](https://www.vpforums.org/index.php?app=downloads&showfile=5538)) by editing the tables `.vbs` script to use that ROM. This is defined around Line 200 and would end up looking like this.

```
Const cGameName = "tom_13" '1.3x arcade rom - with credits
```

The edited script should keep the identical name to the `.vpx` file with only the extensions different. Save the script in the same directory as the table and VPX will preferentially use this "sidecar script" as discussed [here](File-Layout#the-vbs-sidecar-script). That link also documents how to extract the script for editing in the first place.

## Performance Optimizations

### AI Optimized Table Scripts

@RomKnight on Rudy's Arcade Discord server maintains a set of VPX scripts optimized with AI in the `#table-script-optimizations-fixes` channel. These scripts [can be downloaded from their Dropbox](https://www.dropbox.com/scl/fo/zn2sq3lcm2ygds4ai7xcb/AFolCkHwFXKDx_kxm10mOeA?rlkey=lyaj3304fkirm6ryvlva73x6u&st=2yh1ya5j&e=1&dl=0) (no Dropbox account required). @RomKnight adds files to that folder as he goes so check in for new ones every now and then.

From their pinned post in that channel.

> - Some are completely redone.
> - I think I did a 2nd pass on all that were  done by @r2z2. and that you can find in the pinned messages in this channel. But I don't keep track. If it is works for me in VR it should be "good to go" as far as I'm concerned.
> - You should be able to find the tables by the name... If you don't, you need access to other discord channels.
these were only tested in VR and cabinet modes.
> - Some have a few tweaks of my own
> - If there are changes, it is for VR quality of life.
> - I changed a lot of tables to have F12 menu, others I just added options into existing F12 Menu. But probably all of the tables still have options hardcoded in the script so you should look for them
> - FSS users, you're on your own. But here's a tip:  If something that should be on the screen isn't, it was probably, moved UP in the GUI so, scroll up, select the objects and move them down... a lot.

For each game you're interested in, extract the optimized script and install it as a "sidecar" script next to the original table file [as discussed here](File-Layout#the-vbs-sidecar-script).

These optimizations maintain the original table's gameplay and work by moving complex calculations outside of hot loops, pre-building strings outside of loops, precomputing constant expressions once, etc.

### Texture Caching

The `Graphics Settings` menu in VPinball's LiveUI lets VPinball build a texture cache upon first run of the table that is reused on subsequent runs. It is *especially* useful on mobile and handheld devices where VRAM is limited but it benefits all platforms.

![Compress Textures Option](img/general/CompressTextures.jpg)

The downside to this option is storage space. This varies by table but here are a couple of examples:
- AC/DC Luci has a `.vpx` file size of 145 MB and a cache size of 105 MB.
- Spongebob Squarepants Bikini Bottom has a `.vpx` file size of 244 MB and a cache size of 172 MB.

This option is enabled by default so turn it off and delete the `cache` folder in each table directory if you need the space and can take the hit in performance.

### `.vpx` File Size Optimizations

> [!TIP]
> As of 2026,11-19, VPX 10.9 development version adds a 'Audit & Fix' dialog to detect errors and quirks, and that can also re-encode images and sounds/music, so that shipped table versions can be semi-automatically optimized to use less storage:  non-WebP, non-EXR, non-Opus files get converted to these formats if its worth it, at reasonable conversion quality (i.e. trying to roughly match the original quality, but at more efficient compression)

[VPXTool](https://github.com/francisdb/vpxtool) is a cross-platform utility for VPinball with a wide range of capabilities  you can discover by running `vpxtool --help` from the command line. One of its features is its `optimize` command that can compact a `.vpx` file by dropping unused embedded fonts, converting image and sound files to more compact formats, etc. The [vpxtool docs for this command](https://github.com/francisdb/vpxtool#shrinking-a-table) are extensive so be sure to check those out, but here are just a few examples.

- `vpxtool optimize table.vpx`: perform a common set of optimizations that maintain compatibility with VPX 10.8.0
- `vpxtool optimize --mono --flac table.vpx`: compress playfield sounds to mono and use the lossless FLAC format for better compression. This is a good one as stereo playfield sources are always converted to mono anyway in VPX 10.8.1+. VPX then mixes the left and right channels itself to appropriately place the sound on the playfield. Backglass stereo audio is always preserved.
- `vpxtool optimize --max-image-size=768 table.vpx`: resize larger images and textures to a maximum width of 768 pixels (or whatever size you wish). This is especially useful on mobile devices with limited VRAM.

Optimizing `.vpx` file sizes is also a good way to help offset the increase in storage space you'll need if you are using [texture caching](#texture-caching).