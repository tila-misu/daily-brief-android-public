(function(root,factory){
  if(typeof module==="object"&&module.exports)module.exports=factory;
  else root.createReplyMarkdown=factory;
})(typeof globalThis==="object"?globalThis:this,function(markdownit,katex){
  "use strict";
  const md=markdownit({html:false,linkify:true,typographer:false,breaks:false,maxNesting:20});
  md.linkify.set({fuzzyLink:false,fuzzyEmail:false,fuzzyIP:false});
  md.validateLink=function(value){
    try{const url=new URL(value);return url.protocol==="https:"&&url.hostname!=="appassets.androidplatform.net"&&!url.username&&!url.password;}
    catch(ignored){return false;}
  };
  const esc=md.utils.escapeHtml;
  // Images never make a network request from replies.
  md.renderer.rules.image=(tokens,i)=>"<span class=\"image-label\">"+esc(tokens[i].content||"图片")+"</span>";
  md.renderer.rules.table_open=()=>'<div class="table-scroll" role="region" aria-label="表格，可横向滑动" tabindex="0"><table>';
  md.renderer.rules.table_close=()=>"</table></div>\n";
  function math(src,raw,display,block){
    let inner, cls=display?"math-display":"math-inline";
    if(!display&&src.length<=36&&!src.includes("\n"))cls+=" math-compact";
    try{
      if(!katex||!src.trim()||src.length>1400)throw Error("unavailable formula");
      inner=katex.renderToString(src,{displayMode:display,output:"htmlAndMathml",trust:false,throwOnError:true,strict:"ignore",maxExpand:200,maxSize:20});
    }catch(ignored){inner=esc(raw);cls+=" formula-error";}
    const tag=block?"div":"span";
    return "<"+tag+' class="'+cls+'">'+inner+"</"+tag+">"+(block?"\n":"");
  }
  function escaped(src,i){let n=0;while(i>0&&src[--i]==="\\")n++;return (n&1)!==0;}
  function scanInline(state,silent){
    const src=state.src,pos=state.pos,end=state.posMax;
    let open,close,display=false;
    if(src.startsWith("\\(",pos)){open="\\(";close="\\)";}
    else if(src.startsWith("\\[",pos)){open="\\[";close="\\]";display=true;}
    else if(src.startsWith("$$",pos)){open=close="$$";display=true;}
    else if(src[pos]==="$"&&pos+1<end&&!/\s/.test(src[pos+1]))open=close="$";
    else return false;
    let j=pos+open.length;
    while((j=src.indexOf(close,j))!==-1&&j<end){
      if(!display&&src.slice(pos,j).includes("\n"))return false;
      if(!escaped(src,j)&&j>pos+open.length&&
        (close!=="$"||(!/\s/.test(src[j-1])&&!/[0-9$]/.test(src[j+1]||"")))){
        const next=j+close.length;
        if(next>end)return false;
        if(!silent){
          const tok=state.push("reply_math_inline","math",0);
          tok.content=src.slice(pos+open.length,j);tok.meta={raw:src.slice(pos,next),display};
        }
        state.pos=next;return true;
      }
      j+=close.length;
    }
    return false;
  }
  md.inline.ruler.before("escape","reply_math_inline",scanInline);
  md.renderer.rules.reply_math_inline=(tokens,i)=>{const t=tokens[i];return math(t.content,t.meta.raw,t.meta.display,false);};
  function scanBlock(state,start,end,silent){
    if(state.sCount[start]-state.blkIndent>=4)return false;
    const lineAt=n=>state.src.slice(state.bMarks[n]+state.tShift[n],state.eMarks[n]);
    const line=lineAt(start);
    const open=line.startsWith("$$")?"$$":line.startsWith("\\[")?"\\[":null;
    if(!open)return false;
    const close=open==="$$"?"$$":"\\]";
    const rest=line.slice(open.length), single=rest.trimEnd();
    let text=[],finish=start;
    if(single.endsWith(close)&&!escaped(single,single.length-close.length)){
      text=[single.slice(0,-close.length)];
    }else{
      if(rest.trim())text.push(rest);
      for(finish=start+1;finish<end&&finish-start<64;finish++){
        if(state.sCount[finish]<state.blkIndent&&lineAt(finish).trim())break;
        const part=lineAt(finish),clean=part.trimEnd();
        if(clean.endsWith(close)&&!escaped(clean,clean.length-close.length)){text.push(clean.slice(0,-close.length));break;}
        text.push(part);
      }
      if(finish>=end||!lineAt(finish).trimEnd().endsWith(close)||escaped(lineAt(finish).trimEnd(),lineAt(finish).trimEnd().length-close.length))return false;
    }
    const content=text.join("\n").trim();
    if(!content)return false;
    if(silent)return true;
    const tok=state.push("reply_math_block","math",0);
    tok.content=content;tok.meta={raw:open+content+close};tok.map=[start,finish+1];
    state.line=finish+1;return true;
  }
  md.block.ruler.before("fence","reply_math_block",scanBlock,{alt:["paragraph","reference","blockquote","list"]});
  md.renderer.rules.reply_math_block=(tokens,i)=>{const t=tokens[i];return math(t.content,t.meta.raw,true,true);};
  md.core.ruler.after("inline","reply_task_items",state=>{
    const ts=state.tokens;
    for(let i=2;i<ts.length;i++){
      const tok=ts[i],prior=ts[i-1],item=ts[i-2];
      if(tok.type!=="inline"||prior.type!=="paragraph_open"||item.type!=="list_item_open"||!tok.children?.length)continue;
      const lead=tok.children[0];
      if(lead.type!=="text")continue;
      const m=/^\[([xX ])\][ \t]+/.exec(lead.content);
      if(m){lead.content=lead.content.slice(m[0].length);const flag=new state.Token("reply_task_mark","span",0);flag.meta={checked:m[1]!==" "};tok.children.unshift(flag);item.attrJoin("class","task-item");}
    }
  });
  md.renderer.rules.reply_task_mark=(tokens,i)=>tokens[i].meta.checked?'<span class="task-mark" role="img" aria-label="已完成">☑</span>':'<span class="task-mark" role="img" aria-label="未完成">☐</span>';
  return md;
});
