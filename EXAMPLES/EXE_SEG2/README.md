# MS-DOS EXE Executable with Multiple Code and Data Segments
This is a simple "Hello World" style example that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](../../DOCS/SETJWASM.md) in your system's PATH variable:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a EXE file should appear in the same folder... that's our program!

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on this example

### Declaring the Same Segment Multiple Times
This example has more than one segment declaration with the same name. The assembler joins all of the segments with the same name into a single one in the final EXE. We can do a lot a very neat things with this. For one, we can add a small section at the beggining of the ASM file, like this:

```
CODE_SEGMENT segment para
CODE_SEGMENT ends

DATA_SEGMENT segment para
DATA_SEGMENT ends

STACK_SEGMENT segment para stack
STACK_SEGMENT ends

TEMP_SEGMENT segment para
TEMP_SEGMENT ends
```

Pretty much all these declaration don't actually contain anything. Their real purpuse is to ensure that this specific order of the segments gets respected in the generated EXE (In other words, the order in which we defined those segments takes more prioriry becasue we defined them at the very beggining of the ASM file). You can declare segments in any order anywhere else in the ASM file and not have to worry about messing the segment order.


The second use case is to define


The ones at the beggining ensure that segment order of the segments remains

In this case, the TEMP_SEGMENT has intentionally been defined as the last segment in the program, it suddenly has a surprinsing large amount of use cases. Just to mention a few:
 - In this example, it stores a basic initalization routine that runs only once in the entirety of the program's lifetime
 - Once executed, the initalization routine is no longer needed. We can point one of our segment poiters to TEMP_SEGMENT, and store more information outside our data, stack or code segment. We can safely overwrite this code and store anything else we want in segment, like large text files or use it as a framebuffer.
 - Since this is the last segment on our program, we know for sure that there's nothing else above our program and that we can safely use all the memory from here... all the way up the 640k barrier. We can use use this area to store data for a simple bump allocator.
 - We can use TEMP_SEGMENT to figure the size of our program, which is a very important thing to know since there are a few DOS fucntions that rely on it.

There's nothing stopping you from declaring more segments!

### Far and Near Procedures
So far all the other the simpler EXE examples have used the ``.small`` memory model, but this one uses the ``.large`` memory model,

*Try to always use the ``far`` operand on every procedure that has to be called or jumped to*, this ensures that:
 - All code segments in your program can call said code from anywhere in the program without corrupting the stack.
 - Makes the assembler handle far/near jumps automatically

However, if you are 100% sure that these procedures are going to be called from the current segment only, then by a
This can save a few bytes of code

Omiting near or

