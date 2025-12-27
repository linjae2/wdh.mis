//------------------------------------------------------------------------------
// 프로그램명 : 상근비직원조회(GA9010S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, ComCtrls, DBCtrls, Db, DBClient,
  Provider, EntProv, Grids, DBGrids, endbclient, eprovider, Variants, ADODB;

type
  TGA9010S = class(TForm)
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    DTP_INDTE1: TDateTimePicker;
    DTP_INDTE2: TDateTimePicker;
    DTP_RETDTE1: TDateTimePicker;
    DTP_RETDTE2: TDateTimePicker;
    CBoxIN_DTE: TCheckBox;
    CBoxRET_DTE: TCheckBox;
    DBLCBox005Z: TDBLookupComboBox;
    Label3: TLabel;
    cbb_Dept: TComboBox;
    DBLCBox099: TDBLookupComboBox;
    cbb_Dept2: TComboBox;
    DBLCBox0992: TDBLookupComboBox;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    pl_Wait2: TPanel;
    Label10: TLabel;
    SaveDialog1: TSaveDialog;
    bbt_Text: TBitBtn;
    Panel5: TPanel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1ENG_NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1Lu_ADDR_ZIP: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1REGIT_NO: TStringField;
    CDSet1JOBTYPE_ENM: TStringField;
    CDSet1EMAIL_ADDR: TStringField;
    CDSet1ACCNO: TStringField;
    CDSet1COMP_NM: TStringField;
    CDSet1GAUN: TStringField;
    CDSet1GIJANG: TStringField;
    CDSet1SOMEA: TStringField;
    CDSet1SUBJECT: TStringField;
    CDSet1ADM_DTE: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1SINGUM: TStringField;
    CDSet1CARD: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1LICNO: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1POSRK_CD: TStringField;
    Memo1: TMemo;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox0992Enter(Sender: TObject);
    procedure DBLCBox0992KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_findClick(Sender: TObject);
    procedure DBLCBox005ZKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_TextClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    st_DeptCd, st_DeptCd2 : TStringList;
  public
    { Public declarations }
  end;

var
  GA9010S: TGA9010S;

implementation

uses GADMCOT, mUtils;

{$R *.DFM}

procedure TGA9010S.FormShow(Sender: TObject);
begin
   if GADMCOS.CDSet005Z.Active = False then GADMCOS.CDSet005Z.Active := True;
   if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
   if GADMCOS.CDSet_dept.Active = False then GADMCOS.CDSet_dept.Active := True;
   if GADMCOS.LU_INSAMBT_VIEW.Active = False then GADMCOS.LU_INSAMBT_VIEW.Active := True;

   st_DeptCd := TStringList.Create;
   st_DeptCd2 := TStringList.Create;
   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   //소속부서콤보, 근무지콤보에 ADD 아이템한다.
   GADMCOS.CDSet099.First;
   With GADMCOS.CDSet099 do
   begin
      While Not Eof do
      begin
         cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

   GADMCOS.CDSet_dept.First;
   With GADMCOS.CDSet_dept do
   begin
      While Not Eof do
      begin
         cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd2.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

end;

procedure TGA9010S.bbt_closeClick(Sender: TObject);
begin
   GA9010S.Close;
   GA9010S.Free;
end;

procedure TGA9010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9010S := nil;
   Action := caFree;
end;

procedure TGA9010S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA9010S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox099.KeyValue := '';
end;

procedure TGA9010S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA9010S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];

      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9010S.DBLCBox0992Enter(Sender: TObject);
begin
  if (DBLCBox0992.KeyValue <> null) then
  begin
    cbb_Dept2.ItemIndex := st_DeptCd2.IndexOf(DBLCBox0992.KeyValue);
  end
  else
    cbb_Dept2.ItemIndex := -1;

  cbb_Dept2.Visible := True;
  DBLCBox0992.Visible := False;
  cbb_Dept2.SetFocus;
end;

procedure TGA9010S.DBLCBox0992KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox0992.KeyValue := '';
end;

procedure TGA9010S.cbb_Dept2Exit(Sender: TObject);
begin
  if cbb_Dept2.ItemIndex >= 0 then
  begin
    DBLCBox0992.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];
  end;

  if Length(Trim(cbb_Dept2.Text)) = 0 then
  begin
    DBLCBox0992.KeyValue := '';
  end;

  cbb_Dept2.Visible := False;
  DBLCBox0992.Visible := True;
end;

procedure TGA9010S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;

    if cbb_Dept2.DroppedDown then
    begin
      if cbb_Dept2.ItemIndex >= 0 then
      begin
        DBLCBox0992.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];

      end;
      cbb_Dept2.DroppedDown := False;
    end
    else
    begin
      cbb_Dept2.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9010S.bbt_findClick(Sender: TObject);
begin
//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAINSABT9010					|
//#|	Description	: 상근비직원테이블을 조회한다.				|
//#|	Relational Table: GAINSABT						|
//#+------------------------------------------------------------------------------+
     Try
          //모래시계시작
          Screen.Cursor := crHourGlass ;
          memo1.Text := '';
          with CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT    *  FROM GAINSABT  ');
               Sql.Add('  WHERE 1   =  1 ');
               if Trim(DBLCBox099.Text) <> '' then
                    Sql.Add('    AND ( ISNULL(DEPT_CD,''NIL'') = ISNULL(' + '''' + DBLCBox099.KeyValue + ''', ISNULL(DEPT_CD,''NIL'')) ) ');
               if Trim(DBLCBox005Z.Text) <> '' then
                    Sql.Add('    AND ( ISNULL(JOBTYPE_CD,''NIL'') = ISNULL(' + '''' + DBLCBox005Z.KeyValue + ''', ISNULL(JOBTYPE_CD,''NIL'')) ) ');
               if Trim(DBLCBox0992.Text) <> '' then
                    Sql.Add('    AND ( ISNULL(COST_UNT_CD,''NIL'') = ISNULL(' + '''' + DBLCBox0992.KeyValue + ''', ISNULL(COST_UNT_CD,''NIL'')) ) ');
               if (CBoxIN_DTE.State = cbchecked) then
               begin
                    Sql.Add('    AND ( ISNULL(IN_DTE,''NIL'') BETWEEN ISNULL(' + '''' + DateToStr2(DTP_INDTE1.Date) + ''', ISNULL(IN_DTE,''NIL'')) ') ;
                    Sql.Add('                                 AND ISNULL(' + '''' + DateToStr2(DTP_INDTE2.Date) + ''', ISNULL(IN_DTE,''NIL'')) ) ');
               end;
               if (CBoxRET_DTE.State = cbchecked) then
               begin
                    Sql.Add('    AND ( ISNULL(RET_DTE,''NIL'') BETWEEN ISNULL(' + '''' + DateToStr2(DTP_RETDTE1.Date) + ''', ISNULL(RET_DTE,''NIL'')) ');
                    Sql.Add('    	                            AND     ISNULL(' + '''' + DateToStr2(DTP_RETDTE2.Date) + ''', ISNULL(RET_DTE,''NIL'')) ) ');
               end;
               Sql.Add('  ORDER BY NM ');
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          Screen.Cursor := crDefault ;//모래시계끝
     end;

   //해당자료가 없을시 메시지
   if CDSet1.RecordCount < 1 then
   begin
      ShowMessage('해당 비직원이 없습니다.');
      Exit;
   end;

end;

procedure TGA9010S.DBLCBox005ZKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005Z.KeyValue := '';
end;

procedure TGA9010S.bbt_TextClick(Sender: TObject);
var
  sString : String;
  i,nLen : Integer;
  fTextFile : TextFile;
  Chk : Boolean;
begin
  Chk := False;

  try
    if CDSet1.IsEmpty then
    begin
      ShowMessage('변환할 내용이 없습니다 !');
      Exit;
    end;

    if SaveDialog1.Execute then                              
    begin
      pl_Wait2.Visible := True;
      Label10.Caption := '자료변환 중 입니다 !';
      sysDelay(1);

      AssignFile(fTextFile, SaveDialog1.FileName + '.TXT');
      Rewrite(fTextFile);

      //CDSet1.FindField(lb_Field.Items[i])
      With CDSet1 do
      begin
        try
          First;
          DisableControls;
          for i := 0 to 27 do  //28개의 필드선택
          begin
              sString := sString+Fields[i].DisplayLabel+'*';
          end;
          WriteLn(fTextFile, sString);

          While not eof do
          begin
            sString := '';
            for i := 0 to 27 do //28개의 필드선택
               begin
                  nLen := Fields[i].DisplayWidth;
                  if (Pos('SSN',UpperCase(Fields[i].Name)) > 0) then
                       sString := sString+Copy(Fields[i].Text,1,6)+'-'+Copy(Fields[i].Text,7,7)+'*'
                  else if (Pos('IN_DTE',UpperCase(Fields[i].Name)) > 0)  or
                          (Pos('RET_DTE',UpperCase(Fields[i].Name)) > 0) then
                     begin
                        if Length(Fields[i].Text) > 0 then
                            sString := sString+Copy(Fields[i].Text,1,4)+'.'+Copy(Fields[i].Text,5,2)+'.'+
                                            Copy(Fields[i].Text,7,2)+'*'
                        else
                            sString := sString+Fields[i].Text+'*';
                     end
                  else
                     sString := sString+Fields[i].Text+'*';
               end;
            WriteLn(fTextFile, sString);
            Next;
            end;
         finally
          CDSet1.EnableControls;
          CDSet1.First;
          pl_Wait2.Visible := False;
        end;
        CloseFile(fTextFile);
      end;
      ShowMessage('변환 되었습니다 !');
    end;
  finally
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9010S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if GADMCOS.CDSet005Z.Active = True then GADMCOS.CDSet005Z.Active := False;
   if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
   if GADMCOS.CDSet_dept.Active = True then GADMCOS.CDSet_dept.Active := False;
   if GADMCOS.LU_INSAMBT_VIEW.Active = True then GADMCOS.LU_INSAMBT_VIEW.Active := False;
end;

end.
