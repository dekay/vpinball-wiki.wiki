# DOF Config Basics
This guide is not going to be definitive and is possibly missing some pieces of explanation. It will not go into the software integration between DOF and VPX. It is basic and will not be going to go into matrix effects or addressable LEDs. 

This example is from a PinOne Ultra. Your results for other devices will be different depending on what is assigned to each port. 

<img width="616" height="734" alt="PinOne Config Port Assignments" src="https://github.com/user-attachments/assets/f33328bf-c679-4b6b-8d0f-fdfbd2d93d83"/>

Tables use two methods to communicate to DOF. Some use scripted events. These are referenced by the E number entries in the config tool. To identify what these are you’ll need to look at the table’s script. Sometimes the author will make a clear map of what the event should do, but not always, in that case it’s better to contact the author and ask for more details. This will focus on the other way. 

Other tables use the ROM directly. The ROM will call Lamps (L), Solenoids/Drivers/Coils(S), or Switches(W). The numbers for these can be found by looking at the Operations & Service manual for the real table. These can be found either through an internet search or on the manufacturer’s website. [Kineticist](https://www.kineticist.com) has many of them as well. 

## Examples
On the DOF Config website you can go to the configurations section and see what the configuration is for any given table (with a created profile). Here is AC/DC Limited Edition.

<img width="597" height="144" alt="Table Dropdown with AC/DC Selected" src="https://github.com/user-attachments/assets/ae9f3fe8-5530-473c-9859-5d0b3b5de961" />

<img width="1202" height="708" alt="AC/DC Details" src="https://github.com/user-attachments/assets/842d337b-50cb-4b8b-aaf9-ce0a1f532b34" />






