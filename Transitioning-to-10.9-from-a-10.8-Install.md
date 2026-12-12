## Table of Contents

- [Overview](#overview)
- [File Structure Differences](#file-structure-differences-and-choice-time)
- [Choosing a Build](#choosing-a-build)
- [How to Install](#how-to-install)
- [Table UI for Everything](#table-ui-for-everything)
- [Settings Migration](#settings-migration)
- [Setup Wizard](#setup-wizard)
- [Graphics Settings and Backends](#graphics-settings-and-backends)
- [Audio](#audio)
- [Coin Door Switch Settings](#coin-door-switch-settings)
- [Plugins Generally](#plugins-generally)
- [Nudge Setup](#nudge-setup)
- [Plunger Setup](#plunger-setup)
- [Full DMD Users vs Nixie](#full-dmd-users-vs-nixie)
- [Backglasses and DMDs with B2S Plugin](#backglasses-and-dmds-with-b2s-plugin)
- [PUP Plugin](#pup-plugin)
- [DOF](#dof)
- [Altcolors and Altsounds](#altcolors-and-altsounds)
- [Table Aliases](#table-aliases)
- [Pinemhi](#pinemhi)
- [Full Plunge Migration](#full-plunge-migration)
- [Frontend](#frontend)

## Overview

This is intended as a practical guide is for people who already have a working installation of VPinball 10.8 and are ready to upgrade their setup to 10.9.  This is not a fresh VPinball installation guide, and assumes you’re already familiar with the basics and components necessary for 10.8.  This is also only covering things from a player perspective, not attempting to catalogue all the changes in table creation.  Also, this is presented from a 3-screen cab user, so some aspects may vary slightly for desktop-only users.

10.9 represents a massive step forward, and both improves and simplifies many aspects of the VPinball experience.  It does require ‘unlearning’ and changing several past practices, but don’t be intimidated.  Here’s why:
1. **Your 10.9 and 10.8 installations can co-exist.**<br/> 
You will not have to make breaking changes to your old installation, so you can keep it around as a fallback until you’re comfortable.
2. **You do not have to redo all of your table and folder layouts.**<br/>
It is true that there is now a radically different file structure preferred and encouraged by the devs as of 10.9.  However, it maintains back compatibility to your old layout in all but a few edge cases.
3. **It’s worth it.**<br/>
10.9 can do (very-nearly) everything 10.8 can, but better.  Graphics and latency performance alone are worth the leap, but you’ll also be free of managing and updating a half-dozen sub-components.

## File Structure Differences and Choice Time

The differences in the preferred file structure are, at first, overwhelming.  They’re well documented, and you can read about them [in detail in this wiki](https://github.com/dekay/vpinball-wiki/wiki/File-Layout) and in [the official Vpinball documentation](https://github.com/vpinball/vpinball/blob/master/docs/FileLayout.md).  This is not going to rehash that, but will instead provide some practical advice for what you do and do not have to do with your files.

- **Settings files will move.**<br/>
Your global VPinball settings (VPinballX.ini) are now going to reside in a VPinballX folder within your Windows Roaming profile (specifically, in a subdirectory called 10.9).  That location is where you can look for it for any manual editing of options.  As 10.9 has become more and more stable, the UI now covers practically anything you’d want to do there in a digestible fashion, so manual edits shouldn’t ordinarily be necessary.<br/>
This is also a very good thing because it represents a moving away from any settings being stored in the Windows Registry.  Older VPinball clients and supporting software tended to store a hodgepodge of settings between files and registry keys, which could make it difficult to find a bad setting to clear or change it.

- **You don’t need to change your Visual Pinball installation folder.**<br/>
The expected and suggested location for installing is now a Visual Pinball folder within the Program Files folder, but that is not required.  If you want to leave your install in C:\Visual Pinball, or whatever, there are no ill effects.

- **You can choose to put off reorganizing your table files.**<br/>
The idea of reorganizing all of your tables, B2S, override ini’s, roms, nvrams, user files, pups, etc, etc, then making the attendant updates to your frontend’s database, is typically the most daunting aspect of moving to 10.9, even with the assistance of tools.  The good news is: you do not have to do that, particularly if you intend to keep using your existing frontend.<br/><br/>
To maintain your legacy folder layouts, there are a few additional simple steps.  During the setup of plugins, you’ll just have to tell each plugin where your old files are kept.  Also, your new alias file (if required) will need to live alongside your table files.  Both of these will be addressed below.<br/><br/>
You will also need to copy your entire `Visual Pinball\user` folder to wherever you are keeping your tables.  While 10.9 honors the legacy location of most files, for whatever reason, it will not read the old user folder location.<br/><br/>
The biggest limitation to using the legacy layout comes if you want to use the new built-in frontend.  It absolutely requires having a `medias` subfolder relative to where the table file exists, with filenames matching new expectations.  If you decide to go all-in on the built-in frontend, you should plan to move to the new file layout sooner rather than later.

## Choosing a Build
Windows users are posed with one meaningful choice on builds right now.  The official, dev-recommended builds are the 'standalone' builds.  These rely completely on the new plugin system for all features, and eliminate the old Windows-style editor completely.  The 'legacy' builds maintain the classic Window editor (in addition to the new live editor), and also maintain compatibility with com objects, ie, legacy components.  There are niche situations where you may want to maintain that compatibility:
- You rely heavily on the traditional Windows editor interface and want to continue having it available
- You really want to keep using PAC files, already have an existing setup that is capable of using them, and you do not have any alternative means of replacing them
- You want to continue using Pinemhi, at all (until it's updated for compatibility)

If any of those three situations apply to you, you want the build called `VPinballX-Legacy_BGFX-10.9.0-(build number)-(hash value)-windows-x64-Release.zip`

If none of those situations apply to you, or you do not know what I'm talking about, just get the official Windows build, which will be called `VPinballX-10.9.0-(build number)-(hash value)-windows-x64-Release.zip`

## How to Install
10.9 is still in active development.  As of this writing, there are now official beta releases you can download.  All builds are available at the [Vpinball Github repository](https://github.com/vpinball/vpinball/).  If you only want the latest official beta, go to the Releases section and grab it there.

However, if you want the most up-to-the-minute features, you will need to download an Action Build.  This is not complex.  To download an action build, first (if you don’t have one yet), create a github login, which is free, and log in.  Next, click on the “Actions” tab near the top of the page.  This will bring up a long list of “Workflow Runs” in the bottom-right half of the page.  Click on whichever item on first item on the list that has a green check icon to the left of it (other icons can indicate the download you want isn’t quite prepared yet for that build).  Scroll down the righthand pane that comes up, until you get to the Artifacts section.  Look for a file that matches the filename described above and then download it.  This is what you need the login for; you can’t download these artifacts without being logged in.

Once you have your chosen `zip` downloaded, create a new folder to extract it to (do NOT unzip this on top of your existing 10.8 install at this time).  You can either do it where the devs intended (`C:\Program Files\Visual Pinball`), or somewhere closer to your original install with a different name (like `C:\Visual Pinball Test Build`).

_**DO NOT**_ install the ‘GL’ build.  This is soon to be deprecated and pointless; you can choose to use OpenGL as a backend from within the BGFX builds.

>[!NOTE]
>It’s currently difficult to envision a use case for installing the x86 (32 bit) version of VP today.  64-bit operating systems have been available since Windows XP, and have been the default and standard since Windows 11.  10.8 had a 64-bit edition, and every subcomponent that needed it had 64-bit capabilities.  Especially since those subcomponents are now going to be handled by internal plugins, there’s just no reason to not use the 64-bit version.  The official mainline version isn't even available in x86.  The only boutique situation that might apply is that if you are using the Legacy build and have specific tables that you have a specific reason to run with legacy components which have not yet been upgraded to 32 bit versions (like Pinmame)… but even then, you’d be better off just installing the 64 bit version of Pinmame.

## Table UI for Everything
Possibly the biggest culture-shock for veterans moving to 10.9 is that there are virtually no settings that can be changed from the traditional editor interface.  In fact, just launching VPinball normally no longer even takes you to the classic editor window anymore; it instead will take you to a new “mini-frontend” view (more on that later).  You can still access the original editor by launching VP with the `-edit` argument, but it really is just for editing now.

`F12` will bring up a radically revised UI, which contains all system settings, table options, etc, with tab groupings across the top, subcategories listed on left of the frame, and actual options out to the right of that.  By default, the categories and options are navigated by the Magnasave buttons.  Right flip will drill down from tabs and to a subcategory.  Right/Left flips will still adjust values for individual settings once you’re down to that level, and escape will back you up a tier.

This UI is the same, both in the frontend, and with a table loaded.  This does mean it is no longer possible to set up high level options from out in a Windows UI, which is quite an adjustment.  However, you can at least do that sort of global setup from the frontend view, without having to load a table.

## Settings Migration

Many of your still-existing control mappings and settings (for example, Window mode measurements for your playfield size, angle, etc) from 10.8 will be automatically copied over to your starting 10.9 ini, when you launch it for the first time (or whenever a 10.9 ini doesn’t exist).  This happens automatically, so you likely will not have to worry about redoing any key-mapping if it was already accurate in 10.8.

## Setup Wizard

Your first launch of 10.9 will open up a Startup Wizard that will ease the transition.  After a welcome screen, it will walk you through the setup of your displays, and your table path.

- Screen 2 – This is your opportunity to set Desktop, FSS (Full Single Screen), Cabinet, or VR.  Select accordingly.
- Screen 3 – This names all of your active connected displays.  Here you enable or disable the use of these screens generally; their assignment to specific roles comes next.
- Screens 4-7 – These screens are where you will select a display to serve as your Playfield, Backglass, Scoreview (previously known as FullDMD), and Topper (if applicable).  You may also choose between Borderless Fullscreen or Windowed, for each.  The latter three can also be toggled to either display on a separate display (for a two or three screen cabinet), embedded in the Playfield (for FSS/Desktop setups), or disabled entirely (like most Toppers…).
- Screen 8 – Sets up your cabinet dimensions, if applicable.  These should be propagated from 10.8, if you set them up.  This is highly recommended because it improves the out-of-the-box accuracy of the Window point of view in cabinet mode.  If you’re unfamiliar with it, Window POV has nothing to do with an OS ‘Window’ and instead refers to the modern projection of the playfield that gives an excellent sense of depth for someone standing in front of the cabinet.
- Screen 9 – Declare where your tables are stored.  Just pick the folder where all of your existing tables presently live.

After that, it will prompt you to restart.  It will then also prompt you, for each of your input controllers that VPinball detects (like Pinscape) as to whether you want to apply the default control mappings to them.  If you are using purely default controls and haven’t reassigned any inputs on your controller’s side, then that’s likely fine.  If you’ve had to alter any of the mappings previously, especially on the output controller’s side, you likely want to say 'no' to preserve your existing control mappings from 10.8.

## Graphics Settings and Backends

One of the first places you will want to look in the `F12` LiveUI (where all settings are, frontend or table) is the Settings, tab, then the Graphics submenu.  Here is where you can declare your desired cabinet fit mode (Fit to Table, Fit to Screen, or Manual), and, immediately underneath, your graphics backend.

10.8 used DirectX 9, which is rather long in the tooth, and then later had a separate OpenGL build.  Now with BGFX, you can select from multiple backends internally.  For Windows, that includes Direct3D 11, Direct3D 12, Vulkan, or OpenGL.

Typically, as the newest backends, Vulkan or Direct3D 12 will give the best performance, however, exactly which one works the best is going to depend on your GPU and system build.  Turn on the FPS monitor with F11 and just experiment.  This author gets the best performance on Vulkan even with an antiquated GTX 1080.  If in doubt, go with DX11, which is a the dev-recommended default.

Frame Pacing is now the recommended Sync setting for all backends in BGFX, and typically delivers the best performance.  Limiting to 1 pre-rendered frame is also recommended, to minimize input latency.

All other graphical settings below are available for tweaking in that page, and optimal settings will vary based on your hardware.

## Audio

These settings will be under the Sound tab, and are not terribly dissimilar.  You are able to assign separate devices for the backglass speakers and for the playfield.  For the traditional six speaker setup, this UI requires you to assign Backglass Output Mode as 2 front Channels, and Playfield as 6ch Side & Rear at lockbar (with or without New Mixing).

## Coin Door Switch Settings

For people who have an authentic-style coin door switch in your cabinet, these settings have not yet made it into the global ini, or the UI.  These are one set of settings which remain buried in the VPMKeys.vbs within the scripts sub-folder of your Visual Pinball install folder.  The values to set within that file remain unchanged.

## Plugins Generally

As of 10.8, a cabinet owner had to manage a lot of different components that needed separately installed, separately updated, and separately configured.  This laundry list generally included:
- VPinMame
- Possibly an unofficial VPinMame fork
- B2S Server
- Freezy’s DMD Extensions
- DOF Framework
- PinUP Player

Those days are over.  Now all of these systems have been drawn into VPinball itself, via a new plugin system.  You no longer need to download separate clients, updates, or use configuration programs for them outside of VP (except for the DOF Config website).  Simply update VPinball itself.

Within the settings menu, there is a section for Plugins.  Simply enable all relevant plugins, which typically would include Pinmame, B2S, PUP, Serum, VNI, and Altsound.  Cab users will likely also want to enable DOF, and the DMDUtil plugin for real-DMD/Pin2DMD/zeDMD/etc. users.  For most people, in most situations, simply enabling them is all you will need to do.

If you are choosing to keep your original folder layout, you will need to take an extra step of telling each plugin the path to the relevant files.  That will include telling the Pinmame plugin where your existing Pinmame install is located, telling PUP where your existing Pupvideos folder is, telling both the Serum and VNI plugins (separately) where your existing altcolor folder is, and so on.  The settings for each of these plugins are tweaked from within their individual settings, all within VPinball.

To be clear, if you fully convert to the new style folder layout, you do not need to set any of those paths.  Also, 10.9 will mix and match, if you transition partially, or a bit at a time.  It will look for the table’s files first from the new style folders, if they exist.  If the files (or folders) for a table don’t exist there, then VPinball will follow the path provided to your legacy folders.

All of the global settings for these plugins are saved in the same master `VPinballX.ini` configuration file.

## Nudge Setup

Nudge simulation has undergone some significant remodeling to produce a more accurate simulation, but setup is not too dissimilar.  Head for Settings, and the Nudge and Tilt section.

If you already had nudge axes mapped in 10.8, you may already see one of the most obvious changes: one (or two) live graphs at the top of the menu that will show real-time values.  Before leaving this first screen, notice at the very bottom a setting for Emulated tilt plumb.  If you have a real tilt bob hooked up, turn this OFF.  If not, leave it on.

If you do not see your sensor listed, go to Add a new nudge sensor and select it; otherwise, click your existing one to head to the setup screen.

First is declaring the sensor type.  If you’re following this guide, the correct answer is probably a Cabinet Sensor, if it’s on a board mounted in a real cabinet.  Intent Sensor, loosely, is designed for use with an accelerometer mounted in something less than a real cab, like a PinOne Controller box.

Nudge Strength likely should be left at 100%, but the next value, Cabinet Weight, is extremely meaningful for cab users.  This declares the cab weight in kg, and is used along with the acceleration to derive the true strength of the nudge.  Setting weight too low can lead to dramatically low nudge forces; too high, can lead to wildly too strong.  Do your best to determine or estimate the accurate weight of your fully loaded cabinet for best results.

Below this, we will first see the Side acceleration sensor section.  This will be the X Acceleration axis for your controller.  The Sensor Unit needs to match the unit currently set in your output controller’s firmware/software utility.  Classic Pinscape defaults to 1 gravity, but can be changed.  Pico and others tend to default to 2 gravity.  2 gravity is a good all-around value for performance, but again, make sure your control board matches it (in Pinscape Config Tool, it is called the Dynamic Range).  The sensor unit will automatically alter the unit scale, which should be left alone.  Other settings should typically be left alone.

Underneath that is your Front acceleration sensor section.  Set this to your device’s Y Acceleration axis, and then follow the same instructions above.

For most people, this will be the end of the process.  However, if you possess velocity sensor readings (as of this writing, only applicable to Pinscape, Pinscape Pico, or some Dude's Cab beta firmwares), proceed.  Mapping velocity axes will allow for even greater precision and realism in your nudging.  To use this, your Pinscape board must be set up to report these other axes.  In Pinscape Config Tool, that means changing the Joystick axis format to X/Y/Z + Rx/Ry/Rz Velocity.

Once you have done that, you may map your Side and Front Velocity Sensors to your Pinscape X Velocity and Y Velocity respectively.  The unit should be set as Pinscape Velocity Unit.  Save, and you should now, in that menu, also see velocity lines on the X and Y graphs, as well as the acceleration data.  Shove your cab around a bit in different directions and observe the relation between the data.  Make sure all of those lines do something when you nudge.

>[!CAUTION]
>_**DO NOT**_ map velocity sensors if your controller does not actually report velocity!

For further reading on nudge setup, check out [this wiki page](https://github.com/dekay/vpinball-wiki/wiki/Pinscape-KL25Z-and-Pinscape-Pico-Controllers#nudge--plunger-settings).

## Plunger Setup

Setting up your calibrated plunger has many of the same new creature comforts as the Nudge UI, including the live graph.  Get there in the Settings\Plunger menu.

As before, add or click on your existing plunger sensor for setup.  The Position Sensor should be mapped to your Plunger Position axis.  For this item, a unit scale of 1 and all defaults is appropriate.  Make sure pulling and releasing the plunger causes the orange line on the graph to basically bottom out, and then to briefly ‘bump’ above 0 upon a full release.

Plunger also has a refined Velocity sensing feature, which is also limited to the same boards that have velocity sensing available.  The theory is that it creates significantly more predictable and repeatable results, beneficial to skill shots.  When it works, it works great, however this is one setting that requires a bit more dialing in, at least as of current builds. 
 
If you have it available, map the Velocity Sensor to your Plunger Velocity axis.  You can then start by changing the unit to Pinscape Plunger Velocity.  However, that unit appears to generate results that are somewhere between significantly and dramatically lower force than position sensor alone [as discussed in this Github issue](https://github.com/vpinball/vpinball/issues/4055).  You will want to alter the sensor unit to custom and dial it up until it ‘feels’ right across a wide sampling of tables.  For the author, a unit scale of 19.0 (using a KL Pinscape and Arnoz Potar) led to acceptable results.  If you get frustrated and can’t dial it in to a value that works right across the board, you can always unmap the velocity sensor from the plunger settings to return to traditional position sensing-only behavior.

## Full DMD Users vs Nixie

This applies if you are on 3-screen with a FullDMD.  

Nixie is a brand new system that allows for new ways of layering graphics with DMD displays, for things like adding scratches, cracks, and smudges over the display.   Chances are, if you have built a cab, you already have your own natural dust or subtle scratches over your DMD, and don’t need artificial help.  More importantly, it (as of this writing) just does not coexist nicely with FullDMD B2S and the DMDs rendered there.  Before configuring your backglasses, DMDs, and PUPs, you will need to adjust the display priorities on your Scoreview monitor.

Go to your Display Settings, then enter Scoreview Display.  Near the bottom of this page you will find a section for Renderer Priorities, with several entries you can set a number for.  The highest number priority wins.  Adjust the values so that PUP is the highest (say, 5), B2S is next (3), and Nixie is lowest(1).  If you do not do this, your FullDMD screen won't show up on any table that activates Nixie.

If you are using a SlimDMD, you will most likely want Nixie to be the highest priority.

>[!NOTE]
>I previously suggested people in this situation to disable Nixie entirely.  Since then, Nixie has become an ancillary requirement for some of the Spike 2 emulation options.  With future-proofing in mind, it's important to just solve this problem 'the right way' from the beginning.

## Backglasses and DMDs with B2S Plugin

The new B2S plugin is a dramatic improvement on the old implementation in every respect.  Animations are smoother and more natural, alphanumeric displays are lavishly rendered and more realistic (akin to the detail that used to require lots of separate configuration in Freezy), and it’s simpler to configure.  For a cab, it will use your already-defined Backglass and Scoreview screens, so it eliminates the old process of having to separately go through the screenres editor.  For the most purposes, turn it on and it works.  Since the B2S is now another window being rendered by VPinball, there is no longer a separate program window to tab through on the taskbar.

As for DMD (or FlexDMD) rendering, it is now being rendered by the B2S plugin, which means it is also no longer a separate window.  That means you will not be dragging it around and manually stretching it into position and saving its location, as in the past.  There are, however, some different tedious steps.

The first thing you’ll likely notice is that your DMD just isn’t showing up.  Go to the B2S Plugin settings.  Scroll down to the final option, “Edit B2S,” and confirm.  One of the first options you will see is “Add DMD,” so select and confirm that.  You will need to select whether it appears on the Backglass (2-screen setups, or rare 3-screens like Gilligan’s Island), or Scoreview (99% of the time for 3-screen).  You still won’t see anything.  Next scroll down just below and select “Automatically Position.”  For most B2S, you should now see the DMD where expected, in an acceptable location.  If it needs fine tuning, scroll down to the next few options and you can fine tune its location and size, with live updating.

The automatic positioning logic is looking for pure black pixels, so if there’s some artistic flair in/around the DMD frame, or they didn’t use ‘true’ black, it may not work.  In that case, you’ll just need to manually position the DMD with the same settings.

Once you’re done adding/positioning the DMD, make sure you click to save.  The bad news is: this must be done for every single table.  Every table.  Really.  Go brew some coffee.

The good news is, you will notice that DMD rendering is also greatly improved.  By default, it renders dots brighter and gives them all a soft glow, as well as rendering the unlit dots realistically.  There is a suite of options within the plugin to alter the rendering of the DMDs in many ways, as well as the ability to apply templates.  The details of that are outside the scope of this guide, but feel free to play with it.

## PUP Plugin

The PUP Plugin makes setting up and using PUPs the most painless it has ever been.  It will always communicate exactly where your Backglass, Scoreview, and Topper screens are, and will generally ‘just work.’  The only thing you will continue to need to do is, upon initial table setup, run the batch file inside the table’s `pupvideos` folder to tell the pack what your screen configuration is.

Essentially anything you would have previously wanted to configure in the Pup Pack Editor previously (from an end user perspective) can be configured in the plugin settings but, especially for cabinet users with defined monitors, this will rarely be necessary.

If your table has a DMD screen of any kind that is supposed to render over the PUP, you will have to go through the same process you would for the B2S plugin, though the option is called something different.  For that table, go to the PUP Plugin settings, and scroll to the bottom option, which is called “Edit Screens.Res”.  From there, the steps and interface are identical to what was described above for B2S DMDs.

## DOF

DOF is another plugin that ‘just works’ when turned on.  It does not eliminate the need to set up your cabinet configuration through the online DOF Config tool or the need to update those configuration files over time.  The expected location of those cabinet configuration files has changed to `C:\Users\xxx\AppData\Roaming\Vpinball\10.9\directoutput` and you can unzip new config files directly to there.  Alternatively, you can set the path to your existing Directoutput folder, and it can pull from there.

Know that the DOF Plugin requires the B2S Plugin to be enabled.  If B2S Plugin is off, the legacy B2S installation will only call the legacy DOF framework.  This means, if you are planning to use legacy B2S/Pinmame for any tables, for any reason (PAC files, Pinemhi, etc), it likely makes sense to use the legacy Directoutput folder so that you only have to update one set of configuration files.

## Altcolors and Altsounds

Altsound users merely have to enable the Altsound plugin; there’s little else to it.  Altcolors are a smidge more involved.
Altcolor is broken into two plugins: Serum, and VNI.  They respectively support CROMc and CRz (which are updated to CROMc), and pal/vni sets.  You no longer have to alter any Pinmame settings to enable the rom colorization; if the appropriate plugin is enabled, and a supported altcolor is present, it will load.

A difference in behavior from the past is the Serum Plugin will prefer rendering DMDs in ‘high-def’ 64p resolution, whenever possible.  If you prefer the normal 32p look of a traditional DMD, the Serum plugin has a setting you can alter to disable certain resolutions.  Set the disabled resolution to 64p and it will force the display of classic resolution DMDs.  More on that [here](Altcolor#serum-plugin).

One deliberate omission is `.pac` files.  No plugins currently support them.  If you already have your 10.8 system set up to decrypt and use `.pac` files, this is an edge case where maintaining your legacy files can serve a purpose.  For any tables where you want to continue to use your `.pac` files, disable the B2S plugin as a table override.  10.9 will then call up the legacy components and your other screens will display as they always have.  

See the [Altcolor](Altcolor) wiki page for (much) more information on Altcolor.

## Table Aliases

Traditionally, table aliases have been kept all in one file, in the `VPMAlias.txt` file inside your existing root `VPinmame` folder.  This is one file that 10.9 will NOT read, and is not back-compatible with, even if you’ve mapped the Pinmame plugin to use your legacy file location.  It is now going to look for a file called `alias.txt` in the root of a table’s `pinmame` folder.  The file formatting is identical to that of the old VPMAlias, however 10.9 would prefer that each individual table have its own `alias.txt` (in the table’s own Pinmame subfolder, of course) that contains only the one line that is relevant to that table.  So, you can solve this a couple of ways.

“The Right Way” is that that you can just use this table as practice for migrating a table to the new file layout.  There aren’t that many tables, in the grand scheme, that require alias files anyway.  You could transition that one table to the new format, with the new single-line alias file where it’s intended to be.  Don’t worry, as long as your legacy paths are defined, you can mix-and-match and use new file layout tables alongside the rest or your old stuff in the tables folder (just make sure you remember to update that table’s path in your frontend of choice).

If committed to putting that off as long as possible, you have another option.  10.9 is just looking for `alias.txt` and the relevant table line in it, so it doesn’t appear to care what else is in that file.  This means that you can actually just make a copy of your full `VPMAlias.txt` file and rename the copy as `alias.txt`.  Additionally, as long as you put it alongside the VPMAlias file in the root of your old VPinmame folder, and the Pinmame plugin has that path set up, it should read it and work from there.

Check out [this section of the wiki](File-Layout#the-pinmamealiastxt-file) for more on the `alias.txt` file.

## Pinemhi

As of this writing, Pinemhi has not been updated to work with 10.9 plugins.  It chokes in two different ways:
- It does not know how to use the new file layout, with its nested tables (we can work around that)
- The plugins do not broadcast the ROM name in the same way that the legacy components did, so Pinemhi monitor cannot tell what game you’re playing, or when it ends, to check scores for upload

If you are committed to using Pinemhi while we’re waiting for it to be updated (or hopefully transformed into a plugin), you will have to use some workarounds:
1. You must remain on the old, legacy file layout.  At a minimum, for any tables you ever intend to use with it.  As an interesting detail, this alone is adequate for romless tables that have been patched with the Pinemhi code snippet; since they don’t use Pinmame anyway, that issue doesn’t affect them.
2. You must disable the Pinmame/B2S plugins for any table you intend to use Pinemhi with (and honestly, if you’re doing this, you’ll probably just want to disable them globally for now).  This means you do need to maintain your working legacy Pinmame and B2S installs for this to work.

If you do those two things, Pinemhi will continue to function as it always has.

## Full Plunge Migration

When you decide you’re ready to take the plunge and migrate to the new file format, there are tools available to streamline the process, depending on what apps you’re already using.  You’ll also need to decide where you’re intending them to live, at this point.  There’s currently no real drawback to keeping them in a Tables folder within your Visual Pinball folder, if you so choose, but know the devs prescribe creating a new Visual Pinball Tables folder in Documents.

Some currently available migration tools:
- [Major Frenchy’s VPX Merging Tool](https://github.com/MajorFrenchy/VPX-Standalone-Merging-Tool)<br/>
This was the original tool released.  It has the capability to also strip VBS files from VPX files automatically.  It has simple drag and drop functionality.  It is optimized for Popper users, and will also copy and rename Popper media files.
- [PinballX Database Manager](https://forums.gameex.com/forums/files/file/2499-pinballx-database-manager/)<br/>
This cabinet manager for PinballX/PinballY now also has the ability to copy all files to the new folder structure.

All of these tools will copy all of the relevant files into new per-table folders, compliant with the new file structure.  You can then delete all of the loose table files with their companion B2S, ini, and res files from your table folder, and replace them with these new packages.

## Frontend

By default, the VP exe now launches directly into what is being described as a new “mini-frontend.”  To get into the old editor UI, you must launch VPinball with the `-edit` argument.  Functionality with third-party frontends, like you are likely already using, remains unchanged.

The built-in frontend is basic, functional, but highly customizable.  Describing that is outside the scope of this guide.  For purposes of making the transition, know that you can access all of the tables in your mapped folder from the frontend, regardless of whether they’re in the new file layout.  However, you will NOT see any playfield images, wheel images, etc, unless you adopt the new file layout for each table’s media.  It cannot be mapped to look elsewhere, or to respect other file naming conventions, as of this writing.  The frontend does have the ability to capture its own media, however.
