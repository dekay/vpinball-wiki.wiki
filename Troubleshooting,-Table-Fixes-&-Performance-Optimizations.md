<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

## Table of Contents
- [Troubleshooting](#Troubleshooting)
  - [Ball Stutter or Low FPS Issues](#ball-stutter-or-low-fps-issues)
    - [Available Settings](#available-settings)
    - [Recommended Settings](#recommended-settings)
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

### Ball Stutter or Low FPS Issues

#### Available Settings

VPinball supports a vast array of different hardware and software setups: cabinet vs desktop vs mobile, Windows vs Linux vs Mac, one screen vs two vs three, Direct3D 11 / 12 / vs Vulkan vs Metal, Gsync vs Freesync vs fixed rate monitors in different combinations, etc etc etc. Given that, you'll want to pick the display settings that will give you the highest framerate and the lowest lag possible for your setup. 

The key knobs that you have available to tweak are:

| Setting | ini key | Values | Default |
|:---|:---|:---|:---|
| Display Synchronization | `SyncMode` | `0` - No Sync<br>`1` - Vertical Sync<br>`2` - Adaptive Sync<br>`3` - Frame Pacing | `3` - Frame Pacing |
| Max. Prerendered Frames | `MaxPrerenderedFrames` | `1`, `2`, or `3` | `1` |
| Graphics Backend | `GfxBackend` | `Default`<br>`Direct3D11`<br>`Direct3D12`<br>`Vulkan`<br>`OpenGL` (Windows)<br>`Metal` (macOS) | `Default`, which is:<br>- `Direct3D11` on Windows<br>- `Vulkan` on Linux<br>- `Metal` on macOS |
| Limit Framerate | `MaxFramerate` | `-1` = the display's refresh rate | `-1` |
| Playfield Display<br>Mode | `PlayfieldFullScreen` | `0` = `Windowed`<br>`1` = `Borderless Fullscreen` | `1` - Borderless Fullscreen |

All of these are in the in-game Video options, or under `[Player]` in the `VPinballX.ini` file

##### Display Synchronization

The two synchronization modes of choice are `Frame Pacing` and `Vertical Sync`. `Frame Pacing` lets VPX manage the synchronization of frames to the display to minimize input latency and maximimize smoothness. `Vertical Sync` holds each frame until the next refresh, giving a solid framerate but adding a bit of input latency. 

The VPinball devs recommend `Frame Pacing` on all platforms. However, if you have an older or weaker system that is not up to the task of getting smooth gameplay with `Frame Pacing`, use `Vertical Sync` instead. 

##### Max. Prerendered Frames

Max. Prerendered Frames is how many finished frames can wait in line before being shown.

- `1` - provides the lowest latency. Use this if you are running Windows, macOS, or the proprietary NVidia / AMD drivers on Linux.
- `2` - one frame of buffer. It costs up to one refresh of latency (8.3 ms at 120 Hz) but gives the CPU and GPU some slack. You **must* use this on Linux if you are using `Frame Pacing` on Linux with the open source Mesa graphics stack under Wayland (almost everyone with an AMD or Intel GPU). More on this below.
- `3` - adds yet another buffer and is rarely useful

##### Graphics Backend

VPinball is a cross-platform application. At time of writing it displays all backends on all platforms, even when they might not be useable on that platform (e.g. Metal on Windows). If you are going to use something other than `Default`, choose wiseley. `Metal` on macOS and `Vulkan` on Linux are pretty much no-brainers. Windows users should feel free to experiment between `Direct3D11`, `Direct3D12`, and `Vulkan` to determine the best performance setting for their configuration, as this seems to vary from one system to another.

##### Limit Framerate

`Limit Framerate` does not seem to get a lot of use. Perhaps it might be useful on low end hardware? The data isn't in yet but feel free to experiment if nothing else works for you.

##### Playfield Display Mode

The `Borderless Fullscreen` Playfield Display fills the entire screen with VPinball goodness. Selecting `Windowed` will (after a restart) allow you to set the playfield size as if it were just another window on the screen.

The VPinball devs recommend `Borderless Fullscreen` on all platforms (`Playfield Display Settings` -> `Display Mode` -> `Borderless Fullscreen`). This mode may also have less latency than setting it to `Windowed`. @Dioskilos [mentioned on Discord](https://discord.com/channels/652274650524418078/701756448887144499/1582874394085163030) that their real world measurements showed substantial reductions in flipper latency when set up this way in their cabinet. This might be because `Borderless Fullscreen` helps ensure "game mode" type functionality where the compositor can push frames at the highest possible rate.

#### Recommended Settings

These are the recommended settings for a number of different setups. Use this as a starting point for getting the most out of VPinball. 

| Platform / GPU | Backend | Synchronization | Max. Prerendered Frames | Playfield<br>Display Mode | Notes |
|:---|:---|:---|:---|:---|:---|
| Windows 11, NVIDIA, single screen | Default (Direct3D 12) | Frame Pacing | 1 | Borderless<br>Fullscreen | |
| Windows, NVIDIA, **several screens with G-Sync or G-SYNC Compatible** | **Direct3D 11** or **Vulkan** | Frame Pacing | 1 | Borderless<br>Fullscreen | Direct3D 12 can drop to ~60 fps in this setup. See below](#nvidiasettings)|
| Windows 11, AMD / Intel | Default | Frame Pacing | 1 | Borderless<br>Fullscreen | |
| Windows 10, multi-screen with different refresh rates | any | Frame Pacing | 1 | Borderless<br>Fullscreen | may be capped at the slower screen's rate, see below |
| Linux, NVIDIA (proprietary driver) | Default (Vulkan) | Frame Pacing | 1 | Borderless<br>Fullscreen | |
| Linux, **AMD / Intel / NVK (Mesa)**, Wayland | Default (Vulkan) | Frame Pacing | **2** | Borderless<br>Fullscreen | [**Read this**](Linux#setting-up-frame-pacing-important) for additional setup required for achieving full framerates |
| macOS | Metal (default) | Frame Pacing | 1 | Borderless<br>Fullscreen | Some people have issues with playfields locked to 60 fps with multiple screens. Issue under investigation |

**Note**: At time of writing, VPinball [does not support rendering ancillary windows on a second GPU](https://github.com/vpinball/vpinball/issues/4727)

TODO Finish cleaning up the rest of this section.

**Also check your GPU driver settings.** VPX should be in charge of syncing. In the NVIDIA app or NVIDIA Control Panel, **Vertical Sync** should be **"Use the 3D application setting"** (the default). If it's forced off, Frame Pacing can't hold the playfield to the refresh rate: one cabinet went to 350 fps on a 120 Hz screen.

---

### Problems we've seen, and what fixed them

#### Windows: RTSS frame limit caps VPX at half the refresh rate

**RTSS** (RivaTuner Statistics Server) is a Windows utility, often installed together with MSI Afterburner. Many people use it to cap their frame rate or show a performance overlay instead of using in-game frame limiting.

- **Seen on:** Windows 10, NVIDIA, 120 Hz playfield, Score View on a 60 Hz second screen. RTSS's global **Framerate limit** was set to the monitor's refresh rate (about 120).
- **Symptom:** 120 fps in the VPX menu, a steady 60 fps in game as soon as the Score View started updating. It was the same with Direct3D 11, Direct3D 12 and Vulkan, every sync mode, and the Score View fullscreen or as a small window.
- **Why:** RTSS limits by counting how often VPX presents a frame. VPX presents once per window, so with the playfield and the Score View both updating, a 120 limit is shared between two windows: 60 each. In the menu only the playfield draws, so it got the full 120.
- **Fix:** set RTSS's **Framerate limit** to **0** (off), or add a VPX profile in RTSS with no limit. VPX already limits itself to the display's refresh rate.
- **Driver-level limits are fine:** limiting the frame rate in the NVIDIA app (**Max Frame Rate**) instead didn't cause the problem.

RTSS with the limit on (this causes the problem):

![RTSS Framerate limit set to 120](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-1-rtss-limit-on.jpg)

RTSS with the limit set to 0 (fixed):

![RTSS Framerate limit set to 0](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-2-rtss-limit-off.jpg)

#### Windows, NVIDIA: Direct3D 12 + G-Sync + a second screen drops to ~60–75

- **Seen on:**
  - Windows 11, RTX 50-series, 180 Hz G-Sync playfield, Score View on a 60 Hz screen.
  - Separately (VPX issue #4227), a 75 Hz FreeSync playfield stuck at 60 fps.
- **Symptom:** the menu runs at full rate. In game the frame rate collapses to 58–75 with uneven frame times. Direct3D 11 and Vulkan ran at ~174–180 on the same machine.
- **Why:** with Direct3D 12, G-Sync active on the playfield, and VPX updating the Score View only about 60 times a second, the NVIDIA driver keeps switching the playfield in and out of G-Sync, and each switch stalls presentation.
- **A clue you're hitting this:** opening the in-game Displays settings page for the Score View or Backglass makes the frame rate jump back up.
- **Fixes, any one of:**
  - **Graphics Backend = Direct3D 11 or Vulkan.** The simplest fix: ~174 fps in testing, with nothing changed in the driver.
  - **G-SYNC off** in the NVIDIA app: System → Displays → G-SYNC → Off. In testing that gave 169–180 fps.

    ![NVIDIA app: G-SYNC off](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-4-nvidia-gsync-off.png)

  - **Monitor Technology → Fixed Refresh,** for G-SYNC Compatible (FreeSync) monitors: in the NVIDIA app, Graphics → Program Settings → `VPinballX_BGFX64.exe` → Monitor Technology → **Fixed Refresh**. This fixed issue #4227 (75 Hz FreeSync playfield stuck at 60 → a smooth 75).

    ![NVIDIA app: Monitor Technology set to Fixed Refresh for VPinballX_BGFX64.exe](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-3-nvidia-monitor-technology.png)

- **Watch out:** on one system, turning G-Sync off only for VPX (a per-program setting, with G-Sync left on globally) caused flickering and a black blink of about a second when switching between a table and the front end. That's most likely the display switching between G-Sync and fixed refresh. If you see that, switch to Direct3D 11 or Vulkan instead.

#### Linux, AMD / Intel (Mesa) on Wayland: Frame Pacing drops to 60

- **Seen on:** RX 6800 XT, VPinOS (Hyprland), 120 Hz playfield.
- **Symptom:** 120 fps in the front end; in game it starts at 120, then drops to 60 and sometimes recovers. Vertical Sync held 120.
- **Why:** with Max. Prerendered Frames = 1, VPX waits until the previous frame is on screen before starting the next. Mesa only reports a frame as shown after the compositor's page flip, so there's no slack, and one late frame halves the rate.
- **Fix:** a VPX build from mid-December 2026 or later, plus **Max. Prerendered Frames = 2**. Result: a steady 120 fps.
- **On older builds:** use Vertical Sync.
- **NVIDIA's proprietary driver isn't affected:** keep 1 there.

#### Linux on Hyprland: half-rate lock from commit timing

- With Hyprland's commit timing **on**, Frame Pacing could lock at exactly half the refresh rate.
- VPinOS turns it off by default since vpinos-core 1.1.44:
  ```
  render {
      commit_timing_enabled = false
  }
  ```
- On other Hyprland setups, add that to your Hyprland config if Frame Pacing locks at half rate.

#### macOS

- Current builds make only the playfield wait for its screen. The backglass and Score View windows no longer hold it back.
- Tested at a steady 120 fps with two 60 Hz screens, using Metal and Frame Pacing.

---

### Quick troubleshooting

1. **Full rate in the menu, ~60 in game, with a backglass or Score View on another screen?**
   - **Windows:** is RTSS (or MSI Afterburner) running with a Framerate limit? Set it to 0.
   - **Windows + NVIDIA + G-Sync + Direct3D 12:** switch to Direct3D 11 or Vulkan.
   - **Linux with AMD/Intel:** set Max. Prerendered Frames to 2 (current builds), or use Vertical Sync.
2. **Far above your refresh rate (for example 350 fps on 120 Hz), with tearing:** the GPU driver is forcing Vertical Sync off. Set it to "Use the 3D application setting".
3. **Stutters with Frame Pacing on a weaker PC:** try Max. Prerendered Frames = 2, then Vertical Sync.
4. **Check the GPU driver for global overrides:** Vertical Sync forced on or off, Low Latency Mode, Max Frame Rate. "Use the 3D application setting" is the safest.
5. **Show the frame rate:** under `[Player]`, `ShowFPS = 1` shows the frame rate on the playfield and `ShowFPS = 2` shows the full performance overlay. `ShowFPS = 0` turns it off.

**Also check your GPU driver settings.** VPX should be in charge of syncing. In the Nvidia app or Nvidia Control Panel, `Vertical Sync` should be `Use the 3D application setting` (the default). If it's forced off, Frame Pacing can't hold the playfield to the refresh rate: one cabinet went to 350 fps on a 120 Hz screen.

> [!TIP]
> Don't be afraid to experiment with different settings, especially when it comes to your choice of backend on Windows.

<a name="nvidiasettings"></a>

Are you on Windows and using an Nvidia GPU? Try going in to the Nvidia 3D settings and ensure that `Monitor Technology` is set to `Fixed Refresh` and **not** `Gsync compatible`. The `Vertical sync` setting set to `On` also seems to help but the former setting is the key. ([ Discord reference](https://discord.com/channels/652274650524418078/1076655472846831667/1578741076561363085).

Most of the problems below look the same: **the playfield runs at full rate in the VPX menu, then drops (often to 60 fps) once a table starts and the backglass or DMD/Score View window on another screen starts updating.** If that's what you see, the troubleshooting list at the end is the quickest way in.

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