\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{tblrdoc}[2026/11/01 2026A Document class for the tabularray user guide]

\LoadClass[12pt, a4paper, oneside, openany]{book}

\RequirePackage[
    a4paper,
    left = 31mm, right = 31mm,
    top = 33mm, bottom = 34mm,
    headheight = 20pt, headsep = 8mm, footskip = 14mm
]{geometry}
\RequirePackage{setspace}
\setstretch{1.12}
\setlength{\parindent}{1.6em}
\setlength{\parskip}{0pt}
\raggedbottom
\RequirePackage{etoolbox}

\RequirePackage{amsmath}
\usepackage[T2A,T1]{fontenc}
\usepackage[lining]{junicode}
\usepackage{newpxmath}
\usepackage[var0]{zi4}
\RequirePackage[tracking=smallcaps,letterspace=75]{microtype}
\microtypesetup{nopatch = footnote}

\RequirePackage{xcolor}
\definecolor{red}       {HTML}{EA4425}
\definecolor{yellow}    {HTML}{F7CB45}
\definecolor{darkyellow}{HTML}{E4E36F}
\definecolor{green}     {HTML}{80DC49}
\definecolor{darkgreen} {HTML}{377E22}
\definecolor{blue}      {HTML}{48A0F7}
\definecolor{darkblue}  {HTML}{010183}
\colorlet{navy}{darkblue}
\definecolor{pink}      {HTML}{E134F0}
\definecolor{magenta}   {HTML}{752963}
\definecolor{cyan}      {HTML}{387F81}
\definecolor{grey}      {HTML}{C1C1C1}
\definecolor{darkgrey}  {HTML}{808082}
\colorlet{ruleblue}{darkblue!70!cyan}
\colorlet{tintgrey}{grey!22}
\colorlet{tintyellow}{yellow!10!white}

\RequirePackage{tabularray}

\ExplSyntaxOn
\tl_new:N \l__tblrdoc_tmpa_tl
\str_new:N \l__tblrdoc_a_str
\str_new:N \l__tblrdoc_b_str
\str_new:N \l__tblrdoc_d_str
\tl_new:N \l__tblrdoc_c_tl
\bool_new:N \l__tblrdoc_first_bool
\tl_new:N \g__tblrdoc_file_tl

\cs_new_protected:Npn \__tblrdoc_verb:n #1
  {
    \tl_set:Nx \l__tblrdoc_tmpa_tl { \tl_to_str:n {#1} }
    \regex_replace_all:nnN { (\\[a-zA-Z]+)\ } { \1 } \l__tblrdoc_tmpa_tl
    \tl_use:N \l__tblrdoc_tmpa_tl
  }
\cs_new_protected:Npn \__tblrdoc_name:n #1
  {
    \str_set:Nx \l__tblrdoc_d_str { \tl_to_str:n {#1} }
    \str_replace_all:Nnn \l__tblrdoc_d_str { \$ } { $ }
    \tl_set_eq:NN \l__tblrdoc_tmpa_tl \l__tblrdoc_d_str
    \regex_replace_all:nnN { (\\[a-zA-Z]+)\ } { \1 } \l__tblrdoc_tmpa_tl
    \tl_use:N \l__tblrdoc_tmpa_tl
  }

\NewDocumentCommand \vrb { +m }
  { \begingroup \ttfamily \color{magenta} \__tblrdoc_verb:n {#1} \endgroup }
\NewDocumentCommand \code { +m }
  { \begingroup \ttfamily \color{darkgrey!50!black} \__tblrdoc_verb:n {#1} \endgroup }

\cs_new_protected:Npn \__tblrdoc_list:Nn #1#2
  {
    \bool_set_true:N \l__tblrdoc_first_bool
    \clist_map_inline:nn {#2}
      {
        \bool_if:NTF \l__tblrdoc_first_bool
          { \bool_set_false:N \l__tblrdoc_first_bool }
          { ,~ }
        #1 {##1}
      }
  }
\cs_new_protected:Npn \__tblrdoc_key_item:n #1
  { \begingroup \ttfamily \bfseries \color{darkgreen} \__tblrdoc_name:n {#1} \endgroup }
\cs_new_protected:Npn \__tblrdoc_val_item:n #1
  { \begingroup \ttfamily \color{magenta} #1 \endgroup }
\cs_new_protected:Npn \__tblrdoc_env_item:n #1
  { \begingroup \ttfamily \bfseries \color{ruleblue} #1 \endgroup }
\cs_new_protected:Npn \__tblrdoc_pkg_item:n #1
  { \begingroup \ttfamily \color{red!50!magenta} #1 \endgroup }

\NewDocumentCommand \key { O{} +m } { \__tblrdoc_list:Nn \__tblrdoc_key_item:n {#2} }
\NewDocumentCommand \val { O{} +m } { \__tblrdoc_list:Nn \__tblrdoc_val_item:n {#2} }
\NewDocumentCommand \env { s +m }
  {
    \__tblrdoc_list:Nn \__tblrdoc_env_item:n {#2}
    \IfBooleanT {#1} { ~environment }
  }
\NewDocumentCommand \pkg { s O{} +m }
  {
    \__tblrdoc_list:Nn \__tblrdoc_pkg_item:n {#3}
    \IfBooleanT {#1} { ~package }
  }
\ExplSyntaxOff

\RenewDocumentCommand{\arg}{ m }{\begingroup\color{magenta}\textit{\ensuremath{\langle}#1\ensuremath{\rangle}}\endgroup}
\NewDocumentCommand{\meta}{ m }{\begingroup\color{darkgreen}\textit{#1}\endgroup}
\NewDocumentCommand{\oarg}{ m }{\begingroup\color{pink!50!magenta}\textit{\ensuremath{\langle}#1\ensuremath{\rangle}}\endgroup}
\NewDocumentCommand{\keyval}{ m m }{\key{#1}\,\code{=}\,\val{#2}}
\NewDocumentCommand{\keysel}{ m m o }{%
  \key{#1}\,\val{\{\meta{#2}\}}%
  \IfValueT{#3}{\,\code{=}\,#3}%
}
\NewDocumentCommand{\issue}{ m }{\href{https://github.com/TeXackers/tabularray/issues/#1}{\##1}}
\providecommand{\abstractname}{Abstract}

\RequirePackage{makeidx}
\RequirePackage{multicol}
\makeindex

\ExplSyntaxOn
\cs_new_protected:Npn \tblrdoc_index:nn #1#2
  {
    \str_set:Nx \l__tblrdoc_a_str { \tl_to_str:n {#2} }
    \str_replace_all:Nnn \l__tblrdoc_a_str { \$ } { $ }
    \regex_match:nVF { \\ } \l__tblrdoc_a_str
      {
        \str_set_eq:NN \l__tblrdoc_b_str \l__tblrdoc_a_str
        \exp_args:NNnx \str_replace_all:Nnn \l__tblrdoc_b_str { " } { \c_tilde_str d }
        \exp_args:NNnx \str_replace_all:Nnn \l__tblrdoc_b_str { @ } { \c_tilde_str c }
        \exp_args:NNnx \str_replace_all:Nnn \l__tblrdoc_b_str { ! } { \c_tilde_str b }
        \exp_args:NNnx \str_replace_all:Nnn \l__tblrdoc_b_str { | } { \c_tilde_str a }
        \str_replace_all:Nnn \l__tblrdoc_a_str { " } { IDXQUOT }
        \str_replace_all:Nnn \l__tblrdoc_a_str { @ } { IDXAT }
        \str_replace_all:Nnn \l__tblrdoc_a_str { ! } { IDXBANG }
        \str_replace_all:Nnn \l__tblrdoc_a_str { | } { IDXBAR }
        \tl_set:Nx \l__tblrdoc_c_tl
          { \l__tblrdoc_b_str @ \exp_not:N \idxfmt {#1} { \l__tblrdoc_a_str } }
        \exp_args:NV \index \l__tblrdoc_c_tl
      }
  }

\cs_new_protected:Npn \__tblrdoc_typeset_name:nn #1#2
  {
    \begingroup
    \ttfamily
    \str_case:nnF {#1}
      {
        { key }   { \bfseries \color{darkgreen} }
        { value } { \color{magenta} }
        { code }  { \bfseries \color{darkgrey!50!black} }
        { env }   { \bfseries \color{ruleblue} }
        { pkg }   { \color{red!50!magenta} }
        { verb }  { \itshape \color{darkgrey!40!black} }
      }
      { }
    \str_if_eq:nnT {#1} { code }
      { \regex_match:nnT { \A [A-Za-z]+ \Z } {#2} { \textbackslash } }
    \__tblrdoc_name:n {#2}
    \endgroup
  }
\str_new:N \l__tblrdoc_e_str
\NewDocumentCommand \idxfmt { m m }
  {
    \str_set:Nn \l__tblrdoc_e_str {#2}
    \str_replace_all:Nnn \l__tblrdoc_e_str { IDXQUOT } { " }
    \str_replace_all:Nnn \l__tblrdoc_e_str { IDXAT } { @ }
    \str_replace_all:Nnn \l__tblrdoc_e_str { IDXBANG } { ! }
    \str_replace_all:Nnn \l__tblrdoc_e_str { IDXBAR } { | }
    \exp_args:NnV \__tblrdoc_typeset_name:nn {#1} \l__tblrdoc_e_str
  }

\cs_new_protected:Npn \tblrdoc_names:nn #1#2
  { \__tblrdoc_list:Nn { \__tblrdoc_typeset_name:nn {#1} } {#2} }
\cs_new_protected:Npn \tblrdoc_index_names:nn #1#2
  { \clist_map_inline:nn {#2} { \tblrdoc_index:nn {#1} {##1} } }

\NewDocumentCommand \kl { O{k} m }
  {
    \tblrdoc_index:nn
      { \str_case:nnF {#1} { {k}{key} {v}{value} {o}{key} {p}{pkg} {e}{env} {c}{code} } { key } }
      {#2}
    \str_if_eq:nnTF {#1} { c }
      { \__tblrdoc_typeset_name:nn { code } {#2} }
      {
        \begingroup \ttfamily
        \str_case:nn {#1}
          {
            { k } { \bfseries \color{darkgreen} }
            { v } { \color{magenta} }
            { o } { \color{pink!50!magenta} }
            { p } { \color{red!50!magenta} }
            { e } { \bfseries \color{ruleblue} }
          }
        #2 \endgroup
      }
  }
\ExplSyntaxOff
\NewDocumentCommand{\listhead}{ m }{\textbf{#1}}


\RequirePackage{tcolorbox}
\tcbuselibrary{skins, breakable}
\newtcolorbox{syntax}{
    enhanced jigsaw, breakable, blank,
    borderline west = {1.6pt}{0pt}{ruleblue},
    colback = tintgrey, interior hidden = false,
    left = 8pt, right = 6pt, top = 4pt, bottom = 4pt,
    before skip = 6pt plus 2pt, after skip = 6pt plus 2pt,
    before upper = {\parindent0pt \raggedright},
}
\newtcolorbox{remark}{
    enhanced jigsaw, breakable, blank,
    borderline west = {1pt}{0pt}{magenta!60},
    left = 8pt, right = 0pt, top = 1pt, bottom = 1pt,
    before skip = 6pt plus 2pt, after skip = 6pt plus 2pt,
    before upper = {\parindent0pt \small \textbf{\color{magenta}Remark.}\ },
}

\RequirePackage{listings}
\lstdefinelanguage[tblr]{TeX}[LaTeX]{TeX}{
    moretexcs = {
      textcolor,
      SetRow, SetRows, SetColumn, SetColumns, SetCell, SetCells, NewTblrTheme, SetTblrStyle, SetTblrTemplate, DeclareTblrTemplate, SetTblrInner, SetTblrOuter, TblrNote, InsertTblrMore, UseTblrLibrary, NewTblrLibrary, TblrOverlap, TblrTheme, TblrStyle, TblrTemplate, TblrInner, TblrOuter,
      % booktabs lib
      toprule, midrule, bottomrule, cmidrule, cmidrulemore, morecmidrules, specialrule, addlinespace, addrowspace,
      % diagbox
      diagbox, diagboxthree,
      % functional
      funColor, IgnoreSpacesOn, IgnoreSpacesOff, byPage, intIfOddTF, prgNewFunction, prgNewCondition, prgNewVariable, prgNewCommand, prgNewEnvironment, prgReturn, fileInput,
      tlSet, lTmpaTl, intReplicate, intEval, tlPutRight, tlUse, myRow, emptyGrid, intEval, intUse,
      cellGetText, cellSetText, cellSetStyle, rowSetStyle, columnSetStyle, intStepOneInline, intZero, lTmpaInt, lTmpbInt, intStepOneInline, cellSetText, intAdd, expWhole, calcSum,
      intCompareTF, intSet, intStepOneInline, NewDocumentCommand,
      % hook
      AddToTblrHook, AddToTblrHookNext, RemoveFromHook, lTblrMeasuringBool, PassName, ExplSyntaxOff, ExplSyntaxOn,
      % html
      lTblrCellAboveBorderStyleTl, lTblrCellAboveBorderWidthDim, lTblrCellAboveBorderColorTl, lTblrCellRowSpanInt, lTblrCellColSpanInt, lTblrCellOmittedBool, lTblrCellBackgroundTl, lTblrCellLeftBorderStyleTl, lTblrCellLeftBorderWidthDim, lTblrCellLeftBorderColorTl, lTblrCellRightBorderStyleTl, lTblrCellRightBorderWidthDim, lTblrCellRightBorderColorTl, lTblrCellBelowBorderStyleTl, lTblrCellBelowBorderWidthDim, lTblrCellBelowBorderColorTl,
      showAbove, shwBelow, showLeft, showRight, hideAbove, hideBelow, hideLeft, hideRight,
      % siunitx
      TblrNum, TblrUnit,
      % interface
      SetChild, NewTblrChildSelector, NewTblrChildIndexer,
      lTblrChildTotalInt, lTblrChildSelectorTl, lTblrChildIndexerTl, lTblrChildSelectorTypeTl, lTblrChildSelectorNameTl, lTblrChildIndexerTypeTl, lTblrChildIndexerNameTl,
      ExpTblrChildId, ExpTblrChildClass,
      NewTblrTableCommand,
      NewTblrDashStyle,
      UseTblrAlign, UseTblrColor,
      DeclareTblrTemplate, SetTblrTemplate, SetTblrInner, SetTblrOuter, SetTblrStyle, NewTblrTheme, MapTblrNotes,InserTblrNoteTag, InserTblrNoteText, MapTblrRemarks, InsertTblrText, InsertTblrMore,
      SetTblrTracing,
      NewTblrColumnType, NewTblrContentCommand, NewTblrEnviron,
    },
    morekeywords = [1]{
      tblr, talltblr, longtblr, longtabs, talltabs,
      tblrtikzbelow, tblrtikzabove,
      SetHline, SetVline, SetHlines, SetVlines,
      amsmath, booktabs, counter, diagbox, functional, html, siunitx, tikz, varwidth, zref, itemize,
      % amsmath
      +matrix, +bmatrix, +Bmatrix, +pmatrix, +vmatrix, +Vmatrix, +cases, +array,
      % booktabs
      booktabs, longtabs, talltabs,
    },
    morekeywords = [2]{
      column, columns, colspec, row, rows, rowspec, cell, cells,
      hlines, vlines, hline, vline, cline, rline, hborder, vborder,
      halign, valign, wd, ht, width, Q, co, si,
      colsep, colsep+, leftsep, leftsep+, rightsep, rightsep+,
      rowsep, rowsep+, abovesep, abovesep+, belowsep, belowsep+,
      bg, fg, bgcolor, fgcolor, font, mode, cmd, preto, appto,
      dash, text, leftpos, rightpos, abovepos, belowpos, endpos, rulesep,
      abovespace, abovespace+, belowspace, belowspace+,
      leftspace, leftspace+, rightspace, rightspace+, pagebreak,
      hspan, vspan, stretch, baseline, delimiter, rowhead, rowfoot,
      caption, entry, label, note, remark, more, theme,
      headsep, footsep, presep, postsep, expand, expand+, long, tall,
      evaluate, process, measure, guard, name, dmath, imath,
      lr, r, l, c, j, t, m, b, f, p, h, M, B, T, X, S, s,
      id, idv, id*, class, classv, class*, classv*
    },
    alsoletter = {+},
}
\lstdefinestyle{tblrcode}{
    language = [tblr]TeX,
    basicstyle = \ttfamily\small,
    keywordstyle = [1]\color{ruleblue}\bfseries,
    keywordstyle = [2]\color{darkgreen}\bfseries,
    texcsstyle = *\color{magenta},
    commentstyle = \color{darkgrey}\itshape,
    columns = fullflexible,
    keepspaces = true,
    showstringspaces = false,
    breaklines = true,
    breakindent = 1em,
    aboveskip = 0pt, belowskip = 0pt,
    xleftmargin = 0pt, xrightmargin = 0pt,
    lineskip = 0.5pt,
    literate = {Â}{{\^A}}1 {à}{{\`a}}1 {â}{{\^a}}1 {é}{{\'e}}1 {í}{{\'\i}}1 {ñ}{{\~n}}1 {ó}{{\'o}}1 {ú}{{\'u}}1 {’}{{\textquoteright}}1,
}
\lstset{style = tblrcode}

\RequirePackage{fancyvrb}

\newcommand\tblrdoc@strip[2]{%
  \noindent
  \begin{tblr}{
      width = \linewidth,
      measure = hbox,
      colspec = {X[l]Q[r]},
      hline{1} = {0.4pt, darkgrey},
      rows = {abovesep=1pt, belowsep=1pt, font=\scriptsize\scshape\color{darkgrey}},
    }
    #1 & #2
  \end{tblr}\par\nobreak\vskip 2pt
}

\newcommand\tblrdoc@runfile[1]{%
  \par\nobreak\medskip
  \begingroup
    \centering
    \leavevmode
    \input{#1}\par
  \endgroup
  \medskip
}
\newcommand\tblrdoc@codefile[1]{%
  \begin{tcolorbox}[enhanced jigsaw, breakable, blank, colback=tintyellow, interior hidden=false,
      borderline west={1pt}{0pt}{yellow!70!red}, left=8pt, right=4pt, top=3pt, bottom=3pt,
      before skip=3pt, after skip=3pt]
    \lstinputlisting[style=tblrcode]{#1}
  \end{tcolorbox}%
}

\newenvironment{demo}
  {\VerbatimEnvironment
   \par\addvspace{6pt plus 2pt}
   \tblrdoc@strip{Code}{\texttt{tblr}}%
   \begin{VerbatimOut}{\jobname-demo.tmp}}
  {\end{VerbatimOut}%
   \tblrdoc@codefile{\jobname-demo.tmp}%
   \tblrdoc@strip{Result}{}%
   \tblrdoc@runfile{\jobname-demo.tmp}}

\ExplSyntaxOn
\cs_new_protected:Npn \tblrdoc_set_storefile:n #1
  {
    \str_set:Nx \l__tblrdoc_a_str { \tl_to_str:n {#1} }
    \str_replace_all:Nnn \l__tblrdoc_a_str { : } { - }
    \tl_gset:Nx \g__tblrdoc_file_tl { \jobname -store- \l__tblrdoc_a_str .tmp }
  }
\NewDocumentEnvironment { store } { m }
  {
    \VerbatimEnvironment
    \tblrdoc_set_storefile:n {#1}
    \begin{VerbatimOut}{\g__tblrdoc_file_tl}
  }
  { \end{VerbatimOut} }
\NewDocumentCommand \showcode { m }
  {
    \tblrdoc_set_storefile:n {#1}
    \par \addvspace {4pt}
    \tblrdoc@strip {Code} {\texttt{tblr}}
    \exp_args:NV \tblrdoc@codefile \g__tblrdoc_file_tl
    \par
  }
\NewDocumentCommand \runcode { m }
  {
    \tblrdoc_set_storefile:n {#1}
    \exp_args:NV \input \g__tblrdoc_file_tl
  }
\NewDocumentCommand \showdemo { m }
  {
    \showcode {#1}
    \tblrdoc@strip {Result} {}
    \tblrdoc_set_storefile:n {#1}
    \exp_args:NV \tblrdoc@runfile \g__tblrdoc_file_tl
  }
\ExplSyntaxOff

\NewTblrEnviron{keylist}
\NewTblrTheme{keylist}{
    \DeclareTblrTemplate{firsthead}{keylist}{}
    \DeclareTblrTemplate{middlehead}{keylist}{}
    \DeclareTblrTemplate{lasthead}{keylist}{}
    \DeclareTblrTemplate{firstfoot}{keylist}{}
    \DeclareTblrTemplate{middlefoot}{keylist}{}
    \DeclareTblrTemplate{lastfoot}{keylist}{}
    \SetTblrTemplate{firsthead}{keylist}
    \SetTblrTemplate{middlehead}{keylist}
    \SetTblrTemplate{lasthead}{keylist}
    \SetTblrTemplate{firstfoot}{keylist}
    \SetTblrTemplate{middlefoot}{keylist}
    \SetTblrTemplate{lastfoot}{keylist}
}
\SetTblrInner[keylist]{
    hspan = minimal,
    colspec = {Q[l,wd=3.4cm]X[l]},
    width = \linewidth,
    measure = hbox,
    rowsep = 2.5pt,
    hlines = {0.2pt, grey},
    hline{1,Z} = {0.8pt, ruleblue},
}
\SetTblrOuter[keylist]{long, theme=keylist, presep=4pt, postsep=4pt}

\ExplSyntaxOn
\keys_define:nn { tblrdoc / entry }
  {
    type   .tl_set:N = \l__tblrdoc_entry_type_tl,
    new    .tl_set:N = \l__tblrdoc_entry_new_tl,
    update .clist_set:N = \l__tblrdoc_entry_update_clist,
    no~cat .bool_set:N = \l__tblrdoc_entry_nocat_bool,
  }
\tl_new:N \l__tblrdoc_entry_names_tl

\cs_new_protected:Npn \__tblrdoc_entry_badges:
  {
    \tl_if_empty:NF \l__tblrdoc_entry_new_tl
      { New~\l__tblrdoc_entry_new_tl }
    \clist_if_empty:NF \l__tblrdoc_entry_update_clist
      {
        \tl_if_empty:NF \l__tblrdoc_entry_new_tl { \\ }
        Updated~ \clist_use:Nn \l__tblrdoc_entry_update_clist { ,~ }
      }
  }
\cs_new_protected:Npn \tblrdoc_entry_head:
  {
    \noindent
    \begin{tblr}
      {
        width = \linewidth,
        measure = hbox,
        colspec = { X[l] Q[r] },
        hline{1} = { 1pt, ruleblue },
        hline{2} = { 0.3pt, ruleblue },
        row{1} = { bg = tintgrey, abovesep = 3pt, belowsep = 3pt },
        column{2} = { font = \scriptsize\scshape\color{darkgrey} },
      }
      \exp_args:NVV \tblrdoc_names:nn \l__tblrdoc_entry_type_tl \l__tblrdoc_entry_names_tl
      &
      \shortstack [ r ] { \__tblrdoc_entry_badges: }
    \end{tblr}
    \par \nobreak \addvspace { 5pt }
  }

\cs_new_protected:Npn \__tblrdoc_entry_to_aux:
  {
    \protected@write \@auxout { }
      {
        \string \tblrdoc@cataux
          { \l__tblrdoc_entry_type_tl }
          { \exp_not:V \l__tblrdoc_entry_names_tl }
          { \l__tblrdoc_entry_new_tl }
          { \exp_not:V \l__tblrdoc_entry_update_clist }
          { \thepage }
      }
  }

\NewDocumentEnvironment { entry } { O{} m }
  {
    \group_begin:
    \keys_set:nn { tblrdoc / entry }
      { type = key, new = , update = , no~cat = false, #1 }
    \tl_set:Nn \l__tblrdoc_entry_names_tl {#2}
    \tl_if_empty:NTF \l__tblrdoc_entry_names_tl
      {
        \par \addvspace { 4pt }
        \noindent \rule { \linewidth } { 0.3pt }
        \par \nobreak \addvspace { 2pt }
      }
      {
        \bool_if:NF \l__tblrdoc_entry_nocat_bool
          {
            \tblrdoc_index_names:nn { \l__tblrdoc_entry_type_tl } {#2}
            \__tblrdoc_entry_to_aux:
          }
        \par \addvspace { 10pt~plus~3pt~minus~2pt }
        \tblrdoc_entry_head:
      }
  }
  { \group_end: \par \addvspace { 4pt } }
\ExplSyntaxOff

\def\tblrdoc@catbody{}
\newcommand\tblrdoc@cataux[5]{%
  \g@addto@macro\tblrdoc@catbody{\catnames{#1}{#2} & \catkind{#1} & #3 & \catupd{#4} & #5 \\}}
\ExplSyntaxOn
\NewDocumentCommand \catnames { m m } { \tblrdoc_names:nn {#1} {#2} }
\NewDocumentCommand \catupd { m } { \clist_use:nn {#1} { ,~ } }
\NewDocumentCommand \catkind { m }
  {
    \str_case:nnF {#1}
      {
        { key } { key } { value } { value } { code } { command }
        { env } { environment } { pkg } { package } { verb } { notation }
      }
      {#1}
  }
\ExplSyntaxOff

\newcommand\printcatalogue{%
    \ifx\tblrdoc@catbody\@empty
        \textit{The catalogue is filled in on the second run.}
    \else
    \begin{longtblr}[expand=\tblrdoc@catbody, theme=keylist]{
        width = \linewidth,
        measure = hbox,
        colspec = {X[l]Q[l,wd=2.1cm]Q[l,wd=1.6cm]Q[l,wd=2.4cm]Q[r,wd=1cm]},
        rowhead = 1,
        hline{1} = {1pt, ruleblue}, hline{2} = {0.4pt, ruleblue}, hline{Z} = {1pt, ruleblue},
        row{1} = {font=\bfseries\small, bg=tintgrey},
        rows = {font=\small},
      }
        Name & Kind & New & Updated & Page \\
        \tblrdoc@catbody
    \end{longtblr}%
    \fi
}

\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\fancyhead[C]{%
  \begin{tblr}{
      width = \textwidth,
      measure = hbox,
      colspec = {X[l]X[r]},
      hline{2} = {0.4pt, darkgrey},
      rows = {abovesep=0pt, belowsep=2pt, font=\scriptsize\scshape\color{darkgrey}},
    }
    \textit{tabularray} 2026A & \leftmark
  \end{tblr}%
}
\fancyfoot[C]{\small\thepage}
\fancypagestyle{plain}{\fancyhf{}\fancyfoot[C]{\small\thepage}\renewcommand{\headrulewidth}{0pt}}
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}
\renewcommand{\sectionmark}[1]{}

\RequirePackage{titlesec}
\newcommand\tblrdoc@chaphead[2]{%
  \begin{tblr}{
      width = \textwidth,
      measure = hbox,
      colspec = {Q[c,wd=2.6cm]X[l]},
      hline{1} = {1.4pt, ruleblue}, hline{2} = {0.4pt, ruleblue},
      cell{1}{1} = {bg=tintgrey, font=\fontsize{34}{34}\selectfont\color{ruleblue}, valign=m},
      cell{1}{2} = {font=\Huge\bfseries, valign=m},
      row{1} = {abovesep=10pt, belowsep=10pt},
    }
    #1 & #2
  \end{tblr}%
}
\newcommand\tblrdoc@chapheadstar[1]{%
  \begin{tblr}{
      width = \textwidth,
      measure = hbox,
      colspec = {X[l]},
      hline{1} = {1.4pt, ruleblue}, hline{2} = {0.4pt, ruleblue},
      cell{1}{1} = {font=\Huge\bfseries},
      row{1} = {abovesep=10pt, belowsep=10pt},
    }
    #1
  \end{tblr}%
}
\titleformat{\chapter}[block]{\normalfont}{}{0pt}{\tblrdoc@chaphead{\thechapter}}
\titleformat{name=\chapter, numberless}[block]{\normalfont}{}{0pt}{\tblrdoc@chapheadstar}
\titlespacing*{\chapter}{0pt}{0pt}{28pt}
\titleformat{\section}{\normalfont\Large\bfseries}{\thesection}{0.8em}{}[\vspace{-3pt}{\color{ruleblue}\titlerule[0.4pt]}]
\titleformat{\subsection}{\normalfont\large\bfseries\color{ruleblue}}{\thesubsection}{0.8em}{}
\titlespacing*{\section}{0pt}{22pt plus 4pt minus 2pt}{10pt plus 2pt}
\titlespacing*{\subsection}{0pt}{16pt plus 3pt minus 2pt}{6pt plus 1pt}

\renewenvironment{theindex}
  {\chapter*{\indexname}\markboth{\indexname}{}%
   \setlength{\columnsep}{1.2em}\small
   \begin{multicols}{2}\raggedright
   \setlength{\parindent}{0pt}\setlength{\parskip}{0pt}
   \let\item\@idxitem}
  {\end{multicols}}
\renewcommand{\indexspace}{\par\vskip 8pt plus 2pt \relax}

\providecommand\tsdate{\today}
\providecommand\todo[1]{\begingroup\color{magenta}\itshape\ensuremath{\langle}#1\ensuremath{\rangle}\endgroup}

\RequirePackage[hypertexnames=false, colorlinks=true, linkcolor=darkblue, urlcolor=cyan, citecolor=darkgreen]{hyperref}
\endinput
