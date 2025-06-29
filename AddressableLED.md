# Addressable LED Setup in VPinball
## Introduction

## Hardware
The control of Addressable LEDs is offloaded from the primary pincab controllers (Pinscape, Pinscape Pico, Dudescab, etc) to inexpensive microcontrollers loaded with firmware dedicated to the task. These include:
- the PJRC Teensy
- Wemos D1 Mini

The LED string connections to a bare D1 Mini are shown in this modified image from [Random Nerd Tutorials](https://randomnerdtutorials.com/esp8266-pinout-reference-gpios/). Beware of incorrect pinouts like [this one at microcontrollerslab.com](https://microcontrollerslab.com/esp8266-pinout-reference-gpio-pins/) that show the `WAKE`, `SCLK`, etc pins shifted up a row starting at `ADC0`.

<p align="center">
<img src="img/dof/WemosD1Connections.jpg" width="600">
</p>