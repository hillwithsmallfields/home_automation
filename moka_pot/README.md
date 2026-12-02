Moka pot timer
==============

I have an electric moka pot, and once forgot I'd left it on, and came
back to find it had charred its rubber O-ring, and decided to make a
timer for this, that will power it for as long as it takes to make
coffee (about nine minutes), and perhaps keep it warm for a while
afterwards.

Friends who know electronics told me a 555 wouldn't be accurate
enough, and I picked an ESP32 board with direct mains power and a
single on-board relay as a suitable hardware solution.

It'll also have a button with display in the keycap, and an audio
alert (might be a buzzer, might be a loudspeaker).

It'll have the following states, with button presses or network
signals cycling it between them:

 - `off`

 - `ready` (from a button press from `off`, indicating you have loaded
   it with water and coffee)

 - `on` (from a button press from `ready`, or at a set time, or on a
   signal from the network)

 - `keep warm` (from a timer from having been `on` for long enough);
   lasts for a set time, before returning to `off`
   
The board dimensions are 80mm x 46mm with 3mm diameter mounting holes
3mm in from each corner.
