### My PinMAME based table won't accept coins

Bally MPU A084-91786-AH06 (6803) and Gottlieb System 3 VPM Tables require pre-initialized NVRAM files to accept coins.
Download them at: https://www.vpforums.org/index.php?app=downloads&showfile=1362

If your table is not in that list of roms pressing `F3` (reset PinMAME) or restarting the table should do the trick.

_There currently is a vpinball standalone bug where the [DMD window disappears when pressing F3](https://github.com/vpinball/vpinball/issues/1334)._

### How can I backup my tables?

Backing up your tables to an online storage like google cloud drive can be done using [rclone](https://rclone.org/). See their website for initial setup instructions.

When using vpinball standalone and storing tables + roms in a folder per table you can backup everything like this:

```
rclone config reconnect GoogleDrive:
rclone -v sync ~/vpinball/tables "GoogleDrive:vpin/tables"
```
### How should I organize all the files for all my tables?

Visual Pinball provides a lot of flexibility on how you can organize your files. One way is just to pile everything into a single directory, but this gets unwieldy over time as the number of tables you collect increases. One recommendation is separate directories per table, with a defined directory structure within to keep everything organized. Note the where `<table>` is used below, the same filename *must* be repeated exactly for each file extension. For example, a `Table folder` named `AC-DC LUCI Premium VR` that has a table file named `AC-DC LUCI Premium VR (Stern 2013) v1.1.vpx` might have `AC-DC LUCI Premium VR (Stern 2013) v1.1.vbs` and `AC-DC LUCI Premium VR (Stern 2013) v1.1.directb2s` support files. In addition, these filenames are case sensitive on non-Windows platforms.
```
- Table folder
    - <table>.vpx
    - <table>.vbs (if necessary)
    - <table>.ini (if desired)
    - <table>.directb2s (if desired)
    - music (if table has music)
       - *
    - pupvideos (if table has pup)
       - *
    - pinmame
       - roms
          - <rom>.zip
       - altcolor
          - <rom>
             - <rom>.cRZ (if you want)
       - altsound
          - <rom>
             - * (if you want)
       - nvram
          - <rom>.nv (if you want)
       - ini
          - <rom>.ini (if you want)
```