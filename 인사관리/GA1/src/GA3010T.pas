//------------------------------------------------------------------------------
// 프로그램명 : 발령(GA3010S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA3010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Mask, Buttons, Db, OleCtrls, ADODB, Variants,
  AdvCombo, ColCombo;


type
  TGA3010S = class(TForm)
    GroupBox1: TGroupBox;
    Label85: TLabel;
    Label81: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    cbx_YN: TCheckBox;
    Label10: TLabel;
    Label11: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Label2: TLabel;
    Label12: TLabel;
    Label1: TLabel;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    Label3: TLabel;
    DTP_from: TDateTimePicker;
    DTP_to: TDateTimePicker;
    ADOQuery: TADOQuery;
    tmp_GAAPOINT: TADOQuery;
    StatusBar1: TStatusBar;
    ccbClscd: TColumnComboBox;
    ccbBlncd: TColumnComboBox;
    ccbJobcd: TColumnComboBox;
    ccbJobtype: TColumnComboBox;
    ccbWkatcd: TColumnComboBox;
    ccbPosrkcd: TColumnComboBox;
    ccbDutycd: TColumnComboBox;
    medtPystep: TMaskEdit;
    edtCtnt: TEdit;
    edtId: TEdit;
    edtName: TEdit;
    ADOQuery1: TADOQuery;
    procedure bbt_closeClick(Sender: TObject);
    procedure cbx_YNClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure DTP_fromExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure ccbJobtypeChange(Sender: TObject);
    procedure ccbDutycdChange(Sender: TObject);
  private
    { Private declarations }
    fID : String;
    fNM : String;
    fSEQ: String;
    fDTE: String;

    sState        : String;
    sA_ID         : String;
    sA_DTE        : String;
    sA_CLS_CD     : String;
    sA_JOBTYPE_CD : String;
    sA_POSRK_CD   : String;
    sA_DUTY_CD    : String;
    sA_PYSTEP     : String;
    sA_BLN_CD     : String;
    sA_WKAT_CD    : String;
    sA_CTNT       : String;
    sA_EDTE       : String;
    sA_JOB_CD     : String;
    sA_EDIT_ID    : String;
    sJOBTYPE_CD   : String;
    sPOSRK_CD     : String;
    sPYSTEP       : String;
    sJOB_CD       : String;
    sCOST_UNT_CD  : String;
    sENTR_CLS_CD  : String;
    sPYSTEP_DTE   : String;
    sDEPT_CD      : String;
    sEDIT_ID      : String;
    sID           : String;

    procedure SetID(aID: String);
    procedure SetNM(aNM: String);
    procedure SetSeq(aSeq: String);
    procedure SetDte(aDte: String);

    procedure GetCodeList(aQry: TADOQuery; aGubn: String; DoSort: Boolean=True);
    procedure GetDeptList(aQry: TADOQuery);

    procedure SetCombo(aCombo: TColumnComboBox; aCode: String);
    function  GetCode(aCombo: TColumnComboBox): String;
    function  GetMaxDate(ID: String): String;
    function  GetPystepDate(ID: String): String;

    procedure UpdatePystepDte(ID: String; PystepDte: String);
    function  IsOCSUpdate(ID: String): Boolean;

    Function PGAAPOINTData_Update_Procedure : String;
    Function PGAAPOINTData_Insert_Procedure : String;
    Function FMaxSeqResurn(sId,sDte : String) : Integer;
    procedure Update_gbsalbct(id, FDte, TDte, Code: string);

    procedure SetJConbo_S(aCombo: TColumnComboBox; DUTY_CD,  JOBTYPE_CD: String);
    procedure SetDCombo_S(aCombo: TColumnComboBox; DUTY_CD, JOBTYPE_CD: String);

  public
    { Public declarations }
    procedure InitControl;
    procedure InitCombo(aCombo: TColumnComboBox; aCode: String=''; DoSort: Boolean=True);

    procedure DispGAAPOINT;

    function My_Ocs_Update_work(i_id: string): Boolean;

    property ID:    String read fID    write SetID;
    property NM:    String read fNM    write SetNM;
    property SEQ:   String read fSEQ   write SetSeq;
    property DTE:   String read fDTE   write SetDte;
    property State: String read sState write sState;
  end;

var
  GA3010S: TGA3010S;


implementation

uses GA1000T, GADMCOT, mUtils, PCLASS2;

{$R *.DFM}


procedure TGA3010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA3010S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3010S.FormCreate(Sender: TObject);
begin
   Top := 240;
   Left := 50;
end;

procedure TGA3010S.cbx_YNClick(Sender: TObject);
begin
//체크박스의 상테에 따라 종료일자를  Enabled 시킨다.
   DTP_to.Enabled := (cbx_YN.State = cbUnchecked);
end;

procedure TGA3010S.bbt_saveClick(Sender: TObject);
var
  oerrmsg : String;
  scls_cd : string ;
  tmp_Date : TDate;
  sMax_Date : String;
  label NoPYSTEM;
begin
   if (ccbClscd.ItemIndex = -1) then
   begin
      MessageDlg('발령구분을 입력하세요', mtInformation, [mbOK], 0);
      Exit;
   end;

   sMax_Date := '';

   if (StrToIntDef(GetCode(ccbClscd),0) in [37, 38, 81, 82, 83, 84, 85, 86, 87, 88, 89, 34]) then
      sMax_Date := GetMaxDate(fID);

   if Trim(sMax_Date) <> '' then
     tmp_Date := StrToDate2(sMax_Date)
   else
      goto NoPYSTEM;

   Case (StrToIntDef(GetCode(ccbClscd), 0)) of
     37 : tmp_Date := IncMonth(tmp_Date, 18); //19
     38 : tmp_Date := IncMonth(tmp_Date, 18); //19
     81 : tmp_Date := IncMonth(tmp_Date, 25);
     82 : tmp_Date := IncMonth(tmp_Date, 25);
     83 : tmp_Date := IncMonth(tmp_Date, 25);
     84 : tmp_Date := IncMonth(tmp_Date, 31);
     85 : tmp_Date := IncMonth(tmp_Date, 31);
     86 : tmp_Date := IncMonth(tmp_Date, 31);
     87 : tmp_Date := IncMonth(tmp_Date, 31);
     88 : tmp_Date := IncMonth(tmp_Date, 31);
     89 : tmp_Date := IncMonth(tmp_Date, 31);
     34 : tmp_Date := IncMonth(tmp_Date, 16);
   end;

   sMax_Date := FormatDateTime('yyyymm',tmp_Date);

   NoPYSTEM:

//발령사힝을 assign

   sA_ID         := fID;
   sA_DTE        := DateToStr2(DTP_from.Date);  // 발령일자
   sA_CLS_CD     := GetCode(ccbClscd);          // 발령구분
   sA_JOBTYPE_CD := GetCode(ccbJobtype);        // 발령직종
   sA_POSRK_CD   := GetCode(ccbPosrkcd);        // 직급
   sA_DUTY_CD    := GetCode(ccbDutycd);         // 직책
   sA_BLN_CD     := GetCode(ccbBlncd);          // 발령소속
   sA_WKAT_CD    := GetCode(ccbWkatcd);         // 발령근무지
   sA_JOB_CD     := GetCode(ccbJobcd);          // 발령직무
   sA_PYSTEP     := medtPystep.Text;            // 발령호봉
   sA_CTNT       := edtCtnt.Text;               // 발령내역

   if (cbx_YN.State = cbchecked) then           //발령종료일자
      sA_EDTE := DateToStr2(DTP_to.Date);

   sA_EDIT_ID := s_UserId;                      //수정자@


////직원테이블을 갱신한다.

   sENTR_CLS_CD := GetCode(ccbClscd);       // 발령구분
   sID          := fID;                     // 개인번호
   sJOBTYPE_CD  := GetCode(ccbJobtype);     // 발령직종
   sPOSRK_CD    := GetCode(ccbPosrkcd);     // 직급
   sPYSTEP      := medtPystep.Text;         // 발령호봉
   sJOB_CD      := GetCode(ccbJobcd);       // 발령직무
   sDEPT_CD     := GetCode(ccbBlncd);       // 발령소속
   sCOST_UNT_CD := GetCode(ccbWkatcd);      // 발령근무지

   ////호봉승급기준월
   if (Trim(sMax_Date) <> '') and (sMax_Date <> GetPystepDate(fID)) then
   begin
      Case MessageDlg(Format('호봉승급기준월을 %s-%s 으로 변경하시겠습니까 ?', [Copy(sMax_Date,1,4),
                                                                                Copy(sMax_Date,5,2)]),
                      mtConfirmation,[mbYes, mbNo, mbCancel], 0) of
         mrYes :
           begin
              sPYSTEP_DTE := sMax_Date;
           end;
         mrNo : sPYSTEP_DTE := GetPystepDate(fID);
         mrCancel : Exit;
     end;
   end
   else
      sPYSTEP_DTE := GetPystepDate(fID);

   //수정자@
   sEDIT_ID := sUserID ;

   Try
      Screen.Cursor := crHourGlass ;//모래시계시작

      // GAAPOINT 테이블 Insert,Update
      if sState = 'insert' then
         oerrmsg := PGAAPOINTData_Insert_Procedure
      else
         oerrmsg := PGAAPOINTData_Update_Procedure;

      oerrmsg := GAAPOINT3010_U1(sA_ID);

      if (StrToIntDef(GetCode(ccbClscd),0) in [28, 29, 30, 31, 32, 33, 61, 62]) then
      begin
         case (StrToIntDef(GetCode(ccbClscd),0)) of
            28: scls_cd := '1311';
            29: scls_cd := '1302';
            30: scls_cd := '1303';
            31: scls_cd := '1305';
            32: scls_cd := '1312';
            33: scls_cd := '1301';
            61: scls_cd := '1309';
            62: scls_cd := '1310';
         end;
         Update_gbsalbct(Trim(fID), DateToStr2(DTP_from.Date), DateToStr2(DTP_to.Date), scls_cd);
      end;

      if oerrmsg = 'Faile' then
         MessageDlg( '오류가 발생되어 작업이 취소되었습니다 ! ', mtError, [mbOk], 0)
      else
      begin
         MessageDlg( '발령이 완료되었습니다.', mtInformation, [mbOk], 0);          //   <-------------------    이 부분까지만 와도 cousermt에 저장됨
                                                                                   //                       ^
         if Trim(sMax_Date) <> '' then                                             //                       |
            UpdatePystepDte(fID, sPYSTEP_DTE);                                     //                       |
      end;                                                                         //                       |
                                                                                   //                       |
      ////ocs 기초 정보 자료 업데이트.....                                         //                       |
      if IsOCSUpdate(fID) then begin                                               //                       |
         Ocs_Update_work(sA_ID);          //<----------이 부분이 procedure를 call하는 부분인데...        |
                                             //     내가 program로 바꾸었음.... 그런데 실제로는        요기 |
      end;

      //발령이 완료 되었으면 화면을 닫는다.
      bbt_closeClick(Sender);

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
   ModalResult := mrOk;
end;

Function TGA3010S.FMaxSeqResurn(sId,sDte : String) : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;

    with ADOQuery do
    begin
      Sql.Clear;
      if (sState = 'update') then
      begin
          Sql.Add(' SELECT MAX(SEQ) FROM GAAPOINT ');
          Sql.Add(' WHERE ID = ' + '''' + Trim(sId) + ''' ');
          Sql.Add('   AND DTE = ' + '''' + Trim(sDte) + ''' ');
      end
      else
      begin
          Sql.Add(' SELECT MAX(SEQ) FROM GAAPOINT ');
          Sql.Add(' WHERE ID = ' + '''' + Trim(sId) + ''' ');
      end;
      Open;

      if (sState = 'update') then
        Result := fields[0].AsInteger
      else
      begin
        if RecordCount > 0 then
        begin
          Result := fields[0].AsInteger  + 1;
        end
        else
          Result := 1;
      end;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

Function TGA3010S.PGAAPOINTData_Update_Procedure : String;
var
  iResult, sString : String;
  sa_SEQ : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := 'OK';

    if fDTE <> sA_DTE then
       sa_SEQ := FMaxSeqResurn(sA_ID, fDTE)
    else
       sa_SEQ := FMaxSeqResurn(sA_ID, sA_DTE);

    begin_work(ADOQuery);
    begin_work(tmp_GAAPOINT);
    with ADOQuery do
    begin
      Try
        Sql.Clear;
        sString := ' UPDATE GAAPOINT                                 '
                  +' SET                                             '
                  +' 	DTE   	   = RTRIM(''' + sA_DTE +        '''), '
                  +' 	CLS_CD	   = RTRIM(''' + sA_CLS_CD +     '''), '
                  +' 	JOBTYPE_CD = RTRIM(''' + sA_JOBTYPE_CD + '''), '
                  +' 	POSRK_CD	 = RTRIM(''' + sA_POSRK_CD +   '''), '
                  +' 	DUTY_CD	   = RTRIM(''' + sA_DUTY_CD +    '''), '
                  +' 	PYSTEP	   = RTRIM(''' + sA_PYSTEP +     '''), '
                  +' 	BLN_CD	   = RTRIM(''' + sA_BLN_CD +     '''), '
                  +' 	WKAT_CD	   = RTRIM(''' + sA_WKAT_CD +    '''), '
                  +' 	CTNT	     = RTRIM(''' + sA_CTNT +       '''), '
                  +' 	EDTE	     = RTRIM(''' + sA_EDTE +       '''), '
                  +' 	JOB_CD	   = RTRIM(''' + sA_JOB_CD +     '''), '
                  +' 	EDIT_DTE   = CONVERT(CHAR(8),GETDATE(),112),   '
                  +' 	EDIT_ID	   = RTRIM(''' + sA_EDIT_ID +    ''')  '
                  +'  WHERE  ID	 = RTRIM(''' + sA_ID +         ''')  '
                  +'    AND DTE	 = RTRIM(''' + fDTE +        ''') '
                  +'    AND SEQ   = ' + IntToStr(sa_SEQ) + '     ';

        SQL.Text := sString;
        ExecSQL;

        tmp_GAAPOINT.SQL.Clear;
        tmp_GAAPOINT.SQL.Text := 'EXEC PRC_GAAPOINT ''' + sA_ID + ''' ';
        tmp_GAAPOINT.ExecSQL;
        if  Trim(sA_DUTY_CD) <> '' then
        begin
              with ADOQuery do
              begin
                  Sql.Clear;
                  Sql.Add(' UPDATE GAINSAMT            ');
                  Sql.Add(' SET                        ');
                  Sql.Add('    DUTY_CD5 = DUTY_CD4,    ');
                  Sql.Add('    DUTY_CD4 = DUTY_CD3,    ');
                  Sql.Add('    DUTY_CD3 = DUTY_CD2,    ');
                  Sql.Add('    DUTY_CD2 = DUTY_CD1,    ');
                  Sql.Add('    POS_DTE5 = POS_DTE4,    ');
                  Sql.Add('    POS_DTE4 = POS_DTE3,    ');
                  Sql.Add('    POS_DTE3 = POS_DTE2,    ');
                  Sql.Add('    POS_DTE2 = POS_DTE1,    ');
                  Sql.Add('    POS_EDTE5 = POS_EDTE4,  ');
                  Sql.Add('    POS_EDTE4 = POS_EDTE3,  ');
                  Sql.Add('    POS_EDTE3 = POS_EDTE2,  ');
                  Sql.Add('    POS_EDTE2 = POS_EDTE1,  ');
                  Sql.Add('    DUTY_CD1 =  ' + '''' + sA_DUTY_CD +  ''',');
                  Sql.Add('    POS_DTE1 =  ' + '''' + sA_DTE +  ''',');
                  Sql.Add('    POS_EDTE1 = ' + '''' + sA_EDTE +  '''');
                  Sql.Add(' WHERE ID = ' + '''' + sA_ID + '''          ');
                  //showmessage(Sql.Text);
                  ExecSQL;
              end;
        end;

      Except
       on E: Exception  do begin
          rollback_work(ADOQuery );
          rollback_work(tmp_GAAPOINT );
          Result := 'Faile';
          Close;
       end;
      end;
    end;

    commit_work(ADOQuery);
    commit_work(tmp_GAAPOINT);
        
  finally
    Screen.Cursor := crDefault;
  end;
end;


Function TGA3010S.PGAAPOINTData_Insert_Procedure : String;
var
  iResult, sString : String;
  sa_SEQ : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := 'OK';

    sa_SEQ := FMaxSeqResurn(sA_ID,sA_DTE);
    begin_work(ADOQuery);
    begin_work(tmp_GAAPOINT);
    with ADOQuery do begin
      Try
        Sql.Clear;
        sString := ' INSERT INTO GAAPOINT ( '
                  +'      ID,               '
                  +'      DTE,              '
                  +'      CLS_CD,           '
                  +'      JOBTYPE_CD,       '
                  +'      POSRK_CD,         '
                  +'      DUTY_CD,          '
                  +'      PYSTEP,           '
                  +'      BLN_CD,           '
                  +'      WKAT_CD,          '
                  +'      CTNT,             '
                  +'      EDTE,             '
                  +'      JOB_CD,           '
                  +'      EDIT_DTE,         '
                  +'      EDIT_ID,          '
                  +'      SEQ )             '
                  +'  VALUES (              '
                  +'      RTRIM(''' + sA_ID +         '''), '
                  +'      RTRIM(''' + sA_DTE +        '''), '
                  +'      RTRIM(''' + sA_CLS_CD +     '''), '
                  +'      RTRIM(''' + sA_JOBTYPE_CD + '''), '
                  +' 	    RTRIM(''' + sA_POSRK_CD +   '''), '
                  +'      RTRIM(''' + sA_DUTY_CD +    '''), '
                  +'      RTRIM(''' + sA_PYSTEP +     '''), '
                  +'      RTRIM(''' + sA_BLN_CD +     '''), '
                  +' 	    RTRIM(''' + sA_WKAT_CD +    '''), '
                  +'      RTRIM(''' + sA_CTNT +       '''), '
                  +'      RTRIM(''' + sA_EDTE +       '''), '
                  +'      RTRIM(''' + sA_JOB_CD +     '''), '
                  +' 	    CONVERT(CHAR(8),GETDATE(),112)  , '
                  +'      RTRIM(''' + sA_EDIT_ID +    '''), '
                  +'      ' + IntToStr(sa_SEQ) +       ' )';

        Sql.Text := sString;
        //showmessage(sString);
        ExecSQL;

        tmp_GAAPOINT.SQL.Clear;
        tmp_GAAPOINT.SQL.Text := ' EXEC PRC_GAAPOINT ''' + sA_ID + ''' ';
        tmp_GAAPOINT.ExecSQL;

      Except
       on E: Exception  do begin
          rollback_work(ADOQuery );
          rollback_work(tmp_GAAPOINT );
          Result := 'Faile';
          //Close;
       end;
      end;
    end;

    commit_work(ADOQuery);
    commit_work(tmp_GAAPOINT);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3010S.DTP_fromExit(Sender: TObject);
begin
//// 2007-12-03 (+)
   if ccbClscd.ItemIndex < 0 then
   begin
      MessageDlg('발령구분을 먼저 선택하세요', mtWarning, [mbOK], 0);
      if ccbClscd.CanFocus then
         ccbClscd.SetFocus;
      exit;
   end;
///////////////////////////////
   Case StrToIntDef(GetCode(ccbClscd), 0) of
      37 : DTP_to.Date := DTP_from.Date;
      38 : DTP_to.Date := DTP_from.Date;
      81 : DTP_to.Date := IncMonth(DTP_from.Date,1)-1;
      82 : DTP_to.Date := IncMonth(DTP_from.Date,2)-1;
      83 : DTP_to.Date := IncMonth(DTP_from.Date,3)-1;
      84 : DTP_to.Date := IncMonth(DTP_from.Date,4)-1;
      85 : DTP_to.Date := IncMonth(DTP_from.Date,5)-1;
      86 : DTP_to.Date := IncMonth(DTP_from.Date,6)-1;
      87 : DTP_to.Date := IncMonth(DTP_from.Date,1)-1;
      88 : DTP_to.Date := IncMonth(DTP_from.Date,2)-1;
      89 : DTP_to.Date := IncMonth(DTP_from.Date,3)-1;
      34 : DTP_to.Date := DTP_from.Date;
   end;
end;

procedure TGA3010S.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ( key = #13 ) then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
    end;
end;

procedure TGA3010S.Update_gbsalbct(id, FDte, TDte, Code: string);
var
   Msg: string;
begin
   with ADOQuery do
   begin
      Sql.Clear;
      Sql.Add('UPDATE GBSALBCT SET ');
      Sql.Add('  WK_SUS_FDT = ' + QuotedStr(FDte) + ', ');
      Sql.Add('  WK_SUS_TDT = ' + QuotedStr(TDte) + ', ');
      Sql.Add('  WK_SUS_CLS = ' + QuotedStr(Code) + ' ');
      Sql.Add('WHERE ID = ' + QuotedStr(id) + ' ');
      try
         ExecSql;
      except
         on E: Exception do
            Msg := E.Message;
      end;
   end;
end;


procedure TGA3010S.InitCombo(aCombo: TColumnComboBox; aCode: String=''; DoSort: Boolean=True);
var
  i: Integer;
begin
   aCombo.Clear;

   if Trim(aCode) <> '' then
      GetCodeList(ADOQuery, aCode, DoSort)
   else
      GetDeptList(ADOQuery);

   if ADOQuery.RecordCount <= 0 then exit;

   ADOQuery.First;
   for i:=0 to ADOQuery.RecordCount-1 do
   begin
      with aCombo.ComboItems.Add do
      begin
         Strings.Add(ADOQuery.FieldByName('CODNAME').AsString);
         Strings.Add(ADOQuery.FieldByName('CCD').AsString);
      end;
      ADOQuery.Next;
   end;
   aCombo.ItemIndex := -1;
end;

procedure TGA3010S.SetID(aID: String);
begin
   fID := aID;
   edtID.Text := aID;
end;

procedure TGA3010S.SetNM(aNM: String);
begin
   fNM := aNM;
   edtName.Text := aNM;
end;

procedure TGA3010S.SetSeq(aSeq: String);
begin
   fSeq := aSeq;
end;

procedure TGA3010S.SetDte(aDte: String);
begin
   fDte := aDte;
end;


procedure  TGA3010S.GetCodeList(aQry: TADOQuery; aGubn: String; DoSort: Boolean=True);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT CCD, CODNAME         '
                + '   FROM CCCODEST             '
                + '  WHERE CODEGUBN = :CODEGUBN '
                + '    AND YN = ''Y''           ';
      if DoSort then
         SQL.Text := SQL.Text + '  ORDER BY SORT, CCD       ';

      Parameters.ParamByName('CODEGUBN').Value := aGubn;
      Open;
   end;
end;

procedure  TGA3010S.GetDeptList(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT DEPT_CD CCD, DEPT_NM CODNAME  '
                + '   FROM CCDEPART                      '
                + '  WHERE GA_YN IS NOT NULL             ';
      Open;
   end;
end;

procedure TGA3010S.InitControl;
begin
    if (sState = 'insert') then      //입력할때
      Self.Caption := 'GA3010S_발령'
    else
      Self.Caption := 'GA3010S_발령사항수정';

   edtId.Text   := '';
   edtName.Text := '';
   DTP_from.DateTime := StrToDate(Get_SYS_DATE);
   DTP_to.DateTime   := StrToDate(Get_SYS_DATE);

   InitCombo(ccbClscd,   '010');  // 발령구분
   InitCombo(ccbJobcd,   '009');  // 직무
   InitCombo(ccbJobtype, '005');  // 직종
   InitCombo(ccbPosrkcd, '007', False);  // 직급
   InitCombo(ccbDutycd,  '008', False);  // 직책
   InitCombo(ccbBlncd);           // 소속부서
   InitCombo(ccbWkatcd);          // 근무지

   medtPystep.Text := '';
   edtCtnt.Text := '';
end;

procedure TGA3010S.DispGAAPOINT;
begin
   with ADOQuery do
   begin
      Close;
      SQL.Clear;

      SQL.Text := ' SELECT a.ID,                 '
                + '        b.NM,                 '
                + '        a.SEQ,                '
                + '        a.DTE,                '
                + '        a.CLS_CD,             '
                + '        a.JOBTYPE_CD,         '
                + '        a.POSRK_CD,           '
                + '        a.DUTY_CD,            '
                + '        a.PYSTEP,             '
                + '        a.BLN_CD,             '
                + '        a.WKAT_CD,            '
                + '        a.CTNT,               '
                + '        a.EDTE,               '
                + '        a.JOB_CD              '
                + '   FROM GAAPOINT a,           '
                + '        GAINSAMT b            '
                + '  WHERE a.ID  = b.ID          '
                + '    AND a.ID  = :ID           '
                + '    AND a.DTE = :DTE          '
                + '    AND a.SEQ = :SEQ          ';

      Parameters.ParamByName('ID').Value  := fID;
      Parameters.ParamByName('DTE').Value := fDTE;
      Parameters.ParamByName('SEQ').Value := StrToInt(fSEQ);
      Open;

      if RecordCount <= 0 then
         exit;

      edtId.Text   := FieldByName('ID').AsString;
      edtName.Text := FieldByName('NM').AsString;

      DTP_from.DateTime   := StrToDate2(Trim(FieldByName('DTE').AsString));


      if Trim(FieldByName('DTE').AsString) <> '' then
         cbx_YN.State := cbchecked
      else begin
         cbx_YN.State := cbUnchecked;
         DTP_To.DateTime := StrToDate2(Trim(FieldByName('EDTE').AsString));
      end;

      DTP_to.Enabled := cbx_YN.State = cbchecked;

      SetCombo(ccbClscd,   Trim(FieldByName('CLS_CD').AsString));
      SetCombo(ccbJobcd,   Trim(FieldByName('JOB_CD').AsString));
      SetCombo(ccbJobtype, Trim(FieldByName('JOBTYPE_CD').AsString));
//      SetCombo(ccbPosrkcd, Trim(FieldByName('POSRK_CD').AsString));
      SetCombo(ccbDutycd,  Trim(FieldByName('DUTY_CD').AsString));
      SetCombo(ccbBlncd,   Trim(FieldByName('BLN_CD').AsString));
      SetCombo(ccbWkatcd,  Trim(FieldByName('WKAT_CD').AsString));
      medtPystep.Text := Trim(FieldByName('PYSTEP').AsString);
      edtCtnt.Text    := Trim(FieldByName('CTNT').AsString);

      SetJConbo_S(ccbPosrkcd, GetCode(ccbDutycd), GetCode(ccbJobtype));
      SetDCombo_S(ccbPosrkcd, GetCode(ccbDutycd), GetCode(ccbJobtype));
      SetCombo(ccbPosrkcd, Trim(FieldByName('POSRK_CD').AsString));
   end;
end;

procedure TGA3010S.SetCombo(aCombo: TColumnComboBox; aCode: String);
var
  i: Integer;
begin
   if Trim(aCode) = '' then exit;
   for i:=0 to aCombo.ComboItems.Count-1 do
   begin
      if AnsiCompareText(Trim(aCombo.ColumnItems[i, 1]), Trim(aCode)) = 0 then
      begin
         aCombo.ItemIndex := i;
         exit;
      end;
   end;
   aCombo.ItemIndex := -1;
end;

function  TGA3010S.GetCode(aCombo: TColumnComboBox): String;
begin
   Result := '';
   if aCombo.ItemIndex = -1 then
      exit;
   Result := Trim(aCombo.ColumnItems[aCombo.ItemIndex, 1]);
end;

function  TGA3010S.GetMaxDate(ID: String): String;
begin
   Result := '';

   with ADOQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT MAX(DTE)  MDTE     ');
      SQL.Add('   FROM GAAPOINT           ');
      SQL.Add('  WHERE ID     = :ID       ');
      SQL.Add('    AND CLS_CD = ''16''    ');

      Parameters.ParamByName('ID').Value := ID;
      Open;

      if RecordCount < 1 then exit;

      Result := FieldByName('MDTE').AsString;
   end;
end;

function  TGA3010S.GetPystepDate(ID: String): String;
begin
   Result := '';
   with ADOQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT PYSTEP_DTE  PDTE   ');
      SQL.Add('   FROM GAINSAMT           ');
      SQL.Add('  WHERE ID     = :ID       ');

      Parameters.ParamByName('ID').Value := ID;
      Open;

      if RecordCount < 1 then exit;

      Result := FieldByName('PDTE').AsString;
   end;
end;

procedure TGA3010S.UpdatePystepDte(ID: String; PystepDte: String);
begin
   with ADOQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' UPDATE GAINSAMT SET         ');
      SQL.Add('   PYSTEP_DTE = :PYSTEP_DTE  ');
      SQL.Add('  WHERE ID    = :ID          ');

      Parameters.ParamByName('ID').Value         := ID;
      Parameters.ParamByName('PYSTEP_DTE').Value := PystepDte;

      ExecSQL;
   end;
end;

function TGA3010S.IsOCSUpdate(ID: String): Boolean;
begin
   Result := False;

   with ADOQuery do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID                         ');
      SQL.Add('   FROM GAINSAMT                   ');
      SQL.Add('  WHERE ID = :ID                   ');
      SQL.Add('    AND JOBTYPE_CD = ''16''        ');
      SQL.Add('    AND POSRK_CD   = ''25''        ');
      SQL.Add('    AND DEPT_CD    = ''23AO''      ');
      SQL.Add('    AND SUBSTRING(ID, 1,1) = ''R'' ');

      Parameters.ParamByName('ID').Value := ID;
      Open;

      Result := RecordCount > 0;
   end;
end;


procedure TGA3010S.SetJConbo_S(aCombo: TColumnComboBox; DUTY_CD,  JOBTYPE_CD: String);
var
  i: Integer;
  tmpStr: String;
begin
   tmpStr := Trim(JOBTYPE_CD);

   if AnsiCompareText(Trim(aCombo.Hint), tmpStr) = 0 then
      exit;
      
   aCombo.ComboItems.Clear;
   aCombo.Hint := tmpStr;
//   with ADOQuery do
   with tmp_GAAPOINT do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT JOBTYPE_CD, POSRK_CD, NM         ');
      Sql.Add('  FROM GAJOBPOT                         ');
      Sql.Add(' WHERE JOBTYPE_CD = :JOBTYPE_CD         ');
      Sql.Add('ORDER BY CONVERT(INTEGER, JOBTYPE_CD),  ');
      Sql.Add('         CONVERT(INTEGER, POSRK_CD)     ');

      Parameters.ParamByName('JOBTYPE_CD').Value := Trim(JOBTYPE_CD);

      Open;

      if RecordCount < 1 then exit;

      First;

      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('NM').AsString);
            Strings.Add(FieldByName('POSRK_CD').AsString);
         end;
         Next;
      end;

   end;

end;

procedure TGA3010S.SetDCombo_S(aCombo: TColumnComboBox; DUTY_CD, JOBTYPE_CD: String);
var
  tmpCD: String;
begin
   if (Copy(Trim(JOBTYPE_CD),1,1) = '6') or
      (Trim(JOBTYPE_CD) = '') or
      (aCombo.ComboItems.Count < 1) then
      exit;

   if Trim(DUTY_CD) = '1001' then
      tmpCD := '51'
   else if (Trim(DUTY_CD) = '1007')  or
           (Trim(JOBTYPE_CD) = '16') or
           (Trim(JOBTYPE_CD) = '17') then
      tmpCD := '52'
   else if (Trim(DUTY_CD) = '7720') or
           (Trim(DUTY_CD) = '8140') or
           (Trim(DUTY_CD) = '8150') or
           (Trim(DUTY_CD) = '8160') or
           (Trim(DUTY_CD) = '8170') then
      tmpCD := '53'
   else if (Trim(JOBTYPE_CD) = '41') then
      tmpCD := '55'
   else
      tmpCD := '54';

   SetCombo(ccbPosrkcd, tmpCD);
end;

procedure TGA3010S.ccbJobtypeChange(Sender: TObject);
begin
   SetJConbo_S(ccbPosrkcd, GetCode(ccbDutycd), GetCode(ccbJobtype));
   SetDCombo_S(ccbPosrkcd, GetCode(ccbDutycd), GetCode(ccbJobtype));
end;

procedure TGA3010S.ccbDutycdChange(Sender: TObject);
begin
   SetDCombo_S(ccbPosrkcd, GetCode(ccbDutycd), GetCode(ccbJobtype));
end;

function TGA3010S.My_Ocs_Update_work(i_id: string): Boolean;
  function My_GetOcsDept(i_mis_dept: string): string;
  begin
       if i_mis_dept = '11AO' then result := '01'             //진료부
       else if i_mis_dept = '11AA' then result := '01'        //진료과
       else if i_mis_dept = '12AA' then result := '11'        //마취과
       else if i_mis_dept = '13AA' then result := '21'        //보건팀
       else if i_mis_dept = '14AA' then result := ''          //임상병리
       else if i_mis_dept = '15AA' then result := ''          //구강병리
       else if i_mis_dept = '16AA' then result := '41'        //방사선
       else if i_mis_dept = '21AA' then result := '45'        //의무기록
       else if i_mis_dept = '22AA' then result := '42'        //기공
       else if i_mis_dept = '23AA' then result := '22'        //간호팀
       else if i_mis_dept = '24AA' then result := '31'        //행동치료
       else if i_mis_dept = '22AO' then result := ''          //원장실
       else if i_mis_dept = '22BO' then result := '71'        //총무과
       else if i_mis_dept = '22BA' then result := '71'        //총무팀
       else if i_mis_dept = '22BB' then result := '72'        //원무팀
       else if i_mis_dept = '22BC' then result := '99'        //의료정보
       else result := '';
  end;

  function My_GetOcsGroupw(i_ocs_dept: string): string;
  begin
       if i_ocs_dept = '01' then result := 'DO'               //처방그룹
       else if i_ocs_dept = '11' then result := 'DO'          //
       else if i_ocs_dept = '21' then result := 'NU'
       else if i_ocs_dept = '22' then result := 'NU'
       else if i_ocs_dept = '31' then result := 'SC'
       else if i_ocs_dept = '32' then result := 'SC'
       else if i_ocs_dept = '41' then result := 'PR'
       else if i_ocs_dept = '42' then result := 'CT'
       else if i_ocs_dept = '45' then result := 'WO'
       else if i_ocs_dept = '71' then result := 'TT'
       else if i_ocs_dept = '72' then result := 'WO'
       else if i_ocs_dept = '99' then result := 'K1'
       else result := '';
  end;

  function My_GetOcsGroupb(i_groupw, i_meddept: string): string;
  begin
       if i_groupw = 'DO' then begin
          if i_meddept = '01' then result := '02'
          else if i_meddept = '11' then result := '03'
          else result := '02';
       end

       else if i_groupw = 'NU' then begin
            if i_meddept = '21' then result := '02'
            else if i_meddept = '22' then result := '03'
            else result := '02';
       end

       else if (i_groupw = 'SC') or (i_groupw = 'PR') or (i_groupw = 'CT') or (i_groupw = 'K1') then
            result := '01'

       else if i_groupw = 'TT' then
            result := '02'

       else if i_groupw = 'WO' then
            result := 'A1'

       else
           result := '';
  end;
var
   res: Integer;

   v_jobtype,

   i_userid,
   i_hname,

   i_hosptype,
   i_pwupdtt,
   i_password,
   i_grade,
   i_telno,
   i_nurselvl,
   i_nurse,
   i_email,
   i_workdept,
   i_secret,
   i_yyyymmdd,
   i_lsupdt,
   i_lsupsn,
   i_groupw,
   i_groupb,
   i_licencno,
   i_meddept,
   i_wardno,
   i_ename,
   i_fontcolor: string;
begin
     Result := False;

     try
        ADOQuery1.Active := False;
        ADOQuery1.SQL.Clear;
        ADOQuery1.Parameters.Clear;

        with ADOQuery1 do begin
             SQL.Add('select ID, NM, ENG_NM, JOBTYPE_CD, JOB_CD, DEPT_CD, EMAIL_ADDR '
                   + 'from GAINSAMT '
                   + 'where ID = :i_id ');

             Parameters.ParamByName('i_id').Value := i_id;
             //ParamByName('i_id').AsString := i_id;

             Active := True;

             if RecordCount = 0 then begin
                Result := False;
                Active := False;
                Exit;
             end;

             if Copy(i_id, 5, 1) = '0' then
                i_userid := Copy(i_id, 1, 4) + Copy(i_id, 6, 2)      //remove zero if 5th char is char zero
             else
                 i_userid    := i_id;

             i_hname     := FieldByName('ID').AsString;

             i_hosptype  := 'D0';
             i_pwupdtt   := FormatDateTime('yyyy/mm/dd', Date);
             i_password  := i_id;
             i_grade     := '3';
             i_telno     := '';
             i_nurselvl  := '';
             i_nurse     := '';
             i_email     := FieldByName('EMAIL_ADDR').AsString;
             i_secret    := '3';
             i_yyyymmdd  := '2999/12/31';
             i_lsupdt    := i_pwupdtt;
             i_lsupsn    := '00000';
             i_licencno  := '';

             i_meddept   := My_GetOcsDept(FieldByName('DEPT_CD').AsString);
             i_workdept  := i_meddept;
             if i_workdept = '21' then      //보건팀은 진료1과로
                i_workdept := '01';

             i_groupw    := My_GetOcsGroupw(i_meddept);
             i_groupb    := My_GetOcsGroupb(i_groupw, i_meddept);

             i_wardno    := '';
             i_ename     := FieldByName('ENG_NM').AsString;

             i_fontcolor := 'clBlack';

             Active := False;

             SQL.Clear;
             Parameters.Clear;

             SQL.Add('if not exists (select 1 from jocs..cousermt where userid = :i_userid) '
                   + 'begin '
                   + 'insert into jocs..cousermt ( '
                   + '       userid, hname, hosptype, pwupdtt, password, grade, '
                   + '       telno, nurselvl, nurse, email, workdept, secret, '
                   + '       yyyymmdd, lsupdt, lsupsn, groupw, groupb, licencno, '
                   + '       meddept, wardno, ename, seq1, fontcolor ) '
                   + 'values ( '
                   + '       :i_userid, :i_hname, :i_hosptype, convert(datetime, :i_pwupdtt), :i_password, :i_grade, '
                   + '       :i_telno, :i_nurselvl, :i_nurse, :i_email, :i_workdept, :i_secret, '
                   + '       convert(datetime, :i_yyyymmdd), :i_lsupdt, :i_lsupsn, :i_groupw, :i_groupb, :i_licencno, '
                   + '       :i_meddept, :i_wardno, :i_ename, 999, :i_fontcolor ) '
                   + 'end ');

             Parameters.ParamByName('i_userid').Value   := i_userid;
             Parameters.ParamByName('i_hname').Value    := i_hname;
             Parameters.ParamByName('i_hosptype').Value := i_hosptype;
             Parameters.ParamByName('i_pwupdtt').Value  := i_pwupdtt;
             Parameters.ParamByName('i_password').Value := i_password;
             Parameters.ParamByName('i_grade').Value    := i_grade;
             Parameters.ParamByName('i_telno').Value    := i_telno;
             Parameters.ParamByName('i_nurselvl').Value := i_nurselvl;
             Parameters.ParamByName('i_nurse').Value    := i_nurse;
             Parameters.ParamByName('i_email').Value    := i_email;
             Parameters.ParamByName('i_workdept').Value := i_workdept;
             Parameters.ParamByName('i_secret').Value   := i_secret;
             Parameters.ParamByName('i_yyyymmdd').Value := i_yyyymmdd;
             Parameters.ParamByName('i_lsupdt').Value   := i_lsupdt;
             Parameters.ParamByName('i_lsupsn').Value   := i_lsupsn;
             Parameters.ParamByName('i_groupw').Value   := i_groupw;
             Parameters.ParamByName('i_groupb').Value   := i_groupb;
             Parameters.ParamByName('i_licencno').Value := i_licencno;
             Parameters.ParamByName('i_meddept').Value  := i_meddept;
             Parameters.ParamByName('i_wardno').Value   := i_wardno;
             Parameters.ParamByName('i_ename').Value    := i_ename;
             Parameters.ParamByName('i_fontcolor').Value := i_fontcolor;

             try
                ExecSQL;
                Result := True;
             except
                   Result := False;
                   Exit;
             end;
        end;
     finally
            ADOQuery1.Active := False;
     end;
end;

end.
