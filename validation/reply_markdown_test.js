const assert=require('node:assert/strict');
const mdFactory=require('../assets/math/markdown-it.min.js');
const katex=require('../assets/math/katex.min.js');
const md=require('../assets/math/reply-markdown.js')(mdFactory,katex);
const input=[
 "# 一级标题", "## 二级标题", "### 三级标题", "#### 四级标题", "##### 五级标题", "###### 六级标题",
 "", "**公式**、*斜体*、~~删线~~，边界是 "+String.raw`\(\partial_\nu u=\sigma u\)`+"，再看 $m/R$。",
 "", "> 引用段落", "", "1. 第一项", "   - 子项目", "", "- [x] 已检查", "- [ ] 未检查", "",
 "| 版本 | 内部方程 |", "| --- | --- |", "| 四阶 | $\\Delta^2u=0$ |", "",
 "`**只作为代码**`", "", "```js", "const x = '**字面**';", "```",
 "", "$$", "\\frac{1}{R}", "$$", "", "\\[", "u(r,\\theta)=r^m\\cos(m\\theta)", "\\]", "",
 "[来源](https://example.com/source)", "[危险](javascript:alert(1))", "", '![远程图片](https://example.com/tracker.png)', "", '<img src="https://example.com/raw.png" onerror="alert(1)">',
 "", String.raw`\(\notARealCommand\)`
].join("\n");
const html=md.render(input);
for(let i=1;i<=6;i++)assert(html.includes("<h"+i+">"),html);
for(const x of ["<strong>公式</strong>","<em>斜体</em>","<s>删线</s>","<blockquote>","<ol>","<ul>","aria-label=\"已完成\"","class=\"table-scroll\"","<pre><code class=\"language-js\">","<code>**只作为代码**</code>","<math","href=\"https://example.com/source\"","formula-error"])assert(html.includes(x),x);
assert((html.match(/<div class="math-display">/g)||[]).length>=2);
assert((html.match(/<span class="math-inline(?: math-compact)?">/g)||[]).length>=3);
assert(html.includes('<span class="math-inline math-compact">'));
assert(!/<img|href="javascript:/i.test(html));
assert(html.includes("&lt;img"));
assert(md.render("价格是 $5 和 $10。").includes("$5 和 $10"));
assert(md.render("使用 "+String.raw`\$5`+" 作为文本").includes("$5"));
console.log('PASS: six heading levels; Markdown formatting, task lists, tables, code and HTTPS links; both math styles; no raw HTML or remote image fetch');
