unit GC5010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db,    StdCtrls, Buttons, Grids, DBGrids, Mask,  DBCtrls, ExtCtrls, DBSumLst,
  shellapi, ADODB;

type
  TGC5010S = class(TForm)
    DBGrid1: TDBGrid;
    bbt_exit: TBitBtn;
    bbt_save: TBitBtn;
    BitBtnNew: TBitBtn;
    GroupBox2: TGroupBox;
    DBEdit4: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    DS: TDataSource;
    DBEdit1: TDBEdit;
    bbt_RowDel: TBitBtn;
    CheckBox2: TCheckBox;
    DBEdit3: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    Label3: TLabel;
    DBEdit9: TDBEdit;
    CheckBox1: TCheckBox;
    DBEdit5: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    CDSet: TADOQuery;
    CDSetluACCT_NM: TStringField;
    CDSetACCT: TStringField;
    CDSetBUG_ACCT: TStringField;
    CDSetREG_USR: TStringField;
    CDSetREGDTE: TStringField;
    CDSetTRANS_CTRL_YN: TStringField;
    CDSetLIMIT_YN: TStringField;
    CDSetMIN_MONY: TFloatField;
    CDSetAPPR_USR: TStringField;
    CDSetRPRT_STEP: TStringField;
    CDSetRECORD_TYPE: TStringField;
    CDSetEMPKNM: TStringField;
    sp_search: TSpeedButton;
    procedure bbt_select();
    procedure DGrid_select();
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtnNewClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_exitClick(Sender: TObject);
    procedure DSDataChange(Sender: TObject; Field: TField);
    procedure FormShow(Sender: TObject);
    procedure bbt_RowDelClick(Sender: TObject);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CheckBox1Click(Sender: TObject);
    procedure DBEdit8DblClick(Sender: TObject);
    procedure DBEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit5Enter(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure DBEdit8KeyPress(Sender: TObject; var Key: Char);
    procedure DBEdit8Enter(Sender: TObject);
    procedure sp_searchClick(Sender: TObject);
  private
    { Private declarations }
    IFlag , MFlag : Boolean;
    procedure SaveData(Sender: TObject);
    Function  fn_StringDistry( strVar : String ) : String;
    Function  fn_CheckInputState: Boolean;
    procedure DeleteRow();
  public
    { Public declarations }
  end;

var
  GC5010S: TGC5010S;

implementation

uses GC7DMT, GCCommon, mUtils, //gca_p_40_c,
     GC5011T;

{$R *.DFM}

procedure TGC5010S.bbt_select();
begin
(*
   try
     Screen.Cursor := crHourglass;

    CDSet.Close;
    with EProvider.SelectRPC.Params do
    begin
      ParamByName('iacct').Value   := '%';
    end;
    CDSet.Open;

    if CDSet.Eof then
    begin
      MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK],0);
      Exit;
    end;

   finally
     Screen.Cursor := crDefault ;
   end;
*)
end;

procedure TGC5010S.DGrid_select();
begin
(*
  if Mflag <> True then
  begin
    CDSet1.Close;
    with EP1.SelectRPC.Params do
    begin
      ParamByName('iacct').Value   := CDSet.FieldbyName('acct').AsString;
    end;
    CDSet1.Open;
  end;
*)
end;

procedure TGC5010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GC5010S := nil;
end;

procedure TGC5010S.BitBtnNewClick(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass ;
    if IFlag = True then
    begin
      if MessageDlg('먼저 등록하신 통제코드 저장후 등록하십시오',  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
         bbt_save.Click;
      end;
      Exit;
    end;

    IFlag := True;
//    CDSet1.Append;
    bbt_save.Enabled := True;
   finally
     Screen.Cursor := crDefault ;
   end;
//   CDSet1.FieldByName('Record_type').AsString := 'I';
   DBEdit1.SetFocus;
end;

//저장
procedure TGC5010S.bbt_saveClick(Sender: TObject);
begin
   try
     Screen.Cursor := crHourglass;
     if fn_CheckInputState = True then
        SaveData(Sender);
     IFlag := False;
   finally
     Screen.Cursor := crDefault ;
   end;
end;

//pc서버 호출 하여 저장한다.(stup호출)
procedure TGC5010S.SaveData(Sender: TObject);
var
   i : Integer;
{   ADate: TDateTime;
   vacct, vbug_acct, vreg_usr, vregdte, vtrans_ctrl_yn, vlimit_yn, vmin_mony,
   vappr_usr, vrprt_step, vmstate : Variant;
   sErrmsg, sFunds_knd_cd, sSlp_yn : String;      }
begin
   IFlag := False;
   i := 0;
(*
   vmstate         := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vacct           := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vbug_acct       := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vreg_usr        := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vregdte         := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vtrans_ctrl_yn  := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vlimit_yn       := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vmin_mony       := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vappr_usr       := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);
   vrprt_step      := VarArrayCreate([0,CDSet1.RecordCount], VarOleStr);

   with CDSet1 do
   begin
      if State in [dsEdit, dsInsert] then Post;

      vacct[i]          := FieldByName('acct').AsString;
      vbug_acct[i]      := FieldByName('bug_acct').AsString;
      vreg_usr[i]       := gUserID;
      vregdte[i]        := FieldByName('regdte').AsString;
      vtrans_ctrl_yn[i] := FieldByName('trans_ctrl_yn').AsString;
      vlimit_yn[i]      := FieldByName('limit_yn').AsString;
      vmin_mony[i]      := FloatToStr(FieldByName('min_mony').AsFloat);
      vappr_usr[i]      := FieldByName('appr_usr').AsString;
      vrprt_step[i]     := FieldByName('rprt_step').AsString;
      vmstate[i]        := FieldByName('Record_Type').AsString;

      Inc(i);
   end;
*)

   (* 서버위치 : gca_p_40_c.pas   (gca_p_4010.pc) *)
(*   rc := gca_p_saveGCBGCONT( SErrmsg        ,
                             IntToStr(i)    ,
                             vmstate        ,
                             vacct          ,
                             vbug_acct      ,
                             vreg_usr       ,
                             vregdte        ,
                             vtrans_ctrl_yn ,
                             vlimit_yn      ,
                             vmin_mony      ,
                             vappr_usr      ,
                             vrprt_step
                             );

   if rc = 0 then
      MessageDlg('서버가 기동되어있지 않습니다. 정보전산팀에 문의하십시오', mtWarning, [mbOK], 0)
   else if rc < 0 then
      MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0)
   else if delFlag = False then
      MessageDlg('입력한 내용이 저장되었습니다.', mtInformation, [mbOK],0);

   bbt_select();
   DGrid_select();
*)
end;

procedure TGC5010S.bbt_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC5010S.DSDataChange(Sender: TObject; Field: TField);
begin
   if IFlag = true then
   begin
     if MessageDlg(' 추가하신 코드를 저장하시겠습니까? ',  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        MFlag := True;
        bbt_saveClick(Sender);
        MFlag := False;
        Exit;
     end;
   end;
   DGrid_Select();
   IFlag := False;
end;

procedure TGC5010S.FormShow(Sender: TObject);
begin
   bbt_select();
end;

procedure TGC5010S.bbt_RowDelClick(Sender: TObject);
begin
   DBGrid1.Enabled := True;
   if MessageDlg('삭제하시면 복구 할수 없습니다. 삭제 하시겠습니까? ',  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      DeleteRow();
      DBGrid1.SetFocus;
   end;
end;

procedure TGC5010S.DeleteRow();
begin
  (* RPC위치 = gca_p_40_c.pas   (gca_p_4010.pc)  *)
(*
  rc := gca_p_delGCBGCONT(sErrMsg,
                          CDSet1.FieldByName('acct').AsString
                          );
  if rc = 0 then
     MessageDlg('서버가 기동되어있지 않습니다. <gca_p_40 PC서버>', mtWarning, [mbOK], 0)
  else if rc < 0 then
     MessageDlg(sErrMsg + '오류번호 : ' + IntToStr(rc), mtWarning, [mbOK], 0)
  else
  begin
    CDSet.Delete;
    CDSet1.Delete;
    bbt_select();
    DGrid_select();
  end;
*)
end;

Function TGC5010S.fn_StringDistry( strVar : String ) : String;
VAR svalh, sval2       :string;
    iLNG, iLNG1, i     : integer;
begin
  Result := '';

  if (length(strVar) > 3) then begin
    iLNG := length(strVar) mod 3;

    svalh := copy(strVar,1,ILNG);
    strVar := copy(strVar,1+ILNG,length(strVar)-ILNG);
    ILNG1 := length(strVar);
    i := 1;
    while i <= ILNG1 do
    begin
       if (ilng = 0) and (i = 1 )then
          SVAL2 := copy(strVar,i,3)
       else
          SVAL2 := SVAL2 + ',' + copy(strVar,i,3);
       i := i + 3;
    end;
  end
  else
     sval2 := strVar;

  Result := svalh + sval2;
end;

Function  TGC5010S.fn_CheckInputState: Boolean;
begin
  Result := False;

  if DBEdit1.Text = '' then
  begin
    MessageDlgTimer('계정과목을 입력하십시오!');
    DBEdit1.SelectAll;
    DBEdit1.SetFocus;
    Exit;
  end;

  {if DBEdit3.Text = '' then
  begin
    MessageDlgTimer('에산계정과목을 입력하십시오!');
    DBEdit3.SelectAll;
    DBEdit3.SetFocus;
    Exit;
  end;

  if (DBEdit8.Text = '') or (DBEdit5.Text = '') then
  begin
    MessageDlgTimer('전결권자를 입력하십시오!');
    DBEdit8.SelectAll;
    DBEdit8.SetFocus;
    Exit;
  end;}
  Result := True;
end;


procedure TGC5010S.CDSet1AfterEdit(DataSet: TDataSet);
begin
//  CDSet1.Edit;
//  CDSet1.FieldByName('RECORD_TYPE').AsString   := 'U';
end;

procedure TGC5010S.CDSet1AfterOpen(DataSet: TDataSet);
begin
(*
   if CDSet1.FieldByName('trans_ctrl_yn').AsString = 'Y' then
      Checkbox1.Checked := True
   else
      Checkbox1.Checked := False;

   if CDSet1.FieldByName('limit_yn').AsString = 'Y' then
      Checkbox2.Checked := True
   else
      Checkbox2.Checked := False;
*)
end;

procedure TGC5010S.CheckBox1Click(Sender: TObject);
begin
(*
   CDSet1.Edit;

   if Checkbox1.Checked = true then
      CDSet1.FieldByName('trans_ctrl_yn').AsString := 'Y'
   else
      CDSet1.FieldByName('trans_ctrl_yn').AsString := 'N';

{   if Checkbox2.Checked = True then
      CDSet1.FieldByName('limit_yn').AsString := 'Y'
   else
      CDSet1.FieldByName('limit_yn').AsString := 'N';}
*)
end;

procedure TGC5010S.DBEdit8DblClick(Sender: TObject);
begin
  GC5011S.proc_ItemClear;
  if GC5011S.showModal = mrOk then begin
     DBEdit8.Text := GC5011S.sEMPLNO;
     DBEdit5.Text := GC5011S.sEMPKNM;
  end;
end;

procedure TGC5010S.DBEdit1KeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then begin
      Case TComponent(Sender).Tag of
        1: begin
           PostMessage(Handle, WM_keydown, VK_TAB, 1);
           end;
        2: begin
             if MessageDlg(' 저장 하시겠습니까? ',  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
                bbt_saveClick(Sender);
                Exit;
             end;
           end;
      end;
      PostMessage(Handle, WM_keydown, VK_TAB, 0);
   end;
end;

procedure TGC5010S.DBEdit5Enter(Sender: TObject);

begin
    Screen.Cursor := crHourGlass ;
    GC5011S := TGC5011S.Create(Application);
    GC5011S.ED_DEPTCD.TEXT := 'APPB';
    GC5011S.Show;
//    GC5011S.Free;


end;

procedure TGC5010S.CheckBox2Click(Sender: TObject);
begin
(*
   CDSet1.Edit;
   if Checkbox2.Checked = True then
      CDSet1.FieldByName('limit_yn').AsString := 'Y'
   else
      CDSet1.FieldByName('limit_yn').AsString := 'N';
*)      
end;

procedure TGC5010S.DBEdit8KeyPress(Sender: TObject; var Key: Char);
begin
  if Key <> #13 then Exit;

  try
    Screen.Cursor := crHourGlass ;

    if GC5011S.CDSetSerch.RecordCount = 0 then begin
       MessageDlgTimer('입력하신 사원정보가 없습니다.');
       DBEdit5.SelectAll;
       DBEdit5.SetFocus;
       exit;
    end;

    if GC5011S.CDSetSerch.RecordCount = 1 then
      begin
        dbedit8.Text := GC5011S.CDSetSerch.FieldbyName('ID').AsString;
        DBEdit5.Text := GC5011S.CDSetSerch.FieldbyName('NM').AsString;
        Screen.Cursor := crDefault ;//모래시계끝
        exit;
      end
    else
      begin
        GC5011S.proc_ItemClear;
        GC5011S.ed_EMPKNM.Text := DBEdit5.Text;
        if GC5011S.showModal = mrOk then begin
          dbedit8.Text := GC5011S.sEMPLNO;
          dbedit5.Text := GC5011S.sEMPKNM;
          Screen.Cursor := crDefault ;//모래시계끝
        end;
      end;
  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGC5010S.DBEdit8Enter(Sender: TObject);
begin
  if Length(DBEdit8.Text) >= 5 then begin
     Screen.Cursor := crHourGlass ;
     GC5011S := TGC5011S.Create(Application);
     GC5011S.ed_EMPLNO.Text := DBEdit8.Text;
     GC5011S.ED_DEPTCD.TEXT := 'APPB';
     GC5011S.Show;
  end;
end;

procedure TGC5010S.sp_searchClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass ;
  GC5011S := TGC5011S.Create(Application);
  GC5011S.ed_EMPLNO.Text := DBEdit8.Text;
  GC5011S.Show;

end;

end.

