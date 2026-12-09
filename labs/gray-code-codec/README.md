# 4-Bit Gray Code Encoder & Decoder

[Open the interactive lab](https://thinh-2149.github.io/digital-design-labs/labs/gray-code-codec/)

The encoder and decoder are separate combinational paths for unsigned four-bit words.

## Block diagram

```mermaid
flowchart LR
  A["Binary input"] --> B["Shift and XOR"] --> C["Gray output"]
  D["Gray input"] --> E["Prefix XOR"] --> F["Binary output"]
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `binary_in` | In | 4 | Unsigned word to encode. |
| `gray_in` | In | 4 | Gray word to decode. |
| `gray_out` | Out | 4 | Binary input XOR the binary input shifted right by one. |
| `binary_out` | Out | 4 | Binary word recovered by XORing from the most significant Gray bit down. |

## Try the lab

1. Select **Decimal 7** and press **Next →**. The Gray word changes from `0100` to `1100`.
2. Select **Decimal 15** and press **Next →**. The cycle wraps to decimal 0, with one Gray bit changing.
3. Enable **Decode Gray**, enter `12` as the Gray value, and press **Apply**. Gray `1100` decodes to binary `1000`.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 16 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml).
