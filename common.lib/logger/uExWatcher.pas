unit uExWatcher;

interface

uses
  Windows, SysUtils, Classes, Contnrs;

type
  PEXCEPTION_POINTERS = ^EXCEPTION_POINTERS;
  EXCEPTION_POINTERS = RECORD
    ExceptionRecord: PExceptionRecord;
    ContextRecord: PContext;
  end;

  PMINIDUMP_EXCEPTION_INFORMATION = ^MINIDUMP_EXCEPTION_INFORMATION;
  MINIDUMP_EXCEPTION_INFORMATION = RECORD
    ThreadId: DWORD;
    ExceptionPointers: PEXCEPTION_POINTERS;
    ClientPointers: Boolean;
  end;

  function MiniDumpWriteDump(hProcess: THANDLE; ProcessId: DWORD; hFile: THANDLE; DumpType: DWORD; ExceptionParam:PMINIDUMP_EXCEPTION_INFORMATION; UserStreamParam, CallbackParam: Pointer): Boolean; stdcall;
  procedure TclDelphiExceptionHook();
  procedure TclExceptionHook();

implementation

uses
  Forms, uLogger;

type
  PExcFrame = ^TExcFrame; //from system.pas
  TExcFrame = record
    next: PExcFrame;
    desc: Pointer;
    hEBP: Pointer;
    case Integer of
    0:  ( );
    1:  ( ConstructedObject: Pointer );
    2:  ( SelfOfMethod: Pointer );
  end;

  PclExcFrame = ^TclExcFrame;
  TclExcFrame = record
    next: PclExcFrame;
    desc: Pointer;
    safe_place: Pointer;
    safe_ebp: DWORD;
  end;

  TclExceptionHooker = class
  public
    class procedure clSetDelphiExceptionHandler();
    class procedure clSetOwnExceptionHandler();
    class procedure clPatchOnExceptionHandler();
    class procedure clPatchHandleAnyExceptionHandler();
    class procedure clPatchMainExceptionHandler();
    class procedure clPatchSafeCallExceptionHandler(); safecall;
    class function clGetExceptionHandler(ExcFrame: TExcFrame): Pointer;
    class function clGetTopExceptionHandler(): Pointer;
    class function clGetFirstDelphiExcepionHandler(): Pointer;
    class procedure clExtractOldHandler(pProc: Pointer; pProcCode: Pointer);
    class procedure clWriteNewHandler(pProc: Pointer; pNewProc: Pointer);
  end;


const
  cUnwinding          = 2;
  cUnwindingForExit   = 4;
  cUnwindInProgress   = cUnwinding or cUnwindingForExit;
  cDelphiException    = $0EEDFADE;
  cDelphiReRaise      = $0EEDFADF;


const
  MaxStackDepth = 99;

const
  cDbgHelpDll = 'dbghelp.dll';


  function MiniDumpWriteDump(hProcess: THANDLE; ProcessId: DWORD; hFile: THANDLE; DumpType: DWORD; ExceptionParam: PMINIDUMP_EXCEPTION_INFORMATION; UserStreamParam, CallbackParam: Pointer): Boolean; stdcall; external cDbgHelpDll;

{ system.pas }

function GetTempDir(): string;
var
  TempDir: array[0..MAX_PATH] of Char;
begin
  Result := '';
  if GetTempPath(MAX_PATH, TempDir) <> 0 then
  begin
    Result := string(TempDir);
    if Result[Length(Result)] <> '\' then
      Result := Result + '\';
  end;
end;

function CreateTempFile(): String;
var
  TempFileName: Array[0..MAX_PATH-1] of char;
begin
  Result := '';
  if GetTempFileName(pChar(GetTempDir), '~', 0, TempFileName) <> 0 then
  begin
    Result := TempFileName;
  end;
end;

procedure clExWatcherProcImpl(ExcContext: PContext; ExcRecord: PExceptionRecord); stdcall;
var
  DumpFileName: String;
  hDump: THANDLE;
  pep: EXCEPTION_POINTERS;
  mdei: MINIDUMP_EXCEPTION_INFORMATION;

  ps: pChar;
  DirTmp: String;//: array[0..511] of char;
  CurrentDir: String;
begin
  if (ExcRecord^.ExceptionFlags and cUnwindInProgress = 0) then
  begin
    CurrentDir := ExtractFileDir(GetCurrentDir()) + '\logs\dumps';
    ps := pChar(CurrentDir);
    if DirectoryExists(CurrentDir) = False then while(ps <> Nil) do begin
      ps := StrScan(ps, '\');
      if (ps <> Nil) then begin
        Inc(ps);
        DirTmp := Copy(CurrentDir, 0, DWORD(ps) - DWORD(CurrentDir));
        //StrLCopy(@DirBuf[0], pChar(CurrentDir), DWORD(ps) - DWORD(CurrentDir));
        if DirectoryExists(DirTmp) = False then begin
          CreateDir(DirTmp);
        end;
      end;
    end;
    if DirectoryExists(CurrentDir) = False then begin
      CreateDir(CurrentDir);
    end;
    DumpFileName := CurrentDir + '\' + ExtractFileName(Application.ExeName) + FormatDateTime('.yyyy.mm.dd[hh.nn.ss.zzz]', now()) + '.dmp';
    hDump := CreateFile(pChar(DumpFileName), GENERIC_WRITE, FILE_SHARE_WRITE, Nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
    if (INVALID_HANDLE_VALUE <> hDump) then begin
      pep.ExceptionRecord       := ExcRecord;
      pep.ContextRecord         := ExcContext;

      mdei.ThreadId             := GetCurrentThreadId();
      mdei.ExceptionPointers    := @pep;
      mdei.ClientPointers       := False;

      //if (MiniDumpWriteDump(GetCurrentProcess(), GetCurrentProcessId(), hDump, 0, @mdei, Nil, Nil)) then
      //begin
      //end
      //else begin
      //  if (logger <> Nil) then logger.Info('Exception.Handler', Format('MiniDumpWriteDump Error Code %x', [GetLastError()]));
      //end;
      CloseHandle(hDump);
      //if (Logger <> Nil) then Logger.CrashDumpFile(DumpFileName);
    end;
  end;
end;

function clHandleAutoProcImpl(Sender: TObject; ExcContext: PContext; ExcRecord: PExceptionRecord): HRESULT; stdcall;
begin
  Result := E_FAIL;
  if (ExcRecord^.ExceptionFlags and cUnwindInProgress = 0) then
  begin
  end;
end;

const
  cHackSize = 11;

var
  pOldExceptionHandlerCode: array[0..20] of Byte;
  pOldHandleAnyExceptionCode: array[0..20] of Byte;
  pOldHandleOnExceptionCode: array[0..20] of Byte;
  pOldHandleAutoExceptionCode: array[0..20] of Byte;

  { ->    [ESP+ 4] excPtr: PExceptionRecord       }
  {       [ESP+ 8] errPtr: PExcFrame              }
  {       [ESP+12] ctxPtr: Pointer                }
  {       [ESP+16] dspPtr: Pointer                }

procedure clDefaultHandler(excPtr: PExceptionRecord; errPtr: Pointer; ctxPtr: PContext; dspPtr: Pointer); stdcall;
asm
  push esi
  push ebx
  mov ebx, excPtr
  test [ebx].TExceptionRecord.ExceptionFlags, 1
  jnz @@l5
  test [ebx].TExceptionRecord.ExceptionFlags, cUnwindInProgress
  jz @@l2
  jmp @@l5
@@l2:
//  push 0
//  push ebx
//  push offset @@un23
//  push errPtr
//  call RtlUnwindProc
@@un23:
  mov esi, ctxPtr
  mov ebx, errPtr
  mov [esi + $C4], ebx {[esi].TContext.Esp}
  mov eax, [ebx].TclExcFrame.safe_place
  mov [esi].TContext.Eip, eax
  mov eax, [ebx].TclExcFrame.safe_ebp
  mov [esi + $B4], eax {[esi].TContext.Ebp}
  xor eax, eax
  jmp @@l6
@@l5:
  mov eax, 1
@@l6:
  pop ebx
  pop esi
end;

procedure clExceptHandler;
asm
  {eax - pOldProcCode}
  push ebp
  mov ebp, esp
  push eax

  push ebp
  push offset @@l1 //safe place
  push offset clDefaultHandler
  push fs:[0]
  mov fs:[0], esp

  push [ebp + 8]
  push [ebp + 16]
  call clExWatcherProcImpl
@@l1:
  pop fs:[0]
  add esp, 12
  pop eax
  mov esp, ebp
  pop ebp
  jmp eax
end;

procedure clHandleAnyException;
asm
  lea eax, pOldHandleAnyExceptionCode
  jmp clExceptHandler
end;

procedure clHandleOnException;
asm
  lea eax, pOldHandleOnExceptionCode
  jmp clExceptHandler
end;

procedure clExceptionHandler;
asm
  lea eax, pOldExceptionHandlerCode
  jmp clExceptHandler
end;

procedure clHandleAutoException;
asm
  push ebp
  mov ebp, esp

  push ebp //safe stack frame
  push offset @@l1 //safe place
  push offset clDefaultHandler
  push fs:[0]
  mov fs:[0], esp

  mov eax, [ebp + 12]
  mov eax, [eax].TExcFrame.SelfOfMethod

  push [ebp + 8]
  push [ebp + 16]
  push eax
  call clHandleAutoProcImpl
  mov ebx, eax //Don't work now
@@l1:
  pop fs:[0]
  add esp, 12
  mov esp, ebp
  pop ebp
  lea eax, pOldHandleAutoExceptionCode
  jmp eax
end;

class function TclExceptionHooker.clGetExceptionHandler(ExcFrame: TExcFrame): Pointer;
asm
  {eax - ExcFrame}
  mov eax, [eax].TExcFrame.desc
  cmp byte ptr [eax], $E9 //jmp
  jne @@exit
  mov ebx, [eax + 1]
  add eax, ebx
  add eax, 5 //sizeof(jmp xxx)
@@exit:
end;

class function TclExceptionHooker.clGetTopExceptionHandler(): Pointer;
asm
  mov eax, fs:[0]
  call clGetExceptionHandler
end;

class function TclExceptionHooker.clGetFirstDelphiExcepionHandler(): Pointer;
asm
  mov eax, fs:[0]
  mov ebx, eax
@@loop:
  cmp [eax].TExcFrame.next, -1
  je @@last_handler
  mov ebx, eax
  mov eax, [eax].TExcFrame.next
  jmp @@loop
@@last_handler:
  mov eax, ebx
  call clGetExceptionHandler
end;

class procedure TclExceptionHooker.clExtractOldHandler(pProc: Pointer; pProcCode: Pointer);
asm
  mov eax, ecx
  xchg eax, edx
  {eax - pProc, edx - pProcCode}
  push esi
  push edi
  mov ecx, cHackSize
  mov esi, eax
  mov edi, edx
  rep movsb
  mov byte ptr [edi], $E9 //jmp
  add eax, cHackSize
  sub eax, edi
  sub eax, 5 //sizeof(jmp xxx)
  mov dword ptr [edi + 1], eax
  pop edi
  pop esi
end;

class procedure TclExceptionHooker.clWriteNewHandler(pProc: Pointer; pNewProc: Pointer);
var
  mbi: TMemoryBasicInformation;
  OldProtect: Cardinal;
begin
  VirtualQuery(pProc, mbi, sizeof(mbi));
  VirtualProtect(mbi.BaseAddress, mbi.RegionSize, PAGE_EXECUTE_READWRITE, OldProtect);
  asm
    mov eax, pProc
    mov ebx, pNewProc
    mov byte ptr [eax], $E9 //jmp
    sub ebx, eax
    sub ebx, 5 //sizeof(jmp xxx)
    mov dword ptr [eax + 1], ebx
  end;
  VirtualProtect(mbi.BaseAddress, mbi.RegionSize, OldProtect, OldProtect);
end;

class procedure TclExceptionHooker.clPatchSafeCallExceptionHandler(); safecall;
var
  pOldHandleAutoException: Pointer;
begin
  pOldHandleAutoException := clGetTopExceptionHandler();
  clExtractOldHandler(pOldHandleAutoException, @pOldHandleAutoExceptionCode[0]);
  clWriteNewHandler(pOldHandleAutoException, @clHandleAutoException);
end;

class procedure TclExceptionHooker.clPatchMainExceptionHandler();
var
  pOldExceptionHandler: Pointer;
begin
  pOldExceptionHandler := clGetFirstDelphiExcepionHandler();
  clExtractOldHandler(pOldExceptionHandler, @pOldExceptionHandlerCode[0]);
  clWriteNewHandler(pOldExceptionHandler, @clExceptionHandler);
end;

class procedure TclExceptionHooker.clPatchHandleAnyExceptionHandler();
var
  pOldHandleAnyException: Pointer;
begin
  try
    pOldHandleAnyException := clGetTopExceptionHandler();
    clExtractOldHandler(pOldHandleAnyException, @pOldHandleAnyExceptionCode[0]);
    clWriteNewHandler(pOldHandleAnyException, @clHandleAnyException);
  except
  end;
end;

class procedure TclExceptionHooker.clPatchOnExceptionHandler();
var
  pOldHandleOnException: Pointer;
begin
  try
    pOldHandleOnException := clGetTopExceptionHandler();
    clExtractOldHandler(pOldHandleOnException, @pOldHandleOnExceptionCode[0]);
    clWriteNewHandler(pOldHandleOnException, @clHandleOnException);
  except
    on E: Exception do ;
  end;
end;

class procedure TclExceptionHooker.clSetDelphiExceptionHandler;
begin
  clPatchMainExceptionHandler();
  clPatchHandleAnyExceptionHandler();
  clPatchOnExceptionHandler();
  clPatchSafeCallExceptionHandler();
end;

class procedure TclExceptionHooker.clSetOwnExceptionHandler();
begin
  //clPatchMainExceptionHandler();
  clPatchHandleAnyExceptionHandler();
  clPatchOnExceptionHandler();
  //clPatchSafeCallExceptionHandler();
end;


procedure TclDelphiExceptionHook;
begin
  TclExceptionHooker.clSetDelphiExceptionHandler();
end;

procedure TclExceptionHook;
begin
  TclExceptionHooker.clSetOwnExceptionHandler();
end;

initialization
  ZeroMemory(@pOldExceptionHandlerCode[0], 21);
  ZeroMemory(@pOldHandleAnyExceptionCode[0], 21);
  ZeroMemory(@pOldHandleOnExceptionCode[0], 21);
  ZeroMemory(@pOldHandleAutoExceptionCode[0], 21);

end.
