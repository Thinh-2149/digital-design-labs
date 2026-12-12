# Iterative Euclid GCD

Một thanh ghi lớn hơn được giảm dần bằng phép trừ. Start trong lúc Busy bị bỏ qua.

354 checked Icarus vectors.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; write_json netlist.json'
```

| Port | Signal |
|---|---|
| x | X |
| y | Y |
| z | Start |
| a | GCD |
| b | Busy |
| c | Done |
