unit GG1060T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, DBClient,
  Provider, DBCtrls, Mask, DBSumLst, variants,
  ADODB, endbclient;

type
  TGG1060S0 = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label14: TLabel;
    GroupBox2: TGroupBox;
    PageControl1: TPageControl;
    TabSheet2: TTabSheet;
    Label11: TLabel;
    Label12: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    dtp_strdte: TDateTimePicker;
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    st_Dsortpcd: TStaticText;
    GroupBox3: TGroupBox;
    Label24: TLabel;
    Label25: TLabel;
    st_Wkma1: TStaticText;
    st_Wkma2: TStaticText;
    st_Wkma3: TStaticText;
    TabSheet3: TTabSheet;
    Panel2: TPanel;
    bbt_Exit2: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Modify: TBitBtn;
    bbt_1070: TBitBtn;
    DBGrid1: TDBGrid;
    Label6: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    DS_REP2: TDataSource;
    DS_REP3: TDataSource;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText4: TDBText;
    DBText5: TDBText;
    DBText6: TDBText;
    DBText7: TDBText;
    DBText8: TDBText;
    DBText9: TDBText;
    DBText10: TDBText;
    dme_Wrkctnt: TDBMemo;
    dme_Detail: TDBMemo;
    dbe_Reptim: TDBEdit;
    dbt_Inmon: TDBText;
    dbe_Outcst: TDBEdit;
    dbe_Outrep_Num: TDBEdit;
    dbe_Outrep_Tim: TDBEdit;
    drg_Admgrd: TDBRadioGroup;
    Label16: TLabel;
    dbe_Downdtnu: TDBEdit;
    CDSet_Cloned: TADOQuery;    
    DBNavigator1: TDBNavigator;
    DBSumList1: TDBSumList;
    DS_1060: TDataSource;
    ed_Wkma1: TEdit;
    ed_Wkma2: TEdit;
    ed_Wkma3: TEdit;
    lb_Admcause: TLabel;
    dme_Dreason: TDBMemo;
    ed_Dsortpcd: TEdit;
    DS_DSOR: TDataSource;
    BitBtn1: TBitBtn;
    DBText3: TDBText;
    rg_end: TRadioGroup;
    dtp_enddte: TDateTimePicker;
    Edit1: TEdit;
    CDSET_DSOR: TADOQuery;
    CDSET_REP3: TADOQuery;
    CDSET_REP3EQUIP_MGTNO: TStringField;
    CDSET_REP3REQ_NO: TStringField;
    CDSET_REP3SEQ: TIntegerField;
    CDSET_REP3PARTS_NM: TStringField;
    CDSET_REP3USE_QTY: TIntegerField;
    CDSET_REP3UNT: TStringField;
    CDSET_REP3PRC: TFloatField;
    CDSET_REP3EDIT_ID: TStringField;
    CDSET_REP3GAE: TFloatField;
    CDSET_REP3stateflag: TStringField;
    CDSET_1060: TADOQuery;
    CDSET_REP2: TADOQuery;
    CDSET_REP2EQUIP_MGTNO: TStringField;
    CDSET_REP2REQ_NO: TStringField;
    CDSET_REP2REP_STR_DTE: TStringField;
    CDSET_REP2REP_END_DTE: TStringField;
    CDSET_REP2REP_TIM: TIntegerField;
    CDSET_REP2DOWN_DTNU: TIntegerField;
    CDSET_REP2DSOR_TPCD: TStringField;
    CDSET_REP2AFTER_RK: TStringField;
    CDSET_REP2D_REASON: TStringField;
    CDSET_REP2DETAIL: TStringField;
    CDSET_REP2OUTREP_NUM: TIntegerField;
    CDSET_REP2OUTREP_TIM: TIntegerField;
    CDSET_REP2WRK_CTNT: TStringField;
    CDSET_REP2REP_WKMA_1: TStringField;
    CDSET_REP2REP_WKMA_2: TStringField;
    CDSET_REP2REP_WKMA_3: TStringField;
    CDSET_REP2REP_IN_MONY: TFloatField;
    CDSET_REP2OUT_CST: TFloatField;
    CDSET_REP2EDIT_ID: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_1070Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure drg_AdmgrdChange(Sender: TObject);
    procedure bbt_ModifyClick(Sender: TObject);
    procedure CDSET_REP311NewRecord(DataSet: TDataSet);
    procedure CDSET_REP311AfterEdit(DataSet: TDataSet);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1ColExit(Sender: TObject);
    procedure CDSET_REP311BeforeDelete(DataSet: TDataSet);
    procedure CDSET_REP311AfterDelete(DataSet: TDataSet);
    procedure DBSumList1SumListChanged(Sender: TObject);
    procedure ed_Wkma1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_Wkma2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_Wkma3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_DsortpcdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure CDSET_REP311BeforePost(DataSet: TDataSet);
    procedure dtp_strdteKeyPress(Sender: TObject; var Key: Char);
    procedure rg_endClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);

  private
    Rflag : string;
    ddEQUIP_MGTNO, ddREQ_NO, ddSEQ, ddREP_IN_MONY, ddREP_TOT_MONY : string;
    oldoutsum : double;
    oldpartsum : double;

    { Private declarations }
  public
    procedure parthistory;
    procedure reqhistory;

    { Public declarations }
  end;

var
  GG1060S0: TGG1060S0;

implementation

uses GG1070T, GGDMT, GG1040T, gga_t_01_c,  GGFunc, DBT0;
// ccc111p1,
{$R *.DFM}
procedure TGG1060S0.reqhistory;
begin
  with CDSet_REP2 do
  begin
    Active := False;
    CDSet_REP2.Parameters.ParamByName('I_EQUIP_MGTNO').value := dbtext6.Field.Text;  //장비번호
    CDSet_REP2.Parameters.ParamByName('I_REQ_NO').value      := dbtext5.Field.Text;  //의뢰번호
    Active := True;
    if CDSet_REP2.RecordCount < 1 then
      begin
        //MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        ed_Wkma1.Text := '';
        ed_Wkma2.Text := '';
        ed_Wkma3.Text := '';
        ed_Dsortpcd.Text := '';
        dtp_strdte.date := Date;
        dtp_enddte.date := strtodate('9999-12-31');
        dtp_enddte.Enabled := False;
        rg_end.ItemIndex := 0;
        oldoutsum := 0;
        Rflag := 'I';
        exit;
      end
    else
      begin
        ed_Wkma1.Text := FieldByName('REP_WKMA_1').AsString;
        st_Wkma1.Caption := GetPsNm(ed_Wkma1.Text);
        ed_Wkma2.Text := FieldByName('REP_WKMA_2').AsString;
        st_Wkma2.Caption := GetPsNm(ed_Wkma2.Text);
        ed_Wkma3.Text := FieldByName('REP_WKMA_3').AsString;
        st_Wkma3.Caption := GetPsNm(ed_Wkma3.Text);
        ed_Dsortpcd.Text := FieldByName('DSOR_TPCD').AsString;
        dtp_strdte.Date := StrToDate2(FieldByName('REP_STR_DTE').AsString);
        if FieldByName('REP_END_DTE').AsString = '' then
        begin
        dtp_enddte.date := strtodate('9999-12-31');
        dtp_enddte.Enabled := False;
        rg_end.ItemIndex := 0;
        end
        else
        begin
        dtp_enddte.Date := StrToDate2(FieldByName('REP_END_DTE').AsString);
        dtp_enddte.Enabled := True;
        rg_end.ItemIndex := 1;
        end;
        oldoutsum := strtofloat(dbe_Outcst.Text);
        Rflag := 'E';
      end;
  end;

end;

procedure TGG1060S0.parthistory;
begin
  with CDSet_REP3 do
    begin
      Active := False;
      CDSet_REP3.Parameters.ParamByName('I_EQUIP_MGTNO').value := DBText6.Field.Value;
      CDSet_REP3.Parameters.ParamByName('I_REQ_NO').value := DBText5.Field.Value;
      Active := True;
//      IndexFieldNames := 'SEQ';

      if RecordCount < 1 then
      begin
       //MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      oldpartsum := 0;
      exit;
      end
      else
      oldpartsum := strtofloat(Edit1.Text);
    end;

end;


procedure TGG1060S0.bbt_ExitClick(Sender: TObject);
begin
  GG1060S0.Close;
end;

procedure TGG1060S0.bbt_1070Click(Sender: TObject);
begin
  CDSET_REP3.Append;
  DBGrid1.EditorMode := true;
  SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_HOME,0);
  //DBGrid1.SelectedIndex := 0;
  DBGrid1.SetFocus;

  {if GG1070S0 = nil then
  begin
    GG1070S0 := TGG1070S0.Create(Application);
    GG1070S0.Show;
  end
  else
  begin
    GG1070S0.WindowState := wsNormal;
    GG1070S0.Show;
  end;}
end;


procedure TGG1060S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1060S0 := nil;
  Action := caFree;
end;


procedure TGG1060S0.FormShow(Sender: TObject);
begin
  //dtp_strdte.Date := Date;
  //dtp_enddte.Date := Date;
  //의뢰사항(장비번호,의뢰번호)에 대한 수리실적테이블을 조회한다.
  //GG1060S0.reqhistory;
end;

procedure TGG1060S0.PageControl1Change(Sender: TObject);
begin
  if PageControl1.ActivePage = Tabsheet2  then
     begin
     //if CDSet_REP2.Active = True then
     //dbt_Inmon.Field.Text := edit1.text;
     reqhistory;
     end
  else if PageControl1.ActivePage = Tabsheet3 then
     begin
     parthistory;
     end;
end;


procedure TGG1060S0.bbt_SaveClick(Sender: TObject);
var
EQUIP_MGTNO, REQ_NO, REP_STR_DTE, REP_END_DTE, REP_TIM, DOWN_DTNU, DSOR_TPCD : string;
AFTER_RK, D_REASON, DETAIL, OUTREP_NUM, OUTREP_TIM, WRK_CTNT, REP_WKMA_1 : string;
REP_WKMA_2, REP_WKMA_3, REP_IN_MONY, OUT_CST, EDIT_ID, StateFlag : string;
REP_FREQ, REP_TOT_MONY : string;
rv, i, su : integer;
kemak, newsum : double;
strdte, enddte : string;
begin
  if drg_Admgrd.ItemIndex = -1 then
    begin
    MessageDlg('수리후등급을 입력하세요.!!', mtInformation, [mbOK],0);
    exit;
    end;

  ///수리시작일보다 완료일이 더 작을 경루 체크한다.
  strdte := datetostr(dtp_strdte.Date);
  enddte := datetostr(dtp_enddte.Date);
  if (rg_end.ItemIndex = 1) and (strdte > enddte) then
    begin
    MessageDlg('수리시작일이 완료일보다 큽니다.!!', mtInformation, [mbOK],0);
    exit;
    end;

  //SHOWMESSAGE(RFLAG + ' ' + floattostr(oldoutsum));

  // 장비기본정보테이블의 장비번호에 해당하는 수리횟수와 수리합계금을 불러온다.
  CDSet_1060.Active := False;
  CDSet_1060.Parameters.ParamByName('I_EQUIP_MGTNO').value := DBText6.Field.Value;
  CDSet_1060.Active := True;

  su    := CDSet_1060.FieldByName('REP_FREQ').value;
  kemak := CDSet_1060.FieldByName('REP_TOT_MONY').value;

  //if dbt_Inmon.Field.Text = '' then dbt_Inmon.Field.Text := '0';
  if Trim(dbe_Outcst.Text) = '' then dbe_Outcst.Text := '0';
  newsum := strtofloat(dbe_Outcst.Text);
  /////////////////////////////////////////////////////////////////////////

  if not(CDSet_REP2.Active) then exit;
  with CDSet_REP2 do
  begin
    First;
    Edit;
    Post;
    EQUIP_MGTNO   := dbtext6.Field.Text;                         // 장비관리번호
    REQ_NO        := dbtext5.Field.Text;                         // 수리의뢰번호
    REP_STR_DTE   := formatdatetime('yyyymmdd',dtp_strdte.Date); //수리시작일자

    if rg_end.itemindex = 1 then
    REP_END_DTE   := formatdatetime('yyyymmdd',dtp_enddte.Date) //수리완료일자
    else
    REP_END_DTE   := '';

    REP_TIM       := dbe_Reptim.Text;                            //수리시간
    DOWN_DTNU     := dbe_Downdtnu.Text;                          //미가동일수
    DSOR_TPCD     := ed_Dsortpcd.Text;                           //고장유형코드
    AFTER_RK      := drg_Admgrd.Value;                           //수리후등급
    D_REASON      := dme_Dreason.Text;                           //D등급판정사유
    DETAIL        := dme_Detail.Text;                            //상세내역
    OUTREP_NUM    := dbe_Outrep_Num.Text;                        //외주수리인원
    OUTREP_TIM    := dbe_Outrep_Tim.Text;                        //외주수리시간
    WRK_CTNT      := dme_Wrkctnt.Text;                           //작업내용
    REP_WKMA_1    := ed_Wkma1.Text;                              //수리작업자1
    REP_WKMA_2    := ed_Wkma2.Text;                              //수리작업자2
    REP_WKMA_3    := ed_Wkma3.Text;                              //수리작업자3
    REP_IN_MONY   := dbt_Inmon.Field.Text;                       //수리내부비용합게금액
    OUT_CST       := dbe_Outcst.Text;                            //외부비용
    EDIT_ID       := '1111';                                     //수정자

    if Rflag = 'I' then REP_FREQ := inttostr(su + 1)
                   else REP_FREQ := inttostr(su);

    REP_TOT_MONY  := floattostr(kemak - oldoutsum + newsum);

    StateFlag     := Rflag;                                      //I, E

  rv := gga_t_01_004(EQUIP_MGTNO, REQ_NO, REP_STR_DTE, REP_END_DTE, REP_TIM, DOWN_DTNU, DSOR_TPCD,
                     AFTER_RK, D_REASON, DETAIL, OUTREP_NUM, OUTREP_TIM, WRK_CTNT, REP_WKMA_1, REP_WKMA_2,
                     REP_WKMA_3, REP_IN_MONY, OUT_CST, EDIT_ID, REP_FREQ, REP_TOT_MONY, StateFlag);

//  RpcCallNoError(Upd, rv, 'gga_t_01_004', RpcErrorMsg);

  if rv <= 0 then
    begin
      MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
      reqhistory;
    end
  else
    begin
      MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      Rflag := 'E';
      if dbe_Outcst.Text = '' then dbe_Outcst.Text := '0';

      oldoutsum := strtofloat(dbe_Outcst.Text);
      GG1040S0.CDSET_REP1.Edit;
      GG1040S0.CDSET_REP1.FieldByName('REP_STR_DTE').Value := formatdatetime('yyyymmdd',dtp_strdte.Date);
      GG1040S0.CDSET_REP1.FieldByName('AFTER_RK').Value    := drg_Admgrd.Value;
      if rg_end.itemindex = 1 then
      GG1040S0.CDSET_REP1.FieldByName('REP_END_DTE').Value := formatdatetime('yyyymmdd',dtp_enddte.Date)
      else
      GG1040S0.CDSET_REP1.FieldByName('REP_END_DTE').Value := '';

    end;
  end;
end;



procedure TGG1060S0.drg_AdmgrdChange(Sender: TObject);
var index_count: integer;
begin
  {장비등급(라디오버튼)을 선택하면, 등급이 에디터박스의 text로}
  index_count := drg_Admgrd.ItemIndex;
  {장비등급이 'D'등급이면 등급판정사유를 입력하도록}
  if index_count = 3 then
  begin
    lb_Admcause.Visible := True;
    dme_Dreason.Visible := True;
    //gbx_Admcause.Visible := True;
    //dme_Dreason.SetFocus;
  end
  else
  begin
    lb_Admcause.Visible := False;
    dme_Dreason.Visible := False;
    //gbx_Admcause.Visible := False;
  end;
end;



procedure TGG1060S0.bbt_ModifyClick(Sender: TObject);
var
EQUIP_MGTNO, REQ_NO, ROW_CNT, REP_IN_MONY : string;
SEQ, PARTS_NM, USE_QTY, UNT, PRC, EDIT_ID, REP_TOT_MONY, STATEFLAG : Variant;
rv, i : integer;
kemak, newsum : double;
begin
   SendMessage(dbgrid1.Handle, WM_KEYDOWN, VK_TAB,0);

   // 수리실적에 내부비용이 등록되어 있어야 부품등록할 수 있음
   with CDSet_REP2  do
   begin
    Active := False;
    CDSet_REP2.Parameters.ParamByName('I_EQUIP_MGTNO').value := dbtext6.Field.Text;  //장비번호
    CDSet_REP2.Parameters.ParamByName('I_REQ_NO').value      := dbtext5.Field.Text;  //의뢰번호
    Active := True;
    if CDSet_REP2.RecordCount < 1 then
      begin
        MessageDlg('수리실적부터 등록하세요.!!', mtInformation, [mbOK],0);
        exit;
      end;
   end;

   ///////////
   //SHOWMESSAGE(RFLAG + ' ' + floattostr(oldpartsum));

   // 장비기본정보테이블의 장비번호에 해당하는 수리횟수와 수리합계금을 불러온다.
   CDSet_1060.Active := False;
   CDSet_1060.Parameters.ParamByName('I_EQUIP_MGTNO').value := DBText6.Field.Value;
   CDSet_1060.Active := True;

   kemak := CDSet_1060.FieldByName('REP_TOT_MONY').value;

   //if dbt_Inmon.Field.Text = '' then dbt_Inmon.Field.Text := '0';
   if dbe_Outcst.Text = '' then dbe_Outcst.Text := '0';
   newsum := strtofloat(Edit1.Text);
   /////////////////////////////////////////////////////////////////////////

  /////////
  if not(CDSet_REP3.Active) then Exit;
  with CDSet_REP3 do
  begin
    First;
    Edit;
    Post;

    EQUIP_MGTNO := dbtext6.Field.Text;
    REQ_NO      := dbtext5.Field.Text;
    ROW_CNT     := inttostr(RecordCount);
    REP_IN_MONY := floattostr(DBSumList1.SumCollection.items[0].SumValue);// 금액의합
    SEQ         := VarArrayCreate([0, RecordCount -1], VarOleStr);
    PARTS_NM    := VarArrayCreate([0, RecordCount -1], VarOleStr);
    USE_QTY     := VarArrayCreate([0, RecordCount -1], VarOleStr);
    UNT         := VarArrayCreate([0, RecordCount -1], VarOleStr);
    PRC         := VarArrayCreate([0, RecordCount -1], VarOleStr);
    EDIT_ID     := VarArrayCreate([0, RecordCount -1], VarOleStr);
    STATEFLAG   := VarArrayCreate([0, RecordCount -1], VarOleStr);
    REP_TOT_MONY  := floattostr(kemak - oldpartsum + newsum);

    for i := 0 to RecordCount -1 do
      begin
        SEQ[i]       := FieldByName('SEQ').AsInteger;
        PARTS_NM[i]  := FieldByName('PARTS_NM').AsString;
        USE_QTY[i]   := FieldByName('USE_QTY').AsInteger;
        UNT[i]       := FieldByName('UNT').AsString;
        PRC[i]       := FieldByName('PRC').AsString;
        EDIT_ID[i]   := FieldByName('EDIT_ID').AsString;
        STATEFLAG[i] := FieldByName('StateFlag').AsString;
        Next;
      end;
  end;

  rv := gga_t_01_005(EQUIP_MGTNO, REQ_NO, ROW_CNT, REP_IN_MONY, SEQ, PARTS_NM, USE_QTY, UNT, PRC, EDIT_ID, REP_TOT_MONY, STATEFLAG);
//  RpcCallNoError(Upd, rv, 'gga_t_01_005', RpcErrorMsg);

  if rv <= 0 then
    begin
    MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
    parthistory;
    end
  else
    begin
     MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
     oldpartsum := strtofloat(Edit1.Text);
     FlagClear(CDSet_REP3, 'stateflag');
    end;
end;


procedure TGG1060S0.CDSET_REP311NewRecord(DataSet: TDataSet);
VAR
iRecCount : integer;
begin
  iRecCount := 0;
  CDSet_REP3.FieldByName('EQUIP_MGTNO').value := DBText6.Field.Value;
  CDSet_REP3.FieldByName('REQ_NO').value    := DBText5.Field.Value;
  CDSet_REP3.FieldByName('stateflag').value   := 'I';

  //showmessage(CDSet_REP3.FieldByName('stateflag').asstring);
  IF CDSet_REP3.RecordCount = 0 then
    begin
    iRecCount := iRecCount +1 ;
    CDSet_REP3.FieldByName('SEQ').Value := iRecCount;
    end
  else
    begin
    CDSet_Cloned.Clone(CDSet_REP3);
    CDSet_Cloned.Last;
    iRecCount := CDSet_Cloned.FieldByName('SEQ').Asinteger;
    iRecCount := iRecCount +1 ;
    CDSet_REP3.FieldByName('SEQ').Value := iRecCount;
    end;

end;


procedure TGG1060S0.CDSET_REP311AfterEdit(DataSet: TDataSet);
begin
  with DataSet do
  if FieldByName('StateFlag').Value <> 'I' then
     FieldByName('StateFlag').Value := 'E';
end;


procedure TGG1060S0.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then SendMessage(dbgrid1.Handle, WM_KEYDOWN, VK_TAB,0);
end;


procedure TGG1060S0.DBGrid1ColExit(Sender: TObject);
begin
  if (dbgrid1.SelectedIndex = 1) or (dbgrid1.SelectedIndex = 3)  then
  begin
    if (dbgrid1.Fields[1].Text <> '') or (dbgrid1.Fields[3].Text <> '') then
    begin
    CDSET_REP3.Edit;
    dbgrid1.Columns.Items[4].Field.AsFloat := dbgrid1.Fields[1].AsFloat * dbgrid1.Fields[3].AsFloat;
    CDSET_REP3.Post;
    end;
  end;

  if dbgrid1.SelectedIndex = 2 then
    begin
      if length(trim(dbgrid1.Fields[2].Text)) > 3 then
      begin
      showmessage('단위의 길이를 초과하였습니다.');
      SendMessage(dbgrid1.Handle, WM_KEYDOWN, VK_LEFT,0);
      PostMessage(dbgrid1.Handle, WM_KEYDOWN, VK_RIGHT,0);
      //Dbgrid1.SelectedIndex := 2;
      //Dbgrid1.SetFocus;
      exit;
      end;
    end;

end;


procedure TGG1060S0.CDSET_REP311BeforeDelete(DataSet: TDataSet);
var
kemak, newsum : double;
begin
  with CDSet_REP3 do
  begin
    ddEQUIP_MGTNO    := DBText6.Field.Value;
    ddREQ_NO         := DBText5.Field.Value;
    ddSEQ            := FieldByName('SEQ').AsString;
    ddREP_IN_MONY    := floattostr(DBSumList1.SumCollection.items[0].SumValue - dbgrid1.Columns.Items[4].Field.AsFloat);
    //showmessage(ddREP_IN_MONY);
    //////
    ///////////
    //SHOWMESSAGE(floattostr(oldpartsum));
    // 장비기본정보테이블의 장비번호에 해당하는 수리횟수와 수리합계금을 불러온다.
    CDSet_1060.Active := False;
    CDSet_1060.Parameters.ParamByName('I_EQUIP_MGTNO').value := DBText6.Field.Value;
    CDSet_1060.Active := True;
    kemak := CDSet_1060.FieldByName('REP_TOT_MONY').value;
    newsum := DBSumList1.SumCollection.items[0].SumValue - dbgrid1.Columns.Items[4].Field.AsFloat;
    /////////////////////////////////////////////////////////////////////////
    ddREP_TOT_MONY   := floattostr(kemak - oldpartsum + newsum);
  end;
end;


procedure TGG1060S0.CDSET_REP311AfterDelete(DataSet: TDataSet);
var
rv : longint;
begin
  rv := gga_t_01_006(ddEQUIP_MGTNO, ddREQ_NO, ddSEQ, ddREP_IN_MONY, ddREP_TOT_MONY );
  if rv <= 0 then
    begin
      showmessage('삭제가 되지 않았습니다.');
      CDSET_REP3.Cancel;
      parthistory;
    end
  else
    begin
      showmessage('성공적으로 삭제되었습니다.');
      oldpartsum := strtofloat(Edit1.Text);
    end;
end;


procedure TGG1060S0.DBSumList1SumListChanged(Sender: TObject);
begin
  if not(CDSET_REP3.Active) then Exit;
  Edit1.text := floattostr(DBSumList1.SumCollection.items[0].SumValue);
end;

procedure TGG1060S0.ed_Wkma1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then st_Wkma1.Caption := GetPsNm(ed_Wkma1.Text);
end;


procedure TGG1060S0.ed_Wkma2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then st_Wkma2.Caption := GetPsNm(ed_Wkma2.Text);
end;


procedure TGG1060S0.ed_Wkma3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then st_Wkma3.Caption := GetPsNm(ed_Wkma3.Text);
end;

procedure TGG1060S0.ed_DsortpcdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then
  begin
  if ed_Dsortpcd.Text = '' then Exit;
  with CDSet_DSOR do
    begin
      Active := False;
      CDSet_DSOR.Parameters.ParamByName('I_CODEGUBN').value := '142';
      CDSet_DSOR.Parameters.ParamByName('I_CCD').value := ed_Dsortpcd.Text;
      Active := True;
      st_Dsortpcd.Caption := FieldByName('CODNAME').AsString;
    end;
  end;
end;

procedure TGG1060S0.BitBtn1Click(Sender: TObject);
var
rv : longint;
dEQUIP_MGTNO, dREQ_NO, dREP_FREQ, dREP_TOT_MONY : string;
su : integer;
kemak : double;
begin
  if CDSet_REP2.Eof then exit;

  // 수리내역을 삭제시에는 모든부품등록을 삭제해야함
  with CDSet_REP3 do
    begin
    Active := False;
    CDSet_REP3.Parameters.ParamByName('I_EQUIP_MGTNO').value := DBText6.Field.Value;
    CDSet_REP3.Parameters.ParamByName('I_REQ_NO').value := DBText5.Field.Value;
    Active := True;
    //////////
    if RecordCount <> 0 then
    begin
    MessageDlg('부품이 등록되어 있습니다.'+#13+#13+'부품을 삭제하고 수리내역을 삭제하세요.!!', mtInformation, [mbOK],0);
    exit;
    end;
    end;
  /////////////
  // 장비기본정보테이블의 장비번호에 해당하는 수리횟수와 수리합계금을 불러온다.
  CDSet_1060.Active := False;
  CDSet_1060.Parameters.ParamByName('I_EQUIP_MGTNO').value := DBText6.Field.Value;
  CDSet_1060.Active := True;

  su    := CDSet_1060.FieldByName('REP_FREQ').value;
  kemak := CDSet_1060.FieldByName('REP_TOT_MONY').value;

  //showmessage('총금액' + floattostr(kemak) + '  외부비용을 삭제:' + floattostr(oldoutsum)); //CDSet_REP2.FieldByName('OUT_CST').value);

  with CDSet_REP2 do
  begin
    dEQUIP_MGTNO    := DBText6.Field.Value;
    dREQ_NO         := DBText5.Field.Value;
    dREP_FREQ       := inttostr(su - 1);
    dREP_TOT_MONY   := floattostr(kemak - oldoutsum); //FieldByName('OUT_CST').value);
  end;
  //SHOWMESSAGE('합계 - 외부비용:' + dREP_TOT_MONY);
  /////////
  rv := gga_t_01_007(dEQUIP_MGTNO, dREQ_NO, dREP_FREQ, dREP_TOT_MONY );
  if rv <= 0 then
    begin
      showmessage('삭제가 되지 않았습니다.');
      CDSET_REP2.Cancel;
      reqhistory;
    end
  else
    begin
      showmessage('성공적으로 삭제되었습니다.');
      reqhistory;
      GG1040S0.CDSET_REP1.Edit;
      GG1040S0.CDSET_REP1.FieldByName('REP_STR_DTE').Value := '';
      GG1040S0.CDSET_REP1.FieldByName('REP_END_DTE').Value := '';
      GG1040S0.CDSET_REP1.FieldByName('AFTER_RK').Value := '';
    end;
end;

procedure TGG1060S0.CDSET_REP311BeforePost(DataSet: TDataSet);
begin
  //if (dbgrid1.SelectedIndex = 1) or (dbgrid1.SelectedIndex = 3)  then
  //begin
    if (dbgrid1.Fields[1].Text <> '') or (dbgrid1.Fields[3].Text <> '') then
    //begin
    //CDSET_REP3.Edit;
    dbgrid1.Columns.Items[4].Field.AsFloat := dbgrid1.Fields[1].AsFloat * dbgrid1.Fields[3].AsFloat;
    Edit1.text := floattostr(DBSumList1.SumCollection.items[0].SumValue);
    //CDSET_REP3.Post;
    //end;
  //end;
end;

procedure TGG1060S0.dtp_strdteKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    key := #0;
  end;
end;



procedure TGG1060S0.rg_endClick(Sender: TObject);
var
a : string;
begin
  if rg_end.ItemIndex = 0 then
  begin
    dtp_enddte.date := strtodate('9999-12-31');
    dtp_enddte.Enabled := False;
  end
  else
  begin
    dtp_enddte.Enabled := True;
    a := datetostr(dtp_enddte.date);
    if a = '9999-12-31' then
    begin
    dtp_enddte.date := Date;
    end;
  end;

end;

procedure TGG1060S0.bbt_DeleteClick(Sender: TObject);
begin
  if not(CDSet_REP3.Active) then Exit;
  if CDSet_REP3.RecordCount < 1 then Exit;
end;

end.
