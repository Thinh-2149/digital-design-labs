# 4-Bit Maximal-Length LFSR

[Open the interactive lab](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-lfsr/)

Reset seeds the register to 1. load takes precedence over enable. Seed zero is allowed and stays at zero; nonzero seeds traverse the same 15-state cycle.

## Block diagram

```mermaid
flowchart LR
  A["Seed and controls"] --> B["4-bit state register"]
  B --> C["XOR of bits 3 and 2"]
  C --> B
  B --> D["State output"]
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Updates state on the rising edge. |
| `reset` | In | 1 | Synchronous active-high reset to state 1. Takes priority over load and enable. |
| `load` | In | 1 | Loads the seed on the next rising edge. |
| `enable` | In | 1 | Advances the register when reset and load are low. |
| `seed` | In | 4 | Word loaded into the register. |
| `state` | Out | 4 | Current state. On an enabled edge, bits shift left and the XOR of old bits 3 and 2 enters bit 0. |

## Try the lab

1. From seed `1`, press **Clock once**. The output becomes `0010`.
2. Press **Run one period** from a nonzero state. The register returns to the starting state after traversing 15 nonzero states.
3. Enter seed `0`, press **Load seed**, then **Clock once**. The state stays at `0000`.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 273 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml).
