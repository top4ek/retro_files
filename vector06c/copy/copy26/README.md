---
name: COPY 26
tags:
  - copy
  - disk
  - utility
authors:
  - ses
---

COPY 26 — программа копирования гибких дисков для «Вектора-06Ц» от SES Corporation Limited (Сергей Ермолаев, Санкт-Петербург).

Титульный экран:

```
BY SES CORPORATION LIMITED
( VECTOR ORIGINAL SOFTWARE )
COPYRIGHT 1992    ST.PETERSBURG

COPY 26

PRESS KEY TO MODE:

[F1] - COPY
[F2] - VERIFY
[F3] - DISPLAY
```

Пункты меню: `[F1] - COPY` — копирование, `[F2] - VERIFY` — проверка, `[F3] - DISPLAY` — просмотр.

Программа не требует МикроДОС: при запуске она сама настраивает системные векторы и работает с дисковым контроллером напрямую через порты ввода-вывода.

Файл упакован самораспаковывающимся упаковщиком Compress; в конце файла сохранена подпись `COMPRESS 15.11.1992 BY F.M. * MY PHONE IN S.PETERSBURG : (812) 463-38-27 * BESTS FOR YOUR ""VECTOR" !!!`.

![Титульный экран](screenshot.png)

## Файлы

- [COPY-26.COM](COPY-26.COM) — исполняемый файл, 6656 байт; загружается по адресу `0100h`.

## Ссылки

- [Копировщики](../README.md)
- [SES — Ермолаев Сергей](../../../authors/ses/README.md)
