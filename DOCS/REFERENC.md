# IBM PC/MS-DOS/x86 Programmer's Reference

## 8088/8088 Reference



## ASCII Reference
 - [ASCII Codes for Codepage 437 Fonts](https://web.archive.org/web/20100809115816/http://www.ascii-codes.com/)
 - On most Linux distros you can do ``man ascii`` to get a quick reference for hex values and such :)

## MS-DOS Reference
### DOS API
 - [DOS Functions (int 21h):](https://web.archive.org/web/20261105192837/https://www.stanislavs.org/helppc/int_21.html) Quick reference for the DOS API.
 - [MS-DOS Version 4.0 Programmer's Reference:](https://web.archive.org/web/20260501124315/https://www.pcjs.org/documents/books/mspl13/msdos/dosref40/) A more in depth version of the above, including Macros for ease of use.
 - [DOS Error Codes](https://web.archive.org/web/20260609184538/https://www.stanislavs.org/helppc/dos_error_codes.html)

### DOS Data Structures
 - [Quick Overview on DOS PSPs (Program Segment Prefixes)](DOSPSP.md)
 - [PSP - DOS Program Segment Prefix Layout](https://web.archive.org/web/20260204021910/https://www.stanislavs.org/helppc/program_segment_prefix.html)
 - [MCB - DOS Memory Control Block Format] (https://web.archive.org/web/20261105192858/https://stanislavs.org/helppc/memory_control_block.html)
 - [Commands for Viewing DOS Data Structures in DOSBox-X Debugger](USE_DB-X.md#dosbios-data-debugger-commands)
 - [Notes on the format of DOS .EXE files:](https://web.archive.org/web/20240430141839/https://www.tavi.co.uk/phobos/exeformat.html) Explains the internal structure MS-DOS EXE files.

## Ralf Brown's Interrupt List
 - [Ralf Brown's Interrupt List:](https://www.ctyme.com/intr/int.htm) Contains a MASSIVE table of almost every single interrupt service made for the DOS ecosystem of applications. Just click on one of the interrupt number on the table, then select the interrupt function to see its parameters and what it can do.

## Hardware Reference
### Programming the Video Card (VGA/EGA)
 - [INT 10 - Video BIOS Services:](https://web.archive.org/web/20261101101447/https://www.stanislavs.org/helppc/int_10.html) Quick reference for the BIOS Video Functions.
 - [Double Buffering Animation using Mode 13h (320x200x256):](https://web.archive.org/web/20171213050819/https://lordgalbalan.tripod.com/s_Homepage_Tutorial.htm) Example of a simple Mode 13h graphics engine using mode 13h, example code written in C.
 - [CGA/EGA Default 16 Color Palette File (GPL):] Load this file into your favorite image editor to make your own custom 16 color graphics!
 - [Planet X3's Video Routines:](https://github.com/planet-x3/px3_ose/tree/master/src/video) Includes CGA, EGA, VGA and much more!
 - [FREEVGA Chipset Reference:](https://web.archive.org/web/20240226012640/http://www.osdever.net/FreeVGA/vga/vga.htm) Excellent quick reference for VGA registers.
 - [DOSBox-X VGA Debugger Commands:](USE_DB-X.md#video-debug-overlay) Use these commands to simplify debugging your own graphics routines.
 - [How To Switch Modes Without BIOS:](https://web.archive.org/web/20231002050347/http://files.osdev.org/mirrors/geezer/osd/graphics/modes.c) Diferent routines for switching video modes without BIOS interrupts, code written in C.
 - [Commander Keen's Adaptive Tile Refresh:](https://web.archive.org/web/20260320122534/https://fabiensanglard.net/ega/) Implementation datails on how the Commander Keen series managed excellent performance on EGA cards.
 - [VGA Mode X and how it helps games:](https://youtu.be/9JNnFOVlFAU) Excellent overview by PCRetroTech, explaining some details about planar graphics and how it helps special video modes.
 - [Old School Blizzard - Sprites, Maps and Palettes:](https://web.archive.org/web/20200605014949/https://ryiron.wordpress.com/2017/05/06/old-school-blizzard-sprites-maps-and-palettes/) An example of old games used Mode X to speed up rendering, with a few code snippets in C.
 - [Michael Abrash’s Graphics Programming Black Book, Special Edition:](https://web.archive.org/web/20240703141746/https://www.jagregory.com/abrash-black-book/) Everything you need to know about VGA/EGA is here: registers, video modes, write modes, page flipping, and much more with lots of code snippets (WARNING: gets very detailed).

### Timer Hardware
 - [DOS Timer Stuff:](https://web.archive.org/web/20231214222737/https://expiredpopsicle.com/articles/2017-04-13-DOS_Timer_Stuff/2017-04-13-DOS_Timer_Stuff.html) Excellent overview on how to deal with timer hardware, with example code written in C.
 - [8259 PIC - OSDev Wiki:](https://web.archive.org/web/20250305235204/https://wiki.osdev.org/8259_PIC) Details about the timer hardware.
 - [Planet X3's Implementation of a Custom Timer Interrupt](https://github.com/planet-x3/px3_ose/blob/master/src/system/interrup.s)
 - [Timing on the PC family under DOS:](https://web.archive.org/web/20250220150949/https://www.xtof.info/Timing-on-PC-familly-under-DOS.html) Contains pretty much all of the information necesary for making your own timer interrupts (WARNING: gets very detailed).


## Further Reading

