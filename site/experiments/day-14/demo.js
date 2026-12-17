const $ = selector => document.querySelector(selector);
const labs = JSON.parse($('#study-ids').textContent).map(id => window.day14Data[id]);
let active = labs.length === 1 ? 0 : -1;
let scene = 0;
let position = 0;
let replayTimer = null;
const playButton = $('#play');
const pace = $('#pace');
const hex = number => number.toString(16).toUpperCase().padStart(2,'0');
const button = (attribute,value,label,selected=false) =>
  `<button type="button" data-${attribute}="${value}" aria-pressed="${selected}">${label}</button>`;
const cases = lab => lab.cases.map((label,i)=>button('case',i,label,scene===i)).join('');
const ruler = (rows,name='Vị trí trong trace') => `<label class="ruler">${name}<input type="range" data-position aria-label="${name}" min="0" max="${rows.length-1}" value="${position}"></label>`;
const readout=(text)=>`<output id="answer" aria-live="off">${text}</output>`;
const chips=(labels,values)=>labels.map((label,i)=>`<span class="signal"><b>${label}</b><strong>${values[i]}</strong></span>`).join('');
const phases=(labels,rows)=>labels.map((label,i)=>button('step',i,label,position===i && i<rows.length)).join('');

const events = [
  row=>row[6]?'APB access · cập nhật thanh ghi':row[4]?'APB setup · đặt địa chỉ và dữ liệu':'APB idle',
  row=>row[5]?'PSLVERR · địa chỉ ngoài bản đồ':row[1]===3?'Đọc lại Period ở địa chỉ 0':'APB setup',
  row=>row[7]?'DONE · kết thúc byte':row[2]?'Cạnh lên · lấy mẫu MISO':'Cạnh xuống · chuyển bit',
  row=>row[2]?'Reset · trả tín hiệu về trạng thái nghỉ':row[1]===56?'CS# xuống · lấy mẫu lại':row[1]===73?'DONE · byte đầu tiên sau reset':'Trạng thái trước reset',
  row=>row[5]?'RX valid · nhận byte':row[3]===1?'RX kiểm tra start bit':row[3]===2?'RX đang lấy mẫu data':row[3]===3?'RX kiểm tra stop bit':'RX idle',
  row=>row[6]?'Frame error · stop bit thấp':row[5]?'RX valid · byte 0x'+hex(row[4]):'Đang nhận khung',
  row=>row[2]&&row[3]?'Yêu cầu đọc và ghi cùng clock':row[2]?'Yêu cầu ghi':row[3]?'Yêu cầu đọc':'FIFO idle',
  row=>row[7]?'Read valid · dữ liệu sẵn sàng':row[2]===0?'Write clock':'Read clock · cập nhật đồng bộ',
  row=>row[6]<16?'Đọc mẫu đã lưu':row[5]?'Capture hoàn tất':row[4]?'Đã trigger · ghi mẫu sau cạnh':'Đợi cạnh kích hoạt',
  row=>row[6]<16?'Đọc ô '+row[6]:!row[2]?'Sample enable = 0 · bỏ qua clock':row[5]?'Capture hoàn tất':row[4]?'Đã trigger · ghi mẫu sau cạnh':'Ghi mẫu lịch sử',
];

function stopReplay(){
  clearTimeout(replayTimer);
  replayTimer=null;
  playButton.textContent='▶ Phát trace';
}

function schedule(rows){
  const delay=Math.round(Math.max(44,Math.min(520,7000/rows.length))/Number(pace.value));
  replayTimer=setTimeout(()=>{
    position++;
    if(position>=rows.length-1){stopReplay();render();return;}
    render();
    schedule(rows);
  },delay);
}

playButton.addEventListener('click',()=>{
  if(replayTimer!==null){stopReplay();render();return;}
  const rows=labs[active].rows.filter(row=>row[0]===scene);
  if(position>=rows.length-1)position=0;
  playButton.textContent='Ⅱ Tạm dừng';
  schedule(rows);
  render();
});

const views = [
  (lab,rows,r) => {
    const request=r[2], stored=r[3];
    return `<div class="clamp"><div class="gauges"><label>Yêu cầu<b>${request}</b></label><span>↦</span><label>Thanh ghi<b>${stored}</b></label></div>
      <div class="meter"><i style="left:${stored/80*100}%"></i><span>18</span><span>80 clock</span></div><div class="casebank">${cases(lab)}</div>
      <div class="phasebank">${phases(['Setup','Access','Idle'],rows)}</div>${readout(`PSEL ${r[4]} · PENABLE ${r[5]} · PREADY ${r[6]} · period ${stored}`)}</div>`;
  },
  (lab,rows,r) => `<div class="adress"><div><h2>Bản đồ địa chỉ</h2><div class="address-grid">${Array.from({length:16},(_,i)=>{
      const option=[1,3,15].indexOf(i);
      const label=i===0?'Period':i===4?'Status':'—';
      return option>=0?button('case',option,`${i.toString(16).toUpperCase()}<small>Thử</small>`,scene===option):`<div><b>${i.toString(16).toUpperCase()}</b><small>${label}</small></div>`;
    }).join('')}</div></div><div class="probe"><div class="casebank">${phases(['Setup','Ghi sai','Đọc sai','Kiểm period'],rows)}</div>
    <div class="signalblock">${chips(['PREADY','PSLVERR','PRDATA'],[r[4],r[5],'0x'+hex(r[6])])}</div>${readout(`PADDR 0x${hex(r[2])} · ${r[5]?'Lỗi địa chỉ':'PSLVERR = 0'}`)}</div></div>`,
  (lab,rows,r) => `<div class="spi"><div class="orbit"><h2>MSB → LSB</h2><div class="bitwheel">${rows.filter(row=>row[2]===1).map(row=>button('step',rows.indexOf(row),`<small>B${row[6]}</small><b>${row[4]}</b>`,r[6]===row[6]&&!r[7])).join('')}</div><div class="casebank">${cases(lab)}</div></div>
    <div class="spi-side"><div class="signalblock">${chips(['SCLK','CS#','MISO','DONE'],[r[2],r[3],r[4],r[7]])}</div>${ruler(rows,'Cạnh lên, cạnh xuống và DONE')}${readout(r[7]?`DONE · byte 0x${lab.cases[scene].slice(-2)}`:`B${r[6]} · MISO ${r[4]} · SCLK ${r[2]}`)}</div></div>`,
  (lab,rows,r) => `<div class="restart"><div class="casebank">${cases(lab)}</div><ol class="reset-stairs">${['Trước reset','Reset','Clock 56','Clock 73'].map((label,i)=>`<li style="--step:${i}">${button('step',i,`${label}<small>${rows[i][3]?'CS# cao':'CS# thấp'}</small>`,position===i)}</li>`).join('')}</ol>
    <div class="signalblock">${chips(['Reset','UART busy','FIFO','Overflow'],[r[2],r[5],r[6],r[7]])}</div>${readout(`Clock ${r[1]} · CS# ${r[3]} · SCLK ${r[4]} · FIFO ${r[6]}`)}</div>`,
  (lab,rows,r) => `<div class="scope"><div class="casebank">${cases(lab)}</div><div class="scope-view"><canvas role="img" aria-label="Dạng sóng RX theo clock"></canvas></div>
    ${ruler(rows,'Đầu dò thời gian RX')}${readout(`Clock ${r[1]} · RX ${r[2]} · FSM ${['IDLE','START','DATA','STOP'][r[3]]} · Valid ${r[5]}`)}</div>`,
  (lab,rows,r) => {
    const receipts=rows.filter(row=>row[5]||row[6]);
    return `<div class="receipts"><aside class="casebank">${cases(lab)}</aside><div class="tickets">${receipts.map((row,i)=>button('step',rows.indexOf(row),`<small>clock ${row[1]}</small><b>${row[5]?'0x'+hex(row[4]):'Stop lỗi'}</b><span>${row[5]?'RX valid':'Frame error'}</span>`,r===row)).join('')}</div>
      ${readout(r[5]?`Clock ${r[1]} · biên nhận 0x${hex(r[4])}`:r[6]?`Clock ${r[1]} · Frame error`:'Chọn biên nhận để xem clock tương ứng.')}</div>`;
  },
  (lab,rows,r) => `<div class="fifo"><div class="casebank">${cases(lab)}</div><div class="fifo-slots">${Array.from({length:8},(_,i)=>`<span class="${r[5]===i?'read-spot':''} ${r[6]===i?'write-spot':''}"><b>${i}</b><small>${r[5]===i?'R':''}${r[6]===i?'W':''}</small></span>`).join('')}</div>
    <progress max="8" value="${r[4]}" aria-label="Độ đầy FIFO"></progress>${ruler(rows,'Bước push / pop')}${readout(`Clock ${r[1]} · count ${r[4]}/8 · R=${r[5]} · W=${r[6]} · data out 0x${hex(r[7])}`)}</div>`,
  (lab,rows,r) => {
    const readEdges=rows.map((row,i)=>[row,i]).filter(([row])=>row[2]===1);
    return `<div class="cdc"><div class="casebank">${cases(lab)}</div><div class="bridge"><section><h2>Write clock</h2><b>${r[3].toString(2).padStart(4,'0')}</b></section><section><h2>Meta</h2><b>${r[4].toString(2).padStart(4,'0')}</b></section><section><h2>Sync</h2><b>${r[5].toString(2).padStart(4,'0')}</b></section></div>
     <div class="casebank">${readEdges.slice(0,3).map(([,i],j)=>button('step',i,`Cạnh đọc ${j+1}`,position===i)).join('')}</div>${ruler(rows,'Bước ghi hoặc đọc')}${readout(`Bước ${r[1]} · Empty ${r[6]} · Read valid ${r[7]}`)}</div>`;
  },
  (lab,rows,r) => `<div class="trigger"><aside class="casebank">${cases(lab)}</aside><div class="logic-lines">
    ${[3,2,1,0].map(channel=>`<div class="${channel===scene?'armed':''}"><b>CH${channel}</b><span>${r[3]>>channel&1}</span><small>${channel===scene?'Kênh chốt':channel===3?'Kênh đặt lại sau arm':''}</small></div>`).join('')}</div>
    <div class="trigger-scope"><div class="casebank">${[['Tìm cạnh',0],['Đã trigger',rows.findIndex(row=>row[4])],['Đã capture',rows.findIndex(row=>row[5])]].map(([label,i])=>button('step',i,label,i===position)).join('')}</div>
    ${ruler(rows,'Bước lấy mẫu hoặc đọc')}${readout(`Bước ${r[1]} · Triggered ${r[4]} · Captured ${r[5]}`)}</div></div>`,
  (lab,rows,r) => `<div class="film"><div class="casebank">${cases(lab)}</div><div class="filmstrip">${rows.filter(row=>row[6]<16).map(row=>button('step',rows.indexOf(row),`<small>${row[6]<8?'Pre':row[6]===8?'Trigger':'Post'} ${row[6]}</small><b>${hex(row[7])}</b>`,r===row)).join('')}</div>
    ${ruler(rows,'Bước capture hoặc đọc lại')}${readout(r[6]<16?`Ô ${r[6]} · 0x${hex(r[7])}`:`Bước ${r[1]} · Sample enable ${r[2]} · Triggered ${r[4]}`)}</div>`
];

function wave(rows) {
  const canvas=$('canvas');
  const width=canvas.clientWidth;
  if (!width) return;
  canvas.width=width*devicePixelRatio;
  canvas.height=108*devicePixelRatio;
  const ctx=canvas.getContext('2d');
  ctx.scale(devicePixelRatio,devicePixelRatio);
  const x = i=>12+i*(width-24)/(rows.length-1);
  const y = value=>value?28:78;
  ctx.strokeStyle='#6bfaac';ctx.lineWidth=2;ctx.beginPath();ctx.moveTo(x(0),y(rows[0][2]));
  for(let i=1;i<rows.length;i++){ctx.lineTo(x(i),y(rows[i-1][2]));ctx.lineTo(x(i),y(rows[i][2]));}
  ctx.stroke();
  for(const [i,row] of rows.entries()){
    if(!row[5]&&!row[6])continue;
    ctx.fillStyle=row[5]?'#9ff9eb':'#ff9dab';
    ctx.beginPath();ctx.arc(x(i),y(row[2]),4,0,2*Math.PI);ctx.fill();
  }
  ctx.strokeStyle='#ffd398';ctx.beginPath();ctx.moveTo(x(position),10);ctx.lineTo(x(position),98);ctx.stroke();
}

function render() {
  const lab=labs[active];
  document.body.dataset.lab=lab?.id??'home';
  $('#home').hidden=Boolean(lab);
  $('#demo').hidden=!lab;
  if(!lab)return;
  const rows=lab.rows.filter(row=>row[0]===scene);
  $('#title').textContent=lab.title;
  $('#desc').textContent=lab.desc;
  $('#panel').innerHTML=views[lab.id](lab,rows,rows[position]);
  $('#playback').dataset.playing=replayTimer!==null;
  $('#replay-progress').max=rows.length;
  $('#replay-progress').value=position+1;
  $('#replay-step').textContent=`${position+1} / ${rows.length}`;
  const label=events[lab.id](rows[position]);
  if($('#replay-event').textContent!==label)$('#replay-event').textContent=label;
  $('#facts').textContent=`${lab.total} dòng trace tự kiểm qua 3 ca · Icarus Verilog`;
  $('#source').href=lab.source;
  const matched=labs.findIndex(item=>item.id===(lab.id^1));
  $('#pair').innerHTML=matched<0?`<a href="${lab.pair}">Mở bài cùng cặp ↗</a>`:button('open',matched,labs[matched].title+' ↗');
  if(lab.id===4)wave(rows);
}

$('#catalog').innerHTML=labs.map((lab,i)=>`<article><small>${lab.group}</small><h2>${button('open',i,lab.title)}</h2><p>${lab.interaction}</p></article>`).join('');
$('#back').hidden=labs.length===1;
document.addEventListener('click',event=>{
  const el=event.target.closest('button');if(!el)return;
  const {open,case:next,step,download}=el.dataset;
  if(open!==undefined){stopReplay();active=+open;scene=0;position=0;render();(active<0?$('#home h1'):$('#title')).focus();}
  if(next!==undefined){stopReplay();scene=+next;position=0;render();$(`[data-case="${next}"]`).focus({preventScroll:true});}
  if(step!==undefined){stopReplay();position=+step;render();$(`[data-step="${step}"]`).focus({preventScroll:true});}
  if(download){const link=document.createElement('a');link.download='test.sv';link.href=URL.createObjectURL(new Blob([labs[active].files['test.sv']],{type:'text/plain'}));link.click();setTimeout(()=>URL.revokeObjectURL(link.href),1000);}
});
document.addEventListener('change',event=>{
  if(!event.target.matches('[data-position]'))return;
  stopReplay();position=+event.target.value;render();$('[data-position]').focus({preventScroll:true});
});
addEventListener('resize',()=>{if(labs[active]?.id===4)wave(labs[active].rows.filter(row=>row[0]===scene));});
render();
