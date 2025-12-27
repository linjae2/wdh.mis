unit GB1200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db, Variants, Grids, ADODB,
  DBCtrls, DBGrids, RzPanel, RzRadGrp;

type
  TGB1200S = class(TForm)
    gbx_1200: TGroupBox;
    rg_1200: TRadioGroup;
    gbx_1310: TGroupBox;
    rg_1310: TRadioGroup;
    rg_Sel_Table: TRadioGroup;
    bbt_1200R: TBitBtn;
    bbt_1310R: TBitBtn;
    gbx_Cost_Unt: TGroupBox;
    gbx_1320: TGroupBox;
    Panel5: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Preview_1200: TBitBtn;
    bbt_Preview_1310: TBitBtn;
    DS_Id: TDataSource;
    DBGrid1: TDBGrid;
    gbx_Date: TGroupBox;
    Label5: TLabel;
    dtp_Py_Dt: TDateTimePicker;
    Panel1: TPanel;
    Label10: TLabel;
    bbt_Id_Insert: TBitBtn;
    bbt_Id_Delete: TBitBtn;
    ed_Id: TEdit;
    ed_Nm: TEdit;
    Label2: TLabel;
    StatusBar1: TStatusBar;
    gbx_1200B: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label3: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    bbt_Cancel: TBitBtn;
    cbx_Ssn: TCheckBox;
    cbx_New_Pystep: TCheckBox;
    Label1: TLabel;
    pn_Seq4: TPanel;
    gbx_1310B: TGroupBox;
    Label4: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cbx_Jobtype_Cd2: TCheckBox;
    cbx_Nm2: TCheckBox;
    cbx_Id2: TCheckBox;
    pn_Seq5: TPanel;
    pn_Seq6: TPanel;
    pn_Seq7: TPanel;
    cbx_Ssn2: TCheckBox;
    cbx_New_Pystep2: TCheckBox;
    pn_Seq8: TPanel;
    cbx_Cost_Unt_Cd: TCheckBox;
    bbt_Cancel2: TBitBtn;
    bbt_AllDel_Id: TBitBtn;
    dblcbx_Cost_F: TDBLookupComboBox;
    dblcbx_Cost_T: TDBLookupComboBox;
    Label8: TLabel;
    Label9: TLabel;
    Label14: TLabel;
    chk_Ret: TCheckBox;
    CDSet_Id: TADOQuery;
    CDSet_IdLu_Lg_Jobtype: TStringField;
    CDSet_IdLu_JikJong: TStringField;
    CDSet_IdLu_JikGub: TStringField;
    CDSet_IdLu_CostUntCd: TStringField;
    CDSet_IdLu_PyBnkNm: TStringField;
    CDSet_IdLu_SvgBnkNm: TStringField;
    CDSet_IdLu_SvgNm: TStringField;
    CDSet_IdJOBTYPE1_CD: TStringField;
    CDSet_IdPOSRK_CD: TStringField;
    CDSet_IdID: TStringField;
    CDSet_IdJOBTYPE_CD: TStringField;
    CDSet_IdNM: TStringField;
    CDSet_IdCOST_UNT_CD: TStringField;
    CDSet_IdNEW_PYSTEP: TStringField;
    CDSet_IdSSN: TStringField;
    CDSet_IdIN_HOSPI_DT: TStringField;
    CDSet_IdPY_BNK_CD1: TStringField;
    CDSet_IdPY_BOOK_1: TStringField;
    CDSet_IdMIDDLE_MN: TFloatField;
    CDSet_IdHIGH_MN: TFloatField;
    CDSet_IdLFUND_DEDCD: TStringField;
    CDSet_IdBNKLN_DEDCD: TStringField;
    CDSet_IdDON_MN: TFloatField;
    CDSet_IdTEACH_NUM600: TFloatField;
    CDSet_IdSVG_CLS: TStringField;
    CDSet_IdBNK_CD: TStringField;
    CDSet_IdACCNO: TStringField;
    CDSet_IdPY_SDT: TStringField;
    CDSet_IdEDT: TStringField;
    CDSet_IdYR_PY_MONY: TFloatField;
    CDSet_IdMN_PY_MONY: TFloatField;
    CDSet_IdUNFEE_DEDCD: TStringField;
    CDSet_IdSPSE: TStringField;
    CDSet_IdPY_YR: TBCDField;
    CDSet_IdDTAX_SP: TIntegerField;
    CDSet_IdSPRT: TIntegerField;
    Memo1: TMemo;
    Panel2: TPanel;
    RzPanel3: TRzPanel;
    rg_Select: TRzRadioGroup;
    bbt_Preview_1320: TBitBtn;
    bbt_1320R: TBitBtn;
    RzPanel1: TRzPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure rg_1310Click(Sender: TObject);
    procedure rg_Select1Click(Sender: TObject);
    procedure bbt_1200RClick(Sender: TObject);
    procedure bbt_1310RClick(Sender: TObject);
    procedure bbt_1320RClick(Sender: TObject);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_IdExit(Sender: TObject);
    procedure rg_Sel_TableClick(Sender: TObject);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure cbx_Jobtype_Cd2Click(Sender: TObject);
    procedure bbt_Cancel2Click(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_AllDel_IdClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    i : integer;
    SeqCaption, SeqName,Index_String : String;  {출력순서를 받기위한 변수}

  public
    { Public declarations }
  end;

var
  GB1200S: TGB1200S;

implementation

uses GBDMT, mUtils, PCLASS2, GASPLHT, GB1200B, GB1320B, GB1310B,
  GB1311B;

{$R *.DFM}

procedure TGB1200S.FormShow(Sender: TObject);
begin
  i := 1;
  Index_String := '';
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Py_Dt.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  GBDMS.CDSet_Sysdate.Active := False;

  GBDMS.CDSet_Bank1.Active := False;
  GBDMS.CDSet_Bank1.Active := True;
  GBDMS.CDSet_JobNm.Active := False;
  GBDMS.CDSet_JobNm.Active := True;
  GBDMS.Lockup_Query.Active := False;
  GBDMS.Lockup_Query.Active := True;
  GBDMS.CDSet_Svg_Cls.Active := False;
  GBDMS.CDSet_Svg_Cls.Active := True;
  GBDMS.CDSet098.Active := False;
  GBDMS.CDSet098.Active := True;
end;

procedure TGB1200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1200S := nil;
  Action := caFree;
end;

procedure TGB1200S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {F5를 누르면 carrot이 ed_Id로 이동}
  if ( gbx_1320.Visible = True ) and
     ( key = VK_F5 ) then
  begin
    ed_Id.SetFocus;
    ed_Id.SelectAll;
  end;
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;  
end;

procedure TGB1200S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  Close;
end;

procedure TGB1200S.rg_Select1Click(Sender: TObject);
begin
  if rg_Select.ItemIndex = 0 then   {급여기본정보 명세서를 선택하면}
  begin
    gbx_1200.Visible := True;
    gbx_1310.Visible := False;
    gbx_1320.Visible := False;
  end
  else if rg_Select.ItemIndex = 1 then  {직종별 급여기본정보명세서를 선택하면}
  begin
    gbx_1200.Visible := False;
    gbx_1310.Visible := True;
    gbx_1320.visible := False;
  end
  else                                  {개인별 급여기본정보명세서를 선택하면}
  begin
    gbx_1200.Visible := False;
    gbx_1310.Visible := False;
    gbx_1320.Visible := True;
    ed_Id.SetFocus;
  end;
  Index_String := '';
end;

procedure TGB1200S.rg_1310Click(Sender: TObject);
begin
  if rg_1310.ItemIndex = 5 then
  begin
    gbx_Cost_Unt.Visible := True;
  end
  else
  begin
    dblcbx_Cost_F.KeyValue := '';
    dblcbx_Cost_T.KeyValue := '';
    gbx_Cost_Unt.Visible := False;
    { 책임회계단위 from~to의 내용도 clear 시켜야함 }
  end;
end;

procedure TGB1200S.bbt_1200RClick(Sender: TObject);
var
  s_job_kind, sOrder : String;
begin
  {출력대상직종을 체크하는 부분- mUtils.pas}
     s_job_kind := JobType1Check(rg_1200.ItemIndex);
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          GB1200R := TGB1200R.Create(Application);
          GB1200R.QuickRep1.PreviewInitialState := wsMaximized;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSALBCT1200                                |
//#|      Description     : 급여기본정보테이블 조회한다.- GB1200B에서 필요함|
//#|                        급여 기본정보 명세서                        |
//#|      Relational Table: GBSALBCT, CCCODEST                                  |
//#|      AUTHOR          : 모름/수정자 김대현                                  |
//#+----------------------------------------------------------------------------+
          with GB1200R do
          begin
               with CDSet1 do
               begin
                    //memo1.Text := '';
                    Sql.Clear;
                    Sql.Add('  SELECT          A.JOBTYPE1_CD     as      JOBTYPE1_CD,  ');
                    Sql.Add('                  A.JOBTYPE_CD      as      JOBTYPE_CD,   ');
                    Sql.Add('                  B.CODNAME         as      JOBTYPE_NM,   ');
                    Sql.Add('                  A.ID              as      ID,           ');
                    Sql.Add('                  A.NM              as      NM,           ');
                    Sql.Add('                  A.COST_UNT_CD     as      COST_UNT_CD,  ');
                    Sql.Add('                  A.SSN             as      SSN,          ');
                    Sql.Add('                  A.IN_HOSPI_DT     as      IN_HOSPI_DT,  ');
                    Sql.Add('                  A.RET_DT          as      RET_DT,       ');
                    Sql.Add('                  A.POSRK_CD        as      POSRK_CD,     ');
                    Sql.Add('                  A.NEW_PYSTEP      as      NEW_PYSTEP,   ');
                    Sql.Add('                  A.OLD_PYSTEP      as      OLD_PYSTEP,   ');
                    Sql.Add('                  A.SPSE||rtrim(convert(char,A.DTAX_SPRT))||rtrim(convert(char,A.SPRT))||rtrim(convert(char,A.ROLD_SPRT))||rtrim(convert(char,A.CRIPPLE))  as   SPSE,         ');
                    Sql.Add('                  A.CU_DUTY_CD      as      CU_DUTY_CD,   ');
                    Sql.Add('                  A.TECH_ALWCD      as      TECH_ALWCD,   ');
                    Sql.Add('                  A.MNTR_ALWCD      as      MNTR_ALWCD,   ');
                    Sql.Add('                  A.SPEC_ALWCD      as      SPEC_ALWCD,   ');
                    Sql.Add('                  A.AUDT_ALWCD      as      AUDT_ALWCD,   ');
                    Sql.Add('                  A.SEC_ALWCD       as      SEC_ALWCD,    ');
                    Sql.Add('                  A.LDR_ALWCD       as      LDR_ALWCD,    ');
                    Sql.Add('                  A.FXMN_ALWCD      as      FXMN_ALWCD,   ');
                    Sql.Add('                  A.DNGR_ALWCD      as      DNGR_ALWCD,   ');
                    Sql.Add('                  A.OTH1_ALWCD      as      OTH1_ALWCD,   ');
                    Sql.Add('                  A.OTH2_ALWCD      as      OTH2_ALWCD,   ');
                    Sql.Add('                  A.OTH3_ALWCD      as      OTH3_ALWCD,   ');
                    Sql.Add('                  A.PRMT_ALWCD      as      PRMT_ALWCD,   ');
                    Sql.Add('                  A.UNFEE_DEDCD     as      UNFEE_DEDCD,  ');
                    Sql.Add('                  A.DON_DEDCD       as      DON_DEDCD,    ');
                    Sql.Add('                  A.LFUND_DEDCD     as      LFUND_DEDCD,  ');
                    Sql.Add('                  A.ASCN_DEDCD      as      ASCN_DEDCD,   ');
                    Sql.Add('                  A.HAMSU_DEDCD     as      HAMSU_DEDCD,  ');
                    Sql.Add('                  A.PARKI_DEDCD     as      PARKI_DEDCD,  ');
                    Sql.Add('                  A.BNKLN_DEDCD     as      BNKLN_DEDCD,  ');
                    Sql.Add('                  A.OTH1_DEDCD      as      OTH1_DEDCD,   ');
                    Sql.Add('                  A.OTH2_DEDCD      as      OTH2_DEDCD,   ');
                    Sql.Add('                  A.OTH3_DEDCD      as      OTH3_DEDCD,   ');
                    Sql.Add('                  A.WK_CUT_CLS      as      WK_CUT_CLS,   ');
                    Sql.Add('                  A.WK_SIC_CLS      as      WK_SIC_CLS,   ');
                    Sql.Add('                  A.WK_SUS_CLS      as      WK_SUS_CLS,   ');
                    Sql.Add('                  A.WK_ABS_CLS      as        WK_ABS_CLS,   ');
                    Sql.Add('                  A.WK_PA_CLS       as      WK_PA_CLS,    ');
                    Sql.Add('                  A.WK_SSP_CLS      as      WK_SSP_CLS,   ');
                    Sql.Add('                  A.WK_OTH1         as      WK_OTH1,      ');
                    Sql.Add('                  A.OT_HOL_WK       as      OT_HOL_WK,    ');
                    Sql.Add('                  A.OT_OVR_TM       as      OT_OVR_TM,    ');
                    Sql.Add('                  A.OT_NGT_TM       as      OT_NGT_TM,    ');
                    Sql.Add('                  A.OT_NORMAL       as      OT_NORMAL,    ');
                    Sql.Add('                  A.OT_PTM_WTM      as      OT_PTM_WTM,   ');
                    Sql.Add('                  A.OT_PTM_OTM      as      OT_PTM_OTM,   ');
                    Sql.Add('                  A.NPEN_MONY       as      NPEN_MONY,    ');
                    Sql.Add('                  A.TEACH_MN        as      TEACH_MN,     ');
                    Sql.Add('                  A.OTH_D_MN1       as      OTH_D_MN1,    ');
                    Sql.Add('                  A.OTH_D_MN2       as      OTH_D_MN2,    ');
                    Sql.Add('                  A.OTH_PY1 + A.OTH_PY2 as  OTH_PY,       ');
                    Sql.Add('                  A.TEACH_LND       as      TEACH_LND,    ');
                    Sql.Add('                  A.TEEN_FEE        as      TEEN_FEE,     ');
                    Sql.Add('                  A.UNIV_FEE        as      UNIV_FEE,     ');
                    Sql.Add('                  A.PY_BOOK_1       as      PY_BOOK_1,    ');
                    Sql.Add('                  A.RINSU_CP        as      RINSU_CP,     ');
                    Sql.Add('                  A.CAREINS_NO      as      CAREINS_NO    ');
                    Sql.Add('  FROM    GBSALBCT A, CCCODEST B                                                      ');
                    Sql.Add('  WHERE   A.JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + s_job_kind + ''')), A.JOBTYPE1_CD )         ');
                    Sql.Add('  AND     A.RET_DT is null                                                            ');
                    Sql.Add('  AND     B.CODEGUBN = ''005'' AND A.JOBTYPE_CD = B.CCD                               ');

                    if Index_String <> '' then
                    begin
                      CDset1.Sql.Add('order by ' + Index_String);
                    end;
                    memo1.Text := Sql.Text;
                    Open;
               end;

               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('자료가 없습니다.');
                    GB1200R.Free;
                    Exit;
               end;
          end;
  //system-date를 가져와서 레포트에 찍는 루틴

          GBDMS.CDSet_Sysdate.Active := True;
          GB1200R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
          GB1200R.qrlb_Y_M.Caption :=   GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] +'년 ' +
                                        GBDMS.CDSet_Sysdate.FieldValues['SYS_M'] +'월';
          GBDMS.CDSet_Sysdate.Active := False;

            //출력순서를 레포트에 보여주는 부분
            GB1200R.qrlb_Sequence.Caption :=  pn_Seq1.Caption+' '
                                            + pn_Seq2.Caption+' '
                                            + pn_Seq3.Caption+' '
                                            + pn_Seq4.Caption;

            if TBitBtn(Sender).Name = 'bbt_Preview_1200' then     // 미리보기 버튼 클릭...
              GB1200R.QuickRep1.Preview
            else
              GB1200R.QuickRep1.Print;

            GB1200R.Free;
    Finally
          GASPLHS.Hide;
          GASPLHS.Free;
    end;

end;

procedure TGB1200S.bbt_1310RClick(Sender: TObject);
var s_job_kind : String;
    s_Pydt     : String;
    sOrder     : String;
    sCOST_UNT_CD_F_i,sCOST_UNT_CD_T_i : String;
begin
  {출력대상직종을 체크하는 부분- mUtils.pas}
  s_job_kind := JobType1Check(rg_1310.ItemIndex);

  if rg_Sel_Table.ItemIndex = 0 then {급여기본정보를 선택했을 시}
  begin
    GB1310R := TGB1310R.Create(Application);
    GB1310R.QuickRep1.PreviewInitialState := wsMaximized;
    with GB1310R do
    begin
      if not ((Length(dblcbx_Cost_F.Text)=0) and (Length(dblcbx_Cost_T.Text)=0)) then
      begin
        if Length(dblcbx_Cost_F.Text)=0 then
        begin
          dblcbx_Cost_F.KeyValue := dblcbx_Cost_T.KeyValue;
          dblcbx_Cost_F.Refresh;
        end
        else if Length(dblcbx_Cost_T.Text)=0 then
        begin
          dblcbx_Cost_T.KeyValue := dblcbx_Cost_F.KeyValue;
          dblcbx_Cost_T.Refresh;
        end;
      end;

      if not ((Length(dblcbx_Cost_F.Text)=0) and (Length(dblcbx_Cost_T.Text)=0)) then
      begin
        sCOST_UNT_CD_F_i := dblcbx_Cost_F.KeyValue;
        sCOST_UNT_CD_T_i := dblcbx_Cost_T.KeyValue;
      end;
      Try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
        GASPLHS.Show;
        GASPLHS.Refresh;

        CDSet1.Active := False;
        CDSet1.Sql.Clear;
        CDSet1.Sql.Add('select  A.JOBTYPE1_CD      as     JOBTYPE1_CD,    ');        //*직종구분*/
        CDSet1.Sql.Add('        A.JOBTYPE_CD       as     JOBTYPE_CD,     ');        //*직종코드*/
        CDSet1.Sql.Add('        B.CODNAME          as     JOBTYPE_NM,     ');        //*직종명*/
        CDSet1.Sql.Add('        A.ID               as     ID,             ');        //*개인번호*/
        CDSet1.Sql.Add('        A.NM               as     NM,             ');        //*성명*/
        CDSet1.Sql.Add('        A.COST_UNT_CD      as     COST_UNT_CD,    ');        //*책임회계단위코드*/
        CDSet1.Sql.Add('        A.SSN              as     SSN,            ');        //*주민등록번호*/
        CDSet1.Sql.Add('        A.NEW_PYSTEP       as     NEW_PYSTEP,     ');        //*최신호봉*/
        CDSet1.Sql.Add('        A.IN_HOSPI_DT      as     IN_HOSPI_DT,    ');        //*입사일자*/
        CDSet1.Sql.Add('        A.PY_BOOK_1        as     PY_BOOK_1,      ');        //*급여이체통장번호1*/
        CDSet1.Sql.Add('        A.TEACH_MN         as     TEACH_MN,       ');        //*교원공제금*/
        CDSet1.Sql.Add('        A.NPEN_MONY        as     NPEN_MONY,      ');        //*국민연금*/
        CDSet1.Sql.Add('        A.TEEN_FEE         as     TEEN_FEE,       ');        //*중고학자금*/
        CDSet1.Sql.Add('        A.UNIV_FEE         as     UNIV_FEE,       ');        //*대학학자금*/
        CDSet1.Sql.Add('        C.SERIALNO         as     SERIALNO        ');        //* sort 순서  */
        CDSet1.Sql.Add('  from  GBSALBCT A, CCCODEST B, CCDEPART C        ');
        CDSet1.Sql.Add(' where A.JOBTYPE1_CD = isnull(ltrim(rtrim('''+s_job_kind+''')), A.JOBTYPE1_CD )       ');
        CDSet1.Sql.Add('   and ltrim(rtrim(A.RET_DT)) is null                                 ');
        CDSet1.Sql.Add('   and A.COST_UNT_CD BETWEEN isnull(ltrim(rtrim('''+sCOST_UNT_CD_F_i+''')), COST_UNT_CD)    ');
        CDSet1.Sql.Add('                         AND isnull(ltrim(rtrim('''+sCOST_UNT_CD_T_i+''')), COST_UNT_CD)    ');
        CDSet1.Sql.Add('   and B.CODEGUBN   = ''005'' AND A.JOBTYPE_CD = B.CCD                  ');
        CDSet1.Sql.Add('   and C.DEPT_CD =* A.COST_UNT_CD                                     ');
        if Index_String <> '' then
        begin
            CDSet1.Sql.Add(' ORDER BY ' + Index_String );
        end;
        //memo1.Text := '';
        memo1.Text := CDSet1.Sql.Text;

        CDSet1.Active := True;
      Finally
        GASPLHS.Hide;
        GASPLHS.Free;
      end;

      if CDSet1.RecordCount < 1 then
      begin
        ShowMessage('자료가 없습니다.');
        Exit;
      end;

    end;

    //system-date를 가져와서 레포트에 찍는 루틴

    GBDMS.CDSet_Sysdate.Active := True;
    GB1310R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB1310R.qrlb_Y_M.Caption :=  GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'년 ' +
                                 GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString +'월';
    GBDMS.CDSet_Sysdate.Active := False;

    Screen.Cursor := crArrow;

    //출력순서를 레포트에 보여주는 부분
    GB1310R.qrlb_Sequence.Caption := pn_Seq5.Caption+'  '
                                    +pn_Seq6.Caption+'  '
                                    +pn_Seq7.Caption+'  '
                                    +pn_Seq8.Caption;

    if TBitBtn(Sender).Name = 'bbt_Preview_1310' then     // 미리보기 버튼 클릭...
      GB1310R.QuickRep1.Preview
    else
      GB1310R.QuickRep1.Print;

    GB1310R.Close;

  end
  else {월별급여와 지급일자를 선택했을 시}
  begin
  {월별급여에서 정보를 가져온다}
    s_Pydt := DateToStr2(dtp_Py_Dt.Date);


    GB1311R := TGB1311R.Create(Application);
    GB1311R.QuickRep1.PreviewInitialState := wsMaximized;
    with GB1311R do
    begin
      if not ((Length(dblcbx_Cost_F.Text)=0) and (Length(dblcbx_Cost_T.Text)=0)) then
      begin
        if Length(dblcbx_Cost_F.Text)=0 then
        begin
          dblcbx_Cost_F.KeyValue := dblcbx_Cost_T.KeyValue;
          dblcbx_Cost_F.Refresh;
        end
        else if Length(dblcbx_Cost_T.Text)=0 then
        begin
          dblcbx_Cost_T.KeyValue := dblcbx_Cost_F.KeyValue;
          dblcbx_Cost_T.Refresh;
        end;
      end;

      if not ((Length(dblcbx_Cost_F.Text)=0) and (Length(dblcbx_Cost_T.Text)=0)) then
      begin
        sCOST_UNT_CD_F_i := dblcbx_Cost_F.KeyValue;
        sCOST_UNT_CD_T_i := dblcbx_Cost_T.KeyValue;
      end;
      Try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
        GASPLHS.Show;
        GASPLHS.Refresh;
        CDSet1.Active := False;
        CDSet1.Sql.Clear;
        CDSet1.Sql.Add('select  A.JOBTYPE1_CD     as      JOBTYPE1_CD,                    ');     //*직종구분*/                                                          ');
        CDSet1.Sql.Add('        A.JOBTYPE_CD      as      JOBTYPE_CD,                     ');     //*직종코드*/
        CDSet1.Sql.Add('        B.CODNAME         as      JOBTYPE_NM,                     ');     //*직종명*/
        CDSet1.Sql.Add('        A.ID              as      ID,                             ');     //*개인번호*/
        CDSet1.Sql.Add('        A.NM              as      NM,                             ');     //*성명*/
        CDSet1.Sql.Add('        A.COST_UNT_CD     as      COST_UNT_CD,                    ');     //*책임회계단위코드*/
        CDSet1.Sql.Add('        A.SSN             as      SSN,                            ');     //*주민등록번호*/
        CDSet1.Sql.Add('        A.NEW_PYSTEP      as      NEW_PYSTEP,                     ');     //*최신호봉*/
        CDSet1.Sql.Add('        A.IN_HOSPI_DT     as      IN_HOSPI_DT,                    ');     //*입사일자*/
        CDSet1.Sql.Add('        A.PY_BOOK_1       as      PY_BOOK_1,                      ');     //*급여이체통장번호1*/
        CDSet1.Sql.Add('        A.TEACH_MN        as      TEACH_MN,                       ');     //*교원공제금*/
        CDSet1.Sql.Add('        A.NPEN_MONY       as      NPEN_MONY,                      ');     //*국민연금*/
        CDSet1.Sql.Add('        A.TEEN_FEE        as      TEEN_FEE,                       ');     //*중고학자금*/
        CDSet1.Sql.Add('        A.UNIV_FEE        as      UNIV_FEE,                       ');     //*대학학자금*/
        CDSet1.Sql.Add('        C.SERIALNO        as      SERIALNO                        ');     //* sort 순서  */
        CDSet1.Sql.Add('  from  GBMOSALT A, CCCODEST B, CCDEPART C                        ');
        CDSet1.Sql.Add(' where PY_DT       = '''+s_Pydt+'''                                   ');
        CDSet1.Sql.Add('   and JOBTYPE1_CD = isnull(ltrim(rtrim('''+s_job_kind+''')), JOBTYPE1_CD )       ');
        CDSet1.Sql.Add('   and COST_UNT_CD BETWEEN isnull(ltrim(rtrim('''+sCOST_UNT_CD_F_i+''')), COST_UNT_CD)  ');
        CDSet1.Sql.Add('                       AND isnull(ltrim(rtrim('''+sCOST_UNT_CD_T_i+''')), COST_UNT_CD) ');
        CDSet1.Sql.Add('   and B.CODEGUBN = ''005'' AND A.JOBTYPE_CD = B.CCD                ');
        CDSet1.Sql.Add('   and C.DEPT_CD =* A.COST_UNT_CD                                 ');
        if Index_String <> '' then
        begin
            CDSet1.Sql.Add(' ORDER BY ' + Index_String );
        end;
        //memo1.Text := '';
        memo1.Text := CDSet1.Sql.Text;

        CDSet1.Active := True;
      Finally
        GASPLHS.Hide;
        GASPLHS.Free;
      end;

      if CDSet1.RecordCount < 1 then
      begin
        ShowMessage('자료가 없습니다.');
        Exit;
      end;
    end;

    //system-date를 가져와서 레포트에 찍는 루틴/
    
    GBDMS.CDSet_Sysdate.Active := True;
    GB1311R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

    GB1311R.qrlb_Y_M.Caption := copy(s_Pydt,1,4)+'년 '+
                                copy(s_Pydt,5,2)+'월' ;
     GBDMS.CDSet_Sysdate.Active := False;

    Screen.Cursor := crArrow;

    //출력순서를 레포트에 보여주는 부분//
    GB1311R.qrlb_Sequence.Caption := pn_Seq5.Caption+'  '
                                    +pn_Seq6.Caption+'  '
                                    +pn_Seq7.Caption+'  '
                                    +pn_Seq8.Caption;

    if TBitBtn(Sender).Name = 'bbt_Preview_1310' then     // 미리보기 버튼 클릭...
      GB1311R.QuickRep1.Preview
    else
      GB1311R.QuickRep1.Print;

    GB1311R.Close;

  end;
end;

procedure TGB1200S.bbt_1320RClick(Sender: TObject);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;

    GB1320R.QuickRep1.PreviewInitialState := wsMaximized;
    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB1320R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB1320R.qrlb_Y_M.Caption :=  GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString +'년 ' +
                                 GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString +'월';
    GBDMS.CDSet_Sysdate.Active := False;
  Finally
        GASPLHS.Hide;
        GASPLHS.Free;
  end;

  GB1320R.QuickRep1.Refresh;

  if TBitBtn(Sender).Name = 'bbt_Preview_1320' then     // 미리보기 버튼 클릭...
    GB1320R.QuickRep1.Preview
  else
    GB1320R.QuickRep1.Print;

  ed_Id.SetFocus;
  ed_Id.SelectAll;
end;

procedure TGB1200S.bbt_Id_InsertClick(Sender: TObject);{개인추가 버튼을 누를때}
var
   sYN : String;
   i, j : Integer;
begin
  // 퇴직자 포함 여부
  if chk_Ret.Checked = True Then
    sYN := 'Y'
  else
    sYN := 'N';
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;

    CDSet_Id.Active := False;
    CDSet_ID.Sql.Clear;
    CDSet_ID.Sql.Add('select                                                                                                      ');
    CDSet_ID.Sql.Add('        A.JOBTYPE1_CD                 as          JOBTYPE1_CD,                                              '); //*직종구분*/
    CDSet_ID.Sql.Add('        A.POSRK_CD                    as          POSRK_CD,                                                 '); //*직급코드*/
    CDSet_ID.Sql.Add('        A.ID                          as          ID,                                                       '); //*개인번호*/
    CDSet_ID.Sql.Add('        A.JOBTYPE_CD                  as          JOBTYPE_CD,                                               '); //*직종코드*/
    CDSet_ID.Sql.Add('        A.NM                          as          NM,                                                       '); //*성명*/
    CDSet_ID.Sql.Add('        A.COST_UNT_CD                 as          COST_UNT_CD,                                              '); //*책임회계단위코드*/
    CDSet_ID.Sql.Add('        A.NEW_PYSTEP                  as          NEW_PYSTEP,                                               '); //*최신호봉*/
    CDSet_ID.Sql.Add('        A.SSN                         as          SSN,                                                      '); //*주민등록번호*/
    CDSet_ID.Sql.Add('        A.IN_HOSPI_DT                 as          IN_HOSPI_DT,                                              '); //*입사일자*/
    CDSet_ID.Sql.Add('        A.PY_BNK_CD1                  as          PY_BNK_CD1,                                               '); //*지급은행코드1*/
    CDSet_ID.Sql.Add('        A.PY_BOOK_1                   as          PY_BOOK_1,                                                '); //*급여이체통장번호1*/
    CDSet_ID.Sql.Add('        isnull(D.ITM_MN,0)            as          MIDDLE_MN,                                                '); //*중학학자금*/
    CDSet_ID.Sql.Add('        isnull(E.ITM_MN,0)            as          HIGH_MN,                                                  '); //*고교학자금*/
    CDSet_ID.Sql.Add('        A.LFUND_DEDCD                 as          LFUND_DEDCD,                                              '); //*장기발전기금코드*/
    CDSet_ID.Sql.Add('        A.BNKLN_DEDCD                 as          BNKLN_DEDCD,                                              '); //*은행대출금코드*/
    CDSet_ID.Sql.Add('        isnull(C.ITM_MN,0)            as          DON_MN,                                                   '); //*기숙사비*/
    CDSet_ID.Sql.Add('        isnull(A.TEACH_NUM,0)*600     as          TEACH_NUM600,                                             '); //*교원공제구좌수*600*/
    CDSet_ID.Sql.Add('        B.SVG_CLS                     as          SVG_CLS,                                                  '); //*저축구분*/
    CDSet_ID.Sql.Add('        B.BNK_CD                      as          BNK_CD,                                                   '); //*은행보험회사코드*/
    CDSet_ID.Sql.Add('        B.ACCNO                       as          ACCNO,                                                    '); //*구좌번호*/
    CDSet_ID.Sql.Add('        convert(numeric,isnull(B.PY_YR,''0''))           as          PY_YR,                                                    '); //*불입년수*/
    CDSet_ID.Sql.Add('        B.PY_SDT                      as          PY_SDT,                                                   '); //*불입개시일자*/
    CDSet_ID.Sql.Add('        B.EDT                         as          EDT,                                                      '); //*불입만기일자*/
    CDSet_ID.Sql.Add('        isnull(B.YR_PY_MONY,0)        as          YR_PY_MONY,                                               '); //*년간불입액*/
    CDSet_ID.Sql.Add('        isnull(B.MN_PY_MONY,0)        as          MN_PY_MONY,                                               '); //*월불입액*/
    CDSet_ID.Sql.Add('        A.UNFEE_DEDCD                 as          UNFEE_DEDCD,                                              '); //*노조회비코드*/
    CDSet_ID.Sql.Add('        A.SPSE                        as          SPSE,                                                     '); //*배우자*/
    CDSet_ID.Sql.Add('        A.DTAX_SPRT                   as          DTAX_SP,                                                  '); //*세공제부양가족*/
    CDSet_ID.Sql.Add('        A.ROLD_SPRT                   as          ROLD_SPRT,                                                     '); //*배우자*/
    CDSet_ID.Sql.Add('        A.CRIPPLE                     as          CRIPPLE,                                                  '); //*세공제부양가족*/
    CDSet_ID.Sql.Add('        A.F_HUSEH                     as          F_HUSEH,                                                  '); //*세공제부양가족*/
    CDSet_ID.Sql.Add('        A.SPRT                        as          SPRT                                                      '); //*부양가족*/
    CDSet_ID.Sql.Add(' from  GBSALBCT A left outer join ( select ID,                                                              ');
    CDSet_ID.Sql.Add('                            SVG_CLS,                                                                        ');
    CDSet_ID.Sql.Add('                            BNK_CD,                                                                         ');
    CDSet_ID.Sql.Add('                            ACCNO,                                                                          ');
    CDSet_ID.Sql.Add('                            PY_YR,                                                                          ');
    CDSet_ID.Sql.Add('                            PY_SDT,                                                                         ');
    CDSet_ID.Sql.Add('                            EDT,                                                                            ');
    CDSet_ID.Sql.Add('                            END_CLS,                                                                        ');
    CDSet_ID.Sql.Add('                            YR_PY_MONY,                                                                     ');
    CDSet_ID.Sql.Add('                            MN_PY_MONY                                                                      ');
    CDSet_ID.Sql.Add('                       from GBJAEHYT                                                                        ');
    CDSet_ID.Sql.Add('                      where isnull(ltrim(rtrim(END_CLS)),''N'') != ''Y'' ) B on A.ID = B.ID                     ');
    CDSet_ID.Sql.Add('       left outer join GBPYNMMT C on C.ITM_LAR_CD = ''TY'' and  A.DON_DEDCD = C.ITM_SMA_CD                    ');
    CDSet_ID.Sql.Add('       left outer join GBPYNMMT D on C.ITM_LAR_CD = ''EG'' and  A.MIDDLE_CLS = C.ITM_SMA_CD                   ');
    CDSet_ID.Sql.Add('       left outer join GBPYNMMT E on C.ITM_LAR_CD = ''EG'' and  A.HIGH_CLS = C.ITM_SMA_CD                     ');
    CDSet_ID.Sql.Add('where  A.NM like isnull(ltrim(rtrim( '''+ed_Nm.Text+''')), A.NM ) || ''%''                                                    ');
    CDSet_ID.Sql.Add('  and  A.ID = isnull(ltrim(rtrim( '''+ed_Id.Text+''')),  A.ID )                                                             ');
    CDSet_ID.Sql.Add('  and  ''Y'' = (case '''+sYN+''' when ''Y'' then ''Y'' else (case isnull(A.RET_DT,'''') when '''' then ''Y'' else ''N'' end) end) ');

    Memo1.Text := CDSet_ID.Sql.Text;
    CDSet_Id.Active := True;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;

  if CDSet_Id.RecordCount < 1 then
  begin
    ShowMessage('급여기본정보에 해당 직원이 없습니다');
    ed_Id.SelectAll;
    Exit;
  end
  else
  begin
    if GB1320R.CDSet2.Active then  //만약 CDSet2가 열려있다면-즉,CDSet2에 data가 있다면//
    begin
      //ID Check; //Duplication check
      if GB1320R.CDSet2.Locate('ID',VarArrayOf([CDSet_Id.FieldByName('ID').Value])[0],[]) then
      begin
        ShowMessage('같은 값이 존재합니다.');
        ed_Id.SelectAll;
        Abort;
      end;

      for j := 0 to CDSet_Id.RecordCount-1 do
      begin
        GB1320R.CDSet2.Append;
        for i:=0 to CDSet_Id.FieldCount-1 do
          GB1320R.CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
        GB1320R.CDSet2.Post;

        if CDSet_Id.RecordCount > 1 then
        begin
          if not CDSet_Id.EOF then
            CDSet_Id.Next;
        end;
      end;
    end
    else  //CDSet2에 처음 data가 들어갈때//
    begin
      GB1320R.CDSet2.Clone(CDSet_Id);
      GB1320R.CDSet2.Active := True;
    end;
  end;

  bbt_1320R.Enabled        := True;
  bbt_Preview_1320.Enabled := True;
  bbt_Id_Delete.Enabled    := True;
  bbt_AllDel_Id.Enabled    := True;

  ed_Id.SetFocus;
  ed_Id.SelectAll;
end;

procedure TGB1200S.bbt_Id_DeleteClick(Sender: TObject);
begin

  IF GB1320R.CDSet2.RecordCount > 0 THEN
  GB1320R.CDSet2.Delete;
  DBGrid1.SetFocus;
end;

procedure TGB1200S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( key = vk_Return ) and ( Length(ed_Id.Text) = 5 ) then
    bbt_Id_InsertClick(Sender);
end;

procedure TGB1200S.ed_IdExit(Sender: TObject);
begin
  if ( Length( ed_Id.Text) > 0 ) and
     ( Length( ed_Id.Text) < 5 ) then
  begin
    MessageDlg( '개인번호 5자리를 정확히 입력하십시요',mtWarning, [mbOK], 0 );
    ed_Id.Clear;
    ed_Id.SetFocus;
  end;
end;

procedure TGB1200S.rg_Sel_TableClick(Sender: TObject);
begin
  if rg_Sel_Table.ItemIndex = 1 then {월별급여를 선택하면}
  begin
    gbx_Date.Visible := True;
  end
  else
  begin
    gbx_Date.Visible := False;
  end;
end;

procedure TGB1200S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_Return then
    bbt_Id_InsertClick(Sender);
end;

procedure TGB1200S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Delete Then
    bbt_Id_DeleteClick(Sender);
end;

procedure TGB1200S.cbx_Jobtype_CdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];
  Index_String := '';
  for i :=1 to 4 do
  begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;  
end;

procedure TGB1200S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked  := False; {직    종 Clear}
  cbx_Jobtype_Cd.State    := cbUnchecked;
  cbx_Ssn.Checked         := False; {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  cbx_Id.Checked          := False; {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Nm.Checked          := False; {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False; {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

procedure TGB1200S.cbx_Jobtype_Cd2Click(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq5.Caption;
  arr_Pn[1,2]:=pn_Seq5.Hint;
  arr_Pn[2,1]:=pn_Seq6.Caption;
  arr_Pn[2,2]:=pn_Seq6.Hint;
  arr_Pn[3,1]:=pn_Seq7.Caption;
  arr_Pn[3,2]:=pn_Seq7.Hint;
  arr_Pn[4,1]:=pn_Seq8.Caption;
  arr_Pn[4,2]:=pn_Seq8.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq5.Caption := arr_Pn[1,1];
  pn_Seq5.Hint    := arr_Pn[1,2];
  pn_Seq6.Caption := arr_Pn[2,1];
  pn_Seq6.Hint    := arr_Pn[2,2];
  pn_Seq7.Caption := arr_Pn[3,1];
  pn_Seq7.Hint    := arr_Pn[3,2];
  pn_Seq8.Caption := arr_Pn[4,1];
  pn_Seq8.Hint    := arr_Pn[4,2];
  Index_String := '';
  for i := 1 to 4 do
  begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGB1200S.bbt_Cancel2Click(Sender: TObject);
begin
  cbx_Jobtype_Cd2.Checked := False;  {직    종 Clear}
  cbx_Jobtype_Cd2.State := cbUnchecked;
  cbx_Ssn2.Checked := False;         {주민번호 Clear}
  cbx_Ssn2.State := cbUnchecked;
  cbx_Id2.Checked := False;          {개인번호 Clear}
  cbx_Id2.State := cbUnchecked;
  cbx_Nm2.Checked := False;          {성    명 Clear}
  cbx_Nm2.State := cbUnchecked;
  cbx_New_Pystep2.Checked := False;  {호    봉 Clear}
  cbx_New_Pystep2.State := cbUnchecked;
  cbx_Cost_Unt_Cd.Checked := False;  {회계단위 Clear}
  cbx_Cost_Unt_Cd.State := cbUnchecked;
  pn_Seq5.Caption := '';
  pn_Seq5.Hint    := '';
  pn_Seq6.Caption := '';
  pn_Seq6.Hint    := '';
  pn_Seq7.Caption := '';
  pn_Seq7.Hint    := '';
  pn_Seq8.Caption := '';
  pn_Seq8.Hint    := '';
end;

procedure TGB1200S.bbt_AllDel_IdClick(Sender: TObject);
begin
    GB1320R.CDSet2.Active := False;
    bbt_Id_Delete.Enabled := False;
    bbt_AllDel_Id.Enabled := False;
    bbt_1320R.Enabled := False;
    bbt_Preview_1320.Enabled := False;
    DBGrid1.SetFocus;
end;

procedure TGB1200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  GB1320R.Close;
  GBDMS.CDSet_Bank1.Active := False;
end;

procedure TGB1200S.FormCreate(Sender: TObject);
begin
  {개인별 급여 기본정보 명세서의 폼을 미리 생성}
  GB1320R := TGB1320R.Create(Application);
end;

end.
