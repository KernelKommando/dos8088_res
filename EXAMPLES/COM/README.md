# MS-DOS COM Executale Example
This is a simple "Hello World" style example that displays a small message and exits to DOS.

## How to Assemble this Example with JWasm?
Assuming that [JWasm is already set up](https://github.com/KernelKommando/dos8088_res/blob/main/DOCS/SETJWASM.md) in your system's PATH variable, run:

 1. Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 2. Run the script, and a COM executable should appear in the same folder

[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.

## Notes on COM Executable Files

 - COM files always sets up all segments to the same value, so CS, DS, ES and SS all share the same values at startup.
 - The initial value of the stack is always set to FFFEh (65534).
 - COM files always start executing code at 100h (256 bytes). This is to make space for the PSP (Program Segment Prefix) data strecture used by many MS-DOS functions ([int 21h](https://www.stanislavs.org/helppc/int_21.html)). This is also the reason why the ``ORG 100h`` directive is needed.
 - COM files can end execution and return control to the C:\ prompt by calling [``int 21h, function 4Ch``](https://www.stanislavs.org/helppc/int_21-4c.html). The same can also be archieved with [``int 21h, function 00h``](https://www.stanislavs.org/helppc/int_21-0.html), but this is only recommeded for DOS 1.x compatibility and should be avoided otherwise.


