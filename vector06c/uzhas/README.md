---
name: Серия Ужас
date: 1991
tags:
  - arcade
  - game
  - shooter
authors:
  - zhelnov
youtube:
  - http://www.youtube.com/watch?v=Bes_8wykso8
---

## Ужас 1 и 2

Клон Space Invaders. «Самая ужасная в мире видеоигра».

«Ужас 1» — версия 1.1, июль 1991, автор Желнов П.А.; на заставке указан кооператив «О'КЕЙ», Москва. «Ужас 2» — выпуск кооператива DIONA (Гродно), на заставке — `(C)DIONA`.

![Screenshot 1](uzas1-1.png)
![Screenshot 2](uzas1-2.png)

## Файлы

- [uzas1.rom](uzas1.rom) — «Ужас 1», ROM-версия.
- [UJAS.COM](UJAS.COM) — «Ужас 1», дисковая COM-версия.
- [uzas2.rom](uzas2.rom) — «Ужас 2», ROM-версия.
- [UJAS@2.COM](UJAS@2.COM) — «Ужас 2», дисковая COM-версия.

Тело программы в COM и ROM-версиях каждой игры побайтово совпадает: у «Ужаса 1» — `0x3C00` байт, у «Ужаса 2» — `0x5500` байт. Различаются только загрузчики и хвостовое заполнение: `UJAS.COM` копирует тело с `0200h` на `0000h`, `UJAS@2.COM` использует двухступенчатый загрузчик через `8000h`. В хвосте `UJAS.COM` есть строка `VECTOR-06C BIOS VERS(3.1) / ABC-DISK DRIVE / FILE R/O` и таблица вызовов БДОС; в ROM-версии этого хвоста нет.

## Ужас 3

Ходилка с надерганными из игры [Exolon](../exolon) спрайтами.

![Screenshot 3-1](uzhas3.png)
![Screenshot 3-2](uzhas3-1.png)

- [uzhas3.rom](uzhas3.rom) — «Ужас 3», ROM-версия.
