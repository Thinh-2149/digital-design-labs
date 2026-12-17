# Digital Design Labs

A consolidated collection of reproducible SystemVerilog experiments. The first batch covers arithmetic and digital signal processing.

[Lab portal](https://thinh-2149.github.io/digital-design-labs/) · [Verification](../../actions/workflows/verify.yml) · [Consolidation tracker](https://github.com/Thinh-2149/semiconductor-labs/issues/2)

[Day 3 interactive experiments](https://thinh-2149.github.io/digital-design-labs/experiments/day-03/) cover signed overflow, MAC quantization and FIR error. These design experiments show reference-model results and link to the existing RTL implementations.

| Lab | RTL and testbench | Interactive demo |
| --- | --- | --- |
| 4-Bit ALU Signal Lab | [Source](labs/4-bit-alu) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-alu/) |
| 8-Bit Binary-to-BCD Converter | [Source](labs/binary-to-bcd-converter) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/binary-to-bcd-converter/) |
| 4-Bit Unsigned Array Multiplier | [Source](labs/4-bit-array-multiplier) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-array-multiplier/) |
| 8-Bit Unsigned Restoring Divider | [Source](labs/8-bit-restoring-divider) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/8-bit-restoring-divider/) |
| 3-Tap Moving-Average FIR Filter | [Source](labs/3-tap-fir-filter) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/3-tap-fir-filter/) |
| Fixed-Point MAC | [Source](labs/fixed-point-mac) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/fixed-point-mac/) |
| Four-Lane Sorting Network | [Source](labs/four-lane-sorter) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/four-lane-sorter/) |

GitHub Actions builds the demos from simulation data. Each lab's SOURCE.md records the original repository and imported commit.

## Mixed-signal and control RTL labs

[Open the seven-demo gallery](https://thinh-2149.github.io/digital-design-labs/experiments/rtl-mini-labs/)

| Lab | Source and testbench | Demo |
| --- | --- | --- |
| Sigma–Delta Pulse Density | [Source](labs/sigma-delta-pdm) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/sigma-delta-pdm/) |
| Thermometer Bubble Correction | [Source](labs/thermometer-bubble-correction) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/thermometer-bubble-correction/) |
| ADC Offset Calibrator | [Source](labs/adc-offset-calibrator) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/adc-offset-calibrator/) |
| Chopper Demodulator | [Source](labs/chopper-demodulator) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/chopper-demodulator/) |
| Window Peak Detector | [Source](labs/window-peak-detector) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/window-peak-detector/) |
| Gray Transition Validator | [Source](labs/gray-transition-validator) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/gray-transition-validator/) |
| Reset Release Synchronizer | [Source](labs/reset-release-synchronizer) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/reset-release-synchronizer/) |

Each lab runs separately under Icarus Verilog and Yosys. The demos are interactive reference models. GitHub Actions archives simulation logs, synthesis reports and VCD traces.

## Timing and control labs

| Lab | Source and testbench | Demo |
| --- | --- | --- |
| 4-Bit Up/Down Counter | [Source](labs/4-bit-up-down-counter) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-up-down-counter/) |
| 8-Bit PWM Generator | [Source](labs/8-bit-pwm-generator) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/8-bit-pwm-generator/) |
| 1011 Sequence Detector | [Source](labs/1011-sequence-detector) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/1011-sequence-detector/) |
| Switch Debouncer | [Source](labs/switch-debouncer) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/switch-debouncer/) |
| 4-Bit LFSR | [Source](labs/4-bit-lfsr) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-lfsr/) |
| Traffic Light Controller | [Source](labs/traffic-light-controller) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/traffic-light-controller/) |
| Capture/Compare Timer | [Source](labs/capture-compare-timer) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/capture-compare-timer/) |

## Day 4 · Control RTL

[Open all ten verified demos](https://thinh-2149.github.io/digital-design-labs/experiments/day-04/)

| Lab | Type | Source | Demo |
| --- | --- | --- | --- |
| Sequence FSM Abort | Upgrade | [Source](labs/sequence-fsm-abort) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/sequence-fsm-abort/) |
| Debounce Latency Meter | Upgrade | [Source](labs/debounce-latency-meter) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/debounce-latency-meter/) |
| Frame-Buffered PWM | Upgrade | [Source](labs/pwm-frame-buffer) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/pwm-frame-buffer/) |
| Prescaled Event Counter | New lab | [Source](labs/prescaled-event-counter) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/prescaled-event-counter/) |
| Minimum Pulse Width Checker | New lab | [Source](labs/minimum-pulse-width-checker) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/minimum-pulse-width-checker/) |
| Retriggerable Pulse Extender | New lab | [Source](labs/retriggerable-pulse-extender) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/retriggerable-pulse-extender/) |
| Programmable Burst Sequencer | New lab | [Source](labs/programmable-burst-sequencer) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/programmable-burst-sequencer/) |
| Sticky Event Latch Bank | New lab | [Source](labs/sticky-event-latch-bank) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/sticky-event-latch-bank/) |
| One-Hot State Monitor | New lab | [Source](labs/onehot-state-monitor) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/onehot-state-monitor/) |
| Clock Gate Enable Latch | New lab | [Source](labs/clock-gate-enable-latch) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/clock-gate-enable-latch/) |

## Serial interfaces and bus control

| Lab | RTL source and testbench | Interactive demo |
| --- | --- | --- |
| UART 8N1 Transceiver | [Source](labs/uart-8n1-transceiver) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/uart-8n1-transceiver/) |
| SPI Mode 0 Master | [Source](labs/spi-mode-0-master) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/spi-mode-0-master/) |
| Round-Robin Arbiter | [Source](labs/round-robin-arbiter) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/round-robin-arbiter/) |
| CRC-8/SMBus | [Source](labs/crc8-smbus) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/crc8-smbus/) |
| Ready/Valid Buffer | [Source](labs/ready-valid-buffer) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/ready-valid-buffer/) |
| APB Peripheral Registers | [Source](labs/apb-peripheral-registers) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/apb-peripheral-registers/) |
| I²C Register Controller | [Source](labs/i2c-register-controller) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/i2c-register-controller/) |

## Day 5 · Serial and Bus RTL

[Open all ten trace demos](https://thinh-2149.github.io/digital-design-labs/experiments/day-05/)

| Lab | Type | Source | Demo |
| --- | --- | --- | --- |
| SPI Mode 0 Timing Divider | Upgrade | [Source](labs/spi-mode0-timing-divider/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/spi-mode0-timing-divider/) |
| UART Framing Inspector | Upgrade | [Source](labs/uart-framing-inspector/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/uart-framing-inspector/) |
| Ready/Valid Stall Observer | Upgrade | [Source](labs/ready-valid-stall-observer/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/ready-valid-stall-observer/) |
| UART Break Detector | New lab | [Source](labs/uart-break-detector/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/uart-break-detector/) |
| SPI Chip Select Guard | New lab | [Source](labs/spi-chip-select-guard/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/spi-chip-select-guard/) |
| Stream Credit Ledger | New lab | [Source](labs/stream-credit-ledger/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/stream-credit-ledger/) |
| I²C Bus Clear Sequencer | New lab | [Source](labs/i2c-bus-clear-sequencer/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/i2c-bus-clear-sequencer/) |
| APB Wait-State Responder | New lab | [Source](labs/apb-waitstate-responder/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/apb-waitstate-responder/) |
| Byte Strobe Merge | New lab | [Source](labs/byte-strobe-merge/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/byte-strobe-merge/) |
| Stream Byte Gearbox | New lab | [Source](labs/stream-byte-gearbox/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/stream-byte-gearbox/) |

## Memory and clock-domain crossing

| Lab | Source | Demo |
| --- | --- | --- |
| Single-Port RAM | [Source](labs/single-port-ram-16x8) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/single-port-ram-16x8/) |
| Eight-Entry Synchronous FIFO | [Source](labs/8-entry-sync-fifo) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/8-entry-sync-fifo/) |
| Gray Code Codec | [Source](labs/gray-code-codec) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/gray-code-codec/) |
| Hamming (7,4) Codec | [Source](labs/hamming-7-4-codec) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/hamming-7-4-codec/) |
| SECDED Memory | [Source](labs/secded-memory) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/secded-memory/) |
| Dual-Clock FIFO | [Source](labs/dual-clock-fifo) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/dual-clock-fifo/) |
| Clock-Domain Mailbox Reference | [Source](labs/clock-domain-mailbox) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/clock-domain-mailbox/) |

## Day 6 · Memory and CDC

[Open all ten trace demos](https://thinh-2149.github.io/digital-design-labs/experiments/day-06/)

| Lab | Type | Source | Demo |
| --- | --- | --- | --- |
| Dual-Clock FIFO Ratio Lab | Upgrade | [Source](labs/dual-clock-fifo-ratio-lab/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/dual-clock-fifo-ratio-lab/) |
| SECDED Fault Matrix | Upgrade | [Source](labs/secded-fault-matrix/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/secded-fault-matrix/) |
| CDC Mailbox Backpressure | Upgrade | [Source](labs/cdc-mailbox-backpressure/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/cdc-mailbox-backpressure/) |
| FIFO Watermark Monitor | New lab | [Source](labs/sync-fifo-watermark/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/sync-fifo-watermark/) |
| Write-First Dual-Port RAM | New lab | [Source](labs/dual-port-write-first-ram/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/dual-port-write-first-ram/) |
| CDC Pulse Toggle Bridge | New lab | [Source](labs/cdc-pulse-toggle-bridge/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/cdc-pulse-toggle-bridge/) |
| Staged Word Commit Buffer | New lab | [Source](labs/staged-word-commit-buffer/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/staged-word-commit-buffer/) |
| Memory Byte-Lane Parity | New lab | [Source](labs/memory-byte-lane-parity/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/memory-byte-lane-parity/) |
| RAM Read Latency Adapter | New lab | [Source](labs/ram-read-latency-adapter/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/ram-read-latency-adapter/) |
| Ping-Pong Bank Controller | New lab | [Source](labs/ping-pong-bank-controller/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/ping-pong-bank-controller/) |

## Processor, cache and video foundations

| Lab | Source | Demo |
| --- | --- | --- |
| 4-bit CPU | [Source](labs/4-bit-cpu) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/4-bit-cpu/) |
| Three-Stage 4-bit CPU | [Source](labs/three-stage-4-bit-cpu) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/three-stage-4-bit-cpu/) |
| Direct-Mapped Read Cache | [Source](labs/direct-mapped-read-cache) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/direct-mapped-read-cache/) |
| Tile Video Controller | [Source](labs/tile-video-controller) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/tile-video-controller/) |
| Bresenham Line Engine | [Source](labs/bresenham-line-engine) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/bresenham-line-engine/) |
| Two-Bit Branch Predictor | [Source](labs/two-bit-branch-predictor) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/two-bit-branch-predictor/) |
| Triggered Logic Analyzer | [Source](labs/triggered-logic-analyzer) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/triggered-logic-analyzer/) |

## Day 7 · CPU, Cache and Video

[Open all ten trace demos](https://thinh-2149.github.io/digital-design-labs/experiments/day-07/)

| Lab | Type | Source | Demo |
| --- | --- | --- | --- |
| CPU Retirement Trace | Upgrade | [Source](labs/cpu-retirement-trace/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/cpu-retirement-trace/) |
| Branch Flush Trace | Upgrade | [Source](labs/branch-flush-trace/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/branch-flush-trace/) |
| Cache Line Replacement Trace | Upgrade | [Source](labs/cache-replacement-trace/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/cache-replacement-trace/) |
| Register Forwarding Selector | New lab | [Source](labs/register-forwarding-selector/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/register-forwarding-selector/) |
| Load-Use Interlock | New lab | [Source](labs/load-use-interlock/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/load-use-interlock/) |
| Return Address Stack | New lab | [Source](labs/return-address-stack/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/return-address-stack/) |
| Instruction Immediate Decoder | New lab | [Source](labs/instruction-immediate-decoder/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/instruction-immediate-decoder/) |
| Raster Blanking Timing | New lab | [Source](labs/raster-blanking-timing/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/raster-blanking-timing/) |
| Sprite Box Overlap | New lab | [Source](labs/sprite-box-overlap/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/sprite-box-overlap/) |
| Scanline Span Clipper | New lab | [Source](labs/scanline-span-clipper/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/scanline-span-clipper/) |

## Day 8 · Legacy DFT and reliability migration

- [ecc-memory-scrubber](labs/ecc-memory-scrubber/) · [upstream snapshot](https://github.com/Thinh-2149/ecc-memory-scrubber/tree/c4e567c493c51833e266eabbd648ce533a56a4f1)
- [logic-bist-signature](labs/logic-bist-signature/) · [upstream snapshot](https://github.com/Thinh-2149/logic-bist-signature/tree/5b40e5199386b5f363c0b85ddc5c3d70717a5c3d)
- [march-memory-test](labs/march-memory-test/) · [upstream snapshot](https://github.com/Thinh-2149/march-memory-test/tree/300dd0dc165a6fe6ac0b3a070a7af6bce27dadd5)
- [scan-chain-registers](labs/scan-chain-registers/) · [upstream snapshot](https://github.com/Thinh-2149/scan-chain-registers/tree/a28166993edceb1716eb1d7558f8c791d0dfc89b)
- [scan-fault-coverage](labs/scan-fault-coverage/) · [upstream snapshot](https://github.com/Thinh-2149/scan-fault-coverage/tree/d6ddf2562c94911cc0e6277e793508572b7f97d5)
- [sram-self-test](labs/sram-self-test/) · [upstream snapshot](https://github.com/Thinh-2149/sram-self-test/tree/61475b60012adc900d6763308b80425a4ec52729)
- [windowed-watchdog](labs/windowed-watchdog/) · [upstream snapshot](https://github.com/Thinh-2149/windowed-watchdog/tree/d4ac20ff89b836568ae7dd16351874972efad548)

## Day 8 · Design for Test

[Interactive DFT gallery](https://thinh-2149.github.io/digital-design-labs/experiments/day-08/)

| Lab | Type | Source | Demo |
|---|---|---|---|
| Scan capture / shift | Upgrade | [Source](labs/scan-capture-shift-trace/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/scan-capture-shift-trace/) |
| March C− fault localizer | Upgrade | [Source](labs/march-fault-localizer/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/march-fault-localizer/) |
| BIST signature comparator | Upgrade | [Source](labs/bist-signature-comparator/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/bist-signature-comparator/) |
| SRAM spare-row remap | New lab | [Source](labs/sram-spare-row-remap/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/sram-spare-row-remap/) |
| TMR disagreement voter | New lab | [Source](labs/tmr-disagreement-voter/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/tmr-disagreement-voter/) |
| Dual-rail code checker | New lab | [Source](labs/dual-rail-code-checker/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/dual-rail-code-checker/) |
| Scan unknown-response mask | New lab | [Source](labs/scan-unknown-response-mask/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/scan-unknown-response-mask/) |
| IJTAG segment path model | New lab | [Source](labs/ijtag-segment-path-model/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/ijtag-segment-path-model/) |
| JTAG TAP state walk | New lab | [Source](labs/jtag-tap-state-walk/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/jtag-tap-state-walk/) |
| Scan toggle budget meter | New lab | [Source](labs/scan-toggle-budget-meter/) | [Demo](https://thinh-2149.github.io/digital-design-labs/labs/scan-toggle-budget-meter/) |

## Day 9 · Legacy RTL

- Upstream [matrix-keypad-scanner](https://github.com/Thinh-2149/matrix-keypad-scanner) at [`61ae67f80efae6f37e36fdb04fcbe1b089cbd8e4`](https://github.com/Thinh-2149/matrix-keypad-scanner/tree/61ae67f80efae6f37e36fdb04fcbe1b089cbd8e4).
- Upstream [quadrature-decoder](https://github.com/Thinh-2149/quadrature-decoder) at [`a1db9fd093effe40e7d700dd710bdfff268be43a`](https://github.com/Thinh-2149/quadrature-decoder/tree/a1db9fd093effe40e7d700dd710bdfff268be43a).
- Upstream [integer-square-root](https://github.com/Thinh-2149/integer-square-root) at [`292fb7c7b474d9c8b6800daf474fa982e66e26b0`](https://github.com/Thinh-2149/integer-square-root/tree/292fb7c7b474d9c8b6800daf474fa982e66e26b0).
- Upstream [run-length-encoder](https://github.com/Thinh-2149/run-length-encoder) at [`d5a423913f5aa58cc1cc1651a25d73d96a346624`](https://github.com/Thinh-2149/run-length-encoder/tree/d5a423913f5aa58cc1cc1651a25d73d96a346624).
- Upstream [dds-wave-generator](https://github.com/Thinh-2149/dds-wave-generator) at [`53c4888a6c2b7bb30a1f7699416c1e8761c15045`](https://github.com/Thinh-2149/dds-wave-generator/tree/53c4888a6c2b7bb30a1f7699416c1e8761c15045).
- Upstream [interrupt-controller](https://github.com/Thinh-2149/interrupt-controller) at [`ad79cc99e6e12f1bd21b0d1d8ed8eceaea588b0f`](https://github.com/Thinh-2149/interrupt-controller/tree/ad79cc99e6e12f1bd21b0d1d8ed8eceaea588b0f).
- Upstream [byte-copy-dma](https://github.com/Thinh-2149/byte-copy-dma) at [`bf2b9c01bbacea7f5efb87e96f2df9f7fe0d871e`](https://github.com/Thinh-2149/byte-copy-dma/tree/bf2b9c01bbacea7f5efb87e96f2df9f7fe0d871e).

## Day 9 · ALU and RTL

[Explore all ten labs](https://thinh-2149.github.io/digital-design-labs/experiments/day-09/)

## Day 10 · Legacy RTL

- [content-addressable-memory](https://github.com/Thinh-2149/content-addressable-memory) at [`2b63c024280db5faa4ee28b6f6e65ab749d50bd7`](https://github.com/Thinh-2149/content-addressable-memory/tree/2b63c024280db5faa4ee28b6f6e65ab749d50bd7).
- [signed-booth-multiplier](https://github.com/Thinh-2149/signed-booth-multiplier) at [`c34ed3a0592af0cd7d4e9791526b17918bc6847a`](https://github.com/Thinh-2149/signed-booth-multiplier/tree/c34ed3a0592af0cd7d4e9791526b17918bc6847a).
- [streaming-histogram](https://github.com/Thinh-2149/streaming-histogram) at [`8945d4a61dc2d91f19c67e64fac780b0f861f95f`](https://github.com/Thinh-2149/streaming-histogram/tree/8945d4a61dc2d91f19c67e64fac780b0f861f95f).
- [manchester-codec](https://github.com/Thinh-2149/manchester-codec) at [`4caf7409c6d9dbc7616171f938ab9333e992409b`](https://github.com/Thinh-2149/manchester-codec/tree/4caf7409c6d9dbc7616171f938ab9333e992409b).
- [two-port-packet-switch](https://github.com/Thinh-2149/two-port-packet-switch) at [`caf3339d2d96d13d301b16e116f547c21ae8acc7`](https://github.com/Thinh-2149/two-port-packet-switch/tree/caf3339d2d96d13d301b16e116f547c21ae8acc7).
- [multiplier-operand-isolation](https://github.com/Thinh-2149/multiplier-operand-isolation) at [`da08164026f92286ec2899ad063274dd3658360c`](https://github.com/Thinh-2149/multiplier-operand-isolation/tree/da08164026f92286ec2899ad063274dd3658360c).
- [pipelined-mac-timing](https://github.com/Thinh-2149/pipelined-mac-timing) at [`9d536da618c1e420c7b0333a4bbd7ad1e42d18b2`](https://github.com/Thinh-2149/pipelined-mac-timing/tree/9d536da618c1e420c7b0333a4bbd7ad1e42d18b2).

## Day 10 · Peripherals and RTL

[Ten interactive demos](https://thinh-2149.github.io/digital-design-labs/experiments/day-10/)

## Day 14 · Verification

[Explore ten interactive RTL regressions](https://thinh-2149.github.io/digital-design-labs/experiments/day-14/) · [Run the testbenches](verification/day-14/)
