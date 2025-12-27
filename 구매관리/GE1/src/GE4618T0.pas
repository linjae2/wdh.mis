//--------------------------------------------------------------------------------//
//  Form Id     : GE4618S0
//  Description : 복수지정품목의 사용현황 출력
//  Remark      : 선정제조회사의 선정여부가 y인 자료 중 물품코드 갯수가 1보다 큰 자료(n건)
//  DATE        : 1999. 9.15
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4618T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin;

type
  TGE4618S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label4: TLabel;
    chbx_NatYn: TCheckBox;
    BitBtn2: TBitBtn;
    bbtPreview: TBitBtn;
    BitBtn9: TBitBtn;
    Label13: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    RG_koeg: TRadioGroup;
    Combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Label6: TLabel;
    Label7: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    ed_ACCT_CD_F: TEdit;
    ed_ACCT_CD_T: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbtPreviewClick(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4618S0: TGE4618S0;

implementation

uses GE4618B0, DBT1, GeFunc, GeWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4618S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE4618S0 := nil;
end;

procedure TGE4618S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4618S0.bbtPreviewClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;
   GE4618R0 := TGE4618R0.Create(Application);

   if (DTP1.Date) > (DTP2.Date) then begin
       MessageDlg('날짜가 부정확합니다.',mtWarning,[mbOK],0);
       abort;
   end;

   with GE4618R0 do begin
      CDSet_Makers.Active   := False;
      CDSet_Makers.Filtered := False;
      with CDSet_Makers.SQL do begin
      	Clear;
        ADD('SELECT                                                                                   ');
        ADD('       X.ASSET_CLS	ASSET_CLS,                                                            ');
        ADD('       X.MTR_CD		MTR_CD,                                                               ');
        ADD('       X.MTR_SUBCD	MTR_SUBCD,                                                            ');
        ADD('       Y.MTR_NM_KOR	MTR_NM_KOR,                                                         ');
        ADD('       Y.MTR_NM_ENG2	MTR_NM_ENG2,                                                        ');
        ADD('       Y.SZ					SZ,                                                                 ');
        ADD('       Y.UNT					UNT,           	                                                    ');
        ADD('       Y.ACCT_CD		ACCT_CD,          					                                          ');
        ADD('       F.MAKER_NM		MAKER_NM,                 				                                  ');
        ADD('       F.NAT_YN		NAT_YN,                             	                                ');
        ADD('       W.AVE_PRC	AVE_PRC,                                		                            ');
        ADD('       Z.TOUT_SUM_QTY	TOUT_QTY,                                                         ');
        ADD('       ROUND(W.AVE_PRC*Z.TOUT_SUM_QTY, 0) TOUT_MONY,                                     ');
        ADD('       Z.DTE		DTE,                                          			                      ');
        ADD('       SUBSTRING(Z.DTE,1,7) MONTH                                                        ');
        ADD(' FROM (                                                                                  ');
        ADD('		Select  AA.ASSET_CLS,                                           					            ');
        ADD('        		AA.MTR_CD,                                                					          ');
        ADD('		        AA.MTR_SUBCD,                     					                                  ');
        ADD('        		count(*)                                    					                        ');
        ADD('		From (                                                					                      ');
        ADD('       			select  A.ASSET_CLS  ASSET_CLS,                 				                    ');
        ADD('  		                A.MTR_CD     MTR_CD,                         				                ');
        ADD('		                A.MTR_SUBCD  MTR_SUBCD                    					                  ');
        ADD('         		 from   GEDRGCPT A, GEMTCDIT B                           					          ');
        ADD('                Where   A.ASSET_CLS  = B.ASSET_CLS                                       ');
        ADD('                 and    A.MTR_CD     = B.MTR_CD                                          ');
        ADD('                 and    A.MTR_SUBCD = B.MTR_SUBCD                                        ');
        ADD('                 and    B.MGT_DEPT   = '''+Trim(Combx_MgtDept.Text)+'''                  ');
        ADD('                 and    A.CHO_YN     = ''Y''                                             ');
        ADD('               Group by  A.MTR_CD, A.ASSET_CLS, A.MTR_SUBCD, A.MAKER_CD ) AA             ');
        ADD('        Group by  AA.MTR_CD, AA.ASSET_CLS, AA.MTR_SUBCD                                  ');
        ADD('        Having count(*) > 1 ) X, GEMTCDIT Y, GEMTSTDT Z, GEMAVPRT W, GEMANCOT F          ');
        ADD(' Where X.ASSET_CLS  = Y.ASSET_CLS                                                        ');
        ADD(' AND   X.MTR_CD     = Y.MTR_CD                                                           ');
        ADD(' AND   X.MTR_SUBCD  = Y.MTR_SUBCD                                                        ');
        ADD(' AND   X.ASSET_CLS  = Z.ASSET_CLS                                                        ');
        ADD(' AND   X.MTR_CD     = Z.MTR_CD                                                           ');
        ADD(' AND   X.MTR_SUBCD  = Z.MTR_SUBCD                                                        ');
        ADD(' AND   X.ASSET_CLS  = W.ASSET_CLS                                                        ');
        ADD(' AND   X.MTR_CD     = W.MTR_CD                                                           ');
        ADD(' AND   X.MTR_SUBCD  = W.MTR_SUBCD                                                        ');
        ADD(' AND   Z.DTE        = W.OCC_DTE                                                          ');
        ADD(' AND   Y.MAKER_CD   = F.MAKER_CD                                                         ');
        if (Trim(ed_ACCT_CD_F.Text) <> '') and (Trim(ed_ACCT_CD_T.Text) <> '') then
	        ADD(' AND   Y.ACCT_CD BETWEEN isnull('''+ed_ACCT_CD_F.Text+''',Y.ACCT_CD) AND isnull('''+ed_ACCT_CD_T.Text+''', Y.ACCT_CD)   ');
        ADD(' AND   Z.DTE BETWEEN '''+Copy(DateToStr(DTP1.Date),1,8)+'''||''01'' AND '''+Copy(DateToStr(DTP2.Date),1,8)+'''||''31''                                           ');
				ADD(' ORDER BY DTE, MTR_CD         																														');        
//        ParamByName('I_DEPT').Value := Combx_MgtDept.Text;
//        ParamByName('ACCT_CD_F').Value := ed_ACCT_CD_F.Text;
//        ParamByName('ACCT_CD_T').Value := ed_ACCT_CD_T.Text;
//        ParamByName('DTE_F').Value := Copy(DateToStr(DTP1.Date),1,8)+'01';
//        ParamByName('DTE_T').Value := Copy(DateToStr(DTP2.Date),1,8)+'31';
      end;
      CDSet_Makers.Active  := True;
      HideWait;

//      CDSet_Makers.IndexfieldNames := 'DTE;MTR_CD';

      if chbx_NatYn.Checked then CDSet_Makers.Filter := ''
                            else CDSet_Makers.Filter := 'NAT_YN = ''1'''; {1: 국내, 2: 국외}

      CDSet_Makers.Filtered := True;

      case RG_koeg.ItemIndex of //한글 영문 조회
        0 : QRDBText3.DataField := 'MTR_NM_KOR';
        1 : QRDBText3.DataField := 'MTR_NM_ENG2';
      end;

      if (TBitBtn(Sender).Name = 'bbtPreview') then QuickRep1.PreviewModal
                                               else QuickRep1.Print;
      Free;
   end;
end;

procedure TGE4618S0.Combx_MgtDeptClick(Sender: TObject);
begin
  if Combx_MgtDept.Text = '' then exit;

  with DM1 do begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;

    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;

end;

procedure TGE4618S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE4618S0.FormCreate(Sender: TObject);
begin
  DTP1.Date := Date;
  DTP2.Date := Date;

  // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do begin
     if not(Active) then Open;
     First;
     while not EOF do begin
       Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
       Next;
     end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);
end;

end.
