//--------------------------------------------------------------------------------//
//  Form Id     : GE4501S0
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE2108T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   Spin, ShellAPI;

type
  TGE2108S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label13: TLabel;
    stx_MgtDeptNm: TStaticText;
    Label11: TLabel;
    dtp_Dte: TDateTimePicker;
    Label1: TLabel;
    Cbo_acct1: TComboBox;
    Label2: TLabel;
    Cbo_acct2: TComboBox;
    Label3: TLabel;
    rg1: TRadioGroup;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    dtp_Dte_t: TDateTimePicker;
    Label4: TLabel;
    stx_MgtDeptCd: TStaticText;
    Label5: TLabel;
    asset_cls_combx: TComboBox;
    asset_cls_nm: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure rg1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure Cbo_acct1Change(Sender: TObject);
    procedure asset_cls_combxChange(Sender: TObject);
  private
    { Private declarations }
  public
  	dept_cd : String;
    { Public declarations }
  end;

var
  GE2108S0: TGE2108S0;

implementation

uses DBT0, GEFunc, GEWait, DBT1, DBT9, GE2108B0;



{$R *.DFM}
procedure TGE2108S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_onlyMgtDept.Close;

   Action := caFree;
   GE2108S0 := nil;
end;

procedure TGE2108S0.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TGE2108S0.Bbt_PreviewClick(Sender: TObject);
var CaSum : Real;
    sXLS : String;
begin
{
  ShowWait(1);
  Application.ProcessMessages;
  GE2108R0 := TGE4501R0.Create(Application);


    HideWait;
    if CDSet_InOut.RecordCount < 1 then begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
  end;

   else if (TBitBtn(Sender).Name = 'Bbt_Preview') then
      GE4501R0.QuickRep1.Preview
   else
     GE4501R0.QuickRep1.Print;

   GE4501R0.Close;
   }
end;



procedure TGE2108S0.FormCreate(Sender: TObject);
begin
asset_cls_combx.ItemIndex := 0;
asset_cls_combxChange(Sender);

	dept_cd := 'PHM';
  dtp_Dte.Date := Date;
  dtp_Dte_t.Date := Date;
  stx_MgtDeptCd.Caption := dept_cd;

   if stx_MgtDeptCd.Caption = '' then exit;

   with DM9 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := stx_MgtDeptCd.Caption;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := stx_MgtDeptCd.Caption;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        Cbo_acct1.Items.Add(FieldByName('ACCT_CD').AsString);
        Cbo_acct2.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;


end;

procedure TGE2108S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//   if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE2108S0.FormShow(Sender: TObject);
begin
//  combx_MgtDept.ItemIndex := combx_MgtDept.Items.IndexOf(s_DeptCD);
//  combx_MgtDeptClick(Sender);
end;

procedure TGE2108S0.rg1Click(Sender: TObject);
var
   year, month, day:word;
begin
{      if rg1.ItemIndex = 0 then begin
         dtp_Dte.Date        := Date;

         BitBtn2.Visible     := True;
         Bbt_Preview.Visible := True;
         Bbt_Excel1.Visible  := True;
         Bbt_Excel2.Visible  := False;
         BitBtn1.Visible     := False;
         BitBtn3.Visible     := False;
         dtp_Dte_t.Visible   := False;
         Label4.Visible      := False;

      end
      else begin

         DecodeDate(Date, year, month, day);
         dtp_Dte.Date := StrToDate(IntToStr(year) + '-01-01');

         dtp_Dte_t.Date      := Date;
         BitBtn2.Visible     := False;
         Bbt_Preview.Visible := False;

         BitBtn1.Visible     := True;
         BitBtn3.Visible     := True;

         dtp_Dte_t.Visible   := True;
         Label4.Visible      := True;

         Bbt_Excel2.Visible  := True;
         Bbt_Excel1.Visible  := False;
      end;
      }
end;

procedure TGE2108S0.BitBtn3Click(Sender: TObject);
var CaSum : Real;
    sXLS  : String;
begin
  ShowWait(1);
  Application.ProcessMessages;
  GE2108R0 := TGE2108R0.Create(Application);
{
  with GE2108R0 do begin
    CDSet_InOut.Active := False;
    with CDSet_InOut.SQL do begin
    	Clear;
      ADD('select	/*+rule*/                                            ');
      ADD('     A.ACCT_CD                    ACCT_CD,                   ');
      ADD('     B.ACCT_NM                    ACCT_NM,                   ');
      ADD('     isnull(C.TOUT_SUM_MONY,      0) TOUT_SUM_MONY,       ');
      ADD('     isnull(C.PUTIN_SUM_MONY,     0) PUTIN_SUM_MONY,      ');
      ADD('     isnull(C.BACK_PUTIN_SUM_QTY, 0) BACK_PUTIN_SUM_QTY,  ');
      ADD('     isnull(C.BACK_POUT_SUM_QTY,  0) BACK_POUT_SUM_QTY,   ');
      ADD('     isnull(C.ADJ_SUM_MONY,       0) ADJ_SUM_MONY,        ');
      ADD('   	convert(float, 0.0)          Sum1,                 ');
      ADD('     convert(float, 0.0)          End_mony,            ');
      ADD('     convert(float, 0.0)          basic_mony           ');
      ADD('from                                                         ');
      ADD('  GEMGTACT A,                                                ');
      ADD('  GCCACCTT B,                                                ');
      ADD('  (select                                                    ');
      ADD('     B.ACCT_CD                  ACCT_CD,                     ');
      ADD('     SUM(A.TOUT_SUM_MONY)       TOUT_SUM_MONY,               ');
      ADD('     SUM(A.PUTIN_SUM_MONY)      PUTIN_SUM_MONY,              ');
      ADD('     SUM(A.BACK_PUTIN_SUM_MONY) BACK_PUTIN_SUM_QTY,          ');
      ADD('     SUM(A.BACK_POUT_SUM_MONY)  BACK_POUT_SUM_QTY,           ');
      ADD('     SUM(A.ADJ_SUM_MONY)        ADJ_SUM_MONY                 ');
      ADD('   from GEMTSTDT A, GEMTCDIT B                               ');
      ADD('   Where A.ASSET_CLS      = B.ASSET_CLS                      ');
      ADD('     And A.MTR_CD         = B.MTR_CD                         ');
      ADD('     And A.MTR_SUBCD      = B.MTR_SUBCD                      ');
      ADD('     And B.BUY_REQ_YN     = ''Y''                              ');
      ADD('     And A.DTE between '''+FormatDateTime('YYYY-MM', dtp_Dte.Date)+'''||''-01'' and '''+FormatDateTime('YYYY-MM', dtp_Dte_t.Date)+'''||''-31''      ');
      ADD('     And B.MGT_DEPT       = '''+combx_MgtDept.Text+'''                       ');
      ADD('   Group by B.ACCT_CD                                        ');
      ADD('  ) C                                                        ');
      ADD('Where A.ACCT_CD     *= C.ACCT_CD                           ');
      ADD('  AND A.MGT_DEPT_CD = '''+combx_MgtDept.Text+'''                             ');
      ADD('  And A.ACCT_CD     = B.ACCT_CD                              ');
      if Trim(cbo_acct1.Text) <> '' then begin
        ADD('  And A.ACCT_CD    between isnull('''+cbo_acct1.Text+''', A.ACCT_CD)       ');
        ADD('                       and isnull('''+cbo_acct2.Text+''', A.ACCT_CD)       ');
      end;
    end;

    CDSet_InOut.Active := True;




    HideWait;
    if CDSet_InOut.RecordCount < 1 then begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;

    CDSet_InOut.Filtered := False;
    CDSet_InOut.Filter   := 'ACCT_CD LIKE ''13%'' OR ACCT_CD LIKE ''2%''';
    CDSet_InOut.Filtered := True
  end;


   else if (TBitBtn(Sender).Name = 'BitBtn3') then
      GE2108R0.QuickRep1.Preview
   else
     GE2108R0.QuickRep1.Print;

   GE2108R0.Close;
    }   
end;

procedure TGE2108S0.Cbo_acct1Change(Sender: TObject);
begin
   Cbo_acct2.TEXT := Cbo_acct1.TEXT;
end;

procedure TGE2108S0.asset_cls_combxChange(Sender: TObject);
begin
	if asset_cls_combx.ItemIndex = 0 then
  	asset_cls_nm.Caption := '재고자산'
  else if asset_cls_combx.ItemIndex = 1 then
  	asset_cls_nm.Caption := '고정자산'
  else if asset_cls_combx.ItemIndex = 2 then
  	asset_cls_nm.Caption := '부외자산'
  else if asset_cls_combx.ItemIndex = 3 then
  	asset_cls_nm.Caption := '직접비용'
end;

end.
