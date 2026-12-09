# SECDED Fault Matrix

Reuses the original SECDED memory. Exercise every single-bit mutation and every pair across the 13-bit stored codeword.

Original: [secded-memory @ 73f444bc85a1](https://github.com/Thinh-2149/secded-memory/tree/73f444bc85a17b55cb45b6400fe4f653774c9060).

831 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/secded-fault-matrix/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
