const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');

function bcdTrace(value) {
  let packed = 0;
  const stages = [0];
  for (let bit = 7; bit >= 0; bit--) {
    for (let shift = 0; shift <= 8; shift += 4) {
      if (((packed >> shift) & 15) >= 5) packed += 3 << shift;
    }
    packed = (packed << 1) | ((value >> bit) & 1);
    stages.push(packed);
  }
  return stages;
}

function packDecimal(n) {
  return (Math.floor(n / 100) << 8) | ((Math.floor(n / 10) % 10) << 4) | (n % 10);
}

function reference() {
  return Array.from({length:256}, (_, i) => bcdTrace(i));
}

const rows=reference();
rows.forEach((stages,value)=>stages.forEach((n,stage)=>assert.equal(n,packDecimal(value >> (8-stage)))));
const useReference=process.argv.includes('--reference');
const values=useReference?rows:JSON.parse(fs.readFileSync(path.join(__dirname,'vectors.json'),'utf8'));
assert.deepEqual(values,rows,'RTL samples diverged from the reference');
const template=fs.readFileSync(path.join(__dirname,'lab.html'),'utf8');
assert.equal(template.split('__LAB_DATA__').length,2);
const html=template.replace('__LAB_DATA__',()=>JSON.stringify({source:useReference?'reference':'rtl',values}));
const output=useReference?path.join(__dirname,'preview.html'):path.join(__dirname,'dist','index.html');
fs.mkdirSync(path.dirname(output),{recursive:true});
fs.writeFileSync(output,html);
console.log('Validated '+values.length+' '+(useReference?'reference':'RTL')+' records');
