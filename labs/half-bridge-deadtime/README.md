# Half-bridge dead-time interlock

Hai cổng điều khiển high/low dùng khoảng tắt trước khi đổi phía; yêu cầu 11 không bật hai cổng.

39 checked Icarus vectors.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; write_json netlist.json'
```

| Port | Signal |
|---|---|
| x | Lệnh |
| y | Dead time |
| z | — |
| a | High gate |
| b | Low gate |
| c | Đếm tắt |
