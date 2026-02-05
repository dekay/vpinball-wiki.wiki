<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

> [!IMPORTANT]
> Only unencrypted colorization files are supported.

The VNI-Plugin is a 2nd Plugin used for Altcolor.

## Plugin Setup

Here you will see how a table is or should be organized with its subfolders.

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

For Example "Adventures of Rocky and Bullwinkle and Friends (Data East 1993) v1.06", Table uses a Rom named "**rab_320**". 
To use this Table with Altcolor, we need a vni Folder next to the VPX-File.
Inside the vni Folder, we need a Folder named like the Rom, here **rab_320**.
Inside the **rab_320** Folder the altcolor Files are stored. The Files must have the same Name as the Rom. In this Case they are named **rab_320.pal** and **rab_320.vni**.
> [!IMPORTANT] 
> Files can be named as on a usual VisualPinball Installation pin2dmd.vni and pin2dmd.pal.
> Also you can use pinmame/Altcolor/romname to put the Files in.

If you have done everything right, it should look like this -> 
![25724](https://github.com/user-attachments/assets/61893841-21e6-48c9-acff-fd737e2b71ad)

## Tested PAL & VNI Combinations

These Altcolors were tested on the mobile version on VPinball Standalone 10.8.1 shortly after the plugin's release and at least partially work. Most Links are taken from the [VisualPinball Spreadsheet](https://virtualpinballspreadsheet.github.io/games), others found following discussions on VPUniverse. If a link is missing, it's up to you to find it, but it might still be somewhere.  Note that an Altcolor available in Serum cROMc format might be a better choice than PAL & VNI.

![image](https://github.com/user-attachments/assets/58115fdc-9e6d-441b-ba10-9ff8dc1ed798)

* Aaron Spelling (Data East 1992)
* [Adventures of Rocky and Bullwinkle and Friends](https://vpuniverse.com/files/file/5598-adventures-of-rocky-and-bullwinkle-and-friends/?fbclid=IwVERTSAPsL3RleHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR7JPHN3pu5VZyhHRDPknSulifws3MVGlL5CEcvTzvjheEoJv9kOyHFShfDI1w_aem_56PUaFlc3kUGzGL8vfqUUg)
* [Apollo 13](https://vpuniverse.com/files/file/5780-apollo-13/)
* [Attack from Mars](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/AFM%20113b/afm_113b/)
* [Austin Powers](https://vpuniverse.com/files/file/5690-austin-power/)
* [Baywatch](https://pinside.com/pinball/forum/topic/pin2dmd-colorization-of-baywatch?fbclid=IwVERTSAPsL81leHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR7YpmMVs90fs13icPvJksbgEGMBhtVO9Njf84elXX9XbElBiWxa4bq0sYB-vg_aem_AGztzd_bRAJXwaK1oImmIw)
* [Batman - false Colors](https://vpuniverse.com/files/file/5777-batman-data-east-1991/)
* Batman Forever
* Bram Stoker's Dracula
* Bushido
* [Cactus Canyon](https://vpuniverse.com/files/file/10073-cactus-canyon-colorization-v-10-64-colors/)
* [Champions Pub](https://vpuniverse.com/files/file/8572-champion-pub-pin2dmd-64-colors/)
* Creature of the black Lagoon
* [CSI](https://mega.nz/folder/ENh1BS6R#7o4aoWeh3NfMiNfd-EY77Q)
* [Checkpoint](https://vpuniverse.com/forums/topic/3636-dataeast-checkpoint/)
* [Cirqus Voltaire](https://vpuniverse.com/files/file/5912-cirqus-voltaire-bally-1997/) 
* Congo
* [Demolition Man](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/dm_h6/dm_h6/)
* Dirty Harry
* The Flintstones
* [Frankenstein](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/frankst%20DMD-XL%20ONLY/frankst/)
* Fish Tales
* [Getaway, High Speed II](https://vpuniverse.com/files/file/5537-getaway-pin2dmd/)
* [Gilligan's Island](https://vpuniverse.com/files/file/5664-gilligans-island/)
* [Godzilla](https://vpuniverse.com/files/file/5569-godzilla-vpin/)
* [Guns 'n Roses](https://vpuniverse.com/files/file/5564-guns-n-roses-data-east/)
* [Hook - false Colors](https://vpuniverse.com/forums/topic/3656-data-east-hook-colorization/)
* ID4
* Indianer Jones - the Pinball Adventure
* [Indianapolis 500](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Indianapolis/)
* Johnny Mnemonic
* [Judge Dreadd](https://vpuniverse.com/files/file/6305-judge-dredd-jd/)
* [Junk Yard](https://vpuniverse.com/files/file/11697-junk-yard-williams-1996-dmd-64-colors-vpin/)
* [Jurassic Park Lost World](https://vpuniverse.com/forums/topic/7843-jurrasic-park-lost-world-wip/)
* [Jurassic Park](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/jupk%20513/) 
* [Last Action Hero](https://vpuniverse.com/files/file/5882-last-action-hero/)
* [Lethal Weapon 3](https://vpuniverse.com/files/file/5851-lethal-weapon-3-pin2dmd-for-virtual-machine-160/)
* Lord of the Rings
* Mario Andretti
* [Medieval Madness](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Mm%20109c/mm_109c/)
* Monopoly
* [Monster Bash](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/mb_106b/mb_106b/)
* Party Zone
* Pirates of the Carrebean
* Popeye saves the World
* [Ripleys belief it or not](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Rypleysf/ripleysf/)   [ Link 2 ](https://cloud.mail.ru/public/4J3M/4DBpcxhH7)   [ Link 3 ](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Rypleysf/ripleysf/)
* [Rollercoaster Tycoon](https://vpuniverse.com/files/file/5660-rollercoaster-tycoon/)
* Safe Cracker
* Scared Stiff
* Shaq Attaq 2
* [Simpsons Pinball Party](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Simpprty/simpprty/)
* [Sopranos](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Sopranof/sopranof/)
* [Southpark](https://vpuniverse.com/files/file/5577-south-park-sega/)
* Star Trek Limited Edition 
* [Star Trek Next Generation](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_non_patche/sttng_pin2dmd_1.02_vpin/)
* Starship Troopers 2
* [Star Wars](https://vpuniverse.com/files/file/5503-star-wars-data-east-colorization/)
* [Street Fighter 2](https://vpuniverse.com/files/file/5538-street-fighter-ii/)
* [Super Mario Brothers](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Smb3/smb3/)
* [Super Mario Mushroom](https://drive.google.com/drive/folders/10eXKRpVA0K1Vpi0Eafn0AA1MEgnYjH20)
* [Tales of Arabian Nights](https://vpuniverse.com/forums/topic/3711-tales-of-the-arabian-nights-colorization/)
* [Tales of the Crypt](https://vpuniverse.com/files/file/5764-tales-from-the-crypt-data-east-1993/)
* Tee'd off
* [Terminator 2](https://vpuniverse.com/files/file/5749-terminator-2-vp-files-by-malenko-and-endprodukt/)
* Terminator 3
* [The Addams Family](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/Altcolor/TAF_1.16/)
* [Theatre of Magic](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/tom_14hb/)
* [The Shadow](https://vpuniverse.com/files/file/5586-the-shadow/)
* Twilight Zone
* [White Water](https://vpuniverse.com/files/file/5755-white-water-by-endprodukt/)
* Who dunit
* [World Cup Soccer](https://drive.google.com/file/d/1TSATRWXJHxkcAOF75MmtrqHPJzpOXveN/view?usp=drivesdk)
* World Poker Tour
* [WWF Royal Rumble](https://vpuniverse.com/files/file/5504-royal-rumble-data-east-colorization/)
* X-Files
* [X-Men Limited Edition](https://vpuniverse.com/files/file/5506-x-men-le-stern-colorization/) [Link 2](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/xmn_151/xmn_151/)

If you find missing files, feel free to add them here.