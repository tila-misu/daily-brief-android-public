const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm');
const htmlRead=fs.readFileSync('assets/math/reader.js','utf8');
const data=Buffer.from('{}').toString('base64');
const p1={},p2={};
function part(data,p,skip=false){return {data,parentElement:{closest(q){return q==='.katex-mathml'?(skip?{}:null):p;}}};}
const words=[part('方法：Best‑of‑',p1),part('N 会从候选中选择。',p1),part('默认',p2),part('还有另一种方法。',p2),part('invisible-formula-copy',p2,true)];
const root={getAttribute:()=>data,removeAttribute(){}};let start,end;
const document={
 getElementById:()=>root,
 createTreeWalker:()=>{let i=0;return {nextNode:()=>words[i++]};},
 createRange:()=>({setStart:(n,i)=>{start=[n,i];},setEnd:(n,i)=>{end=[n,i];},getBoundingClientRect:()=>({height:18,top:224})}),
};
const window={scrollY:0};const c={document,window,NodeFilter:{SHOW_TEXT:4},atob,TextDecoder,Uint8Array};
vm.runInNewContext(htmlRead,c);
const query=s=>Buffer.from(s,'utf8').toString('base64');
assert.equal(window.briefFindExcerpt(query('Best‑of‑N')),224);
assert.equal(start[0],words[0]);assert.equal(start[1],3);assert.equal(end[0],words[1]);assert.equal(end[1],1);
assert.equal(window.briefFindExcerpt(query('invisible-formula-copy')),-1);
assert.equal(window.briefFindExcerpt(query('找不到的句子')),-1);
words.push(part('Best‑of‑N 也出现在下文。',p2));
assert.equal(window.briefFindExcerpt(query('Best‑of‑N')),-2);
console.log('PASS: cross-node excerpt lookup, precise range, hidden formula text excluded, missing phrase handled');
