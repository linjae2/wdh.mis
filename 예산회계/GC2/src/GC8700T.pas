unit GC8700T;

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
   StdCtrls,
   DBCtrls,
   ExtCtrls,
   Buttons,
   ComCtrls,
   Mask,
   Grids,
   DBGrids,
   Db,
   DBClient,
   Variants,
   ADODB;

type
   TGC8700S = class(TForm)
      Panel1: TPanel;
      Label10: TLabel;
      Label24: TLabel;
      Label30: TLabel;
      DBGrid3: TDBGrid;
      Panel3: TPanel;
      BitBtnEnd: TBitBtn;
      BitBtnPri: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      BitBtnReg: TBitBtn;
      DS3: TDataSource;
      DS1: TDataSource;
      Timer1: TTimer;
      BitBtnAllDel: TBitBtn;
      Med_StNo: TMaskEdit;
      Med_EdNo: TMaskEdit;
      Dtp_Start: TDateTimePicker;
      Dtp_End: TDateTimePicker;
      BitBtnSel: TBitBtn;
      Label4: TLabel;
      Edt_Dept: TEdit;
      Panel2: TPanel;
      Label1: TLabel;
      DBGrid1: TDBGrid;
      pnl_Dept: TPanel;
      dblcombx_Dept: TDBLookupComboBox;
      Label31: TLabel;
      PnlSEQNO: TPanel;
      Label23: TLabel;
      Label25: TLabel;
      Edt_IDept: TDBEdit;
      DBLCBoxCU0: TDBLookupComboBox;
      dblcombx_Hospi: TDBLookupComboBox;
      Label29: TLabel;
      pnl_Hospi: TPanel;
      Dtp_FisDte: TDateTimePicker;
      BitBtn2: TBitBtn;
      Panel4: TPanel;
      pnl_qty: TPanel;
      Pnl_amt: TPanel;
      Pn_Dept: TPanel;
      DBE_COMMEMT: TDBEdit;
      CDSet3: TADOQuery;
      CDSet1: TADOQuery;
      CDSet3FIS_DTE: TStringField;
      CDSet3SLP_CD: TStringField;
      CDSet3SEQNO: TStringField;
      CDSet3HOSPI: TStringField;
      CDSet3DEPT_CD: TStringField;
      CDSet3TITLE: TStringField;
      CDSet3SLP_ACT_CD: TStringField;
      CDSet3AMT: TBCDField;
      CDSet3LuSAC: TStringField;
      CDSet3CaSAC: TStringField;
      CDSet3LuSLP_CD: TStringField;
      CDSetAC: TADOQuery;
      CDSetDelta: TADOQuery;
      CDSetCU: TADOQuery;
      DSCU: TDataSource;
      DSVC: TDataSource;
      CDSetVC: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1HOSPI: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1TITLE: TStringField;
      CDSet1SZ: TStringField;
      CDSet1UNT: TStringField;
      CDSet1USERID: TStringField;
      CDSet1UPD_DTE: TStringField;
      CDSet1QTY: TBCDField;
      CDSet1PRICE: TBCDField;
      CDSet1AMT: TBCDField;
      CDSet1COMMEMT: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1FLAG: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1LuHOSPI12: TStringField;
      CDSet1LuACCT_CD2: TStringField;
      CDSet1caRowNo: TIntegerField;
      Panel6: TPanel;
      Label2: TLabel;
      Label3: TLabel;
    Edit2: TEdit;
    Button1: TButton;
      procedure BitBtnDelClick(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnPriClick(Sender: TObject);
      procedure BitBtnRegClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure Dtp_FisDteChange(Sender: TObject);
      procedure DBGrid1CellClick(Column: TColumn);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
         State: TGridDrawState);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormShow(Sender: TObject);
      procedure DS3DataChange(Sender: TObject; Field: TField);
      procedure CDSet3CalcFields(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure Timer1Timer(Sender: TObject);
      procedure BitBtnAllDelClick(Sender: TObject);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure dblcombx_DeptClick(Sender: TObject);
      procedure Edt_DeptChange(Sender: TObject);
      procedure Dtp_StartChange(Sender: TObject);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure DBGrid1EditButtonClick(Sender: TObject);
      procedure Edt_IDeptChange(Sender: TObject);
      procedure DBLCBoxCU0Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
   private
      rv: Integer;
      procedure GetSlipSum(Sender: TObject);      // 차변금액합계
      procedure CheckACCT_CD(const sACCT_CD: string); // 입력계정체크
      procedure CheckEnabled(wSlpActCd: string);  // 회계처리단계체크
   public
      fList, fAList: TStringList;                 // 결재라인용, 합의라인용
      fSLP_CD: string;                            // 지출,수입구분
   end;

var
   GC8700S: TGC8700S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC8000T,
   GC9001T,
   GC8700T1,
   GC8100T,
   gca_p_80;

var
   f_AMT, f_QTY, f_AMT_SUM, f_QTY_SUM: Extended;
   fDelCount, iLastRowNo: Integer;
   sTITLE, sSEQNO, sCOST_UNT, sSZ, sCOMMENTS: string;

   {$R *.DFM}

procedure TGC8700S.FormShow(Sender: TObject);
begin
   Pnl_Hospi.Caption := gUserHospiNm;
   Pnl_Dept.Caption := gUserDeptNm;
   Edt_Dept.Text := gUserDept;

   if ((gUserDept <> gsAC) and (gUserDept <> 'HIS')) then
   begin
      EDT_DEPT.Enabled := False;
      dblcombx_Dept.Enabled := False;
      Dtp_FisDte.Enabled := False;
      Edt_IDept.Enabled := False;
      PnlSEQNO.Enabled := False;
   end;

   fDelCount := 0;
   sTITLE := '';
   sCOMMENTS := '';
end;

// 삭제

procedure TGC8700S.BitBtnDelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   // 삭제건수
   fDelCount := fDelCount + 1;

   CDSet1.Edit;
   CDSet1.FieldByName('FLAG').AsString := 'D';
   CDSet1.Post;

   // 삭제된 필드를 안 보여주기 위하여 필터링을 한다.
   CDSet1.DisableControls;
   CDSet1.Filtered := False;
   CDSet1.Filter := 'FLAG <> ''D''';
   CDSet1.Filtered := True;
   CDSet1.EnableControls;

   // 차변금액의 합계를 구하는 루틴.
   GetSlipSum(Sender);
end;

// 종료

procedure TGC8700S.BitBtnEndClick(Sender: TObject);
begin
   Close;
   //  ModalResult := mrOk;
end;

// 추가

procedure TGC8700S.BitBtnNewClick(Sender: TObject);
begin
   if (CDSet1.Active) and (CDSet1.LockType = ltBatchOptimistic) then
   begin
      CDSet1.Append;
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Panel2.Enabled := True;
   end;
end;

// 출력

procedure TGC8700S.BitBtnPriClick(Sender: TObject);
var
   wFisDte: string;
   i: Integer;
begin

   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
   begin
      MessageDlg('아직 저장되지 않았거나 조회된 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '먼저 저장또는 조회작업을 하신후에 출력하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   // 2020.04.29 지출/수입결의서 총액과 물품명세서 총액이 다른경우 출력하지 못하도록...(세미샘 요청)
   // 사용부서에서 물품명세서 금액을 틀리게(총무팀 0호0샘) 출력해서 가져오는 경우가 있어서...자동 체크하고 싶다고 함.
   // 2020.05.19 차/대변 총액만 비교했던것을 차/대변의 현금계정과 비교하도록 변경
   if (Pnl_amt.Caption = GC8100S.pnl_CASHDSum.Caption) or (Pnl_amt.Caption = GC8100S.pnl_CASHCSum.Caption) then
   begin
       try
          // 레포트화면생성 (낱장출력)
          Application.CreateForm(TGC8700S1, GC8700S1);

          with GC8700S1 do
          begin
             // Title 처리
             QRl_SheetNo.Caption := CDSet1.FieldByName('FIS_DTE').AsString + '-' + fSLP_CD + '-' + CDSet1.FieldByName('SEQNO').AsString;
             QRL_DrSum.Caption := Trim(Pnl_qty.Caption);
             QRL_CrSum.Caption := Trim(Pnl_amt.Caption);
             QuickRep1.Preview;
          end;

       finally
          GC8700S1 := nil;
          GC8700S1.Free;
          fList.Free;
          fAList.Free;
          CDSet1.First;
       end;
   end
   else
   begin
      MessageDlg('물품명세서의 총액이 지출/수입결의요청서의 총액과 다릅니다.' + #13 + #10 + '' + #13 + #10 + '물품명세서의 총액을 수정 및 저장 후에 출력하십시오.', mtInformation, [mbOK], 0);
      exit;
   End;
end;

// 신규등록

procedure TGC8700S.BitBtnRegClick(Sender: TObject);
begin
   sTITLE := '';
   sCOMMENTS := '';
   f_AMT := 0;
   f_QTY := 0;
   iLastRowNo := 0;
   Pnl_qty.Caption := FormatFloat('#,##0', f_qty);
   Pnl_amt.Caption := FloatToStrF(f_amt, ffCurrency, 15, 0);

   //전표테이블을 조회하는 루틴.
   with CDSet1 do
   begin
      Close;
      LockType := ltBatchOptimistic;
      Sql.Clear;
      SQL.Text := ' select  FIS_DTE	        FIS_DTE,		          '
         + '  		    SLP_CD	        SLP_CD,	              '
         + '  		    SEQNO           SEQNO,	              '
         + '  		    ROWNO           ROWNO,	              '
         + '  		    HOSPI           HOSPI,                '
         + '  		    ACCT_CD         ACCT_CD,	            '
         + ' 		    DEPT_CD	        DEPT_CD,              '
         + '  		    TITLE           TITLE,	              '
         + '  		    SZ	            SZ,	                  '
         + '  		    UNT             UNT,	                '
         + '  		    USERID	        USERID,	              '
         + '  		    UPD_DTE         UPD_DTE,	            '
         + '  		    ISNULL(QTY,0)   QTY,	                '
         + '  		    ISNULL(PRICE,0) PRICE,	              '
         + '  		    ISNULL(AMT,0)   AMT,	                '
         + '  		    COMMEMT         COMMEMT,              '
         + '  		    SLP_ACT_CD      SLP_ACT_CD,           '
         + '  		    ''U''           FLAG	                '
         + '    from GCGOODES                              '
         + '   where FIS_DTE = ''0000''                    ';
      Open;
      Append;
   end;

   DBGrid1.SelectedIndex := 2;
   DBGrid1.SetFocus;
end;

// 저장

procedure TGC8700S.BitBtnSavClick(Sender: TObject);
var
   i, j, k: Integer;
   Rows: Integer;
   US: Variant;
   FIS_DTE: Variant;
   SLP_CD: Variant;
   SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   DEPT_CD: Variant;
   ACCT_CD: Variant;
   QTY: Variant;
   PRICE: Variant;
   AMT: Variant;
   TITLE: Variant;
   SZ: Variant;
   UNT: Variant;
   COMMEMT: Variant;
   SLP_ACT_CD: Variant;
   UPD_DTE: Variant;
   USERID: Variant;
   o_SEQNO: Variant;
   wState: string;
   wBookMark: TBookMark;

begin
   try
      if (not CDSet1.Active) then
         exit;

      if (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Post;

      if CDSet1.FieldByName('ACCT_CD').AsString = '' then
      begin
         MessageDlg('계정과목을 입력하십시오', mtWarning, [mbOK], 0);
         DBGrid1.SelectedField := CDSet1.FieldByName('ACCT_CD');
         //DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
      end;

      if CDSet1.FieldByName('TITLE').AsString = '' then
      begin
         MessageDlg('품명을 입력하십시오', mtWarning, [mbOK], 0);
         DBGrid1.SelectedField := CDSet1.FieldByName('TITLE');
         //DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
      end;

      if CDSet1.FieldByName('AMT').AsString = '' then
      begin
         MessageDlg('금액을 입력하십시오', mtWarning, [mbOK], 0);
         DBGrid1.SelectedField := CDSet1.FieldByName('AMT');
         //DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
      end;

      // 총 처리건수
      Rows := CDSet1.RecordCount + fDelCount;
      //메모리를 할당한다.
      US := VarArrayCreate([0, Rows - 1], VarOleStr);
      FIS_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      SLP_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      ROWNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);
      DEPT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      QTY := VarArrayCreate([0, Rows - 1], VarOleStr);
      PRICE := VarArrayCreate([0, Rows - 1], VarOleStr);
      AMT := VarArrayCreate([0, Rows - 1], VarOleStr);
      TITLE := VarArrayCreate([0, Rows - 1], VarOleStr);
      SZ := VarArrayCreate([0, Rows - 1], VarOleStr);
      UNT := VarArrayCreate([0, Rows - 1], VarOleStr);
      SLP_ACT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      UPD_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      USERID := VarArrayCreate([0, Rows - 1], VarOleStr);
      COMMEMT := VarArrayCreate([0, Rows - 1], VarOleStr);
      o_SEQNO := VarArrayCreate([0, 0], VarOleStr);


      // CDSet Copy
      CDSetDelta.Clone(CDSet1);
      CDSetDelta.First;

      i := 0;
      while not CDSetDelta.EOF do
      begin
         // Flag
         wState := CDSetDelta.FieldByName('FLAG').AsString;

         if (CDSet3.FieldByName('SLP_ACT_CD').AsString <> '1') and
            (wState = '') then
            wState := 'U';

         //삭제된 데이타
         if wState = 'D' then
         begin
            US[i] := 'D';
            FIS_DTE[i] := CDSetDelta.FieldByName('FIS_DTE').AsString;
            SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
            SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
            ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
            // 한번에 한건씩만 처리하기 위함.
            i := i + 1;
            CDSetDelta.Next;
            Continue;
         end;

         //입력된 데이타
         if (wState = 'I') then
         begin
            US[i] := 'I';
            FIS_DTE[i] := DateToStr2(Dtp_FisDte.Date);
            SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
            SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
            ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
            HOSPI[i] := CDSetDelta.FieldByName('HOSPI').AsString;
            UPD_DTE[i] := CDSetDelta.FieldByName('UPD_DTE').AsString;
            USERID[i] := CDSetDelta.FieldByName('USERID').AsString;
            DEPT_CD[i] := CDSetDelta.FieldByName('DEPT_CD').AsString;
            ACCT_CD[i] := CDSetDelta.FieldByName('ACCT_CD').AsString;
            QTY[i] := CDSetDelta.FieldByName('QTY').AsString;
            PRICE[i] := CDSetDelta.FieldByName('PRICE').AsString;
            AMT[i] := CDSetDelta.FieldByName('AMT').AsString;
            SLP_ACT_CD[i] := CDSetDelta.FieldByName('SLP_ACT_CD').AsString;
            TITLE[i] := CDSetDelta.FieldByName('TITLE').AsString;
            SZ[i] := CDSetDelta.FieldByName('SZ').AsString;
            UNT[i] := CDSetDelta.FieldByName('UNT').AsString;
            COMMEMT[i] := CDSetDelta.FieldByName('COMMEMT').AsString;
            // 한번에 한건씩만 처리하기 위함.
            i := i + 1;
            CDSetDelta.Next;
            Continue;
         end;

         //수정된 데이타나 지출예정일자를 변경시킬 경우
         if (wState = 'U') or (Dtp_FisDte.Tag = 1) then
         begin
            US[i] := 'U';
            FIS_DTE[i] := DateToStr2(Dtp_FisDte.Date);
            SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
            SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
            ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
            HOSPI[i] := CDSetDelta.FieldByName('HOSPI').AsString;
            UPD_DTE[i] := CDSetDelta.FieldByName('UPD_DTE').AsString;
            USERID[i] := CDSetDelta.FieldByName('USERID').AsString;
            DEPT_CD[i] := CDSetDelta.FieldByName('DEPT_CD').AsString;
            ACCT_CD[i] := CDSetDelta.FieldByName('ACCT_CD').AsString;
            QTY[i] := CDSetDelta.FieldByName('QTY').AsString;
            PRICE[i] := CDSetDelta.FieldByName('PRICE').AsString;
            AMT[i] := CDSetDelta.FieldByName('AMT').AsString;
            SLP_ACT_CD[i] := '1';                 // CDSetDelta.FieldByName('SLP_ACT_CD').AsString;
            TITLE[i] := CDSetDelta.FieldByName('TITLE').AsString;
            SZ[i] := CDSetDelta.FieldByName('SZ').AsString;
            UNT[i] := CDSetDelta.FieldByName('UNT').AsString;
            COMMEMT[i] := CDSetDelta.FieldByName('COMMEMT').AsString;

            if CDSetDelta.FieldByName('FIS_DTE').AsString <> '' then
               FIS_DTE[i] := DateToStr2(Dtp_FisDte.Date);
            if CDSetDelta.FieldByName('SLP_CD').AsString <> '' then
               SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
            if CDSetDelta.FieldByName('SEQNO').AsString <> '' then
               SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
            if CDSetDelta.FieldByName('ROWNO').AsString <> '' then
               ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
            if CDSetDelta.FieldByName('HOSPI').AsString <> '' then
               HOSPI[i] := CDSetDelta.FieldByName('HOSPI').AsString;
            if CDSetDelta.FieldByName('UPD_DTE').AsString <> '' then
               UPD_DTE[i] := CDSetDelta.FieldByName('UPD_DTE').AsString;
            if CDSetDelta.FieldByName('USERID').AsString <> '' then
               USERID[i] := s_UserID;             //CDSetDelta.FieldByName('REG_USR').AsString;
            if CDSetDelta.FieldByName('DEPT_CD').AsString <> '' then
               DEPT_CD[i] := CDSetDelta.FieldByName('DEPT_CD').AsString;
            ACCT_CD[i] := CDSetDelta.FieldByName('ACCT_CD').AsString;
            if CDSetDelta.FieldByName('QTY').AsString <> '' then
               QTY[i] := CDSetDelta.FieldByName('QTY').AsString;
            if CDSetDelta.FieldByName('PRICE').AsString <> '' then
               PRICE[i] := CDSetDelta.FieldByName('PRICE').AsString;
            if CDSetDelta.FieldByName('AMT').AsString <> '' then
               AMT[i] := CDSetDelta.FieldByName('AMT').AsString;
            if CDSetDelta.FieldByName('SLP_ACT_CD').AsString <> '' then
               SLP_ACT_CD[i] := '1';
            if CDSetDelta.FieldByName('TITLE').AsString <> '' then
               TITLE[i] := CDSetDelta.FieldByName('TITLE').AsString;
            if CDSetDelta.FieldByName('SZ').AsString <> '' then
               SZ[i] := CDSetDelta.FieldByName('SZ').AsString;
            if CDSetDelta.FieldByName('UNT').AsString <> '' then
               UNT[i] := CDSetDelta.FieldByName('UNT').AsString;
            if CDSetDelta.FieldByName('COMMEMT').AsString <> '' then
               COMMEMT[i] := CDSetDelta.FieldByName('COMMEMT').AsString;

            // 한번에 한건씩만 처리하기 위함.
            i := i + 1;
            CDSetDelta.Next;
            Continue;
         end;

         CDSetDelta.Next;
      end;

      if i = 0 then
         Exit;

      Screen.Cursor := crHourGlass;

      // gca_p_80.pas
      try
         rv := gca_t_GCGOODES(IntToStr(i),
            US,
            FIS_DTE,
            SLP_CD,
            SEQNO,
            ROWNO,
            HOSPI,
            ACCT_CD,
            DEPT_CD,
            TITLE,
            SZ,
            UNT,
            QTY,
            PRICE,
            AMT,
            SLP_ACT_CD,
            COMMEMT,
            o_SEQNO);

         //Panel에 전표번호를 보여준다.
         if VarToStr(SEQNO[0]) = '000' then
            PnlSEQNO.Caption := VarToStr(o_SEQNO[0]);

         // TP Server 작업이 성공적으로 수행된 경우
         if (rv > 0) then
         begin
            if (VarToStr(SEQNO[0]) = '000') then
            begin
               //이부분에서 필수입력항목이 입력되지 않았다는 Message가 나온다.
               CDSet1.DisableControls;
               CDSet1.Tag := 1;
               CDSet1.First;
               while not CDSet1.Eof do
               begin
                  CDSet1.Edit;
                  CDSet1.FieldByName('SEQNO').Value := VarToStr(o_SEQNO[0]);
                  CDSet1.Post;
                  CDSet1.Next;
               end;
               //끝났음.
               CDSet1.Tag := 0;
               CDSet1.EnableControls;
            end;

            Timer1.Enabled := True;
            fDelCount := 0;                       // 삭제된 건수 다시 리셋한다.

            // 저장이 성공적으로 수행된 경우 다시 조회를 한다.
            BitBtnSelClick(nil);
            BitBtnEnd.Enabled := True;

            MessageDlgTimer('물품명세서 등록이 완료되었습니다.');
         end;

      finally
         //메모리를 해제한다.
         Dtp_FisDte.Tag := 0;
         VarClear(US);
         VarClear(FIS_DTE);
         VarClear(SLP_CD);
         VarClear(SEQNO);
         VarClear(ROWNO);
         VarClear(HOSPI);
         VarClear(UPD_DTE);
         VarClear(USERID);
         VarClear(DEPT_CD);
         VarClear(ACCT_CD);
         VarClear(QTY);
         VarClear(PRICE);
         VarClear(AMT);
         VarClear(SLP_ACT_CD);
         VarClear(TITLE);
         VarClear(SZ);
         VarClear(UNT);
         VarClear(COMMEMT);
         VarClear(o_SEQNO);
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 전체삭제

procedure TGC8700S.BitBtnAllDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
      Exit;

   if MessageDlg('선택하신 물품명세서를 삭제하시겠습니까?', mtInformation, [mbOk, mbCancel], 0) = mrOK then
   begin
      // 삭제 쿼리
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);
      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCGOODES '
            + '  where FIS_DTE = ''' + CDSet3.FieldByName('FIS_DTE').AsString + ''''
            + '    and SLP_CD  = ''' + CDSet3.FieldByName('SLP_CD').AsString + ''''
            + '    and SEQNO   = ''' + CDSet3.FieldByName('SEQNO').AsString + '''';
         wQuery.ExecSQL;
      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제 중 에러가 발생했습니다.!!' + #13#10 + E.Message);
            Exit;
         end;
      end;
      wRc := commit_work(wQuery);
      wQuery.Destroy;

      CDSet3.Delete;
      CDSet3.DisableControls;
      CDSet3.Close;
      CDSet3.Open;
      CDSet3.EnableControls;

      MessageDlg('물품명세서 삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
   end;
end;

// 조회

procedure TGC8700S.BitBtnSelClick(Sender: TObject);
begin
   try
      CDSet1.Close;

      // 지출결의화면에서 넘어올때나 저장후 조회시엔 메세지 뛰우지 않는다.
      if Sender <> nil then
      begin
         ShowWait(001);
         Application.ProcessMessages;
      end;

      with CDSet3 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.TExt := ' select FIS_DTE	          FIS_DTE,		               '
            + '  	     SLP_CD	            SLP_CD,	                   '
            + '  	     SEQNO		          SEQNO,                     '
            + '  	     HOSPI  	          HOSPI,                     '
            + ' 		   DEPT_CD	          DEPT_CD,                   '
            + ' 		   max(TITLE)  	      TITLE,	                   '
            + ' 		   max(SLP_ACT_CD)    SLP_ACT_CD,	               '
            + ' 		   sum(ISNULL(AMT,0)) AMT                        '
            + '   from GCGOODES                                      '
            + '  Where FIS_DTE BETWEEN ''' + DateToStr2(Dtp_Start.Date) + ''' and ''' + DateToStr2(Dtp_End.Date) + ''' '
            + '    and SLP_CD = ''' + fSLP_CD + '''                      '
            + '    and SEQNO between :iSEQNO1 and :iSEQNO2           '
            + '    and DEPT_CD  like  rtrim(''' + dblcombx_Dept.KeyValue + ''') + ''%'' '
            + '    and HOSPI like rtrim(''' + dblcombx_hospi.Text + ''') + ''%''        '
            + '    and SLP_ACT_CD < ''3''                            '
            + '  group by FIS_DTE, SLP_CD, SEQNO, HOSPI, DEPT_CD     '
            + '  order by FIS_DTE, SLP_CD, SEQNO                     ';

         // 일련번호
         if Trim(Med_StNo.Text) = '' then
            Parameters.ParamByName('iSEQNO1').Value := '000'
         else
            Parameters.ParamByName('iSEQNO1').Value := Med_StNo.Text;
         if Trim(Med_EdNo.Text) = '' then
            Parameters.ParamByName('iSEQNO2').Value := '999'
         else
            Parameters.ParamByName('iSEQNO2').Value := Med_EdNo.Text;

         Open;
         EnableControls;
      end;

   finally
      if Sender <> nil then
         HideWait;
   end;
end;

procedure TGC8700S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TDBEdit(Sender) = DBE_COMMEMT then
      begin
         if CDSet1.RecNo > 0 then
            CDSet1.Next
         else
            CDSet1.Append;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Exit;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC8700S.Dtp_FisDteChange(Sender: TObject);
var
   sFIS_DTE: string;
begin
   if (not CDSet1.Active) then
      Exit;
   sFIS_DTE := CDSet1.FieldByName('FIS_DTE').AsString;
end;

procedure TGC8700S.DBGrid1CellClick(Column: TColumn);
begin
   if not CDSet1.Active then
      Exit;
   CheckACCT_CD(CDSet1.FieldByName('ACCT_CD').AsString);
end;

procedure TGC8700S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   //화살표를 Tab 처럼 사용하기 위해 Grid의 상태를 파악.
   if State = [gdSelected, gdFocused] then
      DBGrid1.Tag := 1
   else
      DBGrid1.Tag := 0;

   //필드의 상태에 따라 그리드의 색깔을 바꾼다.
   if Column.ReadOnly then
      Column.Color := $00DADADA
   else
      Column.Color := clWhite;
end;

procedure TGC8700S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
      else
      begin
         DBE_COMMEMT.SetFocus;
      end;
   end;
end;

// 금액의 합계를 구한다.

procedure TGC8700S.GetSlipSum(Sender: TObject);
begin
   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
   begin
      f_AMT := f_AMT + CDSet1.FieldByName('AMT').AsFloat - f_AMT;
      f_QTY := f_QTY + CDSet1.FieldByName('QTY').AsFloat - f_QTY;
   end;

   Pnl_qty.Caption := FormatFloat('#,##0', f_qty);
   Pnl_amt.Caption := FloatToStrF(f_amt, ffCurrency, 15, 0);
   f_AMT_SUM := CDSet1.FieldByName('AMT').AsFloat;
   f_QTY_SUM := CDSet1.FieldByName('QTY').AsFloat;

   // 조회할 때도 금액을 계산한다.
   if CDSet1.State = dsBrowse then
   begin
      CDSet1.DisableControls;
      f_AMT := 0;
      f_QTY := 0;
      CDSet1.First;
      while not CDSet1.EOF do
      begin
         if CDSet1.FieldByName('FLAG').AsString <> 'D' then
         begin
            f_AMT := f_AMT + CDSet1.FieldByName('AMT').AsFloat;
            f_QTY := f_QTY + CDSet1.FieldByName('QTY').AsFloat;
         end;
         CDSet1.Next;
      end;
      Pnl_qty.Caption := FormatFloat('#,##0', f_qty);
      Pnl_amt.Caption := FloatToStrF(f_amt, ffCurrency, 15, 0);

      CDSet1.Last;
      CDSet1.EnableControls;
   end;
end;

// 계정체크

procedure TGC8700S.CheckACCT_CD(const sACCT_CD: string);
begin
   DBGrid1.Columns[5].ReadOnly := False;
   DBGrid1.Columns[6].ReadOnly := False;

   if sACCT_CD = '' then
   begin
      //    Label11.Enabled    := False;
      //    Dbe_Vendor.Enabled := False;
      //    DBLCBoxVC.Enabled  := False;
      //    Dbe_Vendor.Color   := $00dadada;
      //    DBLCBoxVC.Color    := $00dadada;
   end;
   { else begin
      // 전도금정산계정은 차변금액만 입력할 수 있다.
      if sACCT_CD = '11291' then DBGrid1.Columns[6].ReadOnly := True;

      with CDSetAC do begin
        if FieldByName('VENDOR_YN').Value = 'Y' then begin
          Label11.Enabled    := True;
          Dbe_Vendor.Enabled := True;
          DBLCBoxVC.Enabled  := True;
          Dbe_Vendor.Color   := clWhite;
          DBLCBoxVC.Color    := clWhite;
        end
        else begin
          Label11.Enabled    := False;
          Dbe_Vendor.Text    := '';
          Dbe_Vendor.Enabled := False;
          DBLCBoxVC.Enabled  := False;
          Dbe_Vendor.Color   := $00dadada;
          DBLCBoxVC.Color    := $00dadada;
        end;
      end;
    end;
    if CDSetAC.FieldByName('NOFX_ACCT_YN').AsString <> 'Y' then Exit;}
end;

procedure TGC8700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8700S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if not CDSet1.Active then
      Exit;

   if (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes:
            begin
               try
                  // 저장
                  BitBtnSavClick(nil);
                  // 오류체크
                  if (rv <= 0) then
                  begin
                     CanClose := False;
                     Exit;
                  end;
               finally
                  Timer1Timer(Sender);
               end;
            end;

         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

procedure TGC8700S.DS3DataChange(Sender: TObject; Field: TField);
begin
   try
      if not (CDSet3.Active) or (CDSet3.RecordCount = 0) then
      begin
         CheckEnabled('');
         f_AMT := 0;
         f_qty := 0;
         CDSet1.Close;
      end;

      Screen.Cursor := crHourGlass;

      //전표테이블을 조회하는 루틴.
      with CDSet1 do
      begin
         LockType := ltBatchOptimistic;
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select  FIS_DTE	        FIS_DTE,		          '
            + '  		    SLP_CD	        SLP_CD,	              '
            + '  		    SEQNO           SEQNO,	              '
            + '  		    ROWNO           ROWNO,	              '
            + '  		    HOSPI           HOSPI,                '
            + '  		    ACCT_CD         ACCT_CD,	            '
            + ' 		    DEPT_CD	        DEPT_CD,              '
            + '  		    TITLE           TITLE,	              '
            + '  		    SZ	            SZ,	                  '
            + '  		    UNT             UNT,	                '
            + '  		    USERID	        USERID,	              '
            + '  		    UPD_DTE         UPD_DTE,	            '
            + '  		    ISNULL(QTY,0)   QTY,	                '
            + '  		    ISNULL(PRICE,0) PRICE,	              '
            + '  		    ISNULL(AMT,0)   AMT,	                '
            + '  		    COMMEMT         COMMEMT,              '
            + '  		    SLP_ACT_CD      SLP_ACT_CD,           '
            + '  		    ''U''           FLAG	                '
            + '    from GCGOODES                              '
            + '   where FIS_DTE like rtrim(:iFIS_DTE) + ''%'' '
            + '     and	SLP_CD = :iSLP_CD                     '
            + '     and	SEQNO like rtrim(:iSEQNO) + ''%''     '
            + '     and	DEPT_CD = :iDEPT_CD                   '
            + '   order by FIS_DTE,SLP_CD,SEQNO,ROWNO	        ';

         // 신규등록일때 빈쿼리 열기 위함.
         if (Sender <> DS3) or (not (CDSet3.Active)) or (CDSet3.RecordCount = 0) then
         begin
            Parameters.ParamByName('iFIS_DTE').Value := '';
            Parameters.ParamByName('iSLP_CD').Value := '';
            Parameters.ParamByName('iSEQNO').Value := '';
            Parameters.ParamByName('iDEPT_CD').Value := '';
         end
         else
         begin
            Parameters.ParamByName('iFIS_DTE').Value := CDSet3.FieldByName('FIS_DTE').Value;
            Parameters.ParamByName('iSLP_CD').Value := fSLP_CD;
            Parameters.ParamByName('iSEQNO').Value := CDSet3.FieldByName('SEQNO').Value;
            Parameters.ParamByName('iDEPT_CD').Value := CDSet3.FieldByName('DEPT_CD').Value;
         end;

         Open;

         if RecordCount = 0 then
         begin
            EnableControls;
            Exit;
         end;
      end;

      // 전표번호,등록일자
      CDSet1.Last;

      iLastRowNo := CDSet1.FieldByName('ROWNO').AsInteger;
      sSEQNO := CDSet1.FieldByName('SEQNO').AsString;
      PnlSEQNO.Caption := sSEQNO;

      CDSet1.First;
      CDSet1.EnableControls;

      // 최근의 입력했던 값을 저장한다.
      sTITLE := CDSet1.FieldByName('TITLE').AsString;
      sCOMMENTS := CDSet1.FieldByName('COMMEMT').AsString;

      // 회계처리단계에 따른 처리
      CheckEnabled(CDSet3.FieldByName('SLP_ACT_CD').AsString);

      //회계일자
      if (CDSet3.FieldByName('FIS_DTE').AsString <> '') then
         Dtp_FisDte.Date := StrToDate2(CDSet3.FieldByName('FIS_DTE').AsString);

      //금액의 합계를 구하는 루틴.
      GetSlipSum(Sender);

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC8700S.CDSet3CalcFields(DataSet: TDataSet);
begin
   with CDSet3 do
   begin
      if FieldByName('SLP_ACT_CD').Value = '7' then
         FieldByName('CaSAC').Value := FieldByName('LuSLP_CD').Value + FieldByName('LuSAC').Value
      else
         FieldByName('CaSAC').Value := FieldByName('LuSAC').Value;
   end;
end;

procedure TGC8700S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if (CDSet1.Tag = 1) or (CDSet1.FieldByName('FLAG').AsString = 'D') then
      exit;

   //계정과목 입력여부 확인
   if CDSet1.FieldByName('ACCT_CD').AsString = '' then
   begin
      MessageDlgTimer('계정과목을 입력하십시요.');
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Abort;
   end;

   //품명 입력여부 확인
   if CDSet1.FieldByName('TITLE').AsString = '' then
   begin
      MessageDlgTimer('품명을 입력하십시요.');
      DBGrid1.SelectedIndex := 4;
      DBGrid1.SetFocus;
      Abort;
   end;

   // 신청부서와 그에 해당하는 사업장을 체크한다.
   if CDSet1.FieldByName('HOSPI').AsString <> CDSet1.FieldByName('LuHOSPI1').AsString then
   begin
      MessageDlg('신청부서에 해당하는 사업장이 아닙니다.', mtInformation, [mbOK], 0);
      Abort;
   end;

   // 금액이 모두 있을때
   if (CDSet1.FieldByName('AMT').AsFloat = 0) then
   begin
      MessageDlg('금액을 입력하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 9;
      DBGrid1.SetFocus;
      Abort;
   end;

   // 수량이 모두 있을때
 {  if (CDSet1.FieldByName('QTY').AsFloat = 0) then begin
     MessageDlg('수량을 입력하십시오.', mtInformation, [mbOK], 0);
     DBGrid1.SelectedIndex := 7;
     DBGrid1.SetFocus;
     Abort;
   end;}

   //행번호
   if CDSet1.FieldByName('ROWNO').AsString = '' then
   begin
      CDSet1.FieldByName('ROWNO').ReadOnly := False;
      iLastRowNo := iLastRowNo + 1;
      DataSet.FieldByName('ROWNO').Value := iLastRowNo;
      CDSet1.FieldByName('ROWNO').ReadOnly := False;
   end;

   CDSet1.FieldByName('FIS_DTE').Value := DateToStr2(Dtp_FisDte.Date);
   if CDSet1.FieldByName('FLAG').AsString = '' then
      CDSet1.FieldByName('FLAG').AsString := 'U';

   // 첫번째 행의 품명과 주석 단위,규격 를 저장한다.
   if (CDSet1.RecNo = 1) or (CDSet1.RecNo = -1) then
   begin
      sCOST_UNT := CDSet1.FieldByName('UNT').AsString;
      sSZ := CDSet1.FieldByName('SZ').AsString;
      sTITLE := CDSet1.FieldByName('TITLE').AsString;
      sCOMMENTS := CDSet1.FieldByName('COMMEMT').AsString;
   end
   else
   begin
      sCOST_UNT := CDSet1.FieldByName('UNT').AsString;
   end;
end;

procedure TGC8700S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount + 1
   else
   begin
      if CDSet1.RecNo > 0 then
         CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecNo
      else
         CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount;
   end;
   GetSlipSum(TObject(DataSet));
end;

procedure TGC8700S.CDSet1NewRecord(DataSet: TDataSet);
begin
   f_AMT := 0;
   f_QTY := 0;
   CDSet1.FieldByName('FLAG').AsString := 'I';
   CDSet1.FieldByName('HOSPI').Value := dblcombx_Hospi.Text; // 사업장구분
   CDSet1.FieldByName('DEPT_CD').Value := dblcombx_Dept.KeyValue; // 작성부서
   CDSet1.FieldByName('TITLE').Value := sTitle;
   CDSet1.FieldByName('COMMEMT').Value := sCOMMENTS;
   CDSet1.FieldByName('FIS_DTE').Value := DateToStr2(Dtp_FisDte.Date); //회계일자
   CDSet1.FieldByName('SEQNO').Value := PnlSEQNO.Caption;
   CDSet1.FieldByName('SLP_CD').Value := fSLP_CD;
   CDSet1.FieldByName('SLP_ACT_CD').Value := '1';
   DBGrid1.SelectedIndex := 2;
end;

procedure TGC8700S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if Field = nil then
      Exit;

   // 전표 처리 단계가
   if CDSet3.Active then
   begin
      if (CDSet3.FieldByName('SLP_ACT_CD').AsString < '7') and
         (CDSet3.FieldByName('SLP_ACT_CD').AsString <> '3') then
      begin
         DBGrid1.ReadOnly := False;
         Panel2.Enabled := True;
      end
      else
      begin
         DBGrid1.ReadOnly := True;
         Panel2.Enabled := False;
      end;
   end;

   // 계정체크
   if (CDSet1.State <> dsInsert) or (CDSet1.FieldByName('ACCT_CD').AsString <> '') then
   begin
      if CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD then
         exit;
      {
          if CDSet1.FieldByName('ACCT_CD').AsString = '11291' then Begin
             MessageDlgTimer('전도금 계정은 전도금 정산관리에서 등록 하십시요.');
             CDSet1.FieldByName('ACCT_CD').Value := Null;
             DBGrid1.SelectedIndex := 2;
             DBGrid1.SetFocus;
             Abort;
             Exit;
          end;
      }
      if (Field = CDSet1ACCT_CD) and
         (CDSet1.FieldByName('ACCT_CD').Value <> Null) and
         (CDSet1.FieldByName('LuACCT_CD').Value = Null) then
      begin
         MessageDlgTimer('입력계정이 아닙니다.');
         CDSet1.FieldByName('ACCT_CD').Value := Null;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
         Exit;
      end
      else
         CDSetAC.Locate('ACCT_CD', VarArrayOf([CDSet1.FieldByName('ACCT_CD').AsString])[0], []);
   end;

   // 금액 = 단가 * 수량 (04-11-08)
   if (Field = CDSet1PRICE) or (Field = CDset1QTY) then
   begin
      CDSet1.FieldByname('AMT').AsFloat := StrToFloatDef(CDSet1.FieldByname('QTY').AsString, 0) *
         StrToFloatDef(CDSet1.FieldByname('PRICE').AsString, 0);
   end;
end;

procedure TGC8700S.Timer1Timer(Sender: TObject);
begin
   HideWait;
   Timer1.Enabled := False;
end;

procedure TGC8700S.DBGrid1ColExit(Sender: TObject);
begin
   // 당좌예금계정체크
   if (DBGrid1.SelectedIndex = 2) or (DBGrid1.SelectedIndex = 3) then
   begin
      if (CDSet1.State in [dsEdit, dsInsert]) and ((CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD) or (CDSet1.FieldByName('ACCT_CD').AsString = '11291')) then
      begin
         MessageDlg('보통예금계정과 전도금 계정은 입력이 불가능합니다.', mtInformation, [mbOK], 0);
         CDSet1.FieldByName('ACCT_CD').AsString := '';
         DBGrid1.SelectedIndex := 3;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
      end
      else
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
   end;
end;

procedure TGC8700S.dblcombx_DeptClick(Sender: TObject);
begin
   Edt_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC8700S.Edt_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := Edt_Dept.Text;
   dblcombx_hospi.KeyValue := Edt_Dept.Text;
end;

procedure TGC8700S.Dtp_StartChange(Sender: TObject);
begin
   Dtp_End.Date := Dtp_Start.Date;
end;

procedure TGC8700S.CDSet1AfterClose(DataSet: TDataSet);
begin
   Pnl_QTY.Caption := '';
   Pnl_AMT.Caption := '';
end;

procedure TGC8700S.BitBtn1Click(Sender: TObject);
begin
   if (not CDSet1.Active) then
   begin
      MessageDlgTimer('먼저 신규등록 버튼을 누른후 계정을 선택하십시요?');
      Exit;
   end;

   try
      //계정과목 조회 화면을 띄운다
      GC9001S := TGC9001S.Create(Self);

      if GC9001S.ShowModal = mrOk then
      begin
         CDSet1.Edit;
         DBGrid1.OnColExit := nil;
         if GC9001S.CDSet_Acct.FieldByName('ACCT_CD').AsString = gsGIACCT_CD then
         begin
            MessageDlg('보통예금계정은 자동으로 입력이되므로' + Chr(13) +
               '입력하실 필요가 없습니다.', mtInformation, [mbOK], 0);
            CDSet1.FieldByName('ACCT_CD').AsString := '';
            DBGrid1.SelectedIndex := 3;
            DBGrid1.SelectedIndex := 2;
         end
         else
         begin
            CDSet1.FieldByName('ACCT_CD').AsString := GC9001S.CDSet_Acct.FieldByName('ACCT_CD').AsString;
            DBGrid1.SelectedIndex := 4;
         end;
      end;

   finally
      GC9001S := nil;
      GC9001S.Free;
      DBGrid1.SetFocus;
      DBGrid1.OnColExit := DBGrid1ColExit;
   end;
end;

// 회계처리단계에 따른 처리

procedure TGC8700S.CheckEnabled(wSlpActCd: string);
var
   Enabled: Boolean;
begin
   if (wSlpActCd < '7') and (wSlpActCd <> '3') then
      Enabled := True
   else
      Enabled := False;

   BitBtnAllDel.Enabled := Enabled;
   BitBtnPri.Enabled := Enabled;
   BitBtnNew.Enabled := Enabled;
   BitBtnDel.Enabled := Enabled;
   BitBtnSav.Enabled := Enabled;

   DBGrid1.ReadOnly := not (Enabled);
end;

procedure TGC8700S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   DBGrid1.ReadOnly := False;
end;

procedure TGC8700S.FormCreate(Sender: TObject);
begin
   // 공통코드오픈
   with GCCmnDMS do
   begin
      //부서코드
      CDSetCU.Close;
      CDSetCU.Open;
      //부서코드
      CDSetCU1.Close;
      CDSetCU1.Open;
      //예산배정방법코드
      CDSetVC.Close;
      CDSetVC.Open;
      // 자금종류코드
      CDSet01.Close;
      CDSet01.Open;
      // 전표처리단계코드
      CDSet04.Close;
      CDSet04.Open;
      // 전표구분코드
      CDSet06.Close;
      CDSet06.Open;
      // 사업장코드
      CDSet07.Close;
      CDSet07.Open;
      // 금융기관코드
      CDSet08.Close;
      CDSet08.Open;
   end;

   // 계정코드테이블 조회
   CDSetAC.Close;
   CDSetAC.Open;

   // 신청부서를 전체 책임회계단위로 선택할 수 있게 수정 (2005-01-04)
   CDSetCU.Clone(GCCmnDMS.CDSetCU1);
   //거래처
   CDSetVC.Clone(GCCmnDMS.CDSetVC);
end;

procedure TGC8700S.DBGrid1EditButtonClick(Sender: TObject);
begin
   BitBtn1Click(Sender);
end;

procedure TGC8700S.Edt_IDeptChange(Sender: TObject);
begin
   DBLCBoxCU0.KeyValue := Edt_IDept.Text;
end;

procedure TGC8700S.DBLCBoxCU0Click(Sender: TObject);
begin
   Edt_IDept.Text := DBLCBoxCU0.KeyValue;
end;

procedure TGC8700S.Button1Click(Sender: TObject);
begin
{
// 2020.04.28
// 디비그리드 해당 위치 정보 가져오기 테스트....(스트링그리드로 변환)

      Edit2.Text := Inttostr(dbgrid1.SelectedIndex ) + '-'
                  + Inttostr(TStringGrid(dbgrid1).RowCount) + '-'
                  + Inttostr(  TStringGrid( dbgrid1 ).Row );
}
end;

end.

