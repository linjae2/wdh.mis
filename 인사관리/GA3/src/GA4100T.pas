//------------------------------------------------------------------------------
// 프로그램명 : 교육과정등록(GA4100S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Spin, ComCtrls, DBGridEH,
  DBCtrls, Db, DBClient, Mask, Variants, ADODB, Excels;

type
  TGA4100S = class(TForm)
    DS_GAEDCURT: TDataSource;
    GBx1: TGroupBox;
    DBGridEH1: TDBGridEH;
    dbed_REGDTE: TDBEdit;
    dbed_CHA_DTE: TDBEdit;
    DBLCBox037: TDBLookupComboBox;
    GBx2: TGroupBox;
    Label2: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    dbed_EDU_CRSE_CD: TDBEdit;
    dbed_EDU_CRSE_NM: TDBEdit;
    dbmo_EDU_CTNT: TDBMemo;
    dbed_EDU_PTS: TDBEdit;
    dbed_PERSN_CON: TDBEdit;
    DBCBx_NEC_CLS: TDBCheckBox;
    DBCBx_YN_YN: TDBCheckBox;
    DBCBx_RE_YN: TDBCheckBox;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    DS037: TDataSource;
    Label1: TLabel;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
    CDSet037ETC: TStringField;
    CDSet037YN: TStringField;
    CDSet_GAEDCHAT: TADOQuery;
    CDSet_GAEDCHATEDU_CRSE_CD: TStringField;
    CDSet_GAEDCHATEDU_YR: TStringField;
    CDSet_GAEDCHATEDU_ORD_NUM: TIntegerField;
    CDSet_GAEDCHATT_EDU_CAPA: TIntegerField;
    CDSet_GAEDCHATT_ATT_NUM: TIntegerField;
    CDSet_GAEDCHATEDU_PLACE: TStringField;
    CDSet_GAEDCHATEDU_SDTE: TStringField;
    CDSet_GAEDCHATEDU_EDTE: TStringField;
    CDSet_GAEDCHATLECT_NM: TStringField;
    CDSet_GAEDCHATEDU_DID: TStringField;
    CDSet_GAEDCHATBUD: TFloatField;
    CDSet_GAEDCHATMONY_REAL: TFloatField;
    CDSet_GAEDCHATEMP_INS_AMT: TFloatField;
    CDSet_GAEDCHATEDU_TIM: TBCDField;
    CDSet037SORT: TBCDField;
    CDSet_GAEDCURT: TADOQuery;
    CDSet_GAEDCURTLu_EDU_CLS_CD: TStringField;
    CDSet_GAEDCURTEDU_CRSE_CD: TStringField;
    CDSet_GAEDCURTEDU_CRSE_NM: TStringField;
    CDSet_GAEDCURTEDU_CLS_CD: TStringField;
    CDSet_GAEDCURTEDU_CTNT: TStringField;
    CDSet_GAEDCURTEDU_PTS: TBCDField;
    CDSet_GAEDCURTPERSN_CON: TStringField;
    CDSet_GAEDCURTNEC_CLS: TStringField;
    CDSet_GAEDCURTREGDTE: TStringField;
    CDSet_GAEDCURTCHA_DTE: TStringField;
    CDSet_GAEDCURTYN_YN: TStringField;
    CDSet_GAEDCURTRE_YN: TStringField;
    CDSet_GAEDCURTEDIT_DTE: TStringField;
    CDSet_GAEDCURTEDIT_ID: TStringField;
    CDSet_GAEDCURTCLS_CD: TStringField;
    CDSet_GAEDCURTGAR_DTE: TStringField;
    CDSet_GAEDCURTYR: TStringField;
    CDSetChk: TADOQuery;
    CDSetChkEDU_CRSE_CD: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure dbed_REGDTEChange(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet_GAEDCURTAfterInsert(DataSet: TDataSet);
    procedure CDSet_GAEDCURTAfterPost(DataSet: TDataSet);
    procedure CDSet_GAEDCURTBeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure DBCBx_NEC_CLSClick(Sender: TObject);
    procedure DBCBx_YN_YNClick(Sender: TObject);
    procedure DBCBx_RE_YNClick(Sender: TObject);
    procedure DateTimePicker1Change(Sender: TObject);
    procedure DateTimePicker2Change(Sender: TObject);
    procedure CDSet_GAEDCURTAfterScroll(DataSet: TDataSet);
    procedure dbed_EDU_PTSExit(Sender: TObject);
    procedure CDSet_GAEDCURTAfterOpen(DataSet: TDataSet);
    procedure dbed_EDU_CRSE_CDExit(Sender: TObject);
    procedure CDSet_GAEDCURTAfterEdit(DataSet: TDataSet);
    procedure DBLCBox037Enter(Sender: TObject);
    procedure dbed_EDU_CRSE_NMExit(Sender: TObject);
    procedure dbed_PERSN_CONExit(Sender: TObject);
    procedure DBGridEH1CellClick(Column: TColumnEH);
    procedure CDSet_GAEDCURTBeforeDelete(DataSet: TDataSet);
    procedure btn_EXCELClick(Sender: TObject);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure FieldEnable;
    procedure FieldDisable;
  end;

var
  GA4100S: TGA4100S;

implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}


procedure TGA4100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4100S := nil;
   Action := caFree;
end;

procedure TGA4100S.bbt_closeClick(Sender: TObject);
begin
   GA4100S.Close;
end;

procedure TGA4100S.FormShow(Sender: TObject);
begin
   //교육구분명과 코드를 선택하여 가져온다.
   CDSet037.Active := False;
   CDSet037.Active := True;

   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;

   DateTimePicker1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   DateTimePicker2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   FieldDisable;
   dbed_EDU_CRSE_CD.Enabled := False;
   dbed_EDU_CRSE_CD.Color := clSilver;
end;

procedure TGA4100S.dbed_REGDTEChange(Sender: TObject);
begin
   if CDSet_GAEDCURT.Active then
   begin
     if Trim(dbed_REGDTE.Text) <> '' then
       DateTimePicker1.Date := StrToDate2(dbed_REGDTE.Text);
   end;
end;

procedure TGA4100S.FieldEnable;
begin
  dbed_EDU_CRSE_NM.Enabled := True;
  dbed_EDU_CRSE_NM.Color   := clWhite;
  dbed_EDU_PTS.Enabled     := True;
  dbed_EDU_PTS.Color       := clWhite;
  dbed_PERSN_CON.Enabled   := True;
  dbed_PERSN_CON.Color     := clWhite;
  DateTimePicker1.Enabled  := True;
  DateTimePicker1.Color    := clWhite;
  DateTimePicker2.Enabled  := True;
  DateTimePicker2.Color    := clWhite;
  DBCBx_NEC_CLS.Enabled    := True;
  DBCBx_NEC_CLS.Color      := clBtnFace;
  DBCBx_YN_YN.Enabled      := True;
  DBCBx_YN_YN.Color        := clBtnFace;
  DBCBx_RE_YN.Enabled      := True;
  DBCBx_RE_YN.Color        := clBtnFace;
  dbmo_EDU_CTNT.Enabled    := True;
  dbmo_EDU_CTNT.Color      := clWhite;
end;

procedure TGA4100S.FieldDisable;
begin
  dbed_EDU_CRSE_NM.Enabled := False;
  dbed_EDU_CRSE_NM.Color   := clSilver;
  dbed_EDU_PTS.Enabled     := False;
  dbed_EDU_PTS.Color       := clSilver;
  dbed_PERSN_CON.Enabled   := False;
  dbed_PERSN_CON.Color     := clSilver;
  DateTimePicker1.Enabled  := False;
  DateTimePicker1.Color    := clSilver;
  DateTimePicker2.Enabled  := False;
  DateTimePicker2.Color    := clSilver;
  DBCBx_NEC_CLS.Enabled    := False;
  DBCBx_NEC_CLS.Color      := clSilver;
  DBCBx_YN_YN.Enabled      := False;
  DBCBx_YN_YN.Color        := clSilver;
  DBCBx_RE_YN.Enabled      := False;
  DBCBx_RE_YN.Color        := clSilver;
  dbmo_EDU_CTNT.Enabled    := False;
  dbmo_EDU_CTNT.Color      := clSilver;
end;

procedure TGA4100S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  if ( CDSet_GAEDCURT.State in [dsEdit, dsInsert] ) then
  begin
    case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
       mrYes   :
       begin
         CDSet_GAEDCURT.Post;
         ShowMessage('저장하였습니다.');
       end;
    end;
  end;

  if (DBLCBox037.Text = '') or (DBLCBox037.Text = '교육구분') then
  begin
    ShowMessage('교육구분을 선택해주십시요!');
    DBLCBox037.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor :=  crHourglass;

    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDCURT01					|
    //	Description	: 교육과정테이블을 교육구분코드를 이용하여 조회한다.	|
    //	Relational Table: GAEDCURT						|
    //---------------------------------------------------------------------------
    CDSet_GAEDCURT.Close;
    CDSet_GAEDCURT.SQL.Clear;

    sString := ' SELECT * FROM GAEDCURT '
              +' WHERE EDU_CLS_CD LIKE ''' + DBLCBox037.KeyValue + ''' ';

    CDSet_GAEDCURT.SQL.Text := sString;
    CDSet_GAEDCURT.Open;

    //수정과 추가시 데이터의 key값을 check하기위해 변하기전의
    //key값을 데이터셋에 저장한다.
    if CDSet_GAEDCURT.Active then
       CDSetChk.Clone(CDSet_GAEDCURT);

    dbed_EDU_CRSE_CD.Enabled := False;
    dbed_EDU_CRSE_CD.Color := clSilver;
    FieldDisable;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4100S.bbt_deleteClick(Sender: TObject);
begin
  // 데이터셋의 상태가 DeActive인 상테에서는 빠져나감
  if (CDSet_GAEDCURT.IsEmpty) then exit;

  //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
  if CDSet_GAEDCURT.RecordCount > 0 then
  begin
     case MessageDlg('삭제하시겠습니까?', mtConfirmation,
       [mbYes, mbNo], 0) of
        mrYes :
        begin
          //--------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAEDCHAT04
          //	Description	: 교육차수테이블을 교육과정코드를 이용하여 조회
          //	Relational Table: GAEDCHAT           			                |
          //      MADE BY         : 양준규
          //--------------------------------------------------------------
          CDSet_GAEDCHAT.Active := False;
          CDSet_GAEDCHAT.Parameters.ParamByName('IN_EDU_CRSE_CD').Value := DBGridEH1.Fields[1].Text;
          CDSet_GAEDCHAT.Active := True;

          if CDSet_GAEDCHAT.RecordCount > 0 then
          begin
            Showmessage('교육차수가 존재하므로 교육과정을 삭제할 수 없습니다');
            Exit;
          end;

          CDSet_GAEDCURT.Delete;
          ShowMessage('삭제하였습니다.');
          CDSetChk.Clone(CDSet_GAEDCURT);
        end;
     end;
  end;

  dbed_EDU_CRSE_CD.Enabled := False;
  dbed_EDU_CRSE_CD.Color := clSilver;
end;

procedure TGA4100S.bbt_saveClick(Sender: TObject);
begin
   // 데이터셋의 상태가 DeActive인 상테에서는 빠져나감
   if (CDSet_GAEDCURT.IsEmpty) then exit;

   // 변경된 레코드가 존재하면 저장되도록 설정.
   if (CDSet_GAEDCURT.State in [dsEdit,dsInsert])  then
   begin
     CDSet_GAEDCURT.Post;
     ShowMessage('저장하였습니다.');
   end;

   dbed_EDU_CRSE_CD.Enabled := False;
   dbed_EDU_CRSE_CD.Color   := clSilver;
end;

procedure TGA4100S.bbt_inputClick(Sender: TObject);
begin
   dbed_EDU_CRSE_CD.Enabled := True;
   dbed_EDU_CRSE_CD.Color := clWhite;
   FieldEnable;

   // CDSet_GAEDCURT의 상태가 Active인 상태에서만 추가가 가능하도록 설정.
   if CDSet_GAEDCURT.Active then
      CDSet_GAEDCURT.Append ;
end;

procedure TGA4100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if ( CDSet_GAEDCURT.State in [dsEdit, dsInsert] ) then
  begin
    case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                  [mbYes,mbNo,mbCancel], 0) of
       mrYes   : CDSet_GAEDCURT.Post;
       mrCancel: CanClose := False;
    end;
  end;  
end;

procedure TGA4100S.CDSet_GAEDCURTAfterInsert(DataSet: TDataSet);
begin
   //추가작업시 초기값을 입력한다.
   CDSet_GAEDCURT.FieldByName('EDU_CLS_CD').Value := DBLCBox037.KeyValue;
   CDSet_GAEDCURT.FieldByName('NEC_CLS').Value := 'N';  //필수여부
   CDSet_GAEDCURT.FieldByName('YN_YN').Value   := 'N';  //부서장승인필요여부
   CDSet_GAEDCURT.FieldByName('RE_YN').Value   := 'N';  //재교육가능여부
   CDSet_GAEDCURT.FieldByName('REGDTE').Value  := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet_GAEDCURT.FieldByName('CHA_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   dbed_EDU_CRSE_CD.SetFocus;
end;

procedure TGA4100S.CDSet_GAEDCURTAfterPost(DataSet: TDataSet);
begin
   //추가작업이 끝나 레코드의 이동이 있을경우 교육과정코드와
   //이름을 수정하지 못하도록 막아놓음.
   //   dbed_EDU_CRSE_CD.ReadOnly := True;
   //   dbed_EDU_CRSE_NM.ReadOnly := True;

   //교육과정이 존재하지 않으면 다음 check를 위해 데이터셋을 저장한다.
   CDSetChk.Clone(CDSet_GAEDCURT);
end;

procedure TGA4100S.CDSet_GAEDCURTBeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
   if CDSet_GAEDCURT.State = dsInsert then
   begin
      if (CDSet_GAEDCURT.FieldByName('EDU_CRSE_CD').Value = '') Or
         (CDSet_GAEDCURT.FieldByName('EDU_CRSE_CD').IsNull) then
      begin
         Screen.Cursor :=  crDefault;
         ShowMessage('교육과정코드를 입력하세요!');
         dbed_EDU_CRSE_CD.SetFocus;
         Abort ;
      end;

      //교육과정 추가작업시 중복추가가 없는지를 Check한다.
{      if CDSetChk.FindKey([CDSet_GAEDCURT.FieldByName('EDU_CRSE_CD').AsString]) then
      begin
         Screen.Cursor :=  crDefault;
         // 교육과정이 존재하면 작업한 내용을 삭제한다.
         ShowMessage('OCS:<안내> 교육과정이 이미등록되어 있습니다!');
         dbed_EDU_CRSE_CD.SetFocus;
         Abort ;
      end; }
   end;

   if (CDSet_GAEDCURT.FieldByName('EDU_CRSE_NM').Value = '') Or
      (CDSet_GAEDCURT.FieldByName('EDU_CRSE_NM').IsNull) then
   begin
      Screen.Cursor :=  crDefault;
      ShowMessage('교육과정이름을 입력하세요!');
      dbed_EDU_CRSE_NM.SetFocus;
      Abort ;
   end;

  try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet_GAEDCURT.FieldByName('REGDTE').Value := DateToStr2(DateTimePicker1.Date);
    CDSet_GAEDCURT.FieldByName('CHA_DTE').Value := DateToStr2(DateTimePicker2.Date);
    CDSet_GAEDCURT.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet_GAEDCURT.FieldByName('YR').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value;
    CDSet_GAEDCURT.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet_GAEDCURT.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet_GAEDCURT,'GAEDCURT')
    else if CDSet_GAEDCURT.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet_GAEDCURT,'GAEDCURT');

    if iResult <> 'OK' then CDSet_GAEDCURT.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4100S.DBCBx_NEC_CLSClick(Sender: TObject);
begin
   if CDSet_GAEDCURT.State in [dsEdit, dsInsert] then
      if DBCBx_NEC_CLS.Checked then
         DBGridEH1.Fields[8].Text := DBCBx_NEC_CLS.ValueChecked
      else
         DBGridEH1.Fields[8].Text := DBCBx_NEC_CLS.ValueUnchecked;
end;

procedure TGA4100S.DBCBx_YN_YNClick(Sender: TObject);
begin
   if CDSet_GAEDCURT.State in [dsEdit, dsInsert] then
      if DBCBx_YN_YN.Checked then
         DBGridEH1.Fields[9].Text := DBCBx_YN_YN.ValueChecked
      else
         DBGridEH1.Fields[9].Text := DBCBx_YN_YN.ValueUnchecked;

end;

procedure TGA4100S.DBCBx_RE_YNClick(Sender: TObject);
begin
   if CDSet_GAEDCURT.State in [dsEdit, dsInsert] then
      if DBCBx_RE_YN.Checked then
         DBGridEH1.Fields[10].Text := DBCBx_RE_YN.ValueChecked
      else
         DBGridEH1.Fields[10].Text := DBCBx_RE_YN.ValueUnchecked;

end;

procedure TGA4100S.DateTimePicker1Change(Sender: TObject);
begin
   //if DBGridEH1.Fields[6].Text <> '' then
   begin
      CDSet_GAEDCURT.Edit;
      DBGridEH1.Fields[6].Text :=
         DateToStr2(DateTimePicker1.Date);
   end;

end;

procedure TGA4100S.DateTimePicker2Change(Sender: TObject);
begin
   if DateTimePicker2.Date < DateTimePicker1.Date then
   begin
     DateTimePicker2.Date := StrToDate2(CDSet_GAEDCURT.FieldByName('CHA_DTE').Value);
     DateTimePicker2.SetFocus;
     Exit;
   end;
   //if DBGridEH1.Fields[7].Text <> '' then
   begin
     CDSet_GAEDCURT.Edit;
     DBGridEH1.Fields[7].Text := DateToStr2(DateTimePicker2.Date);
   end;
end;

procedure TGA4100S.CDSet_GAEDCURTAfterScroll(DataSet: TDataSet);
begin
  if DBGridEH1.Fields[6].Text <> '' then
     DateTimePicker1.Date := StrToDate2(DBGridEH1.Fields[6].Text);
  if DBGridEH1.Fields[7].Text <> '' then
     DateTimePicker2.Date := StrToDate2(DBGridEH1.Fields[7].Text);
end;

procedure TGA4100S.dbed_EDU_PTSExit(Sender: TObject);
begin
   if CDSet_GAEDCURT.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[4].Text := dbed_EDU_PTS.Text;
   end;

procedure TGA4100S.CDSet_GAEDCURTAfterOpen(DataSet: TDataSet);
begin
   CDSetChk.Clone(CDSet_GAEDCURT);
end;

procedure TGA4100S.dbed_EDU_CRSE_CDExit(Sender: TObject);
begin
   if CDSet_GAEDCURT.State = dsInsert then
   begin
      if dbed_EDU_CRSE_CD.Text = '' then
      begin
         case MessageDlg('교육과정코드가 없습니다 교육과정추가등록' + #13
                       + '     작업을 계속하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo], 0) of
            mrYes   : dbed_EDU_CRSE_CD.SetFocus;
            mrNo    : begin
                        CDSet_GAEDCURT.Delete;
                        dbed_EDU_CRSE_CD.Enabled := False;
                      end;
         end;
         Exit;
      end
      else if CDSetChk.Locate('EDU_CRSE_CD', dbed_EDU_CRSE_CD.Text, []) then
      begin
        ShowMessage('교육과정코드가 이미 존재합니다!');
        dbed_EDU_CRSE_CD.SetFocus;
      end;
   end;
end;

procedure TGA4100S.CDSet_GAEDCURTAfterEdit(DataSet: TDataSet);
begin
  if  CDSet_GAEDCURT.State = dsEdit then
    CDSet_GAEDCURT.FieldByName('CHA_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGA4100S.DBLCBox037Enter(Sender: TObject);
begin
   CDSet037.Active := False;    // 교육구분
   CDSet037.Active := True;
end;

procedure TGA4100S.dbed_EDU_CRSE_NMExit(Sender: TObject);
begin
  if CDSet_GAEDCURT.State = dsInsert then
      DBGridEH1.Fields[1].Text := dbed_EDU_CRSE_CD.Text;
end;

procedure TGA4100S.dbed_PERSN_CONExit(Sender: TObject);
begin
   if CDSet_GAEDCURT.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[5].Text := dbed_PERSN_CON.Text;
end;

procedure TGA4100S.DBGridEH1CellClick(Column: TColumnEH);
begin
  FieldEnable;
end;

procedure TGA4100S.CDSet_GAEDCURTBeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet_GAEDCURT,'GAEDCURT');

    if iResult <> 'OK' then CDSet_GAEDCURT.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4100S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet_GAEDCURT.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet_GAEDCURT do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    pl_Wait2.Visible := False;
    CDSet_GAEDCURT.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;



procedure TGA4100S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
  end;
end;

procedure TGA4100S.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ( key = #13 ) then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
      //key := #0;
    end;
end;

end.
