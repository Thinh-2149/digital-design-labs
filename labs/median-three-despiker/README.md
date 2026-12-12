# Median-of-three despiker

Xếp ba mẫu unsigned và lấy trung vị. Chênh lệch hai mẫu ngoài giúp nhận diện cạnh thật.

269 checked Icarus vectors.

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; write_json netlist.json'
```

| Port | Signal |
|---|---|
| x | Trước |
| y | Giữa |
| z | Sau |
| a | Trung vị |
| b | Đổi mẫu giữa |
| c | Chênh hai đầu |
