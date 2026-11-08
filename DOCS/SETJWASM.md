# How to Setup JWasm in my System?
All of the samples contain both a batch script (for Windows/DOS) and a bash script (for linux) to make the assembly easy and fast. However for this to work, you must ensure that (1) JWasm is installed in your system and (2) that its location is available in your PATH variable.

## On DOS
Download the latest executable from [here](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.20). Select the one that says ``dos`` at the end.
Extract it to whatever folder you want, then to add it to PATH permanently, add to your AUTOEXEC.BAT / FDAUTO.BAT:
For example if you extracted everything into ``C:\JWASM``
```
PATH %PATH%;C:\JWASM
```

Note that Jwasm for DOS comes in 2 flavors, "JWASMD" for 386 and newer systems, and JWASMR for 8088 systems.

## On Windows
Download the latest executable from [here](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.20). Select the one that says ``win32`` at the end.

Place it anywhere in your system drive, for example `` C:\Program Files\JWasm`` and add it to your path.
How to add it to the path:

## On Linux 
JWasm is not available in binary form, and you must compile it from source, fortunately this is simple to do, in a Terminal you can do:

 1. Clone the repo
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
Log out and log in to make sure JWasm is available in all terminal instances.


