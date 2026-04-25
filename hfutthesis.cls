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
  \bibliographystyle{hfutthesis-numerical}%
  \bibliography{#1}%
}

\providecommand{\hfutchapterinclude}[1]{%
  \input{chapters/#1}%
}

\providecommand{\chapterrefname}[1]{\autoref{chap:#1}}
\providecommand{\sectionrefname}[1]{\autoref{sec:#1}}
\providecommand{\figurerefname}[1]{\autoref{fig:#1}}
\providecommand{\tablerefname}[1]{\autoref{tab:#1}}
\providecommand{\hfutchaptersummary}[1]{本章围绕#1展开分析，为后续内容奠定基础。}

\endinput
