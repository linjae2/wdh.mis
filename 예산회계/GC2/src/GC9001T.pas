unit GC9001T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Grids,
   ExtCtrls,
   Db,
   DBClient,
   StdCtrls,
   Buttons,
   DBGrids,
   ADODB;

type
   TGC9001S = class(TForm)
      Panel2: TPanel;
      DS_Acct: TDataSource;
      DBGrid1: TDBGrid;
      CDSet_Acct: TADOQuery;
      Panel1: TPanel;
      Label1: TLabel;
      BitBtn1: TBitBtn;
      Edit1: TEdit;
      Label2: TLabel;
      procedure BitBtn1Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure Edit1KeyPress(Sender: TObject; var Key: Char);
      procedure Edit1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
      slMarkItem: TStringList;
      hCallForm: THandle;
   end;

var
   GC9001S: TGC9001S;

implementation

uses GCCMNDMT,
   GC8100T;

{$R *.DFM}

procedure TGC9001S.BitBtn1Click(Sender: TObject);
var
   intCheckValue: integer;
begin
   try
      Screen.Cursor := crHourGlass;

      // 계정코드 조회
      with CDSet_Acct do
      begin
         Close;
         Sql.Clear;
         Sql.Text := '	select ACCT_CD, ACCT_NM   '
            + '   from GCCACCTT           ';

         if tryStrToint(Trim(self.Edit1.Text), intCheckValue) then
            sql.Text := sql.Text + '  WHERE ACCT_CD LIKE RTRIM(''' + Edit1.Text + ''') + ''%'''
         else
            sql.Text := sql.Text + '  WHERE ACCT_NM LIKE ''%'' + RTRIM(''' + Edit1.Text + ''') + ''%''';

         sql.Text := sql.Text
            + '    AND IN_ACCT_YN = ''Y'' '
            + '  ORDER BY ACCT_CD         ';

         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC9001S.FormShow(Sender: TObject);
begin
   Edit1.SetFocus;
end;

procedure TGC9001S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := Cafree;
end;

procedure TGC9001S.DBGrid1DblClick(Sender: TObject);
begin
   ModalResult := mrOk;
end;

procedure TGC9001S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      BitBtn1Click(Sender);
end;

procedure TGC9001S.Edit1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_return then
      self.BitBtn1.Click;
end;

procedure TGC9001S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      ModalResult := mrOk;
end;

end.

