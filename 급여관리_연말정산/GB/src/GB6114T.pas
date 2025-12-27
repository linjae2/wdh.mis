unit GB6114T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ComCtrls, Grids, BaseGrid, AdvGrid, Gauges, StdCtrls, Buttons,
   ExtCtrls, DB, ADODB, AdvCombo, ColCombo, AdvObj;

type
   TGB6114S = class(TForm)
      Panel5: TPanel;
      Image1: TImage;
      Label2: TLabel;
      Label9: TLabel;
      Label1: TLabel;
      bbt_Closes: TBitBtn;
      dtp_frdate: TDateTimePicker;
      dtp_todate: TDateTimePicker;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      Panel2: TPanel;
      Image5: TImage;
      Label10: TLabel;
      Gauge1: TGauge;
      bbt_Select: TBitBtn;
      bbt_Saveto: TBitBtn;
      bbt_Update: TBitBtn;
      dtp_payday: TDateTimePicker;
      sg_Grid1: TAdvStringGrid;
      StatusBar1: TStatusBar;
      ADOQuery1: TADOQuery;
      Image4: TImage;
      Label7: TLabel;
      cb_deptcd: TColumnComboBox;
      CDSet1: TADOQuery;
      Label3: TLabel;
      Edit1: TEdit;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      Svdlg_File: TSaveDialog;
      ADOQuery2: TADOQuery;
      procedure FormShow(Sender: TObject);
      procedure bbt_SavetoClick(Sender: TObject);
      procedure sg_Grid1GetAlignment(Sender: TObject; ARow,
         ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure bbt_ClosesClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_SelectClick(Sender: TObject);
      procedure sg_Grid1CanEditCell(Sender: TObject; ARow,
         ACol: Integer; var CanEdit: Boolean);
      procedure bbt_UpdateClick(Sender: TObject);
      procedure sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure Edit1KeyPress(Sender: TObject; var Key: Char);
   private
      { Private declarations }
      WOK_YEAR2: Integer; ///단수근속연
      WOK_MON2: Integer; // 단수근속월
      WOK_YEAR1: Integer; //누진근속연
      WOK_MON1: Integer; //누진근속월
      WOK_YEAR: Integer; //퇴직수당근속연
      WOK_MON: Integer; //퇴직수당근속월
      WOK_MON_S, WOK_YEAR_S: Integer; //퇴직수당근속월
      s_HALF_DATE: string;
      Select_Row: Integer;
      procedure AdvStringGrid1_Clear_Pro;
      procedure CDSet_Open_procedure(ID: string);
      procedure Grid_Title_Setting;
      procedure fn_get_in_ret(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
      function  CDSet1_Open_Procedure(ID, MID_DT, ADJMT_DT: string): Integer;
      procedure Open_Procedure(ID: string);
      procedure CDSet_GBRETMIT_Open_procedure;
      procedure Delete_GBRETMIT(ID, MID_DT, ADJMT_DT: string);
      function Delete_GBRETDTT(ID, RET_DT, ADJMT_DT: string): Integer;
      function MaxCount_Return: Integer;
   public
      { Public declarations }
   end;

var
   GB6114S: TGB6114S;

implementation

{$R *.dfm}

uses GBDMT, mUtils, comfunc;

procedure TGB6114S.AdvStringGrid1_Clear_Pro;
var
   I, II: Integer;
begin
   with sg_Grid1 do
   begin
      for I := 0 to ColCount - 1 do
      begin
         for II := 1 to RowCount - 1 do
         begin
            Cells[I, II] := '';
         end;
      end;
      RowCount := 2;
      ColCount := 30;
      FixedCols := 4;
      FixedRows := 1;
   end;
end;

procedure TGB6114S.FormShow(Sender: TObject);
begin
   Select_Row := 1;
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_frdate.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   dtp_todate.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   dtp_payday.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.CDSet_Sysdate.Active := False;
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
      Sql.Add('  WHERE GA_YN IS NOT NULL ');
      Sql.Add('  ORDER BY DEPT_NM,CONVERT(INT,GA_YN),SEQ1 ');
      Open;
      cb_deptcd.ComboItems.Clear;
      First;
      while not Eof do
      begin
         with cb_deptcd.ComboItems.Add do
         begin
            Strings.Add(FieldByName('DEPT_NM').AsString);
            Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
      end;
   end;
   Grid_Title_Setting;
end;

procedure TGB6114S.Grid_Title_Setting;
var
   nCol: Integer;
begin
   AdvStringGrid1_Clear_Pro;
   with sg_Grid1 do
   begin
      Cells[0, 0] := 'NO';
      Cells[1, 0] := '소속부서';
      Cells[2, 0] := '개인번호';
      Cells[3, 0] := '성    명';
      Cells[4, 0] := '직급-호봉';
      Cells[5, 0] := '입사일자';
      Cells[6, 0] := '퇴직일자';
      Cells[7, 0] := '정산일자';
      Cells[8, 0] := '중간정산일자';
      Cells[9, 0] := '중간정산일자';
      Cells[10, 0] := '퇴  직  사  유';
      Cells[11, 0] := '단수년수';
      Cells[12, 0] := '단수월수';
      Cells[13, 0] := '누진년수';
      Cells[14, 0] := '누진월수';
      Cells[15, 0] := '근속년수';
      Cells[16, 0] := '근속월수';
      Cells[17, 0] := '실근속월수';
      Cells[18, 0] := '상 여 금';
      Cells[19, 0] := '월차수당';
      Cells[20, 0] := '급식비환입';
      Cells[21, 0] := '교통비환입';
      Cells[22, 0] := '월차수당환입';
      Cells[23, 0] := '건강보험환입';
      Cells[24, 0] := '급여 환입';
      Cells[25, 0] := '퇴직전환금';
      Cells[26, 0] := '세액공제환입';
      Cells[27, 0] := '채권압류금환입';
      Cells[28, 0] := '';
   end;
   for nCol := 0 to sg_Grid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid1, nCol);
   end;
   sg_Grid1.ColWidths[28] := 0;
   sg_Grid1.ColWidths[29] := 0;
end;

///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/

procedure TGB6114S.fn_get_in_ret(JOBTYPE_CD, IN_HOSPI_DT, MID_RET_DT, MID_RET_DT2, ADJMT_DT: string);
var
   Start_Date: string;
   T_Work_Month, Temp_Month: Integer;
   PG_Date1, PG_Date2: string;
   PG_SDate1, PG_SDate2: string; //정산시작일자
   Half_Date: string;
begin
   PG_Date1 := '';
   PG_Date2 := '';
   s_HALF_DATE := '';
   PG_SDate1 := ''; {퇴직금정산시작일자}
   PG_SDate2 := ''; {퇴직수당정산시작일자}
   WOK_YEAR2 := 0;
   WOK_MON2 := 0; // 단수근속월
   WOK_YEAR1 := 0; //누진근속연
   WOK_MON1 := 0; //누진근속월
   WOK_YEAR := 0; //퇴직수당근속연
   WOK_MON := 0; //퇴직수당근속월
   WOK_MON_S := 0;
   WOK_YEAR_S := 0;

   Half_Date := ''; {누진기초일자}
   if (Trim(JOBTYPE_CD) = '23') then ///임상교수
      Half_Date := '19951231'
   else
      Half_Date := '20010831';

   PG_SDate1 := Trim(IN_HOSPI_DT); //퇴직금정산시작일자 입사일자로
   PG_SDate2 := Trim(IN_HOSPI_DT); //퇴직수당정산일자 입사일자로

   if (Trim(MID_RET_DT) <> '') or (Trim(MID_RET_DT2) <> '') then
   begin
      // 퇴직수당,퇴직금 지급 정산일자 : 98년,99년,00년,01년12월

      // 퇴직금만 지급 정산일자        : 01년8월,02년,03년
      PG_Date1 := Trim(MID_RET_DT); //1차정산
      PG_Date2 := Trim(MID_RET_DT2); //2차정산
      // 퇴직수당,퇴직금 지급 정산일자 : 98년,99년,00년,01,12월 checking
      if ((Copy(PG_Date1, 1, 4) = '1998') or
         (Copy(PG_Date1, 1, 4) = '1999') or
         (Copy(PG_Date1, 1, 4) = '2000') or
         (Copy(PG_Date1, 1, 6) = '200112') or
         (Copy(PG_Date2, 1, 4) = '1998') or
         (Copy(PG_Date2, 1, 4) = '1999') or
         (Copy(PG_Date2, 1, 4) = '2000') or
         (Copy(PG_Date2, 1, 6) = '200112')) then
      begin
         if Trim(MID_RET_DT) > Trim(MID_RET_DT2) then
         begin
            PG_SDate1 := Trim(MID_RET_DT); //퇴직금정산시작
            PG_SDate2 := Trim(MID_RET_DT); //퇴직수당정산시작
         end
         else
         begin
            PG_SDate1 := Trim(MID_RET_DT2);
            PG_SDate2 := Trim(MID_RET_DT2);
         end;
         //
      end;
      // 퇴직금만 지급 정산일자        : 01년8월,02년,03년
      if ((Copy(PG_Date1, 1, 4) = '2003') or
         (Copy(PG_Date1, 1, 4) = '2002') or
         (Copy(PG_Date1, 1, 6) = '200108') or
         (Copy(PG_Date2, 1, 4) = '2003') or
         (Copy(PG_Date2, 1, 4) = '2002') or
         (Copy(PG_Date2, 1, 6) = '200108')) then
      begin
         if Trim(MID_RET_DT) > Trim(MID_RET_DT2) then
         begin
            PG_SDate1 := Trim(MID_RET_DT); //퇴직금시작
         end
         else
         begin
            PG_SDate1 := Trim(MID_RET_DT2); //퇴직금
         end;
      end;

      // 퇴직금정산일자,퇴직수당정산일자가 모두 있는경우
      if (Trim(PG_SDate1) <> '') or (Trim(PG_SDate2) <> '') then
      begin
         //퇴직금에 대한 근속 연월 계산...
         //누진/단수 개월수 계산
         if PG_SDate1 < PG_SDate2 then
            PG_SDate1 := PG_SDate2;
         if PG_SDate1 <= Half_Date then
         begin
            //누진 년월
            s_HALF_DATE := Half_Date;
            T_Work_Month := Get_Wrok_Month(PG_SDate1, Half_Date);
            //if Copy(PG_SDate1,7,2) < Copy(Half_Date,7,2) then  T_Work_Month := T_Work_Month + 1;
            //WOK_MON1 := Trunc((T_Work_Month) mod 12 );
            WOK_MON1 := T_Work_Month;
            WOK_YEAR1 := Trunc(T_Work_Month / 12);
            //단수 년월
            //T_Work_Month := Get_Wrok_Month(Get_Wrok_Day(Half_Date),ADJMT_DT);
            T_Work_Month := Get_Wrok_Month(Half_Date, ADJMT_DT);
            //if Copy(Half_Date,7,2) < Copy(ADJMT_DT,7,2) then  T_Work_Month := T_Work_Month + 1;
            //WOK_MON2 := Trunc((T_Work_Month) mod 12 );
            WOK_MON2 := T_Work_Month;
            WOK_YEAR2 := Trunc(T_Work_Month / 12);

            //퇴직수당에 대한 근속 연월 계산...
            T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
            if Copy(IN_HOSPI_DT, 7, 2) < Copy(ADJMT_DT, 7, 2) then
               T_Work_Month := T_Work_Month + 1;
            WOK_MON := T_Work_Month;
            WOK_YEAR := Trunc(T_Work_Month / 12);
         end
         else
         begin
            //단수연월
            T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT);
            if Copy(PG_SDate1, 7, 2) < Copy(ADJMT_DT, 7, 2) then
               T_Work_Month := T_Work_Month + 1;
            WOK_MON2 := T_Work_Month;
            WOK_YEAR2 := Trunc(T_Work_Month / 12);
            //누진연월
            WOK_MON1 := 0;
            WOK_YEAR1 := 0;
            //퇴직수당에 대한 근속 연월 계산...
            T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
            if Copy(IN_HOSPI_DT, 7, 2) < Copy(ADJMT_DT, 7, 2) then
               T_Work_Month := T_Work_Month + 1;
            WOK_MON := T_Work_Month;
            WOK_YEAR := Trunc(T_Work_Month / 12);
         end;

      end;
   end ///중간정산일자가 있는경우
   else
   begin

      //퇴직금에 대한 근속 연월 계산...
      //누진/단수 개월수 계산
      if PG_SDate1 <= Half_Date then
      begin
         //누진
         s_HALF_DATE := Half_Date;
         T_Work_Month := Get_Wrok_Month(PG_SDate1, Half_Date);
         //if Copy(PG_SDate1,7,2) < Copy(Half_Date,7,2) then  T_Work_Month := T_Work_Month + 1;
         WOK_MON1 := T_Work_Month;
         //WOK_MON1 := Trunc(T_Work_Month mod 12 );
         WOK_YEAR1 := Trunc(T_Work_Month / 12);
         //단수
         //Half_Date := Get_Wrok_Day(Half_Date);
         T_Work_Month := Get_Wrok_Month(Half_Date, ADJMT_DT);
         if Copy(Half_Date, 7, 2) < Copy(ADJMT_DT, 7, 2) then
            T_Work_Month := T_Work_Month + 1;
         //WOK_MON2 := Trunc(T_Work_Month mod 12 );
         WOK_MON2 := T_Work_Month;
         WOK_YEAR2 := Trunc(T_Work_Month / 12);

         //퇴직수당에 대한 근속 연월 계산...
         T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
         //if Copy(IN_HOSPI_DT,7,2) < Copy(ADJMT_DT,7,2) then  T_Work_Month := T_Work_Month + 1;
         WOK_MON := T_Work_Month;
         WOK_YEAR := Trunc(T_Work_Month / 12);
      end
      else
      begin
         //단수
         T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT);
         if Copy(PG_SDate1, 7, 2) < Copy(ADJMT_DT, 7, 2) then
            T_Work_Month := T_Work_Month + 1;
         WOK_MON2 := T_Work_Month;
         //WOK_MON2 := Trunc((T_Work_Month) mod 12 );
         WOK_YEAR2 := Trunc(T_Work_Month / 12);
         //퇴직수당에 대한 근속 연월 계산...
         T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
         if Copy(IN_HOSPI_DT, 7, 2) < Copy(ADJMT_DT, 7, 2) then
            T_Work_Month := T_Work_Month + 1;
         WOK_MON := T_Work_Month;
         WOK_YEAR := Trunc(T_Work_Month / 12);
      end;
   end;
   T_Work_Month := Get_Wrok_Month(IN_HOSPI_DT, ADJMT_DT);
   if Copy(IN_HOSPI_DT, 7, 2) < Copy(ADJMT_DT, 7, 2) then
      T_Work_Month := T_Work_Month + 1;
   WOK_MON_S := T_Work_Month;
   if Trunc(T_Work_Month mod 12) > 5 then
   begin
      WOK_YEAR := WOK_YEAR + 1;
      WOK_MON := T_Work_Month + (12 - Trunc(T_Work_Month mod 12));
   end;
   if WOK_MON1 <> 0 then
      WOK_MON2 := WOK_MON2 + (WOK_MON - (WOK_MON1 + WOK_MON2));
   T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT);
   if Copy(PG_SDate1, 7, 2) < Copy(ADJMT_DT, 7, 2) then
      T_Work_Month := T_Work_Month + 1;
   WOK_YEAR_S := Trunc(T_Work_Month / 12);
   if Trunc(T_Work_Month mod 12) > 5 then
      WOK_YEAR_S := WOK_YEAR_S + 1;
end;

procedure TGB6114S.CDSet_Open_procedure(ID: string);
var
   nRow: Integer;
begin
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.*,DEPT_NM,CODNAME FROM GBSALBCT A , CCDEPART B, ');
      Sql.Add(' ( SELECT CCD,CODNAME FROM CCCODEST  ');
      Sql.Add('   WHERE  CODEGUBN = ''007'' ) C ');
      Sql.Add(' WHERE 1 = 1 ');
      if Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]) <> '' then
         Sql.Add('   AND A.COST_UNT_CD = ' + '''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1] + ''' ');
      Sql.Add('   AND A.COST_UNT_CD *= B.DEPT_CD ');
      Sql.Add('   AND A.POSRK_CD *= C.CCD ');
      if Trim(ID) <> '' then
         Sql.Add('   AND (A.ID = ' + '''' + Trim(ID) + '''  OR A.NM = ' + '''' + Trim(ID) + ''') ');
      Sql.Add('   ORDER BY A.ID   ');
      Open;
      //AdvStringGrid1_Clear_Pro;
      nRow := MaxCount_Return;
      sg_Grid1.RowCount := nRow + 1;
      bbt_Update.Enabled := True;
      First;
      while not Eof do
      begin
         with sg_Grid1 do
         begin
            fn_get_in_ret(FieldByName('JOBTYPE_CD').AsString,
               FieldByName('IN_HOSPI_DT').AsString,
               FieldByName('RET_M_NY').AsString,
               FieldByName('RET_M_NY2').AsString,
               DateToStr2(dtp_payday.Date));
            Cells[0, nRow] := IntToStr(nRow);
            Cells[1, nRow] := FieldByName('DEPT_NM').AsString;
            Cells[2, nRow] := FieldByName('ID').AsString;
            Cells[3, nRow] := FieldByName('NM').AsString;
            Cells[4, nRow] := FieldByName('CODNAME').AsString + '/' + FieldByName('NEW_PYSTEP').AsString;
            Cells[5, nRow] := InsertBar(FieldByName('IN_HOSPI_DT').AsString);
            Cells[6, nRow] := InsertBar(FieldByName('RET_DT').AsString);
            Cells[7, nRow] := InsertBar(DateToStr2(dtp_payday.Date));
            if Trim(FieldByName('RET_M_NY').AsString) <> '' then
               Cells[8, nRow] := InsertBar(FieldByName('RET_M_NY').AsString);
            if Trim(FieldByName('RET_M_NY2').AsString) <> '' then
               Cells[9, nRow] := InsertBar(FieldByName('RET_M_NY2').AsString);
            Cells[10, nRow] := '';
            Cells[11, nRow] := IntToStr(WOK_YEAR2);
            Cells[12, nRow] := IntToStr(WOK_MON2);
            Cells[13, nRow] := IntToStr(WOK_YEAR1);
            Cells[14, nRow] := IntToStr(WOK_MON1);
            Cells[15, nRow] := IntToStr(WOK_YEAR);
            Cells[16, nRow] := IntToStr(WOK_MON);
            Cells[17, nRow] := IntToStr(WOK_MON_S);
            Cells[28, nRow] := s_HALF_DATE;
            Cells[29, nRow] := IntToStr(WOK_YEAR_S);
         end;
         INC(nRow);
         sg_Grid1.RowCount := nRow;
         Next;
      end;
   end;
   for nRow := 0 to sg_Grid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid1, nRow);
   end;
   sg_Grid1.ColWidths[28] := 0;
   sg_Grid1.ColWidths[29] := 0;
end;

procedure TGB6114S.CDSet_GBRETMIT_Open_procedure;
var
   nRow: Integer;
begin
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.*,DEPT_NM,CODNAME FROM GBRETMIT A , CCDEPART B, ');
      Sql.Add(' ( SELECT CCD,CODNAME FROM CCCODEST  ');
      Sql.Add('   WHERE  CODEGUBN = ''007'' ) C ');
      Sql.Add(' WHERE (MID_RET_DT >= ' + '''' + Trim(DateToStr2(dtp_frdate.Date)) + '''  ');
      Sql.Add('   AND MID_RET_DT <= ' + '''' + Trim(DateToStr2(dtp_todate.Date)) + ''' ) ');
      if Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 0]) <> '' then
         Sql.Add('   AND A.COST_UNT_CD = ' + '''' + cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1] + ''' ');
      Sql.Add('   AND A.COST_UNT_CD *= B.DEPT_CD ');
      Sql.Add('   AND A.POSRK_CD *= C.CCD ');
      if Trim(Edit1.Text) <> '' then
         Sql.Add('   AND (A.ID = ' + '''' + Trim(Edit1.Text) + '''  OR A.NM = ' + '''' + Trim(Edit1.Text) + ''') ');
      Sql.Add('   ORDER BY A.ID   ');
      Open;
      AdvStringGrid1_Clear_Pro;
      nRow := 1;
      First;
      while not Eof do
      begin
         with sg_Grid1 do
         begin
            Cells[0, nRow] := IntToStr(nRow);
            Cells[1, nRow] := FieldByName('DEPT_NM').AsString;
            Cells[2, nRow] := FieldByName('ID').AsString;
            Cells[3, nRow] := FieldByName('NM').AsString;
            Cells[4, nRow] := FieldByName('CODNAME').AsString + '/' + FieldByName('PYSTEP').AsString;
            Cells[5, nRow] := InsertBar(FieldByName('IN_HOSPI_DT').AsString);
            Cells[6, nRow] := ''; //InsertBar(FieldByName('RET_DT').AsString);
            Cells[7, nRow] := InsertBar(FieldByName('ADJMT_DT').AsString);
            if Trim(FieldByName('MID_RET_DT').AsString) <> '' then
               Cells[8, nRow] := InsertBar(FieldByName('MID_RET_DT').AsString);
            if Trim(FieldByName('MID_RET_DT2').AsString) <> '' then
               Cells[9, nRow] := InsertBar(FieldByName('MID_RET_DT2').AsString);
            Cells[10, nRow] := FieldByName('RET_RSN').AsString;
            Cells[11, nRow] := IntToStr(FieldByName('ACCU_RET_M1_YR').AsInteger);
            Cells[12, nRow] := IntToStr(FieldByName('ACCU_RET_M1_MON').AsInteger);
            Cells[13, nRow] := IntToStr(FieldByName('ACCU_RET_M2_YR').AsInteger);
            Cells[14, nRow] := IntToStr(FieldByName('ACCU_RET_M2_MON').AsInteger);
            Cells[15, nRow] := IntToStr(FieldByName('ACCU_RET_M3_YR').AsInteger);
            Cells[16, nRow] := IntToStr(FieldByName('ACCU_RET_M3_MON').AsInteger);
            Cells[17, nRow] := IntToStr(FieldByName('ACCU_MON').AsInteger);
            Cells[18, nRow] := IntToStr(FieldByName('B_OTH_PY').AsInteger);
            Cells[19, nRow] := IntToStr(FieldByName('NOREST_RET').AsInteger);
            Cells[10, nRow] := IntToStr(FieldByName('MEAL_SPRT_RET').AsInteger);
            Cells[21, nRow] := IntToStr(FieldByName('TRAF_SPRT_RET').AsInteger);
            Cells[22, nRow] := IntToStr(FieldByName('NOREST_RET').AsInteger);
            Cells[23, nRow] := IntToStr(FieldByName('CAREINS_MN').AsInteger);
            Cells[24, nRow] := IntToStr(FieldByName('PY_RET').AsInteger);
            Cells[25, nRow] := IntToStr(FieldByName('NPEN_BON').AsInteger);
            Cells[26, nRow] := IntToStr(FieldByName('TAX_RET').AsInteger);
            Cells[27, nRow] := IntToStr(FieldByName('CREDIT_ATTMONY').AsInteger);
            Cells[28, nRow] := Trim(FieldByName('HALF_DATE').AsString);
            Cells[29, nRow] := Trim(FieldByName('ACCU_YR').AsString);
         end;
         INC(nRow);
         sg_Grid1.RowCount := nRow;
         Next;
      end;
   end;
   for nRow := 0 to sg_Grid1.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid1, nRow);
   end;
   sg_Grid1.ColWidths[28] := 0;
   sg_Grid1.ColWidths[29] := 0;
end;

procedure TGB6114S.bbt_SavetoClick(Sender: TObject);
begin
   //Grid_Title_Setting;
   if Trim(Edit1.Text) <> '' then
      CDSet_Open_procedure(Trim(Edit1.Text));
end;

procedure TGB6114S.sg_Grid1GetAlignment(Sender: TObject; ARow,
   ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   with sg_Grid1 do
   begin
      if (ARow = 0) then
         HAlign := taCenter
      else
      begin
         HAlign := taLeftJustify;
         if ACol in [0, 2, 4, 5, 6, 7, 8, 9] then
            HAlign := taCenter;
         if ACol >= 10 then
            HAlign := taRightJustify;
      end;
   end;
end;

procedure TGB6114S.bbt_ClosesClick(Sender: TObject);
begin
   Close;
end;

procedure TGB6114S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB6114S := nil;
   Action := caFree;
end;

procedure TGB6114S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_DELETE then
   begin
      cb_deptcd.ItemIndex := -1;
   end;
end;

procedure TGB6114S.bbt_SelectClick(Sender: TObject);
begin
   Grid_Title_Setting;
   CDSet_GBRETMIT_Open_procedure;
end;

procedure TGB6114S.sg_Grid1CanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   if ARow > 0 then
   begin
      if ACol >= 7 then
         CanEdit := True;
   end;
end;

procedure TGB6114S.bbt_UpdateClick(Sender: TObject);
var
   nRow, nCol, i: Integer;
begin

   //CDSet1_Open_Procedure('','');
   if Trim(sg_Grid1.Cells[0, 1]) = '' then
      Exit;
   Gauge1.MinValue := 0;
   Gauge1.MaxValue := sg_Grid1.RowCount - 1;

   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      with sg_Grid1 do
      begin
         if Trim(sg_Grid1.Cells[0, nRow]) <> '' then
         begin
            try
               Delete_GBRETMIT(Trim(Cells[2, nRow]), DeleteBar(Trim(Cells[6, nRow])), DateToStr2(dtp_payday.Date));
               Open_Procedure(Trim(Cells[2, nRow]));
               if CDSet1_Open_Procedure(Trim(Cells[2, nRow]), DeleteBar(Trim(Cells[6, nRow])), DateToStr2(dtp_payday.Date)) > 0
                  then
                  CDSet1.Edit
               else
                  CDSet1.Append;
               CDSet1.FieldByName('ID').AsString := Trim(Cells[2, nRow]);
               CDSet1.FieldByName('ADJMT_DT').AsString := DateToStr2(dtp_payday.Date);
               CDSet1.FieldByName('MID_RET_DT').AsString := DeleteBar(Trim(Cells[7, nRow]));
               CDSet1.FieldByName('JOBTYPE_CD').AsString := Trim(ADOQuery1.FieldByName('JOBTYPE_CD').AsString);
               CDSet1.FieldByName('NM').AsString := Trim(ADOQuery1.FieldByName('NM').AsString);
               CDSet1.FieldByName('SSN').AsString := Trim(ADOQuery1.FieldByName('SSN').AsString);
               CDSet1.FieldByName('JOBTYPE1_CD').AsString := Trim(ADOQuery1.FieldByName('JOBTYPE1_CD').AsString);
               CDSet1.FieldByName('POSRK_CD').AsString := Trim(ADOQuery1.FieldByName('POSRK_CD').AsString);
               CDSet1.FieldByName('COST_UNT_CD').AsString := Trim(ADOQuery1.FieldByName('COST_UNT_CD').AsString);
               CDSet1.FieldByName('CU_DUTY_CD').AsString := Trim(ADOQuery1.FieldByName('CU_DUTY_CD').AsString);
               CDSet1.FieldByName('PYSTEP').AsString := Trim(ADOQuery1.FieldByName('NEW_PYSTEP').AsString);
               CDSet1.FieldByName('IN_HOSPI_DT').AsString := Trim(ADOQuery1.FieldByName('IN_HOSPI_DT').AsString);
               CDSet1.FieldByName('TELEPHONE').AsString := Trim(ADOQuery1.FieldByName('TELEPHONE').AsString);
               CDSet1.FieldByName('ADDR').AsString := Trim(ADOQuery1.FieldByName('ZIPNAME').AsString);
               CDSet1.FieldByName('RET_RSN').AsString := Trim(Cells[9, nRow]);

               CDSet1.FieldByName('ACCU_RET_M1_YR').AsInteger := StrToIntDef(Cells[11, nRow], 0);
               CDSet1.FieldByName('ACCU_RET_M1_MON').AsInteger := StrToIntDef(Cells[12, nRow], 0);
               CDSet1.FieldByName('ACCU_RET_M2_YR').AsInteger := StrToIntDef(Cells[13, nRow], 0);
               CDSet1.FieldByName('ACCU_RET_M2_MON').AsInteger := StrToIntDef(Cells[14, nRow], 0);
               CDSet1.FieldByName('ACCU_RET_M3_YR').AsInteger := StrToIntDef(Cells[15, nRow], 0);
               CDSet1.FieldByName('ACCU_RET_M3_MON').AsInteger := StrToIntDef(Cells[16, nRow], 0);
               CDSet1.FieldByName('ACCU_MON').AsInteger := StrToIntDef(Cells[17, nRow], 0);
               CDSet1.FieldByName('B_OTH_PY').AsInteger := StrToIntDef(Cells[18, nRow], 0);
               CDSet1.FieldByName('NOREST_RET').AsInteger := StrToIntDef(Cells[19, nRow], 0);
               CDSet1.FieldByName('MEAL_SPRT_RET').AsInteger := StrToIntDef(Cells[10, nRow], 0);
               CDSet1.FieldByName('TRAF_SPRT_RET').AsInteger := StrToIntDef(Cells[21, nRow], 0);
               CDSet1.FieldByName('NOREST_RET').AsInteger := StrToIntDef(Cells[22, nRow], 0);
               CDSet1.FieldByName('CAREINS_MN').AsInteger := StrToIntDef(Cells[23, nRow], 0);
               CDSet1.FieldByName('PY_RET').AsInteger := StrToIntDef(Cells[24, nRow], 0);
               CDSet1.FieldByName('NPEN_BON').AsInteger := StrToIntDef(Cells[25, nRow], 0);
               CDSet1.FieldByName('TAX_RET').AsInteger := StrToIntDef(Cells[26, nRow], 0);
               CDSet1.FieldByName('CREDIT_ATTMONY').AsInteger := StrToIntDef(Cells[27, nRow], 0);
               CDSet1.FieldByName('HALF_DATE').AsString := Trim(Cells[28, nRow]);
               CDSet1.FieldByName('ACCU_YR').AsInteger := StrToIntDef(Cells[29, nRow], 0);
               CDSet1.FieldByName('EDIT_DT').AsString := DateToStr2(NOW);
               CDSet1.FieldByName('EDIT_ID').AsString := s_UserId;
               CDSet1.Post;
               // 급여 기본에서 중간정산일자에 넣도록 하자ㅏ고요...
               with ADOQuery1 do
               begin
                  Sql.Clear;
                  Sql.Add('SELECT * FROM GBRETMIT ');
                  Sql.Add('WHERE RTRIM(MID_RET_DT) IS NOT NULL ');
                  Sql.Add('  AND ID = :SID ');
                  Sql.Add('ORDER BY  MID_RET_DT ');
                  Parameters.ParamByName('SID').Value := CDSet1.FieldByName('ID').AsString;
                  Open;
                  if RecordCount > 0 then
                  begin
                     i := 1;
                     First;
                     while not Eof do
                     begin
                        with ADOQuery2 do
                        begin
                           Sql.Clear;
                           Sql.Add('UPDATE GBSALBCT SET ');
                           if i = 1 then
                              Sql.Add(' RET_M_NY = :RET_M_NY ')
                           else
                              Sql.Add(' RET_M_NY2 = :RET_M_NY ');
                           Sql.Add('WHERE ID = :SID ');
                           Parameters.ParamByName('SID').Value := CDSet1.FieldByName('ID').AsString;
                           Parameters.ParamByName('RET_M_NY').Value := CDSet1.FieldByName('MID_RET_DT').AsString;
                           ExecSql;
                        end;
                        INC(i);
                        Next;
                     end;
                  end;
               end;
            except
               on E: Exception do
               begin
               end;
            end;
         end;
         Gauge1.Progress := nRow;
      end;
   end;
end;

function TGB6114S.CDSet1_Open_Procedure(ID, MID_DT, ADJMT_DT: string): Integer;
var
   iResult: Integer;
begin
   iResult := -1;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GBRETMIT ');
      Sql.Add('  WHERE 1  =  1 ');
      if Trim(MID_DT) <> '' then
         Sql.Add('   AND MID_RET_DT = ' + '''' + Trim(MID_DT) + ''' ');
      if Trim(ADJMT_DT) <> '' then
         Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
      if Trim(ID) <> '' then
         Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
      Open;
      if RecordCount > 0 then
         iResult := 1
   end;
   Result := iResult;
end;

procedure TGB6114S.Delete_GBRETMIT(ID, MID_DT, ADJMT_DT: string);
begin
//2015.06.19 GBRETMIT(중간퇴직내역) 데이터가 전체 날아가는 걸 방지하기 위해-S
if Trim(ID) = '' then
begin
     showmessage('<주의, TGB6114S> 대상자 사번이 입력되지 않았습니다.');
     exit;
end;
//2015.06.19 GBRETMIT(중간퇴직내역) 데이터가 전체 날아가는 걸 방지하기 위해-E
   with ADOQuery2 do
   begin
      Sql.Clear;
      Sql.Add(' Delete FROM GBRETMIT ');
      Sql.Add('  WHERE 1  =  1 ');
      if Trim(MID_DT) <> '' then
         Sql.Add('   AND MID_RET_DT = ' + '''' + Trim(MID_DT) + ''' ');
      if Trim(ADJMT_DT) <> '' then
         Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
      if Trim(ID) <> '' then
         Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
      ExecSql;
   end;
end;

procedure TGB6114S.Open_Procedure(ID: string);
begin
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.*,B.HOUSE_TEL TELEPHONE,D.ZIPNM + '' '' + BUNJI + '' '' + HO + '' '' + B.ADDR ZIPNAME  ');
      Sql.Add('   FROM GBSALBCT A,GAINSAMT B,GAZIPNOT D ');
      Sql.Add(' WHERE 1  =  1 ');
      Sql.Add('   AND A.ID = B.ID ');
      Sql.Add('   AND A.ADDR_ZIP *= D.ZIPCODE ');
      if Trim(ID) <> '' then
         Sql.Add('   AND A.ID = ' + '''' + Trim(ID) + ''' ');
      Open;
   end;
end;

procedure TGB6114S.sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
begin
   if ARow > 0 then
   begin
      Select_Row := ARow;
   end;
end;

procedure TGB6114S.BitBtn1Click(Sender: TObject);
var
   nRow: Integer;
begin
   if MessageBox(0, '선택한 퇴직 대상자를 삭제하시겠습니까?',
                    '대상자 삭제', MB_YESNO + MB_ICONQUESTION + MB_TASKMODAL) = IDNO then
   begin
      Exit;
   end;

   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      if nRow = Select_Row then
      begin
         sg_Grid1.RemoveRows(nRow, 1);
         Delete_GBRETMIT(Trim(sg_Grid1.Cells[2, nRow]),
            DeleteBar(Trim(sg_Grid1.Cells[7, nRow])),
            DeleteBar(Trim(sg_Grid1.Cells[8, nRow])));

         Delete_GBRETDTT(Trim(sg_Grid1.Cells[2, nRow]),
            DeleteBar(Trim(sg_Grid1.Cells[7, nRow])),
            DeleteBar(Trim(sg_Grid1.Cells[8, nRow])));

         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add('SELECT RET_M_NY,RET_M_NY2 FROM GBSALBCT ');
            Sql.Add('WHERE ID = :SID ');
            Parameters.ParamByName('SID').Value := Trim(sg_Grid1.Cells[2, nRow]);
            Open;
            if (Fields[0].AsString = DateToStr2(dtp_payday.Date)) then
            begin
               Sql.Clear;
               Sql.Add('UPDATE GBSALBCT SET ');
               Sql.Add(' RET_M_NY = NULL ');
               Sql.Add('WHERE ID = :SID ');
               Parameters.ParamByName('SID').Value := Trim(sg_Grid1.Cells[2, nRow]);
               ExecSql;

            end
            else if (Fields[1].AsString = DateToStr2(dtp_payday.Date)) then
            begin
               Sql.Clear;
               Sql.Add('UPDATE GBSALBCT SET ');
               Sql.Add(' RET_M_NY2 = NULL ');
               Sql.Add('WHERE ID = :SID ');
               Parameters.ParamByName('SID').Value := Trim(sg_Grid1.Cells[2, nRow]);
               ExecSql;
            end;
         end;

      end;
   end;
   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      sg_Grid1.Cells[0, nRow] := IntToStr(nRow - 1);
   end;
   sg_Grid1.Refresh;
end;

function TGB6114S.Delete_GBRETDTT(ID, RET_DT, ADJMT_DT: string): Integer;
var
   iResult: Integer;
begin
   iResult := 0;
   try
      with ADOQuery2 do
      begin
         Sql.Clear;
         Sql.Add(' DELETE FROM GBRETDTT ');
         Sql.Add('  WHERE ID = ' + '''' + Trim(ID) + ''' ');
         Sql.Add('    AND  RET_DT = ' + '''' + Trim(RET_DT) + ''' ');
         Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := -1;
      end;
   end;
   Result := iResult;
end;

procedure TGB6114S.BitBtn2Click(Sender: TObject);
var
   s_FileName: string;
begin
   if Trim(sg_Grid1.Cells[1, 1]) = '' then
   begin
      MessageDlg('조회 후 저장할 수 있습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
   Svdlg_File.Filter := 'CSV files (*.csv)|*.csv';
   Svdlg_File.FilterIndex := 1;

   if Svdlg_File.Execute then
   begin
      s_FileName := Svdlg_File.FileName;
      sg_Grid1.SaveToCSV(s_FileName + '.csv');
      MessageDlg('조회내용의 PC저장을 완료하였습니다.', mtInformation, [mbOK], 0);
   end;
end;

function TGB6114S.MaxCount_Return: Integer;
var
   nRow, iResult: Integer;
begin
   iResult := 1;
   for nRow := 1 to sg_Grid1.RowCount - 1 do
   begin
      if Trim(sg_Grid1.Cells[1, nRow]) <> '' then
         iResult := iResult + 1;
   end;
   Result := iResult;
end;

procedure TGB6114S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Trim(Edit1.Text) <> '' then
         CDSet_Open_procedure(Trim(Edit1.Text));
      Edit1.Text := '';
   end;
end;

end.

