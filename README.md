# Cry of Fear: Borderless Fullscreen

Play [Cry of Fear](https://store.steampowered.com/app/223710/Cry_of_Fear/) in a borderless window that fills your screen, so you can alt-tab without the screen changing mode.

## Install

You only do this once.

### Step 1: Download

**[Download the zip](https://github.com/mogeldev/cry-of-fear-borderless/releases/latest/download/cry-of-fear-borderless.zip)** and extract it.

### Step 2: Add the mod to the game

Pick **one** of these:

**Option A: with the installer**

Double-click **Install.cmd**. It finds the game for you and shows the launch options for step 3.

**Option B: by hand**

- In Steam, right-click **Cry of Fear > Manage > Browse local files**. This opens the game folder.
- Copy `borderless.asi` and `cof.exe.manifest` into it, next to `cof.exe`.

> **Is your monitor scaling above 100%?** (Windows Settings > System > Display > Scale.) `cof.exe.manifest` keeps the picture at the right size, but Windows may ignore it if you have already played the game. If the picture is too big or cut off, run `Install.cmd` once to fix it.

### Step 3: Set your resolution in Steam

Right-click **Cry of Fear > Properties > Launch Options** and type your screen's resolution, for example:

```
-w 1920 -h 1080
```

### Step 4: Play

Start the game from Steam, tick **Windowed** in the launcher and press **Launch**. Leave the resolution list alone.

## Uninstall

In Steam, right-click **Cry of Fear > Manage > Browse local files** and delete `borderless.asi` and `cof.exe.manifest`. Remove the launch options and untick **Windowed** if you want the old fullscreen back.

## Something not right?

| Problem | Fix |
|---|---|
| "Failed to initalize authentication interface" | Steam is not running. Start the game from Steam. |
| Title bar while the screen is black | Normal. It disappears when loading finishes, which can take over half a minute. |
| Title bar stays in the menu | Check that `borderless.asi` is next to `cof.exe`, or run `Install.cmd`. |
| Nothing changed, still normal fullscreen | Tick **Windowed** in the launcher. |
| Picture does not fill the screen | The launch options must be your screen's resolution. |
| Picture is too big or cut off | Run `Install.cmd`, even if you copied the files by hand. |

Tested with the Steam version on Windows 11 at 2560x1440.

## For developers

The game's sound library loads every `*.asi` file in the game folder, which is how the mod gets in. `build.cmd` builds it with the Visual Studio C++ Build Tools. Pushing a `v*` tag publishes a release.

Unofficial fan project, not affiliated with Team Psykskallar.
