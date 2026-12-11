# Scan Fault Coverage

Select a vector and a fault site. Shift a three-bit pattern into scan flops, capture the response, then compare the serial output.

[Open interactive demo](https://thinh-2149.github.io/scan-fault-coverage/) · [Related lab: ECC Memory Scrubber](https://github.com/Thinh-2149/ecc-memory-scrubber)

## Try the demo

- **Golden capture** — Observe the golden output of the clean circuit on the capture edge.
- **Exposed fault** — 111 exposes x stuck-at-0 at the scan output.
- **Masked fault** — 110 masks the same defect because y is already high.

Browser model · x=A AND B, y=B XOR C, z=x OR y. Six single stuck-at faults, two per site; coverage uses exactly these six faults.

## SystemVerilog reference experiment

Eight input vectors capture a golden output and compare all six stuck-at fault outputs.

Recorded signals: Input, Golden, x stuck at 0, Detected. The [fixed reference results](rtl-samples.csv) are independent of the browser controls.

~~~sh
iverilog -g2012 -s experiment -o reference.vvp reference.sv
vvp reference.vvp
~~~

Part of the [Semiconductors & Digital IC Design portfolio](https://github.com/Thinh-2149/Thinh-2149).


## Upstream snapshot

- Source: [scan-fault-coverage](https://github.com/Thinh-2149/scan-fault-coverage)
- Git snapshot: [`d6ddf2562c94911cc0e6277e793508572b7f97d5`](https://github.com/Thinh-2149/scan-fault-coverage/tree/d6ddf2562c94911cc0e6277e793508572b7f97d5)
