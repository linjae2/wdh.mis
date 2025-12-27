//--------------------------------------------------------------------------------//
//  Form Id     : GE4509S0
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      : 기간별 소모실적 출력
//  DATE        : 2007. 04.11
//  AUTHOR      : sms
//--------------------------------------------------------------------------------//
unit GE4510T0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, ComCtrls, ShellAPI, DB, ADODB;

type
  TGE4510S0 = class(TForm)
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dtStartDate: TDateTimePicker;
    dtEndDate: TDateTimePicker;
    edtDept: TEdit;
    stc_dept: TStaticText;
    cmbAcctCd1: TComboBox;
    cmbAcctCd2: TComboBox;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    bbtPrint: TBitBtn;
    Bbt_Excel2: TBitBtn;
    bbt_Preview: TBitBtn;
    Label2: TLabel;
    edtMtrCd2: TEdit;
    Label3: TLabel;
    edtMtrCd1: TEdit;
    Label4: TLabel;
    qry1: TADOQuery;
    Memo1: TMemo;
    cmbUseDeptCD: TComboBox;
    edtUseDeptNM: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure bbtPrintClick(Sender: TObject);
    procedure cmbUseDeptCDChange(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure GetAccCDList(StCombo, EdCombo: TComboBox; sDeptCode: String);
    procedure GetDeptCDList(cmbDept: TComboBox);
    function  GetDeptName(sDeptCode: String; var sDeptName: String): Boolean;
    procedure SelectedDisplay(iSelected: Integer);
    function  SetQuery(JobType: Integer; DeptCD, stDate, edDate, UseDept, AcctCD1, AcctCD2,
                       MTRCD1, MTRCD2: String): String;
    procedure DoWait(aType: Integer); // 1: Start, 2: End
    procedure QryToExcel(sSql: String);
    procedure QryToPrint(sSql: String; JobType: Integer; aDeptNM, UseDept,
                         aSearchDate: String); // 0: 출력, 1:미리보기
    function  CheckInputValue: Boolean;
    function  GetAllDept: String;
  public
    { Public declarations }
  end;

  procedure Compare_Str(bStr1, bStr2: String; var aStr1: String; var aStr2: String);
  procedure Compare_Date(bDate1, bDate2: TDateTime; var aDate1: String; var aDate2: String);

var
  GE4510S0: TGE4510S0;

implementation

{$R *.dfm}

uses GE4510B0, DBT0, GEWait, GEFunc, DateUtils, DBT1;

procedure Compare_Str(bStr1, bStr2: String; var aStr1: String; var aStr2: String);
begin
   if (Trim(bStr1) = '') and (Trim(bStr2) = '') then
   begin
      aStr1 := UpperCase(bStr1);
      aStr2 := UpperCase(bStr2);
      exit;
   end;

   if AnsiCompareText(bStr1, bStr2) > 0 then
   begin
      aStr1 := UpperCase(bStr2);
      aStr2 := UpperCase(bStr1);
   end
   else begin
      aStr1 := UpperCase(bStr1);
      aStr2 := UpperCase(bStr2);
   end;
end;

procedure Compare_Date(bDate1, bDate2: TDateTime; var aDate1: String; var aDate2: String);
begin
   if CompareDate(bDate1, bDate2) = 1 then
   begin
      aDate1 := FormatDateTime('YYYY-MM-DD', bDate2);
      aDate2 := FormatDateTime('YYYY-MM-DD', bDate1);
   end
   else begin
      aDate1 := FormatDateTime('YYYY-MM-DD', bDate1);
      aDate2 := FormatDateTime('YYYY-MM-DD', bDate2);
   end;
end;

procedure TGE4510S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGE4510S0.FormShow(Sender: TObject);
begin
   if Trim(sDeptCd) <> '' then
      edtDept.Text := sDeptCd
   else
      edtDept.Text := s_DeptCD;

   if edtDept.CanFocus then edtDept.SetFocus;
   GetDeptCDList(cmbUseDeptCD);
   edtDeptExit(nil);
end;

procedure TGE4510S0.edtDeptExit(Sender: TObject);
var
  sDeptName: String;
begin
   InitControl;
   if not GetDeptName(Trim(edtDept.Text), sDeptName) then begin
      stc_dept.Caption := '';
      exit;
   end;
   stc_dept.Caption :=  sDeptName;
   GetAccCDList(cmbAcctCd1, cmbAcctCd2, Trim(edtDept.Text));
end;

procedure TGE4510S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4510S0.bbtPrintClick(Sender: TObject);
begin
   if not(Sender is TBitBtn) then exit;
   SelectedDisplay((Sender as TBitBtn).Tag);
end;

procedure TGE4510S0.cmbUseDeptCDChange(Sender: TObject);
var
  aDeptNM: String;
begin
   if not(Sender is TComboBox) then exit;

   if ((Sender as TComboBox).ItemIndex > -1) then begin
      if GetDeptName(Trim(cmbUseDeptCD.Text), aDeptNM) then begin
         edtUseDeptNM.Caption := aDeptNM;
         exit;
      end;
   end;
   edtUseDeptNM.Caption := '';
end;


//---------------------------------------------------------------
procedure TGE4510S0.InitControl;
begin
   dtStartDate.DateTime := Now;
   dtEndDate.DateTime   := Now;
   cmbUseDeptCD.ItemIndex := -1;
   cmbAcctCd1.Clear;
   cmbAcctCd2.Clear;
   edtMtrCd1.Text := '';
   edtMtrCd2.Text := '';
   edtUseDeptNM.Caption := '';
end;

function TGE4510S0.GetDeptName(sDeptCode: String; var sDeptName: String): Boolean;
begin
   Result := False;
   sDeptName := '';
   if Trim(sDeptCode) = '' then exit;
   try
      with DM1 do
      begin
         CDSet_Eqal.Active := False;
         CDSet_Eqal.Parameters.ParamByName('DEPTCD').Value := UpperCase(sDeptCode);
         CDSet_Eqal.Active := True;
         if CDSet_Eqal.RecordCount > 0 then
         begin
            sDeptName := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
            Result := True;
         end;
      end;
   except
   end;
end;

procedure TGE4510S0.GetAccCDList(StCombo, EdCombo: TComboBox; sDeptCode: String);
begin
   if not Assigned(stCombo) or not Assigned(EdCombo) or (sDeptCode = '') then exit;
   with DM1 do
   begin
      if CDSet_Eqal.Active then CDSet_Eqal.Active := False;
      CDSet_Acct_Cd.Parameters.ParamByName('I_MGT_DEPT_CD').Value := UpperCase(sDeptCode);
      CDSet_Acct_Cd.Parameters.ParamByName('I_ASSET_CLS').Value   := '';
      CDSet_Acct_Cd.Active := True;

      CDSet_Acct_Cd.First;
      while not CDSet_Acct_Cd.Eof do
      begin
         StCombo.Items.Add(CdSet_Acct_Cd.FieldByName('ACCT_CD').AsString);
         EdCombo.Items.Add(CdSet_Acct_Cd.FieldByName('ACCT_CD').AsString);
         CDSet_Acct_Cd.Next;
      end;

      StCombo.ItemIndex := -1;
      EdCombo.ItemIndex := -1;
   end;
end;

procedure TGE4510S0.GetDeptCDList(cmbDept: TComboBox);
var
  aQry: String;
begin
   aQry := 'Select DEPT_CD from CCDEPART';
   if qry1.Active then qry1.Close;
   qry1.SQL.Clear;
   qry1.SQL.Text := aQry;
   qry1.Open;

   qry1.First;
   while not qry1.Eof do
   begin
      cmbUseDeptCD.Items.Add(qry1.FieldByName('DEPT_CD').AsString);
      qry1.Next;
   end;

   cmbUseDeptCD.ItemIndex := -1;
end;


procedure TGE4510S0.SelectedDisplay(iSelected: Integer);
var
  aQuery: String;
  stDate, edDate, sUseDept: String;
  sAcctCD1, sAcctCD2: String;
  sMTRCD1, sMTRCD2: String;
begin
   if not CheckInputValue then exit;
   Compare_Date(dtStartDate.DateTime, dtEndDate.DateTime, stDate, edDate);
   sUseDept := UpperCase(cmbUseDeptCD.Text);//cmbUseDeptCD.Text);
   Compare_Str(cmbAcctCd1.Text, cmbAcctCd2.Text, sAcctCD1, sAcctCD2);
   Compare_Str(edtMtrCd1.Text, edtMtrCd2.Text, sMTRCD1, sMTRCD2);

   aQuery := SetQuery(iSelected, UpperCase(edtDept.Text), stDate, edDate,
                      sUseDept, sAcctCD1, sAcctCD2, sMtrCd1, sMtrCd2);

   case iSelected of
      0, 1: QryToPrint(aQuery, iSelected, UpperCase(edtDept.Text), sUseDept,
                       stDate + ' ~ ' + edDate);
         2: QryToExcel(aQuery);
   end;

end;

function TGE4510S0.SetQuery(JobType: Integer; DeptCD, stDate, edDate, UseDept,
                            AcctCD1, AcctCD2, MTRCD1, MTRCD2: String): String;
var
  aQuery: String;
begin
   Result := '';
   aQuery := '';
   if JobType = 2 then
      aQuery := 'SELECT   AA.VENDOR_NM                              ''사용부서'',    '
              +  '        AA.PUTIN_DTE                              ''일자''    ,    '
              +  '        CC.ACCT_CD                                ''계정과목'',    '
              +  '        CC.MTR_CD                                 ''물품코드'',    '
              +  '        CC.MTR_NM_KOR                             ''물품명''  ,    '
              +  '        AA.PUTIN_NUM                              ''불출번호'',    '
              +  '        AA.TOUT_QTY                               ''불출수량'',    '
              +  '        AA.TOUT_MONY                              ''불출금액''     '
   else
      aQuery := 'SELECT   AA.VENDOR_NM                              VENDOR_NM ,    '
              +  '        AA.PUTIN_DTE                              PUTIN_DTE ,    '
              +  '        CC.ACCT_CD                                ACCT_CD   ,    '
              +  '        CC.MTR_CD                                 MTR_CD    ,    '
              +  '        CC.MTR_NM_KOR                             MTR_NM_KOR,    '
              +  '        AA.PUTIN_NUM                              PUTIN_NUM ,    '
              +  '        AA.TOUT_QTY                               TOUT_QTY  ,    '
              +  '        AA.TOUT_MONY                              TOUT_MONY     ';


    aQuery := aQuery
           +  ' From   GEMTCDIT CC,                          '
           +  '       (                                                          '
           +  '             SELECT A.TOUT_DTE                      PUTIN_DTE,    '
           +  '                    D.DEPT_CD                       VENDOR_CD,    '
           +  '                    D.DEPT_NM                       VENDOR_NM,    '
           +  '                    A.SUB_DOC_NO                    SUB_DOC_NO,   '
           +  '                    C.AVE_PRC                       PRC,          '
           +  '                    B.QTY * (CASE WHEN A.TOUT_CLS=''C'' THEN -1 ELSE 1 END)                        TOUT_QTY,  '
           +  '                    round(B.QTY * C.AVE_PRC,0) * (CASE WHEN A.TOUT_CLS=''C'' THEN -1 ELSE 1 END)   TOUT_MONY, ' 
           +  '                    A.TOUT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)       PUTIN_NUM, ' 
           +  '                    B.ASSET_CLS                                                                    ASSET_CLS, '
           +  '                    B.MTR_CD                                                                       MTR_CD,    ' 
           +  '                    B.MTR_SUBCD                                                                    MTR_SUBCD, '
           +  '                    A.RECE_DEPT_CD                                                                 RECE_DEPT_CD '
           +  '              FROM  GEMDPOCT A,                                   '
           +  '                    GEMDPODT B,                                   '
           +  '                    CCDEPART D,                                   '
           +  '                    GEMAVPRT C                                    '
           +  '             WHERE  A.TOUT_CLS             = B.TOUT_CLS           '
           +  '               AND  A.DEPT_CD              = B.DEPT_CD            '
           +  '               AND  A.YR                   = B.YR                 '
           +  '               AND  A.SEQ                  = B.SEQ                '
           +  '               AND  D.DEPT_CD              = A.RECE_DEPT_CD       '
           +  '               AND  C.ASSET_CLS            = B.ASSET_CLS          '
           +  '               AND  C.MTR_CD               = B.MTR_CD             '
           +  '               AND  C.MTR_SUBCD            = B.MTR_SUBCD          '
           +  '               AND  C.OCC_DTE              = A.TOUT_DTE           '
           +  '               AND  B.QTY                 <> 0                    '
           +  '               AND  A.TOUT_DTE  BETWEEN isnull(rtrim(''' + stDate    + ''' ), A.TOUT_DTE ) '
           +  '                                    AND isnull(rtrim(''' + edDate    + ''' ), A.TOUT_DTE ) ' ;
   if (Trim(MTRCD1) <> '') and (Trim(MTRCD2) <> '') then
      aQuery := aQuery + '   AND  B.MTR_CD    BETWEEN isnull(rtrim(''' + MTRCD1 + ''' ), B.MTR_CD )'
                       + '   AND isnull(rtrim(''' + MTRCD2   + ''' ), B.MTR_CD )                   ' ;
   aQuery := aQuery + '                                                                     )   AA '
                    + 'where                                                                       ' ;
   if (Trim(UseDept) <> '') then
      aQuery := aQuery + '       AA.VENDOR_CD  = '''+ UseDept + ''''
                       + '  AND  CC.ASSET_CLS = ''1'' '
   else
      aQuery := aQuery + 'CC.ASSET_CLS = ''1'' ';

   if (Trim(AcctCD1) <> '') and (Trim(AcctCD2) <> '') then
      aQuery := aQuery + '  AND     CC.ACCT_CD   BETWEEN isnull(rtrim('''+ AcctCD1 + ''' ), CC.ACCT_CD )'
                       + '                           AND isnull(rtrim('''+ AcctCD2 + ''' ), CC.ACCT_CD )';

   if (Trim(MTRCD1) <> '') and (Trim(MTRCD2) <> '') then
      aQuery := aQuery + '  AND  CC.MTR_CD    BETWEEN isnull(rtrim('''+ MTRCD1 + ''' ), CC.MTR_CD ) ' +
                         '                        AND isnull(rtrim('''+ MTRCD2 + ''' ), CC.MTR_CD ) ' ;
   aQuery := aQuery + '      AND AA.ASSET_CLS =  CC.ASSET_CLS      '
                    + '      AND AA.MTR_CD    =  CC.MTR_CD         '
                    + '      AND AA.MTR_SUBCD =  CC.MTR_SUBCD      '
                    + '  ORDER BY AA.RECE_DEPT_CD, AA.PUTIN_DTE, CC.ASSET_CLS, CC.ACCT_CD, CC.MTR_CD, CC.MTR_SUBCD, AA.PUTIN_NUM ';

   Memo1.Lines.add(aQuery);

   Result := aQuery;
end;

procedure TGE4510S0.DoWait(aType: Integer); // 1: Start, 2: End
begin
   if aType = 1 then begin
      ShowWait(1);
      Application.ProcessMessages;
   end
   else
      HideWait;
end;

procedure TGE4510S0.QryToExcel(sSql: String);
var
  sTitle: String;
begin
   DoWait(1);
   qry1.Close;
   qry1.SQL.Clear;
   qry1.SQL.Text := sSql;
   qry1.Open;
   DoWait(2);

   sTitle := '소모실적 현황';
   AddTitle(qry1);
   PutData(qry1, sTitle);

   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar(sTitle + '.xls'), '', '', SW_SHOW );
end;

procedure TGE4510S0.QryToPrint(sSql: String; JobType: Integer;
                               aDeptNM, UseDept, aSearchDate: String); // 0: 출, 1:미리보기
var
   aGE4510R: TGE4510R0;
   sUseDept: String;
   IsSelected: Boolean;
   MgrDeptNM: String;
begin

   try
      aGE4510R := TGE4510R0.Create(Application);
      if (Trim(UseDept) = '') then
         sUseDept := GetAllDept
      else
         sUseDept := UseDept + ' ' + edtUseDeptNM.Caption;
      MgrDeptNM := aDeptNM + ' ' + Trim(stc_dept.Caption);
      aGE4510R.SetSubTitle(MgrDeptNM, sUseDept, aSearchDate);
      DoWait(1);

      if not aGE4510R.SetQuery(sSql) then begin
         MessageDlg('조회 내용이 없습니다.',mtWarning,[mbOK],0);
         DoWait(2);
         IsSelected :=  False;
      end;
      DoWait(2);

      if not IsSelected then exit;

      if JobType = 0 then
         aGE4510R.QuickRep1.Print
      else
         aGE4510R.QuickRep1.PreviewModal;
   finally
      if Assigned(aGE4510R) then begin
         aGE4510R.Free;
         aGE4510R := nil;
      end;
   end;

end;

function  TGE4510S0.CheckInputValue: Boolean;
var
  sDeptNm: String;
begin
   Result :=  False;
   if Trim(edtDept.Text) = '' then
   begin
      MessageDlg('관리부서 코드를 입력하세요',mtWarning,[mbOK],0);
      exit;
   end;
   if not (GetDeptName(Trim(edtDept.Text), sDeptNm)) then
   begin
      MessageDlg('해당부서가 존재하지 않습니다. 다시 입력해 주세요',mtWarning,[mbOK],0);
      exit;
   end;

   if (cmbAcctCd1.ItemIndex = -1) and (cmbAcctCd2.ItemIndex > -1) then
      cmbAcctCd1.ItemIndex :=  cmbAcctCd2.ItemIndex
   else if (cmbAcctCd1.ItemIndex > -1) and (cmbAcctCd2.ItemIndex = -1) then
      cmbAcctCd2.ItemIndex :=  cmbAcctCd1.ItemIndex;

   if (Trim(edtMtrCd1.Text) = '') and (Trim(edtMtrCd2.Text) <> '') then
      edtMtrCd1.Text :=  edtMtrCd2.Text
   else if (Trim(edtMtrCd1.Text) <> '') and (Trim(edtMtrCd2.Text) = '') then
      edtMtrCd2.Text :=  edtMtrCd1.Text;

   Result := True;
end;

function  TGE4510S0.GetAllDept: String;
var
  aQry: String;
begin
   Result :=  '';
   aQry := 'Select MIN(DEPT_CD||'' ''||DEPT_NM)''MIN'', MAX(DEPT_CD||'' ''||DEPT_NM)''MAX'' from CCDEPART';
   if qry1.Active then qry1.Close;
   qry1.SQL.Clear;
   qry1.SQL.Text := aQry;
   qry1.Open;

   if qry1.RecordCount > 0 then begin
      Result := qry1.FieldByName('MIN').AsString + '  ~  ';
      Result := Result + qry1.FieldByName('MAX').AsString;
   end;
end;

end.
