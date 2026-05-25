# PCM Audio Player on Basys-3 FPGA

## Overview
This project implements a small PCM (Pulse Code Modulation) audio player in Verilog using the Basys-3 FPGA board.

The design reads pre-recorded audio samples from ROM, steps through them at the correct sample rate, and sends the samples to a delta-sigma DAC to generate a 1-bit audio output that can be played through a speaker.


---

## Features
- PCM audio playback using Verilog
- 48 kHz sample-rate generation
- Button-controlled playback start
- Automatic playback stop at end of audio sample
- Fully synchronous digital design
- Single-clock implementation
- FPGA-based hardware audio output

---

## System Architecture

The design consists of three major components:

1. `seq` (Sequencer) module  
2. ROM module  
3. Delta-Sigma DAC module   

The custom logic controls:
- Push-button synchronization
- Rising-edge detection
- Sample timing
- ROM address generation
- Playback control

---

## Module Description

### 1. `pcm` Top-Level Module

The `pcm` module connects all submodules together.

#### Inputs
| Signal | Description |
|--------|-------------|
| `clk` | System clock |
| `rst` | Reset signal |
| `init` | Playback start button |

#### Output
| Signal | Description |
|--------|-------------|
| `aud` | 1-bit audio output from DAC |

#### Responsibilities
- Instantiates the sequencer
- Interfaces with ROM
- Sends audio samples to DAC
- Clears audio output when playback ends

---

### 2. `seq` (Sequencer) Module

The sequencer is the core control module of the design.

#### Functions
- Synchronizes the asynchronous `init` push button
- Detects a clean rising edge
- Generates a 48 kHz sample-rate tick
- Produces sequential ROM addresses
- Stops playback after the final sample

---

## Playback Operation

```text
Button Press
      ↓
Sequencer Reset
      ↓
ROM Address Increment
      ↓
ROM Sample Read
      ↓
DAC Output
      ↓
Audio Playback
      ↓
Automatic Stop
```

---

## Design Characteristics
- Fully synchronous design
- Single-clock architecture
- FPGA-friendly implementation
- Clean playback termination
- No asynchronous control logic in datapath

---

## Hardware Platform

| Component | Description |
|----------|-------------|
| FPGA Board | Basys-3 FPGA |
| Language | Verilog HDL |
| Audio Output | Delta-Sigma DAC |

---


## Future Improvements
Possible future enhancements include:
- Pause and resume functionality
- Multiple audio tracks
- Volume control
- PWM audio output
- Stereo playback support
- SD card audio storage

---

## Author

Taha
