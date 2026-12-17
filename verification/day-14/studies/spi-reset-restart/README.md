# SPI Hub · Reset và lấy mẫu lại

Reset khi SPI bận, UART bận hoặc FIFO có dữ liệu. Sample đầu tiên khởi động lại sau 56 clock.

[RTL gốc theo commit](https://github.com/Thinh-2149/spi-sensor-telemetry-hub/tree/90cab07ae99101a41ccef3553bc0b4eda6edca78)

```sh
iverilog -g2012 -s tb -o sim rtl.sv spi_master.sv sync_fifo.sv uart_8n1.sv test.sv
vvp sim
```

Đã kiểm 12 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
