unit GB2500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
  DBCtrls, Db, DBGrids, ADODB, BaseGrid, AdvGrid;

type
  TGB2500S = class(TForm)
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    DS1: TDataSource;
    bbt_Exit: TBitBtn;
    spbt_SaveFile: TSpeedButton;
    Svdlg_File: TSaveDialog;
    Label4: TLabel;
    Label42: TLabel;
    Label45: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    Label5: TLabel;
    ed_SaveFile: TEdit;
    StatusBar1: TStatusBar;
    CDSet_List: TADOQuery;
    CDSet1: TADOQuery;
    stgd_Data: TAdvStringGrid;
    rg_JobType: TRadioGroup;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1DEPT_NM: TStringField;
    CDSet1GATAX_PAY: TBCDField;
    CDSet1RES_TAX: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure mskYMEnter(Sender: TObject);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
  private
    { Private declarations }
  public
    i_ColStart, i_RowStart : integer;
    { Public declarations }
  end;

var
  GB2500S: TGB2500S;

implementation

uses mUtils, GBDMT, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB2500S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  GBDMS.CDSet_Py_Kind.Active := True;
  GBDMS.CDSet101.Active := True;
end;

procedure TGB2500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2500S := nil;
  Action := caFree;
end;

procedure TGB2500S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  Close;
end;

procedure TGB2500S.bbt_QueryClick(Sender: TObject);
var
   gJobtype : String;
   sDate:string;
   i_Row,i_Col,i : Integer;
begin
     {조회 일자 받아오기}
     sDate := fnDateChk(1,mskYM,cbxList,CDSet_List);
     gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
     if sDate = '' Then     exit;

     (*#+----------------------------------------------------------------------------+
     #|      RPC Name        : gba_sel_GBMOSALT2400                                |
     #|      Description     : 급여데이타 저장받기                                 |
     #|      Relational Table: GBMOSALT                                            |
     #|      AUTHOR          : 권혁준                                              |
     #+----------------------------------------------------------------------------+*)
     with CDSet1 do
     begin
          Try
               //CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('   SELECT   ID,NM,SSN,DEPT_NM ,(PY_GATAX_C + BNS_GATAX_C) GATAX_PAY,(PY_RES_TAX + BNS_RES_TAX) RES_TAX FROM GBMOSALT A,CCDEPART B ');
               Sql.Add('    WHERE PY_DT       = ' + '''' + Trim(sDate) + '''   ');
               if Trim(dblcbx_Pycd.Text) <> '' then
               Sql.Add('      AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''' , PY_CD       ) ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then
               Sql.Add('      AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''' , HOSPI_CLS   ) ');
               if Trim(gJobtype) <> '' then
               Sql.Add('      AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
               Sql.Add('      AND A.COST_UNT_CD *= B.DEPT_CD                             '); 
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
     {조회 중 패널과 animate 실행을 종료시키는 프로시져 실행 - mUtils.pas 참조}
     if CDSet1.RecordCount < 1 then {GBSALBCT에 직원 자료가 없다면}
     begin
          MessageDlg('급여기본정보에 해당 조건의 자료가 없습니다.'+#13+
                    '조회조건을 확인하신 후 조회하십시요.', mtWarning, [mbOK],0 );
          Exit;
     end;

     stgd_Data.ColCount :=  CDSet1.FieldCount + 1;
     stgd_Data.RowCount :=  CDSet1.RecordCount;

     For i_Col := 0 to CDSet1.FieldCount - 1 do
     begin

            stgd_Data.Cells[i_Col + 1,0] := CDSet1.Fields.Fields[i_Col].DisplayName;
     end;

     with CDSet1 do
     begin
        i_Row := 1;
        First;
        While Not Eof do
        begin
            stgd_Data.Cells[0,i_Row] := IntToStr(i_Row);
            for i := 0 to FieldCount - 1 do
            begin
                if i <= 3 then
                    stgd_Data.Cells[i + 1,i_Row] := Trim(Fields[i].AsString)
                else
                    stgd_Data.Cells[i + 1,i_Row] := FormatFloat('###,##0',Fields[i].AsVariant);
            end;
            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
        end;
     end;
      For i := 0 to stgd_Data.ColCount - 1 do
      begin
          AutoSizeGridColumnSync(stgd_Data,i)
      end;

end;

procedure TGB2500S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  MessageDlg('죄송합니다. 추가하실 수 없습니다. '+#13+
             '조회 후 PC로 저장만 가능합니다.', mtInformation,[mbOK],0);
  Abort;
end;

procedure TGB2500S.spbt_SaveFileClick(Sender: TObject);
var
  i_col, i_row,i : integer;
  outfile : TextFile;
  s_writeln, s_FileName : String;
begin
     if not CDSet1.Active then
     begin
          MessageDlg('조회 후 저장할 수 있습니다.',mtWarning,[mbOK],0);
          Exit;
     end;
(*
     stgd_Data.ColCount :=  CDSet1.FieldCount + 1;
     stgd_Data.RowCount :=  DBGridEh1.RowCount;

     For i_Col := 0 to CDSet1.FieldCount - 1 do
     begin
            stgd_Data.Cells[i_Col + 1,0] := CDSet1.Fields.Fields[i_Col].DisplayName;
            //stgd_Data.Cells[i_Col + 1,0] := DBGridEH1.Columns.Items[i_Col].Title.Caption;
     end;

     with CDSet1 do
     begin
        i_Row := 1;
        First;
        While Not Eof do
        begin
            for i := 0 to FieldCount - 1 do
            begin
                stgd_Data.Cells[i + 1,i_Row] := Trim(Fields[i].AsString);
            end;
            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
        end;

     end;
*)     
     Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
     Svdlg_File.Filter := 'CSV files (*.csv)|*.csv';
     Svdlg_File.FilterIndex := 1;

     if Svdlg_File.Execute then
     begin
           s_FileName := Svdlg_File.FileName;
           stgd_Data.SaveToCSV(s_FileName + '.csv');
           MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
           CDSet1.First;
     end;
end;

(* 지급월별로 급여내역을 확인하기 위한 일련의 function들 begin *)
procedure TGB2500S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB2500S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,1,0,mskYM,cbxList,nil,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB2500S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,nil,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2500S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,nil,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2500S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
    rg_Jobtype.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
  end;
end;

procedure TGB2500S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,1,0,mskYM,cbxList,nil,CDSet_List);
end;

procedure TGB2500S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB2500S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2500S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2500S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2500S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end; (* 지급월별로 급여내역을 확인하기 위한 일련의 function들 End *)


procedure TGB2500S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  GBDMS.CDSet_Py_Kind.Active := False;
  GBDMS.CDSet101.Active := False;
end;

procedure TGB2500S.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  // 가운데 정렬
  if (ARow >= 0) and ((ACol <= 4)) then
  begin
    StringGrid_DrawCell(Sender,ACol, ARow,Rect,1);
  end;

end;

end.
