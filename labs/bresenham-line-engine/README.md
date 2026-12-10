# Bresenham Line Engine

Start presents the first pixel. Each accepted pixel advances one or both axes using twice the signed error. Coordinates hold while advance is low. The final endpoint is valid until it is consumed.

[Open the interactive demo](https://thinh-2149.github.io/digital-design-labs/labs/bresenham-line-engine/) · [GitHub Actions](https://github.com/Thinh-2149/digital-design-labs/actions/workflows/verify.yml/workflows/verify.yml)

## Circuit

```mermaid
flowchart LR
    A["Endpoint coordinates"] --> B["Delta and error registers"] --> C["Two axis decisions"] --> D["Pixel coordinate registers"]
```

## Signal interface

| Signal | Direction | Width (bits) | Meaning |
| --- | --- | --- | --- |
| `clk` | in | 1 | Rising-edge clock. |
| `reset` | in | 1 | Active-high synchronous reset. |
| `start`, `advance` | in | 1 | Load a segment or accept the current valid pixel. Start has priority. |
| `x0`, `y0`, `x1`, `y1` | in | 4 | Inclusive endpoints on a 16 × 16 grid. |
| `x`, `y` | out | 4 | Current pixel location. |
| `valid` | out | 1 | Current pixel is available. |

Clock and reset are synchronous to the rising edge. Apply reset for at least one rising edge before driving a transaction.

## Experiments and checks

- **Horizontal segment.** Plot from (2, 3) through (6, 3). Five pixels, including both endpoints.
- **Steep reverse line.** Step left and upward from (10, 13). Eight pixels reach (8, 6).
- **One-point line.** Place both endpoints on the same pixel. Exactly one pixel at (2, 3).

The interactive controls run a JavaScript model. Open **Recorded RTL samples** to inspect captured simulator output for the deployed commit. A horizontal segment emits both endpoints and three interior pixels.

## Reproduce

Install Icarus Verilog, Yosys, Node.js and Bash. From the repository root run

```sh
bash verify.sh
python3 -m http.server 8000 --directory dist
```

Open `http://localhost:8000/` to explore the locally built page. The self-checking SystemVerilog testbench stops on an incorrect result. Yosys synthesizes the top module and runs `check -assert` on its netlist. The `rtl-verification` artifact includes the VCD waveform, CSV and JSON samples, simulation and synthesis logs, and the synthesized JSON netlist. The final Actions job opens the deployed revision at 390 px, runs all three browser scenarios and validates the source link and recorded samples.
