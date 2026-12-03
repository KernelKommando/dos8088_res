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

Pretty much all these declarations don't actually contain anything. The first segment declarations on the ASM file take priority, and the assembler will arrange the segments within the EXE following the order in which these were declared. *The real purpose of these section is to ensure that this specific segment order gets respected throughout the entire project*. This means that now you can declare more segments of the same name anywhere else in the ASM file and in any order, while not having to worry about messing the segment order.

The second use case is to define data and code in different ASM files included in the project. As stated before, the assembler will join every segment of the same name into a single one. For example, you don't have to be forced to make a massive data segment definition that stores every single variable in your program; instead, you can create multiple data segment declarations for each unit of code that needs it, this makes the whole project look cleaner and makes it easier to parse. You can even do this across multiple ASM files and the assembler will still pack them all in a single segment in the EXE.

### Declaring Addtional Segments
Just like you are *not* forced to use a segment for data or code only, you are also not forced to only use the standard 3 types of segment; you can make additional segments for other purposes as well. You can have second data segment for storing strings only while the main data segment is used for variables, an additional code segment in case you main code segment runs out of space or an special segment.

This particular example includes an additional TEMP_SEGMENT, which has a few interesting properties. In this case, the TEMP_SEGMENT has intentionally been defined as the last segment in the program, which opens up a surprising amount of posibilities. Just to mention a few:
 - In this example, it stores a basic initalization routine that runs once in the entirety of the program's lifetime. This routine just sets up the DS register to the DATA_SEGMENT and saves the PSP segment value to it.
 - Once the initalization routine is executed and the CPU starts executing code in the CODE_SEGMENT, the initalization routine is no longer needed and we can  overwrite its contents safely. We can point one of our segment poiters to TEMP_SEGMENT, and store more information outside our data, stack or code segments. Examples may include storing large text files or using it as a framebuffer... we can fill all the of 64 kilobytes of space in the TEMP_SEGMENT!
 - But why limit ourselves to 64k? Since this is the last segment on our program, we know for sure that *there's absolutely nothing else above our program*. This means that we can safely use all of the memory from here... all the way up the 640k barrier. We can use all this free memory for things like a simple bump allocator and such.
 - We can use TEMP_SEGMENT to figure the size of our program in RAM, which is a very important thing to know since there are a few DOS functions that rely on it.

There's nothing stopping you from declaring additional segments! The sky is the limit! (well, actually the 640k barrier IS the limit but you get the picture).

### Far and Near Procedures
This example contains code in two separate segments. The TEMP_SEGMENT contains the initalization code, then jumps to the main program code in the CODE_SEGMENT. But since both are located in two separate code segments, the assembler not only has to know the offset, but also the segment of said procedure. The assembler can handle this on its own, we just have to declare procedures with the ``far`` operand, like this:

```
procedureName proc far
    ; The actual procedure code goes here
    ret             ; Add the return (if it's a function).
procedureName endp
```

This does many things:
 - The RET (return) instruction automatically becomes a RETF (far return).
 - The assembler knows that this code could be located in a separate segment. If we jump to this procedure from another segment, a far jump is generated in the code, so the machine code has both segment and offset encoded into it. A very similar thing happens when you call this procedure, the generated call opcode in the machine code must also specify both segment and offset. The far call saves the current segment and offset on the stack once executed.
 - Since every call must contain both a segment and offser value, the far return discards two 16-bit values on the stack instead of just one.
 - If you call this procedure from the same segment however

So, when working with multiple code segments, *try to always use the ``far`` operand on every procedure that has to be called or jumped to*, this ensures that:
 - The procedure declaration in your program can be called from any code segment in the program.
 - All functions return to the right address properly without corrupting the stack.

However, if you are 100% sure that a procedure is going to be called/jumped from the current segment only, then by all means go ahead and use
This can save you a few bytes of code, but that's it.

Up to this point, all the other the simpler EXE examples in this repository have used the ``.small`` memory model, but this one uses the ``.large`` memory model. This way, if you omit the ``near`` or ``far`` operands in procedure declarations, the assembler will treat all procedures are ``far`` by default.



    -When using multiple conde segments, Its recommned to use the .large memory model and use far declarations on all procuderes.
    -This ensures that the assmebler always generates far returns for all functions and the generated calls alwasy take this into account by generating the appropiate far calls or short calls with an addtitional push cs
    -Use the near operand when you are absolutely sure that the procedures is never going to be called or jumped from another segment. Rememeber that trying to call a procedure with the near operand from another segment results in an error.
    -Also recommneded to use .large memory model so that all calls in the ASM file are r
    -Put code examples of how this is handled with far calls
    -JWasm esta generando far calls y fat returns en todos los procedures. This happens dues to the large memory model defaults all calls to


