unit GA1100T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, AdvCombo, ColCombo, Buttons, Grids,
  DB, ADODB, DBGrids, Menus, QuickRpt;

type
  TGA1100S = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    RadioGroup1: TRadioGroup;
    Panel3: TPanel;
    cb_deptcd: TColumnComboBox;
    Edit1: TEdit;
    Edit2: TEdit;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    bbt_find: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_close: TBitBtn;
    CDSet_Temp: TADOQuery;
    CDSet1: TADOQuery;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1DEPT_NAME: TStringField;
    CDSet1JOBTYPE_NAME: TStringField;
    CDSet1POSRK_NAME: TStringField;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    CheckBox1: TCheckBox;
    CDSet2: TADOQuery;
    bbt_print: TBitBtn;
    CDSet1DEPT_CD: TStringField;
    CheckBox2: TCheckBox;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure RadioGroup1Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
  private
    { Private declarations }
    procedure Select_GAINSA_Grid_Setting(ID,DEPT_CD : String);
    Function  Return_Master_CodeDate(skey,CDGUBN,CCD : String) : String;
  public
    { Public declarations }
  end;

var
  GA1100S: TGA1100S;

implementation

{$R *.dfm}


uses mutils, GADMCOT, GA1101R, GA1102R, GA1103R, GA1104R, GA1105R, GA0000T;




procedure TGA1100S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA1100S.FormShow(Sender: TObject);
begin
  With CDSet_Temp do
  begin
    Sql.Clear;
    Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
    Sql.Add('  WHERE GA_YN IS NOT NULL ');
    Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
    Open;

    cb_deptcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      with cb_deptcd.ComboItems.Add do
      begin
           Strings.Add(FieldByName('DEPT_NM').AsString);
           Strings.Add(FieldByName('DEPT_CD').AsString);
      end;
      Next;
    end;
  end;
  cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept) ;
end;

procedure TGA1100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA1100S := NIL;
  Action := Cafree;
end;

procedure TGA1100S.sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  // 가운데 정렬
  if (ARow >= 0) then
  begin
    StringGrid_DrawCell2(Sender,ACol, ARow,Rect,1);
  end;

end;

procedure TGA1100S.RadioGroup1Click(Sender: TObject);
begin
  Case RadioGroup1.ItemIndex of
    0 : begin
            cb_deptcd.ItemIndex := -1;
            cb_deptcd.Enabled := false;
            Edit1.Enabled := True;
            Edit1.Text := '';
            Edit2.Text := '';
        end;
    1 : begin
            cb_deptcd.ItemIndex := -1;
            cb_deptcd.Enabled := False;
            Edit1.Enabled := False;
            Edit1.Text := '';
            Edit2.Text := '';
            if CDSet1.Active = True then
            begin
              CDSet1.Active := False;
              CDSet1.Active := True;
            end;
        end;
    2 : begin
            cb_deptcd.Enabled := True;
            Edit1.Enabled := False;
            Edit1.Text := '';
            Edit2.Text := '';
            if CDSet1.Active = True then
            begin
              CDSet1.Active := False;
              CDSet1.Active := True;
            end;
        end;
  end;
end;

procedure TGA1100S.bbt_findClick(Sender: TObject);
begin
  Case RadioGroup1.ItemIndex of
    0 : begin
          if Trim(Edit1.Text) <> '' then
          begin
              Select_GAINSA_Grid_Setting(Trim(Edit1.Text),'');
              Edit1.Text := Trim(CDSet_Temp.FieldByName('ID').AsString);
              Edit2.Text := Trim(CDSet_Temp.FieldByName('NM').AsString);
          end;
        end;
    1 : begin
          if CDSet1.Active = True then
          begin
              CDSet1.Active := False;
              CDSet1.Active := True;
          end;
          Select_GAINSA_Grid_Setting('','');
        end;
    2 : begin
          if CDSet1.Active = True then
          begin
              CDSet1.Active := False;
              CDSet1.Active := True;
          end;
          Select_GAINSA_Grid_Setting('',Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]));
        end;
  end;
end;


procedure TGA1100S.Select_GAINSA_Grid_Setting(ID,DEPT_CD : String);
var
  nCol,nRow : Integer;
begin
  
  with  CDSet_Temp do
  begin
    Sql.Clear;
    Sql.ADD(' SELECT ID,NM,SSN,DEPT_CD,COST_UNT_CD,JOBTYPE_CD,POSRK_CD,PYSTEP FROM GAINSAMT ');
    Sql.ADD(' WHERE 1  =   1  ');
    if Trim(ID) <> '' then
    Sql.ADD('   AND (ID = ''' + Trim(ID) + '''  OR NM LIKE ''%'  + Trim(ID) + '%'') ');
    if Trim(DEPT_CD) <> '' then
    Sql.ADD('   AND DEPT_CD = ''' + Trim(DEPT_CD) + ''' ');
    if CheckBox1.Checked = False then
    Sql.ADD('   AND LTRIM(RTRIM(RET_DTE)) IS NULL ');
    Open;
    First;
    While Not Eof do
    begin
      if CDSet1.Active = False then CDSet1.Active := True;
      if CDSet1.Locate('ID',Trim(FieldByName('ID').AsString),[]) = False then
      begin
        with CDSet1 do
        begin
          Append;
          for nCol := 0 to   CDSet_Temp.FieldCount - 1 do
          begin
            CDSet1.Fields.Fields[nCol].AsVariant := CDSet_Temp.Fields.Fields[nCol].AsVariant;
          end;
          Post;
        end;
      end;
      Next;
    end;
  end;
end;



procedure TGA1100S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_findClick(NIL);
  end;
end;


Function TGA1100S.Return_Master_CodeDate(skey,CDGUBN,CCD : String) : String;
var
  wADOQuery : TADOQuery;
  iResult  : String;
begin
  iResult  := '';
  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GADMCOS.ADOConn;
  with wADOQuery do
  begin
    Sql.Clear;
    if skey = '2' then
    begin
        Sql.Add(' SELECT CCD,	CODNAME FROM CCCODEST ');
        Sql.Add(' WHERE 1 = 1 ');
        Sql.Add('   AND CODEGUBN = ''' + Trim(CDGUBN) + ''' ');
        Sql.Add('   AND CCD = ''' + Trim(CCD) + ''' ');
        Sql.Add(' AND YN IN (''Y'', ''y'') ');
        Sql.Add(' ORDER BY CCD,CODNAME ');
    end
    else
    begin
        Sql.Add(' SELECT DEPT_CD,DEPT_NM FROM CCDEPART ');
        Sql.Add(' WHERE 1 = 1 ');
        Sql.Add('   AND DEPT_CD = ''' + Trim(CCD) + ''' ');
    end;
    Open;
    iResult := Fields[1].AsString;
  end;
  wADOQuery.Destroy;
  Result := iResult;
end;




procedure TGA1100S.N1Click(Sender: TObject);
begin
  if CDSet1.Active = False then CDSet1.Active := True;
  if CDSet1.RecordCount > 0 then  CDSet1.Delete;
end;

procedure TGA1100S.N2Click(Sender: TObject);
begin
  if CDSet1.Active = True then
  begin
    CDSet1.Active := False;
    CDSet1.Active := True;
  end;
end;

procedure TGA1100S.bbt_PreviewClick(Sender: TObject);
begin
  if CDSet1.RecordCount > 0 then
  begin

    with CDSet1 do
    begin
        if CheckBox2.Checked = True then
        begin
          GA1102B := TGA1102B.create(Application);
          //GA1102B.cnt := 1;
        end
        else
        begin
            GA1101B := TGA1101B.create(Application);
            GA1102B := TGA1102B.create(Application);
            GA1103B := TGA1103B.create(Application);
            GA1104B := TGA1104B.create(Application);
            GA1105B := TGA1105B.create(Application);
        end;
        if CheckBox2.Checked = True then
        begin
            //발령..
            with GA1102B do
            begin
              with GA1102B_CDSet1 do
              begin
                Sql.Clear;
                Sql.Add('SELECT * FROM GAAPOINT ');
                Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                Sql.Add('ORDER BY DTE ,SEQ');
                Open;
              end;
            end;
        end
        else
        begin
            with GA1101B do
            begin
              with GA1101B_CDSet1 do
              begin
                Sql.Clear;
                Sql.Add('SELECT * FROM GAINSAMT ');
                Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                Open;
              end;

              with GA1101B_CDSet2 do
              begin
                Sql.Clear;
                Sql.Add('SELECT PHOTO FROM GAPHOTOT ');
                Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                Open;
              end;
            end;

            //발령..
            with GA1102B do
            begin
              with GA1102B_CDSet1 do
              begin
                Sql.Clear;
                Sql.Add('SELECT * FROM GAAPOINT ');
                Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                Sql.Add('ORDER BY DTE ,SEQ');
                Open;
              end;
            end;

            //학력..
            with GA1103B do
            begin
              with GA1103B_CDSet1 do
              begin
                Sql.Clear;
                Sql.Add('SELECT * FROM GASCHOLT ');
                Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                Sql.Add('ORDER BY SCHOLAR_SDTE DESC ');
                Open;
              end;
            end;

            //가족사항
            with GA1104B do
            begin
              with GA1104B_CDSet1 do
              begin
                Sql.Clear;
                Sql.Add('SELECT * FROM GAFAMLYT ');
                Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                Sql.Add('ORDER BY FAMLY_CD ');
                Open;
              end;
            end;

            //자격면허
            with GA1105B do
            begin
              with GA1105B_CDSet1 do
              begin
                Sql.Clear;
                Sql.Add('SELECT * FROM GAQULICT ');
                Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                Open;
              end;
            end;
        end;

        //GA0000S.QRCompositeReport1.Reports.Clear;
        if CheckBox2.Checked = True then
        begin
            //GA0000S.QRCompositeReport1.Reports.Add(GA1102B.QuickRep1);
            GA1102B.QuickRep1.Preview;
        end
        else
        begin
            //GA0000S.QRCompositeReport1.Reports.Add(GA1101B.QuickRep1);
            //GA0000S.QRCompositeReport1.Reports.Add(GA1102B.QuickRep1);
            //GA0000S.QRCompositeReport1.Reports.Add(GA1103B.QuickRep1);
            //GA0000S.QRCompositeReport1.Reports.Add(GA1104B.QuickRep1);
            //GA0000S.QRCompositeReport1.Reports.Add(GA1105B.QuickRep1);
            GA1101B.QuickRep1.Preview;
            GA1102B.QuickRep1.Preview;
            GA1103B.QuickRep1.Preview;
            GA1104B.QuickRep1.Preview;
            GA1105B.QuickRep1.Preview;
        end;
        //GA0000S.QRCompositeReport1.Preview;
        if CheckBox2.Checked = True then
        begin
            GA1102B.Free;
        end
        else
        begin
            GA1101B.Free;
            GA1102B.Free;
            GA1103B.Free;
            GA1104B.Free;
            GA1105B.Free;
        end;

    end;
  end;
end;

procedure TGA1100S.bbt_printClick(Sender: TObject);
begin
  if CDSet1.RecordCount > 0 then
  begin
    with CDSet1 do
    begin
        First;
        While Not Eof do
        begin

            if CheckBox2.Checked = True then
            begin
              GA1102B := TGA1102B.create(Application);
            end
            else
            begin
                GA1101B := TGA1101B.create(Application);
                GA1102B := TGA1102B.create(Application);
                GA1103B := TGA1103B.create(Application);
                GA1104B := TGA1104B.create(Application);
                GA1105B := TGA1105B.create(Application);
            end;
            if CheckBox2.Checked = True then
            begin
                //발령..
                with GA1102B do
                begin
                  with GA1102B_CDSet1 do
                  begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM GAAPOINT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Sql.Add('ORDER BY DTE ,SEQ');
                    Open;
                  end;
                end;
            end
            else
            begin
                with GA1101B do
                begin
                  with GA1101B_CDSet1 do
                  begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM GAINSAMT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Open;
                  end;

                  with GA1101B_CDSet2 do
                  begin
                    Sql.Clear;
                    Sql.Add('SELECT PHOTO FROM GAPHOTOT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Open;
                  end;
                end;

                //발령..
                with GA1102B do
                begin
                  with GA1102B_CDSet1 do
                  begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM GAAPOINT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Sql.Add('ORDER BY DTE ,SEQ');
                    Open;
                  end;
                end;

                //학력..
                with GA1103B do
                begin
                  with GA1103B_CDSet1 do
                  begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM GASCHOLT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Sql.Add('ORDER BY SCHOLAR_SDTE DESC ');
                    Open;
                  end;
                end;

                //가족사항
                with GA1104B do
                begin
                  with GA1104B_CDSet1 do
                  begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM GAFAMLYT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Sql.Add('ORDER BY FAMLY_CD ');
                    Open;
                  end;
                end;

                //자격면허
                with GA1105B do
                begin
                  with GA1105B_CDSet1 do
                  begin
                    Sql.Clear;
                    Sql.Add('SELECT * FROM GAQULICT ');
                    Sql.Add('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
                    Open;
                  end;
                end;
            end;

            if CheckBox2.Checked = True then
            begin
              GA1102B.QuickRep1.Print;
              GA1102B.Free;
            end
            else
            begin
              GA1101B.QuickRep1.Print;
              GA1102B.QuickRep1.Print;
              GA1103B.QuickRep1.Print;
              GA1104B.QuickRep1.Print;
              GA1105B.QuickRep1.Print;
              GA1101B.Free;
              GA1102B.Free;
              GA1103B.Free;
              GA1104B.Free;
              GA1105B.Free;
            end;

            Next;
        end;
    end;
  end;

end;

end.
