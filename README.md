# HFUT Thesis Template

当前模板已经调整为“本科专用”的简化实现，目录仍然保持“根目录 + `chapters/ figures/ references/ cls/`”的管理方式，

```text
template/
├── main.tex
├── hfutthesis.cls
├── hfutthesis-numerical.bst
├── chapters/
├── figures/
├── references/
└── cls/
    └── hfutthesis-base.cls
```

说明：

- 根目录 `hfutthesis.cls` 是统一入口。
- `cls/hfutthesis-base.cls` 是唯一的版式实现文件。
- 模板以 `XeLaTeX` 为编译引擎。
- 参考文献默认使用 `BibTeX + natbib`。

## 设计原则

- 只服务本科毕业设计（论文）。
- `main.tex` 只负责填写信息和组织章节。
- 版式约束尽量集中到 `cls/hfutthesis-base.cls`。
- 不再继续兼容旧版研究生/博士内部结构。

## main.tex 的基本写法

```latex
\documentclass[
  bachelor,
  language=chinese,
  font=times,
  cite-style=super,
  output=print,
]{hfutthesis}

\hfutsetup{
  title={中文题目},
  title*={English Title},
  author={姓名},
  author*={Name},
  stuID={学号},
  speciality={专业名称},
  department={学院名称},
  hfuteryear={年级},
  supervisor={指导教师},
  date={2026-06},
  keywords={关键词1；关键词2；关键词3},
  keywords*={keyword 1; keyword 2; keyword 3},
}
```

## 常用高层命令

- `\hfutmakefront`：生成中英文封面并切入前置部分。
- `\hfutmakelists`：生成目录、插图清单、表格清单。
- `\hfutmain`：正文开始，页码切换为阿拉伯数字。
- `\hfutback`：进入参考文献部分。
- `\hfutchapterinclude{chapter01}`：统一从 `chapters/` 引入内容。

## 编译方式

在项目根目录执行：

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

## 目前已固化到类文件中的约束

- A4 页面。
- 正文页边距：上、下 `3cm`，左、右 `2.8cm`。
- 前置部分（摘要、目录、图表清单等）当前实现为：`不显示页码`，并单独使用 `1.5cm` 页边距。
- 正文：小四字号、固定行距。
- 页眉：`合肥工业大学本科毕业设计（论文）`。
- 章节标题、摘要、目录、参考文献、致谢等都由类文件统一控制。

## 前置部分说明

- 学校材料中对前置部分存在冲突口径：一处写“前置部分页码为罗马数字”，另一处写“正文之前不标页码，页边距 1.5cm”。
- 当前模板采用后者，即：`frontmatter` 不显示页码，且使用 `1.5cm` 页边距；进入正文后恢复正文版式，并从阿拉伯数字 `1` 开始编号。
- 如果学院后续以最终 Word 模板为准，优先按学院终版模板再调整。

## 参考文献如何实现

参考文献目前分成两层实现：

- “编排格式”由 `hfutthesis-numerical.bst` 控制，也就是 BibTeX 生成每条文献时的著录顺序、标点、文献类型标识、作者截断规则等。
- “具体样式”由类文件控制，也就是参考文献标题、字号、行距、悬挂缩进、段间距这些版面效果。
- 文中引用方式由 `natbib` 控制，默认配合 `cite-style=super` 生成上标数字引用；也可切成 `numbers` 或 `authoryear`。

对应位置如下：

- 入口在 `hfutthesis.cls`：`\hfutback` 内部固定调用 `\bibliographystyle{hfutthesis-numerical}` 和 `\bibliography{...}`。
- 参考文献标题与版式在 `cls/hfutthesis-base.cls`：`\bibsection`、`\bibfont`、`\bibhang`、`\bibsep`。
- 文献数据库在 `references/hfut.bib`。

可以把它理解成：

- `.bib` 提供数据；
- `.bst` 决定“每条文献怎么拼出来”；
- `.cls` 决定“拼出来之后在页面上怎么排版”；
- `natbib` 决定“正文里怎么引用它们”。

## 维护建议

- 版式问题优先改 `cls/hfutthesis-base.cls`。
- 章节内容只改 `chapters/*.tex`。
- 不要手工修改 `.aux`、`.log`、`.out`、`.toc`、`.lof`、`.lot` 等生成文件。

