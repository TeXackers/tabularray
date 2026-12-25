
Contribution to the Manual
--------------------------

- The source of the manual is in the `doc` folder.
  The main file is `tabularray.tex`, and each chapter has its own file, such as `02-inner.tex`.

- To compile the manual, run `latexmk -pdf tabularray.tex` in the `doc` folder.
  This uses pdfLaTeX, runs it as many times as needed and builds the index.

- You cannot compile a chapter file on its own.
  To check one chapter faster, comment out the other `\input` lines in `tabularray.tex`.
  Restore them before you commit.

- Now you can create a pull request for your contribution.


Contribution to the Code
------------------------

- You need to install `l3build` and `ppmcheckpdf` packages into your TeX distribution first.

- After editing the source code, run `l3build check` to compile test files.

- Then run `ppmcheckpdf check` to compare MD5 checksums for test outputs.


Contributors
------------
We thank the following contributors of the package:

- [dbitouze](https://github.com/texackers/tabularray/commits?author=dbitouze) (Denis Bitouzé)
- [IsaacOscar](https://github.com/texackers/tabularray/commits?author=IsaacOscar) (Isaac Oscar Gariano)
- [jasperhabicht](https://github.com/texackers/tabularray/commits?author=jasperhabicht) (Jasper Habicht)
- [krlmlr](https://github.com/texackers/tabularray/commits?author=krlmlr) (Kirill Müller)
- [mbertucci47](https://github.com/texackers/tabularray/commits?author=mbertucci47) (Matthew Bertucci)
- [muzimuzhi](https://github.com/texackers/tabularray/commits?author=muzimuzhi) (Yukai Chou)
- [pkl97](https://github.com/texackers/tabularray/commits?author=pkl97)
- [qinglee](https://github.com/texackers/tabularray/commits?author=qinglee) (Qing Lee)
- [SainoNamkho](https://github.com/texackers/tabularray/commits?author=SainoNamkho)
- [Yodude2002](https://github.com/texackers/tabularray/commits?author=Yodude2002)

