unit GA6070T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, DBGrids,
  DBCtrls, Db, DBClient, DBCGrids, ADODB;

type
  TGA6070S = class(TForm)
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
  private
    { Private declarations }
    rc : integer;
    procedure CDSet_Open_Procedure_1(YR,ID,HALF : String);
    procedure CDSet_Open_Procedure_2(YR,ID,HALF : String);
  public
    { Public declarations }
  end;

var
  GA6070S: TGA6070S;

implementation

uses GA6060T, mUtils, GASPLHT, GADMCOT;

{$R *.DFM}

procedure TGA6070S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6070S := nil;
   Action := caFree;
end;

procedure TGA6070S.bbt_closeClick(Sender: TObject);
begin
   ModalResult := mrOk;
end;

{#+------------------------------------------------------------------------------+
#|	RPC Name	: gaa_sel_GAEVHAET6070					|
#|	Description	: 반기별항목별업적고과사항을 조회한다.(1차고과자)	|
#|	Relational Table: GAEVHAET						|
#+------------------------------------------------------------------------------+}
procedure TGA6070S.CDSet_Open_Procedure_1(YR,ID,HALF : String);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;

    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT  GAEVHAIT.HALF     HALF,  ');
      Sql.Add(' 	      GAEVTYPT.POINT   	POINT, ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT1 WHEN 1 THEN  1 END),0) EP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT1 WHEN 2 THEN  2 END),0) DP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT1 WHEN 3 THEN  3 END),0) CP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT1 WHEN 4 THEN  4 END),0) BP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT1 WHEN 5 THEN  5 END),0) AP,  ');
      Sql.Add(' 		    GAEVTYPT.EV_CNT   	EV_CNT,  ');
      Sql.Add(' 		    GAINSAMT.NM       	NM,      ');
      Sql.Add(' 		    GAEVHAET.YR       	YR,      ');
      Sql.Add(' 		    GAEVHAET.ID       	ID,      ');
      Sql.Add(' 		    GAEVHAET.EVTYPE_CD	EVTYPE_CD, ');
      Sql.Add(' 		    GAEVHAET.SEQ      	SEQ,     ');
      Sql.Add(' 	      GAEVHAET.PT1      	PT1,     ');
      Sql.Add(' 	      GAEVHAET.PT2       	PT2      ');
      Sql.Add(' FROM GAEVHAET, GAINSAMT, GAEVTYPT, GAEVHAIT  ');
      Sql.Add(' WHERE GAEVHAET.ID = GAINSAMT.ID              ');
      Sql.Add(' AND  GAEVHAET.EVTYPE_CD = GAEVTYPT.EVTYPE_CD ');
      Sql.Add(' AND  GAEVHAET.SEQ = GAEVTYPT.SEQ             ');
      Sql.Add(' AND  GAEVHAIT.ID = GAEVHAET.ID               ');
      Sql.Add(' AND  GAEVHAIT.TYPE_CD = GAEVTYPT.TYPE_CD     ');
      Sql.Add(' AND  GAEVHAET.ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add(' AND  GAEVHAIT.YR = ' + '''' + Trim(YR) + ''' ');
      Sql.Add(' AND  GAEVHAIT.HALF = ' + '''' + Trim(HALF) + '''  ');
      Sql.Add(' ORDER BY GAEVHAET.EVTYPE_CD, GAEVHAET.SEQ    ');
      Open;
    end;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

{#+------------------------------------------------------------------------------+
#|	RPC Name	: gaa_sel_GAEVHAET6071					|
#|	Description	: 반기별항목별업적고과사항을 조회한다.(2차고과자)	|			|
#|	Relational Table: GAEVHAET						|
#+------------------------------------------------------------------------------+}
procedure TGA6070S.CDSet_Open_Procedure_2(YR,ID,HALF : String);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;

    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT  GAEVHAIT.HALF     HALF,  ');
      Sql.Add(' 	      GAEVTYPT.POINT   	POINT, ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT2 WHEN 1 THEN  1 END),0) EP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT2 WHEN 2 THEN  2 END),0) DP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT2 WHEN 3 THEN  3 END),0) CP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT2 WHEN 4 THEN  4 END),0) BP,  ');
      Sql.Add(' 	      NVL(CASE GAEVHAET.PT2 WHEN 5 THEN  5 END),0) AP,  ');
      Sql.Add(' 		    GAEVTYPT.EV_CNT   	EV_CNT,  ');
      Sql.Add(' 		    GAINSAMT.NM       	NM,      ');
      Sql.Add(' 		    GAEVHAET.YR       	YR,      ');
      Sql.Add(' 		    GAEVHAET.ID       	ID,      ');
      Sql.Add(' 		    GAEVHAET.EVTYPE_CD	EVTYPE_CD, ');
      Sql.Add(' 		    GAEVHAET.SEQ      	SEQ,     ');
      Sql.Add(' 	      GAEVHAET.PT1      	PT1,     ');
      Sql.Add(' 	      GAEVHAET.PT2       	PT2      ');
      Sql.Add(' FROM GAEVHAET, GAINSAMT, GAEVTYPT, GAEVHAIT  ');
      Sql.Add(' WHERE GAEVHAET.ID = GAINSAMT.ID              ');
      Sql.Add(' AND  GAEVHAET.EVTYPE_CD = GAEVTYPT.EVTYPE_CD ');
      Sql.Add(' AND  GAEVHAET.SEQ = GAEVTYPT.SEQ             ');
      Sql.Add(' AND  GAEVHAIT.ID = GAEVHAET.ID               ');
      Sql.Add(' AND  GAEVHAIT.TYPE_CD = GAEVTYPT.TYPE_CD     ');
      Sql.Add(' AND  GAEVHAET.ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add(' AND  GAEVHAIT.YR = ' + '''' + Trim(YR) + ''' ');
      Sql.Add(' AND  GAEVHAIT.HALF = ' + '''' + Trim(HALF) + '''  ');
      Sql.Add(' ORDER BY GAEVHAET.EVTYPE_CD, GAEVHAET.SEQ    ');
      Open;
    end;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;


procedure TGA6070S.FormCreate(Sender: TObject);
begin
   ed_NM.Text :=  GA6060S.CDSet1.FieldByName('NM').AsString ;

   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA6060S.CDSet1Ca_Flag.Value = '1차' then
   begin
      CDSet_Open_Procedure_1(GA6060S.CDSet1.FieldByName('YR').AsString,GA6060S.CDSet1.FieldByName('ID').AsString,GA6060S.CDSet1.FieldByName('HALF').AsString);
      //CDSet1.ProviderName := 'EP1';
      //CDSet1.Active:= False;
      //EP1.SelectRPC.Params.ParamByName('iYR').Value := GA6060S.CDSet1.FieldByName('YR').AsString ;
      //EP1.SelectRPC.Params.ParamByName('iID').Value := GA6060S.CDSet1.FieldByName('ID').AsString ;
      //EP1.SelectRPC.Params.ParamByName('iHALF').Value := GA6060S.CDSet1.FieldByName('HALF').AsString ;
      //CDSet1.Active:= True;
   end
   else
   begin
      CDSet_Open_Procedure_2(GA6060S.CDSet1.FieldByName('YR').AsString,GA6060S.CDSet1.FieldByName('ID').AsString,GA6060S.CDSet1.FieldByName('HALF').AsString);
      //CDSet1.ProviderName := 'EP2';
      //CDSet1.Active:= False;
      //EP2.SelectRPC.Params.ParamByName('iYR').Value := GA6060S.CDSet1.FieldByName('YR').AsString ;
      //EP2.SelectRPC.Params.ParamByName('iID').Value := GA6060S.CDSet1.FieldByName('ID').AsString ;
      //EP2.SelectRPC.Params.ParamByName('iHALF').Value := GA6060S.CDSet1.FieldByName('HALF').AsString ;
      //CDSet1.Active:= True;
   end;

   Screen.Cursor := crDefault ;//모래시계끝

end;

procedure TGA6070S.bbt_saveClick(Sender: TObject);
begin
   Screen.Cursor := crSQLWait;
   //클라이언트 데이터셋의 작업내역을 DB에 반영하기 위한 문장.
   //데이터셋의 상태를 감지하여 Insert, Update, Delete를 반영
   //rc := CDSet1.ApplyUpdates(0);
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

procedure TGA6070S.DBChkBoxAClick(Sender: TObject);
begin
   CDSet1.Edit;

   if DBChkBoxA.Checked = True then
   begin
      CDSet1.FieldByName('BP').AsInteger :=  0 ;
      CDSet1.FieldByName('CP').AsInteger :=  0 ;
      CDSet1.FieldByName('DP').AsInteger :=  0 ;
      CDSet1.FieldByName('EP').AsInteger :=  0 ;
      if GA6060S.CDSet1Ca_Flag.Value = '1차' then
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
      if GA6060S.CDSet1Ca_Flag.Value = '1차' then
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
      if GA6060S.CDSet1Ca_Flag.Value = '1차' then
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
      if GA6060S.CDSet1Ca_Flag.Value = '1차' then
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
      if GA6060S.CDSet1Ca_Flag.Value = '1차' then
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
      if GA6060S.CDSet1Ca_Flag.Value = '1차' then
	      CDSet1.FieldByName('PT1').AsInteger :=  0
      else
	      CDSet1.FieldByName('PT2').AsInteger :=  0 ;
      Exit;
   end;

end;

procedure TGA6070S.CDSet1CalcFields(DataSet: TDataSet);
begin
   CDSet1Ca_Point.Value := CDSet1POINT.Value * 5 ;
end;

end.
