# MS-DOS EXE Executale Example
This is a simple "Hello World" style exampĺe that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](https://github.com/KernelKommando/dos8088_res/blob/main/DOCS/SETJWASM.md) in your system's PATH variable, run:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a COM executable should appear in the same folder

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on EXE Files

 - MS-DOS can set different values to segment registers before the program starts. Registers CS, DS/ES, and SS can all have different values at startup.
 - MS-DOS EXE files can start executing code at any offset of the Code Segment, this value depends on where the entrypoint is set, which is defined by the ``end`` directive at the end of the ASM file. For example, ``end main`` will result on the ``main`` procedure becoming the program entrypoint. If ``end`` has no procedure specified, then the entrypoint becomes ``CS:0000`` (so, the very beggining of the code segment).
 - On startup, the program has both DS and ES registers pointing to the segment that stores the PSP (Program Segment Prefix). Be sure to save this value before overwriting it, otherwise you won't be able to make use of MS-DOS functions ([int 21h](https://www.stanislavs.org/helppc/int_21.html)) that require it.
 - On startup the program has no access to it's own data segment. To solve this, use a MOV instruction with the ``@DATA`` directive as seen in the ASM file. This doesn't represent any supported x86 features, instead this tells the assembler to generates an EXE file that, once loaded in RAM, patches the immediate value of said MOV instruction before the application even starts. This way, when the MOV instruction actually executes, the correct segment pointer gets loaded into the specified register. The EXE file itself has a data structure (often refered to as [relocation table](https://en.wikipedia.org/wiki/Relocation_%28computing%29#DOS_and_16-bit_Windows)) that handles this very specific behavior.
 - The initial value of the stack pointer register (SP) is always set to the value specified by the ``.stack`` directive on the ASM file. For example, ``.stack 100h`` results on 256 bytes for the stack. If this directive is not specified, the SP register becomes 0 at startup.

