# Overview on DOS PSPs
Whenever a DOS program is loaded in RAM, it gets assigned a small 256 bytes data structure known as the Program Segment Prefix (or PSP for short). This is used for many things including application command arguments and DOS function related to directory interaction.

## How to Access It
**With COM files:** The program code starts at CS:0100, the reason: The PSP data structure is then located at CS:0000 (or DS:0000, ES:0000, SS:0000).

**With EXE files:** At startup, both the DS and ES register contains the segment to the PSP,and the data is accessible at PSP:0000.

## Useful Data That Can be Read From the PSP

**Offset 02h:** This is WORD value that contains top of memory in segment (paragraph) form. Can be used to figure the amount of conventional memory available to the program.

**Offset 2Ch:** The segment pointer to the DOS enviroment variables. Yes, you can read the enviroment variables by changing DS or ES to this value. However, modifiying these evironment strings will only affect the current program and applications started after yours, while the global variales reamin the same.

**Offset 16h:** This points to the previous PSP of a previous loaded program. By setting one of the segment registers to this value, you can read it. If you keep repeating this step for each previous PSP, you'll eventually get to the COMMAND.COM PSP, which is the first one in the chain. (You can tell it's the first one because it's previous PSP points to itself). Once you've reached the COMMAND.COM PSP you can access its *offset 2Ch* to alter its enviroment variables, and this will affect all DOS real mode apps that get loaded there after.

**Offset 80h:** The size in bytes of the parameter string passed to the program.

**Offset 81h:** The actual parameter string passed to the program. Always terminated with a CR character, has a max size of 127 bytes.

Note that the region between 80h and 100h is also used for the Ms-DOS DTA functions. For this reason it's important to save the contents of the parameter string and its size somewhere else before using any DOS functions!

