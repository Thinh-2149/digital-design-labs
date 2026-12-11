# IJTAG segment path model

Điều khiển hai segment lồng nhau. B chỉ có thể vào đường scan khi A được mở. Đây là mô hình định tuyến, chưa phải IP IEEE 1687 đầy đủ.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

192 model-checked samples in 3 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Yêu cầu mở |
| `y` | Dữ liệu A |
| `z` | Overlay B |
| `a` | Payload đường scan |
| `b` | Chiều dài |
| `c` | Các segment đang nối |
