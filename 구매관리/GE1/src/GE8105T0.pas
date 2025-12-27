//--------------------------------------------------------------------------------//
//  Form Id     : GE81050
//  Description : 거래처 관리
//  Remark      :
//  DATE        : 1999, 6, 3
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8105T0;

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
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   Mask,
   Db,
   DBCtrls,
   ADODB,
   Variants;

type
   TGE8105S0 = class(TForm)
      Panel1: TPanel;
      Bbt_Delete: TBitBtn;
      Bbt_Save: TBitBtn;
      Bbt_append: TBitBtn;
      Bbt_Close: TBitBtn;
      Panel2: TPanel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label21: TLabel;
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
      dbed_Phone1: TDBEdit;
      dbed_Phone2: TDBEdit;
      dbed_Fax1: TDBEdit;
      dbed_Fax2: TDBEdit;
      Label3: TLabel;
      dbed_ZipCode: TDBEdit;
      dbgd_Vendor: TDBGrid;
      bbtChange_unit: TBitBtn;
      dbgd_MgtDept: TDBGrid;
      ed_Go: TEdit;
      sbt_Go: TSpeedButton;
      DS_MgtDept: TDataSource;
      Label4: TLabel;
      sbt_MgtDeptDelete: TSpeedButton;
      Label5: TLabel;
      Label6: TLabel;
      sbt_MgtDeptInsert: TSpeedButton;
      CDSet_Vendor: TADOQuery;
      CDSet_Cloned: TADOQuery;
      DS_Vendor: TDataSource;
      CDSet_IsBizNoExist: TADOQuery;
      CDSet_MgtDept: TADOQuery;
      CDSet_MgtDeptMANA_DEPT_CD: TStringField;
      CDSet_MgtDeptVENDOR_CD: TStringField;
      CDSet_MgtDeptStateFlag: TStringField;
      CDSet_MgtDept1LuMgtDeptNm: TStringField;
      CDSet_MgtDeptOLD_MANA_DEPT_CD: TStringField;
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
      rgKbn: TRadioGroup;
      spb3: TSpeedButton;
      CDS_Vend: TADOQuery;
      Bbt_Excel: TBitBtn;
      CDS_Temp: TADOQuery;
    dbchbx_Valid: TCheckBox;
    dbcbx_VendorClsCd: TCheckBox;
      procedure Bbt_CloseClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure Bbt_DeleteClick(Sender: TObject);
      procedure Bbt_appendClick(Sender: TObject);
      procedure bbtChange_unitClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure ed_GoKeyPress(Sender: TObject; var Key: Char);
      procedure sbt_GoClick(Sender: TObject);
      procedure dbgd_MgtDeptColExit(Sender: TObject);
      procedure Bbt_SaveClick(Sender: TObject);
      procedure CDSet_MgtDept1AfterEdit(DataSet: TDataSet);
      procedure sbt_MgtDeptDeleteClick(Sender: TObject);
      procedure dbgd_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet_MgtDept1NewRecord(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet_MgtDept1BeforeDelete(DataSet: TDataSet);
      procedure FormActivate(Sender: TObject);
      procedure sbt_MgtDeptInsertClick(Sender: TObject);
      procedure DS_VendorDataChange(Sender: TObject; Field: TField);
      procedure CDSet_MgtDeptNewRecord(DataSet: TDataSet);
      procedure CDSet_MgtDeptBeforeDelete(DataSet: TDataSet);
      procedure CDSet_MgtDeptAfterEdit(DataSet: TDataSet);
      procedure rgKbnClick(Sender: TObject);
      procedure spb3Click(Sender: TObject);
      procedure dbed_VendorExit(Sender: TObject);
      procedure Bbt_ExcelClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
    procedure CDSet_VendorBeforePost(DataSet: TDataSet);
   private
      { Private declarations }

      VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
         PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
         MGT_DEPT_COUNT: string;
      MGT_DEPT, OLD_MGT_DEPT, StateFlag: Variant; //2004-07-08

      UpdateFlag, InsertFlag: Integer;
      oldVendor, newVendor, oldBizNo, newBizNo: string;

      procedure ValueAssign;
      function IsMgtDeptDup: Boolean;
      function IsBizNoValid: Boolean;
      function IsBizNoExist: Boolean;
      function IsVendorDup: Boolean;

      procedure selectData;                       //LCN

   public
      { Public declarations }

   end;

var
   GE8105S0: TGE8105S0;

implementation

uses DBT0,
   DBT1,
   GeFunc,
   GegValue,
   Main,
   ge1_t_04_c,
   GEWait,
   GECommon,
   GE8112T0,
   GE8207T0;

{$R *.DFM}

procedure TGE8105S0.selectData;                   //LCN
var
   lsQuery: string;
begin
   try
      ShowWait(4);
      Application.ProcessMessages;

      if Trim(ed_Go.Text) = '' then
         CDSet_Vendor.Filtered := False;

      CDSet_Vendor.Filter := '';

      lsQuery := '';
      with CDSet_Vendor do
         begin
            Active := False;
            SQL.Clear;
            SQL.Text := '        SELECT VENDOR_CD            ,    '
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
                      + '  from  GEVNDIFT                         ' ;
//                      + ' Where  (ISNULL(RTRIM(VALID),''N'') = ''Y'' or ISNULL(RTRIM(VALID),NULL) is null)     ';
// 2006-04-20 관리계 이주희씨 요구사항 (유효여부 상관없이 조회 가능하게....(김준열)
{
                    SQL.Text := ' select VENDOR_CD,                           '
                       + '        VENDOR_NM,                           '
                       + '        REG_DEPT_CD,                         '
                       + '        REG_USR,                             '
               + '        REGDTE,                              '
               + '        ISNULL(RTRIM(VALID),''N'') VALID,    '
               + '        BIZSNO,                              '
               + '        PRESI,                               '
               + '        ADDR,                                '
               + '        ZIPCODE,                             '
               + '        PHONE1,                              '
               + '        PHONE2,                              '
               + '        FAX1,                                '
               + '        FAX2,                                '
               + '        BIZ_CLS,                             '
               + '        BIZ_TYPE,                            '
               + '        EMAIL,                               '
               + '        ISNULL(RTRIM(VENDOR_CLS_CD),''N'')  VENDOR_CLS_CD     '
               + '  from  GEVNDIFT                             '
               + ' Where  (ISNULL(RTRIM(VALID),''N'') = ''Y'' or ISNULL(RTRIM(VALID),NULL) is null)     ';
}
            if rgKbn.ItemIndex = 0 then
               SQL.Text := SQL.Text + ' order by VENDOR_CD  '
            else
               if rgKbn.ItemIndex = 1 then
               SQL.Text := SQL.Text + ' order by VENDOR_NM  '
            else
               if rgKbn.ItemIndex = 2 then
               SQL.Text := SQL.Text + ' order by BIZSNO  '
            else
               if rgKbn.ItemIndex = 3 then
               SQL.Text := SQL.Text + ' order by PRESI  ';

            Active := True;
         end;
   finally
      HideWait;
   end;
end;

function TGE8105S0.IsBizNoExist: Boolean;
begin
   Result := False;
   with CDSet_IsBizNoExist do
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

function TGE8105S0.IsMgtDeptDup: Boolean;
var
   sMgtDept, MANA_DEPT_CD: string;
begin
   {
     Result := False;
     if CDSet_MgtDept.State = dsBrowse then exit;
     if not(CDSet_MgtDept.Active) then exit;
     if (dbgd_MgtDept.Fields[0].Text = '') then exit;

     with CDSet_MgtDept do
     begin
       sMgtDept := dbgd_MgtDept.Fields[0].Text;
       CDSet_Cloned.CloneCursor(CDSet_MgtDept, False);
       if CDSet_Cloned.Locate('MANA_DEPT_CD', sMgtDept,[loCaseInsensitive]) then
       begin
         ShowMessage('관리부서가 이미 존재합니다.!!');
         Cancel;
         PostMessage(dbgd_MgtDept.Handle, WM_KEYDOWN, VK_HOME,0);
         Result := True;
         exit;
       end
       else Result := False;
     end;
   }
end;

function TGE8105S0.IsBizNoValid: Boolean;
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

function TGE8105S0.IsVendorDup: Boolean;
var
   sVendor, VENDOR_CD: string;
begin
   Result := False;
   {
     if CDSet_Vendor.State = dsBrowse then exit;
     if not(CDSet_Vendor.Active) then exit;
     if (dbed_Vendor.Field.AsString = '') then exit;

     with CDSet_Vendor do
     begin

       sVendor := dbed_Vendor.Field.AsString;
       CDSet_Cloned.Clone(CDSet_Vendor);
       if CDSet_Cloned.Locate('VENDOR_CD', sVendor,[]) then
       begin
         ShowMessage('거래처가 이미 존재합니다.!!');
         Cancel;
         PostMessage(dbgd_Vendor.Handle, WM_KEYDOWN, VK_HOME,0);
         Result := True;
         exit;
       end
       else Result := False;
     end;
   }

     // 거래처코드 조회
   with CDS_Vend do
      begin
         Active := False;
         //ge0_d_01.sql gev_sel_GEVNDIFT_01:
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
      end;                                        // cds_vend end
end;

procedure TGE8105S0.ValueAssign;
var
   i: Integer;
begin
   VENDOR_CD := dbed_Vendor.Field.AsString;
   CHA_DTETM := FormatDateTime('YYYY-MM-DD HH:nn:SS', now);
   VENDOR_NM := dbed_VendorNm.Field.AsString;
   REG_DEPT_CD := GetDept(s_UserId);
   REG_USR := s_UserId;
   REGDTE := DateToStr(Date);

    if dbchbx_Valid.Checked then
      VALID := 'Y'
    else
      VALID := 'N';

    if dbcbx_VendorClsCd.Checked then
      VENDOR_CLS_CD :=  'Y'
    else
      VENDOR_CLS_CD :=  'N';


   //VALID := dbchbx_Valid.Field.AsString;
   BIZSNO := dbed_BizNo.Field.AsString;
   PRESI := dbed_Presi.Field.AsString;
   ADDR := dbed_Addr.Field.AsString;
   ZIPCODE := dbed_ZipCode.Field.AsString;
   PHONE1 := dbed_Phone1.Field.AsString;
   PHONE2 := dbed_Phone2.Field.AsString;
   FAX1 := dbed_Fax1.Field.AsString;
   FAX2 := dbed_Fax2.Field.AsString;
   BIZ_CLS := dbed_BizCls.Field.AsString;
   BIZ_TYPE := dbed_BizType.Field.AsString;
   EMAIL := dbed_Email.Field.AsString;
   //VENDOR_CLS_CD := dbcbx_VendorClsCd.Field.AsString;

   with CDSet_MgtDept do
      begin

         MGT_DEPT_COUNT := IntToStr(RecordCount); // 0 이면 관리부서별 거래처테이블 no touch.
         MGT_DEPT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         OLD_MGT_DEPT := VarArrayCreate([0, RecordCount - 1], VarOleStr); //2004-07-08
         StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         First;
         i := 0;
         while not EOF do
            begin
               MGT_DEPT[i] := FieldByName('MANA_DEPT_CD').AsString;
               OLD_MGT_DEPT[i] := FieldByName('OLD_MANA_DEPT_CD').AsString;
               StateFlag[i] := FieldByName('StateFlag').AsString;
               Next;
               inc(i);
            end;

      end;
end;

procedure TGE8105S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet_Vendor.Close;
   CDSet_IsBizNoExist.Close;
   CDSet_MgtDept.Close;
   //   DM1.CDSet_Dept.Active := False; // lookupcombobox 용

   Action := caFree;

end;

procedure TGE8105S0.Bbt_DeleteClick(Sender: TObject);
var
   rv: Longint;
begin

   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
         ValueAssign;
         if s_UserId = gsAdmin then
            begin
               rv := ge1_t_04_066(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
                  PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
                  MGT_DEPT_COUNT, MGT_DEPT, StateFlag);
            end
         else
            begin
               rv := ge1_t_04_065(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
                  PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
                  MGT_DEPT_COUNT, MGT_DEPT, StateFlag);
            end;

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
      end;

end;

procedure TGE8105S0.Bbt_appendClick(Sender: TObject);
begin
   // 추가 버튼을 선택 시 작업 한다.
   CDSet_Vendor.Insert;

   InsertFlag := 1;
   UpdateFlag := 0;
end;

procedure TGE8105S0.bbtChange_unitClick(Sender: TObject);
begin
   if (GE8112S0 = nil) then
      Application.CreateForm(TGE8112S0, GE8112S0)
   else
      BringWindowToTop(GE8112S0.Handle);
end;

procedure TGE8105S0.FormCreate(Sender: TObject);
begin
   selectData;                                    //거래처코드조회
   DM1.CDSet_Dept.Active := False;                // lookupcombobox 용
   DM1.CDSet_Dept.Active := True;

   UpdateFlag := 1;
   InsertFlag := 0;
end;

procedure TGE8105S0.Bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8105S0.ed_GoKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      begin
         sbt_GoClick(sbt_Go);
      end;
end;

procedure TGE8105S0.sbt_GoClick(Sender: TObject);
var
   bExists: Boolean;
   filter_txt: string;
begin
   if ed_Go.Text = '' then
      begin
         MessageDlg('조회값을 입력하십시요.!!', mtWarning, [mbOK], 0);
         Exit;
      end;
   CDSet_Vendor.Filtered := False;
   CDSet_Vendor.Filter := '';
   CDSet_Vendor.Filtered := True;

   CDSet_Vendor.Filtered := False;
   { DONE : 2008-11-28 대표자명 조회 추가 }
   case rgKbn.ItemIndex of
      0: filter_txt := 'VENDOR_CD LIKE ''';
      1: filter_txt := 'VENDOR_NM LIKE ''%';
      2: filter_txt := 'BIZSNO LIKE ''';
      3: filter_txt := 'PRESI LIKE ''%';
   end;

   CDSet_Vendor.Filter := filter_txt + uppercase(ed_Go.Text) + '%'' ';
   CDSet_Vendor.Filtered := True;

   if rgKbn.ItemIndex = 0 then
     bExists := CDSet_Vendor.Locate('VENDOR_CD', ed_Go.Text,[loPartialKey])
   else if rgKbn.ItemIndex = 1 then
     bExists := CDSet_Vendor.Locate('VENDOR_NM', ed_Go.Text,[loPartialKey])
   else if rgKbn.ItemIndex = 2 then
     bExists := CDSet_Vendor.Locate('BIZSNO', ed_Go.Text,[loPartialKey])
   else if rgKbn.ItemIndex = 3 then
     bExists := CDSet_Vendor.Locate('PRESI', ed_Go.Text,[loPartialKey]);

   if not (bExists) then
      begin
         ShowMessage(ed_Go.Text + ' 이란 거래처가 존재하지 않습니다.');
         ed_Go.SelectAll;
         ed_Go.SetFocus;
      end;
end;

procedure TGE8105S0.dbgd_MgtDeptColExit(Sender: TObject);
begin
   if dbgd_MgtDept.SelectedIndex = 0 then
      begin
         if IsMgtDeptDup then
            exit;
         PostMessage(dbgd_MgtDept.Handle, WM_KEYDOWN, VK_TAB, 0);
      end;

end;

procedure TGE8105S0.Bbt_SaveClick(Sender: TObject);
var
   rv: LongInt;
   TempMark: TBookMark;
begin
   TempMark := CDSet_Vendor.GetBookMark;

   if CDSet_MgtDept.State in [dsEdit, dsInsert] then
      CDSet_MgtDept.Post;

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
         newBizNo := dbed_BizNo.Field.AsString;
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

         ValueAssign;

         rv := ge1_t_04_063(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR, REGDTE, VALID, BIZSNO,
            PRESI, ADDR, ZIPCODE, PHONE1, PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD,
            MGT_DEPT_COUNT, MGT_DEPT, OLD_MGT_DEPT, StateFlag);
         //     RpcCallNoError(Upd, rv, 'ge1_t_04_063', RpcErrorMsg);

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

         //     RpcCallNoError(Upd, rv, 'ge1_t_04_064', RpcErrorMsg);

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

end;

procedure TGE8105S0.CDSet_MgtDept1AfterEdit(DataSet: TDataSet);
begin
   with CDSet_MgtDept do
      begin
         if FieldByName('StateFlag').Value <> 'I' then
            FieldByName('StateFlag').Value := 'E';
      end;

end;

procedure TGE8105S0.sbt_MgtDeptDeleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin

   if (CDSet_MgtDept.RecordCount = 0) then
      Exit;
   if MessageDlg('관리부서를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   if CDSet_MgtDept.FieldByName('StateFlag').AsString <> 'I' then
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := DM0.ADOConnection1;
         llRc := begin_work(lQuery);
         try

            lQuery.SQL.Clear;
            lQuery.SQL.Text := ' delete                                                                 '
               + '   from GEMDVNDT                                                        '
               + '  where MANA_DEPT_CD   = ''' + CDSet_MgtDept.FieldByName('OLD_MANA_DEPT_CD').AsString + ''''
               + '    and VENDOR_CD      = ''' + CDSet_MgtDept.FieldByName('VENDOR_CD').AsString + '''';
            lQuery.ExecSQL;

         except
            on E: Exception do
               begin
                  llRc := rollback_work(lQuery);
                  ShowMessage('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
                  lQuery.Destroy;
                  Exit;
               end;
         end;
         llRc := commit_work(lQuery);
         lQuery.Destroy;
      end;

   CDSet_MgtDept.Delete;

   MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGE8105S0.dbgd_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      begin
         SendMessage(dbgd_MgtDept.Handle, WM_KEYDOWN, VK_TAB, 0);
      end;

end;

procedure TGE8105S0.CDSet_MgtDept1NewRecord(DataSet: TDataSet);
begin
   CDSet_MgtDept.Edit;
   CDSet_MgtDept.FieldByName('VENDOR_CD').Value := dbed_Vendor.Field.AsString;
   CDSet_MgtDept.FieldByName('StateFlag').Value := 'I';

end;

procedure TGE8105S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      begin
         if ActiveControl is TDBGrid then
            exit;
         SelectNext(ActiveControl as TWinControl, True, True);
      end;

end;

procedure TGE8105S0.CDSet_MgtDept1BeforeDelete(DataSet: TDataSet);
begin
   CDSet_MgtDept.Edit;
   CDSet_MgtDept.FieldByName('VENDOR_CD').Value := dbed_Vendor.Field.AsString;
end;

procedure TGE8105S0.FormActivate(Sender: TObject);
var
   sDept: string;
   i: Integer;
begin
   sDept := GetDept(s_UserId);
   {  if (sDept = 'PU') or (sDept = 'AC') then  // 구매과, 경리과
     begin
       for i := 0 to(ComponentCount -1 ) do
       begin
         if (Components[i] is TDBEdit) then
             TDBEdit(Components[i]).ReadOnly := False;
         if (Components[i] is TDBCheckbox) then
             TDBCheckbox(Components[i]).ReadOnly := False;
       end;
       sbt_MgtDeptInsert.Visible := False;
     end
     else
     begin
       for i := 0 to(ComponentCount -1 ) do
       begin
         if (Components[i] is TDBEdit) then
             TDBEdit(Components[i]).ReadOnly := True;
         if (Components[i] is TDBCheckbox) then
             TDBCheckbox(Components[i]).ReadOnly := True;
       end;
       sbt_MgtDeptInsert.Visible := True;

    end; }
end;

procedure TGE8105S0.sbt_MgtDeptInsertClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := DM0.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSet_MgtDept do
         begin
            if State in [dsEdit, dsInsert] then
               Post;

            DisableControls;
            First;

            while not EOF do
               begin
                  lQuery.SQL.Clear;

                  if CDSet_MgtDept.FieldByName('StateFlag').AsString = 'I' then
                     begin
                        lQuery.SQL.Text := ' insert into GEMDVNDT(MANA_DEPT_CD                                   '
                           + '                     , VENDOR_CD                                     '
                           + '                      )                                              '
                           + '              values (                                               '
                           + '                      rtrim(''' + FieldByName('MANA_DEPT_CD').AsString + ''')'
                           + '                     ,rtrim(''' + FieldByName('VENDOR_CD').AsString + ''')'
                           + '                      )                                              ';
                        lQuery.ExecSQL;

                     end
                  else
                     if CDSet_MgtDept.FieldByName('StateFlag').AsString = 'E' then
                     begin
                        lQuery.SQL.Text := ' update GEMDVNDT                                                                   '
                           + '    set  MANA_DEPT_CD = rtrim(''' + FieldByName('MANA_DEPT_CD').AsString + ''') '
                           + '        ,VENDOR_CD    = rtrim(''' + FieldByName('VENDOR_CD').AsString + ''') '
                           + '  where  MANA_DEPT_CD = rtrim(''' + FieldByName('OLD_MANA_DEPT_CD').AsString + ''') '
                           + '    and  VENDOR_CD    = rtrim(''' + FieldByName('VENDOR_CD').AsString + ''') ';
                        lQuery.ExecSQL;
                     end;

                  Next;
               end;
         end;
   except
      on E: Exception do
         begin
            llRc := rollback_work(lQuery);
            ShowMessage('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
            lQuery.Destroy;
            CDSet_MgtDept.EnableControls;
            Exit;
         end;
   end;
   CDSet_MgtDept.EnableControls;
   llRc := commit_work(lQuery);
   CDSet_MgtDept.Refresh;
   lQuery.Destroy;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGE8105S0.DS_VendorDataChange(Sender: TObject; Field: TField);
var
   lsVendor: string;
begin
   lsVendor := '';
   if CDSet_Vendor.FieldByName('VENDOR_CD').Value <> Null then
      lsVendor := CDSet_Vendor.FieldByName('VENDOR_CD').Value;

   // 관리부서
   with CDSet_MgtDept do
      begin
         Active := False;
         SQL.Clear;
         SQL.Text := ' select MANA_DEPT_CD  ,                   '
            + '        VENDOR_CD     ,                   '
            + '        MANA_DEPT_CD   OLD_MANA_DEPT_CD , '
            + '        ''''  StateFlag                   '
            + '   from GEMDVNDT                          '
            + '  Where VENDOR_CD= ''' + lsVendor + '''';

         Active := True;
      end;

   oldVendor := dbed_Vendor.Field.AsString;
   oldBizNo := dbed_BizNo.Field.AsString;

   //2004-07-13 EZ에서 입력한 거래처는 수정.삭제 불가능하게 변경
   Bbt_Delete.Enabled := (Copy(CDSet_Vendor.FieldByName('VENDOR_CD').AsString, 1, 1) <> 'Z');
   dbchbx_Valid.Checked := (CDSet_Vendor.FieldByName('VALID').AsString = 'Y');
   dbcbx_VendorClsCd.Checked := (CDSet_Vendor.FieldByName('VENDOR_CLS_CD').AsString = 'Y');
   //Bbt_Save.Visible := (Copy(CDSet_Vendor.FieldByName('VENDOR_CD').AsString,1,1) <> 'Z');
end;

procedure TGE8105S0.CDSet_MgtDeptNewRecord(DataSet: TDataSet);
begin
   CDSet_MgtDept.Edit;
   CDSet_MgtDept.FieldByName('VENDOR_CD').Value := dbed_Vendor.Field.AsString;
   CDSet_MgtDept.FieldByName('StateFlag').Value := 'I';
end;

procedure TGE8105S0.CDSet_MgtDeptBeforeDelete(DataSet: TDataSet);
begin
   CDSet_MgtDept.Edit;
   CDSet_MgtDept.FieldByName('VENDOR_CD').Value := dbed_Vendor.Field.AsString;
end;

procedure TGE8105S0.CDSet_MgtDeptAfterEdit(DataSet: TDataSet);
begin
   with CDSet_MgtDept do
      begin
         if FieldByName('StateFlag').Value <> 'I' then
            FieldByName('StateFlag').Value := 'E';
      end;

end;

procedure TGE8105S0.rgKbnClick(Sender: TObject);
begin
   selectData;                                    //데이터 재조회
//   sbt_GoClick(Sender);
   ed_Go.SetFocus;
end;

procedure TGE8105S0.spb3Click(Sender: TObject);
var
   bExists: Boolean;
begin
   {
     if CDSet_Vendor.State <> dsInsert then
     begin
       MessageDlg('입력상태가 아닙니다' + #13 + '입력상태에서만 조회 가능합니다' + #13#13 +
                  '추가버튼을 누르시면 입력상태가 됩니다', mtInformation, [mbOK], 0);
       Exit;
     end;
   }
   Application.CreateForm(TGE8207S0, GE8207S0);
   GE8207S0.visible := False;
   GE8207S0.ShowModal;
   GE8207S0.visible := True;
   dbed_Vendor.Text := GE8207S0.sVenCd;
   //  edVendor_nm.Text := GE8207S0.sVenNm;

   GE8207S0.Free;

   bExists := CDSet_Vendor.Locate('VENDOR_CD', dbed_Vendor.Text, [loPartialKey]);

   if not bExists then
      MessageDlg('거래처 코드 [' + dbed_Vendor.Text + '] 는 없는 코드입니다', mtInformation, [mbOK], 0);
end;

procedure TGE8105S0.dbed_VendorExit(Sender: TObject);
begin
   {
     if CDSet_Vendor.State <> dsInsert then
       Exit;

     if Trim(dbed_Vendor.Text) = '' then
       Exit;

     if InsertFlag = 1 then
       Exit;

     // 거래처코드 조회
     with CDS_Vend do
     begin
       Active := False;
       //ge0_d_01.sql gev_sel_GEVNDIFT_01:
       SQL.Clear;
       SQL.Text := ' select VENDOR_CD,               '
                 + '        VENDOR_NM,               '
                 + '        REG_DEPT_CD,             '
                 + '        REG_USR,                 '
                 + '        REGDTE,                  '
                 + '        VALID,                   '
                 + '        BIZSNO,                  '
                 + '        PRESI,                   '
                 + '        ADDR,                    '
                 + '        ZIPCODE,                 '
                 + '        PHONE1,                  '
                 + '        PHONE2,                  '
                 + '        FAX1,                    '
                 + '        FAX2,                    '
                 + '        BIZ_CLS,                 '
                 + '        BIZ_TYPE,                '
                 + '        EMAIL,                   '
                 + '        VENDOR_CLS_CD,           '
                 + '        CHK1_YN,                 '
                 + '        CHK2_YN,                 '
                 + '        ACCNO,                   '
                 + '        BNK_CD,                  '
                 + '        SVG_OWNR,                '
                 + '        OLD_VENDOR_CD            '
                 + '   from GEVNDIFT                 '
                 + '  where VENDOR_CD = :I_VENDOR_CD ';

       parameters.ParamByName('I_VENDOR_CD').Value := dbed_Vendor.Text;
       Active := True;

       if RecordCount <> 0 then begin
         if (FieldByName('VALID').AsString = 'N') or
            (FieldByName('VENDOR_CLS_CD').AsString = 'Y') then
         begin
           ShowMessage('이 거래처코드는 중지, 변경 되었습니다.!!');
           dbed_Vendor.Clear;
         end
         else
           dbed_VendorNm.Text := FieldByName('VENDOR_NM').AsString;
       end
       else
       begin
         ShowMessage('입력 하신 거래처코드에 자료가 존재하지 않습니다!!');
         dbed_VendorNm.Clear;
         dbed_Vendor.SetFocus;
       end;
     end; // cds_vend end
   }
end;

procedure TGE8105S0.Bbt_ExcelClick(Sender: TObject);
begin
   with CDS_Temp do
      begin
         Active := False;
         Close;
         SQL.Clear;
         Sql.Add('select VENDOR_CD 코드,');
         Sql.Add('       VENDOR_NM 거래처명,');
         Sql.Add('       BIZSNO    사업자등록번호,');
         Sql.Add('       PRESI     대표자');
         Sql.Add('  from GEVNDIFT');
         Sql.Add(' Where (VALID = ''Y'' or VALID is null)');

         if rgKbn.ItemIndex = 0 then
            SQL.Text := SQL.Text + ' order by VENDOR_CD  '
         else if rgKbn.ItemIndex = 1 then
            SQL.Text := SQL.Text + ' order by VENDOR_NM  '
         else if rgKbn.ItemIndex = 2 then
            SQL.Text := SQL.Text + ' order by BIZSNO  '
         else if rgKbn.ItemIndex = 3 then
            SQL.Text := SQL.Text + ' order by PRESI  ';

         Active := True;

         if CDS_Temp.RecordCount > 0 then
            QryToExcel(CDS_Temp, 1, '');
      end;
end;

procedure TGE8105S0.FormDestroy(Sender: TObject);
begin
   GE8105S0 := nil;
end;

procedure TGE8105S0.CDSet_VendorBeforePost(DataSet: TDataSet);
begin
   if DataSet.State in [DsEdit,DsInsert] then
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

end.
