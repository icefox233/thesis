# 合肥工业大学 LaTeX 论文模板格式报告

> 本报告基于对 `hfutthesis-base.cls`、 `hfutthesis-common.sty`、 `hfutthesis-bachelor.sty`、 `main.tex` 的源码分析生成，2026-04-22。

---

## 一、纸张与页面布局

| 参数 | 值 |
|------|-----|
| 纸张 | A4 (210mm × 297mm) |
| 上/下边距 | 3 cm |
| 左/右边距 | 2.8 cm |
| headheight | 0.75 cm |
| headsep | 0.75 cm |
| footskip | 1.5 cm |

**版心计算**：正文宽度 = 210 - 2.8×2 = **204.4mm**

**代码位置**：`cls/hfutthesis-base.cls:1473-1480`

---

## 二、字体字号

### 2.1 正文字体

| 项目 | 设置 |
|------|------|
| 正文字号 | 12 bp（五号） |
| 行距 | 22 bp（单倍行距） |
| 西文字体 | Times New Roman（默认） |
| 中文字体 | 宋体 (SimSun) |

**代码位置**：`cls/hfutthesis-base.cls:587-604`

### 2.2 章节标题（本科生）

| 级别 | 字体 | 字号 | beforeskip | afterskip | 特殊 |
|------|------|------|-----------|-----------|------|
| 章 | 黑体 (sffamily bfseries) | 16 bp | 22 bp | 22 bp | 居中，fixskip=true |
| 一级节 | 黑体 (sffamily) | 12 bp | 11 bp | 11 bp | - |
| 二级节 | 宋体加粗 (rmfamily bfseries) | 12 bp | 11 bp | 11 bp | - |
| 三级节 | 宋体 (rmfamily) | 12 bp | 0 | 0 | 序号 (n)，缩进2字 |
| 段 | 宋体加粗 | 12 bp | 0 | 1字宽 | runin式 |
| 子段 | 宋体 | 12 bp | 0 | 1字宽 | runin式 |

**代码位置**：`cls/hfutthesis-base.cls:2161-2217`

### 2.3 封面/内封字体

| 位置 | 字号 |
|------|------|
| 论文标题（中文封面） | 42 bp，黑体 |
| 论文标题（英文封面） | 22 bp |
| 学校名称 | 22 bp |
| 标题信息表 | 16 bp |

**代码位置**：`cls/hfutthesis-base.cls:1833-1941`

### 2.4 摘要字体

| 位置 | 格式 |
|------|------|
| 中文摘要标题 | `\Large` (≈18bp)，黑体，居中 |
| 英文摘要标题 | `\Large` (≈18bp)，黑体，居中 |
| 关键词 | 加粗，前缀"关键词：" |

**代码位置**：`cls/hfutthesis-base.cls:2265-2290`

---

## 三、行距与间距

### 3.1 段落格式

| 参数 | 值 |
|------|-----|
| 段前缩进 | 2 ccwd（2个中文字符宽度） |
| 段间距 | 0 bp |
| 行距倍数 | 1（单倍） |
| 自动缩进 | 启用 |

**代码位置**：`cls/hfutthesis-base.cls:2419-2426`

### 3.2 浮动体间距

| 参数 | 值 |
|------|-----|
| floatsep（浮动体之间） | 6 bp |
| textfloatsep（浮动体与文字） | 6 bp |
| intextsep（行内浮动体） | 12 bp |

**代码位置**：`cls/hfutthesis-base.cls:2515-2517`

### 3.3 列表间距

所有列表参数设为 0pt：partopsep, topsep, itemsep, parsep

**代码位置**：`cls/hfutthesis-base.cls:2467-2484`

---

## 四、页眉与页脚

### 4.1 普通页

| 位置 | 内容 | 字体 |
|------|------|------|
| 页眉 | 合肥工业大学本科毕业设计（论文） | 10.5bp，20.475bp行距，居中 |
| 页眉线 | 0.4 pt | - |
| 页脚 | 页码 | 10.5bp，居中 |

**代码位置**：`cls/hfutthesis-base.cls:1490-1506`

### 4.2 空白页（plain 样式）

- 无页眉
- 页眉线宽度为 0 pt
- 页脚显示页码

**代码位置**：`cls/hfutthesis-base.cls:1515-1523`

### 4.3 章节首页

- 使用 `ps@chapter` 样式
- 无页眉页脚

**代码位置**：`cls/hfutthesis-base.cls:1526-1527`

---

## 五、参考文献

| 项目 | 设置 |
|------|------|
| 标题名 | 参考文献 |
| 正文字体 | 10.5 bp |
| 行距 | 20 bp |
| 续行缩进 | 2.5 字符 (2.5\ccwd) |
| 参考文献样式 | hfutthesis-numerical.bst |
| 引用方式 | 上标 (super) |
| 加入目录 | 是 |

**代码位置**：`cls/hfutthesis-base.cls:2855-2891`

---

## 六、目录与图表清单

### 6.1 目录

| 项目 | 设置 |
|------|------|
| 目录名 | 目  录 |
| 章节层次 | 4 级 (secnumdepth=4) |
| 目录线 | 点线填充 (9bp间隔) |

**代码位置**：`cls/hfutthesis-base.cls:2308-2331`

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

**代码位置**：`cls/hfutthesis-base.cls:379`

---

## 八、模板文件结构（实际加载）

```
hfutthesis.cls                    % 主入口类（仅转发）
└── cls/
    ├── hfutthesis-base.cls        % 核心格式定义（实际生效）
    ├── hfutthesis-common.sty      % 通用辅助命令
    └── hfutthesis-bachelor.sty    % 本科生特定补丁
```

---

## 九、关键代码位置索引

| 功能 | 文件 | 行号 |
|------|------|------|
| 页面布局 (geometry) | cls/hfutthesis-base.cls | 1473-1480 |
| 页眉页脚 (fancyhdr) | cls/hfutthesis-base.cls | 1484-1523 |
| 正文字号行距 | cls/hfutthesis-base.cls | 587-604 |
| 段落缩进 | cls/hfutthesis-base.cls | 2419-2426 |
| 浮动体间距 | cls/hfutthesis-base.cls | 2515-2517 |
| 章节标题格式 | cls/hfutthesis-base.cls | 2161-2217 |
| 摘要环境 | cls/hfutthesis-base.cls | 2265-2290 |
| 目录格式 | cls/hfutthesis-base.cls | 2308-2331 |
| 参考文献格式 | cls/hfutthesis-base.cls | 2855-2891 |
| 封面生成 | cls/hfutthesis-base.cls | 1833-1954 |
| 图表标题 | cls/hfutthesis-base.cls | 2551-2567 |
| 列表环境 | cls/hfutthesis-base.cls | 2467-2484 |

---

## 十、ctexset 章节格式详解（本科生）

```latex
chapter = {
  format     = \centering\fontsize{16bp}{22bp}\sffamily\bfseries\selectfont,
  nameformat  = \rmfamily\bfseries,
  number      = \thechapter,
  aftername   = \hspace{\ccwd},
  beforeskip  = 22bp,
  afterskip   = 22bp,
  fixskip     = true,
}
section = {
  format     = \sffamily\fontsize{12bp}{22bp}\selectfont,
  beforeskip = 11bp,
  afterskip  = 11bp,
  nameformat = \rmfamily\bfseries,
}
subsection = {
  format     = \rmfamily\bfseries\fontsize{12bp}{22bp}\selectfont,
  beforeskip = 11bp,
  afterskip  = 11bp,
  indent     = \z@,
}
subsubsection = {
  format     = \rmfamily\fontsize{12bp}{22bp}\selectfont,
  number     = (\arabic{subsubsection}),
  aftername  = \hspace{0.5\ccwd},
  beforeskip = \z@,
  afterskip  = \z@,
  indent     = 2\ccwd,
}
paragraph = {
  format     = \rmfamily\bfseries\fontsize{12bp}{22bp}\selectfont,
  number     = {},
  name       = {},
  aftername  = {},
  beforeskip = \z@,
  afterskip  = \ccwd,
  indent     = 2\ccwd,
  runin      = true,
}
subparagraph = {
  format     = \rmfamily\fontsize{12bp}{22bp}\selectfont,
  number     = {},
  name       = {},
  aftername  = {},
  beforeskip = \z@,
  afterskip  = \ccwd,
  indent     = 2\ccwd,
  runin      = true,
}
```

---

## 十一、快捷命令

| 命令 | 功能 |
|------|------|
| `\hfutmakefront` | 生成封面、声明、前置部分初始化 |
| `\hfutmakelists` | 生成目录、插图清单、表格清单 |
| `\hfutmain` | 正文开始 |
| `\hfutback` | 参考文献开始 |
| `\hfutchapterinclude{xxx}` | 包含章节文件 |

---

## 十二、孤立文件（从未加载）

以下文件存在于项目中但**从未被任何文件加载**，对编译无实际影响：

| 文件 | 说明 |
|------|------|
| config/geometry.tex | 页面布局配置（未被 main.tex 或 cls 文件引用） |
| config/fonts.tex | 字体配置（未被加载） |
| config/listings.tex | 代码高亮配置（未被加载） |
| utils/macros.tex | 常用宏命令（未被加载） |

---

## 十三、项目结构优化建议

### 13.1 当前问题

1. **config/ 和 utils/ 目录是孤立的** — 这些文件从未被 main.tex 或任何 .cls/.sty 文件引用或 `\input`，对编译没有任何作用。

2. **存在重复配置风险** — config/geometry.tex 中的 geometry 设置与 hfutthesis-base.cls:1473-1480 重复（headsep/footskip 值不同），如被加载会造成冲突。

3. **冗余文件造成困惑** — 用户可能误以为需要手动加载这些文件，或基于这些文件编写文档，导致配置不生效。

### 13.2 优化方案

**方案 A：整合到 cls/ 架构（推荐）**

```
cls/
├── hfutthesis-base.cls        % 保留
├── hfutthesis-common.sty      % 保留
├── hfutthesis-bachelor.sty    % 保留
├── hfutthesis-geometry.sty    % 新增：从 config/geometry.tex 迁移
├── hfutthesis-fonts.sty       % 新增：从 config/fonts.tex 迁移
└── hfutthesis-listings.sty    % 新增：从 config/listings.tex 迁移
```

在 `hfutthesis-base.cls` 末尾或新增的 `hfutthesis-common.sty` 中按需加载这些配置。

**方案 B：彻底删除**

如果 config/ 和 utils/ 目录的内容确实不需要，直接删除，避免用户困惑。

**方案 C：作为用户可选项**

如果 config/ 和 utils/ 是给用户选择性加载的，需在 README.md 中明确说明使用方法（例如 `\input{config/geometry}`）。

### 13.3 是否分开写更好？

**分开写的优势**：
- 配置分散，便于按功能模块查找
- 用户可选择性加载特定配置
- 避免单个文件过长

**分开写的劣势**：
- 需要在主类中明确引用，否则不生效
- 增加文件数量，降低可维护性
- 需要清晰的加载顺序

**建议**：
- 如果模板功能稳定，**保持现有架构**（在 hfutthesis-base.cls 中集中定义）
- 如果用户需要自定义字体/布局，**通过选项机制**（如 `\hfutsetup{font=times}`）而不是独立文件
- **删除 config/ 和 utils/**，或将其内容迁移到 cls/ 中明确加载

---

## 十四、总结

当前模板的核心格式定义集中在 `hfutthesis-base.cls`，约 3200 行代码包含了所有必要的格式配置。config/ 和 utils/ 目录是孤立文件，建议清理或整合。项目整体结构清晰，入口简单（main.tex），适合用户使用。

---

*报告生成时间：2026-04-22*
