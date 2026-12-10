# Cache Line Replacement Trace

Instrument the original four-line, four-byte direct-mapped cache. Report cold misses, conflict misses and hits.

Original source: https://github.com/Thinh-2149/direct-mapped-read-cache/tree/9331aaae9d881100aab15fb604c84a327324f1b6

106 matching RTL vectors. The HTML demo replays the recorded Icarus trace.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/cache-replacement-trace/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
