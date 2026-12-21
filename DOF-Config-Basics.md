 This guide is not going to be definitive and is possibly missing some pieces of explanation. It will not go into the software integration between DOF and VPX. It is basic and will not be going to go into matrix effects or addressable LEDs. 

This example is from a PinOne Ultra. Your results for other devices will be different depending on what is assigned to each port. 

<img width="616" height="734" alt="Screenshot 2026-12-20 at 10 16 33 AM" src="https://github.com/user-attachments/assets/f33328bf-c679-4b6b-8d0f-fdfbd2d93d83" />

Tables use two methods to communicate to DOF. Some use scripted events. These are referenced by the E number entries in the config tool. To identify what these are you’ll need to look at the table’s script. Sometimes the author will make a clear map of what the event should do, but not always, in that case it’s better to contact the author and ask for more details. This will focus on the other way. 

Other tables use the ROM directly. The ROM will call Lamps (L), Solenoids/Drivers/Coils(S), or Switches(W). The numbers for these can be found by looking at the Operations & Service manual for the real table. These can be found either through an internet search or on the manufacturer’s website. [Kineticist](https://www.kineticist.com) has many of them as well. 
