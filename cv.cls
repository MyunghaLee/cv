% XeLaTeX CV class: typography, page layout, and content blocks.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}[2026/11/25 CV class]
\RequirePackage{iftex}
\RequireXeTeX
\LoadClass[a4paper]{article}

% Fonts and packages.
\RequirePackage{fontspec}
\RequirePackage{kotex}
\RequirePackage[margin=0.75in]{geometry}
\RequirePackage{enumitem}
\RequirePackage{fontawesome5}
\RequirePackage{xurl}
\RequirePackage[hidelinks,breaklinks=true]{hyperref}
\urlstyle{same}

% Page and paragraph defaults.
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\setlength{\emergencystretch}{1em}


% text setting
% Use TeX Live's OTFs: the TTFs in ~/.local/share/fonts ship without the smcp
% feature, so \textsc silently fell back to normal capitals.
\setmainfont{LibertinusSerif-Regular.otf}[
  BoldFont=LibertinusSerif-Bold.otf,
  ItalicFont=LibertinusSerif-Italic.otf,
  BoldItalicFont=LibertinusSerif-BoldItalic.otf,
]
% \setmainfont{Linux Libertine O}
% \setmainfont{Linux Biolinum O}
% \setmainfont{Nimbus Sans}
% \setmainfont{Nimbus Roman}

% \AtBeginDocument{\fontsize{14}{16.8}\selectfont\obeylines}
% \AtBeginDocument{\fontsize{12}{14.4}\selectfont\obeylines}
\AtBeginDocument{\fontsize{11}{13.2}\selectfont\obeylines}
% \AtBeginDocument{\fontsize{10}{12}\selectfont\obeylines}

% Title/content spacing is fixed per list, independent of nesting depth.
\newenvironment{itemize-title}{%
  \setlist[itemize]{partopsep=0pt,parsep=0pt,label=\textbullet,topsep=0.7273em,itemsep=0.5455em}%
  \begin{itemize}%
}{\end{itemize}}
\newenvironment{itemize-content}{%
  \setlist[itemize]{partopsep=0pt,parsep=0pt,label=--,topsep=0.3636em,itemsep=0.1818em}%
  \begin{itemize}%
}{\end{itemize}}

% Header blocks treat source newlines as spaces, unlike body entries.
\newenvironment{titleblock}[1]{%
  \catcode`\^^M=5\relax%
  \hypersetup{pdfauthor={#1}}%
  \begin{center}
    {\fontsize{1.6364em}{1.9636em}\selectfont\bfseries #1\par}
    \vspace{0.9091em}%
    \ignorespaces
}{%
    \unskip\par
  \end{center}
  \vspace{-0.9091em}%
}

\newenvironment{link}[1]{%
  \catcode`\^^M=5\relax%
  \leavevmode\hbox\bgroup%
    #1\hspace{0.35em}%
    \ignorespaces
}{%
    \unskip\egroup%
  \hspace{0.6em plus 0.3em}%
  \ignorespacesafterend
}

% Body blocks leave content formatting to main.tex.
\newenvironment{sectionblock}[1]{%
  \par\addvspace{1.7273em}%
  {\fontsize{1.0909em}{1.3455em}\selectfont\bfseries #1\par}%
  \vspace{0.2727em}\hrule height 0.0455em\addvspace{1em}%
  \ignorespaces
}{\par}

\newenvironment{entry}{%
  \par\addvspace{1em}%
  \ignorespaces
}{\par}
