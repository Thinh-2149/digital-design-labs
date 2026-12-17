# Logic Analyzer · Chốt kênh và cạnh

Đổi kênh và cạnh ngay sau khi arm. Mạch vẫn kích theo kênh và cạnh đã chốt.

[RTL gốc theo commit](https://github.com/Thinh-2149/digital-design-labs/tree/27d2310a79f98713f1e12401caec70b73bbcac35/labs/triggered-logic-analyzer)

```sh
iverilog -g2012 -s tb -o sim rtl.sv test.sv
vvp sim
```

Đã kiểm 102 dòng trace trong ba ca. Đối chiếu `vectors.csv`, `simulation.log` và `trace.vcd`.
