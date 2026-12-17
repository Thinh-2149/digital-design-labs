# UART · Lọc start giả

Ba xung thấp ngắn bị loại. Khung A6 hợp lệ tiếp theo vẫn nhận được.

[RTL gốc theo commit](https://github.com/Thinh-2149/digital-design-labs/tree/27d2310a79f98713f1e12401caec70b73bbcac35/labs/uart-8n1-transceiver)

```sh
iverilog -g2012 -s tb -o sim rtl.sv test.sv
vvp sim
```

Đã kiểm 342 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
