# Pipelined MAC Timing

Insert a register between a multiplier and an accumulator. Compare the output sequence after latency alignment and explore the timing budget.

[Open interactive demo](https://thinh-2149.github.io/pipelined-mac-timing/) · [Related lab: Multiplier Operand Isolation](https://github.com/Thinh-2149/multiplier-operand-isolation)

## Try the demo

- **Signed arithmetic** — The first product is negative and appears one cycle later in the pipelined version.
- **Bubble propagation** — An invalid input produces no accumulation and reappears as an output bubble.
- **Tight clock burst** — Compare estimated slack for a continuous stream with the same target period.

Browser model · signed Q4.4 operand integers and 24-bit wrapping accumulation (eight fractional bits). Assumed delays: multiplier 3.1 ns, adder 1.8 ns, register overhead 0.4 ns. Slack is illustrative, not static timing analysis.

## SystemVerilog reference experiment

One input bubble is propagated. Baseline and pipelined accumulator outputs agree after one clock of alignment.

Recorded signals: Cycle, Valid, Baseline, Pipeline. The [fixed reference results](rtl-samples.csv) are independent of the browser controls.

~~~sh
iverilog -g2012 -s experiment -o reference.vvp reference.sv
vvp reference.vvp
~~~

Part of the [Semiconductors & Digital IC Design portfolio](https://github.com/Thinh-2149/Thinh-2149).

## Upstream snapshot

[pipelined-mac-timing](https://github.com/Thinh-2149/pipelined-mac-timing) at [`9d536da618c1e420c7b0333a4bbd7ad1e42d18b2`](https://github.com/Thinh-2149/pipelined-mac-timing/tree/9d536da618c1e420c7b0333a4bbd7ad1e42d18b2).
