<p align="center"><img src="resources/icon.png" alt="Sinowi icon" width="200"></p>

# Sinowi

Sinowi is a software instrument for Apple Silicon Macs. It emulates the ASM
Hydrasynth Desktop. It runs the firmware of the Hydrasynth Desktop on an
emulated main board. Sinowi is a standalone app, an Audio Unit (AU) plug-in
and a VST3 plug-in.

Sinowi is a fork of [Sydrahynth](https://github.com/systemfreund/sydrahynth),
the Linux plug-in by systemfreund. Sydrahynth supplies the emulator. Sinowi
adds the Apple Silicon port and the changes in the list below.

![The Sinowi standalone app on macOS](docs/sinowi-standalone.jpg)

> **Note:** Sinowi does not include the firmware. You must supply the file
> `Hydrasynth_Desktop_Firmware_2.2.0.dat` from the ASM firmware pack.

## Changes in this fork

The table gives a summary. For the full list, refer to
[CHANGES-APPLE-SILICON.md](CHANGES-APPLE-SILICON.md).

| Area | Change |
|---|---|
| Platform | Sinowi builds and runs natively on arm64 (Apple Silicon Macs and arm64 Linux). |
| DSP | A new arm64 DSP JIT (`src/dsp_jit_arm64.cpp`) gives the same output as the interpreter. |
| Dynarmic | Two patches correct errors in the arm64 backend of Dynarmic. |
| macOS | The AU format replaces LV2. Sinowi keeps its settings and firmware in `~/Library/Application Support/sinowi/`. |
| Patches | The patch browser shows all eight banks (A to H, 1024 patches). Empty slots play as Init. |
| States | The buttons **Save state...** and **Load state...** save and load all banks and settings as one file. |
| MIDI | MIDI CC 4 holds SHIFT. MIDI CC 2 holds RANDOM. The arpeggiator CCs use the full range 0 to 127. |
| Panel | The panel knobs and switches follow the incoming MIDI CCs. The panel has a new look and a new icon. |
| Release | GitHub Actions builds an installer disk image (DMG) for each release. |
| Compatibility | Sinowi keeps the plug-in IDs of Sydrahynth. Projects that you saved with Sydrahynth open with Sinowi. |

## Requirements

- A Mac with Apple Silicon (M1 or newer). Sinowi does not run on Intel Macs.
- The ASM Hydrasynth Desktop Firmware Pack 2.2.0. Download it free of charge
  from [ashunsoundmachines.com](https://www.ashunsoundmachines.com).

## Install Sinowi

> **Note:** The release is not notarized by Apple. Thus macOS asks you to
> confirm the first start of the installer.

1. Download the file `Sinowi-<version>-macOS-AppleSilicon.dmg` from the
   [Releases](https://github.com/leonardolopezchavira/sinowi/releases) page.
2. Open the DMG file.
3. Right-click **Install Sinowi.command**.
4. Select **Open**. Then select **Open** again.
5. If macOS does not start the installer, open **System Settings > Privacy &
   Security**. Click **Open Anyway**. Then do step 3 and step 4 again.
6. Put `Hydrasynth_Desktop_Firmware_2.2.0.dat` into the folder that the
   installer opens.
7. Optional: put a `.hydra` patch bank into the same folder. Sinowi loads the
   first bank into bank A.
8. Start Sinowi from the Applications folder in your home folder. In your DAW,
   scan for new plug-ins.

The installer puts the items into these folders:

| Item | Folder |
|---|---|
| `Sinowi.app` | `~/Applications/` |
| `Sinowi.vst3` | `~/Library/Audio/Plug-Ins/VST3/` |
| `Sinowi.component` (AU) | `~/Library/Audio/Plug-Ins/Components/` |
| Firmware, banks, settings | `~/Library/Application Support/sinowi/` |

If you installed Sydrahynth before, the installer removes it. The installer
keeps your firmware and settings.

## Use Sinowi

### Firmware

Sinowi finds the firmware in one of these locations:

- The file that you select with the **Firmware...** button in the plug-in window.
- The folder `~/Library/Application Support/sinowi/` (macOS) or
  `~/.local/share/sinowi/` (Linux).
- The path in the environment variable `HYDRA_FIRMWARE`.

### Patches

- Click **Patches** in the top bar to show or hide the patch browser.
- The browser shows the eight banks A to H. Each bank has 128 slots.
- Click a slot to select the patch.
- Click **Load bank...** to send a `.hydra` bank or a `.patch` file into the
  bank on the screen.
- You can also send a bank or a patch as SysEx, for example from a librarian.

> **Note:** The firmware file does not contain the factory patches. Get the
> banks from ASM as `.hydra` files.

### States

- Click **Save state...** to save the full instrument to a file. The file
  contains all eight banks, the system settings and the CC parameters.
- Click **Load state...** to load a state file.
- A state file from the standalone app loads into the plug-in. A state file
  from the plug-in loads into the standalone app.
- The plug-in also saves the state with your DAW project. The standalone app
  saves the state when you quit it.

### Panel

- Click the buttons and the pads on the panel.
- Drag or scroll the encoders and the knobs. The volume knob sets the output
  gain of the plug-in.
- Click SHIFT one time to latch it. SHIFT applies to the next button.
- Hold the Shift key of the computer to hold SHIFT. Hold the R key to hold
  RANDOM. These keys operate only while the mouse pointer is on the panel.
- Right-click a screen to change the screen color.

### MIDI

- The host parameters are the 111 MIDI CCs of the instrument and an output gain.
- MIDI CC 4 holds SHIFT. MIDI CC 2 holds RANDOM.
- For the full CC chart, refer to [docs/MIDI-CC.md](docs/MIDI-CC.md).

### Latency

The emulator runs ahead of the host by the latency that you select: 6, 12, 23
or 46 ms. The default is 12 ms. If you hear crackles, set the latency to 23 ms.

> **Note:** The first time that the firmware runs a part of its code, the JIT
> translates that code. This can cause one crackle, for example on the first
> note after a patch change.

## Build from the source

### macOS (Apple Silicon)

You need the Xcode command line tools, CMake and Ninja.

1. Fetch the dependencies:

       scripts/fetch-deps.sh

2. Configure and build:

       cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
       cmake --build build

3. Find `Sinowi.app`, `Sinowi.component` and `Sinowi.vst3` in
   `build/Sinowi_artefacts/Release/`.

To build and install in one step, run `scripts/build-macos.sh`. You can also
double-click `Build Sinowi.command` in the Finder.

To make the DMG from a Release build, run `scripts/make-dmg.sh`. The DMG goes
into `dist/`.

### Linux

1. Fetch the dependencies:

       scripts/fetch-deps.sh

2. Configure and build:

       cmake -S . -B build-release -G Ninja -DCMAKE_BUILD_TYPE=Release
       cmake --build build-release

3. Copy `VST3/Sinowi.vst3` from `build-release/Sinowi_artefacts/Release/` to
   `~/.vst3/`.
4. Copy `LV2/Sinowi.lv2` to `~/.lv2/`.

> **Note:** The default configuration is `RelWithDebInfo`. It has debug symbols
> and makes a standalone app of more than 200 MB. Use `Release` for usual
> operation.

## Make a release

GitHub Actions builds the DMG on an Apple Silicon runner
(`.github/workflows/macos-dmg.yml`).

1. Set the new version in `project(sinowi VERSION ...)` in `CMakeLists.txt`.
2. Write the release notes in `docs/release-notes/v<version>.md`.
3. Merge the changes into the `sinowi` branch.
4. Push the tag `v<version>`, for example `v0.1.1`.
5. Wait for the workflow to finish. The workflow makes a draft release with
   the DMG.
6. Examine the draft release. Then publish it.

> **Note:** The workflow stops if the tag and the version in `CMakeLists.txt`
> are different.

Each push to the `sinowi` branch also makes a DMG. You can download it from
the workflow run on the **Actions** tab.

## Developer notes

These tools come from Sydrahynth. They operate without the plug-in.

| Tool | Function |
|---|---|
| `build/hydraboot` | Boots the firmware. It can play a note, load a bank, send MIDI and write a WAV file. |
| `build/emurun` | Drives the emulator like a host. It shows the speed and the buffer underruns. With `HYDRA_SOAK=<seconds>`, it does a soak test of the panel. |
| `plugintest` | Loads the VST3 without a window. It makes sure that a saved state restores the patch. |
| `build/panelboot` | Boots the panel MCU alone. |
| `build/waverom` | Writes the wave ROM that the emulator makes from the firmware. |
| `build/dsptest`, `tools/oracle/` | Compare components with the reference plug-in. |
| `build/armdis`, `tools/dspdis.py` | Disassemble ARM code and DSP programs. |

The code has these main parts:

- `src/emulator.*` (`hydra::Emulator`) runs the machine on its own threads.
- `src/front_panel.*` (`hydra::FrontPanel`) sends panel input to the boards
  and reads the lights.
- `plugin/` contains the JUCE parts: `HydraProcessor`, `HydraEditor`,
  `PanelView` and `PatchBrowser`.

The emulator runs at about three times real time. For the hardware
details, refer to [docs/hardware.md](docs/hardware.md).

Environment variables for speed and diagnosis:

| Variable | Function |
|---|---|
| `HYDRA_DSP_THREADS` | Sets the number of DSP threads. The default is 4. |
| `HYDRA_DSP_JIT=0` | Uses the DSP interpreter, not the JIT. |
| `HYDRA_ALL_CORES=1` | Lets the threads use the low-power cores. |
| `HYDRA_PROFILE=1` | Shows the time for each component. |
| `HYDRA_HOST_PROFILE=1` | Shows the time of the main thread for each task. |
| `HYDRA_GUEST_PROFILE=1` | Shows the firmware code that runs most. |
| `HYDRA_SCREEN=file.pgm` | Writes the displays to an image at the end of a run. |

## License

Sinowi is free software. The license is the GNU Affero General Public License
version 3 (SPDX: `AGPL-3.0-only`). Refer to [LICENSE](LICENSE).

Sinowi is a modified version of Sydrahynth, with the same license. Sinowi uses
JUCE (under its AGPLv3 option), Dynarmic and Xbyak. Each has its own license.

The firmware is not part of this project. It is the property of ASM.
Hydrasynth is a trademark of Ashun Sound Machines (ASM). This project is not
related to ASM, and ASM does not endorse it.
