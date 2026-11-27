# How to Setup JWasm Assembler in my System?
All of the samples contain both a batch script (for Windows/DOS) and a bash script (for linux) to make the assembly easy and fast. However for this to work, you must ensure that (1) JWasm is installed in your system and (2) that its location is available in your PATH variable.

## Setting Up JWasm on Windows 98/Me (Work on DOS too)
Download the latest executable from [here](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.21). Download the one that says ``dos`` at the end.
Extract it to whatever folder you want, then to add it to the PATH variable. For example, if you extracted everything into ``C:\JWASM``, add to your AUTOEXEC.BAT / FDAUTO.BAT:

```
PATH %PATH%;C:\JWASM
```

Note that Jwasm for DOS comes in 2 flavors, "JWASMD.EXE" for 386 and newer systems, and "JWASMR.EXE" for 8088 systems. Choose whichever executable works best in your system and make a copy in the same directory called "JWASM.EXE".

## Setting Up JWasm on Modern Windows (2000,XP,Vista,7,8,10,11)
Download the latest executable from [here](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.21). Download the one that says ``win32`` at the end.

Place it anywhere in your system drive, for example ``C:\Program Files\JWasm`` and add this location to your path.

**Open Environment Varibles Settings On Windows 7/8/10/11:**
Go to the Start menu and search for "Edit Environment Variables", hit the first option that comes up, then click on "Environment Vairables"

**Open Environment Varibles Settings On Windows 2000/XP:**
Right click on My Computer, then go to Properties -> Advanced -> Environment Vairables.

The point is, you have to get here:

![Windows Environment Variables](res/windows_env.png)

In "System variables", double click on "Path". On the "Variable Value" field, add ``;`` and paste next to it the location to JWasm at the end, without deleting the previous contents.

For example, if it previously looked like this:
```
%SystemRoot%\system32;%SystemRoot%;%SystemRoot%\System32\Wbem
```

Now it should look like this:
```
%SystemRoot%\system32;%SystemRoot%;%SystemRoot%\System32\Wbem;C:\Program Files\JWasm
```
Once you apply the changes you should be able to run JWasm from any CMD/Powershell window.

## Setting Up JWasm on Linux
JWasm is not available in binary form, and you must compile it from source, fortunately this is simple to do, in a terminal you can do:

 1. Clone the repo (this will place a new JWasm directory in the current directory on your terminal instance.)
```
git clone https://github.com/Baron-von-Riedesel/JWasm.git
```

 2. Build the executable
```
cd JWasm
make -f GccUnix.mak 
```

 3. Install in your home folder:
```
cd build/GccUnixR
mkdir ~/.local/bin/
cp jwasm ~/.local/bin/
```
Log out and log in to make sure JWasm is available in all terminal instances, open another terminal instance and type ``jwasm`` to see if it works. You can then now delete the JWasm directory if you wish.

## Assembling an Example Program
Once JWasm is fully set up, we can try to assemble one of the included examples, for example the one located [here](https://github.com/KernelKommando/dos8088_res/tree/main/EXAMPLES/COM).

 - Download the ASM file, and the build script (``BUILD.BAT`` for Windows/DOS or ``build.sh`` for linux[^1]). Make sure both files are in the same folder
 - Run the script, and a COM executable should appear in the same folder


[^1]: Make build.sh executable with ``chmod +x build.sh`` command on a terminal instance, otherwise it won't work.



