//------------------------------------------------------------------------------
// 프로그램명 : 동원인력자원관리(GA9600S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, Buttons, ExtCtrls, Spin, ComCtrls, Db, DBClient,
  DBCtrls, Grids, DBGrids, ADODB;

type
  TGA9600S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    BitBtn1: TBitBtn;
    GroupBox1: TGroupBox;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    GroupBox2: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label31: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label1: TLabel;
    GroupBox4: TGroupBox;
    bbt_find: TBitBtn;
    DSnm: TDataSource;
    DS2: TDataSource;
    Label2: TLabel;
    Label4: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    dbed_TEL1: TDBEdit;
    dbed_TEL3: TDBEdit;
    dbed_TEL4: TDBEdit;
    dbed_TEL2: TDBEdit;
    dbed_ID: TDBEdit;
    dbed_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_DEPT_CD: TDBEdit;
    dbed_HANMUN_NM: TDBEdit;
    dbed_Lu_JOBTYPE_CD: TDBEdit;
    dbed_Lu_POSRK_CD: TDBEdit;
    dbed_IN_DTE: TDBEdit;
    Label8: TLabel;
    Label10: TLabel;
    dbed_MILSERVE_SDTE: TDBEdit;
    dbed_MILSERVE_EDTE: TDBEdit;
    DBLCBoxLu_MIL_CLS_CD: TDBLookupComboBox;
    dbed_MIL_NO: TDBEdit;
    DBLCBoxLu_RK_CD: TDBLookupComboBox;
    DBLCBoxLu_MIL_OJT_CD: TDBLookupComboBox;
    DBLCBoxLu_MILDIS_CLS_CD: TDBLookupComboBox;
    DBLCBoxLu_SRVCECLS_CD: TDBLookupComboBox;
    Label40: TLabel;
    dbed_ADDR_ZIP: TDBEdit;
    Label39: TLabel;
    dbed_ADDRZIP: TDBEdit;
    dbed_ADDR: TDBEdit;
    dbed_EXEMP_GRD: TDBEdit;
    dbed_EXEMP_DTE: TDBEdit;
    dbed_CALL_MAN_IDTE: TDBEdit;
    DBLCBox035: TDBLookupComboBox;
    DBLCBox034: TDBLookupComboBox;
    DBLCBox032: TDBLookupComboBox;
    dbed_DTL_DEPT_NM: TDBEdit;
    dbed_APP_LIC_YR: TDBEdit;
    GroupBox5: TGroupBox;
    DS5: TDataSource;
    DBGrid1: TDBGrid;
    dbed_TEL: TDBEdit;
    dbed_APP_LIC_NO: TDBEdit;
    bbt_clear: TBitBtn;
    Label7: TLabel;
    ed_dong: TEdit;
    bbt_zip: TBitBtn;
    DBEdit2: TDBEdit;
    Panel12: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    DTP1: TDateTimePicker;
    Label9: TLabel;
    DBLCBox051: TDBLookupComboBox;
    DBEdit1: TDBEdit;
    Edit1: TEdit;
    bbt_zip2: TBitBtn;
    Label11: TLabel;
    DBEdit3: TDBEdit;
    bbt_delete: TBitBtn;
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
    CDSet2TEL: TStringField;
    CDSet2APP_LIC_NO: TStringField;
    CDSet2Lu_ADDR_ZIP: TStringField;
    CDSet2APP_CLS: TStringField;
    CDSet2ADDR: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet5: TADOQuery;
    CDSet5ID: TStringField;
    CDSet5LIC_CD: TStringField;
    CDSet5LIC_ACQ_DTE: TStringField;
    CDSet5LIC_NO: TStringField;
    CDSet5ORGN_CD: TStringField;
    CDSet5Lu_LIC_CD: TStringField;
    CDSet5Lu_ORGN_CD: TStringField;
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
    CDSet2FLAG: TStringField;
    CDSet2MIN_YR: TIntegerField;
    CDSet2MIN_DUTY: TStringField;
    CDSet2MIL_OJT_NM: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure dbed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_clearClick(Sender: TObject);
    procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_zipClick(Sender: TObject);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DTP1Enter(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure CDSet2BeforeInsert(DataSet: TDataSet);
    procedure dbed_IDChange(Sender: TObject);
    procedure CDSet2NewRecord(DataSet: TDataSet);
    procedure DBLCBox034KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox032KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure dbed_SSNKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet2AfterClose(DataSet: TDataSet);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_zip2Click(Sender: TObject);
    procedure CDSetnmAfterClose(DataSet: TDataSet);
    procedure bbt_deleteClick(Sender: TObject);
    procedure DBLCBox035KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox051KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure CDSetnmBeforePost(DataSet: TDataSet);
    procedure CDSet2BeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9600S: TGA9600S;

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

procedure TGA9600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9600S := nil;
   Action := caFree;
end;

procedure TGA9600S.bbt_closeClick(Sender: TObject);
begin
   GA9600S.Close;
   GA9600S.Free;
end;

procedure TGA9600S.FormShow(Sender: TObject);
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

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet009.Active := False;
      CDSet009.Active := True;

      CDSet013.Active := False;
      CDSet013.Active := True;

      CDSet014.Active := False;
      CDSet014.Active := True;

      CDSet015.Active := False;
      CDSet015.Active := True;

      CDSet016.Active := False;
      CDSet016.Active := True;

      CDSet017.Active := False;
      CDSet017.Active := True;

      CDSet099.Active := False;
      CDSet099.Active := True;

      CDSet024.Active := False;
      CDSet024.Active := True;

      CDSet032.Active := False;
      CDSet032.Active := True;

      CDSet035.Active := False;
      CDSet035.Active := True;

      CDSetZIP.Active := False;
      CDSetZIP.Active := True;

      if CDSet_Sysdate.Active = False then
        CDSet_Sysdate.Active := True;
    end;

    CDSetnm.Insert;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;

end;

procedure TGA9600S.BitBtn1Click(Sender: TObject);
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

procedure TGA9600S.bbt_findClick(Sender: TObject);
var
  sString, sID : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    sID := Trim(dbed_ID.Text);
    sString := '';
    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''' + sID + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    //(병역사항)
    sString := '';
    CDSet2.Close;
    CDSet2.SQL.Clear;
    sString := ' SELECT * FROM GAMILSET '
               +' WHERE ID = ''' + sID + ''' ';
    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    sString := '';
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAQULICT					|
    //	Description	: 자격및면허사항테이블을 조회한다.			|
    //	Relational Table: GAQULICT						|
    //--------------------------------------------------------------------------
    CDSet5.Close;
    CDSet5.SQL.Clear;
    sString := ' SELECT '
              +'   A.ID		ID,	            	   ' //*개인번호*/
              +'   A.LIC_CD	LIC_CD,	        	 ' //*자격면허코드*/
              +'   B.CODNAME	LIC_NM,	         ' //*자격면허명*/
              +'   A.LIC_ACQ_DTE	LIC_ACQ_DTE, ' //*자격면허취득일자*/
              +'   A.LIC_NO	LIC_NO,		         ' //*자격면허인가번호*/
              +'   A.ORGN_CD	ORGN_CD          '
              +' FROM GAQULICT A,              '
              +'      (SELECT * FROM CCCODEST WHERE CODEGUBN=''024'') B '
              +' WHERE A.ID = ''' + sID + ''' '
              +' AND A.LIC_CD *= B.CCD '
              +' ORDER BY A.LIC_ACQ_DTE';

    CDSet5.SQL.Text := sString;
    CDSet5.Open;

    dbed_ID.SelectAll;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9600S.bbt_saveClick(Sender: TObject);
begin
  if CDSetnm.State = dSEdit then
  begin
    CDSetnm.Post;
    ShowMessage('인사기본정보를 수정하였습니다. !');
  end;


  if CDSet2.State in [dsEdit, dsInsert] then
  begin
    CDSet2.Post;
    ShowMessage('저장하였습니다 !');
  end;

  dbed_ID.SelectAll;
  dbed_ID.SetFocus;
end;

procedure TGA9600S.dbed_IDKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_findClick(Sender);
  end;
end;

procedure TGA9600S.bbt_clearClick(Sender: TObject);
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

    CDSet2.Active := False;
    CDSet5.Active := False;

    dbed_ID.SelectAll;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9600S.ed_dongKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zipClick(Sender);
end;

procedure TGA9600S.bbt_zipClick(Sender: TObject);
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

procedure TGA9600S.DTP1CloseUp(Sender: TObject);
begin
  With CDSet2 do
  begin
    Edit;
    FieldByName('CALL_MAN_IDTE').AsString := DateToStr2(DTP1.Date);
  end;
end;

procedure TGA9600S.DTP1Enter(Sender: TObject);
begin
  if Length(CDSet2.FieldByName('CALL_MAN_IDTE').AsString) = 8 then
    DTP1.Date := StrToDate2(CDSet2.FieldByName('CALL_MAN_IDTE').Value)
  else
    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9600S.DBGrid1DblClick(Sender: TObject);
begin
  if (CDSetnm.IsEmpty) or (CDSet5.IsEmpty) then
    Exit;

  if CDSet2.IsEmpty then
    CDSet2.Insert
  else
    CDSet2.Edit;

  DBLCBox034.KeyValue := CDSet5.FieldByName('LIC_CD').AsString;
//  DBLCBox032.KeyValue := CDSet5.FieldByName('ORGN_CD').AsString;
  CDSet2.FieldByName('APP_LIC_CD').AsString := CDSet5.FieldByName('LIC_CD').AsString;
  CDSet2.FieldByName('APP_LIC_ORG').AsString := CDSet5.FieldByName('ORGN_CD').AsString;
  CDSet2.FieldByName('APP_LIC_NO').AsString := CDSet5.FieldByName('LIC_NO').AsString;
  CDSet2.FieldByName('APP_LIC_YR').AsString := Copy(CDSet5.FieldByName('LIC_ACQ_DTE').AsString,1,4);
end;

procedure TGA9600S.CDSet2BeforeInsert(DataSet: TDataSet);
begin
  if CDSetnm.IsEmpty then
  begin
    CDSet2.Cancel;
    Exit;
  end;
  
  ed_dong.Clear;
end;

procedure TGA9600S.dbed_IDChange(Sender: TObject);
begin
  if CDSet2.Active then
    CDSet2.Active := False;

  if CDSet5.Active then
    CDSet5.Active := False;
end;

procedure TGA9600S.CDSet2NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
  ed_dong.Clear;
end;

procedure TGA9600S.DBLCBox034KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBox034.KeyValue := '';
    CDSet2.Edit;
    CDSet2.FieldByName('APP_LIC_CD').AsString := '';
  end;
end;

procedure TGA9600S.DBLCBox032KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBox032.KeyValue := '';
    CDSet2.Edit;
    CDSet2.FieldByName('APP_LIC_ORG').AsString := '';
  end;
end;

procedure TGA9600S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   if (Key = #13) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
      GA1001S := TGA1001S.Create(Self);

      sString := Trim(dbed_NM.Text)+'%';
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

procedure TGA9600S.dbed_SSNKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
  if (Key = #13) and (length(dbed_SSN.Text) > 0) then
  begin
    try
      Screen.Cursor := crHourGlass;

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

procedure TGA9600S.CDSet2AfterClose(DataSet: TDataSet);
begin
  ed_dong.Clear;
end;

procedure TGA9600S.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zip2Click(Sender);
end;

procedure TGA9600S.bbt_zip2Click(Sender: TObject);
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

procedure TGA9600S.CDSetnmAfterClose(DataSet: TDataSet);
begin
  Edit1.Clear;
end;

procedure TGA9600S.bbt_deleteClick(Sender: TObject);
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

    sString := '';
    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''1'' ';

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

procedure TGA9600S.DBLCBox035KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBox035.KeyValue := '';
    CDSet2.Edit;
    CDSet2.FieldByName('APP_JOBTYPE_CD').AsString := '';
  end;
end;

procedure TGA9600S.DBLCBox051KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBox051.KeyValue := '';
    CDSet2.Edit;
    CDSet2.FieldByName('APP_CLS').AsString := '';
  end;
end;

procedure TGA9600S.CDSet2BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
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

procedure TGA9600S.CDSetnmBeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSetnm.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSetnm.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;

    iResult := FAllTableFieldUpdateQuery_I(CDSetnm,'GAINSAMT');

    if iResult <> 'OK' then CDSetnm.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9600S.CDSet2BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet2,'GAMILSET');

    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
