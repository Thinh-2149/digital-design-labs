const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');

function partialProducts(a, b) {
  const rows = Array.from({ length:4 }, (_, bit) => (b & (1 << bit)) ? a << bit : 0);
  return [rows.reduce((sum, row) => sum + row, 0), ...rows];
}

function reference() {
  return Array.from({length:256}, (_, i) => partialProducts(i >> 4, i & 15));
}

const rows=reference();
rows.forEach(([product], index)=>assert.equal(product,(index>>4)*(index&15)));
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
