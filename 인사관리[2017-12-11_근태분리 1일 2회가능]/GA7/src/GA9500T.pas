//------------------------------------------------------------------------------
// 프로그램명 : 민방위관리(GA9500S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, Mask, Buttons, ComCtrls, Grids, DBGridEH, Db, DBClient,
  DBCtrls, ExtCtrls, ADODB;

type
  TGA9500S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    bbt_find: TBitBtn;
    DSnm: TDataSource;
    DS2: TDataSource;
    Bevel1: TBevel;
    bbt_clear: TBitBtn;
    Bevel2: TBevel;
    Panel12: TPanel;
    Panel3: TPanel;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    bbt_delete: TBitBtn;
    BitBtn5: TBitBtn;
    DSmv: TDataSource;
    CDSetnm: TADOQuery;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmLu_JOB_CD: TStringField;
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
    CDSetnmPOS_DTE1: TStringField;
    CDSetnmDUTY_CD2: TStringField;
    CDSetnmPOS_DTE2: TStringField;
    CDSetnmDUTY_CD3: TStringField;
    CDSetnmPOS_DTE3: TStringField;
    CDSetnmDUTY_CD4: TStringField;
    CDSetnmPOS_DTE4: TStringField;
    CDSetnmDUTY_CD5: TStringField;
    CDSetnmPOS_DTE5: TStringField;
    CDSetnmJOB_CD: TStringField;
    CDSetnmBRANCH_CD: TStringField;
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
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    CDSetnmBOHUN_ORG: TStringField;
    CDSetnmJIK_CD: TStringField;
    CDSetnmLu_ADDR_ZIP: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1no: TIntegerField;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2MILSERVE_SDTE: TStringField;
    CDSet2MILSERVE_EDTE: TStringField;
    CDSet2MIL_CLS_CD: TStringField;
    CDSet2MIL_OJT_CD: TStringField;
    CDSet2RK_CD: TStringField;
    CDSet2MIL_NO: TStringField;
    CDSet2MILDIS_CLS_CD: TStringField;
    CDSet2MIL_NO_CD: TStringField;
    CDSet2SRVCECLS_CD: TStringField;
    CDSet2Lu_MIL_CLS_CD: TStringField;
    CDSet2Lu_MIL_OJT_CD: TStringField;
    CDSet2Lu_RK_CD: TStringField;
    CDSet2Lu_MILDIS_CLS_CD: TStringField;
    CDSet2Lu_MIL_NO_CD: TStringField;
    CDSet2Lu_SRVCECLS_CD: TStringField;
    CDSet2EXEMP_GRD: TStringField;
    CDSet2EXEMP_DTE: TStringField;
    CDSet2VET_CLS: TStringField;
    CDSet2CALL_UNT_NM: TStringField;
    CDSet2MIL_DIS_UNT: TStringField;
    CDSet2MIL_DIS_ORD: TStringField;
    CDSet2MIL_DIS_DUTY: TStringField;
    CDSet2MIN_JOB_CD: TStringField;
    CDSet2MIN_UNIT_CD: TStringField;
    CDSet2MIN_APP_YN: TStringField;
    CDSet2MIN_CHEM_YN: TStringField;
    CDSet2DTL_DEPT_NM: TStringField;
    CDSet2DONG_CD: TStringField;
    CDSet2APP_JOBTYPE_CD: TStringField;
    CDSet2APP_LIC_CD: TStringField;
    CDSet2APP_LIC_ORG: TStringField;
    CDSet2APP_LIC_YR: TStringField;
    CDSet2VET_IN_DTE: TStringField;
    CDSet2VET_OUT_DTE: TStringField;
    CDSet2MIN_NEW_DTE: TStringField;
    CDSet2MIN_IN_DTE: TStringField;
    CDSet2MIN_OUT_DTE: TStringField;
    CDSet2CALL_MAN_IDTE: TStringField;
    CDSet2CALL_MAN_ODTE: TStringField;
    CDSet2Lu_MIN_UNIT_CD: TStringField;
    CDSet2TEL: TStringField;
    CDSet2APP_LIC_NO: TStringField;
    CDSet2FLAG: TStringField;
    CDSet2Lu_ADDR_ZIP: TStringField;
    CDSet2APP_CLS: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet2MIN_YR: TIntegerField;
    CDSet2ADDR: TStringField;
    CDSet2MIN_DUTY: TStringField;
    CDSet2MIL_OJT_NM: TStringField;
    CDSetmv: TADOQuery;
    CDSetmvLu_ADDR_ZIP: TStringField;
    CDSetmvLu_DEPT_CD: TStringField;
    CDSetmvID: TStringField;
    CDSetmvNM: TStringField;
    CDSetmvJOBTYPE_CD: TStringField;
    CDSetmvPOSRK_CD: TStringField;
    CDSetmvDEPT_CD: TStringField;
    CDSetmvCOST_UNT_CD: TStringField;
    CDSetmvIN_DTE: TStringField;
    CDSetmvRET_DTE: TStringField;
    CDSetmvGUBUN: TStringField;
    CDSetmvADDR: TStringField;
    CDSetmvADDR_ZIP: TStringField;
    CDSetmvHOUSE_TEL: TStringField;
    CDSetmvPAGER_NO: TStringField;
    CDSetmvHPHONE_NO: TStringField;
    CDSetmvINTEL: TStringField;
    CDSetnmBRTH_CLS: TStringField;
    CDSetnmPOS_EDTE1: TStringField;
    CDSetnmPOS_EDTE2: TStringField;
    CDSetnmPOS_EDTE3: TStringField;
    CDSetnmPOS_EDTE4: TStringField;
    CDSetnmPOS_EDTE5: TStringField;
    CDSetnmHGHT: TBCDField;
    CDSetnmBWT: TBCDField;
    CDSetnmPTM_WKTM: TBCDField;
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
    CDSet2EDIT_DTE: TStringField;
    Label85: TLabel;
    Label16: TLabel;
    Label40: TLabel;
    Label39: TLabel;
    Label41: TLabel;
    Label7: TLabel;
    dbed_ID: TDBEdit;
    Label81: TLabel;
    dbed_NM: TDBEdit;
    Label84: TLabel;
    dbed_SSN: TDBEdit;
    dbed_DEPT_CD: TDBEdit;
    dbed_ADDR_ZIP: TDBEdit;
    Label4: TLabel;
    EditYearCount: TEdit;
    Edit1: TEdit;
    bbt_zip2: TBitBtn;
    dbed_ADDRZIP: TDBEdit;
    dbed_ADDR: TDBEdit;
    dbed_TEL1: TDBEdit;
    dbed_TEL3: TDBEdit;
    Label38: TLabel;
    dbed_TEL2: TDBEdit;
    Label42: TLabel;
    dbed_TEL4: TDBEdit;
    Label2: TLabel;
    Label57: TLabel;
    Label3: TLabel;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    dbed_MIN_NEW_DTE: TDBEdit;
    DBLCBoxLu_MIL_OJT_CD: TDBLookupComboBox;
    ed_dong: TEdit;
    bbt_zip: TBitBtn;
    DBEdit2: TDBEdit;
    DBEdit1: TDBEdit;
    DBLookupComboBox2: TDBLookupComboBox;
    Label9: TLabel;
    DBEdit3: TDBEdit;
    Label5: TLabel;
    dbed_MIN_YR: TDBEdit;
    Label1: TLabel;
    Label6: TLabel;
    dbed_MIN_IN_DTE: TDBEdit;
    Label8: TLabel;
    dbed_MIN_OUT_DTE: TDBEdit;
    DTP3: TDateTimePicker;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DS2DataChange(Sender: TObject; Field: TField);
    procedure bbt_saveClick(Sender: TObject);
    procedure dbed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_zipClick(Sender: TObject);
    procedure DTP1Enter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DTP2Enter(Sender: TObject);
    procedure DTP3Enter(Sender: TObject);
    procedure DTP2CloseUp(Sender: TObject);
    procedure DTP3CloseUp(Sender: TObject);
    procedure CDSet2BeforeInsert(DataSet: TDataSet);
    procedure dbed_IDChange(Sender: TObject);
    procedure CDSet2NewRecord(DataSet: TDataSet);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure dbed_SSNKeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_zip2Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure CDSetnmAfterClose(DataSet: TDataSet);
    procedure CDSet2AfterClose(DataSet: TDataSet);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure CDSetnmBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9500S: TGA9500S;

implementation

uses
    GA1001T,
    GA1300T,
    GA9810T,
    GADMCOT,
    mUtils,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA9500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA9500S := nil;
  Action := caFree;
end;

procedure TGA9500S.bbt_closeClick(Sender: TObject);
begin
  GA9500S.Close;
  GA9500S.Free;
end;

procedure TGA9500S.FormShow(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''1''';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    CDSetnm.Insert;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9500S.BitBtn1Click(Sender: TObject);
begin
  if GA1300S = nil then
  begin
   GA1300S := TGA1300S.create(Application); //화면을 활성화
   GA1300S.show
  end
  else
  begin
    GA1300S.WindowState := wsNormal;
    GA1300S.Show;
  end;
end;

procedure TGA9500S.bbt_findClick(Sender: TObject);
var
  sString, sID : String;
begin
  if (Trim(dbed_ID.Text) = '') And (Trim(dbed_NM.Text) = '') then
  begin
    ShowMessage('개인번호 도는 성명을 입력하십시오. !');
    dbed_NM.SetFocus;
    exit;
  end;
    
  try
    Screen.Cursor := crHourGlass;

    sID := dbed_ID.Text;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAINSAMT					|
    //	Description	: 직원테이블을 조회한다.				|
    //	Relational Table: GAINSAMT						|
    //--------------------------------------------------------------------------
    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''' + sID + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    if CDSetnm.IsEmpty then
    begin
{      EPmv.SelectRPC.Params.ParamByName('iID').Value := sID;
      CDSetmv.Active := False;
      CDSetmv.Active := True;

      if not CDSetmv.IsEmpty then
      begin
        dbed_ID.DataSource := DSmv;
        dbed_NM.DataSource := DSmv;
        //dbed_SSN.DataSource := DSmv;
        dbed_DEPT_CD.DataSource := DSmv;
        dbed_ADDR_ZIP.DataSource := DSmv;
        dbed_ADDRZIP.DataSource := DSmv;
        dbed_ADDR.DataSource := DSmv;
        dbed_TEL1.DataSource := DSmv;
        dbed_TEL2.DataSource := DSmv;
        dbed_TEL3.DataSource := DSmv;
        dbed_TEL4.DataSource := DSmv;
      end;   }
    end
    else
    begin
      dbed_ID.DataSource := DSnm;
      dbed_NM.DataSource := DSnm;
      //dbed_SSN.DataSource := DSnm;
      dbed_DEPT_CD.DataSource := DSnm;
      dbed_ADDR_ZIP.DataSource := DSnm;
      dbed_ADDRZIP.DataSource := DSnm;
      dbed_ADDR.DataSource := DSnm;
      dbed_TEL1.DataSource := DSnm;
      dbed_TEL2.DataSource := DSnm;
      dbed_TEL3.DataSource := DSnm;
      dbed_TEL4.DataSource := DSnm;
    end;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAMILSET					|
    //	Description	: 병역예비군민방위동원사항테이블을 조회한다.		|
    //	Relational Table: GAMILSET						|
    //--------------------------------------------------------------------------
    CDSet2.Close;
    CDSet2.SQL.Clear;
    sString := ' SELECT * FROM GAMILSET '
              +' WHERE ID = ''' + sID + ''' ';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;
    
{
    if CDSet2.FieldByName('FLAG').AsString = 'D' then
    begin
      ShowMessage('동원자원입니다 !');

      CDSetnm.Active:= False;   //(인사기본정보)
      CDSet2.Active:= False;   //(병역사항)
      EPnm.SelectRPC.Params.ParamByName('iID').Value := '';
      EP2.SelectRPC.Params.ParamByName('iID').Value := '';
      CDSetnm.Active:= True;   //(인사기본정보)
      CDSet2.Active:= True;   //(병역사항)
    end;

    if CDSet2.FieldByName('FLAG').AsString = 'H' then
    begin
      ShowMessage('예비군자원입니다 !');

      CDSetnm.Active:= False;   //(인사기본정보)
      CDSet2.Active:= False;   //(병역사항)
      EPnm.SelectRPC.Params.ParamByName('iID').Value := '';
      EP2.SelectRPC.Params.ParamByName('iID').Value := '';
      CDSetnm.Active:= True;   //(인사기본정보)
      CDSet2.Active:= True;   //(병역사항)
    end;
}
    dbed_ID.SelectAll;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9500S.DS2DataChange(Sender: TObject; Field: TField);
begin
//연차를 계산한다( 현재년도 - 신규편성년도 +1 )
  if Length(Trim(dbed_MIN_NEW_DTE.Text)) = 8 then
  begin
    EditYearCount.Text := IntToStr(StrToInt(FormatDateTime('yyyy', Now))
                          - StrToInt(FormatDateTime('yyyy', StrToDate2(dbed_MIN_NEW_DTE.Text)))
                          + 1 );
  end;                          
end;

procedure TGA9500S.bbt_saveClick(Sender: TObject);
begin
  With CDSet2 do
  begin
     if FieldByName('MIN_YR').AsInteger = 0 then
     begin
       ShowMessage('년차를 입력하세요 !');
       dbed_MIN_YR.SetFocus;
       Exit;
     end;

     if CDSetnm.State in [dsEdit, dsInsert] then
     begin
       CDSetnm.Post;
       ShowMessage('인사기본정보를 수정하였습니다. !');
     end;
     
     if CDSet2.State in [dsEdit, dsInsert] then
     begin
       CDSet2.Post;
       ShowMessage('병적사항을 저장하였습니다 !');
     end;

     dbed_ID.SelectAll;
     dbed_ID.SetFocus;
  end;
end;

procedure TGA9500S.dbed_IDKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_findClick(Sender);
  end;
end;

procedure TGA9500S.ed_dongKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zipClick(Sender);
end;

procedure TGA9500S.bbt_zipClick(Sender: TObject);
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

     if GA9810S.showModal = mrOk then
     begin
       CDSet2.Edit;
       CDSet2.FieldByName('DONG_CD').Value :=  GA9810S.CDSetzip.FieldByName('ZIPCODE').Value ;
     end;

   finally
     GA9810S.Free;
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA9500S.DTP1Enter(Sender: TObject);
begin
  if Length(CDSet2.FieldByName('MIN_NEW_DTE').AsString) = 8 then
    DTP1.Date := StrToDate2(CDSet2.FieldByName('MIN_NEW_DTE').Value)
  else
    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9500S.FormCreate(Sender: TObject);
begin
  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;
end;

procedure TGA9500S.DTP1CloseUp(Sender: TObject);
begin
  With CDSet2 do
  begin
    Edit;
    FieldByName('MIN_NEW_DTE').AsString := DateToStr2(DTP1.Date);
  end;
end;

procedure TGA9500S.DTP2Enter(Sender: TObject);
begin
  if Length(CDSet2.FieldByName('MIN_IN_DTE').AsString) = 8 then
    DTP2.Date := StrToDate2(CDSet2.FieldByName('MIN_IN_DTE').Value)
  else
    DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9500S.DTP3Enter(Sender: TObject);
begin
  if Length(CDSet2.FieldByName('MIN_OUT_DTE').AsString) = 8 then
    DTP1.Date := StrToDate2(CDSet2.FieldByName('MIN_OUT_DTE').Value)
  else
    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9500S.DTP2CloseUp(Sender: TObject);
begin
  With CDSet2 do
  begin
    Edit;
    FieldByName('MIN_IN_DTE').AsString := DateToStr2(DTP2.Date);
  end;
end;

procedure TGA9500S.DTP3CloseUp(Sender: TObject);
begin
  With CDSet2 do
  begin
    Edit;
    FieldByName('MIN_OUT_DTE').AsString := DateToStr2(DTP3.Date);
  end;
end;

procedure TGA9500S.CDSet2BeforeInsert(DataSet: TDataSet);
begin
  if CDSetnm.IsEmpty then
  begin
    CDSet2.Cancel;
    Exit;
  end;
end;

procedure TGA9500S.dbed_IDChange(Sender: TObject);
begin
  if CDSet2.Active then
    CDSet2.Active := False;
end;

procedure TGA9500S.CDSet2NewRecord(DataSet: TDataSet);
begin
  if dbed_ID.DataSource = DSmv then
    DataSet.FieldByName('ID').AsString := CDSetmv.FieldByName('ID').AsString
  else
    DataSet.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
end;

procedure TGA9500S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   if (Key = #13) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
      sString := Trim(dbed_NM.Text)+'%';
      GA1001S := TGA1001S.Create(Self);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;
      sString := ' SELECT * FROM GAINSAMT '
                +' WHERE NM LIKE ''' + sString + ''' ';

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
         dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
         bbt_findClick(Sender);
         GA1001S.Free;
         Exit;
      end;

      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
         dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
         GA1001S.Free;
         bbt_findClick(Sender);
      end;
   end;
end;

procedure TGA9500S.dbed_SSNKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
  if (Key = #13) and (length(dbed_SSN.Text) > 0) then
  begin
    try
      Screen.Cursor := crHourGlass;

      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAINSAMT1300					|
      //	Description	: 성명및주민등록번호로 직원을 조회한다.			|
      //	Relational Table: GAINSAMT,	 					|
      //------------------------------------------------------------------------
      CDSet1.Close;
      CDSet1.SQL.Clear;

      sString := ' SELECT * FROM GAINSAMT '
                +' WHERE SSN = ''' + dbed_SSN.Text + ''' ';

      CDSet1.SQL.Text := sString;
      CDSet1.Open;

      if CDSet1.IsEmpty then
      begin
        ShowMessage('인사정보에 등록된 주민등록번호가 아닙니다 !');
        dbed_SSN.SelectAll;
        dbed_SSN.SetFocus;
        Exit;
      end;

      sString := '';
      CDSetnm.Close;
      CDSetnm.SQL.Clear;

      sString := ' SELECT * FROM GAINSAMT '
                +' WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' ';

      CDSetnm.SQL.Text := sString;
      CDSetnm.Open;

      sString := '';
      CDSet2.Close;
      CDSet2.SQL.Clear;

      sString := ' SELECT * FROM GAMILSET '
                +' WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' ';

      CDSet2.SQL.Text := sString;    //(병역사항)
      CDSet2.Open;

      dbed_SSN.SelectAll;
      dbed_SSN.SetFocus;

    finally
      Screen.Cursor := crDefault;
    end;
  end;    
end;

procedure TGA9500S.BitBtn2Click(Sender: TObject);
var
  wQuery : TADOQuery;
  wRc    : Integer;
  wMgtNo : String;
  sDate  : String;
begin
  with CDSet2 do
    if (Modified) Or ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경된 사항이 있습니다 !'+#13+'변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes :
          CDSet2.Post;
    end;

   if MessageDlg('전체 민방위대원의 년차를 일괄 증가하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
     Exit;

   Try
     Screen.Cursor := crHourGlass;

     wQuery := TADOQuery.Create(Application);
     wQuery.Connection := GADMCOS.ADOConn;
     wRc := begin_work(wQuery);

     wQuery.SQL.Clear;
     //------------------------------------------------------------------------
     //	RPC Name	: gaa_upd_GAMILSETYRADD					|
     //	Description	: 민방위 년차를 일괄 증가한다.			|
     //	Relational Table: GAINSAMT						|
     //------------------------------------------------------------------------
     wQuery.SQL.Text := ' update GAMILSET '
                      + ' set             '
                      + ' MIN_YR =        '
                      + '       MIN_YR+1  '
                      + ' WHERE MIN_IN_DTE is not null '
                      + ' AND MIN_OUT_DTE is null';

     wQuery.ExecSQL ;

   except
     on E: Exception do begin
        wRc := rollback_work(wQuery );
        wQuery.Destroy ;
        ShowMessage('저장 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
        Screen.Cursor := crDefault;
        Exit;
     end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy ;
   Screen.Cursor := crDefault;
   ShowMessage('일괄증가 되었습니다 ');

{   rv := EP4.UpdateRPC.Invoke(GADMCOS.EC31, True);

   if rv < 0 then
   begin
      ShowMessage('실행중 오류로 중지되었습니다. 전산실로 연락하십시요');
   end
   else
   begin
      ShowMessage(IntToStr(rv)+'명에 대한 년차가 증가되었습니다 ');
   end;
}
   if Length(dbed_ID.Text) > 0 then
     bbt_findClick(Sender);
end;

procedure TGA9500S.BitBtn3Click(Sender: TObject);
var
  wQuery : TADOQuery;
  wRc    : Integer;
  wMgtNo : String;
  sDate  : String;
begin
  with CDSet2 do
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경된 사항이 있습니다 !'+#13+'변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes :
           CDSet2.Post;
    end;

   if MessageDlg('전체 민방위대원의 년차를 일괄 감소하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
     Exit;

   Try
     Screen.Cursor := crHourGlass;

     wQuery := TADOQuery.Create(Application);
     wQuery.Connection := GADMCOS.ADOConn;
     wRc := begin_work(wQuery);

     wQuery.SQL.Clear;
     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_upd_GAMILSETYRMIN					|
     //	Description	: 민방위 년차를 일괄 감소한다.			|
     //	Relational Table: GAINSAMT						|
     //-------------------------------------------------------------------------
     wQuery.SQL.Text := ' update GAMILSET '
                      + ' set             '
                      + ' MIN_YR =        '
                      + '       MIN_YR-1  '
                      + ' WHERE MIN_IN_DTE is not null '
                      + ' AND MIN_OUT_DTE is null';

     wQuery.ExecSQL ;

   except
     on E: Exception do begin
        wRc := rollback_work(wQuery );
        wQuery.Destroy ;
        ShowMessage('저장 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
        Screen.Cursor := crDefault;
        Exit;
     end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy ;
   Screen.Cursor := crDefault;
   ShowMessage('일괄감소 되었습니다 ');
   
     {
   rv := EP5.UpdateRPC.Invoke(GADMCOS.EC31, True);

   if rv < 0 then
   begin
      ShowMessage('실행중 오류로 중지되었습니다. 전산실로 연락하십시요');
   end
   else
   begin
      ShowMessage(IntToStr(rv)+'명에 대한 년차가 감소되었습니다 ');
   end;
}
   if Length(dbed_ID.Text) > 0 then
     bbt_findClick(Sender);
end;

procedure TGA9500S.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zip2Click(Sender);
end;

procedure TGA9500S.bbt_zip2Click(Sender: TObject);
var
  sString : String;
begin
   if ( Edit1.Text = '' ) then
      exit;

   Try
     Screen.Cursor := crHourGlass;

     GA9810S := TGA9810S.create(nil);

     GA9810S.CDSetzip.Close;
     GA9810S.CDSetzip.SQL.Clear;

     sString := ' SELECT ZIPCODE, ZIPNM FROM GAZIPNOT '
               +' WHERE ZIPNM LIKE ''%' + Trim(Edit1.Text) + '%'' '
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

procedure TGA9500S.BitBtn5Click(Sender: TObject);
var
  wQuery : TADOQuery;
  wRc    : Integer;
  wMgtNo : String;
  sDate  : String;
  sString : String;
begin
  with CDSet2 do
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경된 사항이 있습니다 !'+#13+'변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes :
           CDSet2.Post;
    end;

   if MessageDlg('6년차 민방위대원을 일괄 삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
     Exit;


   Try
     Screen.Cursor := crHourGlass;

     wQuery := TADOQuery.Create(Application);
     wQuery.Connection := GADMCOS.ADOConn;
     wRc := begin_work(wQuery);

     wQuery.SQL.Clear;
     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_del_GAMILSETBATCH					|
     //	Description	: 민방위 6년차 인원을 일괄 삭제한다.			|
     //	Relational Table: GAINSAMT						|
     //-------------------------------------------------------------------------
     wQuery.SQL.Text := ' delete GAMILSET '
                      + ' where           '
                      + ' MIN_YR = 6      ';

     wQuery.ExecSQL ;

   except
     on E: Exception do begin
        wRc := rollback_work(wQuery );
        wQuery.Destroy ;
        ShowMessage('저장 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
        Screen.Cursor := crDefault;
        Exit;
     end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy ;
   Screen.Cursor := crDefault;
   ShowMessage('일괄삭제 되었습니다 ');

     {   rv := EP6.UpdateRPC.Invoke(GADMCOS.EC31, True);

   if rv < 0 then
   begin
      ShowMessage('실행중 오류로 중지되었습니다. 전산실로 연락하십시요');
   end
   else
   begin
      ShowMessage(IntToStr(rv)+'명이 삭제되었습니다 ');
   end;
}
   CDSetnm.Close;
   CDSetnm.SQL.Clear;
   sString := ' SELECT * FROM GAINSAMT '
             +' WHERE ID = ''1''';

   CDSetnm.SQL.Text := sString;
   CDSetnm.Open;

   CDSet2.Active:= False;   //(병역사항)

   dbed_ID.SelectAll;
   dbed_ID.SetFocus;
end;

procedure TGA9500S.CDSetnmAfterClose(DataSet: TDataSet);
begin
  Edit1.Clear;
end;

procedure TGA9500S.CDSet2AfterClose(DataSet: TDataSet);
begin
  ed_dong.Clear;
end;

procedure TGA9500S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
begin
  if CDSet2.IsEmpty then
    exit;
    
  try
    Screen.Cursor := crHourGlass;

    if MessageDlg('병적사항을 삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
      Exit;

    if Not (CDSet2.IsEmpty) then
      CDSet2.Delete;

    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''1''';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    CDSet2.Active:= False;   //(병역사항)

    ShowMessage('삭제되었습니다 !');

    dbed_ID.SelectAll;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9500S.bbt_clearClick(Sender: TObject);
var
  sString, sID : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    sString := '';
    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''1'' ';
    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    CDSet2.Active:= False;   //(병역사항)
    CDSetmv.Active:= False;

    CDSetnm.Active:= True;    //(인사기본정보)

    dbed_ID.SelectAll;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9500S.CDSet2BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet2.FieldByName('FLAG').AsString := 'M';
    CDSet2.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet2.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet2.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet2,'GAMILSET')
    else if CDSet2.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GAMILSET');

    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9500S.CDSetnmBeforePost(DataSet: TDataSet);
begin
  GADMCOS.CDSet_Sysdate.Active := True;
  CDSetnm.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSetnm.FieldByName('EDIT_ID').Value := s_UserId;
end;

end.



