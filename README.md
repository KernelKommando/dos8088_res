# JWasm Templates for MS-DOS/8088 Projects
A few sample applications for my own personal usage, with explations on what everything does.
You can use these to get you started with 8088 assembly :] 

## Getting started with JWasm
All of the samples contain both a batch script (for Windows/DOS) and a bash script (for linux) to make the assembly easy and fast.

### On Windows
Download the latest executable from [here](https://github.com/Baron-von-Riedesel/JWasm/releases/tag/v2.20). Select the one that says ``win32`` at the end.

Place it anywhere in your system drive, for example `` C:\Program Files\JWasm`` and add it to your path.
How to add it to the path:

### On DOS


### On Linux 
JWasm is not available in binary form, and you must compile it from source, fortunately this is simple to do, in a Terminal you can do:

 1 - Clone the repo

```
git clone https://github.com/Baron-von-Riedesel/JWasm.git
```

 2 - Build the executable

```
cd JWasm
make -f GccUnix.mak 
```

 3 - (Optional but recommended) Add the path to the jwasm executable at the end of the ``.bash_rc`` file in you home directory.

Once the compilation is done, the resulting executable is stored in ``./build/GccUnixR/``


## Debugging the Samples
On Windows you can just download the official binaries from the [Releases page](https://github.com/joncampbell123/dosbox-x/releases/tag/dosbox-x-v2026.10.01). Get either the Setup EXE installer or any of the zipped archives with "vsbuild" in their name. There are also versions for Windows XP and Windows 9x (the ones with ``lowend9x`` in the name). 

If you are on Linux... my condolences. While DOSBox-X is available in some the official repositories from Ubuntu and such, these dont actually come with the necesary debug features that we need. This means... compiling from source (yet again):

For DOS I like to use [SoftICE](https://en.wikipedia.org/wiki/SoftICE) (Commercial Software / "Abandoneware").

## Other Tools Worth Checking Out

### Hex Editors
These are really useful for checking the output of an EXE file or to examine the contents of other types of files. In Windows I use [HxD]() while on Linux I like to use ``hexcurse`` (available in the repos of most popular distros).


