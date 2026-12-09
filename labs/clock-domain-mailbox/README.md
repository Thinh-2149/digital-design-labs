# Clock-Domain Mailbox

Follow a stable data word across two unrelated clock domains. The source retries while busy and the destination copies each accepted word once.

[Open interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/clock-domain-mailbox/) · [Related lab: Logic BIST Signature](https://github.com/Thinh-2149/logic-bist-signature)

## Try the demo

- **Fast source** — The slower destination holds the source busy between accepted writes.
- **Fast destination** — Observe a shorter destination-side wait for each word.
- **Back-to-back offers** — Five accepted words eventually appear once each and in order.

Browser model · two-stage toggle synchronization in each direction, two independent clocks and coordinated reset. The model shows protocol timing, not metastability probability.

## SystemVerilog reference experiment

Two independent clocks, two synchronization stages and a stable word transferred exactly once.

Recorded signals: Sample, Request, Ack, Received. The [fixed reference results](rtl-samples.csv) are independent of the browser controls.

~~~sh
iverilog -g2012 -s experiment -o reference.vvp reference.sv
vvp reference.vvp
~~~

Part of the [Semiconductors & Digital IC Design portfolio](https://github.com/Thinh-2149/Thinh-2149).
