unit uLoggerEx;

interface

uses
	ComServ, uLoggerConst;

type
  //ILogger = interface(IUnknown)
  //['{91EC02B6-4B15-49F0-88F9-5A5D1816073B}']
  //  procedure log(level: TLogLevel; const className, message: String); stdcall;
  //  procedure fatal(const className, message: String); stdcall;
  //  procedure error(const className, message: String); stdcall;
  //  procedure warn(const className, message: String); stdcall;
  //  procedure info(const className, message: String); stdcall;
  //  procedure debug(const className, message: String); stdcall;
  //  procedure trace(const className, message: String); stdcall;
  //end;

  vf_LOG            = procedure(level: TLogLevel; const className, message: String); stdcall;
  vf_LLOG           = procedure(                  const className, message: String); stdcall;
  vf_PRINTF         = procedure(level: TLogLevel; const className; fmt: String); cdecl varargs;
  PLoggerVtbl = ^TLoggerVtbl;
  TLoggerVtbl = Record
    _log    : vf_LOG;
    _fatal  : vf_LLOG;
    _error  : vf_LLOG;
    _warn   : vf_LLOG;
    _info   : vf_LLOG;
    _debug  : vf_LLOG;
    _trace  : vf_LLOG;
    _printf : vf_PRINTF;
  end;

  PLogger = ^TLogger;
  TLogger = Record
    vtbl: PLoggerVtbl;
  end;

const
  LOGGERRDLL = '..\dll\Logger.R.dll';
  LOGGERDLL  = '..\dll\logger.dll';

  procedure SetPropertyConfigure(const conf: String); stdcall; external LOGGERRDLL name 'SetPropertyConfigure';
  procedure _log(const level: TLogLevel; const className, msg: String); stdcall; external LOGGERRDLL name 'log';
  procedure _fatal(const className, msg: String); stdcall; external LOGGERRDLL name 'fatal';
  procedure _error(const className, msg: pChar); stdcall; external LOGGERRDLL name 'error';
  procedure _warn (const className, msg: pChar); stdcall; external LOGGERRDLL name 'warn';
  procedure _info (const className, msg: pChar); stdcall; external LOGGERRDLL name 'info';
  procedure _debug(const className, msg: pChar); stdcall; external LOGGERRDLL name 'debug';
  procedure _trace(const className, msg: String); stdcall; external LOGGERRDLL name 'trace';

  procedure _fmf_fatal                     (const className, fmt: String); cdecl varargs; external LOGGERRDLL name 'fmf_fatal';
  procedure _fmf_warn                      (const className, fmt: String); cdecl varargs; external LOGGERRDLL name 'fmf_warn';
  procedure _fmf_info                      (const className, fmt: String); cdecl varargs; external LOGGERRDLL name 'fmf_info';
  procedure _fmf_debug                     (const className, fmt: String); cdecl varargs; external LOGGERRDLL name 'fmf_debug';
  procedure _fmf_trace                     (const className, fmt: String); cdecl varargs; external LOGGERRDLL name 'fmf_trace';
  procedure _printf(const level: TLogLevel; const className, fmt: String); cdecl varargs; external LOGGERRDLL name 'printf';


procedure LoggerInitialize(const aModulePath: pChar);
procedure LoggerFinalization;
procedure LogWrite(const logLevel: TLogLevel; const logClassName, logMessage: String);

const
  CRLF    = #13#10;
  ILogger = '{91EC02B6-4B15-49F0-88F9-5A5D1816073B}';
var
  Logger:PLoggerVtbl = NIl;


implementation

uses
  Windows, SysUtils;

function GetLogger(const IID: TGUID; out Obj): HResult; stdcall; external LOGGERRDLL name 'GetClassObject';

procedure LoggerInitialize(const aModulePath: pChar);
var
  hr : HResult;
  Log:PLogger;
begin
  //MyGuid0 := StringToGUID(ILogger);
  //IsEqualGUID
  Log := NIl;
  hr := GetLogger(StringToGUID(ILogger), Log);
  if ((hr = S_OK) and (Log <> NIl)) then Logger := Log^.vtbl;
end;

procedure LoggerFinalization;
begin
  Logger := Nil;
end;

procedure LogWrite(const logLevel: TLogLevel; const logClassName, logMessage: String);
begin
  if Logger <> Nil then
    Logger^._log(logLevel, logClassName, logMessage);
end;

Initialization;

finalization;
  if (Logger <> Nil) then Logger := Nil;

end.




