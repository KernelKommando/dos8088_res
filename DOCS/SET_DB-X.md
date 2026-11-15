# How to Setup DOSBox-X Debugger in my System?
**NOTE**: If you really need a proper debbuger for DOS, I suggest you to instead use [SoftICE](https://en.wikipedia.org/wiki/SoftICE) (Commercial Software/"Abandoneware") if you can.

On modern operating systems the best one in my opinion is DOSBox-X; on top of it being an excellent DOS emulator, it has all the things you expect from any proper debugger (like register/memory/code viewer, breakpoints, step into/trace,...) while also providing a separate view for the debugger window, save states and few nice tools for VGA debugging.

![DOSBox-X with Debugger](res/dosbox-x.png)

## Installing DOSBox-X on Windows
You can just download the official binaries from the [Releases page](https://github.com/joncampbell123/dosbox-x/releases/tag/dosbox-x-v2026.10.01). Get either the Setup EXE installer or any of the zipped archives with ``vsbuild`` in their name. There are also versions for Windows XP and older Windows versions.

**For Windows 7/8/10/11:** Use ``dosbox-x-windows-2026.10.01-setup.exe``

**For Windows XP:** Use ``dosbox-x-winXP-2026.10.01-setup.exe`` (Installer is mostly functional with a few issues, see [next section](#additional-steps-for-windows-xp) to fix it).

**For Windows 2000 / 98 / Me:** Use ``dosbox-x-mingw32_lowend9x-2026.10.01-portable.zip`` (There's no installer, see [additional installation steps below](#additional-steps-for-windows-2000--98--me))

When selecting the default build to install, always select **"Visual Studio Build"** and be sure to enable **"Default to SDL2 build (instead of SDL1)"**. Later in the installer, tick the **"Add "Run/Open with DOSBox-X" context menu for Windows Explorer"** option, and proceed with the installation.

### Additional steps for Windows XP
After installing on Windows XP, when you right click in a folder icon you should an "Open with DOSBox-X" option, but it doesn't work. To fix this, merge the ![winxp-dosbox-x.reg](../TOOLS/winxp/winxp-dosbox-x.reg) file, just download it and open it in your Windows XP system.

### Additional steps for Windows 2000 / 98 / Me
After downloading ``dosbox-x-mingw32_lowend9x-2026.10.01-portable.zip``, extract the ``mingw-build`` directory and rename it to ``DOSBox-X`` (Note that there's no easy way to download and extract files in these versions of Windows out of the box, so you must perform these steps from a modern OS). 

Place ``DOSBox-X`` on the C drive of the Windows operating system, and then merge ![oldwin-dosbox-x.reg](../TOOLS/oldwin/oldwin-dosbox-x.reg).

### Once it's fully setup...

You can launch DOSBox-X from Windows Explorer by right-clicking any folder, and then selecting "Open with DOSBox-X". This will launch DOSBox-x with the selected folder mounted as the virtual C: drive:

![Open with DOSBox-X](res/open-w-dosbox-x.png)

Just type the name of the program, press Enter and that's it!

## Installing DOSBox-X on Linux 
So you are on Linux... my condolences. While DOSBox-X is available in most the official repositories from Ubuntu and such, these dont actually come with the necesary debug features that we need. This means... compiling from source (yet again):

 0. DON'T INSTALL THE ONE FROM YOU DISTRO'S REPOSITORY. Remove it if already installed.

 1. Clone the repo
```
git clone https://github.com/joncampbell123/dosbox-x.git
```

 2. Install all the missing dependencies. On Ubuntu 24.04 / Linux Mint 22.3 you can try this (in other distros you'll have to this figure out yourself)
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
Log out and log in to make sure dosbox-x is available in all terminal instances. Now when you type ``dosbox-x`` in a new terminal window you can launch the program! If it asks for "Setting up the working directory" and you don't know what that does, just hit Yes. 

### Linux Helper Script
Unlike Windows, DOSBox-X on Linux cannot easily provide an special context menu shortcut to whatever file manager you happen to be using. Sure, you can use the "Drive" options in the menu bar or use the classic "mount" command, but believe me, this gets old rather quickly.

Here's a funky little workaround I came up with: a simple [``dos`` bash script](../TOOLS/linux/dos) you can call from any terminal session to automatically launch DOSBox-X  with the the current directory mounted as the C drive. Just download it, place it in ``~./local/bin/``, make it executable with ``chmod +x dos`` and you are good to go! All you've gotta do now is open a new terminal session and type ``dos``!!!

**NOTE:** As of November 11, 2026, some versions of DOSBox-X have issues mounting directories with special characters (like for example "~/Público/"), so be sure to run ``dos`` within a directory with no special characters on its path.

## Potential Issues and Workarounds
Here's a list of potential issues that might arise when using DOSBox-X on any OS.

### Crakling audio
This could be the result of 2 things: either your computer is too slow to run DOSBox-X at full speed or your audio buffer is too small. In any case, you can go to Main -> Configuration Tool -> Mixer, then in the "blocksize" field replace the default value (1024) with a larger one (2048, for example):

![DOSBox-X Mixer Setup](res/dosbox-x-mixer-setup.png)

Click on "OK", then hit "Save..." and "Save and Restart". Note that doing this might increase audio latency with most games.



