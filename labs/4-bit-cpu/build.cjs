const assert = require('node:assert/strict');
const fs = require('node:fs');

const rows = JSON.parse(fs.readFileSync('vectors.json','utf8'));
const programs = [
  { name: 'Arithmetic wraparound', rom:[0x0e,0x15,0x24,0xf0] },
  { name: 'Countdown loop', rom:[0x03,0x21,0x45,0x31,0xf0,0xf0] },
  { name: 'Taken branch and invalid opcode', rom:[0x00,0x44,0x07,0xf0,0x35,0x80] }
];
assert.deepEqual(programs.map((_,index) => rows.filter(row => row[0] === index).length), [6,12,6]);
for (const [index, program] of programs.entries()) {
  let state = [0,0,0];
  program.trace = rows.filter(row => row[0] === index);
  for (const [,oldPc,oldAcc,oldHalt,instruction,enabled,pc,acc,zero,halted] of program.trace) {
    assert.deepEqual([oldPc,oldAcc,oldHalt],state);
    assert.equal(instruction,program.rom[oldPc] ?? 0xf0);
    const opcode = instruction >> 4;
    const operand = instruction & 15;
    let [p,a,h] = state;
    if (enabled && !h) {
      if (opcode <= 2) {
        p = (p + 1) & 15;
        a = [operand,(a + operand) & 15,(a - operand) & 15][opcode];
      } else if (opcode === 3 || (opcode === 4 && a === 0)) p = operand;
      else if (opcode === 4) p = (p + 1) & 15;
      else h = 1;
    }
    assert.deepEqual([pc,acc,zero,halted],[p,a,Number(a===0),h]);
    state = [p,a,h];
  }
}
assert.equal(programs.flatMap(program => program.trace).length, rows.length);
const html = fs.readFileSync('lab.html','utf8');
assert.equal(html.split('TRACE_PAYLOAD').length,2);
fs.mkdirSync('dist',{recursive:true});
fs.writeFileSync('dist/index.html', html.replace('TRACE_PAYLOAD', () => JSON.stringify(programs)));
console.log('Validated ' + rows.length + ' CPU trace records from Icarus Verilog.');
