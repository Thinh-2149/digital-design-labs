# March C− fault localizer

Chạy March C− qua 8 ô nhớ. Đọc sai được đánh dấu tại đúng địa chỉ và pha.

Baseline: march-memory-test reference ran an ideal memory and checked 40 reads. This RTL implements the 80-cycle engine and adds stuck-at-0, aliased addressing and inverted-read scenarios.

## Reproduce

```sh
iverilog -g2012 -s tb -o sim.vvp rtl.sv test.sv
vvp sim.vvp
yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat'
```

320 model-checked samples in 4 scenarios. `vectors.csv` contains actual Icarus outputs. VCD times follow the testbench and do not represent silicon timing.

| Field | Signal |
|---|---|
| `x` | Loại lỗi |
| `y` | Ô tiêm lỗi |
| `z` | — |
| `a` | Địa chỉ |
| `b` | Mã thao tác |
| `c` | Lỗi tích lũy |
