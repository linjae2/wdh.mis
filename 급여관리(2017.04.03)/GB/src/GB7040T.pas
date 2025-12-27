unit GB7040T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, Gauges, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls,
  ExtCtrls, Buttons, ComCtrls, RzPanel;

type
  TGB7040S = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    BitBtn6: TBitBtn;
    BitBtn5: TBitBtn;
    cbYear: TComboBox;
    AdvColumnGrid1: TAdvColumnGrid;
    Panel4: TPanel;
    TabSheet2: TTabSheet;
    Panel5: TPanel;
    Label22: TLabel;
    BitBtn7: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn8: TBitBtn;
    AdvColumnGrid2: TAdvColumnGrid;
    Panel6: TPanel;
    Gauge2: TGauge;
    OpenDialog1: TOpenDialog;
    CdSet1: TADOQuery;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    RzPanel2: TRzPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn9Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitGrid(aGrid: TAdvColumnGrid; FixedCnt: Integer=1);
    procedure SaveFileToDB;

    function  IsExistData(var Yr: String): Boolean;
    procedure DeleteData(Yr: String);
    procedure InsertData(FAmt, TAmt, NChild, DAmt: Integer; NCType: String);

    function  SetTitle(Yr: String; aGrid: TAdvColumnGrid): Boolean;

    procedure SetQry(Yr: String);
    procedure DispData(aGrid: TAdvColumnGrid);

    procedure InitCombo(aCombo: TComboBox);
    procedure InitControl;

    procedure UpdateData(FR_MONY, TO_MONY, NDENF: Integer; NTYPE: String; GAP_MONY: Integer; remark: String);

  public
    { Public declarations }
  end;

var
  GB7040S: TGB7040S;

const
  H_G = '일반';
  H_M = '다자녀';
  H_R = '비고';



implementation

uses
   mUtils, GBDMT, Math, GASPLHT, comfunc;

{$R *.dfm}

procedure TGB7040S.InitGrid(aGrid: TAdvColumnGrid; FixedCnt: Integer=1);
begin
   aGrid.ClearRows(FixedCnt, aGrid.RowCount-FixedCnt);
   aGrid.Row := FixedCnt;
   aGrid.RowCount := FixedCnt+1;
end;

procedure TGB7040S.SaveFileToDB;
const
   DROW = 4;
   CROW = 2;  // 세번째 컬럼부터 데이터임 (From, To)
   TROW = 1;  // 두번째 행부터 타이틀임
var
  i, j: Integer;
  tmp:  Integer;
  FAmt, TAmt, DAmt, NChild: Integer;
  Yr: String;
  nCType: String;
begin
   if IsExistData(Yr) then
      if MessageDlg(Format('%s년도 데이터가 존재합니다. ' + #13#10 +
                           '새로적용하시겠습니까? ', [Yr]), mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         exit
      else
         if Trim(Yr) <> '' then
            DeleteData(Yr);

   Gauge2.Progress := 0;
   Gauge2.MaxValue := (AdvColumnGrid2.RowCount-3) * (AdvColumnGrid2.ColCount-2);

   // Row = 4부터 데이터 시작함
   // From, To, 부양가족 수별 산정금액
   with AdvColumnGrid2 do
   begin
      for i:= 0 to RowCount-1 do
      begin
         if not TryStrToInt(Cells[0, i], tmp) then Continue;

         FAmt := StrToIntDef(Trim(Cells[0, i]), 0) * 1000;
         TAmt := StrToIntDef(Trim(Cells[1, i]), 0) * 1000;

         for j:=CROW to ColCount-1 do
         begin
            Gauge2.Progress := Gauge2.Progress + 1;

            if Trim(Cells[j, 1]) <> '' then
            begin
               NChild := StrToIntDef(Trim(Cells[j, 1]),0);
               NCType := 'G';
            end
            else begin
               NChild := StrToIntDef(Trim(Cells[j-1, 1]),0);
               NCType := 'M';
            end;

            DAmt := StrToIntDef(Trim(Cells[j, i]), 0);

            InsertData(FAmt, TAmt, NChild, DAmt, NCType);

         end;
      end;
      Gauge2.Progress := Gauge2.MaxValue;
      MessageDlg('저장되었습니다.', mtInformation, [mbOk], 0);
   end;
end;

function  TGB7040S.IsExistData(var Yr: String): Boolean;
begin
   Result := False;

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT DISTINCT(YR) YR                     ');
      Sql.Add('  FROM GBGAPTAX                            ');
      Sql.Add(' WHERE YR = CONVERT(CHAR(4),GETDATE(),112) ');
      Open;

      if RecordCount < 1 then exit;

      Yr := FieldByName('YR').AsString;
      Result := True;
   end;

end;

procedure TGB7040S.DeleteData(Yr: String);
begin
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('DELETE          ');
      Sql.Add('  FROM GBGAPTAX ');
      Sql.Add(' WHERE YR = :YR ');

      Parameters.ParamByName('YR').Value := Yr;
      ExecSQL;
   end;
end;

// 적용시점 년도를 적용함. 기존 데이터가 있을경우 덮어쓸건지..여부 확인후 삭제후 적용함
procedure TGB7040S.InsertData(FAmt, TAmt, NChild, DAmt: Integer; NCType: String);
begin
   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      Sql.Add(' INSERT INTO GBGAPTAX (YR,                            ');
      Sql.Add('                       FR_MONY,                       ');
      Sql.Add('                       TO_MONY,                       ');
      Sql.Add('                       NDENF,                         ');
      Sql.Add('                       NTYPE,                         ');
      Sql.Add('                       GAP_MONY,                      ');
      Sql.Add('                       EDIT_DT,                       ');
      Sql.Add('                       EDIT_ID)                       ');
      Sql.Add('              VALUES  (CONVERT(CHAR(4),GETDATE(),112), ');
      Sql.Add('                       :FR_MONY,                      ');
      Sql.Add('                       :TO_MONY,                      ');
      Sql.Add('                       :NDENF,                        ');
      Sql.Add('                       :NTYPE,                        ');
      Sql.Add('                       :GAP_MONY,                     ');
      Sql.Add('                       CONVERT(CHAR(8),GETDATE(),112),');
      Sql.Add('                       :EDIT_ID)                      ');

      Parameters.ParamByName('FR_MONY').Value  := FAmt;
      Parameters.ParamByName('TO_MONY').Value  := TAmt;
      Parameters.ParamByName('NDENF').Value    := NChild;
      Parameters.ParamByName('NTYPE').Value    := NCType;
      Parameters.ParamByName('GAP_MONY').Value := DAmt;
      Parameters.ParamByName('EDIT_ID').Value  := s_UserId;
      ExecSQL;

   end;
end;


procedure TGB7040S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB7040S := nil;
  Action := caFree;
end;

procedure TGB7040S.BitBtn9Click(Sender: TObject);
var
  ARow: Integer;
begin
   if OpenDialog1.Execute then
   begin
      try
         Screen.Cursor := crHourGlass;
         InitGrid(AdvColumnGrid2);
         Self.Update;
         AdvColumnGrid2.LoadFromXLS(OpenDialog1.FileName);
      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGB7040S.BitBtn8Click(Sender: TObject);
begin
   SaveFileToDB;
end;

function TGB7040S.SetTitle(Yr: String; aGrid: TAdvColumnGrid): Boolean;
var
  i: Integer;
  btmp: String;
begin
  Result := False;
  InitGrid(aGrid, 2);

  with CDSet1 do
  begin
     Close;
     Sql.Clear;
     Sql.Add(' SELECT NDENF, NTYPE       ');
     Sql.Add('   FROM GBGAPTAX           ');
     Sql.Add('  WHERE YR = ''' + Yr + '''');
     Sql.Add('   AND NTYPE <> ''T''      ');
     Sql.Add('GROUP BY NDENF, NTYPE      ');
     Sql.Add('ORDER BY NDENF, NTYPE      ');
     Open;

     if RecordCount < 1 then exit;

     aGrid.ColCount := RecordCount + 4;  // From, To,......,Remark, 수정여부

     for i:=0 to aGrid.ColCount-1 do
     begin
        (aGrid.Columns.Items[i] as TGridColumnItem).Alignment       := taRightJustify;
        (aGrid.Columns.Items[i] as TGridColumnItem).HeaderAlignment := taCenter;
        (aGrid.Columns.Items[i] as TGridColumnItem).FloatFormat     := '%.0n';
        (aGrid.Columns.Items[i] as TGridColumnItem).Font.Size       := 9;
        (aGrid.Columns.Items[i] as TGridColumnItem).Font.Name       := '굴림체';

        (aGrid.Columns.Items[i] as TGridColumnItem).ReadOnly        := not (cbYear.ItemIndex = (cbYear.Items.Count-1));

     end;

     aGrid.Cells[0, 0] := 'From';
     aGrid.Cells[1, 0] := 'To';
     aGrid.Cells[aGrid.ColCount-2, 0] := '비고';

     aGrid.MergeCells(0,0,1,2);
     aGrid.MergeCells(1,0,1,2);

     First;

     btmp := '';

     for i:=0 to RecordCount-1 do
     begin
        if btmp <> Trim(FieldByName('NDENF').AsString) then
        begin
           btmp := Trim(FieldByName('NDENF').AsString);
           aGrid.Cells[i+2, 0] := Trim(FieldByName('NDENF').AsString);
        end
        else
           aGrid.MergeCells(i+1,0,2,1);

        if AnsiCompareText(Trim(FieldByName('NTYPE').AsString), 'G')=0 then
           aGrid.Cells[i+2, 1] := H_G
        else
           aGrid.Cells[i+2, 1] := H_M;
        Next;
     end;

  end;
end;

procedure TGB7040S.SetQry(Yr: String);
begin
   with CdSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT FR_MONY,            ');
      Sql.Add('        TO_MONY,            ');
      Sql.Add('        NDENF,              ');
      Sql.Add('        NTYPE,              ');
      Sql.Add('        GAP_MONY,           ');
      Sql.Add('        REMARK              ');
      Sql.Add('   FROM GBGAPTAX            ');
      Sql.Add('  WHERE YR = ''' + Yr + ''' ');
      Open;

   end;
end;

procedure TGB7040S.DispData(aGrid: TAdvColumnGrid);
var
  i: Integer;
  bAmtF, bAmtT: Integer;
  iRow, iCol: Integer;
begin
   with CdSet1 do
   begin
      if RecordCount < 1 then exit;

      bAmtF := 0; bAmtT := 0;
      iRow  := 0;

      First;
      for i:=0 to RecordCount-1 do
      begin
         if FieldByName('FR_MONY').AsInteger <> bAmtF then
         begin
            if iRow <> 0 then
               aGrid.RowCount := aGrid.RowCount + 1;
            iCol := 0;
            Inc(iRow);
            bAmtF := FieldByName('FR_MONY').AsInteger;
            bAmtT := FieldByName('TO_MONY').AsInteger;
            aGrid.Cells[iCol,   iRow+1] := IntToStr(FieldByName('FR_MONY').AsInteger);
            aGrid.Cells[iCol+1, iRow+1] := IntToStr(FieldByName('TO_MONY').AsInteger);
            aGrid.Cells[aGrid.ColCount-1, iRow+1] := '';
            Inc(iCol, 2);
         end;

         if Trim(FieldByName('NTYPE').AsString) = 'T' then
            aGrid.Cells[aGrid.ColCount-2, iRow+1] := Trim(FieldByName('REMARK').AsString)
         else begin
            aGrid.Cells[iCol, iRow+1] := IntToStr(FieldByName('GAP_MONY').AsInteger);
            Inc(iCol);
         end;
         Next;
      end;
   end;
end;

procedure TGB7040S.InitControl;
var
  i: Integer;
begin
   InitCombo(cbYear);

   for i:=0 to PageControl1.PageCount-1 do
      (PageControl1.Pages[i] as TTabSheet).TabVisible := False;

   PageControl1.ActivePageIndex := 0;
end;

procedure TGB7040S.InitCombo(aCombo: TComboBox);
var
  i: Integer;
begin
   aCombo.Clear;

   with CdSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT DISTINCT(YR) YR  ');
      SQL.Add('   FROM GBGAPTAX         ');
      SQL.Add(' ORDER BY YR DESC        ');
      Open;

      if RecordCount < 1 then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         aCombo.Items.Add(Trim(FieldByName('YR').AsString));
         Next;
      end;

      aCombo.ItemIndex := 0;

   end;
end;

procedure TGB7040S.BitBtn5Click(Sender: TObject);
begin
   SetTitle(Trim(cbYear.Items.Strings[cbYear.ItemIndex]), AdvColumnGrid1);
   SetQry(Trim(cbYear.Items.Strings[cbYear.ItemIndex]));
   DispData(AdvColumnGrid1);
end;

procedure TGB7040S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB7040S.BitBtn3Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid2);
   Gauge2.Progress := 0;
   PageControl1.ActivePageIndex := 1;
end;

procedure TGB7040S.BitBtn7Click(Sender: TObject);
begin
   PageControl1.ActivePageIndex := 0;
end;

procedure TGB7040S.AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
begin
   AdvColumnGrid1.Cells[AdvColumnGrid1.ColCount-1, AdvColumnGrid1.Row] := 'Y'
end;

procedure TGB7040S.UpdateData(FR_MONY, TO_MONY, NDENF: Integer; NTYPE: String; GAP_MONY: Integer; remark: String);
var
  Yr: String;
begin
   Yr := Trim(cbYear.Items.Strings[cbYear.ItemIndex]);

   with CdSet1 do
   begin
      Close;
      SQL.Clear;

      SQL.Add(' IF NOT EXISTS (                                             ');
      SQL.Add('    SELECT FR_MONY                                           ');
      SQL.Add('      FROM GBGAPTAX                                          ');
      SQL.Add('     WHERE FR_MONY = '   + IntToStr(FR_MONY)                  );
      SQL.Add('       AND TO_MONY = '   + IntToStr(TO_MONY)                  );
      SQL.Add('       AND NDENF   = '   + IntToStr(NDENF)                    );
      SQL.Add('       AND NTYPE   = ''' + NTYPE               + '''         ');
      SQL.Add('       AND YR      = ''' + Yr                  + ''')        ');
      SQL.Add(' BEGIN                                                       ');

      SQL.Add('     INSERT INTO GBGAPTAX (YR,                               ');
      SQL.Add('                           FR_MONY,                          ');
      SQL.Add('                           TO_MONY,                          ');
      SQL.Add('                           NDENF,                            ');
      SQL.Add('                           NTYPE,                            ');
      SQL.Add('                           GAP_MONY,                         ');
      SQL.Add('                           REMARK,                           ');
      SQL.Add('                           EDIT_DT,                          ');
      SQL.Add('                           EDIT_ID       )                   ');
      SQL.Add('                   VALUES  (  '''  + Yr       + ''',         ');
      SQL.Add('                              '    + IntToStr(FR_MONY) + ',  ');
      SQL.Add('                              '    + IntToStr(TO_MONY) + ',  ');
      SQL.Add('                              '    + IntToStr(NDENF)   + ',  ');
      SQL.Add('                              '''  + NTYPE             + ''',');
      SQL.Add('                              '    + IntToStr(GAP_MONY)+ ',  ');
      SQL.Add('                              '''  + remark            + ''',');
      SQL.Add('                            CONVERT(CHAR(8),GETDATE(),112),  ');
      SQL.Add('                              '''  + s_UserId   + ''')');

      SQL.Add('    RETURN                                          ');
      SQL.Add(' END                                                ');
      SQL.Add(' ELSE BEGIN                                         ');

      SQL.Add('       UPDATE GBGAPTAX SET                          ');
      SQL.Add('          GAP_MONY = '    + IntToStr(GAP_MONY)+ ',  ');
      SQL.Add('          REMARK   = '''  + remark            + ''',');
      SQL.Add('          EDIT_DT  = CONVERT(CHAR(8),GETDATE(),112),');
      SQL.Add('          EDIT_ID  = ''' + s_UserId   + '''         ');
      SQL.Add('       WHERE FR_MONY = ' + IntToStr(FR_MONY)         );
      SQL.Add('         AND TO_MONY = ' + IntToStr(TO_MONY)         );
      SQL.Add('         AND NDENF   = ' + IntToStr(NDENF)           );
      SQL.Add('         AND NTYPE   = ''' + NTYPE           + '''  ');
      SQL.Add('         AND YR      = ''' + Yr              + '''  ');

      SQL.Add('    RETURN                                          ');
      SQL.Add(' END                                                ');

      ExecSQL;

   end;
end;

procedure TGB7040S.BitBtn6Click(Sender: TObject);
begin
   close;
end;

procedure TGB7040S.BitBtn1Click(Sender: TObject);
begin
   if not((Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.RowCount-1]) = '') or
          (Trim(AdvColumnGrid1.Cells[1, AdvColumnGrid1.RowCount-1]) = '')) then
      AdvColumnGrid1.RowCount := AdvColumnGrid1.RowCount + 1 ;

   AdvColumnGrid1.Row := AdvColumnGrid1.RowCount-1;
   AdvColumnGrid1.Col := 0;
end;

procedure TGB7040S.BitBtn2Click(Sender: TObject);
var
  i, j: Integer;
  FR_MONY,
  TO_MONY,
  NDENF,
  GAP_MONY : Integer;
  NTYPE,
  remark   :  String;
begin
   for i:=2 to AdvColumnGrid1.RowCount-1 do
   begin
      if Trim(AdvColumnGrid1.Cells[AdvColumnGrid1.ColCount-1, i]) = 'Y' then
      begin
         // FR_MONY, TO_MONY, NDENF, NTYPE, GAP_MONY, remark
         FR_MONY := StrToIntDef(Trim(AdvColumnGrid1.Cells[0, i]), 0);
         TO_MONY := StrToIntDef(Trim(AdvColumnGrid1.Cells[1, i]), 0);

         for j:=2 to AdvColumnGrid1.ColCount-2 do
         begin
            if Trim(AdvColumnGrid1.Cells[j, 0]) = H_R then  // 비고이면
            begin
               NDENF    := 0;
               NTYPE    := 'T';
               remark   := Trim(AdvColumnGrid1.Cells[j, i]);
               GAP_MONY := 0;
            end
            else if Trim(AdvColumnGrid1.Cells[j, 1]) = H_M then  // 다자녀
            begin
               NDENF    := StrToIntDef(Trim(AdvColumnGrid1.Cells[j-1, 0]),0);
               NTYPE    := 'M';
               remark   := '';
               GAP_MONY := StrToIntDef(Trim(AdvColumnGrid1.Cells[j, i]), 0);
            end
            else begin
               NDENF    := StrToIntDef(Trim(AdvColumnGrid1.Cells[j, 0]),0);
               NTYPE    := 'G';
               remark   := '';
               GAP_MONY := StrToIntDef(Trim(AdvColumnGrid1.Cells[j, i]), 0);
            end;

            UpdateData(FR_MONY, TO_MONY, NDENF, NTYPE, GAP_MONY, remark);
         end;
      end;
   end;
   MessageDlg('저장되었습니다.', mtInformation, [mbOk], 0);
   BitBtn5Click(nil);
end;

end.


