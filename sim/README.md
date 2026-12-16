# Simulation Guide (`sim/`)

Verify the AXI4-Stream processing IP core using **Icarus Verilog** and **GTKWave**.

## Commands (Run from Repository Root)

1. **Compile RTL and Testbench:**
   ```bash
   iverilog -o sim/axi_sim rtl/axi_stream_processor.v tb/axi_stream_tb.v
   ```

2. **Execute Simulation (Generates `axi_wave.vcd`):**
   ```bash
   vvp sim/axi_sim
   ```

3. **Inspect Waveforms in GTKWave:**
   ```bash
   gtkwave axi_wave.vcd
   ```

## Expected Data Verification

| Cycle Window | `s_axis_tdata` (Input) | `m_axis_tdata` (Output) | Handshake Condition |
| :--- | :--- | :--- | :--- |
| Transaction 1 | `10` (`0x0000000A`) | `11` (`0x0000000B`) | `s_axis_tvalid && s_axis_tready` -> `m_axis_tvalid && m_axis_tready` |
| Transaction 2 | `20` (`0x00000014`) | `21` (`0x00000015`) | `s_axis_tvalid && s_axis_tready` -> `m_axis_tvalid && m_axis_tready` |
| Transaction 3 | `30` (`0x0000001E`) | `31` (`0x0000001F`) | `s_axis_tvalid && s_axis_tready` -> `m_axis_tvalid && m_axis_tready` |
