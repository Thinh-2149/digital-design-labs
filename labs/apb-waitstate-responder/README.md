# APB Wait-State Responder

Latch a configured wait count at SETUP and emit an access completion pulse once. This lab covers phase timing for a peripheral shim.

24 self-checking vectors across 3 scenarios. The interactive trace and vectors.csv come from Icarus Verilog output.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/apb-waitstate-responder/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
