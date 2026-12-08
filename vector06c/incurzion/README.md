---
name: Рива Рейд
date: 2017
tags:
  - flight
  - game
  - shooter
  - sourcecode
authors:
  - svo
---

Римейк классического шутера с Атари 2600.

Исходный код проекта: [http://github.com/svofski/incursiondelrio](http://github.com/svofski/incursiondelrio)
Управление: стрелки + `CC`, или джойстик "С" на любом из портов: $0e,$0f,$2e,$2f.

## Файлы

- [incurzion.rom](incurzion.rom) — 8 892 байта. Сжатая самораспаковывающаяся сборка: 35-байтный загрузчик с адреса `0100h` переносит распаковщик и сжатые данные в `A000h`, после чего игра распаковывается в память с `0100h` и запускается. Сжатие — Exomizer 2.0, распаковщик — [рекомпиляция deexo для КР580ВМ80](../../authors/ivagor), 2009. В `v6emul` 1.1.0 файл, загруженный по адресу `0100h`, выводит заставку «РИВА РЕЙД»; после распаковки в памяти с `0100h` читается строка `RIVER RAID INSPIRED GAME FOR VECTOR-06C HOME COMPUTER SVOFSKI GMAIL COM 2017 ORIGINAL BY CAROL SHAW 1982`.

В исходном проекте собираются также несжатая версия `incursion.rom` и WAV-файл `incurzion.wav`.

См. также [Up The River](../up_the_river).

![Screenshot 1](incurzion.png)
