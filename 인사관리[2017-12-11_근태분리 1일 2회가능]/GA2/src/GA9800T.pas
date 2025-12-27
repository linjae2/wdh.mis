unit GA9800T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Spin, StdCtrls, Mask, DBGridEH, ComCtrls, Grids, DBGrids,
  Buttons, DBCtrls, EntProv, Provider, Db, DBClient, eprovider;

type
  TGA9800S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_find: TBitBtn;
    EPnm: TEnteraProvider;
    CDSetnm: TClientDataSet;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmBRTH: TStringField;
    CDSetnmSEX_CLS: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmDUTY_CD1: TStringField;
    CDSetnmDUTY_CD2: TStringField;
    CDSetnmDUTY_CD3: TStringField;
    CDSetnmDUTY_CD4: TStringField;
    CDSetnmDUTY_CD5: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmENTR_CLS_CD: TStringField;
    CDSetnmPYSTEP_DTE: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmBLN_DTE: TStringField;
    CDSetnmPOSRK_DTE: TStringField;
    CDSetnmBOHUN_CD: TStringField;
    CDSetnmBOHUN_NO: TStringField;
    CDSetnmHDC_CD: TStringField;
    CDSetnmHDC_TYPE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmADDR1_CD: TStringField;
    CDSetnmHOUSE_HNM: TStringField;
    CDSetnmRELA_HCD: TStringField;
    CDSetnmHOUSEH_NAM: TStringField;
    CDSetnmBONKWAN: TStringField;
    CDSetnmRLIGN_NM: TStringField;
    CDSetnmHOBBY_CD: TStringField;
    CDSetnmHOUSING_YN: TStringField;
    CDSetnmMRY: TStringField;
    CDSetnmHGHT: TIntegerField;
    CDSetnmBWT: TIntegerField;
    CDSetnmABO: TStringField;
    CDSetnmADDR: TStringField;
    CDSetnmADDR_ZIP: TStringField;
    CDSetnmHOUSE_TEL: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmPA_DUTY_YN: TStringField;
    CDSetnmPA_PLACE_CD: TStringField;
    CDSetnmPA_FROM: TStringField;
    CDSetnmPA_TO: TStringField;
    CDSetnmSUSPN_YN: TStringField;
    CDSetnmSUSPN_FROM: TStringField;
    CDSetnmSUSPN_TO: TStringField;
    CDSetnmPPTIME_FROM: TStringField;
    CDSetnmPPTIME_TO: TStringField;
    CDSetnmINTEL: TStringField;
    CDSetnmPAGER_NO: TStringField;
    CDSetnmHPHONE_NO: TStringField;
    CDSetnmADDR2: TStringField;
    CDSetnmPREV_ID: TStringField;
    CDSetnmUNION_YN: TStringField;
    CDSetnmPTM_WKTM: TIntegerField;
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    DSnm: TDataSource;
    CDSetnmBOHUN_ORG: TStringField;
    CDSetnmLu_ADDR_ZIP2: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmLu_JOB_CD: TStringField;
    CDSetnmLu_ENTR_CLS_CD: TStringField;
    CDSetnmLu_BOHUN_CD: TStringField;
    CDSetnmLu_ADDR1_CD: TStringField;
    CDSetnmLu_RELA_HCD: TStringField;
    CDSetnmLu_RLIGN_NM: TStringField;
    CDSetnmLu_HOBBY_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_COST_UNT_CD2: TStringField;
    CDSetnmLu_DUTY_CD12: TStringField;
    CDSetnmLu_DUTY_CD22: TStringField;
    CDSetnmLu_DUTY_CD32: TStringField;
    CDSetnmLu_DUTY_CD42: TStringField;
    CDSetnmLu_DUTY_CD52: TStringField;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label28: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label19: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label12: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label13: TLabel;
    Label40: TLabel;
    Label39: TLabel;
    Label16: TLabel;
    Label44: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    dbed_ID: TDBEdit;
    dbed_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_HANMUN_NM: TDBEdit;
    dbed_ENG_NM: TDBEdit;
    dbed_PYSTEP: TDBEdit;
    dbed_Lu_POSRK_CD: TDBEdit;
    dbed_Lu_JOB_CD: TDBEdit;
    dbed_Lu_JOBTYPE_CD: TDBEdit;
    dbed_BONKWAN: TDBEdit;
    dbed_ADDR2: TDBEdit;
    DBLCBox1: TDBLookupComboBox;
    DBLCBox2: TDBLookupComboBox;
    dbed_HOUSEH_NAM: TDBEdit;
    dbed_HOUSE_HNM: TDBEdit;
    DBLCBox3: TDBLookupComboBox;
    dbed_INTEL: TDBEdit;
    dbed_HOUSE_TEL: TDBEdit;
    dbed_PAGER_NO: TDBEdit;
    dbed_HPHONE_NO: TDBEdit;
    dbed_EMAIL_ADDR: TDBEdit;
    DBLookupComboBox5: TDBLookupComboBox;
    dbed_IN_DTE: TDBEdit;
    dbed_HGHT: TDBEdit;
    dbed_BWT: TDBEdit;
    dbed_ADDR_ZIP: TDBEdit;
    dbed_ADDRZIP: TDBEdit;
    dbed_ADDR: TDBEdit;
    dbed_BRTH: TDBEdit;
    dbed_Lu_DEPT: TDBEdit;
    dbed_Lu_COST_UNT_CD: TDBEdit;
    DBCheckBox3: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    dbed_Lu_DUTY_CD1: TDBEdit;
    dbed_Lu_DUTY_CD2: TDBEdit;
    dbed_Lu_DUTY_CD3: TDBEdit;
    dbed_Lu_DUTY_CD4: TDBEdit;
    dbed_Lu_DUTY_CD5: TDBEdit;
    DBCBx_ABO: TDBComboBox;
    ed_dong: TEdit;
    bbt_zip: TBitBtn;
    Label14: TLabel;
    PHOTO: TDBImage;
    EPphoto: TEnteraProvider;
    CDSetphoto: TClientDataSet;
    StringField1: TStringField;
    CDSet2PHOTO: TBlobField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    DSphoto: TDataSource;
    CheckBox4: TCheckBox;
    lb_brth: TLabel;
    CDSetnmBRTH_CLS: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_zipClick(Sender: TObject);
    procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DSnmDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9800S: TGA9800S;

implementation

uses mUtils, GADMCOT, GA9810T;

{$R *.DFM}

procedure TGA9800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9800S := nil;
   Action := caFree;
end;

procedure TGA9800S.bbt_closeClick(Sender: TObject);
begin
   GA9800S.Close;
   GA9800S.Free;
end;

procedure TGA9800S.bbt_findClick(Sender: TObject);
begin
//파라미터의 대입
   EPnm.SelectRPC.Params.ParamByName('iID').Value := dbed_ID.Text;
//클라이언트 데이터셋을 초기화하기 위해 닫는다.
   CDSetnm.Active:= False;
//쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
   CDSetnm.Active:= True;

   if (CDSetnm.RecordCount = 0) then
   begin
      ShowMessage('해당개인번호를 가진 직원이 없습니다');
      CDSetphoto.Active:= False;
      Exit;
   end;


//양력음력 조회시
   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '양' then
   begin
      lb_brth.Caption := '';
   end;

   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '' then
   begin
      lb_brth.Caption := '';
   end;

   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '음' then
     CheckBox4.Checked := True
   else
     CheckBox4.Checked := False;



//클라이언트 데이터셋을 초기화하기 위해 닫는다.
   CDSetphoto.Active:= False;
//쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
   CDSetphoto.Active:= True;

end;

procedure TGA9800S.bbt_saveClick(Sender: TObject);
begin
   if CheckBox4.State = cbChecked then
   begin
   //if CDSetnm.State in [dsEdit,dsInsert] then
      CDSetnm.Edit;
      CDSetnm.FieldByName('BRTH_CLS').AsString := '음';
   end
   else
   begin
     //if CDSetnm.State in [dsEdit,dsInsert] then
      CDSetnm.Edit;
      CDSetnm.FieldByName('BRTH_CLS').AsString := '양';
   end;
end;

procedure TGA9800S.FormShow(Sender: TObject);
begin
//클라이언트 데이터셋을 활성화한다.
   CDSetnm.Active := True;
//기본을 Insert모드로 세팅한다.
   CDSetnm.Insert;
   dbed_ID.SetFocus ;
end;

procedure TGA9800S.bbt_zipClick(Sender: TObject);
var
  sString : String;
begin
   if Trim(ed_dong.Text) = '' then
      exit;

   Try
     Screen.Cursor := crHourGlass;

     GA9810S := TGA9810S.create(nil);

     GA9810S.CDSetzip.Close;
     GA9810S.CDSetzip.SQL.Clear;

     sString := ' SELECT ZIPCODE, ZIPNM FROM GAZIPNOT '
               +' WHERE ZIPNM LIKE ''%' + Trim(ed_dong.Text) + '%'' '
               +' ORDER BY ZIPNM';

     GA9810S.CDSetzip.SQL.Text := sString;
     GA9810S.CDSetzip.Open;

     Screen.Cursor := crDefault;

     if GA9810S.showModal = mrOk then
     begin
       CDSetnm.Edit;
       CDSetnm.FieldByName('ADDR_ZIP').Value :=  GA9810S.CDSetzip.FieldByName('ZIPCODE').Value ;
     end;

   finally
     GA9810S.Free;
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA9800S.ed_dongKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zipClick(Sender);
end;

procedure TGA9800S.dbed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_findClick(Sender);
end;

procedure TGA9800S.DBLCBox1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox1.KeyValue := '';
end;

procedure TGA9800S.DBLCBox2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox2.KeyValue := '';
end;

procedure TGA9800S.DBLCBox3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox3.KeyValue := '';
end;

procedure TGA9800S.DSnmDataChange(Sender: TObject; Field: TField);
var
   sBirth : string;
begin
   if CDSetnm.FieldByName('BRTH_CLS').AsString  = '음' then
   begin
      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      sBirth :=  GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
               + copy(CDSetnm.FieldByName('BRTH').AsString,5,4);
      sBirth :=  Copy(Lunar2Solar(sBirth,0),5,4);
      Insert('월 ', sBirth, 3);
      Insert('일', sBirth,8);
      lb_brth.Caption := sBirth;
   end
   else
   begin
      lb_brth.Caption := '';
   end;
end;

end.
 