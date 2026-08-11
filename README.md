# RTL Design Coursework Snapshot

Selected VLSI Design coursework by **Gil Friedman**, Electrical and Computer Engineering B.Sc., Ben-Gurion University, presented as a concise snapshot of the RTL design flow.

## Project document

The main portfolio document is [`Gil_Friedman_RTL_Portfolio.pdf`](Gil_Friedman_RTL_Portfolio.pdf).

The snapshot presents one RTL design flow with two stages:

1. Hierarchical combinational design through a 4-bit ripple-carry adder built from Half Adder and Full Adder modules.
2. Sequential design through a six-state traffic-light controller implemented as a synchronous finite-state machine.

The documented flow includes Verilog RTL, testbenches, behavioral simulation, waveform analysis, RTL elaboration, synthesis, and FPGA implementation in Xilinx Vivado.

## Source files

- `rtl/traffic_light/Traffic_Light.v` - original project design with identifying comments removed.
- `rtl/traffic_light/traffic_light_TB.v` - original stimulus testbench with identifying comments removed.
- `rtl/ripple_carry_adder/Half_Adder.v` - original module.
- `rtl/ripple_carry_adder/Full_Adder.v` - original hierarchical Full Adder module.
- `rtl/ripple_carry_adder/ripple_carry_adder_4bit.v` - portfolio reconstruction based on the architecture and results documented in the submitted report. The archived 4-bit source file was incomplete.
- `rtl/ripple_carry_adder/ripple_carry_adder_4bit_TB.v` - self-checking exhaustive testbench added for the portfolio version.

## Tools and concepts

- Verilog HDL
- Xilinx Vivado
- RTL design and hierarchy
- Finite-state machines
- Testbench development
- Behavioral simulation and waveform analysis
- Synthesis and FPGA implementation

## Academic integrity note

This work was completed collaboratively as part of academic coursework. The project document contains selected, sanitized design evidence and does not include assignment instructions, student identifiers, or restricted course materials.
