# Fractional pulse accumulator

Khối tích lũy modulo 256 phát tick qua carry. Đây là pulse-enable fraction, không tạo clock PLL.

368 checked Icarus vectors.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; write_json netlist.json'
```

| Port | Signal |
|---|---|
| x | Bước pha |
| y | Enable |
| z | — |
| a | Residue |
| b | Carry tick |
| c | Enable out |
