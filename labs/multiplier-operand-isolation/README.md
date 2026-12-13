# Multiplier Operand Isolation

Replay identical operands through two multipliers. Hold the isolated inputs on idle cycles and inspect which internal nodes switch less.

[Open interactive demo](https://thinh-2149.github.io/multiplier-operand-isolation/) · [Related lab: Pipelined MAC Timing](https://github.com/Thinh-2149/pipelined-mac-timing)

## Try the demo

- **Always active** — Equal input streams yield equal toggle counts.
- **Long idle** — Holding operands across invalid cycles reduces internal transitions.
- **Alternating valid** — Valid products still agree cycle by cycle.

Browser model · bit transitions at eight explicitly modeled nodes (four partial products and four partial sums). This is a switching-activity proxy, not power or measured gate-netlist activity.

## SystemVerilog reference experiment

An isolated operand pair holds across idle edges. The two products match for every valid sample.

Recorded signals: Cycle, Valid, Raw, Isolated. The [fixed reference results](rtl-samples.csv) are independent of the browser controls.

~~~sh
iverilog -g2012 -s experiment -o reference.vvp reference.sv
vvp reference.vvp
~~~

Part of the [Semiconductors & Digital IC Design portfolio](https://github.com/Thinh-2149/Thinh-2149).

## Upstream snapshot

[multiplier-operand-isolation](https://github.com/Thinh-2149/multiplier-operand-isolation) at [`da08164026f92286ec2899ad063274dd3658360c`](https://github.com/Thinh-2149/multiplier-operand-isolation/tree/da08164026f92286ec2899ad063274dd3658360c).
