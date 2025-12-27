unit GC7103T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, Db      ,
   Grids   , DBGrids , StdCtrls, Buttons  , ExtCtrls,
   ADODB   , Provider, ShellAPI;

type
   TGC7103S = class(TForm)
      Panel1 : TPanel;
      DBGrid1_cd : TDBGrid;
      DS_Like : TDataSource;
      CDSet_like : TADOQuery;
      CDSet_likeDEPT_CD : TStringField;
      CDSet_likeDEPT_NM : TStringField;
      Panel3 : TPanel;
      rg_Search : TRadioGroup;
      ed_Search : TEdit;
      bbt_Search : TBitBtn;
      Panel2 : TPanel;
      Bbt_Sel : TBitBtn;
      bbt_Exit : TBitBtn;
      Bbt_Excel2 : TBitBtn;
    Label1: TLabel;
      procedure bbt_SearchClick(Sender : TObject);
      procedure ed_SearchKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbt_ExitClick(Sender : TObject);
      procedure rg_SearchClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure Bbt_SelClick(Sender : TObject);
      procedure DBGrid1_cdDblClick(Sender : TObject);
      procedure FormDestroy(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBGrid1_cdTitleClick(Column : TColumn);

   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7103S : TGC7103S;

implementation

uses GCCommon, GC7DMT, GC7100T, GC7410T, GC7400T, GC7490T, GeFunc;

{$R *.DFM}

procedure TGC7103S.bbt_SearchClick(Sender : TObject);
var
   st_cond : string;
   sXLS : string;
begin

   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      Application.ProcessMessages;
   end;
   CDSet_Like.Active := False;

   st_cond := Trim(ed_Search.Text + '%');         // 조회조건
   // 부서코드 조회
   with CDSet_Like do
   begin
      Sql.Clear;
      Sql.Add(' SELECT DEPT_CD, DEPT_NM FROM CCDEPART ');
      case rg_Search.ItemIndex of
         0 :
            begin
               Sql.Add('WHERE  DEPT_CD LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY DEPT_CD ');
            end;
         1 :
            begin
               Sql.Add('WHERE  DEPT_NM LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY DEPT_NM ');
            end;
      end;
      Open;
   end;
   CDSet_Like.Active := True;
   Screen.Cursor     := crDefault;

   if TBitBtn(Sender).Name = 'Bbt_Excel2' then
   begin                                          { 엑셀저장버튼클릭시... }
      AddTitle(GC7103S.CDSet_Like);

      sXLS := '부서코드 출력';

      PutData(GC7103S.CDSet_Like, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
   end;

end;

procedure TGC7103S.ed_SearchKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC7103S.bbt_ExitClick(Sender : TObject);
begin
   self.ModalResult := mrCancel;
end;

procedure TGC7103S.rg_SearchClick(Sender : TObject);
begin
   if rg_Search.ItemIndex = 0 then
      ed_Search.ImeMode := imsAlpha
   else
      ed_Search.ImeMode := imsHanguel;

   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC7103S.FormShow(Sender : TObject);
begin
   ed_Search.SetFocus;
end;

procedure TGC7103S.Bbt_SelClick(Sender : TObject);
begin
   self.ModalResult := mrOk;
end;

procedure TGC7103S.DBGrid1_cdDblClick(Sender : TObject);
begin
   if Bbt_Sel.Enabled = True then
      Bbt_SelClick(sender);
end;

procedure TGC7103S.FormDestroy(Sender : TObject);
begin
   GC7103S := nil;
end;

procedure TGC7103S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7103S.DBGrid1_cdTitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

end.
