---
name: MBOT
tags:
  - boot
  - loader
  - disk
  - hdd
authors:
  - unknown
require:
  - microdos
---

MBOT — загрузочное меню для «Вектора-06Ц» под МикроДОС. Оно читает файл [MBOOT.INI](MBOOT.INI) со списком программ и запускает выбранную. В коде указана версия `v 24.08.2020`.

В состав входит загрузочная часть МикроДОС 3.1m03 с БСВВ версии Т-72h. Сообщения программы записаны в КОИ-8: `Disc NOT found`, `Error Read HDD`, `File NOT found`, `mboot.ini NOT found`.

## Файлы

- [MBOT.COM](MBOT.COM) — программа.
- [MBOOT.INI](MBOOT.INI) — пример конфигурации.

## MBOOT.INI

Файл содержит две числовые строки, затем имена COM-файлов:

```text
9
6
T72-HL.COM
OST34-94.COM
TEXTOED.COM
RDS3081.COM
MBOT.COM
RDS.COM
FH51-LBA.COM
```

Перечисленные в примере файлы в карточку не входят.
