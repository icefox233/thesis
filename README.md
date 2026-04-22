# HFUT Thesis Template

当前模板已经调整为“本科专用”的简化实现，目录仍然保持“根目录 + `chapters/ figures/ references/ cls/`”的管理方式，但类文件逻辑改成了单一本科版，不再保留研究生、博士分支。

## 当前结构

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
- 页边距：上、下 `2.54cm`，左、右 `3.17cm`。
- 正文：小四字号、固定行距。
- 页眉：`合肥工业大学本科毕业设计（论文）`。
- 章节标题、摘要、目录、参考文献、致谢等都由类文件统一控制。

## 维护建议

- 版式问题优先改 `cls/hfutthesis-base.cls`。
- 章节内容只改 `chapters/*.tex`。
- 不要手工修改 `.aux`、`.log`、`.out`、`.toc`、`.lof`、`.lot` 等生成文件。
