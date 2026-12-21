# DOF Config Basics
This guide is not going to be definitive and is possibly missing some pieces of explanation. It will not go into the software integration between DOF and VPX. It is basic and will not be going to go into matrix effects or addressable LEDs. 

This example is from a PinOne Ultra. Your results for other devices will be different depending on what is assigned to each port. 

<img width="616" height="734" alt="PinOne Config Port Assignments" src="https://github.com/user-attachments/assets/f33328bf-c679-4b6b-8d0f-fdfbd2d93d83"/>

Tables use two methods to communicate to DOF. Some use scripted events. These are referenced by the E number entries in the config tool. To identify what these are you’ll need to look at the table’s script. Sometimes the author will make a clear map of what the event should do, but not always, in that case it’s better to contact the author and ask for more details. This will focus on the other way. 

Other tables use the ROM directly. The ROM will call Lamps (L), Solenoids/Drivers/Coils(S), or Switches(W). The numbers for these can be found by looking at the Operations & Service manual for the real table. These can be found either through an internet search or on the manufacturer’s website. [Kineticist](https://www.kineticist.com) has many of them as well. 

## Examples
On the DOF Config website you can go to the configurations section and see what the configuration is for any given table (with a created profile). Here is AC/DC Limited Edition.

<img width="600" height="144" alt="Table Dropdown with AC/DC Selected" src="https://github.com/user-attachments/assets/ae9f3fe8-5530-473c-9859-5d0b3b5de961" />


At the top of the profile you can see what ROMs use this profile.

<img width="445" height="89" alt="Screenshot 2026-12-20 at 11 04 31 PM" src="https://github.com/user-attachments/assets/133154ef-b22d-4d4f-8052-91b7b495fae8" />

Here is part of the profile.

The left is pretty self explanatory and maps to the toys listed on your device profile. 

<img width="601" height="354" alt="AC/DC Details" src="https://github.com/user-attachments/assets/842d337b-50cb-4b8b-aaf9-ce0a1f532b34" />



Here are the lamp and coil listings from the [service manual](https://wp.sternpinball.com/wp-content/uploads/2019/06/ACDC_Luci_web.pdf).


### Lamps
<img width="716" height="509" alt="Lamp Matrix" src="https://github.com/user-attachments/assets/4c7affd6-3e13-440b-81dd-da90a69cdc8b" />




<BR>In the Start Button section of the DOF Config tool the line is **`L57 m550 Blink fu500 fd550`**. You can see in the matrix above, **`L57`** refers to LED #57 which is the Start Button. The next part of the line `Blink` every tells DOF to turn it on for 550 ms (**`m550`**) and with a Fade Up of 500ms(**`fu500`**) and a Fade Down of 550ms (**`fd550`**).



### Solenoids
**WARNING: It has been pointed out that you need to be careful here because if the machine doesn’t turn off the solenoid, it can cause damage. CONSIDER ADDING A MAX VALUE to Solenoid calls (i.e `S5 MAX60`)**

<img width="706" height="845" alt="Coil Chart" src="https://github.com/user-attachments/assets/cc60af09-7075-4d18-a5c4-27de54780774" />

<img width="759" height="541" alt="Switch Matrix" src="https://github.com/user-attachments/assets/f8944b84-d595-4dce-a1de-939c3b3ec882" />

Look at _Middle Center Bumper_ since that one is pretty complicated: **`S3/S7/S18/W10|W11|W12 @dt@/W34|W35 @t@/W50|W51|W52 @t@`**. 

Here’s a breakdown with a little help from Gemini:
**`S3/S7/S18/W10|W11|W12 @dt@/W34|W35 @t@/W50|W51|W52 @t@`** parses into 6 separate effect definitions on that output:

**`S3`** - Coil #3. This is triggered whenever Coil #3 is activated by the ROM. That’s the Lower Playfield Eject
**`S7`** - Coil #7. This is triggered whenever Coil #7 is activated by the ROM. That’s the Center 3 Bank Drop Reset
**`S18`** - Coil #18 - This is triggered whenever Coil #7 is activated by the ROM. That’s the Detonator.
**`W10|W11|W12 @dt@`** — switches 10, 11, or 12 (T.N.T. Drop targets) for the value of **`@dt@`**. **`@dt@`** is a variable for drop targets to indicate how long the and at what power the solenoid should activate. 
**`W34|W35 @t@`** — This is triggered whenever switches 34 or 35 (L. Ramp Standup L&R)  are activated by the ROM for the value of **`@t@`**. **`@t@`** is a variable for targets to indicate how long the and at what power the solenoid should activate. 

**`W50|W51|W52 @t@`** — This is triggered whenever switches 50, 51, or 52  (LOWER P.F.
S/U TARGETs) are activated by the ROM for the value of **`@t@`**. **`@t@`** is a variable for targets to indicate how long the and at what power the solenoid should activate. The variables can be found in the _Variables_ section under _Cabinet_ in the DOF Config tool. They are also part of the .ini file.

Using | avoids repeating **`@dt@`** or **`@t@`** (or a color/duration/intensity) on every individual switch when they should behave the exact same way.

Tips: For posts use something like this **`S29 60/S29 60 Invert`**

On a single DOF output slot, **`S29 60/S29 60`** Invert tells DirectOutput to fire a 60 ms pulse on both the rising edge (ON) and the falling edge (OFF) of solenoid S29:
**`S29 60`** — Triggers when S29 turns ON (energizes), pulsing the output for 60 ms.
**`S29 60`** Invert — Triggers when S29 turns OFF (de-energizes), pulsing the output for 60 ms
.
Why It's Used
This pattern is commonly used on two-action mechanical events where a single solenoid has both an engage and a release movement—like an up/down post, drop-target latch, diverter, or magnet—so your cabinet contactor/toy gives a distinct 60 ms "clunk" when the mechanism activates and another 60 ms "clunk" when it releases.


This is the ini file entry for this ROM for the PinOne Ultra shown above. 
**`acd_170h,S1/S2/S14,S5/S16,S10,S11/S12/W36 @t@,S9,S13,S4/S15,S53/S55/W6|W7|W8|W9 @t@/W42 @t@,S3/S7/S18/W10|W11|W12 @dt@/W34|W35 @t@/W50|W51|W52 @t@,S6/W1|W2|W3|W4|W5 @dt@,0,S8 I32/S53 600 I32/S54 I28,S24 I60,0,0,ON Red,0,0,0,0,0,0,0,ON,W23 Blink fu500 fd550,L57 m550 Blink fu500 fd550,L59 Blink/L60 Blink/L61 Blink`**

DOF will work with the rom name the table is using (`acd_170h`), or it can also be defined in the script. 
If a table does not exist in the config tool, you can try adding it directly to your .ini but it will get overwritten when you update from the config tool.

With the Operations manual in hand, it’s pretty straightforward to at least get a basic DOF in place that can then be refined over time. For example, here is a created the DOF entry for Dungeons & Dragons: The Tyrant's Eye. The author of the table initially was using events to trigger DOF before someone else translated these based on their mapping in the table’s script to ROM based calls. These will likely get refined further as more users adjust from their experiences. 

The manual is [here](https://wp.sternpinball.com/wp-content/uploads/2026/01/DungeonsAndDragons_LE_Pre_web.pdf).

<img width="225" height="295" alt="Dungeons & Dragons: The Tyrant's Eye DOF Config Tool Entry" src="https://github.com/user-attachments/assets/cc34e90f-0cc8-4300-8d4f-39569aed824b" />

There are two new items here not discussed in the other example. 
On the RGB fire button, the Lamp colors are defined so that the RGB button lights up in the correct color. 

On the Shaker, the I modifier is used to set an intensity level of the shaker motor. 

A detailed reference for making config entries is [here](https://directoutput.github.io/DirectOutput/inifiles.html).









