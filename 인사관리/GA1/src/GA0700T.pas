unit GA0700T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, StdCtrls, AdvCombo, ColCombo, Buttons, DB,
  ADODB, Grids, BaseGrid, AdvGrid, AdvObj;

type
  TGA0700S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    StatusBar1: TStatusBar;
    Panel4: TPanel;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    Label3: TLabel;
    cb_deptcd: TColumnComboBox;
    CDSet1: TADOQuery;
    sg_grid1: TAdvStringGrid;
    sg_grid2: TAdvStringGrid;
    sg_Grid3: TAdvStringGrid;
    CDSet2: TADOQuery;
    Memo1: TMemo;
    Insert_Query: TADOQuery;
    ProgressBar1: TProgressBar;
    procedure FormShow(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_findClick(Sender: TObject);
    procedure sg_grid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure sg_grid1CheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure sg_grid1GetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure cb_deptcdChange(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure sg_grid2CanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure sg_grid2CheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
  private
    { Private declarations }
    s_JOBTYPE_CD    : String;
    s_POSRK_CD      : String;
    s_DEPT_CD       : String;
    s_COST_UNT_CD   : String;
    procedure CDSet_GAINSAMT_Open_Procedure(DEPT_CD : String);
    procedure FieldString_Checking_Grid(sTable_Name,sOld_ID,New_ID : String);
    procedure Insert_Table(sTable_Name,sOld_ID,New_ID : String);
    procedure Insert_Table_Procedure(New_ID : String);
  public
    { Public declarations }
  end;

var
  GA0700S: TGA0700S;

implementation

{$R *.dfm}


uses GADMCOT, mUtils;

procedure TGA0700S.FormShow(Sender: TObject);
var
  nRow : Integer;
begin
  With CDSet1 do
  begin
    Sql.Clear;
    Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
    Sql.Add('  WHERE GA_YN IS NOT NULL ');
    Sql.Add('  ORDER BY DEPT_NM,CONVERT(INT,GA_YN),SEQ1 ');
    Open;

    cb_deptcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      with cb_deptcd.ComboItems.Add do
      begin
           Strings.Add(Fields[1].AsString);
           Strings.Add(Fields[0].AsString);
      end;
      Next;
    end;
  end;

    sg_Grid2.Cells[2, 0] := '이관할정보리스트';
    sg_Grid2.Cells[0, 1] := ' 1';  sg_Grid2.Cells[2, 1] := '발령정보';       sg_Grid2.Cells[3, 1] := 'GAAPOINT';   sg_Grid2.Cells[4, 1] := 'N';  sg_Grid2.AddCheckBox(1, 1,True,True);  sg_Grid2.Cells[1, 1] := '';
    sg_Grid2.Cells[0, 2] := ' 2';  sg_Grid2.Cells[2, 2] := '학력정보';       sg_Grid2.Cells[3, 2] := 'GASCHOLT';   sg_Grid2.Cells[4, 2] := 'N';  sg_Grid2.AddCheckBox(1, 2,True,True);  sg_Grid2.Cells[1, 2] := '';
    sg_Grid2.Cells[0, 3] := ' 3';  sg_Grid2.Cells[2, 3] := '가족정보';       sg_Grid2.Cells[3, 3] := 'GAFAMLYT';   sg_Grid2.Cells[4, 3] := 'N';  sg_Grid2.AddCheckBox(1, 3,True,True);  sg_Grid2.Cells[1, 3] := '';
    sg_Grid2.Cells[0, 4] := ' 4';  sg_Grid2.Cells[2, 4] := '자격면허정보';   sg_Grid2.Cells[3, 4] := 'GAQULICT';   sg_Grid2.Cells[4, 4] := 'N';  sg_Grid2.AddCheckBox(1, 4,True,True);  sg_Grid2.Cells[1, 4] := '';
    sg_Grid2.Cells[0, 5] := ' 5';  sg_Grid2.Cells[2, 5] := '경력정보';       sg_Grid2.Cells[3, 5] := 'GAWOIWKT';   sg_Grid2.Cells[4, 5] := 'N';  sg_Grid2.AddCheckBox(1, 5,True,True);  sg_Grid2.Cells[1, 5] := '';
    sg_Grid2.Cells[0, 6] := ' 6';  sg_Grid2.Cells[2, 6] := '상훈정보';       sg_Grid2.Cells[3, 6] := 'GAAWARDT';   sg_Grid2.Cells[4, 6] := 'N';  sg_Grid2.AddCheckBox(1, 6,True,True);  sg_Grid2.Cells[1, 6] := '';
    sg_Grid2.Cells[0, 7] := ' 7';  sg_Grid2.Cells[2, 7] := '징계정보';       sg_Grid2.Cells[3, 7] := 'GAPUNSHT';   sg_Grid2.Cells[4, 7] := 'N';  sg_Grid2.AddCheckBox(1, 7,True,True);  sg_Grid2.Cells[1, 7] := '';
    sg_Grid2.Cells[0, 8] := ' 8';  sg_Grid2.Cells[2, 8] := '근태정보1';      sg_Grid2.Cells[3, 8] := 'GAWRKSAT';   sg_Grid2.Cells[4, 8] := 'N';  sg_Grid2.AddCheckBox(1, 8,True,True);  sg_Grid2.Cells[1, 8] := '';
    sg_Grid2.Cells[0, 9] := ' 9';  sg_Grid2.Cells[2, 9] := '근태정보2';      sg_Grid2.Cells[3, 9] := 'GAWRKSDT';   sg_Grid2.Cells[4, 9] := 'N';  sg_Grid2.AddCheckBox(1, 9,True,True);  sg_Grid2.Cells[1, 9] := '';
    //sg_Grid2.Cells[0,10] := ' 9';  sg_Grid2.Cells[1,10] := '급여기본정보';   sg_Grid2.Cells[2,10] := 'GBSALBCT';
    //sg_Grid2.Cells[0,11] := '10';  sg_Grid2.Cells[1,11] := '급여지급정보';   sg_Grid2.Cells[2,11] := 'GBMOSALT';

    for nRow := 0 to sg_Grid2.ColCount - 1 do
    begin
        AutoSizeGridColumnSync(sg_Grid2,nRow);
    end;
    sg_Grid2.ColWidths[3] := 0;
    sg_Grid2.ColWidths[4] := 0;
    sg_Grid2.ColWidths[5] := 0;
    //FieldString_Checking_Grid('GBSALBCT');
end;

procedure TGA0700S.bbt_closeClick(Sender: TObject);
begin
    Close;
end;

procedure TGA0700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0700S := nil;
   Action := caFree;
end;



procedure TGA0700S.CDSet_GAINSAMT_Open_Procedure(DEPT_CD : String);
var
   nRow,nCol : Integer;
begin
    for nRow := 1 to sg_Grid1.RowCount - 1 do
    begin
        for nCol := 1 to sg_Grid1.ColCount - 1 do
        begin
            sg_Grid1.Cells[nCol,nRow] := '';
        end;
    end;
    sg_Grid1.RowCount := 3;
    
    with CDSet1 do
    begin
        Sql.Clear;
        Sql.Add(' SELECT ID,NM,null PREV_ID FROM GAINSAMT ');
        Sql.Add(' WHERE RET_DTE IS NULL ');
        Sql.Add('   AND ID <> PREV_ID ' );
        if Trim(DEPT_CD) <> '' then
        Sql.Add('   AND DEPT_CD = ' + '''' + Trim(DEPT_CD) + ''' ');
        Open;
        nRow := 1;
        sg_Grid1.Cells[2,0] := '개인번호';
        sg_Grid1.Cells[3,0] := '성   명';
        sg_Grid1.Cells[4,0] := '이전개인번호';
        First;
        While Not Eof do
        begin
            sg_Grid1.Cells[0,nRow] := IntToStr(nRow);
            sg_Grid1.AddCheckBox(1,nRow,True,True);
            sg_Grid1.Cells[1,nRow] := '';
            sg_Grid1.Cells[2,nRow] := Trim(CDSet1.FieldByName('ID').AsString);
            sg_Grid1.Cells[3,nRow] := Trim(CDSet1.FieldByName('NM').AsString);
            sg_Grid1.Cells[4,nRow] := Trim(CDSet1.FieldByName('PREV_ID').AsString);
            sg_Grid1.Cells[5,nRow] := 'N';
            INC(nRow);
            SG_Grid1.RowCount := nRow;
            Next;
        end;
    end;
    for nRow := 0 to sg_Grid1.ColCount - 1 do
    begin
        AutoSizeGridColumnSync(sg_Grid1,nRow);
    end;
    for nRow := 0 to sg_Grid2.ColCount - 1 do
    begin
        AutoSizeGridColumnSync(sg_Grid2,nRow);
    end;
    sg_Grid1.ColWidths[5] := 0;
    sg_Grid2.ColWidths[3] := 0;
    sg_Grid2.ColWidths[4] := 0;
    sg_Grid2.ColWidths[5] := 0;
end;

procedure TGA0700S.bbt_findClick(Sender: TObject);
begin
    CDSet_GAINSAMT_Open_Procedure(Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]));
end;

procedure TGA0700S.sg_grid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and (ACol = 1) Then
        CanEdit := True;
end;

procedure TGA0700S.sg_grid1CheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then begin
        if State = True Then
           sg_Grid1.Cells[5,ARow] := 'Y'
        else
           sg_Grid1.Cells[5,ARow] := 'N';
     end;
end;

procedure TGA0700S.sg_grid1GetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
      HAlign :=  taCenter;
end;

procedure TGA0700S.cb_deptcdChange(Sender: TObject);
begin
    CDSet_GAINSAMT_Open_Procedure(Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]));
end;

procedure TGA0700S.bbt_saveClick(Sender: TObject);
var
  nRow,nRow1,nCol : Integer;
begin
    ProgressBar1.Visible := True;
    ProgressBar1.Position := 0;
    ProgressBar1.Max := sg_Grid1.RowCount - 1 ;
    for nRow := 1 to sg_Grid1.RowCount - 1 do
    begin
        if Trim(sg_Grid1.Cells[5,nRow]) = 'Y' then
        begin
            for nRow1 := 1 to sg_Grid2.RowCount - 1 do
            begin
                if (Trim(sg_Grid2.Cells[3,nRow1]) <> '') and (Trim(sg_Grid2.Cells[4,nRow1]) = 'Y') then
                begin
                    FieldString_Checking_Grid(sg_Grid2.Cells[3,nRow1],sg_Grid1.Cells[4,nRow],sg_Grid1.Cells[2,nRow]);
                    if Trim(sg_Grid3.Cells[0,0]) <> '' then
                    begin
                        Insert_Table_Procedure(sg_Grid1.Cells[2,nRow]);
                        //Insert_Table(sg_Grid2.Cells[2,nRow1],sg_Grid1.Cells[4,nRow],sg_Grid1.Cells[2,nRow]);
                    end;
                end;
            end;
        end;
        ProgressBar1.Position := ProgressBar1.Position + 1;
    end;
    ProgressBar1.Visible := False;
end;


procedure TGA0700S.Insert_Table(sTable_Name,sOld_ID,New_ID : String);
var
  nRow,nCol : Integer;
begin
    With CDSet1 do
    begin
        First;
        While Not Eof do
        begin
            With CDSet2 do
            begin
              Sql.Clear;
              Sql.Add(' INSERT INTO ' + Trim(sTable_Name) + '  SELECT  ');
              for nCol := 0 to sg_Grid3.RowCount  do
              begin
                  if Trim(sg_Grid3.Cells[0,nCol]) = 'ID' then Sql.Add(' ' + '''' + Trim(New_ID) + ''', ')
                  else if Trim(sg_Grid3.Cells[0,nCol]) = 'JOBTYPE_CD' then Sql.Add(' ' + '''' + Trim(s_JOBTYPE_CD) + ''', ')
                  else if Trim(sg_Grid3.Cells[0,nCol]) = 'POSRK_CD' then Sql.Add(' ' + '''' + Trim(s_POSRK_CD) + ''', ')
                  else if Trim(sg_Grid3.Cells[0,nCol]) = 'DEPT_CD' then Sql.Add(' ' + '''' + Trim(s_DEPT_CD) + ''', ')
                  else if Trim(sg_Grid3.Cells[0,nCol]) = 'COST_UNT_CD' then Sql.Add(' ' + '''' + Trim(s_COST_UNT_CD) + ''', ')
                  else
                  begin
                    if nCol <> sg_Grid3.RowCount then
                        Sql.Add(' ' + Trim(sg_Grid3.Cells[0,nCol]) + ', ')
                    else
                       Sql.Add(' ' + Trim(sg_Grid3.Cells[0,nCol]) + ' )  ');
                  end;
              end;
              Sql.Add(' FROM ' + Trim(sTable_Name) + '  ');
              if Trim(sOld_ID) <> '' then
              Sql.Add('   WSHERE ID = ' + '''' + Trim(sOld_ID) + ''' ');
              Memo1.Text := Sql.Text;
              ExecSql;
            end;
            Next;
        end;
    end;
end;


procedure TGA0700S.Insert_Table_Procedure(New_ID : String);
var
  nRow,nCol : Integer;
begin
    With CDSet1 do
    begin
        First;
        While Not Eof do
        begin
            Try
                With Insert_Query do
                begin
                  Append;
                  for nCol := 0 to sg_Grid3.RowCount  do
                  begin
                      if Trim(sg_Grid3.Cells[0,nCol]) = 'ID' then                 FieldByName('ID').AsString          :=  Trim(New_ID)
                      //else if Trim(sg_Grid3.Cells[0,nCol]) = 'JOBTYPE_CD' then    FieldByName('JOBTYPE_CD').AsString  :=  Trim(s_JOBTYPE_CD)
                      //else if Trim(sg_Grid3.Cells[0,nCol]) = 'POSRK_CD' then      FieldByName('POSRK_CD').AsString    :=  Trim(s_POSRK_CD)
                      //else if Trim(sg_Grid3.Cells[0,nCol]) = 'DEPT_CD' then       FieldByName('DEPT_CD').AsString     :=  Trim(s_DEPT_CD)
                      //else if Trim(sg_Grid3.Cells[0,nCol]) = 'COST_UNT_CD' then   FieldByName('COST_UNT_CD').AsString :=  Trim(s_COST_UNT_CD)
                      else
                      begin
                        FieldByName(Trim(sg_Grid3.Cells[0,nCol])).AsVariant :=  CDSet1.FieldByName(Trim(sg_Grid3.Cells[0,nCol])).AsVariant;
                      end;
                  end;
                  Post;
                end;
            Except
             on E: Exception  do begin
                  Cancel;
             end;
            end;
            Next;
        end;
    end;
end;



procedure TGA0700S.FieldString_Checking_Grid(sTable_Name,sOld_ID,New_ID : String);
var
   nCount : Integer;
begin
    s_JOBTYPE_CD    := '';
    s_POSRK_CD      := '';
    s_DEPT_CD       := '';
    s_COST_UNT_CD   := '';


    With CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_CD FROM GAINSAMT  ');
      Sql.Add(' WHERE 1 = 1  ');
      if Trim(New_ID) <> '' then
      Sql.Add('   AND ID = ' + '''' + Trim(New_ID) + ''' ');
      Open;
      s_JOBTYPE_CD    := FieldByName('JOBTYPE_CD').AsString;
      s_POSRK_CD      := FieldByName('POSRK_CD').AsString;
      s_DEPT_CD       := FieldByName('DEPT_CD').AsString;;
      s_COST_UNT_CD   := FieldByName('COST_UNT_CD').AsString;;

      Sql.Clear;
      Sql.Add(' SELECT * FROM ' + Trim(sTable_Name) + '  ');
      Sql.Add(' WHERE 1 = 1  ');
      if Trim(sOld_ID) <> '' then
      Sql.Add('   AND ID = ' + '''' + Trim(sOld_ID) + ''' ');
      Open;
      sg_Grid3.Clear;
      for nCount := 0 to CDSet1.FieldCount - 1 do
      begin
        sg_Grid3.Cells[0,nCount] := CDSet1.Fields.Fields[nCount].DisplayName;
        sg_Grid3.RowCount := nCount;
      end;
    end;
    
    with Insert_Query do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM ' + Trim(sTable_Name) + '  ');
      Sql.Add(' WHERE 1 = 1  ');
      if Trim(New_ID) <> '' then
      Sql.Add('   AND ID = ' + '''' + Trim(New_ID) + ''' ');
      Open;
    end;
end;

procedure TGA0700S.sg_grid2CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and (ACol = 1) Then
        CanEdit := True;
end;

procedure TGA0700S.sg_grid2CheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then begin
        if State = True Then
           sg_Grid2.Cells[4,ARow] := 'Y'
        else
           sg_Grid2.Cells[4,ARow] := 'N';
     end;
end;

end.
