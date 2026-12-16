# Custom AXI4-Stream Processing IP Core (Verilog HDL)

[![Language](https://img.shields.io/badge/HDL-Verilog%20(IEEE%201364--2005)-00599C?style=flat-square)](rtl/axi_stream_processor.v)
[![Protocol](https://img.shields.io/badge/Protocol-AMBA%20AXI4--Stream-00B388?style=flat-square)](#interface-specification)
[![Simulator](https://img.shields.io/badge/Verification-Icarus%20Verilog%20%2B%20GTKWave-6E40C9?style=flat-square)](sim/README.md)
[![Award](https://img.shields.io/badge/Achievement-2nd%20Place%20Mini%20Project%20Challenge-F59E0B?style=flat-square)](#achievement)

RTL design and functional verification of a **32-bit AMBA AXI4-Stream processing IP core** implemented in Verilog HDL using `TVALID`/`TREADY` handshake synchronization, compiled and simulated with **Icarus Verilog**, and verified in **GTKWave**.

---

## Architecture Block Diagram

<p align="center">
  <img src="images/architecture_block_diagram.jpg" alt="Custom AXI4-Stream Processing IP Core Block Diagram" width="75%" />
</p>

1. **AXI4-Stream Slave Interface:** Receives 32-bit streaming payloads (`s_axis_tdata`) synchronized via `s_axis_tvalid` and `s_axis_tready`.
2. **Processing Core:** Executes deterministic synchronous data transformation (`s_axis_tdata + 1`) when a valid slave handshake occurs (`s_axis_tvalid && s_axis_tready`).
3. **AXI4-Stream Master Interface:** Drives processed 32-bit output payloads (`m_axis_tdata`) with `m_axis_tvalid` / `m_axis_tready` downstream handshaking.

---

## Verification Flow & GTKWave Simulation Results

<p align="center">
  <img src="images/simulation_flow.png" alt="AXI4-Stream Simulation Flow" width="90%" />
</p>

![GTKWave Simulation Waveform](images/gtkwave_waveform.jpg)

| Input (`s_axis_tdata`) | Output (`m_axis_tdata`) | Verified Behavior |
| :---: | :---: | :--- |
| `10` (`0x0000000A`) | `11` (`0x0000000B`) | Captured & incremented on `s_axis_tvalid && s_axis_tready`, transmitted on `m_axis_tvalid && m_axis_tready` |
| `20` (`0x00000014`) | `21` (`0x00000015`) | Synchronized single-cycle latency on rising `clk` edge (`100 MHz` testbench clock) |
| `30` (`0x0000001E`) | `31` (`0x0000001F`) | Clean deassertion after handshake completion |

---

## Interface Specification

| Port | Direction | Width | Description |
| :--- | :--- | :-: | :--- |
| `clk` | `input` | `1` | Synchronous system clock (posedge triggered) |
| `reset` | `input` | `1` | Active-high synchronous reset initializing registers to `0` |
| `s_axis_tdata` | `input` | `32` | Incoming AXI4-Stream slave data payload |
| `s_axis_tvalid` | `input` | `1` | Indicates valid input data from upstream source |
| `s_axis_tready` | `output reg` | `1` | Indicates IP core readiness to accept slave input |
| `m_axis_tdata` | `output reg` | `32` | Processed AXI4-Stream master output payload |
| `m_axis_tvalid` | `output reg` | `1` | Indicates valid processed data ready for downstream consumer |
| `m_axis_tready` | `input` | `1` | Downstream consumer readiness signal |

---

## Quick Start (Icarus Verilog + GTKWave)

```bash
iverilog -o sim/axi_sim rtl/axi_stream_processor.v tb/axi_stream_tb.v
vvp sim/axi_sim
gtkwave axi_wave.vcd
```

See [sim/README.md](sim/README.md) for waveform inspection notes.

---

## Repository Structure

```text
axi4-stream-ip-core-verilog/
├── images/
│   ├── architecture_block_diagram.jpg   # AXI4-Stream IP core architecture
│   ├── simulation_flow.png              # 6-step RTL simulation workflow
│   ├── gtkwave_waveform.jpg             # Verified GTKWave signal trace
│   └── mini_project_award.jpg           # 2nd Place Mini Project Challenge award
├── rtl/
│   └── axi_stream_processor.v           # 32-bit AXI4-Stream IP core RTL module
├── sim/
│   └── README.md                        # Icarus Verilog & GTKWave commands
├── tb/
│   └── axi_stream_tb.v                  # Verilog testbench generating VCD trace
├── .gitignore
└── README.md
```

---

## Achievement

- **2nd Place — College Technical Competition (Mini Project Challenge)**, Department of ECE, KCG College of Technology (March 2026).

---

## Author

**Koushiik S** — Final-Year B.E. Electronics and Communication Engineering, KCG College of Technology, Chennai
- **GitHub:** [@Koushiik007](https://github.com/Koushiik007)
- **LinkedIn:** [koushiik-saravanan](https://www.linkedin.com/in/koushiik-saravanan-7a7851300/)
