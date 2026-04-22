# LaTeX 模板与写作规范对比报告

## 一、已完全实现部分 ✓

| 项目 | 规范要求 | 模板实现 | 状态 |
|------|----------|----------|------|
| 纸张幅面 | A4 (210mm×297mm) | a4paper | ✓ |
| 上、下边距 | 3 cm | vmargin=3cm | ✓ |
| 左、右边距 | 2.8 cm | hmargin=2.8cm | ✓ |
| 正文字号 | 小四号 (~12pt) | 12bp | ✓ |
| 正文行距 | 22磅固定行距 | \linespread{1}, 22bp | ✓ |
| 段前缩进 | 2字符 | parindent=2\ccwd | ✓ |
| 一级标题字体 | 黑体，加粗 | sffamily bfseries | ✓ |
| 二级标题字体 | 黑体 | sffamily | ✓ |
| 三级标题字体 | 宋体，加粗 | rmfamily bfseries | ✓ |
| 页眉内容 | "合肥工业大学本科毕业设计（论文）" | 已实现 | ✓ |
| 页眉字号 | 五号 (10.5pt) | 10.5bp | ✓ |
| 西文字体 | Times New Roman | font=times | ✓ |
| 参考文献样式 | hfutthesis-numerical | 已实现 | ✓ |
| 目录 | 有 | 已实现 | ✓ |
| 插图/表格清单 | 有 | 已实现 | ✓ |
| 页码-前置部分 | 罗马数字 | Roman | ✓ |
| 页码-正文 | 阿拉伯数字 | arabic | ✓ |

---

## 二、需要补充/改进的部分

### 2.1 标题段前段后间距（⚠️ 需调整）

**规范要求：**
- 一级标题：段前、段后各设 **1行间距**
- 二级、三级标题：段前、段后各设 **0.5行间距**

**模板实现：**
```latex
chapter = {
  beforeskip = 22bp,  % 研究生16bp
  afterskip  = 22bp,  % 研究生16bp
}
section = {
  beforeskip = 11bp,
  afterskip  = 11bp,
}
```

**问题：** 规范中的"1行间距"是相对于当前字号而言的（三号约16bp），而模板使用的是固定值22bp。这会导致：
- 章标题 beforeskip=22bp 不是"1行"而是约1.4行
- 与规范要求的视觉效果不一致

**建议修改：**
```latex
chapter = {
  beforeskip  = 16bp,   % 约1行间距（三号字）
  afterskip   = 16bp,
}
section = {
  beforeskip  = 8bp,    % 约0.5行间距
  afterskip   = 8bp,
}
```

---

### 2.2 公式编号格式（❌ 未实现）

**规范要求：**
- 序号用阿拉伯数字按**章编序**，如 (6-10)
- 序号排在版面**右侧**，与右边距相等
- 公式与序号之间不加任何线段

**模板现状：** 未设置公式编号样式

**建议添加：**
```latex
\usepackage{amsmath}
\numberwithin{equation}{chapter}  % 按章编号
\makeatletter
\def\tagform@#1{\maketag@@@{(\ignorespaces#1\unskip\@@italiccorr)}}
\makeatother
```

---

### 2.3 图表标题格式（⚠️ 部分实现）

**规范要求：**
- 宋体，**五号**（约10.5pt）
- **单倍行距**
- 段前、段后各设 **0.5行间距**

**模板实现：** (hfutthesis-base.cls:2559-2567)
```latex
\captionsetup{
  font           = hfut,
  labelfont      = bf,
  textfont       = bf,
  labelsep       = quad,
  skip           = 11bp,
}
```

**问题：** `skip=11bp` 是固定值，不能随字号自动调整

**建议修改：**
```latex
\captionsetup{
  font           = {small,rmfamily},
  labelfont      = bf,
  textfont       = bf,
  labelsep       = quad,
  skip           = 6bp,      % 约0.5行间距（五号字约10.5pt）
  aboveskip      = 6bp,
  belowskip      = 6bp,
}
```

---

### 2.4 摘要标题格式（⚠️ 需微调）

**规范要求：**
- 宋体，小二号，加粗
- 居中
- **段前0.5行、段后1.5行间距**

**模板实现：** (hfutthesis-base.cls:2279)
```latex
\newenvironment{abstract}{
  ...
  \ctexset{chapter/format=\centering\Large\selectfont\bfseries}%
}
```

**问题：** `\Large` 约18bp，不够精确；缺少 beforeskip/afterskip 设置

**建议修改：**
```latex
\ctexset{
  chapter/format = {
    \centering
    \fontsize{18bp}{18bp}\sffamily\bfseries\selectfont
  },
  chapter/beforeskip = 9bp,   % 约0.5行间距
  chapter/afterskip  = 27bp,  % 约1.5行间距
}
```

---

### 2.5 关键词格式（❌ 未单独设置）

**规范要求：**
- 宋体，小四，加粗
- **段前为1行间距，段后为0**

**模板实现：** 直接跟随正文格式

**建议添加：**
```latex
\newenvironment{abstract}{
  ...
  \par\vskip 16bp  % 段前1行间距
  \textbf{关键词：}\hfut@keywords@text\par
  \vskip 0bp       % 段后0
}
```

---

### 2.6 致谢/附录标题格式（⚠️ 需微调）

**规范要求：**
- 宋体，小二，加粗
- 居中
- 单倍行距，**段前0.5倍、段后1.5行间距**

**模板实现：** 使用通用 chapter 格式 (16bp)

**问题：** 致谢/附录标题字号应为"小二号"(18bp)，不是"三号"(16bp)

**建议修改：** 在 acknowledgements 环境中单独设置
```latex
\newenvironment{acknowledgements}{%
  \ctexset{
    chapter/format = {
      \centering
      \fontsize{18bp}{18bp}\rmfamily\bfseries\selectfont
    },
    chapter/beforeskip = 9bp,
    chapter/afterskip  = 27bp,
  }
  ...
}
```

---

### 2.7 脚注/注释功能（❌ 论文要求未实现）

**规范要求（论文）：**
> "注释：在论文写作过程中，有些问题需要在正文之外加以阐述和说明（放在当页页脚）。"

**模板现状：** 加载了 footmisc 但没有特殊配置

**建议：** 已具备基础脚注功能，如需可添加：
```latex
\usepackage{footmisc}
\addtolength{\footskip}{0.5cm}  % 调整页脚位置给脚注留空间
```

---

### 2.8 目录标题格式（⚠️ 需微调）

**规范要求：**
- 宋体，小二号，加粗
- 居中
- 单倍行距，**段前0.5行、段后1.5行间距**

**模板实现：** 使用通用章节格式

**建议：** 目录本身是 chapter* 环境，需要单独设置

---

### 2.9 表格内容格式（⚠️ 部分提及）

**规范要求：**
> "表格内的文字格式采用单倍行距，段前、段后各设0.25行间距"

**模板现状：** 未单独设置表格内文字格式

**建议：** 如需可添加
```latex
\usepackage{etoolbox}
\AtBeginEnvironment{tabular}{\small}
```

---

## 三、规范与模板对照表

| 规范条目 | 模板状态 | 说明 |
|----------|----------|------|
| 一级标题：黑体，三号，加黑，居中 | ✓ | 16bp≈三号 |
| 二级标题：黑体，小四号，左对齐 | ✓ | 12bp=小四 |
| 三级标题：宋体，加黑，小四号，左对齐 | ✓ | |
| 正文：宋体，小四号，左对齐，首行缩进2字符 | ✓ | |
| 页眉页脚：宋体，五号，居中 | ✓ | 10.5bp |
| 数字字母：Times New Roman | ✓ | |
| 正文行距：22磅固定行距 | ✓ | |
| 一级标题：段前段后各1行间距 | ⚠️ | 22bp≠1行(16bp) |
| 二级三级标题：段前段后各0.5行间距 | ⚠️ | 11bp≠0.5行(8bp) |
| 公式按章编号 (6-10) | ❌ | 未实现 |
| 图表标题：五号，单倍行距，段前段后0.5行 | ⚠️ | skip=11bp固定值 |
| 摘要标题：小二号，段前0.5行后1.5行 | ⚠️ | 需精确设置 |
| 关键词：段前1行间距，段后0 | ❌ | 未单独设置 |
| 致谢/附录：小二号，段前0.5行后1.5行 | ⚠️ | 用的是三号16bp |
| 注释（论文）：放当页页脚 | ⚠️ | footmisc已加载 |
| 表内文字：单倍行距，段前段后0.25行 | ❌ | 未设置 |

---

## 四、总结

**已完成度：约 80%**

模板已基本实现写作规范的核心格式要求，主要差距在于：

1. **间距精确度**：使用了固定 bp 值而非"行间距"概念
2. **公式编号**：完全缺失
3. **部分标题格式**：摘要、致谢、附录的标题字号/间距需精确调整
4. **关键词格式**：未单独设置

建议优先实现公式编号功能，这是工科论文的必备要求。

---

*对比时间：2026-04-21*
*规范来源：合肥工业大学毕业设计（论文）写作规范.docx*
