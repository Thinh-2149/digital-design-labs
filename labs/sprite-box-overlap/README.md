# Sprite Box Overlap

Evaluate half-open sprite bounds. Highlight the intersecting pixel area, keeping edge contact distinct from nonzero overlap.

132 matching RTL vectors. The HTML demo replays the recorded Icarus trace.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/sprite-box-overlap/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
