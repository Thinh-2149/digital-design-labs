# 16-bit leading-zero priority

Dò bit 1 cao nhất. Zero có sentinel riêng và số lượng leading zeros bằng 16.

275 checked Icarus vectors.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; write_json netlist.json'
```

| Port | Signal |
|---|---|
| x | Byte cao |
| y | Byte thấp |
| z | — |
| a | Leading zeros |
| b | Zero |
| c | Bit cao nhất |
