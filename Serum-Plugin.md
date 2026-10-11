> [!CAUTION]
> This page [has been archived](Archived-Pages). Make changes on [Altcolor](altcolor) instead.

The SERUM-Plugin is an other Plugin used for Altcolor.

Here you will see how a Table is or should be organized with his Subfolders.

```
Table Name (Manufacturer Year)/              <= We created a dedicated folder to hold all the files for this table
├── Table file v1.1.vpx                      <= This is the main VPX file
├── Table file v1.1.ini                      <= This file holds the table setting overrides
├── Table file v1.1.vbs                      <= For some reason, we decided to override the table script by a custom script
├── Table file v1.1.scv                      <= ScoreView plugin will use this layout file if present (otherwise defaulting to its global scoreview folder)
├── Table file v1.0.vpx                      <= For example, we decided to keep an older version for reference
├── Table Name (Manufacturer Year).directb2s <= We chose to name the backglass after the folder name, as it is shared between all table versions
├── Table Name (Manufacturer Year).info      <= This is an information file to store frontend datas, we decided to name after the folder name (not directly linked to VPX, see below)
├── Installation.txt                         <= Additional file the table authors decided to include
├── Rulesheet.pdf                            <= Additional file the table authors decided to include
├── altsound/                                <= AltSound plugin will look here for altsound datas
│   └── xxx
│       └── ...
├── cache/                                   <= VPX cache some informations for smoother play, they will be stored here
│   └── ...
├── medias/                                  <= This is a common folder to store frontend files (not directly linked to VPX, see below)
│   ├── (Backglass) Table Name (Manufacturer Year).mp4
│   ├── (Playfield) Table Name (Manufacturer Year).mp4
│   ├── (Wheel) Table Name (Manufacturer Year).apng
│   └── ...
├── music/                                   <= Folder from which music are loaded when script use the PlayMusic command
│   ├── Multiball Theme.ogg
│   └── ...
├── pinmame/                                 <= PinMAME plugin will look here for rom & nvram files
│   ├── roms/
│   │   ├── xxx.zip
│   │   └── yyy.zip
│   └── nvram/
│       ├── xxx.nv
│       └── yyy.nv
├── pupvideos/                               <= PinUp player plugin will look here for pinup videos
│   └── xxx
│       └── ...
├── scripts/                                 <= When a table loads additional script, they are searched here as well as in core script folder
│   └── ...
├── serum/                                   <= Serum plugin will look here for colorization files
│   └── xxx
│       └── xxx.crz
├── vni/                                     <= VNI plugin will look here for colorization files
│   └── xxx
│       └── xxx.pal
│       └── xxx.vni
├── Table Name.UltraDMD/                     <= Folder with FlexDMD or UltraDMD content (name is directly defined in the table script)
│   └── ...
└── user/                                    <= VPX stores values saved from script in this folder
    └── VPReg.stg
```

For Example "24 (Stern 2009) VPX08 (DT-FS-FSS-VR) v.2.1", Table uses a Rom named "**twenty4_150**". 
To use this Table with Altcolor, we need a serum Folder next to the VPX-File.
Inside the serum Folder, we need a Folder named like the Rom, here **twenty4_150** .
Inside the **twenty4_150** Folder the altcolor File is stored. The Files must have the same Name as the Rom. In this Case they are named **twenty4_150.cROMc**.

You might find older **Serum** Files with the Extension **crz**, these work too. During runtime these Files are extracted and saved in the new Format called **cROMc**.

If you have done everything right, it should look like this -> 
<img width="820" height="1180" alt="image" src="https://github.com/user-attachments/assets/c1286f15-ae24-4d84-889f-f93654004b95" />

Serum Colorisation can be found at [Vpuniverse](https://vpuniverse.com/files/category/173-serum-dmd-colorizations/)

