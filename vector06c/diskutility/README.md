---
name: Disk Utility 7.5
tags:
  - development
  - editor
  - fdd
date: 23.01.1981
authors:
  - unknown
---

Disk Utility — дисковая утилита для CP/M. Представленная универсальная версия 7.5 позволяет просматривать и изменять содержимое секторов, искать данные и файлы, показывать параметры диска и карту распределения. В программе указана дата 23 января 1981 года.

Для запуска используется [DU.COM](DU.COM). Команда `?` показывает встроенную справку, `X` завершает программу. Команда `W` записывает текущий сектор на диск: изменения могут повредить данные, поэтому работать следует с копией носителя.

Ниже приведён весь текст сохранившейся отдельной справки DU.HLP; она содержит только начало перечня команд. [Оригинальный файл](original.7z) сохранён без изменений.

## DU.HLP

```text
OPERANDS IN BRACKETS [...] ARE OPTIONAL
NOMERIC VALUES:"N" ARE DECIMAL: "X" HEX
+[N]     STEP IN [N] SECTORS
-[N]     STEP OUT [N] SECTORS
  #      PRINT DISK PARAMETERS FOR CURR DRIVE
=XXX     SEARCH FOR ASCII XXX FROM CURR SECTOR
         CAUTION: UPPER/LOWER CASE MATTERS
         USE <XX> FOR HEX:
         TO FIND "IN0" USE: #<DB><0> OR
         "<TAB>H,0<GR><LF>"USE: #<9>H,0<D><A>"
 <       SAVE CURRENT SECTOR IN TO MEM BUFF
 >       RESTORE SAVED SECTOR
 ?       GIVE HELP
A[FF,TT] ASCII DUMP
C        CHANGE
         CHADDR,BYTE,BYTE ...<HEX>
```
