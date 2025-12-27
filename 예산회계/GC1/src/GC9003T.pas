//--------------------------------------------------------------------------------//
//  Form Id     :  GE8206SO
//  Description : 부서코드 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 4
//  AUTHOR      : 강 윤 덕
//-------------------------------------------------------------------------------//

unit GC9003T;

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
   DBClient,
   StdCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   ADODB,
   Dialogs,
   myDialogs;

type
   TGC9003S = class(TForm)
      DSDept: TDataSource;
      DSAcct: TDataSource;
      DSVendor: TDataSource;
      CDSetDEPT: TADOQuery;
      CDSetDEPTDEPT_CD: TStringField;
      CDSetDEPTDEPT_NM: TStringField;
      CDSetACCT: TADOQuery;
      CDSetVendor: TADOQuery;
      CDSetVendorBIZSNO: TStringField;
      CDSetVendorVENDOR_NM: TStringField;
      CDSetACCTACCT_CD: TStringField;
      CDSetACCTACCT_NM: TStringField;
      Panel3: TPanel;
      DBGrid1: TDBGrid;
      Panel4: TPanel;
      RGrp1: TRadioGroup;
      Panel2: TPanel;
      bbt_Exit: TBitBtn;
      Bbt_Sel: TBitBtn;
      Panel1: TPanel;
      rg_Search: TRadioGroup;
      ed_Search: TEdit;
      bbt_Search: TBitBtn;
      procedure bbt_ExitClick(Sender: TObject);
      procedure rg_SearchClick(Sender: TObject);
      procedure bbt_SearchClick(Sender: TObject);
      procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure rg_SearchExit(Sender: TObject);
      procedure Bbt_SelClick(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
   private
      { Private declarations }
   public
      sDeptCd, sDeptNm: string;
      { Public declarations }
   end;

var
   GC9003S: TGC9003S;

implementation

uses GCCMNDMT;

{$R *.DFM}

procedure TGC9003S.bbt_ExitClick(Sender: TObject);
begin
   close;
end;

procedure TGC9003S.rg_SearchClick(Sender: TObject);
begin
   if rg_Search.ItemIndex = 0 then
      ed_Search.ImeMode := imSAlpha
   else
      ed_Search.ImeMode := imSHanguel;

   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC9003S.bbt_SearchClick(Sender: TObject);
begin
   if TBitBtn(Sender).Name = 'bbt_Search' then
      Application.ProcessMessages;

   // 부서코드
   if rGrp1.ItemIndex = 0 then
   begin
      with CDSetDEPT do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'Select DEPT_CD, DEPT_NM  from CCDEPART WHERE (GAR_DTE IS NULL OR GAR_DTE > CONVERT(VARCHAR(10), GETDATE(), 112)) ';
         if rg_Search.ItemIndex = 0 then
            SQL.Text := SQL.Text + ' AND DEPT_CD like rtrim(''' + ed_Search.Text + ''') + ''%'' ORDER BY DEPT_CD'
         else
            if rg_Search.ItemIndex = 1 then
            SQL.Text := SQL.Text + ' AND DEPT_NM like ''%'' + rtrim(''' + ed_Search.Text + ''') + ''%'' ORDER BY DEPT_NM';
         Open;
      end;

      DBGrid1.DataSource := DSDept;
      DBGrid1.Columns[0].FieldName := 'DEPT_CD';
      DBGrid1.Columns[0].Title.Caption := '부서코드';
      DBGrid1.Columns[1].FieldName := 'DEPT_NM';
      DBGrid1.Columns[1].Title.Caption := '부서명';
   end;

   // 계정코드
   if rGrp1.ItemIndex = 1 then
   begin
      with CDSetACCT do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'Select ACCT_CD, ACCT_NM  from GCCACCTT WHERE  IN_ACCT_YN = ''Y'' ';
         if rg_Search.ItemIndex = 0 then
            SQL.Text := SQL.Text + ' AND ACCT_CD like rtrim(''' + ed_Search.Text + ''') + ''%'' ORDER BY ACCT_CD'
         else
            if rg_Search.ItemIndex = 1 then
            SQL.Text := SQL.Text + ' AND ACCT_NM like ''%'' + rtrim(''' + ed_Search.Text + ''') + ''%'' ORDER BY ACCT_NM';
         Open;
      end;

      DBGrid1.DataSource := DSAcct;
      DBGrid1.Columns[0].FieldName := 'ACCT_CD';
      DBGrid1.Columns[0].Title.Caption := '계정코드';
      DBGrid1.Columns[1].FieldName := 'ACCT_NM';
      DBGrid1.Columns[1].Title.Caption := '계정명';
   end;

   // 거래처
   if rGrp1.ItemIndex = 2 then
   begin
      with CDSetVENDOR do
      begin
         Close;
         Sql.Clear;
         SQL.Text := 'Select BIZSNO, VENDOR_NM from GEVNDIFT WHERE ISNULL(VALID, ''Y'') <> ''N'' ';
         if rg_Search.ItemIndex = 0 then
            SQL.Text := SQL.Text + ' AND BIZSNO like rtrim(''' + ed_Search.Text + ''') + ''%'' '
               + ' ORDER BY BIZSNO'
         else
            if rg_Search.ItemIndex = 1 then
            SQL.Text := SQL.Text + ' AND VENDOR_NM like ''%'' + rtrim(''' + ed_Search.Text + ''') + ''%'' and ISNULL(VALID, ''Y'') <> ''N'' '
               + ' ORDER BY VENDOR_NM';
         Open;
      end;

      DBGrid1.DataSource := DSVendor;
      DBGrid1.Columns[0].FieldName := 'BIZSNO';
      DBGrid1.Columns[0].Title.Caption := '사업자번호';
      DBGrid1.Columns[1].FieldName := 'VENDOR_NM';
      DBGrid1.Columns[1].Title.Caption := '거래처명';
   end;

   ed_Search.SelectAll;
   ed_Search.SetFocus;

end;

procedure TGC9003S.ed_SearchKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC9003S.FormShow(Sender: TObject);
begin
   ed_Search.SetFocus;
   DBGrid1.Visible := True;
   //rg_Search.ItemIndex := 1;
   rg_SearchClick(Sender);
   bbt_SearchClick(Sender);
end;

procedure TGC9003S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC9003S.rg_SearchExit(Sender: TObject);
begin
{   case rg_Search.ItemIndex of
      0:
         begin
            ed_Search.ImeMode := imSHanguel;
         end;
      1:
         begin
            ed_Search.ImeMode := imSAlpha;
         end;
   end;}
end;

procedure TGC9003S.Bbt_SelClick(Sender: TObject);
begin
   DBGrid1DblClick(Sender);
end;

procedure TGC9003S.DBGrid1DblClick(Sender: TObject);
begin
   if not CDSetDEPT.Active or (CDSetDEPT.RecordCount = 0) then
   begin
      MessageDlgTimer('조회된 자료가 없습니다.');
   end
   else
   begin
      sDeptCd := CDSetDEPT.FieldByName('DEPT_CD').AsString;
      sDeptNm := CDSetDEPT.FieldByName('DEPT_NM').AsString;

      Close;
   end;
end;

procedure TGC9003S.FormDestroy(Sender: TObject);
begin
   GC9003S := nil;
end;

procedure TGC9003S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if key = 27 then
   begin
   		bbt_ExitClick(Sender);
   end
end;

end.
