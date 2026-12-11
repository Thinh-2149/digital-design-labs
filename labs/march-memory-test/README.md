# March C− Memory Test

Walk the array in both directions. Find the first read that exposes a modeled stuck or transition fault.

[Open interactive demo](https://thinh-2149.github.io/march-memory-test/) · [Related lab: 6T SRAM Bit Cell](https://github.com/Thinh-2149/sram-bitcell)

## Try the demo

- **Clean array** — All 80 operations finish successfully.
- **Stuck cell** — Observe the first read mismatch at address 3.
- **Transition blocked** — A blocked 0→1 write is exposed by a later read-1 at address 5.

Browser model · 8 one-bit cells, six March C− elements, 10N operations in a healthy run. The sequence stops on the first failing read.

## SystemVerilog reference experiment

Ten operations per address across the six March elements; counts and final memory are checked.

Recorded signals: Operation, Address, Read, Expected bit. The [fixed reference results](rtl-samples.csv) are independent of the browser controls.

~~~sh
iverilog -g2012 -s experiment -o reference.vvp reference.sv
vvp reference.vvp
~~~

Part of the [Semiconductors & Digital IC Design portfolio](https://github.com/Thinh-2149/Thinh-2149).


## Upstream snapshot

- Source: [march-memory-test](https://github.com/Thinh-2149/march-memory-test)
- Git snapshot: [`300dd0dc165a6fe6ac0b3a070a7af6bce27dadd5`](https://github.com/Thinh-2149/march-memory-test/tree/300dd0dc165a6fe6ac0b3a070a7af6bce27dadd5)
