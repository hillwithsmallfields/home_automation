Electric hearth
===============

I have an electric hearth, which is a two-element fan heater with a
light that shows a moving flame-like pattern.

I'll automate this with an ESP32 board that takes mains power directly
(and has an onboard relay, although I won't be using that at least to
start with) and a four-channel triac board.  I've also bought a couple
of 16x16 panels of individually addressable RGB LEDs to supplement the
flame-effect lighting.

This will work in conjunction with the room lighting controller (also
in this repo) which will host the remote temperature sensor at a
suitable distance from the electric hearth.

The controller board dimensions are 80mm x 46mm with 3mm diameter
mounting holes 3mm from each corner, and the triac board dimensions
are 72mm x 60mm with no mounting holes.