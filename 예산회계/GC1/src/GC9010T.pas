unit GC9010T;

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
   ComCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   Mask,
   Db,
   DBCtrls,
   DBClient,
   ADODB;

type
   TGC9010S = class(TForm)
      Panel1: TPanel;
      BitBtnSav: TBitBtn;
      Bbt_Close: TBitBtn;
      Panel2: TPanel;
      Label14: TLabel;
      Label15: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label22: TLabel;
      Label1: TLabel;
      dbed_Vendor: TDBEdit;
      dbed_VendorNm: TDBEdit;
      dbed_Presi: TDBEdit;
      dbed_BizNo: TDBEdit;
      dbed_Addr: TDBEdit;
      dbed_BizCls: TDBEdit;
      dbed_BizType: TDBEdit;
      dbed_Email: TDBEdit;
      dbed_Fax1: TDBEdit;
      dbed_Fax2: TDBEdit;
      Label3: TLabel;
      dbed_ZipCode: TDBEdit;
      DS_Vendor: TDataSource;
      dbchbx_Valid: TDBCheckBox;
      Label4: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      Panel3: TPanel;
      Label2: TLabel;
      bbt_Sel: TBitBtn;
      Bbt_Print: TBitBtn;
      EDKey: TEdit;
      CDSet_Vendor: TADOQuery;
      CDSet_VendorVENDOR_CD: TStringField;
      CDSet_VendorVENDOR_NM: TStringField;
      CDSet_VendorREG_DEPT_CD: TStringField;
      CDSet_VendorREG_USR: TStringField;
      CDSet_VendorREGDTE: TStringField;
      CDSet_VendorVALID: TStringField;
      CDSet_VendorBIZSNO: TStringField;
      CDSet_VendorPRESI: TStringField;
      CDSet_VendorADDR: TStringField;
      CDSet_VendorZIPCODE: TStringField;
      CDSet_VendorPHONE1: TStringField;
      CDSet_VendorPHONE2: TStringField;
      CDSet_VendorFAX1: TStringField;
      CDSet_VendorFAX2: TStringField;
      CDSet_VendorBIZ_CLS: TStringField;
      CDSet_VendorBIZ_TYPE: TStringField;
      CDSet_VendorEMAIL: TStringField;
      CDSet_VendorVENDOR_CLS_CD: TStringField;
      CDSet_VendorACCNO: TStringField;
      CDSet_VendorBNK_CD: TStringField;
      CDSet_VendorCHK2_YN: TStringField;
      CDSet_VendorSVG_OWNR: TStringField;
      CDSet_VendorBNK_NAME: TStringField;
      BitBtn1: TBitBtn;
      CDSet1: TADOQuery;
      DS1: TDataSource;
      CDSet1VENDOR_CD: TStringField;
      CDSet1CHA_DTETM: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1SVG_OWNR: TStringField;
      CDSet1FLAG: TStringField;
      CDSet1LuBNK_CD: TStringField;
      dbcbx_VendorClsCd: TDBCheckBox;
      Panel5: TPanel;
      DBGrid1: TDBGrid;
      Panel4: TPanel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label21: TLabel;
      dbed_Phone1: TDBEdit;
      dbed_Phone2: TDBEdit;
      DBEdit4: TDBEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      DBC_Ownr: TDBComboBox;
      DBEdit3: TDBEdit;
      Panel6: TPanel;
      Label7: TLabel;
      Panel7: TPanel;
      dbgd_Vendor: TDBGrid;
      DBCB_Seizure: TDBComboBox;
      CDSet_VendorSEIZURE: TStringField;
      CDSet_VendorSEIZURE_SDTE: TStringField;
      CDSet_VendorSEIZURE_EDTE: TStringField;
      pl_seizure: TPanel;
      Label8: TLabel;
      Label9: TLabel;
      dtp_SeizureEDte: TDateTimePicker;
      dtp_SeizureSDte: TDateTimePicker;
      dbe_SeizureSDte: TDBEdit;
      dbe_SeizureEDte: TDBEdit;
      procedure Bbt_CloseClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure dbgd_VendorTitleClick(Column: TColumn);
      procedure FormCreate(Sender: TObject);
      procedure EDkeyKeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnSavClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_SelClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure Bbt_PrintClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet_VendorAfterScroll(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure DS_VendorDataChange(Sender: TObject; Field: TField);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure dtp_SeizureDateChange(Sender: TObject);
   private
   public
      { Public declarations }

   end;

var
   GC9010S: TGC9010S;

implementation

uses GCCmnDMT,
   GC9010T1,
   GCCommon,
   mUtils;

{$R *.DFM}

// 화면닫기

procedure TGC9010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet_Vendor.Close;
   Action := caFree;
   GC9010S := nil;
end;

// 정렬순서

procedure TGC9010S.dbgd_VendorTitleClick(Column: TColumn);
begin
end;

// 화면 뜰때 메세지 처리한다.

procedure TGC9010S.FormCreate(Sender: TObject);
begin
   dtp_SeizureSDte.DateTime := now;
   dtp_SeizureEDte.DateTime := now;

   GCCmnDMS.CDSet08.Close;
   GCCmnDMS.CDSet08.Open;

end;

// 닫기

procedure TGC9010S.Bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

// 거래처로 조회시

procedure TGC9010S.EDkeyKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      bbt_selClick(nil);
end;

// 저장

procedure TGC9010S.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
   bm: TBookMark;
begin
   try
      bm := CDSet_Vendor.GetBookmark;

      if (CDSet_Vendor.State = dsEdit) then
         CDSet_Vendor.Post;

      try
         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         with wQuery do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' UPDATE GEVNDIFT  '
               + '    SET SEIZURE    = ''' + CDSet_Vendor.FieldByName('SEIZURE').AsString + '''  '
               + '      , SEIZURE_SDTE    = ''' + CDSet_Vendor.FieldByName('SEIZURE_SDTE').AsString + '''  '
               + '      , SEIZURE_EDTE    = ''' + CDSet_Vendor.FieldByName('SEIZURE_EDTE').AsString + '''  '
               + '      , PHONE1    = ''' + CDSet_Vendor.FieldByName('PHONE1').AsString + '''  '
               + '      , PHONE2    = ''' + CDSet_Vendor.FieldByName('PHONE2').AsString + '''  '
               + '      , ACCNO     = ''' + CDSet_Vendor.FieldByName('ACCNO').AsString + '''  '
               + '      , BNK_CD    = ''' + CDSet_Vendor.FieldByName('BNK_CD').AsString + '''  '
               + '      , SVG_OWNR  = ''' + CDSet_Vendor.FieldByName('SVG_OWNR').AsString + '''  '
               + '      , CHK2_YN   = ''Y''                                                       '
               + '  WHERE VENDOR_CD = ''' + CDSet_Vendor.FieldByName('VENDOR_CD').AsString + '''  ';
            ExecSql;
         end;

         with CDSet1 do
         begin
            DisableControls;
            First;

            while not EOF do
            begin
               if FieldByName('FLAG').AsString = 'I' then
               begin
                  wQuery.SQL.Clear;
                  wQuery.SQL.Text := ' INSERT INTO GEVENCLT     '
                     + ' ( VENDOR_CD,             '
                     + '   CHA_DTETM,             '
                     + '   VENDOR_NM,             '
                     + '   REG_DEPT_CD,           '
                     + '   REG_USR,               '
                     + '   REGDTE,                '
                     + '   VALID,                 '
                     + '   BIZSNO,                '
                     + '   PRESI,                 '
                     + '   ADDR,                  '
                     + '   ZIPCODE,               '
                     + '   PHONE1,                '
                     + '   PHONE2,                '
                     + '   FAX1,                  '
                     + '   FAX2,                  '
                     + '   BIZ_CLS,               '
                     + '   BIZ_TYPE,              '
                     + '   EMAIL,                 '
                     + '   VENDOR_CLS_CD,         '
                     + '   CHK1_YN,               '
                     + '   CHK2_YN,               '
                     + '   ACCNO,                 '
                     + '   BNK_CD,                '
                     + '   SVG_OWNR,              '
                     + '   OLD_VENDOR_CD )        '
                     + 'SELECT                    '
                     + '   VENDOR_CD,             '
                     + '   GETDATE(),             '
                     + '   VENDOR_NM,             '
                     + '   REG_DEPT_CD,           '
                     + '   REG_USR,               '
                     + '   REGDTE,                '
                     + '   VALID,                 '
                     + '   BIZSNO,                '
                     + '   PRESI,                 '
                     + '   ADDR,                  '
                     + '   ZIPCODE,               '
                     + '   PHONE1,                '
                     + '   PHONE2,                '
                     + '   FAX1,                  '
                     + '   FAX2,                  '
                     + '   BIZ_CLS,               '
                     + '   BIZ_TYPE,              '
                     + '   EMAIL,                 '
                     + '   VENDOR_CLS_CD,         '
                     + '   CHK1_YN,               '
                     + '   CHK2_YN,               '
                     + '   ACCNO,                 '
                     + '   BNK_CD,                '
                     + '   SVG_OWNR,              '
                     + '   OLD_VENDOR_CD          '
                     + ' FROM GEVNDIFT            '
                     + 'WHERE VENDOR_CD = ''' + FieldByName('VENDOR_CD').AsString + ''' ';
                  wQuery.ExecSql;
               end;

               Next;
            end;
            EnableControls;
         end;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
            wQuery.Destroy;
            CDSet_Vendor.EnableControls;
            Screen.Cursor := crDefault;
            Exit;
         end;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;

      CDSet_Vendor.Close;
      CDSet_Vendor.Open;

      MessageDlg('저장이 완료되었습니다.!!', mtInformation, [mbOK], 0);
   finally
      if CDSet_Vendor.BookmarkValid(bm) then
         CDSet_Vendor.GotoBookmark(bm);

      CDSet_Vendor.FreeBookmark(bm);
      CDSet_Vendor.EnableControls;
   end;
end;

// 엔터키사용

procedure TGC9010S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
   begin
      if ActiveControl is TDBGrid then
         exit;
      SelectNext(ActiveControl as TWinControl, True, True);
   end;
end;

// 조회

procedure TGC9010S.bbt_SelClick(Sender: TObject);
var
   sName: string;
begin
   try
      Screen.Cursor := crHourGlass;
      if EDkey.Text = '' then
         exit;

      if EDkey.Text[1] in ['0'..'9'] then
      begin
         if not (CDSet_Vendor.Locate('BIZSNO', EDkey.Text, [])) then
         begin
            MessageDlgTimer(EDkey.Text + ' 에 해당하는 거래처가 존재하지 않습니다.');
            EDkey.SelectAll;
            EDkey.SetFocus;
         end;
      end
      else
      begin
         CDSet_Vendor.Filter := '';
         CDSet_Vendor.Filtered := False;
         sName := '%' + EDkey.Text + '%';
         CDSet_Vendor.Filter := 'VENDOR_NM LIKE ''' + sName + '''';
         CDSet_Vendor.Filtered := True;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 화면뜰때

procedure TGC9010S.FormActivate(Sender: TObject);
begin
   EDkey.SetFocus;
end;

// 출력

procedure TGC9010S.Bbt_PrintClick(Sender: TObject);
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      CDSet_Vendor.DisableControls;
      //    CDSet_Vendor.IndexFieldNames := 'VENDOR_NM';
      Application.CreateForm(TGC9010S1, GC9010S1);
      GC9010S1.QuickRep1.Preview;

   finally
      GC9010S1.Free;
      //    CDSet_Vendor.IndexFieldNames := 'BIZSNO';
      CDSet_Vendor.EnableControls;
   end;
end;

// 화면닫을때 쿼리저장

procedure TGC9010S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet_Vendor.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes: BitBtnSavClick(Sender);
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 데이타변경시

procedure TGC9010S.CDSet_VendorAfterScroll(DataSet: TDataSet);
begin
   // 예금주를 입력시 거래처와 대표자명 중 선택입력을 할 수 있게 한다.
   DBC_Ownr.Items.Clear;
   DBC_Ownr.Items.Add(CDSet_Vendor.FieldByName('VENDOR_NM').AsString);
   DBC_Ownr.Items.Add(CDSet_Vendor.FieldByName('PRESI').AsString);
end;

procedure TGC9010S.FormShow(Sender: TObject);
begin
   try
      //    ShowWait(902);
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      // 거래처정보조회 및 예금주의 (거래처명,대표자명)을 콤보박스에 추가.
      with CDSet_Vendor do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := 'SELECT VENDOR_CD,    	VENDOR_NM,     	REG_DEPT_CD,   	REG_USR,  '
            + '	      REGDTE          REGDTE,	        VALID,     	    BIZSNO,  	PRESI,   '
            + '	      ADDR,   	      ZIPCODE,	      PHONE1,   	    PHONE2,  '
            + '	      FAX1,  	        FAX2,   	      BIZ_CLS,	      BIZ_TYPE,  '
            + '	      EMAIL,  	      VENDOR_CLS_CD,	ACCNO,        	BNK_CD, '
            + '	      CHK2_YN,	      SVG_OWNR,    '
            + '       SEIZURE,        SEIZURE_SDTE,   SEIZURE_EDTE '
            + '  FROM	GEVNDIFT    '
            + ' WHERE (VALID = ''Y'' OR VALID IS NULL )'
            + ' ORDER BY BIZSNO ';
         Open;
      end;

   finally
      //    HideWait;
      CDSet_Vendor.EnableControls;
      CDSet_Vendor.First;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC9010S.BitBtn1Click(Sender: TObject);
begin
   if Trim(dbed_Vendor.Text) = '' then
      Exit;

   with CDSet1 do
   begin
      DisableControls;
      Close;
      SQL.Clear;
      SQL.Text := 'select distinct VENDOR_CD,                              '
         + '       CONVERT(VARCHAR(10), CHA_DTETM, 112)  CHA_DTETM, '
         + '       ACCNO,                                           '
         + '       BNK_CD,                                          '
         + '       SVG_OWNR,                                        '
         + '       '' '' FLAG                                       '
         + '  from GEVENCLT                                         '
         + ' WHERE VENDOR_CD = ''' + dbed_Vendor.Text + '''         ';
      Open;
      Last;
      EnableControls;
   end;
end;

procedure TGC9010S.DS_VendorDataChange(Sender: TObject; Field: TField);
begin
   BitBtn1Click(Sender);
end;

procedure TGC9010S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC9010S.dtp_SeizureDateChange(Sender: TObject);
begin
   if Sender = dtp_SeizureSDte then
      dbe_SeizureSDte.Field.AsString := FormatDateTime('yyyyMMdd', dtp_SeizureSDte.Date)
   else
      dbe_SeizureEDte.Field.AsString := FormatDateTime('yyyyMMdd', dtp_SeizureEDte.Date);
end;

end.
