---
name: Zodiac Strip
id: 404
date: 1992
tags:
  - game
  - pron
  - puzzle
  - zx
authors:
  - luppov
---

Игра «угадай-ка число» с развратными девицами. В архиве различные версии, в том числе и ломаные.

![Screenshot 1](ZODSTR11.png)

![Screenshot 2](ZODSTR12.png)

## Файлы

- [ZODIAK.COM](ZODIAK.COM) — упакованный вариант для запуска с `0100h`, 26 880 байт (210 записей CP/M). Загрузчик копирует декомпрессор в `FF50h`, распаковывает поток в память с `0100h` и передаёт управление на `0100h`; результат распаковки — 33 792 байта, побайтово совпадающие с [zodstr1.rom](zodstr1.rom). В начале файла сохранена строка `luppow g.b. 1993`.
- [zodstr1.rom](zodstr1.rom) — образ, 33 792 байта (264 записи CP/M), загружается с `0100h`; начинается с `JMP 6500h`. В текстовой области указаны `dlq wektora-06c 1992`, `adaptirowal: luppow g.b. kirow` и `muzyka: pestow s.e. kirow`.
- [zodstr2.rom](zodstr2.rom) — вариант `zodstr1.rom`, отличающийся одним байтом по файловому смещению `645Ah`: в команде `MVI M,2Ah` по адресу `6559h` значение `2Ah` заменено на `05h`. Эта ячейка (`6724h`) — счётчик, который уменьшается в обработчике `654Dh` и сбрасывается при нуле.
- [zodstr3.rom](zodstr3.rom) — изменённый вариант `zodstr1.rom`: текст в области `6937h–696Fh` заменён на ``ne l`bl` lomak, skazal witalik / perlin, i my soglasilisx.``; по адресу `70B8h` команда `CALL 717Dh` (`CD 7D 71`) заменена на `JMP 711Fh` (`C3 1F 71`), из-за чего пропускается блок `70BBh–70DCh`.
- `zodiac.rom` — образ размером 30 464 байта.
- [zodiac.zip](zodiac.zip) — архив с `zodiac.rom`, `zodstr1.rom`, `zodstr2.rom` и `zodstr3.rom`.
