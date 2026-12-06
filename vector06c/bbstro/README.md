---
name: bbstro «БАЗИС»
date: 2018
tags:
  - ay
  - demo
  - intro
authors:
  - svo
---

1K bbstro для Базиса (https://caglrc.cc/scalar)

## Файлы

- [bazis.rom](bazis.rom) — упакованный вариант с логотипом «БАЗИС».
- [KRISHNA.COM](KRISHNA.COM) — неупакованный вариант с другим изображением.

Оба варианта показывают мерцающий транспарант на фоне телевизионного шума. Код обращается к музыкальному сопроцессору AY через порты `15h` и `14h` для шумового сопровождения.

### Сравнение вариантов

`bazis.rom` занимает 1020 байт и содержит распаковщик, а `KRISHNA.COM` — 1792 байта и запускается без него. После распаковки `bazis.rom` машинный код по адресам `0100h–03D3h` совпадает с `KRISHNA.COM`, кроме байта по адресу `02BAh`: при проверке он уже был изменён самим кодом при очистке видеопамяти. Таблицы по адресам `03D4h–0407h` также совпадают; встроенные изображения различаются.

## Ссылки

- https://demozoo.org/productions/267009
- https://www.pouet.net/prod.php?which=80010
- https://github.com/svofski/bazis-bbstro
- https://svofski.github.io/pretty-8080-assembler/?https://raw.githubusercontent.com/svofski/bazis-bbstro/master/tvnoise.asm

![Screenshot 1](bazis-bbstro.jpg)
