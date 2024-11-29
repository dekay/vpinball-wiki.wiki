### My PinMAME based table won't accept coins

Bally MPU A084-91786-AH06 (6803) and Gottlieb System 3 VPM Tables require pre-initialized NVRAM files to accept coins.
Download them at: https://www.vpforums.org/index.php?app=downloads&showfile=1362

If your table is non in that list of roms pressing `F3` (reset PinMAME) or restarting the table should do the trick.

_There currently is a vpinball standalone bug where the [DMD window disappears when pressing F3](https://github.com/vpinball/vpinball/issues/1334)._

### How can I backup my tables?

Backing up your tables to an online storage like google cloud drive can be done using [rclone](https://rclone.org/). See their website for initial setup instructions.

When using vpinball standalone and storing tables + roms in a folder per table you can backup everything like this:

```
rclone config reconnect GoogleDrive:
rclone -v sync ~/vpinball/tables "GoogleDrive:vpin/tables"
```
