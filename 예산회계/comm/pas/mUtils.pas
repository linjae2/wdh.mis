unit mUtils;

interface
uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   stdctrls,
   grids,
   db,
   extctrls,
   mask,
   dbctrls,
   comctrls,
   ADODB,
   AdvGrid, AdvCGrid,
   Variants;

type
   TOperatingSystem = (osUnknown, osWin95, osWin98, osWinNT, osWin2K, osWinXP);

function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;
function RemoveComma(i_money: string): Integer;
function RemoveDateMask(i_date: string): string;
function AddDateMask(i_date: string): string;

procedure grid_clear(i_grid: TAdvColumnGrid); overload;
procedure grid_clear(i_grid: TStringGrid); overload;

function WinOpSys : TOperatingSystem;
function DupRunChk(AClassName : string) : Boolean;
//서버의 현재 시간을 읽어온다.
function GetSysDate : string;
// 서버의 현재날짜를 클라이언트의 전역변수로...(0421)
procedure GetSysDateVar;
procedure DisplayAccInfo(AForm : TForm; AccNo : string;
   AKind, ASave, ABank, ASeqno, AAcct : TObject;
   AGrid : TStringGrid;
   ADte : string;
   AllowClose : Boolean);
procedure qsortGrid(sGrid : TStringGrid; StartIdx, EndIdx, SortIdx : Integer);
procedure QuickSortGrid(sGrid : TStringGrid; StartIdx, EndIdx : Integer;
   SortIdx : string; Descending : Boolean);

function SelectAccnoList(ACombo : TComboBox;
   sfund_kind,
   sSvg_cd,
   sBnk_cd,
   sSeqno : string) : string;
function DateToStr2(dNow : TDateTime) : string;
function StrToDate2(sNow : string) : TDateTime;

function GetAuthority_M(AppName, UserID: String): Boolean;

var
   gUserID : string;
   gUserNM : string;
   gUserDept : string;
   gUserDeptNm : string;
   gUserHospi : string;
   gUserHospiNm : string;

   // 현재날짜 변수
   gSysDate : string;                             // 20040420
   gSysDate_1 : string;                           // 2004-04-20

   // 서울대치과병원사업자등록번호
   gBIZSNO   : string;
   gPRESI    : string;
   gADDR     : string;
   gBIZ_CLS  : string;
   gBIZ_TYPE : string;
   gPHONE    : string;
   gZIPCODE  : String;

const
   PRETAX = '11221';                              //선급법인세 계정코드
   MISUIJA = '11181';                             //미수이자계정코드
   SUSURYO = '51419';                             //기타지급수수료계정코드
   SUIBIJA = '61130';                             //이자수익계정코드
   SNUDH_NM = '서울시장애인치과병원';

implementation

uses
   GCCommon,
   GCCMNDMT;                                      //데이터 모듈

function WinOpSys : TOperatingSystem;
var
   Win95, Win98, WinNT, Win2K, WinXP : boolean;
begin
   Win95 := (Win32MajorVersion = 4) and (Win32MinorVersion = 0)
      and (Win32Platform = VER_PLATFORM_WIN32_WINDOWS);
   Win98 := (Win32MajorVersion = 4) and (Win32MinorVersion = 10)
      and (Win32Platform = VER_PLATFORM_WIN32_WINDOWS);
   WinNT := (Win32MajorVersion = 4) and (Win32MinorVersion = 0)
      and (Win32Platform = VER_PLATFORM_WIN32_NT);
   WinXP := (Win32MajorVersion = 5) and (Win32MinorVersion = 1)
      and (Win32Platform = VER_PLATFORM_WIN32_NT);
   Win2K := (Win32MajorVersion = 5) and (Win32MinorVersion = 0)
      and (Win32Platform = VER_PLATFORM_WIN32_NT);
   Result := osUnknown;                           // default

   if Win95 then
      Result := osWin95
   else
      if Win98 then
      Result := osWin98
   else
      if WinNT then
      Result := osWinNT
   else
      if WinXP then
      Result := osWinXP
   else
      if Win2k then
      Result := osWin2K;
end;

function DupRunChk(AClassName : string) : Boolean;
var
  MuxHandle : THandle;
begin
  MuxHandle := FindWindow(pAnsiChar(AClassName), nil);

  if MuxHandle <> 0 then begin
    if (IDYES <>
        Application.MessageBox(
                '프로그램이 이미 실행중 입니다.' + #10#10
              + '다시 새로운 프로그램을 실행하시겠습니까?' + #10#10
              + '중복실행으로 인한 오류및 시스템 속도저하가 발생할 수 있습니다.'
              , '프로그램 실행 경고!'
              , MB_YESNO + MB_DEFBUTTON2 + MB_ICONEXCLAMATION + MB_APPLMODAL)) then begin
      Halt;
    end;
  end;
  DupRunChk := True;
end;

(*-----------------------------------------------------------------------------------------------
   함수명 : SelectAccnoList(ACombo : TComboBox; sfund_kind, sSvg_cd, sBnk_cd: String)
   개요   : 자금종류,예금종목, 예치기관에 대한 모든 계좌번호를 콤보박스에 설정함..
   인수값 : ACombo : 설정할 콤보박스
            sfund_kind : 자금종류
            sSvg_cd  : 예금종목
            sBnk_cd  : 예치기관
            sSeqno   : 관리일련번호
                   ( 기본정보 Table
                     DataSet.Append전 자금종류+예금종목+관리일련번호 가 기존등록되었는지 체크위해)
------------------------------------------------------------------------------------------------*)

function SelectAccnoList(ACombo : TComboBox;
   sfund_kind, sSvg_cd, sBnk_cd, sSeqno : string) : string;

var
   iLp : Integer;
   vAccNo : Variant;
   ADOQuery : TADOQuery;
begin
   try
      Result := '';

      Screen.Cursor := crHourGlass;
      ACombo.Items.Clear;

      // 정확한 값이 들어올 경우엔 그 값만 비교하기 위함..
      if sfund_kind = '' then
         sfund_kind := '%';
      if sSvg_cd = '' then
         sSvg_cd := '%';
      if sBnk_cd = '' then
         sBnk_cd := '%';
      if sSeqno = '' then
         sSeqno := '%';

      // 2-Tier변경작업(04.3.30) JJY
      ADOQuery := TADOQuery.Create(Application);
      ADOQuery.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery do
      begin
         Close;
         Sql.Clear;
         Sql.Text := 'SELECT DISTINCT ACCNO FROM GCMSVMBT                '
            + ' WHERE FUNDS_KND_CD LIKE rtrim(''' + sfund_kind + ''') '
            + '   AND SVG_CD LIKE rtrim(''' + sSvg_cd + ''')          '
            + '   AND BNK_CD LIKE rtrim(''' + sBnk_cd + ''')          '
            + '   AND SEQNO  LIKE rtrim(''' + sSeqno + ''')          '
            + ' ORDER BY ACCNO                                    ';
         Open;
         First;

         // 건수만큼 배열생성
         vAccNo := VarArrayCreate([0, RecordCount - 1], varVariant);
         iLp := 0;

         while not eof do
         begin
            vAccNo[iLp] := Fields[0].AsString;

            //자금코드, 예금종목, 예치기관,관리번호가 모두 입력될경우
            if (sfund_kind <> '%') and (sSvg_cd <> '%') and (sBnk_cd <> '%') and (sSeqno <> '%') then
               Result := vAccNo[iLp]
            else
               ACombo.Items.Append(vAccNo[iLp]);

            Inc(iLp);

            Next;
         end;
      end;

   finally
      ADOQuery.Free;
      Screen.Cursor := crDefault;
   end;
end;

(*----------------------------------------------------------------------------
  함수개요 : 그리드 정렬하는 함수
  인 자 값 : sGrid      : 정렬하고자 하는 그리드
             StartIdx   : 정렬시작 행
             EndIdx     : 정렬종료 행
             SortIdx    : 정렬기준 열
             Descending : 내림정렬 여부
  작 성 일 :
  사 용 예 : QuickSortGrid(sgd_list1, 1, 10, '1,2,3,4', False)
             (sgd_list1그리드를 1행에서 10행까지
             1~4열의 값들을 기준으로 정렬함..
  ----------------------------------------------------------------------------*)

procedure QuickSortGrid(sGrid : TStringGrid; StartIdx, EndIdx : Integer;
   SortIdx : string; Descending : Boolean);
var
   j : Word;
   sortGrid, tempGrid : TStringGrid;
   iStart, iend : Integer;
   sSortCol : string;

   function UpString(Instring : string) : string;
   var
      tel : byte;
      outstring : string;
   begin
      OutString := InString;
      for tel := 1 to length(Instring) do
         OutString[tel] := upcase(OutString[tel]);
      UpString := OutString;
   end;

begin
   sortGrid := TStringGrid.Create(nil);
   sortGrid.RowCount := sGrid.RowCount;
   sortGrid.ColCount := 2;
   iStart := 1;
   iEnd := 1;
   for j := StartIdx to EndIdx do
   begin
      sortGrid.Cells[0, j] := IntToStr(j);
      while true do
      begin
         if iEnd > Length(SortIdx) then
         begin
            iEnd := 1;
            iStart := 1;
            sSortCol := '';
            break;
         end
         else
         begin
            if iEnd = Length(SortIdx) then
            begin
               if iEnd = iStart then
                  sSortCol := Copy(SortIdx, iStart, 1)
               else
               begin
                  sSortCol := Copy(SortIdx, iStart, iEnd - iStart + 1);
                  iStart := iEnd + 1;
               end;
            end
            else
               if Copy(SortIdx, iEnd, 1) = ',' then
            begin
               sSortCol := Copy(SortIdx, iStart, iEnd - iStart);
               iStart := iEnd + 1;
            end;
            if sSortCol <> '' then
               sortGrid.Cells[1, j] := sortGrid.Cells[1, j] + sGrid.Cells[StrToInt(sSortCol), j];

            iEnd := iEnd + 1;
         end;

      end;

   end;

   for j := StartIdx to EndIdx do
      SortGrid.Cells[1, j] := UpString(SortGrid.Cells[1, j]);

   qsortGrid(sortGrid, StartIdx, EndIdx, 1);

   tempGrid := TStringGrid.Create(nil);
   tempGrid.RowCount := sGrid.RowCount;
   tempGrid.ColCount := sGrid.ColCount;

   for j := StartIdx to EndIdx do
      tempGrid.rows[j] := sGrid.rows[StrToInt(sortGrid.Cells[0, j])];
   for j := StartIdx to EndIdx do
      sGrid.rows[j] := tempGrid.rows[j];
   sortGrid.Free;
   if Descending then
   begin
      for j := EndIdx downto StartIdx do
         sGrid.rows[EndIdx - j + StartIdx] := tempGrid.rows[j];
   end;
   tempGrid.Free;
end;
(*----------------------------------------------------------------------------
  함수개요 : 그리드 정렬하는 sub함수
  인 자 값 : sGrid : 정렬하고자 하는 그리드
             StartIdx : 정렬시작 행
             EndIdx   : 정렬종료 행
             SortIdx  : 정렬기준 열
  작 성 일 :
  수 정 일 :
  수정내역 :
  ----------------------------------------------------------------------------*)

procedure qsortGrid(sGrid : TStringGrid; StartIdx, EndIdx, SortIdx : Integer);
var
   x, y : Word;
   temp : string;
   tempRow : TStringList;
   ind : Word;
   fields, i : Word;
begin
   tempRow := TStringList.Create;
   fields := sGrid.ColCount;
   if StartIdx < EndIdx then
   begin
      x := StartIdx;
      y := EndIdx;
      ind := (StartIdx + EndIdx) div 2;
      temp := sGrid.cells[SortIdx, ind];
      while x <= y do
      begin
         while sGrid.cells[SortIdx, x] < temp do
            Inc(x);
         while sGrid.cells[SortIdx, y] > temp do
            Dec(y);

         if (x <= y) then
         begin
            tempRow.Clear;
            for i := 0 to fields - 1 do
               tempRow.Add(sGrid.cells[i, x]);
            if (sGrid.cells[SortIdx, y] <> sGrid.cells[SortIdx, x]) then
            begin
               sGrid.rows[x] := sGrid.rows[y];
               for i := 0 to fields - 1 do
                  sGrid.cells[i, y] := tempRow.Strings[i];
            end;
            Inc(x);
            Dec(y);
         end;
      end;
      tempRow.Free;
      qsortGrid(sGrid, StartIdx, y, SortIdx);
      qsortGrid(sGrid, x, EndIdx, SortIdx);
   end;
end;

(*------------------------------------------------------------------------
  함수명 : DisplayAccInfo
  개요   : 계좌번호에 해당정보를 데이터셋으로 부터 읽어서 해당되는 내용 표시
  인수값 : AForm : TForm       (해당 폼)
           ADataSet : TDataSet    (계좌정보를 갖는데이터 셋)
           AKind    : TObject     (자금종류 콤보박스)
           ASave    : TObject     (예금종목 콤보박스)
           ABank    : TObject     (예치기관 콤보박스)
           ASeqno   : TObject     (관리일련번호표시Edit)
           AAcct    : TObject     (계정과목표시할 콤포넌트)
           AGrid    : TStringGrid (계좌번호여러건 존재시 표시그리드)
           ADte     : String      (해지계좌 허용하지 않을경우 기준일자 )
           AllowClose : Boolean(해지계좌허용여부                       )
--------------------------------------------------------------------------*)

procedure DisplayAccInfo(AForm : TForm; AccNo : string;
   AKind, ASave, ABank, ASeqno, AAcct : TObject;
   AGrid : TStringGrid;
   ADte : string;
   AllowClose : Boolean);
var
   i : Integer;
   vaccno, vacct_cd, vacct_nm,
      vfunds_knd_cd, vfunds_knd_nm,
      vsvg_cd, vsvg_nm, vbnk_cd, vbnk_nm, vseqno : variant;
   ADOQuery : TADOQuery;
begin
   try
      // 2-Tier변경작업(04.3.30) JJY
      ADOQuery := TADOQuery.Create(Application);
      ADOQuery.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery do
      begin
         Close;
         Sql.Clear;
         Sql.Text := 'SELECT a.ACCNO,  a.ACCT_CD, e.ACCT_NM, a.FUNDS_KND_CD, b.CODNAME,  '
            + '       a.SVG_CD, c.CODNAME, a.BNK_CD,  d.CODNAME,      a.SEQNO     '
            + '  FROM GCMSVMBT a, CCCODEST b, CCCODEST c, CCCODEST d, GCCACCTT e  '
            + ' WHERE a.ACCNO         = rtrim(''' + AccNo + ''')                      '
            + '   AND a.FUNDS_KND_CD  = b.CCD                                     '
            + '   AND a.SVG_CD        = c.CCD                                     '
            + '   AND a.BNK_CD        = d.CCD                                     '
            + '   AND a.ACCT_CD       = e.ACCT_CD                                 '
            + '   AND b.CODEGUBN      = ''106''                                   '
            + '   AND c.CODEGUBN      = ''108''                                   '
            + '   AND d.CODEGUBN      = ''107''                                   ';

         if not AllowClose then
            Sql.Add('AND ISNULL(CLOSE_DTE, ''' + ADte + ''') >= ''' + ADte + '''');
         Open;

         vaccno := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vacct_cd := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vacct_nm := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vfunds_knd_cd := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vfunds_knd_nm := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vsvg_cd := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vsvg_nm := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vbnk_cd := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vbnk_nm := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         vseqno := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         First;
         i := 0;
         while not eof do
         begin
            vaccno[i] := Fields[0].AsString;
            vacct_cd[i] := Fields[1].AsString;
            vacct_nm[i] := Fields[2].AsString;
            vfunds_knd_cd[i] := Fields[3].AsString;
            vfunds_knd_nm[i] := Fields[4].AsString;
            vsvg_cd[i] := Fields[5].AsString;
            vsvg_nm[i] := Fields[6].AsString;
            vbnk_cd[i] := Fields[7].AsString;
            vbnk_nm[i] := Fields[8].AsString;
            vseqno[i] := Fields[9].AsString;

            Inc(i);
            Next;
         end;
      end;

      (* 조회된 내용이 없으면 Exit *)
      if ADOQuery.RecordCount <= 0 then
         Exit;

      (* 조회건수가 한건이면 정보를 Display할 콤포넌트 구분에 따라 값 설정 *)
      if ADOQuery.RecordCount = 1 then
      begin
         if AKind.ClassName = 'TComboBox' then
         begin
            TComboBox(AKind).ItemIndex := -1;
            TComboBox(AKind).ItemIndex := TComboBox(AKind).Items.IndexOf(strPAD(vfunds_knd_nm[0], 50, ' ', 'R') +
               vfunds_knd_cd[0]);
         end
         else
            if AKind.ClassName = 'TEdit' then
            TEdit(AKind).Text := vfunds_knd_cd[0]
         else
            if AKind.ClassName = 'TDBEdit' then
            TDBEdit(AKind).Text := vfunds_knd_cd[0];

         if ASave.ClassName = 'TComboBox' then
         begin
            TComboBox(ASave).ItemIndex := -1;
            TComboBox(ASave).ItemIndex := TComboBox(ASave).Items.IndexOf(strPAD(vsvg_nm[0], 50, ' ', 'R') +
               vsvg_cd[0]);
         end
         else
            if ASave.ClassName = 'TEdit' then
            TEdit(ASave).Text := vsvg_cd[0]
         else
            if ASave.ClassName = 'TDBEdit' then
            TDBEdit(ASave).Text := vsvg_cd[0];

         if ABank.ClassName = 'TComboBox' then
         begin
            TComboBox(ABank).ItemIndex := -1;
            TComboBox(ABank).ItemIndex := TComboBox(ABank).Items.Indexof(strPAD(vbnk_nm[0], 50, ' ', 'R')
               + vbnk_cd[0]);
         end
         else
            if ABank.ClassName = 'TEdit' then
            TEdit(ABank).Text := vbnk_cd[0]
         else
            if ABank.ClassName = 'TDBEdit' then
            TDBEdit(ABank).Text := vbnk_cd[0];

         if (ASeqno.ClassName = 'TEdit') then
            TEdit(ASeqno).Text := vseqno[0]
         else
            if (ASeqno.ClassName = 'TDBEdit') then
            TDBEdit(ASeqno).Text := vseqno[0];

         if AAcct <> nil then
         begin
            if AAcct.ClassName = 'TComboBox' then
            begin
               TComboBox(AAcct).ItemIndex := -1;
               TComboBox(AAcct).ItemIndex := TComboBox(AAcct).Items.Indexof(strPAD(vacct_nm[0], 30, ' ', 'R')
                  + vacct_cd[0]);
            end
            else
               if AAcct.ClassName = 'TEdit' then
               TEdit(AAcct).Text := vacct_cd[0]
            else
               if AAcct.ClassName = 'TDBEdit' then
               TDBEdit(AAcct).Text := vacct_cd[0];
         end;
      end
         (* 조회건수가 여러건일경우는 인수로 받은 그리드에 Display *)
      else
      begin
         AGrid.Cells[1, 0] := '자금종류';
         AGrid.Cells[2, 0] := '계정과목';
         AGrid.Cells[3, 0] := '예금종목';
         AGrid.Cells[4, 0] := '예치기관';
         AGrid.Cells[5, 0] := '관리번호';
         AGrid.Cells[6, 0] := '자금코드';
         AGrid.Cells[7, 0] := '계정과목코드';
         AGrid.Cells[8, 0] := '예금종목코드';
         AGrid.Cells[9, 0] := '예치기관코드';

         AGrid.RowCount := ADOQuery.RecordCount + 1;
         for i := 1 to ADOQuery.RecordCount do
         begin
            AGrid.Cells[1, i] := vfunds_knd_nm[i - 1];
            AGrid.Cells[2, i] := vacct_nm[i - 1];
            AGrid.Cells[3, i] := vsvg_nm[i - 1];
            AGrid.Cells[4, i] := vbnk_nm[i - 1];
            AGrid.Cells[5, i] := vseqno[i - 1];
            AGrid.Cells[6, i] := vfunds_knd_cd[i - 1];
            AGrid.Cells[7, i] := vacct_cd[i - 1];
            AGrid.Cells[8, i] := vsvg_cd[i - 1];
            AGrid.Cells[9, i] := vbnk_cd[i - 1];
         end;
         AGrid.BringToFront;
         AGrid.Visible := True;
         AGrid.SetFocus;
      end;
   finally
      ADOQuery.Free;
   end;
end;

(*----------------------------------------------------------------------------
  함 수 명 : GetSysDate
  함수개요 : 서버로 부터 현재일자를 읽어온다.
  리턴구분 : 서버위 현재일('YYYY-MM-DD') -String
  작 성 일 :
  수 정 일 :
  수정내역 :
  ----------------------------------------------------------------------------*)

function GetSysDate : string;
var
   ADOQuery : TADOQuery;
begin
   // 2-Tier변경작업(04.3.31) JJY
   try
      ADOQuery := TADOQuery.Create(Application);
      ADOQuery.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery do
      begin
         Close;
         Sql.Clear;
         Sql.Text := 'SELECT GETDATE()';
         Open;
         First;
         Result := Fields[0].AsString;
         Close;
      end;
   finally
      ADOQuery.Free;
   end;
end;

procedure GetSysDateVar;
var
   ADOQuery : TADOQuery;
begin
   try
      ADOQuery := TADOQuery.Create(Application);
      ADOQuery.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery do
      begin
         Close;
         Sql.Clear;
         Sql.Text := 'SELECT CONVERT(VARCHAR(10), GETDATE(), 112), Str_replace(CONVERT(VARCHAR(10), GETDATE(), 102), ''.'', ''-'')';
         Open;
         First;
         gSysDate := Fields[0].AsString;          // 20040420
         gSysDate_1 := Fields[1].AsString;        // 2004-04-20
         Close;
      end;
   finally
      ADOQuery.Free;
   end;
end;

function DateToStr2(dNow : TDateTime) : string;
begin
   Result := DateToStr(dNow);
   Delete(Result, 5, 1);
   Delete(Result, 7, 1);
end;

function StrToDate2(sNow : string) : TDateTime;
var
   sDate : string;
begin
   if sNow <> '' then
   begin
      sDate := sNow;
      Insert('-', sDate, 5);
      Insert('-', sDate, 8);
      Result := StrToDate(sDate);
   end
   else
   begin
      Result := Date;
   end;
end;

function GetAuthority_M(AppName, UserID: String): Boolean;
var
  ADOQuery : TADOQuery;
begin
   Result := False;
   try
      ADOQuery := TADOQuery.Create(Application);
      ADOQuery.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT MGR_YN                               ');
         Sql.Add('   FROM CCEXUSRT                             ');
         Sql.Add('  WHERE WKPERS   = ''' + Trim(UserID)  + ''' ');
         Sql.Add('    AND FILENAME = ''' + Trim(AppName) + ''' ');
         Open;

         if RecordCount < 1 then
            exit;

         First;

         Result := (AnsiCompareText(Trim(FieldByName('MGR_YN').AsString), 'Y')=0);

         Close;
      end;
   finally
      ADOQuery.Free;
   end;
end;

function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;
begin
     if i_condition then
        result := iv_true
     else
         result := iv_false;
end;

function RemoveComma(i_money: string): Integer;
var
   i: Integer;

   s: string;
begin
     s := '';

     for i := 1 to Length(i_money) do begin
         if i_money[i] = ',' then
            continue
         else
             s := s + i_money[i];
     end;

     Result := StrToIntDef(s, 0);
end;

function RemoveDateMask(i_date: string): string;
begin
     if Length(i_date) >= 10 then
        Result := Copy(i_date,1,4) + Copy(i_date,6,2) + Copy(i_date,9,2)
     else
         Result := i_date;
end;

function AddDateMask(i_date: string): string;
begin
     if Length(i_date) = 8 then
        Result := Copy(i_date,1,4) + '/' + Copy(i_date,5,2) + '/' + Copy(i_date,7,2)
     else
         Result := i_date;
end;

function IsEmptyRow(i_grid: TAdvColumnGrid; ARow: Integer): Boolean;
var
   c: Integer;
begin
     Result := True;
     
     for c := i_grid.FixedCols to i_grid.ColCount - 1 do begin
         if i_grid.Cells[c, ARow] <> '' then begin
            Result := False;
            Break;
         end;
     end;
end;

procedure grid_clear(i_grid: TAdvColumnGrid);
begin
     i_grid.ClearNormalCells;
     i_grid.RowCount := 2;
end;

procedure grid_clear(i_grid: TStringGrid);
var
   r, c: Integer;
begin
     for r := i_grid.FixedRows to i_grid.RowCount - 1 do
         for c := 0 to i_grid.ColCount - 1 do
             i_grid.Cells[c, r] := '';

     i_grid.RowCount := 2;
end;

procedure SQLError(i_message: string);
begin
     ShowMessage('SQL Error in ' + i_message);
end;

end.
