# JWasm Templates for MS-DOS/8088 Projects
A few sample applications for my own personal usage, with explations on what everything does.
You can use these to get you started with 8088 assembly :] 

## Setting up JWasm
All of the samples contain both a batch script (for Windows/DOS) and a bash script (for linux) to make the assembly easy and fast. However for this to work, you must ensure that (1) JWasm is installed in your system and (2) that its location is available in your PATH variable.

### On DOS
Download the latest executable from [here](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.20). Select the one that says ``dos`` at the end.
Extract it to whatever folder you want, then to add it to PATH permanently, add to your AUTOEXEC.BAT / FDAUTO.BAT:
For example if you extracted everything into ``C:\JWASM``
```
PATH %PATH%;C:\JWASM
```

Note that Jwasm for DOS comes in 2 flavors, "JWASMD" for 386 and newer systems, and JWASMR for 8088 systems.

### On Windows
Download the latest executable from [here](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.20). Select the one that says ``win32`` at the end.

Place it anywhere in your system drive, for example `` C:\Program Files\JWasm`` and add it to your path.
How to add it to the path:

### On Linux 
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

## Other Tools Worth Checking Out

### Debuggers
For DOS I suggest you to use [SoftICE](https://en.wikipedia.org/wiki/SoftICE)(Commercial Software / "Abandoneware") if  you can.

On modern operating system the best one in my opinion is DOSBox-x, it has all the things you expect from any proper debduger (like memory/code viewer, breakpoints )

[Guide on how to debug with DOSBox-X]()

On Windows you can just download the official binaries from the [Releases page](https://github.com/joncampbell123/dosbox-x/releases/tag/dosbox-x-v2026.10.01). Get either the Setup EXE installer or any of the zipped archives with ``vsbuild`` in their name. There are also versions for Windows XP and Windows 9x (the ones with ``lowend9x`` in the name). 

If you are on Linux... my condolences. While DOSBox-X is available in most the official repositories from Ubuntu and such, these dont actually come with the necesary debug features that we need. This means... compiling from source (yet again):

 0. DONT INSTALL THE ONE FROM YOU DISTRO'S REPOSITORY. Remove it if already installed.

 1. Clone the repo
```
git clone https://github.com/joncampbell123/dosbox-x.git
```

 2. Install all the missing dependencies (Tested on Linux Mint 22.3, in other distros you'll have to this figure out yourself)
```
sudo apt install automake gcc g++ make libncurses-dev nasm libsdl-net1.2-dev libsdl2-net-dev libpcap-dev libslirp-dev fluidsynth libfluidsynth-dev libavdevice60 libavformat-dev libavcodec-dev libavcodec-extra libavcodec-extra60 libswscale-dev libfreetype-dev libxkbfile-dev libxrandr-dev
```

 3. Build the emulator:
```
cd dosbox-x
chmod +x build-debug.sh
./build-debug.sh
```

 4. Install in your home folder, while ``sudo make install`` could work, I much rather place it in your local bin directory to avoid a myriad of issues:
```
cd src
mkdir ~/.local/bin/
cp dosbox-x ~/.local/bin/
```
Log out and log in to make sure dosbox-x is available in all terminal instances.

### Hex Editors
These are really useful for checking the output of an EXE file or to examine the contents of other types of files. In Windows I use [HxD](https://mh-nexus.de/en/hxd/) while on Linux I like to use ``hexcurse`` (available in the repos of most popular distros).


