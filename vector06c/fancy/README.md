---
name: Fancy Gold Album
id: 312
date: 1995
tags:
  - ay
  - demo
  - music
  - zx
authors:
  - first_company
  - kansoft
---

Музыкалка, адаптированная с ZX Spectrum.
Исполняет мелодии группы Fancy.

В меню пять мелодий: Flames of Love, Slice Me Nice, Lady of Ice, After Midnight и Bolero.

![Screenshot 1](fancy.png)

Образ рассчитан на загрузку по адресу `0100h` как COM-программа, а не на прошивку ПЗУ. Загрузчик отключает прерывания, обнуляет порт `10h`, копирует 160 байт (`A0h`) с `0150h` на `FF50h` (распаковщик) и `4B80h` байт с `0200h` на `B380h` (упакованное тело), записывает по `0000h` переход `JMP 0100h` и передаёт управление на `FF50h`.

Распаковщик разворачивает `5A00h` (23 040) байт в `0100h` и запускает программу оттуда; распакованная программа занимает `0100h–5AFFh`. В распакованном виде это Z80-программа с пятью модулями Sound Tracker (метка `SONG BY ST COMPILE`); в данных указано `SOUND TRACKER V3.2 KIROV 07.07.94 BY VICTOR SATTAROV`, в загрузчике — строка `FIRST COMPANY - 95`.
