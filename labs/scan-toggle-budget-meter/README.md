# Scan toggle budget meter

Đếm các bit đổi giữa hai mẫu và báo vượt ngân sách chuyển mạch. Số toggle là chỉ số proxy, chưa phải công suất đo.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

278 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Mẫu trước |
| `y` | Mẫu sau |
| `z` | Ngân sách |
| `a` | Số bit đổi |
| `b` | Vượt ngưỡng |
| `c` | Mặt nạ chuyển |
