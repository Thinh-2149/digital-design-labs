# 8-Bit Binary-to-BCD Converter

[Open the interactive lab on GitHub Pages](https://thinh-2149.github.io/digital-design-labs/labs/binary-to-bcd-converter/)

Follow eight shift-and-add-3 steps as a binary byte becomes three decimal digits.

## Behavior

The circuit is combinational. It shifts each input bit, MSB first, into a 12-bit packed BCD register. Before a shift, any digit at least five is incremented by three. The trace exposes the initial value and all eight stages.

| Signal | Direction | Meaning |
| --- | --- | --- |
| binary | in | 8-bit unsigned input |
| bcd | out | Three packed decimal digits |
| stages | out | Nine packed BCD samples, low slice first |

```mermaid
flowchart LR
  I[8-bit input] --> D[8 shift-and-add-3 stages]
  D --> O[Hundreds, tens, ones]
```

## Interactive demo

Open the included `preview.html` in a modern browser. It runs offline and is labeled as a reference-model preview.

Use 9 and 10 to see the ones digit roll over, then compare 99 and 100. At stage 8, the input 255 produces packed BCD 0x255.

## Verify the RTL and build the demo

With Icarus Verilog, Yosys and Node.js installed, run these commands from the repository root.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

The testbench covers 256 inputs with independent decimal-digit checks and per-stage prefix checks. It writes vectors.json and trace.vcd. The builder compares every exported sample with the reference model before creating dist/index.html. GitHub Pages can deploy that artifact when configured to use GitHub Actions. The workflow also retains the simulation vectors, VCD and synthesis log.
