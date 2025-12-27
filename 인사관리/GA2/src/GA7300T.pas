//------------------------------------------------------------------------------
// 프로그램명 : 인턴성적관리(GA7300S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7300T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGridEH, StdCtrls, Spin, Buttons, ExtCtrls, DBGrids, Db,
    DBClient, ComCtrls, Mask, DBCtrls, ADODB, Excels;

const
    RANK_A = 0.35;
    RANK_B = 0.45;
    RANK_C = 0.2;

type
    TGA7300S = class(TForm)
        DS1: TDataSource;
        DBGrid1: TDBGrid;
        Panel1: TPanel;
        GroupBox2: TGroupBox;
        Label1: TLabel;
        Label3: TLabel;
        Label4: TLabel;
        bbt_print2: TBitBtn;
        ed_org: TEdit;
        Memo1: TMemo;
        ed_05: TEdit;
        DBEdit1: TDBEdit;
        GroupBox1: TGroupBox;
        Label2: TLabel;
        SpinEditYY: TSpinEdit;
        bbt_search: TBitBtn;
        bbt_insert: TBitBtn;
        bbt_delete: TBitBtn;
        DTP1: TDateTimePicker;
        Panel5: TPanel;
        Panel2: TPanel;
        bbt_print: TBitBtn;
        bbt_close: TBitBtn;
        StatusBar1: TStatusBar;
        CDSet1: TADOQuery;
        btn_EXCEL: TBitBtn;
        AdvExcel1: TAdvExcel;
        pl_Wait2: TPanel;
        Label17: TLabel;
        Animate1: TAnimate;
        CDSet1ID: TStringField;
        CDSet1YR: TStringField;
        CDSet1NM: TStringField;
        CDSet1SSN: TStringField;
        CDSet1M_TOT: TBCDField;
        CDSet1M_AVG: TBCDField;
        CDSet1RKNG: TIntegerField;
        CDSet1GRADE: TStringField;
        CDSet1IN_DTE: TStringField;
        CDSet1RET_DTE: TStringField;
        bbt_RANK: TBitBtn;
        CDSet1CCNT: TIntegerField;
        Memo2: TMemo;
        BitBtn1: TBitBtn;
        ADOQuery1: TADOQuery;
    CDSet1CNT: TIntegerField;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbt_closeClick(Sender: TObject);
        procedure bbt_searchClick(Sender: TObject);
        procedure bbt_printClick(Sender: TObject);
        procedure bbt_print2Click(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure btn_EXCELClick(Sender: TObject);
        procedure DBGrid1DblClick(Sender: TObject);
        procedure bbt_RANKClick(Sender: TObject);
        procedure BitBtn1Click(Sender: TObject);
    private
      { Private declarations }
        nCount: Integer;
        procedure Avg_ReCompute_Procedure;
    public
      { Public declarations }
    end;

var
    GA7300S: TGA7300S;

implementation

uses
    GA1000T,
    GA1001T,
    GA7160B,
    GA7330B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GA7300S := nil;
    Action := caFree;
end;

procedure TGA7300S.bbt_closeClick(Sender: TObject);
begin
    GA7300S.Close;
    GA7300S.Free;
end;

procedure TGA7300S.FormCreate(Sender: TObject);
begin
    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
    SpinEditYY.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
end;

procedure TGA7300S.bbt_searchClick(Sender: TObject);
var
    sString: string;
begin
    try
        Screen.Cursor := crHourGlass;
        with CDSet1 do
        begin
{
            Sql.Clear;
            Sql.Add('SELECT YEAR AS YR,A.ID AS  ID,NM,SSN, TVLAUE AS  M_TOT,AVALUE AS  M_AVG,CONVERT(INT,CVLAUE) AS CCNT,0 RKNG,TCNT AS GRADE,SIN_DTE IN_DTE,RET_DTE FROM GAINRTOT A,GAINSAMT B');
            Sql.Add('WHERE YEAR = :YEAR ');
            Sql.Add('  AND A.ID = B.ID ');
            Sql.Add(' ORDER BY A.TVLAUE DESC, A.AVALUE ,A.ID,RET_DTE');
            Parameters.ParamByName('YEAR').Value := IntToStr(SpinEditYY.Value);
            Open;
}
{2007-12-05 최진호 : 중도 입사자의 경우는 총점이 (70점 * 근무월수) 이여야 한다. 카운트 필드 셀렉트 추가... }
            Sql.Clear;
            Sql.Add('SELECT YEAR AS YR,A.ID AS  ID,NM,SSN, TVLAUE AS  M_TOT,AVALUE AS  M_AVG,CONVERT(INT,CVLAUE) AS CCNT,0 RKNG,TCNT AS GRADE,SIN_DTE IN_DTE,RET_DTE, C.CNT AS CNT FROM GAINRTOT A,GAINSAMT B,');
            Sql.Add(' (      SELECT ID, SUBSTRING(YR_MON, 1,4) YR, SUM(R1) R1, SUM(R2) R2, SUM(R3) R3, SUM(R4) R4, ');
            Sql.Add('                  SUM(R5) R5, SUM(R6) R6, SUM(R7) R7, COUNT(YR_MON) CNT, 0 CCNT               ');
            Sql.Add('      FROM GAINRTPTT                                                                          ');
            Sql.Add('      WHERE T_PT  <> 0                                                                        ');
            Sql.Add('      AND SUBSTRING(YR_MON, 1,4) = :YEAR                                                      ');
            Sql.Add('      GROUP BY ID, SUBSTRING(YR_MON, 1,4)                                                     ');
            Sql.Add(' ) C                                                                                          ');
            Sql.Add('WHERE YEAR = :YEAR1 ');
            Sql.Add('  AND A.ID = B.ID ');
            Sql.Add('  AND A.ID = C.ID ');
            Sql.Add(' ORDER BY A.TVLAUE DESC, A.AVALUE ,A.ID,RET_DTE');
            Parameters.ParamByName('YEAR').Value := IntToStr(SpinEditYY.Value);
            Parameters.ParamByName('YEAR1').Value := IntToStr(SpinEditYY.Value);
            Open;
        end;
        if CDSet1.RecordCount <= 0 then
        begin
            CDSet1.SQL.Clear;
            with CDSet1 do
            begin
                Sql.Clear;
                Sql.Add(' SELECT A.ID, A.YR, MIN(B.NM) NM, MIN(B.SSN) SSN, (SUM(R1) + SUM(R2) + SUM(R3)+ SUM(R4)+ SUM(R5)+ SUM(R6)+ SUM(R7)) M_TOT, ');
                Sql.Add('   CONVERT(NUMERIC(5,2),ROUND(((((SUM(R1) + SUM(R2) + SUM(R3)+ SUM(R4)+ SUM(R5)+ SUM(R6)+ SUM(R7))/(70 * CNT)) * 100)),2)) AS  M_AVG,  MIN(0) RKNG, MIN(''F'') GRADE, ');
                Sql.Add('   MIN(IN_DTE) IN_DTE, MIN(RET_DTE) RET_DTE, CCNT, A.CNT AS CNT');
{2007-12-05 최진호 : 중도 입사자의 경우는 총점이 (70점 * 근무월수) 이여야 한다. 카운트 필드 셀렉트 추가... }                
                Sql.Add(' FROM    ( ');
                Sql.Add('      SELECT ID, SUBSTRING(YR_MON, 1,4) YR, SUM(R1) R1, SUM(R2) R2, SUM(R3) R3, SUM(R4) R4, ');
                Sql.Add('                 SUM(R5) R5, SUM(R6) R6, SUM(R7) R7, COUNT(YR_MON) CNT, 0 CCNT  ');
                Sql.Add('      FROM GAINRTPTT ');
                Sql.Add('      WHERE T_PT  <> 0 ');
                Sql.Add('      AND SUBSTRING(YR_MON, 1,4) = ''' + SpinEditYY.Text + ''' ');
                Sql.Add('      GROUP BY ID, SUBSTRING(YR_MON, 1,4) ');
                Sql.Add('    ) A, GAINSAMT B ');
                Sql.Add(' WHERE A.ID = B.ID  ');
                Sql.Add(' AND SUBSTRING(A.YR, 1,4) = ''' + SpinEditYY.Text + ''' ');
                if StrToInt(SpinEditYY.Text) >= StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString) then
                begin
                   Sql.Add(' AND RTRIM(B.RET_DTE) IS NULL ');
                end
                else
                begin
                   Sql.Add(' AND SubString(RTRIM(B.RET_DTE), 5, 4) = ''0228'' ');
                end;
                Sql.Add(' AND SubString(RTRIM(B.IN_DTE), 5, 2) < ''06'' ');
                Sql.Add(' AND SubString(A.ID, 1,2) != ''R9'' ');
                Sql.Add(' GROUP BY A.ID, SUBSTRING(A.YR, 1,4) ');
                Sql.Add(' ORDER BY RET_DTE,A.M_AVG  DESC,A.M_TOT, A.ID');
                //Sql.Add(' ORDER BY A.M_TOT DESC, A.M_AVG ,A.ID,RET_DTE');
                memo2.Text := CDSet1.SQL.Text;
                open;
            end;
            if CDSet1.IsEmpty then
            begin
                ShowMessage('자료가 없습니다.');
                Exit;
            end
            else
            begin
                bbt_RANKClick(Sender);
            end;
        end;
    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA7300S.bbt_printClick(Sender: TObject);
begin
    if CDSet1.IsEmpty then
    begin
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
    end;

    try
        Screen.Cursor := crHourGlass; //모래시계시작

        GA7160R := TGA7160R.create(Application);
        GA7160R.QuickRep1.PreviewInitialState := wsMaximized;
        GA7160R.QRLabel8.Caption := IntToStr(SpinEditYY.Value + 1) + '0228';
        GA7160R.QRLabel13.Caption := IntToStr(SpinEditYY.Value);
        Screen.Cursor := crDefault; //모래시계끝
        GA7160R.QuickRep1.Preview;
        GA7160R.Free;

    finally
        Screen.Cursor := crDefault; //모래시계끝
    end;
end;

procedure TGA7300S.bbt_print2Click(Sender: TObject);
var
    sCurDate: string;
    sNextDate: string;
begin
    if CDSet1.IsEmpty then
    begin
        ShowMessage('출력할 내용이 없습니다 !');
        Exit;
    end;
    if ed_org.Text = '' then
    begin
        ShowMessage('수신내용이 내용이 없습니다 !');
        ed_org.SetFocus;
        Exit;
    end;

    try
        Screen.Cursor := crHourGlass; //모래시계시작

        GA7330R := TGA7330R.create(Application);
        GA7330R.QuickRep1.PreviewInitialState := wsMaximized;

      //현재일자를 얻는다.(한글은 두자리 차지)
        sCurDate := DateToStr2(DTP1.Date);
        Insert('년  ', sCurDate, 5);
        Insert('월  ', sCurDate, 11);
        Insert('일  ', sCurDate, 17);

        GA7330R.QRLabelOrg.Caption := ed_org.Text;
        GA7330R.QRLabelNM.Caption := CDSet1.FieldByName('NM').AsString;
        GA7330R.QRLabelSSN.Caption := Copy(CDSet1.FieldByName('SSN').AsString, 1, 6)
            + ' - '
            + Copy(CDSet1.FieldByName('SSN').AsString, 7, 7);

        GA7330R.QRLablTerm.Caption := Copy(CDSet1.FieldByName('IN_DTE').AsString, 1, 4)
            + '년 '
            + Copy(CDSet1.FieldByName('IN_DTE').AsString, 5, 2)
            + '월 ~ '
            + Copy(CDSet1.FieldByName('IN_DTE').AsString, 1, 4)
            + '년 10월';

        if CDSet1.FieldByName('RET_DTE').AsString = '' then
        begin
            sNextDate := DateToStr2(StrToDate2(IntToStr(StrToInt(Copy(CDSet1.FieldByName('IN_DTE').AsString, 1, 4)) + 1) +
                '03' + '01') - 1);

            GA7330R.QRLabelYN.Caption := Copy(sNextDate, 1, 4)
                + '년 '
                + Copy(sNextDate, 5, 2)
                + '월 '
                + Copy(sNextDate, 7, 2)
                + '일  예정';
        end
        else
        begin
            GA7330R.QRLabelYN.Caption := Copy(CDSet1.FieldByName('RET_DTE').AsString, 1, 4)
                + '년 '
                + Copy(CDSet1.FieldByName('RET_DTE').AsString, 5, 2)
                + '월 '
                + Copy(CDSet1.FieldByName('RET_DTE').AsString, 7, 2)
                + '일  수료';
        end;
      //만점은 1200 고정
//        GA7330R.QRLabel01.Caption := IntToStr(Round(CDSet1.FieldByName('M_TOT').AsFloat)) + '/560';
        GA7330R.QRLabel01.Caption := IntToStr(Round(CDSet1.FieldByName('M_TOT').AsFloat)) + '/' + IntToStr(70 * CDSet1.FieldByName('CNT').AsInteger);
        {2007-12-05 최진호 : 중도 입사자의 경우는 총점이 (70점 * 근무월수) 이여야 한다. }        
        GA7330R.QRLabel02.Caption := FormatFloat('##.##', CDSet1.FieldByName('M_AVG').AsFloat) + '/100';
        GA7330R.QRLabel03.Caption := CDSet1.FieldByName('CCNT').AsString + '/'
            + IntToStr(nCount);
        GA7330R.QRLabel04.Caption := CDSet1.FieldByName('GRADE').AsString;
      //GA7330R.QRLabel05.Caption :=  ed_05.Text;
        GA7330R.QRLabelDate.Caption := sCurDate;
        GA7330R.QRLabeletc.Caption := Memo1.Text;

        Screen.Cursor := crDefault; //모래시계끝
        GA7330R.QuickRep1.Preview;
        GA7330R.Free;

    finally
        Screen.Cursor := crDefault; //모래시계끝
    end;
end;

procedure TGA7300S.btn_EXCELClick(Sender: TObject);
var
    i: LongInt;
    iRow, iCol: integer;
    Cnt: Integer;
begin
    if CDSet1.IsEmpty then
        exit;

    AdvExcel1.Connect;
    if not AdvExcel1.Connected then
    begin
        MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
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

            for iCol := 0 to FieldCount - 1 do
            begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
                begin
               // Title
                    AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                    Inc(Cnt);
                end;
            end;
            iRow := 2;

            First;
            while not EOF do
            begin
                Cnt := 1;
                for iCol := 0 to FieldCount - 1 do
                begin
                    if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
                    begin
                        Continue;
                    end;

                    if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                        AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                    else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                        AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                            7, 7))
                    else
                        AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                    Inc(Cnt);
                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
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

procedure TGA7300S.DBGrid1DblClick(Sender: TObject);
begin
    if CDSet1.IsEmpty then
        Exit;

    try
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
            GA1000S.WindowState := wsNormal;

            GA1000S.CDSetnm.Active := False;
            GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
            GA1000S.bbt_findClick(Sender);
            GA1000S.Show;
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA7300S.bbt_RANKClick(Sender: TObject);
var
    n_Rank1, n_Rank2, n_Count, nValue: Integer;
    n_Avg: Double;
    Bf_Value: string;
begin
    n_Rank1 := 0;
    n_Rank2 := 0;
    n_Count := 0;
    nCount := 0;
    Bf_Value := '';

   //n_Count := CDSet1.RecordCount;
    with CDSet1 do
    begin
        DisableControls;
        try
            first;
            while not Eof do
            begin
            //if Trim(FieldByName('RET_DTE').AsString) = '' then
                if Copy(Trim(FieldByName('RET_DTE').AsString), 1, 4) <> IntToStr(SpinEditYY.Value) then
                    n_Count := n_Count + 1;
                Next;
            end;
        finally
            EnableControls;
        end;
    end;
    nCount := n_Count;
    n_Rank1 := Trunc(n_Count * RANK_A);
    n_Rank2 := Trunc(n_Count * RANK_B) + n_Rank1;
    try
        Screen.Cursor := crHourGlass;
        CDSet1.DisableControls;

        with CDSet1 do
        begin
            first;
            n_Count := 0;
            nValue := 1;
            n_Avg := 0;
            while not Eof do
            begin
                Edit;
                if n_Avg <> CDSet1.FieldByName('M_AVG').AsFloat then
                begin
                    CDSet1.FieldByName('CCNT').AsInteger := n_Count + 1;
                    nValue := n_Count + 1;
                end
                else
                begin
                    CDSet1.FieldByName('CCNT').AsInteger := nValue;
               //nValue := FieldByName('CCNT').AsInteger;
                end;
                n_Avg := CDSet1.FieldByName('M_AVG').AsFloat;
                Bf_Value := FieldByName('GRADE').AsString;
                INC(n_Count);
                Next;
            end;
            n_Avg := 0;
            n_Count := 1;
            First;
            while not Eof do
            begin
                Edit;
                if n_Count <= n_Rank1 then
                begin
                    FieldByName('GRADE').AsString := 'A';
                end
                else if n_Count <= n_Rank2 then
                begin
                    if (n_Avg = CDSet1.FieldByName('CCNT').AsFloat) and (Bf_Value = 'A') then
                        FieldByName('GRADE').AsString := 'A'
                    else
                        FieldByName('GRADE').AsString := 'B';
                end
                else
                begin
                    if (n_Avg = CDSet1.FieldByName('CCNT').AsFloat) and (Bf_Value = 'B') then
                        FieldByName('GRADE').AsString := 'B'
                    else
                        FieldByName('GRADE').AsString := 'C';
                end;
            //if CDSet1.FieldByName('RET_DTE').AsString <> '' then
                if Copy(Trim(FieldByName('RET_DTE').AsString), 1, 4) = IntToStr(SpinEditYY.Value) then
                begin
               //CDSet1.FieldByName('CCNT').AsInteger := 0;
                    CDSet1.FieldByName('GRADE').AsString := '';
                end;
                n_Avg := CDSet1.FieldByName('CCNT').AsFloat;
                Bf_Value := FieldByName('GRADE').AsString;
                INC(n_Count);
                Next;
            end;
        end;

    finally
        CDSet1.EnableControls;
        CDSet1.First;
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA7300S.Avg_ReCompute_Procedure;
var
    n_Rank1, n_Rank2, n_Count, nValue: Integer;
    n_Avg: Double;
begin

    try
        Screen.Cursor := crHourGlass;

        with CDSet1 do
        begin
            first;
            n_Count := 0;
            nValue := 1;
            n_Avg := 0;
            while not Eof do
            begin
                Edit;
                if CDSet1.FieldByName('M_AVG').AsFloat <> 0 then
                begin
                    CDSet1.FieldByName('M_AVG').AsFloat := ((CDSet1.FieldByName('M_AVG').AsFloat * 100) / 70)
                end;
                Next;
            end;
            First;
        end;

    finally
        Screen.Cursor := crDefault;
    end;
end;

procedure TGA7300S.BitBtn1Click(Sender: TObject);
begin
    if CDSet1.RecordCount > 0 then
    begin
        with ADOQuery1 do
        begin
            Sql.Clear;
            Sql.Add('DELETE FROM GAINRTOT ');
            Sql.Add('WHERE YEAR = :YEAR ');
            Parameters.ParamByName('YEAR').Value := IntToStr(SpinEditYY.Value);
            ExecSql;
        end;
        with CDSet1 do
        begin
            First;
            while not Eof do
            begin
                with ADOQuery1 do
                begin
                    Sql.Clear;
                    Sql.Add('INSERT INTO GAINRTOT (');
                    Sql.Add(' ID,YEAR,TVLAUE,AVALUE,CVLAUE,TCNT,SIN_DTE,END_DTE,EDIT_DTE,EDIT_ID) VALUES ( ');
                    Sql.Add(' :ID,:YEAR,:TVLAUE,:AVALUE,:CVLAUE,:TCNT,:SIN_DTE,:END_DTE,CONVERT(CHAR(10),GETDATE(),112),:EDIT_ID)');
                    Parameters.ParamByName('ID').Value := CDSet1.FieldByName('ID').AsString;
                    Parameters.ParamByName('YEAR').Value := CDSet1.FieldByName('YR').AsString;
                    Parameters.ParamByName('TVLAUE').Value := CDSet1.FieldByName('M_TOT').AsFloat;
                    Parameters.ParamByName('AVALUE').Value := CDSet1.FieldByName('M_AVG').AsFloat;
                    Parameters.ParamByName('CVLAUE').Value := CDSet1.FieldByName('CCNT').AsFloat;
                    Parameters.ParamByName('TCNT').Value := CDSet1.FieldByName('GRADE').AsString;
                    Parameters.ParamByName('SIN_DTE').Value := CDSet1.FieldByName('IN_DTE').AsString;
                    Parameters.ParamByName('END_DTE').Value := CDSet1.FieldByName('RET_DTE').AsString;
                    Parameters.ParamByName('EDIT_ID').Value := '';
                    ExecSql;
                end;
                Next;
            end;
        end;
    end;
end;

end.

