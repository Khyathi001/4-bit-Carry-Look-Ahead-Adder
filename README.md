# 4-bit Carry Look-Ahead Adder

A 4-bit carry look-ahead adder (CLA) implemented at the Verilog and CMOS transistor levels. I also designed the physical layout in Magic and worked with extracted SPICE netlists to compare pre- and post-layout behavior. The Verilog design was mapped to an FPGA for testing with switches and LEDs.

## Design

The adder takes two 4-bit operands and a carry-in and produces a 4-bit sum and a carry-out. Instead of waiting for the carry to ripple through each bit, the carry look-ahead block computes the carries directly from the generate and propagate signals.

For bit `i`:

- Generate: `G[i] = A[i] & B[i]`
- Propagate: `P[i] = A[i] ^ B[i]`
- Sum: `S[i] = P[i] ^ C[i]`

With bit indices starting at 0 and `C[0]` as the input carry, the look-ahead equations are:

```text
C[1] = G[0] | (P[0] & C[0])
C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & C[0])
C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0])
             | (P[2] & P[1] & P[0] & C[0])
C[4] = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1])
             | (P[3] & P[2] & P[1] & G[0])
             | (P[3] & P[2] & P[1] & P[0] & C[0])
```

The complete adder has D flip-flops at its inputs and outputs, with the combinational CLA logic between the two register stages.

```text
A[3:0], B[3:0], Cin
         |
   Input registers
         |
   Generate / Propagate (A, B)
         |
   Carry look-ahead (P, G, Cin)
         |
   Sum logic (P, carries)
         |
   Output registers (Sum, Cout)
         |
      Sum, Cout
```

The carry-out is also registered.

## Implementation

**Verilog:** The modular implementation contains separate generate/propagate, carry look-ahead, sum and D flip-flop blocks. `CLA.v` is an alternative standalone implementation using NAND-based combinational logic and behavioral D flip-flops, with individual bit ports for the FPGA constraints.

**Transistor-level design:** The CMOS circuits were designed and simulated in NGSpice using 180 nm MOSFET models and a 1.8 V supply. The netlists include individual gates, the generate/propagate block, carry logic, sum logic, a TSPC flip-flop circuit and the complete registered adder.

**Physical layout:** Individual blocks and the complete circuit were laid out in Magic. Extracted netlists were used for post-layout transient simulation.

## Verification

Separate Verilog testbenches are included for the individual blocks and the complete adder. The full-adder testbenches apply different operand combinations and carry-in values and monitor the registered sum and carry-out.

The saved simulation waveforms give the following results when the registered outputs are compared against `A + B + Cin` after the output clock edge:

| Implementation | Test vectors checked | Matching results |
| --- | ---: | ---: |
| `cla_adder.v` | 13 | 13 |
| `CLA.v` | 10 | 10 |

These are directed tests from the saved waveforms, not exhaustive verification of all possible inputs.

Pre- and post-layout SPICE netlists are included for waveform comparison. The flip-flop netlists also contain timing measurement commands. No numerical pre-/post-layout delay comparison is reported here.

For FPGA testing, `vlsi.xdc` maps the operands, carry-in and clock to input pins and the sum and carry-out to output pins.

## Repository structure

```text
.
├── VERILOG/
│   ├── CLA.v
│   ├── CLA_tb.v
│   ├── cla_adder.v
│   ├── dff.v
│   ├── png_block.v
│   ├── cla_block.v
│   ├── sum_block.v
│   ├── vlsi.xdc
│   └── Additional testbenches and waveform files
├── NGSPICE/
│   ├── final_cla.cir
│   └── Individual circuit netlists
└── MAGIC/
    ├── MAGIC_Layout/
    └── Post_Layout_NGSPICE/
```

## Running the simulations

### Verilog

With Icarus Verilog and GTKWave installed, run the following from the repository root:

```bash
cd VERILOG
iverilog -g2012 -s cla_adder_tb -o cla_sim cla_adder.v cla_adder_tb.v
vvp cla_sim
gtkwave cla_adder_tb.vcd
```

To simulate the standalone FPGA-oriented implementation instead:

```bash
iverilog -g2012 -s CLA_tb -o fpga_sim CLA.v CLA_tb.v
vvp fpga_sim
gtkwave CLA_tb.vcd
```

Compile these implementations separately, since both define a module named `dff`.

### NGSpice

From the repository root, open the pre-layout netlist:

```bash
cd NGSPICE
ngspice final_cla.cir
```

For the extracted post-layout circuit, from the repository root:

```bash
cd MAGIC/Post_Layout_NGSPICE
ngspice final_circuit.spice
```

Run the netlists from their respective directories with the required 180 nm model file available, since they use a relative `.include` path.

### FPGA

Use `CLA.v` as the design source in Vivado, select `CLA` as the top module, and add `vlsi.xdc` as the constraints file. The pin assignments are specific to the board used for this project and should be checked before targeting a different board.

## Tools used

Verilog, Icarus Verilog, GTKWave, NGSpice, Magic and Xilinx Vivado.
