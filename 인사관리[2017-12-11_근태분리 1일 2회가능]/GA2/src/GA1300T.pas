//------------------------------------------------------------------------------
// 프로그램명 : 성명및주민등록번호조회(GA1300S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA1300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Mask, ComCtrls, DBGridEH,
  Db, DBClient, Provider, EntProv, eprovider, ADODB;

type
  TGA1300S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    MaskEditSSN: TMaskEdit;
    NM: TEdit;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1RET_DTE: TStringField;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure NMKeyPress(Sender: TObject; var Key: Char);
    procedure MaskEditSSNKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet11CalcFields(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1300S: TGA1300S;

implementation

uses
    GADMCOT
    ;

{$R *.DFM}


procedure TGA1300S.FormShow(Sender: TObject);
begin
     if GADMCOS.LU_INSAMSTQUERY.Active = False then GADMCOS.LU_INSAMSTQUERY.Active := True;
     NM.SetFocus;
end;

procedure TGA1300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1300S := nil;
   Action := caFree;
end;

procedure TGA1300S.bbt_closeClick(Sender: TObject);
begin
   GA1300S.Close;
   GA1300S.Free;
end;

procedure TGA1300S.bbt_findClick(Sender: TObject);
begin
   if (Trim(nm.text) = '') And (Trim(MaskEditSSN.Text) = '') then
   begin
      MessageDlg('조회조건을 입력하십시요.', mtWarning, [mbOk], 0);
      CDSet1.Active := False;
      nm.setfocus;
      screen.Cursor := crDefault;
      exit;
   end;
   //---------------------------------------------------------------------------
	 // Description	: 성명및주민등록번호로 직원을 조회한다.
   // Relational Table: GAINSAMT
   // 파라미터의 대입 (이름, 주민등록번호}
   //---------------------------------------------------------------------------
   Try
        with CDSet1 do
        begin
          SQL.Clear;
          Sql.Add('SELECT ID, NM, HANMUN_NM, SSN, JOBTYPE_CD,');
          Sql.Add('POSRK_CD, DEPT_CD, IN_DTE, RET_DTE ');
          Sql.Add('FROM GAINSAMT ');
          Sql.Add('WHERE 1 = 1');
          if Trim(NM.Text) <> '' then
          Sql.Add('  AND NM LIKE ' + '''' + Trim(NM.Text) + '%''');
          if Trim(MaskEditSSN.Text) <> '' then
          Sql.Add('  AND SSN LIKE ' + '''' + Trim(MaskEditSSN.Text) + '%''');
          Sql.Add('  ORDER BY NM, RET_DTE DESC,JOBTYPE_CD ASC,POSRK_CD,ID ASC');
          Open;
        end;
   Finally
   end;
   //해당자료가 없을시 메시지
   if CDSet1.RecordCount < 1 then
   begin
      MessageDlg('해당 직원이 없습니다.', mtWarning, [mbOk], 0);
      CDSet1.Active := False;
      nm.setfocus;
   end
   else
      DBGrid1.setfocus;
end;


procedure TGA1300S.NMKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
     bbt_findClick(sender);
end;

procedure TGA1300S.MaskEditSSNKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      bbt_findClick(sender);
end;

procedure TGA1300S.CDSet11CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('NO').AsInteger := DataSet.RecNo;
end;

procedure TGA1300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GADMCOS.LU_INSAMSTQUERY.Active = True then GADMCOS.LU_INSAMSTQUERY.Active := False;
end;

end.
