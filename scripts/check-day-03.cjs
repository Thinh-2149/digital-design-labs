const fs = require('node:fs');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const preview = fs.readFileSync('site/experiments/day-03/index.html', 'utf8');
const source = preview.match(/<script>([\s\S]*?)<\/script>/)?.[1];
assert.ok(source, 'No interactive script in the approved demo');
vm.runInNewContext(source + `
  for (const op of [0, 1]) for (let a = 0; a < 16; a++) for (let b = 0; b < 16; b++) {
    const result = aluResult(a, b, op);
    assert.equal(result.y, (op ? a - b : a + b) & 15);
    assert.equal(result.overflow, result.exact < -8 || result.exact > 7);
  }
  for (let n = -4096; n <= 4096; n++) {
    assert.ok(Math.abs(quantize(n, true).out - n / 16) <= Math.abs(quantize(n, false).out - n / 16));
  }
  for (const signal of SIGNALS) for (const s of firRows(signal)) {
    assert.ok(Math.abs(s.nearest - s.ideal) <= 1/3 + 1e-12);
  }
  console.log('PASS: ALU overflow, MAC rounding and FIR reference models');
`, { assert, console }, { timeout: 6000 });
