---
name: Minesweeper
id: 57
date: 1994
tags:
  - game
  - puzzle
authors:
  - platonov
require: microdos
---

Minesweeper в режиме 512x256.

![Screenshot 1](mineswep-1.png)
![Screenshot 2](mineswep-2.png)

При запуске выводится строка:

```text
The Minesweeper, v 1.10, (c) Dmitry I. Platonoff, January 1994
```

и предложение нажать `F1` для инструкции или `F2` для начала игры.

## Файлы

- [mineswep.rom](mineswep.rom) — самораспаковывающийся вариант, 21 120 байт, с подписью упаковщика `luppow g.b. 1993`. После распаковки даёт побайтово `MINESWEP.COM`.
- [MINESWEP.COM](MINESWEP.COM) — исполняемый COM-файл CP/M, 30 336 байт, загружается по адресу `0100h`.
- [MINESWEP.HI](MINESWEP.HI) — файл рекордов и настроек, 1 152 байта (9 записей CP/M). Первые 1 024 байта — 64 записи по 16 байт; в этом экземпляре все они заполнены заглушкой `*Minesweeper*`. Настройки находятся в первых 8 байтах девятой записи. Игра читает файл при старте и сохраняет его при выходе.
