//------------------------------------------------------------------------------
// 프로그램명 : 과별겸직교수명단(GA7900S)
// 서버명     :
// 개발일자   : 2004.04.interface
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7900T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, QuickRpt, Qrctrls, Spin, Grids, DBGridEH, Mask, StdCtrls,
  Buttons, Db, DBClient, DBGrids, ComCtrls, ADODB;

type
  TGA7900S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn6: TBitBtn;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    bbt_Preview: TBitBtn;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1BRTH: TStringField;
    CDSet1BRTH_CLS: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1DUTY_CD1: TStringField;
    CDSet1POS_DTE1: TStringField;
    CDSet1POS_EDTE1: TStringField;
    CDSet1DUTY_CD2: TStringField;
    CDSet1POS_DTE2: TStringField;
    CDSet1POS_EDTE2: TStringField;
    CDSet1DUTY_CD3: TStringField;
    CDSet1POS_DTE3: TStringField;
    CDSet1POS_EDTE3: TStringField;
    CDSet1DUTY_CD4: TStringField;
    CDSet1POS_DTE4: TStringField;
    CDSet1POS_EDTE4: TStringField;
    CDSet1DUTY_CD5: TStringField;
    CDSet1POS_DTE5: TStringField;
    CDSet1POS_EDTE5: TStringField;
    CDSet1PYSTEP_DTE: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1BLN_DTE: TStringField;
    CDSet1POSRK_DTE: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PA_PLACE_CD: TStringField;
    CDSet1Lu_DUTY_CD1: TStringField;
    CDSet1Lu_DUTY_CD2: TStringField;
    CDSet1Lu_DUTY_CD3: TStringField;
    CDSet1Lu_DUTY_CD4: TStringField;
    CDSet1Lu_DUTY_CD5: TStringField;
    CDSet1Ca_DUTY_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    BitBtn2: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7900S: TGA7900S;

implementation

uses
    GA1000T,
    GADMCOT,
    GA8530B,
    mUtils
    ;

{$R *.DFM}

procedure TGA7900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA7900S := nil;
  Action := caFree;
end;

procedure TGA7900S.bbt_closeClick(Sender: TObject);
begin
  GA7900S.Close;
  GA7900S.Free;
end;

procedure TGA7900S.BitBtn1Click(Sender: TObject);
var
  sString : String;
begin
  //----------------------------------------------------------------------------
  //	RPC Name	: gaa_sel_GAINSAMT7900					|
  //	Description	: 직원테이블을 조회한다.(과별겸직교수명단)		|
  //	Relational Table: GAINSAMT						|
  //----------------------------------------------------------------------------
  With CDSet1 do
  begin
    try
      pl_Wait2.Visible := True;
      Application.ProcessMessages;

      Close;
      SQL.Clear;

      sString := ' SELECT A.*, NULL CHK_YN FROM  GAINSAMT A, CCDEPART B '
                +' WHERE JOBTYPE_CD IN (''10'',''20'',''21'',''22'',''23'',''24'') '
                +' AND A.DEPT_CD = B.DEPT_CD '
                +' AND A.RET_DTE IS NULL '
                +' ORDER BY A.DEPT_CD,JOBTYPE_CD, POSRK_CD, IN_DTE ';

      SQL.Text := sString;
      Open;
      
    finally
      Screen.Cursor := crDefault ; //모래시계끝
      pl_Wait2.Visible := False;
    end;
  end;
end;

procedure TGA7900S.CDSet1CalcFields(DataSet: TDataSet);
var
  sString : String;
begin
  DataSet.FieldByName('Ca_NO').Value := ABS(DataSet.RecNo);

  sString := DataSet.FieldByName('Lu_DUTY_CD1').AsString;
  if (Length(sString) > 0) and (Length(DataSet.FieldByName('Lu_DUTY_CD2').AsString) > 0) then
    sString := sString+','+DataSet.FieldByName('Lu_DUTY_CD2').AsString
  else if (Length(DataSet.FieldByName('Lu_DUTY_CD2').AsString) > 0) then
    sString := DataSet.FieldByName('Lu_DUTY_CD2').AsString;

  if (Length(sString) > 0) and (Length(DataSet.FieldByName('Lu_DUTY_CD3').AsString) > 0) then
    sString := sString+','+DataSet.FieldByName('Lu_DUTY_CD3').AsString
  else if (Length(DataSet.FieldByName('Lu_DUTY_CD3').AsString) > 0) then
    sString := DataSet.FieldByName('Lu_DUTY_CD3').AsString;

  if (Length(sString) > 0) and (Length(DataSet.FieldByName('Lu_DUTY_CD4').AsString) > 0) then
    sString := sString+','+DataSet.FieldByName('Lu_DUTY_CD4').AsString
  else if (Length(DataSet.FieldByName('Lu_DUTY_CD4').AsString) > 0) then
    sString := DataSet.FieldByName('Lu_DUTY_CD4').AsString;

  if (Length(sString) > 0) and (Length(DataSet.FieldByName('Lu_DUTY_CD5').AsString) > 0) then
    sString := sString+','+DataSet.FieldByName('Lu_DUTY_CD5').AsString
  else if (Length(DataSet.FieldByName('Lu_DUTY_CD5').AsString) > 0) then
    sString := DataSet.FieldByName('Lu_DUTY_CD5').AsString;

  DataSet.FieldByName('Ca_DUTY_CD').AsString := sString;
end;

procedure TGA7900S.bbt_PreviewClick(Sender: TObject);
var
  s_Date : String;
begin
  try
    Screen.Cursor := crSqlWait;

    if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;

    if CDSet1.IsEmpty then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      pl_Wait2.Visible := False;
      ShowMessage('자료가 없습니다.');
      Exit;
    end;

    GA8530R := TGA8530R.create(Application);
    GA8530R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
                               +'.'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString +'.현재';

    //특근기간을 찍는다.                        Copy(Text,1,SelStart-1)
    Screen.Cursor := crDefault ; //모래시계끝

    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault;
      GA8530R.QuickRep1.preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA8530R.QuickRep1.Print;

    GA8530R.Close;

  finally
    Screen.Cursor := crDefault ; //모래시계끝
  end;
end;

procedure TGA7900S.BitBtn2Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then  exit;

  CDSToExcel(CDSet1);
end;


procedure TGA7900S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


end.
