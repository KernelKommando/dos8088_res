# How to use the DOSBox-X Debugger?
I know that working with DOS applications in 8086 assembly might seem very scary at first (I actively avoided it for years!), but once you learn how to use the DOSBox-X Debugger and integrate it in your workflow, things will get much easier and programming becomes a lot more fun, I promise :)

Note that while the DOSBox-x Debugger is a *full system debugger* that can even be used for Protected Mode software, this guide in particular focuses on *Real Mode DOS applications only.* Once you dominate Real Mode debugging you can then start playing with Protected Mode debugging. Protected Mode is a headscratcher anyway, so is always better to start with the basics.

## IMPORTANT - Preparing DOSBox-x for Debugging
By default DOSBox-X is using the "auto" CPU configuration, which causes issues with debugging. To prevent this, open DOSBox-X and go to Main -> Configuration Tool -> CPU -> core (hit the "..." button).

![DOSBox-X CPU Setup](res/dosbox-x-cpu-setup.png)

In this window select "Normal" option, then hit OK. Close the previous window by clicking on OK, then hit "Save" and "Save and Restart". Now the debugger should be ready to use!

## IMPORTANT - A Few Notes on Function Keys
The DOSBox-X Debugger uses functions keys a LOT (So F1, F2, F3... all the way up to F12), in some laptops/keyboards the function key behavior can only be accessed by pressing the **Fn key + the function key** so that it doesnt trigger the multimedia key (like mute, volume up, volume down and so on).

If this gets anoying, consider changing you system configuration so that that Function Keys get priority over multimedia shortcuts (or better yet: *get a full size keyboard*).

## Start/Stop the Debugger
To start the debugger, you can go to the menu bar, and click "Debug" -> "Start DOSBox-x Debugger" or press Alt-Pause on your keyboard, this will pause the main emulator window while a second terminal/CMD window appears with the debugger:

![Main debugger Window](res/dosbox-x-dbg-window.png)

You can return to normal emulation by typing **RUN** and pressing Enter, or by pressing the F5 key in the debugger window, this stops the debugger and resumes the emulator. Once in normal operation, the debug window will remain open for as long as the emulator is running, though you cannot interact with the debug window unless you start the debugger again.

In the Debug menu there's also something called "Debugger Option: Run Watch". If this is enabled when you try to start Debugger Mode, the debug window will update in real time while the emulator runs, though you wont be able to interact with it until you restart the debugger.

![Debugger - Run Watch Mode](res/dosbox-x-run-watch.png)

## Navigating the Debugger Window
The debugger window is separated into 4 areas; Register Overview, Data View, Code Overview and Output. When the debugger is active, you can switch between all 4 by pressing the "TAB" key, with the currently active area highlighted in green. In the Data View, Code Overview and Output areas you can scroll the selected one up or down using the arrow keys or using the "PageUp/PageDown" keys.

**IMPORTANT NOTE FOR THOSE ON LINUX:** The DOSBox-x Debugger will use whatever Terminal you have as the default, and some terminal apps might make use of keys that are required by the DOSBox Debugger, in case of any conflicts, configure your Terminal to use different keys or use an alternate terminal app. In some cases, your terminal app might appear smaller than what what the DOSBox-X Debugger needs, in that case just increase the size of the terminal window to see the full contents.

## Debugger Commands
At the very bottom of the debugger window theres a small command line we can use to perform different tasks, here we can type at any time regardless of which area is highlighted. You can see a full list of supported commands by typing **HELP** and pressing Enter.

![Debugger - Help Command](res/debug-window-help.png)

When a debugger command is issued, its result gets printed in the Output area. If the output of the command is much larger than the debug window's Output area, then you'll be prompted either press Enter to keep listing a chunk of the command output or to press "Q" to display everything all at once.

![Debugger - Help Command](res/debug-window-helplist.png)

I know, the amount of commands supported by the debugger is overwhelming, but dont worry, we can just ignore the most of specilized commands as you'll only need a handful most of the time.

Another important thing to remember is that the debugger keeps a record of all the commands you executed, you can cycle through this history by pressing the F3/F4 keys, this will save you time writing commands!

## Debugging a Simple DOS Program
In this section we're going to get the hang of how to work with the debugger, for this let's try a simple exercise:

 1. Find the entry point for a DOS program loaded in memory
 2. Set a breakpoint
 3. Step through it's code

We'll be using MAIN.COM from [here](../EXAMPLES/COM).

For this we need to get into a small tangent (I promise this is relevant). So, classic MS-DOS has a built in DEBUG command, and of course DOSBox-X also has it's own equivalent. With this tool we can *find where our target program is being loaded in memory*.

On the emulator window, first we load the program (which is this case will be called ``MAIN.COM``) with the DEBUG command, this way:

```
C:\DEBUG MAIN.COM
```

Then we press "u" and then Enter, something like this will show up:

![DOS DEBUG "U" Command](res/dos-dbg-ucommand.png)

The first line has the pointer in memory to where the program is located (in this case ``0DF4:0100``). Now with this information in hand, lets start the debugger.

What we want is to make the debugger detect our application entrypoint as soon as it starts executing. For this, on the debug window, we can *set a breakpoint* with the "BP" command followed by the pointer.  We want to set a breakpoint where the program starts, so here we execute the following command:

```
BP 0DF4:0100
```

We'll get the following message in the Output area:

![Output Area - breakpoint](res/debug-window-bp.png)

We can then press F5 key to resume emulation. On the emulator window, we can press "g" and Enter, to start MAIN.COM.

![DOS DEBUG "G" Command](res/dos-dbg-gcommand.png)

As soon as this happens, the emulator will start the debugger, and now the Code Overview will automatically show us the entrypoint to the program, and from here we can *step through the code*. In the Code Overview, the line highlighted in green is the current CPU instruction to execute.

![Output Area - MAIN.COM code](res/debug-window-code.png)

We can use either the F10 key or the "0" (zero) key to step through the code. For now, I'll suggest you to stick with F10 (You can see the differences between using the 2 keys [down below](#more-on-stepping-through-code)).

You can keep pressing F10 until you reach the [terminate program function (``int 21h, function AH=3Fh``)](https://www.stanislavs.org/helppc/int_21-4c.html), here the debugger stops and the emulator resumes execution.

On the emulator window, you can exit the DEBUG command by pressing "q" and then the Enter key, this will put you back to the regular DOS C:\ prompt.

With this you've learned the basics! Now let's dive into more detail...

## More On Stepping Through Code
As mentioned earlier, stepping through can be archieved by pressing either the F10 key to step over code or the "0" (zero) key to step into code.

**Stepping Into Code** means that the you'll be following the code even inside of a function call or interrupt, while **Stepping Over Code** executes said function without following its code and simply moves to the next instruction. **In a nutshell:** *Use F10 to Step Over Code and the "0" (zero) key to Step Into Code.*

**One important detail**: you won't be able to press the "0" (zero) key to step into code if there's text written in the debugger command line, so you must first clear that line so that you can make use of the "0" (zero) key again (kinda janky, isn't it?).

Register changes get reflected in the Register Overview area; whenever a instruction changes a register value, it gets highlighted in Yellow unless it returns back to its original value. This is very useful for figuring out if a function or any other piece of code is destroying previously stored values in the registers.

## More On Setting Breakpoints
As we saw earlier, we use the **BP** debugger command followed by a pointer to set a break point in the code:

```
BP XXXX:XXXX
```

Once set, these breakpoints will appear highlighted in red in the Code Overview area.

![Code Overview - Breakpoint in Red](res/debug-window-bpred.png)

You can also use the **BPM** debugger command set a memory breakpoint in a very similar manner, use this to detect memory writes to an specific memory location:

```
BPM XXXX:XXXX
```

It's possible to display all active breakpoints with the **BPLIST** debug command. It will result in something like this:

![Output Area - BPLIST](res/debug-window-bplist.png)

As for removing a breakpoint can use **BPDEL**, running this command without parameters results in the deletion of the last breakpoint added to the list. To delete an specific breakpoint use the "BPDEL" command followed by the index assigned to the breakpoint you wish to delete:

```
BPDEL X
```

To delete all active breakpoints, use ``BPDEL *``.

Addtionally, the F9 key can also be used for setting/removing breakpoints on the instruction highlighted within the Code Overview area.

## Displaying an Specific Location in Memory in Code Overview / Data View
There are 2 debugger commands specifically for this purpose; the **C** and **D**, which are followed by the pointer.

For Code Overview:

```
C XXXX:XXXX
```

For example, if we want to view the BIOS entrypoint (the first piece of code executed by the machine/emulator on most DOS systems) you can do:

```
C FFFF:0000
```

For Data View:

```
D XXXX:XXXX
```

For example, if we want to look at the Interrupt Vector Table, we can do:

```
D 0000:0000
```

It also possible to specify registers pairs instead of pointers. For example, if I want to display where in memory the stack is currently pointing to, we do:

```
D SS:SP
```

You even combine register and offset, let's say we want to see the code at the begining of the current code segment, in that can case we can do:

```
C CS:0000
```

## Set a Register to an Specific Value
Use the **SR** debugger command followed by the register and the desired hex value:

```
SR (register) XXXX
```

For example, to set the DX register to AF37 you can do:

```
SR DX AF37
```

## Set Memory Contents to an Specific Value or Values
Use the **SM** debugger command followed by the address to change and the byte (or bytes) to write. The data to write must be typed in hexadecimal.

For example, in the regular text mode, we can write the letter "A" ("40" in hex) at the top of the screen doing:

```
SM B800:0000 40
```

The SM command also allows you to write many consecutive bytes, with this it's possible to write whole strings into memory. So, for example, to store a string containing "Hello", you can do:

```
SM 9000:0000 48 65 6C 6C 6F
```

You'll be able to see the written string written in memory with ``D 9000:0000``:

![Emulator - Data view - Hello](res/debug-window-hello.png)

Here's another example, writing string data directly to video memory. Lets say we wanted to print "Hello" with yellow characters on a cyan background, for this we do:

```
SM B800:0000 48 3E 65 3E 6C 3E 6C 3E 6F 3E
```

(Each 2 bytes represent a character and its matching color, in the case of "48 3E", "48" is the ASCII character and "3E" is the color data)

It results on this:

![Emulator - Hello](res/dosbox-x-hello.png)

## Reading a Memory Region and Printing its Contents on the Output Area
This can be done using the **MEMREAD** debugger command, followed by the address to read and by how many bytes to read (up to 256 max). For example, lets say I want to read a 5 character string stored at 9000:0000:

```
MEMREAD 9000:0000 5
```

Then the output are will display the contents in hex:

![Output Area - memread](res/debug-window-memread.png)

Now you might be wondering: "Why do this? Isn't the Data View area good enough for vieweing memory?" Well yeah, but sometimes you might be using the Data View for observing a different region of memory and it might impractical to switch the Data View constantly between addresses; with this you also can use Output area as an additional way to look at memory contents. Another use niche usecase might involve playing with the VGA's Write Modes and such.

## DOS/BIOS Data Debugger Commands
There are a handful commands that you can use for displaying the internal data values and structures on the Output area without having to meddle with the Data View area.

**DOS MCBS** - Shows all of the memory control blocks, their size and associated PSPs (Program Segment Prefixes).

![Output Area - dos mcbs](res/debug-window-mcbs.png)

The first column shows the MCBs segment, second column is the size of the MCB in bytes, the third is the associated PSP segment and the last column is the associated program to said MCB. You can view the contents of an specific MCB or PSP data structure using the [Code Overview / Data View](#displaying-an-specific-location-in-memory-in-code-overview--data-view) commands.

Following the example in the image above, if we want to see the PSP contents of the program called "MAIN" (which its PSP is located at segment 0DF4h), use the debugger command: ``D 0DF4:0000``.

**DOS KERN** - Shows DOS kernel memory blocks.

**DOS XMS** - Shows XMS memory handles (eXtended Memory System).

**DOS EMS** - Shows EMS memory handles (Expanded Memory System).

**BIOS MEM** - Shows the BIOS memory blocks (typically above F000:0000)

## Video Debug Overlay
This is a feature that allows you to see the current VGA/EGA Palette alongsinde other detail within the main emulator window. To enable it, go to the emulator window menubar and then to "Debug" -> "Video Debug Overlay".

![Main debugger Window](res/dosbox-x-video-overlay.png)

## VGA Debugger Commands
For some reason, the official DOSBox-X documentation makes no mention of most of these VGA commands, I had to dig through the source code just to find them. Kind of weird that this is so hidden away, because these commands makes reading VGA/EGA register values much less of chore. Anyway, here they are:

**VRD** - Update Screen, might require to be executed at least 2 or 3 times to take effect.

Let's say you are stepping over a function/interrupt that does something related to displaying text (for example [``int 21h, function 09h``](https://www.stanislavs.org/helppc/int_21-9.html)), and as soon as it executes, the emulator window remains unchanged (so no new text appeared on screen). What happened here is that while the contents in VRAM did in fact change, the emulated screen only refreshes 70 or 60 times a second (depending on the video mode). The VRD command forces this refresh to happen.

**VGA MODE** - Shows the current state of the VGA video mode

**VGA DACPAL** - Shows the contents of the 256 color VGA DAC Palette (1 byte per RGB channel, with a minimum value of 0 to a max value of 3Fh)

**VGA AC** - Shows the Attribute Controller registers and shows what colors from the DAC Palette are being used currently

**VGA GC** - Shows the Graphics Controller registers

**VGA CRTC** - Shows the CRT Controller registers

**VGA SEQ** - Shows the VGA Sequencer registers

**VGA DAC** - Shows the DAC registers

