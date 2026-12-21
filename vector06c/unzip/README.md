---
name: UNZIP (Распаковщик ZIP)
authors:
  - unknown
tags:
  - utility
  - packer
date: 1990
---

UNZIP — утилита командной строки для CP/M для просмотра и извлечения файлов из ZIP-архивов. В программе указано: `UNZIP  V1.2 - DPG  1990 (PM 4)`.

## Встроенная справка

```text
Usage: UNZIP ZIPFILE[.EXT] [dr:][afname]

 UNZIP ZIPPY         lists the contents of ZIPPY.ZIP
 UNZIP ZIPPY.ZXR     lists the contents of ZIPPY.ZXR
 UNZIP ZIPPY B:      extracts ZIPPY.ZIP to drive B:
 UNZIP ZIPPY *.TXT   extracts all .TXT files in ZIPPY
 UNZIP ZIPPY B:*.TXT as above, but to drive B:
```

Первый аргумент — имя архива (с расширением или без него; в примерах используются `.ZIP` и `.ZXR`). Без второго аргумента программа выводит оглавление архива, с указанием диска и/или маски имени — извлекает выбранные файлы. В таблице оглавления предусмотрены методы сжатия `Stored`, `Shrunk`, `Reduced` и `Imploded`; неподдерживаемый метод помечается `Unknown` и пропускается (`Unknown compression method -- skipping`). При извлечении программа проверяет CRC и сообщает `already exists` / `-- not extracting` для существующего файла.

См. также другие архиваторы для «Вектора-06Ц»: [ARC (Archiver V2.0)](../arc/README.md), [ARC2 (Archiver 1.3)](../arc2/README.md), [XARC/UNXARC](../xarc/README.md).
