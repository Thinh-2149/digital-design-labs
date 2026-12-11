# SRAM spare-row remap

Hai thanh ghi sửa lỗi ánh xạ hàng bị lỗi sang hàng dự phòng. Nếu cả hai cùng khớp, hàng dự phòng 0 thắng.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

304 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Hàng yêu cầu |
| `y` | Mục sửa 0 |
| `z` | Mục sửa 1 |
| `a` | Hàng vật lý |
| `b` | Có thay thế |
| `c` | Trùng mục |
