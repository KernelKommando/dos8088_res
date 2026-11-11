# How to use the DOSBox-X Debugger?

(to be written)


## Start/Stop the Debugger Mode
To start the debugger, you can go to the menu bar, and click "Debug" -> "Start DOSBox-x Debugger" or press Alt-Pause on your keyboard, this will pause the main emulator window while a second terminal/CMD window appears with the debugger:

![Main debugger Window]()

You can return to the normal emulation by typing "run" and pressing Enter, or by pressing the F5 key in the debugger window, this stops the debugger and resumes the emulator. Once in normal operation, the debug window will remain open for as long as the emulator is running, though you cannot interact with the debug window unless you start the debugger again.

In the Debug menu there's also something called "Debugger Option: Run Watch". If this is enabled when you try to enter Debugger Mode, now the debug window will update in real time while the emulator runs, though you wont be able to interact with it until you restart the debugger.

**IMPORTANT NOTE FOR THOSE ON LINUX:** The DOSBox-x Debugger will use whatever Terminal you have as the default, and some terminal apps might make use of keys that are required by the DOSBox Debugger, in case of any conflicts, configure your Terminal to use different keys or use a alternate terminal app. In some cases, your terminal app might appear smaller than what what the DOSBox-X Debugger uses, in that case just increase the size of the terminal window to see the full contents.

## Interacting with the Debugger Window


## Video Debug Overlay
This is a feature that allows you to see the current Palette alongsinde other detail in the main emulator window. To enable

## VGA Debugging Commands
For some reason, the official DOSBox-X documentation makes no mention of most of these VGA commands, I had to dig through the source code just to find them. Kind of a shame, because this makes reading VGA/EGA register values much less of chore. Anyway, here they are:

**VRD**
    Update Screen, might require to be executed at least 2 or 3 times to take effect.

**VGA CRTC**
    Shows the CRT Controller registers

**VGA GC**
    Shows the Graphics Controller registers

**VGA DAC**
    Shows the DAC registers

**VGA SEQ**
    Shows the VGA Sequencer registers

**VGA AC**
    Shows the Attribute Controller registers and shows what colors from the DAC Palette are being used currently

**VGA MODE**
    Shows the current state of the VGA video mode

**VGA DACPAL**
    Shows the contents of the 256 color VGA DAC Palette (1 byte per RGB channel, with a minimum value of 0 to a max value of 3Fh)

