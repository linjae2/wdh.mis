//------------------------------------------------------------------------------
// 프로그램명 : 인턴배치관리(GA7400S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA7420T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, Grids, DBGridEH, Buttons, ExtCtrls, AxCtrls, OleCtrls,
  vcf1, Db, DBClient, DBGrids, ComCtrls, ADODB, Excels, DBCtrls;

type
  TGA7420S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    SpinEditYY: TSpinEdit;
    bbt_search: TBitBtn;
    DBGrid1: TDBGrid;
    bbt_close: TBitBtn;
    Panel5: TPanel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    btn_EXCEL: TBitBtn;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    AdvExcel1: TAdvExcel;
    SpinEditMM: TSpinEdit;
    DBLCBox049: TDBLookupComboBox;
    Label1: TLabel;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    Memo1: TMemo;
    CDSet1Calc_SUM: TFloatField;
    CDSet1YR_MON: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1R1: TBCDField;
    CDSet1R2: TBCDField;
    CDSet1R3: TBCDField;
    CDSet1R4: TBCDField;
    CDSet1R5: TBCDField;
    CDSet1R6: TBCDField;
    CDSet1R7: TBCDField;
    CDSet1RKNG: TBCDField;
    CDSet1T_PT: TBCDField;
    CDSet1AVR: TBCDField;
    CDSet1GRD_ID: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1DEPT_GUBN: TStringField;
    CDSet1DEPT_NAME: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox049KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  GA7420S: TGA7420S;

implementation

uses
    GA1000T,
    GADMCOT,
    mUtils
    , GA7130B;

{$R *.DFM}

procedure TGA7420S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7420S := nil;
   Action := caFree;
end;

procedure TGA7420S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7420S.FormShow(Sender: TObject);
begin
  with GADMCOS do
  begin
    CDSet049.Active := False;
    CDSet049.Active := True;
    CDSet_Sysdate.Active := False;
    CDSet_Sysdate.Active := True;

    SpinEditYY.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
    SpinEditMM.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_M').Value);
  end;
end;

procedure TGA7420S.bbt_searchClick(Sender: TObject);
var
  sString, strYM : String;
  i : Integer;
begin
  if Trim(SpinEditYY.Text) = '' then
  begin
    ShowMessage('년도를 입력하십시오.!');
    SpinEditYY.SetFocus;
    exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    if ( Length(SpinEditMM.Text) = 1 ) and ( SpinEditMM.Value < 10 )then
      SpinEditMM.Text := '0'+SpinEditMM.Text;

    strYM := SpinEditYY.Text + SpinEditMM.Text;

    CDSet1.SQL.Clear;
    CDSet1.SQL.Add(' SELECT A.*, B.NM, B.SSN,DEPT_NM DEPT_NAME  ');
    CDSet1.SQL.Add(' FROM GAINRTPTT A, GAINSAMT B, ');
    CDSet1.SQL.Add(' (SELECT DEPT_CD,DEPT_NM FROM CCDEPART ) C ');
    CDSet1.SQL.Add(' WHERE A.ID = B.ID ');
    CDSet1.SQL.Add('   AND A.DEPT_CD = C.DEPT_CD ');

    if Trim(SpinEditMM.Text) = '' then
      CDSet1.SQL.Add(' AND SUBSTRING(A.YR_MON, 1, 4) LIKE ''' + strYM + '%'' ')
    else
      CDSet1.SQL.Add(' AND A.YR_MON LIKE ''' + strYM + '%'' ');

    if Trim(DBLCBox049.Text) <> '' then
      CDSet1.SQL.Add(' AND A.DEPT_CD = ''' + DBLCBox049.KeyValue + ''' ');

    CDSet1.SQL.Add(' ORDER BY A.ID,A.DEPT_CD');
    memo1.Text := '';
    Memo1.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('자료가 없습니다.');
      Exit;
    end;

  finally
    Screen.Cursor := crDefault;
  end; 
end;

procedure TGA7420S.bbt_printClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('출력할 내용이 없습니다 !');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA7130R := TGA7130R.create(Application);
    GA7130R.QuickRep1.PreviewInitialState := wsMaximized;
    Screen.Cursor := crDefault ;//모래시계끝
    GA7130R.QuickRep1.Preview;
    GA7130R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7420S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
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

    with CDSet1 do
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
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7420S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.Free;
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화
      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7420S.DBLCBox049KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Delete then
    DBLCBox049.KeyValue := '';
end;

procedure TGA7420S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F12) then
  begin
       if Memo1.Visible = True then Memo1.Visible := False
       else Memo1.Visible := True;
  end;
end;

procedure TGA7420S.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Calc_SUM').AsFloat :=  DataSet.FieldByName('R1').AsFloat +
                                              DataSet.FieldByName('R2').AsFloat +
                                              DataSet.FieldByName('R3').AsFloat +
                                              DataSet.FieldByName('R4').AsFloat +
                                              DataSet.FieldByName('R5').AsFloat +
                                              DataSet.FieldByName('R6').AsFloat +
                                              DataSet.FieldByName('R7').AsFloat ;
end;

end.
