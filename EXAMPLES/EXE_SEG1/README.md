# MS-DOS EXE with Custom Segment Definitions
This is a simple "Hello World" style example that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](../../DOCS/SETJWASM.md) in your system's PATH variable:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a EXE file should appear in the same folder... that's our program!

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on EXE Files with Custom Segments
In order to understand this example, you must be familiar with how to make a simple MS-DOS EXE, you can find that [here](../EXE).

### Segment Declarations
Unlike the basic segmented executable with simple ``.stack``, ``.data`` and ``.code`` directives, this example uses the ``segment`` directive to enforce more control over how the assembler puts togheter the segments in the EXE and how MS-DOS loads these in memory. I highly suggest you to [take a look at the assembly code](MAIN.ASM) to see how the segment directive is used.

The order in which the segments are declared matters. In this particular example, the stack comes first, then the data segment, with the code segment placed at the end, which is different from typical order used in EXEs (code segment, then data segment and stack segment at the end). When MS-DOS loads the EXE into RAM, the PSP segment is placed under whatever segment was declared first in the ASM file.

<details>
<summary> Here's how the EXE might appear in RAM once loaded in memory </summary>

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

*** Stack Segment ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0E04:00000000 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
...
0E04:000000F0 00 00 00 00 00 00 00 00 17 0E 00 00 46 72 00 00  ............Fr..

*** Data Segment ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0E14:00000000 00 00 4E 6F 62 6F 64 79 20 6E 65 65 64 73 20 6D  ..Nobody needs m
0E14:00000010 6F 72 65 20 74 68 61 6E 20 36 34 30 6B 20 6F 66  ore than 640k of
0E14:00000020 20 52 41 4D 2E 24 00 00 00 00 00 00 00 00 00 00   RAM.$..........

*** Code Segment ***
Segm:Offset   Data(Hex)                                        Data(ASCII)
0E17:00000000 8C D8 BB 14 0E 8E DB A3 00 00 BA 02 00 E8 05 00  ................
0E17:00000010 B8 00 4C CD 21 B4 09 CD 21 C3 00 00 00 00 00 00  ..L.!...!.......

*** Code Segment (Dissasembly) ***
Segm:Offset   Data(Opcode)        CPU Instruction
0E17:00000000 8CD8                mov  ax,ds
0E17:00000002 BB140E              mov  bx,0E14
0E17:00000005 8EDB                mov  ds,bx
0E17:00000007 A30000              mov  [0000],ax
0E17:0000000A BA0200              mov  dx,0002
0E17:0000000D E80500              call 00000015 ($+5)
0E17:00000010 B8004C              mov  ax,4C00
0E17:00000013 CD21                int  21
0E17:00000015 B409                mov  ah,09
0E17:00000017 CD21                int  21
0E17:00000019 C3                  ret

```

</details>

You can play with the ASM file yourself and rearrange the segment declarations to get other combinations (data, then stack and code at the end, for example). Working with EXEs and custom segments is a little bit like making your own hamburger, you ultimately decide what ingredients to put and in what order (no, this will not be the last time we talk about food).

In its most basic form, a segment can be declared this way:

```
SEGMENT_NAME segment
    ; Here goes your data and/or code
SEGMENT_NAME ends
```

In the example we have segments with names like "CODE_SEGMENT","DATA_SEGMENT",... and so on, but there's absolutely no reason why you *have* to use those names,  nothing stops you from calling your segments "CHEESE", "PATTY" or "TOMATO_SLICE". You can name a segment whathever you want... as long as it doesn't use reserved names by the assembler, that is.

While a segment declaration like the one above might be enough for some cases, the example actually makes use of additional operands besides the segment name, so now let's take a look at...

### The Segment Alignment Operands

Look at these 3 segment declarations:

```
STACK_SEGMENT segment para stack
    db 100h dup (0)
STACK_SEGMENT ends

DATA_SEGMENT segment para
    ; Program variables
DATA_SEGMENT ends

CODE_SEGMENT segment para
    ; Program code
CODE_SEGMENT ends
```

All of them share the ``para`` (paragraph) operand, which indicates how are the segments aligned (in this case, aligned at a 16 byte boundary, also called paragraph). You can replace this operand with ``byte``, ``word`` (2 byte boundary), ``dword`` (4 byte boundary) and ``pages`` (256 byte boundary).

<details>
<summary>Here's an example how the segments appear in the EXE, depending if type of aligment is byte or paragraph (``para``).</summary>

```
Paragraph aligned ("para" operand)

 Segment data                                       ASCII             Notes
 00 00 4E 6F 62 6F 64 79 20 6E 65 65 64 73 20 6D    ..Nobody needs m  ; Data Segment
 6F 72 65 20 74 68 61 6E 20 36 34 30 6B 20 6F 66    ore than 640k of
 20 52 41 4D 2E 24 00 00 00 00 00 00 00 00 00 00     RAM.$..........  ; Data is padded with zeros to fill the paragraph
 8C D8 BB 10 00 8E DB A3 00 00 BA 02 00 E8 05 00    ................  ; Code Segment, begins at offset zero
 B8 00 4C CD 21 B4 09 CD 21 C3 00 00 00 00 00 00    ..L.!...!.......

Byte aligned ("byte" operand)

 Segment data                                       ASCII             Notes
 00 00 4E 6F 62 6F 64 79 20 6E 65 65 64 73 20 6D    ..Nobody needs m  ; Data Segment
 6F 72 65 20 74 68 61 6E 20 36 34 30 6B 20 6F 66    ore than 640k of
 20 52 41 4D 2E 24 8C D8 BB 10 00 8E DB A3 00 00     RAM.$..........  ; Code Segment, begins at offset 6, overlapping with some of the data segment
 BA 02 00 E8 05 00 B8 00 4C CD 21 B4 09 CD 21 C3    ........L.!...!.
```

Note that in both cases, the code begins with instruction "mov ax, ds" (opcode 8CDCh)

</details>

Almost all of the aligment operands waste a certain amount of space, however ``byte`` aligment will pack all segments togheter without loosing space.

If unsure which one to pick, **I'll suggest you to stick with ``para`` for paragraph alignment**, as it works best for the 8086/8088's segented memory, prevents you from accidentally overwriting data from another segment and makes it easier to find or read offset values on the debugger (you can always know for sure that offset 0000h is the first value of a particular segment).

If you omit the aligment operand, the assembler will still use paragraph aligment, which is the default. With this in mind, you might be considering to just ignore the aligment operand altogether, but I still highly recommend you keep it, so that anybody else who reads your code knows *for sure* what kind of alignment your segments use.

One last important thing to note: while the first segment might be use an alignment different from ``para``, *MS-DOS will still place the first declared segment in a paragraph boundary*, which is standard behavior.

### The Segment ``stack`` Operand
Consider this stack segment declaration:

```
STACK_SEGMENT segment para stack
    db 100h dup (0)
STACK_SEGMENT ends
```

For this segment is important to declare the ``stack`` operand so that our assembler knows that this is the segment we want to use for our program's stack; omiting it will result in a **"No stack defined"** warning in the assembler output, leaving the segment unused (unless we manually set the stack registes ourselves, which can be done, but defeats the purpose of using EXE files in the first place).

### The ``assume`` Directive
This is required so that the assembler knows to what segment to write the variables to. If omited, the assembler will think that whatever segment was the declared first in the file is the data segment, which will affect the addresses of variables. That is to say: **ignoring the ``assume`` directive can result in data being written to the wrong segment, potentially corrupting information**. To prevent this, always use the ``assume ds:NAME_OF_YOUR_DATA_SEGMENT`` directive in the beggining of every code segment declaration:

```
CODE_SEGMENT segment para
    assume ds:DATA_SEGMENT
    ; The actual code goes here
CODE_SEGMENT ends
```

The ``assume`` directive should always go at the very beggining of the code segment, before any procedure declarations or code.

<details>
<summary>Notes on MASM/TASM compatibility.</summary>

The prevous code snippet works well in JWasm, as it only needs to know which is the data segment, while the current code segment gets assumed automatically. But, in older assemblers like MASM/TASM, we have to add an additional parameter for CS in the assume directive, that tells the assembler to assume the current code segment:

```
CODE_SEGMENT segment para
    assume cs:CODE_SEGMENT, ds:DATA_SEGMENT     ; Assume current code segment for TASM/MASM compatibility
    ; The actual code goes here
CODE_SEGMENT ends
```

Placing the assume directive inside a procedure declaration with MASM/TASM results in "unreachable CS from code segment" errors. JWasm isn't to picky about this, as it will allow you to place it in the beggining of a procedure declaration.

</details>

### Loading the Data Segment Value Into a Register
Using ``@DATA`` with custom segment definitions causes the assembler to read data from the first declared segment which might or might not be the intended data segment. **To prevent memory corruption, use the segment name as the immediate value**. If our intended data segment is called DATA_SEGMENT then do:

```
mov ax, DATA_SEGMENT
mov ds, ax
```

When using custom segment definitions, the assembler can't really tell on its own if a segment is meant for data or code. This means that you can store both data and code in any segment you wish, but this also means that we have to reload the data register on top of having to set the assume directive to the desired segment.

For example, if you want to write to a variable stored in the code segment using the Data segment register, you must ``assume ds:CODE_SEGMENT``, then load the segment to any register using the segment name as the immediate value: ``mov ax, CODE_SEGMENT``. It would be something like this:

```
assume ds:CODE_SEGMENT                  ; Assume that CODE_SEGMENT contains our data
push ds                                 ; Save DS
mov ax, CODE_SEGMENT                    ; Load CODE_SEGMENT value to AX
mov ds, ax                              ; Put it on DS
mov ax, 0FFFFh
mov codeSegmentVar, ax                  ; Write the desired values
pop ds                                  ; Restore DS
assume ds:DATA_SEGMENT                  ; Restore to previous assume directive
```

A much easier alternative is to just use a prefix (like CS or ES) on the desired variable, this way we dont have to save and restore DS, and can avoid messing with ``assume`` in the first place:

```
mov ax, 0FFFFh
mov cs:codeSegmentVar, ax
```
