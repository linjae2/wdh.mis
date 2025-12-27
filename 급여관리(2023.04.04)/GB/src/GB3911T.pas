unit GB3911T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, Db, DBClient, DBGridEH, ExtCtrls,
  ComCtrls, ADODB;

type
  TGB3911S = class(TForm)
    GroupBox1: TGroupBox;
    Label2: TLabel;
    ed_ID: TEdit;
    bbt_Id_Insert: TBitBtn;
    bbt_Id_Delete: TBitBtn;
    bbt_AllDel: TBitBtn;
    DBGridEH1: TDBGridEH;
    DS1: TDataSource;
    DS_ID: TDataSource;
    Panel1: TPanel;
    bbt_Delete: TBitBtn;
    bbt_Exit: TBitBtn;
    pn_Delete: TPanel;
    Timer1: TTimer;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet_ID: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1Lu_Mawult_Jt: TStringField;
    CDSet1Lu_Salbct_Jt: TStringField;
    CDSet1LND_DT: TStringField;
    CDSet1LND_TERM: TIntegerField;
    CDSet1LND_EDT: TStringField;
    CDSet1LND_MONY: TFloatField;
    CDSet1RMAINDR: TFloatField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1SALBCT_JT1_CD: TStringField;
    CDSet_IDID: TStringField;
    CDSet_IDNM: TStringField;
    CDSet_IDLu_Mawult_Jt: TStringField;
    CDSet_IDLu_Salbct_Jt: TStringField;
    CDSet_IDLND_DT: TStringField;
    CDSet_IDLND_TERM: TIntegerField;
    CDSet_IDLND_EDT: TStringField;
    CDSet_IDLND_MONY: TFloatField;
    CDSet_IDRMAINDR: TFloatField;
    CDSet_IDJOBTYPE1_CD: TStringField;
    CDSet_IDSALBCT_JT1_CD: TStringField;
    SearchQuery: TADOQuery;
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_AllDelClick(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    rv : LongInt;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB3911S: TGB3911S;

implementation

uses GBDMT, GASPLHT, PCLASS1;

{$R *.DFM}

procedure TGB3911S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB3911S := nil;
  Action  := caFree;
end;

procedure TGB3911S.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGB3911S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_Id_InsertClick(Sender);
end;

procedure TGB3911S.bbt_Id_InsertClick(Sender: TObject);
var
  i : Byte;
begin
     Try
          if Length(ed_ID.Text) <> 5 then
          begin
               ShowMessage('개인번호를 제대로 입력하여 주십시요!');
               exit;
          end;
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          {해당 개인의 정보 가져오기}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 마을금고테이블과 급여기본정보테이블을 JOIN하여      |
//#|                                      조회한다.                             |
//#|      Relational Table: GBMAWULT                                            |
//#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT                                                                 ');
               Sql.Add('          /* Y */ /*개인번호*/             A.ID            ID,           ');
               Sql.Add('          /*성명            */             B.NM            NM,           ');
               Sql.Add('          /* Y */ /*대출일자*/             A.LND_DT        LND_DT,       ');
               Sql.Add('          /*대출시 직종구분 */             A.JOBTYPE1_CD   JOBTYPE1_CD,  ');
               Sql.Add('          /*현재급여기본사항의 직종구분*/  B.JOBTYPE1_CD   SALBCT_JT1_CD,');
               Sql.Add('          /*처리일자        */             A.PROC_DT       PROC_DT,      ');
               Sql.Add('          /*대출만기일자    */             A.LND_EDT       LND_EDT,      ');
               Sql.Add('          /*대출기간        */             A.LND_TERM      LND_TERM,     ');
               Sql.Add('          /*대출금          */             A.LND_MONY      LND_MONY,     ');
               Sql.Add('          /*금월상환금액    */             A.TMON_MONY     TMON_MONY,    ');
               Sql.Add('          /*금월상환이자    */             A.TMON_IJA      TMON_IJA,     ');
               Sql.Add('          /*상환후잔액      */             A.RMAINDR       RMAINDR,      ');
               Sql.Add('          /*수정일자        */             A.EDIT_DT       EDIT_DT,      ');
               Sql.Add('          /*수정자          */             A.EDIT_ID       EDIT_ID       ');
               Sql.Add('    FROM GBMAWULT A, GBSALBCT B                                          ');
               Sql.Add('   WHERE 1   =  1                                                        ');
               if Trim(ed_ID.Text) <> '' then
               Sql.Add('     AND A.ID  = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', A.ID)         ');
               Sql.Add('     AND B.ID = A.ID                                                     ');
               Sql.Add('  ORDER BY A.LND_DT, A.ID                                                ');
               Open;
          end;

          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('마을금고대출 내역이 없습니다!');
               Exit;
          end
          else if Not (CDSet1LND_MONY.Value > 0) Then
          begin
               ShowMessage('마을금고대출 내역이 없습니다!');
               Exit;
          end
          else
          begin
               if CDSet_ID.Active then  {만약 CDSet_ID가 열려있다면-즉,CDSet_ID에 data가 있다면}
               begin
                    with SearchQuery do
                    begin
                         Sql.Clear;
                         Sql.Add('  SELECT * FROM GBMAWULT WHERE ID = :ID_IN');
                         Parameters.ParamByName('ID_IN').Value := Trim(ed_ID.Text);
                         Open;
                    end;
                    if SearchQuery.RecordCount > 0 then
                    begin
                         ShowMessage('이미 추가한 개인번호입니다 !');
                         exit;
                    end;
                    ///----------------------------------------------------------//
                    {개인정보를 CDSet_ID에 추가}
                    CDSet1.First;
                    while Not CDSet1.Eof do
                    begin
                         CDSet_ID.Append;
                         for i:=0 to CDSet1.FieldCount-1 do
                              CDSet_ID.Fields[i].Value := CDSet1.Fields[i].Value;
                         CDSet_ID.Post;
                         CDSet1.Next;
                    end;
                    ///----------------------------------------------------------//
               end
               else
               begin
                    CDSet_ID.Clone(CDSet1);
                    CDSet_ID.Active := True;
               end;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
          ed_ID.SetFocus;
          ed_ID.SelectAll;
     end;

     bbt_Delete.Enabled    := True;
     bbt_Id_Delete.Enabled := True;
     bbt_AllDel.Enabled    := True;
end;

procedure TGB3911S.bbt_Id_DeleteClick(Sender: TObject);
var  iResult : integer;
begin
  {개인삭제}
  if CDSet_ID.RecordCount > 0 then {만약에 CDSet_ID에 data가 1건 이상이면}
  begin
     iResult := FGBMAWULT_D1(CDSet_IDID.Value, CDSet_IDLND_DT.Value);
     if iResult <> -1 then
          CDSet_ID.Delete;
  end
  else if CDSet_ID.RecordCount = 1 then {만약에 CDSet_ID에 data가 1건 이면}
  begin
     CDSet_ID.Active       := False;
     bbt_Delete.Enabled    := False;
     bbt_Id_Delete.Enabled := False;
     bbt_AllDel.Enabled    := False;
  end;
end;

procedure TGB3911S.bbt_AllDelClick(Sender: TObject);
begin
  {모두삭제}
  CDSet_ID.Active       := False;
  bbt_Delete.Enabled    := False;
  bbt_Id_Delete.Enabled := False;
  bbt_AllDel.Enabled    := False;

  ed_ID.SelectAll;
  ed_ID.SetFocus;
end;

procedure TGB3911S.bbt_DeleteClick(Sender: TObject);
var  iResult : integer;
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    CDSet_ID.First;

    while Not CDSet_ID.Eof do
    begin
      iResult := FGBMAWULT_D1(CDSet_IDID.Value, CDSet_IDLND_DT.Value);
      if iResult = -1 Then
      begin
        ShowMessage('자료 삭제 중 문제가 발생하였습니다!');
        exit;
      end;

      CDSet_ID.Delete;
    end;
    bbt_AllDelClick(Sender);
    Timer1.Enabled := True;
  end;
end;

procedure TGB3911S.Timer1Timer(Sender: TObject);
begin
  pn_Delete.Visible := True;

  if Timer1.Interval = 1000 Then
  begin
    pn_Delete.Visible := False;
    Timer1.Enabled := False;
    Timer1.Interval := 1;
  end
  else
    Timer1.Interval := 1000;
end;

procedure TGB3911S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Lg_Job.Active = False then GBDMS.CDSet_Lg_Job.Active := True;
end;

procedure TGB3911S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet_Lg_Job.Active = True then GBDMS.CDSet_Lg_Job.Active := False;     
end;

end.
