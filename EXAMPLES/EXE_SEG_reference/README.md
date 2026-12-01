# MS-DOS EXE with Custom Segment Definitions
This is a simple "Hello World" style example that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](../../DOCS/SETJWASM.md) in your system's PATH variable:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a EXE file should appear in the same folder... that's our program!

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on EXE Files with Custom Segments

### Segment Declarations

(Talk about the structuire of a segment directive declaration)

(We need to add something about why are segemtnet declared that way in the program (mostly backwards compatibility))

(Here goes data dump of how the segments appear in memory, depending on type of aligment)

(Note that each segment hads an unreferenced variable at beggining of the segment (), the only purpose fo those is to make them easier to spot in the degubber Data View. But you can remove them... )

### The ``assume`` Directive
This is required so that the assembler knows to what segment to write the variables to, if omited, the assembler will think that whatever segment was the declared first in the file is the data segment, which will affect the addresses of variables. That is to say: **ignoring the ``assume`` directive can result is data being written to the wrong segment, potentially corrupting information**. To prevent this, always use the ``assume ds:NAME_OF_YOUR_DATA_SEGMENT`` directive in the beggining of a code segment declaration.

(Edit the code to assume CS too)
(Mention that we dont dont hve to assume CD or SS, but might be necesary for older aseemblers)

### Directive ``near`` and ``far`` with ``proc`` directive
In the code you will find a procedure like this one:

```
displayText proc near
    mov ah, 009h
    int 21h
    ret
displayText endp
```

This procedure definition has the additional ``near`` operand. The only purpose of this
If you omit the near operand in JWAMS

Omiting the near operand in MASM/TASM results in a **"Foward reference needs override"** error.

