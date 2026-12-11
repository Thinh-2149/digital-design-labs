# Dual-rail code checker

Phân loại 10/01 hợp lệ, 00 spacer và 11 lỗi trên các rail đang được bật.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

266 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Rail P |
| `y` | Rail N |
| `z` | Mặt nạ bật |
| `a` | Bit dữ liệu |
| `b` | Rail không mã hóa |
| `c` | Cả hai đều 1 |
