unit GC5020T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db,   Grids, DBGrids, StdCtrls, DBCtrls, Mask,
  ComCtrls, Buttons, ExtCtrls, ADODB;

type
  TGC5020S = class(TForm)
    pn_cond: TPanel;
    Label3: TLabel;
    pn_job: TPanel;
    bbt_save: TBitBtn;
    bbt_Exit: TBitBtn;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    ed_Dept: TEdit;
    bbt_select: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1DEPT_CD: TStringField;
    CDSet1DEPT_NM: TStringField;
    CDSet1BUD_DEPT_CD: TStringField;
    CDSet1BUD_DEPT_NM: TStringField;
    CDSet1NEWUP: TStringField;
    procedure bbt_saveClick(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_selectClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_AddClick(Sender: TObject);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
  private
    { Private declarations }
    procedure pc_Cdset_pro(st_DeptNm : string);
    function  fc_Cdset_ChangeCount : Integer;


  public
    { Public declarations }
  end;

var
  GC5020S: TGC5020S;

implementation
uses GCCommon, GC7DMT, mUtils; 
{$R *.DFM}
//------------------------------------------------------------------------------
function  TGC5020S.fc_Cdset_ChangeCount : Integer;
begin
    if CDSet1.Active = False then begin
       Result :=1;
       exit;
    end;
    with CDSet1 do begin
       if State in [dsEdit, dsInsert] then
         Post;
       DisableControls ;
       First;
       While Not EOF do begin
          if FieldByName('NEWUP').AsString = 'E' then begin
             Result :=1;
             exit;
          end;
          Next;
       end;
    end;
    Result := 0;
    CDSet1.EnableControls ;

end;
//------------------------------------------------------------------------------
procedure TGC5020S.pc_Cdset_pro(st_DeptNm : string);
begin
  st_DeptNm := Trim(st_DeptNm + '%');
  with CDSet1 do begin
    Close;
    Sql.Clear;
	  Sql.Add('SELECT A.DEPT_CD        DEPT_CD,	       ');         //* 부서코드 */
 	  Sql.Add('       A.DEPT_NM        DEPT_NM,        ');         //* 부서명   */
 	  Sql.Add('       A.BUD_DEPT_CD    BUD_DEPT_CD,    ');         //* 예산관리부서     */
 	  Sql.Add('       B.DEPT_NM        BUD_DEPT_NM,	   ');         //* 예산관리부서명     */
 	  Sql.Add('       ''''             NEWUP	         ');         //* 예산관리부서명     */
 	  Sql.Add('  FROM CCDEPART A, CCDEPART B	         ');
 	  Sql.Add(' WHERE A.DEPT_NM LIKE  ''' + st_DeptNm + '''');     
 	  Sql.Add('   AND (A.GAR_DTE IS NULL OR A.GAR_DTE > CONVERT(VARCHAR(08), GETDATE(), 112))	 ');
 	  Sql.Add('   AND A.BUD_DEPT_CD *= B.DEPT_CD	 ');
 	  Sql.Add('   ORDER BY  A.DEPT_NM	 ');
    Open;
  end;
end;


procedure TGC5020S.bbt_saveClick(Sender: TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
begin
  Screen.Cursor := crHourGlass;
  lQuery := TADOQuery.Create(Application);
  lQuery.Connection := GC7DMS.ADOConnection1;
  llRc := begin_work(lQuery);
  //---------------------------------------------------------------------------
  try
    with CDSet1 do begin
       if State in [dsEdit, dsInsert] then
         Post;
       DisableControls ;
       First;
       While Not EOF do begin
          lQuery.Sql.Clear;
          // 추가일경우
          if FieldByName('NEWUP').AsString = 'E' then begin
             lQuery.sql.add('    UPDATE CCDEPART SET ');
             lQuery.sql.add('    	      BUD_DEPT_CD  = '''+ FieldByName('BUD_DEPT_CD').AsString +'''');
             lQuery.sql.add('     WHERE DEPT_CD = '''+ FieldByName('DEPT_CD').AsString + '''');
             lQuery.ExecSQL;
          end;
          Next;
       end;
    end;
  except
     on E: Exception do begin
        llRc := rollback_work(lQuery );
        MessageDlgTimer('저장중 에러가 발생했습니다.!!'+#13#10+ E.Message);
        lQuery.Destroy ;
        CDSet1.EnableControls ;
        Screen.Cursor := crDefault;
        Exit;
     end;
  end;
  CDSet1.EnableControls ;
  llRc := commit_work(lQuery );

  CDSet1.Close;
  CDSet1.Open;
  lQuery.Destroy;
  Screen.Cursor := crDefault;
  MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);

end;

procedure TGC5020S.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
 //필드의 상태에 따라 그리드의 색깔을 바꾼다.
  if Column.ReadOnly then
     Column.Color := $00DADADA
  else
     Column.Color := clWindow;
end;

procedure TGC5020S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if CDSet1.State in [dsInsert, dsEdit] then
     CDSet1.Post;
  if fc_Cdset_ChangeCount < 1 then Exit;
  case MessageDlg('수정된 사항을 저장하시겠습니까?',
                  mtConfirmation, [mbYes]+[mbNo]+[mbCancel],0) of
    mrYes    : bbt_SaveClick(Sender);
    mrCancel : begin
                 DBGrid1.SetFocus;
                 CanClose := False;
                 Exit;
               end;
  end;
end;

procedure TGC5020S.bbt_selectClick(Sender: TObject);
begin
  try
    ShowWait(001);
    Application.ProcessMessages;
    pc_Cdset_pro(ed_Dept.Text);

    if CDSet1.Eof then  begin
      MessageDlg('조회자료가 없습니다.', mtInformation, [mbOK],0);
      Exit;
    end;
    CDSet1.First;

  finally
    CDSet1.EnableControls;
    HideWait;
  end;

end;

procedure TGC5020S.DS1DataChange(Sender: TObject; Field: TField);
begin
  bbt_Save.Enabled := True;
end;

procedure TGC5020S.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC5020S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GC5020S := NIL;
end;

procedure TGC5020S.FormShow(Sender: TObject);
begin
  ed_DEPT.SetFocus;
  bbt_selectClick(Sender);
end;

procedure TGC5020S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5020S.bbt_AddClick(Sender: TObject);
begin
  CDSet1.Append;
  DBGrid1.SetFocus;
end;


procedure TGC5020S.CDSet1AfterEdit(DataSet: TDataSet);
begin
  with CDSET1 do begin
    if FieldByName('NEWUP').AsString <>  'I' then
       FieldByName('NEWUP').AsString := 'E';
  end;

end;

end.
