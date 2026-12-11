# Logic BIST Signature

Generate a deterministic pattern stream, compress the circuit responses and look for a fault that escapes the final signature.

[Open interactive demo](https://thinh-2149.github.io/logic-bist-signature/) · [Related lab: Clock-Domain Mailbox](https://github.com/Thinh-2149/clock-domain-mailbox)

## Try the demo

- **Golden signature** — The two response streams and signatures agree.
- **Detect an error** — A response error on pattern four changes the final signature.
- **Constructed alias** — The last two responses differ, yet the final four-bit signatures match.

Browser model · 4-bit PRPG and MISR, x⁴+x+1 recurrence as implemented by shift-and-feedback. Two-bit responses enter the low MISR bits. Alias mode injects a constructed pair of canceling errors.

## SystemVerilog reference experiment

Two response errors cancel in the final state of a four-bit signature register.

Recorded signals: Pattern, Golden resp., Test resp., MISR A, MISR B. The [fixed reference results](rtl-samples.csv) are independent of the browser controls.

~~~sh
iverilog -g2012 -s experiment -o reference.vvp reference.sv
vvp reference.vvp
~~~

Part of the [Semiconductors & Digital IC Design portfolio](https://github.com/Thinh-2149/Thinh-2149).


## Upstream snapshot

- Source: [logic-bist-signature](https://github.com/Thinh-2149/logic-bist-signature)
- Git snapshot: [`5b40e5199386b5f363c0b85ddc5c3d70717a5c3d`](https://github.com/Thinh-2149/logic-bist-signature/tree/5b40e5199386b5f363c0b85ddc5c3d70717a5c3d)
