# How to Setup DOSBox-X Debugger in my System?
**NOTE**: If you really need a proper debbuger for DOS, I suggest you to instead use [SoftICE](https://en.wikipedia.org/wiki/SoftICE) (Commercial Software/"Abandoneware") if you can.

On modern operating system the best one in my opinion is DOSBox-X, it has all the things you expect from any proper debugger (like memory/code viewer, breakpoints, step into/trace,...) while also providing a separate view for the debugger window, save states and few nice tools for VGA debugging. 

## Installing DOSBox-X

### Windows
You can just download the official binaries from the [Releases page](https://github.com/joncampbell123/dosbox-x/releases/tag/dosbox-x-v2026.10.01). Get either the Setup EXE installer or any of the zipped archives with ``vsbuild`` in their name. There are also versions for Windows XP and Windows 9x (the ones with ``lowend9x`` in the name).

**For Windows 7/8/10/11:** Use "dosbox-x-windows-2026.10.01-setup.exe"
**For Windows XP:** Use "dosbox-x-winXP-2026.10.01-setup.exe"

When selecting the default build to install, always select **"Visual Studio Build"** and be sure to enable **"Default to SDL2 build (instead of SDL1)"**. Later in the installer, tick the **"Add "Run/Open with DOSBox-X" context menu for Windows Explorer"** option, and proceed with the installation.

Now to run any DOS program, just right click on any Windows Explorer window, select "Run/Open with DOSBox-X" and type the name of the DOS program to run it!

 
### Linux
So you are on Linux... my condolences. While DOSBox-X is available in most the official repositories from Ubuntu and such, these dont actually come with the necesary debug features that we need. This means... compiling from source (yet again):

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
chmod +x build-debug
./build-debug
```

 4. Install in your home folder, while ``sudo make install`` could work, I much rather place it in your local bin directory to avoid a myriad of issues:
```
cd src
mkdir ~/.local/bin/
cp dosbox-x ~/.local/bin/
```
Log out and log in to make sure dosbox-x is available in all terminal instances.
Now when you type ``dosbox-x`` in a new terminal window you can launch the program!
If it asks for "Setting up the working directory" and you don't know what that does, just hit Yes. 

## Preparing DOSBox-x for Debugging
By default DOSBox-X is using the "auto" CPU configuration, which causes issies with debugging. To prevent this, open DOSBox-X and go to Main -> Configuration Tool -> CPU -> core (hit the "..." button), in this window select "Normal" option,  then hit OK. Close the previous window by clicking on OK, then hit "Save" and "Save and Restart". 

Now the debugger should be ready to use!

## Linux Helper Script
Now by default DOSBox-X cannot access the filesystem unless you use the "Drive" options in the menu bar or use the "mount" command, after awhile both get pretty anoyying to use. 

The ``dos`` tool located at ``TOOLS/linux/`` is a bash script that you can call from any terminal session to automatically mount the current directory and launch dosbox-x immediately. Just place it in ``~./local/bin/``, make it executable with ``chmod +x dos`` and you are good to go! All you've gotta do now is open a new terminal session and type ``dos``!!!


