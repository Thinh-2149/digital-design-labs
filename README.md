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
