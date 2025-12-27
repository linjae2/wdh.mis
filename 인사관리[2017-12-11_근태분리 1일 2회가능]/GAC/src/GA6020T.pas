//------------------------------------------------------------------------------
// 프로그램명 : 능력평가입력(GA6020S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6020T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, DBGrids,
  DBCtrls, Db, DBClient, DBCGrids, ADODB;

type
  TGA6020S = class(TForm)
    GroupBox2: TGroupBox;
    Label1: TLabel;
    ed_NM: TEdit;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    DS1: TDataSource;
    DBCtrlGrid1: TDBCtrlGrid;
    DBEdit1: TDBEdit;
    DBMemo1: TDBMemo;
    DBEdit2: TDBEdit;
    DBChkBoxA: TDBCheckBox;
    DBChkBoxB: TDBCheckBox;
    DBChkBoxC: TDBCheckBox;
    DBChkBoxD: TDBCheckBox;
    DBChkBoxE: TDBCheckBox;
    DBEdit4: TDBEdit;
    Label2: TLabel;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1EV_CNT: TStringField;
    CDSet1NM: TStringField;
    CDSet1YR: TStringField;
    CDSet1ID: TStringField;
    CDSet1Lu_EVTYPE_CD: TStringField;
    CDSet1EVTYPE_CD: TStringField;
    CDSet1SEQ: TStringField;
    CDSet1PT1: TIntegerField;
    CDSet1PT2: TIntegerField;
    CDSet1EP: TIntegerField;
    CDSet1DP: TIntegerField;
    CDSet1CP: TIntegerField;
    CDSet1BP: TIntegerField;
    CDSet1AP: TIntegerField;
    CDSet1POINT: TIntegerField;
    CDSet1Ca_Point: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure DBChkBoxAClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    rc : integer;
  public
    { Public declarations }
  end;

var
  GA6020S: TGA6020S;

implementation

uses
    GA6010T,
    GADMCOT,
    mUtils,
    GASPLHT
    ;

{$R *.DFM}

procedure TGA6020S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6020S := nil;
   Action := caFree;
end;

procedure TGA6020S.bbt_closeClick(Sender: TObject);
begin
   ModalResult := mrOk;
end;

procedure TGA6020S.FormShow(Sender: TObject);
begin
  GADMCOS.CDSet054.Active := False;
  GADMCOS.CDSet054.Active := True;
end;

procedure TGA6020S.FormCreate(Sender: TObject);
begin
  ed_NM.Text :=  GA6010S.CDSet1.FieldByName('NM').AsString ;

  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT    GAEVTYPT.POINT   	POINT,               ');
      if GA6010S.CDSet1Ca_Flag.Value = '1차' then
      begin
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT1 WHEN 1 THEN 1 END),0) EP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT1 WHEN 2 THEN 1 END),0) DP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT1 WHEN 3 THEN 3 END),0) CP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT1 WHEN 4 THEN 4 END),0) BP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT1 WHEN 5 THEN 5 END),0) AP, ');
      end
      else if GA6010S.CDSet1Ca_Flag.Value = '2차' then
      begin
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT2 WHEN 1 THEN 1 END),0) EP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT2 WHEN 2 THEN 1 END),0) DP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT2 WHEN 3 THEN 3 END),0) CP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT2 WHEN 4 THEN 4 END),0) BP, ');
        Sql.Add('  		ISNULL((CASE GAEVYRET.PT2 WHEN 5 THEN 5 END),0) AP, ');
      end;

      Sql.Add('  		GAEVTYPT.EV_CNT   	EV_CNT,              ');
      Sql.Add('  		GAINSAMT.NM       	NM,                  ');
      Sql.Add('  		GAEVYRET.YR       	YR,                  ');
      Sql.Add('  		GAEVYRET.ID       	ID,                  ');
      Sql.Add('  		GAEVYRET.EVTYPE_CD	EVTYPE_CD,           ');
      Sql.Add('  		GAEVYRET.SEQ      	SEQ,                 ');
      Sql.Add('  		GAEVYRET.PT1      	PT1,                 ');
      Sql.Add('  		GAEVYRET.PT2       	PT2                  ');
      Sql.Add('  FROM GAEVYRET, GAINSAMT, GAEVTYPT, GAEVYRIT       ');
      Sql.Add('  WHERE GAEVYRET.ID = GAINSAMT.ID                   ');
      Sql.Add('  AND  GAEVYRET.EVTYPE_CD = GAEVTYPT.EVTYPE_CD      ');
      Sql.Add('  AND  GAEVYRET.SEQ = GAEVTYPT.SEQ                  ');
      Sql.Add('  AND  GAEVYRIT.ID = GAEVYRET.ID                    ');
      Sql.Add('  AND  GAEVYRIT.TYPE_CD = GAEVTYPT.TYPE_CD          ');
      Sql.Add('  AND  GAEVYRET.ID = ' + '''' + GA6010S.CDSet1.FieldByName('ID').AsString + '''  ');
      Sql.Add('  AND  GAEVYRIT.YR = ' + '''' + GA6010S.CDSet1.FieldByName('YR').AsString + '''  ');
      Sql.Add('  ORDER BY GAEVYRET.EVTYPE_CD, GAEVYRET.SEQ         ');
      Sql.Text;
      
      Open;
    end;

  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGA6020S.bbt_saveClick(Sender: TObject);
begin
   Screen.Cursor := crSQLWait;
   //클라이언트 데이터셋의 작업내역을 DB에 반영하기 위한 문장.
   //데이터셋의 상태를 감지하여 Insert, Update, Delete를 반영
   //자료처리에 대한 메세지 처리,
   //에러에 대한 부분: ClinetData Set의 reconsile error 메세지부분에 있음.
   Screen.Cursor := crArrow;

   if rc = 0  then
   begin
      //CDSet1.Refresh
      ShowMessage('저장되었습니다 !');
      exit;
   end
   else
   begin
      //CDSet1.UndoLastChange(True) ;
   end;


end;

procedure TGA6020S.DBChkBoxAClick(Sender: TObject);
begin
   CDSet1.Edit;

   if DBChkBoxA.Checked = True then
   begin
      CDSet1.FieldByName('BP').AsInteger :=  0 ;
      CDSet1.FieldByName('CP').AsInteger :=  0 ;
      CDSet1.FieldByName('DP').AsInteger :=  0 ;
      CDSet1.FieldByName('EP').AsInteger :=  0 ;
      if GA6010S.CDSet1Ca_Flag.Value = '1차' then
	      CDSet1.FieldByName('PT1').AsInteger :=  5
      else
	      CDSet1.FieldByName('PT2').AsInteger :=  5 ;
      Exit;
   end
   else if DBChkBoxB.Checked = True then
   begin
      CDSet1.FieldByName('AP').AsInteger :=  0 ;
      CDSet1.FieldByName('CP').AsInteger :=  0 ;
      CDSet1.FieldByName('DP').AsInteger :=  0 ;
      CDSet1.FieldByName('EP').AsInteger :=  0 ;
      if GA6010S.CDSet1Ca_Flag.Value = '1차' then
	      CDSet1.FieldByName('PT1').AsInteger :=  4
      else
	      CDSet1.FieldByName('PT2').AsInteger :=  4 ;
      Exit;
   end
   else if DBChkBoxC.Checked = True then
   begin
      CDSet1.FieldByName('AP').AsInteger :=  0 ;
      CDSet1.FieldByName('BP').AsInteger :=  0 ;
      CDSet1.FieldByName('DP').AsInteger :=  0 ;
      CDSet1.FieldByName('EP').AsInteger :=  0 ;
      if GA6010S.CDSet1Ca_Flag.Value = '1차' then
	      CDSet1.FieldByName('PT1').AsInteger :=  3
      else
	      CDSet1.FieldByName('PT2').AsInteger :=  3 ;
      Exit;
   end
   else if DBChkBoxD.Checked = True then
   begin
      CDSet1.FieldByName('AP').AsInteger :=  0 ;
      CDSet1.FieldByName('BP').AsInteger :=  0 ;
      CDSet1.FieldByName('CP').AsInteger :=  0 ;
      CDSet1.FieldByName('EP').AsInteger :=  0 ;
      if GA6010S.CDSet1Ca_Flag.Value = '1차' then
	      CDSet1.FieldByName('PT1').AsInteger :=  2
      else
	      CDSet1.FieldByName('PT2').AsInteger :=  2 ;
      Exit;
   end
   else if DBChkBoxE.Checked = True then
   begin
      CDSet1.FieldByName('AP').AsInteger :=  0 ;
      CDSet1.FieldByName('BP').AsInteger :=  0 ;
      CDSet1.FieldByName('CP').AsInteger :=  0 ;
      CDSet1.FieldByName('DP').AsInteger :=  0 ;
      if GA6010S.CDSet1Ca_Flag.Value = '1차' then
	      CDSet1.FieldByName('PT1').AsInteger :=  1
      else
	      CDSet1.FieldByName('PT2').AsInteger :=  1 ;

      Exit;
   end;

   //모두 체크되지 않았을 때
   if DBChkBoxA.Checked = False	and
      DBChkBoxB.Checked = False and
      DBChkBoxC.Checked = False and
      DBChkBoxD.Checked = False and
      DBChkBoxC.Checked = False then
   begin
      if GA6010S.CDSet1Ca_Flag.Value = '1차' then
	      CDSet1.FieldByName('PT1').AsInteger :=  0
      else
	      CDSet1.FieldByName('PT2').AsInteger :=  0 ;
      Exit;
   end;

end;

procedure TGA6020S.CDSet1CalcFields(DataSet: TDataSet);
begin
   CDSet1Ca_Point.Value := CDSet1POINT.Value * 5 ;
end;

end.
