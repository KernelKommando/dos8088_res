# Boot Sector Example
This is a simple boot sector code exampĺe that displays a small message on screen and halts the system.

## How to assemble this example with JWasm?
Assuming that [JWasm is already set up](https://github.com/KernelKommando/dos8088_res/blob/main/DOCS/SETJWASM.md) in your system's PATH variable, run:

```
jwasm -Zm -bin BOOT.ASM
```

## How to Test It?
You can try generating a CD ISO Image with ```mkisofs``` and bundling the BIN into it.

 0. Make sure you have ``mkisofs`` installed in your system, this is a command line tool available in the repositories of most Linux distros. There are some versions for Windows as well.

 1. Place BOOT.BIN into the root folder from wich the ISO Image will be generated, for the following example we'll the BIN file into a folder called ``cd_files`` (we can also put most files of the CD ISO Image in this folder).

 2. Then run:

```
mkisofs -no-emul-boot -b BOOT.BIN -V LABEL -output ./boot_cd.iso ./cd_files
```

 3. Set up a VirtualBox VM with no hard disk image, mount the CD image and reboot the VM.
