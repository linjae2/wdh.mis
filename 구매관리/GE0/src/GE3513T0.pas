//--------------------------------------------------------------------------------//
//  Form Id     : GE3513S0
//  Description : 구매요구관리 계정과목별 계약LISt 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 2
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3513T0;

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
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   QRCTRLS,                                       {Excels,}
   ADODB;

type
   TGE3513S0 = class(TForm)
      Panel1: TPanel;
      bbt_Print: TBitBtn;
      bbt_Exit: TBitBtn;
      Bbt_Preview: TBitBtn;
      Panel2: TPanel;
      lb_Date: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label13: TLabel;
      DTP_F: TDateTimePicker;
      rg_Select: TRadioGroup;
      DTP_T: TDateTimePicker;
      bbtFind: TBitBtn;
      bbt_Excel: TBitBtn;
      DS_All: TDataSource;
      DBGrid1: TDBGrid;
      CDSet_All: TADOQuery;
      CDSet_AllACCT_CD: TStringField;
      CDSet_AllCONT_CLS: TStringField;
      CDSet_AllDEPT_CD: TStringField;
      CDSet_AllYR: TStringField;
      CDSet_AllSEQ: TIntegerField;
      CDSet_AllCONT_NO: TStringField;
      CDSet_AllCONT_WAY_CD: TStringField;
      CDSet_AllCONT_DTE: TStringField;
      CDSet_AllASSET_CLS: TStringField;
      CDSet_AllMTR_CD: TStringField;
      CDSet_AllMTR_SUBCD: TStringField;
      CDSet_AllMTR_NO: TStringField;
      CDSet_AllMTR_NM_KOR: TStringField;
      CDSet_AllSZ: TStringField;
      CDSet_AllUNT: TStringField;
      CDSet_AllQTY: TFloatField;
      CDSet_AllPRC: TFloatField;
      CDSet_AllMONY: TFloatField;
      CDSet_AllVENDOR_NM: TStringField;
      CDSet_AllBUY_REG_CLS: TStringField;
      CDSet_AllCUR_UNT: TStringField;
      CDSet_AllCODNAME: TStringField;
      CDSet_AllCNSLT_NO: TStringField;
      CDSet_AllBUY_MONY: TFloatField;
      CDSet_AllCalWay: TStringField;
      CDSet_AllBUY_REQ_NO: TStringField;
      cboMgtDept: TComboBox;
      cboAcctCd1: TComboBox;
      cboAcctCd2: TComboBox;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbtFindClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet_AllCalcFields(DataSet: TDataSet);
      procedure FormDestroy(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure cboMgtDeptClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3513S0: TGE3513S0;

implementation

uses GE3513B0,
   DBT1,
   GeFunc,
   GEWait,
   DBT0;

{$R *.DFM}

procedure TGE3513S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGE3513S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3513S0.Bbt_PreviewClick(Sender: TObject);
begin
   GE3513R0 := TGE3513R0.Create(Application);

   with GE3513R0 do
      begin
         QRL_1.Caption := ExtractCd(cboMgtDept.Text); // 부서
         QRL_2.Caption := DateToStr(DTP_F.Date);  // 기간의 From
         QRL_3.Caption := DateToStr(DTP_T.Date);  // 기간의 To
      end;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GE3513R0.QuickRep1.Preview
   else
      GE3513R0.QuickRep1.Print;

   GE3513R0.Free;
end;

procedure TGE3513S0.FormShow(Sender: TObject);
begin
   DTP_F.Date := date;
   DTP_T.Date := date;
   with DM1.CDSet_onlyMgtDept do
      begin
         Close;
         Open;
      end;

end;

procedure TGE3513S0.bbtFindClick(Sender: TObject);
begin

   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   CDSet_All.Active := False;
   with CDSet_All.SQL do
      begin
         Clear;
         ADD('select   A.ACCT_CD	       ACCT_CD,                                                   ');
         ADD('  			  A.PRC_CONT_CLS	   CONT_CLS,                                                  ');
         ADD('					A.DEPT_CD	       DEPT_CD,                                                   ');
         ADD('					A.YR		       		YR,                                                        ');
         ADD('					A.SEQ 		       SEQ,                                                       ');
         ADD('        	A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,            ');
         ADD('        	isnull(B.CUR_UNT,''0'')      CUR_UNT,                                                   ');
         ADD('        	E.CODNAME             CODNAME,                                                   ');
         ADD('        	A.CONT_WAY_CD 	       CONT_WAY_CD,                                               ');
         ADD('        	B.CONT_DTE 	       CONT_DTE,                                                  ');
         ADD('        	B.CNSLT_NO            CNSLT_NO,                                                  ');
         ADD('        	A.ASSET_CLS 	       ASSET_CLS,                                                 ');
         ADD('        	A.MTR_CD 	       MTR_CD,                                                    ');
         ADD('        	A.MTR_SUBCD 	       MTR_SUBCD,                                                 ');
         ADD('        	A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,                                      ');
         ADD('        	C.MTR_NM_KOR 	       MTR_NM_KOR,                                                ');
         ADD('        	C.SZ 		       SZ,                                                        ');
         ADD('        	C.UNT 		       UNT,                                                       ');
         ADD('        	A.CONT_QTY 	       QTY,                                                       ');
         ADD('        	A.PRC 		       PRC,                                                       ');
         ADD('        	B.CONT_MONY 	       MONY,                                                      ');
         ADD('        	D.VENDOR_NM   	       VENDOR_NM,                                                 ');
         ADD('        	''2''                   BUY_REG_CLS,                                               ');
         ADD('        	F.BUY_REQ_NO          BUY_REQ_NO,                                                ');
         ADD('        	G.MONY                BUY_MONY	                                                  ');
         ADD(' from    GEUNCNDT A, GEUNCNCT B, (select * from GEMTCDIT where BUY_REQ_YN = ''Y'') C,      ');
         ADD('  GEVNDIFT D, CCCODEST E, GECNSTDT F, GEBRDEST G, GEMTCDIT H  															      ');
         ADD('Where   A.PRC_CONT_CLS      = B.PRC_CONT_CLS                                                      ');
         ADD('And     A.DEPT_CD           = B.DEPT_CD                                                           ');
         ADD('And     A.YR                = B.YR                                                                ');
         ADD('And     A.SEQ               = B.SEQ                                                               ');
         ADD('And     A.ASSET_CLS         = H.ASSET_CLS                                                         ');
         ADD('And     A.MTR_CD            = H.MTR_CD                                                            ');
         ADD('And     A.MTR_SUBCD         = H.MTR_SUBCD                                                         ');
         ADD('And     H.ASSET_CLS         *= C.ASSET_CLS                                                         ');
         ADD('And     H.MTR_CD            *= C.MTR_CD                                                            ');
         ADD('And     H.MTR_SUBCD         *= C.MTR_SUBCD                                                         ');
         //      ADD('And     C.BUY_REQ_YN        = ''Y''                                                                 ');
         ADD('And     A.ACCT_CD           *= C.ACCT_CD                                                        ');
         ADD('And     B.VENDOR_CD         *= D.VENDOR_CD                                                      ');
         ADD('And     E.CODEGUBN          = ''157''                                                               ');
         ADD('And     isnull(B.CUR_UNT,''0'')    = E.CCD                                                               ');
         ADD('And     C.MGT_DEPT          = ''' + ExtractCd(cboMgtDept.Text) + '''                                                   ');
         ADD('And		 B.CONT_DTE Between ''' + FormatDateTime('YYYY-MM-DD', DTP_F.Date) + ''' and ''' + FormatDateTime('YYYY-MM-DD', DTP_F.Date) + '''                                ');
         ADD('And     A.ACCT_CD  Between ''' + ExtractCd(cboAcctCd1.Text) + '''  and ''' + ExtractCd(cboAcctCd2.Text) + '''                                 ');
         ADD('AND     F.CNSLT_CLS        = Substring(B.CNSLT_NO,1,1)                                               ');
         ADD('AND     F.DEPT_CD          = rtrim(str_Replace(Substring(B.CNSLT_NO,2,5),''-'', '' ''))                                    ');
         ADD('AND     F.YR               = Substring(B.CNSLT_NO,7,4)                                               ');
         ADD('AND     F.SEQ              = convert(integer, Substring(B.CNSLT_NO,11,5))                                              ');
         ADD('AND     A.ASSET_CLS        = F.ASSET_CLS                                                          ');
         ADD('AND     A.MTR_CD           = F.MTR_CD                                                             ');
         ADD('AND     A.MTR_SUBCD        = F.MTR_SUBCD                                                          ');
         ADD('AND     G.BUY_CLS          = Substring(F.BUY_REQ_NO,1,1)                                             ');
         ADD('AND     G.DEPT_CD          = rtrim(str_Replace(Substring(F.BUY_REQ_NO,2,5),''-'', '' ''))                                  ');
         ADD('AND     G.YR               = Substring(F.BUY_REQ_NO,7,4)                                             ');
         ADD('AND     G.SEQ              = convert(integer, Substring(F.BUY_REQ_NO,11,5))                                            ');
         ADD('AND     G.ASSET_CLS        = F.ASSET_CLS                                                          ');
         ADD('AND     G.MTR_CD           = F.MTR_CD                                                             ');
         ADD('AND     G.MTR_SUBCD        = F.MTR_SUBCD                                                          ');
         ADD('UNION                                                                                             ');
         ADD('select   A.ACCT_CD             ACCT_CD,                                                   ');
         ADD('				  A.CONT_SEND_CD        CONT_CLS,                                                  ');
         ADD('				  A.DEPT_CD             DEPT_CD,                                                   ');
         ADD('				  A.YR                  YR,                                                        ');
         ADD('				  A.SEQ                 SEQ,                                                       ');
         ADD('         A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,                            ');
         ADD(' 	     	isnull(B.CUR_UNT,''0'')        CUR_UNT,                                                   ');
         ADD('      	  E.CODNAME             CODNAME,                                                   ');
         ADD('         B.CONT_WAY_CD         CONT_WAY_CD,                                               ');
         ADD('         B.CONT_DTE            CONT_DTE,                                                  ');
         ADD('         B.CNSLT_NO            CNSLT_NO,                                                  ');
         ADD('         A.ASSET_CLS           ASSET_CLS,                                                 ');
         ADD('         A.MTR_CD              MTR_CD,                                                    ');
         ADD('         A.MTR_SUBCD           MTR_SUBCD,                                                 ');
         ADD('         A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,	                                  ');
         ADD('         C.MTR_NM_KOR          MTR_NM_KOR,                                                ');
         ADD('         C.SZ                  SZ,                                                        ');
         ADD('         C.UNT                 UNT,                                                       ');
         ADD('         A.CONT_POINT_QTY      QTY,                                                       ');
         ADD('         A.PRC		       PRC,                                                       ');
         ADD('         A.MONY                MONY,                                                      ');
         ADD('         D.VENDOR_NM           VENDOR_NM,                                                 ');
         ADD('         ''1''                 BUY_REG_CLS,                                               ');
         ADD('         F.BUY_REQ_NO          BUY_REQ_NO,                                                ');
         ADD('         G.MONY                BUY_MONY	                                                  ');
         ADD(' from	GECDDETT A, GECDCMNT B, (select * from GEMTCDIT where BUY_REQ_YN = ''Y'') C,        ');
         ADD('       GEVNDIFT D, CCCODEST E, GECNSTDT F, GEBRDEST G, GEMTCDIT H														 ');
         ADD('Where   A.CONT_SEND_CD      = B.CONT_SEND_CD                                                      ');
         ADD('And     A.DEPT_CD           = B.DEPT_CD                                                           ');
         ADD('And     A.YR                = B.YR                                                                ');
         ADD('And     A.SEQ               = B.SEQ                                                               ');
         ADD('And     A.ASSET_CLS         = H.ASSET_CLS                                                         ');
         ADD('And     A.MTR_CD            = H.MTR_CD                                                            ');
         ADD('And     A.MTR_SUBCD         = H.MTR_SUBCD                                                         ');
         ADD('And     H.ASSET_CLS         *= C.ASSET_CLS                                                         ');
         ADD('And     H.MTR_CD            *= C.MTR_CD                                                            ');
         ADD('And     H.MTR_SUBCD         *= C.MTR_SUBCD                                                         ');
         //      ADD('And     C.BUY_REQ_YN        = ''Y''                                                                 ');
         ADD('And     A.ACCT_CD           *= C.ACCT_CD                                                        ');
         ADD('And     B.VENDOR_CD         *= D.VENDOR_CD                                                      ');
         ADD('And     E.CODEGUBN          = ''157''                                                               ');
         ADD('And     isnull(B.CUR_UNT,''0'')    = E.CCD                                                               ');
         ADD('And     A.CONT_SEND_CD      = ''N''                                                                 ');
         ADD('And     C.MGT_DEPT          = ''' + ExtractCd(cboMgtDept.Text) + '''                                                  ');
         ADD('And		 B.CONT_DTE Between ''' + FormatDateTime('YYYY-MM-DD', DTP_F.Date) + ''' and ''' + FormatDateTime('YYYY-MM-DD', DTP_F.Date) + '''                            ');
         ADD('And     A.ACCT_CD  Between ''' + ExtractCd(cboAcctCd1.Text) + '''  and ''' + ExtractCd(cboAcctCd2.Text) + '''              ');
         ADD('AND     F.CNSLT_CLS        = Substring(B.CNSLT_NO,1,1)                                               ');
         ADD('AND     F.DEPT_CD          = rtrim(str_Replace(Substring(B.CNSLT_NO,2,5),''-'', '' ''))                                    ');
         ADD('AND     F.YR               = Substring(B.CNSLT_NO,7,4)                                               ');
         ADD('AND     F.SEQ              = convert(integer, Substring(B.CNSLT_NO,11,5))                                              ');
         ADD('AND     A.ASSET_CLS        = F.ASSET_CLS                                                          ');
         ADD('AND     A.MTR_CD           = F.MTR_CD                                                             ');
         ADD('AND     A.MTR_SUBCD        = F.MTR_SUBCD                                                          ');
         ADD('AND     G.BUY_CLS          = Substring(F.BUY_REQ_NO,1,1)                                             ');
         ADD('AND     G.DEPT_CD          = rtrim(str_Replace(Substring(F.BUY_REQ_NO,2,5),''-'', '' ''))                                  ');
         ADD('AND     G.YR               = Substring(F.BUY_REQ_NO,7,4)                                             ');
         ADD('AND     G.SEQ              = convert(integer, Substring(F.BUY_REQ_NO,11,5))                                            ');
         ADD('AND     G.ASSET_CLS        = F.ASSET_CLS                                                          ');
         ADD('AND     G.MTR_CD           = F.MTR_CD                                                             ');
         ADD('AND     G.MTR_SUBCD        = F.MTR_SUBCD                                                          ');
         ADD('order   by CONT_DTE                                                                               ');
         //      CDSet_All.SQL.SaveToFile('C:\abc.sql');
               {
               with CDSet_All.Parameters do begin
                 ParamByName('I_MGT_DEPT').value   := DBText1.Field.Value;
                 ParamByName('CONT_DTE_F').value   := ForDateTime('YYYY-MM-DD' DTP_F.Date);
                 ParamByName('CONT_DTE_T').value   := ForDateTime('YYYY-MM-DD' DTP_T.Date);
                 ParamByName('ACCT_CD_F').value    := DBLCBx_ACCT_F.Text;
                 ParamByName('ACCT_CD_T').value    := DBLCBx_ACCT_T.Text;
                 ParamByName('II_MGT_DEPT').value  := DBText1.Field.Value;
                 ParamByName('I_CONT_DTE_F').value := ForDateTime('YYYY-MM-DD' DTP_F.Date);
                 ParamByName('I_CONT_DTE_T').value := ForDateTime('YYYY-MM-DD' DTP_T.Date);
                 ParamByName('I_ACCT_CD_F').value  := DBLCBx_ACCT_F.Text;
                 ParamByName('I_ACCT_CD_T').value  := DBLCBx_ACCT_T.Text;
               end;
               }
      end;                                        // with EP_All.SelectRPC.Params do end
   CDSet_All.Active := True;

   if CDSet_All.RecordCount < 1 then
      begin
         HideWait;
         ShowMessage('조회 하고자 하는 자료가 없습니다!!');
         bbt_Excel.Enabled := False;
         Exit;
      end;

   bbt_Excel.Enabled := True;

   //   finally // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
   HideWait;                                      // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   //   end;
end;

procedure TGE3513S0.bbt_ExcelClick(Sender: TObject);
var
   i: LongInt;
begin                                             // 엑셀 컴포넌트를 이용하여 엑셀에 자료를 내려 받는 내용 임.
   // sample의 advExcel 컴포넌트를 이용한다.
{   AdvExcel1.Connect;
if not AdvExcel1.Connected  then
   begin
      MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
      Exit;
   end;

try
   Screen.Cursor := crHourGlass;

   AdvExcel1.StartTable;
   AdvExcel1.NewSheet(Sheet,'');     // new sheet 를 한장더..

   with CDSet_All do
   begin
      DisableControls;

      i := 0;

      First;
      while not Eof do
      begin  // 1번에 값을 넣으면 NULL이 발생하므로 2에 넣는다.
         AdvExcel1.PutStrAt(i + 2, 1,  FieldByName('ACCT_CD').AsString);
         AdvExcel1.PutStrAt(i + 2, 2,  FieldByName('CONT_DTE').AsString);
         AdvExcel1.PutStrAt(i + 2, 3,  FieldByName('CONT_WAY_CD').AsString);
         AdvExcel1.PutStrAt(i + 2, 4,  FieldByName('MTR_NO').AsString);
         AdvExcel1.PutStrAt(i + 2, 5,  FieldByName('MTR_NM_KOR').AsString);
         AdvExcel1.PutStrAt(i + 2, 6,  FieldByName('SZ').AsString);
         AdvExcel1.PutStrAt(i + 2, 7,  FieldByName('UNT').AsString);
         AdvExcel1.PutStrAt(i + 2, 8,  FieldByName('QTY').AsString);
         AdvExcel1.PutStrAt(i + 2, 9,  FieldByName('PRC').AsString);
         AdvExcel1.PutStrAt(i + 2, 10, FieldByName('BUY_MONY').AsString);
         AdvExcel1.PutStrAt(i + 2, 11, FieldByName('CODNAME').AsString);
         AdvExcel1.PutStrAt(i + 2, 12, FieldByName('MONY').AsString);
         AdvExcel1.PutStrAt(i + 2, 13, FieldByName('VENDOR_NM').AsString);

         inc(i);
         Next;
      end; // while not Eof do end

      EnableControls;
   end; // with CDS_F do end

finally
   AdvExcel1.EndTable;
   AdvExcel1.Disconnect;

   Screen.Cursor := crDefault;
end;}
end;

procedure TGE3513S0.CDSet_AllCalcFields(DataSet: TDataSet);
begin                                             // 계약 방법 set
   if CDSet_All.FieldByName('CONT_WAY_CD').AsString = '5' then
      CDSet_All.FieldByName('CalWay').AsString := '수의'
   else
      CDSet_All.FieldByName('CalWay').AsString := '입찰';

end;

procedure TGE3513S0.FormDestroy(Sender: TObject);
begin
   GE3513S0 := nil;
end;

procedure TGE3513S0.FormCreate(Sender: TObject);
var
   i: Integer;
begin
   with DM1.CDSet_onlyMgtDept2 do
      begin
         if not (Active) then
            Open;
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
      end
end;

procedure TGE3513S0.cboMgtDeptClick(Sender: TObject);
begin
   cboAcctCd1.Items.Clear;
   cboAcctCd2.Items.Clear;

   // 관리부서에 따른 계정과목을 조회한다.
   with DM1, CDSet_ACCT_CD2 do
      begin
         Active := False;
         CDSet_ACCT_CD2.Parameters.ParamByName('I_MGT_DEPT_CD').Value := ExtractCd(cboMgtDept.Text);
         CDSet_ACCT_CD2.Parameters.ParamByName('I_ASSET_CLS').Value := '1';

         Active := True;

         if RecordCount <= 0 then
            exit;
         First;
         while not EOF do
            begin
               cboAcctCd1.Items.Add(FieldByName('ACCT_CD').AsString);
               cboAcctCd2.Items.Add(FieldByName('ACCT_CD').AsString);
               Next;
            end;
      end;

end;

end.
