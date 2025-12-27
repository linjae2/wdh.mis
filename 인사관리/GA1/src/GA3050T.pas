// 프로그램명 : 상훈사항일괄입력(GA3050S)
unit GA3050T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Grids, DBGrids, Buttons, ExtCtrls, DBGridEH, ComCtrls,
  DBCtrls, Db, DBClient, Spin, ADODB, Variants;

type
  TGA3050S = class(TForm)
    GroupBox1: TGroupBox;
    bbt_find: TBitBtn;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    GroupBox2: TGroupBox;
    bbt_find2: TBitBtn;
    DBGrid2: TDBGrid;
    DS_s: TDataSource;
    DTP_from: TDateTimePicker;
    DTP_to: TDateTimePicker;
    Label3: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    DBLCBox044: TDBLookupComboBox;
    Label1: TLabel;
    DTP_GIV_DTE: TDateTimePicker;
    bbt_save: TBitBtn;
    SpinEdit_ADDPTS: TSpinEdit;
    Label5: TLabel;
    bbt_delete: TBitBtn;
    bbt_input: TBitBtn;
    bbt_SelectAll: TBitBtn;
    bbt_CancelAll: TBitBtn;
    Pnl_Progress: TPanel;
    PBar1: TProgressBar;
    stic_Text: TStaticText;
    pl_Wait2: TPanel;
    Label10: TLabel;
    bbt_close: TBitBtn;
    bbt_clear: TBitBtn;
    Label6: TLabel;
    ed_ID: TEdit;
    DSnm: TDataSource;
    CDSet1: TADOQuery;
    CDSet1Lu_GIV_ORGN_CD: TStringField;
    CDSet1Lu_AWARD_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1CalcNo: TIntegerField;
    CDSet_s: TADOQuery;
    CDSet_sLu_DEPT_CD: TStringField;
    CDSet_sLu_ADDR_ZIP: TStringField;
    CDSet_sLu_JOBTYPE_CD: TStringField;
    CDSet_sLu_POSRK_CD: TStringField;
    CDSet_sLu_JOB_CD: TStringField;
    CDSet_sLu_BRANCH_CD: TStringField;
    CDSet_sLu_ENTR_CLS_CD: TStringField;
    CDSet_sLu_BOHUN_CD: TStringField;
    CDSet_sLu_ADDR1_CD: TStringField;
    CDSet_sLu_RELA_HCD: TStringField;
    CDSet_sLu_RLIGN_NM: TStringField;
    CDSet_sLu_HOBBY_CD: TStringField;
    CDSet_sLu_PA_PLACE_CD: TStringField;
    CDSet_sID: TStringField;
    CDSet_sNM: TStringField;
    CDSet_sENG_NM: TStringField;
    CDSet_sHANMUN_NM: TStringField;
    CDSet_sSSN: TStringField;
    CDSet_sBRTH: TStringField;
    CDSet_sSEX_CLS: TStringField;
    CDSet_sJOBTYPE_CD: TStringField;
    CDSet_sPOSRK_CD: TStringField;
    CDSet_sPYSTEP: TStringField;
    CDSet_sDUTY_CD1: TStringField;
    CDSet_sPOS_DTE1: TStringField;
    CDSet_sDUTY_CD2: TStringField;
    CDSet_sPOS_DTE2: TStringField;
    CDSet_sDUTY_CD3: TStringField;
    CDSet_sPOS_DTE3: TStringField;
    CDSet_sDUTY_CD4: TStringField;
    CDSet_sPOS_DTE4: TStringField;
    CDSet_sDUTY_CD5: TStringField;
    CDSet_sPOS_DTE5: TStringField;
    CDSet_sJOB_CD: TStringField;
    CDSet_sBRANCH_CD: TStringField;
    CDSet_sCOST_UNT_CD: TStringField;
    CDSet_sENTR_CLS_CD: TStringField;
    CDSet_sPYSTEP_DTE: TStringField;
    CDSet_sIN_DTE: TStringField;
    CDSet_sBLN_DTE: TStringField;
    CDSet_sPOSRK_DTE: TStringField;
    CDSet_sBOHUN_CD: TStringField;
    CDSet_sBOHUN_NO: TStringField;
    CDSet_sHDC_CD: TStringField;
    CDSet_sHDC_TYPE: TStringField;
    CDSet_sRET_DTE: TStringField;
    CDSet_sADDR1_CD: TStringField;
    CDSet_sHOUSE_HNM: TStringField;
    CDSet_sRELA_HCD: TStringField;
    CDSet_sHOUSEH_NAM: TStringField;
    CDSet_sBONKWAN: TStringField;
    CDSet_sRLIGN_NM: TStringField;
    CDSet_sHOBBY_CD: TStringField;
    CDSet_sHOUSING_YN: TStringField;
    CDSet_sMRY: TStringField;
    CDSet_sABO: TStringField;
    CDSet_sADDR: TStringField;
    CDSet_sADDR_ZIP: TStringField;
    CDSet_sHOUSE_TEL: TStringField;
    CDSet_sDEPT_CD: TStringField;
    CDSet_sPA_DUTY_YN: TStringField;
    CDSet_sPA_PLACE_CD: TStringField;
    CDSet_sPA_FROM: TStringField;
    CDSet_sPA_TO: TStringField;
    CDSet_sSUSPN_YN: TStringField;
    CDSet_sSUSPN_FROM: TStringField;
    CDSet_sSUSPN_TO: TStringField;
    CDSet_sPPTIME_FROM: TStringField;
    CDSet_sPPTIME_TO: TStringField;
    CDSet_sINTEL: TStringField;
    CDSet_sPAGER_NO: TStringField;
    CDSet_sHPHONE_NO: TStringField;
    CDSet_sADDR2: TStringField;
    CDSet_sPREV_ID: TStringField;
    CDSet_sUNION_YN: TStringField;
    CDSet_sLICNO: TStringField;
    CDSet_sREGIT_NO: TStringField;
    CDSet_sLu_HDC_CD: TStringField;
    CDSet_sLu_HDC_TYPE: TStringField;
    CDSet_sBOHUN_ORG: TStringField;
    CDSet_sJIK_CD: TStringField;
    CDSet_sLu_COST_UNT_CD: TStringField;
    CDSet_sCa_NO: TIntegerField;
    CDSet_sCalcNo: TIntegerField;
    CDSetnm: TADOQuery;
    CDSetnmLu_ADDR_ZIP: TStringField;
    CDSetnmLu_HDC_CD: TStringField;
    CDSetnmLu_HDC_TYPE: TStringField;
    CDSetnmLu_DUTY_CD1: TStringField;
    CDSetnmLu_DUTY_CD2: TStringField;
    CDSetnmLu_DUTY_CD3: TStringField;
    CDSetnmLu_DUTY_CD4: TStringField;
    CDSetnmLu_DUTY_CD5: TStringField;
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
    CDSet_sBRTH_CLS: TStringField;
    CDSet_sPOS_EDTE1: TStringField;
    CDSet_sPOS_EDTE2: TStringField;
    CDSet_sPOS_EDTE3: TStringField;
    CDSet_sPOS_EDTE4: TStringField;
    CDSet_sPOS_EDTE5: TStringField;
    CDSet_sHGHT: TBCDField;
    CDSet_sBWT: TBCDField;
    CDSet_sPTM_WKTM: TBCDField;
    CDSet_sEMAIL_ADDR: TStringField;
    CDSet_sBLN_DP: TStringField;
    CDSet_sBLN_DP1: TStringField;
    CDSet_sBLN_DP2: TStringField;
    CDSet_sBLN_DP3: TStringField;
    CDSet_sPTR_ACT_YN: TStringField;
    CDSet_sCLNC_ACT_YN: TStringField;
    CDSet_sEDIT_DTE: TStringField;
    CDSet_sEDIT_ID: TStringField;
    CDSet_sPWD: TStringField;
    CDSet_sINSA_CLS: TStringField;
    CDSet_sPOS_SDTE1: TStringField;
    CDSet_sPOS_SDTE2: TStringField;
    CDSet_sPOS_SDTE3: TStringField;
    CDSet_sPOS_SDTE4: TStringField;
    CDSet_sPOS_SDTE5: TStringField;
    CDSet_sGUN_BO: TStringField;
    CDSet_sJOBTYPE_ENM: TStringField;
    CDSet_sDUTY_OLDCD1: TStringField;
    CDSet_sHOBBY: TStringField;
    CDSet_sGAUN: TStringField;
    CDSet_sGIJANG: TStringField;
    CDSet_sSOMEA: TStringField;
    CDSet_sCHK_YN: TIntegerField;
    CDSet1IN_DTE: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1GIV_DTE: TStringField;
    CDSet1AWARD_CD: TStringField;
    CDSet1ADDPTS: TBCDField;
    CDSet1GIV_ORGN_CD: TStringField;
    CDSet1THN_POSRK_CD: TStringField;
    CDSet1THN_DEPT_CD: TStringField;
    CDSet1THN_JOBTYPE_CD: TStringField;
    CDSet1REM: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    BitBtn1: TBitBtn;
    ed_NAME: TEdit;
    Label7: TLabel;
    Bevel1: TBevel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_find2Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure DBGrid2DblClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_SelectAllClick(Sender: TObject);
    procedure bbt_CancelAllClick(Sender: TObject);
    procedure CDSet_sCalcFields(DataSet: TDataSet);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBLCBox044Click(Sender: TObject);
    procedure DTP_GIV_DTEChange(Sender: TObject);
    procedure SpinEdit_ADDPTSChange(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure bbt_clearClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA3050S: TGA3050S;

implementation

uses
    GA1000T, GA1001T, GADMCOT, PCLASS2,  mUtils ;

{$R *.DFM}

procedure TGA3050S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3050S := nil;
   Action  := caFree;
end;

procedure TGA3050S.bbt_closeClick(Sender: TObject);
begin
   GA3050S.Close;
   GA3050S.Free;
end;

procedure TGA3050S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    with GADMCOS do
    begin
      CDSetZIP.Active := False;
      CDSetZIP.Active := True;
      //직종
      CDSet005.Active := False;
      CDSet005.Active := True;
      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;
      // 직무
      CDSet009.Active := False;
      CDSet009.Active := True;
      // 발령구분
      CDSet010.Active := False;
      CDSet010.Active := True;
      //
      CDSet011.Active := False;
      CDSet011.Active := True;
      // 가족관계
      CDSet012.Active := False;
      CDSet012.Active := True;
      // 종교
      CDSet027.Active := False;
      CDSet027.Active := True;
      // 취미
      CDSet028.Active := False;
      CDSet028.Active := True;
      // 수여기관
      CDSet032.Active := False;
      CDSet032.Active := True;
      // 원적
      CDSet040.Active := False;
      CDSet040.Active := True;
      // 파견지명
      CDSet041.Active := False;
      CDSet041.Active := True;
      // 보훈대상자등급
      CDSet042.Active := False;
      CDSet042.Active := True;
      // 장애대상자등급
      CDSet043.Active := False;
      CDSet043.Active := True;
      // 상훈
      CDSet044.Active := False;
      CDSet044.Active := True;
      // 장애유형
      CDSet045.Active := False;
      CDSet045.Active := True;

      CDSet099.Active := False;
      CDSet099.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      // 현 시스템의 일자를 가져온다.
      DTP_from.Date    := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_to.Date      := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_GIV_DTE.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3050S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   try
     Screen.Cursor := crHourGlass ;

     pl_Wait2.Visible := True;

     sysDelay(1);

     //--------------------------------------------------------------------
     // Description	: 상훈사항일괄입력화면에서 조회한다
     // Relational Table: GAAWARDT, GAINSAMT
     //--------------------------------------------------------------------
     CDSet1.Close;
     CDSet1.SQL.Clear;

     sString := ' SELECT B.IN_DTE	IN_DTE, B.DEPT_CD	DEPT_CD, B.JOBTYPE_CD	JOBTYPE_CD,      '
               +'        B.POSRK_CD	POSRK_CD, B.NM	NM, A.ID	ID, A.GIV_DTE	GIV_DTE,       '
               +'        A.AWARD_CD	AWARD_CD, A.ADDPTS	ADDPTS, A.GIV_ORGN_CD	GIV_ORGN_CD, '
               +'        A.THN_POSRK_CD	THN_POSRK_CD, A.THN_DEPT_CD	THN_DEPT_CD,           '
               +'        A.THN_JOBTYPE_CD	THN_JOBTYPE_CD, A.REM	REM,                       '
               +'        A.EDIT_DTE EDIT_DTE, A.EDIT_ID EDIT_ID                            '
               +'   FROM GAAWARDT A, GAINSAMT B                                            '
               +'  WHERE A.ID = B.ID                                                       '
               +'    AND A.GIV_DTE = ''' + DateToStr2(DTP_GIV_DTE.Date) + ''' ';

     if (DBLCBox044.Text <> '') then
       sString := sString + ' AND A.AWARD_CD = ''' + DBLCBox044.KeyValue + ''' ';

     sString := sString +' ORDER BY A.ID';

     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     //조회조건에 입사일 선택
     //--------------------------------------------------------------------
     // Description	: 직원테이블을 조회한다.(근속자	)
     // Relational Table: GAINSAMT
     //--------------------------------------------------------------------
     CDSet_s.Active := False;
     CDSet_s.SQL.Clear;

     CDSet_s.SQL.Text := ' SELECT *, NULL CHK_YN FROM GAINSAMT '
                        +' WHERE IN_DTE BETWEEN ''' + DateToStr2(DTP_from.Date) + ''' AND ''' + DateToStr2(DTP_to.Date) + ''' '
                        +' ORDER BY ID';

     CDSet_s.Active:= True;

     if CDSet_s.IsEmpty then
     begin
       pl_Wait2.Visible := False;
       MessageDlg('직원이 없습니다.', mtWarning, [mbOk], 0);
       Exit;
     end;

   finally
     Screen.Cursor := crDefault ;
     pl_Wait2.Visible := False;
   end;
end;

procedure TGA3050S.bbt_find2Click(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;

    //--------------------------------------------------------------------
    // Description	: 상훈사항일괄입력화면에서 조회한다
    // Relational Table: GAAWARDT, GAINSAMT
    //--------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT B.IN_DTE IN_DTE, B.DEPT_CD	DEPT_CD, B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD POSRK_CD, B.NM	NM, A.* '
              +' FROM GAAWARDT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.GIV_DTE = ''' + DateToStr2(DTP_GIV_DTE.Date) + ''' ';

            if (DBLCBox044.KeyValue <> NULL) Or (DBLCBox044.Text <> '') then
              sString := sString + ' AND A.AWARD_CD = ''' + DBLCBox044.KeyValue + ''' ';

            sString := sString +' ORDER BY A.ID';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
      Exit;
    end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA3050S.DBGrid2DblClick(Sender: TObject);
begin
  if CDSet_s.IsEmpty then
    Exit;

  if DBLCBox044.Text = '' then
  begin
    MessageDlg('근속상훈명과 포상일자로 먼저 조회하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;

  if CDSet1.State = dsInactive then
  begin
    MessageDlg('근속상훈명과 포상일자로 먼저 조회하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;

   if ( CDSet_s.FieldByName('CHK_YN').Value = NULL ) then
   begin
      with CDSet1 do
      begin
        if Locate('ID', CDSet_s.FieldByName('ID').Value, []) then
        begin
          ShowMessage('이미 선정된 직원입니다.');
          Exit;
        end;

        //근속상훈명과 날짜가  바뀌었는지 첵크
        CDSet1.First;
        CDSet1.DisableControls;
        while not CDSet1.EOF do
        begin
          if ( CDSet1.FieldByName('GIV_DTE').AsString <> DateToStr2(DTP_GIV_DTE.Date)) then
          begin
            MessageDlg('포상일자는 동일해야 합니다.', mtWarning, [mbOk], 0);
            CDSet1.EnableControls;
            Exit;
          end;
          if ( CDSet1.FieldByName('AWARD_CD').AsString <> DBLCBox044.KeyValue) then
          begin
            MessageDlg('근속상훈명은 동일해야 합니다.', mtWarning, [mbOk], 0);
            CDSet1.EnableControls;
            Exit;
          end;
          if ( CDSet1.FieldByName('ADDPTS').AsString <> (SpinEdit_ADDPTS.Text)) then
          begin
            MessageDlg('가점은 동일해야 합니다.', mtWarning, [mbOk], 0);
            CDSet1.EnableControls;
            Exit;
          end;
          CDSet1.Next;
       end;
       CDSet1.EnableControls;

       CDSet_s.Edit;
       Append;
       //대상자Grid에 없는 정보는 기본정보에서 대입한다.
       FieldByName('ID').Value             := CDSet_s.FieldByName('ID').Value;
       FieldByName('NM').Value             := CDSet_s.FieldByName('NM').Value;
       FieldByName('IN_DTE').Value         := CDSet_s.FieldByName('IN_DTE').Value;
       FieldByName('GIV_DTE').Value        := DateToStr2(DTP_GIV_DTE.Date);
       FieldByName('AWARD_CD').Value       := DBLCBox044.KeyValue;
       FieldByName('ADDPTS').Value         := SpinEdit_ADDPTS.Value;
       FieldByName('THN_POSRK_CD').Value   := CDSet_s.FieldByName('POSRK_CD').Value;
       FieldByName('THN_DEPT_CD').Value    := CDSet_s.FieldByName('DEPT_CD').Value;
       FieldByName('THN_JOBTYPE_CD').Value := CDSet_s.FieldByName('JOBTYPE_CD').Value;
     end;
   end
   else
   begin
      MessageDlg('이미 추가된 인원입니다 !', mtWarning, [mbOk], 0);
      Exit;
   end;

  if CDSet1.State = dsInactive then
  begin
    ShowMessage('조회하세요');
    Exit;
  end;
end;

procedure TGA3050S.bbt_saveClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crSQLWait;

    if CDSet1.State in [DsInsert, DsEdit] then
       CDSet1.Post;

  finally
    Screen.Cursor := crArrow;
  end;
end;

procedure TGA3050S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then Exit;

  case MessageDlg('삭제하시겠습니까 ?', mtConfirmation,
           [mbYes, mbNo], 0) of
    mrYes :
      CDset1.Delete;
  end;
end;

procedure TGA3050S.bbt_inputClick(Sender: TObject);
var
  TempBookmark: TBookMark;
  i : Integer;
begin
  if CDSet_s.IsEmpty then Exit;

  with DBgrid2.SelectedRows do
  begin
    if Count = 0 then
    begin
      ShowMessage('선택된 내용이 없습니다 !');
      Exit;
    end;

    if DBLCBox044.Text = '' then
    begin
      ShowMessage('근속상훈명과 포상일자로 먼저 조회하십시오.');
      Exit;
    end;

    if CDSet1.State = dsInactive then
    begin
      ShowMessage('근속상훈명과 포상일자로 먼저 조회하십시오.');
      Exit;
    end;

    Try
      Screen.Cursor := crHourGlass ;
      stic_Text.Caption := '자료추가 중 입니다 !';
      PBar1.Position    := 1;
      Pnl_Progress.Visible := True;
      sysDelay(1);
      PBar1.Max := Count;
      CDSet_s.DisableControls;
      CDSet1.DisableControls;

      for i := 0 to Count-1 do
      begin
        if IndexOf(Items[i]) > -1 then
        begin
          DBGrid2.Datasource.Dataset.Bookmark:= Items[i];

          //선택여부를 첵크한다.
          if ( CDSet_s.FieldByName('CHK_YN').Value = NULL ) then
          begin

             with CDSet1 do
             begin
               if Locate('ID', CDSet_s.FieldByName('ID').Value, []) then
               begin
                 ShowMessage('이미 선정된 직원입니다.');
                 Exit;
               end;
               CDSet_s.EnableControls;

               Append;
               //대상자Grid에 없는 정보는 기본정보에서 대입한다.
               FieldByName('ID').Value             := CDSet_s.FieldByName('ID').Value;
               FieldByName('NM').Value             := CDSet_s.FieldByName('NM').Value;
               FieldByName('IN_DTE').Value         := CDSet_s.FieldByName('IN_DTE').Value;
               FieldByName('GIV_DTE').Value        := DateToStr2(DTP_GIV_DTE.Date);
               FieldByName('AWARD_CD').Value       := DBLCBox044.KeyValue;
               FieldByName('ADDPTS').Value         := SpinEdit_ADDPTS.Value;
               FieldByName('THN_POSRK_CD').Value   := CDSet_s.FieldByName('POSRK_CD').Value;
               FieldByName('THN_DEPT_CD').Value    := CDSet_s.FieldByName('DEPT_CD').Value;
               FieldByName('THN_JOBTYPE_CD').Value := CDSet_s.FieldByName('JOBTYPE_CD').Value;
             end;
          end;
        end;
        PBar1.Position := PBar1.Position + 1;
      end;

    finally
      Pnl_Progress.Visible := False;
      CDSet_s.EnableControls;
      CDSet1.EnableControls;

      Screen.Cursor := crDefault ;//모래시계끝
    end;
  end;
end;

procedure TGA3050S.bbt_SelectAllClick(Sender: TObject);
begin
  if CDSet_s.IsEmpty then exit;
  
  With CDSet_s do
  begin
    try
      stic_Text.Caption := '전체선택 중 입니다 !';
      PBar1.Position := 0;
      Pnl_Progress.Visible := True;
      sysDelay(1);
      PBar1.Max := RecordCount;

      First;
      DisableControls;
      While not eof do
      begin
        if FieldByName('CHK_YN').AsString <> 'Y' then
          DBGrid2.SelectedRows.CurrentRowSelected := True;

        PBar1.Position := PBar1.Position + 1;
        Next;
      end;
      
    finally
      Pnl_Progress.Visible := False;
      EnableControls;
    end;
  end;
end;

procedure TGA3050S.bbt_CancelAllClick(Sender: TObject);
begin
  DBGrid2.SelectedRows.Clear
end;

procedure TGA3050S.CDSet_sCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CALCNO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA3050S.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('CALCNO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA3050S.DBLCBox044Click(Sender: TObject);
var
  sString : String;
begin
  if CDSet_s.IsEmpty then
    Exit;

  try
    Screen.Cursor := crHourGlass ;

    //--------------------------------------------------------------------
    // Description	: 상훈사항일괄입력화면에서 조회한다
    // Relational Table: GAAWARDT, GAINSAMT
    //--------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT B.IN_DTE IN_DTE, B.DEPT_CD	DEPT_CD, B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD POSRK_CD, B.NM	NM, A.* '
              +' FROM GAAWARDT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.GIV_DTE = ''' + DateToStr2(DTP_GIV_DTE.Date) + ''' ';

            if (DBLCBox044.Text <> '') then
              sString := sString + ' AND A.AWARD_CD = ''' + DBLCBox044.KeyValue + ''' ';

            sString := sString +' ORDER BY A.ID';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
      Exit;
    end;

    DBLCBox044.Enabled := True;
    DTP_GIV_DTE.Enabled := True;
    SpinEdit_ADDPTS.Enabled := True;
    bbt_find2.Enabled := True;

  finally
    Screen.Cursor := crDefault ;
  end;

end;

procedure TGA3050S.DTP_GIV_DTEChange(Sender: TObject);
var
  sString : String;
begin
  if CDSet_s.IsEmpty then
    Exit;
  Exit;
  try
    Screen.Cursor := crHourGlass ;

    //--------------------------------------------------------------------
    // Description	: 상훈사항일괄입력화면에서 조회한다
    // Relational Table: GAAWARDT, GAINSAMT
    //--------------------------------------------------------------------
    CDSet1.Active := False;
    CDSet1.SQL.Clear;

    sString := ' SELECT B.IN_DTE IN_DTE, B.DEPT_CD	DEPT_CD, B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD POSRK_CD, B.NM	NM, A.* '
              +' FROM GAAWARDT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.GIV_DTE = ''' + DateToStr2(DTP_GIV_DTE.Date) + ''' ';

            if (DBLCBox044.Text <> '') then
              sString := sString + ' AND A.AWARD_CD = ''' + DBLCBox044.KeyValue + ''' ';

            sString := sString +' ORDER BY A.ID';

    CDSet1.SQL.Text := sString;
    CDSet1.Active   := True;

    if CDSet1.IsEmpty then
    begin
      MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
      Exit;
    end;

    DBLCBox044.Enabled  := True;
    DTP_GIV_DTE.Enabled := True;
    SpinEdit_ADDPTS.Enabled := True;
    bbt_find2.Enabled := True;

  finally
    Screen.Cursor := crDefault ;
  end;

end;

procedure TGA3050S.SpinEdit_ADDPTSChange(Sender: TObject);
var
  sString : String;
begin
  if CDSet_s.IsEmpty then
    Exit;

  try
    Screen.Cursor := crHourGlass ;

    //--------------------------------------------------------------------
    // Description	: 상훈사항일괄입력화면에서 조회한다
    // Relational Table: GAAWARDT, GAINSAMT
    //--------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT B.IN_DTE IN_DTE, B.DEPT_CD	DEPT_CD, B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD POSRK_CD, B.NM	NM, A.* '
              +' FROM GAAWARDT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.GIV_DTE = ''' + DateToStr2(DTP_GIV_DTE.Date) + ''' ';

            if (DBLCBox044.Text <> '') then
              sString := sString + ' AND A.AWARD_CD = ''' + DBLCBox044.KeyValue + ''' ';

            sString := sString +' ORDER BY A.ID';
              
    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
      Exit;
    end;

    DBLCBox044.Enabled  := True;
    DTP_GIV_DTE.Enabled := True;
    SpinEdit_ADDPTS.Enabled := True;
    bbt_find2.Enabled := True;

  finally
    Screen.Cursor := crDefault ;
  end;

end;

procedure TGA3050S.CDSet1NewRecord(DataSet: TDataSet);
begin
  if DBLCBox044.Enabled then
  begin
    DBLCBox044.Enabled := False;
    DTP_GIV_DTE.Enabled := False;
    SpinEdit_ADDPTS.Enabled := False;
    bbt_find2.Enabled := False;
  end;
end;

procedure TGA3050S.bbt_clearClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;

    DBLCBox044.Enabled := True;
    DTP_GIV_DTE.Enabled := True;
    SpinEdit_ADDPTS.Enabled := True;
    bbt_find2.Enabled := True;

    DBLCBox044.KeyValue := '';

    //조회조건에 입사일 선택
    //--------------------------------------------------------------------
    // Description	: 직원테이블을 조회한다.(근속자	)
    // Relational Table: GAINSAMT
    //--------------------------------------------------------------------
    CDSet_s.Close;
    CDSet_s.SQL.Clear;                                                               
    CDSet_s.SQL.Text := ' SELECT *, NULL CHK_YN FROM GAINSAMT WHERE IN_DTE = ''1'' ';
    CDSet_s.Open;

    //--------------------------------------------------------------------
    // Description	: 상훈사항일괄입력화면에서 조회한다
    // Relational Table: GAAWARDT, GAINSAMT
    //--------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT B.IN_DTE IN_DTE, B.DEPT_CD	DEPT_CD, B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD POSRK_CD, B.NM	NM, A.* '
              +' FROM GAAWARDT A, GAINSAMT B '
              +' WHERE 1 = 2 ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA3050S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA3050S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    CDSet1.FieldByName('EDIT_ID').Value  := s_UserId;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

    if CDSet1.State in [DsInsert] then
       iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAAWARDT')
    else if CDSet1.State in [DsEdit] then
       iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAAWARDT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3050S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAAWARDT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA3050S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then  exit;


  CDSToExcel(CDSet1);
end;

procedure TGA3050S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if CDSet_s.Active = False then
   begin
     ShowMessage('대상자조회버튼을 클릭하여 조회한 후 사용하십시오.');
     bbt_find.SetFocus;
     exit;
   end;
   
   if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
   begin
     Try
       Screen.Cursor := crHourGlass;

       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT          '
                 +'    ID,	        '    //*Y*/	/*개인번호*/
                 +'    NM,		      '    //*성명*/
                 +'    SSN,		      '    //*주민등록번호*/
                 +'    JOBTYPE_CD,	'    //*현재직종코드*/
                 +'    POSRK_CD,	  '    //*현재직급코드*/
                 +'    DEPT_CD,     '
                 +'    RET_DTE      '
                 +'FROM GAINSAMT    '
                 +'WHERE NM LIKE ''' + Trim(ed_NAME.Text)+'%''';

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
          ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
       end;

       if CDSet_s.Active = False then
         CDSet_s.Active := True;

       if CDSet_s.Locate('ID', ed_ID.Text, []) then
       begin
         MessageDlg('이미 선택되었습니다.', mtWarning, [mbOk], 0);
         ed_NAME.Clear;
         ed_NAME.SetFocus;
         Exit;
       end;

       CDSetnm.Active:= False;
       CDSetnm.Parameters.ParamByName('IN_ID').Value := Trim(ed_ID.text);
       CDSetnm.Active:= True;

       if CDSetnm.IsEmpty then
       begin
         MessageDlg('인사정보에 등록된 사번이 아닙니다 !', mtWarning, [mbOk], 0);
         ed_ID.Clear;
         Exit;
       end;

       if Length(CDSetnm.FieldByName('RET_DTE').AsString) > 0 then
       begin
         MessageDlg('퇴직한 사번입니다 !', mtWarning, [mbOk], 0);
         ed_ID.Clear;
         Exit;
       end;

       CDSet_s.Append;
       CDSet_S.FieldByName('ID').AsString         := CDSetnm.FieldByName('ID').AsString;
       CDSet_S.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
       CDSet_S.FieldByName('POSRK_CD').AsString   := CDSetnm.FieldByName('POSRK_CD').AsString;
       CDSet_S.FieldByName('DEPT_CD').AsString    := CDSetnm.FieldByName('DEPT_CD').AsString;
       CDSet_S.FieldByName('IN_DTE').AsString     := CDSetnm.FieldByName('IN_DTE').AsString;
       CDSet_S.FieldByName('NM').AsString         := CDSetnm.FieldByName('NM').AsString;
       CDSet_S.FieldByName('CHK_YN').AsString     := '';

       ed_ID.Clear;
       ed_NAME.Clear;

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

end.
