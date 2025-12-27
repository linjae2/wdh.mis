unit GWFuncs;

interface

uses
   DBGrids,
   ADODB,
   SysUtils,
   ShellAPI,
   Windows,
   Dialogs,
   Classes,
   DB,
   Forms;

procedure ReportSend2GW(asDocCls: string; Source: TDBGrid; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1); overload;
procedure ReportSend2GW(asDocCls: string; Source: TADOQuery; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1); overload;
procedure ReportSend2GW(asDocCls: string; aiURLID: integer; Source: TADOQuery; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1); overload;
procedure ReportSend2GW_2(asDocCls: string; Source: TADOQuery; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1);

procedure ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ : string);

procedure DBGrid2GW(asDocCls: string; aiURLID: integer; aoDataSet: TDataSet; asTableName: string; aiDataIndex: integer;abAllUpdate:Boolean=False);
procedure GenerateUpdateQuery(aoDataSet: TDataSet; asTableName: string; var asDocIDSQL, asDraftSQL, asRejecSQL, asEndSQL: string);

function insertGWData(asDocCls: string; aoDataSet: TDataSet; asTableName: string; iDocNo, aiDataIndex: integer; isMulti: Boolean): Boolean;
function GetPrimaryKeyCols(asTableName: string): string;
function DataSet2String(aoDataSet: TDataSet; nRow: Integer; isXML: Boolean = True): string;
function getADOConn: TADOConnection;
function getLoginUserID: string;
function getUserDeptCD: string;
function isGWProcessing(aoDataSet: TDataSet; asTableName: string): Boolean;
function getGWStep(aoDataSet: TDataSet; asTableName: string): Integer;
function Rerurn_GWStatus(GwPram: string): Integer;

procedure misToGWinterface(asFormID, s_UserDept, s_UserId, asKeyID: string);     // 2021.08.17 로긴 아이디 변경(후) 총무팀에서 총무과장님 휴가원을 대신 입력처리 할 수 있도록 그룹웨어 로긴 아이디는 mis 로긴아이디로 처리
//procedure misToGWinterface(asFormID, asDeptCD, asUserID, asKeyID: string);   // 2021.08.17 로긴 아이디 변경(전) 본인이 본인것만 입력하고 연동하기 때문에 휴가원 입력대상 사원번호로 로긴 처리
//procedure misToGWinterface(asDocID: string; asDocSEQ: integer);

//functon getGWStep

implementation
uses
   GEWait,
   // 예산,회계,고정자산
   mUtils,                                      // 공용함수
   //GECommon,                                      // 공용함수
   GADMCOT, uDM, base64;

   // 예산, 회계, 고정자산
   //GCCMNDMT;
   // 구매재고
   //DBT0,                                          // ADO 컨넥션
   //DBT1;                                          // 전역변수

var
   isGWLink: Boolean;

const
   GW_EMPNO_FIELDNM = '$GW_EMPNO$';
   GW_FORM_FIELDNM = '$GW_FORM$';
   GW_FIELD_FIELDNM = '$GW_FIELD$';

   GW_DOCNO_FIELDNM = '$GW_DOCNO$';
   GW_SEQ_FIELDNM = '$GW_SEQ$';

//   GW_USER_ID = getUserDeptCD;
//   GW_DEPT_CD = getLoginUserID;

//   GW_CONNKEY = '';

//   GW_CONNKEY: string = (
//      ':' + getUserDeptCD + getLoginUserID + ':'
//      );

   // 운영         http://gw.snudh.org/loginapproval.aspx?docno=도큐먼트넘버&seq=연번
   GW_URL_STRING_REAL: string = (
      'http://gw.sdh.go.kr/ezConn/ezApprGate.do?' +
      'connkey=' //+ GW_CONNKEY
      );

   // 개발         http://gw.snudh.dev/loginapproval.aspx?docno=도큐먼트넘버&seq=연번
   GW_URL_STRING_DEV: string = (
//      'http://gwdev.sdh.go.kr/ezConn/ezApprGate.do?' +  // C:\Windows\System32\drivers\etc\ hosts 파일에 192.168.2.154 gwdev.sdh.go.kr 등록 해야 함.
      'http://gw.sdh.go.kr/ezConn/ezApprGate.do?' +
      'connkey=' //+ GW_CONNKEY
      );


function getADOConn: TADOConnection;
begin
   // 인사급여
   Result := GADMCOS.ADOConn;

   // 예산회계고정자산
   //Result := GCCmnDMS.ADOConnection1;


   //구매재고
   //Result := DM0.ADOConnection1;
end;

function getLoginUserID: string;
begin
   Result := s_UserID
end;

function getUserDeptCD: string;
begin
   Result := s_UserDept
end;

///////////////////////////////////////////////////////////////////////////////////////////////////
{
   asDocCls: 문서구분코드
   Source: 그룹웨어로 결재전송할 테이터가 있는 디비 그리드
   asTableName: 테이블명칭
   aiDataIndex: 기본값은 -1이며 그리드 전체내용 전송.  한건만 전송할 경우 인덱스값 지정.
}
////////////////////////////////////////////////////////////////////////////////////////////////

procedure ReportSend2GW(asDocCls: string; Source: TDBGrid; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if abIsLink and isGWProcessing(Source.DataSource.DataSet, asTableName) then
   begin
      ShowMessage('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // URL 주소는 기본값으로 '1' 사용.
   DBGrid2GW(asDocCls, 1, Source.DataSource.DataSet, asTableName, aiDataIndex);
end;

procedure ReportSend2GW(asDocCls: string; Source: TADOQuery; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if abIsLink and isGWProcessing(Source, asTableName) then
   begin
      ShowMessage('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // URL 주소는 기본값으로 '1' 사용.
   DBGrid2GW(asDocCls, 1, Source, asTableName, aiDataIndex);
end;

procedure ReportSend2GW(asDocCls: string; aiURLID: integer; Source: TADOQuery; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if abIsLink and isGWProcessing(Source, asTableName) then
   begin
      ShowMessage('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // 지정된 URL 주소를 사용.
   // 그룹웨어와 MIS간 상호작용을 하면서 데이터가 변경될때 기본URL이 아닌 지정 URL을 사용한다.
   DBGrid2GW(asDocCls, aiURLID, Source, asTableName, aiDataIndex);
end;

procedure ReportSend2GW_2(asDocCls: string; Source: TADOQuery; asTableName: string; abIsLink: Boolean = True; aiDataIndex: integer = -1);
begin
   // 그룹웨어 결재진행중인지 검사.
   if abIsLink and isGWProcessing(Source, asTableName) then
   begin
      ShowMessage('그룹웨어 결재 진행중 입니다.');
      Exit;
   end;

   // 그룹웨어와 자료교환 여부를 지정.
   isGWLink := abIsLink;

   // URL 주소는 기본값으로 '1' 사용.
   DBGrid2GW(asDocCls, 1, Source, asTableName, aiDataIndex, True);
end;

///////////////////////////////////////////////////////////////////////////////////////////////////

function isGWProcessing(aoDataSet: TDataSet; asTableName: string): Boolean;
begin
   // 상태가 초기:0 이거나 반송, 회송, 삭제 자료의 상태:2 인지 여부를 검사한다.
   Result := not (getGWStep(aoDataSet, asTableName) in [0, 2]);
end;

function getGWStep(aoDataSet: TDataSet; asTableName: string): Integer;
var
   sPKCols, sSQL: string;
   PKColsList: TStringList;
   PKColValueList: TStringList;
   WHEREPos, idx: integer;

   ADOQry: TADOQuery;
   loField: TField;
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
               ShowMessage('지정된 DBGrid또는 DataSet에 프라이머리 키 컬럼이 지정되어있지 않습니다.' + #13 + '전산실로 연락 바랍니다.');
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
               on e: exception do
               begin
                  ShowMessage('  그룹웨어 결재 진행상태 점검중 오류발생...' + #13 + e.message);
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

procedure DBGrid2GW(asDocCls: string; aiURLID: integer; aoDataSet: TDataSet; asTableName: string; aiDataIndex: integer;abAllUpdate:Boolean=False);
var
   sURL: string;
   ADOQry: TADOQuery;

   iDocNo, idx: integer;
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
               ShowMessage(' 그룹웨어로 전송할 문서번호 조회중 오류가 발생하였습니다.  ');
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
               ShowMessage('Error');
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
               if not insertGWData(asDocCls, aoDataSet, asTableName, iDocNo, idx, ((idx = 0)or(abAllUpdate))  ) then
               begin
                  // 에러 발생하면 롤백후 종료
                  Rollback_Work(ADOQry);
                  ShowMessage('Error');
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
               ShowMessage(' 그룹웨어로 전송할 문서번호 조회중 오류가 발생하였습니다.  ');
            end
            else
            begin
               // 그룹웨어 전송을 위한 url을 조합한다.

               if LowerCase(getADOConn.DefaultDatabase) = 'mis' then
               begin
                  sURL := GW_URL_STRING_REAL[aiURLID];
               end
               else
               begin
                  sURL := GW_URL_STRING_DEV[aiURLID];
               end;

               case aiURLID of
                  1:
                     begin
                        sURL := StringReplace(sURL, GW_EMPNO_FIELDNM, getLoginUserID, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FORM_FIELDNM, asDocCls, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FIELD_FIELDNM, ADOQry.FieldByName('DOC_NO').AsString, [rfReplaceAll]);
                     end;
                  2:
                     begin
                        sURL := StringReplace(sURL, GW_EMPNO_FIELDNM, getLoginUserID, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FORM_FIELDNM, ADOQry.FieldByName('GW_DOCID').AsString, [rfReplaceAll]);
                        sURL := StringReplace(sURL, GW_FIELD_FIELDNM, ADOQry.FieldByName('DOC_NO').AsString, [rfReplaceAll]);
                     end;
               else
                  ShowMessage('그룹웨어 양식 호출주소가 잘못지정 되었습니다.');
               end;

               // 익스 플로러를 사용하여 url을 오픈한다.
               //ShellExecute(0, 'open', '"C:\Program Files\Internet Explorer\IEXPLORE.EXE"', PAnsiChar(sURL), nil, SW_SHOW);
               ShellExecute(0, 'open', PAnsiChar(sURL), '', '', SW_SHOWDEFAULT);
               ADOQry.SQL.Text := sURL;
               //ADOQry.SQL.SaveToFile('C:\GWURL.TXT');
            end;

            Close;
         end;

      except
         on e: exception do
         begin
            Rollback_Work(ADOQry);
            ShowMessage(e.message + #13 + '  결재 자료 전송 실패...');
         end;
      end;

   finally
      ADOQry.Close;
      ADOQry.Free;
   end;
end;

function insertGWData(asDocCls: string; aoDataSet: TDataSet; asTableName: string; iDocNo, aiDataIndex: integer; isMulti: Boolean): Boolean;
var
   sGWDocID: string;
   sReportContents, sPrimaryKeyCols, sDocIDSQL, sDraftSQL, sRejecSQL, sEndSQL: string;

   iPosFrom, iPosTo: integer;
   ADOCmd: TADOCommand;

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
         on e: exception do
         begin
            Result := False;
            ShowMessage(e.message + #13 + ADOCmd.CommandText);
         end;
      end;

   finally
      ADOCmd.Free;
   end;
end;

procedure GenerateUpdateQuery(aoDataSet: TDataSet; asTableName: string; var asDocIDSQL, asDraftSQL, asRejecSQL, asEndSQL: string);
var
   sPKCols, sWHERESQL: string;
   PKColsList: TStringList;
   PKColValueList: TStringList;
   WHEREPos, idx: integer;

   loField: TField;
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
               ShowMessage('지정된 DBGrid또는 DataSet에 프라이머리 키 컬럼이 지정되어있지 않습니다.' + #13 + '전산실로 연락 바랍니다.');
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
         asDocIDSQL := asDocIDSQL + sWHERESQL + ';';
         asDraftSQL := asDraftSQL + sWHERESQL + ';';
         asRejecSQL := asRejecSQL + sWHERESQL + ';';
         asEndSQL := asEndSQL + sWHERESQL + ';';
      except

      end
   finally
      PKColsList.Free;
      PKColValueList.Free;
   end;
end;

function GetPrimaryKeyCols(asTableName: string): string;
var
   ADOQry: TADOQuery;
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

function DataSet2String(aoDataSet: TDataSet; nRow: Integer; isXML: Boolean = True): string;
var
   cCol: Integer;
   lsFieldName, lsFieldValue: string;

   function GenColData(Source: string): string;
   begin
      // 데이터간 구분자로 사용되는 문자가 들어있으면 같은 모양의 전각문자로 변경한다.
      Source := Trim(Source);
      Result := StringReplace(Source, ';', '；', [rfReplaceAll]);
      Result := StringReplace(Source, '=', '＝', [rfReplaceAll]);
   end;

   function GenFieldName(Source: string): string;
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

function GetMultiByteLength(Val: String; len: Integer): Integer;
var
  p: pChar;
  tm : TMbcsByteType;
  idx: integer;
begin
  p := pChar(Val);
  Result := 0; idx := 0;
  while (idx <= len) do begin
    tm := StrByteType(@p[idx], 0);
    if (tm = mbLeadByte) then begin
      Inc(Result); inc(idx);
    end;
    inc(idx)
  end;
end;


////////////////////////////////////////////////////////////////////////////////
//2021.03.12 장치 GW용 -start
procedure ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ : string);
var
    sDate, File_Name, Path_String,
    CONN_FORMID,CONN_DOCTITLE ,CONN_DOCID, DOCID, DOCGUBN, DOCTYPE: string;
    sHtml_String, S_Html,M_Html, E_Html,TempString : Variant ;
    i ,j  : Integer;
    CDSet1N, aQuery: TADOQuery;
    ADOCmd: TADOCommand;
    Data    : TStringStream;
    StringStream : TStringStream;
    StringList : TStringList;
    memolen : Integer;
    CONN_SEQ, DOC_STAT, DOC_SEQ, CONN_STAT : Integer;
    CONN_DOCGUBN, CONN_DOCTYPE : string;
    mulLen: Integer;
    MemoryStream : TMemoryStream;
    TmpString : String;
    strLength : Integer;
    KEYID  : String;
    FORMID : String;
    asFormID : String;
    asDeptCD : String;
    asUserID : String;
    asKeyID : String;
    CONN_KEYID  : String;
    CONN_STATUS : String;

begin
     CONN_FORMID :=S_CONN_FORMID  ;
     j:=0;

     GEWaitFrm := TGEWaitFrm.create(Application);
     GEWaitFrm.Hide;

//     If (CONN_FORMID ='VAC0') Or (CONN_FORMID ='VAC1')  Or (CONN_FORMID ='VAC5') Then
     // 1. 휴가신청서(년차, 특별휴가, 반차, 생휴, 기타휴가)
     IF (CONN_FORMID ='VAC0') THEN
     BEGIN
//          sHtml_String := GEWaitFrm.GW_1.Text;
          sHtml_String := GEWaitFrm.GW_1_1.Text;
     END
     // 2. 병가신청서
     ELSE IF (CONN_FORMID ='VAC1') THEN
     BEGIN
          sHtml_String := GEWaitFrm.GW_1_2.Text;
     END
     // 3. 출장신청서
     ELSE IF (CONN_FORMID ='VAC2') THEN
     BEGIN
          sHtml_String := GEWaitFrm.GW_1_3.Text;
     END
     // 4. 조퇴신청서
     ELSE IF (CONN_FORMID ='VAC3') THEN
     BEGIN
          sHtml_String := GEWaitFrm.GW_1_4.Text;
     END
     // 5. 경조비신청서
     ELSE IF (CONN_FORMID ='VAC4') THEN
     BEGIN
          sHtml_String := GEWaitFrm.GW_1_5.Text;
     END
     // 6. 기타(휴가신청서)
     ELSE
     BEGIN
          sHtml_String := GEWaitFrm.GW_1_1.Text;
     END;


     GEWaitFrm.Free;

     Path_String := GetCurrentDir;
     Path_String := Path_String + '\mail';
     CreateDir(Path_String);

     CDSet1N := TADOQuery.Create(Application);
     CDSet1N.Connection := GADMCOS.ADOConn;

     WITH CDSet1N DO
     BEGIN
          Sql.Clear;
          Sql.BeginUpdate;

          If (CONN_FORMID ='VAC0') Or (CONN_FORMID ='VAC1') Or (CONN_FORMID ='VAC2') Or (CONN_FORMID ='VAC3') Then
          Begin
               Sql.Add(' SELECT  A.ID                            ');
               Sql.Add('       , A.NM                            ');
               Sql.Add('       , B.SDTE                          ');
               Sql.Add('       , B.SEQ  AS BB_SEQ                ');
               Sql.Add('       , E.CODNAME    JOBTYPE_NM         ');
               Sql.Add('       , F.CODNAME    POSRK__NM          ');
               Sql.Add('       , D.DEPT_NM                       ');
               Sql.Add('       , substring(B.SDTE,1,4) SYY       ');
               Sql.Add('       , substring(B.SDTE,5,2) SMM       ');
               Sql.Add('       , substring(B.SDTE,7,2) SDD       ');
               Sql.Add('       , substring(B.EDTE,1,4) EYY       ');
               Sql.Add('       , substring(B.EDTE,5,2) EMM       ');
               Sql.Add('       , substring(B.EDTE,7,2) EDD       ');
               Sql.Add('       , B.DTE_CNT                       ');
               Sql.Add('       , G.CODNAME    CLS_NM             ');
               Sql.Add('       , H.RSN_NM                        ');
               Sql.Add('       , B.CLS_CD                        ');
               Sql.Add('       , B.RSN_CD                        ');
               Sql.Add('       , B.REM                           ');
               Sql.Add('       , A.INTEL                         ');
               Sql.Add('       , J.CODNAME    BNK_NM             ');
               Sql.Add('       , C.PY_BOOK_1                     ');
               Sql.Add('       , H.KYUNGJO_NM                    ');
               Sql.Add('       , H.MONY                          ');
               Sql.Add('       , B.GW_DOCID                      ');
               Sql.Add('       , B.GW_STEP                       ');
               Sql.Add('       /*, B.JOBTYPE_CD                  ');
               Sql.Add('         , B.POSRK_CD                    ');
               Sql.Add('         , B.DEPT_CD                     ');
               Sql.Add('         , B.COST_UNT_CD                 ');
               Sql.Add('         , C.PY_BNK_CD1   */             ');
               Sql.Add(' FROM GAINSAMT A , GAWRKSAT B , GBSALBCT C, CCDEPART D                ');
               Sql.Add('     ,(select CCD, CODNAME from CCCODEST where  CODEGUBN = ''005'') E ');
               Sql.Add('     ,(select CCD, CODNAME from CCCODEST where  CODEGUBN = ''007'') F ');
               Sql.Add('     ,(select CCD, CODNAME from CCCODEST where  CODEGUBN = ''003'') G ');
               Sql.Add('     ,(select CCD, CODNAME from CCCODEST where  CODEGUBN = ''107'') J ');
               Sql.Add('     ,GAVACCDT H                                                      ');
               Sql.Add(' WHERE A.ID  = B.ID                                                   ');
               Sql.Add(' AND   A.ID *= C.ID                                                   ');
               Sql.Add(' AND   B.COST_UNT_CD *= D.DEPT_CD                                     ');
               Sql.Add(' AND   B.JOBTYPE_CD  *= E.CCD                                         ');
               Sql.Add(' AND   B.POSRK_CD    *= F.CCD                                         ');
               Sql.Add(' AND   B.CLS_CD      *= G.CCD                                         ');
               Sql.Add(' AND   C.PY_BNK_CD1  *= J.CCD                                         ');
               Sql.Add(' AND   B.CLS_CD      *= H.CLS_CD                                      ');
               Sql.Add(' AND   B.RSN_CD      *= H.RSN_CD                                      ');
               Sql.Add(' AND   B.ID    = '''+ S_ID      + '''      ');
               Sql.Add(' AND   B.SDTE  = '''+ S_SDTE    + '''      ');
               Sql.Add(' AND   B.CLS_CD= '''+ S_CLS_CD  + '''      ');
          End
          Else if (CONN_FORMID ='VAC4') Then
          Begin
               Sql.Add(' SELECT  A.ID                                                                                         ');
               Sql.Add('       , B.NM                                                                                         ');
               Sql.Add('       , (SELECT CODNAME FROM CCCODEST WHERE  CODEGUBN = ''005'' AND CCD = C.JOBTYPE_CD) AS JOBTYPE_NM');
               Sql.Add('       , (SELECT CODNAME FROM CCCODEST WHERE  CODEGUBN = ''007'' AND CCD = C.POSRK_CD)   AS POSRK__NM ');
               Sql.Add('       , A.KJO_WEEK               AS SDTE                                                             ');
               Sql.Add('       , A.KJO_CD                                                                                     ');
               Sql.Add('       , (SELECT ITM_NM FROM GBPYNMMT WHERE ITM_LAR_CD = ''E3'' AND ITM_SMA_CD = A.KJO_CD) AS KJO_NM  ');
               Sql.Add('       , A.KJO_MONY                                                                                   ');
               Sql.Add('       , A.WEEK_SEQ                                                                                   ');
               Sql.Add('       , A.COST_UNT_CD                                                                                ');
               Sql.Add('       , (SELECT DEPT_NM FROM CCDEPART WHERE DEPT_CD = A.COST_UNT_CD) AS DEPT_NM                      ');
               Sql.Add('       , A.PY_BOOK_1, A.PHONE                                                                         ');
               Sql.Add('   FROM GBKJFEET A, GBSALBCT B, GAINSAMT C                                                            ');
               Sql.Add('  WHERE A.ID       = B.ID                                                                             ');
               Sql.Add('    AND A.ID       = C.ID                                                                             ');
               Sql.Add('    AND A.ID       = '''+ S_ID     +'''                                                               ');
               Sql.Add('    AND A.KJO_CD   = '''+ S_CLS_CD +'''                                                               ');
               Sql.Add('    AND A.KJO_WEEK = '''+ S_SDTE   +'''                                                               ');
               Sql.Add('    AND A.WEEK_SEQ = CONVERT(INT, '''+ S_SEQ   +''')                                                  ');
          End;

          Sql.EndUpdate;
          Open;

          If RecordCount > 0 THen
          BEgin
               First;
               /////////////////////////////////////////////////////////////////////////////////
               //////////A.각 칼럼에 값 insert -start
               while not Eof do
               Begin
                    if (CONN_FORMID ='OT') then
                    begin
                         if j= 0 then
                              sHtml_String := M_Html
                         else
                              sHtml_String := sHtml_String+M_Html;
                    end;
                    for i := 0 to FieldCount - 1 do
                    begin
                         TempString := '@' + Trim(CDSet1N.Fields[i].FieldName);
                         sHtml_String := StringReplace(sHtml_String, Trim(TempString), Trim(CDSet1N.Fields[i].AsString), [rfReplaceAll]);
                         sHtml_String := StringReplace(sHtml_String, '@YEAR'    , copy(S_SYDATE,1,4), [rfReplaceAll]);
                         sHtml_String := StringReplace(sHtml_String, '@MM'      , copy(S_SYDATE,5,2), [rfReplaceAll]);
                         sHtml_String := StringReplace(sHtml_String, '@DD'      , copy(S_SYDATE,7,2), [rfReplaceAll]);

                         IF (CONN_FORMID ='VAC0') THEN
                         BEGIN
                              CONN_DOCTITLE :='휴가신청서(' + CDSet1N.FieldByName('CLS_NM').AsString + ')';
                              FORMID := '2021000004';
                              {
                              IF (CDSet1N.FieldByName('CLS_CD').AsString = '04') OR (CDSet1N.FieldByName('CLS_CD').AsString = '21') OR
                                 (CDSet1N.FieldByName('CLS_CD').AsString = '22') OR (CDSet1N.FieldByName('CLS_CD').AsString = '09') OR (CDSet1N.FieldByName('CLS_CD').AsString = '25') THEN
                              BEGIN
                                   CONN_DOCTITLE :='휴가신청서';
                                   FORMID := '2021000004'; // 휴가신청서
                              END;
                              }
                         END
                         ELSE IF (CONN_FORMID ='VAC1') THEN
                         BEGIN
                              CONN_DOCTITLE :='병가확인서';
                              FORMID := '2021000001';
                         END
                         ELSE IF (CONN_FORMID ='VAC2') THEN
                         BEGIN
                              CONN_DOCTITLE :='출장신청서';
                              FORMID := '2021000002';
                         END
                         ELSE IF (CONN_FORMID ='VAC3') THEN
                         BEGIN
                              CONN_DOCTITLE :='조퇴신청서';
                              FORMID := '2021000003';
                         END
                         ELSE IF (CONN_FORMID ='VAC4') THEN
                         BEGIN
                              CONN_DOCTITLE :='경조금신청서';
                              FORMID := '2021000005';
                         END
                         ELSE
                         BEGIN
                              CONN_DOCTITLE :='휴가신청서(기타)';
                              FORMID := '2021000004';
                         END;

                         IF (CONN_FORMID ='VAC0') Or (CONN_FORMID ='VAC1') Or (CONN_FORMID ='VAC2') Or (CONN_FORMID ='VAC3') THEN
                         BEGIN
                             // 오전반차, 오후반차 하루에 두개가 발생할 수 있으므로 키값에 근태사유(RSN_CD) 추가
                             KEYID  := CONN_FORMID + CDSet1N.FieldByName('RSN_CD').AsString + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString
                             + FormatFloat('0000', CDSet1N.FieldByName('BB_SEQ').AsInteger);
                         END
                         ELSE
                         BEGIN
                             // 경조비신청서는 경조코드(KJO_CD) 키값에 추가
                             KEYID  := CONN_FORMID + CDSet1N.FieldByName('KJO_CD').AsString + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString  + CDSet1N.FieldByName('WEEK_SEQ').AsString;
                         END;

{
                         If (CONN_FORMID ='VAC') OR  (CONN_FORMID ='VAC5') Then
                         begin
                              IF CDSet1N.FieldByName('CLS_CD').AsString = '01' THEN
                              BEGIN
//                                   CONN_DOCTITLE :='휴가신청서('+ CDSet1N.FieldByName('CLS_NM').AsString +')';
                                   CONN_DOCTITLE :='병가확인서';
                                   FORMID := '2021000001'; // 병가확인서
                              END
                              ELSE IF CDSet1N.FieldByName('CLS_CD').AsString = '23' THEN
                              BEGIN
                                   CONN_DOCTITLE :='출장신청서';
                                   FORMID := '2021000002'; // 출장신청서
                              END
                              ELSE IF CDSet1N.FieldByName('CLS_CD').AsString = '07' THEN
                              BEGIN
                                   CONN_DOCTITLE :='조퇴신청서';
                                   FORMID := '2021000003'; // 조퇴신청서
                              END
                              ELSE IF (CDSet1N.FieldByName('CLS_CD').AsString = '04') OR (CDSet1N.FieldByName('CLS_CD').AsString = '21') OR
                                      (CDSet1N.FieldByName('CLS_CD').AsString = '22') OR (CDSet1N.FieldByName('CLS_CD').AsString = '09') THEN
                              BEGIN
                                   CONN_DOCTITLE :='휴가신청서';
                                   FORMID := '2021000004'; // 휴가신청서
                              END;

                              KEYID  := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString;

                              //05:결근, 06:지각, 07:조퇴, 10:기타, 11:교육
                              //12:공상, 14:정직, 15:대기, 16:출장, 22:단축근무
//                              ELSE IF (CDSet1N.FieldByName('CLS_CD').AsString = '05') OR (CDSet1N.FieldByName('CLS_CD').AsString = '06')
//                                   OR (CDSet1N.FieldByName('CLS_CD').AsString = '07') OR (CDSet1N.FieldByName('CLS_CD').AsString = '10')
//                                   OR (CDSet1N.FieldByName('CLS_CD').AsString = '11') OR (CDSet1N.FieldByName('CLS_CD').AsString = '12')
//                                   OR (CDSet1N.FieldByName('CLS_CD').AsString = '14') OR (CDSet1N.FieldByName('CLS_CD').AsString = '15')
//                                   OR (CDSet1N.FieldByName('CLS_CD').AsString = '16') OR (CDSet1N.FieldByName('CLS_CD').AsString = '22')   THEN    //22:단축근무
//                              BEGIN
//                                   CONN_DOCTITLE :='근태신고서('+ CDSet1N.FieldByName('CLS_NM').AsString +')';
//                              END;

                              //2017.11 -e
//                              CONN_DOCGUBN  :='1';  //세로양식 : 1, 가로양식 2
//                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
//                              DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString;
                              //sHtml_String := StringReplace(sHtml_String, '@GUN_BUN'      , '휴가', [rfReplaceAll]) ;

                         END
                         ELSE If (CONN_FORMID ='VAC6') Then//2020.02.06난임치료휴가(VAC6) 분리
                         BEGIN
                              CONN_DOCTITLE :='휴가원('+ CDSet1N.FieldByName('CLS_NM').AsString +')';
                              CONN_DOCGUBN  :='1';  //세로양식 : 1, 가로양식 2
                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
                              DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString;
                         END
                         ELSE If (CONN_FORMID ='VAC7') Then//2020.02.06 (청가)가족돌봄휴가(VAC7) 분리
                         BEGIN
                              CONN_DOCTITLE :='휴가원('+ CDSet1N.FieldByName('CLS_NM').AsString +')';
                              CONN_DOCGUBN  :='1';  //세로양식 : 1, 가로양식 2
                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
                              DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString;
                         END
                         //VAC1 : 휴직원
                         //2020.01 VAC8 : 육아휴직(휴직원)
                         //else  if (CONN_FORMID ='VAC1') OR  (CONN_FORMID ='VAC8') then
                         else  if (CONN_FORMID ='VAC1') then
                         //2020.02.06 (청가)가족돌봄휴가(VAC7), 육아휴직(VAC8), 난임치료휴가(VAC6) 분리
                         begin
                              //이전소스) 2017.11
                              //CONN_DOCTITLE :='휴직원';
                              //2017.11 -s
                              CONN_DOCTITLE :='휴직원('+ CDSet1N.FieldByName('RSN_NM').AsString +')';
                              //2017.11 -e
                              CONN_DOCGUBN  :='1';  //세로양식 : 1, 가로양식 2
                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
                              DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString;
                              //sHtml_String := StringReplace(sHtml_String, '@GUN_BUN'      , ' ', [rfReplaceAll]);
                         end
                         ELSE IF (CONN_FORMID ='VAC8') THEN  //2020.02.06 육아휴직(VAC8) 분리
                         BEGIN
                              CONN_DOCTITLE :='휴직원('+ CDSet1N.FieldByName('RSN_NM').AsString +')';
                              CONN_DOCGUBN  :='1';  //세로양식 : 1, 가로양식 2
                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
                              DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('SDTE').AsString;
                         END
                         //VAC3 : 경조비 신청서
                         else  if (CONN_FORMID ='VAC3') then
                         begin
                              CONN_DOCTITLE :='경조비 신청서';
                              CONN_DOCGUBN  :='1';  //세로양식 : 1, 가로양식 2
                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
                              DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('KJO_WEEK1').AsString + CDSet1N.FieldByName('KJO_CD').AsString;
                         end
                         //OT : 시간외 근무확인
                         else  if (CONN_FORMID ='OT') then
                         begin
                              //이전소스) 2017.11 시간외 수정 -s
//                              CONN_DOCTITLE :='시간외 근무확인';
//                              CONN_DOCGUBN  :='2';  //세로양식 : 1, 가로양식 2
//                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
//                      //             DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('DTE1').AsString + CDSet1N.FieldByName('REAPP_CLS').AsString;
//                              DOCID := CONN_FORMID + getLoginUserID + S_SYDATE + CDSet1N.FieldByName('REAPP_CLS').AsString;  // 기존 키값을 활용할 수 없으므로, DocID 값 재정의 이후 원 테이블의 docid 값에 넣어줘야 함.
//                              sHtml_String := StringReplace(sHtml_String, '@STM' , copy(CDSet1N.FieldByName('STM').AsString,1,2)+':'+copy(CDSet1N.FieldByName('STM').AsString,3,2), [rfReplaceAll]);
//                              sHtml_String := StringReplace(sHtml_String, '@ETM' , copy(CDSet1N.FieldByName('ETM').AsString,1,2)+':'+copy(CDSet1N.FieldByName('ETM').AsString,3,2), [rfReplaceAll]);

                              //이전소스) 2017.11 시간외 수정 -e
                              //2017.11 시간외 수정 -s
                              CONN_DOCTITLE :='시간외 근무확인';
                              CONN_DOCGUBN  :='2';  //세로양식 : 1, 가로양식 2
                              CONN_DOCTYPE  :='1';  //수신문 : 1, 내부결재 : 2, 대외문서 : 3, 3자 수신문 : 4, 기타 : 5
                      //             DOCID := CONN_FORMID + CDSet1N.FieldByName('ID').AsString + CDSet1N.FieldByName('DTE1').AsString + CDSet1N.FieldByName('REAPP_CLS').AsString;
                              DOCID := CONN_FORMID + getLoginUserID + S_SYDATE + CDSet1N.FieldByName('REAPP_CLS').AsString;  // 기존 키값을 활용할 수 없으므로, DocID 값 재정의 이후 원 테이블의 docid 값에 넣어줘야 함.

                              sHtml_String := StringReplace(sHtml_String, '@DTE' , copy(CDSet1N.FieldByName('DTE1').AsString,1,4)+'-'+copy(CDSet1N.FieldByName('DTE1').AsString,5,2)+'-'+copy(CDSet1N.FieldByName('DTE1').AsString,7,2), [rfReplaceAll]);
                              sHtml_String := StringReplace(sHtml_String, '@ID' ,CDSet1N.FieldByName('ID').AsString, [rfReplaceAll]);                 //개인번호
                              sHtml_String := StringReplace(sHtml_String, '@NM' ,CDSet1N.FieldByName('NM').AsString, [rfReplaceAll]);                 //근무자
                              sHtml_String := StringReplace(sHtml_String, '@OT_NM' ,CDSet1N.FieldByName('OT_NM').AsString, [rfReplaceAll]);           //업무명
                              sHtml_String := StringReplace(sHtml_String, '@SI_CNT' ,CDSet1N.FieldByName('SI_CNT').AsString, [rfReplaceAll]);         //업무량
                              sHtml_String := StringReplace(sHtml_String, '@OT_WORKAT' ,CDSet1N.FieldByName('OT_WORKAT').AsString, [rfReplaceAll]);   //근무장소
                              sHtml_String := StringReplace(sHtml_String, '@REM' ,CDSet1N.FieldByName('REM').AsString, [rfReplaceAll]);               //TEL
                              sHtml_String := StringReplace(sHtml_String, '@N_BB_KOR' ,CDSet1N.FieldByName('N_BB_KOR').AsString, [rfReplaceAll]);     //근태구분

                              if CDSet1N.FieldByName('STM').AsString <> '' then
                                   sHtml_String := StringReplace(sHtml_String, '@STM' , copy(CDSet1N.FieldByName('STM').AsString,1,2)+':'+copy(CDSet1N.FieldByName('STM').AsString,3,2), [rfReplaceAll])  //근무시간(~부터)
                              else
                                   sHtml_String := StringReplace(sHtml_String, '@STM 부터' , '', [rfReplaceAll]);  //근무시간(~부터)
                              if CDSet1N.FieldByName('ETM').AsString <> '' then
                                   sHtml_String := StringReplace(sHtml_String, '@ETM' , copy(CDSet1N.FieldByName('ETM').AsString,1,2)+':'+copy(CDSet1N.FieldByName('ETM').AsString,3,2), [rfReplaceAll])  //근무시간(~까지)
                              else
                                   sHtml_String := StringReplace(sHtml_String, '@ETM 까지' , '', [rfReplaceAll]);  //근무시간(~까지)
                              sHtml_String := StringReplace(sHtml_String, '@SI_CNT' , CDSet1N.FieldByName('SI_CNT').AsString, [rfReplaceAll]);  //시간
                              //2017.11 시간외 수정 -e

                         end;
}
                    end;
                    inc(j);
                    Next;
               End;
               /////////////////////////////////////////////////////////////////////////////////
               //////////A.각 칼럼에 값 insert -end
          ENd;
{
        if (CONN_FORMID ='OT') then
        begin
            sHtml_String := S_Html+sHtml_String +E_Html ;
          //sHtml_String := sHtml_String + Format('%-20000s',[' ']);
        end;
}
     End;

     CDSet1N.Close;
     CDSet1N.Free;

     Data := TStringStream.Create(sHtml_String);

     try

         Data.Position := Data.Size;
         mulLen:= GetMultiByteLength(Data.DataString, Data.Size);
         Data.WriteString(Format('%' + IntToStr(mulLen) + 's',[' ']));

         Data.Position := 0;

//         If DOCID <> '' Then
         If (KEYID <> '') AND (FORMID <> '') Then
         Begin
              aQuery := TADOQuery.Create(Application);
              aQuery.Connection := GADMCOS.ADOConn;
              with aQuery do
              begin
                   sql.Add('SELECT KEYID                                  ');
                   sql.Add(' FROM GW_CONNDATA                             ');
                   sql.Add('WHERE KEYID       =''' + KEYID + '''          ');
                   open;

                   If isEmpty then
                   Begin
{
                        Close;
                        sql.Clear;
                        sql.Add('INSERT INTO GWRep(                           ');
                        sql.Add('                       DOCNO                 ');
                        sql.Add('                     , SEQ                  )');
                        sql.Add('    VALUES (  ''' +   DOCID    + '''         ');
                        sql.Add('            , 1                             )');
                        ExecSQL;
}

                        Close;
                        sql.Clear;
                        sql.Add('INSERT INTO GW_CONNDATA(                     ');
                        sql.Add('                       KEYID                 ');
                        sql.Add('                     , FORMID                ');
                        sql.Add('                     , USERID                ');
                        sql.Add('                     , DEPTCD                ');
                        sql.Add('                     , TITLE                 ');
                        sql.Add('                     , BODYHTML              ');
                        sql.Add('                     , STATUS                ');
                        sql.Add('                     , DOCID                 ');
                        sql.Add('                     , REGDATE               ');
                        sql.Add('                     , UPDATEDATE           )');
                        sql.Add('    VALUES (  ''' +   KEYID     + '''        ');
                        sql.Add('            , ''' +   FORMID    + '''        ');
//                        sql.Add('            , ''' +   S_ID      + '''        ');
//                        sql.Add('            , ''' +   S_DEPT_CD + '''        ');
                        sql.Add('            , ''' +   s_UserId  + '''        ');    // 2021.06.15 송과장님 요청에 따라, 본인 외 다른 인원이 근태 대신 입력할수 있도록 수정하여 근태발생 대상자를 로그인 유저로 변경
                        sql.Add('            , ''' +   s_UserDept + '''       ');    // 2021.08.17 송과장님 요청에 따라, 본인 외 다른 인원이 근태 대신 입력할수 있도록 수정하여 근태발생 대상자를 로그인 유저로 변경
                        sql.Add('            , ''' + CONN_DOCTITLE + '''      ');
                        sql.Add('            ,:CONN_DOCBODY                   ');
                        sql.Add('            , ''INT''                        ');    // 최초등록 : INP(의미없음), 기안시(결재창 호출 전) : INT
                        sql.Add('            , null                           ');
                        sql.Add('            , getdate()                      ');
                        sql.Add('            , NULL                          )');
                        Parameters.ParamByName('CONN_DOCBODY').LoadFromStream(Data, ftMemo);

                        ExecSQL;
    
                        /////B-2.GWRep_Conn insert -end
                        /////B-3 원 테이블에 연동 구분값 업데이트-start
                        Close;
                        sql.Clear;
{
                        If (CONN_FORMID ='OT')  Then
                        Begin
                             sql.Add(' UPDATE  GASPWRKT                              ');
                             sql.Add(' SET     GW_DOCID  = ''' +  DOCID  + '''       ');
                             sql.Add(' WHERE   DTE >= '''+ copy(S_SDTE,1,8)    + ''' ');
                             sql.Add('  AND    DTE <= '''+ copy(S_SDTE,9,8)    + ''' ');
                             if trim(S_ID) <> '' then
                                  sql.Add('  AND    ID       = '''+ S_ID      + '''       ');
                             ExecSQL;
                        End ;
}
                        /////B-3 원 테이블에 연동 구분값 업데이트-end
                        misToGWinterface(FORMID, s_UserDept, s_UserId, KEYID);  //2021.08.17 로긴 아이디, 부서 변경...
//                        misToGWinterface(FORMID, S_DEPT_CD, S_ID, KEYID);
                        //misToGWinterface(FORMID, S_DEPT_CD, S_ID, KEYID);
                   End
                   Else
                   Begin
                        Close;
                        sql.Clear;
                        sql.Add('SELECT KEYID, STATUS                       ');
                        sql.Add(' FROM GW_CONNDATA                          ');
                        sql.Add('WHERE KEYID    =  ''' + KEYID + '''        ');
                        open;
                        CONN_KEYID  := FieldbyName('KEYID').AsString;
                        CONN_STATUS := FieldbyName('STATUS').AsString;

                        //If (CONN_STAT = 1) OR (CONN_STAT = 2) Then  //2017.09.21 그룹웨어 로그인창 열었다 닫은 경우는 재기안할 수 있도록 수정
                        IF (CONN_STATUS = 'ING') Then  // 결재 진행중
                        Begin
                             ShowMessage('그룹웨어 결재 진행중 입니다.');
                             Exit;
                        End
                        Else If (CONN_STATUS = 'LSN') Then  // 결재완료
                        Begin
                             ShowMessage('그룹웨어 결재가 완료된 문서 입니다.');
                             Exit;
                        End
                        Else // RCL : 회수, RTN : 반송
                        Begin

                             Close;
                             sql.Clear;
                             sql.Add(' INSERT INTO GW_CONNHISTORY            ');
                             sql.Add(' SELECT A.KEYID                        ');
                             sql.Add('      , A.FORMID                       ');
                             sql.Add('      , A.USERID                       ');
                             sql.Add('      , (SELECT NM FROM GAINSAMT       ');
                             sql.Add('          WHERE ID = A.USERID)         ');
                             sql.Add('      , A.DEPTCD                       ');
                             sql.Add('      , A.TITLE                        ');
                             sql.Add('      , A.STATUS                       ');
                             sql.Add('      , A.DOCID                        ');
                             sql.Add('      , getdate()                      ');
                             sql.Add('   FROM GW_CONNDATA A                  ');
                             sql.Add('  WHERE A.KEYID =  ''' + KEYID + '''   ');
                             ExecSQL;

                             Close;
                             sql.Clear;
                             sql.Add(' UPDATE  GW_CONNDATA                             ');
                             sql.Add(' SET     FORMID     = ''' + FORMID        + ''', ');
//                           sql.Add('         USERID     = ''' + S_ID          + ''', ');
//                           sql.Add('         DEPTCD     = ''' + S_DEPT_CD     + ''', ');
                             sql.Add('         USERID     = ''' + s_UserId      + ''', '); // 2021.06.15 송과장님 요청에 따라, 본인 외 다른 인원이 근태 대신 입력할수 있도록 수정하여 근태발생 대상자를 로그인 유저로 변경
                             sql.Add('         DEPTCD     = ''' + s_UserDept     + ''','); // 2021.08.17 송과장님 요청에 따라, 본인 외 다른 인원이 근태 대신 입력할수 있도록 수정하여 근태발생 대상자를 로그인 유저로 변경
                             sql.Add('         TITLE      = ''' + CONN_DOCTITLE + ''', ');
                             sql.Add('         BODYHTML   = :CONN_DOCBODY            , ');
                             sql.Add('         STATUS     = ''INT''                  , ');
                             sql.Add('         UPDATEDATE = getdate()                  ');
                             sql.Add(' WHERE   KEYID     = ''' +   KEYID    + '''      ');
                             Parameters.ParamByName('CONN_DOCBODY').LoadFromStream(Data, ftMemo);
                             ExecSQL;
                             
{
                             Close;
                             sql.Clear;
                             sql.Add('INSERT INTO GWDoc(                           ');
                             sql.Add('                       DOCNO                 ');
                             sql.Add('                     , SEQ                   ');
                             sql.Add('                     , USERID                ');
                             sql.Add('                     , STAT                  ');
                             sql.Add('                     , C_DTE                 ');
                             sql.Add('                     , E_DTE                 ');
                             sql.Add('                     , TITLE                 ');
                             sql.Add('                     , BODY                  ');
                             sql.Add('                     , DOCGUBN               ');
                             sql.Add('                     , DOCTYPE     )         ');
                             sql.Add('    VALUES (  ''' +   DOCID    + '''         ');
                             sql.Add('            , :CONN_SEQ                      ');
                             sql.Add('            , ''' + s_UserId + '''           ');
                             sql.Add('            , 1                              ');
                             sql.Add('            , getdate()                      ');
                             sql.Add('            , null                           ');
                             sql.Add('            , ''' + CONN_DOCTITLE + '''      ');
                             sql.Add('            ,:CONN_DOCBODY                   ');
                             sql.Add('            , ''' + CONN_DOCGUBN + '''       ');
                             sql.Add('            , ''' + CONN_DOCTYPE + '''      )');
                             Parameters.ParamByName('CONN_SEQ').Value := CONN_SEQ + 1;
                             Parameters.ParamByName('CONN_DOCBODY').LoadFromStream(Data, ftMemo);

//sql.SaveToFile('c:\gw_html.txt');
                             ExecSQL;


                             /////B-2.GWRep_Conn insert -end
                             /////B-3 원 테이블에 연동 구분값 업데이트-start
                          Close;
                          sql.Clear;
                          If (CONN_FORMID ='OT')  Then
                          Begin
                              sql.Add(' UPDATE  GASPWRKT                              ');
                              sql.Add(' SET     GW_DOCID  = ''' +  DOCID  + '''       ');
                              sql.Add(' WHERE   DTE >= '''+ copy(S_SDTE,1,8)    + ''' ');
                              sql.Add('  AND    DTE <= '''+ copy(S_SDTE,9,8)    + ''' ');
                              if trim(S_ID) <> '' then
                              sql.Add('  AND    ID       = '''+ S_ID      + '''       ');
                              ExecSQL;
                          End ;
                          /////B-3 원 테이블에 연동 구분값 업데이트-end
}
//                          misToGWinterface(DOCID, CONN_SEQ + 1);
//                          misToGWinterface(FORMID, S_DEPT_CD, S_ID, KEYID);
                          misToGWinterface(FORMID, s_UserDept, s_UserId, KEYID); // 2021.06.15 송과장님 요청에 따라, 본인 외 다른 인원이 근태 대신 입력할수 있도록 수정하여 근태발생 대상자를 로그인 유저로 변경
                          //misToGWinterface(asFormID, asDeptCD, asUserID, asKeyID);
                      End;
                 End;
              End;
              aQuery.Close;
              aQuery.Free;
           End;
    finally
           Data.Free;
    end;

end;
//2021.03.12 장치 GW용 -end
///////////////////////////////////////////////////////////

procedure misToGWinterface(asFormID, s_UserDept, s_UserId, asKeyID: string);
var
  sURL: string;
  ADOQry: TADOQuery;
  iDocNo, idx: integer;
  sConnKey: string;
begin
   ADOQry := TADOQuery.Create(nil);
   try
      ADOQry.Connection := getADOConn;


    { //test할 때 막기 - START
      if LowerCase(getADOConn.DefaultDatabase) = 'mis' then
      begin
         sURL := GW_URL_STRING;
      end
      else
      begin
         sURL := GW_URL_STRING2;
      end;
      //test할 때 막기 - END
     }

      sConnKey := '';
//      sConnKey := StringReplace(base64encode(asFormID + ':' + asDeptCD + ':' +  asUserID + ':' + asKeyID), #$D#$A, '', [rfReplaceAll]);
      sConnKey := StringReplace(base64encode(asFormID + ':' + s_UserDept + ':' +  s_UserId + ':' + asKeyID), #$D#$A, '', [rfReplaceAll]);

      if LowerCase(getADOConn.DefaultDatabase) = 'mis' then
      begin
          //2020.04.10 실서버
          sURL := GW_URL_STRING_REAL + sConnKey;
      end
      else
      begin
          //2020.04.10 개발로 붙일때
          sURL := GW_URL_STRING_DEV + sConnKey;
      end;

//      sURL := GW_URL_STRING;
//      sURL := GW_URL_STRING2;

//      sURL := StringReplace(sURL, GW_DOCNO_FIELDNM, asDocID, [rfReplaceAll]);
//      sURL := StringReplace(sURL, GW_SEQ_FIELDNM, inttostr(asDocSEQ), [rfReplaceAll]);

      //ShellExecute(0, 'open', '"C:\Program Files\Internet Explorer\IEXPLORE.EXE"', PAnsiChar(sURL), nil, SW_SHOW);
      ShellExecute(0, 'open', PAnsiChar(sURL), '', '', SW_SHOWDEFAULT);

   finally
      ADOQry.Close;
      ADOQry.Free;
   end;
end;

function Rerurn_GWStatus(GwPram: string): Integer;
var
   ADOQry: TADOQuery;
begin
   ADOQry := TADOQuery.Create(Application);
   ADOQry.Connection := GADMCOS.ADOConn;

   // 그룹웨어 연동문서 상태값(STATUS)
   // 1번 'INP', 'INT' : MIS 에서 최초 자료 등록 단계이며, 두개 다 같은 개념으로 'INT'로 사용 함.
   // 2번 'ING'        : 기안자가 상신한 상태(결재 진행중)
   // 3번 'RCL'        : 기안자가 문서를 회수 한 상태
   // 4번 'RTN'        : 결재자가 반송 처리한 문서
   // 5번 'LSN'        : 기안부서 최종 결재완료 상태
   // 6번 'SRT'        : 수신부서에서 회송처리 한 상태
   WITH ADOQry do
   BEGIN
        sql.Add('SELECT CASE WHEN (STATUS = ''INP'') OR (STATUS = ''INT'') THEN 1   ');
        sql.Add('            WHEN STATUS = ''ING'' THEN 2                           ');
        sql.Add('            WHEN STATUS = ''RCL'' THEN 3                           ');
        sql.Add('            WHEN STATUS = ''RTN'' THEN 4                           ');
        sql.Add('            WHEN STATUS = ''LSN'' THEN 5                           ');
        sql.Add('            WHEN STATUS = ''SRT'' THEN 6                           ');
        sql.Add('            ELSE 7                        END AS GW_STATUS         ');
        sql.Add('  FROM GW_CONNDATA                                                 ');        
        sql.Add(' WHERE KEYID = ''' + GwPram + '''                                  ');
        open;

       // 문서 상태(초기값:1, 기안 및 결재중:2, 회수:3, 반송:4, 기안부서 결재완료:5, 회송:6)
        Result := FieldbyName('GW_STATUS').AsInteger;
   END;

   ADOQry.Close;
   ADOQry.Free;
end;

end.

