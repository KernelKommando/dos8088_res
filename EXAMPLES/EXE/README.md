# MS-DOS EXE Executable Example
This is a simple "Hello World" style example that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](../../DOCS/SETJWASM.md) in your system's PATH variable:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a EXE file should appear in the same folder... that's our program!

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on EXE Files
 - MS-DOS can set different values to segment registers before the program starts. Unlike a COM executable, registers CS, DS/ES, and SS all have different values at startup.
 This example uses the ``.stack``, ``.data`` and ``.code`` directives. When DOS loads the EXE into memory, it first places the PSP segment, followed by the code segment, then the data segment and lastly, the stack segment. In this particular example, MS-DOS will always place the segments in this order regardless of where in the ASM file the directives were declared.

<details>
<summary>Here's how the EXE appears in RAM once loaded in memory</summary>

```
*** PSP (Program Segment Prefix) ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0DF4:00000000 CD 20 FF 9F 00 9A F0 FE 1D F0 9F 1D 13 08 28 01  . ............(.
0DF4:00000010 01 07 10 01 01 07 13 08 01 01 01 00 02 FF FF FF  ................
0DF4:00000020 FF FF FF FF FF FF FF FF FF FF FF FF AB 0D 56 59  ..............VY
0DF4:00000030 13 08 14 00 18 00 F4 0D FF FF FF FF 00 00 00 00  ................
0DF4:00000040 05 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:00000050 CD 21 CB 00 00 00 00 00 00 00 00 00 00 20 20 20  .!...........
0DF4:00000060 20 20 20 20 20 20 20 20 00 00 00 00 00 20 20 20          .....
0DF4:00000070 20 20 20 20 20 20 20 20 00 00 00 00 00 00 00 00          ........
0DF4:00000080 00 0D 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:00000090 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:000000A0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:000000B0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:000000C0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:000000D0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:000000E0 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
0DF4:000000F0 00 00 00 00 00 00 00 E9 8C 55 FC 8C C8 8E D8 8E  .........U......

*** Code Segment ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0E04:00000000 8C D8 BB 05 0E 8E DB A3 06 00 BA 08 00 B4 09 CD  ................
0E04:00000010 21 B8 00 4C CD 21 00 00 4E 6F 62 6F 64 79 20 6E  !..L.!..Nobody n

*** Code Segment (Dissasembly) ***
Segm:Offset   Data(Opcode)        CPU Instruction
0E04:00000000 8CD8                mov  ax,ds
0E04:00000002 BB050E              mov  bx,0E05
0E04:00000005 8EDB                mov  ds,bx
0E04:00000007 A30600              mov  [0006],ax
0E04:0000000A BA0800              mov  dx,0008
0E04:0000000D B409                mov  ah,09
0E04:0000000F CD21                int  21
0E04:00000011 B8004C              mov  ax,4C00
0E04:00000014 CD21                int  21

*** Data Segment ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0E05:00000000 21 B8 00 4C CD 21 00 00 4E 6F 62 6F 64 79 20 6E  !..L.!..Nobody n
0E05:00000010 65 65 64 73 20 6D 6F 72 65 20 74 68 61 6E 20 36  eeds more than 6
0E05:00000020 34 30 6B 20 6F 66 20 52 41 4D 2E 24 00 00 00 00  40k of RAM.$....

*** Stack Segment ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0E08:00000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
...
0E08:000000F0 00 00 00 00 00 00 00 00 04 0E 00 00 46 72 00 00  ............Fr..
```

Note that, in this example, both the code segment and data segment overlap each other.

</details>

 - On startup, the program has both DS and ES registers pointing to the segment that stores the PSP (Program Segment Prefix). Be sure to save this value before overwriting it, otherwise you won't be able to make use of MS-DOS functions ([int 21h](https://www.stanislavs.org/helppc/int_21.html)) that require it.
 - On startup, the program has no access to it's own data segment. To solve this, use a MOV instruction with the ``@DATA`` directive as seen in the ASM file. This doesn't represent any supported x86 features, instead this tells the assembler to generate an EXE file that, once loaded in RAM, patches the immediate value of said MOV instruction before the application even starts. This way, when the MOV instruction actually executes, the correct segment pointer gets loaded into the specified register. The EXE file itself has a data structure (often refered to as [relocation table](https://en.wikipedia.org/wiki/Relocation_%28computing%29#Relocation_table)) that handles this very specific behavior.

<details>
<summary>The EXE File's Code VS How it Gets Patched in RAM</summary>

```
*** EXE File Hexdump ***
Offset   Data(Hex)                                          Data(ASCII)
00000000 4D 5A 6C 00 01 00 01 00 03 00 11 00 FF FF 04 00    MZl.............
00000010 00 01 00 00 00 00 00 00 1E 00 00 00 00 00 03 00    ................
00000020 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00    ................
00000030 8C D8 BB 01 00 8E DB A3 06 00 BA 08 00 B4 09 CD    ................
00000040 21 B8 00 4C CD 21 00 00 4E 6F 62 6F 64 79 20 6E    !..L.!..Nobody n
00000050 65 65 64 73 20 6D 6F 72 65 20 74 68 61 6E 20 36    eeds more than 6
00000060 34 30 6B 20 6F 66 20 52 41 4D 2E 24                40k of RAM.$

*** EXE File Hexdump (Dissasembly) ***
Offset        Data (Opcode)       CPU Instruction
00000030      8CD8                mov  ax,ds
00000032      BB0100              mov  bx,0001    ; This is "mov bx, @DATA", not relocated
00000035      8EDB                mov  ds,bx
00000037      A30600              mov  [0006],ax
0000003A      BA0800              mov  dx,0008
0000003D      B409                mov  ah,09
0000003F      CD21                int  21
00000041      B8004C              mov  ax,4C00
00000044      CD21                int  21

*** Code Segment Loaded in RAM ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0E04:00000000 8C D8 BB 05 0E 8E DB A3 06 00 BA 08 00 B4 09 CD  ................
0E04:00000010 21 B8 00 4C CD 21 00 00 4E 6F 62 6F 64 79 20 6E  !..L.!..Nobody n

*** Code Segment Loaded in RAM (Dissasembly) ***
Segm:Offset   Data(Opcode)        CPU Instruction
0E04:00000000 8CD8                mov  ax,ds
0E04:00000002 BB050E              mov  bx,0E05   ; This is "mov bx, @DATA", relocated by MS-DOS
0E04:00000005 8EDB                mov  ds,bx
0E04:00000007 A30600              mov  [0006],ax
0E04:0000000A BA0800              mov  dx,0008
0E04:0000000D B409                mov  ah,09
0E04:0000000F CD21                int  21
0E04:00000011 B8004C              mov  ax,4C00
0E04:00000014 CD21                int  21

```

</details>

 - MS-DOS EXE files can start executing code at any offset of the code segment, this value depends on where the entrypoint is set, which is defined by the ``end`` directive at the end of the ASM file. For example, ``end main`` will result on the ``main`` procedure becoming the program entrypoint. If ``end`` has no procedure specified, then the entrypoint becomes ``CS:0000`` (so, the very beggining of the code segment).
 - The initial value of the stack pointer register (SP) is set with the  ``.stack`` directive. For example, ``.stack 100h`` results on 256 bytes for the stack. If this directive is not specified, the SP register becomes 0 at startup.

