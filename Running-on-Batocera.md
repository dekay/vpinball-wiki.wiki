# Running Visual Pinball X (VPX) on Batocera (Beta v42)

> ⚠️ **Note:** While there is an [official Batocera Visual Pinball wiki page](https://wiki.batocera.org/systems:vpinball), much of the VPX integration is still in beta. This guide provides practical steps to get VPX working *today*.

---

## Resources

- 📝 [Batocera Wiki – Visual Pinball](https://wiki.batocera.org/systems:vpinball)  
- 💬 [Virtual Pinball Discord](https://discord.com/invite/virtual-pinball-chat-652274650524418078)  
- 🛠 [VPX Standalone Table Patches (by jsm174)](https://github.com/jsm174/vpx-standalone-scripts)  
- 🎙 [Interview with jsm174](https://youtu.be/vGG8dSbyufQ?si=6Q7ySWdTZaSuItQV)

---

## Installation

Follow the official Batocera wiki for detailed installation steps. Here's a quick summary:

1. Flash the Batocera image to a USB drive.
2. Boot your PC from the USB.
3. Navigate to **System Settings > Install Batocera on a New Disk** to install it on your internal drive.

> 🚫 Avoid running Batocera permanently from USB — it's meant for installation or testing only.

Alternatively, you can flash the image directly onto the internal drive.

---

## Wi-Fi Setup

For wireless networking, follow the Batocera guide:  
👉 [Wi-Fi Configuration](https://wiki.batocera.org/wifi_ssid)

---

## Updating Batocera (Enable Beta Features)

To enable VPX-specific features and updates, it's recommended to use the **beta channel**:

1. Go to **Updates & Downloads**.
2. Change **Update Type** to `BUTTERFLY`.
3. Select **Start Update**.
4. Reboot your system.

From the [Batocera Release Wiki](https://wiki.batocera.org/current_and_previous_releases):  
> “Butterfly” builds are not expected to introduce significant stability issues.

---

## Multi-Monitor & Cabinet Setup

If you're building a pinball cabinet:

- Go to **System Settings > Multi Screen**.
- Disable “Auto” and manually assign each screen (playfield, DMD, backglass).
- Rotate your playfield (usually 270° for vertical orientation).
- Set individual resolutions for each monitor.

Detailed instructions:  
👉 [Multi-Monitor Setup Guide](https://wiki.batocera.org/systems:vpinball#i_want_to_use_batocera_for_a_visual_pinball_cabinet)

---

## DMD & Backglass Configuration

For 3-screen setups (playfield, DMD, backglass):

1. Go to **Game Settings > Per System Advanced Configuration**.
2. Adjust settings (like display assignments and DMD scaling).
3. These are equivalent to editing `.ini` files in Windows-based VPX setups.

---

## Adding Tables

To copy your VPX tables:

1. On your host computer, open your file explorer.
2. In the address bar, enter:
   ```
   smb://<Batocera-IP>
   ```
   Example:
   ```
   smb://192.168.1.10
   ```
3. Navigate to: `Roms/VPinball/`

### Recommended Folder Structure

Example using *Jurassic Park (Data East 1993)*:

```
Roms/VPinball/
└── Jurassic Park/
    ├── Jurassic Park (Data East 1993) VPW 1.0.vpx
    ├── Jurassic Park (Data East 1993) VPW 1.0.vbs         # (optional)
    ├── Jurassic Park (Data East 1993) VPW 1.0.ini         # (optional, table-specific settings)
    ├── Jurassic Park (Data East 1993) VPW 1.0.directb2s   # (optional, backglass)
    ├── music/                                             # (if the table uses music)
    │   └── *.mp3 / *.ogg / etc.
    ├── pupvideos/                                         # (if using PuP-Pack videos)
    │   └── *
    └── pinmame/
        ├── roms/
        │   └── jpark_l5.zip                               # ROM file
        ├── altcolor/
        │   └── jpark/
        │       └── jpark.cRZ                              # (optional, color DMD)
        ├── altsound/
        │   └── jpark/
        │       └── *                                      # (optional, alternate sound packs)
        ├── nvram/
        ├── ini/
        ├── cfg/                                           
```
---

## ROMs

Some VPX tables require ROMs (used by PinMAME). Instead of using the global folder (as done in Windows), keep everything together:

- Create a `pinmame/roms/` folder inside each table folder.
- Place `.zip` ROM files there.

---

## POV (Table Position Adjustments)

If your table layout is misaligned:

1. Load the table.
2. Press `ESC` to open the table menu.
3. Use arrow keys to access **Table Settings**.

> ⚠️ If keyboard inputs don’t work, confirm you're running the **beta** version of Batocera.

If prompted to set window size:

- Go to **Game Settings > Per System Advanced Configuration**
- Enable **Custom Display Physical Setup**
- Set your monitor dimensions (in cm):

```
Width = physical width of the TV or monitor (not cabinet)
Height = physical height
```

---

## Installing VPXBCT

[VPXBCT](https://github.com/jsm174/vpxbct) is a utility for capturing backglass and playfield images and videos from your Visual Pinball X (VPX) Standalone cabinet running Batocera 42.

For detailed instructions and the project files, visit the GitHub repository:  
https://github.com/jsm174/vpxbct

---

## Tables Not Loading or Crashing?

If tables exit to menu or fail to load:

1. Download the VPX standalone patches:
   👉 https://github.com/jsm174/vpx-standalone-scripts

2. Replace the patched files into your existing:
   ```
   /Roms/VPinball/<Table Folder>/
   ```

These patches resolve compatibility issues in Batocera for certain tables.