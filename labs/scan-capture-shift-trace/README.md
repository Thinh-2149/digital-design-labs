# Scan capture / shift

Theo dõi bit rời Q0 ở cạnh clock. Capture được ưu tiên khi hai lệnh cùng bật.

Baseline: scan-chain-registers, original DUT retained in baseline.sv. The wrapper exposes the outgoing bit sampled at the edge, Q and Q0; tests cover simultaneous capture/shift and full unload.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp baseline.sv rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv baseline.sv rtl.sv; synth -top lab; check -assert; stat'
```

151 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Lệnh |
| `y` | Serial in |
| `z` | Parallel in |
| `a` | Thanh ghi |
| `b` | Bit vừa ra |
| `c` | Q0 |
