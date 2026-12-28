---
name: PK2 (File Compressor/Decompressor 1.5)
authors:
  - krupsky
tags:
  - utility
  - packer
date: 1991.11.13
---

PK2 — упаковщик и распаковщик файлов для «Вектора-06Ц» с полноэкранным файловым менеджером. В программе указано: `**** FILE COMPRESSOR/DECOMPRESSOR ** VER 1.5 ** 13.11.91 ****`; в строке подписи — `krupskij w.w. 1991`, телефон `(812)106-35-24`, `~istqkow wl.` и `SP COMPUTER CLUB`. Собственный обработчик консольного вывода преобразует латинские буквы нижнего регистра в кириллицу КОИ8-Р, поэтому в подписи выводятся `КРУПСКИЙ В.В. 1991` и `ЧИСТЯКОВ ВЛ.` Автор — [V. Krupsky](../../authors/krupsky/README.md).

[PK2.COM](PK2.COM) — исполняемый файл для «Вектора-06Ц», 9 216 байт (72 записи CP/M по 128 байт), SHA-256 `e824ad4d43a813ce90e2a0e6348cb2dd73005ed1d4fed1550e0fa5a1834809ea`. Запуск из дисковой системы: `PK2`. Программа обращается к BDOS через `0005h`; при нехватке памяти выводит `NOT ENOUGH MEMORY`.

В файловом менеджере можно отметить файлы и упаковать их в один упакованный файл (архив), распаковать файл, вывести каталог упакованного файла (`PKDIR`) и сменить диск. Встроенная подсказка по клавишам:

```text
<^H>-LEFT    <^D>-RIGHT    <^E>-UP    <^X>-DOWN    <ESC>-EXIT
<SPACE>-MARK FILE                   <C>-COMPRESS MARKED FILES
<D>-DECOMPRESS FILE          <T>-TYPE PKDIR         <L>-CHDRV
```

Стрелки обозначены как `<^H>` (влево), `<^D>` (вправо), `<^E>` (вверх) и `<^X>` (вниз). `<SPACE>` отмечает файл, `C` запускает сжатие отмеченных файлов, `D` — распаковку файла, `T` выводит каталог упакованного файла (`PKDIR`), `L` меняет диск (`CHDRV`), `<ESC>` завершает работу.

Во время работы программа запрашивает имя и диск назначения (`DESTINATION FILE NAME : `, `DESTINATION DRIVE NAME : `, `DRIVE NAME : `), предупреждает о существующем файле (`FILE EXISTS. (O)VERWRITE,(A)BORT,(R)ENAME ?`), сообщает размеры (`BYTES OF INPUT CODE`, `BYTES OF OUTPUT CODE`, `INPUT FILES' SIZE `, `OUTPUT FILE'S SIZE `), проверяет выходной файл (`CHECKING OUTPUT FILE `) и может предложить удалить исходные файлы (`DELETE INPUT FILES (Y/N)? `). Выводятся также `DIRECTORY OF PACKED FILE  `, `COMPRESSED FILE : `, `NEW `, `FILE R/O`, `NO FILES ON `, `NO MARKED FILES`, `ALL FILES (Y/N)?`, `DELETE (Y/N) ?`, `PRESS ANY KEY` и ошибки `DIR FULL`, `FILE NOT FOUND`, `DISK FULL`, `DECODING ERROR`.

См. также [ARC2 (Archiver 1.3)](../arc2/README.md) — более ранний архиватор того же автора.
