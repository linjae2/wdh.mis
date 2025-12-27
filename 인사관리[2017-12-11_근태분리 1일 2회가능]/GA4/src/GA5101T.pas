unit GA5101T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, ADODB, ExtCtrls, ComCtrls, StdCtrls, Buttons,
  Mask, DBCtrls, BaseGrid, AdvGrid, AdvObj;

type
  TGA5101S = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    SDTE: TDateTimePicker;
    Label10: TLabel;
    Edit1: TEdit;
    Edit_id: TEdit;
    bbt_find2: TBitBtn;
    bbt_close: TBitBtn;
    ADOQuery1: TADOQuery;
    CheckBox1: TCheckBox;
    bbt_delete: TBitBtn;
    BitBtn1: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    sg_Grid1: TAdvStringGrid;
    sg_Grid2: TAdvStringGrid;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_find2Click(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
  private
    { Private declarations }
    procedure CDSet1_Open_Procedure(SID,SDTE : String);
    procedure CDSet2_Open_Procedure(SID,SDTE,S_CLS : String);
    Function  Delete_GAWRKSAT_Procedure(SID,SDTE : String) : Integer;
    procedure Delete_GAWRKSDT_Procedure(SID,SDTE,DTE,SCLS : String);
  public
    { Public declarations }
  end;

var
  GA5101S: TGA5101S;

implementation

uses GADMCOT, GA1001T,mUtils;

{$R *.dfm}

procedure TGA5101S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA5101S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA5101S := NIL;
  Action := CaFree;
end;



procedure TGA5101S.CDSet1_Open_Procedure(SID,SDTE : String);
var
  nRow : Integer;
begin
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT * FROM GAWRKSAT ');
    Sql.Add(' WHERE 1  =   1');
    if CheckBox1.Checked then
    Sql.Add('   AND SDTE = ' + '''' + Trim(SDTE) + ''' ');
    Sql.Add('   AND   ID = ' + '''' + Trim(SID)  + ''' ');
    Sql.Add('ORDER BY SDTE DESC ');
    Open;
    if RecordCount > 0 then
    begin
      nRow := 1;
      First;
      While Not Eof do
      begin
        with sg_Grid1 do
        begin
          Cells[1,nRow] := InsertBar(FieldByName('SDTE').AsString);
          Cells[2,nRow] := InsertBar(FieldByName('EDTE').AsString);
          Cells[3,nRow] := FieldByName('CLS_CD').AsString;
          Cells[4,nRow] := FieldByName('REM').AsString;
          Cells[5,nRow] := FieldByName('DTE_CNT').AsString;
        end;
        Inc(nRow);
        sg_Grid1.RowCount := nRow;
        Next;
      end;
    end;
  end;

end;



procedure TGA5101S.CDSet2_Open_Procedure(SID,SDTE,S_CLS : String);
var
  nRow : integer;
begin
  with ADOQuery1 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT * FROM GAWRKSDT ');
    Sql.Add(' WHERE 1  =   1');
    if (CheckBox1.Checked) or (S_CLS = '1') then
    Sql.Add('   AND  SDTE = ' + '''' + Trim(SDTE) + ''' ');
    Sql.Add('   AND   ID = ' + '''' + Trim(SID)  + ''' ');
    Sql.Add('ORDER BY DTE DESC ');
    Open;
    if RecordCount > 0 then
    begin
      nRow := 1;
      First;
      While Not Eof do
      begin
        with sg_Grid2 do
        begin
          Cells[1,nRow] := InsertBar(FieldByName('DTE').AsString);
          Cells[2,nRow] := InsertBar(FieldByName('SDTE').AsString);
          Cells[3,nRow] := FieldByName('CLS_CD').AsString;
        end;
        Inc(nRow);
        sg_Grid2.RowCount := nRow;
        Next;
      end;
    end;
  end;
end;


procedure TGA5101S.bbt_find2Click(Sender: TObject);
begin
    AutoClearGrid2(sg_Grid1);
    AutoClearGrid2(sg_Grid2);
    CDSet1_Open_Procedure(Trim(Edit_id.Text),DateToStr2(SDTE.Date));
    CDSet2_Open_Procedure(Trim(Edit_id.Text),DateToStr2(SDTE.Date),'');
end;

procedure TGA5101S.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;  
begin
  if (Key = VK_Return) then
  begin
    if (Length(Trim(Edit1.Text)) = 0) then
    begin
       ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
       Edit1.SetFocus;
       exit;
    end;

    Try
      Screen.Cursor := crHourGlass;

      GA1001S := TGA1001S.Create(Application);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;
      sString := '';

      sString := ' SELECT         '
                +'    ID,	        '    //*Y*//*개인번호*/
                +'    NM,		      '    //*성명*//
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +'FROM GAINSAMT   '
                +'WHERE (ID = ''' + Trim(Edit1.Text) + ''' '
                +'    OR NM LIKE ''' + Trim(Edit1.Text) + '%'' )' ;
//      if (s_UserId <> '2009073') then
//      if (s_UserId <> '2015114') then   //2015.07.16
        if (s_UserId <> '2015114') and (s_UserId <> '2017147') then        //2016.02.22
         sString :=  sString   +'  AND DEPT_CD = ' + '''' + Trim(s_UserDept) + ''' ';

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
        Edit_id.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
        Edit1.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
      end
      //동명이인이 있을 경우 화면을 띄운다
      else if GA1001S.ShowModal = mrOk then
      begin
        Edit_id.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
        Edit1.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
      end
      else
        exit;
      bbt_find2Click(NIL);
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA5101S.FormShow(Sender: TObject);
begin
  if GADMCOS.CDSet_Sysdate.Active = False then GADMCOS.CDSet_Sysdate.Active := True;
  SDTE.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GADMCOS.CDSet_Sysdate.Active := False;
end;

Function TGA5101S.Delete_GAWRKSAT_Procedure(SID,SDTE : String) : Integer;
var
  iResult : Integer;
begin
  iResult := 1;
  with ADOQuery1 do
  begin
    Try
        Sql.Clear;
        Sql.Add(' SELECT LTRIM(RTRIM(YN)) YN FROM GAWRKSAT ');
        Sql.Add(' WHERE 1  =   1');
        Sql.Add('   AND SDTE = ' + '''' + Trim(SDTE) + ''' ');
        Sql.Add('   AND   ID = ' + '''' + Trim(SID)  + ''' ');
        Open;
        if Trim(Fields[0].AsString) = 'Y' then
        begin
          ShowMessage('확정된 자료에 대해서는 삭제할 수 없습니다.!!'); 
          iResult := -1;
        end
        else
        begin
            Sql.Clear;
            Sql.Add(' DELETE FROM GAWRKSAT ');
            Sql.Add(' WHERE 1  =   1');
            Sql.Add('   AND SDTE = ' + '''' + Trim(SDTE) + ''' ');
            Sql.Add('   AND   ID = ' + '''' + Trim(SID)  + ''' ');
            Sql.Add('   AND   LTRIM(RTRIM(YN)) <> ''Y''   ');
            ExecSql;
        end;
   except
      iResult := -1;
   end;
  end;
  Result := iResult;
end;



procedure TGA5101S.Delete_GAWRKSDT_Procedure(SID,SDTE,DTE,SCLS : String);
begin
  with ADOQuery1 do
  begin
        Sql.Clear;
        Sql.Add(' SELECT ISNULL(LTRIM(RTRIM(B.YN)),''N'') YN FROM GAWRKSDT A,GAWRKSAT B ');
        Sql.Add(' WHERE 1  =   1');
        Sql.Add('   AND A.SDTE = ' + '''' + Trim(SDTE) + ''' ');
        Sql.Add('   AND   A.ID = ' + '''' + Trim(SID)  + ''' ');
        Sql.Add('   AND   A.ID *= B.ID  ');
        Sql.Add('   AND   A.SDTE *= B.SDTE  ');
        Open;
        if Trim(Fields[0].AsString) = 'Y' then
        begin
          ShowMessage('확정된 자료에 대해서는 삭제할 수 없습니다.!!');
          Exit;
        end
        else
        begin
            Sql.Clear;
            Sql.Add(' DELETE FROM GAWRKSDT  ');
            Sql.Add(' WHERE 1  =   1');
            if Trim(SCLS) <> '' then
              Sql.Add('   AND   SDTE = ' + '''' + Trim(SDTE) + ''' ')
            else
              Sql.Add('   AND   DTE = ' + '''' + Trim(DTE) + ''' ') ;
            Sql.Add('   AND   ID = ' + '''' + Trim(SID)  + ''' ');
            Sql.Add('   AND SDTE = ' + '''' + Trim(SDTE) + ''' ') ;
            ExecSql;
        end;
  end;
end;

procedure TGA5101S.bbt_deleteClick(Sender: TObject);
begin
  if MessageDlg('삭제하시겠습니까 ?' + #13#13 + '삭제후 복구할 수 없습니다.',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;
  if Delete_GAWRKSAT_Procedure(Trim(Edit_id.Text),Trim(DeleteBar(sg_Grid1.Cells[1,sg_Grid1.Row]))) > 0 then
     Delete_GAWRKSDT_Procedure(Trim(Edit_id.Text),Trim(DeleteBar(sg_Grid2.Cells[2,sg_Grid2.Row])),Trim(DeleteBar(sg_Grid2.Cells[1,sg_Grid2.Row])),'A');

  bbt_find2Click(NIL);
end;

procedure TGA5101S.BitBtn1Click(Sender: TObject);
begin
  if MessageDlg('삭제하시겠습니까 ?' + #13#13 + '삭제후 복구할 수 없습니다.',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;
  Delete_GAWRKSDT_Procedure(Trim(Edit_id.Text),Trim(DeleteBar(sg_Grid2.Cells[2,sg_Grid2.Row])),Trim(DeleteBar(sg_Grid2.Cells[1,sg_Grid2.Row])),'');
  bbt_find2Click(NIL);
end;

procedure TGA5101S.sg_Grid1ClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  CDSet2_Open_Procedure(Trim(Edit_id.Text),Trim(DeleteBar(sg_Grid1.Cells[1,sg_Grid1.Row])),'1' );
end;

end.
