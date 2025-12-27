////////////////////////////////////////////////////////////////////////////////
//  프로그램 설명 : 기초코드 관련 함수[인사급여]                              //
//  작성일자      : 2004년 01월 10일                                          //
//  변경일자      : 2004년 01월 10일                                          //
//  FUNCTION 설명 : TABLE-ID_S SINGLE SELECT                                  //
//                           L MULTY  SELECT                                  //
//                           I TABLE  INSERT                                  //
//                           U TABLE  UPDATE                                  //
//                           D TABLE  DELETE                                  //
////////////////////////////////////////////////////////////////////////////////
unit PGACLASS1;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Buttons, Grids,    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,ADODB;

type
    HCCCODEST = Class           { 공통코드 }
          sCCD       : Variant;   { 코드명 }
          sCODEGUBN  : Variant;   { 코드명 }
          sCODNAME   : Variant;   { 명칭 }

          function PCCCODEST_S1(sCODEGUBN : String) : Integer;
    end;

var
   CCCODEST : HCCCODEST; // 공통코드 //

implementation

uses GADMCOT;

// HCCCODEST : 공통코드 //
function HCCCODEST.PCCCODEST_S1(sCODEGUBN : String) : Integer;
var
    SQuery : TADOQuery;
begin
     Result := -1;
     SQuery := TADOQuery.Create(Application);

     with SQuery do begin
          Connection := GADMCOS.ADOConn;
          Close; Sql.Clear;
          Sql.Add('SELECT /*+ RULE */            ');
          Sql.Add('      CCD,CODBUGN,CODNAME     ');
          Sql.Add('FROM  CCCODEST                ');
          Sql.Add('WHERE CODEGUBN = ' + '''' + Trim(sCODEGUBN) + '''  ');
          Open;
          if RecordCount <= 0 Then begin
             Close; Free; Exit;
          end;

          Result   := RecordCount;
          sCCD     := FieldByName('CCD').AsString;
          sCODEGUBN := FieldByName('CODBUGN').AsString;
          sCODNAME := FieldByName('CODNAME').AsString;
          Close; Free;
     end;
end;

end.
