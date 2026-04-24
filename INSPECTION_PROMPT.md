# 检查任务：审查 `合肥工业大学毕业设计（论文）LaTeX模板版式说明.md`

## 任务背景

本任务要求你作为严格的文档审校员，审查 `合肥工业大学毕业设计（论文）LaTeX模板版式说明.md` 是否正确描述了 `hfutthesis-base.cls` 和 `hfutthesis.cls` 的实际版式参数。

**重要**：你检查的是"MD文档是否正确描述了cls的实际内容"，而非"MD文档是否符合原始Word规范"。所有数值必须以cls源码为准，不能参照任何其他文档。

---

## 必须执行的检查步骤

### 第一步：完整读取所有源文件

必须读取以下**所有**文件，不能跳过任何部分：

1. `cls/hfutthesis-base.cls`（基础类别，485行）
2. `hfutthesis.cls`（入口类别，67行）

读取时不要预判"哪些行重要"，所有行同等对待。

### 第二步：用grep提取所有关键参数

从cls中提取以下所有定义行，**逐项**与MD对照：

```
# 字号相关
grep -n "zihao{" cls/hfutthesis-base.cls
grep -n "@setfontsize" cls/hfutthesis-base.cls
grep -n "fontsize{" cls/hfutthesis-base.cls

# 边距/几何相关
grep -n "geometry" cls/hfutthesis-base.cls
grep -n "newgeometry" cls/hfutthesis-base.cls

# 段距相关
grep -n "beforeskip" cls/hfutthesis-base.cls
grep -n "afterskip" cls/hfutthesis-base.cls

# 字体相关
grep -n "songti\|heiti\|rmfamily\|bfseries" cls/hfutthesis-base.cls

# 页面样式
grep -n "fancyhead\|fancyfoot\|pagestyle" cls/hfutthesis-base.cls

# 间距相关
grep -n "bibsep\|parindent\|parskip" cls/hfutthesis-base.cls

# 封面/扉页参数
grep -n "fontsize{" cls/hfutthesis-base.cls  # 重点看第282-368行
```

### 第三步：逐项对照检查

将grep结果与MD中的以下关键节进行**一对一**核查：

| MD中的节 | 需核查的关键项 |
|---------|--------------|
| 1.1 幅面与页边距 | 上下左右边距数值、页眉高度、headsep、footskip |
| 1.2 默认字体与字号 | 章/节/小节/正文/页眉的字体、字号、字重 |
| 1.3 行距与段距 | beforeskip/afterskip 的具体 bp 值 |
| 1.4 页面样式 | 页眉文字内容、字体字号、页码格式 |
| 2. 封面 | 22bp/42bp/16bp 等具体数值 |
| 3. 中文扉页 | 22bp/40bp/30bp/15bp 等具体数值 |
| 4. 英文扉页 | 16bp/18bp/30bp/31bp 等具体数值 |
| 5. 中文摘要 | 标题字号（重要：确认是小二18bp还是12bp） |
| 6. 英文摘要 | 标题字号（重要：确认是小二18bp还是12bp） |
| 7. 目录 | 标题字号（同上） |
| 8. 插图/表格清单 | 标题字号（同上） |
| 9. 正文章节 | beforeskip/afterskip 数值 |
| 10. 公式 | 编号格式 |
| 11. 图/12. 表 | 图题表题的字号（small≈五号） |
| 13. 参考文献 | bibfont、bibsep |
| 14. 致谢 | 标题字号（同上） |
| 15. 附录 | 标题字号（同上） |
| 参数速查表 | 所有数值与各节是否一致 |

### 第四步：特别注意"继承格式"陷阱

以下元素的标题字号**不是默认的12bp**，而是继承自 `\chapter*` 格式（小二/18bp），因为它们通过 `\hfut@specialchapter` 调用 `\chapter*{}`：

- 摘要（abstract环境 → `\hfut@specialchapter{摘...}`）
- 英文摘要（abstract*环境 → `\hfut@specialchapter{ABSTRACT}`）
- 目录（`\tableofcontents` → `\hfut@specialchapter`）
- 插图清单（`\listoffigures` → `\hfut@specialchapter`）
- 表格清单（`\listoftables` → `\hfut@specialchapter`）
- 致谢（acknowledgements环境 → `\hfut@specialchapter{致...}`）
- 附录（\appendix重定义）

这些元素的格式由 cls 第 154 行 `format = \centering\heiti\bfseries\zihao{3}` 决定，但因为是 `\chapter*` 所以字号对应小二（18bp）而非三号（16bp）。

**如果MD把这些标题写成"12bp（默认）"，则错误。正确应为"小二（18bp）"。**

---

## 审查要求

- **必须基于cls实际内容给出结论**，不能凭猜测
- **每条结论都要有证据**，引用cls中的具体行号和原文
- 先给问题，再给优点，不要泛泛而谈
- 如果通过，列出残留风险点
- 不要改写全文，只给审查报告和最小修改建议

---

## 输出格式（严格按此格式）

```
1. 总体结论：通过 / 基本通过 / 不通过（3选1）

2. 严重问题（若无写"无"）
   - [问题标题]
   - 证据："cls第X行: ..."
   - 影响：
   - 建议（最小改动）：

3. 一般问题（若无写"无"）
   - 同上格式

4. 优点（3-5条）
   - [优点] + 证据

5. 最小修改清单（可直接执行）
   - 1)
   - 2)
   - 3)

6. 复检结论标准（改完后如何判定通过）
   - [可验证标准1]
   - [可验证标准2]
```

---

## 历史踩坑记录（供检查参考）

以下问题在之前的版本中出现过，检查时需重点验证是否仍然存在：

1. **摘要/目录/致谢/附录标题字号**：曾被错误写成"12bp（默认）"，应为"小二（18bp）"
2. **条标题字重**：曾被错误写成"常规字重"，实际cls中subsubsection是加粗（\bfseries）
3. **边距数值**：曾被错误写成3cm/2.8cm，实际cls中是2.54cm/3.17cm
4. **正文行距**：曾被错误写成22磅，实际cls中是20bp
5. **英文关键词大小写**：cls第422行是 `Keywords:` 不是全大写，检查MD是否错误描述了全大写

---

*本检查任务由 AI 自我反思生成，用于规范后续审查工作流程。*
