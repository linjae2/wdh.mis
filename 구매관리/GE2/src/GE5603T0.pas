//--------------------------------------------------------------------------------//
//  Form Id     : GE5603S0
//  Description : 사용부서 약제(출력)관리 사용부서 수입의약품 사용현황
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 6
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE5603T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,  Provider ;

type
  TGE5603S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    DTP_F: TDateTimePicker;
    Label1: TLabel;
    DTP_T: TDateTimePicker;
    Label2: TLabel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label4: TLabel;
    edtDept: TEdit;
    stxDeptNM: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton1Click(Sender: TObject);
    procedure edtDeptClick(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5603S0: TGE5603S0;

implementation

uses GE5603B0,DBT0,DBT1,GEgValue,GEFunc, GE8206T0;

{$R *.DFM}


procedure TGE5603S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE5603S0 := nil;
end;

procedure TGE5603S0.BitBtn1Click(Sender: TObject);
begin
  close;
end;

procedure TGE5603S0.Bbt_PreviewClick(Sender: TObject);
begin
   GE5603R0 := TGE5603R0.Create(Application);
     with GE5603R0 do
     begin
       CDSet_ImDrug.Active := False;
       with CDSet_ImDrug do begin
         SQL.Clear;
         SQL.Text := ' Select distinct A.ASSET_CLS A_ASSET_CLS, '+
                     '       	A.MTR_CD A_MTR_CD,                '+
                     '        A.MTR_SUBCD A_MTR_SUBCD,          '+
                     '     		B.MTR_NM_KOR B_MTR_NM_KOR,        '+
                     '      	B.SZ B_SZ,                        '+
                     '      	B.UNT B_UNT,                      '+
                     '       	C.AVE_PRC C_AVE_PRC,              '+
                     '      	B.MAKER_CD B_MAKER_CD,            '+
                     '      	A.B_M_STCK_QTY A_B_M_STCK_QTY,    '+
                     '      	A.PUTIN_SUM_QTY A_PUTIN_SUM_QTY,  '+
                     '      	A.TOUT_SUM_QTY A_TOUT_SUM_QTY,    '+
                     '     		A.BACK_PUTIN_SUM_QTY A_BACK_PUTIN_SUM_QTY, '+
                     '     		A.BACK_POUT_SUM_QTY A_BACK_POUT_SUM_QTY,   '+
                     '     		A.ADJ_SUM_QTY A_ADJ_SUM_QTY,      '+
                     '     		A.BAD_SUM_QTY A_BAD_SUM_QTY,      '+
                     '     		A.OCS_SUM_QTY A_OCS_SUM_QTY,       '+
                     '        isNull(A.TOUT_SUM_QTY * C.AVE_PRC,0)  A_TOUT_SUM_MONY '+
                     ' from	GEUSDLDT A, GEMTCDIT B, GEMAVPRT C  '+
                     ' Where A.ASSET_CLS = B.ASSET_CLS          '+
                     '   And A.MTR_CD    = B.MTR_CD             '+
                     '   And A.MTR_SUBCD = B.MTR_SUBCD          '+
                     '   And B.BUY_REQ_YN= ''Y''                '+
                     '   And A.ASSET_CLS = C.ASSET_CLS          '+
                     '   And A.MTR_CD    = C.MTR_CD             '+
                     '   And A.MTR_SUBCD = C.MTR_SUBCD          '+
                     '   And B.INP_LIST_CD = :I_INP_LIST_CD     '+
                     '   And A.USE_DEPT_CD = :I_USE_DEPT_CD     '+
//2005-01-15                     '   And A.MANA_DEPT_CD= :I_MANA_DEPT_CD    '+
                     '   And A.DTE between :DTE_F and :DTE_T    ';
         Parameters.ParamByName('I_INP_LIST_CD').value := 'Y';// 수입품구분
         Parameters.ParamByName('I_USE_DEPT_CD').value := edtDept.Text;
//2005-01-15         Parameters.ParamByName('I_MANA_DEPT_CD').value:= gsPHM ;
         Parameters.ParamByName('DTE_F').value := DateToStr(DTP_F.Date);
         Parameters.ParamByName('DTE_T').value := DateToStr(DTP_T.Date);
       end;
       CDSet_ImDrug.Active := True;
     end;

     if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
        GE5603R0.QuickRep1.PreviewModal
     else GE5603R0.QuickRep1.Print;

     GE5603R0.Close;

end;

procedure TGE5603S0.FormCreate(Sender: TObject);
begin
   edtDept.Text      := s_DeptCD;
   stxDeptNM.Caption := s_DeptNM;
   DTP_F.Date := Date;
   DTP_T.Date := Date;
end;

procedure TGE5603S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then edtDeptClick(Sender);

end;

procedure TGE5603S0.SpeedButton1Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0, GE8206S0);
  GE8206S0.ShowModal;
  edtDept.Text    := sDeptCd;
  stxDeptNM.Caption := sDeptNm;
  GE8206S0.Free;

end;

procedure TGE5603S0.edtDeptClick(Sender: TObject);
begin
  if edtDept.Text = '' then exit;

  with DM1.CDSet_Eqal do begin
    Active := False;
    Parameters.ParamByName('DEPTCD').value := edtDept.Text;
    Active := True;
    stxDeptNM.Caption := FieldByName('DEPT_NM').AsString;
  end;
end;

procedure TGE5603S0.edtDeptExit(Sender: TObject);
begin
   stxDeptNM.Caption := GetDeptNM(edtDept.Text);
end;

end.
