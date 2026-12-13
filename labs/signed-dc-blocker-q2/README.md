# Signed DC blocker Q2

Lọc sai phân rồi hồi tiếp hệ số xấp xỉ 3/4 bằng dịch phải số học. Dữ liệu hiển thị là số nguyên có dấu.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top lab -noabc; check -assert; stat'
```

336 checked trace rows. `vectors.csv` stores the actual simulation results.
