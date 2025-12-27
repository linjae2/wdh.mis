unit GB9027T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, AdvCombo,
  ColCombo, ComCtrls, ExtCtrls, RzPanel, Spin, GradRoundBtn, RzTabs,
  Buttons, DB, ADODB;

type
  TGB9027S = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    RzPageControl1: TRzPageControl;
    TabSheet1: TRzTabSheet;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    sped_Year1: TSpinEdit;
    RzPanel1: TRzPanel;
    TabSheet2: TRzTabSheet;
    bbt_Query: TGradRoundBtn;
    Panel3: TPanel;
    Bevel1: TBevel;
    RzPanel2: TRzPanel;
    ccbDeptCd: TColumnComboBox;
    RzPanel3: TRzPanel;
    RzPanel4: TRzPanel;
    edtID: TEdit;
    Panel5: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    Memo1: TMemo;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    Panel4: TPanel;
    AdvColumnGrid2: TAdvColumnGrid;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn11: TBitBtn;
    BitBtn13: TBitBtn;
    AdoQry: TADOQuery;
    Bevel2: TBevel;
    sped_Year2: TSpinEdit;
    BitBtn14: TBitBtn;
    BitBtn15: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure AdvColumnGrid2CellsChanged(Sender: TObject; R: TRect);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
    procedure BitBtn15Click(Sender: TObject);
    procedure BitBtn11Click(Sender: TObject);
    procedure BitBtn10Click(Sender: TObject);
    procedure BitBtn14Click(Sender: TObject);
    procedure BitBtn13Click(Sender: TObject);
    procedure AdvColumnGrid2CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure sped_Year2Change(Sender: TObject);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure AdvColumnGrid1CheckBoxClick(Sender: TObject; ACol,
      ARow: Integer; State: Boolean);
  private
    { Private declarations }
    nYear: String;

    procedure InitControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitcbDept(accbDeptCD: TColumnComboBox; aQry: TAdoQuery);

    procedure SetQry_GBPYWELS(aQry: TAdoQuery);
    procedure DispGrid_GBPYWELS(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    procedure Save_GBPYWELS(aQry: TAdoQuery; iRow: Integer);
    procedure Del_GBPYWELS(aQry: TAdoQuery; iRow: Integer);

    procedure Auto_CYR(aQry: TAdoQuery; aGrid: TadvColumnGrid);
    procedure DispRowData(iRow: Integer; InDte1, InDte2, InDte3, InDte4, InDte5: String; aGrid: TAdvColumnGrid);

    procedure SetQry_GBPYWELM(aQry: TAdoQuery);
    procedure DispGrid_GBPYWELM(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    procedure Save_GBPYWELM(aQry: TAdoQuery; iRow: Integer);
    procedure Del_GBPYWELM(aQry: TAdoQuery; iRow: Integer);

    procedure SetQry_Gainsamt(aQry: TAdoQuery);
    procedure DispGrid_Gainsamt(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    function  GetCode(aCombo: TColumnComboBox): String;

    procedure CalcAmtList(aGrid: TAdvColumnGrid);
    procedure CalcAmt(aGrid: TAdvColumnGrid; iRow: Integer; aQry: TAdoQuery);

    function  IsEND_CLS(aQry: TADOQuery; ID, YR: String): Boolean;

  public
    { Public declarations }
  end;

var
  GB9027S: TGB9027S;

implementation

uses
    GBDMT,
    DateUtils,
    mUtils,
    comfunc,
    Math,
    GASPLHT;

{$R *.dfm}

procedure TGB9027S.InitControl;
begin
   InitGrid(AdvColumnGrid2);
   InitGrid(AdvColumnGrid1);

   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year1.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   sped_Year2.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   nYear := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   GBDMS.CDSet_Sysdate.Active := False;

   InitcbDept(ccbDeptCd, AdoQry);
   edtID.Text := '';

   AdvColumnGrid2.MergeCells(1,0,2,1);
   RzPageControl1.ActivePageIndex := 0;
   BitBtn5Click(nil);
   sped_Year2Change(nil);
end;

procedure TGB9027S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := 2;
end;

procedure TGB9027S.InitcbDept(accbDeptCD: TColumnComboBox; aQry: TAdoQuery);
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
         Strings.Add('');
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

procedure TGB9027S.SetQry_GBPYWELS(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT YR,          ');
      Sql.Add('        SDTE,        ');
      Sql.Add('        EDTE,        ');
      Sql.Add('        AMT_B,       ');
      Sql.Add('        AMT_A,       ');
      Sql.Add('        REM          ');
      Sql.Add('   FROM GBPYWELS     ');
      Sql.Add('  WHERE YR = :YR     ');
      Sql.Add('  ORDER BY SDTE DESC ');

      Parameters.ParamByName('YR').Value := sped_Year1.Text;

      Open;
   end;
end;

procedure TGB9027S.DispGrid_GBPYWELS(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
      exit;

   with aQry do
   begin
      AdvColumnGrid2.RowCount := RecordCount + 1;

      First;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[1, i+1] := InsertBar(Trim(FieldByName('SDTE').AsString));  // 입사일자
         aGrid.Cells[2, i+1] := InsertBar(Trim(FieldByName('EDTE').AsString));  // 입사일자
         aGrid.Cells[3, i+1] := IntToStr(FieldByName('AMT_B').AsInteger);       // 기본금
         aGrid.Cells[4, i+1] := IntToStr(FieldByName('AMT_A').AsInteger);       // 근무년수별 추가금
         aGrid.Cells[5, i+1] := Trim(FieldByName('REM').AsString);              // 비고
         aGrid.Cells[6, i+1] := '';
         aGrid.Cells[7, i+1] := Trim(FieldByName('YR').AsString);

         Next;
      end;
   end;
end;

procedure TGB9027S.Save_GBPYWELS(aQry: TAdoQuery; iRow: Integer);
var
  Yr, SDte, Edte, Rem: String;
  amt_b, amt_a: Integer;
begin
   Yr    := Trim(AdvColumnGrid2.Cells[7, iRow]);
   SDte  := StringReplace(Trim(AdvColumnGrid2.Cells[1, iRow]), '-', '', [rfReplaceAll]);
   Edte  := StringReplace(Trim(AdvColumnGrid2.Cells[2, iRow]), '-', '', [rfReplaceAll]);
   Rem   := Trim(AdvColumnGrid2.Cells[5, iRow]);
   amt_b := StrToIntDef(Trim(AdvColumnGrid2.Cells[3, iRow]),0);
   amt_a := StrToIntDef(Trim(AdvColumnGrid2.Cells[4, iRow]),0);

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('       IF NOT EXISTS (                                           ');
      Sql.Add('          SELECT YR                                              ');
      Sql.Add('            FROM GBPYWELS                                        ');
      Sql.Add('           WHERE YR  =  ''' + Yr   + '''                         ');
      Sql.Add('             AND SDTE = ''' + SDte + '''                         ');
      Sql.Add('             AND EDTE = ''' + EDte + '''                         ');
      Sql.Add('       )                                                         ');
      Sql.Add('       BEGIN                                                     ');
      Sql.Add('          INSERT INTO GBPYWELS (YR,                              ');
      Sql.Add('                                SDTE,                            ');
      Sql.Add('                                EDTE,                            ');
      Sql.Add('                                AMT_B,                           ');
      Sql.Add('                                AMT_A,                           ');
      Sql.Add('                                REM,                             ');
      Sql.Add('                                EDIT_DTE,                        ');
      Sql.Add('                                EDIT_ID)                         ');
      Sql.Add('                     VALUES    (''' + Yr              + ''',     ');
      Sql.Add('                                ''' + SDte            + ''',     ');
      Sql.Add('                                ''' + EDte            + ''',     ');
      Sql.Add('                                '   + IntToStr(amt_b) +   ',     ');
      Sql.Add('                                '   + IntToStr(amt_a) +   ',     ');
      Sql.Add('                                ''' + Rem             + ''',     ');
      Sql.Add('                                CONVERT(CHAR(8),GETDATE(),112),  ');
      Sql.Add('                                ''' + s_UserId        + ''')     ');
      Sql.Add('          RETURN                                                 ');
      Sql.Add('       END                                                       ');
      Sql.Add('       ELSE BEGIN                                                ');
      Sql.Add('          UPDATE GBPYWELS SET                                    ');
      Sql.Add('             AMT_B    = '   + IntToStr(amt_b) + ',               ');
      Sql.Add('             AMT_A    = '   + IntToStr(amt_a) + ',               ');
      Sql.Add('             REM      = ''' + Rem             + ''',             ');
      Sql.Add('             EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112),          ');
      Sql.Add('             EDIT_ID  = ''' + s_UserId        + '''              ');
      Sql.Add('          WHERE YR    = ''' + Yr              + '''              ');
      Sql.Add('            AND SDTE  = ''' + SDte            + '''              ');
      Sql.Add('            AND EDTE  = ''' + EDte            + '''              ');
      Sql.Add('          RETURN                                                 ');
      Sql.Add('       END                                                       ');

      ExecSql;

   end;
end;

procedure TGB9027S.Del_GBPYWELS(aQry: TAdoQuery; iRow: Integer);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' DELETE FROM GBPYWELS  ');
      Sql.Add(' WHERE YR   = :YR      ');
      Sql.Add('   AND SDTE = :SDTE    ');
      Sql.Add('   AND EDTE = :EDTE    ');

      Parameters.ParamByName('YR').Value   := Trim(AdvColumnGrid2.Cells[7, iRow]);
      Parameters.ParamByName('SDTE').Value := DeleteBar(Trim(AdvColumnGrid2.Cells[1, iRow]));
      Parameters.ParamByName('EDTE').Value := DeleteBar(Trim(AdvColumnGrid2.Cells[2, iRow]));
      ExecSql;
   end;
end;

procedure TGB9027S.DispRowData(iRow: Integer; InDte1, InDte2, InDte3, InDte4, InDte5: String; aGrid: TAdvColumnGrid);
begin
   aGrid.Cells[1, iRow] := Trim(InDte1);
   aGrid.Cells[2, iRow] := Trim(InDte2);
   aGrid.Cells[3, iRow] := Trim(InDte3);
   aGrid.Cells[4, iRow] := Trim(InDte4);
   aGrid.Cells[5, iRow] := Trim(InDte5);
   aGrid.Cells[6, iRow] := 'I';
   aGrid.Cells[7, iRow] := sped_Year1.Text;
end;

procedure TGB9027S.Auto_CYR(aQry: TAdoQuery; aGrid: TadvColumnGrid);
// 'O	A' - 추가금  (1(5),2(10))
// 'O	B' - 기본금  (0-당해년도 기준일 이후 입사자, 1-기본금)
// 'O	D' - 기준일  (KOR_NM)
// 'O	Y' - 근무년수(1(50,000),2(100,000))
const
  B_DTE = '19990101';
  H_MD  = '1231';
  F_MD  = '0101';
var
  i:    Integer;
  cDte, eDte: String;
  amt_bf, amt_bh, amt_a: Integer;
begin
   cDte   := IntToStr(sped_Year1.Value) + fn_get_gbcodet_n('O', 'D');
   eDte   := IntToStr(sped_Year1.Value) + H_MD;
   amt_bh := fn_get_pynmmt_n('OB', '0'); // 당해년도 입사자중 기준일 이전 입사한 경우
   amt_bf := fn_get_pynmmt_n('OB', '1');
   amt_a  := 0;

   DispRowData(1, InsertBar(cDte), InsertBar(eDte), IntToStr(0), IntToStr(0), '', aGrid);           // 07/01 - 12/31

   eDte   := FormatDateTime('YYYYMMDD', IncDay(StrToDate2(IntToStr(sped_Year1.Value) + fn_get_gbcodet_n('O', 'D')),-1));
   cDte   := IntToStr(sped_Year1.Value) + F_MD;
   DispRowData(2, InsertBar(cDte), InsertBar(eDte), IntToStr(amt_bh), IntToStr(amt_a), '', aGrid); // 01/01 - 06/30

   aGrid.RowCount := 4;

   eDte   := cDte;
   eDte := FormatDateTime('YYYYMMDD', IncDay(StrToDate2(cDte),-1));

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ITM_MN YR,                    ');
      Sql.Add('        B.ITM_MN AMT                    ');
      Sql.Add('   FROM (SELECT ITM_SMA_CD,             ');
      Sql.Add('                ITM_MN                  ');
      Sql.Add('           FROM GBPYNMMT                ');
      Sql.Add('          WHERE ITM_LAR_CD = ''OY'') A, ');
      Sql.Add('        (SELECT ITM_SMA_CD,             ');
      Sql.Add('                ITM_MN                  ');
      Sql.Add('           FROM GBPYNMMT                ');
      Sql.Add('          WHERE ITM_LAR_CD = ''OA'') B  ');
      Sql.Add('  WHERE A.ITM_SMA_CD = B.ITM_SMA_CD     ');
      Sql.Add(' ORDER BY A.ITM_MN                      ');

      Open;

      if RecordCount < 1 then
      begin
         cDte := InsertBar(B_DTE);
         i    := 0;
      end
      else begin

         First;

         aGrid.RowCount := aGrid.RowCount + RecordCount;

         for i:=0 to RecordCount-1 do
         begin
            cDte := FormatDateTime('YYYYMMDD', IncYear(StrToDate2(sped_Year1.Text + F_MD), -(FieldByName('YR').AsInteger)+1));
            DispRowData(3+i, InsertBar(cDte), InsertBar(eDte), IntToStr(amt_bf), IntToStr(amt_a), '', aGrid);

            eDte  := FormatDateTime('YYYYMMDD', IncDay(StrToDate2(cDte), -1));
            amt_a := FieldByName('AMT').AsInteger;
            Next;
         end;
      end;

      cDte := B_DTE;
      DispRowData(3+i, InsertBar(cDte), InsertBar(eDte), IntToStr(amt_bf), IntToStr(amt_a), '', aGrid);

   end;

end;

procedure TGB9027S.SetQry_GBPYWELM(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                     ');
      Sql.Add('        B.NM,                                                     ');
      Sql.Add('        B.SSN,                                                    ');
      Sql.Add('        B.IN_DTE,                                                 ');
      Sql.Add('        A.AMT_B,                                                  ');
      Sql.Add('        A.AMT_A,                                                  ');
      Sql.Add('        A.AMT_B + A.AMT_A AMT_T,                                  ');
      Sql.Add('        A.USE_AMT,                                                ');
      Sql.Add('        A.E_USE_AMT,                                              ');
      Sql.Add('        A.END_CLS,                                                ');
      Sql.Add('        A.YR,                                                     ');
      Sql.Add('        A.C_DTE                                                   ');
      Sql.Add('   FROM GBPYWELM A,                                               ');
      Sql.Add('        GAINSAMT B                                                ');
      Sql.Add('  WHERE A.ID = B.ID                                               ');
      Sql.Add('    AND A.YR = ISNULL(RTRIM(:YR),A.YR)                            ');
      Sql.Add('    AND B.COST_UNT_CD = ISNULL(RTRIM(:COST_UNT_CD),B.COST_UNT_CD) ');

      if Trim(edtID.Text) <> '' then
         Sql.Add('    AND (A.ID = :ID OR B.NM =:NM)                              ');

      Sql.Add(' ORDER BY A.ID                                                    ');

      Parameters.ParamByName('YR').Value          := sped_Year2.Text;
      Parameters.ParamByName('COST_UNT_CD').Value := GetCode(ccbDeptCd);

      if Trim(edtID.Text) <> '' then
      begin
         Parameters.ParamByName('ID').Value       := Trim(edtID.Text);
         Parameters.ParamByName('NM').Value       := Trim(edtID.Text);
      end;

      Open;

   end;
end;

procedure TGB9027S.Save_GBPYWELM(aQry: TAdoQuery; iRow: Integer);
var
  Yr, ID, InDte: String;
  amt_b, amt_a: Integer;
  use_amt, gtax,
  jtax, emp_ins: Integer;
  e_use_amt:     Integer;
  END_CLS: String;
  bEnd: Boolean;

begin
   Yr      := Trim(AdvColumnGrid1.Cells[10, iRow]);
   ID      := Trim(AdvColumnGrid1.Cells[0, iRow]);
   InDte   := StringReplace(Trim(AdvColumnGrid1.Cells[3, iRow]), '-', '', [rfReplaceAll]);
   amt_b   := StrToIntDef(Trim(AdvColumnGrid1.Cells[4, iRow]),0);
   amt_a   := StrToIntDef(Trim(AdvColumnGrid1.Cells[5, iRow]),0);

   use_amt   := StrToIntDef(Trim(AdvColumnGrid1.Cells[7,  iRow]),0);
   e_use_amt := StrToIntDef(Trim(AdvColumnGrid1.Cells[8,  iRow]),0);

   AdvColumnGrid1.GetCheckBoxState(9, iRow, bEnd);
   if bEnd then END_CLS := 'Y' else END_CLS := 'N';

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('       IF NOT EXISTS (                                           ');
      Sql.Add('          SELECT ID                                              ');
      Sql.Add('            FROM GBPYWELM                                        ');
      Sql.Add('           WHERE YR  =  ''' + Yr   + '''                         ');
      Sql.Add('             AND ID  =  ''' + ID   + '''                         ');
      Sql.Add('       )                                                         ');
      Sql.Add('       BEGIN                                                     ');
      Sql.Add('          INSERT INTO GBPYWELM (YR,                              ');
      Sql.Add('                                ID,                              ');
      Sql.Add('                                IN_DTE,                          ');
      Sql.Add('                                AMT_B,                           ');
      Sql.Add('                                AMT_A,                           ');
      Sql.Add('                                USE_AMT,                         ');
      Sql.Add('                                E_USE_AMT,                       ');
      Sql.Add('                                END_CLS,                         ');
      Sql.Add('                                EDIT_DTE,                        ');
      Sql.Add('                                EDIT_ID)                         ');
      Sql.Add('                     VALUES    (''' + Yr                + ''',   ');
      Sql.Add('                                ''' + ID                + ''',   ');
      Sql.Add('                                ''' + InDte             + ''',   ');
      Sql.Add('                                '   + IntToStr(amt_b)   +   ',   ');
      Sql.Add('                                '   + IntToStr(amt_a)   +   ',   ');
      Sql.Add('                                '   + IntToStr(use_amt) +   ',   ');
      Sql.Add('                                '   + IntToStr(e_use_amt) + ',   ');
      Sql.Add('                                ''' + Trim(END_CLS)     + ''',   ');
      Sql.Add('                                CONVERT(CHAR(8),GETDATE(),112),  ');
      Sql.Add('                                ''' + s_UserId        + ''')     ');
      Sql.Add('          RETURN                                                 ');
      Sql.Add('       END                                                       ');
      Sql.Add('       ELSE BEGIN                                                ');
      Sql.Add('          UPDATE GBPYWELM SET                                    ');
      Sql.Add('             AMT_B      = '   + IntToStr(amt_b)     + ',         ');
      Sql.Add('             AMT_A      = '   + IntToStr(amt_a)     + ',         ');
      Sql.Add('             USE_AMT    = '   + IntToStr(use_amt)   + ',         ');
      Sql.Add('             E_USE_AMT  = '   + IntToStr(e_use_amt) + ',         ');
      Sql.Add('             END_CLS    = ''' + Trim(END_CLS)       + ''',       ');
      Sql.Add('             EDIT_DTE   = CONVERT(CHAR(8),GETDATE(),112),        ');
      Sql.Add('             EDIT_ID    = ''' + s_UserId            + '''        ');
      Sql.Add('          WHERE YR      = ''' + Yr                  + '''        ');
      Sql.Add('            AND ID      = ''' + ID                  + '''        ');
      Sql.Add('          RETURN                                                 ');
      Sql.Add('       END                                                       ');

      ExecSql;

   end;

end;

procedure TGB9027S.DispGrid_GBPYWELM(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   with aQry do
   begin
      First;
      aGrid.RowCount := aQry.RecordCount + 1;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[0,i+1]  := Trim(FieldByName('ID').AsString);
         aGrid.Cells[1,i+1]  := Trim(FieldByName('NM').AsString);
         aGrid.Cells[2,i+1]  := Copy(Trim(FieldByName('SSN').AsString),1,6) + '-' +
                                Copy(Trim(FieldByName('SSN').AsString),7,7);
         aGrid.Cells[3,i+1]  := InsertBar(Trim(FieldByName('IN_DTE').AsString));
         aGrid.Cells[4,i+1]  := IntToStr(FieldByName('AMT_B').AsInteger);
         aGrid.Cells[5,i+1]  := IntToStr(FieldByName('AMT_A').AsInteger);
         aGrid.Cells[6,i+1]  := IntToStr(FieldByName('AMT_T').AsInteger);
         aGrid.Cells[7,i+1]  := IntToStr(FieldByName('USE_AMT').AsInteger);   // 사용금액
         aGrid.Cells[8,i+1]  := IntToStr(FieldByName('E_USE_AMT').AsInteger);   // 사용금액
         aGrid.AddCheckBox(9, i+1,False,False); // 마감여부
         aGrid.SetCheckBoxState(9,i+1, Trim(FieldByName('END_CLS').AsString) = 'Y');  // 마감여부

         aGrid.Cells[10,i+1] := IntToStr(FieldByName('YR').AsInteger);
         aGrid.Cells[11,i+1] := '';

         aGrid.Cells[12,i+1] := Trim(FieldByName('C_DTE').AsString);

         Next;
      end;
   end;

end;

procedure TGB9027S.Del_GBPYWELM(aQry: TAdoQuery; iRow: Integer);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' DELETE FROM GBPYWELM  ');
      Sql.Add(' WHERE YR   = :YR      ');
      Sql.Add('   AND ID   = :ID      ');

      Parameters.ParamByName('YR').Value   := Trim(AdvColumnGrid1.Cells[10, iRow]);
      Parameters.ParamByName('ID').Value   := Trim(AdvColumnGrid1.Cells[0, iRow]);

      ExecSql;
   end;
end;

procedure TGB9027S.SetQry_Gainsamt(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT ID,                                                   ');
      Sql.Add('        NM,                                                   ');
      Sql.Add('        SSN,                                                  ');
      Sql.Add('        IN_DTE                                                ');
      Sql.Add('   FROM GAINSAMT                                              ');
      Sql.Add('  WHERE RTRIM(RET_DTE) IS NULL                                ');
      Sql.Add('    AND COST_UNT_CD = ISNULL(RTRIM(:COST_UNT_CD),COST_UNT_CD) ');
      Sql.Add('    AND SUBSTRING(ID,1,1) NOT IN (''A'', ''B'')               ');
      Sql.Add('    AND LEN(ID) = 7                                           ');            
      if Trim(edtID.Text) <> '' then
         Sql.Add('    AND (ID = :ID OR NM = :NM)                             ');

      Sql.Add('  ORDER BY ID                                                 ');

      Parameters.ParamByName('COST_UNT_CD').Value := GetCode(ccbDeptCd);

      if Trim(edtID.Text) <> '' then
      begin
         Parameters.ParamByName('ID').Value := Trim(edtID.Text);
         Parameters.ParamByName('NM').Value := Trim(edtID.Text);
      end;

      Open;

   end;
end;

procedure TGB9027S.DispGrid_Gainsamt(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then
     exit;

   with aQry do
   begin
      aGrid.RowCount := RecordCount + 1;

      First;
      for i:=0 to RecordCount-1 do
      begin

         aGrid.Cells[0, i+1] := Trim(FieldByName('ID').AsString);
         aGrid.Cells[1, i+1] := Trim(FieldByName('NM').AsString);
         aGrid.Cells[2, i+1] := Copy(Trim(FieldByName('SSN').AsString),1,6) + '-' +
                                Copy(Trim(FieldByName('SSN').AsString),7,7);
         aGrid.Cells[3, i+1] := InsertBar(Trim(FieldByName('IN_DTE').AsString));
         aGrid.Cells[4, i+1] := '';   // 기본금
         aGrid.Cells[5, i+1] := '';   // 추가금
         aGrid.Cells[6, i+1] := '';   // 총지급액
         aGrid.Cells[7, i+1] := '';   // 사용금액
         aGrid.Cells[8, i+1] := '';   // 초과사용금액
         
         aGrid.AddCheckBox(9, i+1,False,False); // 마감여부
//         aGrid.Cells[8, i+1] := '';  // 마감여부

         aGrid.Cells[10, i+1] := sped_Year2.Text;
         aGrid.Cells[11, i+1] := 'I';
         aGrid.Cells[12, i+1] := '';         

         Next;
      end;
   end;
end;

function  TGB9027S.GetCode(aCombo: TColumnComboBox): String;
begin
   Result := '';
   if aCombo.ItemIndex = -1 then
      exit;
   Result := Trim(aCombo.ColumnItems[aCombo.ItemIndex, 1]);
end;

procedure TGB9027S.CalcAmtList(aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   for i:=0 to aGrid.RowCount-1 do
   begin
      if Trim(aGrid.Cells[0, i+1]) = '' then
         exit;

      CalcAmt(aGrid, i+1, AdoQry);
   end;
end;

procedure TGB9027S.CalcAmt(aGrid: TAdvColumnGrid; iRow: Integer; aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add('SELECT AMT_B,               ');
      Sql.Add('       AMT_A,               ');
      Sql.Add('       AMT_B + AMT_A AMT_T  ');
      Sql.Add('  FROM GBPYWELS             ');
      Sql.Add(' WHERE YR = :YR             ');
      Sql.Add('   AND SDTE <= :INDTE1      ');
      Sql.Add('   AND EDTE >= :INDTE2      ');

      Parameters.ParamByName('YR').Value     := Trim(aGrid.Cells[10, iRow]);
      Parameters.ParamByName('INDTE1').Value := DeleteBar(Trim(aGrid.Cells[3, iRow]));
      Parameters.ParamByName('INDTE2').Value := DeleteBar(Trim(aGrid.Cells[3, iRow]));

      Open;

      if RecordCount < 1 then
         exit;

      aGrid.Cells[4, iRow] := IntToStr(aQry.FieldByName('AMT_B').AsInteger);
      aGrid.Cells[5, iRow] := IntToStr(aQry.FieldByName('AMT_A').AsInteger);
      aGrid.Cells[6, iRow] := IntToStr(aQry.FieldByName('AMT_T').AsInteger);

   end;
end;

function  TGB9027S.IsEND_CLS(aQry: TADOQuery; ID, YR: String): Boolean;
begin
   Result := False;

   with aQry do
   begin
      Close;
      SQL.Clear;

      SQL.Add(' SELECT END_CLS  ');
      SQL.Add('   FROM GBPYWELM ');
      SQL.Add('  WHERE ID = :ID ');
      SQL.Add('    AND YR = :YR ');

      Parameters.ParamByName('ID').Value := Trim(ID);
      Parameters.ParamByName('YR').Value := Trim(YR);

      Open;

      if RecordCount < 1 then
         exit;

      if AnsiCompareText(Trim(FieldByName('END_CLS').AsString), 'Y') = 0 then
         Result := True;
   end;

end;

procedure TGB9027S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9027S := nil;
   Action := caFree
end;

procedure TGB9027S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGB9027S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB9027S.BitBtn5Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid2);
   SetQry_GBPYWELS(AdoQry);
   DispGrid_GBPYWELS(AdoQry, AdvColumnGrid2);
end;

procedure TGB9027S.AdvColumnGrid2CellsChanged(Sender: TObject; R: TRect);
begin
   if Trim(AdvColumnGrid2.Cells[6, AdvColumnGrid2.Row]) = '' then
      AdvColumnGrid2.Cells[6, AdvColumnGrid2.Row] := 'U';
end;

procedure TGB9027S.BitBtn1Click(Sender: TObject);
begin
   if (sped_Year1.Text <> nYear) then
   begin
      MessageDlg('당해년도와 작업대상년도가 다르므로 추가할 수 없습니다.', mtInformation,[mbOk],0);
      exit;
   end;

   if (Trim(AdvColumnGrid2.Cells[1, AdvColumnGrid2.RowCount-1]) = '') or
      (Trim(AdvColumnGrid2.Cells[2, AdvColumnGrid2.RowCount-1]) = '') then
   begin
      AdvColumnGrid2.Row := AdvColumnGrid2.RowCount-1;
      AdvColumnGrid2.Col := 1;
      exit;
   end;

   AdvColumnGrid2.RowCount := AdvColumnGrid2.RowCount + 1;
   AdvColumnGrid2.Cells[6, AdvColumnGrid2.RowCount-1] := 'I';
   AdvColumnGrid2.Cells[7, AdvColumnGrid2.RowCount-1] := sped_Year1.Text;
end;

procedure TGB9027S.BitBtn2Click(Sender: TObject);
var
  i, rCnt: Integer;
begin
   if (sped_Year1.Text <> nYear) then
   begin
      MessageDlg('당해년도와 작업대상년도가 다르므로 수정할 수 없습니다.', mtInformation,[mbOk],0);
      exit;
   end;

   rCnt := 0;
   with AdvColumnGrid2 do
   begin
      for i:=0 to RowCount-1 do
      begin
         if Trim(Cells[6, i+1]) = '' then
            Continue;

         if (Trim(Cells[1, i+1]) = '') or
            (Trim(Cells[2, i+1]) = '') then
            Continue;
         try
            Save_GBPYWELS(AdoQry, i+1);
         except
            on E: Exception do
               Continue;
         end;
         Inc(rCnt);
      end;
   end;
   if rCnt > 0 then
   begin
      MessageDlg(Format('%d건의 데이터가 저장되었습니다.', [rCnt]), mtInformation, [mbOk], 0);
      BitBtn5Click(nil);
   end;
end;

procedure TGB9027S.BitBtn3Click(Sender: TObject);
begin
   if (sped_Year1.Text <> nYear) then
   begin
      MessageDlg('당해년도와 작업대상년도가 다르므로 삭제할 수 없습니다.', mtInformation,[mbOk],0);
      exit;
   end;

   if Trim(AdvColumnGrid2.Cells[1, AdvColumnGrid2.Row]) = '' then
   begin
      MessageDlg('삭제할 데이터가 없습니다. ', mtWarning, [mbOk], 0);
      exit;
   end;

   if MessageDlg(Format('%s-%s 기간의 데이터를 삭제하시겠습니까? ', [Trim(AdvColumnGrid2.Cells[1, AdvColumnGrid2.Row]),
                                                                     Trim(AdvColumnGrid2.Cells[2, AdvColumnGrid2.Row])]),
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   if Trim(AdvColumnGrid2.Cells[6, AdvColumnGrid2.Row]) <> '' then
      AdvColumnGrid2.RemoveRows(AdvColumnGrid2.Row, 1)
   else begin
      try
         Del_GBPYWELS(AdoQry, AdvColumnGrid2.Row);
      except
         on E: Exception do
         begin
            MessageDlg('요청하신 데이터를 삭제할 수 없습니다.', mtError, [mbOk], 0);
            exit;
         end;
      end;
      BitBtn5Click(nil);
   end;
   MessageDlg('요청하신 데이터가 삭제되었습니다.', mtInformation, [mbOk], 0);

end;

procedure TGB9027S.BitBtn4Click(Sender: TObject);
begin
   if (sped_Year1.Text <> nYear) then
   begin
      MessageDlg('당해년도와 작업대상년도가 다르므로 작업할 수 없습니다.', mtInformation,[mbOk],0);
      exit;
   end;

   InitGrid(AdvColumnGrid2);
   Auto_CYR(AdoQry, AdvColumnGrid2);
end;

procedure TGB9027S.BitBtn8Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry_GBPYWELM(AdoQry);
   DispGrid_GBPYWELM(AdoQry, AdvColumnGrid1);
end;

procedure TGB9027S.BitBtn9Click(Sender: TObject);
begin
   if (Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.RowCount-1]) = '') then
   begin
      AdvColumnGrid1.Row := AdvColumnGrid1.RowCount-1;
      AdvColumnGrid1.Col := 1;
      exit;
   end;

   AdvColumnGrid1.RowCount := AdvColumnGrid1.RowCount + 1;
   AdvColumnGrid1.Cells[11, AdvColumnGrid1.RowCount-1] := 'I';
   AdvColumnGrid1.Cells[10, AdvColumnGrid1.RowCount-1] := sped_Year2.Text;
   AdvColumnGrid1.Cells[12, AdvColumnGrid1.RowCount-1] := '';   
end;

procedure TGB9027S.AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
begin
   with AdvColumnGrid1 do
   begin
      if Trim(Cells[11, Row]) = '' then
         Cells[11, Row] := 'U';

      Cells[6, Row] := IntToStr( StrToIntDef(Trim(Cells[4, Row]),0) +
                                 StrToIntDef(Trim(Cells[5, Row]),0));
   end;
end;

procedure TGB9027S.BitBtn15Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
   SetQry_Gainsamt(AdoQry);
   DispGrid_Gainsamt(AdoQry, AdvColumnGrid1);
end;

procedure TGB9027S.BitBtn11Click(Sender: TObject);
begin
   if Trim(AdvColumnGrid1.Cells[1, AdvColumnGrid1.Row]) = '' then
   begin
      MessageDlg('삭제할 데이터가 없습니다. ', mtWarning, [mbOk], 0);
      exit;
   end;

   if MessageDlg(Format('해당년도(%s)의 %s(%s) 사원의 데이터를 삭제하시겠습니까? ', [Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]),
                                                                                     Trim(AdvColumnGrid1.Cells[1, AdvColumnGrid1.Row]),
                                                                                     Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row])]),
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   if Trim(AdvColumnGrid1.Cells[10, AdvColumnGrid1.Row]) <> '' then
      AdvColumnGrid1.RemoveRows(AdvColumnGrid1.Row, 1)
   else begin
      try
         Del_GBPYWELM(AdoQry, AdvColumnGrid1.Row);
      except
         on E: Exception do
         begin
            MessageDlg('요청하신 데이터를 삭제할 수 없습니다.', mtError, [mbOk], 0);
            exit;
         end;
      end;
      BitBtn8Click(nil);
   end;
   MessageDlg('요청하신 데이터가 삭제되었습니다.', mtInformation, [mbOk], 0);
end;

procedure TGB9027S.BitBtn10Click(Sender: TObject);
var
  i, rCnt: Integer;
begin
   rCnt := 0;
   with AdvColumnGrid1 do
   begin
      for i:=0 to RowCount-1 do
      begin
         if Trim(Cells[11, i+1]) = '' then
            Continue;

         if (Trim(Cells[0, i+1]) = '') then
            Continue;

         if (IsEND_CLS(AdoQry, Trim(Cells[0, i+1]), Trim(Cells[10, i+1]))) and
            (Trim(AdvColumnGrid1.Cells[12, i+1]) <> '' ) then
            Continue;

         try
            Save_GBPYWELM(AdoQry, i+1);
         except
            on E: Exception do
               Continue;
         end;
         Inc(rCnt);
      end;
   end;
   if rCnt > 0 then
   begin
      MessageDlg(Format('%d건의 데이터가 저장되었습니다.', [rCnt]), mtInformation, [mbOk], 0);
      BitBtn8Click(nil);
   end;
end;

procedure TGB9027S.BitBtn14Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '정산작업중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      CalcAmtList(AdvColumnGrid1);
    Finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;
end;

procedure TGB9027S.BitBtn13Click(Sender: TObject);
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

procedure TGB9027S.AdvColumnGrid2CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := (sped_Year1.Text = nYear);
end;

procedure TGB9027S.sped_Year2Change(Sender: TObject);
begin
    BitBtn15.Enabled := (sped_Year2.Text = nYear);
    BitBtn14.Enabled := (sped_Year2.Text = nYear);
    BitBtn10.Enabled := (sped_Year2.Text = nYear);
    BitBtn11.Enabled := (sped_Year2.Text = nYear);
end;


procedure TGB9027S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
var
  IsValue: Boolean;
begin
   CanEdit := False;

   if (Trim(AdvColumnGrid1.Cells[10, ARow]) <> nYear) then
      exit;

   AdvColumnGrid1.GetCheckBoxState(9, ARow, IsValue);

   if (IsValue) and (Trim(AdvColumnGrid1.Cells[12, ARow]) <> '') then
      exit;

   if not (ACol in [4,5,7,8,9]) then
      exit;

   CanEdit := True;
end;

procedure TGB9027S.AdvColumnGrid1CheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
   if ACol = 9 then
      if Trim(AdvColumnGrid1.Cells[11, ARow]) = '' then
         AdvColumnGrid1.Cells[11, ARow] := 'U';
end;

end.
