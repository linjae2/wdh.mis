unit GB7030T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, DBCtrls, StdCtrls, ExtCtrls, Buttons, Db, DBClient,
  ComCtrls, DBTables,  ADODB;

type
  TGB7030S = class(TForm)
    Panel2: TPanel;
    DBGridEH1: TDBGridEH;
    bbt_Exit: TBitBtn;
    DS1: TDataSource;
    bbt_Clear: TBitBtn;
    Label85: TLabel;
    ed_ID: TEdit;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Serial: TStringField;
    CDSet1Lu_CostNm: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1DNGR1_MN: TBCDField;
    CDSet1DNGR2_MN: TBCDField;
    CDSet1DNGR3_MN: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1REMARK: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    rv : LongInt;
    sDate,iResult : String;
    stDept : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB7030S: TGB7030S;

implementation

uses GBDMT, PCLASS1,  PCLASS2 , GASPLHT;

{$R *.DFM}

procedure TGB7030S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          With CDSet1 do
          begin
               Sql.Clear;
{               
               Sql.Add(' SELECT  A.COST_UNT_CD	/* 책임회계단위   */	COST_UNT_CD, ');
               //Sql.Add('         A.JOBTYPE_CD	/* 위험수당1      */		JOBTYPE_CD,  ');
               Sql.Add('         A.DNGR1_MN	/* 위험수당1      */		  DNGR1_MN,    ');
               Sql.Add('         A.DNGR2_MN	/* 위험수당2      */		  DNGR2_MN,    ');
               Sql.Add('         A.DNGR3_MN	/* 위험수당3      */		  DNGR3_MN,    ');
               Sql.Add('         A.REMARK	/* 비고             */		  REMARK,      ');
               Sql.Add('         A.EDIT_DT	/* 수정일         */		  EDIT_DT,     ');
               //Sql.Add('         A.DNGR_CD                            DNGR_CD,     ');
               Sql.Add('         A.EDIT_ID	/* 수정자         */		  EDIT_ID      ');
}
               Sql.Add(' SELECT  A.*  ');
               Sql.Add(' FROM  GBDNGRMT A, CCDEPART B         ');
               Sql.Add(' WHERE  A.COST_UNT_CD *= B.DEPT_CD    ');
               Sql.Add(' ORDER BY A.COST_UNT_CD ');
               open;
          end;
          // 책임회계단위 추가
          stDept.Clear;
          With CDSet1 do
          begin
               First;
               While Not Eof do
               begin
                    stDept.Add(CDSet1.FieldByName('Lu_CostNm').AsString);
                    Next;
               end;
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB7030S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB7030S := nil;
  Action  := caFree;
end;

procedure TGB7030S.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGB7030S.bbt_ClearClick(Sender: TObject);
begin
  if MessageDlg('위험수당 관리내역을 초기화 하시겠습니까?',mtConfirmation,[mbYes,mbNo],1) = mrNo Then
    Exit;

  // 자료 삭제
  //rv := FGBDNGRMT_D1(CDSet1COST_UNT_CD.Value,'');
  CDSet1.Edit;
  CDSet1DNGR1_MN.Value := 0;
  CDSet1DNGR2_MN.Value := 0;
  CDSet1DNGR3_MN.Value := 0;
  CDSet1EDIT_ID.Value := '';
  CDSet1EDIT_DT.Value := '';
  CDSet1.Post;
end;

procedure TGB7030S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    DBGridEH1.EditorMode := True;
    SendMessage(DBGridEH1.Handle,WM_KEYDOWN,VK_TAB,0);
  end;
end;

procedure TGB7030S.CDSet1CalcFields(DataSet: TDataSet);
begin
     if DataSet.RecNo > 0 then
          DataSet.FieldByName('Serial').Value := DataSet.RecNo
     else
          DataSet.FieldByName('Serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB7030S.CDSet1BeforePost(DataSet: TDataSet);
begin
     if (CDSet1DNGR1_MN.Value = 0) and (CDSet1DNGR2_MN.Value = 0) and (CDSet1DNGR3_MN.Value = 0) Then  Exit;

     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
     GBDMS.CDSet_Sysdate.Active := False;

     //FGBDNGRMT_D1(CDSet1COST_UNT_CD.Value);
     //iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBDNGRMT');
{
     FGBDNGRMT_I1(CDSet1COST_UNT_CD.Value, // 책임회계단위
                  CDSet1DNGR1_MN.Value,    // 위험수당1
                  CDSet1DNGR2_MN.Value,    // 위험수당2
                  CDSet1DNGR3_MN.Value,    // 위험수당3
                  CDSet1REMARK.Value,
                  CDSet1EDIT_DT.Value,
                  s_UserId);
}                  
end;

procedure TGB7030S.CDSet1NewRecord(DataSet: TDataSet);
begin
  DataSet.Cancel;
end;

procedure TGB7030S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  i : SmallInt;
begin
  if Key = vk_Return Then
  begin
    for i := 0 to stDept.Count - 1 do
    begin
      if Pos(ed_ID.Text, stDept.Strings[i]) <> 0 Then
      begin
        CDSet1.RecNo := i + 1;
        DBGridEH1.Setfocus;
        DBGridEH1.SelectedField := CDSet1DNGR1_MN;
        DBGridEH1.EditorMode := True;
      end;
    end;
  end;
end;                          

procedure TGB7030S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet098.Active = True then GBDMS.CDSet098.Active := False;
  stDept.Free;
end;

procedure TGB7030S.FormCreate(Sender: TObject);
begin
  stDept := TStringList.Create;
end;

end.
