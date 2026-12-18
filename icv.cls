% ------------------------------------------------
% icv.cls — Academic CV class in LaTeX
% ------------------------------------------------
%
% Source:
%   https://codeberg.org/firefly-cpp/academic-cv-latex-template
%
% License:
%   European Union Public License (EUPL) v1.2
%
% Copyright (c) 2026 Iztok Fister, Jr.
%
% ------------------------------------------------
\NeedsTeXFormat{LaTeX2e}[2020/10/01]
\ProvidesClass{icv}[2026/12/18 v1.1 Academic CV class]

% ---------- options ------------------------------------------------
\newcommand\cv@accent{slred}
\newcommand\cv@lang{english}

\DeclareOption{red}{\renewcommand\cv@accent{slred}}
\DeclareOption{blue}{\renewcommand\cv@accent{slblue}}
\DeclareOption{green}{\renewcommand\cv@accent{slgreen}}
\DeclareOption{slovene}{\renewcommand\cv@lang{slovene}}
\DeclareOption{slovenian}{\renewcommand\cv@lang{slovene}}
\DeclareOption{english}{\renewcommand\cv@lang{english}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[10pt,onecolumn]{article}

% ---------- engine-dependent setup ---------------------------------
\RequirePackage{iftex}
\ifPDFTeX
  \RequirePackage[T1]{fontenc}
  % map glyphs to Unicode so the PDF text can be copied / parsed (ATS)
  \input{glyphtounicode}
  \pdfgentounicode=1
\fi

\edef\cv@tmp{\noexpand\RequirePackage[\cv@lang]{babel}}
\cv@tmp

\RequirePackage{xcolor}
\RequirePackage{geometry}
\RequirePackage{enumitem}
\RequirePackage{needspace}
\RequirePackage{fontawesome5}
\RequirePackage{scalerel}
\RequirePackage{tikz}
\usetikzlibrary{svg.path}
\RequirePackage{accsupp}
\RequirePackage{hyperref}   % keep late: hyperref patches other packages
\RequirePackage{doi}

% ---------- colours ------------------------------------------------
\definecolor{slred}{HTML}{882B21}
\definecolor{slblue}{HTML}{0062C4}   % was 0080FF (3.8:1 contrast, below WCAG AA)
\definecolor{slgreen}{HTML}{2F6B3B}
\colorlet{accent}{\cv@accent}
\definecolor{cvtextgray}{HTML}{4A4A4A}
\definecolor{rulegray}{HTML}{D8D8D8}

% ---------- page & paragraph layout --------------------------------
\geometry{top=1.45cm,bottom=1.7cm,left=1.8cm,right=1.8cm}

\hypersetup{
  colorlinks=true,
  urlcolor=accent,
  linkcolor=accent,
  bookmarksopen=true
}

\setlength{\parindent}{0pt}
\setlength{\parskip}{0.06em}
\setlist[itemize]{leftmargin=1.15em,itemsep=0.03em,topsep=0.03em,parsep=0pt,partopsep=0pt}
\AtBeginDocument{\fontsize{10}{11.5}\selectfont}

% ---------- header data --------------------------------------------
\newcommand{\cvtitletext}{\@title}
\newcommand{\cvtaglinetext}{}
\newcommand{\cvcontacttext}{}
\newcommand{\tagline}[1]{\gdef\cvtaglinetext{#1}}
\newcommand{\contactinfo}[1]{\gdef\cvcontacttext{#1}}

% PDF metadata from \title
\AtBeginDocument{%
  \hypersetup{pdftitle={Curriculum Vitae -- \@title},pdfauthor={\@title}}%
}

% ---------- contact line -------------------------------------------
% Icons are hidden from text extraction (copy & paste, ATS parsers).
\newcommand{\cvicon}[1]{%
  \BeginAccSupp{method=plain,ActualText={}}\faIcon{#1}\EndAccSupp{}%
}
% \unskip/\ignorespaces make spacing symmetric regardless of line breaks
\newcommand{\contactsep}{\unskip\enspace{\color{accent}\textbar}\hspace{0.5em}\ignorespaces}

\newcommand{\emaillink}[1]{\mbox{\href{mailto:#1}{\cvicon{envelope}\enspace #1}}}
% \phonelink[+38640123456]{+386 40 123 456}: URI must not contain spaces
% (without the optional argument, spaces are removed automatically)
% (defined outside expl3 syntax, where ':' would be a letter)
\newcommand{\icv@phone}[2]{\mbox{\href{tel:#1}{\cvicon{phone}\enspace #2}}}
\ExplSyntaxOn
\tl_new:N \l__icv_tel_tl
\cs_new_protected:Npn \__icv_phone:nn #1#2 { \icv@phone {#1} {#2} }
\cs_generate_variant:Nn \__icv_phone:nn { V }
\NewDocumentCommand{\phonelink}{o m}
  {
    \IfNoValueTF {#1}
      { \tl_set:Nn \l__icv_tel_tl {#2} }
      { \tl_set:Nn \l__icv_tel_tl {#1} }
    \tl_remove_all:Nn \l__icv_tel_tl { ~ }
    \__icv_phone:Vn \l__icv_tel_tl {#2}
  }
\ExplSyntaxOff
\newcommand{\weblink}[2]{\mbox{\href{#1}{\cvicon{globe}\enspace #2}}}
\newcommand{\githublink}[2]{\mbox{\href{#1}{\cvicon{github}\enspace #2}}}
\newcommand{\codeberglink}[2]{\mbox{\href{#1}{\cvicon{code}\enspace #2}}}
\newcommand{\linkedinlink}[2]{\mbox{\href{#1}{\cvicon{linkedin}\enspace #2}}}
\newcommand{\scholar}[2]{\mbox{\href{#1}{\cvicon{graduation-cap}\enspace #2}}}
\newcommand{\locationtext}[1]{\mbox{\cvicon{map-marker-alt}\enspace #1}}

\definecolor{orcidlogocol}{HTML}{A6CE39}
\tikzset{
  orcidlogo/.pic={
    \fill[orcidlogocol] svg{M256,128c0,70.7-57.3,128-128,128C57.3,256,0,198.7,0,128C0,57.3,57.3,0,128,0C198.7,0,256,57.3,256,128z};
    \fill[white] svg{M86.3,186.2H70.9V79.1h15.4v48.4V186.2z}
                 svg{M108.9,79.1h41.6c39.6,0,57,28.3,57,53.6c0,27.5-21.5,53.6-56.8,53.6h-41.8V79.1z M124.3,172.4h24.5c34.9,0,42.9-26.5,42.9-39.7c0-21.5-13.7-39.7-43.7-39.7h-23.7V172.4z}
                 svg{M88.7,56.8c0,5.5-4.5,10.1-10.1,10.1c-5.6,0-10.1-4.6-10.1-10.1c0-5.6,4.5-10.1,10.1-10.1C84.2,46.7,88.7,51.3,88.7,56.8z};
  }
}
\DeclareRobustCommand{\orcidicon}[1]{%
  \mbox{\href{https://orcid.org/#1}{%
    \mbox{\scalerel*{%
      \begin{tikzpicture}[yscale=-1,transform shape]
        \pic{orcidlogo};
      \end{tikzpicture}%
    }{|}}\enspace #1%
  }}%
}

% ---------- header -------------------------------------------------
\newcommand{\makecvheader}{%
  \thispagestyle{empty}%
  \noindent
  {\fontsize{30}{32}\selectfont\sffamily\bfseries\color{accent}\cvtitletext\par}%
  \vspace{0.06em}%
  \ifx\cvtaglinetext\@empty\else
    {\normalsize\sffamily\color{cvtextgray}\cvtaglinetext\par}%
  \fi
  \vspace{0.18em}%
  {\color{rulegray}\rule{\textwidth}{0.45pt}\par}%
  \vspace{0.10em}%
  \begin{center}
    \small\color{cvtextgray}%
    \cvcontacttext
  \end{center}%
  \vspace{-0.38em}%
  {\color{rulegray}\rule{\textwidth}{0.45pt}\par}%
  \vspace{0.28em}%
}
\renewcommand{\maketitle}{\makecvheader}

% ---------- sections -----------------------------------------------
\newcommand{\cvsectionneedspace}{5\baselineskip}
\newcounter{cvsection}
\newcommand{\cvsection}[1]{%
  \par\Needspace{\cvsectionneedspace}%
  \addvspace{0.7em}%
  \stepcounter{cvsection}%
  \pdfbookmark[1]{#1}{cvsection.\arabic{cvsection}}%
  {\large\sffamily\bfseries\color{accent}#1\par}%
  \nobreak\vspace{0.25em}\nointerlineskip
  {\color{rulegray}\hrule height 0.40pt}%
  \nobreak\vspace{0.45em}%
}

% ---------- two-column entries -------------------------------------
% Width of the left (date/label) column; change with \setlength.
\newlength{\cvleftcolwidth}
\setlength{\cvleftcolwidth}{0.16\textwidth}
\newlength{\cvcolsep}
\setlength{\cvcolsep}{1.0em}

\SetLabelAlign{parright}{\parbox[t]{\labelwidth}{\raggedleft\leavevmode #1}}

% A list item (not a \parbox), so long entries can break across pages.
% align=parright: labels longer than the column wrap instead of
% sticking out into the left margin.
\newenvironment{cvlayout}{%
  \begin{description}[
    leftmargin=\dimexpr\cvleftcolwidth+\cvcolsep\relax,
    labelwidth=\cvleftcolwidth,
    labelsep=\cvcolsep,
    align=parright,
    font=\normalfont\small\sffamily\color{cvtextgray},
    nosep
  ]\raggedright
}{%
  \end{description}%
}

% \cventry{date}{title}{organisation}{place}{details (optional)}
% Empty fields are skipped. NOTE: the 5th argument is a trailing
% optional brace group: a {...} group directly after \cventry is taken
% as details. Leave an empty line or \relax after an entry if needed.
\NewDocumentCommand{\cventry}{m m m m +g}{%
  \begin{cvlayout}
    \item[\strut #1]%
      \strut\textbf{#2}\par
      \IfBlankF{#3}{{\small\sffamily #3}\par}%
      \IfBlankF{#4}{{\emph{#4}}\par}%
      \IfNoValueF{#5}{\IfBlankF{#5}{#5\par}}%
  \end{cvlayout}%
  \vspace{0.25em}%
}

\NewDocumentCommand{\cvitem}{m +m}{%
  \begin{cvlayout}
    \item[\strut #1]\strut\ignorespaces #2\unskip\strut
  \end{cvlayout}%
  \vspace{0.15em}%
}

\newcommand{\cvaward}[2]{\cvitem{#1}{\textbf{#2}}}
\newcommand{\cvmetric}[2]{\cvitem{#1}{#2}}

% helper macro for repo
\newcommand{\repo}[2]{\href{#1}{\texttt{#2}}}

% helper macro for website - e.g. text from website
\newcommand{\web}[2]{\href{#1}{#2}}
