# Ping-Pong Bank Controller

Keep read/write bank selections disjoint and swap ownership only after an authorized promotion and an idle reader.

89 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/ping-pong-bank-controller/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
