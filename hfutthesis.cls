%%
%% hfutthesis.cls
%% Undergraduate entry class for HFUT thesis template
%%

\NeedsTeXFormat{LaTeX2e}[2017/04/15]
\ProvidesClass{hfutthesis}[2026/04/23 v2.0.0 simplified HFUT undergraduate thesis template]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{cls/hfutthesis-base}}
\ProcessOptions\relax
\LoadClass{cls/hfutthesis-base}

\providecommand{\chapterlabel}[1]{\label{chap:#1}}
\providecommand{\sectionlabel}[1]{\label{sec:#1}}
\providecommand{\subsectionlabel}[1]{\label{subsec:#1}}
\providecommand{\figurelabel}[1]{\label{fig:#1}}
\providecommand{\tablelabel}[1]{\label{tab:#1}}
\providecommand{\equationlabel}[1]{\label{eq:#1}}

\providecommand{\chapterref}[1]{\autoref{chap:#1}}
\providecommand{\sectionref}[1]{\autoref{sec:#1}}
\providecommand{\subsectionref}[1]{\autoref{subsec:#1}}
\providecommand{\figureref}[1]{\autoref{fig:#1}}
\providecommand{\tableref}[1]{\autoref{tab:#1}}
\providecommand{\equationref}[1]{\autoref{eq:#1}}
\providecommand{\pagereftext}[1]{第~\pageref{#1}~页}

\providecommand{\figref}[1]{\figureref{#1}}
\providecommand{\tblref}[1]{\tableref{#1}}
\providecommand{\chapref}[1]{\chapterref{#1}}
\providecommand{\secref}[1]{\sectionref{#1}}
\providecommand{\subsecref}[1]{\subsectionref{#1}}
\providecommand{\eqnref}[1]{\equationref{#1}}

\providecommand{\hfutmakefront}{%
  \maketitle
  \makestatement
  \frontmatter
}
% 文档顺序要求（人工核对版）前置部分：
% 1) 封面（中文第一页）
% 2) 中文扉页
% 3) 英文扉页
% 4) 独创性声明与版权使用授权书
% 5) 进入 frontmatter（摘要/目录/插图清单/表格清单等前置章节）

\providecommand{\hfutmakelists}{%
  \tableofcontents
  \listoffigures
  \listoftables
}
% 前置目录类页面顺序（人工核对版）：
% - 目录
% - 插图清单（无图可省）
% - 表格清单（无表可省）
% 符号说明表：规范为“若有”；本模板不强制生成该页。

\providecommand{\hfutmain}{%
  \mainmatter
}

\providecommand{\hfutback}[1][references/hfut]{%
  \backmatter
  \bibliographystyle{hfutthesis-numerical}%
  \bibliography{#1}%
}
% 参考文献入口说明：
% - 本文件负责调用 \bibliographystyle 和 \bibliography（文献数据库路径）
% - 参考文献“标题/字号/行距/悬挂缩进”等版式在 base class 中定义

\providecommand{\hfutchapterinclude}[1]{%
  \input{chapters/#1}%
}

\providecommand{\chapterrefname}[1]{\autoref{chap:#1}}
\providecommand{\sectionrefname}[1]{\autoref{sec:#1}}
\providecommand{\figurerefname}[1]{\autoref{fig:#1}}
\providecommand{\tablerefname}[1]{\autoref{tab:#1}}
\providecommand{\hfutchaptersummary}[1]{本章围绕#1展开分析，为后续内容奠定基础。}

\endinput
