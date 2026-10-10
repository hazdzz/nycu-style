% Class declarations %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{nycu}
\LoadClassWithOptions{article}

% Layout %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage[top=2.25cm, 
                bottom=2.5cm, 
                left=2.5cm, 
                right=2.5cm, 
                columnsep=0.65cm]{geometry}
\RequirePackage{microtype}
\RequirePackage{placeins}
\RequirePackage{hyphenat}
\RequirePackage{setspace}
\RequirePackage{parskip}
\RequirePackage[latin, english]{babel}
\RequirePackage{lipsum}
\RequirePackage{etoolbox}

\DisableLigatures[f]{family=sf*} 

% Math %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{mathtools}

% Graphics %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{graphicx}
\RequirePackage{subcaption}

% Tables %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{booktabs}
\RequirePackage{nicematrix}
\RequirePackage{multirow}
\RequirePackage{bm}
\RequirePackage{threeparttable}
\newcommand{\nm}[1]{#1}

% Colorful stuff %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage[most]{tcolorbox}
\RequirePackage{xcolor}
\definecolor{nycublue}{HTML}{0033A0}
\definecolor{nycufg}{HTML}{1C2B33}
\definecolor{nycubg}{HTML}{F5F5F7}

% References %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{hyperref}
\RequirePackage{xurl}
\RequirePackage[noabbrev,nameinlink]{cleveref}
\hypersetup{
  colorlinks,
  linkcolor=nycublue,
  citecolor=nycublue,
  urlcolor=nycublue
}

\RequirePackage[round,authoryear]{natbib}
\def\bibfont{\small}

% Section and caption format %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{titlesec}
\titleformat*{\paragraph}{\itshape}
\titleformat*{\section}{\Large\sffamily\bfseries}
\titleformat*{\subsection}{\large\sffamily\bfseries}
\titleformat*{\subsubsection}{\normalsize\sffamily\bfseries}
\DeclareTextFontCommand{\textbf}{\bfseries\sffamily}

\newcommand{\subsubsubsection}[1]{\paragraph{#1}\mbox{}\\}
\setcounter{secnumdepth}{4}
\setcounter{tocdepth}{4}

\RequirePackage{caption}
\DeclareCaptionLabelSeparator{custom}{}
\DeclareCaptionFormat{custom}{{\sffamily\textbf{#1 #2}} #3}
\captionsetup{singlelinecheck=false,format=custom,labelsep=custom,font=small}
\captionsetup[sub]{singlelinecheck=true,format=custom,labelsep=custom,font=small}

% Fonts %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\DeclareFontFamily{T1}{nunito}{}
\DeclareFontShape{T1}{nunito}{ul}{n}{<-> s*[1] fonts/nunito/nunito_extralight}{}% ExtraLight
\DeclareFontShape{T1}{nunito}{el}{n}{<-> s*[1] fonts/nunito/nunito_extralight}{}% ExtraLight
\DeclareFontShape{T1}{nunito}{l} {n}{<-> s*[1] fonts/nunito/nunito_light}     {}% Light
\DeclareFontShape{T1}{nunito}{m} {n}{<-> s*[1] fonts/nunito/nunito_regular}   {}% Regular
\DeclareFontShape{T1}{nunito}{mb}{n}{<-> s*[1] fonts/nunito/nunito_medium}    {}% Medium
\DeclareFontShape{T1}{nunito}{sb}{n}{<-> s*[1] fonts/nunito/nunito_semibold}  {}% SemiBold
\DeclareFontShape{T1}{nunito}{b} {n}{<-> s*[1] fonts/nunito/nunito_bold}      {}% Bold
\DeclareFontShape{T1}{nunito}{bx}{n}{<-> s*[1] fonts/nunito/nunito_bold}      {}% \bfseries
\DeclareFontShape{T1}{nunito}{eb}{n}{<-> s*[1] fonts/nunito/nunito_extrabold} {}% ExtraBold
\DeclareFontShape{T1}{nunito}{ub}{n}{<-> s*[1] fonts/nunito/nunito_black}     {}% Black

\pdfmapline{+nunito_light      < fonts/nunito/Nunito-ExtraLight.ttf <T1-WGL4.enc}
\pdfmapline{+nunito_extralight < fonts/nunito/Nunito-ExtraLight.ttf <T1-WGL4.enc}
\pdfmapline{+nunito_light      < fonts/nunito/Nunito-Light.ttf      <T1-WGL4.enc}
\pdfmapline{+nunito_regular    < fonts/nunito/Nunito-Regular.ttf    <T1-WGL4.enc}
\pdfmapline{+nunito_medium     < fonts/nunito/Nunito-Medium.ttf     <T1-WGL4.enc}
\pdfmapline{+nunito_semibold   < fonts/nunito/Nunito-SemiBold.ttf   <T1-WGL4.enc}
\pdfmapline{+nunito_bold       < fonts/nunito/Nunito-Bold.ttf       <T1-WGL4.enc}
\pdfmapline{+nunito_extrabold  < fonts/nunito/Nunito-ExtraBold.ttf  <T1-WGL4.enc}
\pdfmapline{+nunito_black      < fonts/nunito/Nunito-Black.ttf      <T1-WGL4.enc}

\RequirePackage[T1]{fontenc}
\RequirePackage{lmodern}
\renewcommand{\sfdefault}{nunito}

% Authors, affiliations, infos %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\renewcommand\addtolist[5][]{
  \begingroup
    \if\relax#3\relax\def\sep{}\else\def\sep{#5}\fi
    \let\protect\@unexpandable@protect 
    \xdef#3{\expandafter{#3}\sep #4[#1]{#2}}%
  \endgroup
}

\newcommand\authorlist{}
\newcommand\authorformat[2][]{{\sffamily \bfseries #2$^{#1}$}}
\renewcommand\author[2][]{\addtolist[#1]{#2}{\authorlist}{\authorformat}{, }}

\newcommand\affiliationlist{}
\newcommand\affiliationformat[2][]{{\normalsize $^{#1}$#2}}
\newcommand\affiliation[2][]{\addtolist[#1]{#2}{\affiliationlist}{\affiliationformat}{, }}

\newcommand\contributionlist{}
\newcommand\contributionformat[2][]{{\small $^{#1}$#2}}
\newcommand\contribution[2][]{\addtolist[#1]{#2}{\contributionlist}{\contributionformat}{, }}

\newcommand\nycudatalist{}
\newcommand\nycudataformat[2][]{{\small {\sffamily \bfseries #1:} #2}}
\newcommand\nycudata[2][]{\addtolist[#1]{#2}{\nycudatalist}{\nycudataformat}{\par}}

\renewcommand{\abstract}[1]{\def\abstractlist{{\color{nycufg} #1}}}
\AtBeginDocument{\urlstyle{tt}}
\newcommand{\code}[1]{\texttt{#1}}
\newcommand{\codeurl}[1]{\href{#1}{\nolinkurl{#1}}}
\newcommand{\email}[1]{\href{mailto:#1}{\nolinkurl{#1}}}

\renewcommand\date[1]{\nycudata[Date]{#1}}
\newcommand\correspondence[1]{\nycudata[Correspondence]{#1}}
\newcommand\codelink[1]{\nycudata[Code]{\codeurl{#1}}}
\newcommand\preprintformat[2][]{{\small\sffamily\bfseries #2}}
\newcommand\preprint[1]{\addtolist{#1}{\nycudatalist}{\preprintformat}{\par}}

\renewcommand{\title}[1]{\newcommand{\titlelist}{{\huge\sffamily\bfseries #1}}}

\newcommand{\beginappendix}{\appendix{\huge\sffamily\bfseries Appendix\par}}

% Titlebox %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\newcommand{\mymaketitle}{%
  \tcbset{enhanced,frame hidden}
  \tcbset{left=0.5cm}
  \tcbset{right=0.5cm}
  \tcbset{top=0.5cm}
  \tcbset{bottom=0.5cm}
  \tcbset{arc=10pt}
  \tcbset{colback=nycubg}
  \tcbset{before skip=0pt}
  \tcbset{grow to left by=1.5pt}
  \tcbset{grow to right by=1.5pt}
  \tcbset{
    overlay={\node[
        anchor=south east,
        at= (frame.south east),
        xshift=-0.05cm,
        yshift=0.05cm] {\includegraphics[width=2.55cm]{assets/logo_nycu.png}};}
  }
  
  \begin{tcolorbox}
    \setlength{\parindent}{0cm}
    \setlength{\parskip}{0.5cm}
    {
      \setlength{\parskip}{0cm}
      \raggedright
      \nohyphens
      %
      {
        \setstretch{1.618}
        \titlelist\par
      }
      \vskip 0.2cm
      %
      \authorlist\par
      \vskip 0.2cm
      %
      \affiliationlist\par
      %
      \contributionlist\par
    }
    %
    \abstractlist\par
    %
    \vskip 0.5cm
    %
    {
      \setlength{\parskip}{0cm}
      \ifdefempty{\nycudatalist}{\vspace*{0.65cm}}{\nycudatalist\par}
    }
  \end{tcolorbox}
  \tcbset{reset}
  \FloatBarrier
}

\if@twocolumn%
\renewcommand{\maketitle}{
\twocolumn[%
  \mymaketitle
  \vskip 0.38cm
]
}%
\else%
\renewcommand{\maketitle}{
  \mymaketitle
}%
\fi
