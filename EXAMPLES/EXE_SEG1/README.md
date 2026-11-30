# MS-DOS EXE with Custom Segment Definitions
This is a simple "Hello World" style example that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](../../DOCS/SETJWASM.md) in your system's PATH variable:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a EXE file should appear in the same folder... that's our program!

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on EXE Files with Custom Segments

### Segment Declarations
Unlike the basic segmented executable with simple ``.stack``, ``.data`` and ``.code`` directives, this example uses the ``segment`` directive to enforce more control over how the assembler puts togheter the segments in the EXE and how MS-DOS loads these in memory. I highly suggest you to [take a look at assembly code](MAIN.ASM) to see how the segment directive is used.

The order in which the segments are declared matters. In this particular example, the stack comes first, then the data segment, with the code segment placed at the end, which is different from typical order used in EXEs (code segment, then data segment and stack segment at the end). When MS-DOS loads the EXE into RAM, the PSP segment is placed under whatever segment was declared first in the ASM file.

<details>Here's how the EXE appears in RAM once loaded in memory
<summary>
```
```
</details>

You can play with the ASM file yourself and rearrange the segment declarations to get other combinations (data, then stack and code at the end, for example). Working with EXEs and custom segments is a little bit like making your own hamburger, you ultimately decide what ingredients to put and in what order (this will not be the last time we talk about food).

In its most basic form, a segment can be declared this way:

```
SEGMENT_NAME segment
    ; Here goes your data and/or code
SEGMENT_NAME ends
```

In the example we have segments with names like "CODE_SEGMENT","DATA_SEGMENT",... and so on, but there's absolutely no reason why you *have* to use those names,  nothing stops you from calling your segments "CHEESE", "PATTY" or "TOMATO". You can name a segment whathever you want... as long as it doesn't use reserved names by the assembler, that is.

While a segment declaration like the one above might be enough for some cases, the example actually makes use of additional operands besides the segment name, let's take a look at the...

### The Segment ``public`` Operand

```
STACK_SEGMENT segment para stack
    db 100h dup (0)
STACK_SEGMENT ends

DATA_SEGMENT segment para public
    ; Program variables
DATA_SEGMENT ends

CODE_SEGMENT segment para public
assume ds:DATA_SEGMENT
    ; Program code
CODE_SEGMENT ends
```

Since we're using

### The Segment ``stack`` Operand

Consider this stack segment declaration:

```
STACK_SEGMENT segment para stack
    db 100h dup (0)
STACK_SEGMENT ends
```

For this segment is important to declare the ``stack`` operand so that our assembler knows that this is the segment we want to use for our program's stack; omiting it will result in a **"No stack defined"** warning in the assembler output, leaving the segment unused (unless we manually set the stack ourselves, which defeats the purpose of using EXE files in the first place).

(Talk about the structure of a segment directive declaration)



(We need to add something about why are segment declared that way in the program (mostly backwards compatibility))

### The Segment Alingment Operands


(Here goes data dump of how the segments appear in memory, depending on type of aligment)

If unsure, I'll suggest you to stick with ``para`` for paragraph alingment.

### The ``assume`` Directive
This is required so that the assembler knows to what segment to write the variables to. If omited, the assembler will think that whatever segment was the declared first in the file is the data segment, which will affect the addresses of variables. That is to say: **ignoring the ``assume`` directive can result is data being written to the wrong segment, potentially corrupting information**. To prevent this, always use the ``assume ds:NAME_OF_YOUR_DATA_SEGMENT`` directive in the beggining of a code segment declaration.

(Edit the code to assume CS too)
(Mention that we dont dont hve to assume CD or SS, but might be necesary for older aseemblers)

### Directive ``near`` with ``proc`` directive


