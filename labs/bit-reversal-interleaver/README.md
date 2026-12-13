# Bit-reversal interleaver

Hoán vị các vị trí bit theo đảo bốn bit địa chỉ. Áp dụng hai lần khôi phục thứ tự gốc.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; stat'
```

275 checked trace rows. `vectors.csv` stores the actual simulation results.
