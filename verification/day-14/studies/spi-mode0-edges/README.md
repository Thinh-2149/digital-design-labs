# SPI Hub · Cạnh lấy mẫu Mode 0

MISO được đọc ở cạnh lên, MSB trước. CS nhả và DONE bật sau tám bit.

[RTL gốc theo commit](https://github.com/Thinh-2149/spi-sensor-telemetry-hub/tree/90cab07ae99101a41ccef3553bc0b4eda6edca78)

```sh
iverilog -g2012 -s tb -o sim rtl.sv spi_master.sv sync_fifo.sv uart_8n1.sv test.sv
vvp sim
```

Đã kiểm 51 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
