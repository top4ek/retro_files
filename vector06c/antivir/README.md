---
name: ANTI-VIRUS UTILITY (ANTIVIR)
tags:
  - utility
  - virus
authors:
  - kalashnikov
  - samarin_i
require:
  - microdos
---

`ANTIVIR.COM` — антивирусная утилита для «Вектора-06Ц» под управлением МикроДОС 3.1. В распакованной части программы указаны название и подписи:

```text
ANTI-VIRUS UTILITY
V1.0
DIAGNOSTICS AND DESINFECTION
PROGRAM: KALASHNIKOV B.O. HELP: SAMARIN I.JU.
193015, S.PETERBURG, (C)1993
```

Программа предназначена для диагностики и обезвреживания вируса `VIRUS-535`; в сообщениях предусмотрены также случай `VIRUS-535 IN PACKED FILE, PROBABLY !` и сообщение `NEW VIRUS OR FILE DESTROYED`. Строка `SORRY, THIS PROGRAM FOR MICRODOS V.3.1, ONLY !!!` указывает на требование МикроДОС 3.1.

Исполняемый файл самораспаковывающийся: его загрузчик содержит подпись `CODING BY SAMARIN I.JU.` и перемещает/распаковывает образ в памяти; после распаковки в памяти доступны строки интерфейса и сообщений программы.

## Вызов и режимы

В самой программе указан формат вызова:

```text
FORMAT:      [V:]ANTIVIR [V1]:FILENAME.EXT [KEY]
USE CHARS:   "?","*"   AND KEYS:  "B","O","S"
```

Предусмотрены режимы тестирования `(B)RIEF` и `(F)ULL` (`TESTING REGIME, PLEASE ! (B)RIEF, (F)ULL ?`). При обнаружении вируса выводится сообщение `VIRUS-535 !!!` и запрос `DESINFECT ? (Y/N)`; для упакованного файла предусмотрен выбор `(B)ACKUP`, `(O)VERWRITE`, `(S)KIP`. В сообщениях также присутствуют `VIRUS NOT DETECTED`, `OK: FILE DESINFECTED`, `ATTEMPT TO DESINFECT` и строки отчёта `DIAGNOSTICS AND DESINFECTION RESULTS:`, `SOURCE FILES:`, `DESINFECTED:`, `REMAIN BAD:`, `REMAIN BAD, PROBABLY:`.

При ошибках предусмотрены сообщения `FILE NOT FOUND`, `FILE IS TOO LONG`, `SORRY, CAN NOT DESINFECT - SKIP`, `BAK-FILE EXISTS - SKIP`, `DIRECTORY FULL - SKIP`, `DISK FULL - SKIP`.
