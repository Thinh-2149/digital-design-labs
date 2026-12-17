# Logic Analyzer · Cửa sổ vòng

Buộc con trỏ vòng, bỏ qua các clock mất sample enable và kiểm đủ 16 mẫu theo thứ tự.

[RTL gốc theo commit](https://github.com/Thinh-2149/digital-design-labs/tree/27d2310a79f98713f1e12401caec70b73bbcac35/labs/triggered-logic-analyzer)

```sh
iverilog -g2012 -s tb -o sim rtl.sv test.sv
vvp sim
```

Đã kiểm 168 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
