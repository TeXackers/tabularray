# The LaTeX3 package `tabularray`

```
Caption             : Typeset tabulars and arrays with LaTeX3
Maintainers         : Valentin Dao (ankaa3908)
                    ; peaR-red
                    ; plante (plante3)
                    ; Jae Y. Han (ponte-vecchio)
CTAN Page           : https://ctan.org/pkg/tabularray
Repository          : https://github.com/TeXackers/tabularray
Original Author     : Jianrui Lyu <tolvjr@163.com>
License             : The LaTeX Project Public License 1.3c
```

## 1. Introduction

`tabularray` is a comprehensive LaTeX package for typesetting tables and arrays. It keeps the content of a table separate from its style, and you set the style with key-value options.

Many other packages add features by changing the inner table commands of LaTeX, which use TeX commands such as `\halign` and `\noalign`. This makes their code difficult to maintain, and the packages often conflict with each other. Instead, `tabularray` parses and typesets the whole table with LaTeX3 functions.

## 2. Documentation

The user guide is on the [CTAN page for `tabularray`](https://ctan.org/pkg/tabularray).
Its source is in the [`doc` folder](https://github.com/texackers/tabularray/tree/main/doc) of this repository.

## 3. Contributing

To make the upcoming releases more stable, you are very welcome to test the latest package file in the repository.
To test it, you only need to download [`tabularray.sty`](https://github.com/texackers/tabularray/raw/main/tabularray.sty)
and put it into the folder of your TeX documents.

If you want to make a contribution to `tabularray` package, you can get necessary information from [CONTRIBUTING.md](https://github.com/texackers/tabularray/blob/main/CONTRIBUTING.md) file.
