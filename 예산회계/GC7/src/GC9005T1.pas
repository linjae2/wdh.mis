//--------------------------------------------------------------------------------//
//  Form Id     :  GE8206SO
//  Description : 부서코드 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//

unit GC9005T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Provider,
   Db,
   StdCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   ADODB;

type
   TGC9005S1 = class(TForm)
      DS_Like : TDataSource;
      CDSet_like : TADOQuery;
      Panel1 : TPanel;
      rg_Search : TRadioGroup;
      ed_Search : TEdit;
      bbt_Search : TBitBtn;
      Panel2 : TPanel;
      Bbt_Sel : TBitBtn;
      bbt_Exit : TBitBtn;
      Panel3 : TPanel;
      DBGrid1 : TDBGrid;
      CDSet_likeMGTNO : TStringField;
      CDSet_likeSEQNO : TIntegerField;
      CDSet_likeACQ_DTE : TStringField;
      CDSet_likeMODEL_NM : TStringField;
      CDSet_likeSZ : TStringField;
      CDSet_likeUNT : TStringField;
      CDSet_likeACCT_CD : TStringField;
      CDSet_likeACCT_NM : TStringField;
      procedure bbt_ExitClick(Sender : TObject);
      procedure rg_SearchClick(Sender : TObject);
      procedure bbt_SearchClick(Sender : TObject);
      procedure ed_SearchKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Bbt_SelClick(Sender : TObject);
      procedure DBGrid1DblClick(Sender : TObject);
      procedure rg_SearchExit(Sender : TObject);
      procedure FormDestroy(Sender : TObject);
      procedure DBGrid1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBGrid1TitleClick(Column : TColumn);
   private
      { Private declarations }
   public
      sMgtNo, sACCT_CD : string;
      { Public declarations }
   end;

var
   GC9005S1 : TGC9005S1;

implementation

uses GC7DMT,
   GCCommon;

{$R *.DFM}

procedure TGC9005S1.bbt_ExitClick(Sender : TObject);
begin
   close;
end;

procedure TGC9005S1.rg_SearchClick(Sender : TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC9005S1.bbt_SearchClick(Sender : TObject);
var
   st_cond : string;
begin

   if TBitBtn(Sender).Name = 'bbt_Search' then
   begin
      Application.ProcessMessages;
   end;
   CDSet_Like.Active := False;
   st_cond := Trim('%' + ed_Search.Text + '%');   // 조회조건

   // 계정코드 조회
   with CDSet_Like do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.MGTNO  MGTNO,       B.SEQNO SEQNO,    ');
      Sql.Add('        B.ACQ_DTE ACQ_DTE,                      ');
      Sql.Add('        A.ACCT_CD  ACCT_CD,   C.ACCT_NM ACCT_NM, ');
      Sql.Add('        B.MODEL_NM MODEL_NM,  B.SZ SZ, B.UNT UNT ');
      Sql.Add('        FROM GCFXASTT A,                   ');
      Sql.Add('             GCFXASDT B,                   ');
      Sql.Add('             GCCACCTT C                    ');
      Sql.Add('       WHERE A.MGTNO = B.MGTNO            ');
      Sql.Add('         AND A.ACCT_CD = C.ACCT_CD        ');
      Sql.Add('         AND A.ASSET_SENTA_DEPT = ''' + sSentaDept + '''   ');
      Sql.Add('         AND B.SEQNO = 1          ');
      case rg_Search.ItemIndex of
         0 :
            begin
               Sql.Add('   AND  A.MGTNO LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY A.MGTNO ');
            end;
         1 :
            begin
               Sql.Add('   AND  A.MODEL_NM LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY A.MODEL_NM ');
            end;
         2 :
            begin
               Sql.Add('    AND  C.ACCT_NM LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY C.ACCT_NM ');
            end;
         3 :
            begin
               Sql.Add('    AND  C.ACCT_CD LIKE  ''' + st_cond + '''');
               Sql.Add(' ORDER BY C.ACCT_CD ');
            end;
      end;
      Open;
   end;
   CDSet_Like.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC9005S1.ed_SearchKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC9005S1.FormShow(Sender : TObject);
begin
   ed_Search.SetFocus;
   DBGrid1.Visible := True;
end;

procedure TGC9005S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC9005S1.Bbt_SelClick(Sender : TObject);
begin
   DBGrid1DblClick(Sender);
end;

procedure TGC9005S1.DBGrid1DblClick(Sender : TObject);
begin
   sMgtNo := CDSet_Like.FieldByName('MGTNO').AsString;
   sACCT_CD := CDSet_Like.FieldByName('ACCT_CD').AsString;
   Close;
end;

procedure TGC9005S1.rg_SearchExit(Sender : TObject);
begin
   case rg_Search.ItemIndex of
      0 :
         begin
            ed_Search.ImeMode := imSAlpha;
         end;
      1 :
         begin
            ed_Search.ImeMode := imSHanguel;
         end;
   end;
end;

procedure TGC9005S1.FormDestroy(Sender : TObject);
begin
   GC9005S1 := nil;
end;

procedure TGC9005S1.DBGrid1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      self.Bbt_Sel.Click;
end;

procedure TGC9005S1.DBGrid1TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

end.

