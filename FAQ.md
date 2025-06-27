<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->
### My PinMAME based table won't accept coins

Bally MPU A084-91786-AH06 (6803) and Gottlieb System 3 VPM Tables require pre-initialized NVRAM files to accept coins.
Download them at: https://www.vpforums.org/index.php?app=downloads&showfile=1362

If your table is not in that list of roms pressing `F3` (reset PinMAME) or restarting the table should do the trick.

_There currently is a vpinball standalone bug where the [DMD window disappears when pressing F3](https://github.com/vpinball/vpinball/issues/1334)._

### How can I backup my tables?

Backing up your tables to an online storage like google cloud drive can be done using [rclone](https://rclone.org/). See their website for initial setup instructions.

When using VPinball Standalone and storing tables + roms in a folder per table you can backup everything like this:
```
  rclone config reconnect GoogleDrive:
  rclone -v sync ~/vpinball/tables "GoogleDrive:vpin/tables"
```

You can also use inotify to do a sync whenever a file has changed. A generic example below:

```bash
#!/bin/bash

# Directory to monitor
WATCH_DIR="/path/to/directory"

# Ensure inotifywait is available
if ! command -v inotifywait &> /dev/null; then
    echo "inotify-tools is required but not installed."
    exit 1
fi

echo "Watching for all file changes in $WATCH_DIR..."

# Monitor multiple events: create, modify, delete, move
inotifywait -m -r -e modify,create,delete,move "$WATCH_DIR" --format '%e %w%f' |
while read EVENT FILE; do
    echo "Event detected: $EVENT on $FILE"

    # Example action depending on event
    case "$EVENT" in
        CREATE*) echo "File created: $FILE" ;;
        MODIFY*) echo "File modified: $FILE" ;;
        DELETE*) echo "File deleted: $FILE" ;;
        MOVED_FROM*) echo "File moved from: $FILE" ;;
        MOVED_TO*) echo "File moved to: $FILE" ;;
        *) echo "Other event: $EVENT on $FILE" ;;
    esac

    # Your custom actions can go here
done
```

### How should I organize all the files for all my tables?

> [!NOTE]
> At time of writing, the Windows version of VPinball *only* supports all files within a single directory. The Standalone version is more flexible.

The Standalone version of Visual Pinball provides a lot of flexibility on how you can organize your files. One way is just to pile everything into a single directory, but this gets unwieldy over time as the number of tables you collect increases. One recommendation is separate directories per table, with a defined directory structure within to keep everything organized. Note the where `<table>` is used below, the same filename *must* be repeated *exactly* for each file extension. For example, a `Table folder` named `AC-DC LUCI Premium VR` that has a table file named `AC-DC LUCI Premium VR (Stern 2013) v1.1.vpx` might have `AC-DC LUCI Premium VR (Stern 2013) v1.1.vbs` and `AC-DC LUCI Premium VR (Stern 2013) v1.1.directb2s` support files. In addition, these filenames are case sensitive on non-Windows platforms.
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

### I see "Factory Settings Restored" and "Bookkeeping Totals Cleared" but the table won't play

Some tables create a Nonvolatile RAM (NVRAM) file on first run and hang at this point. The solution is simply to exit VPinball and restart the table. The table will pick up the NVRAM file created on first run and play normally after that. Examples of tables that do this are Medieval Madness, The Addams Family, and Terminator 2.

### The volume on some tables is too low

Tables like Star Trek: The Next Generation determine their volume from a setting in the ROM. In VPinball, you would turn up the volume as you would on a real machine.

  - Open the (virtual) coin door with the `END` key. Mobile users without an `End` key may need to use a Bluetooth keyboard for this.
  - Adjust the volume with the `8` and `9` keys representing Volume Down and Volume Up
  - Press the `End` key again to close the (virtual) coin door
  - Exit the table. The settings will be saved to an NVRAM file.
  - Start the table again and the new volume levels should take effect immediately.

Having said this, there is no "standard" volume setting across all tables and you might need to tweak those tables which don't have ROM-based volume control. Some tables support volume adjustment in-game from the F12 menu. You can also use per-table `.ini` settings for this [as discussed here](VPinball-Ini/#pertableini), [here](VPinball-Ini/#musicvolume), and [here](VPinball-Ini/#soundvolume).

### How can I compile VPinball for my platform from source?

Instructions for compiling VPinball for any of its supported platforms [are on Github](https://github.com/vpinball/vpinball/blob/master/make/README.md)

### I use Batocera. How can I get the very latest version of VPinball installed?

The [linked script](files/batocera-vpx-upgrade.sh) courtesy of @jsm174 will pull the newest version of VPinball freshly compiled from its "master" branch on Github and install it in Batocera [(Discord discussion reference)](https://discord.com/channels/652274650524418078/1076655472846831667/1313897530790248569). If you want the version from a different branch, it can be specified on line 56 of the script. The script downloads the OpenGL version of VPX by default, but you can change `contains("GL")` to `contains("BGFX")` to get that version instead. You will also need a Github Personal Access Token (PAT) that you have to enter between the quotes of line 3 of the script. [Here are the instructions](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic) for generating a Github PAT.

A couple of notes:

- you will need to create a Github account if you don't have one prior to getting your PAT
- you will need to make the script executable for it to run via

> `$ chmod +x batocera-vpx-upgrade.sh`
