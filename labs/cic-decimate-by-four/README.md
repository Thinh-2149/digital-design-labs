# CIC decimate by four

Tích phân và comb cho dữ liệu unsigned. Bốn mẫu hợp lệ tạo một đầu ra; mẫu bị stall không tăng pha.

320 checked Icarus vectors.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; write_json netlist.json'
```

| Port | Signal |
|---|---|
| x | Mẫu ADC |
| y | Enable |
| z | — |
| a | Tổng thấp |
| b | Tổng cao |
| c | Valid |
