unit GC1210T;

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
   ExtCtrls,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ComCtrls,
   Db,
   DBClient,
   Mask,
   DBCtrls,
   ADODB;

type
   TGC1210S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      Label4: TLabel;
      Label5: TLabel;
      Label7: TLabel;
      StaticText1: TStaticText;
      StaticText2: TStaticText;
      StaticText3: TStaticText;
      Label8: TLabel;
      StaticText4: TStaticText;
      Label9: TLabel;
      StaticText5: TStaticText;
      BitBtnPri: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      Timer1: TTimer;
      BitBtnDel: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1CaCHK_YN: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuVENDOR_CD: TStringField;
      CDSetNo: TADOQuery;
      CDSet1PUTIN_NO: TStringField;
      CDSet1COMP_YN: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1ID: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1OG_SCHDTE: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1TEXT: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1ORDER_NO: TIntegerField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1FLAG: TStringField;
      Label3: TLabel;
      Label1: TLabel;
      Label6: TLabel;
      Label2: TLabel;
      bbt_Excel: TBitBtn;
      CDSet1SEIZURE: TStringField;
      CDSet1SEIZURE_SDTE: TStringField;
      CDSet1SEIZURE_EDTE: TStringField;
      lbl_Seizure: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      DTP3: TDateTimePicker;
      Med_Vendor: TMaskEdit;
      CheckBox2: TCheckBox;
      BitBtnSel: TBitBtn;
      GroupBox1: TGroupBox;
      Label10: TLabel;
      cbxBig: TComboBox;
      edtSmall: TEdit;
      Shape1: TShape;
      Label11: TLabel;
      StaticText6: TStaticText;
      CDSet1COMMISSION: TBCDField;
      bbtnDateSelector: TBitBtn;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure BitBtnPriClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormCreate(Sender: TObject);
      procedure Timer1Timer(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure BitBtnDelClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure Med_VendorExit(Sender: TObject);
      procedure FormDeactivate(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      procedure SumMONY;
      procedure SetPayMONY;
      procedure CalcDelayMony;
      procedure BizSNoProcess;
      procedure RefreshVendorInfo;
      procedure QryProduct(aQry: TADOQuery; stDate, EdDate: TDate;
                           VendorNo: String; IsChecked: Boolean); // 2007.05.09
   public
      { Public declarations }
   end;

const
   IDX_ROWNO_COLUMN = 2;

var
   GC1210S: TGC1210S;

implementation

uses GCCMNDMT,
   mUtils,
   GC1000T,
   GC1210T1,
   GCCommon,
   gca_p_30;

var
   fOrderNo: Integer;                             // 행번호
   fList: TStringList;                            // 행번호를 계산하기 위한 String List
   fDSum, fESum, fPAY, fMONY, fDELAY_MONY: Double; // 금액계산

   {$R *.DFM}

   // 종료

procedure TGC1210S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 조회

procedure TGC1210S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;
      // 2007.05.09 (-)
{
      with CDSet1 do
      begin
         Filtered := False;
         Filter := '';
         Filtered := True;

         DisableControls;
         Close;
         Sql.Clear;
         Sql.Text := '	 SELECT  A.PUTIN_NO         PUTIN_NO,' + #13
            + '          A.COMP_YN                  COMP_YN,' + #13
            + '          A.FIS_DTE                  FIS_DTE,' + #13
            + '          A.SLP_CD                   SLP_CD,' + #13
            + '          A.SEQNO                    SEQNO,' + #13
            + '          A.ROWNO                    ROWNO,' + #13
            + '          A.COST_UNT                 COST_UNT,' + #13
            + '          A.ACCT_CD                  ACCT_CD,' + #13
            + '          A.VENDOR_CD                VENDOR_CD,' + #13
            + '          A.ID                       ID,' + #13
            + '          A.MONY                     MONY,' + #13
            + '          A.COMMISSION               COMMISSION,' + #13
            + '          A.OG_SCHDTE                OG_SCHDTE,' + #13
            + '          A.OG_DTE                   OG_DTE,' + #13
            + '          A.CHECK_NO                 CHECK_NO,' + #13
            + '          ISNULL(A.DELAY_DAYS,0)     DELAY_DAYS,' + #13
            + '          ISNULL(A.DELAY_MONY,0)     DELAY_MONY ,' + #13
            + '          A.TEXT                     TEXT,' + #13
            + '          B.VENDOR_NM                VENDOR_NM,' + #13
            + '          ISNULL(A.ORDER_NO, 0)      ORDER_NO,' + #13
            + '          A.ORDER_DTE                ORDER_DTE,' + #13
            + '          A.HOSPI                    HOSPI,' + #13
            + '          B.SEIZURE                  SEIZURE,' + #13
            + '          B.SEIZURE_SDTE             SEIZURE_SDTE,' + #13
            + '          B.SEIZURE_EDTE             SEIZURE_EDTE,' + #13
            + '          '' ''                        FLAG' + #13
            + '     FROM GCSLNPYT A,' + #13
            + '             ( SELECT C.VENDOR_CD,' + #13
            + '                      C.VENDOR_NM,' + #13
            + '                      C.BIZSNO,' + #13
            + '                      STR_REPLACE(D.CODNAME,''은행'','' '') + '' '' + C.ACCNO ACCNO,' + #13
            + '                      C.PRESI,' + #13
            + '                      C.PHONE1,' + #13
            + '                      C.SEIZURE,' + #13
            + '                      C.SEIZURE_SDTE,' + #13
            + '                      C.SEIZURE_EDTE' + #13
            + '                 FROM GEVNDIFT C, ( SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') D' + #13
            + '                WHERE ISNULL(C.VALID, ''Y'') <> ''N''' + #13
            + '                  AND C.BNK_CD *= D.CCD' + #13
            + '          ) B' + #13
            + '    WHERE A.FIS_DTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + '''' + #13
            + '      AND A.RPLC_YN = ''Y''' + #13
            + '      AND A.COMP_YN = ''M''' + #13
            + '      AND A.VENDOR_CD LIKE ''' + Trim(Med_Vendor.Text) + '%''' + #13
            + '      AND A.VENDOR_CD *= B.BIZSNO' + #13;

         // 예정미등록분체크시 예정일자가 없는것을, 체크가 안되어있으면 지출예정일자가 있는것을 조회한다. (04-11-22)
         if CheckBox2.Checked then
            SQL.Text := SQL.Text
               + '   AND ISNULL(A.OG_SCHDTE, ''*'') = ''*'' ' + #13
         else
            SQL.Text := SQL.Text
               + '   AND ISNULL(A.OG_SCHDTE, ''*'') <> ''*'' ' + #13;

         SQL.Text := SQL.Text
            + '   ORDER BY B.VENDOR_NM, A.ACCT_CD, A.FIS_DTE, A.ORDER_NO ' + #13;

         SQLWriter(CDSet1);

         Open;
         EnableControls;
         First;
      end;
}
////////////////////
      // 2007.05.09 (+)
      QryProduct(CDSet1, DTP1.Date, DTP2.Date, Med_Vendor.Text, CheckBox2.Checked);

      // 사업자번호가 있는 경우 행번호를 보여준다...JJY
      if Med_Vendor.Text <> '' then
      begin
         DBGrid1.Columns[IDX_ROWNO_COLUMN].Visible := True;
         DBGrid1.Columns[IDX_ROWNO_COLUMN].Width := 47;
      end
      else
         DBGrid1.Columns[IDX_ROWNO_COLUMN].Visible := False;

      //입고금액,지체상금합계를 구하는 루틴.
      SumMONY;
      SetPayMony;

   finally
      if not SameText(self.Med_Vendor.Text, EmptyStr) then
         BizSNoProcess;
      DBGrid1.SetFocus;
      HideWait;
   end;
end;

// 저장

procedure TGC1210S.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc, wCnt: Integer;
begin
   if fList.Count = 0 then
   begin
      MessageDlg('먼저 사업자등록번호로 조회하신후 저장을 하십시오.', mtInformation, [mbOk], 0);
      if CDSet1.State = dsEdit then
         CDSet1.CancelUpdates;
      exit;
   end;

   if (CDSet1.State = dsEdit) then
      CDSet1.Post;

   try
      with CDSet1 do
      begin
         DisableControls;
         First;

         if CDSet1.FieldByName('SEIZURE').AsString = 'Y' then
         begin
            MessageDlg('가압류건은 저장할 수 없습니다.', mtInformation, [mbOk], 0);
            EnableControls;
            exit;
         end;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);
         wCnt := 0;

         while not Eof do
         begin
            wQuery.SQL.Clear;

            // 가압류 상태가 Y로 되어있으면 저장하지 않는다.
            if FieldByName('SEIZURE').AsString <> 'Y' then
            begin

               if FieldByName('FLAG').AsString = 'U' then
               begin
                  wQuery.Sql.Text := ' update GCSLNPYT	                                '
                     + '    set FIS_DTE	   = rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                     + '       ,SLP_CD		   = rtrim(''' + FieldByName('SLP_CD').AsString + ''') '
                     + '       ,SEQNO		   = rtrim(''' + FieldByName('SEQNO').AsString + ''') '
                     + '       ,COST_UNT	   = rtrim(''' + FieldByName('COST_UNT').AsString + ''') '
                     + '       ,ACCT_CD	   = rtrim(''' + FieldByName('ACCT_CD').AsString + ''') '
                     + '       ,HOSPI        = rtrim(''' + FieldByName('HOSPI').AsString + ''') '
                     + '       ,MONY		   = ' + FieldByName('MONY').AsString
                     + '       ,COMMISSION   = ' + FieldByName('COMMISSION').AsString
                     + '       ,OG_SCHDTE    = rtrim(''' + FieldByName('OG_SCHDTE').AsString + ''') '
                     + '       ,DELAY_DAYS   = ' + FieldByName('DELAY_DAYS').AsString
                     + '       ,DELAY_MONY   = ' + FieldByName('DELAY_MONY').AsString
                     + '       ,ORDER_NO	   = ' + FieldByName('ORDER_NO').AsString
                     + '       ,ORDER_DTE    = rtrim(''' + FieldByName('ORDER_DTE').AsString + ''') '
                     + ' where PUTIN_NO      = rtrim(''' + FieldByName('PUTIN_NO').AsString + ''') '
                     + '   and ROWNO	       = ' + FieldByName('ROWNO').AsString
                     + '   and COMP_YN	     = rtrim(''' + FieldByName('COMP_YN').AsString + ''') ';
                  wQuery.ExecSql;
                  inc(wCnt);
               end;
            end;

            Next;
         end;
      end;

   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   // 조회를 다시 한다.

   MessageDlg('총 ' + intTostr(CDSet1.RecordCount) + '건중 ' + intTostr(wCnt) + '건을 저장하였습니다.', mtInformation, [mbOK], 0);

   CDSet1.Close;
   CDSet1.Open;
   CDSet1.EnableControls;


//// 2006.05.09 (+)
   if Med_Vendor.CanFocus then begin
      Med_Vendor.SetFocus;
      Med_Vendor.SelectAll;
   end;
////////////////
end;

// 화면뜰때

procedure TGC1210S.FormShow(Sender: TObject);
begin
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);
   DTP3.Date := StrToDate(gSysDate_1) + 40;
end;

// 확인필드값

procedure TGC1210S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1OG_SCHDTE.Text = '' then
      CDSet1.FieldByName('CaCHK_YN').Value := 'N'
   else
      CDSet1.FieldByName('CaCHK_YN').Value := 'Y';
   SetPayMony;
end;

// 지출예정일 세팅.

procedure TGC1210S.DBGrid1DblClick(Sender: TObject);
begin
   // 지출일자가 존재하는 경우에는 수정이 불가능하다. 2000.01.20
   if CDSet1.FieldByName('OG_DTE').AsString <> '' then
   begin
      MessageDlg('지출처리된 내역은 수정할 수 없습니다.', mtInformation, [mbOK], 0);
      Exit;
   end;

   // 행번호가 있어야만 지출예정일자를 세팅할 수 있다.
   if not DBGrid1.Columns[IDX_ROWNO_COLUMN].Visible then
   begin
      MessageDlg('사업자등록번호로 조회한 후 예정일자를 세팅하십시오.', mtInformation, [mbOK], 0);
      Med_Vendor.SetFocus;
      Exit;
   end;

   // 지출예정일을 확인했을 때
   if DBGrid1.SelectedIndex = 0 then
   begin
      CDSet1.Edit;
      if CDSet1.FieldByName('FLAG').AsString = ' ' then
         CDSet1.FieldByName('FLAG').AsString := 'U';

      // 지출예정일자가 세팅되어있지 않을 경우.
      if CDSet1.FieldByName('OG_SCHDTE').AsString = '' then
      begin
         // List에 있는 제일 마지막 번호 + 1을 한다 (Sort)
         if fList.Count > 0 then
            fOrderNo := StrToInt(fList.Strings[fList.Count - 1]) + 1
         else
            fOrderNo := 1;
         fList.Add(IntToStr(fOrderNo));

         // 행번호,지출예정일을 세팅한다..
         CDSet1.FieldByName('ORDER_NO').Value := fOrderNo;
         CDSet1.FieldByName('OG_SCHDTE').Value := DateToStr2(DTP3.Date);
         CDSet1.Post;

         // 지출예정금액에 추가
         fPAY := fPAY + CDSet1.FieldByName('MONY').AsFloat
            - CDSet1.FieldByName('DELAY_MONY').AsFloat;

         SetPayMONY;
      end
      else
      begin
         // 선택된 행번호를 List에서 삭제한다.
         try
            fList.Delete(fList.IndexOf(IntToStr(CDSet1.FieldByName('ORDER_NO').Value)));
         except
         end;

         CDSet1.FieldByName('ORDER_NO').Value := 0;

         // 지출예정일자가 세팅되어있을 경우.
         // 지출일자가 세팅되어 있을 경우.
         if CDSet1.FieldByName('OG_DTE').AsString = '' then
         begin
            CDSet1.FieldByName('OG_SCHDTE').Value := '';
            CDSet1.Post;
            // 지출예정금액에서 삭감
            fPAY := fPAY - CDSet1.FieldByName('MONY').AsFloat
               + CDSet1.FieldByName('DELAY_MONY').AsFloat;
            SetPayMONY;
         end
         else
            MessageDlgTimer('지출처리된 내역을 수정하실 수 없습니다.');
      end;
   end;
end;

// 출력

procedure TGC1210S.BitBtnPriClick(Sender: TObject);
begin
   // 작업중입니다.
   Application.CreateForm(TGC1210S1, GC1210S1);
   GC1210S1.CDSet1.Clone(CDSet1);
   GC1210S1.QuickRep1.Preview;
end;

// 화면닫기

procedure TGC1210S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1210S := nil;
   fList.Clear;
   fList.Free;
end;

procedure TGC1210S.BizSNoProcess;
begin

   if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
   begin
      CDSet1.Filtered := False;
      CDSet1.Filter := '';

      if Med_Vendor.Text <> '' then
      begin
         fList.Clear;

         // 사업자번호로 조회하면 행번호를 보여준다.
         DBGrid1.Columns[IDX_ROWNO_COLUMN].Visible := True;
         DBGrid1.Columns[IDX_ROWNO_COLUMN].Width := 47;

         CDSet1.Filter := 'VENDOR_CD = ' + Med_Vendor.Text;
         CDSet1.Filtered := True;

         SumMONY;
         SetPayMony;

         // 해당거래처의 자료가 없는 경우에는 조건을 푼다.
         if CDSet1.RecordCount = 0 then
         begin
            CDSet1.Filter := '';
            MessageDlg('[' + Med_Vendor.Text + '] 거래처의 자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
         end
            // 거래처의 자료가 있는 경우
         else
         begin
            // 행번호가 이미 있는 경우 리스트에 추가해준다. JJY
            CDSet1.DisableControls;
            CDSet1.First;
            while not CDSet1.eof do
            begin
               if CDSet1.FieldByName('ORDER_NO').AsInteger > 0 then
                  fList.Add(IntToStr(CDSet1.FieldByName('ORDER_NO').AsInteger));
               CDSet1.Next;
            end;
            CDSet1.First;
            CDSet1.EnableControls;

            // 거래처별, 지출예정일자별 행번호의 Max Value 를 구한다.
            with CDSetNo do
            begin
               Close;
               Sql.Clear;
               SQL.Text := 'select MAX(ISNULL(ORDER_NO, 0)) ORDER_NO   '
                  + '  from GCSLNPYT                            '
                  + ' where OG_SCHDTE = :iOG_SCHDTE             '
                  + '   and VENDOR_CD = :iVENDOR_CD             ';
               Parameters.ParamByName('iOG_SCHDTE').Value := DateToStr2(DTP3.Date);
               Parameters.ParamByName('iVENDOR_CD').Value := Med_Vendor.Text;
               Active := True;
               fOrderNo := CDSetNo.FieldByName('ORDER_NO').AsInteger;
               Active := False;
            end;
         end;
      end
      else
         CDSet1.Filtered := True;
   end;

end;

procedure TGC1210S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin

      if sender = Med_Vendor then
      begin

         QryProduct(CDSet1, DTP1.Date, DTP2.Date, Med_Vendor.Text, CheckBox2.Checked); // 2007.05.09 (+)
         BizSNoProcess;

         RefreshVendorInfo;

         // 사업자등록번호로 계속 조회가능케 한다.
         Med_Vendor.SetFocus;
         Med_Vendor.SelectAll;

         exit;

      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

// 합계금액 조회

procedure TGC1210S.SumMONY;
begin
   // 금액 초기화
   fDSum := 0;
   fESum := 0;
   fPAY := 0;
   fMONY := 0;

   CDSet1.DisableControls;
   CDSet1.First;
   while not CDSet1.EOF do
   begin
      //입고금액
      fMONY := fMONY + CDSet1.FieldByName('MONY').AsFloat;
      //지체상금
      fDSum := fDSum + CDSet1.FieldByName('DELAY_MONY').AsFloat;
      fESum := fESum + CDSet1.FieldByName('COMMISSION').AsFloat;
      if CDSet1.FieldByName('OG_SCHDTE').AsString <> '' then
      begin
         fPAY := fPAY + CDSet1.FieldByName('MONY').AsFloat
            - CDSet1.FieldByName('DELAY_MONY').AsFloat;
      end;
      CDSet1.Next;
   end;
   CDSet1.EnableControls;
end;

procedure TGC1210S.SetPayMONY;
begin
   // 지체상금이 변경할 경우
   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      fDSum := fDSum + CDSet1.FieldByName('DELAY_MONY').AsFloat - fDELAY_MONY;
      if CDSet1.FieldByName('OG_SCHDTE').AsString <> '' then
         fPay := fPay - (CDSet1.FieldByName('DELAY_MONY').AsFloat - fDELAY_MONY);
   end;

   fDELAY_MONY := CDSet1.FieldByName('DELAY_MONY').AsFloat;

   //입고금액
   StaticText1.Caption := FloatToStrF(fMONY, ffCurrency, 15, 0);
   //지체상금
   StaticText2.Caption := FloatToStrF(fDSum, ffCurrency, 15, 0);
   //EZ수수료
   StaticText6.Caption := FloatToStrF(fESum, ffCurrency, 15, 0);

   //지불해야할 금액
   StaticText3.Caption := FloatToStrF(fMONY - fDSum, ffCurrency, 15, 0);
   //지출예정금액
   StaticText4.Caption := FloatToStrF(fPAY, ffCurrency, 15, 0);

   //미불금액
   StaticText5.Caption := FloatToStrF(fMONY - fDSum - fPAY, ffCurrency, 15, 0);
end;

// 회면생성시

procedure TGC1210S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      // 사업장
      CDSet18.Close;
      CDSet18.Open;
      // 계정코드조회
      CDSetAC.Close;
      CDSetAC.Open;
   end;

   fList := TStringList.Create;
   cbxBig.ItemIndex := 1;
end;

// 시간체크

procedure TGC1210S.Timer1Timer(Sender: TObject);
begin
   HideWait;
   Timer1.Enabled := False;
end;

// 화면닫기시 쿼리저장

procedure TGC1210S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes:
            begin
               BitBtnSavClick(Sender);
               Timer1Timer(Sender);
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

// 지체상금변경시

procedure TGC1210S.DS1DataChange(Sender: TObject; Field: TField);
begin
   // 납품일자가 변경될때
   if (Field = CDSet1ORDER_DTE) and (CDSet1.State in [dsEdit, dsInsert]) then
   begin
      CalcDelayMony;
   end;

   // 지체상금 변경시
   if Field = CDSet1DELAY_MONY then
      fDELAY_MONY := CDSet1.FieldByName('DELAY_MONY').AsFloat;
end;

// 지체상금계산

procedure TGC1210S.CalcDelayMony;
var
   wBig: Integer;
   wDiff, wSmall: Double;
begin
   // 검수일이 없거나 검수일자가 납품일자보다 먼저인 경우에는 지체상금이 없다.
   if CDSet1.FieldByName('ORDER_DTE').AsString = '' then
      Exit;
   if (CDSet1.FieldByName('FIS_DTE').AsString <= CDSet1.FieldByName('ORDER_DTE').AsString) then
      Exit;

   wDiff := 0;
   wBig := StrToInt(cbxBig.Text);
   wSmall := StrToFloat(EdtSmall.Text);

   // 일수
   wDiff := StrToFloat(Format('%f', [StrToDate2(CDSet1.FieldByName('FIS_DTE').AsString) -
      StrToDate2(CDSet1.FieldByName('ORDER_DTE').AsString)]));
   CDSet1.Edit;
   // 지체상금금액 = 입고금액 * (1.5 / 1000) * 일수
   //2018.12.26 14:16 김혜지 쌤 0.8로 변경
   CDSet1.FieldByName('DELAY_MONY').AsFloat :=
      TRUNC(((CDSet1.FieldByName('MONY').AsFloat * wSmall) / wBig) * wDiff);
   //지체일수
   CDSet1.FieldByName('DELAY_DAYS').AsInteger := StrToInt(FloatToStr(wDiff));

end;

// 입력방지

procedure TGC1210S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   // 추가방지..
   Abort;
end;

procedure TGC1210S.BitBtnDelClick(Sender: TObject);
var
   rc: Integer;
begin
   // 선택된 자료가 없으면 처리하지 않는다.
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      Exit;

   if CDSet1.FieldByName('OG_SCHDTE').AsString <> '' then
   begin
      MessageDlgTimer('이미 지출처리가 완료된 자료 입니다. 삭제가 불가능합니다');
      Abort;
      exit;
   end;

   // gca_p_30.pas
   rc := gca_del_GCSLNPYT1(CDSet1.FieldByName('PUTIN_NO').AsString);
   if rc > 0 then
   begin
      MessageDlg('대체처리된 미불자료가 삭제되었습니다.', mtInformation, [mbOK], 0);
      CDSet1.Delete;
   end;
end;

procedure TGC1210S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC1210S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1210S.Med_VendorExit(Sender: TObject);
begin
   RefreshVendorInfo;
end;

procedure TGC1210S.RefreshVendorInfo;
var
   wQuery: TADOQuery;
begin
   try

      wQuery := TADOQuery.Create(Application);
      with wQuery do
      begin

         Connection := GCCmnDMS.ADOConnection1;

         SQL.Clear;

         SQL.Text := ' SELECT SEIZURE, VENDOR_NM + '
            + ' (CASE WHEN SEIZURE = ''Y'' THEN '' (가압류)'' ELSE '''' END) AS VENDOR_NM '
            + ' FROM GEVNDIFT '
            + ' WHERE BIZSNO = ' + QuotedStr(self.Med_Vendor.Text);

         Open;

         lbl_Seizure.Font.Color := clBlack;
         if isEmpty then
         begin
            lbl_Seizure.Caption := '미등록';
         end
         else
         begin
            lbl_Seizure.Caption := FieldByName('VENDOR_NM').AsString;
            if SameText(FieldByName('SEIZURE').AsString, 'Y') then
               lbl_Seizure.Font.Color := clRed;
         end;
      end;

      wQuery.Destroy;
   except
      on E: Exception do
      begin
         wQuery.Destroy;
      end;
   end;

   BizSNoProcess;

end;

// 2007.05.09
procedure TGC1210S.QryProduct(aQry: TADOQuery; stDate, EdDate: TDate;
                              VendorNo: String; IsChecked: Boolean);
begin
      with aQry do
      begin
         Filtered := False;
         Filter := '';
         Filtered := True;

         DisableControls;
         Close;
         Sql.Clear;
         Sql.Text := '	 SELECT  A.PUTIN_NO         PUTIN_NO,' + #13
            + '          A.COMP_YN                  COMP_YN,' + #13
            + '          A.FIS_DTE                  FIS_DTE,' + #13
            + '          A.SLP_CD                   SLP_CD,' + #13
            + '          A.SEQNO                    SEQNO,' + #13
            + '          A.ROWNO                    ROWNO,' + #13
            + '          A.COST_UNT                 COST_UNT,' + #13
            + '          A.ACCT_CD                  ACCT_CD,' + #13
            + '          A.VENDOR_CD                VENDOR_CD,' + #13
            + '          A.ID                       ID,' + #13
            + '          A.MONY                     MONY,' + #13
            + '          A.COMMISSION               COMMISSION,' + #13
            + '          A.OG_SCHDTE                OG_SCHDTE,' + #13
            + '          A.OG_DTE                   OG_DTE,' + #13
            + '          A.CHECK_NO                 CHECK_NO,' + #13
            + '          ISNULL(A.DELAY_DAYS,0)     DELAY_DAYS,' + #13
            + '          ISNULL(A.DELAY_MONY,0)     DELAY_MONY ,' + #13
            + '          A.TEXT                     TEXT,' + #13
            + '          B.VENDOR_NM                VENDOR_NM,' + #13
            + '          ISNULL(A.ORDER_NO, 0)      ORDER_NO,' + #13
            + '          A.ORDER_DTE                ORDER_DTE,' + #13
            + '          A.HOSPI                    HOSPI,' + #13
            + '          B.SEIZURE                  SEIZURE,' + #13
            + '          B.SEIZURE_SDTE             SEIZURE_SDTE,' + #13
            + '          B.SEIZURE_EDTE             SEIZURE_EDTE,' + #13
            + '          '' ''                        FLAG' + #13
            + '     FROM GCSLNPYT A,' + #13
            + '             ( SELECT C.VENDOR_CD,' + #13
            + '                      C.VENDOR_NM,' + #13
            + '                      C.BIZSNO,' + #13
            + '                      STR_REPLACE(D.CODNAME,''은행'','' '') + '' '' + C.ACCNO ACCNO,' + #13
            + '                      C.PRESI,' + #13
            + '                      C.PHONE1,' + #13
            + '                      C.SEIZURE,' + #13
            + '                      C.SEIZURE_SDTE,' + #13
            + '                      C.SEIZURE_EDTE' + #13
            + '                 FROM GEVNDIFT C, ( SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') D' + #13
            + '                WHERE ISNULL(C.VALID, ''Y'') <> ''N''' + #13
            + '                  AND C.BNK_CD *= D.CCD' + #13
            + '          ) B' + #13
            + '    WHERE A.FIS_DTE BETWEEN ''' + DateToStr2(stDate) + ''' AND ''' + DateToStr2(EdDate) + '''' + #13
            + '      AND A.RPLC_YN = ''Y''' + #13
            + '      AND A.COMP_YN = ''M''' + #13
            + '      AND A.VENDOR_CD LIKE ''' + Trim(VendorNo) + '%''' + #13
            + '      AND A.VENDOR_CD *= B.BIZSNO' + #13;

         // 예정미등록분체크시 예정일자가 없는것을, 체크가 안되어있으면 지출예정일자가 있는것을 조회한다. (04-11-22)
         if IsChecked then
            SQL.Text := SQL.Text
               + '   AND ISNULL(A.OG_SCHDTE, ''*'') = ''*'' ' + #13
         else
            SQL.Text := SQL.Text
               + '   AND ISNULL(A.OG_SCHDTE, ''*'') <> ''*'' ' + #13;

         SQL.Text := SQL.Text
            + '   ORDER BY B.VENDOR_NM, A.ACCT_CD, A.FIS_DTE, A.ORDER_NO ' + #13;

         SQLWriter(aQry);

         Open;
         EnableControls;
         First;
      end;

end;
//////////

procedure TGC1210S.FormDeactivate(Sender: TObject);
begin
   // 엑셀 저장시 메시지 박스 띄우면서
   // 데이터셋이 닫혀서 오류 발생함.
   // self.CDSet1.Close;
end;

procedure TGC1210S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

end.
