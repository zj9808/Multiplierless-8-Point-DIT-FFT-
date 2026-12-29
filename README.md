# 8-Point FFT in Verilog

This pipelined radix-2 decimation-in-time (DIT) FFT has been implemented on a PYNQ-Z2 FPGA board. The board's push buttons, switches, and four LEDs control and display the results.

- **Input** — Eight complex samples with signed 8-bit real and imaginary components.
- **Output** — Eight complex frequency bins with signed 12-bit components, covering the full input range without overflow.
- **Pipeline** — Three stages with four processing elements (PEs) each. The FFT core has a latency of three clock cycles.
- **Arithmetic** — Carry-lookahead adders (CLAs) handle addition and subtraction. Shifts and additions approximate multiplication by 1/√2 without a hardware multiplier.

## Architecture

### System block diagram

![Block diagram of the 8-point FFT on the PYNQ-Z2, showing the three-stage FFT core, interface registers, and board controls](docs/architecture.svg)

The eight complex samples travel over 16 parallel buses, one per real or imaginary component. All sequential modules share `clk`, which the diagram omits for clarity. The FFT runs continuously. The buttons control only the display.

The core's three-cycle latency counts the PE output registers in each stage. The input, output, and display registers in `main` add further delay before a result reaches the LEDs.

### Butterfly connections

[array.v](rtl/array.v) connects 12 PEs named `p0` through `p11`. Stage 1 receives the samples in bit-reversed order (`0, 4, 2, 6, 1, 5, 3, 7`). A0–A7 and B0–B7 hold the registered outputs of stages 1 and 2, respectively.

In stage 3, `p8` and `p9` produce the even-indexed bins. The core sign-extends their 11-bit results to 12 bits. The other two PEs, `p10` and `p11`, produce 12-bit results directly for the odd-indexed bins.

For example, `p10` takes B1 and B5 as inputs and produces X[1] and X[5]. LED addresses 10 and 11 select the real and imaginary components of X[5].

Each PE computes `A + W·C` and `A − W·C` for complex inputs A and C and a twiddle factor W.

| PE | Twiddle factor W | Stages |
|---|---|---|
| pe1 | 1 | 1, 2, 3 |
| pe2 | −j | 2, 3 |
| pe3 | (1−j)/√2 | 3 |
| pe4 | (−1−j)/√2 | 3 |

## Project files

| Path | Purpose |
|---|---|
| `rtl/main.v` | Top-level module |
| `rtl/array.v`, `rtl/pe*.v` | FFT core and processing elements |
| `rtl/cla_*.v`, `rtl/right_shift.v` | Adders and shift-and-add approximation of multiplication by 1/√2 |
| `rtl/ff_*.v`, `rtl/register_*.v` | Pipeline and interface registers |
| `rtl/data_buffer.v` | Fixed input samples. Edit this file to change the input vector. |
| `rtl/display.v`, `rtl/SWITCH.v`, `rtl/STATE.v`, `rtl/BUTTOMS.v` | LED display, switches, and buttons |
| `sim/test_array.v` | FFT core testbench |
| `sim/test_main.v` | System testbench covering the buttons, switches, and LEDs |
| `sim/rtl.f` | RTL file list for compilation |
| `docs/architecture.svg` | System block diagram |

## FPGA implementation

The design runs on the PYNQ-Z2 (AMD Zynq-7020) entirely in the programmable logic, with `main` as the top-level module. It uses two slide switches, four push buttons, and four LEDs.

### Board controls

| Input | Function |
|---|---|
| `switch = 11` | Reset the system |
| `switch = 00 / 01 / 10` | Show bits `[3:0]`, `[7:4]`, or `[11:8]` of the selected value, respectively |
| `buttom0` | Toggle between the address and the selected value |
| `buttom1` / `buttom2` / `buttom3` | Increment, decrement, or clear the address, respectively |

Buttons take effect on release. For bin X[k], address `2k` selects the real component (`yr`) and address `2k+1` selects the imaginary component (`yi`).

