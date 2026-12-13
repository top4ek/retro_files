---
name: CD-Pacman
id: 434
date: 1995
tags:
  - arcade
  - disk
  - game
authors:
  - vecsoft
  - alcosoft
  - zarihta_d
  - zarihta_s
  - sattarov
---

Игра для ПК «Вектор-06Ц». Диск загрузочный.
Для загрузки с диска в эмуляторе [http://bashkiria-2m.narod.ru/](http://bashkiria-2m.narod.ru/) удерживая F1+F2, однократно нажать F11.
После загрузки программы нажать F12.

В исходном тексте `CD.ASM` программа названа «CD - PACMAN»; там же указан автор — Зарихта Д.С., Минск, 1995 г. В `CDPAC.COM` стоят подписи `(C)1994 ALCOSOFT` (адаптация для системы R-Sound) и `VICTOR SATTAROV`.

![Screenshot 1](cdpacman1.png)
![Screenshot 2](cdpacman2.png)

## Файлы

Образ дискеты: [cdpacman.fdd](cdpacman.fdd). В нём 37 файлов.

- `CDPAC.COM` — основной исполняемый файл, 17 152 байта.
- `CDPACA.STG` … `CDPACP.STG` — шестнадцать файлов стадий.
- `CDPAC.END`, `CDPAC.EXE`, `CDPAC.HI`, `CDPAC.IN1`, `CDPAC.INS`, `CDPAC.MEN`, `CDPAC.STG`, `CDPACF`, `CDPACJ.ST1`, `CDPACR1`, `CDPACR2`, `CDDANC.DBA`, `CDPA.AAA` — остальные файлы игры.
- `CD.ASM` — исходный текст управляющего файла `CDPAC.EXE`; в нём же таблица имён файлов игры. Остальные исходные тексты: `CDMENU.ASM`, `CDMAN.ASM`, `CDPRER.ASM`, `CDPAC2S.ASM`, `CDPACS1.ASM`.
- `CDTEXT` — 512 байт нулей.

В каталоге CP/M у файла `CDPAC.HI` третий байт расширения равен `00` вместо пробела. Данные файла в образе присутствуют, но стандартные средства CP/M могут не находить его по имени.
