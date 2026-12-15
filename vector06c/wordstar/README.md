---
name: MicroPro WordStar 3.00
tags:
  - development
  - editor
  - text
authors:
  - micropro
---

WordStar — экранный текстовый процессор фирмы [MicroPro International Corporation](../../authors/micropro/) для CP/M. Данный комплект содержит русифицированный вариант WordStar 3.00. Русские строки интерфейса и подсказок записаны в 7-битной кодировке КОИ-7: например, `m` соответствует букве «М», `w` — «В», `q` — «Я», `x` — «Ь», `~` — «Ч», `{` — «Ш», `}` — «Щ», `` ` `` — «Ю».

В исполняемом файле указаны строки `COPYRIGHT (C) 1981  MICROPRO INTERNATIONAL CORPORATION` и `MICROPRO WORDSTAR  RELEASE 3.00  SERIAL # WG1798NP`.

## Файлы

- [WSR.COM](WSR.COM) — исполняемый файл CP/M, 16 128 байт; загрузка с адреса `0100h`, вход `0100h` (`JMP 2D08h`). В файле по смещениям `02E7h`–`0316h` расположены имена в формате FCB CP/M: `WSR     COM`, `WSRMSGS OVR`, `WSROVLY1OVR`, `MAILMRGEOVR`.
- [WSRMSGS.OVR](WSRMSGS.OVR) — файл сообщений и меню, 28 672 байта. В заголовке — строка `WordStar 3.00 Message Texts`; тексты меню и подсказок русифицированы и записаны в КОИ-7.
- [WSROVLY1.OVR](WSROVLY1.OVR) — оверлей № 1, 34 048 байт. В заголовке указаны `COPYRIGHT (C) 1981, MICROPRO INTERNATIONAL, SAN RAFAEL, CALIFORNIA, USA. ALL RIGHTS RESERVED.`, `WordStar release 3.00 overlay file number 1.` и `overlays for no-file commands and editing`; подсказки записаны в КОИ-7.
- [MAILMRGE.OVR](MAILMRGE.OVR) — оверлей № 2 для MailMerge, 8 192 байта. В заголовке указаны `COPYRIGHT (C) 1981, MICROPRO INTERNATIONAL, SAN RAFAEL, CALIFORNIA, USA.`, `SERIAL NUMBER MV6841GG`, `ALL RIGHTS RESERVED.`, `WordStar release 3.00 overlay file number 2.` и `Overlays for MailMerge.`.

`WSR.COM` ссылается на `WSRMSGS.OVR`, `WSROVLY1.OVR` и `MAILMRGE.OVR` по именам в формате FCB без номера диска. Запуск — командой `WSR` из CP/M; оверлеи должны быть доступны на диске, откуда работает программа.

![Стартовый экран WordStar](wsr.png)

## См. также

- [MicroPro WordMaster 1.07A](../wordmaster/README.md) — предшественник WordStar.

По разделу History в [описании формата WordStar (FDD000552)](https://www.loc.gov/preservation/digital/formats/fdd/fdd000552.shtml) Library of Congress, Роб Барнаби (Rob Barnaby) первоначально создал текстовый процессор WordMaster в 1976 году; при участии программиста Джима Фокса (Jim Fox) в программе появились dot-команды, два режима интерфейса, печать и форматирование, и на этой основе была создана первая версия WordStar для CP/M. WordMaster 1.07A и WordStar 3.00 — разные выпуски; их совместимость не установлена.
