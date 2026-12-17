# Kiểm thử RTL · 17/12/2026

[Mở bộ demo đã duyệt](https://thinh-2149.github.io/digital-design-labs/experiments/day-14/). Mười gói gồm 4 SPI Hub, 2 UART, 2 FIFO và 2 Logic Analyzer.
Đã chạy 30 ca và xuất 1.364 dòng trace Icarus Verilog. Bài SPI Hub và FIFO hai clock là kiểm thử RTL mô phỏng. Báo cáo chưa có phép đo trên board hoặc đánh giá metastability.

Mỗi bài có RTL tại commit nguồn, testbench, CSV và lệnh tạo lại log, VCD. Xem README của bài để chạy độc lập. Dùng `python verify-all.py` từ thư mục này với Icarus Verilog và vvp trên PATH để tái lập cả mười bài.
