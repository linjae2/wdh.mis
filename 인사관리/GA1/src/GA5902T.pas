unit GA5902T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RzTabs, StdCtrls, AdvCombo, ColCombo, Spin, RzPanel,
  GradRoundBtn, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls, ComCtrls, DB,
  ADODB, Gauges, AdvObj;

type
  TGA5902S = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    RzPageControl1: TRzPageControl;
    TabSheet1: TRzTabSheet;
    TabSheet2: TRzTabSheet;
    AdvColumnGrid1: TAdvColumnGrid;
    AdvColumnGrid2: TAdvColumnGrid;
    Panel4: TPanel;
    Label1: TLabel;
    GradRoundBtn11: TGradRoundBtn;
    GradRoundBtn12: TGradRoundBtn;
    GradRoundBtn13: TGradRoundBtn;
    GradRoundBtn14: TGradRoundBtn;
    GradRoundBtn15: TGradRoundBtn;
    GradRoundBtn16: TGradRoundBtn;
    GradRoundBtn17: TGradRoundBtn;
    RzPanel5: TRzPanel;
    spYear2: TSpinEdit;
    ccbDeptCd: TColumnComboBox;
    RzPanel6: TRzPanel;
    RzPanel7: TRzPanel;
    ccbJobTypeCd: TColumnComboBox;
    AllDelete: TCheckBox;
    Panel3: TPanel;
    Label2: TLabel;
    GradRoundBtn3: TGradRoundBtn;
    GradRoundBtn4: TGradRoundBtn;
    GradRoundBtn5: TGradRoundBtn;
    GradRoundBtn6: TGradRoundBtn;
    GradRoundBtn7: TGradRoundBtn;
    GradRoundBtn8: TGradRoundBtn;
    RzPanel1: TRzPanel;
    spYear1: TSpinEdit;
    Memo1: TMemo;
    Temp_Query: TADOQuery;
    Panel2: TPanel;
    Gauge1: TGauge;
    Panel5: TPanel;
    Label10: TLabel;
    Label12: TLabel;
    Animate1: TAnimate;
    CDSet2: TADOQuery;
    SaveDialog1: TSaveDialog;
    RzPanel2: TRzPanel;
    ed_ID: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure GradRoundBtn3Click(Sender: TObject);
    procedure GradRoundBtn7Click(Sender: TObject);
    procedure GradRoundBtn5Click(Sender: TObject);
    procedure GradRoundBtn4Click(Sender: TObject);
    procedure GradRoundBtn8Click(Sender: TObject);
    procedure GradRoundBtn15Click(Sender: TObject);
    procedure GradRoundBtn16Click(Sender: TObject);
    procedure GradRoundBtn12Click(Sender: TObject);
    procedure GradRoundBtn13Click(Sender: TObject);
    procedure GradRoundBtn11Click(Sender: TObject);
    procedure AdvColumnGrid2CanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure AdvColumnGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure AdvColumnGrid2EditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure GradRoundBtn17Click(Sender: TObject);
    procedure GradRoundBtn18Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitContorl;
    procedure InitGrid(aGrid: TAdvColumnGrid);

    procedure InitcbDept(accbDeptCD: TColumnComboBox; aQry: TAdoQuery);
    procedure InitJobType(accbJobTypeCD: TColumnComboBox; aQry: TAdoQuery);

    procedure SetBaseDays(aQry: TAdoQuery);
    procedure DispBaseDays(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure ChangeGrid_Update(sValue: string; sGrid: TAdvColumnGrid);

    procedure AllDelete_DataSet_Procedure;
    function  GetWorkYearCnt_YYYYMM(Year, sgubn, rgubn, sIndte: string): Integer;

    function  GetUseYearCnt_YYYYMM(Year, ID: String): Integer;

    function  Insert_DataSet_Procedure(ID  ,
                                       CVAC,       //보존
                                       MVAC,       //누진
                                       YRVAC_OCCR, //연차
                                       UVAC,       //사용
                                       YRVAC_PYDY, //지급
                                       JANGJAE_OCCR: string): Integer;     //장기재직휴가 2025.12.05


    function IsExist(ID, Year: String): Boolean;
    procedure DeleteData(ID, Year: String);
    function  CalcHoliDay(HospiDte: String): Integer;
  public
    { Public declarations }
  end;

var
  GA5902S: TGA5902S;

const
    DeFault_YearValue = 10;
    DeFault_MonthValue = 15;


implementation

uses
    GA0800T, GA8310B, GADMCOT,  DateUtils,  mUtils,  Math    ;


{$R *.dfm}

procedure TGA5902S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5902S := nil;
   Action  := caFree;
end;

procedure TGA5902S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
       Memo1.Visible := not Memo1.Visible;
    end;
end;

procedure TGA5902S.FormShow(Sender: TObject);
begin
   InitContorl;
end;

procedure TGA5902S.InitGrid(aGrid: TAdvColumnGrid);
begin
   if aGrid.RowCount = 1 then
     begin
     aGrid.RowCount :=2;
     end;

   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := aGrid.FixedRows + 1;
end;

procedure TGA5902S.InitContorl;
begin
   GADMCOS.CDSet_Sysdate.Active := True;
   spYear1.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value;
   spYear2.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value;

   AdvColumnGrid1.MergeCells(2,0,2,1);

   InitcbDept(ccbDeptCd, Temp_Query);
   InitJobType(ccbJobTypeCd, Temp_Query);

   RzPageControl1.ActivePageIndex := 0;
   InitGrid(AdvColumnGrid1);
   InitGrid(AdvColumnGrid2);
end;

procedure TGA5902S.InitcbDept(accbDeptCD: TColumnComboBox; aQry: TAdoQuery);
begin
   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   with aQry do
   begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM           ');
      Sql.Add('    FROM CCDEPART                   ');
      Sql.Add('   WHERE GA_YN IS NOT NULL          ');
      Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1  ');
      Open;

      accbDeptCD.ComboItems.Clear;
      First;

      with accbDeptCD.ComboItems.Add do
      begin
         Strings.Add('전체부서');
         Strings.Add('00');
      end;

      while not Eof do
      begin
         with accbDeptCD.ComboItems.Add do
         begin
            Strings.Add(FieldByName('DEPT_NM').AsString);
            Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
      end;
   end;
   accbDeptCD.ItemIndex := 0;
end;

procedure TGA5902S.InitJobType(accbJobTypeCD: TColumnComboBox;  aQry: TAdoQuery);
var
  tmpStr: String;
begin
   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   with aQry do
   begin
      Sql.Clear;
      Sql.Add('  SELECT CCD, CODNAME                                                               ');
      Sql.Add('    FROM CCCODEST                                                                   ');
      Sql.Add('   WHERE CODEGUBN  = ''005''                                                        ');
      Sql.Add('     AND CCD NOT IN (''61'',''62'',''63'',''64'',''01'',''02'',''03'',''04'',''Z13'')');
      Sql.Add('     AND YN    = ''Y''                                                              ');
      Open;

      accbJobTypeCD.ComboItems.Clear;
      First;

      with accbJobTypeCD.ComboItems.Add do
      begin
         Strings.Add('전체부서');
         Strings.Add('00');
      end;

      while not Eof do
      begin
         with accbJobTypeCD.ComboItems.Add do
         begin
            Strings.Add(FieldByName('CODNAME').AsString);
            Strings.Add(FieldByName('CCD').AsString);
         end;
         Next;
      end;
   end;
   accbJobTypeCD.ItemIndex := 0;
end;

procedure TGA5902S.SetBaseDays(aQry: TAdoQuery);
var
    sYear: string;
begin
    InitGrid(AdvColumnGrid1);

    sYear := spYear1.Text;

    with aQry do
    begin
       Sql.Clear;
       Sql.Add('SELECT * FROM GAWORKDAY ');
       Sql.Add('WHERE WORK_GUBN = ''Y'' ');
       Sql.Add('  AND WORK_YEAR = ' + QuotedStr(sYear) + ' ');
       Open;
    end;
end;

procedure TGA5902S.DispBaseDays(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   with aQry do
   begin
      aGrid.RowCount := aQry.RecordCount + 1;

      First;
      for i:=0 to aQry.RecordCount-1 do
      begin
         with aGrid do
         begin
            Cells[1, i+1] := FieldByName('YEAR').AsString;
            Cells[2, i+1] := InsertBar(FieldByName('INDTE1').AsString);
            Cells[3, i+1] := InsertBar(FieldByName('INDTE2').AsString);
            Cells[4, i+1] := FieldByName('YEAR_CNT').AsString;
            Cells[5, i+1] := FieldByName('COMMANT').AsString;
         end;
         Next;
      end;
   end;
end;

procedure TGA5902S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5902S.GradRoundBtn3Click(Sender: TObject);
begin
   if RzPageControl1.TabIndex = 0 then
   begin
      InitGrid(AdvColumnGrid1);
      SetBaseDays(Temp_Query);
      DispBaseDays(Temp_Query, AdvColumnGrid1);
   end;

end;

procedure TGA5902S.GradRoundBtn7Click(Sender: TObject);
var
  nRow: Integer;
begin
   if Trim(AdvColumnGrid1.Cells[1, AdvColumnGrid1.RowCount-1]) = '' then
   begin
      AdvColumnGrid1.Cells[1, AdvColumnGrid1.RowCount-1] := '1';
      AdvColumnGrid1.Row := 1;
      AdvColumnGrid1.Col := 2;
      exit;
   end;

   if (Trim(AdvColumnGrid1.Cells[2, AdvColumnGrid1.RowCount-1]) = '') or
      (Trim(AdvColumnGrid1.Cells[2, AdvColumnGrid1.RowCount-1]) = '--') then
   begin
      AdvColumnGrid1.Row := AdvColumnGrid1.RowCount-1;
      AdvColumnGrid1.Col := 2;
      exit;
   end;

   AdvColumnGrid1.AddRow;
   nRow := AdvColumnGrid1.RowCount;
   AdvColumnGrid1.Cells[1, nRow - 1] := IntToStr(StrToIntDef(AdvColumnGrid1.Cells[1, nRow - 2], 0) + 1);
   AdvColumnGrid1.SelectRange(2, 2, nRow - 1, nRow - 1);
end;

procedure TGA5902S.GradRoundBtn5Click(Sender: TObject);
begin
   if MessageDlg('현재 선택된 자료를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      if AdvColumnGrid1.Row = 1 then
         AdvColumnGrid1.ClearRows(AdvColumnGrid1.Row, 1)
      else
         AdvColumnGrid1.RemoveRows(AdvColumnGrid1.Row, 1);
   end;
end;

procedure TGA5902S.GradRoundBtn4Click(Sender: TObject);
var
    nValue: string;
begin
   if MessageDlg('현재 선택된 자료를 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      nValue := 'Y';
      ChangeGrid_Update(nValue, AdvColumnGrid1);
   end;
end;

procedure TGA5902S.ChangeGrid_Update(sValue: string; sGrid: TAdvColumnGrid);
var
  nRow, StartRow: Integer;
  sYear: string;
begin
   StartRow := 1;
   sYear    := spYear1.Text;

   with Temp_Query do
   begin
      Sql.Clear;
      Sql.Add('DELETE FROM GAWORKDAY ');
      Sql.Add(' WHERE WORK_GUBN = ' + QuotedStr(sValue) + ' ');
      Sql.Add('   AND WORK_YEAR  = ' + QuotedStr(sYear) + ' ');
      ExecSql;
   end;

   for nRow := StartRow to sGrid.RowCount - 1 do
   begin
       with Temp_Query do
       begin
           Sql.Clear;
           Sql.Add(' INSERT INTO GAWORKDAY (  WORK_GUBN ');
           Sql.Add('                         ,WORK_YEAR ');
           Sql.Add('                         ,YEAR      ');
           Sql.Add('                         ,INDTE1    ');
           Sql.Add('                         ,INDTE2    ');
           Sql.Add('                         ,YEAR_CNT  ');
           Sql.Add('                         ,COMMANT ) ');
           Sql.Add(' VALUES                (  :WORK_GUBN ');
           Sql.Add('                         ,:WORK_YEAR ');
           Sql.Add('                         ,:YEAR      ');
           Sql.Add('                         ,:INDTE1    ');
           Sql.Add('                         ,:INDTE2    ');
           Sql.Add('                         ,:YEAR_CNT  ');
           Sql.Add('                         ,:COMMANT ) ');
           Parameters.ParamByName('WORK_GUBN').Value := sValue;
           Parameters.ParamByName('WORK_YEAR').Value := sYear;
           Parameters.ParamByName('YEAR').Value      := StrToIntDef(sGrid.Cells[1, nRow], 1);
           Parameters.ParamByName('INDTE1').Value    := DeleteBar(sGrid.Cells[2, nRow]);
           Parameters.ParamByName('INDTE2').Value    := DeleteBar(sGrid.Cells[3, nRow]);
           if sValue = 'Y' then
           begin
               Parameters.ParamByName('COMMANT').Value  := sGrid.Cells[5, nRow];
               Parameters.ParamByName('YEAR_CNT').Value := StrToIntDef(sGrid.Cells[4, nRow], 0);
           end
           else
           begin
               Parameters.ParamByName('COMMANT').Value  := '';
               Parameters.ParamByName('YEAR_CNT').Value := StrToIntDef(sGrid.Cells[7, nRow], 0);
           end;
           ExecSql;
       end;
   end;
end;

procedure TGA5902S.GradRoundBtn8Click(Sender: TObject);
const
  B_YR_CNT = 10;
var
  nRow, nYear: Integer;
begin
   InitGrid(AdvColumnGrid1);
   nYear := spYear1.Value;

   AdvColumnGrid1.RowCount := B_YR_CNT + 1;

   for nRow := 2 to 15 do
   begin
      AdvColumnGrid1.Cells[1, nRow-1] := IntToStr(nRow-1);
      AdvColumnGrid1.Cells[2, nRow-1] := IntToStr(nYear - nRow) + '-01-01';
      AdvColumnGrid1.Cells[3, nRow-1] := IntToStr(nYear - (nRow - 1)) + '-01-01';
      AdvColumnGrid1.Cells[4, nRow-1] := IntToStr(CalcHoliDay(DeleteBar(Trim(AdvColumnGrid1.Cells[2, nRow-1]))));
//      AdvColumnGrid1.Cells[4, nRow] := '15';'
//      AdvColumnGrid1.Cells[5, nRow + 1] := IntToStr(DeFault_YearValue + (nRow - 1));
//      AdvColumnGrid1.Cells[6, nRow + 1] := IntToStr(DeFault_YearValue + (nRow - 1) + 12);
   end;
end;

procedure TGA5902S.GradRoundBtn15Click(Sender: TObject);
var
  s_Deptcd, s_jobtypecd: string;
  nRow: Integer;
begin
   InitGrid(AdvColumnGrid2);

   s_Deptcd    := ccbDeptCd.ColumnItems[ccbDeptCd.ItemIndex, 1];
   s_jobtypecd := ccbJobTypeCd.ColumnItems[ccbJobTypeCd.itemIndex, 1];


   with Temp_Query do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                          ');
      Sql.Add('        A.NM,                                                          ');
      Sql.Add('        DEPT_NAME,                                                     ');
      Sql.Add('        A.IN_DTE                                                       ');
      Sql.Add('   FROM GAINSAMT A,                                                    ');
      Sql.Add('        GAINSAMT_VIEW B,                                               ');
      Sql.Add('        GBSALBCT C                                                     ');
      Sql.Add(' WHERE 1   =  1                                                        ');
      Sql.Add('   AND A.ID = B.ID                                                     ');
      Sql.Add('   AND A.ID = C.ID                                                     ');
      Sql.Add('   AND RTRIM(A.RET_DTE) IS NULL                                        ');
      Sql.Add('   AND LEN(A.ID) = 7                                                   ');
      Sql.Add('   AND A.JOBTYPE_CD IN (SELECT CCD                                     ');
      Sql.Add('                        FROM CCCODEST                                  ');
      Sql.Add('                       WHERE CODEGUBN = ''005''                        ');
      Sql.Add('                         AND CCD NOT IN (''61'',''62'',''63'',''64'')  ');//단시간I(마취과의사),단시간II(아르바이트),임시직,희망근로
      Sql.Add('                         AND YN = ''Y'')                               ');
     //2013.10.07 서울대 파견자는 연차생성에서 제외한다-start
      Sql.Add('   AND  substring(isnull(C.OLD_ID,''N''),1,1) <> ''D''                 ');
      Sql.Add('   AND  A.JOBTYPE_CD  <> ''01''                                        ');
     //2013.10.07 서울대 파견자는 연차생성에서 제외한다-end
      if trim(ed_ID.Text) <> '' then
      begin
      Sql.Add('   AND  ((A.ID ='''+ trim(ed_ID.Text)+''' ) OR                          ');
      Sql.Add('         (A.NM ='''+ trim(ed_ID.Text)+''' ) )                           ');
      end;

      if ccbDeptCd.ItemIndex > 0 then
      begin
          if Trim(s_Deptcd) <> '' then
          begin
              Sql.Add('  AND A.DEPT_CD = ' + QuotedStr(s_Deptcd) + ' ');
          end;
      end;
      if ccbJobTypeCd.ItemIndex > 0 then
      begin
          if s_jobtypecd <> '' then
          Sql.Add('  AND C.JOBTYPE_CD = ' + QuotedStr(s_jobtypecd) + ' ');
      end;

      Sql.Add(' ORDER BY A.ID, A.IN_DTE ');
      Open;
      if RecordCount > 0 then
      begin
         nRow := 1;
         First;
         while not Eof do
         begin
            with AdvColumnGrid2 do
            begin
               Cells[0, nRow]  := IntToStr(nRow);
               Cells[1, nRow]  := FieldByName('ID').AsString;
               Cells[2, nRow]  := FieldByName('NM').AsString;
               Cells[3, nRow]  := FormatDateTime('YYYY-MM-DD', StrToDate2(Trim(FieldByName('IN_DTE').AsString))); // 입사일
               Cells[4, nRow]  := FieldByName('DEPT_NAME').AsString;            // 근무부서
               Cells[5, nRow]  := '0';                                          // 보존일수
               Cells[6, nRow]  := '0';                                          // 누진일수
               Cells[7, nRow]  := '0';                                          // 연차일수
               Cells[8, nRow]  := '0';                                          // 연차합계
               Cells[9, nRow]  := '0';                                          // 사용일수
               Cells[10, nRow] := '0';                                          // 지급일수
               Cells[11, nRow] := '0';
            end;
            Inc(nRow);
            AdvColumnGrid2.RowCount := nRow;
            Next;
         end;
      end;
   end;
end;

procedure TGA5902S.GradRoundBtn16Click(Sender: TObject);
var
  nRow, nCnt: Integer;
  CurDte, Indte: string;
  nTemp1, nTemp2, nWorkYear, nJangjae: integer;
  nTemp4: Double;
begin
    if MessageDlg(spYear2.Text + '년도에 해당하는 년월차 작업을 하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
       Exit;

    if AdvColumnGrid2.RowCount > 1 then
    begin
       Panel2.Visible  := True;
       Animate1.Active := True;
       Label12.Caption := '연월차 계산 중입니다.!!!';
       Gauge1.Visible  := True;
       Gauge1.Progress := 0;
       Gauge1.MaxValue := AdvColumnGrid2.RowCount - 1;

       if AllDelete.Checked then
          AllDelete_DataSet_Procedure;

       for nRow := 1 to AdvColumnGrid2.RowCount - 1 do
       begin
          if Trim(AdvColumnGrid2.Cells[2, nRow]) <> '' then
          begin
             with AdvColumnGrid2 do
             begin// 누진일수, 연차일수, 연차합계, 사용일수, 지급일수
                Cells[5, nRow]  := '0';  // 보존일수
                Cells[6, nRow]  := '0';  // 누진일수
                Cells[7, nRow]  := IntToStr(GetWorkYearCnt_YYYYMM(spYear2.Text,'Y','Y',DeleteBar(AdvColumnGrid2.Cells[3,nRow])));

                if StrToIntDef(Trim(Cells[7, nRow]),0) = 0 then
                   Cells[7, nRow] := IntToStr(CalcHoliDay(DeleteBar(Trim(Cells[3, nRow]))));

                Cells[8, nRow]  := IntToStr(StrToInt(Cells[5, nRow]) + StrToInt(Cells[6, nRow]) + StrToInt(Cells[7, nRow]));
                Cells[9, nRow]  := IntToStr(GetUseYearCnt_YYYYMM(spYear2.Text, Cells[1, nRow]));   // 사용일수
                Cells[10, nRow] := IntToStr(StrToIntDef(Cells[8, nRow],0) - StrToIntDef(Cells[9, nRow],0));   // 지급일수
               // ShowMessage((DeleteBar2(Trim(Cells[3, nRow]))));
                //ShowMessage((DeleteBar2(Trim(spYear2.Text))));
                nJangjae := StrToInt(DeleteBar2(Trim(spYear2.Text)))- StrToInt(DeleteBar2(Trim(Cells[3, nRow])));     //   장기재직휴가 2025.12.05
                if (nJangjae >= 10) and (nJangjae < 15) then
                     Cells[11, nRow] := '2'
                else if (nJangjae >= 15) and (nJangjae < 19) then
                     Cells[11, nRow] := '3'
                else if (nJangjae >= 19) and (nJangjae < 25) then
                     Cells[11, nRow] := '3'
                else if (nJangjae >= 25) then
                     Cells[11, nRow] := '4'
                else
                     Cells[11, nRow] := '0';
                //Cells[11, nRow] := IntToStr(StrToInt(DeleteBar2(Trim(spYear2.Text)))- StrToInt(DeleteBar2(Trim(Cells[3, nRow]))));

                // 연차일수 7
                // 연차합계 8
                // 사용일수 9
                // 지급일수 10
             end;
          end;
          Gauge1.Progress := Gauge1.Progress + 1;
          Application.ProcessMessages;
          Panel2.Refresh;
       end;
       Panel2.Visible := False;
       Animate1.Active := False;
       ShowMessage('완료하였습니다.');
    end;
end;

//-------------------------------------------------------------------------------//
//   Year : 연월차 연차(B/Y)  sGubn :연차보전/연차일수 구분
//   rgubn : 누진(N)/연차(Y)/보전(B)일수 구분  sIndte : 입사일자
//-------------------------------------------------------------------------------//

function TGA5902S.GetWorkYearCnt_YYYYMM(Year, sgubn, rgubn, sIndte: string): Integer;
var
   iResult: Integer;
   sDate:   string;
   MaxDte:  String;
begin
   try
      iResult := 0;
      with Temp_Query do
      begin
         Sql.Clear;
         Sql.Add('SELECT ISNULL(MIN(INDTE1),''19990101'') MINDATE, ');
         Sql.Add('       MAX(INDTE2)                      MAXDATE  ');
         Sql.Add('  FROM GAWORKDAY                                 ');
         Sql.Add(' WHERE WORK_GUBN  =  ' + QuotedStr(sgubn) + '    ');
         Sql.Add('   AND WORK_YEAR  =  ' + QuotedStr(Year)  + '    ');
         Open;

         sDate  := FieldByName('MINDATE').AsString;
         MaxDte := FieldByName('MAXDATE').AsString;

         if sIndte <= MaxDte then
         begin
            if sDate < sIndte then
            begin
               Sql.Clear;
               Sql.Add('SELECT * FROM  GAWORKDAY                                            ');
               Sql.Add(' WHERE WORK_GUBN  =   ' + QuotedStr(sgubn)  + '                     ');
               Sql.Add('   AND WORK_YEAR  =   ' + QuotedStr(Year)   + '                     ');
               Sql.ADD('   AND INDTE1     = ( SELECT MIN(INDTE1)                            ');
               Sql.ADD('                        FROM GAWORKDAY                              ');
               Sql.ADD('                       WHERE WORK_GUBN = ' + QuotedStr(sgubn)  + '  ');
               Sql.ADD('                         AND WORK_YEAR = ' + QuotedStr(Year)   + '  ');
               Sql.ADD('                         AND INDTE2    > ' + QuotedStr(sIndte) + ')');
               Memo1.Lines.Add(Temp_Query.SQL.Text);
               Open;
            end
            else
            begin
               Sql.Clear;
               Sql.Add('SELECT * FROM  GAWORKDAY                     ');
               Sql.Add(' WHERE WORK_GUBN  = ' + QuotedStr(sgubn) + ' ');
               Sql.Add('   AND WORK_YEAR  = ' + QuotedStr(Year)  + ' ');
               Sql.ADD('   AND INDTE1     = ' + QuotedStr(sDate) + ' ');
               Open;
            end;

            if RecordCount > 0 then
            begin
               if rgubn = 'N' then       // 누진(N)/보전(B)/연차(Y)
                  iResult := StrToIntDef(FieldByName('WORK_BFMM').AsString,0)
               else if rgubn = 'B' then
                  iResult := StrToIntDef(FieldByName('WORK_BFYY').AsString,0)
               else if rgubn = 'Y' then
                  iResult := StrToIntDef(FieldByName('YEAR_CNT').AsString,0);
            end;
         end;
      end;
   except on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   Result := iResult;
end;

function TGA5902S.GetUseYearCnt_YYYYMM(Year, ID: String): Integer;
begin
   try
      Result := 0;
      with Temp_Query do
      begin
         Sql.Clear;
         Sql.Add('SELECT ID,                                            ');
         Sql.Add('       CLS_CD,                                        ');
         Sql.Add('       SUM(DTE_CNT) CNT                               ');
         Sql.Add('  FROM GAWRKSAT                                       ');
         Sql.Add(' WHERE SUBSTRING(SDTE,1,4)  = ' + QuotedStr(Year) + ' ');
         Sql.Add('   AND CLS_CD IN (''04'', ''08'')                     ');
         Sql.Add('   AND ID = ' + QuotedStr(ID) +   '                   ');
         Sql.Add(' GROUP BY ID                                          ');
         Open;

         if Temp_Query.RecordCount > 0 then
            Result := FieldByName('CNT').AsInteger;
      end;
   except on E: Exception do
      begin
         Result := -1;
      end;
   end;
end;

function TGA5902S.IsExist(ID, Year: String): Boolean;
begin
   Result := False;

   with Temp_Query do
   begin
      Sql.Clear;
      Sql.Add('SELECT ID          ');
      Sql.Add('  FROM GAPWKSTT    ');
      Sql.Add(' WHERE ID = :ID    ');
      Sql.Add('   AND YR = :YR    ');

      Parameters.ParamByName('ID').Value := ID;
      Parameters.ParamByName('YR').Value := Year;

      Open;

      Result := RecordCount > 0;
   end;
end;

procedure TGA5902S.DeleteData(ID, Year: String);
begin
   with Temp_Query do
   begin
      Sql.Clear;
      Sql.Add('DELETE             ');
      Sql.Add('  FROM GAPWKSTT    ');
      Sql.Add(' WHERE ID = :ID    ');
      Sql.Add('   AND YR = :YR    ');

      Parameters.ParamByName('ID').Value := ID;
      Parameters.ParamByName('YR').Value := Year;

      ExecSQL;
   end;
end;

function TGA5902S.CalcHoliDay(HospiDte: String): Integer;
const
  M_H_CDAY = 25;
  M_CNT    = 12;
var
  InDte,
  NDte,
  tmpDte: TDate;
  HCDays: Integer;
  MM, YY: Integer;
begin
   Result := 0;

   YY     := 0;
   HCDays := 0;
   InDte := StrToDate2(HospiDte);

   if spYear1.Value = YearOf(InDte) then
      exit;

   GADMCOS.CDSet_Sysdate.Active := True;
   NDte := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

   tmpDte := StrToDate2(Trim(spYear1.Text)+'0131');

   if InDte <= IncYear(tmpDte, -1) then
   begin
      HCDays := 15;   // 1년만근시 지급일

      tmpDte := IncYear(tmpDte, -3);

      if YearOf(InDte) <= YearOf(tmpDte) then  // 근무년수가 3년이상인 경우  2년에 하루씩 추가됨
      begin                    //
         YY := YearOf(tmpDte) - YearOf(InDte);

         if YY = 0 then
            YY := 1
         else
            YY := Trunc(YY / 2) + 1;
      end
   end
   else begin   // 입사일자에 상관없이 월계산함.
      MM := MonthOf(InDte);

      HCDays := M_CNT - MM + 1;
      // 근무월수/12*15 (소수점 올림)
      HCDays := Ceil(HCDays / 12 * 15);
   end;
   Result := HCDays + YY;

   if Result > M_H_CDAY then
      Result := M_H_CDAY;
end;

function TGA5902S.Insert_DataSet_Procedure(ID,
                                           CVAC,       //보존
                                           MVAC,       //누진
                                           YRVAC_OCCR, //연차
                                           UVAC,       //사용
                                           YRVAC_PYDY,  //지급
                                           JANGJAE_OCCR: string): Integer;  //장기재직휴가 2025.12.05
var
   iResult: Integer;
begin

//   CVAC,       //보존
//   MVAC,       //누진
//   YRVAC_PYDY, //연차
//   UVAC,       //사용
//   A_YRV_PYDY: string): Integer; //지급

//AdvColumnGrid2.Cells[1, nRow],
//AdvColumnGrid2.Cells[5, nRow],     CVAC,       보존
//AdvColumnGrid2.Cells[6, nRow],     MVAC,       누진
//AdvColumnGrid2.Cells[7, nRow],     YRVAC_PYDY, 연차
//AdvColumnGrid2.Cells[9, nRow],     UVAC,       사용
//AdvColumnGrid2.Cells[10, nRow]);   A_YRV_PYDY: 지급


                // 연차일수 7
                // 연차합계 8
                // 사용일수 9
                // 지급일수 10

   iResult := 1;
   try
      with Temp_Query do
      begin
          if AllDelete.Checked = False then
          begin
             Sql.Clear;
             Sql.Add(' DELETE FROM GAPWKSTT  ');
             Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
             Sql.Add('   AND YR = ' + '''' + Trim(spYear2.Text) + ''' ');
             ExecSql;
          end;

          if not IsExist(ID, Trim(spYear2.Text)) then
          begin
             Sql.Clear;
             Sql.Add(' INSERT INTO GAPWKSTT (ID,YR,CMVAC_OCCR,CRVAC_OCCR,YRVAC_USE,YRVAC_OCCR,YRVAC_PYDY, JANGJAE_OCCR,             ');   //2025.12.02
             Sql.Add('                       JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,EDIT_DTE,EDIT_ID )                            ');
             Sql.Add('               VALUES (                                                                                      ');
             Sql.Add('                       :ID,:YR,:CMVAC_OCCR,:CRVAC_OCCR,:YRVAC_USE,:YRVAC_OCCR,:YRVAC_PYDY, :JANGJAE_OCCR,    ');    //2025.12.02
             Sql.Add('                       :JOBTYPE_CD,:POSRK_CD,:DEPT_CD,:COST_UNT_CD,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID ) ');
             Parameters.ParamByName('ID').Value := ID;
             Parameters.ParamByName('YR').Value := Trim(spYear2.Text);
             Parameters.ParamByName('CMVAC_OCCR').Value := StrToFloatDef(CVAC, 0); //보존
             Parameters.ParamByName('CRVAC_OCCR').Value := StrToFloatDef(MVAC, 0); //누진               CRVAC_OCCR
             Parameters.ParamByName('YRVAC_USE').Value  := StrToFloatDef(UVAC, 0); //사용
             Parameters.ParamByName('YRVAC_OCCR').Value := StrToFloatDef(YRVAC_OCCR, 0); //연차
             Parameters.ParamByName('YRVAC_PYDY').Value := StrToFloatDef(YRVAC_PYDY, 0); //지급
             Parameters.ParamByName('JANGJAE_OCCR').Value := StrToFloatDef(JANGJAE_OCCR, 0); //장기재직휴가 2025.12.05
             with CDSet2 do
             begin
                Sql.Clear;
                Sql.Add('SELECT A.JOBTYPE_CD,A.POSRK_CD,A.DEPT_CD,B.COST_UNT_CD FROM GAINSAMT A, GBSALBCT B');
                Sql.Add('WHERE A.ID = B.ID ');
                Sql.Add('  AND A.ID = ' + QuotedStr(ID) + ' ');
                Open;
             end;
             Parameters.ParamByName('JOBTYPE_CD').Value  := CDSet2.Fields[0].AsString;
             Parameters.ParamByName('POSRK_CD').Value    := CDSet2.Fields[1].AsString;
             Parameters.ParamByName('DEPT_CD').Value     := CDSet2.Fields[2].AsString;
             Parameters.ParamByName('COST_UNT_CD').Value := CDSet2.Fields[3].AsString;
             Parameters.ParamByName('EDIT_ID').Value     := s_UserId;
             ExecSql;
          end
          else begin
             Sql.Clear;
             Sql.Add(' UPDATE GAPWKSTT SET                                   ');
             Sql.Add('     CRVAC_OCCR  = ' + Trim(MVAC)       + ',           '); //누진일수
             Sql.Add('     YRVAC_USE   = ' + Trim(UVAC)       + ',           '); //사용일수
             Sql.Add('     YRVAC_OCCR  = ' + Trim(YRVAC_OCCR) + ',           '); //연차일수
             Sql.Add('     YRVAC_PYDY  = ' + Trim(YRVAC_PYDY) + ',           '); //지급일수
             Sql.Add('     CMVAC_OCCR  = ' + Trim(CVAC)       + ',            '); //보존일수
             Sql.Add('     JANGJAE_OCCR  = ' + Trim(JANGJAE_OCCR) + '            '); //장기재직휴가 2025.12.05
             Sql.Add(' WHERE ID        = ' + '''' + Trim(ID)  + '''          ');
             Sql.Add('   AND YR        = ' + '''' + Trim(spYear2.Text) + ''' ');
             ExecSql;

          end;
      end;
   except
      on E: Exception do
      begin
      end;
   end;
   Result := iResult;
end;


procedure TGA5902S.AllDelete_DataSet_Procedure;
begin
   with Temp_Query do
   begin
      Sql.Clear;
      Sql.Add(' DELETE GAPWKSTT ');
      Sql.Add(' WHERE YR = ' + '''' + Trim(spYear2.Text) + ''' ');
      ExecSql;
   end;
end;


procedure TGA5902S.GradRoundBtn12Click(Sender: TObject);
var
  nRow, nRec: Integer;
begin
   Gauge1.Visible  := True;
   Gauge1.Progress := 0;
   Gauge1.MaxValue := AdvColumnGrid2.RowCount - 1;
   Panel2.Visible  := True;
   Animate1.Active := True;
   Label12.Caption := '자료저장중입니다.!!!';

   for nRow := 1 to AdvColumnGrid2.RowCount - 1 do
   begin
       if Trim(AdvColumnGrid2.Cells[0, nRow]) <> '' then
       begin
           nRec := 0;
           nRec := Insert_DataSet_Procedure(AdvColumnGrid2.Cells[1, nRow],
                                            AdvColumnGrid2.Cells[5, nRow],
                                            AdvColumnGrid2.Cells[6, nRow],
                                            AdvColumnGrid2.Cells[7, nRow],
                                            AdvColumnGrid2.Cells[9, nRow],
                                            AdvColumnGrid2.Cells[10, nRow],
                                            AdvColumnGrid2.Cells[11, nRow]); //2025.12.05 장기재직휴가
       end;
       if nRec < 0 then
       begin
           ShowMessage('자료 저장시 오류가 발생하였습니다. 전산실에 문의 하시기 바랍니다.');
           Break;
           Exit;
       end;
       Gauge1.Progress := nRow;
       Application.ProcessMessages;
       Panel2.Refresh;
   end;
   Gauge1.Visible := False;
   Panel2.Visible := False;
   ShowMessage('저장완료하였습니다.');

end;

procedure TGA5902S.GradRoundBtn13Click(Sender: TObject);
var
  nRow, nFoct: Integer;
begin
   nFoct := AdvColumnGrid2.Row;
   if MessageDlg(Format('%s 사원 %s년도의 휴가정보를 삭제하시겠습니까?', [AdvColumnGrid2.Cells[2, nFoct], spYear2.Text]),
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   DeleteData(Trim(AdvColumnGrid2.Cells[1, nFoct]), spYear2.Text);

   if AdvColumnGrid2.RowCount > 1 then
   begin
       AdvColumnGrid2.RemoveRows(AdvColumnGrid2.Row, 1);
       for nRow := 1 to AdvColumnGrid2.RowCount - 1 do
       begin
           AdvColumnGrid2.Cells[0, nRow] := IntToStr(nRow);
       end;
   end;

   if AdvColumnGrid2.RowCount > 1 then
   begin
       AdvColumnGrid2.FixedCols := 1;
       AdvColumnGrid2.FixedRows := 1;
       if nFoct >= AdvColumnGrid2.RowCount then
           nFoct := AdvColumnGrid2.RowCount - 1;
       AdvColumnGrid2.SelectRange(1, 1, nFoct, nFoct);
       AdvColumnGrid2.SetFocus;
   end;
end;

procedure TGA5902S.GradRoundBtn11Click(Sender: TObject);
var
  s_Deptcd, s_Jobtypecd: String;
  nRow: Integer;
begin
   try
      InitGrid(AdvColumnGrid2);
      s_Deptcd    := ccbDeptCd.ColumnItems[ccbDeptCd.ItemIndex, 1];
      s_Jobtypecd := ccbJobTypeCd.ColumnItems[ccbJobTypeCd.ItemIndex, 1];

      Application.ProcessMessages;

      Screen.Cursor := crHourGlass; //모래시계시작
      with Temp_Query do
      begin
         Sql.Clear; //보존    누진       연차일수   사용일수
         Sql.Add('SELECT A.ID,                 '); //개인번호
         Sql.Add('       B.NM,                 '); //성명
         Sql.Add('       B.IN_HOSPI_DT,        '); //입사일
         Sql.Add('       COST_UNT_NAME,        '); //근무부서
         Sql.Add('       CMVAC_OCCR,           '); //보존일수
         Sql.Add('       CRVAC_OCCR,           '); //누진일수
         Sql.Add('       YRVAC_OCCR,           '); //연차일수
         Sql.Add('     JANGJAE_OCCR,           '); //장기재직휴가일수   2025.12.05
         Sql.Add('       YRVAC_USE,            '); //연차합계
         Sql.Add('       YRVAC_PYDY            '); //사용일수
         Sql.Add('  FROM GAPWKSTT A,           '); //지급일수
         Sql.Add('       GBSALBCT B,           ');
         Sql.Add('       GAINSAMT_VIEW C       ');
         Sql.Add(' WHERE 1 = 1                 ');
         Sql.Add('   AND A.ID = B.ID           ');
         Sql.Add('   AND A.ID = C.ID           ');
         Sql.Add('   AND YR = ' + QuotedStr(spYear2.Text) + '  ');
         Sql.Add('   AND LEN(A.ID) = 7         ');
         if trim(ed_ID.Text) <> '' then
         begin
         Sql.Add('   AND  ((B.ID ='''+ trim(ed_ID.Text)+''' ) OR      ');
         Sql.Add('         (B.NM ='''+ trim(ed_ID.Text)+''' ) )       ');
         end;

         if ccbDeptCd.ItemIndex > 0 then
         begin
             if Trim(s_Deptcd) <> '' then
             begin
                 Sql.Add('  AND A.DEPT_CD = ' + QuotedStr(s_Deptcd) + ' ');
             end;
         end;

         if ccbJobTypeCd.ItemIndex > 0 then
         begin
             if Trim(s_Jobtypecd) <> '' then
             begin
                 Sql.Add('  AND A.JOBTYPE_CD = ' + QuotedStr(s_JobTypecd) + ' ');
             end;
         end;

         Memo1.Text := Sql.Text;
         Open;

         if RecordCount < 1 then exit;
         AdvColumnGrid2.RowCount := RecordCount + 1;
         First;
         for nRow:=1 to RecordCount do
         begin
            with AdvColumnGrid2 do
            begin
               Cells[0,  nRow] := IntToStr(nRow);
               Cells[1,  nRow] := Fields[0].AsString;
               Cells[2,  nRow] := Fields[1].AsString;
               Cells[3,  nRow] := Copy(Fields[2].AsString, 1, 4) + '-' + Copy(Fields[2].AsString, 5, 2) + '-' + Copy(Fields[2].AsString, 7, 2);
               Cells[4,  nRow] := Fields[3].AsString;

               Cells[5,  nRow] := FieldByName('CMVAC_OCCR').AsString;
               Cells[6,  nRow] := FieldByName('CRVAC_OCCR').AsString;
               Cells[7,  nRow] := FieldByName('YRVAC_OCCR').AsString;
               Cells[8,  nRow] := FloatToStr(StrToFloatDef(Cells[5, nRow], 0) + StrToFloatDef(Cells[6, nRow], 0) + StrToFloatDef(Cells[7, nRow], 0));
               Cells[9,  nRow] := FieldByName('YRVAC_USE').AsString;
               Cells[10, nRow] := FieldByName('YRVAC_PYDY').AsString;
               Cells[11, nRow] := FieldByName('JANGJAE_OCCR').AsString; //2025.12.05
            end;
            Next;
         end;

      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5902S.AdvColumnGrid2CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
    CanEdit := False;
    if (ARow > 0) then
    begin
        case ACol of
            5, 6, 7, 9, 11: CanEdit := True;   //2025.12.05
        end;
    end;
end;

procedure TGA5902S.AdvColumnGrid2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TAdvColumnGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA5902S.AdvColumnGrid2EditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
  tmpCalc: Variant;
begin
   if (ARow = 0) then exit;
   case ACol of
       5, 6, 7:
          begin
             AdvColumnGrid2.Cells[8, ARow] := FloatToStr(StrToFloatDef(AdvColumnGrid2.Cells[5, ARow],0) +
                                                         StrToFloatDef(AdvColumnGrid2.Cells[6, ARow],0) +
                                                         StrToFloatDef(AdvColumnGrid2.Cells[7, ARow],0));

             tmpCalc := StrToFloatDef(AdvColumnGrid2.Cells[8, ARow],0) -
                        StrToFloatDef(AdvColumnGrid2.Cells[9, ARow],0) ;

          //   if tmpCalc < 0 then tmpCalc := 0;
             AdvColumnGrid2.Cells[10, ARow] := FloatToStr(tmpCalc);

          end;
       9:
          begin
             tmpCalc := StrToFloatDef(AdvColumnGrid2.Cells[8, ARow],0) -
                        StrToFloatDef(AdvColumnGrid2.Cells[9, ARow],0) ;
           //  if tmpCalc < 0 then tmpCalc := 0;
             AdvColumnGrid2.Cells[10, ARow] := FloatToStr(tmpCalc);

          end;
   end;

end;

procedure TGA5902S.GradRoundBtn17Click(Sender: TObject);
begin
   if AdvColumnGrid2.RowCount < 1 then
       Exit;

   if SaveDialog1.Execute then
   begin
       AdvColumnGrid2.SaveToXLS(SaveDialog1.FileName);
   end;
end;

procedure TGA5902S.GradRoundBtn18Click(Sender: TObject);
var
  strGA8310R: string;
begin
   if (CDSet2.IsEmpty) then
   begin
      ShowMessage('데이터가 존재하지 않습니다.' + #13
                + '데이터를 조회하신후 인쇄버튼을 누르세요!');
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      GA8310R := TGA8310R.create(Application);
      GA8310R.QRLabel9.Caption := '근태년도 : ' + spYear2.Text + '년';
      GA8310R.QRLabelDate.Caption :=
                                     GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value    + '년 ' +
                                     GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value    + '월 ' +
                                     GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value    + '일';


     //조회조건을 찍는다.
      strGA8310R := '조회조건 : ';
      if (ccbDeptCd.ItemIndex = 0) then
          strGA8310R := strGA8310R + '전체'
      else
          strGA8310R := strGA8310R + ccbDeptCd.ColumnItems[ccbDeptCd.ItemIndex, 0];

      GA8310R.qrl_Condition.Caption := strGA8310R;

      GA8310R.QRLabel49.Enabled := ccbJobTypeCd.ItemIndex <> 0;
      GA8310R.QRLabel61.Enabled := ccbJobTypeCd.ItemIndex <> 0;
      GA8310R.QRShape13.Enabled := ccbJobTypeCd.ItemIndex <> 0;
      GA8310R.QRShape1.Enabled  := ccbJobTypeCd.ItemIndex <> 0;


      Screen.Cursor := crDefault;
      GA8310R.QuickRep1.Preview;
      GA8310R.Close;
   finally
      Screen.Cursor := crDefault;
   end;

end;

end.
