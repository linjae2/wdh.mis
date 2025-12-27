//--------------------------------------------------------------------------------//
//  Form Id     :  GE8206SO
//  Description : 부서코드 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//

unit GE8206T0;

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
   StdCtrls,
   Buttons,
   Grids,
   Db,
   DBTables,
   DBGrids,
   ExtCtrls,
   ADODB;

type
   TGE8206S0 = class(TForm)
      Bbt_Sel: TBitBtn;
      bbt_Exit: TBitBtn;
      DBGrid1_cd: TDBGrid;
      DS_Like: TDataSource;
      rg_Search: TRadioGroup;
      ed_Search: TEdit;
      bbt_Search: TBitBtn;
      CDSet_like: TADOQuery;
      procedure bbt_ExitClick(Sender: TObject);
      procedure Bbt_SelClick(Sender: TObject);
      procedure DBGrid1_cdDblClick(Sender: TObject);
      procedure rg_SearchClick(Sender: TObject);
      procedure bbt_SearchClick(Sender: TObject);
      procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
   private
      { Private declarations }
   public
      hCallForm: THandle;
      { Public declarations }
   end;

var
   GE8206S0: TGE8206S0;

implementation

uses Main,
   DBT1,
   GEFunc,
   DBT0;

{$R *.DFM}

procedure TGE8206S0.bbt_ExitClick(Sender: TObject);
begin
   close;
end;

procedure TGE8206S0.Bbt_SelClick(Sender: TObject);
begin
   DBGrid1_cdDblClick(Sender);
end;

procedure TGE8206S0.DBGrid1_cdDblClick(Sender: TObject);
begin
   if not CDSet_like.Eof then
   begin
      sDeptCd := CDSet_like.FieldByName('DEPT_CD').AsString;
      sDeptNm := CDSet_like.FieldByName('DEPT_NM').AsString;
   end;
   Close;
end;

procedure TGE8206S0.rg_SearchClick(Sender: TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGE8206S0.bbt_SearchClick(Sender: TObject);
begin
   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      ShowWait(1);
      Application.ProcessMessages;
   end;
   case rg_Search.ItemIndex of
      0:
         begin
            with CDSet_like do
            begin
               SQL.Clear;
               SQL.Add('Select DEPT_CD, DEPT_NM');
               SQL.Add('from   CCDEPART ');
               if Trim(ed_Search.Text) <> '' then
                  SQL.Add('Where  DEPT_CD like ''%'' || ''' + Trim(ed_Search.Text) + ''' || ''%'' ');
               SQL.Add(' order by DEPT_CD ');
               Open;
            end;
         end;
      1:
         begin
            with CDSet_like do
            begin
               SQL.Clear;
               SQL.Add('Select DEPT_CD, DEPT_NM ');
               SQL.Add('from   CCDEPART ');
               if Trim(ed_Search.Text) <> '' then
                  SQL.Add('Where  DEPT_NM like ''%'' || ''' + Trim(ed_Search.Text) + ''' || ''%'' ');
               SQL.Add(' order by DEPT_NM ');
               Open;
            end;
         end;
   end;
   HideWait;
end;

procedure TGE8206S0.ed_SearchKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGE8206S0.FormShow(Sender: TObject);
begin
   ed_Search.SetFocus;
end;

procedure TGE8206S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   { 2004-09-14
     if not(GE8206S0.Visible) then
     begin
     }
   if hCallForm = 0 then
   begin
      action := cafree;
      GE8206S0 := nil;

   end;
end;

end.
