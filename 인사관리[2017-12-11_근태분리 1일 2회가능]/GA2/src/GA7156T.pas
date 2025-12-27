//------------------------------------------------------------------------------
// 프로그램명 : 년도별 전공의 정원등록(GA7156S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7156T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, DBCtrls, StdCtrls, Spin, Buttons, ExtCtrls, Db, DBClient,
  ComCtrls, ADODB;

type
  TGA7156S = class(TForm)
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    sped_Year: TSpinEdit;
    Panel4: TPanel;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    rg_1: TRadioGroup;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1YR: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    bbt_find: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    CDSet1GBN_CLS: TStringField;
    CDSet1RESI_1: TBCDField;
    CDSet1RESI_2: TBCDField;
    CDSet1RESI_3: TBCDField;
    CDSet1RSUM: TBCDField;
    procedure DBGrid1EditButtonClick(Sender: TObject);
    procedure sped_YearChange(Sender: TObject);
    procedure CDSet1BeforeClose(DataSet: TDataSet);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure rg_1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid1ColExit(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(m_YR,m_DEPT_CD : String);
  public
    { Public declarations }
  end;

var
  GA7156S: TGA7156S;

implementation

uses
    GA0700T,
    GADMCOT,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA7156S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA7156S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7156S := nil;
   Action := caFree;
end;

procedure TGA7156S.FormShow(Sender: TObject);
begin
     if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
     GADMCOS.CDSet_Sysdate.Active := True;
     sped_Year.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
     GADMCOS.CDSet_Sysdate.Active := False;
end;

procedure TGA7156S.DBGrid1EditButtonClick(Sender: TObject);
begin
  GA0700S := TGA0700S.Create(Self);

  if GA0700S.ShowModal = mrOk then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('DEPT_CD').AsString := GA0700S.CDSet_DEPT.FieldByName('DEPT_CD').AsString;
  end;
  
  GA0700S.Free;
end;

procedure TGA7156S.sped_YearChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA7156S.CDSet1BeforeClose(DataSet: TDataSet);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes :
        begin
          CDSet1.Post;
          ShowMessage('저장 되었습니다 !');
        end;
      end;
end;

procedure TGA7156S.bbt_findClick(Sender: TObject);
begin
   Try
     pl_Wait2.Visible := True;
     Application.ProcessMessages;


     if rg_1.ItemIndex = 0 then
     begin
       DBGrid1.Columns[0].ButtonStyle :=  cbsEllipsis;
       CDDataSet_CDSet1_Open_Procedure(Trim(sped_Year.Text),'');
     end
     else
     begin
       DBGrid1.Columns[0].ButtonStyle :=  cbsAuto;
       CDDataSet_CDSet1_Open_Procedure(Trim(sped_Year.Text),'23AO');
     end;

     if CDSet1.IsEmpty then
     begin
       pl_Wait2.Visible := False;
       ShowMessage('자료가 없습니다 !');
       Exit;
     end;

     DBGrid1.SelectedIndex := 0;
     DBGrid1.SetFocus;

   finally
     pl_Wait2.Visible := False;
   end;
end;

procedure TGA7156S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하세요 !');
    Exit;
  end;

  CDSet1.Append;
end;

procedure TGA7156S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  With CDSet1 do
  begin
     iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GARESAGT');
     if iResult = 'OK' then
     begin
       Delete;
       ShowMessage('삭제되었습니다 !');
     end;
  end;
end;

procedure TGA7156S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;
    
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하세요 !');
    Exit;
  end;

  if CDSet1.State in [dsEdit, dsInsert] then
  begin
    CDSet1.Post;
  end;
end;

procedure TGA7156S.FormCreate(Sender: TObject);
begin
  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  sped_Year.Value := StrToInt(Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4));
end;

procedure TGA7156S.CDSet1NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('YR').AsString := sped_Year.Text;

  if rg_1.ItemIndex = 1 then
  begin
    DataSet.FieldByName('DEPT_CD').AsString := '23A0';
    DBGrid1.SelectedIndex := 1;
  end
  else
    DBGrid1.SelectedIndex := 0;

  DBGrid1.SetFocus;
end;

procedure TGA7156S.rg_1Click(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
    if rg_1.ItemIndex = 0 then
    begin
      DBGrid1.Columns.Items[1].Visible := True;
      DBGrid1.Columns.Items[2].Visible := True;
      DBGrid1.Columns.Items[3].Visible := True;
    end
    else
    begin
      DBGrid1.Columns.Items[1].Visible := False;
      DBGrid1.Columns.Items[2].Visible := False;
      DBGrid1.Columns.Items[3].Visible := False;
    end;
end;

procedure TGA7156S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := false;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GARESAGT:					|
//	Description	: 년도별 전공의 정원을 조회한다.			|
//	Relational Table: GARESAGT						|
//------------------------------------------------------------------------------+
procedure TGA7156S.CDDataSet_CDSet1_Open_Procedure(m_YR,m_DEPT_CD : String);
var
  sString : String;
begin
  Try
    Screen.Cursor := crSqlWait;

    with CDSet1 do
    begin
      Sql.Clear;
      sString := ' SELECT * FROM GARESAGT '
                +' WHERE YR = ''' + m_YR + ''' ';

      if Trim(m_DEPT_CD) <> '' then
        sString := sString + ' AND DEPT_CD = ''' + m_DEPT_CD + ''' '
      else
        sString := sString + ' AND DEPT_CD <> ''23AO''';

      SQL.Text := sString;
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA7156S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    CDSet1.FieldByName('YR').Value := sped_Year.Text;
    CDSet1.FieldByName('GBN_CLS').Value :=   IntToStr(rg_1.ItemIndex + 1);
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GARESAGT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GARESAGT');
    if iResult <> 'OK' then
    begin
      CDSet1.Cancel;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7156S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
   end;
end;

procedure TGA7156S.DBGrid1ColExit(Sender: TObject);
begin
  if CDSet1.State In [DsInsert,DsEdit] then
  begin
      case DBGrid1.SelectedIndex of
      1,2,3 : begin
                CDSet1.FieldByName('RSUM').AsFloat :=  DBGrid1.Fields[1].AsFloat +   //CDSet1.FieldByName('RESI_1').AsFloat +
                                                       DBGrid1.Fields[2].AsFloat +   //CDSet1.FieldByName('RESI_2').AsFloat +
                                                       DBGrid1.Fields[3].AsFloat ;   //CDSet1.FieldByName('RESI_3').AsFloat ;
              end;
      end;
  end;
end;

end.
