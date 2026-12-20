const {chromium}=require('playwright'), assert=require('node:assert/strict'), fs=require('node:fs'), path=require('node:path');
const assets=path.resolve(__dirname,'../assets');
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM||'/usr/bin/chromium',args:['--no-sandbox']});
 try {
  const page=await browser.newPage({viewport:{width:375,height:650},deviceScaleFactor:2});
  const source='界面示例';
  const msg=[{role:'user',text:'Steklov 问题为什么只测边界？'},
   {role:'assistant',key:'a',text:'给定边界值，先在内部做调和延拓，再测边界上的法向导数。\n\n**Dirichlet–Neumann 算子**描述的就是这种边界响应。'},
   {role:'user',text:'这个算子和拉普拉斯有什么关系？',reply_ref:'a',reply_ref_label:'Dirichlet–Neumann 算子'}];
  const base='https://preview.invalid';
  await page.addInitScript(()=>{
     window.DailyBriefReplyQuote={select:(id,q)=>{window.receivedQuote={id,q};const draft=document.getElementById('draft-demo');if(draft){draft.hidden=false;draft.querySelector('span').textContent='引用 GPT · '+q;document.getElementById('compose-demo').value='这个算子和拉普拉斯有什么关系？';}}};
  });
  await page.route(base+'/**',async route=>{
    const u=new URL(route.request().url()), f=path.join(assets,u.pathname);
    if(u.pathname==='/math/reply-entry.html'){
      let html=fs.readFileSync(path.join(assets,'math/reply.html'),'utf8').replace('__TRANSCRIPT__',Buffer.from(JSON.stringify(msg)).toString('base64'));
      if(process.env.REPLY_PREVIEW_DIR)html=html.replace('<body>', '<body class="preview-demo"><header>❮<strong>经典 Steklov 问题</strong></header><footer><div id="draft-demo" hidden><span></span><b>×</b></div><label><input id="compose-demo" placeholder="继续追问"><b>↑</b></label></footer>').replace('</head>',`<style>
       .preview-demo{padding:9px 15px 110px} .preview-demo header{padding:12px 5px;border-bottom:1px solid #eee;color:#315b78}.preview-demo strong{font-weight:700}.preview-demo header strong{display:block;color:#18181b;font-size:23px;margin-top:12px}
       .preview-demo footer{position:fixed;bottom:5px;left:0;right:0;padding:8px 22px;background:#fff}
       .preview-demo footer label,.preview-demo #draft-demo{display:flex;align-items:center;justify-content:space-between;margin:4px auto;max-width:310px;padding:6px 9px 6px 15px;border-radius:26px;background:#fff;border:1px solid #e9e9e9;min-height:48px}
       .preview-demo #draft-demo{background:#f0f5fb;color:#36556c;border:none;border-radius:15px;font-size:13px;min-height:40px}
       .preview-demo #draft-demo[hidden]{display:none}
       .preview-demo footer b{padding:2px 10px} .preview-demo label b{background:#18181b;color:#fff;border-radius:50%;line-height:29px}.preview-demo input{width:86%;font:15px WenKai,serif;border:0;outline:0}
       .preview-demo ::selection{background:#b9e2ff}
      </style></head>`);
      return route.fulfill({contentType:'text/html',body:html});
    }
    if(fs.existsSync(f)&&fs.statSync(f).isFile())return route.fulfill({path:f});
    return route.abort();
  });
  await page.goto(base+'/math/reply-entry.html');
  await page.locator('.assistant .bubble').waitFor();await page.evaluate(()=>document.fonts.ready);
  if(process.env.REPLY_PREVIEW_DIR)await page.locator('#dialogue > .user').last().evaluate(n=>n.style.display='none');
  await page.locator('.assistant strong').evaluate(n=>{const r=document.createRange();r.selectNodeContents(n);const s=getSelection();s.removeAllRanges();s.addRange(r);});
  await page.locator('.select-reply').waitFor();
  if(process.env.REPLY_PREVIEW_DIR)await page.screenshot({path:path.join(process.env.REPLY_PREVIEW_DIR,'reply-choose.png')});
  await page.locator('.select-reply').click();
  assert.deepEqual(await page.evaluate(()=>window.receivedQuote),{id:'a',q:'Dirichlet–Neumann 算子'});
  if(process.env.REPLY_PREVIEW_DIR)await page.screenshot({path:path.join(process.env.REPLY_PREVIEW_DIR,'reply-draft.png')});
  await page.locator('#dialogue > .user').last().evaluate(n=>n.style.display='');
  await page.locator('.reply-reference').click();
  assert.equal(await page.locator('.assistant.reply-reference-target').count(),1);
  await page.locator('.user .bubble').first().evaluate(n=>{const r=document.createRange();r.selectNodeContents(n);const s=getSelection();s.removeAllRanges();s.addRange(r);});
  await page.locator('.select-reply').waitFor({state:'hidden'});
  console.log('PASS: selecting GPT text, using a trusted click to quote, going back to the reply, and excluding user text.');
 } finally {await browser.close();}
})().catch(e=>{console.error(e);process.exitCode=1});
