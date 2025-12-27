unit GC8108T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Grids;

type
   TGC8108S = class(TForm)
      Panel1: TPanel;
      ed_keyword: TEdit;
      rb_opt: TRadioGroup;
      bbtn_find: TBitBtn;
      Panel3: TPanel;
      sg_PayBankInfo: TStringGrid;
      BitBtn1: TBitBtn;
      procedure bbtn_findClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure rb_optClick(Sender: TObject);
      procedure ed_keywordKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC8108S: TGC8108S;

implementation
uses
   GCCMNDMT;

{$R *.dfm}

procedure TGC8108S.bbtn_findClick(Sender: TObject);
begin
   GCCmnDMS.getPayBankInfo(self.rb_opt.ItemIndex, self.ed_keyword.Text, sg_PayBankInfo);
   sg_PayBankInfo.SetFocus;
   {
   SELECT PY_BNK_CD1 AS BANKCD,
          KOR_NM AS BANKNM,
          PY_BOOK_1 AS BANKBOOK
     FROM GBSALBCT M, GBCCODET D
    WHERE ID LIKE 'D%'
      AND NM LIKE '김%'
      AND SSN LIKE '67%'
      AND RET_DT IS NULL
      AND LARGRP_CD = 'C'
      AND PY_BNK_CD1 = SMAGRP_CD
   }
end;

procedure TGC8108S.FormCreate(Sender: TObject);
begin
   self.sg_PayBankInfo.Rows[0].CommaText := '사원번호,성명,주민번호,은행,계좌번호';
end;

procedure TGC8108S.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGC8108S.FormDestroy(Sender: TObject);
begin
   GC8108S := nil;
end;

procedure TGC8108S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8108S.rb_optClick(Sender: TObject);
begin
   ed_keyword.ImeMode := imSAlpha;
   if rb_Opt.ItemIndex = 1 then
      ed_keyword.ImeMode := imSHanguel;

   ed_keyword.SetFocus;

end;

procedure TGC8108S.ed_keywordKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      self.bbtn_find.Click;
end;

end.
