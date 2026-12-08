---
name: Адскок
id: 31
date: 1990
tags:
  - arcade
  - game
  - joystick_p
  - joystick_s
authors:
  - lebedev
youtube:
  - http://www.youtube.com/watch?v=fMZgVUnpu5U
controls:
  rows:
    - [~, ~, "rus"]
    - ["left", "enter", "right"]
---

[Spy's Demise](../sdemise) в веселом аду.

![Screenshot 1](adskok1.png)
![Screenshot 2](adskok2.png)

## Файлы

- `ADSKOK.COM` — упакованный самораспаковывающийся вариант для запуска с `0100h`; после старта перестраивается на `0000h`.
- `ADSKOK.C01`, `ADSKOK.ROM`, `ADSKOK#.ROM`, `ADSKOK_.ROM`, `adskok_jps.rom`, `adskokim.rom`, `adskokin.rom` — другие варианты образа игры, уже находившиеся в карточке.

## Упакованная копия

`ADSKOK.COM` — модуль упаковщика, по признакам относящегося к семейству Pack-1: в шапке стоят подпись `DISK`, строка `b.p.sme{now 1992` и реклама упаковщика по адресу «446430, Самарская обл., г. Отрадный, главпочтамт, до востребования» (см. [обзор упаковщиков](../obz_upak) и [Copy pack 1](../copy/pack1)). При загрузке с `0100h` модуль перестраивает себя на `0000h` и выходит на титульный экран. На экране указаны «П/О НЕФТЕМАШ», «НТТМ РИТМ», «АДСКОК», «ПРОГРАММА И ГРАФИКА — ЛЕБЕДЕВ А.З.» и «400120 ВОЛГОГРАД А/Я 2835».
