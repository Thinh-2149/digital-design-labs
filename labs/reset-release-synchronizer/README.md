# Reset Release Synchronizer

Assertion clears both stages asynchronously. Deassertion propagates through two rising edges; the model resolves logic levels and does not simulate metastability.

Run from this lab directory:

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/reset-release-synchronizer/) · [Lab gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)
