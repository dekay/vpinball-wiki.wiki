### Ball Stutter or Low FPS Issues

#### Available Settings

VPinball supports a vast array of different hardware and software setups: cabinet vs desktop vs mobile, Windows vs Linux vs Mac, one screen vs two vs three, Direct3D 11 / 12 / vs Vulkan vs Metal, Gsync vs Freesync vs fixed rate monitors in different combinations, etc etc etc. Given that, you'll want to pick the display settings that will give you the highest framerate and the lowest lag possible for your setup. 

The key knobs that you have available to tweak are:

| Setting | ini key | Values | Default |
|:---|:---|:---|:---|
| Display Synchronization | `SyncMode` | `0` - No Sync<br>`1` - Vertical Sync<br>`2` - Adaptive Sync<br>`3` - Frame Pacing | `3` - Frame Pacing |
| Max. Prerendered Frames | `MaxPrerenderedFrames` | `1`, `2`, or `3` | `1` |
| Graphics Backend | `GfxBackend` | `Default`<br>`Direct3D11`<br>`Direct3D12`<br>`Vulkan`<br>`OpenGL` (Windows)<br>`Metal` (macOS) | `Default`, which is:<br>- `Direct3D11` on Windows<br>- `Vulkan` on Linux<br>- `Metal` on macOS |
| Limit Framerate | `MaxFramerate` | `-1` = the display's refresh rate | `-1` |
| Playfield Display<br>Mode | `PlayfieldFullScreen` | `0` = `Windowed`<br>`1` = `Borderless Fullscreen` | `1` - Borderless Fullscreen |

All of these are in the in-game Video options, or under `[Player]` in the `VPinballX.ini` file

##### Display Synchronization

The two synchronization modes of choice are `Frame Pacing` and `Vertical Sync`. `Frame Pacing` lets VPX manage the synchronization of frames to the display to minimize input latency and maximimize smoothness. `Vertical Sync` holds each frame until the next refresh, giving a solid framerate but adding a bit of input latency. 

The VPinball devs recommend `Frame Pacing` on all platforms. However, if you have an older or weaker system that is not up to the task of getting smooth gameplay with `Frame Pacing`, use `Vertical Sync` instead. 

##### Max. Prerendered Frames

Max. Prerendered Frames is how many finished frames can wait in line before being shown.

- `1` - provides the lowest latency. Use this if you are running Windows, macOS, or the proprietary NVidia / AMD drivers on Linux.
- `2` - one frame of buffer. It costs up to one refresh of latency (8.3 ms at 120 Hz) but gives the CPU and GPU some slack. You **must* use this on Linux if you are using `Frame Pacing` on Linux with the open source Mesa graphics stack under Wayland (almost everyone with an AMD or Intel GPU). More on this below.
- `3` - adds yet another buffer and is rarely useful

##### Graphics Backend

VPinball is a cross-platform application. At time of writing it displays all backends on all platforms, even when they might not be useable on that platform (e.g. Metal on Windows). If you are going to use something other than `Default`, choose wiseley. `Metal` on macOS and `Vulkan` on Linux are pretty much no-brainers. Windows users should feel free to experiment between `Direct3D11`, `Direct3D12`, and `Vulkan` to determine the best performance setting for their configuration, as this seems to vary from one system to another.

##### Limit Framerate

`Limit Framerate` does not seem to get a lot of use. Perhaps it might be useful on low end hardware? The data isn't in yet but feel free to experiment if nothing else works for you.

##### Playfield Display Mode

The `Borderless Fullscreen` Playfield Display fills the entire screen with VPinball goodness. Selecting `Windowed` will (after a restart) allow you to set the playfield size as if it were just another window on the screen.

The VPinball devs recommend `Borderless Fullscreen` on all platforms (`Playfield Display Settings` -> `Display Mode` -> `Borderless Fullscreen`). This mode may also have less latency than setting it to `Windowed`. @Dioskilos [mentioned on Discord](https://discord.com/channels/652274650524418078/701756448887144499/1582874394085163030) that their real world measurements showed substantial reductions in flipper latency when set up this way in their cabinet. This might be because `Borderless Fullscreen` helps ensure "game mode" type functionality where the compositor can push frames at the highest possible rate.

#### Recommended Settings

These are the recommended settings for a number of different setups. Use this as a starting point for getting the most out of VPinball. 

| Platform / GPU | Backend | Synchronization | Max. Prerendered Frames | Playfield<br>Display Mode | Notes |
|:---|:---|:---|:---|:---|:---|
| Windows 11, NVIDIA, single screen | Default (Direct3D 12) | Frame Pacing | 1 | Borderless<br>Fullscreen | |
| Windows, NVIDIA, **several screens with G-Sync or G-SYNC Compatible** | **Direct3D 11** or **Vulkan** | Frame Pacing | 1 | Borderless<br>Fullscreen | Direct3D 12 can drop to ~60 fps in this setup. See below](#nvidiasettings)|
| Windows 11, AMD / Intel | Default | Frame Pacing | 1 | Borderless<br>Fullscreen | |
| Windows 10, multi-screen with different refresh rates | any | Frame Pacing | 1 | Borderless<br>Fullscreen | may be capped at the slower screen's rate, see below |
| Linux, NVIDIA (proprietary driver) | Default (Vulkan) | Frame Pacing | 1 | Borderless<br>Fullscreen | |
| Linux, **AMD / Intel / NVK (Mesa)**, Wayland | Default (Vulkan) | Frame Pacing | **2** | Borderless<br>Fullscreen | [**Read this**](Linux#setting-up-frame-pacing-important) for additional setup required for achieving full framerates |
| macOS | Metal (default) | Frame Pacing | 1 | Borderless<br>Fullscreen | Some people have issues with playfields locked to 60 fps with multiple screens. Issue under investigation |

**Note**: At time of writing, VPinball [does not support rendering ancillary windows on a second GPU](https://github.com/vpinball/vpinball/issues/4727)

**Also check your GPU driver settings.** VPX should be in charge of syncing. In the NVIDIA app or NVIDIA Control Panel, **Vertical Sync** should be **"Use the 3D application setting"** (the default). If it's forced off, Frame Pacing can't hold the playfield to the refresh rate: one cabinet went to 350 fps on a 120 Hz screen.

---

## Problems we've seen, and what fixed them

### Windows: RTSS frame limit caps VPX at half the refresh rate

**RTSS** (RivaTuner Statistics Server) is a Windows utility, often installed together with MSI Afterburner. Many people use it to cap their frame rate or show a performance overlay instead of using in-game frame limiting.

- **Seen on:** Windows 10, NVIDIA, 120 Hz playfield, Score View on a 60 Hz second screen. RTSS's global **Framerate limit** was set to the monitor's refresh rate (about 120).
- **Symptom:** 120 fps in the VPX menu, a steady 60 fps in game as soon as the Score View started updating. It was the same with Direct3D 11, Direct3D 12 and Vulkan, every sync mode, and the Score View fullscreen or as a small window.
- **Why:** RTSS limits by counting how often VPX presents a frame. VPX presents once per window, so with the playfield and the Score View both updating, a 120 limit is shared between two windows: 60 each. In the menu only the playfield draws, so it got the full 120.
- **Fix:** set RTSS's **Framerate limit** to **0** (off), or add a VPX profile in RTSS with no limit. VPX already limits itself to the display's refresh rate.
- **Driver-level limits are fine:** limiting the frame rate in the NVIDIA app (**Max Frame Rate**) instead didn't cause the problem.

RTSS with the limit on (this causes the problem):

![RTSS Framerate limit set to 120](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-1-rtss-limit-on.jpg)

RTSS with the limit set to 0 (fixed):

![RTSS Framerate limit set to 0](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-2-rtss-limit-off.jpg)

### Windows, NVIDIA: Direct3D 12 + G-Sync + a second screen drops to ~60–75

- **Seen on:**
  - Windows 11, RTX 50-series, 180 Hz G-Sync playfield, Score View on a 60 Hz screen.
  - Separately (VPX issue #4227), a 75 Hz FreeSync playfield stuck at 60 fps.
- **Symptom:** the menu runs at full rate. In game the frame rate collapses to 58–75 with uneven frame times. Direct3D 11 and Vulkan ran at ~174–180 on the same machine.
- **Why:** with Direct3D 12, G-Sync active on the playfield, and VPX updating the Score View only about 60 times a second, the NVIDIA driver keeps switching the playfield in and out of G-Sync, and each switch stalls presentation.
- **A clue you're hitting this:** opening the in-game Displays settings page for the Score View or Backglass makes the frame rate jump back up.
- **Fixes, any one of:**
  - **Graphics Backend = Direct3D 11 or Vulkan.** The simplest fix: ~174 fps in testing, with nothing changed in the driver.
  - **G-SYNC off** in the NVIDIA app: System → Displays → G-SYNC → Off. In testing that gave 169–180 fps.

    ![NVIDIA app: G-SYNC off](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-4-nvidia-gsync-off.png)

  - **Monitor Technology → Fixed Refresh,** for G-SYNC Compatible (FreeSync) monitors: in the NVIDIA app, Graphics → Program Settings → `VPinballX_BGFX64.exe` → Monitor Technology → **Fixed Refresh**. This fixed issue #4227 (75 Hz FreeSync playfield stuck at 60 → a smooth 75).

    ![NVIDIA app: Monitor Technology set to Fixed Refresh for VPinballX_BGFX64.exe](https://gist.githubusercontent.com/jsm174/5604368e884becd1c89875baefd1cef0/raw/img-3-nvidia-monitor-technology.png)

- **Watch out:** on one system, turning G-Sync off only for VPX (a per-program setting, with G-Sync left on globally) caused flickering and a black blink of about a second when switching between a table and the front end. That's most likely the display switching between G-Sync and fixed refresh. If you see that, switch to Direct3D 11 or Vulkan instead.

### Linux, AMD / Intel (Mesa) on Wayland: Frame Pacing drops to 60

- **Seen on:** RX 6800 XT, VPinOS (Hyprland), 120 Hz playfield.
- **Symptom:** 120 fps in the front end; in game it starts at 120, then drops to 60 and sometimes recovers. Vertical Sync held 120.
- **Why:** with Max. Prerendered Frames = 1, VPX waits until the previous frame is on screen before starting the next. Mesa only reports a frame as shown after the compositor's page flip, so there's no slack, and one late frame halves the rate.
- **Fix:** a VPX build from mid-December 2026 or later, plus **Max. Prerendered Frames = 2**. Result: a steady 120 fps.
- **On older builds:** use Vertical Sync.
- **NVIDIA's proprietary driver isn't affected:** keep 1 there.

### Linux on Hyprland: half-rate lock from commit timing

- With Hyprland's commit timing **on**, Frame Pacing could lock at exactly half the refresh rate.
- VPinOS turns it off by default since vpinos-core 1.1.44:
  ```
  render {
      commit_timing_enabled = false
  }
  ```
- On other Hyprland setups, add that to your Hyprland config if Frame Pacing locks at half rate.

### macOS

- Current builds make only the playfield wait for its screen. The backglass and Score View windows no longer hold it back.
- Tested at a steady 120 fps with two 60 Hz screens, using Metal and Frame Pacing.

---

## Quick troubleshooting

1. **Full rate in the menu, ~60 in game, with a backglass or Score View on another screen?**
   - **Windows:** is RTSS (or MSI Afterburner) running with a Framerate limit? Set it to 0.
   - **Windows + NVIDIA + G-Sync + Direct3D 12:** switch to Direct3D 11 or Vulkan.
   - **Linux with AMD/Intel:** set Max. Prerendered Frames to 2 (current builds), or use Vertical Sync.
2. **Far above your refresh rate (for example 350 fps on 120 Hz), with tearing:** the GPU driver is forcing Vertical Sync off. Set it to "Use the 3D application setting".
3. **Stutters with Frame Pacing on a weaker PC:** try Max. Prerendered Frames = 2, then Vertical Sync.
4. **Check the GPU driver for global overrides:** Vertical Sync forced on or off, Low Latency Mode, Max Frame Rate. "Use the 3D application setting" is the safest.
5. **Show the frame rate:** under `[Player]`, `ShowFPS = 1` shows the frame rate on the playfield and `ShowFPS = 2` shows the full performance overlay. `ShowFPS = 0` turns it off.




**Also check your GPU driver settings.** VPX should be in charge of syncing. In the Nvidia app or Nvidia Control Panel, `Vertical Sync` should be `Use the 3D application setting` (the default). If it's forced off, Frame Pacing can't hold the playfield to the refresh rate: one cabinet went to 350 fps on a 120 Hz screen.

> [!TIP]
> Don't be afraid to experiment with different settings, especially when it comes to your choice of backend on Windows.

<a name="nvidiasettings"></a>


Are you on Windows and using an Nvidia GPU? Try going in to the Nvidia 3D settings and ensure that `Monitor Technology` is set to `Fixed Refresh` and **not** `Gsync compatible`. The `Vertical sync` setting set to `On` also seems to help but the former setting is the key. ([ Discord reference](https://discord.com/channels/652274650524418078/1076655472846831667/1578741076561363085).


Most of the problems below look the same: **the playfield runs at full rate in the VPX menu, then drops (often to 60 fps) once a table starts and the backglass or DMD/Score View window on another screen starts updating.** If that's what you see, the troubleshooting list at the end is the quickest way in.