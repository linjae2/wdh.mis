unit GC3132T;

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
   Grids,
   DBGrids,
   StdCtrls,
   Buttons,
   ComCtrls,
   ExtCtrls,
   Db,
   DBClient,
   DBCtrls,
   QuickRpt,
   ADODB,
   MaskUtils;

type
   TGC3132S = class(TForm)
      panel5: TPanel;
      DataSource1: TDataSource;
      Panel3: TPanel;
      Label5: TLabel;
      lbl_copyacct: TLabel;
      Panel1: TPanel;
      bbt_close: TBitBtn;
      BitBtn1: TBitBtn;
      ComboBox1: TComboBox;
      dtp_FisDte: TDateTimePicker;
      Label4: TLabel;
      Label1: TLabel;
      Label2: TLabel;
      ed_hospi: TEdit;
      dblCombx_hospi: TDBLookupComboBox;
      ed_dept: TEdit;
      dblCombx_dept_cd: TDBLookupComboBox;
      ed_vendor: TEdit;
      ed_comments: TEdit;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1ACCT_CD: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1FUNDS_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1SVG_TRS_CD: TStringField;
      CDSet1MGTITEM1: TStringField;
      CDSet1ACC_FUNDS_KND_CD: TStringField;
      CDSet1ACC_ACCT_CD: TStringField;
      CDSet1ACC_SVG_CD: TStringField;
      CDSet1ACC_BANK_CD: TStringField;
      CDSet1ACC_SEQNO: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1acct_cdnm_lk: TStringField;
      CDSet1svg_trs_cdnm_lk: TStringField;
      CDSet1hospi_nm_lk: TStringField;
      CDSet1acc_funds_kndnm_lk: TStringField;
      CDSet1acc_svg_nm_lk: TStringField;
      CDSet1acc_banknm_lk: TStringField;
      CDSetReport: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1TOT_DSUM: TBCDField;
      CDSet1TOT_CSUM: TBCDField;
      Splitter1: TSplitter;
      Panel4: TPanel;
      sgd_Data: TStringGrid;
      Panel6: TPanel;
      DBGrid1: TDBGrid;
      Panel2: TPanel;
      procedure ComboBox1Change(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure sgd_DataClick(Sender: TObject);
      procedure sgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sgd_DataMouseDown(Sender: TObject; Button: TMouseButton;
         Shift: TShiftState; X, Y: Integer);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbt_closeClick(Sender: TObject);
      procedure ed_hospiChange(Sender: TObject);
      procedure ed_deptChange(Sender: TObject);
      procedure dblCombx_dept_cdClick(Sender: TObject);
      procedure dblCombx_hospiClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
   public
      fList, fAList: TStringList;                 // 결재라인용, 합의라인용
      { Public declarations }
   end;

var
   GC3132S: TGC3132S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3132B,
   GC3132B2,
   GC3131B,
   GC8000T,
   GC1000T;

{$R *.DFM}

procedure TGC3132S.ComboBox1Change(Sender: TObject);
var
   iLp: Integer;
   wADOQuery: TADOQuery;
begin
   try
      Screen.Cursor := crHourGlass;

      ClearStringGrid(sgd_Data, 2);
      CDSet1.Close;
      iLp := 1;

      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      with wADOQuery do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT FIS_DTE          FIS_DTE,   '
            + '        SLP_CD           SLP_CD ,   '
            + '        BIL_NO           SEQNO  ,   '
            + '        MAX(COMMENTS)    COMMENTS,  '
            + '        SUM(D_MONY)      TOT_AMT    '
            + '   FROM GCSLIPFT A                  '
            + '  WHERE FIS_DTE = ''' + FormatDateTime('YYYYMMDD', dtp_FisDte.Date) + ''''
            + '    AND SLP_CD  = ''7''             '
            + '    AND SEQNO  IN ( SELECT SEQNO    '
            + '                      FROM GCSLIPFT '
            + '                     WHERE FIS_DTE  = ''' + FormatDateTime('YYYYMMDD', dtp_FisDte.Date) + ''''
            + '                       AND SLP_CD   = ''7'' ';

         if ComboBox1.ItemIndex = 0 then
            SQL.Text := SQL.Text + ' AND SVG_TRS_CD in (''3'',''4'') ) '
         else
            if ComboBox1.ItemIndex = 1 then
            SQL.Text := SQL.Text + ' AND SVG_TRS_CD in (''0'',''1'',''2'') ) '
         else
            Exit;

         SQL.Text := SQL.Text + ' GROUP BY FIS_DTE, SLP_CD, BIL_NO  ';
         Open;
         First;

         if RecordCount > 0 then
         begin
            sgd_Data.RowCount := RecordCount + 1;

            while not eof do
            begin
               sgd_Data.Cells[1, iLp] := FieldByName('FIS_DTE').AsString;
               ;
               sgd_Data.Cells[2, iLp] := FieldByName('SLP_CD').AsString;
               sgd_Data.Cells[3, iLp] := FieldByName('SEQNO').AsString;
               sgd_Data.Cells[4, iLp] := FieldByName('COMMENTS').AsString;
               sgd_Data.Cells[5, iLp] := FormatFloat('\#,##0', To_Number(FieldByName('TOT_AMT').AsString));
               if ComboBox1.ItemIndex = 0 then
                  sgd_Data.Cells[6, iLp] := 'Y'
               else
                  sgd_Data.Cells[6, iLp] := 'N';

               Inc(iLp);
               Next;
            end;
         end;
      end;

      sgd_Data.Row := 1;
      sgd_DataClick(Sender);

   finally
      Screen.Cursor := crDefault;
      wADOQuery.Destroy;
   end;
end;

procedure TGC3132S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3132S := nil;
end;

procedure TGC3132S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet01.Close;
      CDSet01.Open;
      CDSet08.Close;
      CDSet08.Open;
      CDSet09.Close;
      CDSet09.Open;
      CDSet10.Close;
      CDSet10.Open;
      CDSet18.Close;
      CDSet18.Open;
      CDSetCU.Close;
      CDSetCU.Open;
   end;
end;

procedure TGC3132S.FormShow(Sender: TObject);
begin
   sgd_Data.Cells[4, 0] := '적      요';
   sgd_Data.Cells[5, 0] := '총결의금액';
   sgd_Data.Cells[6, 0] := '요약Y/N';
   ed_Dept.Text := gUserDept;
   ed_Hospi.Text := gUserHospi;
   dtp_FisDte.DateTime := StrToDate(gSysDate_1);
end;

procedure TGC3132S.sgd_DataClick(Sender: TObject);
begin
   if sgd_Data.Cells[1, 1] = '' then
      Exit;

   with CDSet1 do
   begin
      //Close이벤트에서 pn_input 활성, pn_data 비활성
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT A.FIS_DTE             FIS_DTE ,                  '
         + '      	 A.SLP_CD              SLP_CD  ,                  '
         + '  	     A.BIL_NO              SEQNO   ,                  '
         + '  	     A.ROWNO               ROWNO   ,                  '
         + '  	     A.ACCT_CD             ACCT_CD,                   '
         + ' 		     ISNULL(A.D_MONY, 0)   D_MONY  ,                  '
         + '  	     ISNULL(A.C_MONY, 0)   C_MONY  , 		              '
         + '  	     A.FUNDS_CD            FUNDS_CD,                  '
         + '  	     A.ACCNO               ACCNO   ,                  '
         + '  	     A.SLP_ACT_CD          SLP_ACT_CD, 		            '
         + '  	     A.SDTE                SDTE    ,                  '
         + '  	     A.EDTE                EDTE    ,                  '
         + '  	     A.COMMENTS            COMMENTS ,                 '
         + '  	     A.SVG_TRS_CD          SVG_TRS_CD,                '
         + '  	     A.MGTITEM1            MGTITEM1  ,                '
         + '  	     B.FUNDS_KND_CD        ACC_FUNDS_KND_CD,          '
         + '  	     B.ACCT_CD             ACC_ACCT_CD,               '
         + '  	     B.SVG_CD              ACC_SVG_CD  ,              '
         + '  	     B.BNK_CD              ACC_BANK_CD ,              '
         + '  	     B.SEQNO               ACC_SEQNO   ,              '
         + '  	     A.HOSPI               HOSPI       ,              '
         + '  	     A.DEPT_CD             DEPT_CD,     		 	        '
         + '  	     '' ''                 FLAG         		 	        '
         + '    FROM GCSLIPFT A, GCMSVMBT B                           '
         + '   WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD	                '
         + '     AND B.ACCNO        =* A.ACCNO                        '
         + '     AND B.BNK_CD       =* A.BNK_CD                       '
         + '     AND B.SEQNO        =* A.MGTNO    	                  '
         + '     AND A.FIS_DTE      = :i_FIS_DTE                      '
         + '     AND A.SLP_CD       = :i_SLP_CD                       '
         + '     AND A.BIL_NO  BETWEEN :i_FROM_SEQNO AND :i_TO_SEQNO  '
         + '   ORDER BY FIS_DTE, SLP_CD, SEQNO, ROWNO	                ';

      Parameters.ParamByName('i_FIS_DTE').Value := sgd_Data.Cells[1, sgd_Data.Row];
      Parameters.ParamByName('i_SLP_CD').Value := sgd_Data.Cells[2, sgd_Data.Row];
      Parameters.ParamByName('i_FROM_SEQNO').Value := sgd_Data.Cells[3, sgd_Data.Row];
      Parameters.ParamByName('i_TO_SEQNO').Value := sgd_Data.Cells[3, sgd_Data.Row];
      Open;
      EnableControls;

      if not Eof then
         ed_vendor.SetFocus;
   end;
end;

procedure TGC3132S.sgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_Data.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_Data.Cells[ACol, ARow]);

      if (ARow = 0) or (ACol = 6) then            //title행과 출력구분(6열)은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
      else
      begin
         if ACol = 5 then                         //결의금액는 오른쪽 정렬
            TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
         else
            TextOut(Rect.Left + 2, Rect.Top + 2, sgd_data.Cells[ACol, ARow])
      end;
   end;
end;

procedure TGC3132S.sgd_DataMouseDown(Sender: TObject; Button: TMouseButton;
   Shift: TShiftState; X, Y: Integer);
var
   GridCoord: TGridCoord;
begin
   if Trim(sgd_Data.Cells[1, sgd_Data.Row]) = '' then
      Exit;

   with sgd_Data do
   begin
      GridCoord := MouseCoord(X, Y);
      if GridCoord.X = 6 then
      begin
         if (Cells[GridCoord.X, Row] = 'N') then
            Cells[GridCoord.X, Row] := 'Y'
         else
            Cells[GridCoord.X, Row] := 'N';
      end;
   end;
end;

procedure TGC3132S.BitBtn1Click(Sender: TObject);
var
   sSelectCond, sSlpNo: string;
   i, iLp: Integer;
   dAmt: Double;
begin
   dAmt := 0;
   sSelectCond := '';

   for iLp := 1 to sgd_Data.RowCount - 1 do
   begin
      if sgd_Data.Cells[6, iLp] = 'Y' then
      begin
         sSlpNo := sgd_Data.Cells[3, iLp];
         if sSelectCond <> '' then
            sSelectCond := sSelectCond + ',';
         sSelectCond := sSelectCond + '''' + sSlpNo + ''' ';
         dAmt := dAmt + To_Number(sgd_Data.Cells[5, iLp]);
      end;
   end;

   if sSelectCond = '' then
   begin
      MessageDlgTimer('요약체크를 확인하십시오');
      sgd_Data.Col := 5;
      sgd_Data.SetFocus;
      Exit;
   end;

   // 걸재라인을 세팅한다.
   try
      fList := TStringList.Create;
      fAList := TStringList.Create;

      GC8000S := TGC8000S.Create(Application);
      GC8000S.ShowModal;
      // 결재라인을 세팅.
      for i := 0 to GC8000S.LSB_Line.Items.Count - 1 do
      begin
         fList.Add(GC8000S.LSB_Line.Items[i]);
      end;
      // 합의라인을 세팅.
      for i := 0 to GC8000S.LSB_Agre.Items.Count - 1 do
      begin
         fAList.Add(GC8000S.LSB_Agre.Items[i]);
      end;

   finally
      GC8000S.Free;
   end;

   try
      ShowWait(001);                              //자료를 조회하고 있습니다.
      Application.ProcessMessages;

      Application.CreateForm(TGC3132R, GC3132R);
      Application.CreateForm(TGC3132R2, GC3132R2);

      GC3132R.fLIST := TStringList.Create;
      GC3132R.fALIST := TStringList.Create;

      for i := 0 to fLIST.Count - 1 do
      begin
         GC3132R.fList.Add(fLIST.Strings[i]);
      end;
      for i := 0 to fALIST.Count - 1 do
      begin
         GC3132R.fAList.Add(fALIST.Strings[i]);
      end;

      with CDSetReport do
      begin
         Close;
         Sql.Clear;
         SQL.Text := '  SELECT A.FIS_DTE                FIS_DTE,  '
            + '         A.ACCT_CD                ACCT_CD,  '
            + '         B.ACCT_NM                ACCT_NM,  '
            + '         ISNULL(SUM(A.D_MONY),0)  TOT_DSUM, '
            + '         ISNULL(SUM(A.C_MONY),0)  TOT_CSUM  '
            + '    FROM GCSLIPFT A , GCCACCTT  B           '
            + '   WHERE A.FIS_DTE = ''' + FormatDateTime('YYYYMMDD', dtp_FisDte.Date) + ''''
            + '     AND A.SLP_CD  = ''7''                  '
            + '     AND B.ACCT_CD = A.ACCT_CD              '
            + '     AND A.SEQNO in (' + sSelectCond + ')   '
            + '   GROUP BY A.FIS_DTE, A.ACCT_CD, B.ACCT_NM ';
         Open;
      end;

      GC3132R.qrlbl_hospi.Caption := dblCombx_hospi.Text;
      GC3132R.qrlbl_dept.Caption := dblCombx_Dept_cd.Text;
      GC3132R.qrlbl_koramt.Caption := '金' + To_KorNumber(dAmt) + '원정(\' + FormatFloat('#,##0', dAmt) + ')';
      GC3132R.qrlbl_DSum.Caption := '\' + FormatFloat('#,##0', dAmt);
      GC3132R.qrlbl_CSum.Caption := '\' + FormatFloat('#,##0', dAmt);
      GC3132R.qrbl_FISDTE.Caption := '작성년월일 : ' + FormatMaskText('####-##-##;0;', CDSet1.FieldByName('FIS_DTE').AsString);
      CDSet1.Open;

      GC1000S.QRCompositeReport1.Reports.Clear;
      GC1000S.QRCompositeReport1.Reports.Add(GC3132R.QuickRep1);
      GC1000S.QRCompositeReport1.Reports.Add(GC3132R2.QuickRep1);
      HideWait;

      GC1000S.QRCompositeReport1.Preview;

   finally
      Application.ProcessMessages;
   end;
end;

procedure TGC3132S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3132S.ed_hospiChange(Sender: TObject);
begin
   dblCombx_hospi.KeyValue := ed_hospi.Text;
end;

procedure TGC3132S.ed_deptChange(Sender: TObject);
begin
   dblCombx_dept_cd.KeyValue := ed_dept.Text;
end;

procedure TGC3132S.dblCombx_dept_cdClick(Sender: TObject);
begin
   ed_Dept.Text := dblCombx_Dept_cd.KeyValue;
end;

procedure TGC3132S.dblCombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.Text := dblCombx_Hospi.KeyValue;
end;

procedure TGC3132S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC3132S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
