//------------------------------------------------------------------------------
// 프로그램명 : 위원회관리(GA1700S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA1701T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Spin, Grids, DBGrids, Buttons, ExtCtrls, Mask,
  DBGridEH, DBCtrls, Db,  ADODB, AdvCombo, ColCombo, BaseGrid,
  AdvGrid, AdvObj;

type
  TGA1701S = class(TForm)
    DS1: TDataSource;
    DSnm: TDataSource;
    DScom: TDataSource;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    bbt_Preview: TBitBtn;
    DS8760R: TDataSource;
    bbt_Preview2: TBitBtn;
    CDSetcom: TADOQuery;
    CDSet1: TADOQuery;
    CDSetnm: TADOQuery;
    CDSet8760R: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmGUBUN: TStringField;
    CDSet2: TADOQuery;
    DataSource1: TDataSource;
    cb_Remcd: TColumnComboBox;
    sg_Grid1: TAdvStringGrid;
    Label7: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    bbt_save: TBitBtn;
    bbt_delete: TBitBtn;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    ed_NAME: TEdit;
    ed_ID: TEdit;
    bbt_NAME: TBitBtn;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    ADOQuery1: TADOQuery;
    Memo2: TMemo;
    CDSet8760RSEQ: TIntegerField;
    CDSet8760RCOMM_CD: TStringField;
    CDSet8760RCOMM_G1: TStringField;
    CDSet8760RCOMM_G2: TStringField;
    CDSet8760RCOMM_ID: TStringField;
    CDSet8760RCOMM_NAME: TStringField;
    CDSet8760RCOMM_DEPT: TStringField;
    CDSet8760RCOMM_JOBCD: TStringField;
    CDSet8760RCOMM_DUTYCD: TStringField;
    CDSet8760RTERM_SDTE: TStringField;
    CDSet8760RTERM_EDTE: TStringField;
    CDSet8760REDIT_DTE: TStringField;
    CDSet8760RB_REM: TStringField;
    CDSet8760REDIT_ID: TStringField;
    CDSet8760RDUTY_NAME: TStringField;
    CDSet8760RJOB_NAME: TStringField;
    BitBtn1: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure DBLCBoxComClick(Sender: TObject);
    procedure CDSetcomAfterScroll(DataSet: TDataSet);
    procedure CDSet1IDChange(Sender: TField);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_Preview2Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_NAMEClick(Sender: TObject);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure cb_RemcdChange(Sender: TObject);
    procedure sg_Grid1DrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure sg_Grid1GetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
    procedure sg_Grid1CellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: String; var Valid: Boolean);
    procedure sg_Grid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure sg_Grid1ComboChange(Sender: TObject; ACol, ARow,
      AItemIndex: Integer; ASelection: String);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    SelectCol,SelectRow : Integer;
    procedure CDSetcom_Open_Procedure(CD : String);
    procedure CDSet1_Open_Procedure(CD : String);
    procedure Grid_Setting_Procedure;
    Function  Max_RowCount : Integer;
    Function  Insa_Code_Return(CODE_NAME,GUBN,sKey : String) : String;
  public
    { Public declarations }
  end;

var
  GA1701S: TGA1701S;

implementation

uses
    GA8760B,
    GA8761B,
    GADMCOT,
    GA1001T,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}


procedure TGA1701S.Grid_Setting_Procedure;
var
  nRow,nCol : Integer;
begin
  with sg_Grid1 do
  begin
    for nRow := 0 to RowCount - 1 do
    begin
      for nCol := 0 to ColCount - 1 do
      begin
        Cells[nCol,nRow] := '';
      end;
    end;

    MergeCells(0,0,1,2);
    Cells[ 0,0] := '';
    MergeCells(0,0,1,2);
    Cells[ 1,0] := '연번';
    MergeCells(2,0,2,1);
    Cells[ 2,0] := '구    분';
    Cells[ 2,1] := '당연/임명직';
    Cells[ 3,1] := '구   분';
    MergeCells(4,0,1,2);
    Cells[ 4,0] := '개 인 번 호';
    MergeCells(5,0,1,2);
    Cells[ 5,0] := '성       명';
    MergeCells(6,0,1,2);
    Cells[ 6,0] := '부   서   명';
    MergeCells(7,0,1,2);
    Cells[ 7,0] := '직        책';
    MergeCells(8,0,1,2);
    Cells[ 8,0] := '직   종   명';
    MergeCells(9,0,1,2);
    Cells[ 9,0] := '임  용  기  간';
    MergeCells(10,0,1,2);
    Cells[ 10,0] := '임  용  기  간';
    MergeCells(11,0,1,2);
    Cells[11,0] := '비                    고';

    for nCol := 0 to ColCount - 1 do
    begin
      AutoSizeGridColumnSync(sg_grid1,nCol);
    end;
  end;
end;

procedure TGA1701S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1701S := nil;
   Action := caFree;
end;

procedure TGA1701S.bbt_closeClick(Sender: TObject);
begin
   GA1701S.Close;
end;

procedure TGA1701S.FormShow(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet008.Active := False;
      CDSet008.Active := True;

      CDSet099.Active := False;
      CDSet099.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

    end;

    CDSetcom.Active := False;
    CDSetcom.Active := True;
    CDSetcom.First;

    With CDSet2 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT SUBSTRING(CODEGUBN,2,2)||CCD COMM_CD,CODNAME COMM_NM from CCCODEST  ');
      Sql.Add('  WHERE CODEGUBN = ''030''   ');
      Open;
      cb_Remcd.ComboItems.Clear;
      First;
      While Not Eof do
      begin
        with cb_Remcd.ComboItems.Add do
        begin
             Strings.Add(FieldByName('COMM_NM').AsString);
             Strings.Add(FieldByName('COMM_CD').AsString);
        end;
        Next;
      end;
    end;



    if not CDSetcom.IsEmpty then
    begin
      //Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) := CDSetcom.FieldByName('COMM_CD').Value;

      CDSet1.Close;
      CDSet1.SQL.Clear;

      sString := ' SELECT A.*, B.NM  NM,DEPT_CD,POSRK_CD FROM GACOMSATT A, GAINSAMT B '
                +' WHERE A.COMM_ID *= B.ID '
                +' AND A.COMM_CD = ''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''' ';

      CDSet1.SQL.Text := sString;
      CDSet1.Open;
    end;
     GADMCOS.CDSet_Sysdate.Active := True;
     DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GADMCOS.CDSet_Sysdate.Active := False;
     Grid_Setting_Procedure;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1701S.bbt_deleteClick(Sender: TObject);
var
  nRow,nCol : Integer;
begin
{
  for nRow := 2 to sg_Grid1.RowCount - 1 do
  begin
    if Trim(sg_Grid1.Cells[0,nRow]) = 'D' then sg_Grid1.RemoveRows(nRow,1);
  end;

  for nRow := 2 to sg_Grid1.RowCount - 1 do
  begin
    sg_Grid1.Cells[0,nRow] := '';
    sg_Grid1.Cells[1,nRow] := IntToStr(nRow - 1);
  end;
}
      case MessageDlg('현재 위원회 리스트를 삭제하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrNO : Exit;
    end;

      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add(' DELETE FROM   GACOMSATT   ');
        Sql.Add(' WHERE COMM_CD = ''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''' ');
        ExecSql;
      end;
      bbt_findClick(NIL);
end;

procedure TGA1701S.bbt_saveClick(Sender: TObject);
var
  nRow : Integer;
  s_G1String,s_G2String : String;
begin
  Try
    Screen.Cursor := crSQLWait;

{
    if CDSet1.IsEmpty then exit;
    if CDSet1.State in [ dsEdit, dsInsert ] then
    begin
      CDSet1.Post;
      ShowMessage('저장되었습니다 !');
    end;
}
      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add(' DELETE FROM   GACOMSATT   ');
        Sql.Add(' WHERE COMM_CD = ''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''' ');
        ExecSql;
      end;

    for nRow := 2 to sg_Grid1.RowCount - 1 do
    begin
      if (Trim(sg_Grid1.Cells[1,nRow]) <> '') and (Trim(sg_Grid1.Cells[2,nRow]) <> '') then
      begin

        if Trim(sg_Grid1.Cells[2,nRow]) = '당연직' then s_G1String := '1'
        else if Trim(sg_Grid1.Cells[2,nRow]) = '임명직' then s_G1String := '2'
        else s_G1String := '0';


        if Trim(sg_Grid1.Cells[3,nRow]) = '위원장' then s_G2String := '1'
        else if Trim(sg_Grid1.Cells[3,nRow]) = '위원' then s_G2String := '2'
        else if Trim(sg_Grid1.Cells[3,nRow]) = '간사' then s_G2String := '3'
        else if Trim(sg_Grid1.Cells[3,nRow]) = '행정간사' then s_G2String := '4'
        else if Trim(sg_Grid1.Cells[3,nRow]) = '전문간사' then s_G2String := '5'
        else if Trim(sg_Grid1.Cells[3,nRow]) = '서기' then s_G2String := '6'
        else s_G2String := '0';

        with ADOQuery1 do
        begin
          Sql.Clear;
          Sql.Add(' INSERT INTO   GACOMSATT  ( ');
          Sql.ADD(' SEQ          ,   ');
          Sql.ADD(' COMM_CD      ,   ');
          Sql.ADD(' COMM_G1      ,   ');
          Sql.ADD(' COMM_G2      ,   ');
          Sql.ADD(' COMM_ID      ,   ');
          Sql.ADD(' COMM_NAME    ,   ');
          Sql.ADD(' COMM_DEPT    ,   ');
          Sql.ADD(' COMM_JOBCD   ,   ');
          Sql.ADD(' COMM_DUTYCD  ,   ');
          Sql.ADD(' TERM_SDTE    ,   ');
          Sql.ADD(' TERM_EDTE    ,   ');
          Sql.ADD(' EDIT_DTE     ,   ');
          Sql.ADD(' B_REM        ,   ');
          Sql.ADD(' EDIT_ID      ) VALUES (  ');
          Sql.ADD('  ' + Trim(sg_Grid1.Cells[1,nRow]) + ', ');
          Sql.Add('  ''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''', ');
          Sql.ADD('  ''' + s_G1String + ''', ');
          Sql.ADD('  ''' + s_G2String + ''', ');
          Sql.ADD('  ''' + Trim(sg_Grid1.Cells[4,nRow]) + ''', ');
          Sql.ADD('  ''' + Trim(sg_Grid1.Cells[5,nRow]) + ''', ');
          Sql.ADD('  ''' + Insa_Code_Return(Trim(sg_Grid1.Cells[6,nRow]),'DEPT','1') + ''', ');
          Sql.ADD('  ''' + Insa_Code_Return(Trim(sg_Grid1.Cells[8,nRow]),'005','1')  + ''', ');
          Sql.ADD('  ''' + Insa_Code_Return(Trim(sg_Grid1.Cells[7,nRow]),'008','1')  + ''', ');
          Sql.ADD('  ''' + DeleteBar(Trim(sg_Grid1.Cells[9,nRow])) + ''', ');
          Sql.ADD('  ''' + DeleteBar(Trim(sg_Grid1.Cells[10,nRow])) + ''', ');
          Sql.ADD('  CONVERT(CHAR(8),GETDATE(),112)                     , ');
          Sql.ADD('  ''' + Trim(sg_Grid1.Cells[11,nRow]) + ''', ');
          Sql.ADD('  ''' + Trim(s_UserId) + ''') ');
          Memo2.Text := Sql.Text;
          ExecSql;
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault ;
  end;
end;


Function TGA1701S.Insa_Code_Return(CODE_NAME,GUBN,sKey : String) : String;
var
  iResult : String;
begin
  iResult := '';
  with CDSet1 do
  begin
    Sql.Clear;
    if GUBN = 'DEPT' then
    begin
      Sql.Add('SELECT DISTINCT DEPT_CD,DEPT_NM FROM CCDEPART');
      if sKey = '1' then
        Sql.ADD('WHERE DEPT_NM = ''' + Trim(CODE_NAME) + ''' ')
      else if sKey = '2' then
        Sql.ADD('WHERE DEPT_CD = ''' + Trim(CODE_NAME) + ''' ')
    end
    else
    begin
      Sql.Add('  SELECT DISTINCT CCD,CODNAME  FROM CCCODEST  ');
      Sql.Add('  WHERE CODEGUBN = ''' + Trim(GUBN) + '''   ');
      if sKey = '1' then
        Sql.Add('    AND CODNAME  = ''' + Trim(CODE_NAME) + '''   ')
      else if sKey = '2' then
        Sql.Add('    AND CCD  = ''' + Trim(CODE_NAME) + '''   ');
    end;
    Open;
    if RecordCount > 0 then
    begin
      if sKey = '1' then
        iResult := Trim(Fields[0].AsString)
      else if sKey = '2' then
        iResult := Trim(Fields[1].AsString);
    end;
  end;
  Result := iResult;
end;

procedure TGA1701S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crSQLWait;
    if Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) <> '' then
    begin
      Grid_Setting_Procedure;
      CDSetcom_Open_Procedure(Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]));
      CDSet1_Open_Procedure(Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]));
    end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA1701S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes :
          Post;

        mrCancel : CanClose := False;
    end;
end;

procedure TGA1701S.CDSet1NewRecord(DataSet: TDataSet);
begin
  CDSet1.FieldByName('COMM_CD').Value := Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) ;
end;

procedure TGA1701S.DBLCBoxComClick(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA1701S.CDSetcomAfterScroll(DataSet: TDataSet);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, B.NM  NM FROM GACOMSATT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.COMM_CD = ''' + DataSet.FieldByName('COMM_CD').AsString + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1701S.CDSet1IDChange(Sender: TField);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSetnm.Close;
    CDSetnm.SQL.Clear;

    sString := ' SELECT '
              +'    ID,          '
              +'    NM,          '
              +'    JOBTYPE_CD,  '
              +'    POSRK_CD,    '
              +'    DEPT_CD,     '
              +'    COST_UNT_CD, '
              +'    IN_DTE,      '
              +'    RET_DTE,     '
              +'    GUBUN        '
              +' FROM GAINSAMV ';
       if CDSet1.FieldByName('ID').Value <> '' then
         sString := sString + ' WHERE ID = ''' + CDSet1.FieldByName('ID').Value + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    if ( CDSetnm.isEmpty ) then
    begin
      ShowMessage('직원이 없습니다.');
      Exit;
    end;

    CDSet1.FieldByName('NM').Value        := CDSetnm.FieldByName('NM').Value;
    CDSet1.FieldByName('COMM_TITL').Value := '위원';
    CDSet1.FieldByName('TERM_SDTE').Value := DateToStr2(DTP1.Date);
    CDSet1.FieldByName('TERM_EDTE').Value := DateToStr2(DTP2.Date);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1701S.bbt_inputClick(Sender: TObject);
begin
  CDSet1.Append;
end;

procedure TGA1701S.bbt_printClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8760R := TGA8760R.create(Application);
    GA8760R.QuickRep1.PreviewInitialState :=  wsMaximized;

    with CDSet8760R do
    begin
      Sql.Clear;
      Sql.Add('SELECT A.*,B.CODNAME DUTY_NAME,C.CODNAME JOB_NAME FROM GACOMSATT A, ');
      Sql.Add('(SELECT CCD,CODNAME FROM CCCODEST ');
      Sql.Add(' WHERE CODEGUBN = ''008'') B,');
      Sql.Add('(SELECT CCD,CODNAME FROM CCCODEST ');
      Sql.Add(' WHERE CODEGUBN = ''005'') C');
      Sql.Add('WHERE COMM_CD = ' + '''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''' ');
      Sql.Add(' AND  A.COMM_DUTYCD *= B.CCD ');
      Sql.Add(' AND  A.COMM_JOBCD *= C.CCD ');
      Sql.Add('ORDER BY SEQ ');
      //Memo1.Text :=  Sql.Text;
      Open;
    end;

    GA8760R.QRMemo1.Lines.Text :=  Memo1.Text;
    GA8760R.QRLabel1.Caption := Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,0]);
    GA8760R.QRLabel6.Caption := '위 원 수 : 위원장 포함 ' + Trim(sg_Grid1.Cells[1, sg_Grid1.RowCount - 1]) +
                                 '인이상의 위원';        
    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA8760R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA8760R.QuickRep1.Print;

    GA8760R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1701S.bbt_Preview2Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8761R := TGA8761R.create(Application);
    GA8761R.QuickRep1.PreviewInitialState :=  wsMaximized;
    CDSet8760R.Active := False;
    CDSet8760R.Active := True;

    Screen.Cursor := crDefault ;//모래시계끝
    GA8761R.QuickRep1.Preview;
    GA8761R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA1701S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
   begin
     Try
       Screen.Cursor := crHourGlass;

       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT '
                 +'    ID,	        '    //*Y*/	/*개인번호*/
                 +'    NM,		      '    //*성명*/
                 +'    SSN,		    '    //*주민등록번호*/
                 +'    JOBTYPE_CD,	'    //*현재직종코드*/
                 +'    POSRK_CD,	  '    //*현재직급코드*/
                 +'    DEPT_CD,    '
                 +'    RET_DTE     '
                 +'FROM GAINSAMV   '
                 +'WHERE NM LIKE ''' + Trim(ed_NAME.Text)+'%''';

       GA1001S.CDSetnm.SQL.Text := sString;
       GA1001S.CDSetnm.Open;

       if GA1001S.CDSetnm.IsEmpty then
       begin
          ShowMessage('동일명이 없습니다 !');
          GA1001S.Free;
          Exit;
       end;

       //동명이인이 없을경우 조회한다
       if ( GA1001S.CDSetnm.RecordCount = 1 ) then
       begin
          ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
          bbt_NAMEClick(Sender);
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
          bbt_NAMEClick(Sender);
       end;

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA1701S.bbt_NAMEClick(Sender: TObject);
var
  sString : String;
  nRow : Integer;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSetnm.Close;
    CDSetnm.SQL.Clear;

    sString := ' SELECT '
              +'    ID,          '
              +'    NM,          '
              +'    JOBTYPE_CD,  '
              +'    POSRK_CD,    '
              +'    DEPT_CD,     '
              +'    COST_UNT_CD, '
              +'    IN_DTE,      '
              +'    RET_DTE,     '
              +'    GUBUN        '
              +' FROM GAINSAMV ';

       if ed_ID.Text <> '' then
         sString := sString + ' WHERE ID = ''' + ed_ID.Text + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    if ( CDSetnm.isEmpty ) then
    begin
      ShowMessage('해당개인번호를 가진 직원이 없습니다.');
      Exit;
    end;

    nRow := Max_RowCount;
    with sg_Grid1 do
    begin
        Cells[0,nRow + 2] := IntToStr(nRow);
        Cells[1,nRow + 2] := IntToStr(nRow);
        Cells[2,nRow + 2] := IntToStr(nRow);
        Cells[3,nRow + 2] := IntToStr(nRow);
        Cells[4,nRow + 2] := IntToStr(nRow);
        Cells[5,nRow + 2] := IntToStr(nRow);
        Cells[6,nRow + 2] := IntToStr(nRow);
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

Function TGA1701S.Max_RowCount : Integer;
var
  nRow,iResult : Integer;
begin
  iResult :=  1;
  for nRow := 2 to sg_Grid1.RowCount - 1 do
  begin
    if Trim(sg_Grid1.Cells[1,nRow]) <> '' then  iResult := StrToInt(sg_Grid1.Cells[1,nRow]);
  end;
  Result := iResult;
end;


procedure TGA1701S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;

  CDSToExcel(CDSet1);
end;


procedure TGA1701S.CDSetcom_Open_Procedure(CD : String);
begin
  with CDSetcom do
  begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GACOMMITT');
      Sql.Add('WHERE COMM_CD = ' + '''' + Trim(CD) + ''' ');
      Open;
      if RecordCount > 0 then
        Memo1.Text := FieldByName('COMMENT').AsString
      else
        Memo1.Text := '';
  end;
end;



procedure TGA1701S.CDSet1_Open_Procedure(CD : String);
var
  nRow,nCount : Integer;
begin
  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GACOMSATT');
      Sql.Add('WHERE COMM_CD = ' + '''' + Trim(CD) + ''' ');
      Sql.Add('ORDER BY SEQ ');
      Open;
      nRow := 2;
      if RecordCount > 0 then
      begin
        nCount := 1;
        First;
        While Not Eof do
        begin
            with sg_Grid1 do
            begin
              Cells[1,nRow] := IntToStr(nCount);
              if FieldByName('COMM_G1').AsString = '1' then
                Cells[2,nRow] := '당연직'
              else
                Cells[2,nRow] := '임명직';

              if FieldByName('COMM_G2').AsString = '1' then
                Cells[3,nRow] := '위원장'
              else if FieldByName('COMM_G2').AsString = '2' then
                Cells[3,nRow] := '위원'
              else if FieldByName('COMM_G2').AsString = '3' then
                Cells[3,nRow] := '간사'
              else if FieldByName('COMM_G2').AsString = '4' then
                Cells[3,nRow] := '행정간사'
              else if FieldByName('COMM_G2').AsString = '5' then
                Cells[3,nRow] := '전문간사'
              else if FieldByName('COMM_G2').AsString = '6' then
                Cells[3,nRow] := '서기'
              else
                Cells[3,nRow] := '';
              Cells[4,nRow] := Trim(FieldByName('COMM_ID').AsString);
              Cells[5,nRow] := Trim(FieldByName('COMM_NAME').AsString);
              Cells[6,nRow] := Trim(Insa_Code_Return(Trim(FieldByName('COMM_DEPT').AsString),'DEPT','2'));
              Cells[7,nRow] := Trim(Insa_Code_Return(Trim(FieldByName('COMM_DUTYCD').AsString),'008','2'));
              Cells[8,nRow] := Trim(Insa_Code_Return(Trim(FieldByName('COMM_JOBCD').AsString),'005','2'));
              Cells[9,nRow] := InsertBar(Trim(FieldByName('TERM_SDTE').AsString));
              Cells[10,nRow] := InsertBar(Trim(FieldByName('TERM_EDTE').AsString));
              Cells[11,nRow] := Trim(FieldByName('B_REM').AsString);
            end;
            INC(nRow);
            INC(nCount);
            sg_Grid1.RowCount := nRow;
            Next;
        end;
      end
      else
      begin
       sg_Grid1.RowCount := 3;
       sg_Grid1.Cells[1,2] := '1';
       sg_Grid1.Repaint;
      end;
  end;
    with sg_Grid1 do
    begin
      for nRow := 0 to ColCount - 1 do
      begin
        AutoSizeGridColumnSync(sg_grid1,nRow);
      end;
    end;
end;



procedure TGA1701S.cb_RemcdChange(Sender: TObject);
begin
  if Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) <> '' then
  begin
    Grid_Setting_Procedure;
    CDSetcom_Open_Procedure(Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]));
    CDSet1_Open_Procedure(Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]));
  end;
end;

procedure TGA1701S.sg_Grid1DrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  if (ARow >= 0) and ((ACol >= 0)) then
  begin
    StringGrid_DrawCell(Sender,ACol, ARow,Rect,1);
  end;
end;

procedure TGA1701S.sg_Grid1GetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
  with sg_Grid1 do
  begin
    if ARow > 1 then
    begin
      case ACol of
      2:begin
          aEditor := edComboList;
          ClearComboString;
          ComboBox.Items.Add('');
          ComboBox.Items.Add('당연직');
          ComboBox.Items.Add('임명직');
        end;
      3:begin
          aEditor := edComboList;
          ClearComboString;
          ComboBox.Items.Add('');
          ComboBox.Items.Add('위원장');
          ComboBox.Items.Add('위원');
          ComboBox.Items.Add('간사');
          ComboBox.Items.Add('행정간사');
          ComboBox.Items.Add('전문간사');
          ComboBox.Items.Add('서기');
        end;
      6:begin  //부서
          aEditor := edComboList;
          if GADMCOS.CDSet_dept.Active = True then GADMCOS.CDSet_dept.Active := False;
          if GADMCOS.CDSet_dept.Active = False then GADMCOS.CDSet_dept.Active := True;
          ClearComboString;
          with GADMCOS.CDSet_dept do
          begin
            ComboBox.Items.Add('');
            First;
            While  Not Eof do
            begin
              ComboBox.Items.Add(FieldByName('CODNAME').AsString);
              Next;
            end;
          end;
        end;
      7:begin //직책
          aEditor := edComboList;
          if GADMCOS.CDSet008.Active = True then GADMCOS.CDSet008.Active := False;
          if GADMCOS.CDSet008.Active = False then GADMCOS.CDSet008.Active := True;
          ClearComboString;
          with GADMCOS.CDSet008 do
          begin
            ComboBox.Items.Add('');
            First;
            While  Not Eof do
            begin
              ComboBox.Items.Add(FieldByName('CODNAME').AsString);
              Next;
            end;
          end;
        end;
      8:begin //직종
          aEditor := edComboList;
          if GADMCOS.CDSet_jobtype.Active = True then GADMCOS.CDSet_jobtype.Active := False;
          if GADMCOS.CDSet_jobtype.Active = False then GADMCOS.CDSet_jobtype.Active := True;
          ClearComboString;
          with GADMCOS.CDSet_jobtype do
          begin
            ComboBox.Items.Add('');
            First;
            While  Not Eof do
            begin
              ComboBox.Items.Add(FieldByName('CODNAME').AsString);
              Next;
            end;
          end;
        end;
      end;
    end;
  end;
end;

procedure TGA1701S.sg_Grid1CellValidate(Sender: TObject; ACol,
  ARow: Integer; var Value: String; var Valid: Boolean);
var
    nRow,nCol : Integer;
begin
  for nCol := 0 to sg_grid1.ColCount - 1 do
  begin
      AutoSizeGridColumnSync(sg_grid1,nCol);
  end;
    if (ACol = 4) or (ACol = 5) then   //개인번호
    begin
      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,JOBTYPE_NAME,A.DUTY_CD1,CODNAME,DEPT_NAME FROM GAINSAMT A,GAINSAMT_VIEW B, ');
        Sql.Add(' (SELECT	CCD ,CODNAME ,CODNM2 FROM CCCODEST  WHERE CODEGUBN = ''008'' ) C ');
        Sql.Add(' WHERE RTRIM(LTRIM(A.RET_DTE)) IS NULL ');
        Sql.Add(' AND   A.ID *= B.ID ');
        Sql.Add(' AND   A.DUTY_CD1 *= C.CCD ');
        Sql.Add(' AND   (A.ID = ' + '''' + Trim(Value) + ''' OR A.NM = ' + '''' + Trim(Value) + ''') ');
        Open;
        if RecordCount > 0 then
        begin
          Value := '';
          if (ACol = 4) then
            Value := Trim(FieldByName('ID').AsString)
          else
            Value := Trim(FieldByName('NM').AsString);
          sg_grid1.Cells[4,ARow] := Trim(FieldByName('ID').AsString);
          sg_grid1.Cells[5,ARow] := Trim(FieldByName('NM').AsString);
          sg_grid1.Cells[6,ARow] := Trim(FieldByName('DEPT_NAME').AsString);
          sg_grid1.Cells[7,ARow] := Trim(FieldByName('CODNAME').AsString);
          sg_grid1.Cells[8,ARow] := Trim(FieldByName('JOBTYPE_NAME').AsString);
        end;
      end;
    end
    else if ACol = 11 then
    begin
      if (sg_Grid1.RowCount - 1 = ARow) then
      begin
        sg_Grid1.AddRow;
        for nRow := 2 to sg_Grid1.RowCount - 1 do
        begin
          sg_Grid1.Cells[1,nRow] := IntToStr(nRow - 1);
        end;
      end;
    end;
    //sg_grid1.Cells[9,ARow] := InsertBar(DateToStr2(DTP1.Date));
    //sg_grid1.Cells[10,ARow] := InsertBar(DateToStr2(DTP2.Date));

end;

procedure TGA1701S.sg_Grid1SelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin
    SelectCol := ACol;
    SelectRow := ARow;
end;

procedure TGA1701S.sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
var
  nRow : Integer;
begin
  if (ACol = 0) and (ARow >= 2) then
  begin
    sg_Grid1.RemoveRows(ARow,1);;
{
    if Trim(sg_Grid1.Cells[0,ARow]) = '' then
      sg_Grid1.Cells[0,ARow] := 'D'
    else
      sg_Grid1.Cells[0,ARow] := '';
}
  end;
  if sg_Grid1.RowCount <> 2  then sg_Grid1.FixedRows := 2;
  sg_Grid1.FixedCols := 2;
  for nRow := 2 to sg_Grid1.RowCount - 1 do
  begin
    sg_Grid1.Cells[0,nRow] := '';
    sg_Grid1.Cells[1,nRow] := IntToStr(nRow - 1);
  end;
end;

procedure TGA1701S.sg_Grid1ComboChange(Sender: TObject; ACol, ARow,
  AItemIndex: Integer; ASelection: String);
begin
  if (ACol = 2) then
  begin
    if AItemIndex <> 1 then
    begin
        sg_grid1.Cells[9,ARow] := InsertBar(DateToStr2(DTP1.Date));
        sg_grid1.Cells[10,ARow] := InsertBar(DateToStr2(DTP2.Date));
    end
    else
    begin
        sg_grid1.Cells[9,ARow] := '';
        sg_grid1.Cells[10,ARow] := '';
    end;
  end;
end;

procedure TGA1701S.BitBtn1Click(Sender: TObject);
var
  nRow,i : Integer;
begin
  sg_Grid1.RowCount := 14;
  for i := 1 to 12 do
  begin
    with sg_Grid1 do
    begin
      Cells[1,i + 1] := IntToStr(i);
    end;
  end;
end;

end.
