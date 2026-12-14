---
name: VED / VEDIT 1.37
tags:
  - development
  - editor
  - text
authors:
  - unknown
---

# VED / VEDIT 1.37

VED — текстовый редактор для CP/M. В [VED.COM](VED.COM) записаны заголовок `VEDIT VER. 1.37`, строки `Copyright (C) 1979,1980,1981,1982 by Theodore Green.12/11/82`, `COPYRIGHT (C) 1982 COMPUVIEW PRODUCTS, INC.` и приветствие `*** redaktor teksta "VED" priwetstwuet was ! ***`.

Это COM-файл размером 14 592 байта, загружаемый по адресу `0100h`; вход по `0100h` переходит на `03B1h`. Программа обращается к BDOS CP/M по адресу `0005h` и выходит тёплым стартом через `0000h`. В CP/M-39 запускается из командной строки командой `VED`: выводит заставку и приглашение `*`.

![Стартовый экран VED в CP/M-39](ved.png)

В коде присутствуют сообщения редактора об ошибках команд, макросов и файловых операциях: `INVALID COMMAND`, `CANNOT FIND "`, `NESTING ERROR`, `MACRO ERROR`, `*BREAK`, `QUIT (Y/N)?`, `NO INPUT FILE`, `NO OUTPUT FILE`, `FILE NOT FOUND`, `BAD PARAMETER`, `LINE:`, `COL:`. Текстовые сообщения и приветствие записаны латиницей (`redaktor teksta "VED"`).

## Файлы

- [VED.COM](VED.COM) — исполняемый файл, 14 592 байта.
- [ved.png](ved.png) — стартовый экран в CP/M-39.

## См. также

- [CP/M-39](../cpm/39/README.md) — система, в описании которой VED указан среди поддерживаемых программ.
- [MEDIT / MAR Editor](../mar/README.md), [TEXTOED](../textoed/README.md), [KRedit](../kredit/README.md) — другие текстовые редакторы для «Вектора-06Ц».
