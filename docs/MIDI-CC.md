# MIDI CC reference

Sinowi uses the MIDI Control Change (CC) chart of the Hydrasynth. The chart
comes from the Hydrasynth owner's manual (firmware 2.2.0). The firmware
controls the synth parameters with these CCs.

Sinowi changes the chart in three ways:

- Two free CCs hold the panel buttons SHIFT and RANDOM.
- The arpeggiator CCs use the full range 0 to 127.
- The panel knobs and switches follow some CCs.

## Before you start

- **Set Param RX to CC.** On the panel, push SYSTEM. Push DOWN to page 6
  (MIDI). Turn the encoder below *Param RX* to *CC*.

  > **Note:** A new Sinowi instrument starts with Param RX set to CC. An
  > instrument that you made before this change starts with Param RX off,
  > the same as the real Hydrasynth.

- **MIDI channel.** The synth receives on the channel in *MIDI RX* on system
  page 4. The default is Omni (all channels). The Sinowi CCs (SHIFT and
  RANDOM) operate on all channels.
- **DAW parameters.** The automation parameters of the plug-in are the same
  CCs. Each name contains the parameter and the CC number, for example
  *Filter 1 Cutoff (CC 74)*.

## Panel buttons (Sinowi only)

The Hydrasynth chart does not use CC 2 and CC 4. Sinowi uses these two CCs
for two panel buttons.

| CC | Panel button | Computer key |
|---|---|---|
| 2 | RANDOM | R |
| 4 | SHIFT | Shift |

- Set the buttons of your controller to **momentary**: 127 when you push the
  button, 0 when you release it.
- Sinowi holds the panel button while the CC value is 64 or more.
- Sinowi does not send these CCs to the synth. Thus a patch that uses CC 2 or
  CC 4 as a mod matrix source does not receive them.
- The computer keys operate only while the mouse pointer is on the panel.
  Thus the keys do not operate when you type in other windows.
- Sinowi ignores the R key while you hold Command, Control or Option.
- The mouse, the computer key and the CC can hold a button at the same time.
  The button stays held while one of them holds it. The panel shows the
  button as pushed.

## Arpeggiator CCs: full range

The firmware reads these CCs as the value of the parameter, for example a
list position or a percentage. The firmware ignores values out of range.
Thus a usual knob would change the parameter only on a small part of its
travel. Sinowi scales the range 0 to 127 to the range that the firmware
accepts.

| CC | Parameter | Range for 0 to 127 |
|---|---|---|
| 106 | ARP Division | 0 to 11: 1/1, 1/2, 1/4, 1/8, 1/16, 1/32, then 1/1T to 1/32T |
| 107 | ARP Gate | 5 % to 100 % |
| 108 | ARP Mode | 0 to 7: Up, Down, Up/Dn, Up&Dn, Order, Random, Chord, Phrase |
| 109 | ARP Ratchet | 0 to 32 |
| 110 | ARP Chance | 0 % to 100 % |
| 120 | ARP Octave | 1 to 4 |
| 122 | ARP Length | 0 to 32 (0 = Default) |

## Panel controls that follow the CCs

The filter knobs and the arpeggiator switches on the panel turn when Sinowi
receives these CCs. Only the image on the panel moves. The synth receives
the CC.

- Filter 1 selected: CC 74 Cutoff, CC 71 Resonance, CC 50 Drive.
- Filter 2 selected: CC 55 Cutoff, CC 56 Resonance. Morph has no CC.
- Arpeggiator: CC 108 Mode, CC 120 Octave, CC 106 Division.

> **Note:** The Division switch has only the positions 1/4, 1/8, 1/16 and
> 1/32. Other divisions change the sound, but the switch does not move.

## All 128 CC numbers

The names in the columns "Module" and "Parameter" come from the Hydrasynth
owner's manual (firmware 2.2.0). You can also use each CC as a modulation
source in the mod matrix of a patch (*MIDI CC 000-127*).

| CC | Module | Parameter | Notes |
|---|---|---|---|
| 0 | System | Bank select MSB |  |
| 1 | System | Modulation wheel |  |
| 2 | **Sinowi** | **RANDOM button** | Holds the button while the value is 64 or more. Sinowi does not send this CC to the synth. |
| 3 | Mixer | Noise Vol |  |
| 4 | **Sinowi** | **SHIFT button** | Holds the button while the value is 64 or more. Sinowi does not send this CC to the synth. |
| 5 | Voice | GlidTime |  |
| 6 | — | (Not used) | Data Entry MSB. The Hydrasynth uses it in NRPN messages. |
| 7 | System | Master Volume |  |
| 8 | Mixer | Noise Pan |  |
| 9 | Mixer | Ring Mod Vol |  |
| 10 | Mixer | Ring Mod Pan |  |
| 11 | System | Expression pedal |  |
| 12 | Pre-fx | PRE-FX Param1 |  |
| 13 | Pre-fx | PRE-FX Param2 |  |
| 14 | Delay | Delay Feedback |  |
| 15 | Delay | Delay Time |  |
| 16 | Macros | Macro 1 |  |
| 17 | Macros | Macro 2 |  |
| 18 | Macros | Macro 3 |  |
| 19 | Macros | Macro 4 |  |
| 20 | Macros | Macro 5 |  |
| 21 | Macros | Macro 6 |  |
| 22 | Macros | Macro 7 |  |
| 23 | Macros | Macro 8 |  |
| 24 | OSC 1 | OSC1 wavscan |  |
| 25 | ENV 4 | ENV4 Attack |  |
| 26 | OSC 2 | OSC2 WavScan |  |
| 27 | ENV 4 | ENV4 Decay |  |
| 28 | LFO 2 | LFO2 Gain |  |
| 29 | Mutator 1 | Mutator1 Ratio |  |
| 30 | Mutator 1 | Mutator1 Depth |  |
| 31 | Mutator 1 | Mutator1 Dry/Wet |  |
| 32 | System | Bank select LSB |  |
| 33 | Mutator 2 | Mutator2 Ratio |  |
| 34 | Mutator 2 | Mutator2 Depth |  |
| 35 | Mutator 2 | Mutator2 Dry/Wet |  |
| 36 | Mutator 3 | Mutator3 Ratio |  |
| 37 | Mutator 3 | Mutator3 Depth |  |
| 38 | — | (Not used) | Data Entry LSB. Part of NRPN messages. |
| 39 | Mutator 3 | Mutator3 Dry/Wet |  |
| 40 | Mutator 4 | Mutator4 Ratio |  |
| 41 | Mutator 4 | Mutator4 Depth |  |
| 42 | Mutator 4 | Mutator4 Dry/Wet |  |
| 43 | Mixer | RM12 Depth |  |
| 44 | Mixer | OSC1 Vol |  |
| 45 | Mixer | OSC1 Pan |  |
| 46 | Mixer | OSC2 Vol |  |
| 47 | Mixer | OSC2 Pan |  |
| 48 | Mixer | OSC3 Vol |  |
| 49 | Mixer | OSC3 Pan |  |
| 50 | Filter 1 | Filter1 Drive | Turns the panel DRIVE / MORPH knob (Filter 1 selected) |
| 51 | Filter 1 | Filter1 Keytrack |  |
| 52 | Filter 1 | Filter1 LFO1amt |  |
| 53 | Filter 1 | Filter1 Vel Env |  |
| 54 | Filter 1 | Filter1 ENV1amt |  |
| 55 | Filter 2 | Flt2 Cutoff | Turns the panel CUTOFF knob (Filter 2 selected) |
| 56 | Filter 2 | Flt2 Res | Turns the panel RESONANCE knob (Filter 2 selected) |
| 57 | Filter 2 | Flt2 Type |  |
| 58 | Filter 2 | Filter2 Keytrack |  |
| 59 | Filter 2 | Filter2 LFO1amt |  |
| 60 | Filter 2 | Filter2 Vel Env |  |
| 61 | Filter 2 | Filter2 ENV1amt |  |
| 62 | Amp | Amp LFO2amt |  |
| 63 | Delay | Delay Wet tone |  |
| 64 | System | Sustain pedal |  |
| 65 | Reverb | Reverb Time |  |
| 66 | Voice | Glide |  |
| 67 | Reverb | Reverb Tone |  |
| 68 | Post-fx | POST-FX Param1 |  |
| 69 | Post-fx | POST-FX Param2 |  |
| 70 | LFO 1 | LFO1 Gain |  |
| 71 | Filter 1 | Filter1 Res | Turns the panel RESONANCE knob (Filter 1 selected) |
| 72 | LFO 1 | LFO1 Rate |  |
| 73 | LFO 2 | LFO2 Rate |  |
| 74 | Filter 1 | Filter1 Cutoff | Turns the panel CUTOFF knob (Filter 1 selected) |
| 75 | LFO 3 | LFO3 Gain |  |
| 76 | LFO 3 | LFO3 Rate |  |
| 77 | LFO 4 | LFO4 Gain |  |
| 78 | LFO 4 | LFO4 Rate |  |
| 79 | LFO 5 | LFO5 Gain |  |
| 80 | LFO 5 | LFO5 Rate |  |
| 81 | ENV 1 | ENV1 Attack |  |
| 82 | ENV 1 | ENV1 Decay |  |
| 83 | ENV 1 | ENV1 Sustain |  |
| 84 | ENV 1 | ENV1 Release |  |
| 85 | ENV 2 | ENV2 Attack |  |
| 86 | ENV 2 | ENV2 Decay |  |
| 87 | ENV 2 | ENV2 Sustain |  |
| 88 | ENV 2 | ENV2 Release |  |
| 89 | ENV 3 | ENV3 Attack |  |
| 90 | ENV 3 | ENV3 Decay |  |
| 91 | Reverb | Reverb Dry/Wet |  |
| 92 | Delay | Delay Dry/Wet |  |
| 93 | Pre-fx | PRE-FX Mix |  |
| 94 | Post-fx | POST FX Mix |  |
| 95 | Voice | Detune |  |
| 96 | ENV 3 | ENV3 Sustain |  |
| 97 | ENV 3 | ENV3 Release |  |
| 98 | — | (Not used) | NRPN LSB. Part of NRPN messages. |
| 99 | — | (Not used) | NRPN MSB. Part of NRPN messages. |
| 100 | — | (Not used) | RPN LSB (MIDI standard) |
| 101 | — | (Not used) | RPN MSB (MIDI standard) |
| 102 | ENV 5 | ENV5 Attack |  |
| 103 | ENV 5 | ENV5 Decay |  |
| 104 | ENV 5 | ENV5 Sustain |  |
| 105 | ENV 5 | ENV5 Release |  |
| 106 | ARP | ARP Division | Sinowi scales 0 to 127. Range: 0 to 11: 1/1, 1/2, 1/4, 1/8, 1/16, 1/32, then 1/1T to 1/32T. Turns the panel DIVISION switch (1/4 to 1/32 only) |
| 107 | ARP | ARP Gate | Sinowi scales 0 to 127. Range: 5 to 100 % |
| 108 | ARP | ARP Mode | Sinowi scales 0 to 127. Range: 0 to 7: Up, Down, Up/Dn, Up&Dn, Order, Random, Chord, Phrase. Turns the panel MODE switch |
| 109 | ARP | ARP Ratchet | Sinowi scales 0 to 127. Range: 0 to 32 |
| 110 | ARP | ARP Chance | Sinowi scales 0 to 127. Range: 0 to 100 % |
| 111 | OSC 1 | OSC1 Cent |  |
| 112 | OSC 2 | OSC2 Cent |  |
| 113 | OSC 3 | OSC3 Cent |  |
| 114 | Mixer | OSC3 FRate |  |
| 115 | Mixer | Noise FRate |  |
| 116 | Mixer | RM12 FRate |  |
| 117 | Voice | StWidth |  |
| 118 | Mixer | OSC1 FRate |  |
| 119 | Mixer | OSC2 FRate |  |
| 120 | ARP | ARP Octave | Sinowi scales 0 to 127. Range: 1 to 4. Turns the panel OCTAVE switch |
| 121 | — | (Not used) | Reset All Controllers (MIDI channel-mode message) |
| 122 | ARP | ARP Length | Sinowi scales 0 to 127. Range: 0 to 32 (0 = Default) |
| 123 | System | All notes off |  |
| 124 | ENV 4 | ENV4 Release |  |
| 125 | ENV 4 | ENV4 Sustain |  |
| 126 | — | (Not used) | Mono Mode On (MIDI channel-mode message) |
| 127 | — | (Not used) | Poly Mode On (MIDI channel-mode message) |

Hydrasynth is a trademark of Ashun Sound Machines (ASM). The CC chart comes
from the ASM owner's manual of the Hydrasynth. Sinowi is not related to ASM.
