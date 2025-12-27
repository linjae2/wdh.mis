unit GB1180T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
  DBCtrls, Db, DBGrids, ADODB;

type
  TGB1180S = class(TForm)
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    DS1: TDataSource;
    bbt_Save: TBitBtn;
    bbt_Exit: TBitBtn;
    gbx_Id: TGroupBox;
    lb_Id: TLabel;
    ed_Id: TEdit;
    rg_Find_Condition: TRadioGroup;
    gbx_In_Dt: TGroupBox;
    lb_In_Dt: TLabel;
    dtp_In_Dt_f: TDateTimePicker;
    dtp_In_Dt_t: TDateTimePicker;
    lb_1: TLabel;
    spbt_SaveFile: TSpeedButton;
    Svdlg_File: TSaveDialog;
    DBGridEH1: TDBGridEH;
    sbt_Search: TSpeedButton;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1Lu_BnkNm_1: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1Lu_BnkNm_2: TStringField;
    CDSet1PY_BOOK_2: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1PY_BNK_CD2: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Lu_Jobtype_Nm: TStringField;
    CDSet1Lu_PosrkNm: TStringField;
    CDSet1Lu_DeptNm: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1PYSTEP_DT: TStringField;
    CDSet1ENTR_CLS_CD: TStringField;
    CDSet1OLD_ID: TStringField;
    CDSet1RINSU_CP: TStringField;
    CDSet1RINSU_NO: TStringField;
    CDSet1RET_PEN_CP: TStringField;
    CDSet1RET_PEN_NO: TStringField;
    CDSet1PYBON_CLS: TStringField;
    CDSet1OTH_CLS: TStringField;
    CDSet1SPSE: TStringField;
    CDSet1DTAX_SPRT: TIntegerField;
    CDSet1SPRT: TIntegerField;
    CDSet1ROLD_SPRT: TIntegerField;
    CDSet1CRIPPLE: TIntegerField;
    CDSet1F_HUSEH: TStringField;
    CDSet1NO_HOUSE: TStringField;
    CDSet1DINCME_D: TStringField;
    CDSet1SPARE_1: TBCDField;
    CDSet1SPARE_2: TBCDField;
    CDSet1DUTY_ALWCD: TStringField;
    CDSet1TECH_ALWCD: TStringField;
    CDSet1MNTR_ALWCD: TStringField;
    CDSet1SPEC_ALWCD: TStringField;
    CDSet1SP_C_ALWCD: TStringField;
    CDSet1SP_P_ALWCD: TStringField;
    CDSet1SP_E_ALWCD: TStringField;
    CDSet1AUDT_ALWCD: TStringField;
    CDSet1SEC_ALWCD: TStringField;
    CDSet1LDR_ALWCD: TStringField;
    CDSet1FXMN_ALWCD: TStringField;
    CDSet1DNGR_ALWCD: TStringField;
    CDSet1DWOO_ALWCD: TStringField;
    CDSet1PRMT_ALWCD: TStringField;
    CDSet1OTH1_ALWCD: TStringField;
    CDSet1OTH2_ALWCD: TStringField;
    CDSet1OTH3_ALWCD: TStringField;
    CDSet1OTH4_ALWCD: TStringField;
    CDSet1OTH5_ALWCD: TStringField;
    CDSet1UNFEE_DEDCD: TStringField;
    CDSet1DON_DEDCD: TStringField;
    CDSet1LFUND_DEDCD: TStringField;
    CDSet1ASCN_DEDCD: TStringField;
    CDSet1HAMSU_DEDCD: TStringField;
    CDSet1PARKI_DEDCD: TStringField;
    CDSet1BNKLN_DEDCD: TStringField;
    CDSet1TENI_DEDCD: TStringField;
    CDSet1DOCT_DEDCD: TStringField;
    CDSet1IMMI_DEDCD: TStringField;
    CDSet1OTH1_DEDCD: TStringField;
    CDSet1OTH2_DEDCD: TStringField;
    CDSet1OTH3_DEDCD: TStringField;
    CDSet1OTH4_DEDCD: TStringField;
    CDSet1OTH5_DEDCD: TStringField;
    CDSet1MIDDLE_CLS: TStringField;
    CDSet1HIGH_CLS: TStringField;
    CDSet1UNIV_FEE: TBCDField;
    CDSet1WK_ABS_CLS: TStringField;
    CDSet1WK_CUT_CLS: TStringField;
    CDSet1WK_CUT_FDT: TStringField;
    CDSet1WK_CUT_TDT: TStringField;
    CDSet1WK_SIC_CLS: TStringField;
    CDSet1WK_SIC_FDT: TStringField;
    CDSet1WK_SIC_TDT: TStringField;
    CDSet1WK_SUS_CLS: TStringField;
    CDSet1WK_SUS_FDT: TStringField;
    CDSet1WK_SUS_TDT: TStringField;
    CDSet1WK_EDU_CLS: TStringField;
    CDSet1WK_EDU_FDT: TStringField;
    CDSet1WK_EDU_TDT: TStringField;
    CDSet1WK_PA_CLS: TStringField;
    CDSet1WK_PA_FDT: TStringField;
    CDSet1WK_PA_TDT: TStringField;
    CDSet1PA_PL_CLS: TStringField;
    CDSet1WK_SSP_CLS: TStringField;
    CDSet1WK_SSP_FDT: TStringField;
    CDSet1WK_SSP_TDT: TStringField;
    CDSet1WK_OTH1: TStringField;
    CDSet1WK_OTH1_FDT: TStringField;
    CDSet1WK_OTH1_TDT: TStringField;
    CDSet1WK_OTH2: TStringField;
    CDSet1WK_OTH3: TStringField;
    CDSet1OT_HOL_WK: TIntegerField;
    CDSet1OT_OVR_TM: TIntegerField;
    CDSet1OT_NGT_TM: TIntegerField;
    CDSet1OT_NORMAL: TIntegerField;
    CDSet1OT_PTM_WTM: TIntegerField;
    CDSet1OT_PTM_OTM: TIntegerField;
    CDSet1OT_TM1: TIntegerField;
    CDSet1OT_TM2: TIntegerField;
    CDSet1OT_TM3: TIntegerField;
    CDSet1OT_TM4: TIntegerField;
    CDSet1ABS_DAYS: TIntegerField;
    CDSet1OTH_PY1: TBCDField;
    CDSet1OTH_PY2: TBCDField;
    CDSet1TEEN_FEE: TBCDField;
    CDSet1TEACH_NO: TStringField;
    CDSet1TEACH_NUM: TIntegerField;
    CDSet1TEACH_MN: TBCDField;
    CDSet1TEACH_LND: TBCDField;
    CDSet1NPEN_MONY: TBCDField;
    CDSet1NPEN_GRCD: TStringField;
    CDSet1NPEN_DCSN: TBCDField;
    CDSet1OTH_D_MN1: TBCDField;
    CDSet1OTH_D_MN2: TBCDField;
    CDSet1DEPOSIT: TBCDField;
    CDSet1CAREINS_NO: TStringField;
    CDSet1B_RATE: TBCDField;
    CDSet1RET_M_NY: TStringField;
    CDSet1POWER_CLS: TStringField;
    CDSet1PWD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1GO_GAIN_DT: TStringField;
    CDSet1GO_LOSE_DT: TStringField;
    CDSet1DLV_DTE: TStringField;
    CDSet1YRPAY_YN: TStringField;
    CDSet1MAIL_YN: TStringField;
    CDSet1HAMCHUN_MN: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ed_IdChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CDSet1IDChange(Sender: TField);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure rg_Find_ConditionClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure sbt_SearchClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(ID,IN_DT_F,IN_DT_T : String);
  public
    i_ColStart, i_RowStart : integer;
    { Public declarations }
  end;

var
  GB1180S: TGB1180S;

implementation

uses mUtils, GBDMT, GBCLOGNT, GB1113T, GASPLHT, PCLASS2;

{$R *.DFM}

procedure TGB1180S.FormCreate(Sender: TObject);
begin
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;
{
  if ( GBCLOGNS.ShowModal <> mrOk ) then
  begin
    GBCLOGNS.Free;
    Close;
    Application.Terminate;
    Exit;
  end;
}
  GASPLHS.Close;
  GASPLHS.Free;
  GBCLOGNS.Free;
end;

procedure TGB1180S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_In_Dt_f.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  dtp_In_Dt_t.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB1180S.rg_Find_ConditionClick(Sender: TObject);
begin
  if rg_Find_Condition.ItemIndex = 2 then {개인번호를 선택조건으로 하면}
  begin
    gbx_Id.Visible    := True;
    gbx_In_Dt.Visible := False;
    ed_Id.SetFocus;
  end
  else if rg_Find_Condition.ItemIndex = 1 then {입사일자를 선택조건으로 하면}
  begin
    gbx_Id.Visible    := False;
    gbx_In_Dt.Visible := True;
    dtp_In_Dt_f.SetFocus;
  end
  else {전체조회를 선택하면}
  begin
    ed_Id.Text := '';
    gbx_Id.Visible    := False;
    gbx_In_Dt.Visible := False;
  end;
end;

procedure TGB1180S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    Post;
                end;
        mrCancel : CanClose := False;
    end;
end;

procedure TGB1180S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1180S := nil;
  Action := caFree;
end;

procedure TGB1180S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1180S.Close;
end;

procedure TGB1180S.ed_IdChange(Sender: TObject);
begin
  CDSet1.Active := False;
  bbt_Save.Enabled   := False;
end;

procedure TGB1180S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( key = vk_Return ) and
     (Length(Trim(ed_Id.Text)) <> 0) then
    bbt_QueryClick(Sender);
end;

procedure TGB1180S.bbt_QueryClick(Sender: TObject);
var s_id, s_from, s_to : String;
begin
     if ( rg_Find_Condition.ItemIndex = 0 ) and
        ( Length(ed_Id.Text) = 0 )  then {개인별을 선택해놓고 개인번호를 넣지 않았을때}
     begin
          if MessageDlg('모든 직원을 조회하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrNo then
               Exit;
     end;

     if ( rg_Find_Condition.ItemIndex = 2 ) then {개인별 조회를 선택했으면}
     begin
          s_id   := ed_Id.Text;
          s_from := '';
          s_to   := '';
     end
     else if ( rg_Find_Condition.ItemIndex = 1 ) then {일자별 조회를 선택했으면}
     begin
          s_id   := ''; {개인번호를 clear해야 한다.}
          s_from := DateToStr2(dtp_In_Dt_f.Date);
          s_to   := DateToStr2(dtp_In_Dt_t.Date);
     end
     else {전체조회를 선택하면}
     begin
          s_id   := ''; {개인번호를 clear해야 한다.}
          s_from := '';
          s_to   := '';
     end;
     CDDataSet_CDSet1_Open_Procedure(s_id,s_from,s_to);

     if CDSet1.RecordCount < 1 then {GBSALBCT에 직원 자료가 없다면}
     begin
          MessageDlg('급여기본정보에 해당 조건의 자료가 없습니다.'+#13+
                     '조회조건을 확인하신 후 조회하십시요.', mtWarning, [mbOK],0 );
          bbt_Save.Enabled := False;
          DBGridEH1.Enabled  := False;
          Exit;
     end;
     bbt_Save.Enabled := True;
     DBGridEH1.Enabled  := True;
end;

procedure TGB1180S.bbt_SaveClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('개인별 조회 후 저장하십시요!');
    ed_Id.SetFocus;
    Exit;
  end;

  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                    if CDSet1.State in [DsInsert,DsEdit] then
                    CDSet1.Post;
              end;
      mrNo : CDSet1.Cancel;
  end;
end;

procedure TGB1180S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  MessageDlg('죄송합니다. 추가하실 수 없습니다. '+#13+
             '조회 후 수정만 가능합니다.', mtInformation,[mbOK],0);
  Abort;
end;

procedure TGB1180S.CDSet1IDChange(Sender: TField);
var s_Id : String;
begin
  s_Id := CDSet1ID.Value;
  //CDSet1.Active := False;
  //EP1.SelectRPC.Params.ParamByName('iID').Value := s_Id ;
  //CDSet1.Active := True;

  if CDSet1.RecordCount < 1 then  {해당직원이 없다면}
  begin
    ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
    CDSet1.Active := False;
    DBGridEH1.SelectedIndex := 1;
    DBGridEH1.EditorMode := True;
    DBGridEH1.Setfocus;
    Exit;
  end
end;

procedure TGB1180S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
(*    if ( DBGrid1.SelectedField = CDSet1ID ) then
    begin
      DBGrid1.SelectedField := CDSet1Lu_BnkNm_1;
    end
    else if ( DBGrid1.SelectedField = CDSet1Lu_BnkNm_1 ) then
    begin
      DBGrid1.SelectedField := CDSet1PY_BOOK_1;
    end
    else if ( DBGrid1.SelectedField = CDSet1PY_BOOK_1 ) then
    begin
      DBGrid1.SelectedField := CDSet1Lu_BnkNm_2;
    end
    else if ( DBGrid1.SelectedField = CDSet1Lu_BnkNm_2 ) then
    begin
      DBGrid1.SelectedField := CDSet1ID;
    end; *)
    SendMessage(DBGridEH1.Handle,WM_KEYDOWN,VK_TAB,0);
  end;

end;

procedure TGB1180S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key =  vk_Delete then
  begin
    if GB1180S.ActiveControl.Name = 'DBGridEH1'  then
    begin
      if DBGridEH1.SelectedField.Index = 2 then
      begin
         if MessageDlg('"지급은행코드 1"을 삭제하시겠습니까?',
             mtWarning,[mbYes,mbNo],0) = mrNo then
           Exit;
         CDSet1.Edit;
         CDSet1PY_BNK_CD1.Value := ''; {지급은행코드 1을 삭제}
      end
      else if DBGridEH1.SelectedField.Index = 4 then
      begin
         if MessageDlg('"지급은행코드 2" 을 삭제하시겠습니까?',
             mtWarning,[mbYes,mbNo],0) = mrNo then
           Exit;
         CDSet1.Edit;
         CDSet1PY_BNK_CD2.Value := ''; {지급은행코드 2을 삭제}
      end;
    end;
  end;
end;

procedure TGB1180S.spbt_SaveFileClick(Sender: TObject);
var
  i_col, i_row : integer;
  outfile : TextFile;
  s_writeln, s_FileName : String;
begin
  if not CDSet1.Active then
  begin
    MessageDlg('조회 후 저장할 수 있습니다.',mtWarning,[mbOK],0);
    Exit;
  end;

  Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
  Svdlg_File.Filter := 'Text files (*.txt)|*.txt';
  Svdlg_File.FilterIndex := 1;

  if Svdlg_File.Execute then
  begin
    if (pos('.txt', Svdlg_File.FileName ) > 0 ) or
       (pos('.TXT', Svdlg_File.FileName ) > 0 ) then
    begin
      s_FileName := Svdlg_File.FileName;
    end
    else
    begin
      s_FileName := Svdlg_File.FileName+'.txt';
    end;

    Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 변환 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

         AssignFile( outfile, s_FileName );
         rewrite(outfile);

         {DBGridEH1의 타이틀을 저장주기 위해}
         for i_col := 1 to DBGridEH1.Columns.Count do
         begin
           s_writeln := s_writeln +
                        DBGridEH1.Columns.Items[i_col-1].Title.Caption+ ';';
                             {각 title들의 구분자는 세미콜론이다.}
         end;
         writeln(outfile, s_writeln );

         {ClientDataSet의 첫번째 Row로 이동}
         CDSet1.First;
         for i_row := 1 to CDSet1.RecordCount  do
         begin
           s_writeln := ''; {행 내용의 초기화}
           for i_col := 1 to DBGridEH1.Columns.Count do
           begin
             s_writeln := s_writeln +
                          DBGridEH1.Fields[i_col-1].AsString + ';';
                             {각 field들의 구분자는 세미콜론이다.}
           end;
           writeln(outfile, s_writeln );
           {ClientDataSet의 Row를 증가}
           CDSet1.Next;
         end;
         CloseFile(outfile);

         {작업 중 패널과 animate 실행을 종료시키는 프로시져 실행 - mUtils.pas 참조}
         MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
         CDSet1.First;
    Finally
          GASPLHS.Hide;
          GASPLHS.Free;
    end;
  end;
end;

procedure TGB1180S.sbt_SearchClick(Sender: TObject);
begin
  GB1113S := TGB1113S.Create(Self);
  if GB1113S.ShowModal = mrOk then
  begin
    rg_Find_Condition.ItemIndex := 2;
    ed_ID.Text := GB1113S.CDSet1ID.Text;
    bbt_QueryClick(Sender);
  end;
  GB1113S.Free;
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gbc_sel_GBSALBCT1180                                |
#|      Description     : 급기본정보테이블,부서코드테이블을 조회한다.         |
#|                        GB1180T에서 필요함                                  |
#|      Relational Table: GBSALBCT, CCCODEST, CCDEPART                        |
#|      AUTHOR          : 권혁준                                              |
#+----------------------------------------------------------------------------+}
procedure TGB1180S.CDDataSet_CDSet1_Open_Procedure(ID,IN_DT_F,IN_DT_T : String);
begin
     with CDset1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               Sql.Clear;
               Sql.Add('  SELECT    *   ');
               {Sql.Add('  SELECT    /* Y */ /*개인번호*/        ID          , ');
               Sql.Add('            /*성명*/                    NM          ,  ');
               Sql.Add('            /*주민등록번호*/            SSN         ,  ');
               Sql.Add('            /*직종코드*/                JOBTYPE_CD  ,  ');
               Sql.Add('            /*직급코드*/                POSRK_CD    ,  ');
               Sql.Add('            /*입사일자*/                IN_HOSPI_DT ,  ');
               Sql.Add('            /*책임회계단위코드*/        COST_UNT_CD ,  ');
               Sql.Add('            /*지급은행코드1*/           PY_BNK_CD1  ,  ');
               Sql.Add('            /*급여이체통장번호1*/       PY_BOOK_1   ,  ');
               Sql.Add('            /*지급은행코드2*/           PY_BNK_CD2  ,  ');
               Sql.Add('            /*급여이체통장번호2*/       PY_BOOK_2   ,  ');
               Sql.Add('            /*퇴직일자*/                RET_DT      ,  ');
               Sql.Add('            /*수정일*/                  EDIT_DT     ,  ');
               Sql.Add('            /*수정자*/                  EDIT_ID        ');}
               Sql.Add('    FROM  GBSALBCT                                     ');
               Sql.Add('   WHERE  1     =    1                 ');
               if Trim(ID) <> '' then
               Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ID) + ''', ID )  ');
               if (Trim(IN_DT_F) <> '') and (Trim(IN_DT_T) <> '') then
               begin
                    Sql.Add('     AND IN_HOSPI_DT BETWEEN ISNULL( ' + '''' + Trim(IN_DT_F) + ''', IN_HOSPI_DT )');
                    Sql.Add('                         AND ISNULL( ' + '''' + Trim(IN_DT_T) + ''', IN_HOSPI_DT )');
               end;
               Sql.Add('  ORDER BY IN_HOSPI_DT, ID   ');
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


procedure TGB1180S.CDSet1BeforePost(DataSet: TDataSet);
begin
     if CDSet1.State in [dsEdit,dsInsert] then
     begin
          //CDSet1.FieldByName('ID').AsString := Trim(ed_Id.Text);
          CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
          GBDMS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          GBDMS.CDSet_Sysdate.Active := False;
          if CDSet1.State in [dsInsert] then
               iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBSALBCT')
          else if CDSet1.State in [dsEdit] then
               iResult := FAllTableFieldUpDateQuery_I(CDSet1,'GBSALBCT');
          if iResult <> 'OK' then  CDSet1.Cancel;
     end;
end;

end.
