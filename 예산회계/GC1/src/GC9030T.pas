unit GC9030T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, Buttons, ComCtrls, DBCtrls, Grids, DBGrids,
  Mask, RzTabs, ExtCtrls, myDialogs;

type
  TGC9030S = class(TForm)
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
    CDSet_VendorSEIZURE: TStringField;
    CDSet_VendorSEIZURE_SDTE: TStringField;
    CDSet_VendorSEIZURE_EDTE: TStringField;
    CDSet1: TADOQuery;
    CDSet1VENDOR_CD: TStringField;
    CDSet1CHA_DTETM: TStringField;
    CDSet1ACCNO: TStringField;
    CDSet1BNK_CD: TStringField;
    CDSet1SVG_OWNR: TStringField;
    CDSet1LuBNK_CD: TStringField;
    CDSet1FLAG: TStringField;
    DS1: TDataSource;
    DS_Vendor: TDataSource;
    Label7: TLabel;
    ADOQuery1: TADOQuery;
    Panel1: TPanel;
    RzPageControl1: TRzPageControl;
    TabSheet1: TRzTabSheet;
    Panel2: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    sbFindBizNo: TSpeedButton;
    edtBizNo: TEdit;
    Panel3: TPanel;
    Panel5: TPanel;
    Label14: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label22: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Panel6: TPanel;
    DBGrid1: TDBGrid;
    Panel7: TPanel;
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
    Panel8: TPanel;
    Label8: TLabel;
    DBComboBox1: TDBComboBox;
    pl_seizure: TPanel;
    Label9: TLabel;
    Label16: TLabel;
    dtp_SeizureEDte: TDateTimePicker;
    dtp_SeizureSDte: TDateTimePicker;
    dbe_SeizureSDte: TDBEdit;
    dbe_SeizureEDte: TDBEdit;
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
    dbed_ZipCode: TDBEdit;
    dbchbx_Valid: TDBCheckBox;
    dbcbx_VendorClsCd: TDBCheckBox;
    Panel4: TPanel;
    Bbt_append: TBitBtn;
    Bbt_Delete: TBitBtn;
    Bbt_Save: TBitBtn;
    Bbt_Close: TBitBtn;
    BitBtn7: TBitBtn;
    TabSheet2: TRzTabSheet;
    Panel11: TPanel;
    Panel12: TPanel;
    DBGrid2: TDBGrid;
    Panel13: TPanel;
    Label5: TLabel;
    sbCompCD: TSpeedButton;
    edtCompCD: TEdit;
    Panel14: TPanel;
    Panel15: TPanel;
    Label13: TLabel;
    Label23: TLabel;
    DBEdit1: TDBEdit;
    DBEdit5: TDBEdit;
    Panel20: TPanel;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    CDSet_VendorP: TADOQuery;
    DS_VendorP: TDataSource;
    CDSet_VendorPVENDOR_CD: TStringField;
    CDSet_VendorPVENDOR_NM: TStringField;
    Label24: TLabel;
    rgKbn: TRadioGroup;
    dbgd_Vendor: TDBGrid;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_CloseClick(Sender: TObject);
    procedure edtBizNoKeyPress(Sender: TObject; var Key: Char);
    procedure sbFindBizNoClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure sbCompCDClick(Sender: TObject);
    procedure Bbt_SaveClick(Sender: TObject);
    procedure Bbt_appendClick(Sender: TObject);
    procedure CDSet_VendorBeforePost(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DS_VendorDataChange(Sender: TObject; Field: TField);
    procedure BitBtn7Click(Sender: TObject);
    procedure dtp_SeizureSDteChange(Sender: TObject);
    procedure Bbt_DeleteClick(Sender: TObject);
    procedure CDSet_VendorNewRecord(DataSet: TDataSet);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure RzPageControl1PageChange(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure rgKbnClick(Sender: TObject);
  private
    { Private declarations }
      VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
         PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
         MGT_DEPT_COUNT: string;
      MGT_DEPT, OLD_MGT_DEPT, StateFlag: Variant; //2004-07-08

      UpdateFlag, InsertFlag: Integer;
      oldVendor, newVendor, oldBizNo, newBizNo: string;

      procedure ValueAssign;
      function  IsMgtDeptDup: Boolean;
      function  IsBizNoValid: Boolean;
      function  IsBizNoExist: Boolean;
      function  IsVendorDup:  Boolean;

      procedure selectData;
      procedure selectData_VendorP;
      procedure SaveVcdToBill(Vcd, VName: String);
      procedure DeleteInBill(Vcd: String);

      function  IsExistVendorCD(Vendor_CD: String): Boolean;

  public
    { Public declarations }

  end;

var
  GC9030S: TGC9030S;

implementation

uses GCCmnDMT, GC9010T1, GCCommon,mUtils,  gca_p_90;


{$R *.dfm}

procedure TGC9030S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet_Vendor.Close;
   Action  := caFree;
   GC9030S := nil;
end;

procedure TGC9030S.FormCreate(Sender: TObject);
begin
   dtp_SeizureSDte.DateTime := now;
   dtp_SeizureEDte.DateTime := now;

   GCCmnDMS.CDSet08.Close;
   GCCmnDMS.CDSet08.Open;
end;

procedure TGC9030S.Bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGC9030S.edtBizNoKeyPress(Sender: TObject; var Key: Char);
begin
//2018.12.11
   if Key = #13 then
      begin
         sbFindBizNoClick(nil);
      end;

{
   if Key = #13 then
   begin
      if not (Sender is TEdit) then exit;
      if AnsiCompareText((Sender as TEdit).Name, 'edtCompCD') = 0 then
         sbCompCDClick(nil)
      else
         sbFindBizNoClick(nil);
   end;
}
end;
//2018.12.11-start
procedure TGC9030S.sbFindBizNoClick(Sender: TObject);
var
   bExists: Boolean;
   filter_txt: string;
begin
 try
    Screen.Cursor := crHourGlass;
    if edtBizNo.Text = '' then
       exit;

   CDSet_Vendor.Filtered := False;
   CDSet_Vendor.Filter := '';
   CDSet_Vendor.Filtered := True;


   CDSet_Vendor.Filtered := False;

   case rgKbn.ItemIndex of
      0: filter_txt := 'VENDOR_CD LIKE ''';
      1: filter_txt := 'VENDOR_NM LIKE ''%';
      2: filter_txt := 'BIZSNO LIKE ''';
      3: filter_txt := 'PRESI LIKE ''%';
   end;

   CDSet_Vendor.Filter := filter_txt + uppercase(edtBizNo.Text) + '%'' ';
   CDSet_Vendor.Filtered := True;

   if rgKbn.ItemIndex = 0 then
     bExists := CDSet_Vendor.Locate('VENDOR_CD', edtBizNo.Text,[loPartialKey])
   else if rgKbn.ItemIndex = 1 then
     bExists := CDSet_Vendor.Locate('VENDOR_NM', edtBizNo.Text,[loPartialKey])
   else if rgKbn.ItemIndex = 2 then
     bExists := CDSet_Vendor.Locate('BIZSNO', edtBizNo.Text,[loPartialKey])
   else if rgKbn.ItemIndex = 3 then
     bExists := CDSet_Vendor.Locate('PRESI', edtBizNo.Text,[loPartialKey]);

   if not (bExists) then
      begin
         ShowMessage(edtBizNo.Text + ' 이란 거래처가 존재하지 않습니다.');
         edtBizNo.SelectAll;
         edtBizNo.SetFocus;
      end;


   finally
      Screen.Cursor := crDefault;
   end;
end;
//2018.12.11-end
{
//2018.12.11까지 사용본 -start
procedure TGC9030S.sbFindBizNoClick(Sender: TObject);
var
  sName: string;
begin
   try
      Screen.Cursor := crHourGlass;
      if edtBizNo.Text = '' then
         exit;

      if edtBizNo.Text[1] in ['0'..'9'] then
      begin
         if not (CDSet_Vendor.Locate('BIZSNO', edtBizNo.Text, [])) then
         begin
            MessageDlgTimer(edtBizNo.Text + ' 에 해당하는 거래처가 존재하지 않습니다.');
            edtBizNo.SelectAll;
            edtBizNo.SetFocus;
         end;
      end
      else
      begin
         CDSet_Vendor.Filter := '';
         CDSet_Vendor.Filtered := False;
         sName := '%' + edtBizNo.Text + '%';
         CDSet_Vendor.Filter := 'VENDOR_NM LIKE ''' + sName + '''';
         CDSet_Vendor.Filtered := True;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;
//2018.12.11까지 사용본 -end
}
procedure TGC9030S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet_Vendor.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes: Bbt_SaveClick(Sender);
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;
end;

procedure TGC9030S.ValueAssign;
begin
   VENDOR_CD   := dbed_Vendor.Field.AsString;
   CHA_DTETM   := FormatDateTime('YYYY-MM-DD HH:nn:SS', now);
   VENDOR_NM   := dbed_VendorNm.Field.AsString;
   REG_DEPT_CD := s_DEPT_CD;//GetDept(s_UserId);
   REG_USR     := s_UserId;
   REGDTE      := DateToStr(Date);

   if dbchbx_Valid.Checked then
      VALID := 'Y'
   else
      VALID := 'N';

   if dbcbx_VendorClsCd.Checked then
      VENDOR_CLS_CD :=  'Y'
   else
      VENDOR_CLS_CD :=  'N';


   //VALID := dbchbx_Valid.Field.AsString;
   BIZSNO   := dbed_BizNo.Field.AsString;
   PRESI    := dbed_Presi.Field.AsString;
   ADDR     := dbed_Addr.Field.AsString;
   ZIPCODE  := dbed_ZipCode.Field.AsString;
   PHONE1   := dbed_Phone1.Field.AsString;
   PHONE2   := dbed_Phone2.Field.AsString;
   FAX1     := dbed_Fax1.Field.AsString;
   FAX2     := dbed_Fax2.Field.AsString;
   BIZ_CLS  := dbed_BizCls.Field.AsString;
   BIZ_TYPE := dbed_BizType.Field.AsString;
   EMAIL    := dbed_Email.Field.AsString;

end;

function  TGC9030S.IsMgtDeptDup: Boolean;
begin
end;

function  TGC9030S.IsBizNoValid: Boolean;
var
   i_Bizs_No: array[1..10] of Byte;
   r_Bizs_No: array[1..9] of Byte;
   i, aSum, cSum, ccSum, dSum, aMok: Integer;
   bSum: Real;
begin
   if dbed_BizNo.Field.AsString = '' then
      exit;

   if Length(dbed_BizNo.Field.AsString) <> 10 then
      begin
         ShowMessage('사업자 등록번호가 틀립니다!!');
         Result := False;
      end;

   for i := 1 to 10 do
      i_Bizs_No[i] := StrToInt(dbed_BizNo.Field.AsString[i]);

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
         ShowMessage(IntToStr(dSum) +
            '사업자 등록번호가 틀립니다!!');
         Result := False;
      end
   else
      begin
         Result := True;
      end;

end;

function  TGC9030S.IsBizNoExist: Boolean;
begin
   Result := False;
   with AdoQuery1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' select BIZSNO    '
                   + '   from GEVNDIFT  '
                   + '  Where BIZSNO    = ''' + Trim(dbed_BizNo.Text) + ''''
                   + '    and VENDOR_CD <> ''' + Trim(dbed_Vendor.Text) + ''''
                   + '    and isnull(VALID,''Y'') =  ''Y''          ';
         Open;

         if RecordCount >= 1 then
            begin
               MessageDlg('이미 존재하는 사업자 등록번호입니다.!!', mtWarning, [mbOK], 0);
               Cancel;
               Result := True;
            end
         else
            Result := False;
      end;

end;

function  TGC9030S.IsVendorDup:  Boolean;
var
   sVendor, VENDOR_CD: string;
begin
   Result := False;

     // 거래처코드 조회
   with AdoQuery1 do
      begin
         Active := False;

         SQL.Clear;
         Sql.Add('select VENDOR_CD, VENDOR_NM, ');
         Sql.Add('       REG_DEPT_CD, REG_USR, ');
         Sql.Add('       REGDTE, VALID, BIZSNO,');
         Sql.Add('       PRESI, ADDR, ZIPCODE, ');
         Sql.Add('       PHONE1, PHONE2, FAX1, ');
         Sql.Add('       FAX2, BIZ_CLS, BIZ_TYPE, ');
         Sql.Add('       EMAIL, VENDOR_CLS_CD, ');
         Sql.Add('       CHK1_YN, CHK2_YN, ACCNO, ');
         Sql.Add('       BNK_CD, SVG_OWNR, ');
         Sql.Add('       OLD_VENDOR_CD ');
         Sql.Add('  from GEVNDIFT ');
         Sql.Add(' where BIZSNO = :I_BIZSNO ');
         //Sql.Add(' where VENDOR_CD = :I_VENDOR_CD ');
         ///parameters.ParamByName('I_VENDOR_CD').Value := dbed_Vendor.Text;

         parameters.ParamByName('I_BIZSNO').Value := dbed_BizNo.Text;
         Active := True;

         if RecordCount > 0 then
            begin
               MessageDlg('입력하신 거래처 코드 [' + dbed_BizNo.Text + '] 는 이미 존재하는 거래처 사업자번호입니다.'
                  + #13 + '확인 후 다시 거래하세요', mtWarning, [mbOK], 0);
               //      ShowMessage('이 거래처코드는 중지, 변경 되었습니다.!!');
               dbed_Vendor.Clear;
               Result := True;
            end;
      end;
end;

procedure TGC9030S.selectData;                   //LCN
begin
   try
      ShowWait(4);
      Application.ProcessMessages;

      if Trim(edtBizNo.Text) = '' then
         CDSet_Vendor.Filtered := False;

      CDSet_Vendor.Filter := '';


      with CDSet_Vendor do
         begin
            Active := False;
            SQL.Clear;
            SQL.Text := ' SELECT VENDOR_CD                   ,    '
                      + '        VENDOR_NM                   ,    '
                      + '        REG_DEPT_CD                 ,    '
                      + '        REG_USR                     ,    '
                      + '        REGDTE                      ,    '
                      + '        ISNULL(RTRIM(VALID),''N'') VALID,    '
                      + '        BIZSNO                      ,    '
                      + '        PRESI                       ,    '
                      + '        ADDR                        ,    '
                      + '        ZIPCODE                     ,    '
                      + '        PHONE1                      ,    '
                      + '        PHONE2                      ,    '
                      + '        FAX1                        ,    '
                      + '        FAX2                        ,    '
                      + '        BIZ_CLS                     ,    '
                      + '        BIZ_TYPE                    ,    '
                      + '        EMAIL                       ,    '
                      + '        ISNULL(RTRIM(VENDOR_CLS_CD),''N'')  VENDOR_CLS_CD ,    '
                      + '        CHK1_YN                     ,    '
                      + '        CHK2_YN                     ,    '
                      + '        ACCNO                       ,    '
                      + '        BNK_CD                      ,    '
                      + '        SVG_OWNR                    ,    '
                      + '        OLD_VENDOR_CD               ,    '
                      + '        BIZ_ID_NO                   ,    '
                      + '        SEIZURE                     ,    '
                      + '        SEIZURE_SDTE                ,    '
                      + '        SEIZURE_EDTE                     '      
                      + '  from  GEVNDIFT                         '
                      + '  WHERE (VALID = ''Y'' OR VALID IS NULL )' ;


               SQL.Text := SQL.Text + ' Order by VENDOR_CD      ';
            Active := True;
         end;
   finally
      HideWait;
   end;
end;

procedure TGC9030S.selectData_VendorP;
begin
   try
      ShowWait(4);
      Application.ProcessMessages;

      if Trim(edtCompCD.Text) = '' then
         CDSet_VendorP.Filtered := False;

      CDSet_VendorP.Filter := '';


      with CDSet_VendorP do
         begin
            Active := False;
            SQL.Clear;
            SQL.Text := ' SELECT VENDOR_CD                   ,    '
                      + '        VENDOR_NM                   ,    '
                      + '        REG_USR                     ,    '
                      + '        REGDTE                           '
                      + '  from  GEVNDIFTP                        ';

               SQL.Text := SQL.Text + ' Order by VENDOR_CD      ';
            Active := True;
         end;
   finally
      HideWait;
   end;
end;

procedure TGC9030S.SaveVcdToBill(Vcd, VName: String);
begin
   with ADOQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add( 'IF NOT EXISTS (                                                 ');
      Sql.Add( '       SELECT VENDOR_CD                                         ');
      Sql.Add( '         FROM GEVNDIFTP                                         ');
      Sql.Add( '        WHERE VENDOR_CD = ''' + Trim(Vcd) + ''')                ');
      Sql.Add( '    BEGIN                                                       ');
      Sql.Add( '       INSERT INTO GEVNDIFTP (VENDOR_CD,                        ');
      Sql.Add( '                              VENDOR_NM,                        ');
      Sql.Add( '                              REG_USR,                          ');
      Sql.Add( '                              REGDTE)                           ');
      Sql.Add( '                   VALUES   ( ''' + Trim(Vcd)     + ''',        ');
      Sql.Add( '                              ''' + Trim(VName)   + ''',        ');
      Sql.Add( '                              ''' + Trim(s_UserId)+ ''',        ');
      Sql.Add( '                              CONVERT(VARCHAR(8),GETDATE(),112))');
      Sql.Add( '       RETURN                                                   ');
      Sql.Add( '    END                                                         ');
      Sql.Add( '    ELSE BEGIN                                                  ');
      Sql.Add( '       UPDATE GEVNDIFTP SET                                     ');
      Sql.Add( '          VENDOR_NM = '''    + Trim(VName)     + ''',           ');
      Sql.Add( '          REG_USR   = '''    + Trim(s_UserId)  + ''',           ');
      Sql.Add( '          REGDTE    = CONVERT(VARCHAR(8),GETDATE(),112)         ');
      Sql.Add( '       WHERE VENDOR_CD = ''' + Trim(Vcd)       + '''            ');
      Sql.Add( '                                                                ');
      Sql.Add( '       RETURN                                                   ');
      Sql.Add( '    END                                                         ');

      ExecSQL;
   end;
end;

procedure TGC9030S.FormShow(Sender: TObject);
begin

   selectData;                                    //거래처코드조회
   selectData_VendorP;

   GCCmnDMS.CDSetCU.Active := False;
   GCCmnDMS.CDSetCU.Active := True;

   UpdateFlag := 1;
   InsertFlag := 0;

end;

procedure TGC9030S.sbCompCDClick(Sender: TObject);
var
  sName: string;
begin
   try
      Screen.Cursor := crHourGlass;
      if edtCompCD.Text = '' then
         exit;

      if edtCompCD.Text[1] in ['0'..'9'] then
      begin
         if not (CDSet_VendorP.Locate('VENDOR_CD', edtCompCD.Text, [])) then
         begin
            MessageDlgTimer(edtCompCD.Text + ' 에 해당하는 거래처가 존재하지 않습니다.');
            edtCompCD.SelectAll;
            edtCompCD.SetFocus;
         end;
      end
      else
      begin
         CDSet_VendorP.Filter := '';
         CDSet_VendorP.Filtered := False;
         sName := '%' + edtCompCD.Text + '%';
         CDSet_VendorP.Filter := 'VENDOR_NM LIKE ''' + sName + '''';
         CDSet_VendorP.Filtered := True;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC9030S.Bbt_SaveClick(Sender: TObject);
var
   rv: LongInt;
   TempMark: TBookMark;
begin
   TempMark := CDSet_Vendor.GetBookMark;

   if not (IsBizNoValid) then                     // 사업자 등록번호 체크 함수
      begin
         dbed_BizNo.SelectAll;
         dbed_BizNo.SetFocus;
         exit;
      end;

   ValueAssign;

   {Insert ................................................}

   if InsertFlag = 0 then                         // 조회버튼을 누른후 기존물품코드를 수정후 생성하는 루틴
      begin
         newVendor := dbed_Vendor.Field.AsString;
         newBizNo  := dbed_BizNo.Field.AsString;
         // 기존의 거래처코드, 사업자등록번호 수정여부....
         if (oldVendor = newVendor) and (oldBizNo = newBizNo) then
            begin
               UpdateFlag := 1;
               InsertFlag := 0;
            end
         else
            begin
               InsertFlag := 1;
               UpdateFlag := 0;
            end;
      end;

   // 사업자등록번호 중복여부 체크 함수
   if IsBizNoExist then
      begin
         dbed_BizNo.SelectAll;
         dbed_BizNo.SetFocus;

         exit;
      end;

   if InsertFlag = 1 then
      begin
         if IsVendorDup then
            begin
               InsertFlag := 0;
               Exit;                              // 코드 중복여부 체크 함수
            end;

            // ldVendor
          if IsExistVendorCD(Trim(VENDOR_CD)) then
          begin
             ShowMessage('거래처코드가 존재합니다. 새 코드를 입력하세요');

             if dbed_Vendor.CanFocus then dbed_Vendor.SetFocus;

             Exit;                              // 코드 중복여부 체크 함수
          end;

         ValueAssign;

         rv := ge1_t_04_063(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
                            PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
                            MGT_DEPT_COUNT, MGT_DEPT, OLD_MGT_DEPT, StateFlag);


         if rv <= 0 then
            begin
               showmessage('저장중 에러가 발생했습니다.');
               exit;
            end
         else
            if rv = 1 then
            showmessage('성공적으로 반영되었습니다.');
      end;

   {Update ...........................................................}
   if UpdateFlag = 1 then
      begin
         ValueAssign;
         rv := ge1_t_04_064(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
                            PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
                            MGT_DEPT_COUNT, MGT_DEPT, OLD_MGT_DEPT, StateFlag);

         if rv <= 0 then
            begin
               MessageDlg('저장중 에러가 발생했습니다.!!', mtWarning, [mbOK], 0);
               exit;
            end
         else
            if rv = 1 then
            begin
               MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
            end;
      end;

   CDSet_Vendor.Active := False;
   CDSet_Vendor.Active := True;
   CDSet_Vendor.GotoBookmark(TempMark);
   CDSet_Vendor.FreeBookmark(TempMark);

   InsertFlag := 0;
   UpdateFlag := 1;

   SaveVcdToBill(VENDOR_CD, VENDOR_NM);

end;

procedure TGC9030S.Bbt_appendClick(Sender: TObject);
begin
   CDSet_Vendor.Insert;

   if dbed_Vendor.CanFocus then dbed_Vendor.SetFocus;
   InsertFlag := 1;
   UpdateFlag := 0;
end;

procedure TGC9030S.CDSet_VendorBeforePost(DataSet: TDataSet);
begin
   if DataSet.State in [DsEdit, DsInsert] then
   begin
    if dbchbx_Valid.Checked then
      DataSet.FieldByName('VALID').AsString := 'Y'
    else
      DataSet.FieldByName('VALID').AsString := 'N';

    if dbcbx_VendorClsCd.Checked then
      DataSet.FieldByName('VENDOR_CLS_CD').AsString := 'Y'
    else
      DataSet.FieldByName('VENDOR_CLS_CD').AsString := 'N';
   end;
end;

procedure TGC9030S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_RETURN then
   begin
      if ActiveControl is TDBGrid then
         exit;
      SelectNext(ActiveControl as TWinControl, True, True);
   end;
end;

procedure TGC9030S.DS_VendorDataChange(Sender: TObject; Field: TField);
begin
   oldVendor := dbed_Vendor.Field.AsString;
   oldBizNo  := dbed_BizNo.Field.AsString;

   //2004-07-13 EZ에서 입력한 거래처는 수정.삭제 불가능하게 변경
   Bbt_Delete.Enabled        := (Copy(CDSet_Vendor.FieldByName('VENDOR_CD').AsString, 1, 1) <> 'Z');
   dbchbx_Valid.Checked      := (CDSet_Vendor.FieldByName('VALID').AsString = 'Y');
   dbcbx_VendorClsCd.Checked := (CDSet_Vendor.FieldByName('VENDOR_CLS_CD').AsString = 'Y');
   //Bbt_Save.Visible := (Copy(CDSet_Vendor.FieldByName('VENDOR_CD').AsString,1,1) <> 'Z');

   BitBtn7Click(Sender);
end;

procedure TGC9030S.BitBtn7Click(Sender: TObject);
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

procedure TGC9030S.dtp_SeizureSDteChange(Sender: TObject);
begin
   if Sender = dtp_SeizureSDte then
      dbe_SeizureSDte.Field.AsString := FormatDateTime('yyyyMMdd', dtp_SeizureSDte.Date)
   else
      dbe_SeizureEDte.Field.AsString := FormatDateTime('yyyyMMdd', dtp_SeizureEDte.Date);
end;

procedure TGC9030S.Bbt_DeleteClick(Sender: TObject);
var
   rv: Longint;
begin

   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      ValueAssign;

      rv := ge1_t_04_065(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
         PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
         MGT_DEPT_COUNT, MGT_DEPT, StateFlag);

      if rv <> 1 then
         showmessage('에러가 발생했습니다.')
      else
         begin
            showmessage('성공적으로 삭제되었습니다.');
            CDSet_Vendor.Active := False;
            CDSet_Vendor.Active := True;
            InsertFlag := 0;
            UpdateFlag := 1;
         end;
      DeleteInBill(VENDOR_CD);
   end;
end;

procedure TGC9030S.DeleteInBill(Vcd: String);
begin
   with ADOQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add( 'DELETE FROM GEVNDIFTP                     ');
      Sql.Add( ' WHERE VENDOR_CD = ''' + Trim(Vcd) + ''' ');

      ExecSQL;
   end;
end;

function  TGC9030S.IsExistVendorCD(Vendor_CD: String): Boolean;
begin
   Result := False;

   with ADOQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add( 'SELECT VENDOR_CD                                ');
      Sql.Add( '  FROM GEVNDIFT                                 ');
      Sql.Add( ' WHERE VENDOR_CD = ''' + Trim(Vendor_CD) + '''  ');
      Open;

      if RecordCount > 0 then
      begin
         Result := True;
         exit;
      end;

      Close;
      Sql.Clear;
      Sql.Add( 'SELECT VENDOR_CD                                ');
      Sql.Add( '  FROM GEVNDIFTP                                ');
      Sql.Add( ' WHERE VENDOR_CD = ''' + Trim(Vendor_CD) + '''  ');
      Open;

      if RecordCount > 0 then
      begin
         Result := True;
         exit;
      end;

   end;
end;

procedure TGC9030S.CDSet_VendorNewRecord(DataSet: TDataSet);
begin
   DataSet.FieldByName('VALID').AsString := 'Y';
   DataSet.FieldByName('VENDOR_CLS_CD').AsString := 'N'
end;

procedure TGC9030S.BitBtn3Click(Sender: TObject);
begin
   CDSet_VendorP.Insert;
   if DBEdit1.CanFocus then
      DBEdit1.SetFocus;
end;

procedure TGC9030S.BitBtn5Click(Sender: TObject);
begin
   SaveVcdToBill(Trim(CDSet_VendorP.FieldByName('VENDOR_CD').AsString),
                 Trim(CDSet_VendorP.FieldByName('VENDOR_NM').AsString));

   showmessage('저장되었습니다.');

end;

procedure TGC9030S.RzPageControl1PageChange(Sender: TObject);
begin
   if RzPageControl1.ActivePageIndex = 0 then
      selectData
   else
      selectData_VendorP;
end;

procedure TGC9030S.BitBtn4Click(Sender: TObject);
begin
   if MessageDlg(Format('거래처정보 %s(%s)를 삭제하시겠습니까? ', [Trim(CDSet_VendorP.FieldByName('VENDOR_CD').AsString),
                                                                   Trim(CDSet_VendorP.FieldByName('VENDOR_NM').AsString)]), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      DeleteInBill(Trim(CDSet_VendorP.FieldByName('VENDOR_CD').AsString));
      Showmessage('삭제되었습니다');
      CDSet_VendorP.Active := False;
      CDSet_VendorP.Active := True;
   end;
end;

procedure TGC9030S.rgKbnClick(Sender: TObject);
begin
   selectData;                                    //데이터 재조회
   edtBizNo.SetFocus;
end;

end.
