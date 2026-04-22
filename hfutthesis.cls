%%
%% hfutthesis.cls
%% 合肥工业大学学位论文 LaTeX 模板主类文件
%% 整合了 hfutthesis-base.cls、hfutthesis-common.sty 和 hfutthesis-bachelor.sty
%%

\NeedsTeXFormat{LaTeX2e}[2017/04/15]
\ProvidesClass{hfutthesis}[2026/04/22 v1.0.5 hfut thesis template]

% ============================================================================
% 加载基础类（来自 cls/hfutthesis-base.cls）
% ============================================================================
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{cls/hfutthesis-base}}
\ProcessOptions\relax
\LoadClass{cls/hfutthesis-base}

% ============================================================================
% 通用辅助命令（来自 hfutthesis-common.sty）
% ============================================================================

\@ifpackageloaded{hyperref}{}{%
  \RequirePackage{hyperref}
}

% 统一的交叉引用辅助命令，约定章节标签前缀为 chap:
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

% 统一图表公式引用别名，方便章节内容直接使用
\providecommand{\figref}[1]{\figureref{#1}}
\providecommand{\tblref}[1]{\tableref{#1}}
\providecommand{\chapref}[1]{\chapterref{#1}}
\providecommand{\secref}[1]{\sectionref{#1}}
\providecommand{\subsecref}[1]{\subsectionref{#1}}
\providecommand{\eqnref}[1]{\equationref{#1}}

% 面向作者的高层入口命令：main 中只保留信息配置与章节管理。
\providecommand{\hfutmakefront}{%
  \maketitle
  \copyrightpage
  \frontmatter
}

\providecommand{\hfutmakelists}{%
  \tableofcontents
  \listoffigures
  \listoftables
}

\providecommand{\hfutmain}{%
  \mainmatter
}

\providecommand{\hfutback}[1][references/hfut]{%
  \backmatter
  \bibliography{#1}%
}

\providecommand{\hfutchapterinclude}[1]{%
  \input{chapters/#1}%
}

% ============================================================================
% 本科生专用补充（来自 hfutthesis-bachelor.sty，仅 bachelor 模式生效）
% ============================================================================
\@ifclasswith{cls/hfutthesis-base}{bachelor}{%
  % 加载 siunitx 和 algorithm2e（如有需要可取消注释）
  % \RequirePackage{siunitx}
  % \RequirePackage[ruled,vlined]{algorithm2e}

  % 章节写作时常用的交叉引用句式，保持中文论文表达统一。
  \providecommand{\chapterrefname}[1]{\autoref{chap:#1}}
  \providecommand{\sectionrefname}[1]{\autoref{sec:#1}}
  \providecommand{\figurerefname}[1]{\autoref{fig:#1}}
  \providecommand{\tablerefname}[1]{\autoref{tab:#1}}

  % 为本科示例章节提供可复用的小结句式。
  \providecommand{\hfutchaptersummary}[1]{本章围绕#1展开分析，为后续章节研究奠定基础。}
}{}

\endinput
%%
%% End of hfutthesis.cls
