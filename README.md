# 每日简报 · 安卓 2.8.3 源码快照

这是《每日简报》安卓 2.8.3 的独立公开源码快照。核心阅读界面包含新闻列表、收藏、批注、Markdown/LaTeX 渲染、对话气泡和引用跳转。项目由早期安装包重建，保留部分 Smali 与新增 Java 辅助类，不是完整的原始 Java 工程。

## 与私人运行版的区别

- 不含原仓库提交历史、签名材料、APK、同步地址、配对凭据和私人内容。
- 已移除联网权限，并用空实现代替私有同步客户端。快照不提供手机配对、自动新闻推送或 GPT 在线回复；离线渲染逻辑保留。首次安装不会下载日报。
- 使用单独的应用包名和标签，不覆盖私人运行版；要安装自行构建的 APK，需要自己的签名。

## 构建

需要可编译 Java 8 源码的 JDK（可用 JDK 21）、Android SDK Platform 35、Build Tools 35、Python 3，以及 Smali / dexlib2 / util 2.5.2，jcommander 1.64，antlr / antlr-runtime 3.5.2，stringtemplate 3.2.1，antlr 2.7.7，ASM 5.0.4 和 Guava 27.1-android。

设置 `ANDROID_BUILD_TOOLS`、`ANDROID_PLATFORM_JAR`、`SMALI_CLASSPATH` 和用于输出的 `UNSIGNED_ALIGNED_APK`，再运行：

```bash
bash build-unsigned.sh
node validation/reply_markdown_test.js
node validation/reply_math_test.js
node validation/article_excerpt_test.js
```

## 第三方许可

随附的霞鹜文楷、KaTeX、markdown-it 各自的许可证在 `assets/` 和 `assets/math/` 内。上述许可证适用于对应组件，本仓库未额外授予其他代码的开源许可证。
