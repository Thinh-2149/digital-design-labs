# TMR disagreement voter

Ba bản sao được bỏ phiếu theo từng bit. Mặt nạ bất đồng giữ lại bằng chứng dù đầu ra đã được sửa.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

276 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Bản sao A |
| `y` | Bản sao B |
| `z` | Bản sao C |
| `a` | Đa số |
| `b` | Bất đồng |
| `c` | Lệch đa số |
