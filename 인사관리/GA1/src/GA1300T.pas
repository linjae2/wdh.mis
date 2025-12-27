// 프로그램명 : 성명및주민등록번호조회(GA1300S)
unit GA1300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Mask, ComCtrls, DBGridEH,
  Db, DBClient, ADODB;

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
    CDSet1no: TIntegerField;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure NMKeyPress(Sender: TObject; var Key: Char);
    procedure MaskEditSSNKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet11CalcFields(DataSet: TDataSet);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1300S: TGA1300S;

implementation

uses
    GADMCOT , GA1000T;

{$R *.DFM}


procedure TGA1300S.FormShow(Sender: TObject);
begin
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
   screen.Cursor := crHourGlass;
  CDSet1.Active := False;

   //---------------------------------------------------------------------------
	 // Description	: 성명및주민등록번호로 직원을 조회한다.
   // Relational Table: GAINSAMT
   // 파라미터의 대입 (이름, 주민등록번호}
   //---------------------------------------------------------------------------
   with CDSet1 do
   begin
     SQL.Clear;
     SQL.Text :=  'SELECT ID, NM, HANMUN_NM, SSN, JOBTYPE_CD, '
                + 'POSRK_CD, DEPT_CD, IN_DTE, RET_DTE '
                + 'FROM GAINSAMT '
                + 'WHERE  1 = 1 ';
      if Trim(NM.Text) <> '' then
                SQL.Text := SQL.Text  + 'AND NM LIKE ''' + NM.Text + '%''';
      if Trim(MaskEditSSN.Text) <> '' then
                SQL.Text := SQL.Text + 'AND SSN LIKE  '''+ MaskEditSSN.Text + '' + '%''';
      SQL.Text := SQL.Text + 'ORDER BY NM, RET_DTE DESC,JOBTYPE_CD ASC,POSRK_CD,ID ASC';

     Try
       ExecSql;
     Except on E : Exception do
     begin
       raise;
         MessageBox(Self.Handle, pchar(E.Message),'확인',MB_ICONINFORMATION + MB_OK);
         screen.Cursor := crDefault;
         Exit;
       end;
     end;
   end;

   CDSet1.Active := True;

   if CDSet1.RecordCount < 1 then
   begin
      MessageDlg('해당 직원이 없습니다.', mtWarning, [mbOk], 0);
      CDSet1.Active := False;
      nm.setfocus;
   end
   else
      DBGrid1.setfocus;

   screen.Cursor := crDefault;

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
   DataSet.FieldByName('NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA1300S.DBGrid1DblClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
     Exit;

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

     GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
     GA1000S.bbt_findClick(Sender);
     GA1000S.Show;
   end;
end;

end.
