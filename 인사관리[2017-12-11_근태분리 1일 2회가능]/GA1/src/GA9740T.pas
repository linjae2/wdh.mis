unit GA9740T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGridEH, Spin, Mask, ComCtrls, Buttons, ExtCtrls,
  DBCtrls, Db, DBClient, DBGrids,   ADODB;

type
  TGA9740S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    DSnm: TDataSource;
    dbgd_List: TDBGrid;
    CDSet1: TClientDataSet;
    DS1: TDataSource;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1DTE: TStringField;
    CDSet1REAPP_CLS: TStringField;
    CDSet1OT: TIntegerField;
    CDSet1HOLI: TIntegerField;
    CDSet1NGT: TIntegerField;
    CDSet1NNGT: TIntegerField;
    CDSet1TVAC: TIntegerField;
    CDSet1OT_NM: TStringField;
    CDSet1OT_AMT: TStringField;
    CDSet1OT_WORKAT: TStringField;
    CDSet1OT_STM: TStringField;
    CDSet1HOLI_STM: TStringField;
    CDSet1NGT_STM: TStringField;
    CDSet1OT_ETM: TStringField;
    CDSet1HOLI_ETM: TStringField;
    CDSet1NGT_ETM: TStringField;
    CDSet1REM: TStringField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1N_EVENING: TIntegerField;
    CDSet1N_BB: TFloatField;
    CDSet1N_CC: TIntegerField;
    CDSet1N_CARRYOVER: TFloatField;
    CDSet1CLT_AA: TIntegerField;
    CDSet1CLT_AABBCC: TFloatField;
    CDSet1CLT_SUMCARRY: TFloatField;
    CDSet1CLT_TVAC: TIntegerField;
    CDSet1CLT_TOTAL: TFloatField;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    Label2: TLabel;
    DTP1: TDateTimePicker;
    DBLCBox099: TDBLookupComboBox;
    bbt_find: TBitBtn;
    GroupBox2: TGroupBox;
    Label85: TLabel;
    Label10: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    bbt_input: TBitBtn;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    CDSet1N_NIGTH: TIntegerField;
    cbb_Dept: TComboBox;
    ed_ID: TEdit;
    ed_NM: TEdit;
    ed_Lu_JOBTYPE_CD: TEdit;
    ed_Lu_POSRK_CD: TEdit;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSet2: TClientDataSet;
    DS2: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure bbt_findClick(Sender: TObject);
    procedure DTP1Change(Sender: TObject);
    procedure CDSet1ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1N_EVENINGChange(Sender: TField);
    procedure CDSet1N_NIGTHChange(Sender: TField);
    procedure CDSet1TVACChange(Sender: TField);
    procedure CDSet1N_BBChange(Sender: TField);
    procedure CDSet1N_CCChange(Sender: TField);
    procedure CDSet1N_CARRYOVERChange(Sender: TField);
    procedure dbgd_ListKeyPress(Sender: TObject; var Key: Char);
    procedure DSnmDataChange(Sender: TObject; Field: TField);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    gb_Date : String;
    st_DeptCd : TStringList;
    procedure qry_Data;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9740S: TGA9740S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA9740S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA9740S := nil;
   Action := caFree;
end;

procedure TGA9740S.bbt_closeClick(Sender: TObject);
begin
   GA9740S.Close;
   GA9740S.Free;
end;

procedure TGA9740S.FormShow(Sender: TObject);
begin
  try
    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

    st_DeptCd := TStringList.Create;

    With GADMCOS.CDSet099 do
    begin
      Active := False;
      Active := True;
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    Screen.Cursor := crSqlWait;
    CDSetnm.Active := False;
    EPnm.SelectRPC.Params.ParamByName('iID').Value := '';
    CDSetnm.Active := True;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9740S.qry_Data;
var
  sYYMM : String;
begin
  if (DBLCBox099.KeyValue = '') or  (DBLCBox099.KeyValue = Null) then
  begin
    ShowMessage('소속부서를 선택하세요 !');
    bbt_input.Enabled := False;
    DBLCBox099.SetFocus;
    Exit;
  end;

  ed_ID.Clear;
  ed_NM.Clear;
  ed_Lu_JOBTYPE_CD.Clear;
  ed_Lu_POSRK_CD.Clear;
  
  bbt_input.Enabled := False;

  sYYMM := Copy(DateToStr2(DTP1.Date),1,6);
  CDSet1.Active:= False;
  EP1.SelectRPC.Params.ParamByName('iDEPT_CD').Value := DBLCBox099.KeyValue;
  EP1.SelectRPC.Params.ParamByName('iDTE1').Value := sYYMM;
  CDSet1.Active:= True;

  if CDSet1.IsEmpty then
  begin
    ShowMessage('자료가 없습니다.');
    Exit;
  end;
  //CDSet1.IndexFieldNames := 'ID';
end;

procedure TGA9740S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

   CDSet1.Delete;
end;

procedure TGA9740S.bbt_saveClick(Sender: TObject);
begin
  if MessageDlg('현재 내용을 저장하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  with CDSet1 do
  begin
    //if ( Modified ) or ( changecount > 0 ) or ( State in [dsEdit, dsInsert] ) then
    begin
      rc := ApplyUpdates(0);
      if rc <> 0 then
      begin
         UndoLastChange(True) ;
         exit;
      end;
    end;
    ShowMessage('저장 되었습니다 !');
    Exit;
  end;
end;

procedure TGA9740S.bbt_inputClick(Sender: TObject);
var
  KeyValue : Variant;
  sID : String;
begin
  if (DBLCBox099.KeyValue = '') or  (DBLCBox099.KeyValue = Null) then
  begin
    ShowMessage('소속부서를 선택하세요 !');
    DBLCBox099.SetFocus;
    Exit;
  end;

  if Length(Trim(ed_ID.Text)) = 0 then
  begin
    ShowMessage('개인번호를 입력하세요 !');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
  end;

  sID := ed_ID.Text;
  CDSetnm.Active:= False;
  EPnm.SelectRPC.Params.ParamByName('iID').Value := sID;
  CDSetnm.Active:= True;

  if CDSetnm.IsEmpty then
  begin
    ShowMessage('인사정보에 등록되지 않은 개인번호입니다 !');
    ed_ID.SelectAll;
    ed_ID.SetFocus;

    Exit;
  end;

  if not ((CDSetnm.FieldByName('JOBTYPE_CD').AsString = '32') or
     (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '43') or
     (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '51') or
     (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '52') or
     (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '72')) then
  begin
    ShowMessage('간호직에 해당하지 않은 개인번호입니다 !');
    ed_ID.SelectAll;
    ed_ID.SetFocus;

    Exit;
  end;

  if CDSetnm.FieldByName('DEPT_CD').AsString <> DBLCBox099.KeyValue then
  begin
    ShowMessage('소속부서에 해당하지 않는 개인번호입니다 !');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
    Exit;
  end;

  if CDSet1.Active = False then
  begin
    ShowMessage('입력조건을 선택하세요 !');
    DBLCBox099.SetFocus;
    Exit;
  end;

  gb_Date := DateToStr2(DTP1.Date);
  bbt_input.Enabled := True;
  if CDSet1.FindKey([CDSetnm.FieldByName('ID').Value]) then
  begin
    ShowMessage('이미 입력된 개인번호입니다 !');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
    Exit;
  end;

  With CDSet1 do
  begin
    Append;
  end;
end;

procedure TGA9740S.CDSet1NewRecord(DataSet: TDataSet);
begin

  CDSet1.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
  CDSet1.FieldByName('NM').Value := CDSetnm.FieldByName('NM').Value;
  CDSet1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value;
  CDSet1.FieldByName('POSRK_CD').Value := CDSetnm.FieldByName('POSRK_CD').Value;
  CDSet1.FieldByName('DEPT_CD').Value := CDSetnm.FieldByName('DEPT_CD').Value;
  CDSet1.FieldByName('REAPP_CLS').Value := 'N';
  CDSet1.FieldByName('DTE').Value := gb_Date;

  CDSetnm.Active := False;
  EPnm.SelectRPC.Params.ParamByName('iID').Value := '';
  CDSetnm.Active := True;

  ed_ID.Clear;
  ed_Lu_JOBTYPE_CD.Clear;
  ed_NM.Clear;
  ed_Lu_POSRK_CD.Clear;

  dbgd_List.SelectedIndex := 4;
  dbgd_List.SetFocus;
end;

procedure TGA9740S.bbt_findClick(Sender: TObject);
begin
  qry_Data;
end;

procedure TGA9740S.DTP1Change(Sender: TObject);
begin
  qry_Data;
end;

procedure TGA9740S.CDSet1ReconcileError(DataSet: TClientDataSet;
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
         rpcname := 'Update';
         end;
      ukInsert :
         begin
         RpcKind := Ins;
         rpcname := 'Insert';
         end;
      ukDelete :
         begin
         RpcKind := Del;
         rpcname := 'Delete';
         end
      else
   end;
   RpcCallNoError(RpcKind, StrToInt(err), rpcname, RpcErrorMsg);
   Action := raAbort	;
end;

procedure TGA9740S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA9740S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA9740S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
        qry_Data;
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9740S.CDSet1N_EVENINGChange(Sender: TField);
begin
  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);
end;

procedure TGA9740S.CDSet1CalcFields(DataSet: TDataSet);
begin
  // AA
  DataSet.FieldByName('CLT_AA').AsInteger := DataSet.FieldByName('N_NIGTH').AsInteger;
  DataSet.FieldByName('CLT_AABBCC').AsFloat := DataSet.FieldByName('N_NIGTH').AsInteger+
                                               DataSet.FieldByName('N_BB').AsFloat+
                                               DataSet.FieldByName('N_CC').AsInteger;
  // 시간외 A
  DataSet.FieldByName('CLT_SUMCARRY').AsFloat := DataSet.FieldByName('CLT_AABBCC').AsFloat+
                                                 DataSet.FieldByName('N_CARRYOVER').AsFloat;

  // 명절시간
  DataSet.FieldByName('CLT_TVAC').AsFloat := DataSet.FieldByName('TVAC').AsInteger*8;

  // TOTAL
  DataSet.FieldByName('CLT_TOTAL').AsFloat := DataSet.FieldByName('CLT_SUMCARRY').AsFloat+
                                              DataSet.FieldByName('NNGT').AsInteger+
                                              DataSet.FieldByName('CLT_TVAC').AsFloat;
end;

procedure TGA9740S.CDSet1N_NIGTHChange(Sender: TField);
begin
  if CDSet1.FieldByName('CLT_SUMCARRY').AsFloat >= 20 then
  begin
    ShowMessage('SUM은 20시간 이내이어야 합니다 !');
    CDSet1.Cancel;
    Exit;
  end;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);
end;

procedure TGA9740S.CDSet1TVACChange(Sender: TField);
begin
  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);
end;

procedure TGA9740S.CDSet1N_BBChange(Sender: TField);
begin
  if CDSet1.FieldByName('CLT_SUMCARRY').AsFloat >= 20 then
  begin
    ShowMessage('SUM은 20시간 이내이어야 합니다 !');
    CDSet1.Cancel;
    Exit;
  end;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);
end;

procedure TGA9740S.CDSet1N_CCChange(Sender: TField);
begin
  if CDSet1.FieldByName('CLT_SUMCARRY').AsFloat >= 20 then
  begin
    ShowMessage('SUM은 20시간 이내이어야 합니다 !');
    CDSet1.Cancel;
    Exit;
  end;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);
end;

procedure TGA9740S.CDSet1N_CARRYOVERChange(Sender: TField);
begin
  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);
end;

procedure TGA9740S.dbgd_ListKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    with TDBGrid(Sender) do
    if SelectedIndex < (FieldCount -1) then
    begin
      if SelectedIndex = 11 then
        SelectedIndex := 4
      else
        SelectedIndex := SelectedIndex + 1;
    end
    else
      SelectedIndex := 4;
  end;
end;

procedure TGA9740S.DSnmDataChange(Sender: TObject; Field: TField);
begin
  ed_ID.Text := CDSetnm.FieldByName('ID').AsString;
  ed_NM.Text := CDSetnm.FieldByName('NM').AsString;
  ed_Lu_JOBTYPE_CD.Text := CDSetnm.FieldByName('LU_JOBTYPE_CD').AsString;
  ed_Lu_POSRK_CD.Text := CDSetnm.FieldByName('Lu_POSRK_CD').AsString;
end;

procedure TGA9740S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  KeyValue : Variant;
  sID : String;
begin
   if (key = 13)  then
   begin
     if (DBLCBox099.KeyValue = '') or  (DBLCBox099.KeyValue = Null) then
     begin
       ShowMessage('소속부서를 선택하세요 !');
       bbt_input.Enabled := False;
       DBLCBox099.SetFocus;
       Exit;
     end;

     if Length(Trim(ed_ID.Text)) = 0 then
     begin
       ShowMessage('개인번호를 입력하세요 !');
       bbt_input.Enabled := False;
       ed_ID.SelectAll;
       ed_ID.SetFocus;
     end;

     sID := ed_ID.Text;
     CDSetnm.Active:= False;
     EPnm.SelectRPC.Params.ParamByName('iID').Value := sID;
     CDSetnm.Active:= True;

     if CDSetnm.IsEmpty then
     begin
       ShowMessage('인사정보에 등록되지 않은 개인번호입니다 !');
       bbt_input.Enabled := False;
       ed_ID.SelectAll;
       ed_ID.SetFocus;

       Exit;
     end;

     if not ((CDSetnm.FieldByName('JOBTYPE_CD').AsString = '32') or
        (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '43') or
        (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '51') or
        (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '52') or
        (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '72')) then
     begin
       ShowMessage('간호직에 해당하지 않은 개인번호입니다 !');
       bbt_input.Enabled := False;
       ed_ID.SelectAll;
       ed_ID.SetFocus;

       Exit;
     end;

     if CDSetnm.FieldByName('DEPT_CD').AsString <> DBLCBox099.KeyValue then
     begin
       ShowMessage('소속부서에 해당하지 않는 개인번호입니다 !');
       bbt_input.Enabled := False;
       ed_ID.SelectAll;
       ed_ID.SetFocus;
       Exit;
     end;

     if CDSet1.Active = False then
     begin
       ShowMessage('입력조건을 선택하세요 !');
       bbt_input.Enabled := False;
       DBLCBox099.SetFocus;
       Exit;
     end;

     gb_Date := DateToStr2(DTP1.Date);
     bbt_input.Enabled := True;
     if not CDSet1.FindKey([CDSetnm.FieldByName('ID').Value]) then
     begin
       if MessageDlg('입력되지 않는 개인번호입니다. 신규입력 하시겠습니까 ?',
          mtConfirmation,[mbYes,mbNo],0) = mrNo then
       begin
         ed_ID.SelectAll;
         ed_ID.SetFocus;

         Exit;
       end;

       With CDSet1 do
       begin
         Append;
       end;
     end;

     {
     KeyValue := VarArrayOf([ed_ID.Text,gb_Date,'N']);
     if CDSet1.Locate('ID;DTE;REAPP_CLS',KeyValue,[loCaseInsensitive]) then
     begin
       if MessageDlg('입력되지 않는 개인번호입니다. 신규입력 하시겠습니까 ?',
          mtConfirmation,[mbYes,mbNo],0) = mrNo then
         Exit;
       With CDSet1 do
       begin
         Append;
       end;
     end;
     }
   end;
end;

procedure TGA9740S.CDSet1AfterInsert(DataSet: TDataSet);
begin
  if (Length(Trim(ed_ID.Text)) = 0) and (Length(CDSet1.FieldByName('ID').AsString)=0) then
  begin
    CDSet1.Cancel;
    //CDSet1.UndoLastChange(True) ;
    Exit;
  end;
end;

procedure TGA9740S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if (Modified) or ( changecount > 0 ) or ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                  with CDSet1 do
                  begin
                    rc := ApplyUpdates(0);
                    if rc <> 0 then
                    begin
                      UndoLastChange(True) ;
                    end;
                  end;
                  ShowMessage('저장 되었습니다 !');
                  Exit;
                end;
        mrCancel : CanClose := False;
    end;

end;

end.
