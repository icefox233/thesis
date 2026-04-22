# HFUT Thesis Template

` 当前使用分层后的 `hfutthesis` 类体系。根目录 `hfutthesis.cls` 仅作为入口，真实实现位于 `cls/` 目录，用于便于维护和二次扩展。

## 当前状态

- 文档类入口：`hfutthesis.cls`
- 分层实现：`cls/hfutthesis-base.cls`、`cls/hfutthesis-common.sty`、`cls/hfutthesis-bachelor.sty`
- 编译引擎：`XeLaTeX`
- 参考文献后端：`BibTeX`
- 参考文献样式：`hfutthesis-numerical.bst`

## 目录结构

```text
template_test/
├── main.tex
├── hfutthesis.cls
├── hfutthesis-numerical.bst
├── chapters/
├── figures/
├── references/
└── cls/
```

说明：

- `hfutthesis.cls` 为项目入口类，负责把类选项转发到 `cls/` 下的实现。
- `cls/hfutthesis-base.cls` 保留 HFUT 原模板的稳定版式内核。
- `cls/hfutthesis-common.sty` 提供统一的交叉引用辅助命令。
- `cls/hfutthesis-bachelor.sty` 放置本科模板的补充命令与扩展。

## 使用方式

现在的目标用法是：

- 只在 `main.tex` 中填写论文基本信息
- 只在 `main.tex` 中管理章节顺序
- 具体内容只写在 `chapters/*.tex`
- `cls/` 不需要再手工修改

主文件当前写法如下：

```latex
\documentclass[
  bachelor,
  language=chinese,
  font=times,
  cite-style=super,
  output=print,
]{hfutthesis}
```

论文元数据通过 `\hfutsetup{...}` 填写，至少应提供：

- `title`
- `title*`
- `author`
- `author*`
- `stuID`
- `speciality`
- `department`
- `hfuteryear`
- `supervisor`
- `date`
- `keywords`
- `keywords*`

正文部分通过 `\hfutbodychapters` 统一维护，例如：

```latex
\newcommand{\hfutbodychapters}{%
  \hfutchapterinclude{02-introduction}
  \hfutchapterinclude{03-relatedwork}
  \hfutchapterinclude{04-method}
}
```

新增章节时：

1. 复制 `chapters/00-chapter-template.tex`
2. 改名为新的章节文件，例如 `07-appendix.tex`
3. 在 `main.tex` 的 `\hfutbodychapters` 中加入 `\hfutchapterinclude{07-appendix}`

类中已封装高层命令：

- `\hfutmakefront`：封面、声明、前置页码初始化
- `\hfutmakelists`：目录、插图清单、表格清单
- `\hfutmain`：正文开始
- `\hfutback`：参考文献开始
- `\hfutchapterinclude{...}`：统一包含章节

## 编译方式

在 `template_test/` 目录下执行：

```bash
xelatex main.tex
bibtex main
xelatex main.tex
xelatex main.tex
```

说明：

- 参考文献使用 `BibTeX`，不要改成 `biber`
- `references/main.bib` 是参考文献数据库
- `hfutthesis-numerical.bst` 为 HFUT 原始数值型样式

## 校验重点

- 是否无编译报错、无模板类声明 warning
- 封面、中英文内封、声明页、摘要、目录、图表清单、正文、参考文献、致谢顺序是否正确
- 前置部分是否使用罗马数字页码，正文是否从阿拉伯数字 `1` 开始
- 页眉是否为“合肥工业大学本科毕业设计（论文）”
- 参考文献是否按 BibTeX 正常生成

## 注意事项

1. 不要手工修改 `.aux`、`.bbl`、`.toc`、`.lof`、`.lot`、`.log` 等生成文件。
2. 若正文示例图片缺失，当前章节会使用占位框保证模板可编译。
