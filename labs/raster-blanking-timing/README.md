# Raster Blanking Timing

A small 12×8 teaching raster with visible pixels, blanking intervals and horizontal/vertical sync. The grid replays a simulation trace.

309 matching RTL vectors. The HTML demo replays the recorded Icarus trace.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/raster-blanking-timing/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
