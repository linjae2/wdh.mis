unit GB0200T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ComCtrls, DBCtrls, StdCtrls, ExtCtrls, Buttons, DB, ADODB,
   Grids, DBGrids, CheckLst, sButtonControl, sCustomButton;

type
   TGB0200S = class(TForm)
      Panel2: TPanel;
      StatusBar1: TStatusBar;
      Panel1: TPanel;
      CDSet2: TADOQuery;
      Panel3: TPanel;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      ed_NAME: TEdit;
      bbt_Query: TBitBtn;
      bbt_Close: TBitBtn;
      Label1: TLabel;
      bbt_delete: TBitBtn;
      bbt_input: TBitBtn;
      sBitBtn1: TsBitBtn;
      CDSet1: TADOQuery;
      RadioGroup1: TRadioGroup;
      ADOQuery1: TADOQuery;
      ed_ID: TEdit;
      procedure FormShow(Sender: TObject);
      procedure bbn_CloseClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbn_DeleteClick(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure bbn_ApplyClick(Sender: TObject);
      procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_inputClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure sBitBtn1Click(Sender: TObject);
   private
      { Private declarations }
      st_DeptCd: TStringList;
      procedure CDSet1_Open_Procedure;
      procedure CDDataSet_CDSet1_Open_Procedure(NM, DEPT: string);
      procedure CDDataSet_CDSet1_Update_Procedure;
      function ProGram_Name_Return(PG_NAME: string): string;
   public
      { Public declarations }
   end;

var
   GB0200S: TGB0200S;

implementation

uses GBDMT, GB1112T;

{$R *.dfm}

procedure TGB0200S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet005.Active := False;
   GBDMS.CDSet005.Active := True;

   GBDMS.CDSet007.Active := False;
   GBDMS.CDSet007.Active := True;
   CDSet1_Open_Procedure;

   //  if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
     //CDDataSet_CDSet1_Open_Procedure('@','');
end;

procedure TGB0200S.bbn_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGB0200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB0200S := nil;
   Action := CaFree;
end;

procedure TGB0200S.CDDataSet_CDSet1_Open_Procedure(NM, DEPT: string);
var
   i: Integer;
begin
   try
      Screen.Cursor := crHourGlass;

      with ADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,A.DEPT_CD,B.COST_UNT_NAME,JOBTYPE_NAME,POSRK_NAME FROM GAINSAMT A, GAINSAMT_VIEW B ');
         Sql.Add(' WHERE 1   =   1  ');
         Sql.Add('   AND A.ID = B.ID ');
         if Trim(NM) <> '' then
            Sql.Add('   AND (A.NM LIKE ' + '''' + Trim(NM) + '%'' or A.ID LIKE ' + '''' + Trim(NM) + '%'') ');
         Open;
         if RecordCount > 0 then
         begin
            with CDSet1 do
            begin
               Append;
               for i := 0 to ADOQuery1.FieldCount - 1 do
               begin
                  CDSet1.Fields[i].Value := ADOQuery1.Fields[i].Value;
               end;
               Post;
            end;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGB0200S.CDSet1_Open_Procedure;
var
   i: Integer;
begin
   try
      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT A.ID,A.NM,A.JOBTYPE_CD,A.POSRK_CD,A.DEPT_CD,B.COST_UNT_NAME,JOBTYPE_NAME,POSRK_NAME FROM GAINSAMT A, GAINSAMT_VIEW B ');
         Sql.Add(' WHERE 1   =   1  ');
         Sql.Add('   AND A.ID = B.ID ');
         Sql.Add('   AND A.ID = ''z0z0z0z'' ');
         Open;
      end;

   finally
   end;
end;

procedure TGB0200S.bbn_DeleteClick(Sender: TObject);
begin
   //  bbn_AllCancelClick(Sender);
   //  CDDataSet_CDSet1_Update_Procedure;
   CDSet1.Delete;
end;

procedure TGB0200S.BitBtn3Click(Sender: TObject);
begin
   CDSet1.Active := False;
end;

procedure TGB0200S.bbt_QueryClick(Sender: TObject);
var
   s_Costunt: string;
begin
   s_Costunt := '';
   CDDataSet_CDSet1_Open_Procedure(ed_ID.Text, s_Costunt);
end;

procedure TGB0200S.bbn_ApplyClick(Sender: TObject);
begin
   case MessageDlg('현재 내용을 적용하시겠습니까??', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
         begin
            CDDataSet_CDSet1_Update_Procedure;
            ShowMessage('적용하였습니다. ');
         end;

      mrNo: Exit;
   end;
end;

procedure TGB0200S.CDDataSet_CDSet1_Update_Procedure;
var
   i: integer;
   Pro_name: string;
begin
   try
      Screen.Cursor := crHourGlass;

      if CDSet1.RecordCount <= 0 then
         Exit;
      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            /// 먼저 해당 사번에 대한 모든 자료를 지운다.
            try
               with CDSet2 do
               begin
                  Sql.Clear;
                  Sql.Add('  UPDATE CCEXUSRT     ');
                  if RadioGroup1.ItemIndex = 0 then
                     Sql.Add('  SET DEF_YN = ''Y'' ')
                  else
                     Sql.Add('  SET DEF_YN = ''N'' ');
                  Sql.Add('  WHERE WKPERS = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + '''  ');
                  Sql.Add('    AND FILENAME = ''GBYPRC'' ');
                  ExecSql;
               end;
            except
               on E: Exception do
               begin
               end;
            end;
            Next;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

function TGB0200S.ProGram_Name_Return(PG_NAME: string): string;
begin
end;

procedure TGB0200S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   sString: string;
begin
   if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
   begin
      try
         Screen.Cursor := crHourGlass;
         ed_ID.Text := '';

         GB1112S := TGB1112S.Create(Self);
         GB1112S.CDSetnm.Close;
         GB1112S.CDSetnm.SQL.Clear;

         sString := ' SELECT '
            + '    ID,	        '
            + '    NM,		      '
            + '    SSN,		    '
            + '    JOBTYPE_CD,	'
            + '    POSRK_CD,	  '
            + '    DEPT_CD,    '
            + '    RET_DTE     '
            + 'FROM GAINSAMT   '
            + 'WHERE (NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
            + '   OR  ID LIKE ''' + Trim(ed_NAME.Text) + '%'')';

         GB1112S.CDSetnm.SQL.Text := sString;
         GB1112S.CDSetnm.Open;

         if GB1112S.CDSetnm.IsEmpty then
         begin
            ShowMessage('동일명이 없습니다 !');
            GB1112S.Free;
            Exit;
         end;

         //동명이인이 없을경우 조회한다
         if (GB1112S.CDSetnm.RecordCount = 1) then
         begin
            ed_NAME.Text := GB1112S.CDSetnm.FieldByName('NM').AsString;
            ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
            GB1112S.Free;
            Exit;
         end;
         //동명이인이 있을 경우 화면을 띄운다
         if GB1112S.ShowModal = mrOk then
         begin
            ed_NAME.Text := GB1112S.CDSetnm.FieldByName('NM').AsString;
            ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
            GB1112S.Free;
         end;
      finally
         bbt_QueryClick(bbt_Query);
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGB0200S.bbt_inputClick(Sender: TObject);
begin
   {  if lbl_ID.Caption = '' then
     begin
       ShowMessage('사용자를 조회하십시오. !');
       ed_NAME.SetFocus;
       exit;
     end;

     Try
       Screen.Cursor := crHourGlass;

       with CDSet2 do
       begin
         Sql.Clear;
         Sql.Add('  SELECT ID,RET_DTE FROM GAINSAMT ');
         Sql.Add('  WHERE ID = ' + '''' + lbl_ID.Caption + ''' ');
         Open;

         if (Trim(FieldByName('RET_DTE').AsString) <> '') OR (Trim(FieldByName('ID').AsString) = '') then
         begin
           ShowMessage('퇴직자이거나 존재하지않는 사번입니다.');
           exit;
         end;

         if CDSet1.Active = False then
           CDDataSet_CDSet1_Open_Procedure('1');

         if CDSet1.Locate('ID', lbl_ID.Caption, []) then
         begin
           ShowMessage('이미 사용자관리에 추가된 사용자입니다.');
           ed_NAME.SetFocus;
           exit;
         end;

         CDSet1.Append;
         CDSet1.FieldByName('ID').AsString := CDSet2.FieldByName('ID').AsString;
         CDSet1.FieldByName('NM').AsString := CDSet2.FieldByName('NM').AsString;
         CDSet1.FieldByName('DEPT_CD').AsString := CDSet2.FieldByName('DEPT_CD').AsString;
         CDSet1.FieldByName('JOBTYPE_CD').AsString := CDSet2.FieldByName('JOBTYPE_CD').AsString;
         CDSet1.FieldByName('POSRK_CD').AsString := CDSet2.FieldByName('POSRK_CD').AsString;
         CDSet1.Post;
       end;

     finally
       Screen.Cursor := crDefault;
     end;   }
end;

procedure TGB0200S.FormCreate(Sender: TObject);
begin
   st_DeptCd := TStringList.Create;
end;

procedure TGB0200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   st_DeptCd.Free;
end;

procedure TGB0200S.sBitBtn1Click(Sender: TObject);
begin
   if CDSet1.RecordCount > 0 then
   begin
      CDDataSet_CDSet1_Update_Procedure;
      ShowMessage('적용되었습니다.');
      CDSet1_Open_Procedure;
   end;
end;

end.

