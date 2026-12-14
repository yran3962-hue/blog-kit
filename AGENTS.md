# 博客文档生成规则

当用户说「生成博客文档 / 写成博客 / 发博客 / 整理成博客」时，**默认按本规范产出，不要反复询问格式**。用户主要发布平台为 CSDN / 博客园。

## 必须产出的文件

在独立目录 `blog-<主题>/` 下生成：

> 项目内已有可复用资源（由 `install.sh` 安装）：
> - `blog-kit-assets/templates/article.html` — HTML 模板（含复制按钮），可直接填充使用
> - `blog-kit-assets/scripts/svg-to-png.js` — SVG → PNG 转换脚本
>
> 未安装时，模板和脚本可参考本仓库的 `templates/`、`scripts/`。

1. **`<主题>.md` — Markdown 正文**
   - 结构完整、可直接发布：标题、导语、分节小标题、代码块、表格、引用、总结。
   - 中文写作，术语保留英文原文。

2. **`index.html` — 带完整排版的单页 HTML**
   - 浅色主题、阅读友好、手机端自适应；含标题/导语/代码块/表格/引用/配图。
   - **顶部必须放一个「复制文章内容（带格式）」按钮**（这是用户最终采用的发布方式，见下方实现）。
   - 样式内联在 `<style>` 中，不依赖外部 CSS。

3. **`images/` — 配图**
   - 先用**自包含 SVG**（颜色写死，不依赖主题变量）绘制示意图。
   - 同时导出 **2 倍分辨率 PNG**（如 1360px 宽）备用。

4. **`<主题>-publish.md` — 面向 CSDN/博客园的发布版 Markdown**
   - 图片位置用占位说明（如 `【此处插入配图1：xxx.png】`），提示在编辑器里用「上传图片」按钮插入本地 PNG。

## 关键实现：复制按钮

用户实际发布时，是**从渲染好的网页复制富文本 → 粘到 CSDN/博客园的可视化编辑器**。这样格式才能保留。按钮逻辑必须包含：

```js
async function copyArticle(){
  var tip=document.getElementById('copyTip');
  var post=document.querySelector('.post');   // 文章容器
  // 1. 把 <img> 转成内嵌 data URI，否则复制时图片丢失
  var imgs=post.querySelectorAll('img');
  for(var i=0;i<imgs.length;i++){
    try{
      var r=await fetch(imgs[i].src);
      var b=await r.blob();
      await new Promise(function(res){
        var fr=new FileReader();
        fr.onload=function(){imgs[i].src=fr.result;res()};
        fr.readAsDataURL(b);
      });
    }catch(e){}
  }
  // 2. 选中整篇文章并复制富文本
  var range=document.createRange();
  range.selectNodeContents(post);
  var sel=window.getSelection();
  sel.removeAllRanges(); sel.addRange(range);
  var ok=false;
  try{ok=document.execCommand('copy')}catch(e){}
  sel.removeAllRanges();
  tip.textContent=ok?'已复制！去编辑器粘贴即可':'请手动 Ctrl/⌘+C';
}
```

按钮放页面顶部，文案「复制文章内容（带格式）」。

## 三个已验证的坑（务必避免）

1. **从渲染网页复制富文本 → 粘可视化区 = 格式保留**（正确方式）。
2. **把 HTML 源码粘到可视化区 = 被当纯文本过滤**（错误，用户踩过）。
3. **从渲染预览复制 = 只剩纯文本、丢掉 Markdown 标记**（错误，用户踩过）。

因此不要建议用户直接粘 HTML 源码或把 md 源文件粘到富文本编辑器。

## SVG → PNG 转换

用 Node `sharp`：

```js
const sharp=require('sharp');
const fs=require('fs');
await sharp(fs.readFileSync('images/a.svg'),{density:300})
  .resize({width:1360}).png().toFile('images/a.png');
```

sharp 渲染中文正常。SVG 内文字用 `-apple-system, "PingFang SC", "Microsoft YaHei", sans-serif` 字体栈。

## 发布到外网的纪律

- 涉及发布到外网的动作，需用户**当次明确同意**；改完内容先给本地预览，再单独询问是否同步到线上。
