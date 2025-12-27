unit GB9601T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Mask, ComCtrls, DBGridEH,
  Db, DBClient, Spin, ADODB;

type
  TGB9601S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    bbt_Query: TBitBtn;
    lb_PyYm: TLabel;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    pn_Save: TPanel;
    Timer_Save: TTimer;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1BD_CLS: TStringField;
    CDSet1Lu_TeachNm: TStringField;
    CDSet1BMONEY: TFloatField;
    CDSet1WK_SUS_FDT: TStringField;
    CDSet1WK_SUS_TDT: TStringField;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    procedure bbt_closeClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSet1BMONEYChange(Sender: TField);
    procedure Timer_SaveTimer(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    st_DeptCd : TStringList;
  public
    { Public declarations }
  end;

var
  GB9601S: TGB9601S;

implementation

uses mUtils, GBDMT, GASPLHT;

{$R *.DFM}

procedure TGB9601S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ModalResult := mrOk;
end;

procedure TGB9601S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGB9601S.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
  if RecNo > 0 then
    FieldByName('Ca_Serial').Value := RecNo
  else
    FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB9601S.DBGrid1TitleClick(Column: TColumn);
begin
  {calculated된 column은 정렬이 안된다.}
  if not Column.Field.Calculated then
  begin
    DBGrid1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexName := Column.Field.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet1.IndexName := Column.Field.KeyFields;
  end
  else
  begin
    DBGrid1.ShowHint := True;
    DBGrid1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB9601S.bbt_QueryClick(Sender: TObject);
var s_Ym : String;
begin
     s_Ym := '';
     s_Ym := YmToYmm( sped_Year.Text, sped_Mon.Text );

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSALBCT9601                                |
//#|      Description     : 급여기본정보테이블과 교원공제테이블을 조회한다.     |
//#|                        (GB9040B 에서 필요함)                               |
//#|      AUTHOR          :                                                     |
//#|      Relational Table: GBSALBCT, GBTEADDT                                  |
//#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               mEMO1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT   A.ID            ID,            ');
               Sql.Add('           A.NM            NM,            ');
               Sql.Add('           A.SSN           SSN,           ');
               Sql.Add('           A.JOBTYPE_CD    JOBTYPE_CD,    ');
               Sql.Add('           A.POSRK_CD      POSRK_CD,      ');
               Sql.Add('           A.COST_UNT_CD   COST_UNT_CD,   ');
               Sql.Add('           A.IN_HOSPI_DT   IN_HOSPI_DT,   ');
               Sql.Add('           A.RET_DT        RET_DT,        ');
               Sql.Add('           B.BD_CLS        BD_CLS,        ');
               Sql.Add('           B.BMONEY        BMONEY,        ');
               Sql.Add('           A.WK_SUS_TDT    WK_SUS_TDT,    ');
               Sql.Add('           A.WK_SUS_FDT    WK_SUS_FDT     ');
               Sql.Add('    FROM GBSALBCT A,                      ');
               Sql.Add('         (  SELECT A.ID, A.BD_CLS, A.BMONEY  FROM  (');
               Sql.Add('            SELECT ID, ''01'' BD_CLS, ISNULL(TEACH_MN,0)   BMONEY  ');
               Sql.Add('              FROM GBSALBCT                                         ');
               Sql.Add('             WHERE ISNULL(TEACH_MN,0) > 0                           ');
               Sql.Add('            UNION ALL                                               ');
               Sql.Add('            SELECT ID, ''03'' BD_CLS, ISNULL(TEACH_LND,0)  BMONEY   ');
               Sql.Add('              FROM GBSALBCT                 ');
               Sql.Add('             WHERE ISNULL(TEACH_LND,0) > 0 ) A ');
               Sql.Add('            WHERE  EXISTS (                           ');
               Sql.Add('            SELECT *     ');
               Sql.Add('              FROM GBTEADDT                 ');
               Sql.Add('             WHERE PY_YM = ' + '''' + s_Ym + ''' ) ');
               Sql.Add('         ) B                                ');
               Sql.Add('   WHERE A.ID = B.ID                        ');
               Sql.Add('     AND A.RET_DT IS NULL                   ');
               MEMO1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     if CDSet1.IsEmpty then
     begin
          ShowMessage('급여기본에는 금액이 있고, 교원공제에 금액이 없는'+#13+
                      '직원이 없습니다! 확인하십시요.');
     end;
end;

procedure TGB9601S.CDSet1BMONEYChange(Sender: TField);
var
   rc : integer;
   RpcErrorMsg: TPchar;
begin
(*
  if StrToInt(CDSet1BD_CLS.Value) = 1 then
  begin
    if MessageDlg('급여기본정보의 교원공제 금액을 수정하시겠습니까?',
                  mtWarning,[mbYes,mbNo],0)= mrNo then
      Exit;

    {조건에 해당하는 자료 추가}
    //rc := gba_upd_GBSALBCT9601_teachmn( CDSet1BMONEY.NewValue,
    //                                    CDSet1ID.Value);

    if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT9601_teachmn',RpcErrorMsg) then
      ShowMessage('급여기본정보의 교원공제금액 수정에 실패하였습니다.'+#13+
                  '확인하십시요.')
    else
      Timer_save.Enabled := True;
  end
  else
  begin
    if MessageDlg('급여기본정보의 교원공제 대출금을 수정하시겠습니까?',
                  mtWarning,[mbYes,mbNo],0)= mrNo then
      Exit;

    {조건에 해당하는 자료 추가}
    rc := gba_upd_GBSALBCT9601_teachlnd( CDSet1BMONEY.NewValue,
                                         CDSet1ID.Value);

    if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT9601_teachmn',RpcErrorMsg) then
      ShowMessage('급여기본정보의 교원공제대출금 수정에 실패하였습니다.'+#13+
                  '확인하십시요.')
    else
      Timer_save.Enabled := True;
  end;
*)  
end;

procedure TGB9601S.Timer_SaveTimer(Sender: TObject);
begin
  pn_Save.Visible := True;

  if Timer_Save.Interval = 1000 Then
  begin
    pn_Save.Visible := False;
    Timer_Save.Enabled := False;
    Timer_Save.Interval := 1;
  end
  else
    Timer_Save.Interval := 1000;
end;

procedure TGB9601S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB9601S.FormShow(Sender: TObject);
begin
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
     if GBDMS.CDSet_Teach.Active = False then GBDMS.CDSet_Teach.Active := True;
end;

procedure TGB9601S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
  if GBDMS.CDSet_Teach.Active = True then GBDMS.CDSet_Teach.Active := False;
end;

end.
