const assert=require('node:assert/strict'),fs=require('node:fs'),vm=require('node:vm'),path=require('node:path');
const assets=path.resolve(__dirname,'../assets/math');
const katex=require(path.join(assets,'katex.min.js'));
const markdownit=require(path.join(assets,'markdown-it.min.js'));
const createReplyMarkdown=require(path.join(assets,'reply-markdown.js'));
class Node{
  constructor(tag){this.tag=tag;this.children=[];this.attrs={};}
  appendChild(n){this.children.push(n);return n;}
  getAttribute(n){return this.attrs[n];}
  removeAttribute(n){delete this.attrs[n];}
  setAttribute(n,v){this.attrs[n]=v;}
}
const root=new Node('main');
const plain='<img src=x onerror=alert(1)> 编码校验';
root.attrs['data-transcript']=Buffer.from(JSON.stringify([
  {role:'user',text:plain,quote:'Best‑of‑N <em>字面摘录</em>'},
  {role:'assistant',text:String.raw`边界谱满足 \(\partial_\nu u=\sigma u\)。 \[\frac{m}{R}\] 同时支持 $x^2$ 和 $$\sum_{n=1}^{3}n$$。坏公式回显：\(\notacommand\)`},
  {role:'user',text:'为什么？'},
  {role:'assistant',text:'这是第二轮回复。'}
]),'utf-8').toString('base64');
const doc={getElementById:()=>root,createElement:tag=>new Node(tag),body:{scrollHeight:0}};
const context={document:doc,window:{katex,markdownit,createReplyMarkdown,scrollTo:()=>{}},atob,Uint8Array,TextDecoder,requestAnimationFrame:cb=>cb()};
vm.runInNewContext(fs.readFileSync(path.join(assets,'reply.js'),'utf8'),context);
assert.equal(root.children.length,4);
assert.equal(root.children[0].children[1].textContent,plain);
assert.equal(root.children[0].children[2].tag,'a');
assert.equal(root.children[0].children[2].attrs.href,'https://appassets.androidplatform.net/math/open-excerpt');
assert.equal(root.children[0].children[2].textContent,'Best‑of‑N <em>字面摘录</em>');
assert.equal(root.children[2].children.length,2);
assert.equal(root.children[2].children[1].textContent,'为什么？');
assert.equal(root.children[3].children[1].innerHTML.trim(),'<p>这是第二轮回复。</p>');
const markup=root.children[1].children[1].innerHTML;
assert.equal((markup.match(/<math(?:\s|>)/g)||[]).length,4);
assert(markup.includes('formula-error')&&markup.includes('notacommand'));
console.log('PASS: complete multi-turn transcript, literal user bubbles, inline and block KaTeX, invalid formula fallback');
