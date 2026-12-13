---
name: ARC (Archiver V2.0)
authors:
  - unknown
tags:
  - utility
  - packer
date: 1991
require: microdos
---

Архиватор для «Вектора-06Ц» под МикроДОС. В программе указано: `Archiver V2.0  Copyright (C) 1991 by Goldsoft`.

[ARC.COM](ARC.COM) — исполняемый файл архиватора. Запуск из дисковой системы: `ARC`.

## Встроенная справка

```text
 Use command:
ARC Archive [/P:Password] Switch [File1,File2...]

 Use switches:
/A - add file(s) to archive	/E - extract file(s)
/L - view list of archive	/C - extract to screen
/D - delete module(s)
```

`Archive` — имя архива; `/P:` задаёт пароль. Ключи `/A`, `/E`, `/L`, `/C` и `/D` добавляют файлы в архив, извлекают их, показывают список архива, выводят файл на экран и удаляют модуль соответственно.

В программе перечислены методы сжатия `stor`, `pack`, `squeez`, `crunch` и `squash`. При добавлении она сообщает `Creating` или `Updating`, при извлечении — `Unarcing`; существующий файл перезаписывается только после запроса `File ... exist. Overwrite (Y/N)?`.
