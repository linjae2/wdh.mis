unit GA5720T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Spin, ExtCtrls, Buttons, Grids, BaseGrid, AdvGrid,
  AdvCGrid, RzTabs, DB, ADODB, AdvObj;

type
  TGA5720S = class(TForm)
    RzTabControl2: TRzTabControl;
    AdvColumnGrid2: TAdvColumnGrid;
    bbt_Save: TBitBtn;
    bbt_del: TBitBtn;
    Panel9: TPanel;
    RzTabControl1: TRzTabControl;
    AdvColumnGrid3: TAdvColumnGrid;
    bbt_Add: TBitBtn;
    Panel6: TPanel;
    Bevel2: TBevel;
    Label3: TLabel;
    Label12: TLabel;
    Label1: TLabel;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    dt_Year: TSpinEdit;
    dt_Month: TSpinEdit;
    Panel12: TPanel;
    AdoQry: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_AddClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_delClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure AdvColumnGrid2CellsChanged(Sender: TObject; R: TRect);
    procedure AdvColumnGrid3DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AdvColumnGrid2CheckBoxClick(Sender: TObject; ACol, ARow: Integer; State: Boolean);
    procedure AdvColumnGrid2EditCellDone(Sender: TObject; ACol,   ARow: Integer);
    procedure dt_YearChange(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
  private
    { Private declarations }
     fWorkMM:  String;

    procedure InitControl;
    procedure InitHeader;
    procedure InitGrid(aGrid: TAdvColumnGrid; SIdx: Integer);

    procedure DispEmp;
    procedure SetEmpList(aQry: TAdoQuery);
    procedure DispEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure DispDestEmp;
    procedure SetDestEmpList(aQry: TAdoQuery);
    procedure DispDestEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    function  IsExist(ID, Month: String): Boolean;
    procedure AddID(ID: String);
    procedure DelID(ID, Month: String);
    procedure SaveEmpList(ID, Month: String; iRow: Integer);

    function  GetSudang(LAR_CD, SMA_CD: String): Integer;

    function  CanEdit(ID: String): Boolean;

    procedure CalcAmt;

  public
    { Public declarations }
  end;

const
  CBIRTH = '450701';

var
  GA5720S: TGA5720S;

implementation

uses GADMCOT, mUtils, DateUtils;

{$R *.dfm}

procedure TGA5720S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5720S := nil;
   Action  := caFree;
end;

procedure TGA5720S.InitControl;
begin
   InitHeader;
   dt_Year.Value     := StrToInt(Copy(Get_SYS_DATE,1,4));
   dt_Month.Value    := StrToInt(Copy(Get_SYS_DATE,6,2));

   fWorkMM := dt_Year.Text + FormatFloat('00', dt_Month.Value);

   DispEmp;
   DispDestEmp;
end;

procedure TGA5720S.InitHeader;
begin
   AdvColumnGrid2.MergeCells(0,0,1,2);
   AdvColumnGrid2.MergeCells(1,0,1,2);

   AdvColumnGrid2.Cells[2,0] := '기본사항';
   AdvColumnGrid2.MergeCells(2,0,5,1);
   AdvColumnGrid2.Cells[2,1] := '전일';
   AdvColumnGrid2.Cells[3,1] := '관리반장';
   AdvColumnGrid2.Cells[4,1] := '기본급';
   AdvColumnGrid2.Cells[5,1] := '교통급식수당';
   AdvColumnGrid2.Cells[6,1] := '관리반장수당';


   AdvColumnGrid2.Cells[7,0] := '근무일수';
   AdvColumnGrid2.MergeCells(7,0,3,1);
   AdvColumnGrid2.Cells[7,1] := '평일근무일수';
   AdvColumnGrid2.Cells[8,1] := '주차유급일수';
   AdvColumnGrid2.Cells[9,1] := '월차유급일수';

   AdvColumnGrid2.Cells[10,0] := '임금내역';
   AdvColumnGrid2.MergeCells(10,0,6,1);
   AdvColumnGrid2.Cells[10,1] := '기본급';
   AdvColumnGrid2.Cells[11,1] := '주유급수당';
   AdvColumnGrid2.Cells[12,1] := '월차수당';
   AdvColumnGrid2.Cells[13,1] := '교통급식비';
   AdvColumnGrid2.Cells[14,1] := '관리반장수당';
   AdvColumnGrid2.Cells[15,1] := '지급내역';

   AdvColumnGrid2.Cells[16,0] := '공제내역';
   AdvColumnGrid2.MergeCells(16,0,3,1);
   AdvColumnGrid2.Cells[16,1] := '국민연금';
   AdvColumnGrid2.Cells[17,1] := '건강보험';
   AdvColumnGrid2.Cells[18,1] := '고용보험';

   AdvColumnGrid2.MergeCells(19,0,1,2);
   AdvColumnGrid2.Cells[19,0] := '총지급액';
end;

procedure TGA5720S.InitGrid(aGrid: TAdvColumnGrid; SIdx: Integer);
begin
   aGrid.ClearRows(SIdx, aGrid.RowCount-SIdx);
   aGrid.Row := SIdx;
   aGrid.RowCount := SIdx+1;
end;

procedure TGA5720S.DispEmp;
begin
   InitGrid(AdvColumnGrid3, AdvColumnGrid3.FixedRows);
   SetEmpList(AdoQry);
   DispEmpList(AdoQry, AdvColumnGrid3);
end;

procedure TGA5720S.SetEmpList(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT ID,                                                ');
      Sql.Add('        NM                                                 ');
      Sql.Add('   FROM GAINSAMT                                           ');
      Sql.Add('  WHERE (JOBTYPE_CD = ''64'' OR SUBSTRING(ID,1,1) = ''B'') ');
      Sql.Add('    AND RTRIM(RET_DTE) IS NULL                             ');

      Open;
   end;
end;

procedure TGA5720S.DispEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   with aQry do
   begin
      First;
      for i:=0 to aQry.RecordCount-1 do
      begin
         aGrid.Cells[0, i+1] := aQry.FieldByName('ID').AsString;
         aGrid.Cells[1, i+1] := aQry.FieldByName('NM').AsString;

         Next;
      end;
   end;
end;

procedure TGA5720S.DispDestEmp;
begin
   InitGrid(AdvColumnGrid2, AdvColumnGrid2.FixedRows);
   SetDestEmpList(AdoQry);
   DispDestEmpList(AdoQry, AdvColumnGrid2);
end;

procedure TGA5720S.SetDestEmpList(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT a.ID,                         ');
      Sql.Add('        b.NM,                         ');
      Sql.Add('        SUBSTRING(b.SSN,1,7) BIRTH,   ');
      Sql.Add('        a.YR_MON,                     ');
      Sql.Add('        a.ALLDAYYN,                   ');
      Sql.Add('        a.MGNYN,                      ');
      Sql.Add('        a.SAL_B,                      ');
      Sql.Add('        a.BOARD_B,                    ');
      Sql.Add('        a.MGN_B,                      ');
      Sql.Add('        a.NORDAYS,                    ');
      Sql.Add('        a.WEEKDAYS,                   ');
      Sql.Add('        a.MONDAYS,                    ');
      Sql.Add('        a.NORSAL_ALW,                 ');
      Sql.Add('        a.WKSAL_ALW,                  ');
      Sql.Add('        a.MONSAL_ALW,                 ');
      Sql.Add('        a.BOARD_ALW,                  ');
      Sql.Add('        a.MGN_ALW,                    ');
      Sql.Add('        a.TSPAY,                      ');
      Sql.Add('        a.NPEN_MONY,                  ');
      Sql.Add('        a.HEALTH_MONY,                ');
      Sql.Add('        a.EMP_MONY,                   ');
      Sql.Add('        a.GTAX,                       ');
      Sql.Add('        a.TOTPAY,                     ');
      Sql.Add('        a.JTAX,                       ');
      Sql.Add('        a.APPR_YN                     ');
      Sql.Add('   FROM GAHOWRKT a,                   ');
      Sql.Add('        GAINSAMT b                    ');
      Sql.Add('  WHERE a.ID = b.ID                   ');
      Sql.Add('    AND a.YR_MON = :iMonth            ');

      Parameters.ParamByName('iMonth').Value := fWorkMM;

      Open;
   end;

end;

procedure TGA5720S.DispDestEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
  AllYN, MgnYN: Boolean;
begin
   RzTabControl2.Tabs.Items[0].Caption := Format('%s - %s 근무내역', [FormatDateTime('YYYY년 MM월 DD일', StartOfTheMonth(IncMonth(StrToDate2(fWorkMM+'01'),-1))),
                                                                      FormatDateTime('YYYY년 MM월 DD일',   EndOfTheMonth(IncMonth(StrToDate2(fWorkMM+'01'),-1)))]);


   if aQry.RecordCount < 1 then exit;

   with aQry do
   begin
      First;

      aGrid.RowCount := aQry.RecordCount + 2;

      for i:=0 to aQry.RecordCount-1 do
      begin
         aGrid.Cells[0,  i+2] := FieldByName('ID').AsString;
         aGrid.Cells[1,  i+2] := FieldByName('NM').AsString;


         AllYN := AnsiCompareText(Trim(FieldByName('ALLDAYYN').AsString),'Y') = 0;
         MgnYN := AnsiCompareText(Trim(FieldByName('MGNYN').AsString),'Y') = 0;


         aGrid.AddCheckBox(2, i+2, false, false);          // '전일  '
         aGrid.AddCheckBox(3, i+2, false, false);          // '관리반장  '

         aGrid.SetCheckBoxState(2, i+2, AllYN);
         aGrid.SetCheckBoxState(3, i+2, MgnYN);

         aGrid.Cells[4,  i+2] := IntToStr(FieldByName('SAL_B').AsInteger);          // '기본급  '
         aGrid.Cells[5,  i+2] := IntToStr(FieldByName('BOARD_B').AsInteger);        // '교통급식수당'
         aGrid.Cells[6,  i+2] := IntToStr(FieldByName('MGN_B').AsInteger);          // '관리반장수당'
         aGrid.Cells[7,  i+2] := IntToStr(FieldByName('NORDAYS').AsInteger);        // '평일근무일수'
         aGrid.Cells[8,  i+2] := IntToStr(FieldByName('WEEKDAYS').AsInteger);       // '주차유급일수'
         aGrid.Cells[9,  i+2] := IntToStr(FieldByName('MONDAYS').AsInteger);        // '월차유급일수'
         aGrid.Cells[10, i+2] := IntToStr(FieldByName('NORSAL_ALW').AsInteger);     // '기본급  '
         aGrid.Cells[11, i+2] := IntToStr(FieldByName('WKSAL_ALW').AsInteger);      // '주유급수당'
         aGrid.Cells[12, i+2] := IntToStr(FieldByName('MONSAL_ALW').AsInteger);     // '월차수당  '
         aGrid.Cells[13, i+2] := IntToStr(FieldByName('BOARD_ALW').AsInteger);      // '교통급식비'
         aGrid.Cells[14, i+2] := IntToStr(FieldByName('MGN_ALW').AsInteger);        // '관리반장수당'
         aGrid.Cells[15, i+2] := IntToStr(FieldByName('TSPAY').AsInteger);          // '지급내역  '
         aGrid.Cells[16, i+2] := IntToStr(FieldByName('NPEN_MONY').AsInteger);      // '국민연금  '
         aGrid.Cells[17, i+2] := IntToStr(FieldByName('HEALTH_MONY').AsInteger);    // '건강보험  '
         aGrid.Cells[18, i+2] := IntToStr(FieldByName('EMP_MONY').AsInteger);       // '고용보험  '
         aGrid.Cells[19, i+2] := IntToStr(FieldByName('TOTPAY').AsInteger);         // '총지급액  '
         aGrid.Cells[20, i+2] := Trim(FieldByName('APPR_YN').AsString);
         aGrid.Cells[21, i+2] := '';
         aGrid.Cells[22, i+2] := Trim(FieldByName('BIRTH').AsString);

         Next;
      end;
   end;
end;

function  TGA5720S.IsExist(ID, Month: String): Boolean;
var
  i: Integer;
begin
   Result := False;

   with AdoQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add('SELECT *                  ');
      Sql.Add('  FROM GAHOWRKT           ');
      Sql.Add(' WHERE ID = :ID           ');
      Sql.Add('   AND YR_MON = :iMonth   ');

      Parameters.ParamByName('ID').Value     := ID;
      Parameters.ParamByName('iMonth').Value := Month;

      Open;

      if RecordCount > 0 then
      begin
         Result := True;
         exit;
      end;

      for i:=0 to AdvColumnGrid2.RowCount-1 do
      begin
         if AnsiCompareText(Trim(AdvColumnGrid2.Cells[0, i+1]), ID) = 0 then
         begin
            Result := True;
            exit;
         end;
      end;
   end;

end;

procedure TGA5720S.AddID(ID: String);
var
  Su_CD: String;
  AllYN, MgnYN: Boolean;
begin
   with AdoQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT a.ID,                                     ');
      Sql.Add('        a.NM,                                     ');
      Sql.Add('        SUBSTRING(a.SSN,1,7) BIRTH,               ');
      Sql.Add('        a.NPEN_MONY,                              ');
      Sql.Add('        a.SPARE_1 + a.SPARE_2     HEALTH_MONY,    ');
      Sql.Add('        ISNULL(b.ALLDAYYN, ''Y'') ALLDAYYN,       ');
      Sql.Add('        ISNULL(b.MGNYN, ''N'')    MGNYN           ');
      Sql.Add('   FROM GBSALBCT a,                               ');
      Sql.Add('        ( SELECT ID,                              ');
      Sql.Add('                 ALLDAYYN,                        ');
      Sql.Add('                 MGNYN                            ');
      Sql.Add('            FROM GAHOWRKT                         ');
      Sql.Add('           WHERE ID = :ID                         ');
      Sql.Add('             AND YR_MON = (SELECT MAX(a.YR_MON)   ');
      Sql.Add('                             FROM GAHOWRKT  a     ');
      Sql.Add('                            WHERE a.ID = ID)) b   ');
      Sql.Add('  WHERE a.ID *= b.ID                              ');
      Sql.Add('    AND a.ID = :ID1                               ');

      Parameters.ParamByName('ID').Value := ID;
      Parameters.ParamByName('ID1').Value := ID;

      Open;


      if RecordCount < 1 then exit;

      if (AdvColumnGrid2.RowCount = 3) and (Trim(AdvColumnGrid2.Cells[0, 2]) = '') then
         AdvColumnGrid2.Row := 1
      else begin
         AdvColumnGrid2.RowCount := AdvColumnGrid2.RowCount + 1;
         AdvcolumnGrid2.Row := AdvColumnGrid2.RowCount-1;
      end;

      AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]  := Trim(FieldByName('ID').AsString);
      AdvColumnGrid2.Cells[1, AdvColumnGrid2.Row]  := Trim(FieldByName('NM').AsString);

      AllYN := AnsiCompareText(Trim(FieldByName('ALLDAYYN').AsString), 'Y') = 0;
      MgnYN := AnsiCompareText(Trim(FieldByName('MGNYN').AsString), 'Y') = 0;

      AdvColumnGrid2.AddCheckBox(2, AdvColumnGrid2.Row, false, false);
      AdvColumnGrid2.AddCheckBox(3, AdvColumnGrid2.Row, false, false);
      AdvColumnGrid2.SetCheckBoxState(2,  AdvColumnGrid2.Row, AllYN);
      AdvColumnGrid2.SetCheckBoxState(3,  AdvColumnGrid2.Row, MGNYN);

      if AnsiCompareText(Trim(FieldByName('ALLDAYYN').AsString), 'Y') = 0 then
         Su_CD := '01'
      else
         Su_CD := '02';

      AdvColumnGrid2.Cells[4, AdvColumnGrid2.Row]  := IntToStr(GetSudang('K1', Su_CD)); // 기본급
      AdvColumnGrid2.Cells[5, AdvColumnGrid2.Row]  := IntToStr(GetSudang('K2', '00')); // 식대

      if AnsiCompareText(Trim(FieldByName('MGNYN').AsString), 'Y') = 0 then
         AdvColumnGrid2.Cells[6, AdvColumnGrid2.Row]  := IntToStr(GetSudang('K3', Su_CD)) // 관리반장 수당
      else
         AdvColumnGrid2.Cells[6, AdvColumnGrid2.Row]  := '0';

      AdvColumnGrid2.Cells[7, AdvColumnGrid2.Row]  := ''; // 평일근무일수
      AdvColumnGrid2.Cells[8, AdvColumnGrid2.Row]  := ''; // 주차유급일수
      AdvColumnGrid2.Cells[9, AdvColumnGrid2.Row]  := ''; // 월차유급일수

      AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row] := ''; // 기본급
      AdvColumnGrid2.Cells[11, AdvColumnGrid2.Row] := ''; // 주유급수당
      AdvColumnGrid2.Cells[12, AdvColumnGrid2.Row] := ''; // 월차수당
      AdvColumnGrid2.Cells[13, AdvColumnGrid2.Row] := ''; // 교통급식비
      AdvColumnGrid2.Cells[14, AdvColumnGrid2.Row] := ''; // 관리반장수당
      AdvColumnGrid2.Cells[15, AdvColumnGrid2.Row] := ''; // 지급내역

      AdvColumnGrid2.Cells[16, AdvColumnGrid2.Row] := ''; // 국민연금
      AdvColumnGrid2.Cells[17, AdvColumnGrid2.Row] := ''; // 건강보험
      AdvColumnGrid2.Cells[18, AdvColumnGrid2.Row] := ''; // 고용보험
      AdvColumnGrid2.Cells[19, AdvColumnGrid2.Row] := ''; // 총지급액

      AdvColumnGrid2.Cells[16, AdvColumnGrid2.Row] := IntToStr(FieldByName('NPEN_MONY').AsInteger);
      AdvColumnGrid2.Cells[17, AdvColumnGrid2.Row] := IntToStr(FieldByName('HEALTH_MONY').AsInteger);

      AdvColumnGrid2.Cells[20, AdvColumnGrid2.Row] := 'N';
      AdvColumnGrid2.Cells[21, AdvColumnGrid2.Row] := 'I';
      AdvColumnGrid2.Cells[22, AdvColumnGrid2.Row] := Trim(FieldByName('BIRTH').AsString);
   end;

end;

procedure TGA5720S.DelID(ID, Month: String);
var
  wQuery: TADOQuery;
  wRc: Integer;
begin
   if (Trim(ID) = '') or (Trim(Month) = '') then
      exit;

   try
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GADMCOS.ADOConn;
      wRc := begin_work(wQuery);

      with wQuery do
      begin
         SQL.Clear;
         SQL.Add(' DELETE FROM GAHOWRKT     ');
         SQL.Add('  WHERE ID     = :ID      ');
         SQL.Add('    AND YR_MON = :iMonth  ');

         Parameters.ParamByName('ID').Value     := ID;
         Parameters.ParamByName('iMonth').Value := Month;

         ExecSQL;

         wRc := commit_work(wQuery);
      end;
   finally
      wQuery.Close;
      wQuery.Free;
   end;
end;

function RtnIfValue(Exp: Boolean; tStr, fStr: String): String;
begin
   if Exp then
      Result := tStr
   else
      Result := fStr;
end;

procedure TGA5720S.SaveEmpList(ID, Month: String; iRow: Integer);
   function RtnBoolToStr(bExp: Boolean): String;
   begin
      Result := 'N';
      if bExp then
         Result := 'Y';
   end;

var
  AllYN, MgnYn: Boolean;
begin
   with AdoQry do
   begin
      AdvColumnGrid2.GetCheckBoxState(2, iRow, AllYN);
      AdvColumnGrid2.GetCheckBoxState(3, iRow, MgnYN);
      
      Close;
      SQL.Clear;
      Sql.Add('  IF NOT EXISTS (                                                       ');
      Sql.Add('     SELECT ID                                                          ');
      Sql.Add('       FROM GAHOWRKT                                                    ');
      Sql.Add('      WHERE ID     = ''' + Trim(ID)    + '''                            ');
      Sql.Add('        AND YR_MON = ''' + Trim(Month) + ''' )                          ');
      Sql.Add('  BEGIN                                                                 ');
      Sql.Add('     INSERT INTO GAHOWRKT (ID,                                          ');
      Sql.Add('                           YR_MON,                                      ');
      Sql.Add('                           ALLDAYYN,                                    ');   // [2,1]  := '전일';
      Sql.Add('                           MGNYN,                                       ');   // [3,1]  := '관리반장';
      Sql.Add('                           SAL_B,                                       ');   // [4,1]  := '기본급';
      Sql.Add('                           BOARD_B,                                     ');   // [5,1]  := '교통급식수당';
      Sql.Add('                           MGN_B,                                       ');   // [6,1]  := '관리반장수당';
      Sql.Add('                           NORDAYS,                                     ');   // [7,1]  := '평일근무일수';
      Sql.Add('                           WEEKDAYS,                                    ');   // [8,1]  := '주차유급일수';
      Sql.Add('                           MONDAYS,                                     ');   // [9,1]  := '월차유급일수';
      Sql.Add('                           NORSAL_ALW,                                  ');   // [10,1] := '기본급';
      Sql.Add('                           WKSAL_ALW,                                   ');   // [11,1] := '주유급수당';
      Sql.Add('                           MONSAL_ALW,                                  ');   // [12,1] := '월차수당';
      Sql.Add('                           BOARD_ALW,                                   ');   // [13,1] := '교통급식비';
      Sql.Add('                           MGN_ALW,                                     ');   // [14,1] := '관리반장수당';
      Sql.Add('                           TSPAY,                                       ');   // [15,1] := '지급내역';
      Sql.Add('                           NPEN_MONY,                                   ');   // [16,1] := '국민연금';
      Sql.Add('                           HEALTH_MONY,                                 ');   // [17,1] := '건강보험';
      Sql.Add('                           EMP_MONY,                                    ');   // [18,1] := '고용보험';
      Sql.Add('                           GTAX,                                        ');
      Sql.Add('                           JTAX,                                        ');
      Sql.Add('                           TOTPAY,                                      ');
      Sql.Add('                           EDIT_DT,                                     ');
      Sql.Add('                           EDIT_ID,                                     ');
      Sql.Add('                           APPR_YN        )                             ');
      Sql.Add('                   VALUES (''' + Trim(ID)                              + ''',  ');
      Sql.Add('                           ''' + Trim(Month)                           + ''',  ');
      Sql.Add('                           ''' + RtnBoolToStr(AllYN) + ''',  ');  //ALLDAYYN,
      Sql.Add('                           ''' + RtnBoolToStr(MgnYN) + ''',  ');  //MGNYN,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[4, iRow]),0))   + ',      ');  //SAL_B,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[5, iRow]),0))   + ',      ');  //BOARD_B,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[6, iRow]),0))   + ',      ');  //MGN_B,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[7, iRow]),0))   + ',      ');  //NORDDAYS,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[8, iRow]),0))   + ',      ');  //WEEKDAYS,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[9, iRow]),0))   + ',      ');  //MONDAYS,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[10, iRow]),0))  + ',      ');  //NORSAL_ALW,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[11, iRow]),0))  + ',      ');  //WKSAL_ALW,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[12, iRow]),0))  + ',      ');  //MONSAL_ALW,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[13, iRow]),0))  + ',      ');  //BOARD_ALW,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[14, iRow]),0))  + ',      ');  //MGN_ALW,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[15, iRow]),0))  + ',      ');  //TSPAY,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[16, iRow]),0))  + ',      ');  //NPEN_MONY,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[17, iRow]),0))  + ',      ');  //HEALTH_MONY,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[18, iRow]),0))  + ',      ');  //EMP_MONY,
      Sql.Add('                           0                                            ,      ');  //GTAX,
      Sql.Add('                           0                                            ,      ');  //JTAX,
      Sql.Add('                           ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[19, iRow]),0))  + ',      ');  //EMP_MONY,
      Sql.Add('                            CONVERT(CHAR(8),GETDATE(),112),             ');  //EDIT_DT,
      Sql.Add('                           ''' +  Trim(s_UserID) + ''',                 ');  //EDIT_ID,
      Sql.Add('                           ''N''                    )                   ');  //APPR_YN
      Sql.Add('     RETURN                                                             ');
      Sql.Add('  END                                                                   ');
      Sql.Add('  ELSE BEGIN                                                            ');
      Sql.Add('     UPDATE GAHOWRKT SET                                                ');
      Sql.Add('        ALLDAYYN   = ''' + RtnBoolToStr(AllYN) + ''', ');
      Sql.Add('        MGNYN      = ''' + RtnBoolToStr(MgnYN) + ''', ');
      Sql.Add('        SAL_B      = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[4, iRow]),0))   + ', ');
      Sql.Add('        BOARD_B    = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[5, iRow]),0))   + ', ');
      Sql.Add('        MGN_B      = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[6, iRow]),0))   + ', ');
      Sql.Add('        NORDAYS    = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[7, iRow]),0))   + ', ');
      Sql.Add('        WEEKDAYS   = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[8, iRow]),0))   + ', ');
      Sql.Add('        MONDAYS    = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[9, iRow]),0))   + ', ');
      Sql.Add('        NORSAL_ALW = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[10, iRow]),0))  + ', ');
      Sql.Add('        WKSAL_ALW  = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[11, iRow]),0))  + ', ');
      Sql.Add('        MONSAL_ALW = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[12, iRow]),0))  + ', ');
      Sql.Add('        BOARD_ALW  = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[13, iRow]),0))  + ', ');
      Sql.Add('        MGN_ALW    = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[14, iRow]),0))  + ', ');
      Sql.Add('        TSPAY      = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[15, iRow]),0))  + ', ');
      Sql.Add('        NPEN_MONY  = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[16, iRow]),0))  + ', ');
      Sql.Add('        HEALTH_MONY= ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[17, iRow]),0))  + ', ');
      Sql.Add('        EMP_MONY   = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[18, iRow]),0))  + ', ');
      Sql.Add('        TOTPAY     = ' + IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[19, iRow]),0))  + ', ');
      Sql.Add('        EDIT_DT    = CONVERT(CHAR(8),GETDATE(),112),                ');
      Sql.Add('        EDIT_ID    = ''' + Trim(s_UserID) + ''''                     );
      Sql.Add('     WHERE ID      = ''' + ID    + ''''                              );
      Sql.Add('       AND YR_MON  = ''' + Month + ''''                              );
      Sql.Add('     RETURN                                                         ');
      Sql.Add('  END                                                               ');

      Memo1.Lines.Text := Sql.text;

      Execsql;

   end;

end;

function TGA5720S.GetSudang(LAR_CD, SMA_CD: String): Integer;
var
  wQuery: TADOQuery;
begin
   Result := 0;

   try
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GADMCOS.ADOConn;

      with wQuery do
      begin
         SQL.Clear;
         SQL.Add(' SELECT ITM_MN               ');
         SQL.Add('   FROM GBPYNMMT             ');
         SQL.Add('  WHERE ITM_LAR_CD = :LAR_CD ');
         SQL.Add('    AND ITM_SMA_CD = :SMA_CD ');
         SQL.Add('    AND USE_YN = ''Y''       ');

         Parameters.ParamByName('LAR_CD').Value := LAR_CD;
         Parameters.ParamByName('SMA_CD').Value := SMA_CD;

         Open;

         Result := FieldByName('ITM_MN').AsInteger;
      end;
   finally
      wQuery.Close;
      wQuery.Free;
   end;
end;

function TGA5720S.CanEdit(ID: String): Boolean;
begin
   Result := True;

   with AdoQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add('SELECT ID, APPR_YN      ');
      Sql.Add('  FROM GAHOWRKT         ');
      Sql.Add(' WHERE ID     = :ID     ');
      Sql.Add('   AND YR_MON = :YR_MON ');

      Parameters.ParamByName('ID').Value     := ID;
      Parameters.ParamByName('YR_MON').Value := fWorkMM;

      Open;

      if RecordCount < 1 then exit;

      if Trim(FieldByName('APPR_YN').AsString) = 'Y' then
         Result := False;

   end;

end;

procedure TGA5720S.CalcAmt;
begin
// 기본사항
//   AdvColumnGrid2.Cells[4, AdvColumnGrid2.Row] // 기본급
//   AdvColumnGrid2.Cells[5, AdvColumnGrid2.Row] // 식대
//   AdvColumnGrid2.Cells[6, AdvColumnGrid2.Row] // 관리부장

// 근무사항
//   AdvColumnGrid2.Cells[7, AdvColumnGrid2.Row] // 평일근무
//   AdvColumnGrid2.Cells[8, AdvColumnGrid2.Row] // 주차유급
//   AdvColumnGrid2.Cells[9, AdvColumnGrid2.Row] // 월차유급

// 지급내역
   AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row] := IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[4, AdvColumnGrid2.Row]),0) *
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[7, AdvColumnGrid2.Row]),0));  // 기본급: 기본급 + 일수
   AdvColumnGrid2.Cells[11, AdvColumnGrid2.Row] := IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[4, AdvColumnGrid2.Row]),0) *
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[8, AdvColumnGrid2.Row]),0));  // 주유급수당: 기본급 * 주차유급일수
   AdvColumnGrid2.Cells[12, AdvColumnGrid2.Row] := IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[4, AdvColumnGrid2.Row]),0) *
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[9, AdvColumnGrid2.Row]),0));  // 월차수당: 기본급 * 월차유급일수

   AdvColumnGrid2.Cells[13, AdvColumnGrid2.Row] := IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[5, AdvColumnGrid2.Row]),0) *
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[7, AdvColumnGrid2.Row]),0));  // 교통수당: 교통수당 + 평일근무일수

   AdvColumnGrid2.Cells[14, AdvColumnGrid2.Row] := IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[6, AdvColumnGrid2.Row]),0) *
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[7, AdvColumnGrid2.Row]),0));  // 관리반장: 관리반장수당 + 평일근무일수
   // 합계
   AdvColumnGrid2.Cells[15, AdvColumnGrid2.Row] := IntToStr(StrToIntDef(Trim(AdvColumnGrid2.Cells[10, AdvColumnGrid2.Row]),0) +
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[11, AdvColumnGrid2.Row]),0) +
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[12, AdvColumnGrid2.Row]),0) +
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[13, AdvColumnGrid2.Row]),0) +
                                                            StrToIntDef(Trim(AdvColumnGrid2.Cells[14, AdvColumnGrid2.Row]),0) );

// 고용보험
//   Birth: '45-07-01' > Birth
   if Trim(AdvColumnGrid2.Cells[22, AdvColumnGrid2.Row]) >= CBIRTH then
      AdvColumnGrid2.Cells[18, AdvColumnGrid2.Row] := IntToStr(Trunc((StrToIntDef(Trim(AdvColumnGrid2.Cells[15, AdvColumnGrid2.Row]),0) * 0.007) * 0.1) * 10)
   else
      AdvColumnGrid2.Cells[18, AdvColumnGrid2.Row] := '0';

// 총지급액 : 지급내역 + 보험내역
   AdvColumnGrid2.Cells[19, AdvColumnGrid2.Row] := IntToStr( StrToIntDef(Trim(AdvColumnGrid2.Cells[15, AdvColumnGrid2.Row]),0) +
                                                             StrToIntDef(Trim(AdvColumnGrid2.Cells[16, AdvColumnGrid2.Row]),0) +
                                                             StrToIntDef(Trim(AdvColumnGrid2.Cells[17, AdvColumnGrid2.Row]),0) +
                                                             StrToIntDef(Trim(AdvColumnGrid2.Cells[18, AdvColumnGrid2.Row]),0) );


//   AdvColumnGrid2.Cells[16, AdvColumnGrid2.Row]  // 국민연금
//   AdvColumnGrid2.Cells[17, AdvColumnGrid2.Row]  // 건강보험
//   AdvColumnGrid2.Cells[18, AdvColumnGrid2.Row]  // 고용보험


end;


procedure TGA5720S.bbt_AddClick(Sender: TObject);
const
  TMPLEN = 7;
var
  ID, dtMM: String;
begin
   if Trim(AdvColumnGrid3.Cells[0, AdvColumnGrid3.Row]) = '' then
      exit;

   ID   := Trim(AdvColumnGrid3.Cells[0, AdvColumnGrid3.Row]);
   dtMM := fWorkMM;

   if IsExist(ID, dtMM) then
   begin
      MessageDlg('해당월에 추가하시고자 하는 사원 정보가 존재합니다. 확인하시기 바랍니다',
                 mtInformation, [mbOK], 0);
      exit;
   end;

   AddID(ID);
end;

procedure TGA5720S.bbt_SaveClick(Sender: TObject);
var
  i: Integer;
  iSavedCnt: Integer;
begin
   if not CanEdit(Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row])) then
   begin
      MessageDlg('결재 완료된 항목은 수정할 수 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;


   iSavedCnt := 0;
   for i:=0 to AdvColumnGrid2.RowCount-2 do
   begin
      if Trim(AdvColumnGrid2.Cells[0, i+2]) = ''  then Continue;
      if (AnsiCompareText(Trim(AdvColumnGrid2.Cells[20, i+2]), 'Y') <> 0) and
         (Trim(AdvColumnGrid2.Cells[21, i+2]) <> '') then
      begin
         SaveEmpList(Trim(AdvColumnGrid2.Cells[0, i+2]),
                     fWorkMM,
                     AdvColumnGrid2.Row);

         Inc(iSavedCnt);
      end;
   end;
   if iSavedCnt > 0 then
   begin
      MessageDlg(IntToStr(iSavedCnt) + '건의 데이터가 저장 되었습니다.', mtInformation, [mbOK], 0);
      bbt_findClick(nil);
   end;
end;

procedure TGA5720S.bbt_delClick(Sender: TObject);
begin
   if Trim(advColumnGrid2.Cells[0, AdvColumnGrid2.Row]) = '' then exit;

   if MessageDlg(Format('해당월(%s)에 %s(%s)사원 정보를 삭제하시겠습니까?', [fWorkMM,
                                                                             advColumnGrid2.Cells[1, AdvColumnGrid2.Row],
                                                                             advColumnGrid2.Cells[0, AdvColumnGrid2.Row]]),
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   if not CanEdit(Trim(advColumnGrid2.Cells[0, AdvColumnGrid2.Row])) then
   begin
      MessageDlg('결재 완료된 항목은 삭제할 수 없습니다.', mtInformation, [mbOk], 0);
      exit;
   end;


   if AnsiCompareText(Trim(advColumnGrid2.Cells[10, AdvColumnGrid2.Row]), 'I') = 0 then
   begin
      if AdvColumnGrid2.Row = 1 then
         advColumnGrid2.ClearRows(AdvColumnGrid2.Row, 1)
      else
         advColumnGrid2.RemoveRows(AdvColumnGrid2.Row, 1);
   end
   else begin
      DelID(Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]), fWorkMM);
      MessageDlg('삭제되었습니다.', mtInformation, [mbOk], 0);
      bbt_findClick(nil);
   end;

end;

procedure TGA5720S.bbt_findClick(Sender: TObject);
begin
   DispDestEmp;
end;

procedure TGA5720S.AdvColumnGrid2CellsChanged(Sender: TObject; R: TRect);
begin
   if Trim(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]) = ''  then exit;
   if AnsiCompareText(Trim(AdvColumnGrid2.Cells[21, AdvColumnGrid2.Row]), 'I') <> 0 then
      AdvColumnGrid2.Cells[21, AdvColumnGrid2.Row] := 'U';
end;

procedure TGA5720S.AdvColumnGrid3DblClick(Sender: TObject);
begin
   if (Sender as TAdvColumnGrid).Row <= 0 then exit;
   if Trim((Sender as TAdvColumnGrid).Cells[0, (Sender as TAdvColumnGrid).Row]) = '' then exit;
   bbt_AddClick(nil);
end;

procedure TGA5720S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5720S.AdvColumnGrid2CheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
var
  Su_CD: String;
  IsMgn, IsAllDay: Boolean;
begin
   if ACol = 2 then
   begin
      if State then
         Su_CD := '01'
      else
         Su_CD := '02';

     // 기본급
      AdvColumnGrid2.Cells[4, ARow]  := IntToStr(GetSudang('K1', Su_CD)); // 기본급

      AdvColumnGrid2.GetCheckBoxState(3, ARow, IsMgn);
      if IsMgn then
         AdvColumnGrid2.Cells[6, ARow]  := IntToStr(GetSudang('K3', Su_CD)) // 관리반장수당
      else
         AdvColumnGrid2.Cells[6, ARow]  := '0';
   end;

   if ACol = 3 then
   begin
      AdvColumnGrid2.GetCheckBoxState(3, ARow, IsMgn);
      if not IsMgn then
      begin
         AdvColumnGrid2.Cells[6, ARow]  := '0';
         exit;
      end;

      AdvColumnGrid2.GetCheckBoxState(2, ARow, IsAllDay);

      if IsAllDay then
         Su_CD := '01'
      else
         Su_CD := '02';

      // 관리반장 수당
      AdvColumnGrid2.Cells[6, ARow]  := IntToStr(GetSudang('K3', Su_CD)); // 기본급
   end;

   CalcAmt;

   if AnsiCompareText(Trim(AdvColumnGrid2.Cells[21, AdvColumnGrid2.Row]), 'I') <> 0 then
      AdvColumnGrid2.Cells[21, AdvColumnGrid2.Row] := 'U';
end;

procedure TGA5720S.AdvColumnGrid2EditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
   if not(ACol in [4..9]) then exit;

   CalcAmt;
end;

procedure TGA5720S.dt_YearChange(Sender: TObject);
begin
   fWorkMM := dt_Year.Text + FormatFloat('00', StrToIntDef(Trim(dt_Month.Text),0));
   DispDestEmp;
end;

procedure TGA5720S.bbt_closeClick(Sender: TObject);
begin
 Close;
end;

end.
