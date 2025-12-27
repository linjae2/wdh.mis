//--------------------------------------------------------------------------------//
//  Form Id     :  GE8206SO
//  Description : 부서코드 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//

unit GC9004T1;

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
   TGC9004S1 = class(TForm)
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
      Memo1 : TMemo;
      CDSet_likeMGTNO : TStringField;
      CDSet_likeSEQNO : TIntegerField;
      CDSet_likeACQ_DTE : TStringField;
      CDSet_likeMODEL_NM : TStringField;
      CDSet_likeSZ : TStringField;
      CDSet_likeUNT : TStringField;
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
   private
      { Private declarations }
   public
      sMgtNo : string;
      { Public declarations }
   end;

var
   GC9004S1 : TGC9004S1;

implementation

uses GC7DMT,
   GCCommon;

{$R *.DFM}

procedure TGC9004S1.bbt_ExitClick(Sender : TObject);
begin
   close;
end;

procedure TGC9004S1.rg_SearchClick(Sender : TObject);
begin
   ed_Search.SelectAll;
   ed_Search.SetFocus;
end;

procedure TGC9004S1.bbt_SearchClick(Sender : TObject);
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
      SQL.Clear;
      SQL.Add(' SELECT A.MGTNO  MGTNO,   B.SEQNO SEQNO, B.ACQ_DTE ACQ_DTE,     ');
      SQL.Add('        B.MODEL_NM MODEL_NM,  B.SZ SZ, B.UNT UNT                ');
      SQL.Add('   FROM GCFXASTT A,                                             ');
      SQL.Add('        GCFXASDT B                                              ');
      SQL.Add('  WHERE A.MGTNO = B.MGTNO                                       ');
      SQL.Add('    AND ((B.DEAL_YN3 <> ''Y'') OR (B.DEAL_YN3 IS NULL))         ');
      case rg_Search.ItemIndex of
         0 :
            begin
               Sql.Add('   AND  A.MGTNO LIKE  ''' + st_cond + '''                ');
               if st_Gb = '1' then                // 관리부서
                  Sql.Add(' AND A.ASSET_SENTA_DEPT =  ''' + sSentaDept + '''')
               else
                  if st_Gb = '2' then             // 운영부서
                  Sql.Add(' AND A.ASSET_OPER_DEPT =  ''' + sOperDept + '''')
               else
                  if st_Gb = '3' then             // 사용부서
                  Sql.Add(' AND A.ASSET_USE_DEPT =  ''' + sUseDept + '''')
               else
                  if st_Gb = '4' then
                  Sql.Add(' AND A.ASSET_SENTA_DEPT =  ''' + sSentaDept + '''     ');
               Sql.Add(' ORDER BY A.MGTNO ');
            end;
         1 :
            begin
               Sql.Add('    AND  B.MODEL_NM LIKE  ''' + st_cond + '''            ');
               if st_Gb = '1' then                // 관리부서
                  Sql.Add(' AND A.ASSET_SENTA_DEPT =  ''' + sSentaDept + '''')
               else
                  if st_Gb = '2' then             // 운영부서
                  Sql.Add(' AND A.ASSET_OPER_DEPT =  ''' + sOperDept + '''')
               else
                  if st_Gb = '3' then             // 사용부서
                  Sql.Add(' AND A.ASSET_USE_DEPT =  ''' + sUseDept + '''')
               else
                  if st_Gb = '4' then
                  Sql.Add(' AND A.ASSET_SENTA_DEPT =  ''' + sSentaDept + '''     ');
               Sql.Add(' ORDER BY B.MODEL_NM                                     ');
            end;
      end;
      Memo1.TEXT := SQL.TEXT;
      Open;
   end;
   CDSet_Like.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC9004S1.ed_SearchKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      bbt_SearchClick(bbt_Search);
end;

procedure TGC9004S1.FormShow(Sender : TObject);
begin
   ed_Search.SetFocus;
   DBGrid1.Visible := True;
end;

procedure TGC9004S1.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC9004S1.Bbt_SelClick(Sender : TObject);
begin
   DBGrid1DblClick(Sender);
end;

procedure TGC9004S1.DBGrid1DblClick(Sender : TObject);
begin
   sMgtNo := CDSet_Like.FieldByName('MGTNO').AsString;
   Close;
end;

procedure TGC9004S1.rg_SearchExit(Sender : TObject);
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

end.
