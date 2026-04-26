%%
%% hfutthesis-base.cls
%% Simplified undergraduate-only thesis class for HFUT
%%

\NeedsTeXFormat{LaTeX2e}[2017/04/15]
\ProvidesClass{cls/hfutthesis-base}[2026/04/23 v2.0.0  HFUT undergraduate thesis class]

\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{hfutthesis}{XeLaTeX is required to compile this template}{}
\fi

\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=hfut,prefix=hfut@}
\DeclareStringOption[bachelor]{degree}
\DeclareStringOption[chinese]{language}
\DeclareStringOption[times]{font}
\DeclareStringOption[super]{cite-style}
\DeclareStringOption[print]{output}
\DeclareVoidOption{bachelor}{\renewcommand\hfut@degree{bachelor}}
\DeclareVoidOption{chinese}{\renewcommand\hfut@language{chinese}}
\DeclareVoidOption{english}{\renewcommand\hfut@language{english}}
\DeclareVoidOption{print}{\renewcommand\hfut@output{print}}
\DeclareVoidOption{pdf}{\renewcommand\hfut@output{electronic}}
\DeclareVoidOption{super}{\renewcommand\hfut@cite@style{super}}
\DeclareVoidOption{numbers}{\renewcommand\hfut@cite@style{inline}}
\DeclareVoidOption{authoryear}{\renewcommand\hfut@cite@style{authoryear}}
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessKeyvalOptions*

\providecommand\hfut@cite@style{super}
\@ifundefined{hfut@cite-style}{}{%
  \expandafter\let\expandafter\hfut@cite@style\csname hfut@cite-style\endcsname
}

\LoadClass[UTF8,a4paper,openany,zihao=-4,scheme=plain,fontset=none]{ctexbook}

\RequirePackage{keyval}
\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{array}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{caption}
\RequirePackage{fancyhdr}
\RequirePackage{emptypage}
\RequirePackage{titletoc}
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{siunitx}
\RequirePackage[ruled,vlined,linesnumbered]{algorithm2e}
\RequirePackage[numbers,sort&compress]{natbib}
\RequirePackage{hyperref}

% 版式要求（人工核对版）：
% - 纸张：A4（210 mm x 297 mm）
% - 正文页边距：上 3 cm，下 3 cm，左 2.8 cm，右 2.8 cm
% - 页眉/页脚参数在此一并给出（headheight/headsep/footskip）
% 说明：封面和扉页是固定版式页，仍在 \maketitle 里单独控制。
\geometry{
  a4paper,
  top=3cm,
  bottom=3cm,
  left=2.8cm,
  right=2.8cm,
  headheight=15pt,
  headsep=0.8cm,
  footskip=1.0cm
}

\newcommand\hfut@setmainfont{%
  \edef\hfut@fontname{\hfut@font}%
  \def\hfut@fonttermes{termes}%
  \ifx\hfut@fontname\hfut@fonttermes
    \setmainfont{TeX Gyre Termes}%
    \setsansfont{TeX Gyre Heros}%
    \setmonofont{TeX Gyre Cursor}[Scale=MatchLowercase]%
  \else
    \IfFontExistsTF{Times New Roman}{%
      \setmainfont{Times New Roman}%
      \setsansfont{Arial}%
      \IfFontExistsTF{Courier New}{%
        \setmonofont{Courier New}[Scale=MatchLowercase]%
      }{%
        \setmonofont{TeX Gyre Cursor}[Scale=MatchLowercase]%
      }%
    }{%
      \setmainfont{TeX Gyre Termes}%
      \setsansfont{TeX Gyre Heros}%
      \setmonofont{TeX Gyre Cursor}[Scale=MatchLowercase]%
    }%
  \fi
}

\newcommand\hfut@setcjkfont{%
  \IfFontExistsTF{SimSun}{%
    \setCJKmainfont{SimSun}[AutoFakeBold=2.5,ItalicFont=KaiTi]%
    \setCJKsansfont{SimHei}[AutoFakeBold=2.5]%
    \setCJKmonofont{FangSong}%
    \setCJKfamilyfont{hei}{SimHei}[AutoFakeBold=2.5]%
    \setCJKfamilyfont{song}{SimSun}[AutoFakeBold=2.5,ItalicFont=KaiTi]%
    \setCJKfamilyfont{kai}{KaiTi}[AutoFakeBold=2.5]%
    \setCJKfamilyfont{fs}{FangSong}[AutoFakeBold=2.5]%
  }{%
    \setCJKmainfont{FandolSong-Regular}[AutoFakeBold=2.5]%
    \setCJKsansfont{FandolHei-Regular}[AutoFakeBold=2.5]%
    \setCJKmonofont{FandolFang-Regular}%
    \setCJKfamilyfont{hei}{FandolHei-Regular}[AutoFakeBold=2.5]%
    \setCJKfamilyfont{song}{FandolSong-Regular}[AutoFakeBold=2.5]%
    \setCJKfamilyfont{kai}{FandolKai-Regular}[AutoFakeBold=2.5]%
    \setCJKfamilyfont{fs}{FandolFang-Regular}[AutoFakeBold=2.5]%
  }%
}

\hfut@setmainfont
\hfut@setcjkfont

\newcommand\songti{\CJKfamily{song}}
\newcommand\heiti{\CJKfamily{hei}}
\newcommand\kaiti{\CJKfamily{kai}}
\newcommand\fangsong{\CJKfamily{fs}}

\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\setlength{\emergencystretch}{2em}
\linespread{1.0}\selectfont
\raggedbottom
% 正文基准：宋体小四，固定 22 磅行距。
% 正文基础文本要求（人工核对版）：
% - 正文：宋体，小四，左对齐/两端对齐语义由段落环境决定
% - 首行缩进：2 字符（此处用 2em）
% - 段前/段后：0
% - 正文行距：固定 22 磅（见下方 \normalsize 的基线设置）
% - 数字与拉丁字母：Times New Roman（由 \setmainfont 分支保证）
\renewcommand\normalsize{%
  \@setfontsize\normalsize{12bp}{22bp}%
  \abovedisplayskip 10bp plus 2bp minus 5bp%
  \abovedisplayshortskip 0pt plus 2bp%
  \belowdisplayshortskip 6bp plus 2bp minus 2bp%
  \belowdisplayskip \abovedisplayskip
}
\normalsize

\DeclareCaptionFont{hfutcaption}{\songti\zihao{5}}
\captionsetup{
  font={hfutcaption},
  labelfont={hfutcaption},
  labelsep=space,
  justification=centering,
  singlelinecheck=true,
  skip=11bp
}
\captionsetup[figure]{position=bottom,aboveskip=11bp,belowskip=11bp}
\captionsetup[table]{position=top,aboveskip=11bp,belowskip=11bp}
% 图表题注要求（人工核对版）：
% - 图号/图名：宋体五号，置于图下方，单倍行距，段前段后各 0.5 行
% - 表号/表名：宋体五号，置于表上方，单倍行距，段前段后各 0.5 行
% 当前实现：caption 五号宋体；figure=bottom，table=top；aboveskip/belowskip=11bp（约 0.5 行）
% 说明：规范中的“仅有一幅图时图名前加附图”“图内文字小五/9pt、坐标单位”
% 与“表内文字单倍行距、段前段后各 0.25 行”属于浮动体内容层约束，
% 不能通过类文件对所有图表全局可靠强制，需由作者在具体图表环境中遵守。

\sisetup{
  group-minimum-digits = 4,
  inter-unit-product = \ensuremath{{}\cdot{}},
  separate-uncertainty = true
}

\SetAlgorithmName{算法}{算法}{算法清单}
\SetAlCapSkip{6bp}
\SetAlCapFnt{\small}
\SetAlCapNameFnt{\small}

\ctexset{
  chapter = {
    name = {第,章},
    nameformat = \heiti\bfseries,
    number = \chinese{chapter},
    format = \centering\heiti\bfseries\zihao{3},
    titleformat = {},
    aftername = \hspace{\ccwd},
    beforeskip = 22bp,
    afterskip = 22bp,
    fixskip = true
  },
  section = {
    format = \heiti\zihao{-4},
    beforeskip = 11bp,
    afterskip = 11bp
  },
  subsection = {
    format = \songti\bfseries\zihao{-4},
    beforeskip = 11bp,
    afterskip = 11bp
  },
  subsubsection = {
    format = \songti\zihao{-4},
    beforeskip = 11bp,
    afterskip = 11bp
  }
}
% 标题层级要求（人工核对版）：
% - 一级标题（章）：黑体三号加粗居中，段前 1 行，段后 1 行，单倍行距
% - 二级标题（节）：黑体小四，左对齐，段前/段后各 0.5 行
% - 三级标题（小节）：宋体小四加粗，左对齐，段前/段后各 0.5 行
% 当前实现：chapter 改为“第X章”（X 为中文数字）；section/subsection 的字号与前后距分别用
% 22bp、11bp 对应 1 行/0.5 行，保持 1.1 / 1.1.1 分级编号。

% 按人工核对版保留“第X章”显示；节、小节编号继续使用 1.1、1.1.1。
\renewcommand\thechapter{\chinese{chapter}}
\renewcommand\thesection{\arabic{chapter}.\arabic{section}}
\renewcommand\thesubsection{\thesection.\arabic{subsection}}
\renewcommand\thesubsubsection{\thesubsection.\arabic{subsubsection}}
\numberwithin{equation}{chapter}
\renewcommand\theequation{\arabic{chapter}-\arabic{equation}}
\renewcommand\thefigure{\arabic{chapter}.\arabic{figure}}
\renewcommand\thetable{\arabic{chapter}.\arabic{table}}

\renewcommand\contentsname{目\hspace{1em}录}
\renewcommand\listfigurename{插图清单}
\renewcommand\listtablename{表格清单}
\renewcommand\bibname{参考文献}
\renewcommand\figurename{图}
\renewcommand\tablename{表}
% 名称文本要求（人工核对版）：
% - 目录标题：目 录
% - 插图清单标题：插图清单
% - 表格清单标题：表格清单
% - 参考文献标题：参考文献
% - 图/表前缀：图、表

% 目录/图表清单条目要求（人工核对版）：
% - 条目字体：宋体小四
% - 行距：固定 22 磅
% - 缩进：一级左齐，二级缩进一格，三级缩进两格
% - 末端：点线引导至页码
\newcommand\hfut@leaders{\titlerule*[9bp]{.}}
\titlecontents{chapter}[0pt]{\songti\zihao{-4}\bfseries}
  {\contentspush{\thecontentslabel\hspace{0.5em}}}{}{\hfut@leaders\contentspage}
\titlecontents{section}[2em]{\songti\zihao{-4}}
  {\contentspush{\thecontentslabel\hspace{0.5em}}}{}{\hfut@leaders\contentspage}
\titlecontents{subsection}[4em]{\songti\zihao{-4}}
  {\contentspush{\thecontentslabel\hspace{0.5em}}}{}{\hfut@leaders\contentspage}
\newlength{\hfut@lof@label@width}
\settowidth{\hfut@lof@label@width}{图~9.99\quad}
\titlecontents{figure}[\hfut@lof@label@width]{\songti\zihao{-4}}
  {\contentslabel[\figurename~\thecontentslabel]{\hfut@lof@label@width}}{}{\hfut@leaders\contentspage}
\titlecontents{table}[\hfut@lof@label@width]{\songti\zihao{-4}}
  {\contentslabel[\tablename~\thecontentslabel]{\hfut@lof@label@width}}{}{\hfut@leaders\contentspage}

\fancypagestyle{hfutplain}{%
  \fancyhf{}
  \fancyhead[C]{\songti\zihao{5} 合肥工业大学本科毕业设计（论文）}
  \fancyfoot[C]{\songti\zihao{5} \thepage}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0pt}
}
\pagestyle{hfutplain}
\fancypagestyle{hfutfrontplain}{%
  \fancyhf{}%
  \fancyfoot[C]{\songti\zihao{5} \thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
% 页眉页脚要求（人工核对版）：
% - 正文页眉：合肥工业大学本科毕业设计（论文），宋体五号，居中
% - 正文页码：阿拉伯数字，宋体五号，页脚居中，从正文第 1 页开始
% - 前置部分：规范文本同时出现“罗马数字页码”与“不显示页码”两种口径（冲突项）
%   当前实现在 frontmatter 采用“不显示页码”，见下方 \frontmatter。
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\songti\zihao{5} \thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\hypersetup{
  unicode=true,
  bookmarksnumbered=true,
  bookmarksopen=true,
  pdftitle={HFUT Thesis},
  pdfauthor={}
}
\edef\hfut@tmpoutput{\hfut@output}
\def\hfut@electronic{electronic}
\ifx\hfut@tmpoutput\hfut@electronic
  \hypersetup{colorlinks=true,allcolors=blue}
\else
  \hypersetup{hidelinks}
\fi

\edef\hfut@tmpcitestyle{\hfut@cite@style}
\def\hfut@superstyle{super}
\def\hfut@inlinestyle{inline}
\def\hfut@aystyle{authoryear}
\ifx\hfut@tmpcitestyle\hfut@aystyle
  \bibpunct{(}{)}{;}{a}{,}{,}
\else
  \bibpunct{[}{]}{,}{n}{}{,}
\fi
\renewcommand\bibnumfmt[1]{[#1]}
\newcommand\inlinecite[1]{\citeauthor{#1}~\cite{#1}}

\newcommand\hfut@title{}
\newcommand\hfut@title@en{}
\newcommand\hfut@author{}
\newcommand\hfut@author@en{}
\newcommand\hfut@stuID{}
\newcommand\hfut@speciality{}
\newcommand\hfut@department{}
\newcommand\hfut@hfuteryear{}
\newcommand\hfut@supervisor{}
\newcommand\hfut@date{}
\newcommand\hfut@keywords{}
\newcommand\hfut@keywords@en{}
\newcommand\hfut@ugtype{毕业论文}
\newcommand\hfut@thesis@name{本科毕业设计（论文）}
\newcommand\hfut@thesis@name@en{A Dissertation Submitted for the Degree of Bachelor}
\newcommand\hfut@thesis@name@encover{UNDERGRADUATE THESIS}
\newcommand\hfut@speciality@name{专业名称}

\define@key{hfutinfo}{title}{\gdef\hfut@title{#1}}
\define@key{hfutinfo}{title*}{\gdef\hfut@title@en{#1}}
\define@key{hfutinfo}{author}{\gdef\hfut@author{#1}}
\define@key{hfutinfo}{author*}{\gdef\hfut@author@en{#1}}
\define@key{hfutinfo}{stuID}{\gdef\hfut@stuID{#1}}
\define@key{hfutinfo}{speciality}{\gdef\hfut@speciality{#1}}
\define@key{hfutinfo}{department}{\gdef\hfut@department{#1}}
\define@key{hfutinfo}{hfuteryear}{\gdef\hfut@hfuteryear{#1}}
\define@key{hfutinfo}{supervisor}{\gdef\hfut@supervisor{#1}}
\define@key{hfutinfo}{date}{\gdef\hfut@date{#1}}
\define@key{hfutinfo}{keywords}{\gdef\hfut@keywords{#1}}
\define@key{hfutinfo}{keywords*}{\gdef\hfut@keywords@en{#1}}

\newcommand\hfutsetup[1]{\setkeys{hfutinfo}{#1}}
\newcommand\keywords[1]{\hfutsetup{keywords={#1}}}
\newcommand\enkeywords[1]{\hfutsetup{keywords*={#1}}}

\newcommand\hfut@date@month[1]{%
  \ifcase\number#1\or
    January\or February\or March\or April\or May\or June\or
    July\or August\or September\or October\or November\or December%
  \fi
}
\newcommand\hfut@formatdatezh[1]{%
  \begingroup
  \edef\hfut@tempdate{#1}%
  \expandafter\hfut@@formatdatezh\hfut@tempdate-\@nil
  \endgroup
}
\def\hfut@@formatdatezh#1-#2\@nil{#1 年 \number#2 月}
\newcommand\hfut@formatdateen[1]{%
  \begingroup
  \edef\hfut@tempdate{#1}%
  \expandafter\hfut@@formatdateen\hfut@tempdate-\@nil
  \endgroup
}
\def\hfut@@formatdateen#1-#2\@nil{\hfut@date@month{#2}, #1}

\newcommand\hfut@makecover{%
  \begin{titlepage}
    \thispagestyle{empty}
    \centering
    {\heiti\bfseries\fontsize{12bp}{19.5bp}\selectfont
      学\hspace{2em}号：\hfut@stuID \hfill
      密\hspace{1em}级：公开\par}
    \vspace{1.15cm}
    \includegraphics[height=1.4cm]{figures/hfut-name.pdf}\par
    \vspace{0.3cm}
    {\rmfamily\bfseries\fontsize{16bp}{20bp}\selectfont Hefei University of Technology\par}
    \vspace{1.1cm}
    {\heiti\bfseries\fontsize{22bp}{27.5bp}\selectfont \hfut@thesis@name\par}
    \vspace{0.6cm}
    {\rmfamily\bfseries\fontsize{22bp}{27.5bp}\selectfont \hfut@thesis@name@encover\par}
    \vspace{0.9cm}
    \includegraphics[height=3.6cm]{figures/hfut-badge.pdf}\par
    \vspace{1.5cm}
    \renewcommand\arraystretch{1.5}
    {\fontsize{16bp}{20bp}\selectfont
    \begin{tabular}{>{\fontsize{16bp}{20bp}\heiti\bfseries\selectfont}l>{\centering\arraybackslash\fontsize{16bp}{20bp}\songti\selectfont}p{9.2cm}}
      类\hspace{2em}型：& \hfut@ugtype \\
      \cline{2-2}
      题\hspace{2em}目：& \hfut@title \\
      \cline{2-2}
      \hfut@speciality@name：& \hfut@speciality \\
      \cline{2-2}
      入学年份：& \hfut@hfuteryear \\
      \cline{2-2}
      学生姓名：& \hfut@author \\
      \cline{2-2}
      指导教师：& \hfut@supervisor \\
      \cline{2-2}
      学院名称：& \hfut@department \\
      \cline{2-2}
      完成时间：& \hfut@formatdatezh{\hfut@date} \\
      \cline{2-2}
    \end{tabular}\par}
    \renewcommand\arraystretch{1}
  \end{titlepage}
}
% 中文封面要求（人工核对版）：
% - 右上角：学号、密级
% - 英文校名“Hefei University of Technology”：三号
% - 论文类型“本科毕业设计（论文）”：二号加粗
% - 英文“UNDERGRADUATE THESIS”：二号
% - 信息区 8 项：类型、题目、专业名称、入校年份、学生姓名、指导教师、学院名称、完成时间
% 当前实现：结构项完整，使用固定排版栅格，并将英文校名/论文类型字号收敛到三号/二号。

\newcommand\hfut@makezhtitle{%
  \begin{titlepage}
    \thispagestyle{empty}
    \centering
    % 人工核对版 3：校名单独一行；二号；1.25 倍行距。
    {\heiti\fontsize{22bp}{27.5bp}\selectfont
      合\hspace{1.5em}肥\hspace{1.5em}工\hspace{1.5em}业\hspace{1.5em}大\hspace{1.5em}学\par}
    % 人工核对版 3：校名后换行，再进入“本科毕业设计（论文）”。
    \vspace{1.8cm}
    % 人工核对版 3：论文类型单独一行；黑体二号加粗。
    {\heiti\bfseries\fontsize{22bp}{27.5bp}\selectfont \hfut@thesis@name\par}
    % 人工核对版 3：论文类型后换行，再进入中文题目。
    \vspace{1.8cm}
    % 人工核对版 3：中文题目单独成块；题目后留出约三行节奏再进入信息块。
    {\songti\bfseries\fontsize{22bp}{27.5bp}\selectfont \hfut@title\par}
    \vspace{6.5cm}
    % 人工核对版 3：个人信息为多行块；宋体三号；填写内容不加粗；按 1.25 倍行距实现。
    \noindent\hspace*{5\ccwd}%
    \begin{tabular}{>{\fontsize{16bp}{20bp}\songti\bfseries\selectfont}l>{\centering\arraybackslash\fontsize{16bp}{20bp}\songti\selectfont}p{8.4cm}}
      学生姓名：& \hfut@author \\
      \cline{2-2}\\
      学生学号：& \hfut@stuID \\
      \cline{2-2}\\
      指导教师：& \hfut@supervisor \\
      \cline{2-2}\\
      \hfut@speciality@name：& \hfut@speciality \\
      \cline{2-2}\\
      学院名称：& \hfut@department \\
      \cline{2-2}
    \end{tabular}\par
    % 人工核对版 3：年月单独居中，放在页面底部区域。
    \vfill
    {\rmfamily\fontsize{15bp}{15bp}\selectfont \hfut@formatdatezh{\hfut@date}}
  \end{titlepage}
}
% 中文扉页要求（人工核对版）：
% - “合肥工业大学”：黑体二号，居中，1.25 倍行距，段前段后各 0.5 行
% - “本科毕业设计（论文）”：黑体二号加粗，居中，1.25 倍行距
% - 中文题目：宋体二号加粗，居中
% - 信息区：宋体三号，填写内容不加粗，多行块排版
% - 年月：Times New Roman，小三，居中
% 当前实现：按固定块距实现页面节奏，并将个人信息区整体左缩进 5 字符；
% 年月处显式切回西文字体，数字按 Times New Roman 输出，中文“年/月”仍走 CJK 字体回退。

\newcommand\hfut@makeentitle{%
  \begin{titlepage}
    \thispagestyle{empty}
    \centering
    \vspace*{0.5cm}
    % 人工核对版 4：英文论文类型后保留约 4 个换行，固定页采用写死高度。
    {\rmfamily\fontsize{16bp}{20bp}\selectfont \hfut@thesis@name@en\par}
    \vspace{2.0cm}
    % 人工核对版 4：英文题目后保留约 1 个换行。
    {\rmfamily\bfseries\fontsize{18bp}{22.5bp}\selectfont \hfut@title@en\par}
    \vspace{1.2cm}
    % 人工核对版 4：By + 作者姓名之后，到校址区之间保留约 8 个换行；
    % 这里直接沿用参考模板本科版的固定高度，避免自动伸缩破坏节奏。
    {\rmfamily\fontsize{16bp}{20bp}\selectfont By\par \hfut@author@en\par}
    \vspace{10.0cm}
    {\rmfamily\fontsize{16bp}{20bp}\selectfont
      Hefei University of Technology\par
      Hefei, Anhui, P.R.China\par
      \hfut@formatdateen{\hfut@date}\par}
  \end{titlepage}
}
% 英文扉页要求（人工核对版）：
% - “A Dissertation Submitted for the Degree of Bachelor”：Times New Roman，三号，居中，1.25 倍行距
% - 英文题目：小二加粗
% - “By”+作者姓名：固定块距，作者名应姓前名后、首字母大写
% - 校址两行：Times New Roman，三号，居中
% - Month, Year：按答辩年月
% 当前实现：采用固定高度块距近似学校样式，并显式切换到 \rmfamily 以固定英文页字体族。
% 说明：作者英文姓名的“姓前名后、首字母大写”属于填写内容规范，
% 当前仍由 \hfutsetup{author*=...} 的输入负责，不在类文件中自动改写。

\renewcommand\maketitle{%
  % 人工核对版 1.1 要求：A4，左/右边距 2.8 cm，上/下边距 3 cm。
  % 封面、中文扉页、英文扉页属于固定前置页，先按该全局版式实现；
  % 若后续与学校终版 Word 逐页对照仍有偏差，再在各专用页宏内单独微调。
  \newgeometry{
    top=3cm,
    bottom=3cm,
    left=2.8cm,
    right=2.8cm,
    headheight=15pt,
    headsep=0.8cm,
    footskip=1.0cm
  }
  \pagenumbering{Alph}
  \pagestyle{empty}
  \hfut@makecover
  \hfut@makezhtitle
  \hfut@makeentitle
  \restoregeometry
  \pagestyle{hfutfrontplain}
}
% 前置固定页顺序要求（人工核对版）：
% - 封面 -> 中文扉页 -> 英文扉页
% 当前 \maketitle 中按该顺序生成，并在完成后恢复正文几何参数。

\newcommand\hfut@statement@school{%
  \underline{\hspace{1\ccwd}合肥工业大学\hspace{1\ccwd}}%
}
\newcommand\hfut@statement@title[1]{%
  {\centering\heiti\bfseries\fontsize{18bp}{27bp}\selectfont #1\par}%
}
\newcommand\hfut@statement@bodyfont{%
  \songti\fontsize{12bp}{22bp}\selectfont
}
\newcommand\hfut@originality@bachelor{%
  % 人工核对版 5：正文首行缩进 0.85 cm；这里显式加 \indent，避免标题后首段缩进依赖默认行为。
  \indent 本人郑重声明：所呈交的毕业设计（论文）是本人在指导教师指导下进行独立
  研究工作所取得的成果。据我所知，除了文中特别加以标注和致谢的内容外，设计
  （论文）中不包含其他人已经发表或撰写过的研究成果，也不包含为获得\hfut@statement@school
  或其他教育机构的学位或证书而使用过的材料。对本文成果做出贡献
  的个人和集体，本人已在设计（论文）中作了明确的说明，并表示谢意。\par
  \indent 毕业设计（论文）中表达的观点纯属作者本人观点，与合肥工业大学无关。%
}
\newcommand\hfut@authorization@bachelor{%
  % 人工核对版 5：正文首行缩进 0.85 cm；授权书正文同样显式首行缩进。
  \indent 本学位论文作者完全了解\hfut@statement@school 有关保留、使用毕业设计（论文）
  的规定，即：除保密期内的涉密设计（论文）外，学校有权保存并向国家有关部门
  或机构送交设计（论文）的复印件和电子光盘，允许设计（论文）被查阅或借阅。
  本人授权\hfut@statement@school 可以将本毕业设计（论文）的全部或部分内容编入有
  关数据库，允许采用影印、缩印或扫描等复制手段保存、汇编毕业设计（论文）。\par
  \indent （保密的毕业设计（论文）在解密后适用本授权书）%
}
\newcommand\copyrightpage{%
  \begin{titlepage}
    \thispagestyle{empty}
    \pdfbookmark[0]{独创性声明和授权书}{hfut-statement}
    \hfut@statement@bodyfont
    % 人工核对版 5：标题黑体小二，1.5 倍行距；与正文之间保留固定标题后间距。
    \hfut@statement@title{毕业设计（论文）独创性声明}
    \vspace{1.0cm}
    \begingroup
    \setlength\parindent{0.85cm}%
    \hfut@originality@bachelor\par
    \endgroup
    % 人工核对版 5：正文与签名区之间单独留白，避免签名行贴正文。
    \vspace{0.9cm}
    毕业设计（论文）作者签名：\hfill 签名日期：\hspace{3\ccwd}年\hspace{2\ccwd}月\hspace{2\ccwd}日\par
    % 人工核对版 5：第一段签名区与第二个标题之间拉开固定距离，维持 Word 表单节奏。
    \vspace{2.33cm}
    \hfut@statement@title{毕业设计（论文）版权使用授权书}
    \vspace{1.0cm}
    \begingroup
    \setlength\parindent{0.85cm}%
    \hfut@authorization@bachelor\par
    \endgroup
    % 人工核对版 5：正文与双列签名区之间保留固定留白。
    \vspace{1.0cm}
    \renewcommand\arraystretch{1.5}
    \begin{tabular}{@{}p{6.5cm}p{6.5cm}@{}}
      学位论文作者签名：& 指导教师签名：\\
      签名日期：\hspace{3\ccwd}年\hspace{2\ccwd}月\hspace{2\ccwd}日 &
      签名日期：\hspace{3\ccwd}年\hspace{2\ccwd}月\hspace{2\ccwd}日
    \end{tabular}\par
    \renewcommand\arraystretch{1}
  \end{titlepage}
}
% 声明与授权页要求（人工核对版）：
% - 两个标题：黑体小二，1.5 倍行距
% - 正文：宋体小四，固定 22 磅，首行缩进 0.85 cm
% - “合肥工业大学”字样在声明文本中按学校模板保留固定空白节奏
% - 签名/日期区：与正文有明确留白，避免贴行
% 当前实现：标题、正文、缩进、签名区及留白均有固定参数。
\let\makestatement\copyrightpage

\renewcommand\frontmatter{%
  \cleardoublepage
  % 规范单列“正文之前”页边距 1.5 cm；正文开始时恢复全局页边距。
  \newgeometry{margin=1.5cm,headheight=15pt,headsep=0.8cm,footskip=1.0cm}%
  \pagenumbering{gobble}
  \pagestyle{hfutfrontplain}
}
% frontmatter 要求（人工核对版）：
% - 正文之前页面：页边距 1.5 cm（该口径与正文 2.8/3 cm 并存）
% - 前置部分按第4条“不显示页码”执行，第1条“罗马数字页码”条目不采用
% 当前实现：采用不显示页码（\pagenumbering{gobble}）。

\renewcommand\mainmatter{%
  \cleardoublepage
  \restoregeometry
  \pagenumbering{arabic}
  \setcounter{page}{1}
  \pagestyle{hfutplain}
  \fancypagestyle{plain}{%
    \fancyhf{}%
    \fancyhead[C]{\songti\zihao{5} 合肥工业大学本科毕业设计（论文）}%
    \fancyfoot[C]{\songti\zihao{5} \thepage}%
    \renewcommand{\headrulewidth}{0.4pt}%
    \renewcommand{\footrulewidth}{0pt}%
  }%
}

\renewcommand\backmatter{%
  \cleardoublepage
  \pagestyle{hfutplain}
}

\newcommand\hfut@addcontentsline[1]{%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
}

\newcommand\hfut@listedchapter[1]{%
  \cleardoublepage
  \hfut@addcontentsline{#1}%
  \markboth{#1}{#1}
  \vspace*{11bp}%
  {\centering\songti\bfseries\zihao{-2}#1\par}%
  \vspace{33bp}%
}

% 摘要、目录、图表清单、致谢、附录等前后置标题：
% 宋体小二加粗居中，段前 0.5 行、段后 1.5 行。
\newcommand\hfut@specialchapter[1]{%
  \cleardoublepage
  \markboth{#1}{#1}
  \vspace*{11bp}%
  {\centering\songti\bfseries\zihao{-2}#1\par}%
  \vspace{33bp}%
}
% 通用前后置章节标题要求（人工核对版）：
% - 目录/插图清单/表格清单/致谢/附录标题：小二加粗居中
% - 标题段前 0.5 行、段后 1.5 行
% 当前宏统一使用 11bp/33bp（与 0.5/1.5 行对应）。
% 注意：“摘 要”“ABSTRACT”标题另有独立规范，见 abstract 环境处说明。

% 参考文献章标题按正文章标题规格：黑体三号加粗居中。
\newcommand\hfut@bibchapter[1]{%
  \cleardoublepage
  \hfut@addcontentsline{#1}%
  \markboth{#1}{#1}
  \vspace*{22bp}%
  {\centering\heiti\bfseries\zihao{3}#1\par}%
  \vspace{22bp}%
}

\newcommand\hfut@cnabstracttitle{%
  \cleardoublepage
  \markboth{摘\hspace{1em}要}{摘\hspace{1em}要}
  \vspace*{7.8bp}%
  {\centering\songti\bfseries\fontsize{18bp}{22bp}\selectfont 摘\hspace{1em}要\par}%
  \vspace{23.4bp}%
}

\newcommand\hfut@enabstracttitle{%
  \cleardoublepage
  \markboth{ABSTRACT}{ABSTRACT}
  \vspace*{11bp}%
  {\centering\rmfamily\bfseries\fontsize{18bp}{18bp}\selectfont ABSTRACT\par}%
  \vspace{33bp}%
}

\newenvironment{abstract}{%
  \hfut@cnabstracttitle
  \songti\zihao{-4}
  \setlength{\parindent}{2em}
}{%
  \par\vspace{22bp}
  \noindent\textbf{关键词：}\hfut@keywords\par
}
% 中文摘要要求（人工核对版）：
% - 标题“摘  要”：宋体小二加粗居中，22 磅；段前 7.8bp，段后 23.4bp
% - 摘要正文：宋体小四，固定 22 磅，首行缩进 2 字符，段前段后 0
% - 关键词：标签加粗；关键词 3~5 个；中文分号分隔
% 当前实现：正文、关键词区与专用标题块均单独实现，标题段前/段后按 7.8bp/23.4bp 落地。
% 说明：关键词数量“3~5 个”与分号内容正确性依赖作者填写，类文件不做内容校验。

\newenvironment{abstract*}{%
  \hfut@enabstracttitle
  \rmfamily\zihao{-4}
  \setlength{\parindent}{1em}
}{%
  \par\vspace{22bp}
  \noindent\textbf{KEYWORDS: }\MakeUppercase{\hfut@keywords@en}\par
  \setlength{\parindent}{2em}
}
% 英文摘要要求（人工核对版）：
% - 标题“ABSTRACT”：Times New Roman，小二，加粗，单倍行距；段前 0.5 行，段后 1.5 行
% - 正文：Times New Roman，小四（或 12pt），固定 22 磅，首行缩进 1 字符
% - KEYWORDS：标签加粗；关键词左对齐、英文大写、分号分隔，并与中文关键词对应
% 当前实现：标题、正文字体、首行缩进与 KEYWORDS 大写输出均已单独实现。
% 说明：中英文关键词一一对应关系与术语准确性依赖作者填写，类文件不做语义校验。

\newenvironment{acknowledgements}{%
  \hfut@listedchapter{致谢}
  \songti\zihao{-4}
}{}

\newenvironment{acknowledgments}{%
  \begin{acknowledgements}
}{%
  \end{acknowledgements}
}

\newenvironment{publications}{%
  \hfut@specialchapter{附录成果}
  \songti\zihao{-4}
}{}

\renewcommand\appendix{%
  \par
  \cleardoublepage
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \renewcommand\thechapter{\arabic{chapter}}%
  \renewcommand\thesection{\thechapter.\arabic{section}}%
  \renewcommand\thesubsection{\thesection.\arabic{subsection}}%
  \gdef\chaptername{附录}%
  \ctexset{
    chapter = {
      name = {附录,},
      number = \arabic{chapter},
      format = \centering\songti\bfseries\zihao{-2},
      beforeskip = 11bp,
      afterskip = 33bp,
      fixskip = true
    }
  }%
}
% 附录要求（人工核对版）：
% - 标题“附录”：小二加粗居中，段前 0.5 行、段后 1.5 行
% - 多附录编号：附录1、附录2……
% 当前实现：附录标题切换为宋体小二加粗居中，并通过“附录,编号”组合实现附录1、附录2……

\renewcommand\tableofcontents{%
  \hfut@specialchapter{\contentsname}
  \@starttoc{toc}
}

\renewcommand\listoffigures{%
  \hfut@specialchapter{\listfigurename}
  \@starttoc{lof}
}

\renewcommand\listoftables{%
  \hfut@specialchapter{\listtablename}
  \@starttoc{lot}
}

\renewcommand\bibsection{%
  \hfut@bibchapter{\bibname}
}

\renewcommand\bibfont{\songti\zihao{5}\setlength{\baselineskip}{20bp}\selectfont}
\setlength{\bibsep}{0pt}
\setlength{\bibhang}{2.5em}
% 参考文献要求（人工核对版）：
% - 章节标题“参考文献”：黑体三号加粗居中
% - 条目字体：中文宋体五号；英文 Times New Roman 五号
% - 行距：20 磅
% - 缩进：悬挂缩进 2.5 字符，段前段后 0
% 当前实现：标题样式 + bibfont + bibhang + bibsep 已覆盖版式要求。

\AtBeginDocument{%
  \ifx\hfut@title\@empty\else
    \hypersetup{pdftitle={\hfut@title}}
  \fi
  \ifx\hfut@author\@empty\else
    \hypersetup{pdfauthor={\hfut@author}}
  \fi
}

\endinput
