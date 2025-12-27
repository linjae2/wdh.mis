unit GB5220T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Mask, Buttons, Spin, Grids, DBGridEH,
  DBCtrls, Db, DBClient, ADODB;

type
  TGB5220S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    Panel2: TPanel;
    DBGridEH1: TDBGridEH;
    grbx_Money: TGroupBox;
    dbed_1: TDBEdit;
    dbed_2: TDBEdit;
    dbed_3: TDBEdit;
    dbed_4: TDBEdit;
    dbed_5: TDBEdit;
    dbed_6: TDBEdit;
    dbed_7: TDBEdit;
    dbed_8: TDBEdit;
    dbed_9: TDBEdit;
    dbed_10: TDBEdit;
    dbed_11: TDBEdit;
    dbed_12: TDBEdit;
    dbed_13: TDBEdit;
    dbed_14: TDBEdit;
    Panel4: TPanel;
    Label85: TLabel;
    Label6: TLabel;
    bbt_Query: TBitBtn;
    GroupBox4: TGroupBox;
    Label81: TLabel;
    Label84: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    dbed_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_Posrk: TDBEdit;
    dbed_Jobtype: TDBEdit;
    dbed_CostUnt: TDBEdit;
    dbed_Indate: TDBEdit;
    ed_ID: TEdit;
    DS1: TDataSource;
    Timer1: TTimer;
    pn_Save: TPanel;
    grbx_BFWK: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label10: TLabel;
    dbed_CD: TDBEdit;
    dbed_Buisno: TDBEdit;
    dbed_Co_Nm: TDBEdit;
    sbt_View: TSpeedButton;
    bbt_Insert: TBitBtn;
    StatusBar1: TStatusBar;
    dtp_Adj_Dt: TDateTimePicker;
    CDSet1: TADOQuery;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1ID: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1PRWRK_SEQ: TIntegerField;
    CDSet1PRWRK_CD: TStringField;
    CDSet1BUISNO: TStringField;
    CDSet1CO_NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1PY_SUM: TBCDField;
    CDSet1BNS_SUM: TBCDField;
    CDSet1INSMONY: TBCDField;
    CDSet1CARE_MONY: TBCDField;
    CDSet1EDU_MONY: TBCDField;
    CDSet1NEEDMNY1: TBCDField;
    CDSet1NEEDMNY2: TBCDField;
    CDSet1WKINCM: TBCDField;
    CDSet1FND_OUTGO: TBCDField;
    CDSet1HOUSE_FND: TBCDField;
    CDSet1SSVING: TBCDField;
    CDSet1PENS_SVG: TBCDField;
    CDSet1TAX_D_1: TBCDField;
    CDSet1TAX_D_2: TBCDField;
    CDSet1INCOM_TAX: TBCDField;
    CDSet1RESID_TAX: TBCDField;
    CDSet1SPARE_1: TBCDField;
    CDSet1SPARE_2: TBCDField;
    CDSet1SPARE_3: TBCDField;
    CDSet1SPARE_4: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Ca_Serial: TIntegerField;
    StatusBar2: TStatusBar;
    DBEdit1: TDBEdit;
    Panel54: TPanel;
    Panel59: TPanel;
    Panel60: TPanel;
    Panel61: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Panel11: TPanel;
    Panel12: TPanel;
    Panel13: TPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure ed_IDChange(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure CDSet1ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure bbt_InsertClick(Sender: TObject);
    procedure dbed_14KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure CDSet1PRWRK_CDChange(Sender: TField);
    procedure CDSet1BUISNOChange(Sender: TField);
    procedure sbt_ViewClick(Sender: TObject);
    procedure dbed_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dtp_Adj_DtChange(Sender: TObject);
  private
    s_Adjdt : String;
    arrData : Array[1..12] of String;
    procedure prEnabled(bYN:Boolean; bOn:Boolean);
    procedure prAssign(dsWhat:TDataSet; bArrToDS:Boolean);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5220S: TGB5220S;

implementation

uses GBDMT, GB5200T, mUtils, GB5221T, GASPLHT, comfunc;

{$R *.DFM}

procedure TGB5220S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
     GBDMS.CDSet_Sysdate.Active := True;

     dtp_Adj_Dt.Date :=  StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
     GBDMS.CDSet_Sysdate.Active := False;

     prEnabled(False, False);
end;

procedure TGB5220S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5220S := nil;
  Action := caFree;
end;

procedure TGB5220S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                  //rc := ApplyUpdates(0);
                end;
        mrCancel : CanClose := False;
  end;
end;

procedure TGB5220S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
  begin
    if Not((ActiveControl.Name = 'ed_ID') or (ActiveControl.Name = 'dbed_CD') or
           (ActiveControl.Name = 'dbed_14')) Then
      SelectNext(ActiveControl as TWinControl, True, True );
  end
  else if Key = vk_F12 Then
  begin
    {저장}
    if bbt_Save.Enabled = True Then
       bbt_SaveClick(Sender);
  end
  else if Key = vk_F2 Then
  begin
    {신규}
    if bbt_Insert.Enabled = True Then
       bbt_InsertClick(Sender);
  end
  else if Key = vk_F4 Then
  begin
    {화면 Clear}
    prEnabled(False, True);
    ed_ID.Text := '';
    ed_ID.SetFocus;
  end
  else if Key = vk_F5 Then
  begin
    {ID입력하는 곳으로}
    ed_ID.SelectAll;
    ed_ID.SetFocus;
  end
  else if Key = vk_F9 Then
  begin
    {근무지내역 폼}
    if sbt_View.Enabled = True Then
       sbt_ViewClick(Sender);
  end;
end;

procedure TGB5220S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5220S.Close;
end;

procedure TGB5220S.bbt_QueryClick(Sender: TObject);
begin
     if Length(ed_id.Text) <> 5 then
     begin
          ShowMessage('개인번호를 제대로 입력하여 주십시요!');
          ed_ID.SelectAll;
          ed_ID.SetFocus;
          exit;
     end;

     s_Adjdt := DateToStr2( dtp_Adj_Dt.Date ) ;

     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          With CDset1 do
          begin
              Active := False;
              Sql.Clear;
              Sql.Add('select                                         ');
              Sql.Add('        ID,                                    ');             //* Y */ /*개인번호*/
              Sql.Add('        ADJMT_DT,                              ');             //* Y */ /*정산일자*/
              Sql.Add('        PRWRK_SEQ,                             ');             //* Y */ /*전근무지순번*/
              Sql.Add('        PRWRK_CD,                              ');             //*전근무지코드*/
              Sql.Add('        BUISNO,                                ');             //*사업자등록번호*/
              Sql.Add('        CO_NM,                                 ');             //*사업자명*/
              Sql.Add('        JOBTYPE_CD,                            ');             //*직종코드*/
              Sql.Add('        NM,                                    ');             //*성명*/
              Sql.Add('        SSN,                                   ');             //*주민등록번호*/
              Sql.Add('        JOBTYPE1_CD,                           ');             //*직종구분*/
              Sql.Add('        POSRK_CD,                              ');             //*직급코드*/
              Sql.Add('        NEW_PYSTEP,                            ');             //*최신호봉*/
              Sql.Add('        OLD_PYSTEP,                            ');             //*구호봉*/
              Sql.Add('        CU_DUTY_CD,                            ');             //*현재직책코드*/
              Sql.Add('        COST_UNT_CD,                           ');             //*책임회계단위코드*/
              Sql.Add('        IN_HOSPI_DT,                           ');             //*입사일자*/
              Sql.Add('        PY_SUM,                                ');             //*급여총액*/
              Sql.Add('        BNS_SUM,                               ');             //*상여총액*/
              Sql.Add('        INSMONY,                               ');             //*보험료*/
              Sql.Add('        CARE_MONY,                             ');             //*의료비*/
              Sql.Add('        EDU_MONY,                              ');             //*교육비*/
              Sql.Add('        NEEDMNY1,                              ');             //*필요경비１*/
              Sql.Add('        NEEDMNY2,                              ');             //*필요경비２*/
              Sql.Add('        WKINCM,                                ');             //*근로소득*/
              Sql.Add('        FND_OUTGO,                             ');             //*기금출연*/
              Sql.Add('        HOUSE_FND,                             ');             //*주택자금*/
              Sql.Add('        SSVING,                                ');             //*증권저축*/
              Sql.Add('        PENS_SVG,                              ');             //*연금저축*/
              Sql.Add('        TAX_D_1,                               ');             //*세액공제1*/
              Sql.Add('        TAX_D_2,                               ');             //*세액공제２*/
              Sql.Add('        INCOM_TAX,                             ');             //*소득세*/
              Sql.Add('        RESID_TAX,                             ');             //*주민세*/
              Sql.Add('        SPARE_1,                               ');             //*여분1*/
              Sql.Add('        SPARE_2,                               ');             //*여분2*/
              Sql.Add('        SPARE_3,                               ');             //*여분3*/
              Sql.Add('        SPARE_4,                               ');             //*여분4*/
              Sql.Add('        EDIT_DT,                               ');             //*수정일*/
              Sql.Add('        EDIT_ID                                ');
              Sql.Add('from GBBFWKPT                                  ');
              Sql.Add('where ID = isnull(ltrim(rtrim('''+ed_id.Text+''')),ID)         ');
              Sql.Add('and   ADJMT_DT = '''+s_Adjdt+'''                             ');
              Sql.Add('order by ID, ADJMT_DT, PRWRK_SEQ               ');
              Active := True;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

     if CDSet1.RecordCount < 1 then
     begin
          {인사&급여마스터 데이터 확인}
          GBDMS.CDSet_Comm_Open_Procedure(Trim(ed_Id.Text));

          if GBDMS.CDSet_Comm.RecordCount < 1 then {인사&급여마스터에도 데이터가 없다면}
          begin
               MessageDlg('개인번호'+ed_Id.Text+'는 인사&급여 기본 정보에도 자료가 없습니다.'
                          +#13+'확인하십시요!',
                           mtInformation, [mbOK],0);
               prEnabled(False, False);
               ed_ID.SetFocus;
               exit;
          end
          else {인사&급여마스터에 자료가 있을 때}
          begin
               {인사&급여 정보를 배열로 옮기기}
               prAssign(GBDMS.CDSet_Comm, False);
               CDSet1.Append;
          end;
     end
     else
     begin
          {종전근무지 테이블 기본 정보를 배열로 옮기기}
          prAssign(CDSet1, False);
     end;

     prEnabled(True, False);

     dbed_CD.SelectAll;
     dbed_CD.SetFocus;
end;

procedure TGB5220S.bbt_InsertClick(Sender: TObject);
begin
  CDSet1.Append;
end;

procedure TGB5220S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    CDSet1.Delete;

    prEnabled(False, False);

    {근무지 자료가 하나도 없으면 ID도 없앤다}
    if CDSet1.Active = False Then
      ed_ID.Text := '';
    ed_ID.SetFocus;
  end;
end;

procedure TGB5220S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                Screen.Cursor := crSQLWait;
                CDSet1.Edit;
                CDSet1.FieldByName('ADJMT_DT').AsString := s_Adjdt ;
                CDSet1.Post;
                Screen.Cursor := crArrow;
                Timer1.Enabled := True;
              end;
      mrNo : begin
               CDSet1.Cancel;
             end;
  end;

  dbed_CD.SelectAll;
  dbed_CD.SetFocus;
end;

procedure TGB5220S.sbt_ViewClick(Sender: TObject);
var
  sNo : String;
begin
  GBDMS.CDSet_Pw_Pla.Open;
  GB5221S := TGB5221S.Create(Application);
  GB5221S.ShowModal;

  if Not GBDMS.CDSet_Pw_Pla.Eof then
  begin
    if CDSet1.State = dsBrowse Then
      CDSet1.Edit;

    {사업자명과 사업자등록번호를 옮김}
    sNo := GBDMS.CDSet_Pw_Pla.FieldByName('REM').Value;
    Delete(sNo,4,1);
    Delete(sNo,6,1);
    CDSet1PRWRK_CD.Value := GBDMS.CDSet_Pw_Pla.FieldByName('SMAGRP_CD').Value;
    CDSet1CO_NM.Value    := GBDMS.CDSet_Pw_Pla.FieldByName('KOR_NM').Value;
    CDSet1BUISNO.Value   := sNo;

    {금액내역 부분으로 이동}
    SelectNext(grbx_Money as TWinControl, True, True);
  end;
  GBDMS.CDSet_Pw_Pla.Close;
end;

procedure TGB5220S.ed_IDChange(Sender: TObject);
begin
  prEnabled(False, True);
end;

procedure TGB5220S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_QueryClick(Sender);
end;

procedure TGB5220S.dbed_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sNo : String;
begin
  if Key = vk_Return Then
  begin
    if Length(dbed_CD.Text) = 0 Then
      SelectNext(ActiveControl as TWinControl,True,True)
    else if Length(dbed_CD.Text) = 1 Then
    begin
      ShowMessage('전근무지 코드를 정확히 입력하여 주십시요!');
      CDSet1BUISNO.Value := '';
      CDSet1CO_NM.Value := '';
      dbed_CD.SelectAll;
      dbed_CD.SetFocus;
    end
    else
    begin
      if CDSet1.State = dsBrowse Then
        CDSet1.Edit;

      {입력한 전근무지 코드가 있는지 검사}
      if GBDMS.CDSet_Pw_Pla.Locate('SMAGRP_CD',dbed_CD.Text,[loCaseInsensitive]) = True Then
      begin
        {사업자명과 사업자등록번호를 옮김}
        sNo := GBDMS.CDSet_Pw_Pla.Lookup('SMAGRP_CD',dbed_CD.Text,'REM');
        Delete(sNo,4,1);
        Delete(sNo,6,1);
        CDSet1CO_NM.Value  := GBDMS.CDSet_Pw_Pla.Lookup('SMAGRP_CD',dbed_CD.Text,'KOR_NM');
        CDSet1BUISNO.Value := sNo;

        {금액내역 부분으로 이동}
        SelectNext(grbx_Money as TWinControl, True, True);
      end
      else
      begin
        ShowMessage('해당 근무지 내역이 없습니다.');
        CDSet1BUISNO.Value := '';
        CDSet1CO_NM.Value := '';
        dbed_CD.SelectAll;
        dbed_CD.SetFocus;
      end;
    end;
  end;
end;

procedure TGB5220S.dbed_14KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_SaveClick(Sender);
end;

procedure TGB5220S.Timer1Timer(Sender: TObject);
begin
  pn_Save.Visible := True;

  if Timer1.Interval = 1000 Then
  begin
    pn_Save.Visible := False;
    Timer1.Enabled := False;
    Timer1.Interval := 1;
  end
  else
    Timer1.Interval := 1000;
end;

procedure TGB5220S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.RecNo > 0 then
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecNo
  else
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB5220S.CDSet1NewRecord(DataSet: TDataSet);
begin
  prAssign(CDSet1, True);
  dbed_CD.SelectAll;
  dbed_CD.SetFocus;
end;

procedure TGB5220S.CDSet1BeforePost(DataSet: TDataSet);
begin
     if CDSet1.State in [dsEdit, dsInsert] Then
     begin
          CDSet1.FieldByName('PRWRK_SEQ').Value := CDSet1.FieldByName('Ca_Serial').Value;
          CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
          GBDMS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          GBDMS.CDSet_Sysdate.Active := False;
     end;
end;

procedure TGB5220S.CDSet1PRWRK_CDChange(Sender: TField);
begin
  if (Length(CDSet1PRWRK_CD.AsString) > 0) and (Length(CDSet1PRWRK_CD.AsString) < 2) Then
  begin
    ShowMessage('전근무지 코드를 정확히 입력하여 주십시요!');
    dbed_CD.SelectAll;
    dbed_CD.SetFocus;
  end;
end;

procedure TGB5220S.CDSet1BUISNOChange(Sender: TField);
begin
  if (Length(CDSet1BUISNO.AsString) > 0) and (Length(CDSet1BUISNO.AsString) < 10) Then
  begin
    ShowMessage('사업등록번호를 정확히 입력하여 주십시요!');
    dbed_BUISNO.SelectAll;
    dbed_BUISNO.SetFocus;
  end;
end;

procedure TGB5220S.CDSet1ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
var
     a : integer;
     err, rpcname : string;
     RpcKind : TRpcKind;
begin
   // 에러메세지에서 에러번호를 짤라냄.
   a := pos(':', E.message);
   err := copy(E.message, a + 1,
                     length(E.message)- a);
   // 에러처리
   Case UpdateKind of
      ukModify :
         begin
         RpcKind := Upd;
         rpcname := 'gba_upd_gbbfwkpt';
         end;
      ukInsert :
         begin
         RpcKind := Ins;
         rpcname := 'gba_ins_gbbfwkpt';
         end;
      ukDelete :
         begin
         RpcKind := Del;
         rpcname := 'gba_del_gbbfwkpt';
         end
      else
   end;
   Action := raAbort	;
end;

procedure TGB5220S.prEnabled(bYN:Boolean; bOn:Boolean);
var
  iNo : SmallInt;
begin
  if bYN = True Then
  begin
    if CDSet1.Active = False Then CDSet1.Active := True;
    sbt_View.Enabled := True;
    bbt_Insert.Enabled := True;
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;
    DBGridEH1.Enabled := True;
  end
  else
  begin
    {자료 존재 여부 검사}
    if CDSet1.Active = True Then
       if (CDSet1.RecordCount > 0) and (bOn = False) Then
       begin
         {자료가 있으면 근무지순번을 세로 셋팅}
         iNo := CDSet1.RecNo;
         repeat
           CDSet1.Edit;
           CDSet1.FieldByName('PRWRK_SEQ').Value := iNo;
           CDSet1.Post;
           CDSet1.Next;
           Inc(iNo);
         until CDSet1.Eof = True;
         CDSet1.first;
         exit;
       end;

    CDSet1.Active := False;
    sbt_View.Enabled := False;
    bbt_Insert.Enabled := False;
    bbt_Delete.Enabled := False;
    bbt_Save.Enabled := False;
    DBGridEH1.Enabled := False;
  end;
end;

procedure TGB5220S.prAssign(dsWhat:TDataSet; bArrToDS:Boolean);
begin
  if bArrToDS = True Then
  begin
    {배열의 기본자료를 CDSet으로 옮기기}
    dsWhat.FieldByName('ID').Value          := arrData[1] ; {개인번호}
    dsWhat.FieldByName('NM').Value          := arrData[2] ; {성명}
    dsWhat.FieldByName('SSN').Value         := arrData[3] ; {주민번호}
    dsWhat.FieldByName('JOBTYPE_CD').Value  := arrData[4] ; {직종}
    dsWhat.FieldByName('JOBTYPE1_CD').Value := arrData[5] ; {직종구분}
    dsWhat.FieldByName('POSRK_CD').Value    := arrData[6] ; {직급}
    dsWhat.FieldByName('NEW_PYSTEP').Value  := arrData[7] ; {호봉}
    dsWhat.FieldByName('OLD_PYSTEP').Value  := arrData[8] ; {구호봉}
    dsWhat.FieldByName('CU_DUTY_CD').Value  := arrData[9] ; {직책}
    dsWhat.FieldByName('COST_UNT_CD').Value := arrData[10]; {책임회계}
    dsWhat.FieldByName('IN_HOSPI_DT').Value := arrData[11]; {입사일자}
  end
  else
  begin
    {인사&급여 기본 자료를 배열로 옮기기}
    arrData[1]  := dsWhat.FieldByName('ID').AsString; {개인번호}
    arrData[2]  := dsWhat.FieldByName('NM').AsString; {성명}
    arrData[3]  := dsWhat.FieldByName('SSN').AsString; {주민번호}
    arrData[4]  := dsWhat.FieldByName('JOBTYPE_CD').AsString; {직종}
    arrData[5]  := dsWhat.FieldByName('JOBTYPE1_CD').AsString; {직종구분}
    arrData[6]  := dsWhat.FieldByName('POSRK_CD').AsString; {직급}
    arrData[7]  := dsWhat.FieldByName('NEW_PYSTEP').AsString; {호봉}
    arrData[8]  := dsWhat.FieldByName('OLD_PYSTEP').AsString; {구호봉}
    arrData[9]  := dsWhat.FieldByName('CU_DUTY_CD').AsString; {직책}
    arrData[10] := dsWhat.FieldByName('COST_UNT_CD').AsString; {책임회계}
    arrData[11] := dsWhat.FieldByName('IN_HOSPI_DT').AsString; {입사일자}
  end;
end;

procedure TGB5220S.dtp_Adj_DtChange(Sender: TObject);
begin
  s_Adjdt := DateToStr2 ( dtp_Adj_Dt.Date );
end;

end.
