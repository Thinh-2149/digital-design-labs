# UART baud frame matrix

Đưa waveform độc lập vào RX có divisor 8 và kiểm điểm lấy mẫu. Baud lệch có thể làm sai byte hoặc báo lỗi stop.

Upstream: [uart-8n1-transceiver](https://github.com/Thinh-2149/uart-8n1-transceiver/tree/74eb1b6b1cca5c644ed0a445e6c340760eb69d85). This package adds a standalone regression.

## Kiểm thử

```sh
iverilog -g2012 -s tb -o simulation rtl.sv test.sv
vvp simulation
yosys -p 'read_verilog -sv rtl.sv; synth -top circuit -noabc; check -assert; stat'
```

384 checked trace rows. `vectors.csv` stores the actual simulation results.
