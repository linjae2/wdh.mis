unit GWFuncs;

interface

uses
   DBGrids,
   ADODB,
   SysUtils,
   ShellAPI,
   Windows,
   Dialogs,
   myDialogs,
   Classes,
   DB;

procedure ReportSend2GW(asDocCls : string; Source : TDBGrid; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1); overload;
procedure ReportSend2GW(asDocCls : string; Source : TADOQuery; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1); overload;
procedure ReportSend2GW(asDocCls : string; aiURLID : integer; Source : TADOQuery; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1); overload;
procedure ReportSend2GW_2(asDocCls : string; Source : TADOQuery; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1);

procedure DBGrid2GW(asDocCls : string; aiURLID : integer; aoDataSet : TDataSet; asTableName : string; aiDataIndex : integer; abAllUpdate : Boolean = False);
procedure GenerateUpdateQuery(aoDataSet : TDataSet; asTableName : string; var asDocIDSQL, asDraftSQL, asRejecSQL, asEndSQL : string);

function insertGWData(asDocCls : string; aoDataSet : TDataSet; asTableName : string; iDocNo, aiDataIndex : integer; isMulti : Boolean) : Boolean;
function GetPrimaryKeyCols(asTableName : string) : string;
function DataSet2String(aoDataSet : TDataSet; nRow : Integer; isXML : Boolean = True) : string;
function getADOConn : TADOConnection;
function getLoginUserID : string;
function isGWProcessing(aoDataSet : TDataSet; asTableName : string) : Boolean;
function getGWStep(aoDataSet : TDataSet; asTableName : string) : Integer;

//functon getGWStep

implementation
uses
   GEWait,
   // 예산,회계,고정자산
   GCCommon,                                      // 공용함수
   //GECommon,                                      // 공용함수

   // 예산, 회계, 고정자산
   GCCMNDMT;
// 구매재고
//DBT0,                                          // ADO 컨넥션
//DBT1;                                          // 전역변수

var
   isGWLink : Boolean;

const
   GW_EMPNO_FIELDNM = '$GW_EMPNO$';
   GW_FORM_FIELDNM = '$GW_FORM$';
   GW_FIELD_FIELDNM = '$GW_FIELD$';

   GW_URL_COUNT = 2;

   GW_URL_STRING : array[1..GW_URL_COUNT] of string = (
      'http://gw.snudh.or.kr/draftui.aspx' +      // 기안시
      '?EmpNo=' + GW_EMPNO_FIELDNM +
      '&Form=' + GW_FORM_FIELDNM +
      '&Field=' + GW_FIELD_FIELDNM,
      'http://gw.snudh.or.kr/RecevUI.aspx' +      // 접수시
      '?EmpNo=' + GW_EMPNO_FIELDNM +
      '&Form=' + GW_FORM_FIELDNM +
      '&Field=' + GW_FIELD_FIELDNM
      );

   GW_URL_STRING2 : array[1..GW_URL_COUNT] of string = (
      'http://gw1.snudh.or.kr/draftui.aspx' +     // 기안시
      '?EmpNo=' + GW_EMPNO_FIELDNM +
      '&Form=' + GW_FORM_FIELDNM +
      '&Field=' + GW_FIELD_FIELDNM,
      'http://gw1.snudh.or.kr/RecevUI.aspx' +     // 접수시
      '?EmpNo=' + GW_EMPNO_FIELDNM +
      '&Form=' + GW_FORM_FIELDNM +
      '&Field=' + GW_FIELD_FIELDNM
      );

function getADOConn : TADOConnection;
begin
   // 인사급여
   //Result := GADMCOS.ADOConn;

   // 예산회계고정자산
   Result := GCCmnDMS.ADOConnection1;

   //구매재고
   //Result := DM0.ADOConnection1;
end;

function getLoginUserID : string;
begin
   Result := s_UserID
end;

///////////////////////////////////////////////////////////////////////////////////////////////////
{
   asDocCls: 문서구분코드
   Source: 그룹웨어로 결재전송할 테이터가 있는 디비 그리드
   asTableName: 테이블명칭
   aiDataIndex: 기본값은 -1이며 그리드 전체내용 전송.  한건만 전송할 경우 인덱스값 지정.
}
////////////////////////////////////////////////////////////////////////////////////////////////

procedure ReportSend2GW(asDocCls : string; Source : TDBGrid; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if isGWProcessing(Source.DataSource.DataSet, asTableName) then
   begin
      MessageDlgTimer('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // URL 주소는 기본값으로 '1' 사용.
   DBGrid2GW(asDocCls, 1, Source.DataSource.DataSet, asTableName, aiDataIndex);
end;

procedure ReportSend2GW(asDocCls : string; Source : TADOQuery; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if isGWProcessing(Source, asTableName) then
   begin
      MessageDlgTimer('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // URL 주소는 기본값으로 '1' 사용.
   DBGrid2GW(asDocCls, 1, Source, asTableName, aiDataIndex);
end;

procedure ReportSend2GW(asDocCls : string; aiURLID : integer; Source : TADOQuery; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if isGWProcessing(Source, asTableName) then
   begin
      MessageDlgTimer('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // 지정된 URL 주소를 사용.
   // 그룹웨어와 MIS간 상호작용을 하면서 데이터가 변경될때 기본URL이 아닌 지정 URL을 사용한다.
   DBGrid2GW(asDocCls, aiURLID, Source, asTableName, aiDataIndex);
end;

procedure ReportSend2GW_2(asDocCls : string; Source : TADOQuery; asTableName : string; abIsLink : Boolean = True; aiDataIndex : integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if isGWProcessing(Source, asTableName) then
   begin
      MessageDlgTimer('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // URL 주소는 기본값으로 '1' 사용.
   DBGrid2GW(asDocCls, 1, Source, asTableName, aiDataIndex, True);
end;

///////////////////////////////////////////////////////////////////////////////////////////////////

function isGWProcessing(aoDataSet : TDataSet; asTableName : string) : Boolean;
begin
   // 상태가 초기:0 이거나 반송, 회송, 삭제 자료의 상태:2 인지 여부를 검사한다.
   // 또는 결재 완료 상태이면 다시 그룹웨어 결재가 가능하도록 한다. 결재 진행중일때는 못하게 막는다.
   Result := not (getGWStep(aoDataSet, asTableName) in [0, 2, 3]);
end;

function getGWStep(aoDataSet : TDataSet; asTableName : string) : Integer;
var
   sPKCols, sSQL : string;
   PKColsList : TStringList;
   PKColValueList : TStringList;
   WHEREPos, idx : integer;

   ADOQry : TADOQuery;
   loField : TField;
begin
   PKColsList := TStringList.Create;
   PKColValueList := TStringList.Create;
   try
      try
         // 테이블명에 지정된 프라이머리 키 컬럼을 찾아온다.
         sPKCols := GetPrimaryKeyCols(asTableName);

         PKColsList.Clear;
         PKColValueList.Clear;

         // 키 컬럼 정보를 스트링 리스트로 옮긴다.
         ExtractStrings([','], [], pAnsiChar(sPKCols), PKColsList);

         for idx := 0 to PKColsList.Count - 1 do
         begin
            if SameText(Trim(PKColsList.Strings[idx]), EmptyStr) then
               Continue;

            // 키컬럼에 해당하는 필드를 데이터셋에서 찾는다.
            loField := aoDataSet.FindField(Trim(PKColsList.Strings[idx]));

            if loField = nil then
            begin
               // 데이터셋의 select쿼리에서 해당 키 컬럼이 지정되지 않아 찾을 수 없는경우.
               MessageDlgTimer('지정된 DBGrid또는 DataSet에 프라이머리 키 컬럼이 지정되어있지 않습니다.' + #13 + '전산실로 연락 바랍니다.');
            end
            else
            begin
               // 문자 타입이면 (')싱글따옴표에 대한 처리를 해준다.
               if loField.DataType = ftString then
               begin
                  PKColValueList.Add(QuotedStr(loField.AsString));
               end
               else
               begin
                  PKColValueList.Add(intTostr(loField.AsInteger));
               end;
            end;
         end;

         sSQL := ' SELECT GW_STEP ' + #13
            + ' FROM ' + asTableName + #13
            + ' WHERE 1 = 1 ' + #13;

         for idx := 0 to PKColsList.Count - 1 do
         begin
            if SameText(Trim(PKColsList.Strings[idx]), EmptyStr) then
               Continue;

            // 업데이트 조건을 지정한다.
            sSQL := sSQL + ' AND ' + Trim(PKColsList.Strings[idx]) + ' = ' + Trim(PKColValueList.Strings[idx]) + #13;
         end;

         // 문자열이 끝까지 제대로 조합되고 그룹웨어로 전송되었는지 판단하기위해서
         // 끝부분에 (;)세미콜론을 덧붙인다.

         ADOQry := TADOQuery.Create(nil);
         try
            ADOQry.Connection := getADOConn;

            try

               with ADOQry do
               begin
                  Close;
                  Sql.Text := sSQL;

                  Open;

                  if isEmpty then
                  begin
                     Result := 0;
                  end
                  else
                  begin
                     // 신규데이터 0   그룹웨어 프로세스 진행중 1   그룹웨어 처리반려 2   그룹웨어 처리종료 3
                     Result := FieldByName('GW_STEP').AsInteger;
                  end;

                  Close;
               end;

            except
               on e : exception do
               begin
                  MessageDlgTimer('  그룹웨어 결재 진행상태 점검중 오류발생...' + #13 + e.message);
               end;
            end;

         finally
            ADOQry.Close;
            ADOQry.Free;
         end;

      except

      end
   finally
      PKColsList.Free;
      PKColValueList.Free;
   end;

end;

procedure DBGrid2GW(asDocCls : string; aiURLID : integer; aoDataSet : TDataSet; asTableName : string; aiDataIndex : integer; abAllUpdate : Boolean = False);
var
   sURL : string;
   ADOQry : TADOQuery;

   iDocNo, idx : integer;
begin
   ADOQry := TADOQuery.Create(nil);
   try
      ADOQry.Connection := getADOConn;

      // 트랜젝션 시작
      Begin_Work(ADOQry);
      try

         with ADOQry do
         begin
            // 문서번호를 미리 구한다.
            Close;
            Sql.Clear;
            Sql.Add('SELECT ISNULL(MAX(DOC_NO),0) + 1 as DocNo ');
            Sql.Add('FROM GW_REPORT ');
            Sql.Add('WHERE LOGIN_ID = ' + QuotedStr(getLoginUserID) + '');
            Sql.Add('AND JOB_DTE = CONVERT(VARCHAR(8),GETDATE(),112) ');
            Sql.Add('AND DOC_CLS = ' + QuotedStr(asDocCls) + '');

            Open;

            if isEmpty then
            begin
               iDocNo := 0;
               MessageDlgTimer(' 그룹웨어로 전송할 문서번호 조회중 오류가 발생하였습니다.  ');
            end
            else
            begin
               iDocNo := FieldByName('DocNo').asInteger;
            end;

            Close;
         end;

         // 인덱스값이 0보다 크거나 같으면 지정된 인덱스에 해당하는 자료만 그룹웨어 전송자료 생성
         if aiDataIndex >= 0 then
         begin
            // 그룹웨어 데이터 생성
            if not insertGWData(asDocCls, aoDataSet, asTableName, iDocNo, aiDataIndex, True) then
            begin
               // 생성중 오류가 발생하면 트랜젝션 롤백후 종료.
               Rollback_Work(ADOQry);
               MessageDlgTimer('Error');
               Exit;
            end;
         end
         else
         begin
            // -1이 인덱스값으로 전달되면 소스데이터셋의 모든 자료를 대상으로 그룹웨어 전송
            for idx := 0 to aoDataSet.RecordCount - 1 do
            begin
               // 전송중 에러 검사
               // (idx = 0) : 레코드가 여러개인경우는 첫라인만 update문장을 insert하기위해서..
               if not insertGWData(asDocCls, aoDataSet, asTableName, iDocNo, idx, ((idx = 0) or (abAllUpdate))) then
               begin
                  // 에러 발생하면 롤백후 종료
                  Rollback_Work(ADOQry);
                  MessageDlgTimer('Error');
                  Exit;
               end;
            end;
         end;

         // 정상처리된 후...
         Commit_Work(ADOQry);

         with ADOQry do
         begin
            // 그룹웨어로 전송할 키값을 구한다.
            Close;
            Sql.Clear;
            Sql.Add('SELECT ISNULL(MAX(DOC_NO),0) as DOC_NO, ');
            Sql.Add('       ISNULL(MAX(GW_DOCID),'''') as GW_DOCID ');
            Sql.Add('FROM GW_REPORT ');
            Sql.Add('WHERE LOGIN_ID = ' + QuotedStr(getLoginUserID) + '');
            Sql.Add('AND JOB_DTE = CONVERT(VARCHAR(8),GETDATE(),112) ');
            Sql.Add('AND DOC_CLS = ' + QuotedStr(asDocCls) + '');

            sURL := EmptyStr;

            Open;

            if isEmpty then
            begin
               MessageDlgTimer(' 그룹웨어로 전송할 문서번호 조회중 오류가 발생하였습니다.  ');
            end
            else
            begin
               // 그룹웨어 전송을 위한 url을 조합한다.

               if LowerCase(getADOConn.DefaultDatabase) = 'mis' then
               begin
                  sURL := GW_URL_STRING[aiURLID];
               end
               else
               begin
                  sURL := GW_URL_STRING2[aiURLID];
               end;

               case aiURLID of
                  1 :
                     begin
                        sURL := StringReplace(sURL, GW_EMPNO_FIELDNM, getLoginUserID, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FORM_FIELDNM, asDocCls, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FIELD_FIELDNM, ADOQry.FieldByName('DOC_NO').AsString, [rfReplaceAll]);
                     end;
                  2 :
                     begin
                        sURL := StringReplace(sURL, GW_EMPNO_FIELDNM, getLoginUserID, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FORM_FIELDNM, ADOQry.FieldByName('GW_DOCID').AsString, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FIELD_FIELDNM, ADOQry.FieldByName('DOC_NO').AsString, [rfReplaceAll]);
                     end;
               else
                  MessageDlgTimer('그룹웨어 양식 호출주소가 잘못지정 되었습니다.');
               end;

               // 익스 플로러를 사용하여 url을 오픈한다.
               ShellExecute(0, 'open', '"C:\Program Files\Internet Explorer\IEXPLORE.EXE"', PAnsiChar(sURL), nil, SW_SHOW);

               ADOQry.SQL.Text := sURL;
               ADOQry.SQL.SaveToFile('C:\GWURL.TXT');
            end;

            Close;
         end;

      except
         on e : exception do
         begin
            Rollback_Work(ADOQry);
            MessageDlgTimer(e.message + #13 + '  결재 자료 전송 실패...');
         end;
      end;

   finally
      ADOQry.Close;
      ADOQry.Free;
   end;
end;

function insertGWData(asDocCls : string; aoDataSet : TDataSet; asTableName : string; iDocNo, aiDataIndex : integer; isMulti : Boolean) : Boolean;
var
   sGWDocID : string;
   sReportContents, sPrimaryKeyCols, sDocIDSQL, sDraftSQL, sRejecSQL, sEndSQL : string;

   iPosFrom, iPosTo : integer;
   ADOCmd : TADOCommand;

begin

   ADOCmd := TADOCommand.Create(nil);
   try
      try

         ADOCmd.Connection := getADOConn;

         // 데이터셋과 인덱스값을 지정하여 해당 레코드를
         // 필드명=필드값;필드명=필드값;... 형식으로 변환하여 리턴한다.
         sReportContents := DataSet2String(aoDataSet, aiDataIndex);

         // 조합된 필드 데이터로부터 그룹웨어 고유문서 번호를 추출.
         iPosFrom := Pos('<GW_DOCID>', sReportContents) + 10;
         iPosTo := Pos('</GW_DOCID>', sReportContents);

         sGWDocID := EmptyStr;

         if iPosFrom >= 0 then
            sGWDocID := Copy(sReportContents, iPosFrom, iPosTo - iPosFrom);

         // 진행상태를 교환하기위한 update문장을 조합할 변수를 초기화 한다.
         sDocIDSQL := EmptyStr;
         sDraftSQL := EmptyStr;
         sRejecSQL := EmptyStr;
         sEndSQL := EmptyStr;

         if isGWLink and isMulti then
         begin
            // 테이블명을 지정하여 해당테이블의 프라이머리 키 컬럼목록을 리턴한다.
            sPrimaryKeyCols := GetPrimaryKeyCols(asTableName);

            // 데이터셋과 테이블명을 지정하며 접수,반려,종료 단계에 실행할 업데이트 문장을 조합한다.
            // 여러 건인경우 첫번째라인만 update문장을 지정한다.
            GenerateUpdateQuery(aoDataSet, asTableName, sDocIDSQL, sDraftSQL, sRejecSQL, sEndSQL);
         end;

         // 그룹웨어 인터페이스 테이블에 자료를 입력한다.
         ADOCmd.CommandText :=
            ' INSERT INTO GW_REPORT (LOGIN_ID, JOB_DTE, DOC_CLS, DOC_NO, DOC_REC, CONTENTS, PK_COLS, GW_DOCID, DOCID_SQL, DRAFT_SQL, REJEC_SQL, END_SQL, EDIT_ID) ' + #13
            + ' SELECT ' + QuotedStr(getLoginUserID) + ','
            + ' CONVERT(VARCHAR(8),GETDATE(),112), '
            + QuotedStr(asDocCls) + ', '
            + ' ' + intTostr(iDocNo) + ', '
            + ' ISNULL(MAX(DOC_REC),0) + 1, '
            + QuotedStr(sReportContents) + ', '
            + QuotedStr(sPrimaryKeyCols) + ', '
            + QuotedStr(sGWDocID) + ', '
            + QuotedStr(sDocIDSQL) + ', '
            + QuotedStr(sDraftSQL) + ', '
            + QuotedStr(sRejecSQL) + ', '
            + QuotedStr(sEndSQL) + ', '
            + QuotedStr(getLoginUserID)
            + ' FROM GW_REPORT '
            + ' WHERE '
            + '     LOGIN_ID = ' + QuotedStr(getLoginUserID)
            + ' AND JOB_DTE  = CONVERT(VARCHAR(8),GETDATE(),112) '
            + ' AND DOC_CLS  = ' + QuotedStr(asDocCls)
            + ' AND DOC_NO  = ' + intTostr(iDocNo);

         ADOCmd.Execute;

         Result := True;
      except
         on e : exception do
         begin
            Result := False;
            MessageDlgTimer(e.message + #13 + ADOCmd.CommandText);
         end;
      end;

   finally
      ADOCmd.Free;
   end;
end;

procedure GenerateUpdateQuery(aoDataSet : TDataSet; asTableName : string; var asDocIDSQL, asDraftSQL, asRejecSQL, asEndSQL : string);
var
   sPKCols, sWHERESQL : string;
   PKColsList : TStringList;
   PKColValueList : TStringList;
   WHEREPos, idx : integer;

   loField : TField;
begin
   PKColsList := TStringList.Create;
   PKColValueList := TStringList.Create;
   try
      try
         // 테이블명에 지정된 프라이머리 키 컬럼을 찾아온다.
         sPKCols := GetPrimaryKeyCols(asTableName);

         PKColsList.Clear;
         PKColValueList.Clear;

         // 키 컬럼 정보를 스트링 리스트로 옮긴다.
         ExtractStrings([','], [], pAnsiChar(sPKCols), PKColsList);

         for idx := 0 to PKColsList.Count - 1 do
         begin
            if SameText(Trim(PKColsList.Strings[idx]), EmptyStr) then
               Continue;

            // 키컬럼에 해당하는 필드를 데이터셋에서 찾는다.
            loField := aoDataSet.FindField(Trim(PKColsList.Strings[idx]));

            if loField = nil then
            begin
               // 데이터셋의 select쿼리에서 해당 키 컬럼이 지정되지 않아 찾을 수 없는경우.
               MessageDlgTimer('지정된 DBGrid또는 DataSet에 프라이머리 키 컬럼이 지정되어있지 않습니다.' + #13 + '전산실로 연락 바랍니다.');
            end
            else
            begin
               // 문자 타입이면 (')싱글따옴표에 대한 처리를 해준다.
               if loField.DataType = ftString then
               begin
                  PKColValueList.Add(QuotedStr(loField.AsString));
               end
               else
               begin
                  PKColValueList.Add(intTostr(loField.AsInteger));
               end;
            end;
         end;

         // 업데이트 문장의 앞부분을 작성한다.
         //asDocIDSQL := ' UPDATE ' + asTableName + #13 + ' SET GW_DOCID = :GW_DOCID ' + #13 + ' WHERE 1 = 1 ' + #13;
         asDocIDSQL := ' WHERE 1 = 1 ' + #13;

         asDraftSQL := ' UPDATE ' + asTableName + #13 + ' SET GW_STEP = ''1'' ' + #13 + ' WHERE 1 = 1 ' + #13;
         asRejecSQL := ' UPDATE ' + asTableName + #13 + ' SET GW_STEP = ''2'' ' + #13 + ' WHERE 1 = 1 ' + #13;
         asEndSQL := ' UPDATE ' + asTableName + #13 + ' SET GW_STEP = ''3'' ' + #13 + ' WHERE 1 = 1 ' + #13;

         sWHERESQL := EmptyStr;

         for idx := 0 to PKColsList.Count - 1 do
         begin
            if SameText(Trim(PKColsList.Strings[idx]), EmptyStr) then
               Continue;

            // 업데이트 조건을 지정한다.
            sWHERESQL := sWHERESQL + ' AND ' + Trim(PKColsList.Strings[idx]) + ' = ' + Trim(PKColValueList.Strings[idx]) + #13;
         end;

         // 문자열이 끝까지 제대로 조합되고 그룹웨어로 전송되었는지 판단하기위해서
         // 끝부분에 (;)세미콜론을 덧붙인다.
         asDocIDSQL := asDocIDSQL + sWHERESQL + ' ';
         asDraftSQL := asDraftSQL + sWHERESQL + ' ';
         asRejecSQL := asRejecSQL + sWHERESQL + ' ';
         asEndSQL := asEndSQL + sWHERESQL + ' ';
      except

      end
   finally
      PKColsList.Free;
      PKColValueList.Free;
   end;
end;

function GetPrimaryKeyCols(asTableName : string) : string;
var
   ADOQry : TADOQuery;
begin
   ADOQry := TADOQuery.Create(nil);

   try
      ADOQry.Connection := getADOConn;

      try
         ADOQry.Close;
         ADOQry.SQL.Clear;
         ADOQry.SQL.Text :=
            ' select isnull(index_col(' + QuotedStr(asTableName) + ', indid, 1),'''') + case when keycnt > 1 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 2),'''') + case when keycnt > 2 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 3),'''') + case when keycnt > 3 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 4),'''') + case when keycnt > 4 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 5),'''') + case when keycnt > 5 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 6),'''') + case when keycnt > 6 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 7),'''') + case when keycnt > 7 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 8),'''') + case when keycnt > 8 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 9),'''') + case when keycnt > 9 then '', '' else '''' end + ' + #13
            + '      isnull(index_col(' + QuotedStr(asTableName) + ', indid, 10),'''') AS PKCOLS ' + #13
            + ' from sysindexes ' + #13
            + 'where id = object_id(' + QuotedStr(asTableName) + ') ' + #13
            + '  and indid > 0 ' + #13
            + '  and status & 2048 = 2048 ' + #13
            + '  and status2 & 2 = 2 ' + #13;
         ADOQry.Open;

         Result := EmptyStr;
         if not ADOQry.IsEmpty then
         begin
            Result := ADOQry.FieldByName('PKCOLS').AsString;
         end;

      except

      end;
   finally
      ADOQry.Close;
      ADOQry.Free;
   end;
end;

function DataSet2String(aoDataSet : TDataSet; nRow : Integer; isXML : Boolean = True) : string;
var
   cCol : Integer;
   lsFieldName, lsFieldValue : string;

   function GenColData(Source : string) : string;
   begin
      // 데이터간 구분자로 사용되는 문자가 들어있으면 같은 모양의 전각문자로 변경한다.
      Source := Trim(Source);
      Result := StringReplace(Source, ';', '；', [rfReplaceAll]);
      Result := StringReplace(Source, '=', '＝', [rfReplaceAll]);
   end;

   function GenFieldName(Source : string) : string;
   begin
      // 데이터간 구분자로 사용되는 문자가 들어있으면 같은 모양의 전각문자로 변경한다.
      Source := Trim(Source);
      //      Source := StringReplace(Source, '_', '', [rfReplaceAll]);
      //      Source := StringReplace(Source, '-', '', [rfReplaceAll]);
      Result := UpperCase(Source);
   end;
begin
   with aoDataSet do
   begin
      if isXML then
      begin
         First;

         // 레코드 갯수가 1개 이상일때만..
         if Recordcount > 1 then
            aoDataSet.MoveBy(nRow);

         Result := '<DATA>';

         // 두번째 컬럼부터 마지막까지 처리..
         for cCol := 0 to aoDataSet.FieldCount - 1 do
         begin
            // 필드명과 필드값을 조합한다.
            lsFieldName := GenFieldName(aoDataSet.Fields.Fields[cCol].FieldName);
            lsFieldValue := GenColData(aoDataSet.Fields.Fields[cCol].DisplayText);

            Result := Result + '<' + lsFieldName + '>' + lsFieldValue + '</' + lsFieldName + '>';
         end;
         Result := Result + '</DATA>';
         // 지정한 레코드에 대한 처리가 끝났으면 종료한다.
         Exit;

         // end with
      end
      else
      begin
         First;

         if Recordcount > 1 then
            aoDataSet.MoveBy(nRow);

         lsFieldName := GenFieldName(aoDataSet.Fields.Fields[0].FieldName);
         lsFieldValue := GenColData(aoDataSet.Fields.Fields[0].DisplayText);

         Result := lsFieldName + '=' + lsFieldValue + ';';

         for cCol := 1 to aoDataSet.FieldCount - 1 do
         begin
            lsFieldName := GenFieldName(aoDataSet.Fields.Fields[cCol].FieldName);
            lsFieldValue := GenColData(aoDataSet.Fields.Fields[cCol].DisplayText);

            Result := Result + lsFieldName + '=' + lsFieldValue + ';';
         end;

         // 지정한 레코드에 대한 처리가 끝났으면 종료한다.
         Exit;

      end;
      // end with
   end;
end;

end.
