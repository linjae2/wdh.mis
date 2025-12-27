////////////////////////////////////////////////////////////////////////////////
//  프로그램 설명 : 기초코드 관련 함수                                        //
//  작성일자      :                                                           //
//  변경일자      :                                                           //
//  FUNCTION 설명 :                                                           //
////////////////////////////////////////////////////////////////////////////////
unit MCodeClass;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Buttons, Grids, ExtCtrls, printers, StdCtrls, ComCtrls, Variants;

type
   HINSAMCODE = class { 인사공통코드 }
      sCODEGUBN: Variant; { 분류코드 }
      sCCD: Variant; { 항목코드 }
      sCODNAME: Variant; { 명칭 }
      sETC: Variant; { 기타명칭 }
      sSORT: Variant; { 순서 }

      function AINSAMCODE_L1(): Integer;
   end;
function DisPlay;
var

   INSAMCODE: HINSAMCODE; // 인사공통코드  //
   LIST_INSAMCODE: TList;

implementation



// 인사공통코드  //

function INSAMCODE.AINSAMCODE_L1(): Integer;
var
   scodgbn: string;
begin
   Result := -1;
   if LIST_INSAMCODE <> nil then
      LIST_INSAMCODE.Clear;
else
   LIST_INSAMCODE := TList.Create;
   scodgbn := '';
   Query9 := TADOQuery.Create(Application);
   with Query9 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM CCCODEST                      ');
      Sql.Add('WHERE CODEGUBN BETWEEN ''002'' AND ''097''  ');
      Sql.Add('  AND YN = ''Y'' ');
      Sql.Add('ORDER BY SORT, CODEGUBN,CODNAME ');
      Open;
      if RecordCount <= 0 then
      begin
         Close; Free; Exit;
      end;
      First;
      while not Eof do
      begin
         INSAMCODE := HINSAMCODE.Create;
         with INSAMCODE do
         begin
            sCODEGUBN := FieldByName('CODEGUBN').AsString;
            sCCD := FieldByName('CCD').AsString;
            sCODNAME := FieldByName('CODNAME').AsString;
            sETC := FieldByName('ETC').AsString;
            sSORT := FieldByName('SORT').AsString;
         end;
         LIST_INSAMCODE.Add(INSAMCODE);
         Next;
      end;
      Close; Free;
   end;
end;

function DisPlay;
var
   i: Integer;
begin
   for i := 0 to LIST_INSAMCODE.Count - 1 do
   begin
   end;
end;
end.

