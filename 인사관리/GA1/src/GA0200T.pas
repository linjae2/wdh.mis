unit GA0200T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, DBCtrls, StdCtrls, ExtCtrls, Buttons, DB, ADODB,
  Grids, DBGrids, CheckLst, BaseGrid, AdvGrid, AdvCGrid;

type
  TGA0200S = class(TForm)
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    Panel3: TPanel;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    Panel4: TPanel;
    Panel5: TPanel;
    bbn_Apply: TBitBtn;
    ed_NAME: TEdit;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    bbt_Query: TBitBtn;
    bbt_Close: TBitBtn;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    Label1: TLabel;
    bbt_delete: TBitBtn;
    Label2: TLabel;
    cbx_CostNm: TComboBox;
    Panel6: TPanel;
    bbn_AllCancel: TBitBtn;
    bbn_SelectAll: TBitBtn;
    ed_ID: TEdit;
    AdvColumnGrid1: TAdvColumnGrid;
    procedure FormShow(Sender: TObject);
    procedure bbn_CloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbn_SelectAllClick(Sender: TObject);
    procedure bbn_AllCancelClick(Sender: TObject);
    procedure bbn_DeleteClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbn_ApplyClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
    procedure AdvColumnGrid1CheckBoxClick(Sender: TObject; ACol, ARow: Integer; State: Boolean);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,  ACol: Integer; var CanEdit: Boolean);

  private
    { Private declarations }
    st_DeptCd : TStringList;
    procedure CDDataSet_CDSet1_Open_Procedure(NM,DEPT : String);
    procedure CDDataSet_CDSet1_Update_Procedure;
    Function  ProGram_Name_Return(PG_NAME : String) : String;

    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure SetValue(aGrid: TAdvColumnGrid; aFNo: Integer; aValue: String);
  public
    { Public declarations }
  end;

var
  GA0200S: TGA0200S;

implementation

uses
    GA1001T, GADMCOT  ;

{$R *.dfm}


procedure TGA0200S.FormShow(Sender: TObject);
var
  i: Integer;
begin
  GADMCOS.CDSet005.Active := False;
  GADMCOS.CDSet005.Active := True;

  GADMCOS.CDSet007.Active := False;
  GADMCOS.CDSet007.Active := True;

  GADMCOS.CDSet099.Active := False;
  GADMCOS.CDSet099.Active := True;

  With GADMCOS.CDSet_dept do
  begin
    Close;
    Open;
    First;
    While Not Eof do
    begin
       cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
       st_DeptCd.Add(FieldByName('CCD').AsString);
       Next;
    end;
  end;
  cbx_CostNm.ItemIndex := -1;

  with CDSet2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT FILENAME,FILEDESC   ');
    Sql.Add('   FROM CCEXECUT            ');
    Sql.Add('  WHERE USE_YN = ''Y''      ');
    Open;

    if CDSet2.RecordCount > 0 then
    begin
      i := 0;
      InitGrid(AdvColumnGrid1);

      AdvColumnGrid1.RowCount := CDSet2.RecordCount + 1;

      While Not Eof do
      begin
        Inc(i);

        AdvColumnGrid1.Cells[0, i] := Trim(FieldByName('FILEDESC').AsString);
        AdvColumnGrid1.Cells[3, i] := Trim(FieldByName('FILENAME').AsString);

        AdvColumnGrid1.AddCheckBox(1, i, False, False);
        AdvColumnGrid1.AddCheckBox(2, i, False, False);

        Next;
      end;
    end;
    Close;
  end;
end;

procedure TGA0200S.bbn_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGA0200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA0200S := Nil;
  Action  := CaFree;
end;

procedure TGA0200S.bbn_SelectAllClick(Sender: TObject);
begin
   SetValue(AdvColumnGrid1, 1, 'Y');
end;

procedure TGA0200S.bbn_AllCancelClick(Sender: TObject);
begin
   SetValue(AdvColumnGrid1, 1, 'N');
   SetValue(AdvColumnGrid1, 2, 'N');   
end;

procedure TGA0200S.CDDataSet_CDSet1_Open_Procedure(NM,DEPT : String);
begin
  Try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT ID,NM,JOBTYPE_CD,isnull(POSRK_CD,'''')POSRK_CD,DEPT_CD FROM GAINSAMT      ');
      Sql.Add(' WHERE 1   =   1                                                                  ');
      if Trim(NM) <> '' then
      Sql.Add('   AND (NM LIKE ' + '''' + Trim(NM) + '%'' or ID LIKE ' + '''' + Trim(NM) + '%'') ');
      if Trim(DEPT) <> '' then
      Sql.Add('   AND DEPT_CD = ' + '''' + Trim(DEPT) + '''                                      ');
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0200S.bbn_DeleteClick(Sender: TObject);
begin
    CDSet1.Delete;
end;

procedure TGA0200S.BitBtn3Click(Sender: TObject);
begin
  CDSet1.Active := False;
end;

procedure TGA0200S.bbt_QueryClick(Sender: TObject);
var
  s_Costunt : String;
begin
  bbn_AllCancelClick(Sender);
  s_Costunt := '';
  if Trim(cbx_CostNm.Text) <> '' then
  s_Costunt := st_DeptCd[cbx_CostNm.ItemIndex];
  CDDataSet_CDSet1_Open_Procedure(ed_ID.Text,s_Costunt);
end;

procedure TGA0200S.bbn_ApplyClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 적용하시겠습니까??',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes :
      begin
        CDDataSet_CDSet1_Update_Procedure;
        ShowMessage('적용하였습니다. ');
      end;  

      mrNo : Exit;
  end;
end;

function RtnBool(aVal: Boolean): String;
begin
   if aVal then
      Result := 'Y'
   else
      Result := 'N';
end;

procedure TGA0200S.CDDataSet_CDSet1_Update_Procedure;
var
  i : integer;
  bUse, bMgr: Boolean;
  Pro_name : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    if CDSet1.RecordCount <= 0 then Exit;
    with CDSet1 do
    begin
      First;
      While Not Eof do
      begin
          /// 먼저 해당 사번에 대한 모든 자료를 지운다.
          with CDSet2 do
          begin
            Sql.Clear;
            Sql.Add('  DELETE FROM  CCEXUSRT     ');
            Sql.Add('  WHERE WKPERS = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''  ');
            ExecSql;
          end;

          for i:=0 to AdvColumnGrid1.RowCount-1 do
          begin
             if Trim(AdvColumnGrid1.Cells[3, i+1]) = '' then
                Continue;

             AdvColumnGrid1.GetCheckBoxState(1, i+1, bUse);

             if not bUse then
                Continue;

             AdvColumnGrid1.GetCheckBoxState(2, i+1, bMgr);

             Try
               with CDSet2 do
               begin
                 Sql.Clear;
                 Sql.Add('  INSERT INTO CCEXUSRT (WKPERS, FILENAME, DEF_YN, MGR_YN, EDIT_ID, EDIT_DTE)  ');
                 Sql.Add('  VALUES( ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' , ');
                 Sql.Add('  ' + ''''  + Trim(AdvColumnGrid1.Cells[3, i+1]) + ''' , ');
                 Sql.Add('  ' + ''''  + RtnBool(bUse)  + ''' , ');
                 Sql.Add('  ' + ''''  + RtnBool(bMgr)  + ''' , ');
                 Sql.Add('  ' + ''''  + Trim(s_UserId) + ''' , ');
                 Sql.Add('  CONVERT(CHAR(8),GETDATE(),112) )   ');
                 ExecSql;
               end;

             Except
               on E: Exception  do
               begin
                 with CDSet2 do
                 begin
                   Sql.Clear;
                   Sql.Add('  UPDATE CCEXUSRT     ');
                   Sql.Add('  SET FILENAME = ' + '''' + Trim(AdvColumnGrid1.Cells[3, i+1])  + '''  ');
                   Sql.Add('      DEF_YN  =  ' + ''''  + RtnBool(bUse)  + ''' , ');
                   Sql.Add('      MGR_YN  =  ' + ''''  + RtnBool(bMgr)  + ''' , ');
                   Sql.Add('      EDIT_ID =  ' + ''''  + Trim(s_UserId) + '''   ');
                   Sql.Add('      EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112)     ');
                   Sql.Add('  WHERE WKPERS = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''  ');
                   ExecSql;
                 end;
               end;
             end;
          end;
        Next;
      end;
    end;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0200S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.RowCount := 2;
end;

procedure TGA0200S.SetValue(aGrid: TAdvColumnGrid; aFNo: Integer; aValue: String);
var
  i: Integer;
begin
   for i:=0 to aGrid.RowCount-1 do
   begin
      aGrid.SetCheckBoxState(aFNo, i+1, Trim(aValue) = 'Y');
   end;
end;

Function TGA0200S.ProGram_Name_Return(PG_NAME : String) : String;
begin
  with CDSet2 do
  begin
    Sql.Clear;
    Sql.Add(' SELECT FILENAME FROM CCEXECUT ');
    Sql.Add(' WHERE FILEDESC LIKE ' + '''' + Trim(PG_NAME) + '%'' ');
    Open;
  end;
  Result := CDSet2.FieldByName('FILENAME').AsString;
end;

procedure TGA0200S.DBGrid1DblClick(Sender: TObject);
var
  i : integer;
begin
  SetValue(AdvColumnGrid1, 1, 'N');
  SetValue(AdvColumnGrid1, 2, 'N');

  if Trim(CDSet1.FieldByName('ID').AsString) <> '' then
  begin
    Try
      Screen.Cursor := crHourGlass;

      with CDSet2 do
      begin
        Sql.Clear;
        Sql.Add(' SELECT A.FILEDESC,              ');
        Sql.Add('        A.FILENAME,              ');
        Sql.Add('        B.MGR_YN                 ');
        Sql.Add('   FROM CCEXECUT A, CCEXUSRT B   ');
        Sql.Add('  WHERE A.FILENAME = B.FILENAME  ');
        Sql.Add('    AND A.USE_YN   = ''Y''       ');
        Sql.Add('    AND B.WKPERS = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''      ');

        Open;
        While Not Eof do
        begin
          for i := 0 to AdvColumnGrid1.RowCount-1 do
          begin
             if AnsiCompareText(Trim(AdvColumnGrid1.Cells[3, i+1]), Trim(FieldByName('FILENAME').AsString)) <> 0 then
                Continue;

             AdvColumnGrid1.SetCheckBoxState(1, i+1, True);

             if AnsiCompareText(Trim(FieldByName('MGR_YN').AsString), 'Y') = 0 then
                AdvColumnGrid1.SetCheckBoxState(2, i+1, True);
          end;
          Next;
        end;
      end;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA0200S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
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

      sString := ' SELECT         '
                +'    ID,	        '    //*Y*/	/*개인번호*/
                +'    NM,		      '    //*성명*/
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +'FROM GAINSAMT   '
                +'WHERE (NM LIKE ''' + Trim(ed_NAME.Text)+'%'''
                +'   OR  ID LIKE ''' + Trim(ed_NAME.Text)+'%'')';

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
        ed_NAME.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString;
        ed_ID.Text     := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
        Exit;
      end;
      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_NAME.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString;
        ed_ID.Text     := GA1001S.CDSetnm.FieldByName('ID').AsString;
        GA1001S.Free;
      end;
    finally
      bbt_QueryClick(bbt_Query);
      DBGrid1DblClick(sender);
      ed_ID.Text :='';
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA0200S.FormCreate(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;
end;

procedure TGA0200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  st_DeptCd.Free;
end;

procedure TGA0200S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_CostNm.Text)) = 0 then
         Exit;

      if cbx_CostNm.DroppedDown then
      begin
        cbx_CostNm.DroppedDown := False;
      end
      else
      begin
        cbx_CostNm.DroppedDown := True;
        Key := #0 ;
      end;
   end;

end;

procedure TGA0200S.AdvColumnGrid1CheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
var
  tmp: Boolean;
begin
   if ACol <> 1 then
      exit;

   AdvColumnGrid1.GetCheckBoxState(2, ARow, tmp);

   if State then
      AdvColumnGrid1.RepaintCell(2, ARow);

   if (not State) and tmp then
      AdvColumnGrid1.SetCheckBoxState(2, ARow, False);
end;

procedure TGA0200S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
var
  tmpb: Boolean;
begin
   CanEdit := False;

   if not(ACol in [1,2]) then
      exit;

   if ACol = 1 then
      CanEdit := True;

   if ACol = 2 then
   begin
      AdvColumnGrid1.GetCheckBoxState(1, ARow, tmpb);

      CanEdit := tmpb;
  end;
end;

end.
