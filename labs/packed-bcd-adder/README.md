# Packed BCD adder

Cộng hai số BCD hai chữ số với carry-in, hiệu chỉnh +6 tương đương ở từng nibble và phát hiện digit không hợp lệ.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; stat'
```

366 checked trace rows. `vectors.csv` stores the actual simulation results.
