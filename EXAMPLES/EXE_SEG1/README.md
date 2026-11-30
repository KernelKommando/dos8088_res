# MS-DOS EXE with Custom Segment Definitions
This is a simple "Hello World" style example that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](../../DOCS/SETJWASM.md) in your system's PATH variable:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a EXE file should appear in the same folder... that's our program!

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on EXE Files with Custom Segments

### Segment Declarations
Unlike the basic segmented executable with simple ".stack", ".data" and ".code" directives, this example uses the "segment" directive to enforce more control over how the assembler puts togheter the segments in the EXE and how MS-DOS loads these in memory.

The order in which the segments are declared matters. In this particular example, the stack comes first, then the data segment, with the code segment placed at the end, which is different from typical order used in EXEs (code segment, then data segment and stack segment at the end). When MS-DOS loads the EXE into RAM, the PSP segment is placed under whatever segment was declared first in the ASM file.

<details>Here's how the EXE appears in RAM once loaded in memory
<summary>
```
```
</details>

You can play with the ASM file yourself and rearrange the segment declarations to get other combinations (data, then stack and code at the end, for example). Working with segmented executables is a little bit like maing your own hamburger, you ultimately decide what ingredients to put and in what order (and no, this will not be the last we talk about food).

A segment can be declared this way:

```
SEGMENT_NAME segment
    ; Here goes your data and/or code
SEGMENT_NAME ends
```

In the example we have segments with names like "CODE_SEGMENT","DATA_SEGMENT",... and so on, but there's absolutely no reason why you *have* to use those names,  nothing stops you from calling your segments "CHEESE", "PATTY" or "TOMATO". You can name a segment whathever you want... as long as it doesn't use reserved names by the assembler, that is.

While the segment declaration might be enough for some cases,


Since we're using

(Talk about the structure of a segment directive declaration)



(We need to add something about why are segment declared that way in the program (mostly backwards compatibility))

(Here goes data dump of how the segments appear in memory, depending on type of aligment)

### The ``assume`` Directive
This is required so that the assembler knows to what segment to write the variables to. If omited, the assembler will think that whatever segment was the declared first in the file is the data segment, which will affect the addresses of variables. That is to say: **ignoring the ``assume`` directive can result is data being written to the wrong segment, potentially corrupting information**. To prevent this, always use the ``assume ds:NAME_OF_YOUR_DATA_SEGMENT`` directive in the beggining of a code segment declaration.

(Edit the code to assume CS too)
(Mention that we dont dont hve to assume CD or SS, but might be necesary for older aseemblers)

### Directive ``near`` with ``proc`` directive


