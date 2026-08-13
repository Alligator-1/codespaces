program fpc_test;
{$mode objfpc}{$H+}

uses
  dl; // Модуль для работы с динамическими библиотеками в Linux

type
  TCauseExceptionProc = procedure(); cdecl; // cdecl важен для совместимости с C++

var
  LibHandle: Pointer;
  causeException: TCauseExceptionProc;

begin
  WriteLn('Загрузка библиотеки libcrash.so...');
  // Загружаем библиотеку из текущей папки
  LibHandle := dlopen('./libcrash.so', RTLD_LAZY);
  
  if LibHandle = nil then
  begin
    WriteLn('Ошибка загрузки: ', dlerror);
    Halt(1);
  end;

  WriteLn('Поиск функции causeException...');
  // Ищем адрес функции
  causeException := TCauseExceptionProc(dlsym(LibHandle, 'causeException'));
  
  if causeException = nil then
  begin
    WriteLn('Функция не найдена: ', dlerror);
    dlclose(LibHandle);
    Halt(1);
  end;

  WriteLn('Вызов функции... Сейчас программа аварийно завершится (Aborted).');
  
  // Вызов функции, которая выбросит C++ Exception
  try
    causeException();
  except
    WriteLn('Перехвачено');
  end;

  // Этот код не выполнится
  dlclose(LibHandle);
  WriteLn('Готово.');
end.
