# 3-Tap Moving-Average FIR Filter

[Open the interactive lab](https://thinh-2149.github.io/digital-design-labs/labs/3-tap-fir-filter/)

Each enabled rising edge accepts an unsigned byte. The registered output is floor((current + previous + second previous)/3). Reset supplies zero history. Disabled cycles hold the output and history.

## Block diagram

```mermaid
flowchart LR
  A["Current sample"] --> B["Two sample delays"]
  A --> C["10-bit sum"]
  B --> C
  C --> D["Integer divide by 3"]
  D --> E["Filtered output register"]
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `clk` | In | 1 | Registers the result and shifts the history on an enabled rising edge. |
| `reset` | In | 1 | Synchronous active-high reset. Clears both delays and the output. |
| `enable` | In | 1 | Accepts a sample when high. Otherwise, holds the history and output. |
| `sample_in` | In | 8 | Unsigned sample. |
| `filtered` | Out | 8 | Registered average of the newest three accepted samples, rounded down. |

## Try the lab

1. Choose **Impulse**. Inspect the three-sample response and its return to zero.
2. Choose **Step input**. The average rises to `255` after the delay line fills with the new level.
3. Choose **Alternating**. The plot shows the average following the three-sample window, with peaks below the input peak.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 158 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/3-tap-fir-filter/actions/runs/46258925913).
