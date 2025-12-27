unit GB5420T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin;

type
  TGB5420S = class(TForm)
    bbt_Exit: TBitBtn;
    bbt_5420R: TBitBtn;
    Label5: TLabel;
    rg_Jobtype1: TRadioGroup;
    Panel1: TPanel;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    sped_Date: TSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    bbt_Preview: TBitBtn;
    rg_Print_Sel: TRadioGroup;
    StatusBar2: TStatusBar;
    Panel2: TPanel;
    Label4: TLabel;
    Label6: TLabel;
    Memo1: TMemo;
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    gJobtype : String;
    procedure CDDataSet_CDSet5420_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
    procedure CDDataSet_CDSet5421_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
  public
    { Public declarations }
  end;

var
  GB5420S: TGB5420S;

implementation

uses GB5420B, mUtils, GBDMT, GB5421B, GASPLHT;

{$R *.DFM}

procedure TGB5420S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5420S.Close;
end;

procedure TGB5420S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5420S := nil;
  Action := caFree;
end;

procedure TGB5420S.bbt_PreviewClick(Sender: TObject);
var
  sDate      : String; {기준일자}
begin
  {조회 일자 받아오기}
  if ( sped_Mon.Value = 0 ) then
    sDate := sped_Year.Text
  else if ( sped_Date.Value = 0 ) then
    sDate := YmToYmm( sped_Year.Text, sped_Mon.Text )
  else
    sDate := YmdToYmmdd( sped_Year.Text, sped_Mon.Text, sped_Date.Text );

  if sDate = '' Then
     exit;

  if rg_Print_Sel.ItemIndex < 0 then
  begin
    MessageDlg('출력물을 선택하십시요.',mtWarning,[mbOK],0);
    Exit;
  end;


  {직종판단함수 Call - mUtils}
  gJobtype := JobType1Check(rg_Jobtype1.ItemIndex);

  if rg_Print_Sel.ItemIndex = 0 then {지급조서 1 선택시}
  begin
    GB5420R := TGB5420R.Create(Application);
    GB5420R.QuickRep1.PreviewInitialState := wsMaximized ;
    with GB5420R do
    begin
          CDDataSet_CDSet5420_Open_Procedure(Trim(sDate),Trim(gJobtype));
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB5420R.Close;
               GB5420R.Free;
               Exit;
          end;
    end;

    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB5420R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB5420R.qrlb_Adjmt_Dt.Caption := InsertBar(sDate);
    GB5420R.qrlb_YYYY.Caption := fnYYm(copy(sDate,1,4));
    GBDMS.CDSet_Sysdate.Active := False;

    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GB5420R.QuickRep1.Preview
    else
      GB5420R.QuickRep1.Print;

    GB5420R.Close;
  end
  else
  begin
    GB5421R := TGB5421R.Create(Application);
    GB5421R.QuickRep1.PreviewInitialState := wsMaximized ;
    with GB5421R do
    begin
          CDDataSet_CDSet5421_Open_Procedure(Trim(sDate),Trim(gJobtype));
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB5420R.Close;
               GB5420R.Free;
               Exit;
          end;
    end;

    {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
    GB5421R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GB5421R.qrlb_Adjmt_Dt.Caption := InsertBar(sDate);
    GB5421R.qrlb_YYYY.Caption := fnYYm(copy(sDate,1,4));
    GBDMS.CDSet_Sysdate.Active := False;
    Screen.Cursor := crArrow;

    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GB5421R.QuickRep1.Preview
    else
      GB5421R.QuickRep1.Print;

    GB5421R.Close;
  end
end;

procedure TGB5420S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  sped_Mon.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value);
  sped_Date.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_D').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5420                                |
#|      Description     : 연말정산테이블을 조회한다.                          |
#|                        근로소득 지급조서 레포트(GB5420B用)                 |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB5420S.CDDataSet_CDSet5420_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with GB5420R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT    ' + '''' + Trim(ADJMT_DT) + '''                        ADJMT_DT_input ,   ');
               Sql.Add('            SUM( A.NOW_PY_SUM  +                                                      ');
               Sql.Add('                 A.NOW_B_SUM   +                                                      ');
               Sql.Add('                 A.PRE_PY_SUM  +                                                      ');
               Sql.Add('                 A.PRE_B_SUM   +                                                      ');
               Sql.Add('                 A.PRE_PY_SUM1 +                                                      ');
               Sql.Add('                 A.PRE_B_SUM2  +                                                      ');
               Sql.Add('                 A.OTH_NTAX                                                           ');
               Sql.Add('               )                /*총급여액*/                        CHONG_PY,         ');
               Sql.Add('            SUM( CASE  SIGN(ISNULL(A.NOW_PY_SUM ,0) +                                ');
               Sql.Add('                            ISNULL(A.NOW_B_SUM  ,0) +                                ');
               Sql.Add('                            ISNULL(A.PRE_PY_SUM ,0) +                                ');
               Sql.Add('                            ISNULL(A.PRE_B_SUM  ,0) +                                ');
               Sql.Add('                            ISNULL(A.PRE_PY_SUM1,0) +                                ');
               Sql.Add('                            ISNULL(A.PRE_B_SUM2 ,0) +                                ');
               Sql.Add('                            ISNULL(A.OTH_NTAX   ,0)                                  ');
               Sql.Add('               ) WHEN 1 THEN 1 ELSE 0 END)                          CHONG_PY_CNT,     ');
               Sql.Add('            SUM( A.OTH_NTAX)                /*기타비과세*/          OTH_NTAX,         ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.OTH_NTAX,    0)) WHEN 1 THEN 1 ELSE 0 END)      OTH_NTAX_CNT,    ');
               Sql.Add('            SUM( A.NOW_PY_SUM )             /*현근무지급여총액*/    NOW_PY_SUM,                      ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.NOW_PY_SUM,  0)) WHEN 1 THEN 1 ELSE 0 END)      NOW_PY_SUM_CNT,  ');
               Sql.Add('            SUM( A.NOW_B_SUM )              /*현근무지상여총액*/    NOW_B_SUM,                       ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.NOW_B_SUM,   0)) WHEN 1 THEN 1 ELSE 0 END)      NOW_B_SUM_CNT,   ');
               Sql.Add('            SUM( A.WKINCM )                /*근로소득*/             WKINCM,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.WKINCM,      0)) WHEN 1 THEN 1 ELSE 0 END)      WKINCMM_CNT,     ');
               Sql.Add('            SUM( A.WKINCM_D )              /*근로소득공제*/         WKINCM_D,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.WKINCM_D,    0)) WHEN 1 THEN 1 ELSE 0 END)      WKINCMM_D_CNT,   ');
               Sql.Add('            SUM( A.WKINCM_MN )             /*근로소득금액*/         WKINCM_MN,                       ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.WKINCM_MN,   0)) WHEN 1 THEN 1 ELSE 0 END)      WKINCMM_MN_CNT,  ');
               Sql.Add('            SUM( A.BASE_D )                /*기본공제-본인*/        BASE_D,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.BASE_D,      0)) WHEN 1 THEN 1 ELSE 0 END)      BASE_D_CNT,      ');
               Sql.Add('            SUM( A.SPSE_D )                /*기본공제-배우자*/      SPSE_D,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.SPSE_D,      0)) WHEN 1 THEN 1 ELSE 0 END)      SPSE_D_CNT,      ');
               Sql.Add('            SUM( A.FAMILY_D )              /*기본공제-부양가족*/    FAMILY_D,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.FAMILY_D,    0)) WHEN 1 THEN 1 ELSE 0 END)      FAMILY_D_CNT,    ');
               Sql.Add('            SUM( A.ROLD_D )                /*추가공제-경로우대*/    ROLD_D,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.ROLD_D,      0)) WHEN 1 THEN 1 ELSE 0 END)      ROLD_D_CNT,      ');
               Sql.Add('            SUM( A.HDC_D )                 /*추가공제-장애자*/      HDC_D,                           ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.HDC_D,       0)) WHEN 1 THEN 1 ELSE 0 END)      HDC_D_CNT,       ');
               Sql.Add('            SUM( A.WOMAN_D )               /*추가공제-부녀자*/      WOMAN_D,                         ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.WOMAN_D,     0)) WHEN 1 THEN 1 ELSE 0 END)      WOMAN_D_CNT,     ');
               Sql.Add('            SUM( A.BRNGUP_D )              /*추가공제-자녀양육*/    BRNGUP_D,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.BRNGUP_D,    0)) WHEN 1 THEN 1 ELSE 0 END)      BRNGUP_D_CNT,    ');
               Sql.Add('            SUM( A.RARE_D )                /*소수공제-추가공제*/    RARE_D,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.RARE_D,      0)) WHEN 1 THEN 1 ELSE 0 END)      RARE_D_CNT,      ');
               Sql.Add('            SUM( A.INSMONY_D )             /*특별공제-보험료*/      INSMONY_D,                       ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.INSMONY_D,   0)) WHEN 1 THEN 1 ELSE 0 END)      INSMONY_D_CNT,   ');
               Sql.Add('            SUM( A.MEDMONY_D )             /*특별공제-의료비*/      MEDMONY_D,                       ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.MEDMONY_D,   0)) WHEN 1 THEN 1 ELSE 0 END)      MEDMONY_D_CNT,   ');
               Sql.Add('            SUM( A.EDUMONY_D )             /*특별공제-교육비*/      EDUMONY_D,                       ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.EDUMONY_D,   0)) WHEN 1 THEN 1 ELSE 0 END)      EDUMONY_D_CNT,   ');
               Sql.Add('            SUM( A.HOUSE_FUND )            /*특별공제-주택자금*/    HOUSE_FUND,                      ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.HOUSE_FUND,  0)) WHEN 1 THEN 1 ELSE 0 END)      HOUSE_FUND_CNT,  ');
               Sql.Add('            SUM( A.OUTGO_D )               /*특별공제-기부금*/      OUTGO_D,                         ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.OUTGO_D,     0)) WHEN 1 THEN 1 ELSE 0 END)      OUTGO_D_CNT,     ');
               Sql.Add('            SUM( A.SUM_ST_D )              /*계 또는 표준공제*/     SUM_ST_D,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.SUM_ST_D,    0)) WHEN 1 THEN 1 ELSE 0 END)      SUM_ST_D_CNT,    ');
               Sql.Add('            SUM( A.SUM_ST_D +                  ');
               Sql.Add('                 A.BASE_D   +                  ');
               Sql.Add('                 A.SPSE_D   +                  ');
               Sql.Add('                 A.FAMILY_D +                  ');
               Sql.Add('                 A.HDC_D    +                  ');
               Sql.Add('                 A.ROLD_D   +                  ');
               Sql.Add('                 A.WOMAN_D  +                  ');
               Sql.Add('                 A.BRNGUP_D +                  ');
               Sql.Add('                 A.RARE_D                      ');
               Sql.Add('               )                           /*소득공제계*/           SODUK_GJ_SUM ,  ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.SUM_ST_D , 0) +                                 ');
               Sql.Add('                            ISNULL(A.BASE_D   , 0) +                               ');
               Sql.Add('                            ISNULL(A.SPSE_D   , 0) +                               ');
               Sql.Add('                            ISNULL(A.FAMILY_D , 0) +                               ');
               Sql.Add('                            ISNULL(A.HDC_D    , 0) +                               ');
               Sql.Add('                            ISNULL(A.ROLD_D   , 0) +                               ');
               Sql.Add('                            ISNULL(A.WOMAN_D  , 0) +                               ');
               Sql.Add('                            ISNULL(A.BRNGUP_D , 0) +                               ');
               Sql.Add('                            ISNULL(A.RARE_D   , 0)                                 ');
               Sql.Add('                           ) WHEN 1 THEN 1 ELSE 0 END)                              SODUK_GJ_SUM_CNT,  ');
               Sql.Add('            SUM( A.GAP_IC_MN )             /*차감소득금액*/         GAP_IC_MN,                         ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_IC_MN,   0)) WHEN 1 THEN 1 ELSE 0 END)      GAP_IC_MN_CNT,     ');
               Sql.Add('            SUM( A.PEN_SVG_D )             /*연금소득*/             PEN_SVG_D,                         ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.PEN_SVG_D,   0)) WHEN 1 THEN 1 ELSE 0 END)      PEN_SVG_D_CNT,     ');
               Sql.Add('            SUM( A.TAXST_MN )              /*과세표준금액*/         TAXST_MN,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.TAXST_MN,    0)) WHEN 1 THEN 1 ELSE 0 END)      TAXST_MN_CNT,      ');
               Sql.Add('            SUM( A.COMPUT_TAX )            /*산출세액*/             COMPUT_TAX,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.COMPUT_TAX,  0)) WHEN 1 THEN 1 ELSE 0 END)      COMPUT_TAX_CNT,    ');
               Sql.Add('            SUM( A.WK_TAX_D )              /*세액공제-근로소득*/    WK_TAX_D,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.WK_TAX_D,    0)) WHEN 1 THEN 1 ELSE 0 END)      WK_TAX_D_CNT,      ');
               Sql.Add('            SUM( A.SVG_TAX_DM )            /*세액공제-재형저축*/    SVG_TAX_DM,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.SVG_TAX_DM,  0)) WHEN 1 THEN 1 ELSE 0 END)      SVG_TAX_DM_CNT,    ');
               Sql.Add('            SUM( A.HOUSE_LOAN )            /*세액공제-주택차입*/    HOUSE_LOAN,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.HOUSE_LOAN,  0)) WHEN 1 THEN 1 ELSE 0 END)      HOUSE_LOAN_CNT,    ');
               Sql.Add('            SUM( A.STOSVG_D )              /*세액공제-주식저축*/    STOSVG_D,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.STOSVG_D,    0)) WHEN 1 THEN 1 ELSE 0 END)      STOSVG_D_CNT,      ');
               Sql.Add('            SUM( A.TAX_D_SUM )             /*세액공제-계*/          TAX_D_SUM,                         ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.TAX_D_SUM,   0)) WHEN 1 THEN 1 ELSE 0 END)      TAX_D_SUM_CNT,     ');
               Sql.Add('            SUM( A.INCM_DCSN )             /*결정소득세*/           INCM_DCSN,                         ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.INCM_DCSN,   0)) WHEN 1 THEN 1 ELSE 0 END)      INCM_DCSN_CNT,     ');
               Sql.Add('            SUM( A.DC_R_TAX )              /*결정주민세*/           DC_R_TAX,                          ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.DC_R_TAX,    0)) WHEN 1 THEN 1 ELSE 0 END)      DC_R_TAX_CNT,      ');
               Sql.Add('            SUM( A.NOW_JITAX + A.PRE_JITAX )  /*기납부소득세*/      GINAPBU_SO,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.NOW_JITAX,0) +                                                     ');
               Sql.Add('                            ISNULL(A.PRE_JITAX,0) ) WHEN 1 THEN 1 ELSE 0 END)      GINAPBU_SO_CNT,    ');
               Sql.Add('            SUM( A.NOW_JRTAX + A.PRE_JRTAX )  /*기납부주민세*/      GINAPBU_JU,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.NOW_JRTAX,0) +                                                     ');
               Sql.Add('                            ISNULL(A.PRE_JRTAX,0) ) WHEN 1 THEN 1 ELSE 0 END)      GINAPBU_JU_CNT,    ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JITAX,0)) WHEN 1 THEN A.GAP_JITAX ELSE 0 END ) ');
               Sql.Add('                                           /*징수소득세*/           JING_JITAX,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JITAX,0)) WHEN 1 THEN 1 ELSE 0 END)         JING_JITAX_CNT,    ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JRTAX,0)) WHEN 1 THEN A.GAP_JRTAX ELSE 0 END )                 ');
               Sql.Add('                                           /*징수주민세*/           JING_JRTAX,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JRTAX,0)) WHEN 1 THEN 1 ELSE 0 END)         JING_JRTAX_CNT,    ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JITAX,0)) WHEN 1 THEN 0 ELSE A.GAP_JITAX END )                 ');
               Sql.Add('                                           /*환급소득세*/           WHAN_JITAX,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JITAX,0)) WHEN 1 THEN 0 ELSE 1 END)         WHAN_JITAX_CNT,    ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JRTAX,0)) WHEN 1 THEN 0 ELSE A.GAP_JRTAX END )                 ');
               Sql.Add('                                           /*환급주민세*/           WHAN_JRTAX,                        ');
               Sql.Add('            SUM(CASE SIGN(ISNULL(A.GAP_JRTAX,0)) WHEN 1 THEN 0 ELSE 1 END)         WHAN_JRTAX_CNT,    ');
               Sql.Add('            SUM( A.GAP_JITAX )             /*차감소득세*/           GAP_JITAX,                         ');
               Sql.Add('            SUM(CASE ISNULL(A.GAP_JITAX,0) WHEN 0 THEN 0 ELSE 1 END)               GAP_JITAX_CNT,     ');
               Sql.Add('            SUM( A.GAP_JRTAX )             /*차감주민세*/           GAP_JRTAX,                         ');
               Sql.Add('            SUM(CASE ISNULL(A.GAP_JRTAX,0) WHEN 0 THEN 0 ELSE 1 END)               GAP_JRTAX_CNT,     ');
               Sql.Add('  	      MAX(B.NM)							            NM                                 ');
               Sql.Add('   FROM GBYRADJT A,                                        ');
               Sql.Add('  	(/*개인번호가 제일 빠른사람의 성명*/                 ');
               Sql.Add('  	  SELECT  NM FROM  GBYRADJT A,                       ');
               Sql.Add('  	  	(/*개인번호가 제일 빠른사람*/                   ');
               Sql.Add('  	  	  SELECT MIN(ID)  ID  FROM GBYRADJT             ');
               Sql.Add('  		  WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' ) B      ');
               Sql.Add('  	 WHERE A.ID = B.ID) B                                                ');
               Sql.Add('  WHERE A.ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''                   ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('    AND A.JOBTYPE1_CD = ISNULL( ' + '''' + Trim(JOBTYPE1_CD) + ''', A.JOBTYPE1_CD )  ');
               //Sql.Add('  GROUP BY ' + '''' + Trim(ADJMT_DT) + ''' ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;



{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5421                                |
#|      Description     : 연말정산테이블을 조회한다.                          |
#|                        근로소득 지급조서 레포트(GB5421B用)                 |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB5420S.CDDataSet_CDSet5421_Open_Procedure(ADJMT_DT,JOBTYPE1_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with GB5421R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT    ' + '''' + Trim(ADJMT_DT) + '''                        ADJMT_DT_input ,   ');
               Sql.Add('             SUM( A.NOW_PY_SUM  +                                                     ');
               Sql.Add('                  A.NOW_B_SUM   +                                                     ');
               Sql.Add('                  A.PRE_PY_SUM  +                                                     ');
               Sql.Add('                  A.PRE_B_SUM   +                                                     ');
               Sql.Add('                  A.PRE_PY_SUM1 +                                                     ');
               Sql.Add('                  A.PRE_B_SUM2  +                                                     ');
               Sql.Add('                  A.OTH_NTAX                                                          ');
               Sql.Add('                )                /*총급여액*/                        CHONG_PY,        ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.NOW_PY_SUM ,0) +                                  ');
               Sql.Add('                           ISNULL(A.NOW_B_SUM  ,0) +                                  ');
               Sql.Add('                           ISNULL(A.PRE_PY_SUM ,0) +                                  ');
               Sql.Add('                           ISNULL(A.PRE_B_SUM  ,0) +                                  ');
               Sql.Add('                           ISNULL(A.PRE_PY_SUM1,0) +                                  ');
               Sql.Add('                           ISNULL(A.PRE_B_SUM2 ,0) +                                  ');
               Sql.Add('                           ISNULL(A.OTH_NTAX   ,0)                                    ');
               Sql.Add('                ) WHEN 1 THEN 1 ELSE 0 END  )                       CHONG_PY_CNT,     ');
               Sql.Add('             SUM( A.OTH_NTAX)                /*기타비과세*/         OTH_NTAX,         ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.OTH_NTAX,0)) WHEN 1 THEN 1 ELSE 0 END)       OTH_NTAX_CNT, ');
               Sql.Add('             SUM( A.NOW_PY_SUM  +                                                   ');
               Sql.Add('                  A.NOW_B_SUM   +                                                   ');
               Sql.Add('                  A.PRE_PY_SUM  +                                                   ');
               Sql.Add('                  A.PRE_B_SUM   +                                                   ');
               Sql.Add('                  A.PRE_PY_SUM1 +                                                   ');
               Sql.Add('                  A.PRE_B_SUM2                                                      ');
               Sql.Add('                )                /*지급액*/                          JIGUB_PY,      ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.NOW_PY_SUM ,0) +                                ');
               Sql.Add('                           ISNULL(A.NOW_B_SUM  ,0) +                                ');
               Sql.Add('                           ISNULL(A.PRE_PY_SUM ,0) +                                ');
               Sql.Add('                           ISNULL(A.PRE_B_SUM  ,0) +                                ');
               Sql.Add('                           ISNULL(A.PRE_PY_SUM1,0) +                                ');
               Sql.Add('                           ISNULL(A.PRE_B_SUM2 ,0)                                  ');
               Sql.Add('                ) WHEN 1 THEN 1 ELSE 0 END  )                       JIGUB_PY_CNT,   ');
               Sql.Add('             SUM( CASE  ISNULL(A.COMPUT_TAX,0 ) WHEN 0 THEN                         ');
               Sql.Add('                    (CASE ISNULL(A.NOW_JITAX,0 ) WHEN 0 THEN                        ');
               Sql.Add('                      (CASE ISNULL(A.PRE_JITAX,0 ) WHEN 0 THEN                      ');
               Sql.Add('                             (CASE ISNULL(A.GAP_JITAX,0 ) WHEN 0 THEN 0 ELSE        ');
               Sql.Add('                                ( A.NOW_PY_SUM  +                     ');
               Sql.Add('                                  A.NOW_B_SUM   +                     ');
               Sql.Add('                                  A.PRE_PY_SUM  +                     ');
               Sql.Add('                                  A.PRE_B_SUM   +                     ');
               Sql.Add('                                  A.PRE_PY_SUM1 +                     ');
               Sql.Add('                                  A.PRE_B_SUM2  ) END) ELSE           ');
               Sql.Add('                              ( A.NOW_PY_SUM  +                       ');
               Sql.Add('                                A.NOW_B_SUM   +                       ');
               Sql.Add('                                A.PRE_PY_SUM  +                       ');
               Sql.Add('                                A.PRE_B_SUM   +                       ');
               Sql.Add('                                A.PRE_PY_SUM1 +                       ');
               Sql.Add('                                A.PRE_B_SUM2  ) END) ELSE             ');
               Sql.Add('                            ( A.NOW_PY_SUM  +                         ');
               Sql.Add('                              A.NOW_B_SUM   +                         ');
               Sql.Add('                              A.PRE_PY_SUM  +                         ');
               Sql.Add('                              A.PRE_B_SUM   +                         ');
               Sql.Add('                              A.PRE_PY_SUM1 +                         ');
               Sql.Add('                              A.PRE_B_SUM2  ) END ) ELSE              ');
               Sql.Add('                          ( A.NOW_PY_SUM  +                           ');
               Sql.Add('                            A.NOW_B_SUM   +                           ');
               Sql.Add('                            A.PRE_PY_SUM  +                           ');
               Sql.Add('                            A.PRE_B_SUM   +                           ');
               Sql.Add('                            A.PRE_PY_SUM1 +                           ');
               Sql.Add('                            A.PRE_B_SUM2  ) END                       ');
               Sql.Add('                )                            /*원천징수액*/          WONCHUN_MN,  ');
               Sql.Add('             SUM( CASE ISNULL(A.COMPUT_TAX ,0 ) WHEN 0 THEN                       ');
               Sql.Add('                    (CASE ISNULL(A.NOW_JITAX,0 ) WHEN 0 THEN                      ');
               Sql.Add('                       (CASE ISNULL(A.PRE_JITAX,0 ) WHEN 0 THEN                   ');
               Sql.Add('                         (CASE ISNULL(A.GAP_JITAX,0 ) WHEN 0 THEN 0 ELSE 1 END) ELSE ');
               Sql.Add('                       1 END) ELSE                                                   ');
               Sql.Add('                     1 END ) ELSE                                                    ');
               Sql.Add('                  1  END )                                           WONCHUN_MN_CNT, ');
               Sql.Add('             SUM( A.TAXST_MN )              /*과세표준금액*/         TAXST_MN,       ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.TAXST_MN,    0)) WHEN 1 THEN 1 ELSE 0 END)          TAXST_MN_CNT,  ');
               Sql.Add('             SUM( A.COMPUT_TAX )            /*산출세액*/             COMPUT_TAX,                       ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.COMPUT_TAX,  0)) WHEN 1 THEN 1 ELSE 0 END)          COMPUT_TAX_CNT,');
               Sql.Add('             SUM( A.TAX_D_SUM )             /*세액공제-계*/          TAX_D_SUM,                        ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.TAX_D_SUM,   0)) WHEN 1 THEN 1 ELSE 0 END)          TAX_D_SUM_CNT, ');
               Sql.Add('             SUM( A.INCM_DCSN )             /*결정소득세*/           INCM_DCSN,                        ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.INCM_DCSN,   0)) WHEN 1 THEN 1 ELSE 0 END)          INCM_DCSN_CNT, ');
               Sql.Add('             SUM( A.DC_R_TAX )              /*결정주민세*/           DC_R_TAX,                         ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.DC_R_TAX,    0)) WHEN 1 THEN 1 ELSE 0 END)          DC_R_TAX_CNT,  ');
               Sql.Add('             SUM( A.NOW_JITAX + A.PRE_JITAX )  /*기납부소득세*/      GINAPBU_SO,                       ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.NOW_JITAX,0) +                                                     ');
               Sql.Add('                             ISNULL(A.PRE_JITAX,0) ) WHEN 1 THEN 1 ELSE 0 END)          GINAPBU_SO_CNT, ');
               Sql.Add('             SUM( A.NOW_JRTAX + A.PRE_JRTAX )  /*기납부주민세*/      GINAPBU_JU,                        ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.NOW_JRTAX,0) +                                                      ');
               Sql.Add('                             ISNULL(A.PRE_JRTAX,0) ) WHEN 1 THEN 1 ELSE 0 END)          GINAPBU_JU_CNT, ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.GAP_JITAX,0)) WHEN 1 THEN A.GAP_JITAX ELSE 0 END )  ');
               Sql.Add('                                            /*징수소득세*/           JING_JITAX,                        ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.GAP_JITAX,0)) WHEN 1 THEN 1 ELSE 0 END)             JING_JITAX_CNT, ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.GAP_JRTAX,0)) WHEN 1 THEN A.GAP_JRTAX ELSE 0 END )                                   ');
               Sql.Add('                                            /*징수주민세*/           JING_JRTAX,                        ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.GAP_JRTAX,0)) WHEN 1 THEN 1 ELSE 0 END)             JING_JRTAX_CNT, ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.GAP_JITAX,0)) WHEN 1 THEN 0 ELSE A.GAP_JITAX END )                  ');
               Sql.Add('                                            /*환급소득세*/           WHAN_JITAX,                        ');
               Sql.Add('             SUM(CASE SUBSTRING(CONVERT(CHAR, ISNULL(A.GAP_JITAX,0)),1,1) WHEN ''-'' THEN 1 ELSE 0 END)  WHAN_JITAX_CNT, ');
               Sql.Add('             SUM(CASE SIGN(ISNULL(A.GAP_JRTAX,0)) WHEN 1 THEN 0 ELSE A.GAP_JRTAX END )                   ');
               Sql.Add('                                            /*환급주민세*/           WHAN_JRTAX,                         ');
               Sql.Add('             SUM(CASE SUBSTRING(CONVERT(CHAR, ISNULL(A.GAP_JRTAX,0)),1,1) WHEN ''-'' THEN 1 ELSE 0 END)  WHAN_JRTAX_CNT, ');
               Sql.Add('             SUM( A.GAP_JITAX )             /*차감소득세*/           GAP_JITAX,                          ');
               Sql.Add('             SUM(CASE ISNULL(A.GAP_JITAX,0) WHEN 0 THEN 0 ELSE 1 END)                   GAP_JITAX_CNT,   ');
               Sql.Add('             SUM( A.GAP_JRTAX )             /*차감주민세*/           GAP_JRTAX,                          ');
               Sql.Add('             SUM(CASE ISNULL(A.GAP_JRTAX,0) WHEN 0 THEN 0 ELSE 1 END)                   GAP_JRTAX_CNT,   ');
               Sql.Add('             MAX(B.NM)							               NM   ');
               Sql.Add('   FROM GBYRADJT A,                                        ');
               Sql.Add('  	(/*개인번호가 제일 빠른사람의 성명*/                 ');
               Sql.Add('  	  SELECT  NM FROM  GBYRADJT A,                       ');
               Sql.Add('  	  	(/*개인번호가 제일 빠른사람*/                   ');
               Sql.Add('  	  	  SELECT MIN(ID)  ID  FROM GBYRADJT             ');
               Sql.Add('  		  WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' ) B      ');
               Sql.Add('  	 WHERE A.ID = B.ID) B                                                ');
               Sql.Add('  WHERE A.ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%''                   ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('    AND A.JOBTYPE1_CD = ISNULL( ' + '''' + Trim(JOBTYPE1_CD) + ''', A.JOBTYPE1_CD )  ');
               //Sql.Add('  GROUP BY ' + '''' + Trim(ADJMT_DT) + ''' ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;



procedure TGB5420S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
