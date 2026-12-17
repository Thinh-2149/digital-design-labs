# UART · Nhận khung liền kề

Mỗi khung được đối chiếu về thứ tự byte và số lỗi stop. Ca hai khung tốt không chèn khoảng nghỉ ngoài stop bit.

[RTL gốc theo commit](https://github.com/Thinh-2149/digital-design-labs/tree/27d2310a79f98713f1e12401caec70b73bbcac35/labs/uart-8n1-transceiver)

```sh
iverilog -g2012 -s tb -o sim rtl.sv test.sv
vvp sim
```

Đã kiểm 556 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
