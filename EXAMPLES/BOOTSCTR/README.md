# Boot Sector Example
This is a simple boot sector code exampĺe that displays a small message on screen and halts the system.

## How to assemble this example with JWasm?
Assuming that [JWasm is already set up](https://github.com/KernelKommando/dos8088_res/blob/main/DOCS/SETJWASM.md) in your system's PATH variable, run:

```
jwasm -Zm -bin BOOT.ASM
```

The result is a file called MAIN.BIN. You can test this binary by loading it as a floppy disk image in DOSBox-X: On the menubar, go to "Drive" -> "A" -> "Boot from disk image", then select the MAIN.BIN file.

## What About Making a Booteable CD Image?
You can try generating a CD ISO Image with ```mkisofs``` and bundling the BIN into it.

 0. Make sure you have ``mkisofs`` installed in your system, this is a command line tool available in the repositories of most Linux distros. There are some versions for Windows as well.

 1. Place BOOT.BIN into the root folder from wich the ISO Image will be generated, for the following example we'll the BIN file into a folder called ``cd_files`` (we can also put most files of the CD ISO Image in this folder).

 2. Then run:

```
mkisofs -no-emul-boot -b BOOT.BIN -V LABEL -output ./boot_cd.iso ./cd_files
```

 3. Now you can set up a VirtualBox VM with no hard disk image, mount the CD image and reboot the VM.

## Notes on Boot Sector Binaries

 - The boot sector binary always get loaded in RAM at address 0000:7C00 by the BIOS.
 - The maximum size of the whole binary must be 512 bytes.
 - The boot sector binary must end with 55AAh on the last 2 bytes of the 512 bytes available at our disposal.
 - Notice that here we have no MS-DOS functions in the code... because there's no MS-DOS loaded in memory! Instead we only have the BIOS functions to work with.

