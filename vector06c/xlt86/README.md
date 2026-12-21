---
name: XLT86
date: 1981
tags:
  - development
  - utility
require: microdos
authors:
  - digital_research
---

XLT86 — транслятор исходных текстов с языка ассемблера 8080 на язык ассемблера 8086, выпущенный фирмой Digital Research. В начале `XLT86.COM` находится строка `Copyright (C) 1981, Digital Research`, а в оверлее `XLT00.OVL` — `XLT86 Version 1.1 Copyright(c) 1981 Digital Research`.

В программе присутствует таблица мнемоник команд 8080 (`ACI`, `ADC`, `ADD`, `ADI`, `ANA`, `CALL`, `DAD`, `LDA`, `MOV`, `MVI`, `XCHG`, `XTHL` и другие), экранное меню с пунктами `Symbol Setup`, `Setup Blocks`, `Join Blocks`, `List Blocks`, `Translate-86`, а также имена и шаблоны рабочих файлов: `SOURCE`, `OUTPUT`, `LIST`, `TEMP`, `$1.PRN`, `$1.A86`, `$1.$$$`. Сообщения программы включают `Insufficient Memory`, `Invalid I/O List`, `End of Execution`, `Number of Errors:`, `No Source File`, `Bad Flag`, `Invalid Format Item` и `Fatal Error: (see PRN file)`.

## Материалы

- [XLT86.COM](XLT86.COM) — основная программа, 22 016 байт (172 записи CP/M по 128 байт), загружается по адресу `0100h` и обращается к BDOS через вектор `0005h`. SHA-256 `007c23f4eec24c65a43bc5496d6c4f7be94e6d529d8f922a92d29097ba37b076`.
- [XLT00.OVL](XLT00.OVL) — оверлей, 7 808 байт (61 запись CP/M по 128 байт). Содержит строку версии и текст `LIST OF BASIC BLOCKS` с полями `Predecessors`, `Successors`, `Reg's Killed`, `Reg's Used`. SHA-256 `e9b6116de950a20843ba011af6a8a26a551a9b90b13315303626daa877df8997`.
- [XLT01.OVL](XLT01.OVL) — оверлей, 8 832 байта (69 записей CP/M по 128 байт). Содержит таблицу команд 8086 (`MOV`, `ADD`, `SUB`, `CMP`, `JMP`, `CALL`, `RET` и другие) и сообщения об ошибках. SHA-256 `598897dbc6515df124c7d52803899a358aacc09bdf9e0f4f0de1f9a38e0c64ba`.

Основная программа обращается к оверлеям по именам `XLT00` и `XLT01` с расширением `OVL` (в `XLT86.COM` есть строки `XLT00`, `XLT01`, `OVL` и сообщение `OVERLAY,`), поэтому все три файла должны находиться в текущем каталоге CP/M.

## Запуск

XLT86 запускается из CP/M-совместимой ОС (на «Векторе-06Ц» — МикроДОС) командой `XLT86`. Взаимодействие с программой ведётся через текстовое меню: настройка символов (`Symbol Setup`), разметка и объединение базовых блоков (`Setup Blocks`, `Join Blocks`), просмотр списка блоков (`List Blocks`) и собственно трансляция (`Translate-86`). Результатом работы являются файлы с расширениями `.PRN` (листинг) и `.A86` (исходный текст для 8086); временный файл получает расширение `.$$$`.
