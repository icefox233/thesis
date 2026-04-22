%%
%% hfutthesis-base.cls
%% Simplified undergraduate-only thesis class for HFUT
%%

\NeedsTeXFormat{LaTeX2e}[2017/04/15]
\ProvidesClass{cls/hfutthesis-base}[2026/04/23 v2.0.0 Simplified HFUT undergraduate thesis class]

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
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{caption}
\RequirePackage{fancyhdr}
\RequirePackage{titletoc}
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{siunitx}
\RequirePackage[ruled,vlined,linesnumbered]{algorithm2e}
\RequirePackage[numbers,sort&compress]{natbib}
\RequirePackage{hyperref}

\geometry{
  a4paper,
  top=2.54cm,
  bottom=2.54cm,
  left=3.17cm,
  right=3.17cm,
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
\linespread{1.0}\selectfont
\renewcommand\normalsize{%
  \@setfontsize\normalsize{12bp}{20bp}%
  \abovedisplayskip 10bp plus 2bp minus 5bp%
  \abovedisplayshortskip 0pt plus 2bp%
  \belowdisplayshortskip 6bp plus 2bp minus 2bp%
  \belowdisplayskip \abovedisplayskip
}
\normalsize

\captionsetup{
  font={small},
  labelfont=bf,
  labelsep=space
}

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
    number = \chinese{chapter},
    format = \centering\heiti\bfseries\zihao{3},
    beforeskip = 18bp,
    afterskip = 18bp
  },
  section = {
    format = \heiti\bfseries\zihao{4},
    beforeskip = 12bp,
    afterskip = 8bp
  },
  subsection = {
    format = \songti\bfseries\zihao{-4},
    beforeskip = 10bp,
    afterskip = 6bp
  },
  subsubsection = {
    format = \songti\bfseries\zihao{-4},
    beforeskip = 8bp,
    afterskip = 4bp
  }
}

\renewcommand\contentsname{目\hspace{1em}录}
\renewcommand\listfigurename{插图清单}
\renewcommand\listtablename{表格清单}
\renewcommand\bibname{参考文献}
\renewcommand\figurename{图}
\renewcommand\tablename{表}

\titlecontents{chapter}[0pt]{\songti\zihao{-4}\bfseries}
  {\contentslabel{3em}}{}{\titlerule*[0.7pc]{.}\contentspage}
\titlecontents{section}[2em]{\songti\zihao{-4}}
  {\contentslabel{2.5em}}{}{\titlerule*[0.7pc]{.}\contentspage}
\titlecontents{subsection}[4em]{\songti\zihao{-4}}
  {\contentslabel{3em}}{}{\titlerule*[0.7pc]{.}\contentspage}

\fancypagestyle{hfutplain}{%
  \fancyhf{}
  \fancyhead[C]{\songti\zihao{5} 合肥工业大学本科毕业设计（论文）}
  \fancyfoot[C]{\songti\zihao{5} \thepage}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\footrulewidth}{0pt}
}
\pagestyle{hfutplain}
\fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\songti\zihao{5} \thepage}\renewcommand{\headrulewidth}{0pt}}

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
    {\bfseries\fontsize{22bp}{22bp}\selectfont Hefei University of Technology\par}
    \vspace{1.1cm}
    {\heiti\bfseries\fontsize{42bp}{42bp}\selectfont \hfut@thesis@name\par}
    \vspace{0.6cm}
    {\bfseries\fontsize{22bp}{22bp}\selectfont \hfut@thesis@name@encover\par}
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

\newcommand\hfut@makezhtitle{%
  \begin{titlepage}
    \thispagestyle{empty}
    \centering
    {\heiti\fontsize{22bp}{40bp}\selectfont
      合\hspace{1.5em}肥\hspace{1.5em}工\hspace{1.5em}业\hspace{1.5em}大\hspace{1.5em}学\par}
    \vspace{1.8cm}
    {\heiti\bfseries\fontsize{22bp}{30bp}\selectfont \hfut@thesis@name\par}
    \vspace{1.8cm}
    {\bfseries\fontsize{22bp}{30bp}\selectfont \hfut@title\par}
    \vspace{6.5cm}
    \begin{tabular}{>{\fontsize{16bp}{16bp}\heiti\bfseries\selectfont}l>{\centering\arraybackslash\fontsize{16bp}{16bp}\songti\selectfont}p{8.4cm}}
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
    \vfill
    {\fontsize{15bp}{15bp}\selectfont \hfut@formatdatezh{\hfut@date}}
  \end{titlepage}
}

\newcommand\hfut@makeentitle{%
  \begin{titlepage}
    \thispagestyle{empty}
    \centering
    \vspace*{0.5cm}
    {\fontsize{16bp}{30bp}\selectfont \hfut@thesis@name@en\par}
    \vspace{2.0cm}
    {\bfseries\fontsize{18bp}{30bp}\selectfont \hfut@title@en\par}
    \vspace{1.2cm}
    {\fontsize{16bp}{30bp}\selectfont By\par \hfut@author@en\par}
    \vspace{10.0cm}
    {\fontsize{16bp}{31bp}\selectfont
      Hefei University of Technology\par
      Hefei, Anhui, P.R.China\par
      \hfut@formatdateen{\hfut@date}\par}
  \end{titlepage}
}

\renewcommand\maketitle{%
  \newgeometry{margin=2.54cm}
  \pagenumbering{Alph}
  \pagestyle{empty}
  \hfut@makecover
  \hfut@makezhtitle
  \hfut@makeentitle
  \restoregeometry
  \pagestyle{plain}
}

\newcommand\copyrightpage{}
\let\makestatement\copyrightpage

\renewcommand\frontmatter{%
  \cleardoublepage
  \pagenumbering{gobble}
  \pagestyle{plain}
}

\renewcommand\mainmatter{%
  \cleardoublepage
  \pagenumbering{arabic}
  \setcounter{page}{1}
  \pagestyle{hfutplain}
}

\renewcommand\backmatter{%
  \cleardoublepage
  \pagestyle{hfutplain}
}

\newcommand\hfut@specialchapter[1]{%
  \cleardoublepage
  \chapter*{#1}
  \addcontentsline{toc}{chapter}{#1}
  \markboth{#1}{#1}
}

\newenvironment{abstract}{%
  \hfut@specialchapter{摘\hspace{1em}要}
  \songti\zihao{-4}
}{%
  \par\medskip
  \noindent\textbf{关键词：}\hfut@keywords\par
}

\newenvironment{abstract*}{%
  \hfut@specialchapter{ABSTRACT}
  \rmfamily\zihao{-4}
}{%
  \par\medskip
  \noindent\textbf{Keywords: }\hfut@keywords@en\par
}

\newenvironment{acknowledgements}{%
  \hfut@specialchapter{致\hspace{1em}谢}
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
  \gdef\chaptername{附录}%
  \ctexset{
    chapter = {
      name = {附录,}
    }
  }%
}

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
  \hfut@specialchapter{\bibname}
}

\renewcommand\bibfont{\songti\zihao{5}}
\setlength{\bibsep}{2pt}

\AtBeginDocument{%
  \ifx\hfut@title\@empty\else
    \hypersetup{pdftitle={\hfut@title}}
  \fi
  \ifx\hfut@author\@empty\else
    \hypersetup{pdfauthor={\hfut@author}}
  \fi
}

\endinput
