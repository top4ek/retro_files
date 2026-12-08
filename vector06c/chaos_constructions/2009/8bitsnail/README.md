---
name: 8 Bit Snail
id: 767
date: 2009
tags:
  - ay
  - demo
authors:
  - svo
youtube:
  - http://www.youtube.com/watch?v=7Z0dsZUAyd0
---

8 Bit Snail — Fast Intro, показана на фестивале Chaos Constructions 2009.
4-е место в конкурсе ZX/Oldskool Demo.

Музыка: Flash In Paradise/Prog Master ([http://zxtunes.com/author.php?id=584](http://zxtunes.com/author.php?id=584))

На CC09 была показана версия, которая работала только на [Векторе-06ц](../../../v06c_leaflet).
В настоящем архиве две обновленные версии, обе работают на настоящем Векторе-06ц и эмуляторах.
Для работы версии со звуком требуется квазидиск.

8 Bit Snail на pouet.net: [http://pouet.net/prod.php?which=53805](http://pouet.net/prod.php?which=53805) и DemoZoo: [https://demozoo.org/productions/55228/](https://demozoo.org/productions/55228/)

## Устройство файлов

Оба `.COM` — самопакующиеся программы. Их первые 305 байт (смещения `0x000`–`0x130`) совпадают: это загрузчик, который переносит блок памяти на `0x4000` и передаёт управление распаковщику DeEXO. Распаковщик восстанавливает программу с адреса `0x0100` и возвращает управление туда же.

В `8snail.com` распаковывается 12 191 байт, в `s8snail.com` — 7 666 байт. Сжатый поток в обоих файлах начинается со смещения `0x131` и заканчивается последним байтом; распаковщик останавливается сразу после него.

![Screenshot 1](8snail.png)
