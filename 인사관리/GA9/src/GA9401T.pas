//------------------------------------------------------------------------------
// 프로그램명 : 차량등록 조회(GA9401S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9401T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids, DBGrids, Buttons, Db, DBClient, ComCtrls, ADODB;

type
  TGA9401S = class(TForm)
    rg1: TRadioGroup;
    btn_OK: TBitBtn;
    btn_Cancel: TBitBtn;
    ed_FIND: TEdit;
    btn_FIND: TBitBtn;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    pl_Wait2: TPanel;
    Label20: TLabel;
    Animate1: TAnimate;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1CAR_NO: TStringField;
    CDSet1CAR_TYPE_NM: TStringField;
    CDSet1CAR_COLOR: TStringField;
    CDSet1NM: TStringField;
    CDSet1INSANM: TStringField;
    CDSet1Ca_NM: TStringField;
    CDSet1CAR_REGNO: TStringField;
    CDSet1REGDTE: TStringField;
    CDSet1DUE_DTE: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    procedure btn_FINDClick(Sender: TObject);
    procedure btn_OKClick(Sender: TObject);
    procedure btn_CancelClick(Sender: TObject);
    procedure ed_FINDChange(Sender: TObject);
    procedure ed_FINDKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure rg1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    gb_CAR_REGNO : String;
    { Public declarations }
  end;

var
  GA9401S: TGA9401S;

implementation

uses
    GADMCOT
    ;


{$R *.DFM}


procedure TGA9401S.btn_FINDClick(Sender: TObject);
var
  sString, strNM : String;
begin
  if rg1.ItemIndex = -1 then
  begin
    ShowMessage('조회대상을 선택하세요 !');
    Exit;
  end;

  if Length(ed_FIND.Text) = 0 then
  begin
    ShowMessage('조건을 입력하세요 !');
    Exit;
  end;

  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    strNM := Trim(ed_FIND.Text);
    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GAVEHCLT9401					|
    //	Description	: 차량테이블을 조회한다.				|
    //	Relational Table: GAVEHCLT						|
    //------------------------------------------------------------------------------+
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT '
              +'    A.CAR_REGNO	CAR_REGNO,    '
              +'    A.ID		ID,               '
              +'    A.CAR_NO	CAR_NO,         '
              +'    A.CAR_TYPE_NM	CAR_TYPE_NM,'
              +'    A.CAR_COLOR	CAR_COLOR,    '
              +'    A.NM		NM,               '
              +'    A.REGDTE	REGDTE,         '
              +'    A.DUE_DTE	DUE_DTE,        '
              +'    B.NM 		INSANM,           '
              +'    B.JOBTYPE_CD	JOBTYPE_CD  '
              +'  FROM GAVEHCLT A, GAINSAMT B '
              +'  WHERE A.ID *= B.ID ';

    Case rg1.ItemIndex of
      0 :
        sString := sString + ' AND A.CAR_REGNO LIKE ''' + strNM + '%'' ';
      1 :
        sString := sString + ' AND A.CAR_NO LIKE ''%' + strNM + '%'' ';
      2 :
        sString := sString + ' AND ID LIKE ''' + strNM + '%'' ';
      3 :
        sString := sString + ' AND A.NM LIKE ''' + strNM + '%'' ' ; //OR A.NM LIKE ''' + strNM + '%'') ';
    end;

    sString := sString + ' ORDER BY CONVERT(INTEGER, A.CAR_REGNO)';
    
    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9401S.btn_OKClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('조회된 내용이 없습니다 !');
    Exit;
  end;

  ModalResult := mrOK;
end;

procedure TGA9401S.btn_CancelClick(Sender: TObject);
begin
  Close;
end;

procedure TGA9401S.ed_FINDChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9401S.ed_FINDKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    btn_FINDClick(Sender);
end;

procedure TGA9401S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ID').AsString) > 0 then
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('INSANM').AsString;
  end
  else
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('NM').AsString;
  end;
end;

procedure TGA9401S.rg1Click(Sender: TObject);
begin
  ed_FIND.SelectAll;
  ed_FIND.SetFocus;
end;

procedure TGA9401S.DBGrid1DblClick(Sender: TObject);
begin
  btn_OKClick(Sender);
end;



end.
