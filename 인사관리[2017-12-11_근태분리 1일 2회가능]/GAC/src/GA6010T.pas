//------------------------------------------------------------------------------
// 프로그램명 : 능력피고과자조회(GA6010S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, DBGrids,
  DBCtrls, Db, DBClient, Spin, ADODB;

type
  TGA6010S = class(TForm)
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    Label1: TLabel;
    rg_1: TRadioGroup;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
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
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_TYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA6010S: TGA6010S;

implementation

uses
    GA6020T,
    GADMCOT,
    mUtils
    , GASPLHT;

{$R *.DFM}

procedure TGA6010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6010S := nil;
   Action := caFree;
end;

procedure TGA6010S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA6010S.FormShow(Sender: TObject);
begin
  Try
    Screen.cursor := crHourGlass;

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

  finally
    Screen.cursor := crDefault;
  end;
end;

procedure TGA6010S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  //------------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_GAEVYRIT6010					|
  //	Description	: 년도별능력피고과자를 조회한다.			|
  //	Relational Table: GAEVYRIT						|
  //------------------------------------------------------------------------------+
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    CDSet1.SQL.Clear;
    sString := ' SELECT A.*, '
              +'  		 B.NM NM, C.NM NM1, D.NM NM2 '
              +' FROM GAEVYRIT A, GAINSAMT B, GAINSAMT C, GAINSAMT D '
              +' WHERE A.ID   = B.ID  '
              +' AND A.EV_ID1 = C.ID  '
              +' AND A.EV_ID2 = D.ID  '
              +' AND A.YR = ''' + IntToStr(se_Year.Value) + ''' ';
    if Trim(s_UserId) <> '' then
      sString := sString +' AND ( A.EV_ID1 = ''' + Trim(s_UserId) + ''' OR A.EV_ID2 = ''' + Trim(s_UserId) + ''' )';

    CDSet1.SQL.Text := sString;
    Memo1.Text := '';
    Memo1.Text := CDSet1.SQL.Text;
    CDSet1.Open;

  finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGA6010S.DBGrid1DblClick(Sender: TObject);
begin
  if Trim(DBGrid1.Fields[0].AsString) <> '' then
  begin
    Try
      GA6020S := TGA6020S.create(nil);
      if GA6020S.showModal = mrOk then
      begin
      end;

    Finally
      GA6020S.Free;
      APPLICATION.ProcessMessages;
    end;
  end;
end;

procedure TGA6010S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('EV_ID1').AsString = s_UserId then
      CDSet1Ca_Flag.Value := '1차'
   else
      CDSet1Ca_Flag.Value := '2차'

end;

procedure TGA6010S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then    exit;

  CDSToExcel(CDSet1);
end;


procedure TGA6010S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
