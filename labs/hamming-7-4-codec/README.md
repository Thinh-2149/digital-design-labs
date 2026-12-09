# Hamming(7,4) Codec

[Open the interactive lab](https://thinh-2149.github.io/digital-design-labs/labs/hamming-7-4-codec/)

Even parity is stored at one-based positions 1, 2 and 4. A nonzero syndrome identifies the bit to flip under the single-error assumption. This single-error-correcting code can miscorrect a double-bit error.

## Block diagram

```mermaid
flowchart LR
  A["4-bit payload"] --> B["Even-parity encoder"] --> C["7-bit codeword"]
  D["Received codeword"] --> E["Syndrome and bit correction"] --> F["Corrected word and payload"]
```

## Signals

| Signal | Direction | Bits | Behavior |
| --- | --- | --- | --- |
| `data_in` | In | 4 | Payload to encode. |
| `received` | In | 7 | Received Hamming codeword to check. |
| `codeword` | Out | 7 | Encoded word with even parity at positions 1, 2, and 4. |
| `syndrome` | Out | 3 | Parity failure bits ordered P4, P2, P1. Under the single-error assumption, the value selects the one-based error position. |
| `corrected` | Out | 7 | Received word with the selected bit flipped when the syndrome is nonzero. |
| `decoded` | Out | 4 | Payload extracted from corrected positions 3, 5, 6, and 7. |

## Try the lab

1. Choose **Flip bit 7**. The syndrome is `111` and the demo reports correction of bit 7.
2. Choose **Clear fault**. The syndrome is `000`.
3. Choose **Flip bit 2**. The syndrome is `010` and the demo reports correction of bit 2.

The controls run a browser model. Open **Inspect recorded RTL samples** to see selected rows captured by Icarus Verilog.

## Reproduce

Run from this project directory with Icarus Verilog, Yosys, and Node.js installed. The self-checking testbench uses 128 input and expected-output cases.

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

Open `dist/index.html` to see the lab with recorded samples. For the standalone model, open `lab.html` directly. The `verification` artifact includes `trace.vcd`, `trace.tsv`, `vectors.hex`, and `synthesis.txt`. [View the verification run](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml).
