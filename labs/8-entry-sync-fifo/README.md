# 8-Entry Synchronous FIFO

[Open the interactive lab on GitHub Pages](https://thinh-2149.github.io/digital-design-labs/labs/8-entry-sync-fifo/)

Push and pop bytes on a shared rising clock edge. Watch the oldest entry leave first.

## Circuit behavior

Eight eight-bit entries share one rising-edge clock. Active-high synchronous reset clears the pointers, occupancy, read data and read-valid flag. The memory array does not require reset because an empty FIFO never reads it. A read from empty is ignored, even alongside a write. At full, a write is accepted only when a read also succeeds. On full simultaneous access, the oldest word is returned before the new word becomes the last item.

```text
Input byte → write pointer → 8×8 storage → read pointer → registered output
                     ↑                    ↑
               push/pop acceptance ← occupancy
```

| Signal | Direction | Meaning |
| --- | --- | --- |
| clk, reset | Input | Rising-edge clock and active-high synchronous reset |
| push, pop | Input | One-cycle write and read requests |
| data_in[7:0] | Input | Byte to enqueue |
| data_out[7:0], read_valid | Output | Most recently dequeued byte and a pulse for an accepted pop |
| count[3:0], empty, full | Output | Occupancy and boundary flags |

## Interactive lab

Choose a recorded scenario or open the free-run model to push and pop your own bytes.

## Reproduce verification

```sh
iverilog -g2012 -s test -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat'
node build.cjs
```

An independent shifting-queue scoreboard checks empty and full attempts, reset, simultaneous operations, pointer wraparound and 512 deterministic mixed cycles. The demo embeds selected Icarus Verilog traces. Its free-run queue model is checked against every displayed RTL record before publishing.

Open `dist/index.html` after building. The GitHub Actions verification artifact contains `trace.vcd`, `vectors.json`, and `synthesis.txt`.
