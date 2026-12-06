# 4-Bit Unsigned Array Multiplier

[Open the interactive lab on GitHub Pages](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-array-multiplier/)

Inspect four weighted partial products and the additions that create an eight-bit result.

## Behavior

The circuit is combinational. Each bit of B gates one shifted copy of A. The four weighted rows feed three carry-propagating adders. Partial products are visible on the trace port.

| Signal | Direction | Meaning |
| --- | --- | --- |
| a, b | in | Two 4-bit unsigned operands |
| product | out | 8-bit unsigned product |
| rows | out | Four 8-bit shifted partial products, low row first |

```mermaid
flowchart LR
  A[4-bit A and B] --> R[Four AND-and-shift rows]
  R --> S[Carry-propagating adder array]
  S --> P[8-bit product]
```

## Interactive demo

Open the included `preview.html` in a modern browser. It runs offline and is labeled as a reference-model preview.

Try 0 × 15, 7 × 10, and 15 × 15. The last case produces the byte 11100001 (225).

## Verify the RTL and build the demo

With Icarus Verilog, Yosys and Node.js installed, run these commands from the repository root.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

The testbench covers 256 operand pairs, all four partial-product rows and full product. It writes vectors.json and trace.vcd. The builder compares every exported sample with the reference model before creating dist/index.html. GitHub Pages can deploy that artifact when configured to use GitHub Actions. The workflow also retains the simulation vectors, VCD and synthesis log.
