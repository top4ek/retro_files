---
name: CRC 1.1 (File CRC Check Utility)
date: 1982.05.21
tags:
  - utility
  - disk
authors:
  - petersen
  - swan
  - alspa
---

CRC — утилита CP/M для подсчёта контрольных сумм (CRC) файлов и проверки целостности при переносе данных. В [CRC.COM](CRC.COM) (2048 байт) записано:

```text
CRCK 4.2B BY KEITH PETERSEN W8SDZ
modified and called CRC 1.1 by W.Swan, Alspa Computer, Inc. 05/21/82
```

При запуске программа выводит строку `CRC:  File CRC Check Utility  v1.1`. Оригинальная утилита CRCK 4.2B принадлежит [Keith Petersen (W8SDZ)](../../authors/petersen/README.md); данная модификация выполнена [W. Swan](../../authors/swan/README.md) ([Alspa Computer, Inc.](../../authors/alspa/README.md)) и названа CRC 1.1, в файле указана дата 21.05.1982 (в американской записи 05/21/82). В справке программа сообщает: `CRC is unsupported software in the public domain.`

## Запуск и ключи

[CRC.COM](CRC.COM) — исполняемый файл CP/M-80 размером 2048 байт (16 записей по 128 байт), загружается по адресу `0100h`; первая команда — `JMP 016Dh`. Программа обращается к стандартным функциям BDOS через `0005h` и не использует Z80-команды. Запускается из командной строки CP/M; на «Векторе-06Ц» может использоваться под [CP/M](../cpm/README.md), а в [описании МикроДОС и программ комплекта «Спейс-Гепард» (Омск)](../fdd/omsk/README.md#программы-комплекта) `CRC.COM` названа среди программ комплекта.

Формат командной строки:

```text
CRC [[d:]fname [F,S,D]]
```

- `d:` — необязательное имя диска;
- `fname` — имя файла или маска (`D.COM`, `*.*` и т. п.);
- `F` — создать на диске файл `CRC.CRC` с результатами;
- `S` — выводить только системные (System) файлы;
- `D` — выводить только несистемные (Dir) файлы.

Файлы с расширениями `.$$$` и `.CRC` в список не включаются. Без имени файла программа подставляет маску из вопросительных знаков и после печати справки обрабатывает все файлы текущего диска. Если ни один файл не выбран, выводится `File Not Found` и работа завершается.

## Формат вывода

Для каждого файла печатается имя (8 знаков), расширение (3 знака) и 16-битное значение CRC в виде четырёх шестнадцатеричных цифр; записи разделяются `|`, по четыре в строке. В конце выводится 16-битная сумма всех значений:

```text
XXXXXXXX XXX HHHH | XXXXXXXX XXX HHHH | XXXXXXXX XXX HHHH | XXXXXXXX XXX HHHH
...
Sum of Listed CRCs = HHHH
```

С ключом `F` те же результаты записываются в файл `CRC.CRC` (через временный файл `CRC.$$$`, который переименовывается в `CRC.CRC`; старый `CRC.CRC` при успешном завершении заменяется). При ошибках программа сообщает `++OPEN FAILED++`, `++FILE READ ERROR++`, `DISK FULL: CRCFILE`, `NO DIR SPACE: CRCFILE`, `CANNOT CLOSE CRCFILE` и завершается сообщением `++ABORTED++`; при ключе `F` временный файл удаляется.

CRC вычисляется 16-битным сдвиговым регистром с начальным значением 0: для каждого байта файла регистр сдвигается влево на 1 бит, к младшему байту прибавляется значение байта по модулю 256 (без переноса в старший байт), а если сдвиг вытолкнул старший бит, к старшему байту применяется XOR с `A0h`, к младшему — XOR с `97h`. В справке этот расчёт назван CRC по стандартному полиному CCITT.

## Встроенная справка

Текст, выводимый при запуске без имени файла:

```text
    CRC reads the specified CP/M files, computes a Cyclic Redundancy
Check (CRC) number based on the CCITT standard polynomial, and lists
each filename with its CRC. This can help verify file transfers.
CRC is unsupported software in the public domain.

Command Format: CRC [[d:]fname [F,S,D]]
	d:)	optional drive specification
	fname)	any ambiguous filename (D.COM, *.*, etc)
	F)	create a disk File CRC.CRC
	S)	list System files only.
	D)	list Dir (i.e. non-System) files only.
Files with .$$$ or .CRC attributes are not listed.
```

## Материалы

- [CRC.COM](CRC.COM) — исполняемый файл CP/M, 2048 байт, SHA-256 `43aac5ea3b7ec3d6a6d9051b5ff1715e1cb991821a1d1f26379b4fe170ada0a8`.

## См. также

- [CP/M](../cpm/README.md) — CP/M для «Вектора-06Ц»: [CPM-39](../cpm/39/README.md), [CPM-59](../cpm/59/README.md).
- [МикроДОС](../microdos/README.md) — операционная система, в документации комплекта которой упоминается CRC.COM; см. [описание МикроДОС и программ комплекта (Омск)](../fdd/omsk/README.md#программы-комплекта).
