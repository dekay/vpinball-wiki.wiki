<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->
> **Help Needed**  
>  
> Do you run VPinball on Linux?  We’d love to hear your experience and tips!  

## Table of Contents
- [Running VPinball Under Wayland](#running-vpinball-under-wayland)
- [Troubleshooting](#troubleshooting)

## Running VPinball Under Wayland

### The Problem With Wayland

Running VPinball under pure Wayland can be a frustrating experience because the placement of multiple windows across multiple screens that is critical for our purposes is not allowed. Trying to run VPinball under Wayland often results in windows that are piled on top of each other on a single screen despite how you've configured them in the LiveUI. Things get worse when you add [VPinFE](https://github.com/superhac/vpinfe) to the mix, as the additional windows increase the chance of something messing up. Making matters worse is the issue of window focus: the right window needs focus at the right times to access input events from keyboards and controllers.

If Wayland won't allow the window placement capability we need, we need to use a Window Manager that works around the problem. Let's look at our options:
- Gnome's Mutter Window Manager doesn't support window placement rules. Running VPinball under pure Wayland is not going to be a good time. Gnome also doesn't include the automatic taskbar hiding out of the box that we'd like to have.
- [Sway](https://swaywm.org/) is a tiling window manager and Wayland compositor, not a full desktop environment. Rules can be written in Sway to manage the placement of windows on specific screens and positions, but most people will probably find Sway to be too bare-bones for their purposes.
- KDE's KWin Window Manager *does* support window placement rules, *does* support taskbar hiding out of the box, and *does* support automatic cursor hiding to boot. It also supports a wide range of window focus options that we'll need to get everything running smoothly, is easy to use, very popular, and well supported. The icing on the cake is that KDE offers an edge across many games and graphics workloads vs Gnome both [on AMD](https://www.phoronix.com/review/ubuntu-2604-gnome-kde) and [on NVidia](https://www.phoronix.com/review/nvidia-595-kde-gnome).

### The Problem With Everything Other Than Wayland

If we don't take the Wayland route, we've got two other mainstream choices: X11 and XWayland.

X11 had a great run but its days are numbered. Gnome has already dropped X11 support and KDE has plans to do so in the future. Support for X11 is winding down and the bugs are piling up. Batocera still depends on X11 but even it will have to transition off of it sometime down the road.

XWayland essentially offers a bridge between X11 and Wayland. It is an X server that runs under Wayland and provides compatibility for native X11 applications that are yet to provide Wayland support. However, window placement isn't guaranteed to work when using XWayland either: apps can make a request for screen and position placement but those requests may not be honored. Your mileage may vary. Another strike against XWayland is that [lag *may* be double that](https://davidjusto.com/articles/m2p-latency/#results) of X11, pure Wayland or even Windows.

Given all this, let's future proof ourselves and develop a solid high-performance solution that works on KDE.

### Setting Up Window Rules in KDE

KDE supports "Window Rules" available within System Settings that allows absolute positioning of any given window across one or more screens. The rules also support KDE's Kwin window manager concept of layers that have the order of priority shown here. Desktop has lowest priority and Overlay the highest. This gives more fine-grained control than the "Keep above / below other windows"

![Two Screen Display Configuration](img/linux/TwoScreenDisplayConfiguration.jpg)

VPinFEs Player is on the Normal layer and the VPX Playfield is one higher at Above.

![VPinFE Player Rules](img/linux/VPinFE-PlayerRules.jpg)

![VPX Playfield Rules](img/linux/VPX-PlayerRules.jpg)

VPinFEs Backglass is on the Normal layer, VPX Backglass is one higher at Above, and Score View is highest at Notification.

![VPinFE Backglass Rules](img/linux/VPinFE-BGRules.jpg)

![VPX Backglass Rules](img/linux/VPX-BackglassRules.jpg)

![VPX Score View Rules](img/linux/VPX-ScoreViewRules.jpg)

![Focus Under Mouse](img/linux/FocusUnderMouse.jpg)

## Troubleshooting

### Can't enable 4K60 on Samsung TVs

#### The Problem

You built an awesome virtual pinball cabinet running Linux, your Nvidia GPU is connected to a Samsung 4K TV via HDMI, and:
- Linux only offers 1920x1080 @ 60Hz over HDMI
- If you manually force 4K, the screen says Out of Range
- Using an HDMI-to-DisplayPort adapter gives you 4K but only at 30Hz
- Everything works fine in Windows so the hardware is not broken

#### Why Does This Happen?

Samsung TVs ship with a setting called HDMI UHD Color that is OFF by default. When it is off, the TV advertises itself to every connected device — including your GPU — as an HDMI 1.4 device. HDMI 1.4 has a bandwidth ceiling that caps 4K at 30Hz and prevents 60Hz entirely.

Windows quietly works around this by using a compressed color format (YCbCr 4:2:0) without telling you. The image looks okay but colour quality is reduced. Linux takes the TV at its word and simply refuses to offer modes the hardware claims it cannot do.

#### The Solution

The fix is to tell the Samsung TV to stop lying about its capabilities. Once HDMI UHD Color is enabled, the TV correctly advertises HDMI 2.0 support and 4K @ 60Hz becomes available immediately.

**Step 1 — Enable HDMI UHD Color on your Samsung TV**

Using your Samsung TV remote, navigate to:

*Settings → General → External Device Manager → HDMI UHD Color*

Set it to ON for the HDMI port your PC is connected to (usually HDMI 1 or HDMI 2). After turning this on, your TV may go black for a second and reconnect. That is normal — it is re-negotiating the signal with your GPU. Now go to your Linux display settings and check if 3840x2160 @ 60Hz is now available. For many people this single step solves everything and you;re done.

> [!TIP]
> The steps below are optional but recommended to make the fix permanent and to improve driver behaviour.

**Step 2 — Apply the Nvidia HDMI 2.0 Driver Fix (Permanent)**

Even with HDMI UHD Color enabled, the Nvidia driver on Linux sometimes still under-negotiates the HDMI version after a reboot. This one-liner permanently fixes that:

```
echo 'options nvidia NVreg_UseHDMI2deepColor=1' | sudo tee /etc/modprobe.d/nvidia-hdmi.conf```
```

Verify it was written correctly:

```
cat /etc/modprobe.d/nvidia-hdmi.conf
# Should output exactly one line:
# options nvidia NVreg_UseHDMI2deepColor=1
```

Then rebuild your initramfs so the setting is loaded at boot. 

On Fedora-based system, use

```
sudo dracut --force
```

On Debian/Ubuntu-based systems use

```
sudo update-initramfs -u
```

And on Arch...

```
sudo mkinitcpio -P linux
```

Now reboot

```
reboot
```

**Step 3 — Verify After Reboot**

After rebooting, open a terminal and run:

```
xrandr
```

**TODO** Expand this section to cover Wayland.

Look for your Samsung display (usually HDMI-A-1). You should now see 3840x2160 listed with 60Hz available. The currently active mode will have an asterisk (*) next to it. If it is not yet set to 4K @ 60Hz, open your display settings and select it manually. It should stick
from now on.

### Diagnostic Commands (Advanced)

If the steps above did not work, these commands will help diagnose exactly what is going on.

First, check what your TV is advertising to Linux. For this,`edid-decode` will need to be installed if it isn't already

- Nobara / Fedora: `sudo dnf install edid-decode`

- Bazzite: `sudo rpm-ostree install edid-decode`

- Arch: `sudo pacman -S v4l-utils`

Run it...

```
sudo cat /sys/class/drm/card1-HDMI-A-1/edid | edid-decode
```

Look for the line `Maximum TMDS clock`. If it says `300 MHz`, the TV is still advertising HDMI 1.4. Go back and make sure HDMI UHD Color is ON. After enabling it, the value should jump to `600`.

Next, check what resolutions and refresh rates are available by running `xrandr`. Your 4K display should appear as `HDMI-A-1`. Look for `3840x2160 entries`. If all refresh rates are `29.xx Hz`, the TV is still in HDMI 1.4 mode.

Finally, make sure the proprietary `nvidia` driver is loaded and not the open-source `nouveau` driver. 

```
nvidia-smi
lsmod | grep nvidia
```
Bazzite and Nobara install the proprietary driver by default, but it is worth confirming.

#### Frequently Asked Questions

##### Why did Windows work but Linux didn't?

Windows silently uses a compressed colour format (YCbCr 4:2:0) to squeeze 4K @ 60Hz through an HDMI 1.4 connection. It never tells you it is doing this. Linux refused to do that without explicit permission, which is actually more correct behaviour. After this fix, Linux runs at
true 4K @ 60Hz in full colour.

##### Why does the HDMI-to-DisplayPort adapter only give 30Hz?

Passive HDMI-to-DP adapters do not convert the signal — they just reshape the plug. The
bandwidth is still limited by whatever HDMI version the TV is advertising. With HDMI UHD Color
off, that is HDMI 1.4 which caps 4K at 30Hz. The best long-term solution is to connect directly
via DisplayPort if your TV has a DP input.

#### My Samsung menu looks different — I can't find HDMI UHD Color

On newer Samsung TVs and monitors the setting may be called Input Signal Plus or HDMI
Black Level. Check under Connection, External Device Manager, or Input settings depending on
your model year. The option to look for is anything that enables HDMI 2.0 or higher bandwidth
on a specific port.

##### Will this fix survive updates?

Yes. The modprobe config file in `/etc/modprobe.d/` persists across system updates. On Bazzite (which uses `rpm-ostree`), the file is in the writable overlay and will survive OS image updates.

#### Credits

Thanks to Major Frenchy on the Virtual Pinball Chat Discord for putting this information together ([Discord Reference](https://discord.com/channels/652274650524418078/1076655472846831667))

### Can't enable 4K60 on LG TVs running Batocera

This issue is similar to the Samsung issue above. Using the TV's remote control, go to Settings → General → External Devices → HDMI Settings → HDMI Deep Color → Enable 4k. You should then be able to select 60 Hz in Batocera without restarting ([Discord Reference](https://discord.com/channels/652274650524418078/1076655472846831667/1481766735685357750)).

### Can't enable 4K120 VRR 10Bit Color on AMD GPUs

**TODO**

Problem description and solution found on [this Reddit post](https://www.reddit.com/r/linux_gaming/comments/1pkdfcm/ugreen_knight_the_holy_grail_of_hdmi_21_dongles/)