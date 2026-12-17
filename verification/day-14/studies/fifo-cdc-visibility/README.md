# FIFO hai clock · Độ trễ đồng bộ

Theo dõi Gray qua hai tầng đồng bộ. Đọc chỉ bắt đầu sau khi empty nhả.

[RTL gốc theo commit](https://github.com/Thinh-2149/digital-design-labs/tree/27d2310a79f98713f1e12401caec70b73bbcac35/labs/dual-clock-fifo)

```sh
iverilog -g2012 -s tb -o sim rtl.sv test.sv
vvp sim
```

Đã kiểm 36 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
