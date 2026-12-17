# SPI Hub · Giải mã APB

Ba địa chỉ ngoài bản đồ báo lỗi ở pha access. Ca ghi sai địa chỉ không đổi chu kỳ.

[RTL gốc theo commit](https://github.com/Thinh-2149/spi-sensor-telemetry-hub/tree/90cab07ae99101a41ccef3553bc0b4eda6edca78)

```sh
iverilog -g2012 -s tb -o sim rtl.sv spi_master.sv sync_fifo.sv uart_8n1.sv test.sv
vvp sim
```

Đã kiểm 12 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
