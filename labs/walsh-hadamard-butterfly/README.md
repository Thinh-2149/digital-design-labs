# Walsh–Hadamard butterfly

Tạo tổng và hiệu có dấu 9 bit cho một tầng biến đổi Walsh–Hadamard.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; stat'
```

262 checked trace rows. `vectors.csv` stores the actual simulation results.
