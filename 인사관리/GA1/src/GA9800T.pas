//------------------------------------------------------------------------------
// 프로그램명 : 직원조회(GA1250S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9800T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Spin, StdCtrls, Mask, DBGridEH, ComCtrls, Grids, DBGrids,
  Buttons, DBCtrls, Db, DBClient, ADODB;

type
  TGA9800S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_find: TBitBtn;
    DSnm: TDataSource;
    GroupBox1: TGroupBox;
    Label8: TLabel;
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
    Label10: TLabel;
    Label19: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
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
    dbed_IN_DTE: TDBEdit;
    dbed_HGHT: TDBEdit;
    dbed_BWT: TDBEdit;
    dbed_ADDR_ZIP: TDBEdit;
    dbed_ADDRZIP: TDBEdit;
    dbed_ADDR: TDBEdit;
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
    DSphoto: TDataSource;
    CDSetnm: TADOQuery;
    CDSetphoto: TADOTable;
    CDSetphotoID: TStringField;
    CDSetphotoPHOTO: TBlobField;
    CDSetphotoEDIT_DTE: TStringField;
    CDSetphotoEDIT_ID: TStringField;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmBRTH: TStringField;
    CDSetnmBRTH_CLS: TStringField;
    CDSetnmSEX_CLS: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmDUTY_CD1: TStringField;
    CDSetnmPOS_DTE1: TStringField;
    CDSetnmPOS_EDTE1: TStringField;
    CDSetnmDUTY_CD2: TStringField;
    CDSetnmPOS_DTE2: TStringField;
    CDSetnmPOS_EDTE2: TStringField;
    CDSetnmDUTY_CD3: TStringField;
    CDSetnmPOS_DTE3: TStringField;
    CDSetnmPOS_EDTE3: TStringField;
    CDSetnmDUTY_CD4: TStringField;
    CDSetnmPOS_DTE4: TStringField;
    CDSetnmPOS_EDTE4: TStringField;
    CDSetnmDUTY_CD5: TStringField;
    CDSetnmPOS_DTE5: TStringField;
    CDSetnmPOS_EDTE5: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmJIK_CD: TStringField;
    CDSetnmBRANCH_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmENTR_CLS_CD: TStringField;
    CDSetnmPYSTEP_DTE: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmBLN_DTE: TStringField;
    CDSetnmPOSRK_DTE: TStringField;
    CDSetnmBOHUN_CD: TStringField;
    CDSetnmBOHUN_NO: TStringField;
    CDSetnmBOHUN_ORG: TStringField;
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
    CDSetnmHGHT: TBCDField;
    CDSetnmBWT: TBCDField;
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
    CDSetnmPTM_WKTM: TBCDField;
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    CDSetnmBLN_DP: TStringField;
    CDSetnmBLN_DP1: TStringField;
    CDSetnmBLN_DP2: TStringField;
    CDSetnmBLN_DP3: TStringField;
    CDSetnmPTR_ACT_YN: TStringField;
    CDSetnmCLNC_ACT_YN: TStringField;
    CDSetnmEDIT_DTE: TStringField;
    CDSetnmEDIT_ID: TStringField;
    CDSetnmPWD: TStringField;
    CDSetnmINSA_CLS: TStringField;
    CDSetnmPOS_SDTE1: TStringField;
    CDSetnmPOS_SDTE2: TStringField;
    CDSetnmPOS_SDTE3: TStringField;
    CDSetnmPOS_SDTE4: TStringField;
    CDSetnmPOS_SDTE5: TStringField;
    CDSetnmGUN_BO: TStringField;
    CDSetnmJOBTYPE_ENM: TStringField;
    CDSetnmDUTY_OLDCD1: TStringField;
    CDSetnmHOBBY: TStringField;
    CDSetnmGAUN: TStringField;
    CDSetnmGIJANG: TStringField;
    CDSetnmSOMEA: TStringField;
    CDSetnmLu_COST_UNT_CD: TStringField;
    CDSetnmLu_DUTY_CD1: TStringField;
    CDSetnmLu_DUTY_CD2: TStringField;
    CDSetnmLu_DUTY_CD3: TStringField;
    CDSetnmLu_DUTY_CD4: TStringField;
    CDSetnmLu_DUTY_CD5: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_ADDR_ZIP: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmLu_JOB_CD: TStringField;
    CDSetnmLu_ENTR_CLS_CD: TStringField;
    CDSetnmLu_BOHUN_CD: TStringField;
    CDSetnmLu_ADDR1_CD: TStringField;
    CDSetnmLu_RELA_HCD: TStringField;
    CDSetnmLu_RLIGN_NM: TStringField;
    CDSetnmLu_HOBBY_CD: TStringField;
    ed_ID: TEdit;
    Label9: TLabel;
    dbed_BRTH: TDBEdit;
    CheckBox4: TCheckBox;
    lb_brth: TLabel;
    Label28: TLabel;
    DBLookupComboBox5: TDBLookupComboBox;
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
    procedure CDSetnmBeforePost(DataSet: TDataSet);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9800S: TGA9800S;

implementation

uses
    GA1001T,
    GA9810T,
    GADMCOT,
    PCLASS2,
    mUtils;
    

{$R *.DFM}


procedure TGA9800S.FormShow(Sender: TObject);
begin
   with GADMCOS do
   begin
     // 우편번호
     CDSetZIP.Active := False;
     CDSetZIP.Active := True;
     // 직종
     CDSet005.Active := False;
     CDSet005.Active := True;
     // 직급
     CDSet007.Active := False;
     CDSet007.Active := True;
     // 직책
     CDSet008.Active := False;
     CDSet008.Active := True;
     // 직무
     CDSet009.Active := False;
     CDSet009.Active := True;
     // 발령구분
     CDSet010.Active := False;
     CDSet010.Active := True;
     // 가족관계
     CDSet012.Active := False;
     CDSet012.Active := True;
     // 종교
     CDSet027.Active := False;
     CDSet027.Active := True;
     // 취미
     CDSet028.Active := False;
     CDSet028.Active := True;
     // 원적
     CDSet040.Active := False;
     CDSet040.Active := True;
     // 보훈대상자등급
     CDSet042.Active := False;
     CDSet042.Active := True;
     //
     CDSet099.Active := False;
     CDSet099.Active := True;
   end;

   CDSetnm.Parameters.ParamByName('IN_ID').Value := '1';
   CDSetnm.Active := True;
   CDSetnm.Insert;

   dbed_ID.SetFocus ;
end;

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
   if Trim(ed_ID.Text) = '' then
   begin
     ShowMessage('개인번호를 입력하십시오.');
     ed_ID.SetFocus;
     exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     CDSetnm.Active:= False;
     CDSetnm.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
     CDSetnm.Active:= True;

     if (CDSetnm.IsEmpty) then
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

        //사진정보를 Load한다.
     CDSetphoto.Active    := False;
     CDSetphoto.TableName := 'GAPHOTOT';
     CDSetphoto.Filter    := 'ID = ''' + dbed_ID.Text + '''';
     CDSetphoto.Filtered  := True;
     CDSetphoto.Active    := True;

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA9800S.bbt_saveClick(Sender: TObject);
var
  BIRTH_YN,
  SEXYN   : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    with CDSetnm do
    begin
      if state in [ dsEdit, dsInsert ] then
      begin
        Edit;

        SEXYN :=  Copy(dbed_SSN.Text, 7,1);

        if CheckBox4.State = cbChecked then
          CDSetnm.FieldByName('BRTH_CLS').Value   := '음'
        else
          CDSetnm.FieldByName('BRTH_CLS').Value   := '양';

        if ( SEXYN = '1' ) Or ( SEXYN ='3' ) Or ( SEXYN = '9' ) then
          CDSetnm.FieldByName('SEX_CLS').Value   := '남'
        else
          CDSetnm.FieldByName('SEX_CLS').Value   := '여';

        Post;
        MessageDlg('저장하였습니다 !', mtInformation, [mbOk], 0);
      end;
    end;

   finally
     Screen.Cursor := crDefault;
   end;    
end;

procedure TGA9800S.bbt_zipClick(Sender: TObject);
var
  sString : String;
begin
   if ( ed_dong.Text = '' ) then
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

procedure TGA9800S.CDSetnmBeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crSqlWait;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSetnm.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSetnm.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSetnm.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSetnm,'GAWRKSAT')
    else if CDSetnm.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSetnm,'GAWRKSAT');

  finally
    Screen.Cursor := crDefault;
  end;

  if iResult <> 'OK' then CDSetnm.Cancel;

end;

procedure TGA9800S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   if (Key = #13) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
     Try
       Screen.Cursor := crHourGlass;

       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT '
                 +'    ID,	        '    //*Y*/	/*개인번호*/
                 +'    NM,		      '    //*성명*/
                 +'    SSN,		    '    //*주민등록번호*/
                 +'    JOBTYPE_CD,	'    //*현재직종코드*/
                 +'    POSRK_CD,	  '    //*현재직급코드*/
                 +'    DEPT_CD,    '
                 +'    RET_DTE     '
                 +'FROM GAINSAMT   '
                 +'WHERE NM LIKE ''' + Trim(dbed_NM.Text)+'%''';

       GA1001S.CDSetnm.SQL.Text := sString;
       GA1001S.CDSetnm.Open;

       if GA1001S.CDSetnm.IsEmpty then
       begin
          ShowMessage('동일명이 없습니다 !');
          GA1001S.Free;
          Exit;
       end;

       //동명이인이 없을경우 조회한다
       if ( GA1001S.CDSetnm.RecordCount = 1 ) then
       begin
          ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
          bbt_findClick(Sender);
          GA1001S.Free;
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
          GA1001S.Free;
          bbt_findClick(Sender);
       end;

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;


end.
