//------------------------------------------------------------------------------
// 프로그램명 : 부서원 조회(GA0800S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA0800T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids, DBGrids, Buttons, Db,
  DBClient, ComCtrls, ADODB;

type
  TGA0800S = class(TForm)
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    pl_Wait2: TPanel;
    Label20: TLabel;
    Animate1: TAnimate;
    Panel1: TPanel;
    ed_name: TEdit;
    BitBtn1: TBitBtn;
    Label1: TLabel;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ed_nameChange(Sender: TObject);
    procedure ed_nameKeyPress(Sender: TObject; var Key: Char);
    procedure rg1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    gb_CAR_REGNO : String;
    { Public declarations }
  end;

var
  GA0800S: TGA0800S;

implementation

uses
    GADMCOT;


{$R *.DFM}


procedure TGA0800S.FormCreate(Sender: TObject);
begin
  Caption := s_UserDeptNm+' 부서원 조회';

  with GADMCOS do
  begin
    // 직급
    CDSet007.Active := False;
    CDSet007.Active := True;
    // 직종
    CDSet_jobtype.Active := False;
    CDSet_jobtype.Active := True;
  end;
end;

procedure TGA0800S.BitBtn1Click(Sender: TObject);
begin
  if Length(ed_name.Text) = 0 then
  begin
    MessageDlg('성명을 입력하세요 !', mtWarning, [mbOk], 0);
    Exit;
  end;

  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    //----------------------------------------------------------------------
    // Description	: 공통부서테이블을 조회한다.(인사사용만)
    // Relational Table: CCDEPART
    //----------------------------------------------------------------------
    with CDSet1 do
    begin
      SQL.Clear;
      SQL.Text :=   ' SELECT ID, NM, HANMUN_NM, SSN, JOBTYPE_CD, '
                  +      ' POSRK_CD, DEPT_CD, IN_DTE, RET_DTE '
                  + ' FROM GAINSAMT '
                  + ' WHERE NM = ''' + ed_name.Text + ''''
                  + ' AND  DEPT_CD = ISNULL(NULL , DEPT_CD) '
                  + ' AND RET_DTE IS NULL '
                  + ' ORDER BY JOBTYPE_CD,POSRK_CD,NM ';
            
      Open;
    end;
    
  finally
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA0800S.BitBtn2Click(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('조회된 내용이 없습니다 !');
    Exit;
  end;

  ModalResult := mrOK;
end;

procedure TGA0800S.BitBtn3Click(Sender: TObject);
begin
  Close;
end;

procedure TGA0800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //GA9401S := nil;
  Action := CaFree;
end;

procedure TGA0800S.ed_nameChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA0800S.ed_nameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    BitBtn1Click(Sender);
end;

procedure TGA0800S.rg1Click(Sender: TObject);
begin
  ed_name.SetFocus;
end;

procedure TGA0800S.DBGrid1DblClick(Sender: TObject);
begin
  BitBtn2Click(Sender);
end;


end.
