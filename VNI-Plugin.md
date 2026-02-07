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

![recording-2026-02-07-06-24-51-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/1e43c063-7056-4366-8f07-9c160681064d)

* [Apollo 13](https://vpuniverse.com/files/file/5780-apollo-13/)

![recording-2026-02-07-06-18-28-ezgif com-video-to-gif-converter (1)](https://github.com/user-attachments/assets/288ce48e-6d25-40f4-a44c-22623adf49d3)

* [Attack from Mars](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/AFM%20113b/afm_113b/)

![Attack from Mars](https://github.com/user-attachments/assets/6831a32b-3163-4b05-ba00-51c458efa255)

* [Austin Powers](https://vpuniverse.com/files/file/5690-austin-power/)

![recording-2026-02-07-06-09-58-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/37a573fa-ae92-48e4-b251-e9c1e3507d4b)

* [Baywatch](https://pinside.com/pinball/forum/topic/pin2dmd-colorization-of-baywatch?fbclid=IwVERTSAPsL81leHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR7YpmMVs90fs13icPvJksbgEGMBhtVO9Njf84elXX9XbElBiWxa4bq0sYB-vg_aem_AGztzd_bRAJXwaK1oImmIw)

![baywatch](https://github.com/user-attachments/assets/08fbb12a-90c3-4dd6-93f2-6a00a2db50b0)

* [Batman - false Colors](https://vpuniverse.com/files/file/5777-batman-data-east-1991/)
* Batman Forever
* Bram Stoker's Dracula

![recording-2026-02-07-06-30-01-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/92664d07-f665-419a-88c6-314036c92886)

* Bushido

![recording-2026-02-07-07-22-54-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/56a534ea-2e26-4a0c-873b-352e0f2ee603)

* [Cactus Canyon](https://vpuniverse.com/files/file/10073-cactus-canyon-colorization-v-10-64-colors/)

![recording-2026-02-07-07-28-34-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/53a7ad01-efa3-4cdb-a883-18407c20e923)

* [Champions Pub](https://vpuniverse.com/files/file/8572-champion-pub-pin2dmd-64-colors/)

![recording-2026-02-07-07-36-16-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/1f82e01a-dfc7-4a88-9961-56c761dc68cb)

* Creature of the black Lagoon

![recording-2026-02-07-08-13-26-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/ae7ccd42-5943-4361-96cd-2644efc512b2)

* [CSI](https://mega.nz/folder/ENh1BS6R#7o4aoWeh3NfMiNfd-EY77Q)

![recording-2026-02-07-08-17-03-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/a1f80877-868d-4d52-bb35-ff8702dbd8e2)

* [Checkpoint - false or missing Colors](https://vpuniverse.com/forums/topic/3636-dataeast-checkpoint/)

![recording-2026-02-07-07-44-36-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/818f919c-9cf5-4bdb-a7ce-0712410b4dd9)

* [Cirqus Voltaire](https://vpuniverse.com/files/file/5912-cirqus-voltaire-bally-1997/) 

![recording-2026-02-07-08-05-54-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/fd0bacf5-af73-4b17-9a29-5c4f3de86f42)

* Congo

![recording-2026-02-07-07-58-12-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/fb0e3987-4b01-4c42-9e5d-65e55a125cd5)

* [Demolition Man](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/dm_h6/dm_h6/)

![recording-2026-02-07-08-28-07-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/167098fb-bebc-44e2-bfb8-5f9ff844c70c)

* Dirty Harry

![recording-2026-02-07-08-33-17-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/f2b598cf-c115-450f-b4bc-24251a13174a)

* The Flintstones

![recording-2026-02-07-08-37-06-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/a33e767a-1e47-4d7f-97f0-294fd0dc1979)

* [Frankenstein](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/frankst%20DMD-XL%20ONLY/frankst/)

![recording-2026-02-07-08-42-24-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/54e2bc78-0286-4683-ba98-b2312bd0ed7d)

* Fish Tales

![recording-2026-02-07-08-47-46-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/a7105955-e8cd-4953-9a0a-3bcd6d021d98)

* [Getaway, High Speed II](https://vpuniverse.com/files/file/5537-getaway-pin2dmd/)

![recording-2026-02-07-08-59-08-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/11a6d083-c626-495d-a7c2-67a09c0fc9eb)

* [Gilligan's Island](https://vpuniverse.com/files/file/5664-gilligans-island/)

![recording-2026-02-07-09-05-45-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/ad1eca36-4c89-461b-a4f7-ee917e5a1234)

* [Godzilla](https://vpuniverse.com/files/file/5569-godzilla-vpin/)

![recording-2026-02-07-09-09-37-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/dd37a776-058e-4a6d-a7a7-a65df26e5f4e)

* [Guns 'n Roses](https://vpuniverse.com/files/file/5564-guns-n-roses-data-east/)

![recording-2026-02-07-09-13-31-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/1c34a198-6515-429d-8c03-45910db0ab7a)

* [Hook - false Colors](https://vpuniverse.com/forums/topic/3656-data-east-hook-colorization/)
* ID4
<img width="540" height="151" alt="Screenshot 2026-02-06 220840" src="https://github.com/user-attachments/assets/5fbcdced-736b-42ac-af0b-c5e0d8163f72" />

* Indianer Jones - the Pinball Adventure
* [Indianapolis 500](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Indianapolis/)
<img width="515" height="133" alt="Screenshot 2026-02-06 220919" src="https://github.com/user-attachments/assets/4f50acb3-942d-4d05-8ea3-2c232be376ad" />

* Johnny Mnemonic
<img width="513" height="127" alt="Screenshot 2026-02-06 223501" src="https://github.com/user-attachments/assets/d583e242-ae8e-45ad-96d4-80b266560495" />

* [Judge Dreadd](https://vpuniverse.com/files/file/6305-judge-dredd-jd/)
* [Junk Yard](https://vpuniverse.com/files/file/11697-junk-yard-williams-1996-dmd-64-colors-vpin/)
<img width="517" height="135" alt="Screenshot 2026-02-06 221019" src="https://github.com/user-attachments/assets/e09a91db-916f-48ea-bfe6-299e421c4c6a" />

* [Jurassic Park Lost World](https://vpuniverse.com/forums/topic/7843-jurrasic-park-lost-world-wip/)
* [Jurassic Park](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/jupk%20513/) 
* [Last Action Hero](https://vpuniverse.com/files/file/5882-last-action-hero/)
<img width="523" height="136" alt="Screenshot 2026-02-06 223700" src="https://github.com/user-attachments/assets/508d0b00-df63-4239-9fef-99eb8a040bf3" />

* [Lethal Weapon 3](https://vpuniverse.com/files/file/5851-lethal-weapon-3-pin2dmd-for-virtual-machine-160/)
<img width="513" height="131" alt="Screenshot 2026-02-06 223805" src="https://github.com/user-attachments/assets/e0dfa4c8-8d43-4970-8f95-f3a0033b4ed1" />

* Lord of the Rings
<img width="515" height="136" alt="Screenshot 2026-02-06 221200" src="https://github.com/user-attachments/assets/094990b1-6f31-461c-82ad-a65d6f85897b" />

* Mario Andretti
<img width="514" height="129" alt="Screenshot 2026-02-06 223908" src="https://github.com/user-attachments/assets/7bbfc200-4cc1-4bf5-bf0d-ba0e4208578d" />

* [Medieval Madness](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Mm%20109c/mm_109c/)
<img width="514" height="130" alt="Screenshot 2026-02-06 224154" src="https://github.com/user-attachments/assets/568b6fcb-e7fc-4032-b710-0d11776c2454" />

* Monopoly
<img width="513" height="132" alt="Screenshot 2026-02-06 224214" src="https://github.com/user-attachments/assets/c02ad26f-b6fa-4622-a1e4-760770edd4f4" />

* [Monster Bash](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/mb_106b/mb_106b/)
<img width="516" height="127" alt="Screenshot 2026-02-06 224344" src="https://github.com/user-attachments/assets/51dd879a-480e-49f2-91f0-06ae1df91efa" />

* Party Zone
* Pirates of the Carrebean
<img width="514" height="132" alt="Screenshot 2026-02-06 224609" src="https://github.com/user-attachments/assets/97270cde-292d-4b76-b702-1052cc909af2" />

* Popeye saves the World
<img width="514" height="129" alt="Screenshot 2026-02-06 224649" src="https://github.com/user-attachments/assets/ac0d424e-5beb-4f12-ac84-0b643ba2ff4b" />

* [Ripleys belief it or not](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Rypleysf/ripleysf/)   [ Link 2 ](https://cloud.mail.ru/public/4J3M/4DBpcxhH7)   [ Link 3 ](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Rypleysf/ripleysf/)
<img width="513" height="133" alt="Screenshot 2026-02-06 224752" src="https://github.com/user-attachments/assets/10e6b308-aec7-4657-8cae-48d5087f5410" />

* [Rollercoaster Tycoon](https://vpuniverse.com/files/file/5660-rollercoaster-tycoon/)
* Safe Cracker
<img width="514" height="127" alt="Screenshot 2026-02-06 224918" src="https://github.com/user-attachments/assets/9ebc9f2f-9570-4e93-a9d6-48839ab25cb2" />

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