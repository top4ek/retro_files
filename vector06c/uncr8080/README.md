---
name: UNCR8080 (8080 GEL Uncruncher v2.0)
authors:
  - steven_greenberg
tags:
  - utility
  - packer
date: 1986
---

UNCR8080 — утилита командной строки для CP/M, распаковывающая файлы, сжатые упаковщиком GEL CRUNCH («crunched» files). Это версия `UNCRunch` v2.0 для процессоров 8080/8085: в документации она рекомендована только для машин, **не** использующих Z-80, поскольку крупнее и медленнее стандартной `UNCR.COM` v2.0 из библиотеки `CRUNCH20.LBR`. Выпуск назван предварительным; парный упаковщик `CRUNCH80` к нему ещё не прилагался.

В программе указано: `8080 GEL Uncruncher v2.0` и `Copyright (c) Steven Greenberg 9/15/86  201-670-8724. May be reproduced for non-profit use only.` Документ библиотеки озаглавлен `UNCR8020` и подписан Steven Greenberg 17 сентября 1986 г. Автор — [Стивен Гринберг](../../authors/steven_greenberg/README.md).

## Материалы

- [UNCR8080.COM](UNCR8080.COM) — исполняемый файл CP/M, 4 037 байт, SHA-256 `c7e2fa6b7d44f868804aa0ff310f4fbae2a035e20d897e827d662b9aa2488626`. Загружается по адресу `0100h` (первая команда — `JMP 0167h`), вызывает BDOS через `0005h`. Имя `UNCR8080.COM` соответствует файлу на дискетах; сама программа в строке справки называет себя `UNCR`, а документ — `UNCR80.COM`.
- [original.7z](original.7z) — исходный документ `UNCR8080.DOC`: 896 байт, ASCII, 7 записей CP/M по 128 байт с хвостом `1Ah`, без изменений.

## Запуск

Из командной строки CP/M-совместимой ОС (на «Векторе-06Ц» — из МикроДОС):

```text
UNCR8080 [d:]<afn> [d:]
```

`afn` — имя или шаблон имени сжатых файлов; программа ищет совпадения через BDOS и обрабатывает все найденные файлы (до 127; при большем числе выводит `Too many files`). Первый `[d:]` задаёт диск исходных файлов, второй, необязательный, — диск назначения. Имя распакованного файла берётся из заголовка сжатого файла. Если файл назначения уже существует, выводится запрос `Destination file exists. Overwrite it? (Y/N):`.

Допустимые ключи:

- `/Q` — подавляет вывод таблицы статистики;
- `/V` — выводит таблицу (`in`, `out`, `rat`, `ca`, `cr`); она же выводится по умолчанию;
- `/C` — перед обработкой каждого файла запрашивает подтверждение `Do it? (Y/N):`.

Строка справки самой программы:

```text
Usage:  UNCR  [d:]<afn>  [d:]  [/Q | /V | /C]
```

Среди сообщений программы: `Checksum error detected`, `Not a Crunched File`, `Invalid Crunched File`, `File requires newer program revision`, `Stack Overflow`, `Input file not found`, `Output error`, `Too many files`, `Not enough memory`, `Unexpected EOF`.

## Совместимость

- Процессор: КР580ВМ80А и другие 8080/8085-совместимые; для Z-80 предусмотрена отдельная, более компактная и быстрая `UNCR.COM` v2.0.
- ОС: CP/M-совместимая БДОС. При старте программа проверяет старший байт адреса входа BDOS по адресу `0007h`: он должен быть не меньше `94h`, иначе выводится `Not enough memory`. Это требует не менее `9300h` байт памяти от `0100h` до адреса BDOS.
- Версия БДОС определяется функцией `0Ch`; если она выше `2Fh`, программа использует функцию `2Ch` (44, установка числа секторов при блочном обмене), иначе читает и пишет по одной записи.

Без аргументов программа сразу выводит строку `Usage:`; при отсутствии подходящих файлов выводит `8080 GEL Uncruncher v2.0` и `Input file not found`.

## Документ библиотеки UNCR8020

_Полный текст `UNCR8080.DOC`; искусственные переносы строк объединены в абзацы, формулировки и написание оригинала сохранены._

```text
UNCR8020

This library contains UNCR80.COM, v2.0. This is an 8080 / 8085 version of
the UNCRunch utility, and is recommended only for use on machines NOT
running a Z-80 processor (it is both larger and slower than the standard
UNCR.COM, v2.0, available from the library CRUNCH20.LBR). This is a
"preliminary" release, and as such does not yet include a corresponding
CRUNCH80 program. Meanwhile, this program makes will fill the gap to make
"crunched" files available to all.

Usage of this program is identical to the standard version. Basically,
just type UNCR80 <filename>. For additional documentation, refer to
CRUNCH20.LBR.

- Steven Greenberg
17 Sept. 1986
```

## См. также

Другие архиваторы и распаковщики для «Вектора-06Ц»: [ARC (Archiver V2.0)](../arc/README.md), [ARC2 (Archiver 1.3)](../arc2/README.md), [XARC/UNXARC](../xarc/README.md), [UNZIP](../unzip/README.md).
