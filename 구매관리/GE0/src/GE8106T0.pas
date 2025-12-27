//--------------------------------------------------------------------------------//
//  Form Id     : GE81060
//  Description : 제조회사 관리
//  Remark      :
//  DATE        : 1999, 6, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8106T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db, DBCtrls,
          ADODB,Variants;

type
  TGE8106S0 = class(TForm)
    Panel1: TPanel;
    bt_Delete: TBitBtn;
    bt_Save: TBitBtn;
    bt_append: TBitBtn;
    Bbt_Close: TBitBtn;
    Panel2: TPanel;
    dbgd_Maker: TDBGrid;
    bbtChange_unit: TBitBtn;
    Label4: TLabel;
    ed_Go: TEdit;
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
    Label3: TLabel;
    sbt_MgtDeptDelete: TSpeedButton;
    dbed_Maker: TDBEdit;
    dbed_MakerNm: TDBEdit;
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
    dbed_ZipCode: TDBEdit;
    dbgd_MgtDept: TDBGrid;
    EP_Maker: TEnteraProvider;
    DS_Maker: TDataSource;
    Label2: TLabel;
    dbchbx_NatYN: TDBCheckBox;
    DS_MgtDept: TDataSource;
    EP_MgtDept: TEnteraProvider;
    sbt_Go: TSpeedButton;
    CDSet_Maker: TADOQuery;
    CDSet_MakerMAKER_CD: TStringField;
    CDSet_MakerMAKER_NM: TStringField;
    CDSet_MakerNAT_YN: TStringField;
    CDSet_MakerBIZNO: TStringField;
    CDSet_MakerPRESI: TStringField;
    CDSet_MakerZIPCODE: TStringField;
    CDSet_MakerADDR: TStringField;
    CDSet_MakerEMAIL: TStringField;
    CDSet_MakerPHONE1: TStringField;
    CDSet_MakerPHONE2: TStringField;
    CDSet_MakerFAX1: TStringField;
    CDSet_MakerFAX2: TStringField;
    CDSet_MakerBIZ_CLS: TStringField;
    CDSet_MakerBIZ_TYPE: TStringField;
    CDSet_MakerID: TStringField;
    CDSet_MakerUSER_DATE: TStringField;
    CDSet_Cloned: TADOQuery;
    CDSet_IsBizNoExist: TADOQuery;
    CDSet_MgtDept: TADOQuery;
    CDSet_MgtDeptMGT_DEPT_CD: TStringField;
    CDSet_MgtDeptMAKER_CD: TStringField;
    CDSet_MgtDeptOLD_MGT_DEPT_CD: TStringField;
    CDSet_MgtDeptStateFlag: TStringField;
    CDSet_MgtDeptLuDeptNm: TStringField;
    procedure Bbt_CloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbgd_MakerTitleClick(Column: TColumn);
    procedure bt_SaveClick(Sender: TObject);
    procedure bt_DeleteClick(Sender: TObject);
    procedure bt_appendClick(Sender: TObject);
    procedure bbtChange_unitClick(Sender: TObject);
    procedure dbgd_MgtDeptColExit(Sender: TObject);
    procedure dbgd_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sbt_MgtDeptDeleteClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DS_MakerDataChange(Sender: TObject; Field: TField);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_GoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ClientDataSet1AfterEdit(DataSet: TDataSet);
    procedure ClientDataSet1BeforeDelete(DataSet: TDataSet);
    procedure ClientDataSet1NewRecord(DataSet: TDataSet);
    procedure ClientDataSet1ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure CDSet_MgtDeptAfterEdit(DataSet: TDataSet);
    procedure CDSet_MgtDeptBeforeDelete(DataSet: TDataSet);
    procedure CDSet_MgtDeptNewRecord(DataSet: TDataSet);
    procedure CDSet_MgtDeptReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure sbt_GoClick(Sender: TObject);
  private
    MAKER_CD, MAKER_NM, NAT_YN, BIZNO, PRESI, ADDR, ZIPCODE, PHONE1,PHONE2,
    FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, ID, USER_DATE, MGT_DEPT_COUNT  : String;
    MGT_DEPT, StateFlag : Variant;

    UpdateFlag, InsertFlag : Integer;
    oldMaker, newMaker, oldBizNo, newBizNo : String;

    procedure ValueAssign;
    function  IsMgtDeptDup: Boolean;
    function  IsBizNoValid :Boolean;
    function  IsBizNoExist :Boolean;
    function  IsMakerDup: Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE8106S0: TGE8106S0;

implementation

uses DBT2,DBT0,ge1_t_04_c,GeFunc,GEWait,GeCommon,DBT1, GE8111T0;

{$R *.DFM}

function TGE8106S0.IsBizNoExist :Boolean;
begin
  Result := False;
  with CDSet_IsBizNoExist do
  begin
    Close;
    Parameters.ParamByName('I_BIZNO').Value := dbed_BizNo.Text;
    Open;
    if RecordCount >= 1 then
    begin
      MessageDlg('이미 존재하는 사업자 등록번호입니다.!!', mtWarning, [mbOK],0);
      Result := True;
    end else Result := False;
  end;
end;

function TGE8106S0.IsMgtDeptDup: Boolean;
var
  sMgtDept, MGT_DEPT_CD : String;
begin
  Result := False;
  if CDSet_MgtDept.State = dsBrowse then exit;
  if not(CDSet_MgtDept.Active) then exit;
  if (dbgd_MgtDept.Fields[0].Text = '') then exit;

  with CDSet_MgtDept do
  begin
    sMgtDept := dbgd_MgtDept.Fields[0].Text;
    CDSet_Cloned.Clone(CDSet_MgtDept);
    if CDSet_Cloned.Locate('MGT_DEPT_CD', sMgtDept,[loCaseInsensitive]) then
    begin
      ShowMessage('관리부서가 이미 존재합니다.!!');
      Cancel;
      PostMessage(dbgd_MgtDept.Handle, WM_KEYDOWN, VK_HOME,0);
      Result := True;
      exit;
    end else Result := False;
  end;
end;

function TGE8106S0.IsBizNoValid :Boolean;
var
   i_Bizs_No : array[1..10] of Byte;
   r_Bizs_No : array[1..9]  of Byte;
   i, aSum, cSum, ccSum, dSum, aMok : Integer;

   bSum : Real;
begin
   if dbed_BizNo.Field.AsString = '' then exit;
   for i := 1 to 10 do
     i_Bizs_No[i] := StrToInt(dbed_BizNo.Field.AsString[i]);

   r_Bizs_No[1]  := i_Bizs_No[1]  * 1;
   r_Bizs_No[2]  := i_Bizs_No[2]  * 3;
   r_Bizs_No[3]  := i_Bizs_No[3]  * 7;
   r_Bizs_No[4]  := i_Bizs_No[4]  * 1;
   r_Bizs_No[5]  := i_Bizs_No[5]  * 3;
   r_Bizs_No[6]  := i_Bizs_No[6]  * 7;
   r_Bizs_No[7]  := i_Bizs_No[7]  * 1;
   r_Bizs_No[8]  := i_Bizs_No[8]  * 3;
   r_Bizs_No[9]  := i_Bizs_No[9]  * 5;

   aSum  := 0;
   for i := 1 to 9 do
       aSum := aSum + r_Bizs_No[i];

   aMok  := aSum mod 10;
   bSum  := (i_Bizs_No[9] * 5) / 10;

   cSum  := aMok + trunc(bSum);
   if cSum > 10 then
      ccSum := cSum - 10
   else
      ccSum := cSum;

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

function TGE8106S0.IsMakerDup: Boolean;
var
  sMaker, MAKER_CD : String;
begin
  Result := False;
  if CDSet_Maker.State = dsBrowse then exit;
  if not(CDSet_Maker.Active) then exit;
  if (dbed_Maker.Field.AsString = '') then exit;

  with CDSet_Maker do
  begin
    sMaker := dbed_Maker.Field.AsString ;
    CDSet_Cloned.Clone(CDSet_Maker);
    if CDSet_Cloned.Locate('MAKER_CD', sMaker,[]) then
    begin
      ShowMessage('거래처가 이미 존재합니다.!!');
      Cancel;
      PostMessage(dbgd_Maker.Handle, WM_KEYDOWN, VK_HOME,0);
      Result := True;
      exit;
    end
    else Result := False;
  end;
end;

procedure TGE8106S0.ValueAssign;
var i : Integer;
begin
   MAKER_CD        := dbed_Maker.Field.AsString;
   MAKER_NM        := dbed_MakerNm.Field.AsString;
   ID              := s_UserId;
   USER_DATE       := DateToStr(Date);
   NAT_YN          := dbchbx_NatYN.Field.AsString;
   BIZNO           := dbed_BizNo.Field.AsString;
   PRESI           := dbed_Presi.Field.AsString;
   ADDR            := dbed_Addr.Field.AsString;
   ZIPCODE         := dbed_ZipCode.Field.AsString;
   PHONE1          := dbed_Phone1.Field.AsString;
   PHONE2          := dbed_Phone2.Field.AsString;
   FAX1            := dbed_Fax1.Field.AsString;
   FAX2            := dbed_Fax2.Field.AsString;
   BIZ_CLS         := dbed_BizCls.Field.AsString;
   BIZ_TYPE        := dbed_BizType.Field.AsString;
   EMAIL           := dbed_Email.Field.AsString;

  with CDSet_MgtDept do
  begin

    MGT_DEPT_COUNT := IntToStr(RecordCount);   // 0 이면 관리부서별 거래처테이블 no touch.
    MGT_DEPT       := VarArrayCreate([0, RecordCount -1], VarOleStr);
    StateFlag      := VarArrayCreate([0, RecordCount -1], VarOleStr);
    First;
    i := 0;
    while not EOF do
    begin
      MGT_DEPT[i]   := FieldByName('MGT_DEPT_CD').AsString;
      StateFlag[i]  := FieldByName('StateFlag').AsString;
      Next;
      inc(i);
    end;
  end;
end;

procedure TGE8106S0.Bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGE8106S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet_IsBizNoExist.Close;
   CDSet_Maker.Close;
   CDSet_MgtDept.Close;
   DM1.CDSet_Dept.Active := False; // lookupcombobox 용

   Release;
   GE8106S0 := nil;
end;

procedure TGE8106S0.dbgd_MakerTitleClick(Column: TColumn);
begin
//   CDSet_Maker.IndexFieldNames := Column.FieldName;
end;

procedure TGE8106S0.bt_SaveClick(Sender: TObject);
var rv : LongInt;
    TempMark : TBookMark;
begin
   TempMark := CDSet_Maker.GetBookMark;
   if CDSet_MgtDept.State in [dsEdit, dsInsert] then CDSet_MgtDept.Post;

   ValueAssign;
   {Insert ................................................}
   if InsertFlag = 0 then  // 조회버튼을 누른후 기존물품코드를 수정후 생성하는 루틴
   begin
     newMaker   := dbed_Maker.Field.AsString;
     newBizNo   := dbed_BizNo.Field.AsString;
     // 기존의 거래처코드, 사업자등록번호 수정여부....
     if (oldMaker = newMaker) and (oldBizNo = newBizNo) then
     begin
        UpdateFlag := 1;
        InsertFlag := 0;
     end else
     begin
        InsertFlag := 1;
        UpdateFlag := 0;
     end;
   end;

   if InsertFlag = 1 then
   begin
     if IsMakerDup then
     begin
       InsertFlag := 0;
       exit;  // 코드 중복여부 체크 함수
     end;
{     if IsBizNoExist then
     begin
       dbed_BizNo.SelectAll;
       dbed_BizNo.SetFocus;
       InsertFlag := 0;
       exit;  // 사업자등록번호 중복여부 체크 함수
     end;
}
     ValueAssign;

     rv := ge1_t_04_067(MAKER_CD, MAKER_NM, NAT_YN, BIZNO, PRESI, ADDR, ZIPCODE,
                        PHONE1,PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, ID, USER_DATE,
                        MGT_DEPT_COUNT, MGT_DEPT, StateFlag);
//     RpcCallNoError(Upd, rv, 'ge1_t_04_067', RpcErrorMsg);
     if rv <= 0 then
     begin
        MessageDlg('저장중 에러가 발생했습니다.!!', mtWarning, [mbOK],0);
        exit;
     end else if rv = 1 then showmessage('성공적으로 반영되었습니다.');

   end;

   {Update ...........................................................}
   if UpdateFlag = 1 then
   begin
     ValueAssign;
     rv := ge1_t_04_068(MAKER_CD, MAKER_NM, NAT_YN, BIZNO, PRESI, ADDR, ZIPCODE,
                        PHONE1,PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, ID, USER_DATE,
                        MGT_DEPT_COUNT, MGT_DEPT, StateFlag);
//     RpcCallNoError(Upd, rv, 'ge1_t_04_068', RpcErrorMsg);
     if rv <= 0 then
     begin
        MessageDlg('에러가 발생했습니다.!!', mtWarning, [mbOK],0);
        exit;
     end else if rv = 1 then MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
   end;
   CDSet_Maker.Active := False;
   CDSet_Maker.Active := True;
   CDSet_Maker.GotoBookmark(TempMark);
   CDSet_Maker.FreeBookmark(TempMark);
   InsertFlag := 0;
   UpdateFlag := 1;
end;

procedure TGE8106S0.bt_DeleteClick(Sender: TObject);
var  rv : Longint;
begin
  if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0)= mrYes then
  begin
    ValueAssign;
    rv := ge1_t_04_069(MAKER_CD, MAKER_NM, NAT_YN, BIZNO, PRESI, ADDR, ZIPCODE,
                       PHONE1,PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, ID, USER_DATE,
                       MGT_DEPT_COUNT, MGT_DEPT, StateFlag);
//   RpcCallNoError(Del, rv, 'ge1_t_04_069', RpcErrorMsg);

    if rv <= 0 then MessageDlg('에러가 발생했습니다.!!', mtWarning, [mbOK],0)
    else begin
       MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
       CDSet_Maker.Active := False;
       CDSet_Maker.Active := True;
//       CDSet_Maker.IndexFieldNames := 'MAKER_CD';
       InsertFlag := 0;
       UpdateFlag := 1;
     end;
   end;
end;

procedure TGE8106S0.bt_appendClick(Sender: TObject);
begin
   // 추가 버튼을 선택 시 작업 한다.
  CDSet_Maker.Insert;
  InsertFlag := 1;
  UpdateFlag := 0;
end;

procedure TGE8106S0.bbtChange_unitClick(Sender: TObject);
begin
   if (GE8111S0 = nil) then Application.CreateForm(TGE8111S0, GE8111S0)
   else BringWindowToTop(GE8111S0.Handle);
end;

procedure TGE8106S0.dbgd_MgtDeptColExit(Sender: TObject);
begin
  if dbgd_MgtDept.SelectedIndex = 0 then
  begin
    if IsMgtDeptDup then exit;
    PostMessage(dbgd_MgtDept.Handle, WM_KEYDOWN, VK_TAB,0);
  end;

end;

procedure TGE8106S0.dbgd_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
     SendMessage(dbgd_MgtDept.Handle, WM_KEYDOWN, VK_TAB,0);
  end;

end;

procedure TGE8106S0.sbt_MgtDeptDeleteClick(Sender: TObject);
var ADOQuery9 : TADOQuery;
begin
  if (CDSet_MgtDept.RecordCount = 0) then exit;
  if MessageDlg('관리부서를 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
  begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1 ;
   try
      ADOQuery9.SQL.Clear ;
      ADOQuery9.SQL.Text := ' DELETE FROM GEMDMKRT    '
                          + ' WHERE  MGT_DEPT_CD = '''+ CDSet_MgtDept.FieldByName('OLD_MGT_DEPT_CD').AsString + ''''
                          + '    and MAKER_CD    = '''+ CDSet_MgtDept.FieldByName('MAKER_CD'   ).AsString + '''' ;
      ADOQuery9.ExecSQL ;
  except
      on E: Exception do
      begin
         ShowMessage('저장중 에러가 발생했습니다.!!'+#13#10+ E.Message);
         ADOQuery9.Destroy ;
         Exit;
      end;
   end;
   CDSet_MgtDept.Delete;
   ADOQuery9.Destroy ;
   MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
  end;

end;

procedure TGE8106S0.FormCreate(Sender: TObject);
begin
   ShowWait(4);
   Application.ProcessMessages;

   CDSet_Maker.Active := False;
   CDSet_Maker.Active := True;
   DM1.CDSet_Dept.Active := False; // lookupcombobox 용
   DM1.CDSet_Dept.Active := True;

   UpdateFlag := 1;
   InsertFlag := 0;
   HideWait;
end;

procedure TGE8106S0.DS_MakerDataChange(Sender: TObject; Field: TField);
var lsVendor : String;
begin
  lsVendor := '';
  if CDSet_Maker.FieldByName('MAKER_CD').Value <> Null then
       lsVendor := CDSet_Maker.FieldByName('MAKER_CD').Value ;

  with CDSet_MgtDept do // 관리부서
  begin
    Active := False;
    SQL.Clear;
    SQL.Text := ' select MGT_DEPT_CD,MAKER_CD,        '
              + '        MGT_DEPT_CD OLD_MGT_DEPT_CD ,'
              + '        ''''  StateFlag              '
              + '   from GEMDMKRT                     '
              + '  Where MAKER_CD= ''' + lsVendor + '''';

//    Parameters.ParamByName('I_MAKER_CD').Value := CDSet_Maker.FieldByName('MAKER_CD').Value;
    Active := True;
  end;
  oldMaker  := dbed_Maker.Field.AsString;
  oldBizNo  := dbed_BizNo.Field.AsString;
end;

procedure TGE8106S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if ActiveControl is TDBGrid then exit;
    SelectNext(ActiveControl as TWinControl, True,True);
  end;

end;

procedure TGE8106S0.ed_GoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then sbt_GoClick(sbt_Go);
end;

procedure TGE8106S0.ClientDataSet1AfterEdit(DataSet: TDataSet);
begin
  with CDSet_MgtDept do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;

end;

procedure TGE8106S0.ClientDataSet1BeforeDelete(DataSet: TDataSet);
begin
  CDSet_MgtDept.Edit;
  CDSet_MgtDept.FieldByName('MAKER_CD').Value := dbed_Maker.Field.AsString;
end;

procedure TGE8106S0.ClientDataSet1NewRecord(DataSet: TDataSet);
begin
   CDSet_MgtDept.FieldByName('StateFlag').Value := 'I' ;
end;

procedure TGE8106S0.ClientDataSet1ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
var
  a : integer;
  err, rpcname : string;
  RpcKind : TRpcKind;
begin
   // 에러메세지에서 에러번호를 짤라냄.
   a := pos(':', E.message);
   err := copy(E.message, a + 1,
                     length(E.message)- a);
   // 에러처리
   Case UpdateKind of
      ukDelete :
                 begin
                 RpcKind := Del;
                 rpcname := 'gem_del_GEMDMKRT01';
                 end
                 else
   end;
//   RpcCallNoError(RpcKind, StrToInt(err), rpcname, RpcErrorMsg);
//   Action := raAbort;

end;

procedure TGE8106S0.CDSet_MgtDeptAfterEdit(DataSet: TDataSet);
begin
  with CDSet_MgtDept do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;

end;

procedure TGE8106S0.CDSet_MgtDeptBeforeDelete(DataSet: TDataSet);
begin
  CDSet_MgtDept.Edit;
  CDSet_MgtDept.FieldByName('MAKER_CD').Value := Trim(dbed_Maker.Field.AsString);
//  CDSet_MgtDept.FieldByName('MGT_DEPT_CD').Value := Trim(CDSet_MgtDept.FieldByName('MGT_DEPT_CD').Value);

end;

procedure TGE8106S0.CDSet_MgtDeptNewRecord(DataSet: TDataSet);
begin
   CDSet_MgtDept.FieldByName('StateFlag').Value := 'I' ;
end;

procedure TGE8106S0.CDSet_MgtDeptReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
var
  a : integer;
  err, rpcname : string;
  RpcKind : TRpcKind;
begin
   // 에러메세지에서 에러번호를 짤라냄.
   a := pos(':', E.message);
   err := copy(E.message, a + 1,
                     length(E.message)- a);
   // 에러처리
   Case UpdateKind of
      ukDelete :
                 begin
                 RpcKind := Del;
                 rpcname := 'gem_del_GEMDMKRT01';
                 end
                 else
   end;
//   RpcCallNoError(RpcKind, StrToInt(err), rpcname, RpcErrorMsg);
//   Action := raAbort;


end;

procedure TGE8106S0.sbt_GoClick(Sender: TObject);
begin
    if ed_Go.Text = '' then
    begin
      MessageDlg('제조회사명을 입력하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;
    if (ed_Go.Text[1] in ['0'..'9']) then  // 코드 입력
    begin
      if not(CDSet_Maker.Locate('MAKER_CD',ed_Go.Text,[loPartialKey])) then
      begin
        MessageDlg(ed_Go.Text + ' 이란 제조회사가 존재하지 않습니다.', mtWarning, [mbOK],0);
        ed_Go.SelectAll;
        ed_Go.SetFocus;
      end;
    end
    else
      if not(CDSet_Maker.Locate('MAKER_NM',ed_Go.Text,[loPartialKey])) then
      begin
        MessageDlg(ed_Go.Text + ' 이란 제조회사가 존재하지 않습니다.', mtWarning, [mbOK],0);
        ed_Go.SelectAll;
        ed_Go.SetFocus;
      end;
end;

end.
