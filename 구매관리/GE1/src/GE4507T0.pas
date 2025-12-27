unit GE4507T0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Buttons, ExtCtrls, DB, Grids, DBGrids, ADODB,ShellAPI;

type
  TGE4507S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BB_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    DTP1: TDateTimePicker;
    Label1: TLabel;
    DTP2: TDateTimePicker;
    Label11: TLabel;
    Label28: TLabel;
    cboAcctCd: TComboBox;
    Label41: TLabel;
    Bbt_Search: TBitBtn;
    CDSet_Req: TADOQuery;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    CDSet_ReqKBN: TStringField;
    CDSet_ReqACCT_CD: TStringField;
    CDSet_ReqACCT_NM: TStringField;
    CDSet_ReqASSET_CLS: TStringField;
    CDSet_ReqMTR_CD: TStringField;
    CDSet_ReqMTR_SUBCD: TStringField;
    CDSet_ReqMTR_NM_KOR: TStringField;
    CDSet_ReqSZ: TStringField;
    CDSet_ReqUNT: TStringField;
    CDSet_ReqLST_PRC: TBCDField;
    CDSet_ReqVENDOR_CD: TStringField;
    CDSet_ReqVENDOR_NM: TStringField;
    CDSet_ReqDEPT_CD: TStringField;
    CDSet_ReqDEPT_NM: TStringField;
    CDSet_ReqDMD_QTY: TBCDField;
    CDSet_ReqcaVENDOR_CD: TStringField;
    CDSet_ReqcaDEPT_CD: TStringField;
    Bbt_Excel2: TBitBtn;
    cboMgtDept: TComboBox;
    Memo1: TMemo;
    CDSet_Reqca_Col01: TStringField;
    CDSet_Reqca_col02: TStringField;
    CDSet_Reqca_col03: TStringField;
    CDSet_Reqca_col4: TStringField;
    CDSet_Reqca_col05: TStringField;
    CDSet_ReqcaLST_PRC: TStringField;
    CDSet_ReqcaPRC_CONT_YN: TStringField;
    CDSet_ReqcaB_M_STCK_QTY: TStringField;
    CDSet_ReqB_M_STCK_QTY: TBCDField;
    CDSet_ReqPRC_CONT_YN: TStringField;
    Label2: TLabel;
    EditMgtMgtCd: TEdit;

    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure CDSet_ReqCalcFields(DataSet: TDataSet);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure cboMgtDeptClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure cboAcctCdChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditMgtMgtCdKeyPress(Sender: TObject; var Key: Char);

  private
    { Private declarations }
    preValue : Array[0..15] of string;
    strMtrCd : String;
    blnFirst : Boolean;
    blnNext  : Boolean;    
  public
    { Public declarations }
  end;

var
  GE4507S0: TGE4507S0;

implementation
uses GEFunc, GegValue, DBT1, GE4507B0 ;
{$R *.dfm}

procedure TGE4507S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4507S0.FormShow(Sender: TObject);
begin
  DTP1.Date := Date;
  DTP2.Date := Date;
  EditMgtMgtCd.Text := '';
  cboMgtDeptClick(NIL);
  cboAcctcd.ItemIndex := 0;
  cboMgtDept.SetFocus;
end;

procedure TGE4507S0.Bbt_SearchClick(Sender: TObject);
var
   MgtDeptCd,MgtAcctCd : String;
   i : Integer;
   MgtMgtCd : String; //2015.11.20 물품코드로도 조회 가능하도록 수정요청
begin
   for i := 0 to 15 do
      preValue[i] := '';

   blnFirst := True;
   blnNext  := False;
   
   MgtDeptCd := ExtractCd(cboMgtDept.Text);
   MgtAcctCd := ExtractCd(cboAcctCd.Text);

   MgtMgtCd  := EditMgtMgtCd.Text;

   with CDSet_Req do
   begin
       Close;
       SQL.Clear;
       Sql.ADD(  ' SELECT B.KBN            KBN                                                          ' );
       Sql.ADD(  '       ,C.ACCT_CD       ACCT_CD                                                       ' );
       Sql.ADD(  '       ,F.ACCT_NM       ACCT_NM                                                       ' );
       Sql.ADD(  '       ,B.ASSET_CLS     ASSET_CLS                                                     ' );
       Sql.ADD(  '       ,B.MTR_CD        MTR_CD                                                        ' );
       Sql.ADD(  '       ,B.MTR_SUBCD     MTR_SUBCD                                                     ' );
       Sql.ADD(  '       ,C.MTR_NM_KOR    MTR_NM_KOR                                                    ' );
       Sql.ADD(  '       ,C.SZ            SZ                                                            ' );
       Sql.ADD(  '       ,C.UNT           UNT                                                           ' );
       Sql.ADD(  '       ,C.LST_PRC       LST_PRC                                                       ' );
       Sql.ADD(  '       ,C.VENDOR_CD     VENDOR_CD                                                     ' );
       Sql.ADD(  '       ,E.VENDOR_NM     VENDOR_NM                                                     ' );
       Sql.ADD(  '       ,C.PRC_CONT_YN   PRC_CONT_YN                                                   ' );
       Sql.ADD(  '       ,B.DEPT_CD       DEPT_CD                                                       ' );
       Sql.ADD(  '       ,D.DEPT_NM       DEPT_NM                                                       ' );
       Sql.ADD(  '       ,B.DMD_QTY       DMD_QTY                                                       ' );
       Sql.ADD(  '       ,G.B_M_STCK_QTY  B_M_STCK_QTY                                                  ' );
       Sql.ADD(  '   from (                                                                             ' );

       Sql.ADD(  '   SELECT ''1''  KBN, A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.DEPT_CD, SUM(A.DMD_QTY) DMD_QTY FROM GEREQDET A,GEREQCMT B ');
       Sql.ADD(  '   WHERE 1 = 1                                                                                          ');
       Sql.ADD(  '   AND A.DEPT_CD = B.DEPT_CD                                                                            ');
       Sql.ADD(  '   AND A.SEQ = B.SEQ                                                                                    ');
       Sql.ADD(  '   AND A.YR = B.YR                                                                                      ');
       Sql.ADD(  '   AND A.DMD_CLS = B.DMD_CLS                                                                            ');
       Sql.ADD(  '   AND A.DMD_CLS = ''E''                                                                                  ');
       Sql.ADD(  '   AND B.RECE_DEPT_CD  LIKE ISNULL(RTRIM(LTRIM(''' + MgtDeptCd + ''')),''%'')     ' );
       Sql.ADD(  '   AND B.DMD_DTE BETWEEN ''' + FormatDateTime('YYYY-MM-DD',dtp1.Date)   + ''' ' );
       Sql.ADD(  '                     AND ''' + FormatDateTime('YYYY-MM-DD',dtp2.Date)   + ''' ' );
       Sql.ADD(  '   GROUP BY A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.DEPT_CD                                                  ');
       Sql.ADD(  '   UNION ALL   ');
       Sql.ADD(  '   SELECT ''9''  KBN, A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,''소계'' DEPT_CD, SUM(A.DMD_QTY) DMD_QTY FROM GEREQDET A,GEREQCMT B ');
       Sql.ADD(  '   WHERE 1 = 1                                                                                          ');
       Sql.ADD(  '   AND A.DEPT_CD = B.DEPT_CD                                                                            ');
       Sql.ADD(  '   AND A.SEQ = B.SEQ                                                                                    ');
       Sql.ADD(  '   AND A.YR = B.YR                                                                                      ');
       Sql.ADD(  '   AND A.DMD_CLS = B.DMD_CLS                                                                            ');
       Sql.ADD(  '   AND A.DMD_CLS = ''E''                                                                                ');
       Sql.ADD(  '   AND B.RECE_DEPT_CD  LIKE ISNULL(RTRIM(LTRIM(''' + MgtDeptCd + ''')),''%'')                          ');
       Sql.ADD(  '   AND B.DMD_DTE BETWEEN ''' + FormatDateTime('YYYY-MM-DD',dtp1.Date)   + '''                           ');
       Sql.ADD(  '                     AND ''' + FormatDateTime('YYYY-MM-DD',dtp2.Date)   + '''                           ');
       Sql.ADD(  '   GROUP BY A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD                                                            ');
  (*                                                                                                                                ');
       Sql.ADD(  '       select ''1''            KBN                                                    ' );
       Sql.ADD(  '              ,B.ASSET_CLS     ASSET_CLS                                              ' );
       Sql.ADD(  '              ,B.MTR_CD        MTR_CD                                                 ' );
       Sql.ADD(  '              ,B.MTR_SUBCD     MTR_SUBCD                                              ' );
       Sql.ADD(  '              ,SUM(B.DMD_QTY)  DMD_QTY                                                ' );
       Sql.ADD(  '              ,A.DEPT_CD       DEPT_CD                                                ' );
       Sql.ADD(  '          from GEREQCMT A,                                                            ' );
       Sql.ADD(  '               GEREQDET B                                                             ' );
       Sql.ADD(  '         where A.DMD_DTE BETWEEN ''' + FormatDateTime('YYYY-MM-DD',dtp1.Date)   + ''' ' );
       Sql.ADD(  '                             AND ''' + FormatDateTime('YYYY-MM-DD',dtp2.Date)   + ''' ' );
       Sql.ADD(  '           AND A.DMD_CLS  = ''E''                                                     ' );
       Sql.ADD(  '           AND A.RECE_DEPT_CD  LIKE ISNULL(RTRIM(LTRIM(''' + MgtDeptCd + ''')),''%'')     ' );
       Sql.ADD(  '           AND B.DMD_CLS  = A.DMD_CLS                                                 ' );
       Sql.ADD(  '           AND B.DEPT_CD  = A.DEPT_CD                                                 ' );
       Sql.ADD(  '           AND B.YR       = A.YR                                                      ' );
       Sql.ADD(  '           AND B.SEQ      = A.SEQ                                                     ' );
       Sql.ADD(  '        GROUP BY  B.ASSET_CLS                                                         ' );
       Sql.ADD(  '                 ,B.MTR_CD                                                            ' );
       Sql.ADD(  '                 ,B.MTR_SUBCD                                                         ' );
       Sql.ADD(  '                 ,A.DEPT_CD                                                           ' );
       Sql.ADD(  '       union all                                                                      ' );
       Sql.ADD(  '        select ''9''           KBN                                                    ' );
       Sql.ADD(  '              ,B.ASSET_CLS     ASSET_CLS                                              ' );
       Sql.ADD(  '              ,B.MTR_CD        MTR_CD                                                 ' );
       Sql.ADD(  '              ,B.MTR_SUBCD     MTR_SUBCD                                              ' );
       Sql.ADD(  '              ,SUM(B.DMD_QTY)  DMD_QTY                                                ' );
       Sql.ADD(  '              ,''소계''        DEPT_CD                                                ' );
       Sql.ADD(  '          from GEREQCMT A,                                                            ' );
       Sql.ADD(  '               GEREQDET B                                                             ' );
       Sql.ADD(  '         where A.DMD_DTE BETWEEN ''' + FormatDateTime('YYYY-MM-DD',dtp1.Date)   + ''' ' );
       Sql.ADD(  '                             AND ''' + FormatDateTime('YYYY-MM-DD',dtp2.Date)   + ''' ' );
       Sql.ADD(  '           AND A.DMD_CLS  = ''E''                                                     ' );
       Sql.ADD(  '           AND A.RECE_DEPT_CD  LIKE ISNULL(RTRIM(LTRIM(''' + MgtDeptCd + ''')),''%'')     ' );
       Sql.ADD(  '           AND B.DMD_CLS  = A.DMD_CLS                                                 ' );
       Sql.ADD(  '           AND B.DEPT_CD  = A.DEPT_CD                                                 ' );
       Sql.ADD(  '           AND B.YR       = A.YR                                                      ' );
       Sql.ADD(  '           AND B.SEQ      = A.SEQ                                                     ' );
       Sql.ADD(  '        GROUP BY  B.ASSET_CLS                                                         ' );
       Sql.ADD(  '                 ,B.MTR_CD                                                            ' );
       Sql.ADD(  '                 ,B.MTR_SUBCD                                                         ' );
  *)               
       Sql.ADD(  '       )  B ,                                                                         ' );
       Sql.ADD(  '       GEMTCDIT C , CCDEPART D,                                                       ' );
       Sql.ADD(  '       GEVNDIFT E , GCCACCTT F, GEMTSTDT G                                            ' );
       Sql.ADD(  '  where C.ASSET_CLS = B.ASSET_CLS                                                     ' );
       Sql.ADD(  '    AND C.MTR_CD    = B.MTR_CD                                                        ' );
       Sql.ADD(  '    AND C.MTR_SUBCD = B.MTR_SUBCD                                                     ' );
       Sql.ADD(  '    AND C.VENDOR_CD *= E.VENDOR_CD                                                    ' );
       Sql.ADD(  '    AND B.DEPT_CD   *= D.DEPT_CD                                                      ' );
       Sql.ADD(  '    AND C.ACCT_CD   *= F.ACCT_CD                                                      ' );
       Sql.ADD(  '    AND C.ACCT_CD  LIKE ISNULL(RTRIM(LTRIM(''' + MgtAcctCd + ''')),''%'')             ' );
       Sql.ADD(  '    AND B.ASSET_CLS *= G.ASSET_CLS                                                    ' );
       Sql.ADD(  '    AND B.MTR_CD    *= G.MTR_CD                                                       ' );
       Sql.ADD(  '    AND B.MTR_SUBCD *= G.MTR_SUBCD                                                    ' );
       Sql.ADD(  '    AND G.DTE = (SELECT MAX(H.DTE) FROM GEMTSTDT H                                    ' );
       Sql.ADD(  '                  WHERE H.ASSET_CLS = G.ASSET_CLS                                     ' );
       Sql.ADD(  '                    AND H.MTR_CD    = G.MTR_CD                                        ' );
       Sql.ADD(  '                    AND H.MTR_SUBCD = G.MTR_SUBCD)                                    ' );
  //               Sql.ADD(  '    AND C.ACCT_CD  LIKE ISNULL(RTRIM(LTRIM(''' + getCombo_Code(combx_AcctCd) + ''')),''%'')  '
//2015.11.20 몰품코드로 조회 가능하도록 요청 -s
if MgtMgtCd <> '' then
begin
     Sql.ADD(  '     AND B.MTR_CD = ISNULL(RTRIM(LTRIM('''+ MgtMgtCd +''')), ''%'') ');
end;
//2015.11.20 -e
       Sql.ADD(  ' order by ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, KBN, DEPT_CD                         ' );
       Memo1.Text := SQL.Text ;
       Open;
//   Exit
   end;

end;

procedure TGE4507S0.CDSet_ReqCalcFields(DataSet: TDataSet);
var
  Col : integer;
  i : integer;
begin

   with DataSet do
   begin
     if blnFirst then
     begin
       FieldByName('ca_col01').AsString       := CDSet_Req.FieldByName('MTR_CD').AsString;
       FieldByName('ca_col02').AsString       := CDSet_Req.FieldByName('MTR_SUBCD').AsString;
       FieldByName('ca_col03').AsString       := CDSet_Req.FieldByName('MTR_NM_KOR').AsString;
       FieldByName('ca_col04').AsString       := CDSet_Req.FieldByName('SZ').AsString;
       FieldByName('ca_col05').AsString       := CDSet_Req.FieldByName('UNT').AsString;
       FieldByName('caDEPT_CD').AsString      := Format('%-5s %s'
                                                   , [FieldByName('DEPT_CD').AsString, FieldByName('DEPT_NM').AsString]);

       FieldByName('caLST_PRC').AsString      := CDSet_Req.FieldByName('LST_PRC').AsString;

       if CDSet_Req.FieldByName('KBN').AsString = '1' then
          FieldByName('caB_M_STCK_QTY').AsString := EmptyStr
       else
          FieldByName('caB_M_STCK_QTY').AsString := CDSet_Req.FieldByName('B_M_STCK_QTY').AsString;

       FieldByName('caPRC_CONT_YN').AsString  := CDSet_Req.FieldByName('PRC_CONT_YN').AsString;
       FieldByName('caVENDOR_CD').AsString    := CDSet_Req.FieldByName('VENDOR_CD').AsString;
       preValue[0]                            := CDSet_Req.FieldByName('MTR_CD').AsString;
       preValue[1]                            := CDSet_Req.FieldByName('MTR_SUBCD').AsString;
       preValue[2]                            := CDSet_Req.FieldByName('MTR_NM_KOR').AsString;
       preValue[3]                            := CDSet_Req.FieldByName('SZ').AsString;
       preValue[4]                            := CDSet_Req.FieldByName('UNT').AsString;
       FieldByName('caVENDOR_CD').AsString    := Format('%-5s %s'
                                                   , [FieldByName('VENDOR_CD').AsString, FieldByName('VENDOR_NM').AsString]);
       blnFirst := False;
     end;

     if (Not blnFirst) and (blnNext) then
     begin
       with CDSet_Req do
         if preValue[0] = FieldByName('MTR_CD').AsString then
            begin
              FieldByName('ca_col01').AsString       := EmptyStr;
              FieldByName('ca_col02').AsString       := EmptyStr;
              FieldByName('ca_col03').AsString       := EmptyStr;
              FieldByName('ca_col04').AsString       := EmptyStr;
              FieldByName('ca_col05').AsString       := EmptyStr;
              FieldByName('caB_M_STCK_QTY').AsString := EmptyStr;
              FieldByName('caLST_PRC').AsString      := EmptyStr;
              FieldByName('caPRC_CONT_YN').AsString  := EmptyStr;
              FieldByName('caVENDOR_CD').AsString    := EmptyStr;
            end
         else begin
              FieldByName('ca_col01').AsString       := CDSet_Req.FieldByName('MTR_CD').AsString;
              FieldByName('ca_col02').AsString       := CDSet_Req.FieldByName('MTR_SUBCD').AsString;
              FieldByName('ca_col03').AsString       := CDSet_Req.FieldByName('MTR_NM_KOR').AsString;
              FieldByName('ca_col04').AsString       := CDSet_Req.FieldByName('SZ').AsString;
              FieldByName('ca_col05').AsString       := CDSet_Req.FieldByName('UNT').AsString;
              if CDSet_Req.FieldByName('KBN').AsString = '1' then
                 FieldByName('caB_M_STCK_QTY').AsString := EmptyStr
              else
                 FieldByName('caB_M_STCK_QTY').AsString := CDSet_Req.FieldByName('B_M_STCK_QTY').AsString;
              FieldByName('caLST_PRC').AsString      := CDSet_Req.FieldByName('LST_PRC').AsString;
              FieldByName('caPRC_CONT_YN').AsString  := CDSet_Req.FieldByName('PRC_CONT_YN').AsString;
              FieldByName('caVENDOR_CD').AsString    := Format('%-5s %s'
                                                        , [FieldByName('VENDOR_CD').AsString, FieldByName('VENDOR_NM').AsString]);
              preValue[0]                            := CDSet_Req.FieldByName('MTR_CD').AsString;
              preValue[1]                            := CDSet_Req.FieldByName('MTR_SUBCD').AsString;
              preValue[2]                            := CDSet_Req.FieldByName('MTR_NM_KOR').AsString;
              preValue[3]                            := CDSet_Req.FieldByName('SZ').AsString;
              preValue[4]                            := CDSet_Req.FieldByName('UNT').AsString;
         end;
              FieldByName('caDEPT_CD').AsString := Format('%-5s %s'
                                                   , [FieldByName('DEPT_CD').AsString, FieldByName('DEPT_NM').AsString]);

              if CDSet_Req.FieldByName('KBN').AsString = '1' then
                 FieldByName('caB_M_STCK_QTY').AsString := EmptyStr
              else
                 FieldByName('caB_M_STCK_QTY').AsString := CDSet_Req.FieldByName('B_M_STCK_QTY').AsString;
     end;

     blnNext := True;
   end;
end;

procedure TGE4507S0.bbt_PreviewClick(Sender: TObject);
var
   sXLS : String;
begin
   if Not(CDSet_Req.Active) then  Bbt_SearchClick(nil);

   if CDset_Req.RecordCount = 0 then Exit;

   GE4507R0 := TGE4507R0.Create(self);
   with GE4507R0 do
   begin
      qrlbl_DEPT.Caption := ExtractCd(cboMgtDept.Text) + ' - ' + ExtractNm(cboMgtDept.Text);
      qrlbl_Date.Caption := Format('%10s~%10s', [FormatDateTime('YYYY-MM-DD',dtp1.Date),
                                                 FormatDateTime('YYYY-MM-DD',dtp2.Date)]);
       QRLabel14.Caption := cboAcctCd.Text;

      CDset_Req.DisableControls ;
      if Sender  = Bbt_Excel2 then
      begin
         AddTitle(CDSet_Req);

         sXLS := '물품별 청구현황';

         PutData(CDSet_Req, sXLS);
         if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
             ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
      end
      else if Sender = bbt_Preview then
         QuickRep1.PreviewModal
      else
         QuickRep1.Print;
      CDset_Req.First ;   
      CDset_Req.EnableControls ;

   end;
end;

procedure TGE4507S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGE4507S0.FormCreate(Sender: TObject);
var
  i : Integer;
begin
  TStringGrid(DBGrid1).ScrollBars := ssVertical;
  with DM1.CDSet_onlyMgtDept2 do
    begin
      if not(Active) then Open;
      First;
      while not EOF do
      begin
        cboMgtDept.Items.Add(FieldbyName('DEPT_CD').AsString); // 관리부서코드
        Next;
      end;
    end;

  for i := 0 to (cboMgtDept.Items.Count - 1) do
  begin
    if ExtractCd(cboMgtDept.Items.Strings[i]) = Trim(s_DeptCd) then
    begin
      cboMgtDept.ItemIndex := i;
      break;
    end
  end;  
end;

procedure TGE4507S0.cboMgtDeptClick(Sender: TObject);
begin

  cboAcctCd.Items.Clear;

  // 관리부서에 따른 계정과목을 조회한다.
  with DM1, CDSet_ACCT_CD2 do
  begin
    Active := False;
    CDSet_ACCT_CD2.Parameters.ParamByName('I_MGT_DEPT_CD').Value := ExtractCd(cboMgtDept.Text);
    CDSet_ACCT_CD2.Parameters.ParamByName('I_ASSET_CLS').Value := '1';

    Active := True;

    if RecordCount <= 0 then exit;
       First;
       cboAcctCd.Items.Add('%     - 전체');
       while not EOF do
       begin
         cboAcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
         Next;
       end;
  end;
end;

procedure TGE4507S0.FormDestroy(Sender: TObject);
begin
  GE4507S0 := nil;
end;


procedure TGE4507S0.cboAcctCdChange(Sender: TObject);
begin
  if cboAcctcd.ItemIndex = 0 then
  begin
    DBGrid1.Columns[0].Visible := True;
    DBGrid1.Columns[0].Width := 100;
  end
  else
  begin
    DBGrid1.Columns[0].Visible := False;
    DBGrid1.Columns[0].Width := 100;
  end;
end;

procedure TGE4507S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = True then Memo1.Visible := False
    else Memo1.Visible := True;
  end;
end;

procedure TGE4507S0.EditMgtMgtCdKeyPress(Sender: TObject; var Key: Char);
begin
     if Key in ['0'..'9',#25,#08, #13] = false then // 마이너스(-), #25는 BackSpace, #08은 방향키
     begin
          Key:=#0;
     end;
end;

end.

