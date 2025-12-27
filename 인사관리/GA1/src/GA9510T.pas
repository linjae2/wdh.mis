unit GA9510T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, Spin, Db,
  DBClient, DBGrids, DBCtrls, ToExcel;

type
  TGA9510S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    CDSet1: TClientDataSet;
    DS1: TDataSource;
    CDSet1YEAR: TIntegerField;
    CDSet1Lu_GAMILSET_MIN_UNIT_CD: TStringField;
    CDSet1Lu_GAMILSET_MIL_OJT_CD: TStringField;
    CDSet1Lu_GAINSAMT_JOBTYPE_CD: TStringField;
    CDSet1Lu_GAINSAMT_POSRK_CD: TStringField;
    CDSet1Ca_ADDR: TStringField;
    CDSet1Lu_GAINSAMT_ADDR_ZIP: TStringField;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label59: TLabel;
    CBoxYear: TComboBox;
    DBLCBox036: TDBLookupComboBox;
    DTP2: TDateTimePicker;
    DTP3: TDateTimePicker;
    DBLCBoxLu_MIL_OJT_CD: TDBLookupComboBox;
    Label2: TLabel;
    DTP1: TDateTimePicker;
    DTP4: TDateTimePicker;
    Label3: TLabel;
    Label4: TLabel;
    chk_1: TCheckBox;
    chk_2: TCheckBox;
    chk_3: TCheckBox;
    chk_4: TCheckBox;
    cbb_Dept: TComboBox;
    dblkcb_COST: TDBLookupComboBox;
    Label5: TLabel;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    BitBtn1: TBitBtn;
    SaveDialog1: TSaveDialog;
    CDSet1MIN_NEW_DTE: TStringField;
    CDSet1ID: TStringField;
    CDSet1MIN_UNIT_CD: TStringField;
    CDSet1MIL_OJT_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1MIN_IN_DTE: TStringField;
    CDSet1MIN_OUT_DTE: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1DTL_DEPT_NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1NO: TIntegerField;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure cbb_DeptClick(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure dblkcb_COSTEnter(Sender: TObject);
    procedure DBLCBox036KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxLu_MIL_OJT_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblkcb_COSTKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9510S: TGA9510S;

implementation

uses GADMCOT, mUtils, GA8957B;

{$R *.DFM}

procedure TGA9510S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA9510S := nil;
   Action := caFree;
end;

procedure TGA9510S.bbt_closeClick(Sender: TObject);
begin
   GA9510S.Close;
   GA9510S.Free;
end;

procedure TGA9510S.bbt_findClick(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;
    pl_Wait2.Visible := True;
    Application.ProcessMessages;
    //편성제대명
    if DBLCBox036.KeyValue = '0000' then
      EP1.SelectRPC.Params.ParamByName('iMIN_UNIT_CD').Value := ''
    else
      EP1.SelectRPC.Params.ParamByName('iMIN_UNIT_CD').Value := DBLCBox036.KeyValue;

    //연차
    if CBoxYear.ItemIndex = 0 then
    begin
      EP1.SelectRPC.Params.ParamByName('iMIN_YR').Value := '';
      EP1.SelectRPC.Params.ParamByName('iMIN_YR_MAX').Value := '';
    end
    else if CBoxYear.ItemIndex = 9 then
    begin
      EP1.SelectRPC.Params.ParamByName('iMIN_YR').Value := '';
      EP1.SelectRPC.Params.ParamByName('iMIN_YR_MAX').Value := '9';
    end
    else
    begin
      EP1.SelectRPC.Params.ParamByName('iMIN_YR').Value := IntToStr(CBoxYear.ItemIndex);
      EP1.SelectRPC.Params.ParamByName('iMIN_YR_MAX').Value := '';
    end;

    EP1.SelectRPC.Params.ParamByName('iMIL_OJT_CD').Value := DBLCBoxLu_MIL_OJT_CD.KeyValue;
    EP1.SelectRPC.Params.ParamByName('iMIL_OJT_CD').Value := DBLCBoxLu_MIL_OJT_CD.KeyValue;
    EP1.SelectRPC.Params.ParamByName('iDEPT_CD').Value := dblkcb_COST.KeyValue;

    // 전입일자
    if chk_1.Checked then
    begin
      EP1.SelectRPC.Params.ParamByName('iMIN_IN_DTE1').Value := DateToStr2(DTP1.Date);
      EP1.SelectRPC.Params.ParamByName('iMIN_IN_DTE2').Value := DateToStr2(DTP2.Date);
    end
    else
    begin
      EP1.SelectRPC.Params.ParamByName('iMIN_IN_DTE1').Value := '';
      EP1.SelectRPC.Params.ParamByName('iMIN_IN_DTE2').Value := '';
    end;

    // 전출일자
    if chk_2.Checked then
    begin
      EP1.SelectRPC.Params.ParamByName('iMIN_OUT_DTE1').Value := DateToStr2(DTP3.Date);
      EP1.SelectRPC.Params.ParamByName('iMIN_OUT_DTE2').Value := DateToStr2(DTP4.Date);
    end
    else
    begin
      EP1.SelectRPC.Params.ParamByName('iMIN_OUT_DTE1').Value := '';
      EP1.SelectRPC.Params.ParamByName('iMIN_OUT_DTE2').Value := '';
    end;

    // 화생방요원
    if chk_3.Checked then
      EP1.SelectRPC.Params.ParamByName('iMIN_CHEM_YN').Value := '1'
    else
      EP1.SelectRPC.Params.ParamByName('iMIN_CHEM_YN').Value := '';

    // 지원자
    if chk_4.Checked then
      EP1.SelectRPC.Params.ParamByName('iMIN_APP_YN').Value := '1'
    else
      EP1.SelectRPC.Params.ParamByName('iMIN_APP_YN').Value := '';  

    CDSet1.Active:= False;
    CDSet1.Active:= True;

    if CDSet1.IsEmpty then
    begin
      pl_Wait2.Visible := False;
      ShowMessage('자료가 없습니다 !');
    end;
  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9510S.FormShow(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;
  CBoxYear.ItemIndex := 0;

  With GADMCOS.CDSet099 do
  begin
    First;
    While Not Eof do
    begin
      cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd.Add(FieldByName('CCD').AsString);
      Next;
    end;
  end;

  CBoxYear.ItemIndex := 0 ;

  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  // 현 시스템의 일자를 가져온다.
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP4.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9510S.CDSet1CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('NO').AsInteger := DataSet.RecNo;
   CDSet1Ca_ADDR.Text := CDSet1Lu_GAINSAMT_ADDR_ZIP.Text
                       + ' ' + CDSet1ADDR.Text ;

end;

procedure TGA9510S.cbb_DeptClick(Sender: TObject);
begin
  if (cbb_Dept.ItemIndex >= 0) then
  begin
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
end;

procedure TGA9510S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex]
  else
    dblkcb_COST.KeyValue := '';
  cbb_Dept.Visible := False;
  dblkcb_COST.Visible := True;
end;

procedure TGA9510S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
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

procedure TGA9510S.dblkcb_COSTEnter(Sender: TObject);
begin
  if (dblkcb_COST.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblkcb_COST.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;
  cbb_Dept.Visible := True;
  dblkcb_COST.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA9510S.DBLCBox036KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    DBLCBox036.KeyValue := '';
end;

procedure TGA9510S.DBLCBoxLu_MIL_OJT_CDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
    DBLCBoxLu_MIL_OJT_CD.KeyValue := '';
end;

procedure TGA9510S.dblkcb_COSTKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    dblkcb_COST.KeyValue := '';
end;

procedure TGA9510S.bbt_PreviewClick(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;
    if CDSet1.IsEmpty then
    begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
    end;
    GA8957R := TGA8957R.create(Application);

    if Length(DBLCBox036.KeyValue) = 0 then
      GA8957R.QRLabel22.Caption := '전체'
    else
      GA8957R.QRLabel22.Caption := DBLCBox036.Text;

    GA8957R.QRLabel17.Caption := CBoxYear.Text;
    if Length(DBLCBoxLu_MIL_OJT_CD.KeyValue) = 0 then
      GA8957R.QRLabel18.Caption := '전체'
    else
      GA8957R.QRLabel18.Caption := DBLCBoxLu_MIL_OJT_CD.Text;

    if Length(dblkcb_COST.KeyValue) = 0 then
      GA8957R.QRLabel19.Caption := '전체'
    else
      GA8957R.QRLabel19.Caption := dblkcb_COST.Text;

    if chk_1.Checked then
      GA8957R.QRLabel20.Caption := FormatDateTime('yyyy-mm-dd',DTP1.Date)+'~'+
                                   FormatDateTime('yyyy-mm-dd',DTP2.Date)
    else
      GA8957R.QRLabel20.Caption := '전체';

    if chk_2.Checked then
      GA8957R.QRLabel21.Caption := FormatDateTime('yyyy-mm-dd',DTP3.Date)+'~'+
                                   FormatDateTime('yyyy-mm-dd',DTP4.Date)
    else
      GA8957R.QRLabel21.Caption := '전체';

    if chk_3.Checked then
      GA8957R.QRLabel12.Enabled := True
    else
      GA8957R.QRLabel12.Enabled := False;

    if chk_4.Checked then
      GA8957R.QRLabel9.Enabled := True
    else
      GA8957R.QRLabel9.Enabled := False;

    GA8957R.QRLabel_DTE.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4)+'-'+
                                   Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2)+'-'+
                                   Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

    if (Sender as TBitBtn).Tag = 1 then
      GA8957R.QuickRep1.preview
    else if (Sender as TBitBtn).Tag = 2 then
      GA8957R.QuickRep1.Print;

    GA8957R.Free;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9510S.BitBtn1Click(Sender: TObject);
var
  sFileName : String;
begin
  try
    if CDSet1.IsEmpty then
    begin
      ShowMessage('변환할 내용이 없습니다 !');
      Exit;
    end;

    if SaveDialog1.Execute then                              { Display Save dialog box}
    begin
      CDSet1.DisableControls;
      pl_Wait2.Visible := True;
      Label6.Caption := '자료변환 중 입니다 !';
      sysDelay(1);

      sFileName := SaveDialog1.FileName;
      ToExcel1.SaveFileName := sFileName;
      ToExcel1.SheetCount := 1;

      ToExcel1.VisibleExl := True;
      ToExcel1.CreateExcel;

      ShowMessage('변환되었습니다 !');
    end;
  finally
    CDSet1.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

end.
