# BIST signature comparator

So hai chữ ký MISR theo từng clock. Hai lần tiêm lỗi có thể làm chữ ký cuối trùng lại.

Baseline: logic-bist-signature reference exhibited aliasing in a testbench. This RTL synthesizes two running signatures, PRPG and a full-cycle mismatch signal, with a clean control and separate single/dual fault replays.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

36 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Cycle tiêm A |
| `y` | Mặt nạ A |
| `z` | Cycle tiêm B |
| `a` | MISR chuẩn |
| `b` | MISR đo |
| `c` | Khác nhau |
