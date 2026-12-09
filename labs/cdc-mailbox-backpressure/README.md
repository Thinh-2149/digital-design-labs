# CDC Mailbox Backpressure

Synthesizable toggle-handshake mailbox that holds a byte until the destination accepts it. Traffic includes source retries and destination stalls.

Original: [clock-domain-mailbox @ df28a8050e7e](https://github.com/Thinh-2149/clock-domain-mailbox/tree/df28a8050e7e3cc1bc901c905a016360e90c8af1).

441 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/cdc-mailbox-backpressure/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
