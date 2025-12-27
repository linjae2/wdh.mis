//--------------------------------------------------------------------------------//
//  Form Id     :  GE8206SO
//  Description : 부서코드 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//

unit GC9003T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   StdCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   ADODB,
   Dialogs,
   myDialogs;

type
   TGC9003S1 = class(TForm)
      bbt_Exit: TBitBtn;
      DBGrid1: TDBGrid;
      DS_Like: TDataSource;
      rg_Search: TRadioGroup;
      ed_Search: TEdit;
      bbt_Search: TBitBtn;
      Bbt_Sel: TBitBtn;
      CDSet_like: TADOQuery;
      CDSet_likeDEPT_CD: TStringField;
      CDSet_likeDEPT_NM: TStringField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure rg_SearchClick(Sender: TObject);
      procedure bbt_SearchClick(Sender: TObject);
      procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure Bbt_SelClick(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure rg_SearchExit(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
   private
      { Private declarations }
   public
      sDeptCd, sDeptNm: string;
      { Public declarations }
   end;

var
   GC9003S1: TGC9003S1;

implementation

uses GCCommon,
   GC7DMT;

{$R *.DFM}

procedure TGC9003S1.bbt_ExitClick(Sender: TObject);
begin
   close;
end;

procedure TGC9003S1.rg_SearchClick(Sender: TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC9003S1.bbt_SearchClick(Sender: TObject);
var
   st_cond: string;
begin

   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      Application.ProcessMessages;
   end;
   CDSet_Like.Active := False;

   st_cond := Trim('%' + ed_Search.Text + '%');   // 조회조건
   // 부서코드 조회
   with CDSet_Like do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT DEPT_CD, DEPT_NM FROM CCDEPART ');
      case rg_Search.ItemIndex of
         0:
            begin
               Sql.Add('WHERE  DEPT_CD LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY DEPT_CD ');
            end;
         1:
            begin
               Sql.Add('WHERE  DEPT_NM LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY DEPT_NM ');
            end;
      end;
      //    Parameters.ParamByName('Search_txt').Value := st_cond;
      //    Close;
      Open;
   end;
   CDSet_Like.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC9003S1.ed_SearchKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC9003S1.FormShow(Sender: TObject);
begin
   ed_Search.SetFocus;
   DBGrid1.Visible := True;
end;

procedure TGC9003S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   //   GC5100S := nil;
end;

procedure TGC9003S1.Bbt_SelClick(Sender: TObject);
begin
   DBGrid1DblClick(Sender);
end;

procedure TGC9003S1.DBGrid1DblClick(Sender: TObject);
begin
   if not CDSet_like.Active or (CDSet_like.RecordCount = 0) then
   begin
      MessageDlgTimer('조회된 자료가 없습니다.');
      ed_Search.SetFocus;
      exit;
   end;

   if Length(Trim(CDSet_Like.FieldByName('DEPT_CD').AsString)) > 0 then
   begin
      sDeptCd := CDSet_Like.FieldByName('DEPT_CD').AsString;
      sDeptNm := CDSet_Like.FieldByName('DEPT_NM').AsString;
   end;
   close;
end;

procedure TGC9003S1.rg_SearchExit(Sender: TObject);
begin
   case rg_Search.ItemIndex of
      0:
         begin
            ed_Search.ImeMode := imSAlpha;
         end;
      1:
         begin
            ed_Search.ImeMode := imSHanguel;
         end;
   end;
end;

procedure TGC9003S1.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

end.
