# I/Q quarter-turn mixer

Xoay IQ theo bốn góc vuông bằng hoán đổi và đổi dấu. Cờ báo trường hợp −128 bị wrap khi đổi dấu.

268 checked Icarus vectors.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; write_json netlist.json'
```

| Port | Signal |
|---|---|
| x | I vào |
| y | Q vào |
| z | Pha |
| a | I ra |
| b | Q ra |
| c | Wrap |
