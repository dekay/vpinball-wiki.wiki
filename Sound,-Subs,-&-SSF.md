<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->
<!-- Inserting images looks like ![Logging Settings](img/general/LoggingSettings.jpg) -->
<!-- Inserting anchors looks like <a name="tree"></a> -->

> [!NOTE]
> This page is just getting off the ground

## Table of Contents

- [Sound](#sound)
  - [Missing Sound in Some Tables](#missing-sound-in-some-tables)
- [Subs](#subs)
  - [Sub Selection](#sub-selection)
  - [Sub Design](#sub-design)
- [SSF - Surround Sound Feedback](#ssf---surround-sound-feedback)
  - [Amplifier Selection](#amplifier-selection)
  - [Shaker and Exciter Selection](#shaker-and-exciter-selection)
  - [Minimizing Hardware - Equalizer APO and Friends](#minimizing-hardware---equalizer-apo-and-friends)

## Sound

### Missing Sound in Some Tables

Missing sound in PinMAME-based tables is often caused by a ROM `.zip` file missing the sound-related files. Like [MAME](https://www.mamedev.org/), [PinMAME](https://github.com/vpinball/pinmame) has the concept of "split sets". A split set is one where the parent set contains all of the normal data it should (table code + sound files), and the clone sets contain only what has changed as compared to the parent set (e.g. new bug fixes to the original table code) to save space. If you are playing a PinMAME-based table (one that requires ROMs) in VPinball 10.8.1+, you will likely have a `pinmame/roms` directory within the folder for a given table. That folder needs a complete set of files for everything to work properly, including any sound files.

For example, [White Water (Williams 1993)](https://virtualpinballspreadsheet.github.io/games?game=LJRH3fKk) calls up a ROM named `ww_lh6` so it will search for `ww_lh6.zip` starting in the folder `White Water (Williams 1993)/pinmame/roms`. Now depending on where you downloaded that file from, `ww_lh6.zip` will include either a single file `ww_lh6.rom` or these four files, the first three of which total 896 kB of sampled audio.

```
ww_u15.l1
ww_u15.l1
ww_u18.l1
wwatr_l6.rom  <-- replaces wwatr_l5.rom in the initial "parent" release
```

So how do you fix this? There are two (actually three) different ways:
- First way: Put the parent ROM for the table (in this case `ww_l5.zip`) into the table's `pinmame/roms` directory

```
White Water (Williams 1993)/
├── Whitewater 1.1.vpx
├── pinmame/
│   ├── roms/
│   │   ├── ww_l5.zip   <= Parent ROM, 976 KB
│   │   └── ww_lh6.zip  <= Clone ROM , 311 KB
<snip other files>
```

- Second way: copy `ww_u15.l1`, `ww_u15.l1`, and `ww_u18.l1` from `ww_l5.zip` into `ww_lh6.zip`. This creates a "non-merged" ROM set, meaning that it has all the files needed to run the table despite being a clone ROM. Its filesize will be around 995 KB.
- Third way: take the VPinball 10.8.0 approach and don't have a `pinmame/roms` folder within your table directory at all. instead, keep a complete set of ROMs in PinMAME's default `roms` directory, the location of which varies by OS. This works but isn't recommended. For one, this relies on VPinball taking a fallback path and that fallback might be removed in the future. For another, the "wasm-based" based backend that allows you to play VPinball within a browser requires a table to have all the files it needs self-contained within the table folder.

So how can you diagnose this problem in the first place? All you need to do is look in [the vpinball.log file](File-Layout#the-vpinballlog-file). Missing ROMs will show up like this:

```
2026-11-06 19:46:15.698 INFO  [62619] [PinMAME:PinMAME::OnLogMessage@235] osd_display_loading_rom_message(): loading ww_lh6.rom  ...
2026-11-06 19:46:15.701 INFO  [62619] [PinMAME:PinMAME::OnLogMessage@235] osd_display_loading_rom_message(): loading ww_u18.l1   ...
2026-11-06 19:46:15.701 INFO  [62619] [PinMAME:PinMAME::OnLogMessage@235] osd_display_loading_rom_message(): loading ww_u15.l1   ...
2026-11-06 19:46:15.701 INFO  [62619] [PinMAME:PinMAME::OnLogMessage@235] osd_display_loading_rom_message(): loading ww_u14.l1   ...
2026-11-06 19:46:15.701 INFO  [62619] [PinMAME:PinMAME::OnLogMessage@235] osd_display_loading_rom_message():
2026-11-06 19:46:15.701 ERROR [62619] [PinMAME:PinMAME::OnLogMessage@239] display_rom_load_results():
ww_u18.l1    NOT FOUND
ww_u15.l1    NOT FOUND
ww_u14.l1    NOT FOUND
SOUND WAS DISABLED DUE TO PROBLEMS WITH SOUND ROMS
```

## Subs

### Sub Selection

### Sub Design

## SSF - Surround Sound Feedback

### Amplifier Selection

### Shaker and Exciter Selection

### Minimizing Hardware - Equalizer APO and Friends