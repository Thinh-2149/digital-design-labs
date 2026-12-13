# Fractional-delay interpolator

Nội suy hai mẫu theo pha Q0.8, giữ riêng phần nguyên và phần dư.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; stat'
```

304 checked trace rows. `vectors.csv` stores the actual simulation results.
