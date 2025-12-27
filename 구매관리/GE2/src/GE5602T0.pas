{==============================================================================
   화일이름 : GE5602T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 약제(출력)관리 사용부서 월별 신규약품 사용현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE5602T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Db,  Provider ;

type
  TGE5602S0 = class(TForm)
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    Label3: TLabel;
    Label11: TLabel;
    Label4: TLabel;
    Bevel1: TBevel;
    dtpFrom: TDateTimePicker;
    dtpTo: TDateTimePicker;
    edtDept: TEdit;
    stxDeptNM: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_CloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5602S0: TGE5602S0;

implementation

uses GE5602B0, DBT0,GEFunc, GEWait, ADODB;

{$R *.DFM}

procedure TGE5602S0.FormCreate(Sender: TObject);
begin
   edtDept.Text := uInfo.s_DeptCd;
   stxDeptNM.Caption := uInfo.s_DeptNm;
   dtpFrom.Date := StrToDate(FormatDateTime('yyyy-mm-01', Date));
   dtpTo.Date   := LastDay(Date);
end;

procedure TGE5602S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE5602S0 := nil;
end;

procedure TGE5602S0.bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5602S0.bbt_PreviewClick(Sender: TObject);
var
   bIsData : Boolean;
begin
 //  if (stxDeptNM.Caption = '') then begin
//      MessageBox(Self.Handle, '부서를 정확히 입력하세요.', '출력', mb_IconInformation);
//      Exit;
//   end;

   ShowWait(7);
   Application.ProcessMessages;

   GE5602R0 := TGE5602R0.Create(Application);
   with GE5602R0 do begin
      dtpFrom.Date := StrToDate(FormatDateTime('YYYY-MM-01', dtpFrom.Date));
      dtpTo.Date   := StrToDate(FormatDateTime('YYYY-MM-31', dtpTo.Date)); 
      QRLabel4.Caption := '사용부서 : ' + stxDeptNM.Caption;
      QRLabel3.Caption := '기준년월 : ' + FormatDateTime('YYYY-MM', dtpFrom.Date) +
                          ' ~ ' + FormatDateTime('YYYY-MM', dtpTo.Date);

      with CDSet1 do begin
         SQL.Clear;
         SQL.Text := ' Select A.FST_PUTIN_DTE A_FST_PUTIN_DTE, '+
                     '        B.MTR_CD   B_MTR_CD,             '+
                     '        B.MTR_NM_KOR  B_MTR_NM_KOR,      '+
                     '        B.MTR_NM_ENG1 B_MTR_NM_ENG1,     '+
                     '	      B.SZ B_SZ,                       '+
                     '        B.UNT B_UNT,                     '+
                     '        B.REQ_PERS_NO B_REQ_PERS_NO,     '+
                     '        C.MAKER_NM C_MAKER_NM            '+
                     ' from GEUSDSTT A, GEMTCDIT B, GEMANCOT C '+
                     ' where B.ASSET_CLS  = A.ASSET_CLS       '+
                     ' 	and B.MTR_CD      = A.MTR_CD          '+
                     '  and B.MTR_SUBCD   = A.MTR_SUBCD       '+
//2005-01-15                     ' 	and B.MGT_DEPT    = A.MANA_DEPT_CD    '+
                     '  and B.BUY_REQ_YN  = ''Y''             '+
                     '  and C.MAKER_CD    = B.MAKER_CD        '+
                     ' 	and A.USE_DEPT_CD = :I_USE_DEPT_CD    '+
	                   '  and LEFT(A.FST_PUTIN_DTE,7) between :I_FST_PUTIN_DTE_F and :I_FST_PUTIN_DTE_T ';
         Parameters.ParamByName('I_USE_DEPT_CD').Value     := edtDept.Text;
         Parameters.ParamByName('I_FST_PUTIN_DTE_F').Value := FormatDateTime('YYYY-MM', dtpFrom.Date);
         Parameters.ParamByName('I_FST_PUTIN_DTE_T').Value := FormatDateTime('YYYY-MM', dtpTo.Date);
      end;
      CDSet1.Open;
      bIsData := (CDSet1.RecordCount > 0);
   end;
   HideWait;
   if bIsData then begin
      if (TBitBtn(Sender).Name = 'bbt_Preview') then GE5602R0.QuickRep1.PreviewModal
                                                else GE5602R0.QuickRep1.Print;
   end else
      MessageBox(Self.Handle, '출력할 자료가 없습니다.', '신규약품사용현황', MB_ICONINFORMATION);

   GE5602R0.CDSet1.Close;
   GE5602R0.Free;
end;

procedure TGE5602S0.edtDeptExit(Sender: TObject);
begin
   stxDeptNM.Caption := GetDeptNM(edtDept.Text);
end;

end.
