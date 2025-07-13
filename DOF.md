<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

# DOF - The Direct Output Framework

> [!NOTE]
> This page is just getting off the ground

## Supported Hardware and Their `ini` Files

DOF uses *a lot* of `ini` files. *A lot*. The [DOF Config Tool](https://configtool.vpuniverse.com/app/home) (login required) takes care of generating these files, but it helps to understand a bit of what is going on "under the hood". Essentially, there is one `ini` file for each separate device that DOF knows how to handle. All of them have a similar name starting with `directoutputconfig`, followed by a number, and then ending with a `.ini` extension. Here is a list of all of the hardware that DOF is able to configure at time of writing (July 2025).

| <a name="dofinifiletable"></a>Name|Ini Filename|Comments|
|-|-|-|
| <a name="artnet"></a>Artnet | directoutputconfig100.ini | ESP8266-based LED controller. Limited to 170 LEDs max so not very popular these days. |
| <a name="dudescab"></a>Dudes Cab | directoutputconfig90.ini | [Arnoz Dude’s Cab cab controller](https://shop.arnoz.com/en/25-dude-s-cab) |
| <a name="frdmkl25z"></a>FRDM-KL25Z | directoutputconfig8.ini | KL25Z cab controller based on NXP dev board. **Note**: newer USB-C versions aren’t equipped with accelerometer. Superceded by the Pinscape Pico. |
| <a name="ledwiz"></a>Ledwiz | directoutputconfig.ini | [GroovyGameGear LED-Wiz LED and output controller](https://groovygamegear.com/webstore/index.php?main_page=product_info&products_id=239). Append `1`, `2`, etc to the filename for additional units. **Note**: use WS2811 for Teensy & Wemos LED controllers. |
| <a name="pacdrive"></a>PacDrive | directoutputconfig19.ini | [Ultimarc PAC Drive LED and Output controller](https://www.ultimarc.com/output/led-and-output-controllers/pac-drive/). Maximum one per cab |
| <a name="pacled"></a>PacLed | directoutputconfig20.ini | [Ultimark LED controller](https://www.ultimarc.com/output/led-and-output-controllers/pacled64/) |
| <a name="philipshue"></a>Philips Hue | directoutputconfig70.ini | Control Philips Hue bulbs via the Hue bridge. [More here](https://vpuniverse.com/forums/topic/3178-dof-philips-hue-support/). |
| <a name="pincontrol1"></a>Pincontrol1 | directoutputconfig80.ini | [VPIN-shop PinControl 1 cab controller](https://www.vpin-shop.com/home/vpinshop/toys/controller/pincontrol1/) |
| <a name="pincontrol2"></a>Pincontrol2 | directoutputconfig85.ini | [VPIN-shop PinControl 2 controller](https://www.vpin-shop.com/home/vpinshop/toys/controller/pincontrol-2/) |
| <a name="pinone"></a>PinOne | directoutputconfig11.ini | [Cleveland Software Design’s PinOne Control Board](https://www.clevelandsoftwaredesign.com/pinball-parts/p/pinone-control-board) |
| <a name="pinscape"></a>Pinscape | directoutputconfig51.ini | [MJR’s Pinscape Gen 1 open source cab controller](https://github.com/mjrgh/Pinscape_Controller) based on the NXP FRDM-KL25Z dev board. Pinscape Pico now recommended for new builds. |
| <a name="pinscapepico"></a>Pinscape Pico | directoutputconfig120.ini | [MJR’s Pinscape Pico Gen 2 open source cab controller](https://github.com/mjrgh/PinscapePico) based on Raspberry-Pi Pico. |
| <a name="sainsmart"></a>SainSmart | directoutputconfig40.ini | [Sainsmart USB Relay board](https://www.sainsmart.com/collections/relays). For use with it & its clones. Other relay boards won’t work. |
| <a name="ultimateio"></a>UltimateI/O | directoutputconfig27.ini | [Ultimarc I-PAC Ultimate I/O Controller Board](https://www.ultimarc.com/control-interfaces/i-pacs/i-pac-ultimate-i-o/) |
| <a name="ws2811"></a>WS2811 | directoutputconfig30.ini | For Teensy, Wemos D1 Mini, & Wemos S2 based LED Controllers available from various vendors and as DIY versions. Used for WS2812B strings and matrices in addition to WS2811. Probably the most popular LED Controller option these days as they are inexpensive and capable of driving thousands of LEDs. |

The DOF Config Tool will only generate those `ini` files for the hardware that you specify in the `Devices` section of the `Cabinet` menu so most cabs will only need a few files from the list above. But what happens if you have multiples of a given Device? The DOF Config Tool has you covered.

Note in the table above that there are gaps in the numbering between the different hardware devices. The DOF Config Tool will increment the base number for each additional board you have. For example, let's say you have a lot of LED's and have three Wemos D1 Mini's to control them. The Wemos is considered a `ws2811` device as noted in the table above, so the filename corresponding to the first D1 will have the name `directoutputconfig30.ini`. The DOF config tool then increments filenames by `1`, so `directoutputconfig31.ini` will represent the second D1 mini and `directoutputconfig32.ini` the third. Only the Ultimarc PAC Drive seems to be limited to one unit per cab.