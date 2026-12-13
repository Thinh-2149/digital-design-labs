# One’s-complement checksum fold

Gấp carry về LSB rồi đảo các bit. Toán hạng thứ hai là byte Z lặp hai lần.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; stat'
```

262 checked trace rows. `vectors.csv` stores the actual simulation results.
