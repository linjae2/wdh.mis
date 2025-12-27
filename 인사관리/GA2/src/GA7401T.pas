//------------------------------------------------------------------------------
// 프로그램명 : 인턴배치현황조회(GA7401S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7401T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Spin, DBCtrls, OleCtrls, Db, DBClient, Grids, DBGrids,
  ExtCtrls, ADODB, ComCtrls, Excels;

type
  TGA7401S = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    SpinEditYY: TSpinEdit;
    DBLCBox049: TDBLookupComboBox;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    Label1: TLabel;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    bbt_search: TBitBtn;
    cbx_MM: TComboBox;
    bbt_print2: TBitBtn;
    Panel5: TPanel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1DEPT_CD03: TStringField;
    CDSet1DEPT_CD04: TStringField;
    CDSet1DEPT_CD05: TStringField;
    CDSet1DEPT_CD06: TStringField;
    CDSet1DEPT_CD07: TStringField;
    CDSet1DEPT_CD08: TStringField;
    CDSet1DEPT_CD09: TStringField;
    CDSet1DEPT_CD10: TStringField;
    CDSet1DEPT_CD11: TStringField;
    CDSet1DEPT_CD12: TStringField;
    CDSet1DEPT_CD01: TStringField;
    CDSet1DEPT_CD02: TStringField;
    CDSet1Lu_DEPT_CD01: TStringField;
    CDSet1Lu_DEPT_CD02: TStringField;
    CDSet1Lu_DEPT_CD03: TStringField;
    CDSet1Lu_DEPT_CD04: TStringField;
    CDSet1Lu_DEPT_CD05: TStringField;
    CDSet1Lu_DEPT_CD06: TStringField;
    CDSet1Lu_DEPT_CD07: TStringField;
    CDSet1Lu_DEPT_CD08: TStringField;
    CDSet1Lu_DEPT_CD09: TStringField;
    CDSet1Lu_DEPT_CD10: TStringField;
    CDSet1Lu_DEPT_CD11: TStringField;
    CDSet1Lu_DEPT_CD12: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    Memo1: TMemo;
    DBGrid2: TDBGrid;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1PAGER_NO: TStringField;
    ADOQuery1: TADOQuery;
    DataSource1: TDataSource;
    ADOQuery1ID: TStringField;
    ADOQuery1NM: TStringField;
    ADOQuery1SSN: TStringField;
    ADOQuery1PAGER_NO: TStringField;
    ADOQuery1DEPT_CDMM: TStringField;
    ADOQuery1StringField: TStringField;
    ADOQuery1YR_MON: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure DBLCBox049KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure cbx_MMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    Function Return_Count(i : Integer ) : String;
  public
    { Public declarations }
    sFlag : String;
  end;

var
  GA7401S: TGA7401S;

implementation

uses
    GA7620B,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA7401S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7401S := nil;
   Action := caFree;
end;

procedure TGA7401S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7401S.FormShow(Sender: TObject);
begin
   with GADMCOS do
   begin
     CDSet049.Active := False;
     CDSet049.Active := True;
     // 현재날짜로 세팅
     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;
     //월을 현재월로
     SpinEditYY.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
     cbx_MM.ItemIndex := cbx_MM.Items.IndexOf(Copy(CDSet_Sysdate.FieldByName('SYS_DATE').AsString,5,2));

     CDSet_Sysdate.Active := False;
   end;
end;

Function TGA7401S.Return_Count(i : Integer ) : String;
var
  iResult : String;
begin
  iResult := '01';
  if i < 10 then iResult := '0' + IntToStr(i)
  else iResult := IntToStr(i);
  Result := iResult;
end;

procedure TGA7401S.bbt_searchClick(Sender: TObject);
var
  sString,Field_String : String;
  i : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;
      if Trim(cbx_MM.Text) <> '' then
      begin
        with ADOQuery1 do
        begin
            DBGrid2.Visible := True;
            DBGrid1.Visible := false;
            Field_String := SpinEditYY.Text + cbx_MM.Text;
            Sql.Clear;
            Sql.add(' SELECT A.ID ,YR_MON,NM,SSN,PAGER_NO,DEPT_CDMM FROM ');
            Sql.ADD( ' (SELECT DISTINCT ID FROM   GAINRTPTT ');
            SQL.Add( ' WHERE YR_MON LIKE ''' + Field_String + '%'') A, ');
            Sql.ADD( '(SELECT DISTINCT ID,YR_MON,CASE SUBSTRING(YR_MON,5,2) WHEN ' + '''' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + ''' THEN DEPT_CD END DEPT_CDMM FROM GAINRTPTT ');
            SQL.Add( ' WHERE YR_MON LIKE ''' + Field_String + '%'' ');
            SQL.Add( ' AND YR_MON IS NOT NULL    ');
            SQL.Add( ' AND SUBSTRING(YR_MON,5,2) = ' + '''' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + ''') A' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + ',');
            SQL.Add( ' GAINSAMT B ');
            SQL.Add( ' WHERE 1 = 1 ');
            Sql.ADD(' AND A.ID = B.ID ');
            Sql.ADD(' AND RET_DTE IS NULL ');
            Sql.ADD(' AND A.ID *= A' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + '.ID');
            Sql.ADD(' ORDER BY ID, DEPT_CDMM');
            //Sql.ADD(' ORDER BY DEPT_CDMM,ID');
            Memo1.Text := Sql.Text;
            Open;
            //해당자료가 없을시 메시지
            if ADOQuery1.IsEmpty then
            begin
              ShowMessage('자료가 없습니다.');
              Exit;
            end;
        end;
      end
      else
      begin
        with CDSet1 do
        begin
            DBGrid1.Visible := True;
            DBGrid2.Visible := false;
            Sql.Clear;
            Sql.add(' SELECT A.ID ,NM,SSN,PAGER_NO, ');
            for i := 1 to 12 do
            begin
              Field_String := '';
              Field_String := 'DEPT_CD' + Return_Count(i);
              if i < 12 then
                Sql.ADD(Field_String + ',')
              else
                Sql.ADD(Field_String );
            end;
            Sql.ADD( ' FROM (SELECT DISTINCT ID FROM   GAINRTPTT ');
            SQL.Add( ' WHERE YR_MON LIKE ''' + SpinEditYY.Text + '%'') A, ');
            for i := 1 to 12 do
            begin
              Field_String := '';
              Field_String := 'DEPT_CD' + Return_Count(i);
              if i < 12 then
              begin
                Sql.ADD( '(SELECT DISTINCT ID,CASE SUBSTRING(YR_MON,5,2) WHEN ' + '''' + Trim(Return_Count(i)) + ''' THEN DEPT_CD END ' + Field_String + ' FROM GAINRTPTT ');
                SQL.Add( ' WHERE YR_MON LIKE ''' + SpinEditYY.Text + '%'' ');
                SQL.Add( ' AND YR_MON IS NOT NULL    ');
                SQL.Add( ' AND SUBSTRING(YR_MON,5,2) = ' + '''' + Trim(Return_Count(i)) + ''') A' + Trim(Return_Count(i)) + ',');
              end
              else
              begin
                Sql.ADD(' (SELECT DISTINCT ID,CASE SUBSTRING(YR_MON,5,2) WHEN ' + '''' + Trim(Return_Count(i)) + ''' THEN DEPT_CD END ' + Field_String + ' FROM GAINRTPTT ');
                SQL.Add( ' WHERE YR_MON LIKE ''' + SpinEditYY.Text + '%'' ');
                SQL.Add( ' AND YR_MON IS NOT NULL ');
                SQL.Add( ' AND SUBSTRING(YR_MON,5,2) = ' + '''' + Trim(Return_Count(i)) + ''') A' + Trim(Return_Count(i)) + '');
              end;
            end;
            SQL.Add( ', GAINSAMT B ');
            SQL.Add( ' WHERE 1 = 1 ');
            for i := 1 to 12 do
            begin
              Field_String := '';
              Field_String := 'A' + Return_Count(i);
                Sql.ADD(' AND A.ID *= ' + Field_String + '.ID');
            end;
            Sql.ADD(' AND A.ID = B.ID ');
            Sql.ADD(' AND RET_DTE IS NULL ');
            Memo1.Text := Sql.Text;
            Open;
        end;
        //해당자료가 없을시 메시지
        if CDSet1.IsEmpty then
        begin
          ShowMessage('자료가 없습니다.');
          Exit;
        end;
      end;
{    CDSet1.SQL.Clear;
    CDSet1.SQL.Add( ' SELECT        A.*,     ');
    CDSet1.SQL.Add( '   B.NM	      NM,      ');
    CDSet1.SQL.Add( '   B.SSN	      SSN,     ');
    CDSet1.SQL.Add( '   B.ID	      ID,      ');
    CDSet1.SQL.Add( '   B.PAGER_NO	PAGER_NO ');
    CDSet1.SQL.Add( ' FROM GAINRTPT A, GAINSAMT B ,   ');
    CDSet1.SQL.Add( '   (SELECT     CCD         CD,      ');
    CDSet1.SQL.Add( '               CODNM2	    CCD,     ');
    CDSet1.SQL.Add( '               CODNAME    CODNAME   ');
    CDSet1.SQL.Add( '               FROM CCCODEST        ');
    CDSet1.SQL.Add( '               WHERE CODEGUBN = ''049'') C ');
    CDSet1.SQL.Add( ' WHERE A.ID = B.ID ');
    CDSet1.SQL.Add( ' AND A.YR = ''' + SpinEditYY.Text + ''' ');
    CDSet1.SQL.Add( ' AND DEPT_CD' + cbx_MM.Text + ' = C.CCD ' );
    CDSet1.SQL.Add( ' ORDER BY A.ID  ');
    Memo1.text := CDSet1.SQL.Text;
    CDSet1.Open;
}

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7401S.DBLCBox049KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox049.KeyValue := '';
end;

procedure TGA7401S.bbt_printClick(Sender: TObject);
var
  Field_String : String;
begin
   if ADOQuery1.IsEmpty then
   begin
          ShowMessage('출력할 내용이 없습니다 !');
          Exit;
   end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA7620R := TGA7620R.create(Application);
    GA7620R.QuickRep1.PreviewInitialState := wsMaximized;
    
    with GA7620R do
    begin
        with ADOQuery1 do
        begin
            Field_String := SpinEditYY.Text + cbx_MM.Text;
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.add(' SELECT A.ID ,YR_MON,NM,SSN,PAGER_NO,DEPT_CDMM,DEPT_NM FROM ');
            Sql.ADD( ' (SELECT DISTINCT ID FROM   GAINRTPTT ');
            SQL.Add( ' WHERE YR_MON LIKE ''' + Field_String + '%'') A, ');
            Sql.ADD( '(SELECT DISTINCT ID,YR_MON,CASE SUBSTRING(YR_MON,5,2) WHEN ' + '''' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + ''' THEN DEPT_CD END DEPT_CDMM FROM GAINRTPTT ');
            SQL.Add( ' WHERE YR_MON LIKE ''' + Field_String + '%'' ');
            SQL.Add( ' AND YR_MON IS NOT NULL    ');
            SQL.Add( ' AND SUBSTRING(YR_MON,5,2) = ' + '''' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + ''') A' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + ',');
            SQL.Add( ' GAINSAMT B,CCDEPART D ');
            SQL.Add( ' WHERE 1 = 1 ');
            Sql.ADD(' AND A.ID = B.ID ');
            Sql.ADD(' AND RET_DTE IS NULL ');
            Sql.ADD(' AND A.ID *= A' + Trim(Return_Count(StrToInt(cbx_MM.Text))) + '.ID');
            Sql.ADD(' AND DEPT_CDMM *= D.DEPT_CD ');
            Sql.ADD(' ORDER BY DEPT_NM,ID');
            Sql.EndUpdate;
            //Sql.ADD(' ORDER BY DEPT_CDMM,ID');
            Memo1.Text := Sql.Text;
            Open;
        end;

    end;

    if (Sender as TBitBtn).Tag = 0 then
    begin
       GA7620R.QRGroup1.Enabled := True;
       GA7620R.QRGroup1.Expression := 'DEPT_NM';
       sFlag := '과별인쇄';
    end
    else if (Sender as TBitBtn).Tag = 1 then
    begin
       GA7620R.QRGroup1.Enabled := False;
       sFlag := '전체인쇄';
    end;

    //GA7620R.QRDBTextDEPT.DataField := 'Lu_DEPT_CD'+cbx_MM.Text;

    if (cbx_MM.Text = '01') or
       (cbx_MM.Text = '02') then
    begin
       GA7620R.QRLabelMM.Caption := IntToStr(ADOQuery1.FieldByName('YR_MON').AsInteger+1)
                              +'년 '+ cbx_MM.Text ;
    end
    else
    begin
       GA7620R.QRLabelMM.Caption := ADOQuery1.FieldByName('YR_MON').AsString
                              +'년 '+ cbx_MM.Text ;
    end;

    Screen.Cursor := crDefault ;//모래시계끝

    GA7620R.QuickRep1.Preview;
    GA7620R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA7401S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
 if ADOQuery1.IsEmpty then  Exit;
  DBGridToTxt_XLS(DBGrid2,1,'인턴배치현황');
(*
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
*)
end;



procedure TGA7401S.cbx_MMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_Delete then
    cbx_MM.Text := '';
end;

end.
