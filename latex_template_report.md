# 合肥工业大学 LaTeX 论文模板检查报告

## 一、纸张与幅面

| 参数 | 值 |
|------|-----|
| 纸张 | A4 (210mm × 297mm) |
| 上边距 | 3 cm |
| 下边距 | 3 cm |
| 左边距 | 2.8 cm |
| 右边距 | 2.8 cm |
| headheight | 0.75 cm |
| headsep | 0.29 cm |
| footskip | 1.04 cm |

**版心计算**：正文宽度 = 210 - 2.8×2 = 204.4mm

---

## 二、字体字号

### 2.1 正文字体

| 项目 | 设置 |
|------|------|
| 正文字号 | 12 bp（五号） |
| 行距 | 22 bp（单倍行距） |
| 西文字体 | Times New Roman（默认） |
| 中文字体 | 宋体 (SimSun) |

### 2.2 章节标题（本科生）

| 级别 | 字体 | 字号 | 行距 | 特殊格式 |
|------|------|------|------|----------|
| 章 | 黑体 (sffamily bfseries) | 16 bp | 22 bp | 居中，段前/段后 22bp |
| 一级节 | 黑体 (sffamily) | 12 bp | 22 bp | 段前/段后 11bp |
| 二级节 | 宋体加粗 (rmfamily bfseries) | 12 bp | 22 bp | 段前/段后 11bp |
| 三级节 | 宋体 (rmfamily) | 12 bp | 22 bp | 序号格式 (n)，缩进2字 |
| 段 | 宋体加粗 | 12 bp | 22 bp | runin式，段后1字宽 |
| 子段 | 宋体 | 12 bp | 22 bp | runin式 |

### 2.3 封面/内封字体

| 位置 | 字号 |
|------|------|
| 论文标题（中文封面） | 42 bp，黑体 |
| 论文标题（英文封面） | 22 bp |
| 学校名称 | 22 bp |
| 标题信息表 | 16 bp |

### 2.4 摘要字体

| 位置 | 格式 |
|------|------|
| 中文摘要标题 | 18 bp，黑体，居中 |
| 英文摘要标题 | Large，黑体，居中 |

---

## 三、行距与间距

### 3.1 段落格式

| 参数 | 值 |
|------|-----|
| 段前缩进 | 2 ccwd（2个中文字符宽度） |
| 段间距 | 0 bp |
| 行距倍数 | 1（单倍） |
| 自动缩进 | 启用（首行缩进） |

### 3.2 浮动体间距

| 参数 | 值 |
|------|-----|
| floatsep（浮动体之间） | 6 bp |
| textfloatsep（浮动体与文字） | 6 bp |
| intextsep（行内浮动体） | 12 bp |

### 3.3 列表间距

所有列表参数均设为 0pt：partopsep, topsep, itemsep, parsep

---

## 四、页眉与页脚

### 4.1 普通页

| 位置 | 内容 | 字体 |
|------|------|------|
| 页眉 | 合肥工业大学本科毕业设计（论文） | 10.5bp，20.475bp行距，居中 |
| 页眉线 | 0.4 pt | - |
| 页脚 | 页码 | 10.5bp，居中 |

### 4.2 空白页（plain 样式）

- 无页眉
- 页脚显示页码
- 页眉线宽度为 0 pt

### 4.3 章节首页

- 使用 `ps@chapter` 样式
- 无页眉页脚

---

## 五、参考文献

| 项目 | 设置 |
|------|------|
| 标题名 | 参考文献 |
| 正文字体 | 10.5 bp |
| 行距 | 20 bp |
| 续行缩进 | 2.5 字符 |
| 参考文献样式 | hfutthesis-numerical.bst |
| 引用方式 | 上标 (super) |
| 加入目录 | 是 |

---

## 六、目录与图表清单

### 6.1 目录

| 项目 | 设置 |
|------|------|
| 目录名 | 目 录 |
| 章节层次 | 4 级 (secnumdepth=4) |

### 6.2 插图/表格清单

| 项目 | 设置 |
|------|------|
| 插图清单名 | 插图清单 |
| 表格清单名 | 表格清单 |

---

## 七、文档类与依赖

| 项目 | 设置 |
|------|------|
| 基类 | ctexbook |
| scheme | plain |
| 字号 | zihao=-4（小四） |
| 编译引擎 | XeLaTeX（必需） |
| 参考文献后端 | BibTeX（不支持 biber） |

---

## 八、模板文件结构

```
hfutthesis.cls              % 主入口类
├── hfutthesis-base.cls     % 基础类（核心格式定义）
├── hfutthesis-common.sty   % 通用辅助命令
└── hfutthesis-bachelor.sty % 本科生特定补丁

config/
├── fonts.tex               % 字体配置
├── geometry.tex            % 页面布局
└── listings.tex            % 代码清单配置

utils/
└── macros.tex              % 常用宏命令
```

---

## 九、关键代码位置索引

| 功能 | 文件 | 行号 |
|------|------|------|
| 页面布局 | config/geometry.tex | 16-23 |
| 字体配置 | config/fonts.tex | 全文 |
| 章节标题格式 | hfutthesis-base.cls | 2053-2236 |
| 页眉页脚 | config/geometry.tex | 29-49 |
| 参考文献格式 | hfutthesis-base.cls | 2855-2888 |
| 正文字号行距 | hfutthesis-base.cls | 587-604 |
| 段落缩进 | config/geometry.tex | 67 |
| 浮动体间距 | config/geometry.tex | 56-60 |

---

## 十、ctexset 章节格式详解

### 10.1 章标题 (chapter)

```latex
format     = \centering\fontsize{16bp}{22bp}\sffamily\bfseries\selectfont
nameformat = \rmfamily\bfseries
number     = \thechapter
aftername  = \hspace{\ccwd}
beforeskip = 22bp
afterskip  = 22bp
fixskip    = true
```

### 10.2 一级节标题 (section)

```latex
format     = \sffamily\fontsize{12bp}{22bp}\selectfont
beforeskip = 11bp
afterskip  = 11bp
nameformat = \rmfamily\bfseries
```

### 10.3 二级节标题 (subsection)

```latex
format     = \rmfamily\bfseries\fontsize{12bp}{22bp}\selectfont
beforeskip = 11bp
afterskip  = 11bp
indent     = \z@
```

### 10.4 三级节标题 (subsubsection)

```latex
format     = \rmfamily\fontsize{12bp}{22bp}\selectfont
number     = (\arabic{subsubsection})
aftername  = \hspace{0.5\ccwd}
beforeskip = \z@
afterskip  = \z@
indent     = 2\ccwd
```

### 10.5 段标题 (paragraph)

```latex
format     = \rmfamily\bfseries\fontsize{12bp}{22bp}\selectfont
number     = {}
name       = {}
aftername  = {}
beforeskip = \z@
afterskip  = \ccwd
indent     = 2\ccwd
runin      = true
```

### 10.6 子段标题 (subparagraph)

```latex
format     = \rmfamily\fontsize{12bp}{22bp}\selectfont
number     = {}
name       = {}
aftername  = {}
beforeskip = \z@
afterskip  = \ccwd
indent     = 2\ccwd
runin      = true
```

---

## 十一、注意事项

1. **必须使用 XeLaTeX 编译**，模板内部检查 ifXeTeX 条件
2. **参考文献必须用 BibTeX**，不支持 biblatex/biber
3. **本科默认 openany**，非双面打印
4. **cite-style=super** 时引用为上标形式
5. 模板支持 windows/mac/ubuntu/fandol 四种字体集自动检测
6. 西文字体可选择：times, termes, stix, xits, libertinus, newcm, lm, newtx

---

## 十二、快捷命令

| 命令 | 功能 |
|------|------|
| `\hfutmakefront` | 生成封面、声明、前置部分初始化 |
| `\hfutmakelists` | 生成目录、插图清单、表格清单 |
| `\hfutmain` | 正文开始 |
| `\hfutback` | 参考文献开始 |
| `\hfutchapterinclude{xxx}` | 包含章节文件 |

---

*报告生成时间：2026-04-21*
