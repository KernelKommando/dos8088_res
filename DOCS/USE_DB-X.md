# How to use the DOSBox-X Debugger?

(Introduction, to be written)

## IMPORTANT - Preparing DOSBox-x for Debugging
By default DOSBox-X is using the "auto" CPU configuration, which causes issues with debugging. To prevent this, open DOSBox-X and go to Main -> Configuration Tool -> CPU -> core (hit the "..." button), in this window select "Normal" option, then hit OK. Close the previous window by clicking on OK, then hit "Save" and "Save and Restart".

Now the debugger should be ready to use!

## Start/Stop the Debugger
To start the debugger, you can go to the menu bar, and click "Debug" -> "Start DOSBox-x Debugger" or press Alt-Pause on your keyboard, this will pause the main emulator window while a second terminal/CMD window appears with the debugger:

![Main debugger Window]()

You can return to normal emulation by typing "run" and pressing Enter, or by pressing the F5 key in the debugger window, this stops the debugger and resumes the emulator. Once in normal operation, the debug window will remain open for as long as the emulator is running, though you cannot interact with the debug window unless you start the debugger again.

In the Debug menu there's also something called "Debugger Option: Run Watch". If this is enabled when you try to start Debugger Mode, the debug window will update in real time while the emulator runs, though you wont be able to interact with it until you restart the debugger.

## Navigating the Debugger Window
The debugger window is separated into 4 areas; Register Overview, Data view, Code Overview and Output. When the debugger is active, you can switch between all 4 by pressing the "TAB" key, with the currently active area highlighted in green. In the Data view, Code Overview and Output areas you can scroll the selected one up or down using the arrow keys or using the "PageUp/PageDown"" keys.

**IMPORTANT NOTE FOR THOSE ON LINUX:** The DOSBox-x Debugger will use whatever Terminal you have as the default, and some terminal apps might make use of keys that are required by the DOSBox Debugger, in case of any conflicts, configure your Terminal to use different keys or use a alternate terminal app. In some cases, your terminal app might appear smaller than what what the DOSBox-X Debugger needs, in that case just increase the size of the terminal window to see the full contents.

## Debugger Commands
At the very bottom of the debugger window theres a small command line we can use to perform different tasks, here we can type at any time regardless of which area is highlighted. You can see a full list of supported commands by typing "help" and pressing Enter.

I know, the amount of commands looks overwhelming, but dont worry, as we'll see later, you only need a handful most of the time.

## Debugging a Simple DOS Program
In this section we're goin to get the hang of how to work with the debugger, for this let's try a simple exercise:

 1. Find the entry point for a DOS program loaded in memory
 2. Set a breakpoint
 3. Step through it's code

We'll be using MAIN.COM from [here](https://github.com/KernelKommando/jwasm_samples/tree/main/SAMPLES/COM).

For this we need to get into a small tangent (I promise this is relevant). So, classic MS-DOS has a built in DEBUG command, and of course DOSBox-X also has it's own equivalent. With this tool we can find where our target program is being loaded in memory.

On the emulator window, first we load the program (which is this case will be called ``MAIN.COM``) with the DEBUG command, this way:

```
C:\DEBUG MAIN.COM
```

Then we press "u" and then Enter, something like this will show up:

[DOS DEBUG "U" Command](res/dos-dbg-ucommand.png)

The first line displayed (highlighted in red) has the pointer in memory to where the program is located (in this case ``0DF4:0100``). Now with this information in hand, lets start the debugger.

On the debug window, we can **set a breakpoint** with the "BP" command followed by the pointer.  We want to set a breakpoint where the program starts, so we execute the following command:

```
BP 0DF4:0100
```

We'll get the following message in the Output area:

![Output Area - breakpoint](res/debug-window-bp.png)

We can then press F5 key to resume emulation. On the emulator window, we can press "g" and Enter, to start MAIN.COM.

As soon as this happens, the emulator will start the debugger, and now the Code Overview will automatically show us the entrypoint to the program, and from here we can **step through the code**.

![Output Area - MAIN.COM code](res/debug-window-code.png)



You might notice that once we passed over the print string function, the screen remains unchanged. In order to see the changes on the emulator window, we must execute the "VRD" debug command (See [VGA Debugger Commands](#vga-debugger-commands) for more information).


## More On Stepping Through Code


Register changes get reflected in the Register Overview area; whenever a register value changes, it gets highlighted in Yellow.


## More on Breakpoints
As we saw earlier, we use the "BP" debugger command followed by a pointer to set a break point.

```
BP XXXX:XXXX
```

Breakpoints will appear highlighted in red in the Code Overview area. To remove the last breakpoint, use the "BPDEL" debug command.

You can list all active breakpoints with the "BPLIST" debug command. It will result in something like this:

![Output Area - BPLIST](res/debug-window-bplist.png)

Each breakpoint has an index number assigned to it. For removing breakpoint, use the "BPDEL" command followed by the index assigned to the breakpoint to delete.

```
BPDEL X
```

To delete all active breakpoints, use ``BPDEL *``.

Alternatively, the F9 key can also be used for setting/removing breakpoints on the instructions highlighted within the Code Overview area.

## Video Debug Overlay
This is a feature that allows you to see the current Palette alongsinde other detail in the main emulator window. To enable it, go to the emulator window menubar and then to "Debug" -> "Video Debug Overlay".

## VGA Debugger Commands
For some reason, the official DOSBox-X documentation makes no mention of most of these VGA commands, I had to dig through the source code just to find them. Kind of wierd that this is so hidden away, because this commands makes reading VGA/EGA register values much less of chore. Anyway, here they are:

**VRD**
    Update Screen, might require to be executed at least 2 or 3 times to take effect.

    Let's say you are stepping over a function/interrupt that does something related to displaying text (for example ``int 21h, function 09h``), and as soon as it executes, the emulator window remains unchanged (so no new text appeared on screen). What happened here is that while the contents in VRAM did in fact change, the emulated screen only refreshes 70 or 60 times a second (depending on the video mode). The VRD command forces this refresh to happen.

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

