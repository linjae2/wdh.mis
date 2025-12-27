//--------------------------------------------------------------------------------//
//  Form Id     : GE5505S0
//  Description :  재고 결산관리 사용부서 재고 누락 현황
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        :
//  AUTHOR      :  
//--------------------------------------------------------------------------------//
unit GE5505T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db, Dialogs,
      StdCtrls, ComCtrls, Buttons, ExtCtrls, ShellAPI;

type
  TGE5505S0 = class(TForm)
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    Label11: TLabel;
    Label4: TLabel;
    dtpDate: TDateTimePicker;
    edtRec: TEdit;
    stxDept: TStaticText;
    spbDept: TSpeedButton;
    Bevel1: TBevel;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure spbDeptClick(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure edtRecExit(Sender: TObject);
  private
    { Private declarations }
      sAdd, sData : String;
      TempStringLst : Tstringlist;
  
  public
    { Public declarations }
  end;

var
  GE5505S0: TGE5505S0;

implementation

uses
  DBT1, GE5505B0, GE8206T0, GEFunc, GEWait, GEgValue;

{$R *.DFM}


procedure TGE5505S0.FormCreate(Sender: TObject);
begin
   dtpDate.Date    := Date;
   edtRec.Text     := s_DeptCD;
   stxDept.Caption := s_DeptNM;
   edtRecExit(Sender);
end;

procedure TGE5505S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE5505S0 := nil;
end;

procedure TGE5505S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

procedure TGE5505S0.btnPreviewClick(Sender: TObject);
var
   sDate : String;
   sXLS    : String;
begin
   ShowWait(1);
   Application.ProcessMessages;

   sDate := FormatDateTime('yyyy-mm', dtpDate.Date);
   GE5505R0 := TGE5505R0.Create(Application);
   with GE5505R0 do begin
      QRLabel4.Caption := '사용부서 : ' + stxDept.Caption;
      QRLabel3.Caption := '기준년월 : ' + sDate;
      CDSet1.Close;
      with CDSet1 do
      begin
         //ge2_d_03.sql geu_sel_GEUSDLDT_07:
         SQL.Clear;
         SQL.Text := ' SELECT    A.ASSET_CLS                        A_ASSET_CLS              '
                   + '         , A.MTR_CD                           A_MTR_CD                 '
                   + '         , A.MTR_SUBCD                        A_MTR_SUBCD              '
                   + '         , A.B_M_STCK_QTY                     A_B_M_STCK_QTY           '
                   + '         , isnull(B.MTR_NM_KOR,B.MTR_NM_ENG1) B_MTR_NM_KOR             '
                   + '         , B.SZ                               B_SZ                     '
                   + '         , B.UNT                              B_UN                     '
                   + '  FROM    GEUSDLDT A                                                   '
                   + '         ,GEMTCDIT B                                                   '
                   + '  WHERE   A.USE_DEPT_CD    =  :USE_DEPT                                '
//2005-01-15                   + '  AND     A.MANA_DEPT_CD   =  :MANA_DEPT                               '
                   + '  AND     isnull(A.ADJ_SUM_QTY,0) =  0                                 '
                   + '  AND     A.DTE            = (SELECT  max(AA.DTE)                      '
                   + '                                FROM  GEUSDLDT AA                      '
                   + '                               WHERE  AA.USE_DEPT_CD  = A.USE_DEPT_CD  '
                   + '                                AND   AA.ASSET_CLS    = A.ASSET_CLS    '
                   + '                                AND   AA.MTR_CD       = A.MTR_CD       '
                   + '                                AND   AA.MTR_SUBCD    = A.MTR_SUBCD    '
                   + '                                AND   AA.DTE    Between :DTE_F         '
                   + '                                                    And :DTE_T         '
                   + '                               )                                       '
                   + '  AND     B.ASSET_CLS      = A.ASSET_CLS                               '
                   + '  AND     B.MTR_CD         = A.MTR_CD                                  '
                   + '  AND     B.MTR_SUBCD      = A.MTR_SUBCD                               '
                   + '  AND     B.BUY_REQ_YN     = ''Y''                                     '
                   + '  AND     B.DRUG_MGT_CLS not IN (''1'',''2'',''3'')                    ';

         parameters.ParamByName('USE_DEPT').Value := edtRec.Text;
//2005-01-15         parameters.ParamByName('MANA_DEPT').Value := gsPHM;
{        수정사항         :
         from-to범위내에 발생한것만 가지고 오는게 아니라 출력월전에
           입출고가 발생한것은 모두 가져와야 만 한다.
           dte_f를 그냥 '0'으로 넘김  }
         parameters.ParamByName('DTE_F').Value := '0';
         parameters.ParamByName('DTE_T').Value := sDate + '-31';
      end;
      CDSet1.Open;
   end;

   HideWait;
    if TBitBtn(Sender).Name = 'Bbt_Excel' then
    begin{ 엑셀저장버튼클릭시... }
       AddTitle(GE5505R0.CDSet1);
       sXLS := edtRec.Text;
       sXLS := sXLS + '_재고누락현황';

       PutData(GE5505R0.CDSet1, sXLS);
       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
          ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end
    else if (TBitBtn(Sender).Name = 'btnPreview') then GE5505R0.QuickRep1.PreviewModal
                                         else GE5505R0.QuickRep1.Print;
   GE5505R0.Free;
end;

procedure TGE5505S0.spbDeptClick(Sender: TObject);
begin
//   ShowWait(1);
//   Application.ProcessMessages;
   GE8206S0 := ShowClientWindow(TGE8206S0, GE8206S0);
//   HideWait;
end;

procedure TGE5505S0.edtRecExit(Sender: TObject);
begin
   stxDept.Caption := GetDeptNm(edtRec.Text);
end;

end.
