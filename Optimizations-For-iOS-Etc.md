<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->
# Optimizations for iOS, iPad, and Android

VPinball was written with PC Desktops and real Pinball Cabinets in mind. It is only recently with the advent of VPX Standalone that it became possible to run VPinball on a mobile phone or tablet. They can run VPinball surprisingly well on higher end devices, but they can look and run better when properly optimized. There are three things you can do here:

- [DMD Display Tweaking](#table-packaging-and-dmd-display-tweaking)
- [Image Resizing](#image-resizing)
- [Fix Leftover Image Artifacts](#fix-leftover-image-artifacts)

> [!NOTE]
> This page assumes you have the basics down: how to load a table onto your device, how to deal with the ROMs required by some tables, etc. If you are having problems with that type of thing, you're better off [on this page](iOS#importing-tables). Those instructions are for iOS but Android is similar. Android-specific instructions will materialize at some point down the road.

## Table Packaging and DMD Display Tweaking

The limited screen real estate on phones and tablets often requires tweaks to the Point of View and DMD Settings for the table to look its best. There are seven scenarios we'll cover here that should cover how to tweak most of the tables out there.

- [Scenario 1: Good To Go](#scenario-1-good-to-go)
- [Scenario 2: Using Predefined Optimized Setups](#scenario-2-using-predefined-optimized-setups)
- [Scenario 3: Generating Your Own Optimized Settings](#scenario-3-generating-your-own-optimized-settings)
- [Intermission: DMD Types and Parameter Adjustments](#intermission-dmd-types-and-parameter-adjustments)
- [Scenario 4: Table with DMD on Background Enabled](#scenario-4-table-with-dmd-on-background-enabled)
- [Scenario 5: Scenario 5: Table with DMD on Backglass - Background Enabled](#scenario-5-table-with-dmd-on-backglass-background-enabled)
- [Scenario 6: Tweaking Original Tables That Use FlexDMD](#scenario-6-tweaking-original-tables-that-use-flexdmd)
- [Scenario 7: Using FlexDMD as an UltraDMD Replacement](#scenario-7-using-flexdmd-as-an-ultradmd-replacement)

Along the way, you might find that a table needs to be patched to function *at all* on the Standalone version of Visual Pinball upon which the phone and tablet versions are based. You might alway want to play around with alternate DMD colorings or sound packages. All that and more will be covered in the scenarios that follow. Given them all a read to learn all of the tips and tricks.

### Scenario 1: Good To Go

Some tables will display their DMD on iOS, iPad or Android more or less "out of the box". Most of the time, these are tables that support a [VR](Glossary#vr) or [FSS](Glossary#fss) mode. [Total Nuclear Annihilation (Spooky 2017) VPW](https://vpuniverse.com/files/file/14359-total-nuclear-annihilation-spooky-2017-vpw/) (TNA) is a good example of this. Import the table into Visual Pinball [as described here](iOS#importing-tables) and you're ready to play.

[Click here to see it in action!](img/optimizations/TNA-OutOfBox.mov)

Just because a table has VR or FSS mode doesn't necessarily mean it will run out of the box. It *might* need [a VBScript patch](https://github.com/jsm174/vpx-standalone-scripts) because of bugs in Wine. It *might* also need ROM files if the table is based on a real machine. TNA is an original table (meaning it was created from scratch) so it doesn't need ROMs. A table like [Harley Davidson](https://virtual-pinball-spreadsheet.web.app/game/QUpU0r4n/) *does* have a VR mode but it also needs ROMs to run, given that it is a recreation of a real table.

The next scenario discusses how to deal with ROM-based tables as part of the process for optimizing the display for phones and tablets.

### Scenario 2: Using Predefined Optimized Setups

> [!WARNING]
> The L3SP4UL scripts no longer work in the 10.8.1 version of VPinball as of [this commit](https://github.com/vpinball/vpinball/pull/3129) in February 2026 ([Discord Reference](https://discord.com/channels/652274650524418078/1323445406524248090/1472224086347485309))

In this scenario, community members have already done the work of optimizing the table for smaller devices. One primary source is the [VP L3SP4UL Settings Page](https://sites.google.com/view/l3sp4ul/home), a collection of settings for over 200 tables. They were generated on an iPhone 15 Pro Max so the table's graphics are perfectly adapted for its display, but they also work on other iPhone/iPad models and Android devices as well. Another source is work done by @gerhard_b and @Fas0 in the [#vpx-standalone-mobile](https://discord.com/channels/652274650524418078/1323445406524248090) channel on Discord.

> [!NOTE]
> The L3SP4UL settings are based on a device featuring a very high resolution display. Additional tweaks like those described in Scenario 3 might be needed for a table to look its best on your particular device.

Lets work through an example for "The Addams Family (Bally 1992)_Bigus(MOD) 2.1" done by L3SP4UL (it assumes the user is on iOS but Android would be similar). From [L3SP4UL's site](https://sites.google.com/view/l3sp4ul/home):

- tap on the Hamburger menu in the top left of the window
- tap on the `A-B` link to display those tables in that alphabetical range

<p align="center">
<img src="https://github.com/dekay/vpinball-wiki/wiki/img/optimizations/L3SP4ULMenu.jpg" width="250" hspace="20" style="vertical-align: top;">
<img src="https://github.com/dekay/vpinball-wiki/wiki/img/optimizations/L3SP4UL-AB.jpg" width="250" hspace="20" style="vertical-align: top;">
<img src="https://github.com/dekay/vpinball-wiki/wiki/img/optimizations/L3SP4UL-Addams.jpg" width="250" hspace="20" style="vertical-align: top;">
</p>

Each table has a picture with an underlined text link below it. The Addams Family table we're interested in is shown outlined in red in the image above. Each entry consists of 2 different links.

- Tapping the underlined text link (shown within the blue box in the image above) will open a new browser tab that takes you to the primary download source for that table. For our example, that is [this link on VPForums](https://www.vpforums.org/index.php?app=downloads&showfile=15459). Download this file.
- Tapping the image (shown within the green box in the image above) will open another new browser tab that takes you to the optimized settings for that table. For our example, that is [this Google Drive link](https://drive.google.com/file/d/1qpL6VChOv8qrd8WHQ6dvxUGJuYXUX7R1/view?usp=drive_link). You'll see a window like that show below displaying a number of files, but these are the contents of a single .zip file `The Addams Family (Bally 1992)_Bigus(MOD)2.1.zip` that you can get by clicking the icon at the top of the window. Download this file as well.

<p align="center">
<img src="https://github.com/dekay/vpinball-wiki/wiki/img/optimizations/SettingsOnGoogleDrive.jpg" width="450">
</p>

Now we have two zip files. How do we put them together? First off...

- Extract `The Addams Family (Bally 1992)_Bigus(MOD)2.1.vpx.zip` into an empty folder of your choice to get a `.vpx` table that holds all of the table's artwork & sounds, as well as the original VBScript `.vbs` file that contains the game logic within a single file.
- Extract `The Addams Family (Bally 1992)_Bigus(MOD)2.1.zip` into the same folder as above to get a patched `.vbs` file and a `.ini` file. The `.ini` file holds the "Point Of View" (PoV) data that optimizes the display of the table for small form-factor devices like phones and tablets.

This Addam's Family table is [a recreation of a real one](https://en.wikipedia.org/wiki/The_Addams_Family_(pinball)) and so requires the original table's ROM files to run properly. Which ROM is needed can be figured out in a couple of ways. The first way is by searching the `.vbs` file for the text `cgamename`. If doing so, we'll find `Const cGameName = "TAF_L7"` as shown below.

```
...
Dim DayNight

'table init
Const cGameName = "TAF_L7"

Sub Table1_Init()
...
```
The second way is by [importing the table into VPinball](iOS#importing-tables) and running it. The table will either fail to load or freeze up. You can then view the `vpinball.log` in *Settings* to get detailed error information. This will contain the name of the ROM it was looking for and failed to find. Again, the name of that ROM would be `TAF_L7` for our example.

So `TAF_L7` is the needed ROM. ROMs are protected by copyright and generally aren't distributed with the tables themselves so you'll have to search them out. Google will help you to find what you need. Good places to look include [archive.org](https://ia802301.us.archive.org/view_archive.php?archive=/30/items/vpinmame/roms/roms.zip), [VPUniverse.com](https://vpuniverse.com/), [VPForums.org](https://www.vpforums.org/), and [PinballNirvana.com](https://pinballnirvana.com/forums/). The last three of these four sites will require you to set up a free account before you can download anything.

Now we have a ROM `.zip` file, a `.vpx` table file, and a `.vbs` script file. What we also need *for any ROM-based table* are a couple of empty folders.

> [!IMPORTANT]
> - Folder names are case sensitive.
> - ROMs are generally available in `.zip` format. **Never** unzip the ROM files. VPinball expects them to be in `.zip` format and won't find them otherwise.
> - Visual Pinbal expects ROM names to be in lower case. So even if the code expects a ROM file name of `TAF_L7`, it should be saved to your system as `taf_l7.zip`.

- Create an empty `pinmame` folder within the folder that you extracted the `.zip` files downloaded earlier
- Open the `pinmame` folder and create one folder named `roms` and another named `nvram`
- Copy the ROM `taf_l7.zip` into `pinmame/roms`

When you are done, your directory and its contents should look like this
```    
pinmame
  nvram
  roms
    taf_l7.zip
The Addams Family (Bally 1992)_Bigus(MOD)2.1.ini
The Addams Family (Bally 1992)_Bigus(MOD)2.1.vbs
The Addams Family (Bally 1992)_Bigus(MOD)2.1.vpx
```

> [!NOTE]
> Notice how the `.ini`, `.vbs`, and `.vpx` files above all have the otherwise identical filename, including case and special characters? This is how VPinball associates different files for the same table and so it is *critical* that this convention be followed *exactly*.

> [!TIP]
> Some tables support alternate colored DMD displays and alternate sounds. If you might be interested in trying those out at some point, create two additional directories named `altcolor` and `altsound` inside the `pinmame` directory.

Now those files and directories need to be combined into a single file suitable for transferring to your phone or tablet [as described here](iOS#importing-tables). When the table is run on your phone or tablet, the patched `.vbs` file will take priority over the one stored within the `.vpx` file downloaded from VPForums. In addition, the settings in the `.ini` file will be picked up to optimize the view settings for the device. The end result should look like this.

<p align="center">
<img src="img/optimizations/L3SP4UL-EndResult.jpg" width="200">
</p>
     
## Scenario 3: Generating Your Own Optimized Settings

In this scenario, you'll be extracting the Visual Basic `.vbs` script that controls how the table looks, sounds, and plays from the rest of its audio and video assets packed into the the `.vpx` file. It will also cover how to install a colorized version of the DMD graphics. This section assumes you have read over the prior one so it will be a bit less detailed than before.

> [!IMPORTANT]
> Visual Pinball Standalone upon which the mobile and tablet versions of Visual Pinball are based *only* supports the open-source ["Serum" DMD colorization format](https://www.pincabpassion.net/t15414-comprehensive-tuto-about-colorizingdmd). All other formats are closed source and unsupported. Serum formats can be distinguished from the others by its `.cRZ` filename extension.

> [!WARNING]
> There are *many* different tables out there written over *many* years by *many* different authors. This is a generalized workflow that should work for many tables but there are always exceptions. If you have followed these instructions but can't get things to work, feel free to jump in to the [#vpx-standalone-mobile channel on Discord](https://discord.com/channels/652274650524418078/1323445406524248090) to ask for help.
> If getting Script-Errors or other Errors, you might check if there are already Script-Patches available -> [JSM174 Standalone Script-Patches](https://github.com/jsm174/vpx-standalone-scripts) 
> If using JSM174's Scripts, there is no need to extract the VBS-File. Use the downloaded File as base for the described Modifications. But keeping Mind, don't mix Scripts and VPX-File. These Scripts only work with the same VPX-File where they where extracted.

This scenario will use "24 (Stern 2009)_Bigus(MOD) 2.0" as its example.

- Download the table from [this link on VPForums](https://www.vpforums.org/index.php?app=downloads&showfile=15460)
- Create an empty folder in your file manager and extract the zipped `24 (Stern 2009)_Bigus(MOD)2.0.vpx` file into it
- Download the required ROM. For this table, you'll need a ROM named `twenty4_150.zip`. Figuring out the name of the required ROM and why it isn't directly linked here was explained in the previous scenario). As before, you'll need to track the ROM down on your own. *Do not* unzip this file.
- Download the Serum colorization for this table [from VPUniverse](https://vpuniverse.com/files/file/20738-24-stern-2009-serum-colorization/). It should be named `twenty4_150.cRZ`. Like the `.vpx` file and unlike the ROM `.zip` file, Serum colorizations are works of the community and may be freely distributed.
- Create the `pinmame` folder with `altcolor`, `nvram`, and `roms` subfolders as described in Scenario 2 within the same directory you saved the `.vpx` file to
- Altcolor support requires that any `.cRZ` file be stored in its own directory of the same name within the `altcolor` directory. So for an alcolor file named `twenty4_150.cRZ`, create a directory `twenty4_150` *within* the `pinmame/altcolor` directory: `pinmame/altcolor/twenty4_150`
- Save the `.cRZ` and `.zip` files to their respective subdirectories. You should now have something that looks like this:

```
pinmame
  altcolor
    twenty4_150
      twenty4_150.cRZ
  nvram
  roms
    twenty4_150.zip
24 (Stern 2009)_Bigus(MOD)2.0.vpx
```

Now it is time to get these files on your device.

<a name="loadingthetable"></a>
- Select all files and folders inside the folder you initially created and compress it to a `24 (Stern 2009)_Bigus(MOD) 2.0.zip` file
- Change the extension of this file from `.zip` to `.vpxz` so that Visual Pinball can automatically recognize it when you transfer it to your device. You should now have a file named `24 (Stern 2009)_Bigus(MOD) 2.0.vpxz`
- Start Visual Pinball, tap (+) and [install the just generated `.vpxz` file](iOS#importing-tables)
- Load the table and verify that it runs. Exit back into the Visual Pinball main screen after playing a bit.
- Do a long press on the "24" table that was just installed.  A menu will pop up from which you'll select "Extract Script". Note that if the script has already been extracted, this option will instead read "View Script".

<a name="extractingthevbs"></a>These next steps are where it gets interesting. The extracted `.vbs` script will be modified to optimize the display of the DMD.

- If you are on an iPhone or iPad...
  - Open the Files App and choose "Sort By Date".
  - Open the first UUID-coded folder ([every table gets imported as a UUID](https://discord.com/channels/652274650524418078/1323445406524248090/1347012406290678065) to allow multiple installs of the same title)
- If you are on Android...
  - The folders in which the tables are stored are not directly accessible on the device. You will need to access the `.vbs` file in the table you just uploaded via the web server built into the the Visual Pinball app. It is enabled withing *Settings* and by default is not enabled.

<p align="center">
<img src="img/optimizations/webserver.jpg" width="250">
</p>

<a name="editingthescript">The following applies for either Apple or Android devices

- Rename the `.vbs` script to `.txt` so you can edit it as a text file. You can skip the renaming of the script if you use a text editor that can open files other than `.txt` directly.
- Open the script in your text editor of choice
- Search the script for a line starting with `LoadVPM`. 
- If you want altcolor support, as we do in this example, then determine if the table script already has support for colored DMD's. Add this line of code if something like it doesn't already exist, putting it *before* the line starting with `LoadVPM`.

```
Dim UseVPMColoredDMD : UseVPMColoredDMD = True
```

- Immediately following that code, add this snippet to the script file (floating DMD).

```
Sub ImplicitDMD2_Init
   Me.x = 480         'X-Position of the DMD in pixels
   Me.y = 2150        'Y-Position of the DMD in pixels
   Me.height = 200    'Height of the DMD above the playfield in pixels
   Me.rotX = 0        'X-axis rotation of the DMD in degrees
   Me.rotY = 0        'Y-axis rotation of the DMD in degrees
   Me.rotZ = 0        'Z-axis rotation of the DMD in degrees
   Me.color = RGB(255, 255, 255)   'Color of the DMD, if supported
   Me.intensityScale = 1.5
   Me.visible = true
End Sub 
```

> [!TIP]
> The text after the ticks in the code above are interpreted as comments by the VBScript interpreter. Use those comments as a guide to tweaking the values to get the DMD in the best position for your display. This will take a bit of experimentation to find the values that look best to you.

> [!TIP]
> Even though Apple users *can* make these script edits directly on their device, it might be easier to transfer the file to a desktop machine, make the edits, and transfer them back. The same methods that work for transferring the `.vpxz` file described in [Importing Tables](iOS#importing-tables) will also work for the back and forth transfer of the `.vbs` file.

- Save the changes you made to the script.
- If you had to change the extension from `.vbs` to `.txt` to open it in your editor, change it back to the original `.vbs`.
- Open the table in Visual Pinball once again. This time you should be able to enjoy playing "24" with a well positioned, colorized DMD display.
<p align="center">
<img src="https://github.com/user-attachments/assets/7bb4233c-e43d-4c48-8fed-70975528c862" width="250">
</p>

### Intermission: DMD Types and Parameter Adjustments

There are two DMD types supported by the DMD used in VPinball Standalone: Fixed DMDs and Floating DMDs.

A **Fixed DMD** has the same alignment and level as the table. With the `Me.x` and `Me.y` parameters shown in the snippet below, the *position* of the DMD relative to the top left edge of the screen can be defined. With `Me.width` and `Me.height`, the *size* of the DMD itself can be defined:
```
Sub ImplicitDMD_Init
   Me.x = 10
   Me.y = 670
   Me.width = 999
   Me.height = 64
   Me.fontColor = RGB(255, 0, 0)
   Me.visible = true
   Me.intensityScale = 1.5
End Sub
```

<p align="center">
<img src="https://github.com/user-attachments/assets/851bf8ac-de9c-4f2a-826d-c8fde594cf3e" width="350">
</p>

A **Floating DMD** is "floating" above the table. The size of the DMD itself is "fixed" so there are no `Me.width` parameter in its initialization subroutine shown in the example snippet below. It *does* have `Me.height`, but here that parameter is used to make the DMD appear larger or smaller by adjusting the distance between the DMD and the eye: the higher the DMD above the playfield, the shorter the distance to the eye and the larger the DMD appears.
```
Sub ImplicitDMD2_Init
   Me.x = 480
   Me.y = 2120
   Me.height = 400
   Me.rotX = 0
   Me.rotY = 0
   Me.rotZ = 0
   Me.color = RGB(255, 0, 0)
   Me.intensityScale = 1.5
   Me.visible = true
End Sub 
```

Here are some examples that show the effect of changing the size and rotation parameters within the Floating DMD initialization routine.

Floating DMD with `Me.rotX = 0`, `Me.rotY = 0` and `Me.rotZ = 0`

<p align="center">
<img src="https://github.com/user-attachments/assets/e3126321-b1e1-46bc-9897-4b6dd0929ac2" width="350">
</p>

---

Floating DMD with `Me.rotX = -45`, `Me.rotY = 0` and `Me.rotZ = 0`. Note that the DMD appears to have depth and gets smaller as it tilts downward toward the playfield.

<p align="center">
<img src="https://github.com/user-attachments/assets/f827be88-4169-44ac-b240-2d6162923d8b" width="350">
</p>

---

Floating DMD with `Me.rotX = 0`, `Me.rotY = -45` and `Me.rotZ = 0`

<p align="center">
<img src="https://github.com/user-attachments/assets/f8792f53-57d0-4557-a3ad-4b43264b035c" width="350">
</p>

---

Floating DMD with `Me.rotX = 0`, `Me.rotY = 0` and `Me.rotZ = -45`

<p align="center">
<img src="https://github.com/user-attachments/assets/594fafd0-3512-49cf-b67d-231666fbe517" width="350">
</p>

---

Floating DMD with `Me.height = 500`. The height of the DMD above the playfield makes it appear much larger.

<p align="center">
<img src="https://github.com/user-attachments/assets/68db1331-0fa2-4ffb-bff9-58e55fee0a7c" width="350">
</p>

---

Floating DMD with `Me.height = 50`. The DMD is now much closer to the playfield, making it appear much smaller.

<p align="center">
<img src="https://github.com/user-attachments/assets/b385feff-81f0-4db1-9e35-3e4f24c97926" width="350">
</p>

### Scenario 4: Table with DMD on Background Enabled

Previous scenarios showed how to enable the DMD display. The next complication is those tables with the DMD in "Desktopmode". These DMDs can't be moved to an other position: their position is fixed as defined in the .vbs file for Desktopmode.

Let's look at [Goldeneye (Sega 1996)_Bigus(MOD) 2.0](https://www.vpforums.org/index.php?app=downloads&showfile=16047). Install this table and its associated ROM file following the guidelines in previous scenarios. Run the table and it will come up looking like this, with the "Desktopmode" DMD displayed at the top right of the screen.

<p align="center">
<img src="https://github.com/user-attachments/assets/3a7d28bb-f5a3-4838-99a5-dfa10fb9a97e" width="350">
</p>

With the script edited for a "floating" DMD (more on this below), the table looks like this.

<p align="center">
<img src="https://github.com/user-attachments/assets/c903ef0d-47c8-4bc4-a7b5-889c8ecb18ea" width="350">
</p>


As you can see, the original "Desktopmode" DMD is still there at the top right of the screen along with the new "floating" DMD shown in the middle of the display just above the playfield. Editing the script to use a "fixed" DMD would result in a similar issue with two DMD's.

The solution is to disable the "Desktopmode" DMD so we can add a "Fixed" or "Floating" DMD in a location of our choice. To do this, the name of the Desktopmode DMD has to first be identified. One way to do this is to extract the table's `.vbs` file as explained in [Scenario 3](#scenario-3-generating-your-own-optimized-settings) and open that file in the VPinball Editor on Windows.

Once you are in the editor, follow these steps using the image below as a guide.

1. switch from Table Layout to Desktop view
2. find the Position where the unneeded DMD is shown
3. identify the Name of the "DMD" (actually a Textbox) that you want to get rid of. Here it is named `TextBox1`.

![image](https://github.com/user-attachments/assets/e81a611d-b3b3-42f2-89c5-26c61263d173)

> [!NOTE]
> The name of the DMD may vary from table to table. In [Indianapolis 500 (Bally 1995)_Bigus(MOD)[Visual Pinball X MOD]](https://www.vpforums.org/index.php?showtopic=54048), it is called `Textbox`. In [Apollo 13 (Sega 1995) 1.62](https://www.vpforums.org/index.php?app=downloads&showfile=14766), it is called `DMD`.

You can disable the unneeded DMD for GoldenEye by adding `Textbox1.visible = false` right near the start of `GoldenEye_init` in the table's `.vbs` script.

```
...
Sub GoldenEye_Init
	Vpminit me
	Textbox1.visible=false    ' This line was added to disable the unneeded DMD
	PinMAMETimer.Interval = PinMAMEInterval
	PinMAMETimer.Enabled = 1
	SatTop.IsDropped=1
	SatTop1.IsDropped=1
	SatTop2.IsDropped=1
	On Error Resume Next
...
```

Save the file and upload it back to your device as explained in [Scenario 3](#scenario-3-generating-your-own-optimized-settings). Upon running the table, you'll find that the Desktopmode DMD is gone but its background (including an outline of the DMD that we've just hidden) is still active.

<p align="center">
<img src="https://github.com/user-attachments/assets/b7c8eeb1-1c63-4101-9862-065bd57d877d" width="350">
</p>

Let's now get rid of that background by adding the line `Goldeneye.BackdropImage_DT = ""` to the script. Note that the code above that line also shows how the Floating DMD is added to the table. 

> [!NOTE]
>  Change `Goldeneye.BackdropImage_DT = ""` as appropriate for the table you are editing. This table is called `GoldenEye` within the code so the change is `Goldeneye.BackdropImage_DT = ""`. If the table was referenced as `Table1` within the code, this line would be `Table1.BackdropImage_DT = ""`.

```
Option Explicit
Randomize

On Error Resume Next
ExecuteGlobal GetTextFile("controller.vbs")
If Err Then MsgBox "You need the controller.vbs in order to run this table, available in the vp10 package"
On Error Goto 0

Const BallSize = 51.8
Const BallMass = 1.20

'*********************************************************************************************************
'***                                    to show dmd in desktop Mod                                     ***
'*********************************************************************************************************

Dim UseVPMDMD : UseVPMDMD = True
'Dim UseVPMColoredDMD : UseVPMColoredDMD = True
Sub ImplicitDMD2_Init
   Me.x = 480
   Me.y = 0
   Me.height = 450
   Me.rotX = -90
   Me.rotY = 0
   Me.rotZ = 0
   Me.color = RGB(255, 255, 0)
   Me.intensityScale = 1.5
   Me.visible = true
End Sub

Goldeneye.BackdropImage_DT = ""    ' This line was added to disable the background
 
LoadVPM "01200100","SEGA2.VBS",3.1
...
```

Here is the result. On some tables, disabling the background might result in a grey background instead of a black one 🤷‍♂️. 
All that is left to do at this point is to position the playfield as you like it per the guidance in other scenarios.

<p align="center">
<img src="https://github.com/user-attachments/assets/dab0949c-c6dc-473c-89d9-00091155d6c8" width="350">
</p>

### Scenario 5: Table with DMD on Backglass-Background enabled
Most steps needed here are identical done before. Our example this time is [Dungeons & Dragons (Bally 1987) Siggis Mod](https://vpuniverse.com/files/file/19244-dungeons-dragons-bally-1987-siggis-mod/).

<p align="center">
<img src="https://github.com/user-attachments/assets/eba00570-4de9-4fa7-b3e4-270fa6159fd6" width="350">
</p>

The DMD here is done in a totally different way than the previous scenario. A `DMD.visible = false` doesn't work. That's because every table started on the mobile version of VPX-Standalone is running as if it were in Desktopmode, *and* the DMD on the background on tables like this one is *only* shown in Desktopmode.

Search the Script for an expression `if Desktopmode then`. This expression is the same as `if Desktopmode = true then`. In this case Desktopmode is `true` when running on Standalone mobile because as just mentioned, Standalone always runs tables on mobile in Desktopmode. To get rid of the build in DMD Desktopmode has to become `false`. That's done here, a `if Desktopmode then ...` has to be modified to `if Desktopmode = false then ... `. Of course, there are other Possibilities to get rid of the DMD, but this kind is the easiest and can be reversed with a little effort if necessary.

```
Sub DisplayTimer_Timer()
    Dim chgLED, ii, num, chg, stat, obj
	chgLED = Controller.ChangedLEDs(&Hffffffff, &Hffffffff)
	If Not IsEmpty(chgLED) Then
		If DesktopMode = false Then '<- changed from ... If Desktopmode then ...
			For ii = 0 To UBound(chgLED)
				num = chgLED(ii, 0) : chg = chgLED(ii, 1) : stat = chgLED(ii, 2)
				if (num < 32) then
					For Each obj In Digits(num)
						If chg And 1 Then obj.State = stat And 1
						chg = chg\2 : stat = stat\2
					Next
				End If
			Next
		End If
    End If
End Sub
```

To disable the DMD the expression has to be changed to `false` as shown above. That will give this result:

<p align="center">
<img src="https://github.com/user-attachments/assets/be94d32a-7836-477c-8d8a-70a394ba61b3" width="350">
</p>

The next step is to disable the background and reposition the playfield
```

Sub ImplicitDMD2_Init
   Me.x = 480
   Me.y = 0
   Me.height = 300
   Me.rotX = -90
   Me.rotY = 0
   Me.rotZ = 0
   Me.color = RGB(255, 0, 0)
   Me.intensityScale = 1.5
   Me.visible = true
End Sub

table1.BackdropImage_DT = ""
```


That will give this result:

<p align="center">
<img src="https://github.com/user-attachments/assets/83c4d3f9-ab44-4cfb-8f6b-833a904e726a" width="350">
</p>

### Scenario 6: Tweaking Original Tables That Use FlexDMD

This scenario shows how a FlexDMD-based table can be tweaked to adjust the type, position, and size of the DMD. We'll be using "SOTN (Mephisto MOD)" for this example.

- First off, [download the table from VPUniverse](https://vpuniverse.com/files/file/11454-sotn-mephisto-mod)
- Next you want to set yourself up to edit the `.vbs` table script. We went over [loading the table on your device](#loadingthetable), [extracting the `.vbs` file](#extractingthevbs), and [loading the script into an editor](#editingthescript) in detail in Scenario 3 and won't repeat those instructions here.
- Once you have the `.vbs` file loaded into an editor, search through the script for a piece of code that looks like this:

```
Option Explict
Randomize
```

> [!TIP]
> Generally speaking, Visual Basic is not case sensitive when it comes to keywords or variable names, so `Dim FlexDMD, UseFlexDMD` and `DIM FLEXDMD, USEFLEXDMD` are equivalent. One of the few exceptions is path & file names. That has already come up in earlier discussion on this page.

- Paste in the following code snippet *after* the two lines above. It enables both a "floating" and a "fixed" FlexDMD. Only one of these is needed, and it is up to you to decide what works and looks the best. The DMD that is not needed should be disabled by setting `Me.visible = false` within the respective DMD's subroutine.

```
Dim FlexDMD, UseFlexDMD
Sub ImplicitDMD_Init  ' This code for setting up Fixed FlexDMDs
   Me.x = 200          ' X-Position
   Me.y = 689          ' Y-Position
   Me.width = 600      ' DMD Width
   Me.height = 50      ' DMD Height
   Me.fontColor = RGB(255, 255, 255)
   Me.visible = true   ' Set this to false to disable this Fixed FlexDMD
   Me.intensityScale = 1.5 
   Me.timerenabled = true
End Sub

Sub ImplicitDMD2_Init  ' This code is for setting up Floating FlexDMDs
   Me.x = 476          ' X-Position
   Me.y = 50           ' Y-Position
   Me.height = 300     ' Height above the Playfield
   Me.rotX = -90       ' X-Axis Rotation
   Me.rotY = 0         ' Y-Axis Rotation
   Me.rotZ = 0         ' Z-Axis Rotation
   Me.color = RGB(255, 255, 255) ' If using full color, 255 for RGB is needed
   Me.intensityScale = 1.5
   Me.visible = true   ' Set this to false to disable this Floating FlexDMD
End Sub

Sub ImplicitDMD_Timer
   Dim DMDp: DMDp = FlexDMD.DMDColoredPixels
   If Not IsEmpty(DMDp) Then
      DMDWidth = FlexDMD.Width
      DMDHeight = FlexDMD.Height
      DMDColoredPixels = DMDp
   End If
End Sub
```

When you are done you should have something that looks like this:
```
Option Explict
Randomize

Dim FlexDMD, UseFlexDMD
Sub ImplicitDMD_Init   ' This code for setting up Fixed FlexDMDs
   Me.x = 200          ' X-Position
...
```

- The code pasted in above contains the statement `Dim FlexDMD`. This can appear *once and only once* in the script or it will it to crash. Search for a second occurrence of `Dim FlexDMD` within the script. If it exists, either comment the line out by putting a tick mark (`'`) at the start of the line, or delete the line entirely.

- The code pasted in above also defines `UseFlexDMD` (`Dim FlexDMD, UseFlexDMD` is equivalent to `Dim FlexDMD` on one line and `Dim UseFlexDMD` on the next line). As is the case with `FlexDMD`, `UseFlexDMD` can appear *once and only once* in the script or it will cause it to crash. Search for a second occurrence of `Dim UseFlexDMD` within the script. If that exists, either comment the line out by putting a tick mark (`'`) at the start of the line, or delete the line entirely.

- Sometimes a snippet of code like this can be found right after the code discussed above. If it exists, you **must** change the `UseFlexDMD = false` to `UseFlexDMD = True` for things to work.

```
' Use FlexDMD if in FS mode
Dim UseFlexDMD
If Table1.ShowDT = True then
   UseFlexDMD = false  '<- Must to be changed -> True 
Else
   UseFlexDMD = True
End If
```

- With all these changes made, transfer the updated table script to your device and test it out.

### Scenario 7: Using FlexDMD as an UltraDMD Replacement

UltraDMD is an older method of rendering a DMD for original tables. UltraDMD is "outdated" and no longer under development but is still used for some tables: Diablo, Kiss (Stern 2015), JAWS, and Master of the Universe to mention a few. The UltraDMD files are stored in a separate folder next to the `.vpx` file. The folder name is also case sensitive: if not written exactly the same as in the script, the folder won't be found e.g.`diablo.UltraDMD`

[Running an UltraDMD table with FlexDMD](https://github.com/vbousquet/flexdmd/blob/master/docs/UltraDMD.md)

The mobile version of VPX Standalone doesn't support UltraDMD, so FlexDMD is needed as a replacement. This part only requires copy & pasting. Then the steps described in [Scenario 4](#scenario-4-tweaking-original-tables-that-use-flexdmd) have to be done as well.

> [!IMPORTANT]
> The mobile version of VPX Standalone can't handle the `.wmv` files for animation often used in UltraDMD animations. These files have to be converted from `.WMV` to animated `.GIF`.

![image](https://github.com/user-attachments/assets/ac1d2d4a-a6e8-4379-addb-1dfe301861d6)

Once those conversions are done, search the script for `.WMV` and replace every occurrence with `.GIF`.

> [!IMPORTANT]
> Check the Table1_exit Subroutine, UltraDMD is closed propperly, otherwise VPX-Standalone might crash and not close when you exit the Table.

... to be continued ...

## Image Resizing

### Basic Image Resizing

That phones and tablets can run Visual Pinball at all is *really* impressive considering their limitations. Many tables run great, but those tables with very high resolution textures and the like can push even top-end devices to their limits.

That is where [docker-vpxtool-resize](https://github.com/jsm174/docker-vpxtool-resize/tree/master) comes in. As its name suggests, it builds a [Docker](https://www.docker.com/) image that will automatically reduce the size of images within a `.vpx` file. The default reduction shrinks most images to 25% of their *original* size. In other words, an 8Kx8K texture image as used in some tables by [V-Pin Workshop](https://www.vpinworkshop.com) will be shrunken down to 2Kx2K in size.

If you don't want to use Docker, the resizing script [can be downloaded as a raw file](https://github.com/jsm174/docker-vpxtool-resize/raw/refs/heads/master/resize.sh). You'll need [vpxtool](https://github.com/francisdb/vpxtool) and [ImageMagick](https://imagemagick.org/) installed as dependencies on your Mac or Linux machine. Just remember to make the script executable before trying to run it:

```
  chmod +x resize.sh
```

The script can also be edited if you want to tweak the resizing percentage. Look for this line in the script

```
  magick "$file" -resize 25% "$file"
```

and change the percentage as you wish. Values greater than 25% will compress the image less, and vice versa.


### Advanced Image Resizing

> [!NOTE]
> The process described here currently requires access to a Windows PC with the Visual Pinball software installed - it requires the Image Manager built into that version's editor. This editor is not available on the Standalone version on which the mobile and tablet versions of VPX are based.

If the table uses FlexDMD (e.g. [Daredevil and the Defenders 2.0](https://vpuniverse.com/files/file/18196-daredevil-and-the-defenders-2o/)), the  script will shrink the FlexDMD artwork too, breaking how it displays in the process. The script is also limited in that it can only replace compressed artwork of the same filetype as that already inside the `.vpx` file, meaning that it can't automatically switch to a compressed image format that might give better results for use on phones and tablets. The script can also backfire: some [V-Pin Workshop](https://www.vpinworkshop.com) tables can actually increase in size instead of decrease after running it. This might be caused by the original compression of the Blender-generated artwork being somehow lost in the conversion process.

Getting better results is doable but takes more work. Here is a high-level description of one possible workflow for doing so for "Daredevil and the Defenders 2.0".

- [Download the file](https://vpuniverse.com/files/file/18196-daredevil-and-the-defenders-2o) to your Windows PC with Visual Pinball installed and unzip it.
- Load the table into Visual Pinball on Windows
- Open Visual Pinball's Image Manager

![Visual Pinball Image Manager](img/optimizations/ImageManager.jpg)

- Click on the `Raw Size` column so that the largest files are shown at the top of the winow.
- Export the largest files by clicking the `Export` button. You can select multiple files at the same time except for Blender generated EXR-files: these have to be exported one by one. **Never resize or compress LUT-Files**: they aren't compressible and will render VPinball unable to display the table properly.
- When you've finished exporting the images you want to work on, start [GIMP](https://www.gimp.org/downloads/) and select [Batch Image Manipulation](https://alessandrofrancesconi.it/projects/bimp/)

![image](https://github.com/user-attachments/assets/953753d9-7263-4a47-9b9e-5ab8959d4366)

- BIMP works on the idea of stacking image manipulation steps one after the other. To get started, click on the `Add` button to choose a function to execute. We'll start by resizing a batch of images so select `Resize` from the menu that pops up after clicking `Add`.

![image](https://github.com/user-attachments/assets/f4723a27-6078-4296-83b6-27fdc9375869)

- Fill in the horizontal and vertical resize ratios, using the same value for both to keep the aspect ratio the same. A ratio of 50% is shown in the example below. Click `OK` when done.

![image](https://github.com/user-attachments/assets/5d725316-f9a8-4f89-8215-f784d9dff4a1)

- Click `Add` again and choose the menu option to change the file format and compression type

![image](https://github.com/user-attachments/assets/5421c9b0-2476-408e-9a1e-6878d79799d6)

- Select `WebP` as the compression/filetype from the drop-down list. The suggested values shown below are a good starting point.

![image](https://github.com/user-attachments/assets/40a41e93-fbc9-48df-a452-ffaf34b30141)

- When done, select the files you want to resize / compress and start the process. Pay attention to where GIMP stores the new output files.
- When GIMP has finished, start replacing the files using the Visual Pinball Image Manager once again. Use the `Reimport From` button in Image Manager so the path of the new file can be specified. Files have to be reimported one at a time.

> [!NOTE]
> In the image below, the `Name` given to the image in the first column does not have to be the same as the filename in the `Import Path` in the second column. The `Name` is just a quick shorthand way of referring to the image in other parts of the table. In case you are curious, these associations are kept within a file named `images.json` that you can inspect if you extract the table in a program like `vpxtool`.

![Name Vs Import Path](img/optimizations/NameVsPath.jpg)

 - Once you have reimported all the modified images, save the table and load it on to your device for testing.

> [!NOTE]
> if using GIMP 3.xx , BIMP Plugin does not work.
> [Batcher](https://kamilburda.github.io/batcher/) can used instead

## Fix Leftover Image Artifacts

Sometimes there are some spurious visual artifacts that show up on tables when played on mobile devices or tablets. [Doctor Who (Bally 1992) VPW Mod](https://vpuniverse.com/files/file/9325-doctor-who-bally-1992-vpw-mod/) shows an example of this.

<p align="center">
<img src="https://github.com/user-attachments/assets/43e1385d-6256-4c6b-8cd2-eb04dcde2e9d" width="350">
</p>

These artifacts are lamps that are used when playing this table in Desktop mode. To hide them, they have to first be identified. Windows users can load the table into Visual Pinball and, within the Editor, switch the view to "Backglass" by clicking the Pinball icon on the left side of the Editor

<p align="center">
<img src="https://github.com/user-attachments/assets/339d11df-f5f1-40f5-9cde-7cfbdea5a971" width="350">
</p>

To identify the Number/Name of the item, just click on the problematic image. When you do, its name will be shown on the right side of the Editor. Going through this process one-by-one will identify the seven lamps on this table that are causing the issue. Note the names of each of them.

To fix this, open the `.vbs` script and set the identified object's `visible` property to `0` in the code:

```
l48bg.visible=0
l36bg.visible=0
l82bg.visible=0
l71bg.visible=0
l72bg.visible=0
l23bg.visible=0
l67bg.visible=0
```

The result should look like this:

<p align="center">
<img src="https://github.com/user-attachments/assets/28c888f8-11ae-4085-82e3-8c5df39f03a4" width="350">
</p>

---

Pinball Magic (Capcom) is another example. Depending on who made or modified the table, the artifact will be more or less visible.

<p align="center">
<img src="https://github.com/user-attachments/assets/d39cd360-092a-44f8-8daf-bbab854a57b2" width="350">
</p>

To identify this artifact, you can disable the different layers using the VPX Editor on Windows.

<p align="center">
<img src="img/optimizations/EditorLayers.jpg" width="350">
</p>

When the artifact disappears, enable the last disabled layer and expand it. Then disable one piece after another within that layer until the artifact is identified. This particular artifact was identified as `Primitive69`. To hide it, just set its `visible` property to `0` in the `.vbs` script like the hiding of the lamps in the previous example.

```
Primitive69.visible=0
```
