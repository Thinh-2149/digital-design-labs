# Register Forwarding Selector

Resolve competing producer values, with priority for the youngest matching producer. A read of register zero stays zero.

112 matching RTL vectors. The HTML demo replays the recorded Icarus trace.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/register-forwarding-selector/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
