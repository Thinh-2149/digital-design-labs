# ECC Memory Scrubber

Follow a corrupted codeword from detection to writeback. Race a user write against the queued repair and see which value survives.

[Open interactive demo](https://thinh-2149.github.io/ecc-memory-scrubber/) · [Related lab: Scan Fault Coverage](https://github.com/Thinh-2149/scan-fault-coverage)

## Try the demo

- **Single-bit repair** — The repaired word is stored and decodes cleanly on a later read.
- **Double-bit alert** — The uncorrectable stored word is preserved.
- **Write collision** — The foreground byte 0xA6 survives the stale scrub request.

Browser model · extended Hamming (13,8) SECDED with a single-address race. A newer user write cancels pending repair for that address.

## SystemVerilog reference experiment

Foreground writes take priority over pending successful repairs. Double-error detection inhibits repair.

Recorded signals: User, Repair, Double error, Stored byte. The [fixed reference results](rtl-samples.csv) are independent of the browser controls.

~~~sh
iverilog -g2012 -s experiment -o reference.vvp reference.sv
vvp reference.vvp
~~~

Part of the [Semiconductors & Digital IC Design portfolio](https://github.com/Thinh-2149/Thinh-2149).


## Upstream snapshot

- Source: [ecc-memory-scrubber](https://github.com/Thinh-2149/ecc-memory-scrubber)
- Git snapshot: [`c4e567c493c51833e266eabbd648ce533a56a4f1`](https://github.com/Thinh-2149/ecc-memory-scrubber/tree/c4e567c493c51833e266eabbd648ce533a56a4f1)
