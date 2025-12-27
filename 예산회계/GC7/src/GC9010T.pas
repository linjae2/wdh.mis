//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC9010S  거래처관리)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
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
   ADODB;

type
   TGC9010S = class(TForm)
      Panel1 : TPanel;
      BitBtnSav : TBitBtn;
      Bbt_Close : TBitBtn;
      Panel2 : TPanel;
      Label14 : TLabel;
      Label15 : TLabel;
      Label17 : TLabel;
      Label18 : TLabel;
      Label19 : TLabel;
      Label20 : TLabel;
      Label22 : TLabel;
      Label1 : TLabel;
      dbed_Vendor : TDBEdit;
      dbed_VendorNm : TDBEdit;
      dbed_Presi : TDBEdit;
      dbed_BizNo : TDBEdit;
      dbed_Addr : TDBEdit;
      dbed_BizCls : TDBEdit;
      dbed_BizType : TDBEdit;
      dbed_Email : TDBEdit;
      dbed_Fax1 : TDBEdit;
      dbed_Fax2 : TDBEdit;
      Label3 : TLabel;
      dbed_ZipCode : TDBEdit;
      dbgd_Vendor : TDBGrid;
      DS_Vendor : TDataSource;
      dbchbx_Valid : TDBCheckBox;
      Label4 : TLabel;
      Label5 : TLabel;
      dbcbx_VendorClsCd : TDBCheckBox;
      Label6 : TLabel;
      Panel3 : TPanel;
      Label2 : TLabel;
      bbt_Sel : TBitBtn;
      Bevel1 : TBevel;
      Label10 : TLabel;
      DBEdit3 : TDBEdit;
      Label11 : TLabel;
      DBEdit4 : TDBEdit;
      Label12 : TLabel;
      DBLookupComboBox1 : TDBLookupComboBox;
      Bbt_Print : TBitBtn;
      EDKey : TEdit;
      Label21 : TLabel;
      dbed_Phone1 : TDBEdit;
      dbed_Phone2 : TDBEdit;
      DBC_Ownr : TDBComboBox;
      CDSet_Vendor : TADOQuery;
      CDSet_VendorVENDOR_CD : TStringField;
      CDSet_VendorVENDOR_NM : TStringField;
      CDSet_VendorREG_DEPT_CD : TStringField;
      CDSet_VendorREG_USR : TStringField;
      CDSet_VendorREGDTE : TStringField;
      CDSet_VendorVALID : TStringField;
      CDSet_VendorBIZSNO : TStringField;
      CDSet_VendorPRESI : TStringField;
      CDSet_VendorADDR : TStringField;
      CDSet_VendorZIPCODE : TStringField;
      CDSet_VendorPHONE1 : TStringField;
      CDSet_VendorPHONE2 : TStringField;
      CDSet_VendorFAX1 : TStringField;
      CDSet_VendorFAX2 : TStringField;
      CDSet_VendorBIZ_CLS : TStringField;
      CDSet_VendorBIZ_TYPE : TStringField;
      CDSet_VendorEMAIL : TStringField;
      CDSet_VendorVENDOR_CLS_CD : TStringField;
      CDSet_VendorACCNO : TStringField;
      CDSet_VendorBNK_CD : TStringField;
      CDSet_VendorCHK2_YN : TStringField;
      CDSet_VendorSVG_OWNR : TStringField;
      CDSet_VendorBNK_NAME : TStringField;
      procedure Bbt_CloseClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure dbgd_VendorTitleClick(Column : TColumn);
      procedure FormCreate(Sender : TObject);
      procedure EDkeyKeyPress(Sender : TObject; var Key : Char);
      procedure BitBtnSavClick(Sender : TObject);
      procedure FormKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbt_SelClick(Sender : TObject);
      procedure FormActivate(Sender : TObject);
      procedure Bbt_PrintClick(Sender : TObject);
      procedure FormCloseQuery(Sender : TObject; var CanClose : Boolean);
      procedure CDSet_VendorAfterScroll(DataSet : TDataSet);
      procedure FormShow(Sender : TObject);
   private
   public
      { Public declarations }

   end;

var
   GC9010S : TGC9010S;

implementation

uses GC7DMT,
   GC9010T1,
   GCCommon;

{$R *.DFM}

// 화면닫기

procedure TGC9010S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   CDSet_Vendor.Close;
   Action := caFree;
   GC9010S := nil;
end;

// 정렬순서

procedure TGC9010S.dbgd_VendorTitleClick(Column : TColumn);
begin
   //  CDSet_Vendor.IndexFieldNames := Column.FieldName;
end;

// 화면 뜰때 메세지 처리한다.

procedure TGC9010S.FormCreate(Sender : TObject);
begin
end;

// 닫기

procedure TGC9010S.Bbt_CloseClick(Sender : TObject);
begin
   Close;
end;

// 거래처로 조회시

procedure TGC9010S.EDkeyKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
      bbt_selClick(nil);
end;

// 저장

procedure TGC9010S.BitBtnSavClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if (CDSet_Vendor.State = dsEdit) then
      CDSet_Vendor.Post;
   try
      with CDSet_Vendor do
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         lQuery.Sql.Clear;
         lQuery.sql.add('   UPDATE GEVNDIFT SET  ');
         lQuery.sql.add('          ACCNO      = ''' + FieldByName('ACCNO').AsString + ''',');
         lQuery.sql.add('          BNK_CD     = ''' + FieldByName('BNK_CD').AsString + ''',');
         lQuery.sql.add('          SVG_OWNR  = ''' + FieldByName('SVG_OWNR').AsString + ''',');
         lQuery.sql.add('          CHK2_YN  = ''Y''');
         lQuery.sql.add('    WHERE VENDOR_CD = ''' + FieldByName('VENDOR_CD').AsString + ''' ');
         lQuery.ExecSQL;

      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet_Vendor.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet_Vendor.EnableControls;
   llRc := commit_work(lQuery);
   CDSet_Vendor.Close;
   CDSet_Vendor.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 완료되었습니다.!!', mtInformation, [mbOK], 0);

end;

// 엔터키사용

procedure TGC9010S.FormKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
   begin
      if ActiveControl is TDBGrid then
         exit;
      SelectNext(ActiveControl as TWinControl, True, True);
   end;
end;

// 조회

procedure TGC9010S.bbt_SelClick(Sender : TObject);
var
   sName : string;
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
         CDSet_Vendor.Filter := 'CMP_VENDORNM LIKE ''' + sName + '''';
         CDSet_Vendor.Filtered := True;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 화면뜰때

procedure TGC9010S.FormActivate(Sender : TObject);
begin
   EDkey.SetFocus;
end;

// 출력

procedure TGC9010S.Bbt_PrintClick(Sender : TObject);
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

procedure TGC9010S.FormCloseQuery(Sender : TObject; var CanClose : Boolean);
begin
   if CDSet_Vendor.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes : BitBtnSavClick(Sender);
         mrCancel :
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 데이타변경시

procedure TGC9010S.CDSet_VendorAfterScroll(DataSet : TDataSet);
begin
   // 예금주를 입력시 거래처와 대표자명 중 선택입력을 할 수 있게 한다.
   DBC_Ownr.Items.Clear;
   DBC_Ownr.Items.Add(CDSet_Vendor.FieldByName('VENDOR_NM').AsString);
   DBC_Ownr.Items.Add(CDSet_Vendor.FieldByName('PRESI').AsString);
end;

procedure TGC9010S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSet_pro('107', GC7DMS.CDSet08);

   try
      ShowWait(902);
      Application.ProcessMessages;

      // 거래처정보조회 및 예금주의 (거래처명,대표자명)을 콤보박스에 추가.
      CDSet_Vendor.Active := False;
      CDSet_Vendor.DisableControls;

      with CDSet_Vendor do
      begin
         Sql.Clear;
         Sql.Add('SELECT VENDOR_CD,    	VENDOR_NM,     	REG_DEPT_CD,   	REG_USR,  ');
         Sql.Add('	      REGDTE          REGDTE,	        VALID,     	    BIZSNO,  	PRESI,   ');
         Sql.Add('	      ADDR,   	      ZIPCODE,	      PHONE1,   	    PHONE2,  ');
         Sql.Add('	      FAX1,  	        FAX2,   	      BIZ_CLS,	      BIZ_TYPE,  ');
         Sql.Add('	      EMAIL,  	      VENDOR_CLS_CD,	ACCNO,        	BNK_CD, ');
         Sql.Add('	      CHK2_YN,	      SVG_OWNR    ');
         Sql.Add(' FROM	GEVNDIFT    ');
         Sql.Add('WHERE ( VALID = ''Y'' OR VALID IS NULL ) ');
         Sql.Add('ORDER BY BIZSNO ');
         Open;
      end;
      CDSet_Vendor.Active := True;

   finally
      HideWait;
      CDSet_Vendor.EnableControls;
      CDSet_Vendor.First;
   end;

end;

end.
