unit GB4900T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, StdCtrls, Buttons, Spin, Mask, DB, ADODB,
  DBCtrls, Grids, BaseGrid, AdvGrid;

type
  TGB4900S = class(TForm)
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    Label4: TLabel;
    BitBtn1: TBitBtn;
    bbt_Procedure: TBitBtn;
    bbt_Exit: TBitBtn;
    Panel2: TPanel;
    CDSet1: TADOQuery;
    StartDte: TDateTimePicker;
    EndDte: TDateTimePicker;
    Label1: TLabel;
    Update_Query: TADOQuery;
    CDSet2: TADOQuery;
    BitBtn2: TBitBtn;
    AdvStringGrid1: TAdvStringGrid;
    Memo1: TMemo;
    ProgressBar1: TProgressBar;
    Svdlg_File: TSaveDialog;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_ProcedureClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
    Function Return_String_Field_Value( sString : String) : String;
    Function Return_String_JobType_Value( sString : String) : String;
    procedure Open_Pay_Date_AccTable_Insert;
    procedure Delete_Py_dt_Data_Procedure;
    procedure Open_Pay_Date_GBMOSALETable_Insert;
    procedure StringGrid_Data_Drawing_procedure;
    procedure ClearStringGride;
    procedure StringGrid_Title_Setting;
  public
    { Public declarations }
  end;

var
  GB4900S: TGB4900S;

implementation

uses mUtils, GBDMT, mPayList;

{$R *.dfm}

procedure TGB4900S.bbt_ExitClick(Sender: TObject);
begin
    Close;
end;

procedure TGB4900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB4900S := nil;
  Action := CaFree;
end;

procedure TGB4900S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  StartDte.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  EndDte.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  GBDMS.CDSet_Sysdate.Active := False;
  StringGrid_Title_Setting;
end;


/// 계정과목별 항목을 먼저 테이블에 넣기로 하자.
procedure TGB4900S.Delete_Py_dt_Data_Procedure;
var
  SDTE,EDTE : String;
begin
    SDTE := '';
    EDTE := '';
    SDTE := DateToStr2(StartDte.Date);
    EDTE := DateToStr2(EndDte.Date);
    with CDSet1 do
    begin
        Sql.Clear;
        Sql.Add(' DELETE FROM GBACCSST    ');
        Sql.Add(' WHERE PY_DT >= ' + '''' + Trim(SDTE) + ''' AND PY_DT < ' + '''' + Trim(EDTE) + '''  ');
        ExecSql;
    end;
end;




procedure TGB4900S.Open_Pay_Date_AccTable_Insert;
var
  SDTE,EDTE : String;
begin
    SDTE := '';
    EDTE := '';
    SDTE := DateToStr2(StartDte.Date);
    EDTE := DateToStr2(EndDte.Date);
    with CDSet1 do
    begin
        Sql.Clear;
        //Sql.Add(' INSERT INTO GBACCSST (PY_DT,HOSPI,PY_YYMM,ACCT_CD,COST_UNT_CD,JOBTYPE_CD,INWON,PY_AMT)  ( ');
        Sql.Add(' INSERT INTO GBACCSST (PY_DT,HOSPI,PY_YYMM,ACCT_CD,INWON,PY_AMT)  ( ');
        //Sql.Add(' SELECT PY_DT,''1'',SUBSTRING(PY_DT,1,6),ACCOUNT,COST_UNT_CD,JOBTYPE_CD,0,0 FROM (        ');
        Sql.Add(' SELECT PY_DT,''1'',SUBSTRING(PY_DT,1,6),ACCOUNT,0,0 FROM (        ');
        Sql.Add(' SELECT DISTINCT PY_DT FROM GBMOSALT    ');
        Sql.Add(' WHERE PY_DT >= ' + '''' + Trim(SDTE) + ''' AND PY_DT < ' + '''' + Trim(EDTE) + ''' ) A, ');
        Sql.Add(' (SELECT * FROM GBACCTNT    ');
        Sql.Add('  WHERE RTRIM(LTRIM(COLUMN_NMS)) IS NOT NULL ');
        Sql.Add('    AND GUBUN = ''1'' ) B )');
        ExecSql;
    end;
end;



procedure TGB4900S.Open_Pay_Date_GBMOSALETable_Insert;
var
  SDTE,EDTE : String;
  JobType_String,Field_String : String;
begin
    SDTE := '';
    EDTE := '';
    SDTE := DateToStr2(StartDte.Date);
    EDTE := DateToStr2(EndDte.Date);
    with CDSet1 do
    begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM (        ');
        //Sql.Add(' SELECT DISTINCT PY_DT,COST_UNT_CD,JOBTYPE_CD FROM GBMOSALT    ');
        Sql.Add(' SELECT DISTINCT PY_DT FROM GBMOSALT    ');
        Sql.Add(' WHERE PY_DT >= ' + '''' + Trim(SDTE) + ''' AND PY_DT < ' + '''' + Trim(EDTE) + ''' ) A, ');
        Sql.Add(' (SELECT * FROM GBACCTNT    ');
        Sql.Add('  WHERE RTRIM(LTRIM(COLUMN_NMS)) IS NOT NULL ');
        Sql.Add('    AND GUBUN = ''1'' ) B ');
        Open;
        ProgressBar1.Visible := True;
        ProgressBar1.Max := RecordCount;
        ProgressBar1.Position := 0;
        First;
        while Not Eof do
        begin
          JobType_String := '';
          Field_String := '';
          Field_String   := Return_String_Field_Value(CDSet1.FieldByName('COLUMN_NMS').AsString);
          JobType_String := Return_String_JobType_Value(CDSet1.FieldByName('JOBTYPE_CDS').AsString);
          With CDSet2 do
          begin
            Sql.Clear;
            Sql.Add(' SELECT ' +  Trim(Field_String) + ' PAMT FROM GBMOSALT');
            Sql.Add(' WHERE PY_DT = ' + '''' + Trim(CDSet1.FieldByName('PY_DT').AsString) + ''' ');
            if Trim(JobType_String) <> '' then
            Sql.Add('   AND JOBTYPE_CD IN (' + Trim(JobType_String) + ') ');
            //Sql.Add(' GROUP BY COST_UNT_CD ');
            //Sql.Add(' GROUP BY COST_UNT_CD,JOBTYPE_CD  ');
            Memo1.text := Sql.text;
            Open;
            if Trim(Fields[0].AsString) <> '' then
            begin
              with Update_Query do
              begin
                  Sql.Clear;
                  Sql.Add(' UPDATE GBACCSST SET ');
                  Sql.Add('   PY_AMT = ' + FloatToStr(CDSet2.FieldByName('PAMT').AsFloat) + ' ');
                  //Sql.Add('   INWON = '  + IntToStr(CDSet2.Fields[1].AsInteger) + '  ');
                  Sql.Add(' WHERE   PY_DT     = ' + '''' + Trim(CDSet1.FieldByName('PY_DT').AsString) + ''' ');
                  Sql.Add('   AND ACCT_CD     = ' + '''' + Trim(CDSet1.FieldByName('ACCOUNT').AsString) + ''' ');
                  //Sql.Add('   AND COST_UNT_CD = ' + '''' + Trim(CDSet1.FieldByName('COST_UNT_CD').AsString) + ''' ');
                  //Sql.Add('   AND JOBTYPE_CD  = ' + '''' + Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString) + ''' ');
                  Memo1.Text := Sql.Text;
                  ExecSql;
              end;
            end;
          end;
          ProgressBar1.Position := ProgressBar1.Position + 1;
          Next;
        end;
    end;
    ShowMessage(' 작업 완료 되었습니다.');
    ProgressBar1.Visible := False;
end;



Function TGB4900S.Return_String_JobType_Value( sString : String) : String;
var
  List: TStringList;
  i : Integer;
  iResult : String;
begin
  List := TStringList.Create;
  Split(sString, ',', List);
  Memo1.Lines.Assign(List);
  List.Free;
  iResult := '';
  For i := 0 to Memo1.Lines.Count - 1 do
  begin
    if Trim(Memo1.Lines.Strings[i]) = '*' then exit; 
    if i < Memo1.Lines.Count - 1 then
      iResult := iResult + '''' + Memo1.Lines.Strings[i] + ''','
    else
      iResult := iResult + '''' + Memo1.Lines.Strings[i] + ''' ';
  end;
  Result := iResult;
end;


Function TGB4900S.Return_String_Field_Value( sString : String) : String;
var
  List: TStringList;
  i : Integer;
  iResult : String;
begin
  List := TStringList.Create;
  Split(sString, ',', List);
  Memo1.Lines.Assign(List);
  List.Free;
  iResult := '';
  For i := 0 to Memo1.Lines.Count - 1 do
  begin
    if i < Memo1.Lines.Count - 1 then
      iResult := iResult + 'SUM(' + Memo1.Lines.Strings[i] + ') + '
    else
      iResult := iResult + 'SUM(' + Memo1.Lines.Strings[i] + ') ';
  end;
  Result := iResult;
end;


procedure TGB4900S.bbt_ProcedureClick(Sender: TObject);
begin
      Open_Pay_Date_AccTable_Insert;
      Open_Pay_Date_GBMOSALETable_Insert;
      BitBtn2Click(NIL);
end;



procedure TGB4900S.BitBtn1Click(Sender: TObject);
var
  s_FileName : String;
begin
     Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
     Svdlg_File.Filter := 'CSV files (*.csv)|*.csv';
     Svdlg_File.FilterIndex := 1;

     if Svdlg_File.Execute then
     begin
           s_FileName := Svdlg_File.FileName;
           AdvStringGrid1.SaveToCSV(s_FileName + '.csv');
           MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
           CDSet1.First;
     end;
end;



procedure TGB4900S.StringGrid_Data_Drawing_procedure;
var
  iRow,iCol : Integer;
  SDTE,EDTE : String;
begin
    SDTE := '';
    EDTE := '';
    SDTE := DateToStr2(StartDte.Date);
    EDTE := DateToStr2(EndDte.Date);
    with CDSet1 do
    begin
        Sql.Clear;
        //Sql.Add(' SELECT A.PY_DT,A.COST_UNT_CD,A.JOBTYPE_CD,A.ACCT_CD,B.ACCT_NM,PY_AMT FROM GBACCSST  A, GCCACCTT B   ');
        Sql.Add(' SELECT A.PY_DT,A.ACCT_CD,B.ACCT_NM,PY_AMT FROM GBACCSST  A, GCCACCTT B   ');
        Sql.Add(' WHERE PY_DT >= ' + '''' + Trim(SDTE) + ''' AND PY_DT < ' + '''' + Trim(EDTE) + '''  ');
        Sql.Add(' AND   A.ACCT_CD *= B.ACCT_CD');
        Sql.Add(' ORDER BY PY_DT,A.ACCT_CD ');
        memo1.Text := Sql.Text;
        Open;
    end;
    if CDSet1.RecordCount > 0 then
    begin
      AdvStringGrid1.ColCount := CDSet1.FieldCount + 1;
      with CDSet1 do
      begin
        iRow := 1;
        First;
        While Not Eof do
        begin
          for iCol := 0 to CDSet1.FieldCount - 1 do
          begin
            if iCol = 3 then
              AdvStringGrid1.Cells[iCol + 1,iRow] := FormatFloat('###,##0', Fields[iCol].AsFloat)
            else
              AdvStringGrid1.Cells[iCol + 1,iRow] := Trim(Fields[iCol].AsString);
          end;
          Inc(iRow);
          AdvStringGrid1.RowCount := iRow;
          Next;
        end;
      end;
    end;
    //For iCol := 0 to AdvStringGrid1.ColCount - 1 do
    //begin
    //  AutoSizeGridColumnSync(AdvStringGrid1,iCol);
    //end;
    AdvStringGrid1.ColWidths[0] := 15;
end;


procedure TGB4900S.BitBtn2Click(Sender: TObject);
begin
  StringGrid_Title_Setting;
  StringGrid_Data_Drawing_procedure;
end;



procedure TGB4900S.ClearStringGride;
var
  i,j : Integer;
begin

  For i := 0 to AdvStringGrid1.ColCount - 1 do
  begin
    For j := 0 to AdvStringGrid1.RowCount - 1 do
    begin
      AdvStringGrid1.Cells[i,j] := '';
    end;
  end;
end;



procedure TGB4900S.StringGrid_Title_Setting;
var
  i : Integer;
begin

  ClearStringGride;
  AdvStringGrid1.FixedRows := 1;
  AdvStringGrid1.ColCount := 5;
  AdvStringGrid1.Cells[ 1, 0] := '급여일자';
  AdvStringGrid1.Cells[ 2, 0] := '계정코드';
  AdvStringGrid1.Cells[ 3, 0] := '계 정 명';
  AdvStringGrid1.Cells[ 4, 0] := '금    액';
end;

end.
