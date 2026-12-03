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
    ret             ; Optional if it's a function
procedureName endp
```

This does many things:
 - All RET (return) instructions inside the procedure automatically become RETF (far return).
 - Now the assembler knows that this code might be located in a separate segment. If we jump to this procedure from another segment, a far jump is generated, with both segment and offset encoded into it. A very similar thing happens when you call this procedure, the generated call in the machine code must also specify both segment and offset. Once executed, the far call saves the current segment and offset on the stack. All calls and jumps to these procedures are made of two 16-bits values.
 - Since every call must contain both a segment and an offset, the far return uses both values stored on the stack to jump back to the caller, then discards these two, instead of discarding just one value.
 - If you call this procedure from the same segment however, the assembler generates a "push cs" followed by a near call, that way the far return still works for the current segment.

So, when working with multiple segments with code in them, *try always to use the ``far`` operand on every procedure that has to be called or jumped to*, this ensures that:
 - The procedure declaration in your program can be called from any segment in your program.
 - All procedure function return to the right address properly.
 - Prevent corrupting the stack and leaving it misaligned.

However, if you are 100% sure that a procedure is going to be called/jumped from the current segment only, then use the ``near`` operand instead:

```
procedureName proc near
    ; The actual procedure code goes here
    ret             ; Optional if it's a function
procedureName endp
```

This ensures that the RET (return) remains a near return and that all calls to it are always a single 16-bit value (containing only the offset). *This can give you slightly faster code and save you a few bytes* (since the assembler no longer has to generate 32-bit calls/jumps or a dummy ``push cs`` each call). Once declared as ``near``, calling the procedure from another segment results in a **"Cannot have implicit far jump or call to near label"** error, effectively acting as a very crude form of encapsulation[^2].

[^2]: This is not extrictly enforced; a jmp/call can still specify the segment name alongside the procedure name. For example, if this procedure was declared in a segment called CODE_SEGMENT, you can still try to jump to it from another segment using ``jmp CODE_SEGMENT:procedureName``, which can be used for jumping into code that doesn't need to be returned from. On the other hand, I don't recommend doing ``call CODE_SEGMENT:procedureName`` to call a near procedure function from another segment, as the stack will corrupt once it reaches the near return instruction and the code will return to the wrong address. If unsure, stick to just using ``far`` operands on procedure declarations and plain calls/jumps with just the procedure name and no segment in them. The whole point of the ``near`` or ``far`` operands in procedures is to let the assembler do the dirty work for us and hopefully prevent mistakes like these.

Up to this point, all the other the simpler EXE examples in this repository have used the ``.small`` memory model, but this one uses the ``.large`` memory model. This way, if you omit the ``near`` or ``far`` operands in procedure declarations, the assembler will treat all procedures without an operand as ``far`` by default.



    -When using multiple conde segments, Its recommned to use the .large memory model and use far declarations on all procuderes.
    -This ensures that the assmebler always generates far returns for all functions and the generated calls alwasy take this into account by generating the appropiate far calls or short calls with an addtitional push cs
    -Use the near operand when you are absolutely sure that the procedures is never going to be called or jumped from another segment. Rememeber that trying to call a procedure with the near operand from another segment results in an error.
    -Also recommneded to use .large memory model so that all calls in the ASM file are r
    -Put code examples of how this is handled with far calls
    -JWasm esta generando far calls y fat returns en todos los procedures. This happens dues to the large memory model defaults all calls to


