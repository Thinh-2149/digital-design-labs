# Branch Flush Trace

Observe real branch redirects and discarded fetches on the original pipelined CPU. Check that wrong-path instructions never retire.

Original source: https://github.com/Thinh-2149/three-stage-4-bit-cpu/tree/217f93f15ad73dd49165feae7308ce641455b08e

93 matching RTL vectors. The HTML demo replays the recorded Icarus trace.

```sh
iverilog -g2012 -s tb -o simulation baseline.sv rtl.sv test.sv
vvp simulation
```

[Interactive RTL trace](https://thinh-2149.github.io/digital-design-labs/labs/branch-flush-trace/) · [Actions artifacts](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml)
