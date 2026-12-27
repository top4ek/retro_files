---
name: LU310 (Library Utility 3.10)
authors:
  - gary_novosielski
tags:
  - utility
  - packer
date: 1985.01.01
---

LU310 — библиотечная утилита (Library Utility) для CP/M, работающая с библиотеками `.LBR`: открытие и просмотр каталога, добавление, извлечение, удаление и переименование членов, реорганизация библиотеки. Файлы в таких библиотеках хранятся без сжатия.

В исполняемом файле указаны `Library Utility     Ver:3.10   85-01-01` и `Copyright (c) 1983, 1985 by Gary P. Novosielski`; в конце файла присутствует служебная строка `DISTRIBUTION OBJECT CODE        LU V3 R1 P0     (C) 1985 GPN`. Автор — [Гэри П. Новосиельский](../../authors/gary_novosielski/README.md).

[LU310.COM](LU310.COM) — исполняемый файл CP/M, 20 224 байта (158 записей по 128 байт). Загружается по адресу `0100h` (первая команда — `JMP 0138h`) и обращается к BDOS через `0005h`. Программа требует CP/M 2.0 или более поздней: при старте она запрашивает версию BDOS функцией `0Ch` и при версии ниже 2.0 выводит `Requires CP/M 2.0 or better`. На «Векторе-06Ц» может использоваться под CP/M — [CPM-39](../cpm/39/README.md) или [CPM-59](../cpm/59/README.md).

## Запуск

Из командной строки CP/M:

```text
LU310
```

При нормальном запуске программа выводит:

```text
Library Utility     Ver:3.10   85-01-01
Copyright (c) 1983, 1985 by Gary P. Novosielski
```

Далее выводится подсказка `Enter -H for help.` и приглашение. Операторы вводятся с ведущим дефисом; `-H` выводит встроенную таблицу операторов, `-X` или нажатие CR завершает работу. Библиотека открывается оператором `-O`; если она ещё не открыта, операции с её содержимым сообщают `No library open now--`.

Основные операторы:

- `-O u/d:library` — открыть библиотеку `.LBR`;
- `-L` — вывести каталог библиотеки: таблицу `Name`, `Index`, `Size`, `CRC`, число активных и неиспользуемых секторов, число активных, удалённых и свободных записей;
- `-A u/d:file` — добавить файл в библиотеку (`Adding: %s`);
- `-E u/d:member` — извлечь член библиотеки (`Extracting: %s`);
- `-D member` — удалить член библиотеки (`Deleting: %s`);
- `-N newname=oldmember` — переименовать член библиотеки, например `newname.typ=oldname.typ`;
- `-R` — реорганизовать библиотеку, удалив ранее удалённые записи; используется временный файл `WORK-LBR.$$$`;
- `-B sectors` — задать размер буфера в секторах (допустимо от 1 до 255);
- `-C` — закрыть открытую библиотеку;
- `-U u/d:` — задать пользователя и диск по умолчанию;
- `-X` — выход (CR также завершает программу);
- `-H` — таблица операторов.

При ошибках и конфликтах программа сообщает, в частности, `Bad library name: %s`, `Can't change name; %s %s in library.`, `Can't delete %s; not in library`, `Can't extract %s; not in library`, `File %s is protected`, `CRC error. %s file questionable.`, `Ignoring: %s--Directory Full`, `Ignoring: %s--Already in library`, `Error updating directory: %s`.

## Встроенная справка

```text
   Operator		Operand(s) expected

-A  Add			u/d:file
-B  Buffer size		sectors
-C  Close library
-D  Delete		member
-E  Extract 		u/d:member
-L  List directory
-N  Name change		newname=oldmember
-O  Open		u/d:library
-R  Reorganize
-U  User/Drive default	u/d:
-X  eXit

[User number (u/) and drive letter (d:) are optional]
```

## Справка LU310.HLP

[LU310.HLP](LU310.HLP) — отдельная краткая сводка операторов, приложенная к программе. В коде `LU310.COM` имя `LU310.HLP` или расширение `.HLP` не встречается: в самом исполняемом файле есть встроенная таблица операторов, а `LU310.HLP` служит текстовой справкой. В этом файле оператор справки записан как `-h`, тогда как программа выводит встроенную таблицу по `-H`.

_Полный текст `LU310.HLP` с сохранением формулировок, регистра и пробелов:_

```text


              BRIEF SUMMARY OF LU310 OPERATORS

    -a  add files to library.
    -b  buffer size set.  Normally, need never be used.
    -c  close the open library.  Normally need never be entered.
    -d  delete files from library.
    -e  extract file(s) from library.
    -h  help table of these commands
    -l  list directory of files.
    -n  name a  member.  Renames, example: newname.typ=oldname.typ
    -o  open a library.
    -r  reorganize  library, eliminate previously deleted files.
    -u  user/drive default.
    -x  eXit program.

    CR  also exits the program
```

_В оригинальном файле перед заголовком идут две пустые строки (первая начинается дополнительным CR `0Dh`, затем CR LF, далее ещё одна пустая строка с CR LF); после последней строки без CR/LF до размера 640 байт (5 записей CP/M по 128 байт) идут 41 байт `1Ah`. Точные байты сохранены в [LU310.HLP](LU310.HLP) и в архиве [original.7z](original.7z)._

## Материалы

- [LU310.COM](LU310.COM) — исполняемый файл CP/M, 20 224 байта, SHA-256 `ba39c7d1cc826c41398690f5825625c185909edc12232fdad75b0e2adcd1ba4e`.
- [LU310.HLP](LU310.HLP) — текстовая справка, 640 байт, SHA-256 `381d49cb5f5caa807a50a52c3854e14587b98fff6c0a768d92e37943575f3ad2`.
- [original.7z](original.7z) — архив с неизменённым оригинальным файлом `LU310.HLP` (640 байт).

## См. также

- [DELBR](../delbr/README.md) — утилита для извлечения всех файлов из библиотек LBR.
- [CPM-39](../cpm/39/README.md), [CPM-59](../cpm/59/README.md) — CP/M для «Вектора-06Ц».
- Другие архиваторы: [ARC](../arc/README.md), [ARC2](../arc2/README.md), [XARC/UNXARC](../xarc/README.md), [UNZIP](../unzip/README.md).
