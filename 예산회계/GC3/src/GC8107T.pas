unit GC8107T;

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
   ExtCtrls,
   StdCtrls,
   Db,
   DBCtrls,
   Buttons,
   Mask,
   ComCtrls,
   ADODB;

type
   TGC8107S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      bbtClose: TBitBtn;
      DS_Member: TDataSource;
      bbtSave: TBitBtn;
      Panel3: TPanel;
      rg_gbn: TRadioGroup;
      BitBtnSel: TBitBtn;
      CDSet1: TADOQuery;
      CDS_V: TADOQuery;
      CDSetVendor: TADOQuery;
      CDSet1BIZSNO: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1PRESI: TStringField;
      CDSet1STRDTE: TStringField;
      CDSet1MBRNO: TStringField;
      CDSet1ENDDTE: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1FSTDTE: TStringField;
      CDSet1FLAG: TStringField;
      CDSet1ID: TStringField;
      CDSet1USER_DTE: TStringField;
      edt_Key: TMaskEdit;
      Panel4: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label7: TLabel;
      Label1: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      DTP_Start: TDateTimePicker;
      bbt_Mbr: TBitBtn;
      PageControl1: TPageControl;
      Panel5: TPanel;
      DBG_Member: TDBGrid;
      TabControl1: TTabControl;
      DateTimePicker1: TDateTimePicker;
      DateTimePicker2: TDateTimePicker;
      DateTimePicker3: TDateTimePicker;
      CDSet1SMALLYN: TStringField;
      Label6: TLabel;
      cb_SMALLYN: TComboBox;
      Med_VendorNo: TDBEdit;
      MED_STRDTE: TDBEdit;
      edt_MbrNo: TDBEdit;
      MED_FDte: TDBEdit;
      Med_RegDTe: TDBEdit;
      Med_EDte: TDBEdit;
      DBE_SMALLYN: TDBEdit;
      CDSet1oldSTRDTE: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure edt_KeyKeyPress(Sender: TObject; var Key: Char);
      procedure bbtCloseClick(Sender: TObject);
      procedure DateValidCheck(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure med_VendorNoExit(Sender: TObject);
      procedure bbtSaveClick(Sender: TObject);
      procedure bbt_MbrClick(Sender: TObject);
      procedure edt_MbrNoKeyPress(Sender: TObject; var Key: Char);
      procedure edt_MbrNoChange(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DateTimeChange(Sender: TObject);
      procedure rg_gbnClick(Sender: TObject);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure TabControl1Change(Sender: TObject);
      procedure DBG_MemberTitleClick(Column: TColumn);
      procedure cb_SMALLYNChange(Sender: TObject);
   private
      function IsBizNoValid: Boolean;             //사업자등록번호 생성 체크
      function ExistNo(gbn: Integer): Boolean;    // 사업자,가맹점번호 존재여부체크
      function ExistVendorNo(sVendor: string): Boolean; // 거래처정보에 사업자등록번호 존재여부체크
   public
      { Public declarations }
   end;

var
   GC8107S: TGC8107S;

   fFlag: Boolean;                                // 입력,수정여부

implementation

uses GCCommon,
   GCCMNDMT,
   mUtils;

{$R *.DFM}

// 날짜 체크

function IsDate(sDate: string): Boolean;
const
   Num = ['0'..'9'];
var
   i: Integer;
   sDateTmp: string;
begin
   Result := True;
   sDate := Trim(sDate);
   if sDate = '' then
      Exit;

   sDateTmp := '';
   for i := 0 to Length(sDate) do
   begin
      if (sDate[i] in Num) then
         sDateTmp := sDateTmp + sDate[i];
   end;

   if Length(sDateTmp) <> 8 then
   begin
      Result := False;
      Exit;
   end;

   sDateTmp := Copy(sDateTmp, 1, 4) + DateSeparator + Copy(sDateTmp, 5, 2) + DateSeparator + Copy(sDateTmp, 7, 2);

   try
      StrToDate(sDateTmp);
   except
      Result := False;
   end;
end;

procedure TGC8107S.bbtSaveClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   // 중복체크
   if not ExistNo(9) then
      Exit;

   if (fFlag) or (CDSet1.State in [dsEdit, dsInsert]) then
      CDSet1.Post;

   // 사업자등록번호체크
   if not (IsBizNoValid) or not (ExistVendorNo(Med_VendorNo.Text)) then
   begin
      Med_VendorNo.SelectAll;
      Med_VendorNo.SetFocus;
      Exit;
   end;

   try
      with CDSet1 do
      begin
         DisableControls;
         First;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         while not EOF do
         begin
            wQuery.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into GEMEMBRT  	'
                  + ' (    BIZSNO            '
                  + '    , STRDTE            '
                  + '    , MBRNO             '
                  + '    , ENDDTE            '
                  + '    , REGDTE            '
                  + '    , FSTDTE            '
                  + '    , ID                '
                  + '    , SMALLYN           '
                  + '    , USER_DTE  )       '
                  + ' Values                 '
                  + '  (   rtrim(''' + FieldByName('BIZSNO').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('STRDTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('MBRNO').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('ENDDTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('REGDTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('FSTDTE').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('ID').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('SMALLYN').AsString + ''') '
                  + '    , rtrim(''' + gSysDate + '''))';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GEMEMBRT  '
                  + '    set STRDTE	  = rtrim(''' + FieldByName('STRDTE').AsString + ''') '
                  + '      , MBRNO	    = rtrim(''' + FieldByName('MBRNO').AsString + ''') '
                  + '      , ENDDTE	  = rtrim(''' + FieldByName('ENDDTE').AsString + ''') '
                  + '      , REGDTE	  = rtrim(''' + FieldByName('REGDTE').AsString + ''') '
                  + '      , FSTDTE	  = rtrim(''' + FieldByName('FSTDTE').AsString + ''') '
                  + '      , ID	      = rtrim(''' + FieldByName('ID').AsString + ''') '
                  + '      , SMALLYN   = rtrim(''' + FieldByName('SMALLYN').AsString + ''') '
                  + '      , USER_DTE  = rtrim(''' + gSysDate + ''') '
                  + '  where BIZSNO	  = rtrim(''' + FieldByName('BIZSNO').AsString + ''') '
                  + '    and STRDTE	  = rtrim(''' + FieldByName('oldSTRDTE').AsString + ''') ';
               wQuery.ExecSQL;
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
   CDSet1.Close;
   CDSet1.Open;
   CDSet1.EnableControls;

   fFlag := False;
   wRc := commit_work(wQuery);
   wQuery.Destroy;
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC8107S.bbt_MbrClick(Sender: TObject);
begin
   if edt_MbrNo.Text = '' then
   begin
      MessageDlg('가맹점 번호를 입력하세요!!', mtWarning, [mbOK], 0);
      exit;
   end;

   if not ExistNo(0) then
      MessageDlg('입력가능한 가맹점번호입니다.', mtInformation, [mbOK], 0);
end;

// 사업자등록번호 체크

function TGC8107S.IsBizNoValid: Boolean;
var
   i_Bizs_No: array[1..10] of Byte;
   r_Bizs_No: array[1..9] of Byte;
   i, aSum, cSum, ccSum, dSum, aMok: Integer;
   bSum: Real;
begin
   if med_VendorNo.Text = '' then
   begin
      MessageDlgTimer('사업자 등록번호를 입력해주세요!!');
      result := False;
      exit;
   end;

   for i := 1 to 10 do
      i_Bizs_No[i] := StrToInt(med_VendorNo.Text[i]);

   r_Bizs_No[1] := i_Bizs_No[1] * 1;
   r_Bizs_No[2] := i_Bizs_No[2] * 3;
   r_Bizs_No[3] := i_Bizs_No[3] * 7;
   r_Bizs_No[4] := i_Bizs_No[4] * 1;
   r_Bizs_No[5] := i_Bizs_No[5] * 3;
   r_Bizs_No[6] := i_Bizs_No[6] * 7;
   r_Bizs_No[7] := i_Bizs_No[7] * 1;
   r_Bizs_No[8] := i_Bizs_No[8] * 3;
   r_Bizs_No[9] := i_Bizs_No[9] * 5;

   aSum := 0;
   for i := 1 to 9 do
      aSum := aSum + r_Bizs_No[i];

   aMok := aSum mod 10;
   bSum := (i_Bizs_No[9] * 5) / 10;

   cSum := aMok + trunc(bSum);
   if cSum >= 10 then
      ccSum := cSum - 10
   else
      ccSum := cSum;

   if ccSum = 0 then
      dSum := 0
   else
      dSum := 10 - ccSum;

   if dSum <> i_Bizs_No[10] then
   begin
      MessageDlgTimer('사업자 등록번호가 틀립니다!!');
      Result := False;
   end
   else
      Result := True;
end;

procedure TGC8107S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet1.Close;
   Action := cafree;
   GC8107S := nil;
end;

procedure TGC8107S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_RETURN) and not (ActiveControl is TDBGrid) then
      SelectNext(ActiveControl as TWinControl, True, True);
end;

procedure TGC8107S.edt_KeyKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      BitBtnSelClick(Sender);
end;

procedure TGC8107S.bbtCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGC8107S.DateValidCheck(Sender: TObject);
var
   iCheck: boolean;
begin
   iCheck := isDate(TDBEdit(Sender).Text);

   if not (iCheck) then
   begin
      MessageDlgTimer('날짜형식을 확인하십시오.');
      TDBEdit(Sender).SetFocus;
      exit;
   end;

   //시작일자와 종료일자 비교
   if (TDBEdit(Sender).Name = 'med_Edte') then
      if (med_EDte.Text < FormatDateTime('YYYYMMDD', DTP_Start.Date)) then
      begin
         MessageDlgTimer('종료일자가 시작일자보다 클 수 없습니다. 종료일자를 확인하십시오.');
         TMaskEdit(Sender).SetFocus;
         exit;
      end;
end;

procedure TGC8107S.CDSet1AfterOpen(DataSet: TDataSet);
begin
   DBG_Member.Enabled := True;
   edt_Key.Enabled := True;
   BitBtnSel.Enabled := True;
   edt_Key.SetFocus;
end;

procedure TGC8107S.FormShow(Sender: TObject);
begin
   fFlag := False;
   DTP_Start.Date := StrToDate(gSysDate_1);

   DateTimePicker1.Date := StrToDate(gSysDate_1);
   DateTimePicker2.Date := StrToDate(gSysDate_1);
   DateTimePicker3.Date := StrToDate(gSysDate_1);

   rg_gbn.ItemIndex := 0;
   rg_gbnClick(Sender);

   try
      //    ShowWait(902);
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      // 거래처정보조회 및 예금주의 (거래처명,대표자명)을 콤보박스에 추가.
      with CDSet1 do
      begin
         DisableControls;
         Close;
         Open;
         Filter := ' MBRNO > '''' ';
         Filtered := True;
         First;
      end;

   finally
      //    HideWait;
      Screen.Cursor := crDefault;
      CDSet1.EnableControls;
      CDSet1.First;
   end;
end;

procedure TGC8107S.med_VendorNoExit(Sender: TObject);
begin
   if TMaskEdit(Sender).text = '' then
      Exit;

   if not (IsBizNoValid) then
   begin
      med_VendorNo.SelectAll;
      med_VendorNo.SetFocus;
      exit;
   end;
end;

procedure TGC8107S.edt_MbrNoKeyPress(Sender: TObject; var Key: Char);
begin
   if not (Key in ['0'..'9', #08]) then
   begin
      key := #0;
      SelectNext(TWinControl(Sender), True, True);
   end;
end;

procedure TGC8107S.edt_MbrNoChange(Sender: TObject);
begin
   if Length(TEdit(Sender).Text) = 12 then
      bbt_Mbr.Enabled := True
   else
      bbt_Mbr.Enabled := False;
end;

procedure TGC8107S.BitBtnSelClick(Sender: TObject);
var
   wKey, wNm: string;
begin
   case rg_gbn.ItemIndex of
      0:
         begin
            wKey := 'MBRNO';
            wNm := '가맹점번호';
         end;
      1:
         begin
            wKey := 'BIZSNO';
            wNm := '사업자등록번호';
         end;
      2:
         begin
            wKey := 'VENDOR_NM';
            wNm := '거래처명';
         end;
   end;

   if Trim(edt_Key.Text) = '' then
   begin
      MessageDlg(wNm + '를 입력하세요!!', mtWarning, [mbOK], 0);
      exit;
   end;

   CDSet1.Sort := wKey + ' ASC';

   if not (CDSet1.Locate(wKey, edt_Key.Text, [loCaseInsensitive, loPartialKey])) then
      //  if not(CDSet1.Locate(wKey, edt_Key.Text, [])) then
      if not ExistNo(rg_gbn.ItemIndex) then
         Exit;

end;

// 거래처정보에 입력된 사업자등록번호가 존재하는지를 체크한다.

function TGC8107S.ExistVendorNo(sVendor: string): Boolean;
begin
   Result := False;

   with CDSetVendor do
   begin
      Close;
      SQL.Clear;
      SQl.Text := 'SELECT BIZSNO FROM GEVNDIFT WHERE BIZSNO = ''' + sVendor + ''' ';
      Open;

      if eof then
      begin
         MessageDlgTimer('해당하는 사업자등록번호가 존재하지않습니다.' + #13 +
            '거래처 관리에서 먼저 등록해 주십시오.');
         edt_Key.SelectAll;
         edt_Key.SetFocus;
         Exit;
      end;
   end;

   Result := True;
end;

// 존재하는 가맹점번호, 사업자번호인지를 체크한다.

function TGC8107S.ExistNo(gbn: Integer): Boolean;
begin
   Result := False;

   with CDS_V do
   begin
      Close;
      SQL.Clear;
      SQl.Text := 'SELECT * FROM GEMEMBRT A '
         + ' WHERE ENDDTE = ( SELECT MAX(ENDDTE) FROM GEMEMBRT WHERE BIZSNO = A.BIZSNO ) ';

      // 조회시 체크
      if gbn = 0 then
         SQL.Text := SQL.Text + ' AND MBRNO  = ''' + edt_Key.Text + ''' '
      else
         if gbn = 1 then
         SQL.Text := SQL.Text + ' AND BIZSNO = ''' + edt_Key.Text + ''' '
      else
         if gbn = 2 then
         SQL.Text := SQL.Text + ' AND BIZSNO IN (SELECT BIZSNO FROM GEVNDIFT WHERE VENDOR_NM LIKE ''%' + TRIM(edt_Key.Text) + '%'') '

         // 저장시 중복입력 체크하기 위함...
      else
         if gbn = 9 then
      begin
         SQL.Text := SQL.Text + ' AND BIZSNO = ''' + Med_VendorNo.Text + ''' AND STRDTE = ''' + FormatDateTime('YYYYMMDD', DTP_Start.Date) + ''' ';
      end;

      Open;

      // 입력이나 수정시 중복체크
      if (gbn = 9) then
      begin
         if not (eof) then
         begin
            MessageDlgTimer('이미 등록된 가맹점정보입니다..');
            Med_VendorNo.SetFocus;
            Abort;
         end
         else
         begin
            Result := True;
            Exit;
         end;
      end;

      if eof then
      begin
         if gbn = 0 then
            MessageDlgTimer('해당하는 가맹점번호가 없습니다.')
         else
            if gbn = 1 then
            MessageDlgTimer('해당하는 사업자등록번호가 없습니다.');
         edt_Key.SelectAll;
         edt_Key.SetFocus;
         Exit;
      end;
   end;

   Result := True;
end;

procedure TGC8107S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC8107S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = '*' then
      CDSet1.FieldByName('FLAG').AsString := 'U'
   else
      if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC8107S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('MBRNO').AsString = '' then
   begin
      MessageDlgTimer('가맹점번호를 입력하십시오.');
      edt_MbrNo.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('ENDDTE').AsString = '' then
   begin
      MessageDlgTimer('종료일자를 입력하십시오.');
      Med_Edte.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('FSTDTE').AsString = '' then
   begin
      MessageDlgTimer('최초등록일자를 입력하십시오.');
      Med_Fdte.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('REGDTE').AsString = '' then
   begin
      MessageDlgTimer('은행등록일자를 입력하십시오.');
      Med_RegDte.SetFocus;
      Abort;
   end;

   with CDSet1 do
   begin
      FieldByName('STRDTE').AsString := FormatDateTime('YYYYMMDD', DTP_Start.Date);
      FieldByName('ID').AsString := s_UserId;
      FieldByName('USER_DTE').AsString := gSysDate;
   end;
end;

procedure TGC8107S.DateTimeChange(Sender: TObject);
begin
   fFlag := True;
   CDSet1.Edit;

   // date time picker의 hint에 연결된 컬럼명을 지정하고 날짜가 변경될때 연결된 컬럼의 해당 값을 변경해준다.
   CDSet1.FieldByName(TDateTimePicker(Sender).Hint).AsString := FormatDateTime('YYYYMMDD', TDateTimePicker(Sender).Date);

end;

procedure TGC8107S.rg_gbnClick(Sender: TObject);
begin
   edt_Key.Clear;
   case rg_gbn.ItemIndex of
      0:
         begin
            edt_Key.EditMask := '999999999999;0;_';
            edt_Key.MaxLength := 12;
         end;
      1:
         begin
            edt_Key.EditMask := '999-99-99999;0;_';
            edt_Key.MaxLength := 13;
         end;
      2:
         begin
            edt_Key.EditMask := '';
            edt_Key.MaxLength := 0;
         end;
   end;
   edt_Key.SetFocus;
end;

procedure TGC8107S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC8107S.TabControl1Change(Sender: TObject);
begin
   case TabControl1.TabIndex of
      0: CDSet1.Filter := ' MBRNO > '''' ';
   else
      CDSet1.Filter := EmptyStr;
   end;

   CDSet1.Filtered := True;

end;

procedure TGC8107S.DBG_MemberTitleClick(Column: TColumn);
begin
   if pos('ASC', CDSet1.Sort) > 0 then
   begin
      CDSet1.Sort := Column.FieldName + ' DESC';
   end
   else
   begin
      CDSet1.Sort := Column.FieldName + ' ASC';
   end;
end;

procedure TGC8107S.cb_SMALLYNChange(Sender: TObject);
begin
   fFlag := True;
   CDSet1.Edit;

   // date time picker의 hint에 연결된 컬럼명을 지정하고 날짜가 변경될때 연결된 컬럼의 해당 값을 변경해준다.
   CDSet1.FieldByName('SMALLYN').AsString := copy(cb_SMALLYN.Text, 1, 1);

end;

end.
