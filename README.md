# John's home automation

This repo is for various small things for home automation, such as
heater controllers; they will probably coordinate with each other to
some extent, and might follow standards to some extent, but some of
them will be rather experimental.

I've bought some ESP32 boards, some of them running directly from the
mains and incorporating relays, and some triac boards to go with them
for more channels.

The boards are programmable over serial ports, and as they have live
mains on them, I've bought an opto-isolated USB-serial converter.  I
don't like the idea of having a mains cable with live downstream bare
tails to connect to the boards while I'm developing with them, so the
first stage of the hardware will be to connect multipin connectors to
the boards and to a mains cable and dummy loads; I'll use the same
connectors in the controlled devices.  I'm using
[these 4-pin connectors](https://www.vehiclewiringproducts.co.uk/products/multi-connectors-6-3mm?variant=52514299380048)
for two-channel control (live, neutral, two switched live outputs) and
[these 6-pin connectors](https://www.vehiclewiringproducts.co.uk/products/multi-connectors-6-3mm?variant=52514299412816)
for four-channel control (live, neutral, four switched live outputs);
I've used them for low-voltage circuits on my Land Rover for years
now, and have found them solid and reliable.  My convention for
numbering the pins for pinouts is from the back (wire side) of the
small connector (male shell, female blades), with the cutoff corners
to the right, numbering down the left-hand side then down the right.

```
  +---+---\     +---+---\
  | 1 | 3 |     | L | A |
  +---+---+     +---+---+
  | 2 | 4 |     | N | B |
  +---+---/     +---+---/

  +---+---\     +---+---\
  | 1 | 4 |     | L | B |
  +---+---+     +---+---+
  | 2 | 5 |     | N | C |
  +---+---+     +---+---+
  | 3 | 6 |     | A | D |
  +---+---/     +---+---/
```

Pin 1 will be live in, pin 2 neutral in, and the remaining pins the
switched live outputs.

Project notes
-------------

 * [Convector heater](convector_heater/README.md)
 * [Electric hearth](electric_hearth/README.md)
 * [Room lighting](room_lighting/README.md)
 * [Moke pot](moka_pot/README.md)
