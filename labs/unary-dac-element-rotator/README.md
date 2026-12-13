# Unary DAC element rotator

Luân phiên điểm bắt đầu của các phần tử unit DAC. Bit cao trong mã vượt 8 kích đủ tám phần tử.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; stat'
```

294 checked trace rows. `vectors.csv` stores the actual simulation results.
