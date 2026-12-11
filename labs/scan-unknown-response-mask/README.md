# Scan unknown-response mask

Mặt nạ X loại các kênh chưa xác định khỏi hai đường phản hồi và bộ so sánh bit.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

265 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Phản hồi chuẩn |
| `y` | Mặt nạ X |
| `z` | Phản hồi đo |
| `a` | Chuẩn sau mask |
| `b` | Đo sau mask |
| `c` | Sai khác giữ lại |
