unit GB5620T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, Spin, RzPanel,
  Buttons, ExtCtrls, DB, ADODB;

type
  TGB5620S = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    bbt_Exit: TBitBtn;
    RzPanel1: TRzPanel;
    sped_Year: TSpinEdit;
    BitBtn2: TBitBtn;
    Panel2: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    CdSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure SetQry(aQry: TADOQuery);
    procedure DispGrid(aQry: TADOQuery; aGrid: TAdvColumnGrid);
  public
    { Public declarations }
  end;

var
  GB5620S: TGB5620S;

implementation

uses
   mUtils, GBDMT, Math, GASPLHT, comfunc, DateUtils;

{$R *.dfm}

procedure TGB5620S.InitControl;
begin
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Text := FormatDateTime('YYYY', IncYear(StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']),-1));
   GBDMS.CDSet_Sysdate.Close;
end;

procedure TGB5620S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGB5620S.SetQry(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT A.ADJMT_DT,                        ');
      SQL.Add('        A.ID,                              ');
      SQL.Add('        A.NM,                              ');
      SQL.Add('        A.SSN,                             ');
      SQL.Add('        A.JOBTYPE_CD,                      ');
      SQL.Add('        C.CODNAME      JOBTYPE_NM,         ');
      SQL.Add('        A.COST_UNT_CD,                     ');
      SQL.Add('        B.DEPT_NM,                         ');
      SQL.Add('        A.GAP_JITAX,                       ');
      SQL.Add('        A.GAP_JSTAX,                       ');
      SQL.Add('        A.GAP_JITAX + GAP_JSTAX T_GAP_TAX  ');
      SQL.Add('   FROM GBYRADJMT A,                       ');
      SQL.Add('        CCDEPART  B,                       ');
      SQL.Add('        ( SELECT CCD, CODNAME              ');
      SQL.Add('            FROM CCCODEST                  ');
      SQL.Add('           WHERE CODEGUBN = ''005'') C     ');
      SQL.Add('  WHERE ADJMT_DT LIKE :YR                  ');
      SQL.Add('    AND A.COST_UNT_CD = B.DEPT_CD          ');
      SQL.Add('    AND A.JOBTYPE_CD  = C.CCD              ');

      Parameters.ParamByName('YR').Value :=  IntToStr(sped_Year.Value) + '%';

      Open;
   end;
end;

procedure TGB5620S.DispGrid(aQry: TADOQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('조회할 내역이 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.cells[0, i+1] := Trim(aQry.FieldByName('ID').AsString);
      aGrid.cells[1, i+1] := Trim(aQry.FieldByName('NM').AsString);
      aGrid.cells[2, i+1] := Trim(aQry.FieldByName('SSN').AsString);
      aGrid.cells[3, i+1] := Trim(aQry.FieldByName('JOBTYPE_NM').AsString);
      aGrid.cells[4, i+1] := Trim(aQry.FieldByName('DEPT_NM').AsString);
      aGrid.cells[5, i+1] := IntToStr(aQry.FieldByName('GAP_JITAX').AsInteger);
      aGrid.cells[6, i+1] := IntToStr(aQry.FieldByName('GAP_JSTAX').AsInteger);
      aGrid.cells[7, i+1] := IntToStr(aQry.FieldByName('T_GAP_TAX').AsInteger);

      aGrid.cells[8, i+1] := Trim(aQry.FieldByName('ADJMT_DT').AsString);
      aGrid.cells[9, i+1] := '';
      aQry.Next;
   end;

end;

procedure TGB5620S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5620S := nil;
   Action := caFree;
end;

procedure TGB5620S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGB5620S.BitBtn2Click(Sender: TObject);
begin
   if (AdvColumnGrid1.RowCount <= 1) or (Trim(AdvColumnGrid1.Cells[0,1]) = '') then
   begin
      MessageDlg('변환할 데이터가 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 변환 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      GridToExcel(AdvColumnGrid1);
    Finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;
end;

procedure TGB5620S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB5620S.BitBtn1Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry(CdSet1);
   DispGrid(CdSet1, AdvColumnGrid1);
end;

end.
