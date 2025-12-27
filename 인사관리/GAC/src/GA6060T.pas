//------------------------------------------------------------------------------
// 프로그램명 :  업적피고과자조회(GA6060S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6060T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, DBGrids,
  DBCtrls, Spin, Db, DBClient, ADODB;

type
  TGA6060S = class(TForm)
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    Label1: TLabel;
    rg_1: TRadioGroup;
    rg_2: TRadioGroup;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    se_Year: TSpinEdit;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1TYPE_CD: TStringField;
    CDSet1EV_ID1: TStringField;
    CDSet1NM1: TStringField;
    CDSet1EV_ID2: TStringField;
    CDSet1NM2: TStringField;
    CDSet1Ca_Flag: TStringField;
    CDSet1HALF: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_TYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    rc : integer;
  public
    { Public declarations }
  end;

var
  GA6060S: TGA6060S;

implementation

uses
    GA6070T,
    GADMCOT,
    mUtils
    , GASPLHT;

{$R *.DFM}

procedure TGA6060S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6060S := nil;
   Action := caFree;
end;

procedure TGA6060S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA6060S.FormShow(Sender: TObject);
begin
  with GADMCOS do
  begin
    CDSet005.Active := False;
    CDSet005.Active := True;
    CDSet007.Active := False;
    CDSet007.Active := True;
    CDSet009.Active := False;
    CDSet009.Active := True;
    CDSet055.Active := False;
    CDSet055.Active := True;

    CDSet_Sysdate.Active := False;
    CDSet_Sysdate.Active := True;

    se_Year.Value := CDSet_Sysdate.FieldValues['SYS_Y'];
    CDSet_Sysdate.Active := False;
  end;
end;

procedure TGA6060S.BitBtn1Click(Sender: TObject);
begin
  //------------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_GAEVHAIT6060					|
  //	Description	: 반기별업적피고과자를 조회한다.			|
  //	Relational Table: GAEVHAIT						|
  //------------------------------------------------------------------------------+
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    With CDSet1 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT   GAEVHAIT.HALF            HALF,       ');
      Sql.Add('  		GAEVHAIT.YR              YR,         ');
      Sql.Add('  		GAEVHAIT.ID              ID,         ');
      Sql.Add('  		A.NM    		          NM,         ');
      Sql.Add('  		GAEVHAIT.JOBTYPE_CD      JOBTYPE_CD, ');
      Sql.Add('  		GAEVHAIT.POSRK_CD        POSRK_CD,   ');
      Sql.Add('  		GAEVHAIT.JOB_CD          JOB_CD,     ');
      Sql.Add('  		GAEVHAIT.DEPT_CD         DEPT_CD,    ');
      Sql.Add('  		GAEVHAIT.COST_UNT_CD     COST_UNT_CD,');
      Sql.Add('  		GAEVHAIT.TYPE_CD         TYPE_CD,    ');
      Sql.Add('  		GAEVHAIT.EV_ID1          EV_ID1,     ');
      Sql.Add('  		B.NM			          NM1,        ');
      Sql.Add('  		GAEVHAIT.EV_ID2          EV_ID2,     ');
      Sql.Add('  		C.NM			          NM2         ');
      Sql.Add('  FROM GAEVHAIT, GAINSAMT A, GAINSAMT B, GAINSAMT C   ');
      Sql.Add('  WHERE GAEVHAIT.ID = A.ID                            ');
      Sql.Add('    AND  GAEVHAIT.EV_ID1 = B.ID                       ');
      Sql.Add('    AND  GAEVHAIT.EV_ID2 = C.ID                       ');
      Sql.Add('    AND  GAEVHAIT.YR = ' + '''' + IntToStr(se_Year.Value) + '''   ');
      Sql.Add('    AND  GAEVHAIT.HALF = ' + '''' + IntToStr(rg_1.ItemIndex) + '''   ');
      Sql.Add('    AND ( GAEVHAIT.EV_ID1 = ISNULL(' + '''' + Trim(s_UserId) + ''',GAEVHAIT.EV_ID1)  ');
      Sql.Add('       OR GAEVHAIT.EV_ID2 = ISNULL(' + '''' + Trim(s_UserId) + ''',GAEVHAIT.EV_ID2)) ');
      Memo1.Text := '';
      Memo1.Text := Sql.Text;
      Open;
    end;

  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGA6060S.DBGrid1DblClick(Sender: TObject);
begin
  if Trim(DBGrid1.Fields[0].AsString) <> '' then
  begin
    GA6070S := TGA6070S.create(nil);

    Try
      if GA6070S.showModal = mrOk then
      begin
      end;

    Finally
      GA6070S.Free;
      APPLICATION.ProcessMessages;
    end;
  end;
end;

procedure TGA6060S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if CDSet1.FieldByName('EV_ID1').AsString = s_UserId then
     CDSet1Ca_Flag.Value := '1차'
  else
     CDSet1Ca_Flag.Value := '2차'

end;

procedure TGA6060S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then exit;

  CDSToExcel(CDSet1);
end;


procedure TGA6060S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
