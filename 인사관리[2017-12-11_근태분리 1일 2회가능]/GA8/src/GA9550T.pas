//------------------------------------------------------------------------------
// 프로그램명 : 예비군관리(GA9550S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9550T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, DBCtrls,
  Db, DBClient, DBGrids, ADODB;

type
  TGA9550S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    bbt_find: TBitBtn;
    DSnm: TDataSource;
    DS2: TDataSource;
    GroupBox2: TGroupBox;
    Label13: TLabel;
    Label32: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label60: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    DBLCBoxLu_RK_CD: TDBLookupComboBox;
    dbed_MIL_NO: TDBEdit;
    DBLCBoxLu_MIL_CLS_CD: TDBLookupComboBox;
    DBLCBoxLu_SRVCECLS_CD: TDBLookupComboBox;
    DBLCBoxLu_MIL_OJT_CD: TDBLookupComboBox;
    dbed_MILSERVE_SDTE: TDBEdit;
    dbed_MILSERVE_EDTE: TDBEdit;
    DBLCBoxLu_MILDIS_CLS_CD: TDBLookupComboBox;
    GroupBox3: TGroupBox;
    Label81: TLabel;
    Label85: TLabel;
    Label84: TLabel;
    Label82: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    dbed_ID: TDBEdit;
    dbed_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_IN_DTE: TDBEdit;
    dbed_Lu_JOBTYPE_CD: TDBEdit;
    dbed_HANMUN_NM: TDBEdit;
    dbed_ADDR_ZIP: TDBEdit;
    dbed_ADDRZIP: TDBEdit;
    dbed_ADDR: TDBEdit;
    Label7: TLabel;
    dbed_Lu_POSRK_CD: TDBEdit;
    Label19: TLabel;
    dbed_DEPT_CD: TDBEdit;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label38: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    dbed_TEL1: TDBEdit;
    dbed_TEL3: TDBEdit;
    dbed_TEL4: TDBEdit;
    dbed_TEL2: TDBEdit;
    GroupBox4: TGroupBox;
    Label9: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    Label18: TLabel;
    dbed_1: TDBEdit;
    dbed_2: TDBEdit;
    dbed_MIL_DIS_UNT: TDBEdit;
    dbed_MIL_DIS_ORD: TDBEdit;
    dbed_MIL_DIS_DUTY: TDBEdit;
    dbed_CALL_UNT_NM: TDBEdit;
    dbed_Lu_APP_LIC_CD: TDBEdit;
    DBLCBoxLu_VET_CLS: TDBLookupComboBox;
    Label2: TLabel;
    EditYearCount: TEdit;
    Label37: TLabel;
    dbed_ABO: TDBEdit;
    dbed_PY_BOOK_1: TDBEdit;
    Panel12: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    bbt_delete: TBitBtn;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    Label20: TLabel;
    ed_dong: TEdit;
    bbt_zip: TBitBtn;
    DBEdit2: TDBEdit;
    DBEdit1: TDBEdit;
    ed_dong1: TEdit;
    bbt_zip2: TBitBtn;
    Label21: TLabel;
    DBEdit3: TDBEdit;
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
    CDSet2: TADOQuery;
    CDSet2Lu_APP_LIC_CD: TStringField;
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
    CDSet2Lu_VET_CLS: TStringField;
    CDSet2TEL: TStringField;
    CDSet2FLAG: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet2ADDR: TStringField;
    CDSet2APP_LIC_NO: TStringField;
    CDSet2Lu_ADDR_ZIP: TStringField;
    CDSet2MIL_OJT_NM: TStringField;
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
    CDSetnmHGHT: TBCDField;
    CDSetnmBWT: TBCDField;
    CDSetnmPTM_WKTM: TBCDField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2PY_BOOK_1: TStringField;
    CDSet2APP_CLS: TStringField;
    CDSet2MIN_YR: TIntegerField;
    CDSet2MIN_DUTY: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure CDSet2NewRecord(DataSet: TDataSet);
    procedure DTP1Enter(Sender: TObject);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DTP2Enter(Sender: TObject);
    procedure DTP2CloseUp(Sender: TObject);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure dbed_SSNKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet2AfterClose(DataSet: TDataSet);
    procedure DBLCBoxLu_VET_CLSKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_zipClick(Sender: TObject);
    procedure bbt_zip2Click(Sender: TObject);
    procedure ed_dong1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSetnmAfterClose(DataSet: TDataSet);
    procedure CDSet2AfterOpen(DataSet: TDataSet);
    procedure dbed_NMChange(Sender: TObject);
    procedure dbed_SSNChange(Sender: TObject);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure ed_IDChange(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9550S: TGA9550S;

implementation

uses
    GA1001T,
    GA1300T,
    GA9810T,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA9550S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9550S := nil;
   Action := caFree;
end;

procedure TGA9550S.bbt_closeClick(Sender: TObject);
begin
  GA9550S.Close;
  GA9550S.Free;
end;

procedure TGA9550S.FormShow(Sender: TObject);
var
  sString : String;
begin
   with GADMCOS do
   begin
     CDSet005.Active := True;
     CDSet007.Active := True;
     CDSet009.Active := True;
     CDSet013.Active := True;
     CDSet014.Active := True;
     CDSet015.Active := True;
     CDSet016.Active := True;
     CDSet017.Active := True;
     CDSet018.Active := True;
     CDSet034.Active := True;
     CDSet036.Active := True;
     CDSet051.Active := True;
     CDSetZIP.Active := True;
     CDSet099.Active := True;
   end;

  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  //#+------------------------------------------------------------------------
  //#|	RPC Name	: gaa_sel_GAINSAMT1300					|
  //#|	Description	: 성명및주민등록번호로 직원을 조회한다.			|
  //#|	Relational Table: GAINSAMT,	 					|
  //#+------------------------------------------------------------------------
  CDSetnm.Close;
  CDSetnm.SQL.Clear;
  sString := ' SELECT * FROM GAINSAMT '
            +' WHERE ID = ''1'' ';

  CDSetnm.SQL.Text := sString;
  CDSetnm.Open;

//기본을 Insert모드로 세팅한다.
//  CDSetnm.Insert;
  dbed_ID.SetFocus;
end;

procedure TGA9550S.BitBtn1Click(Sender: TObject);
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

procedure TGA9550S.bbt_findClick(Sender: TObject);
var
  s_ID, sString : String;
begin
  if Length(dbed_ID.Text) = 0 then
    Exit;
    
  try
    Screen.Cursor := crHourGlass;

    s_ID := Trim(dbed_ID.Text);
    //------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAINSAMT1300					|
    //	Description	: 성명및주민등록번호로 직원을 조회한다.			|
    //	Relational Table: GAINSAMT,	 					|
    //------------------------------------------------------------------------
    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''' + s_ID + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    //------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAMILSET9550					|
    //	Description	: 병역예비군민방위동원사항테이블을 조회한다.	|
    //	Relational Table: GAMILSET						|
    //------------------------------------------------------------------------
    sString := '';
    CDSet2.Close;
    CDSet2.SQL.Clear;
    sString := ' SELECT A.*, B.PY_BOOK_1	PY_BOOK_1 '
              +' FROM GAMILSET A, GBMOSALT B '
              +' WHERE 	A.ID = ''' + s_ID + ''' '
              +' AND	A.ID *= B.ID ';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    if CDSetnm.IsEmpty then
    begin
      ShowMessage('인사기본정보에 등록된 개인번호가 아닙니다 !');
      Exit;
    end;

  finally
    Screen.Cursor := crDefault ;
    dbed_ID.SelectAll;
    dbed_ID.SetFocus;
  end;
end;

procedure TGA9550S.bbt_saveClick(Sender: TObject);
begin
  if CDSetnm.State in [DsEdit, DsInsert] then
  begin
    CDSetnm.Post;
    ShowMessage('인사기본정보를 수정하였습니다 !');
  end;
  
  if CDSet2.State in [DsEdit, DsInsert] then
  begin
    CDSet2.Post;

    ShowMessage('예비군사항을 저장하였습니다 !');
    dbed_ID.SelectAll;
    dbed_ID.SetFocus;
  end;
end;

procedure TGA9550S.bbt_deleteClick(Sender: TObject);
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

    dbed_ID.SelectAll;
    dbed_ID.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9550S.CDSet2NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
end;

procedure TGA9550S.DTP1Enter(Sender: TObject);
begin
  if Length(CDSet2.FieldByName('VET_IN_DTE').AsString) = 8 then
    DTP1.Date := StrToDate2(CDSet2.FieldByName('VET_IN_DTE').Value)
  else
    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9550S.DTP1CloseUp(Sender: TObject);
begin
  With CDSet2 do
  begin
    Edit;
    FieldByName('VET_IN_DTE').AsString := DateToStr2(DTP1.Date);
  end;
end;

procedure TGA9550S.DTP2Enter(Sender: TObject);
begin
  if Length(CDSet2.FieldByName('VET_OUT_DTE').AsString) = 8 then
    DTP2.Date := StrToDate2(CDSet2.FieldByName('VET_OUT_DTE').Value)
  else
    DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9550S.DTP2CloseUp(Sender: TObject);
begin
  With CDSet2 do
  begin
    Edit;
    FieldByName('VET_OUT_DTE').AsString := DateToStr2(DTP2.Date);
  end;
end;

procedure TGA9550S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   if (Key = #13) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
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
      if ( GA1001S.CDSetnm.IsEmpty ) then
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

procedure TGA9550S.dbed_SSNKeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
  if (Key = #13) and (length(dbed_SSN.Text) > 0) then
  begin
    try
      Screen.Cursor := crHourGlass;

      //#+------------------------------------------------------------------------
      //#|	RPC Name	: gaa_sel_GAINSAMT1300					|
      //#|	Description	: 성명및주민등록번호로 직원을 조회한다.			|
      //#|	Relational Table: GAINSAMT,	 					|
      //#+------------------------------------------------------------------------
      //(인사기본정보)
      sString := ' SELECT  '
                +'    ID,  '       	//*Y*/
                +'    NM,	 '        //*성명*/
                +'    HANMUN_NM,  '	//*한문성명*/
                +'    SSN,		    ' //*주민등록번호*/
                +'    JOBTYPE_CD, '	//*현재직종코드*/
                +'    POSRK_CD,	  ' //*현재직급코드*/
                +'    DEPT_CD,	  ' //*부서코드*/
                +'    IN_DTE,	    ' //*입사일자*//*퇴직일자*/
                +'    RET_DTE     '
                +' FROM GAINSAMT '
                +' AND SSN LIKE ''' + Trim(dbed_SSN.Text) + '%'' '
  //              +'AND DEPT_CD = NVL($DEPT_CD_I[CHAR], DEPT_CD )
                +' ORDER BY NM, RET_DTE DESC,JOBTYPE_CD ASC,POSRK_CD,ID ASC';

      CDSet1.SQL.Text := sString;
      CDSet1.Open;

      if CDSet1.IsEmpty then
      begin
        ShowMessage('인사정보에 등록된 주민등록번호가 아닙니다 !');
        dbed_SSN.SelectAll;
        dbed_SSN.SetFocus;

        Exit;
      end;

      //#+------------------------------------------------------------------------
      //#|	RPC Name	: gaa_sel_GAINSAMT1300					|
      //#|	Description	: 성명및주민등록번호로 직원을 조회한다.			|
      //#|	Relational Table: GAINSAMT,	 					|
      //#+------------------------------------------------------------------------
      CDSetnm.Close;
      CDSetnm.SQL.Clear;
      sString := ' SELECT * FROM GAINSAMT '
                +' WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' ';

      CDSetnm.SQL.Text := sString;
      CDSetnm.Open;

      //#+------------------------------------------------------------------------
      //#|	RPC Name	: gaa_sel_GAMILSET9550					|
      //#|	Description	: 병역예비군민방위동원사항테이블을 조회한다.	|
      //#|	Relational Table: GAMILSET						|
      //#+------------------------------------------------------------------------
      sString := '';
      CDSet2.Close;
      CDSet2.SQL.Clear;
      sString := ' SELECT A.*, B.PY_BOOK_1 PY_BOOK_1 '
                +' FROM GAMILSET A, GBMOSALT B '
                +' WHERE 	A.ID = ''' + CDSet1.FieldByName('ID').AsString + ''' '
                +' AND	A.ID = B.ID ';

      CDSet2.SQL.Text := sString;
      CDSet2.Open;

      dbed_SSN.SelectAll;
      dbed_SSN.SetFocus;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA9550S.CDSet2AfterClose(DataSet: TDataSet);
begin
  ed_dong.Clear;
  EditYearCount.Clear;
  DTP1.Enabled := False;
  DTP2.Enabled := False;
  ed_dong.Enabled := False;
  bbt_zip.Enabled := False;
end;

procedure TGA9550S.DBLCBoxLu_VET_CLSKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBoxLu_VET_CLS.KeyValue := '';
    CDSet2.Edit;
    CDSet2.FieldByName('VET_CLS').AsString := '';
  end;
end;

procedure TGA9550S.ed_dongKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zipClick(Sender);
end;

procedure TGA9550S.bbt_zipClick(Sender: TObject);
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
       CDSet2.Edit;
       CDSet2.FieldByName('DONG_CD').Value :=  GA9810S.CDSetzip.FieldByName('ZIPCODE').Value ;
     end;

   finally
     GA9810S.Free;
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA9550S.bbt_zip2Click(Sender: TObject);
var
  sString : String;
begin
   if ( ed_dong1.Text = '' ) then
      exit;

   Try
     Screen.Cursor := crHourGlass;

     GA9810S := TGA9810S.create(nil);

     GA9810S.CDSetzip.Close;
     GA9810S.CDSetzip.SQL.Clear;

     sString := ' SELECT ZIPCODE, ZIPNM FROM GAZIPNOT '
               +' WHERE ZIPNM LIKE ''%' + Trim(ed_dong1.Text) + '%'' '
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

procedure TGA9550S.ed_dong1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zip2Click(Sender);
end;

procedure TGA9550S.CDSetnmAfterClose(DataSet: TDataSet);
begin
  ed_dong1.Clear;
end;

procedure TGA9550S.CDSet2AfterOpen(DataSet: TDataSet);
begin
  DTP1.Enabled := True;
  DTP2.Enabled := True;
  ed_dong.Enabled := True;
  bbt_zip.Enabled := True;

//연차를 계산한다( 현재년도 - 전역년도 +1 )
   if Length(CDSet2.FieldByName('MILSERVE_EDTE').AsString) > 0 then
   begin
     EditYearCount.Text :=
       IntToStr(StrToInt(FormatDateTime('yyyy', Now))
                - StrToInt(FormatDateTime('yyyy', StrToDate2(dbed_MILSERVE_EDTE.Text)))
                + 1 );
   end;
end;

procedure TGA9550S.dbed_NMChange(Sender: TObject);
begin
  if CDSet2.Active then
    CDSet2.Active := False;
end;

procedure TGA9550S.dbed_SSNChange(Sender: TObject);
begin
  if CDSet2.Active then
    CDSet2.Active := False;
end;

procedure TGA9550S.CDSet2BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet2.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet2.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
{    if CDSet2.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet2,'GAMILSET')
    else if CDSet2.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GAMILSET');

    if iResult <> 'OK' then CDSet2.Cancel;
}
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9550S.ed_IDKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    bbt_findClick(Sender);
end;

procedure TGA9550S.ed_IDChange(Sender: TObject);
begin
  if CDSet2.Active then
    CDSet2.Active := False;
end;

end.
