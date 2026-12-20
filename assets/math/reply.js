(function(){
  "use strict";
  const root=document.getElementById("dialogue");
  try{
    const b=atob(root.getAttribute("data-transcript"));
    const bytes=Uint8Array.from(b,c=>c.charCodeAt(0));
    const messages=JSON.parse(new TextDecoder("utf-8").decode(bytes));
    const md=window.createReplyMarkdown(window.markdownit,window.katex);
    root.removeAttribute("data-transcript");
    const replies=new Map();
    messages.forEach(t=>{
      const role=t.role==="assistant"?"assistant":"user";
      const block=document.createElement("section"),name=document.createElement("div"),body=document.createElement("div");
      block.className="turn "+role;name.className="speaker";body.className="bubble";
      name.textContent=role==="assistant"?"GPT":"你";
      // Only generated markup from the offline parser is used; raw HTML is disabled.
      if(role==="assistant")body.innerHTML=md.render(String(t.text||""));else body.textContent=String(t.text||"");
      block.appendChild(name);block.appendChild(body);
      if(role==="user"&&typeof t.quote==="string"&&t.quote.trim()){
        const quote=document.createElement("a");
        quote.className="user-quote";quote.textContent=t.quote.trim();
        quote.setAttribute("href","https://appassets.androidplatform.net/math/open-excerpt");
        quote.setAttribute("aria-label","跳到引用处："+t.quote.trim());
        block.appendChild(quote);
      }
      if(role==="assistant"&&t.key){body.setAttribute("data-reply-key",t.key);replies.set(t.key,block);}
      if(role==="user"&&t.reply_ref_label){
        const ref=document.createElement("button");
        ref.className="user-quote reply-reference";ref.type="button";ref.textContent="GPT · "+t.reply_ref_label;
        ref.addEventListener("click",()=>{
          const source=replies.get(t.reply_ref);
          if(!source)return;
          source.scrollIntoView({block:"center",behavior:"smooth"});
          source.classList.add("reply-reference-target");
          setTimeout(()=>source.classList.remove("reply-reference-target"),1700);
        });
        block.appendChild(ref);
      }
      root.appendChild(block);
    });
    if(window.DailyBriefReplyQuote&&document.addEventListener){
      const action=document.createElement("button");action.type="button";action.className="select-reply";action.textContent="引用追问";action.hidden=true;
      let chosen=null;
      function updateSelection(){
        const selection=window.getSelection();
        chosen=null;
        if(selection&&selection.rangeCount===1&&!selection.isCollapsed){
          const range=selection.getRangeAt(0), node=range.commonAncestorContainer;
          const owner=(node.nodeType===1?node:node.parentElement)?.closest(".assistant .bubble[data-reply-key]");
          if(owner&&root.contains(owner)){
            const fragment=range.cloneContents();
            fragment.querySelectorAll(".katex").forEach(k=>{
              const tex=k.querySelector('annotation[encoding="application/x-tex"]');
              k.replaceWith(document.createTextNode(tex?"\\("+tex.textContent+"\\)":k.textContent));
            });
            fragment.querySelectorAll(".katex-mathml").forEach(k=>k.remove());
            const quote=Array.from(fragment.textContent.trim()).slice(0,600).join("");
            if(quote){
              const box=range.getBoundingClientRect();
              chosen={key:owner.getAttribute("data-reply-key"),quote};
              action.style.top=Math.max(5,Math.min(window.innerHeight-46,box.bottom+9))+"px";
              action.style.left=Math.max(10,Math.min(window.innerWidth-104,box.right-94))+"px";
            }
          }
        }
        action.hidden=!chosen;
      }
      action.addEventListener("pointerdown",e=>e.preventDefault());
      action.addEventListener("click",e=>{
        if(!e.isTrusted||!chosen)return;
        const selection=window.getSelection();
        window.DailyBriefReplyQuote.select(chosen.key,chosen.quote);
        if(selection)selection.removeAllRanges();
        chosen=null;action.hidden=true;
      });
      document.body.appendChild(action);
      document.addEventListener("selectionchange",updateSelection);
      window.addEventListener("scroll",updateSelection,{passive:true});
    }
    const bottom=()=>window.scrollTo(0,document.body.scrollHeight);
    requestAnimationFrame(bottom);
    if(document.fonts&&document.fonts.ready)document.fonts.ready.then(bottom);
  }catch(ignored){root.textContent="无法打开对话。请返回后重试。";}
})();
