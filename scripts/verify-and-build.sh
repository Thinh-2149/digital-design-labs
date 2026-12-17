#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
mkdir -p _site/labs build/verification
cp site/index.html _site/index.html
touch _site/.nojekyll

for lab in labs/*/; do
  slug="$(basename "$lab")"
  out="$root/build/verification/$slug"
  mkdir -p "$out" "_site/labs/$slug"
  (
    cd "$lab"
    if [[ -f day04-vectors.csv || -f day05-vectors.csv || -f day06-vectors.csv || -f day07-vectors.csv || -f day08-vectors.csv || -f day09-vectors.csv || -f day10-vectors.csv ]]; then
      expected=day04-vectors.csv
      if [[ -f day05-vectors.csv ]]; then expected=day05-vectors.csv; fi
      if [[ -f day06-vectors.csv ]]; then expected=day06-vectors.csv; fi
      if [[ -f day07-vectors.csv ]]; then expected=day07-vectors.csv; fi
      if [[ -f day08-vectors.csv ]]; then expected=day08-vectors.csv; fi
      if [[ -f day09-vectors.csv ]]; then expected=day09-vectors.csv; fi
      if [[ -f day10-vectors.csv ]]; then expected=day10-vectors.csv; fi
      mkdir -p dist
      sources=(rtl.sv)
      if [[ -f baseline.sv ]]; then sources=(baseline.sv "${sources[@]}"); fi
      iverilog -g2012 -s tb -o simulation "${sources[@]}" test.sv
      vvp simulation > "$out/simulation.log"
      grep -E "^PASS ${slug}: [0-9]+ vectors$" "$out/simulation.log"
      {
        head -n 1 "$expected"
        sed -n 's/^ROW //p' "$out/simulation.log"
      } > "$out/vectors.csv"
      diff -u "$expected" "$out/vectors.csv"
      top=lab
      if [[ "$slug" == uart-55-bit-clock || "$slug" == uart-baud-frame-matrix ]]; then top=circuit; fi
      yosys -p "read_verilog -sv ${sources[*]}; synth -top $top; check -assert; stat" | tee "$out/synthesis.log"
      test -s trace.vcd
      cp trace.vcd "$out/"
      cp site/index.html dist/index.html
    else
    case "$slug" in
      4-bit-alu)
        mkdir -p checks dist
        iverilog -g2012 -s alu4_tb -o checks/alu-test rtl/alu4.sv tb/alu4_tb.sv
        iverilog -g2012 -s presets_tb -o checks/presets-test rtl/alu4.sv tb/presets_tb.sv
        (cd checks && vvp alu-test && vvp presets-test)
        yosys -s scripts/synth.ys | tee "$out/synthesis.log"
        node scripts/build-preview.cjs --public dist/index.html
        cp checks/vectors.csv checks/presets.vcd "$out/"
        ;;
      four-lane-sorter)
        bash verify.sh
        cp build/trace.vcd build/synthesis.log build/simulation.log "$out/"
        ;;
      sigma-delta-pdm|thermometer-bubble-correction|adc-offset-calibrator|chopper-demodulator|window-peak-detector|gray-transition-validator|reset-release-synchronizer)
        mkdir -p dist
        iverilog -g2012 -s tb -o simulation rtl.sv test.sv
        vvp simulation | tee "$out/simulation.log"
        grep -Fx "PASS $slug" "$out/simulation.log"
        yosys -p 'read_verilog -sv rtl.sv; synth -top lab; check -assert; stat' | tee "$out/synthesis.log"
        test -s trace.vcd
        cp trace.vcd "$out/"
        cp site/index.html dist/index.html
        ;;
      4-bit-up-down-counter|8-bit-pwm-generator|1011-sequence-detector)
        iverilog -g2012 -s test -o simulation rtl.sv test.sv
        vvp simulation
        yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat' | tee "$out/synthesis.log"
        node -e "JSON.parse(require('fs').readFileSync('vectors.json', 'utf8'))"
        mkdir -p dist
        cp index.html vectors.json dist/
        cp trace.vcd vectors.json "$out/"
        ;;
      sram-self-test|scan-chain-registers|windowed-watchdog|matrix-keypad-scanner|quadrature-decoder|integer-square-root|run-length-encoder|dds-wave-generator|interrupt-controller|byte-copy-dma|content-addressable-memory|signed-booth-multiplier|streaming-histogram|manchester-codec|two-port-packet-switch)
        bash verify.sh
        cp build/*.log build/*.vcd build/samples.csv "$out/"
        ;;
      clock-domain-mailbox|march-memory-test|scan-fault-coverage|logic-bist-signature|ecc-memory-scrubber|multiplier-operand-isolation|pipelined-mac-timing)
        mkdir -p dist
        iverilog -g2012 -s experiment -o simulation reference.sv
        vvp simulation | tee "$out/simulation.log"
        grep -Fx CHECK_OK "$out/simulation.log"
        cp reference.vcd rtl-samples.csv "$out/"
        cp index.html rtl-samples.csv dist/
        ;;
      4-bit-cpu)
        iverilog -g2012 -s test -o simulation alu4.sv rtl.sv test.sv
        vvp simulation | tee "$out/simulation.log"
        yosys -p 'read_verilog -sv alu4.sv rtl.sv; synth -top circuit; check -assert; stat' | tee "$out/synthesis.log"
        node build.cjs
        cp trace.vcd "$out/"
        ;;
      bresenham-line-engine|two-bit-branch-predictor|triggered-logic-analyzer)
        bash verify.sh
        cp build/simulation.log build/synthesis.log build/trace.vcd build/samples.csv "$out/"
        ;;
      *)
        iverilog -g2012 -s test -o simulation rtl.sv test.sv
        vvp simulation
        yosys -p 'read_verilog -sv rtl.sv; synth -top circuit; check -assert; stat' | tee "$out/synthesis.log"
        node build.cjs
        for artifact in trace.vcd trace.tsv trace.json vectors.hex; do
          if [[ -f "$artifact" ]]; then cp "$artifact" "$out/"; fi
        done
        ;;
    esac
    fi
    test -s dist/index.html
    cp -a dist/. "$root/_site/labs/$slug/"
  ) | tee "$out/verification.log"
done
mkdir -p _site/experiments/day-03
cp site/experiments/day-03/index.html _site/experiments/day-03/index.html
node scripts/check-day-03.cjs > build/verification/day-03-model-checks.log
mkdir -p _site/experiments/rtl-mini-labs
cp site/experiments/rtl-mini-labs/index.html _site/experiments/rtl-mini-labs/index.html
mkdir -p _site/experiments/day-04
cp site/experiments/day-04/index.html _site/experiments/day-04/index.html
mkdir -p _site/experiments/day-05
cp site/experiments/day-05/index.html _site/experiments/day-05/index.html
mkdir -p _site/experiments/day-06
cp site/experiments/day-06/index.html _site/experiments/day-06/index.html
mkdir -p _site/experiments/day-07
cp site/experiments/day-07/index.html _site/experiments/day-07/index.html
mkdir -p _site/experiments/day-08
cp site/experiments/day-08/index.html _site/experiments/day-08/index.html
mkdir -p _site/experiments/day-09
cp site/experiments/day-09/index.html _site/experiments/day-09/index.html
mkdir -p _site/experiments/day-10
cp site/experiments/day-10/index.html _site/experiments/day-10/index.html

# Rerun the approved Day 14 regressions and deploy their replay gallery.
python3 verification/day-14/verify-all.py | tee build/verification/day-14.log
mkdir -p _site/experiments/day-14
cp -a site/experiments/day-14/. _site/experiments/day-14/
