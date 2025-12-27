//------------------------------------------------------------------------------
// 프로그램명 : 초과근무확인(GA5660S)
// 서버명     :
// 개발일자   : 2007.08.27
// 개발자     :
//------------------------------------------------------------------------------
unit GA5660T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, Grids, BaseGrid, AdvGrid, StdCtrls, Buttons, AdvCombo,
  ColCombo, ExtCtrls, DB, ADODB, Gauges, ComObj;

type
  TGA5660S = class(TForm)
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    RG1: TRadioGroup;
    cb_deptcd: TColumnComboBox;
    Label3: TLabel;
    Label4: TLabel;
    CHK1: TCheckBox;
    DTP3: TDateTimePicker;
    ed_ID: TEdit;
    ed_NAME: TEdit;
    RG2: TRadioGroup;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    bbt_find: TBitBtn;
    Panel3: TPanel;
    sg_Grid: TAdvStringGrid;
    GroupBox2: TGroupBox;
    Panel4: TPanel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    CDSet4: TADOQuery;
    OpenDialog1: TOpenDialog;
    Gauge1: TGauge;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure DTP1Change(Sender: TObject);
    procedure ed_NAMEChange(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_findClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
     ColNM: TStringList;
     procedure InitColTitle;
     procedure InitCmbDept(aCombo: TColumnComboBox);
     procedure DispQryToGrid(aQry: TADOQuery);
     function  CheckExcelCol: Boolean;
     function InsertData(idx: Integer): Integer;
     function UpdateData(idx: Integer): Integer;
     function IsExist(aId, aDte, aREAPP: String): Boolean;
     procedure Fill_ARG(aQry: TADOQuery; idx: Integer);
    
  public
    { Public declarations }
  end;

procedure AdvGridToExcel(ACDS: TAdvStringGrid);

var
  GA5660S: TGA5660S;

implementation

uses GADMCOT, mUtils, GA1001T;

{$R *.dfm}

procedure TGA5660S.InitColTitle;
var
   i: Integer;
begin
   sg_Grid.Clear;
   sg_Grid.ColCount := ColNM.Count+1;
   for i:=1 to ColNM.Count do
   begin
      sg_Grid.Cells[ i, 0] := ColNM.Strings[i-1];
   end;

   sg_Grid.Cells[ 0, 0] := 'No';
   sg_Grid.Cells[ 0, 1] := 'No';
   sg_Grid.Cells[ 1, 1] := '사번';
   sg_Grid.Cells[ 2, 1] := '성명';
   sg_Grid.Cells[ 3, 1] := '발생일자';
   sg_Grid.Cells[ 4, 1] := '소급구분';
   sg_Grid.Cells[ 5, 1] := '시간';
   sg_Grid.Cells[ 6, 1] := '휴일';
   sg_Grid.Cells[ 7, 1] := '야간';
   sg_Grid.Cells[ 8, 1] := '통상';
   sg_Grid.Cells[ 9, 1] := '명절';
   sg_Grid.Cells[10, 1] := '시간외업무명';
   sg_Grid.Cells[11, 1] := '시간외업무량';
   sg_Grid.Cells[12, 1] := '시간외근무장소';
   sg_Grid.Cells[13, 1] := '시간외시작시간';
   sg_Grid.Cells[14, 1] := '휴일근무시작시간';
   sg_Grid.Cells[15, 1] := '야간근무시작시간';
   sg_Grid.Cells[16, 1] := '시간외종료시간';
   sg_Grid.Cells[17, 1] := '휴일근무종료시간';
   sg_Grid.Cells[18, 1] := '야간근무종료시간';
   sg_Grid.Cells[19, 1] := '비고';
   sg_Grid.Cells[20, 1] := '결재여부';
   sg_Grid.Cells[21, 1] := '결재자개인번호';
   sg_Grid.Cells[22, 1] := '';
   sg_Grid.Cells[23, 1] := '';
   sg_Grid.Cells[24, 1] := '근태구분';
   sg_Grid.Cells[25, 1] := '근무시간';
   sg_Grid.Cells[26, 1] := '야간가산일자수';
   sg_Grid.Cells[27, 1] := '입력수정일자';
   sg_Grid.Cells[28, 1] := '입력수정자아이디';
   sg_Grid.Cells[29, 1] := '직종코드';
   sg_Grid.Cells[30, 1] := '직급코드';
   sg_Grid.Cells[31, 1] := '부서코드';
   sg_Grid.Cells[32, 1] := '책임회계단위코드';
   sg_Grid.Cells[33, 1] := '상태값';
   sg_Grid.Cells[34, 1] := '그룹웨어결재여부';
   sg_Grid.Cells[35, 1] := '그룹웨어결재자아이디';

   sg_Grid.RowCount := 2;
end;


procedure TGA5660S.InitCmbDept(aCombo: TColumnComboBox);
begin
   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   CDSet4.Close;
   with CDSet4 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
      Sql.Add('  WHERE GA_YN IS NOT NULL ');
      Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
      Open;

      aCombo.ComboItems.Clear;
      with aCombo.ComboItems.Add do
      begin
         Strings.Add('전체부서');
         Strings.Add('ALL');
      end;

      First;
      while not Eof do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(Fields[1].AsString);
            Strings.Add(Fields[0].AsString);
         end;
         Next;
      end;
   end;
   cb_deptcd.ItemIndex := 0;
end;

procedure TGA5660S.DispQryToGrid(aQry: TADOQuery);
var
  ARow: Integer;
begin

   with aQry do
   begin
      if RecordCount > 0 then
      begin
         First;
         Gauge1.MinValue := 0;
         Gauge1.MaxValue := RecordCount;
         Gauge1.Progress := 0;
         ARow := 2;
         While Not Eof do
         begin
            sg_Grid.RowCount := ARow + 1;
            sg_Grid.Cells[ 0, ARow] := IntToStr(sg_Grid.RowCount - 2);
            sg_Grid.Cells[ 1, ARow] := FieldByName('ID').AsString;
            sg_Grid.Cells[ 2, ARow] := FieldByName('NM').AsString;
            sg_Grid.Cells[ 3, ARow] := FieldByName('DTE').AsString;
            sg_Grid.Cells[ 4, ARow] := FieldByName('REAPP_CLS').AsString;
            sg_Grid.Cells[ 5, ARow] := IntToStr(FieldByName('OT').AsInteger);
            sg_Grid.Cells[ 6, ARow] := IntToStr(FieldByName('HOLI').AsInteger);
            sg_Grid.Cells[ 7, ARow] := IntToStr(FieldByName('NGT').AsInteger);
            sg_Grid.Cells[ 8, ARow] := IntToStr(FieldByName('NNGT').AsInteger);
            sg_Grid.Cells[ 9, ARow] := IntToStr(FieldByName('TVAC').AsInteger);
            sg_Grid.Cells[10, ARow] := FieldByName('OT_NM').AsString;
            sg_Grid.Cells[11, ARow] := FieldByName('OT_AMT').AsString;
            sg_Grid.Cells[12, ARow] := FieldByName('OT_WORKAT').AsString;
            sg_Grid.Cells[13, ARow] := FieldByName('OT_STM').AsString;
            sg_Grid.Cells[14, ARow] := FieldByName('HOLI_STM').AsString;
            sg_Grid.Cells[15, ARow] := FieldByName('NGT_STM').AsString;
            sg_Grid.Cells[16, ARow] := FieldByName('OT_ETM').AsString;
            sg_Grid.Cells[17, ARow] := FieldByName('HOLI_ETM').AsString;
            sg_Grid.Cells[18, ARow] := FieldByName('NGT_ETM').AsString;
            sg_Grid.Cells[19, ARow] := FieldByName('REM').AsString;
            sg_Grid.Cells[20, ARow] := FieldByName('APPR_YN').AsString;
            sg_Grid.Cells[21, ARow] := FieldByName('APPR_ID').AsString;
            sg_Grid.Cells[22, ARow] := IntToStr(FieldByName('N_EVENING').AsInteger);
            sg_Grid.Cells[23, ARow] := IntToStr(FieldByName('N_NIGTH').AsInteger);
            sg_Grid.Cells[24, ARow] := IntToStr(FieldByName('N_BB').AsInteger);
            sg_Grid.Cells[25, ARow] := IntToStr(FieldByName('N_CC').AsInteger);
            sg_Grid.Cells[26, ARow] := IntToStr(FieldByName('N_CARRYOVER').AsInteger);
            sg_Grid.Cells[27, ARow] := FieldByName('EDIT_DTE').AsString;
            sg_Grid.Cells[28, ARow] := FieldByName('EDIT_ID').AsString;
            sg_Grid.Cells[29, ARow] := FieldByName('JOBTYPE_CD').AsString;
            sg_Grid.Cells[30, ARow] := FieldByName('POSRK_CD').AsString;
            sg_Grid.Cells[31, ARow] := FieldByName('DEPT_CD').AsString;
            sg_Grid.Cells[32, ARow] := FieldByName('COST_UNT_CD').AsString;
            sg_Grid.Cells[33, ARow] := FieldByName('IN_FLAG').AsString;
            sg_Grid.Cells[34, ARow] := FieldByName('GW_STEP').AsString;
            sg_Grid.Cells[35, ARow] := FieldByName('GW_DOCID').AsString;
            Gauge1.Progress := Gauge1.Progress + ARow;
            INC(ARow);
            Next;
         end;
      end;
   end;
   For ARow := 0 to sg_Grid.ColCount - 1 do
   begin
      AutoSizeGridColumnSync(sg_Grid, ARow);
   end;
end;

procedure TGA5660S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if Assigned(ColNM) then ColNM.Free;
   GA5660S := nil;
   Action := caFree;
end;

procedure TGA5660S.FormShow(Sender: TObject);
begin

   ColNM := TStringList.Create;
   ColNM.CommaText := 'ID,NM,DTE,REAPP_CLS,OT,HOLI,NGT,NNGT,TVAC,OT_NM,OT_AMT,OT_WORKAT,OT_STM,HOLI_STM,NGT_STM,OT_ETM,HOLI_ETM,NGT_ETM,REM,APPR_YN,APPR_ID,N_EVENING,N_NIGTH,N_BB,N_CC,N_CARRYOVER,EDIT_DTE,EDIT_ID,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD,IN_FLAG,GW_STEP,GW_DOCID';


   InitCmbDept(cb_deptcd);
   with GADMCOS do
   begin
      // 현재일자
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
      // 직종
      CDSet005.Active := False;
      CDSet005.Active := True;

      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;

      // 현 시스템의 일자를 가져온다.
      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP3.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   end;
end;

procedure TGA5660S.DTP1Change(Sender: TObject);
begin
   if not ((DTP3.Date >= DTP1.Date) and (DTP3.Date <= DTP2.Date)) then
   begin
      if (Sender is TDateTimePicker) and (Sender = DTP3) then
         MessageDlg('입력할 특근일자는 조회기간안에 있어야 합니다 !', mtWarning, [mbOK], 0);

      DTP3.Date := DTP1.Date;
   end;
end;

procedure TGA5660S.ed_NAMEChange(Sender: TObject);
begin
   if Length(Trim(ed_NAME.Text)) = 0 then
      ed_ID.Clear;
end;

procedure TGA5660S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
   sString: string;
begin
   if (Key = VK_Return) then
   begin
      if (Length(Trim(ed_NAME.Text)) = 0) then
      begin
         MessageDlg('성명을 입력후 Enter키를 누르십시오.!', mtWarning, [mbOK], 0);
         if ed_NAME.CanFocus then
            ed_NAME.SetFocus;
         exit;
      end;

      try
         Screen.Cursor := crHourGlass;

         GA1001S := TGA1001S.Create(Application);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString := ' SELECT     ID,            '
                  + '            NM,		      ' //*성명*/
                  + '            SSN,		      ' //*주민등록번호*/
                  + '            JOBTYPE_CD,	   ' //*현재직종코드*/
                  + '            POSRK_CD,	   ' //*현재직급코드*/
                  + '            DEPT_CD,       '
                  + '            RET_DTE        '
                  + '   FROM     GAINSAMT       '
                  + '   WHERE    NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
                  + '       OR   ID LIKE ''' + Trim(ed_NAME.Text) + '%''';

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
            MessageDlg('동일명이 없습니다 !', mtWarning, [mbOK], 0);
            GA1001S.Free;
            Exit;
         end;

         //동명이인이 없을경우 조회한다
         if (GA1001S.CDSetnm.RecordCount = 1) then
         begin
            ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
            exit;
         end;
         //동명이인이 있을 경우 화면을 띄운다
         if GA1001S.ShowModal = mrOk then
         begin
            ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
            GA1001S.Free;
         end;

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5660S.bbt_findClick(Sender: TObject);
var
   sString: string;
begin
   Gauge1.Visible := True;
   try
      Screen.Cursor := crHourGlass; //모래시계시작

      CDSet4.SQL.Clear;
      sString := ' SELECT A.*, B.NM NM '
         + ' FROM GASPWRKT A, GAINSAMT B, GBSALBCT C  '
         + ' WHERE B.ID = A.ID '
         + '   AND B.ID = C.ID ';
      // + '   AND C.JOBTYPE1_CD = ''1'' ';
      if (RG2.ItemIndex = 0) then
         sString := sString + ' AND C.JOBTYPE1_CD = ''1'''
      else if (RG2.ItemIndex = 1) then
         sString := sString + ' AND C.JOBTYPE1_CD = ''4''';
      if Trim(ed_ID.Text) <> '' then
         sString := sString + ' AND  A.ID = ''' + ed_ID.Text + ''' ';

      if (cb_deptcd.ItemIndex > 0) then
         sString := sString + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ';

      sString := sString + ' AND (A.DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + ''' AND A.DTE <= ''' +
                 Trim(DateToStr2(DTP2.Date)) + ''') ';

      if RG1.ItemIndex = 1 then // 미확인
         sString := sString + ' AND (A.APPR_YN <> ''Y''  OR A.APPR_YN IS NULL)'
      else if RG1.ItemIndex = 2 then // 확인
         sString := sString + ' AND A.APPR_YN = ''Y''';

      sString := sString + ' ORDER BY A.ID,A.DTE ';
      CDSet4.SQL.Text := sString;
      CDSet4.Active := True;

      InitColTitle;
      if CDSet4.IsEmpty then
      begin
         MessageDlg('자료가 없습니다.', mtInformation, [mbOK], 0);
         Gauge1.Visible := False;
         Exit;
      end;

      DispQryToGrid(CDSet4);
   finally
      Screen.Cursor := crDefault;
      Gauge1.Visible := False;
   end;

end;

procedure TGA5660S.BitBtn1Click(Sender: TObject);
var
  ARow: Integer;
begin
   if OpenDialog1.Execute then
   begin
      try
         Screen.Cursor := crHourGlass;
         sg_Grid.Clear;
         sg_Grid.LoadFromXLS(OpenDialog1.FileName);
         For ARow := 0 to sg_Grid.ColCount - 1 do
         begin
            AutoSizeGridColumnSync(sg_Grid, ARow);
         end;
      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;


procedure TGA5660S.BitBtn4Click(Sender: TObject);
begin
   if sg_Grid.RowCount <= 2 then exit;
   try
      Screen.Cursor := crHourGlass;
      AdvGridToExcel(sg_Grid);
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure AdvGridToExcel(ACDS: TAdvStringGrid);
var
    XL, XArr, XTitle: Variant;
    oldExist: Boolean;
    rcnt, i1, i2: Integer;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;
   if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         XL := CreateOLEObject('Excel.Application');
         oldExist := False;
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;
   try
      with ACDS do
      begin
         XArr := VarArrayCreate([1, ColCount-1], VarVariant);
         Application.ProcessMessages;
         XL.Visible := False;
         XL.WorkBooks.Add;          // 무조건 생성 시키는 걸로 변경...

         XTitle := VarArrayCreate([1, ColCount-1], VarVariant); //타이틀 처리변수
         XArr := VarArrayCreate([1, ColCount-1], VarVariant);   //데이타 처리변수
         Application.ProcessMessages;

         XL.Visible := False;

         for rcnt:=1 to ColCount-1 do
         begin
            XTitle[rcnt]    := Cells[rcnt, 0];
         end;

         rcnt := rcnt - 2;

         try      //타이틀처리
            if (64 + rcnt) <= 89 then
            begin
               XL.Range['A1', CHR(64 + rcnt) + '1'].Value := XTitle;
            end
            else begin
               XL.Range['A1', 'A' + CHR(64 + rcnt mod 25) + '1'].Value := XTitle;
            end;
         except
         end;

         for i1:=1 to RowCount-1 do    //row
         begin
            for i2:=1 to ColCount-1 do //col
            begin
               try
                  if (AnsiCompareText(Trim(Cells[i2, 0]), 'OT_STM') = 0) or
                     (AnsiCompareText(Trim(Cells[i2, 0]), 'HOLI_STM') = 0) or
                     (AnsiCompareText(Trim(Cells[i2, 0]), 'NGT_STM') = 0) or
                     (AnsiCompareText(Trim(Cells[i2, 0]), 'OT_ETM') = 0) or
                     (AnsiCompareText(Trim(Cells[i2, 0]), 'HOLL_ETM') = 0) or
                     (AnsiCompareText(Trim(Cells[i2, 0]), 'NGT_ETM') = 0) then
                     XArr[i2] := '''' + Cells[i2, i1]
                  else
                     XArr[i2] := Cells[i2, i1];
               except
               end;
            end;
            //셀에 값을 넣는다.
            // 셀범위가 A에서 Z범위를 넘거갈경우 AA형태로 바뀌므로..
            // 98(Z)보다 초과되는지 검사후 처리..
            try
               if (64 + rcnt) <= 89 then
                  XL.Range['A' + IntToStr(i1 + 1), CHR(64 + rcnt) + IntToStr(i1 + 1)].Value := XArr
               else
                  XL.Range['A' + IntToStr(i1 + 1), 'A' + CHR(64 + rcnt mod 25) + IntToStr(i1 + 1)].Value := XArr;
            except
               MessageDlg('Excel이 강제 종료 되었습니다. ', MtWarning, [mbok], 0);
            end;
         end;
      end;
   finally
      try
        //셀 크기 조정
         if (64 + rcnt) <= 89 then
            XL.Range['A1', CHR(64 + rcnt) + IntToStr(i1)].Select
         else
            XL.Range['A1', CHR(64 + rcnt mod 25) + IntToStr(i1)].Select;

         XL.Selection.Columns.AutoFit;
         XL.Range['A1', 'A1'].Select;
      except
      end;
      XL.Visible := True;
   end;
end;

function TGA5660S.CheckExcelCol: Boolean;
var
  i, totCnt: Integer;
begin
   Result := False;

   if sg_Grid.ColCount <> ColNM.Count then exit;

   for i:=0 to sg_Grid.ColCount-1 do
   begin
      if AnsiCompareText(Trim(sg_Grid.Cells[i, 0]), ColNM.Strings[i]) <> 0 then
         exit;
   end;
   Result := True;
end;

function TGA5660S.InsertData(idx: Integer): Integer;
begin
   Result := 0;
   try
      with CDSet4 do
      begin
         Close;
         SQL.Clear;
         SQL.Add( 'INSERT INTO GASPWRKT ( ID, DTE, REAPP_CLS, OT, HOLI, NGT, NNGT, TVAC,                            ' );
         SQL.Add( '                       OT_NM, OT_AMT, OT_WORKAT, OT_STM, HOLI_STM, NGT_STM,                      ' );
         SQL.Add( '                       OT_ETM, HOLI_ETM, NGT_ETM, REM, APPR_YN, APPR_ID, N_EVENING,              ' );
         SQL.Add( '                       N_NIGTH, N_BB, N_CC, N_CARRYOVER, EDIT_DTE, EDIT_ID, JOBTYPE_CD,          ' );
         SQL.Add( '                       POSRK_CD, DEPT_CD, COST_UNT_CD, IN_FLAG, GW_STEP, GW_DOCID              ) ' );
         SQL.Add( '              VALUES ( :ID, :DTE, :REAPP_CLS, :OT, :HOLI, :NGT, :NNGT, :TVAC,                    ' );
         SQL.Add( '                       :OT_NM, :OT_AMT, :OT_WORKAT, :OT_STM, :HOLI_STM, :NGT_STM,                ' );
         SQL.Add( '                       :OT_ETM, :HOLI_ETM, :NGT_ETM, :REM, :APPR_YN, :APPR_ID, :N_EVENING,       ' );
         SQL.Add( '                       :N_NIGTH, :N_BB, :N_CC, :N_CARRYOVER, :EDIT_DTE, :EDIT_ID, :JOBTYPE_CD,   ' );
         SQL.Add( '                       :POSRK_CD, :DEPT_CD, :COST_UNT_CD, :IN_FLAG, :GW_STEP, :GW_DOCID        ) ' );

         Fill_ARG(CDSet4, idx);
         ExecSQL;
         Result := 1;
      end;
   except
      on E: Exception do
         Result := 0;
   end;
end;

function TGA5660S.UpdateData(idx: Integer): Integer;
begin
   Result := 0;
   try
      with CDSet4 do
      begin
         Close;
         SQL.Clear;
         SQL.Add( 'UPDATE GASPWRKT SET                          ' );
         SQL.Add(  '        OT          = :OT            ,      ' );
         SQL.Add(  '        HOLI        = :HOLI          ,      ' );
         SQL.Add(  '        NGT         = :NGT           ,      ' );
         SQL.Add(  '        NNGT        = :NNGT          ,      ' );
         SQL.Add(  '        TVAC        = :TVAC          ,      ' );
         SQL.Add(  '        OT_NM       = :OT_NM         ,      ' );
         SQL.Add(  '        OT_AMT      = :OT_AMT        ,      ' );
         SQL.Add(  '        OT_WORKAT   = :OT_WORKAT     ,      ' );
         SQL.Add(  '        OT_STM      = :OT_STM        ,      ' );
         SQL.Add(  '        HOLI_STM    = :HOLI_STM      ,      ' );
         SQL.Add(  '        NGT_STM     = :NGT_STM       ,      ' );
         SQL.Add(  '        OT_ETM      = :OT_ETM        ,      ' );
         SQL.Add(  '        HOLI_ETM    = :HOLI_ETM      ,      ' );
         SQL.Add(  '        NGT_ETM     = :NGT_ETM       ,      ' );
         SQL.Add(  '        REM         = :REM           ,      ' );
         SQL.Add(  '        APPR_YN     = :APPR_YN       ,      ' );
         SQL.Add(  '        APPR_ID     = :APPR_ID       ,      ' );
         SQL.Add(  '        N_EVENING   = :N_EVENING     ,      ' );
         SQL.Add(  '        N_NIGTH     = :N_NIGTH       ,      ' );
         SQL.Add(  '        N_BB        = :N_BB          ,      ' );
         SQL.Add(  '        N_CC        = :N_CC          ,      ' );
         SQL.Add(  '        N_CARRYOVER = :N_CARRYOVER   ,      ' );
         SQL.Add(  '        EDIT_DTE    = :EDIT_DTE      ,      ' );
         SQL.Add(  '        EDIT_ID     = :EDIT_ID       ,      ' );
         SQL.Add(  '        JOBTYPE_CD  = :JOBTYPE_CD    ,      ' );
         SQL.Add(  '        POSRK_CD    = :POSRK_CD      ,      ' );
         SQL.Add(  '        DEPT_CD     = :DEPT_CD       ,      ' );
         SQL.Add(  '        COST_UNT_CD = :COST_UNT_CD   ,      ' );
         SQL.Add(  '        IN_FLAG     = :IN_FLAG       ,      ' );
         SQL.Add(  '        GW_STEP     = :GW_STEP       ,      ' );
         SQL.Add(  '        GW_DOCID    = :GW_DOCID             ' );
         SQL.Add(  ' Where ID  = :ID                            ' );
         SQL.Add(  '   and DTE = :DTE                           ' );
         SQL.Add(  '   and REAPP_CLS = :REAPP_CLS               ' );
         Fill_ARG(CDSet4, idx);

         ExecSQL;
         Result := 1;
      end;
   except
      on E: Exception do
         Result := 0;
   end;
end;

function TGA5660S.IsExist(aId, aDte, aREAPP: String): Boolean;
begin
   Result := False;

   with CDSet4 do
   begin
      Close;
      SQL.Clear;
      SQL.Add( ' Select ID From GASPWRKT    ' );
      SQL.Add( ' Where ID  = :ID            ' );
      SQL.Add( '   and DTE = :DTE           ' );
      SQL.Add( '   and REAPP_CLS = :REAPP   ' );

      Parameters.ParamByName('ID').Value    := aId;
      Parameters.ParamByName('DTE').Value   := aDte;
      Parameters.ParamByName('REAPP').Value := aREAPP;

      Open;

      Result :=  RecordCount > 0;
   end;
end;

procedure TGA5660S.Fill_ARG(aQry: TADOQuery; idx: Integer);
var
  i: Integer;
begin
   for i:=0 to ColNM.Count-1 do
   begin
      if AnsiCompareText(Trim(ColNM.Strings[i]), 'NM') = 0 then
         Continue;

      if (AnsiCompareText(Trim(ColNM.Strings[i]), 'OT') = 0   ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'HOLI') = 0 ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'NGT') = 0  ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'NNGT') = 0 ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'TVAC') = 0 ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'N_EVENING') = 0 ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'N_NIGTH') = 0   ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'N_BB') = 0 ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'N_CC') = 0 ) or
         (AnsiCompareText(Trim(ColNM.Strings[i]), 'N_CARRYOVER') = 0 ) then

         CDSet4.Parameters.ParamByName(ColNM.Strings[i]).Value := StrToIntDef(Trim(sg_Grid.Cells[i, idx]), 0)
      else if ((AnsiCompareText(Trim(ColNM.Strings[i]), 'OT_STM') = 0) or
               (AnsiCompareText(Trim(ColNM.Strings[i]), 'HOLI_STM') = 0) or
               (AnsiCompareText(Trim(ColNM.Strings[i]), 'NGT_STM') = 0) or
               (AnsiCompareText(Trim(ColNM.Strings[i]), 'OT_ETM') = 0) or
               (AnsiCompareText(Trim(ColNM.Strings[i]), 'HOLL_ETM') = 0) or
               (AnsiCompareText(Trim(ColNM.Strings[i]), 'NGT_ETM') = 0)) and
               (Trim(sg_Grid.Cells[i, idx]) <> '') then

         CDSet4.Parameters.ParamByName(ColNM.Strings[i]).Value := FormatFloat('0000', StrToIntDef(Trim(sg_Grid.Cells[i, idx]), 0))
      else
         CDSet4.Parameters.ParamByName(ColNM.Strings[i]).Value := Trim(sg_Grid.Cells[i, idx]);
   end;
end;

procedure TGA5660S.BitBtn3Click(Sender: TObject);
begin
   GA5660S.Close;
   GA5660S.Free;
end;

procedure TGA5660S.BitBtn2Click(Sender: TObject);
var
  i, SaveCnt: Integer;
begin
   if sg_Grid.RowCount <= 2 then
   begin
      MessageDlg('저장할 데이터가 없습니다. ', mtInformation, [mbOK], 0);
      exit;
   end;

   if AnsiCompareText(Trim(sg_Grid.Cells[0, 0]), 'NO') = 0 then
   begin
      MessageDlg('이미 저장된 데이터입니다. ', mtInformation, [mbOK], 0);
      exit;
   end;

   if not CheckExcelCol then
   begin
      MessageDlg('잘못된 데이터 형식입니다. ', mtInformation, [mbOK], 0);
      exit;
   end;


   SaveCnt := 0;
   Gauge1.Visible := True;
   Gauge1.MinValue := 0;
   Gauge1.MaxValue := sg_Grid.RowCount - 2;
   Gauge1.Progress := 0;

   for i:= 2 to sg_Grid.RowCount-1 do
   begin
      if (Trim(sg_Grid.Cells[0, i]) = '') or
         (Trim(sg_Grid.Cells[2, i]) = '') or
         (Trim(sg_Grid.Cells[3, i]) = '') then
         continue;
      if IsExist(Trim(sg_Grid.Cells[0, i]), Trim(sg_Grid.Cells[2, i]), Trim(sg_Grid.Cells[3, i])) then
         SaveCnt := SaveCnt + UpdateData(i)
      else
         SaveCnt := SaveCnt + InsertData(i);
      Gauge1.Progress := i;
   end;

   MessageDlg(IntToStr(sg_Grid.RowCount-2) + ' 건 중 ' + IntToStr(SaveCnt) + ' 건 저장되었습니다. ', mtInformation, [mbOK], 0);
   Gauge1.Visible := False;
end;

end.


