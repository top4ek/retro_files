---
name: "Simon's Cat: Santa Claws"
date: 2018
tags:
  - demo
authors:
  - ivagor
require: microdos
---

Серия `012` «Simon's Cat» — «Santa Claws» — для «Вектора-06Ц» под МикроДОС. В заголовке программы указаны название, разрешение `256x176` и автор: `Ivan Gorodetsky, Ufa, 2018`.

Программа выводит загрузочный экран, открывает файл `SIMON012.DAT` на текущем диске и проигрывает из него видео.

## Файлы

- [SIMON02.COM](SIMON02.COM) — загрузчик и проигрыватель, 896 байт.
- [SIMQD012.COM](SIMQD012.COM) — вариант загрузчика, 896 байт. Дополнительно выводит строку `Files on quasidisk will be lost!`; при инициализации записывает в порт `10h` значение `23h` вместо `00h`.
- [SIMON012.DAT](SIMON012.DAT) — видеоданные, 184 576 байт. Файл должен быть доступен программе под этим именем.

## Запуск

Запустите `SIMON02` или `SIMQD012` из командной строки МикроДОС. Файл `SIMON012.DAT` должен находиться на текущем диске.

Экранные сообщения программы:

```text
Simons cat 012 - Santa Claws
256x176
Ivan Gorodetsky, Ufa, 2018
RUS/LAT (RCtrl) - exit to DOS
US      (LCtrl) - restart player
Loading video data...
```

В варианте `SIMQD012.COM` после строки `Loading video data...` добавляется `Files on quasidisk will be lost!`.

Управление: `RUS/LAT` (правый `Ctrl`) — выход в DOS, `US` (левый `Ctrl`) — перезапуск проигрывателя.

![Экран загрузки](santa_claws.png)

Другая серия того же автора для «голого» «Вектора-06Ц»: [Simon Cat — Cat-man-do](../simon_cat/README.md).
