(function () {
  "use strict";
  var root = document.getElementById("content");
  var formula = /\\\[([\s\S]*?)\\\]|\$\$([\s\S]*?)\$\$|\\\(([\s\S]*?)\\\)|\$([^$\n]+?)\$/g;
  function render(text, display) {
    var node = document.createElement(display ? "div" : "span");
    node.className = display ? "math-block" : "math-inline";
    try {
      if (!window.katex || text.length > 1100) throw new Error("unavailable formula");
      window.katex.render(text, node, {
        displayMode: display, output: "htmlAndMathml", throwOnError: true,
        strict: "ignore", trust: false, maxExpand: 200, maxSize: 20
      });
    } catch (ignored) {
      node.classList.add("math-error");
      node.textContent = text;
    }
    return node;
  }
  function isEscaped(text, at) {
    var slashes = 0;
    while (at > 0 && text.charAt(--at) === "\\") slashes++;
    return (slashes % 2) === 1;
  }
  function paragraph(text) {
    if (typeof text !== "string" || !text.trim()) return;
    var p = document.createElement("p"), at = 0, m;
    formula.lastIndex = 0;
    while ((m = formula.exec(text)) !== null) {
      if (isEscaped(text,m.index)) {
        formula.lastIndex = m.index + 1;
        continue;
      }
      p.appendChild(document.createTextNode(text.slice(at, m.index)));
      var block = m[1] !== undefined || m[2] !== undefined;
      var value = block ? (m[1] || m[2] || "") : (m[3] || m[4] || "");
      if (block) { root.appendChild(p); root.appendChild(render(value, true)); p = document.createElement("p"); }
      else p.appendChild(render(value, false));
      at = formula.lastIndex;
    }
    p.appendChild(document.createTextNode(text.slice(at)));
    if (p.textContent.trim() || p.querySelector(".math-inline")) root.appendChild(p);
  }
  function standalone(s) {
    if (typeof s !== "string" || !s.trim()) return;
    s = s.trim();
    if ((s.slice(0,2)==="\\[" && s.slice(-2)==="\\]") ||
        (s.slice(0,2)==="\\(" && s.slice(-2)==="\\)") ||
        (s.slice(0,2)==="$$" && s.slice(-2)==="$$")) s=s.slice(2,-2);
    root.appendChild(render(s, true));
  }
  try {
    var bytes = atob(root.getAttribute("data-article")), chars = new Uint8Array(bytes.length);
    for (var i = 0; i < bytes.length; i++) chars[i] = bytes.charCodeAt(i);
    var data = JSON.parse(new TextDecoder("utf-8").decode(chars));
    root.removeAttribute("data-article");
    paragraph(data.body);
    (Array.isArray(data.sections) ? data.sections.slice(0,6) : []).forEach(function (section) {
      if (!section) return;
      if (section.heading) {
        var h = document.createElement("h2"); h.textContent = section.heading; root.appendChild(h);
      }
      paragraph(section.text);
      standalone(section.formula);
    });
    paragraph(data.detail);
    window.briefMeasured = function () {return Math.ceil(root.getBoundingClientRect().height) + 2;};
    window.briefFindExcerpt = function (encoded) {
      try {
        var input=Uint8Array.from(atob(encoded),function (x) {return x.charCodeAt(0);});
        var query=new TextDecoder("utf-8").decode(input).replace(/\s+/g," ").trim();
        if(!query)return -1;
        var str="", positions=[];
        var walker=document.createTreeWalker(root,NodeFilter.SHOW_TEXT);
        var node, last=null;
        while((node=walker.nextNode())&&str.length<120000){
          var el=node.parentElement;
          if(!el||el.closest(".katex-mathml")||!node.data)continue;
          var block=el.closest("p,h1,h2,h3,h4,.math-block");
          if(last&&block!==last&&str&&!str.endsWith(" ")){str+=" ";positions.push(null);}
          last=block;
          for(var i=0;i<node.data.length;i++){
            var ch=node.data[i];
            if(/\s/.test(ch)){
              if(!str||str.endsWith(" "))continue;
              ch=" ";
            }
            str+=ch;positions.push({node:node,offset:i});
          }
        }
        var at=str.indexOf(query);
        if(at<0)return -1;
        if(str.indexOf(query,at+1)>=0)return -2;
        var first=positions[at],tail=positions[at+query.length-1];
        if(!first||!tail)return -1;
        var range=document.createRange();
        range.setStart(first.node,first.offset);range.setEnd(tail.node,tail.offset+1);
        var bounds=range.getBoundingClientRect();
        if(!bounds.height)return -1;
        try{
          if(window.CSS&&CSS.highlights&&typeof Highlight==="function"){
            CSS.highlights.set("brief-excerpt",new Highlight(range));
            setTimeout(function(){CSS.highlights.delete("brief-excerpt");},4000);
          }
        }catch(ignored){}
        return Math.max(0,Math.round(bounds.top+window.scrollY));
      }catch(ignored){return -1;}
    };

  } catch (ignored) {
    window.briefMeasured = function () {return 0;};
  }
})();
