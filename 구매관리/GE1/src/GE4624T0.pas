{==============================================================================
   화일이름 : GE4624T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 신규 약품 사용현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4624T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask;

type
  TGE4624S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    BitBtn9: TBitBtn;
    Label11: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    ed_MgtDept: TEdit;
    Label10: TLabel;
    rg_MtrNm: TRadioGroup;
    stx_MgtDeptNm: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4624S0: TGE4624S0;

implementation

uses GE4624B0, DBT1, GEFunc, GEgValue, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4624S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4624S0 := nil;
end;

procedure TGE4624S0.BitBtn1Click(Sender: TObject);
begin
  close;
end;

procedure TGE4624S0.Bbt_PreviewClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4624R0 := TGE4624R0.Create(Application);
  with GE4624R0 do
  begin
    CDSet_NewDrug.Active := False;
    with CDSet_NewDrug.SQL do
    begin
    	Clear;
      ADD(' select                                                                 ');
      ADD(' distinct  B.ASSET_CLS   B_ASSET_CLS,                                   ');
      ADD('	      B.MTR_CD          B_MTR_CD,                                      ');
      ADD('	      B.MTR_SUBCD       B_MTR_SUBCD,                                   ');
      ADD('	      B.ACCT_CD         B_ACCT_CD,                                     ');
      ADD('	      B.MTR_NM_KOR      B_MTR_NM_KOR,                                  ');
      ADD('	      B.MTR_NM_ENG2     B_MTR_NM_ENG2,                                 ');
      ADD('	      B.SZ              B_SZ,                                          ');
      ADD('	      B.UNT             B_UNT,                                         ');
      ADD('	      B.MAKER_CD        B_MAKER_CD,                                    ');
      ADD('	      isnull(A.IN_QTY,0) - isnull(F.QTY, 0)  STCK_QTY,                 ');
      ADD('	      D.FST_PUTIN_DTE   D_FST_PUTIN_DTE,                               ');
      ADD('	      B.REQ_PERS_NO     B_REQ_PERS_NO,	                               ');
      ADD('	      isnull(B.LST_PRC,0)          LST_PRC,                            ');
      ADD('	      D.LST_TOUT_DTE    D_LST_TOUT_DTE,			                           ');
      ADD('    	  isnull(F.QTY,0)              QTY                                 ');
      ADD('	from  GEMTCDIT B,  GEMDPSRT D,                                         ');
      ADD('	(select W.ASSET_CLS,                                                   ');
      ADD('	        W.MTR_CD,                                                      ');
      ADD('		      W.MTR_SUBCD,                                                   ');
      ADD('	        SUM(isnull(W.QTY, 0)) QTY                                      ');
      ADD('	   from GEMDPODT W, GEMDPOCT Y, GEMTCDIT Z                             ');
      ADD('	  where W.TOUT_CLS = Y.TOUT_CLS                                        ');
      ADD('	    and W.DEPT_CD  = Y.DEPT_CD                                         ');
      ADD(' 	    and W.YR       = Y.YR                                            ');
      ADD('	    and W.SEQ      = Y.SEQ                                             ');
      ADD('	    and W.ASSET_CLS = Z.ASSET_CLS                                      ');
      ADD('	    and W.MTR_CD    = Z.MTR_CD                                         ');
      ADD('	    and W.MTR_SUBCD = Z.MTR_SUBCD                                      ');
      ADD('	    and Y.TOUT_DTE between '''+Copy(DateToStr(DTP_F.Date),1,8)+'''||''01'' and '''+Copy(DateToStr(DTP_T.Date),1,8)+'''||''31''       ');
      ADD('	    And Z.BUY_REQ_YN = ''Y''                                            ');
      ADD('	    And Z.MGT_DEPT = '''+gsPHM+'''                                          ');
      ADD('	    and Z.ACCT_CD IN (''1311'',''1312'',''1313'',''1314'',''1321'')     ');
      ADD('	    group by W.ASSET_CLS,W.MTR_CD,W.MTR_SUBCD  ) F,                     ');
      ADD('	(select W.ASSET_CLS ASSET_CLS,                                          ');
      ADD('	        W.MTR_CD    MTR_CD,                                             ');
      ADD('		    W.MTR_SUBCD    MTR_SUBCD,                                         ');
      ADD('	        sum(isnull(W.QTY,0)) IN_QTY                                     ');
      ADD('	   from GEMDPIDT W, GEMDPICT Y, GEMTCDIT Z                              ');
      ADD('	  where W.PUTIN_CLS = Y.PUTIN_CLS                                       ');
      ADD('	    and W.DEPT_CD   = Y.DEPT_CD                                         ');
      ADD(' 	  and W.YR        = Y.YR                                              ');
      ADD('	    and W.SEQ       = Y.SEQ                                             ');
      ADD('	    and W.ASSET_CLS = Z.ASSET_CLS                                       ');
      ADD('	    and W.MTR_CD    = Z.MTR_CD                                          ');
      ADD('	    and W.MTR_SUBCD = Z.MTR_SUBCD                                       ');
      ADD('	    and Y.PUTIN_DTE between '''+Copy(DateToStr(DTP_F.Date),1,8)+'''||''01'' and '''+Copy(DateToStr(DTP_T.Date),1,8)+'''||''31''     ');
      ADD('	    And Z.BUY_REQ_YN = ''Y''                                            ');
      ADD('	    And Z.MGT_DEPT   = '''+gsPHM+'''                                        ');
      ADD('	    and Z.ACCT_CD IN (''11312'',''11314'',''11313'',''11311'',''11315'')     ');
      ADD('	    group by W.ASSET_CLS,W.MTR_CD,W.MTR_SUBCD  ) A,		                  ');
      ADD('	(select W.ASSET_CLS ASSET_CLS,                                          ');
      ADD('	        W.MTR_CD    MTR_CD,                                             ');
      ADD('		    W.MTR_SUBCD    MTR_SUBCD,                                         ');
      ADD('	        sum(isnull(W.QTY,0)) IN_QTY                                     ');
      ADD('	   from GEMDPIDT W, GEMDPICT Y, GEMTCDIT Z                              ');
      ADD('	  where W.PUTIN_CLS = Y.PUTIN_CLS                                       ');
      ADD('	    and W.DEPT_CD   = Y.DEPT_CD                                         ');
      ADD(' 	  and W.YR        = Y.YR                                              ');
      ADD('	    and W.SEQ       = Y.SEQ                                             ');
      ADD('	    and W.ASSET_CLS = Z.ASSET_CLS                                       ');
      ADD('	    and W.MTR_CD    = Z.MTR_CD                                          ');
      ADD('	    and W.MTR_SUBCD = Z.MTR_SUBCD                                       ');
      ADD('	    and Y.PUTIN_DTE between '''+Copy(DateToStr(DTP_F.Date),1,8)+'''||''01'' and '''+Copy(DateToStr(DTP_T.Date),1,8)+'''||''31''     ');
      ADD('	    And Z.BUY_REQ_YN = ''Y''                                            ');
      ADD('	    And Z.MGT_DEPT   = '''+gsPHM+'''                                        ');
      ADD('	    and Z.ACCT_CD IN (''11312'',''11314'',''11313'',''11311'',''11315'')     ');
      ADD('	    group by W.ASSET_CLS,W.MTR_CD,W.MTR_SUBCD  ) G		                  ');
      ADD(' Where   B.BUY_REQ_YN = ''Y''                                            ');
      ADD('     And A.ASSET_CLS = D.ASSET_CLS                                     ');
      ADD('     And A.MTR_CD    = D.MTR_CD                                        ');
      ADD('     And A.MTR_SUBCD = D.MTR_SUBCD                                     ');
      ADD('     And B.MGT_DEPT  = '''+gsPHM+'''                                         ');
      ADD('     And B.ACCT_CD IN (''11312'',''11314'',''11313'',''11311'',''11315'')     ');
      ADD('     And D.FST_PUTIN_DTE between '''+Copy(DateToStr(DTP_F.Date),1,8)+'''||''01'' and '''+Copy(DateToStr(DTP_T.Date),1,8)+'''||''31''     ');
      ADD('     And B.ASSET_CLS *= F.ASSET_CLS                                      ');
      ADD('     And B.MTR_CD    *= F.MTR_CD                                         ');
      ADD('     And B.MTR_SUBCD *= F.MTR_SUBCD                                      ');
      ADD('     And B.ASSET_CLS *= G.ASSET_CLS                                      ');
      ADD('     And B.MTR_CD    *= G.MTR_CD                                         ');
      ADD('     And B.MTR_SUBCD *= G.MTR_SUBCD                                      ');
			ADD(' ORDER BY B_ACCT_CD, B_MTR_CD, D_FST_PUTIN_DTE                           ');
//      ParamByName('I_DTE').value := DateToStr(Date);
//      ParamByName('FST_PUTIN_DTE_F').value := Copy(DateToStr(DTP_F.Date),1,8)+'01';
//      ParamByName('FST_PUTIN_DTE_T').value := Copy(DateToStr(DTP_T.Date),1,8)+'31';
    end;
    CDSet_NewDrug.Active := True;
//    CDSet_NewDrug.IndexFieldNames := 'B_ACCT_CD;B_MTR_CD;D_FST_PUTIN_DTE';
    case rg_MtrNm.ItemIndex of
      0 : QRDBText3.DataField := 'B_MTR_NM_KOR';
      1 : QRDBText3.DataField := 'B_MTR_NM_ENG2';
    end;

  end;

  HideWait;

  if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4624R0.QuickRep1.PreviewModal
  else
     GE4624R0.QuickRep1.Print;

   GE4624R0.Close;

end;

procedure TGE4624S0.FormCreate(Sender: TObject);
begin
  DTP_F.Date := Date;
  DTP_T.Date := Date;
  ed_MgtDept.Text := gsPHM;
   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value :=gsPHM;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;



end;

end.
