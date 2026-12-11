# JTAG TAP state walk

Bước qua 16 trạng thái TAP bằng TMS. Mô phỏng capture/shift hai thanh ghi minh họa, không triển khai đầy đủ boundary scan.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

71 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | TMS |
| `y` | TDI |
| `z` | Data in |
| `a` | Trạng thái |
| `b` | Instruction shift |
| `c` | Data shift |
