unit GC1900T7;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, DB, ADODB, ComCtrls,
  StdCtrls, Buttons, ExtCtrls, AdvObj;

type
  TGC1900S7 = class(TForm)
    Panel3: TPanel;
    bbt_print1: TBitBtn;
    bbt_print2: TBitBtn;
    bbt_Excel: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    Label7: TLabel;
    dtp_from_dte: TDateTimePicker;
    dtp_to_dte: TDateTimePicker;
    bbt_select: TBitBtn;
    bbtnDateSelector: TBitBtn;
    PageControl1: TPageControl;
    ts_data1: TTabSheet;
    ts_data2: TTabSheet;
    bbt_exit: TBitBtn;
    CDSet1: TADOQuery;
    AdvColumnGrid1: TAdvColumnGrid;
    Panel2: TPanel;
    Label2: TLabel;
    lbl_Date: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure bbt_exitClick(Sender: TObject);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure bbtnDateSelectorClick(Sender: TObject);
    procedure bbt_selectClick(Sender: TObject);
    procedure AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
      ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitHeader(aGrid: TAdvColumnGrid);

    procedure SetQry(aQry: TAdoQuery; sDte, eDte: String);
    procedure DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    function  CanPrint(aGrid: TAdvColumnGrid): Boolean;
    function  GetCarryOverAmt(aQry: TAdoQuery; sDte: String): Integer;

    procedure SetQry_Print(aQry: TAdoQuery; sDte, eDte: String);
  public
    { Public declarations }
  end;

var
  GC1900S7: TGC1900S7;

implementation

uses GCCMNDMT,
     GCCommon,
     GC1900B8,     
     mUtils, Math;


{$R *.dfm}

procedure TGC1900S7.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1900S7.InitControl;
begin
   InitHeader(AdvColumnGrid1);
   InitGrid(AdvColumnGrid1);
   dtp_from_dte.Date := StrToDate(Copy(GetSysDate, 1, 10));
   dtp_to_dte.Date   := StrToDate(Copy(GetSysDate, 1, 10));
end;

procedure TGC1900S7.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(2, aGrid.RowCount-2);
   aGrid.RowCount := 3;
end;

procedure TGC1900S7.InitHeader(aGrid: TAdvColumnGrid);
begin
   aGrid.MergeCells(0,0,3,1);
   aGrid.MergeCells(5,0,3,1);;
   aGrid.MergeCells(3,0,2,2);

   aGrid.Cells[0,0] := '차  변';
   aGrid.Cells[3,0] := #13#10 + '계 정 과 목';
   aGrid.Cells[5,0] := '대  변';

   aGrid.Cells[0,1] := '계';
   aGrid.Cells[1,1] := '대  체';
   aGrid.Cells[2,1] := '현  금';

   aGrid.Cells[5,1] := '현  금';
   aGrid.Cells[6,1] := '대  체';
   aGrid.Cells[7,1] := '계';
end;

procedure TGC1900S7.SetQry(aQry: TAdoQuery; sDte, eDte: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT A.ACCT_CD,                                                      ');
      Sql.Add('         B.ACCT_NM,                                                      ');
      Sql.Add('         SUM(A.C_MONY) C_MONY,                                           ');
      Sql.Add('         SUM(A.C_ECHG) C_ECHG,                                           ');
      Sql.Add('         SUM(A.C_CASH) C_CASH,                                           ');
      Sql.Add('         SUM(A.D_MONY) D_MONY,                                           ');
      Sql.Add('         SUM(A.D_ECHG) D_ECHG,                                           ');
      Sql.Add('         SUM(A.D_CASH) D_CASH                                            ');
      Sql.Add('    FROM (                                                               ');
      Sql.Add('     SELECT  0                  C_MONY,                                  ');
      Sql.Add('             0                  C_ECHG,                                  ');
      Sql.Add('             0                  C_CASH,                                  ');
      Sql.Add('             ACCT_CD            ACCT_CD,                                 ');
      Sql.Add('             ISNULL(D_MONY,0)   D_MONY,                                  ');
      Sql.Add('             CASE WHEN SLP_CD IN (''3'',''6'')     THEN ISNULL(D_MONY,0) ');
      Sql.Add('                                                   ELSE 0                ');
      Sql.Add('                                                   END  D_ECHG,          ');
      Sql.Add('             CASE WHEN SLP_CD NOT IN (''3'',''6'') THEN ISNULL(D_MONY,0) ');
      Sql.Add('                                                   ELSE 0                ');
      Sql.Add('                                                   END  D_CASH           ');
      Sql.Add('       FROM  GCSLIPFT                                                    ');
      Sql.Add('      WHERE FIS_DTE BETWEEN '''+ sDte + ''' AND ''' + eDte + '''         ');
      Sql.Add('        AND D_MONY > 0                                                   ');
      Sql.Add('     UNION ALL                                                           ');
      Sql.Add('     SELECT  ISNULL(C_MONY,0)   C_MONY,                                  ');
      Sql.Add('             CASE WHEN SLP_CD IN (''3'',''6'')     THEN ISNULL(C_MONY,0) ');
      Sql.Add('                                                   ELSE 0                ');
      Sql.Add('                                                   END  C_ECHG,          ');
      Sql.Add('             CASE WHEN SLP_CD NOT IN (''3'',''6'') THEN ISNULL(C_MONY,0) ');
      Sql.Add('                                                   ELSE 0                ');
      Sql.Add('                                                   END  C_CASH,          ');
      Sql.Add('             ACCT_CD            ACCT_CD,                                 ');
      Sql.Add('             0                  D_MONY,                                  ');
      Sql.Add('             0                  D_ECHG,                                  ');
      Sql.Add('             0                  D_CASH                                   ');
      Sql.Add('       FROM  GCSLIPFT                                                    ');
      Sql.Add('      WHERE FIS_DTE BETWEEN '''+ sDte + ''' AND ''' + eDte + '''         ');
      Sql.Add('        AND C_MONY > 0                                                   ');
      Sql.Add('        )  A,                                                            ');
      Sql.Add('        GCCACCTT B                                                       ');
      Sql.Add('    WHERE A.ACCT_CD = B.ACCT_CD                                          ');
      Sql.Add('    GROUP BY A.ACCT_CD, B.ACCT_NM                                        ');
      Sql.Add('  ORDER BY A.ACCT_CD                                                     ');

      Open;
   end;
end;

procedure TGC1900S7.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
      exit;

   aGrid.RowCount := aQry.RecordCount + 2;

   with aGrid do
   begin
      aQry.First;
      for i:=0 to aQry.RecordCount-1 do
      begin
         Cells[0, i+2] := IntToStr(aQry.FieldByName('C_MONY').AsInteger);
         Cells[1, i+2] := IntToStr(aQry.FieldByName('C_ECHG').AsInteger);
         Cells[2, i+2] := IntToStr(aQry.FieldByName('C_CASH').AsInteger);
         Cells[3, i+2] := Trim(aQry.FieldByName('ACCT_CD').AsString);
         Cells[4, i+2] := Trim(aQry.FieldByName('ACCT_NM').AsString);
         Cells[5, i+2] := IntToStr(aQry.FieldByName('D_CASH').AsInteger);
         Cells[6, i+2] := IntToStr(aQry.FieldByName('D_ECHG').AsInteger);
         Cells[7, i+2] := IntToStr(aQry.FieldByName('D_MONY').AsInteger);
         Cells[9, i+2] := ''; // LEVEL
         aQry.Next;

      end;

      // 금일소계
      aGrid.RowCount := aGrid.RowCount + 1;
      aGrid.MergeCells(3,aGrid.RowCount-1,2,1);

      aGrid.Cells[3,aGrid.RowCount-1] := '금일소계';

      aGrid.Cells[0,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(0, 2, aGrid.RowCount-2))); // 계 (차변)
      aGrid.Cells[1,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(1, 2, aGrid.RowCount-2))); // 대체
      aGrid.Cells[2,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(2, 2, aGrid.RowCount-2))); // 현금
      aGrid.Cells[5,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(5, 2, aGrid.RowCount-2))); // 현금(대변)
      aGrid.Cells[6,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(6, 2, aGrid.RowCount-2))); // 대체
      aGrid.Cells[7,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(7, 2, aGrid.RowCount-2))); // 계
      aGrid.Cells[8,aGrid.RowCount-1] := 'ST';

      aGrid.RowCount := aGrid.RowCount + 1;
      aGrid.MergeCells(3,aGrid.RowCount-1,2,1);
      aGrid.Cells[4,aGrid.RowCount-1] := '금일잔고/전일잔고';
      aGrid.Cells[0,aGrid.RowCount-1] := IntToStr(StrToIntDef(Trim(aGrid.Cells[2, aGrid.RowCount-2]),0) -
                                                  StrToIntDef(Trim(aGrid.Cells[5, aGrid.RowCount-2]),0));
      aGrid.Cells[2,aGrid.RowCount-1] := aGrid.Cells[0,aGrid.RowCount-1];
      aGrid.Cells[5,aGrid.RowCount-1] := IntToStr(GetCarryOverAmt(aQry, FormatDateTime('YYYYMMDD',dtp_from_dte.Date)));
      aGrid.Cells[7,aGrid.RowCount-1] := aGrid.Cells[5,aGrid.RowCount-1];
      aGrid.Cells[8,aGrid.RowCount-1] := 'CT';

      // 합계
      aGrid.RowCount := aGrid.RowCount + 1;
      aGrid.MergeCells(3,aGrid.RowCount-1,2,1);

      aGrid.Cells[3,aGrid.RowCount-1] := '합   계';

      aGrid.Cells[0,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(0, aGrid.RowCount-3, aGrid.RowCount-2))); // 계 (차변)
      aGrid.Cells[1,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(1, aGrid.RowCount-3, aGrid.RowCount-2))); // 대체
      aGrid.Cells[2,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(2, aGrid.RowCount-3, aGrid.RowCount-2))); // 현금
      aGrid.Cells[5,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(5, aGrid.RowCount-3, aGrid.RowCount-2))); // 현금(대변)
      aGrid.Cells[6,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(6, aGrid.RowCount-3, aGrid.RowCount-2))); // 대체
      aGrid.Cells[7,aGrid.RowCount-1] := IntToStr(Trunc(aGrid.ColumnSum(7, aGrid.RowCount-3, aGrid.RowCount-2))); // 계
      aGrid.Cells[8,aGrid.RowCount-1] := 'T';
   end;
end;

function  TGC1900S7.CanPrint(aGrid: TAdvColumnGrid): Boolean;
begin
   Result := False;

   if (aGrid.RowCount >= aGrid.FixedRows + 1) and
      (Trim(aGrid.Cells[4, aGrid.FixedRows]) <> '') then
      Result := True;
end;

function  TGC1900S7.GetCarryOverAmt(aQry: TAdoQuery; sDte: String): Integer;
begin
   Result := 0;

   with aQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT ISNULL(SUM(TOT_DSUM - TOT_CSUM), 0)  TOT_SUM               ');
      Sql.Add('   FROM GCMSVDYT                                                   ');
      Sql.Add('  WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE) IN      ');
      Sql.Add('		( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)  ');
      Sql.Add('		    FROM GCMSVDYT                                               ');
      Sql.Add('		   WHERE FIS_DTE < ''' + sDte + '''                             ');
      Sql.Add('		   GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO )               ');

      Open;

      if aQry.RecordCount < 1 then exit;

      Result := aQry.FieldByName('TOT_SUM').AsInteger;

   end;
end;

procedure TGC1900S7.SetQry_Print(aQry: TAdoQuery; sDte, eDte: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT A.ACCT_CD,                                                                 ');
      Sql.Add('         B.ACCT_NM,                                                                 ');
      Sql.Add('          SUM(A.C_MONY) C_MONY,                                                     ');
      Sql.Add('          SUM(A.C_ECHG) C_ECHG,                                                     ');
      Sql.Add('          SUM(A.C_CASH) C_CASH,                                                     ');
      Sql.Add('          SUM(A.D_MONY) D_MONY,                                                     ');
      Sql.Add('          SUM(A.D_ECHG) D_ECHG,                                                     ');
      Sql.Add('          SUM(A.D_CASH) D_CASH,                                                     ');
      Sql.Add('          0             DISPORD                                                     ');
      Sql.Add('     FROM (                                                                         ');
      Sql.Add('      SELECT  0                  C_MONY,                                            ');
      Sql.Add('              0                  C_ECHG,                                            ');
      Sql.Add('              0                  C_CASH,                                            ');
      Sql.Add('              ACCT_CD            ACCT_CD,                                           ');
      Sql.Add('              ISNULL(D_MONY,0)   D_MONY,                                            ');
      Sql.Add('              CASE WHEN SLP_CD IN (''3'',''6'')     THEN ISNULL(D_MONY,0)           ');
      Sql.Add('                                                    ELSE 0                          ');
      Sql.Add('                                                    END  D_ECHG,                    ');
      Sql.Add('              CASE WHEN SLP_CD NOT IN (''3'',''6'') THEN ISNULL(D_MONY,0)           ');
      Sql.Add('                                                    ELSE 0                          ');
      Sql.Add('                                                    END  D_CASH                     ');
      Sql.Add('        FROM  GCSLIPFT                                                              ');
      Sql.Add('       WHERE FIS_DTE BETWEEN '''+ sDte + ''' AND ''' + eDte + '''                   ');
      Sql.Add('         AND D_MONY > 0                                                             ');
      Sql.Add('      UNION ALL                                                                     ');
      Sql.Add('      SELECT  ISNULL(C_MONY,0)   C_MONY,                                            ');
      Sql.Add('              CASE WHEN SLP_CD IN (''3'',''6'')     THEN ISNULL(C_MONY,0)           ');
      Sql.Add('                                                    ELSE 0                          ');
      Sql.Add('                                                    END  C_ECHG,                    ');
      Sql.Add('              CASE WHEN SLP_CD NOT IN (''3'',''6'') THEN ISNULL(C_MONY,0)           ');
      Sql.Add('                                                    ELSE 0                          ');
      Sql.Add('                                                    END  C_CASH,                    ');
      Sql.Add('              ACCT_CD            ACCT_CD,                                           ');
      Sql.Add('              0                  D_MONY,                                            ');
      Sql.Add('              0                  D_ECHG,                                            ');
      Sql.Add('              0                  D_CASH                                             ');
      Sql.Add('        FROM  GCSLIPFT                                                              ');
      Sql.Add('       WHERE FIS_DTE BETWEEN '''+ sDte + ''' AND ''' + eDte + '''                   ');
      Sql.Add('         AND C_MONY > 0                                                             ');
      Sql.Add('         )  A,                                                                      ');
      Sql.Add('         GCCACCTT B                                                                 ');
      Sql.Add('     WHERE A.ACCT_CD = B.ACCT_CD                                                    ');
      Sql.Add('     GROUP BY A.ACCT_CD, B.ACCT_NM                                                  ');
      Sql.Add('                                                                                    ');
      Sql.Add(' UNION ALL                                                                          ');
      Sql.Add('  SELECT '' ''                                                  ACCT_CD,            ');
      Sql.Add('         ''금일잔고/전일잔고''                                  ACCT_NM,            ');
      Sql.Add('          (SELECT  SUM(CASE WHEN SLP_CD NOT IN (''3'',''6'')                        ');
      Sql.Add('                       THEN ISNULL(C_MONY,0) - ISNULL(D_MONY,0)                     ');
      Sql.Add('                       ELSE 0     END)                                              ');
      Sql.Add('             FROM  GCSLIPFT                                                         ');
      Sql.Add('            WHERE FIS_DTE BETWEEN '''+ sDte + ''' AND ''' + eDte + ''' ) C_MONY,    ');
      Sql.Add('          0                                                   C_ECHG,               ');
      Sql.Add('          (SELECT  SUM(CASE WHEN SLP_CD NOT IN (''3'',''6'')                        ');
      Sql.Add('                       THEN ISNULL(C_MONY,0) - ISNULL(D_MONY,0)                     ');
      Sql.Add('                       ELSE 0     END)                                              ');
      Sql.Add('             FROM  GCSLIPFT                                                         ');
      Sql.Add('            WHERE FIS_DTE BETWEEN '''+ sDte + ''' AND ''' + eDte + ''' ) C_CASH,    ');
      Sql.Add('          (SELECT ISNULL(SUM(TOT_DSUM - TOT_CSUM), 0)                               ');
      Sql.Add('             FROM GCMSVDYT                                                          ');
      Sql.Add('            WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE) IN             ');
      Sql.Add('      	    	( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)         ');
      Sql.Add(' 		            FROM GCMSVDYT                                                      ');
      Sql.Add(' 		           WHERE FIS_DTE < '''+ sDte + '''                                     ');
      Sql.Add(' 		        GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO )) D_MONY,                ');
      Sql.Add('           0                                                     D_ECHG,            ');
      Sql.Add('          (SELECT ISNULL(SUM(TOT_DSUM - TOT_CSUM), 0)                               ');
      Sql.Add('             FROM GCMSVDYT                                                          ');
      Sql.Add('           WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE) IN              ');
      Sql.Add(' 	        	( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)         ');
      Sql.Add(' 		            FROM GCMSVDYT                                                      ');
      Sql.Add(' 		           WHERE FIS_DTE < '''+ sDte + '''                                     ');
      Sql.Add(' 		         GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO )) D_CASH,               ');
      Sql.Add('           1                                                      DISPORD           ');
      Sql.Add('    ORDER BY DISPORD, ACCT_CD                                                       ');

      Open;

   end;
end;

procedure TGC1900S7.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGC1900S7.bbt_ExcelClick(Sender: TObject);
begin
   if not (Sender is TBitBtn) then
      exit;

   if not CanPrint(AdvColumnGrid1) then
   begin
      MessageDlg('출력할 데이터가 없습니다. 조회 후 작업하세요', mtInformation, [mbOK], 0);
      exit;
   end;

   case (Sender as TBitBtn).Tag of
     0:  // 전체출력
       begin
          try
             Screen.Cursor := crHourGlass;
             Application.CreateForm(TGC1900R8, GC1900R8);

             with GC1900R8 do
             begin
                qrlblSerchDte.Caption := FormatDateTime('YYYY년 MM월 DD일 ~ ', dtp_from_dte.Date) +
                                         FormatDateTime('YYYY년 MM월 DD일'   , dtp_to_dte.Date);
                SetQry_Print(CDSet1, FormatDateTime('YYYYMMDD', dtp_from_dte.Date),
                                     FormatDateTime('YYYYMMDD', dtp_to_dte.Date));

                QuickRep1.Preview;
             end;
          finally
             CDSet1.Close;
             GC1900R8 := nil;
             GC1900R8.Free;
          end;
       end;
     1:; // 요약출력
     2: GridToExcel(AdvColumnGrid1); // 엑셀저장
   end;
end;

procedure TGC1900S7.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1900S7.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
end;

procedure TGC1900S7.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from_dte, dtp_to_dte);
end;

procedure TGC1900S7.bbt_selectClick(Sender: TObject);
begin
   lbl_Date.Caption := FormatDateTime('YYYY년 MM월 DD일', dtp_from_dte.Date) + ' - ' +
                       FormatDateTime('YYYY년 MM월 DD일', dtp_to_dte.Date);

   InitGrid(AdvColumnGrid1);
   SetQry(CDSet1, FormatDateTime('YYYYMMDD', dtp_from_dte.Date),
                  FormatDateTime('YYYYMMDD', dtp_to_dte.Date));
   DispGrid(CDSet1, AdvColumnGrid1);

end;

procedure TGC1900S7.AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if Trim(AdvColumnGrid1.Cells[8, ARow]) = 'ST' then
      ABrush.Color := clInfoBk
   else if Trim(AdvColumnGrid1.Cells[8, ARow]) = 'CT' then
      ABrush.Color := $00DFEAFF
   else if Trim(AdvColumnGrid1.Cells[8, ARow]) = 'T' then
      ABrush.Color := $00DDDEFF;
end;

end.

