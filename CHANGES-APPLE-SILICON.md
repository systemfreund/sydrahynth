# Sinowi: changes from Sydrahynth

Sinowi starts from Sydrahynth at commit `12cd2bc`
(https://github.com/systemfreund/sydrahynth). This file lists the changes that
Sinowi adds. To see all changes in the code, run `git diff 12cd2bc`.

## Name

- The name of the product is Sinowi. The old name was Sydrahynth. The new name
  applies to the product, the files, the settings folder and the panel.
- The plug-in code, the manufacturer code and the LV2 URI did not change.
  Thus your host opens projects that you saved with Sydrahynth. Sinowi also
  reads the saved state of Sydrahynth.

## Native arm64 build

Sinowi builds natively on arm64: Apple Silicon Macs and arm64 Linux.

| File | Change |
|---|---|
| `src/host_arch.h` | Gives portable functions for the spin wait and the cycle counter. They replace the x86 functions `_mm_pause` and `__rdtsc`. |
| `src/dsp_jit_arm64.cpp` | Is the arm64 version of the x86-64 DSP JIT. Its output is the same as the output of the interpreter. A test that renders the same notes in the two modes shows this. |
| `patches/dynarmic-arm64-host-call-arguments.patch` | Corrects a crash in the arm64 backend of Dynarmic. The crash occurred on host calls with argument slots that the call did not use. |
| `patches/dynarmic-arm64-halt-on-memory-access.patch` | Corrects stale guest registers in the arm64 backend of Dynarmic. The error occurred when a block stopped on a memory-access halt. It stopped the panel MCU (encoders and LEDs). With this patch, the panel MCU operates the same as in the x86-64 build. |
| `patches/fmt-cstdlib.patch` | Adds an include that newer versions of libc++ need. |
| `CMakeLists.txt` | Finds the Boost headers, or uses the headers that `scripts/fetch-deps.sh` downloads. Links oaknut for the arm64 JIT. Builds AU, not LV2, on macOS. Adds the app icon from `resources/`. |

## macOS

- Sinowi keeps its settings in `~/Library/Application Support/sinowi/`. It
  also finds the firmware in this folder.
- `scripts/build-macos.sh` builds Sinowi and installs it.
- `scripts/make-dmg.sh` makes the installer disk image (DMG).
- The GitHub Actions workflow `.github/workflows/macos-dmg.yml` builds the DMG
  on an Apple Silicon runner. It attaches the DMG to the release of each
  version tag.

## Plug-in

### Start of a new instrument

- A new instrument loads the first `.hydra` bank in the firmware folder into
  bank A.
- A new instrument starts with Param RX set to CC. Thus the MIDI CCs change
  the sound immediately.

### Patch banks

- The patch browser, **Load bank...** and the patch selection use all eight
  banks of firmware 2.x: A to H, 1024 patches. Sydrahynth used only A to E.
- Empty slots in banks A to E show and play as Init at the start. The
  firmware already does this for banks F to H. The Init patch is the patch of
  the firmware. It stays in RAM only.

### States

- The buttons **Save state...** and **Load state...** in the top bar save and
  load the full state as one file.
- The state files of the standalone app and of the plug-in are the same.

### MIDI

- The arpeggiator CCs (106 to 110, 120 and 122) use the full range 0 to 127.
  Sinowi scales the value to the range that the firmware accepts.
- MIDI CC 4 holds SHIFT. MIDI CC 2 holds RANDOM. The Hydrasynth MIDI chart
  does not use these two CCs.
- The Shift key and the R key of the computer hold SHIFT and RANDOM.
- For the CC chart, refer to `docs/MIDI-CC.md`.

### Panel

- The filter knobs and the arpeggiator switches on the panel follow the
  incoming MIDI CCs.
- The panel has a new look: a brushed faceplate, metal knobs and screen colors
  that you can change. To change the screen color, right-click a screen.
- Sinowi draws the static parts of the panel one time into an image. This
  decreases the work of each repaint.
- Sinowi has a new icon.
