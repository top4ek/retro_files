---
name: Графический дисковый редактор «Draw»
tags:
  - disk
  - editor
  - graphics
authors:
  - unknown
require:
  - microdos
---

Дисковый графический редактор. Не работает в [ДОС T34](../t34).

![Screenshot 1](draw.png)

В образе [DRAW.FDD](DRAW.FDD) находятся два исполняемых файла: `DRAW.COM` и `DRAW34.COM`.
Код у них совпадает, кроме первых трёх байт: `DRAW34.COM` начинается с `31 00 01` (`LXI SP,0100h`), а в `DRAW.COM` на этом месте `00 00 00` (`NOP` ×3); далее оба переходят по адресу `2384h`.
