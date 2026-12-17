# FIFO đồng bộ · Đọc và ghi cùng clock

Đọc và ghi đồng thời ở ba mức bắt đầu. Scoreboard kiểm thứ tự, read-valid, count, full và empty.

[RTL gốc theo commit](https://github.com/Thinh-2149/digital-design-labs/tree/27d2310a79f98713f1e12401caec70b73bbcac35/labs/8-entry-sync-fifo)

```sh
iverilog -g2012 -s tb -o sim rtl.sv test.sv
vvp sim
```

Đã kiểm 76 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
