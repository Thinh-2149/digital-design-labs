# Staged Word Commit Buffer

Stage one candidate word. Commit publishes it only if the output slot can drain; drop removes the candidate without exposing it.

88 self-checking vectors. The recorded trace is from Icarus Verilog.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/staged-word-commit-buffer/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
