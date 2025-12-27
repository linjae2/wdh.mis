//------------------------------------------------------------------------------
// 프로그램명 : 교육연구부 채용정보출력(GA7010S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, Spin, Db, DBClient, ComCtrls, ADODB;

type
  TGA7010S = class(TForm)
    rg_1: TRadioGroup;
    gbbx_1: TGroupBox;
    Panel5: TPanel;
    Panel1: TPanel;
    Label13: TLabel;
    sped_Year: TSpinEdit;
    DS7200: TDataSource;
    DS7570: TDataSource;
    DS7560: TDataSource;
    DS7530: TDataSource;
    DS7520: TDataSource;
    DS7510: TDataSource;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet7200R: TADOQuery;
    CDSet7200RYR: TStringField;
    CDSet7200REXMNO: TStringField;
    CDSet7200RPY_YN: TStringField;
    CDSet7200RSDEPT_CLS: TStringField;
    CDSet7200RSUB_RESID: TStringField;
    CDSet7200RNM: TStringField;
    CDSet7200RSSN: TStringField;
    CDSet7200RSEX_CLS: TStringField;
    CDSet7200RSCHOOL_CD: TStringField;
    CDSet7200RGSCHOOL_NM: TStringField;
    CDSet7200RDOC_LIC_DTE: TStringField;
    CDSet7200RMIL_DIS_DTE: TStringField;
    CDSet7200RAPPOINT_DTE: TStringField;
    CDSet7200RBONYN: TStringField;
    CDSet7200RASSESS_RSLT: TStringField;
    CDSet7200RLu_DEPT_CD: TStringField;
    CDSet7570R: TADOQuery;
    CDSet7570RCa_MIL_CLS: TStringField;
    CDSet7570RCa_MIL_CLS2: TStringField;
    CDSet7560R: TADOQuery;
    CDSet7570RADDPTS2: TBCDField;
    CDSet7570RADDR2: TStringField;
    CDSet7570RADDR: TStringField;
    CDSet7570RHPHONE_NO: TStringField;
    CDSet7570RPAGER_NO: TStringField;
    CDSet7570RYR: TStringField;
    CDSet7570REXMNO: TStringField;
    CDSet7570RNM: TStringField;
    CDSet7570RSSN: TStringField;
    CDSet7570RSCHOOL: TStringField;
    CDSet7570RGRAD_YR: TStringField;
    CDSet7570RMED_CLG_RSLT: TBCDField;
    CDSet7570RCONV_PTS: TBCDField;
    CDSet7570RNT_PTS: TBCDField;
    CDSet7570RNT_CONV: TBCDField;
    CDSet7570RREAL_PTS: TBCDField;
    CDSet7570RINTV_RSLT: TBCDField;
    CDSet7570RADDPTS: TBCDField;
    CDSet7570RT_PT: TBCDField;
    CDSet7570RMIL_CLS: TStringField;
    CDSet7570RRKNG_GRP: TBCDField;
    CDSet7570RRKNG_TOTAL: TBCDField;
    CDSet7570RASSESS_RSLT: TStringField;
    CDSet7530R: TADOQuery;
    CDSet7530RDEPT_CD: TStringField;
    CDSet7530RLu_DEPT_CD: TStringField;
    CDSet7530RCa_DIV: TIntegerField;
    CDSet7560RCNT0: TBCDField;
    CDSet7560RCNT1: TIntegerField;
    CDSet7560RCNT2: TIntegerField;
    CDSet7560RCNT3: TIntegerField;
    CDSet7560RCNT4: TIntegerField;
    CDSet7560RCNT5: TIntegerField;
    CDSet7560RCNT6: TIntegerField;
    CDSet7560RTOTAL: TIntegerField;
    CDSet7530RCNT: TBCDField;
    CDSet7530RCNT2: TIntegerField;
    CDSet7530RCNT3: TIntegerField;
    CDSet7530RCNT4: TBCDField;
    CDSet7530RCNT5: TIntegerField;
    CDSet7530RCNT6: TIntegerField;
    CDSet7530RCNT7: TBCDField;
    CDSet7530RCNT8: TIntegerField;
    CDSet7530RCNT9: TIntegerField;
    CDSet7520R: TADOQuery;
    CDSet7520RDEPT_CD: TStringField;
    CDSet7520RLu_DEPT_CD: TStringField;
    CDSet7510R: TADOQuery;
    CDSet7510RLu_DEPT_CD: TStringField;
    CDSet7510RGRAD_YR: TStringField;
    CDSet7510RADDR2: TStringField;
    CDSet7510RADDR: TStringField;
    CDSet7510RHPHONE_NO: TStringField;
    CDSet7510RPAGER_NO: TStringField;
    CDSet7510RYR: TStringField;
    CDSet7510REXMNO: TStringField;
    CDSet7510RSDEPT_CLS: TStringField;
    CDSet7510RNM: TStringField;
    CDSet7510RSSN: TStringField;
    CDSet7510RSCHOOL: TStringField;
    CDSet7510RMED_CLG_RSLT: TFloatField;
    CDSet7510RCONV_PTS: TFloatField;
    CDSet7510RINTERN_RSLT: TFloatField;
    CDSet7510RSUBTPTS: TFloatField;
    CDSet7510RINTERN_CONV_PTS: TFloatField;
    CDSet7510REXM_PTS: TFloatField;
    CDSet7510RDOC_ADDPTS: TFloatField;
    CDSet7510RINTV_RSLT: TFloatField;
    CDSet7510RREAL_PTS: TFloatField;
    CDSet7510RT_PT: TFloatField;
    CDSet7510RMIL_CLS: TStringField;
    CDSet7510RSDEPT_RKNG: TIntegerField;
    CDSet7510RTOTAL_RKNG: TIntegerField;
    CDSet7510RINTERN_HOSPI: TStringField;
    CDSet7510RAPPLY2: TStringField;
    CDSet7510RASSESS_RSLT: TStringField;
    CDSet7520RCNT1: TBCDField;
    CDSet7520RCNT2: TIntegerField;
    CDSet7520RCNT3: TBCDField;
    CDSet7520RCNT4: TIntegerField;
    CDSet7520RCNT5: TBCDField;
    CDSet7520RCNT6: TIntegerField;
    CDSet7520RCNT7: TIntegerField;
    CDSet7520RCNT8: TIntegerField;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    bbt_Preview: TBitBtn;
    StatusBar1: TStatusBar;
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet7570RCalcFields(DataSet: TDataSet);
    procedure CDSet7530RCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7010S: TGA7010S;

implementation

uses
    GADMCOT,
    GA7200B,
    GA7570B,
    GA7560B,
    GA7530B,
    GA7510B,
    GA7520B
    ;

{$R *.DFM}

procedure TGA7010S.bbt_PreviewClick(Sender: TObject);
var
  s_Date, sString : String;
begin
  if rg_1.ItemIndex = -1 then
  begin
     ShowMessage('출력물을 선택하십시요.');
     Exit;
  end;

  try
    Screen.Cursor := crHourGlass ;//모래시계시작

    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;

    case rg_1.ItemIndex of
    0 :  //전임의사 재직현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAFELLOT7190					|
          //	Description	: 전임의응시자테이블을 조회한다.			|
          //	Relational Table: GAFELLOT						|
          //--------------------------------------------------------------------
          CDSet7200R.Close;
          CDSet7200R.SQL.Clear;

          sString := ' SELECT '
                    +'    YR,	        '      //*Y*/	/*년도*/
                    +'    EXMNO,	    '      //*Y*/	/*수험번호*/
                    +'    PY_YN,		  '      //*유급무급구분*/
                    +'    SDEPT_CLS,	'      //*과구분*/
                    +'    SUB_RESID,	'      //*세부전공*/
                    +'    NM,		      '      //*성명*/
                    +'    SEX_CLS,	  '      //*성별*/
                    +'    SSN,		    '      //*주민등록번호*/
                    +'    SCHOOL_CD,	'      //*출신교코드*/
                    +'    GSCHOOL_NM,	'      //*대학원명*/
                    +'    DOC_LIC_DTE,'      //*전문의자격취득일*/
                    +'    MIL_DIS_DTE,'      //*전역일자*/
                    +'    APPOINT_DTE,'      //*임용일자*/
                    +'    BONYN,		  '      //*본원전임의경력*//*사정결과*/
                    +'    ASSESS_RSLT '
                    +' FROM GAFELLOT  '
                    +' WHERE YR = ''' + sped_Year.Text + ''' ';

          CDSet7200R.SQL.Text := sString;
          CDSet7200R.Open;

          if CDSet7200R.IsEmpty then
          begin
             pl_Wait2.Visible := False;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;
          GA7200R := TGA7200R.create(Application);
          GA7200R.QuickRep1.PreviewInitialState := wsMaximized;

          GA7200R.QRLabel1.Caption :=  sped_Year.Text+'년도 전임의사 재직현황';
          GA7200R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          Screen.Cursor := crDefault ;//모래시계끝
          GA7200R.QuickRep1.preview;
          GA7200R.Close;
       end;
    1 :  //인턴합격자 명단
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAINAPPT7100					|
          //	Description	: 인턴응시자테이블을 조회한다.				|
          //	Relational Table: GAINAPPT						|
          //--------------------------------------------------------------------
          CDSet7570R.Close;
          CDSet7570R.SQL.Clear;

          sString := ' SELECT '
                    +'    ADDPTS2,   '
                    +'    ADDR2,     '
                    +'    ADDR,      '
                    +'    HPHONE_NO, '
                    +'    PAGER_NO,  '
                    +'    YR,	       '                //*Y*/	/*년도*/
                    +'    EXMNO,	   '                //*Y*/	/*수험번호*/
                    +'    NM,		     '                //*성명*/
                    +'    SSN,		   '                //*주민등록번호*/
                    +'    SCHOOL,		 '                //*출신교코드*/
                    +'    GRAD_YR,   '
                    +'    ISNULL(MED_CLG_RSLT, 0)	MED_CLG_RSLT, '
                    +'    ISNULL(CONV_PTS, 0)	    CONV_PTS,     '
                    +'    ISNULL(NT_PTS, 0)	      NT_PTS,       '
                    +'    ISNULL(NT_CONV, 0)	    NT_CONV,      '
                    +'    ISNULL(REAL_PTS, 0)	    REAL_PTS,     '
                    +'    ISNULL(INTV_RSLT, 0)    INTV_RSLT,    '
                    +'    ISNULL(ADDPTS, 0)	      ADDPTS,       '
                    +'    ISNULL(T_PT, 0)	        T_PT,         '
                    +'    MIL_CLS,                              '
                    +'    ISNULL(RKNG_GRP,0)	  RKNG_GRP,       '
                    +'    ISNULL(RKNG_TOTAL, 0) RKNG_TOTAL,     '
                    +'    ASSESS_RSLT                           '
                    +' FROM GAINAPPT '
                    +' WHERE YR = ''' + sped_Year.Text + ''' ';

          CDSet7570R.SQL.Text := sString;
          CDSet7570R.Open;

          if CDSet7570R.IsEmpty then
          begin
             pl_Wait2.Visible := False;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;
          GA7570R := TGA7570R.create(Application);
          GA7570R.QuickRep1.PreviewInitialState := wsMaximized;

          GA7570R.QRLabel1.Caption :=  sped_Year.Text+'년도 인턴 합격자 명단';
          GA7570R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          //특근기간을 찍는다.                        Copy(Text,1,SelStart-1)
          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ; //모래시계끝
            GA7570R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA7570R.QuickRep1.Print;

          GA7570R.Free;
       end;
    2 :  //전공의(인턴)지원 및 합격현황
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAINRTPT7560					|
          //	Description	: 인턴성적배치테이블을 조회한다. (성적)			|
          //	Relational Table: GAINRTPT						|
          //--------------------------------------------------------------------
          CDSet7560R.Close;
          CDSet7560R.SQL.Clear;

          sString := ' SELECT '
                    +'    ISNULL(G.CNT0, 0)  CNT0, '
                    +'    ISNULL(A.CNT1, 0)  CNT1, '
                    +'    ISNULL(B.CNT2, 0)  CNT2, '
                    +'    ISNULL(C.CNT3, 0)  CNT3, '
                    +'    ISNULL(D.CNT4, 0)  CNT4, '
                    +'    ISNULL(E.CNT5, 0)  CNT5, '
                    +'    ISNULL(F.CNT6, 0)  CNT6, '
                    +'    ISNULL(A.CNT1+B.CNT2+C.CNT3+D.CNT4+E.CNT5+F.CNT6, 0)  TOTAL '
                    +' FROM '
                    +' (SELECT COUNT(EXMNO) CNT1 FROM GAINAPPT  WHERE MIL_CLS = ''군'' AND YR = ''' + sped_Year.Text + ''') A, '
                    +' (SELECT COUNT(EXMNO) CNT2 FROM GAINAPPT  WHERE MIL_CLS = ''비'' AND YR = ''' + sped_Year.Text + ''') B, '
                    +' (SELECT COUNT(EXMNO) CNT3 FROM GAINAPPT  WHERE ASSESS_RSLT = ''Y'' AND MIL_CLS = ''군'' AND YR = ''' + sped_Year.Text + ''') C, '
                    +' (SELECT COUNT(EXMNO) CNT4 FROM GAINAPPT  WHERE ASSESS_RSLT = ''Y'' AND MIL_CLS = ''비'' AND YR = ''' + sped_Year.Text + ''') D, '
                    +' (SELECT COUNT(EXMNO) CNT5 FROM GAINAPPT  WHERE ASSESS_RSLT = ''N'' AND MIL_CLS = ''군'' AND YR = ''' + sped_Year.Text + ''') E, '
                    +' (SELECT COUNT(EXMNO) CNT6 FROM GAINAPPT  WHERE ASSESS_RSLT = ''N'' AND MIL_CLS = ''비'' AND YR = ''' + sped_Year.Text + ''') F, '
                    +' (SELECT ISNULL((GUNBO+BGUNBO), 0) CNT0 FROM GARESAGT WHERE YR = ''' + sped_Year.Text + ''' AND DEPT_CD = ''RTO'') G';

          CDSet7560R.SQL.Text := sString;
          CDSet7560R.Open;

          if CDSet7560R.IsEmpty then
          begin
              pl_Wait2.Visible := False;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;
          GA7560R := TGA7560R.create(Application);
          GA7560R.QuickRep1.PreviewInitialState := wsMaximized;

          GA7560R.QRLabel1.Caption :=  sped_Year.Text+'년도 전공의(인턴)지원 및 합격현황';
          GA7560R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;//모래시계끝
            GA7560R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA7560R.QuickRep1.Print;

          GA7560R.Free;
       end;
    3 :  //전공의(레지던트) 지원 및 합격현황(과별통계)
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GARESAPT7530:					|
          //	Description	: 전공의지원 및 합격현황(과별통계)을 조회한다.		|
          //	Relational Table: GARESAGT						|
          //--------------------------------------------------------------------
          CDSet7530R.Close;
          CDSet7530R.SQL.Clear;

          sString := ' SELECT '
                    +'    A.DEPT_CD				      DEPT_CD,  '
                    +'    ISNULL(B.CNT,  0) 				CNT,  '
                    +'    ISNULL(C.CNT2, 0) 				CNT2, '
                    +'    ISNULL(D.CNT2, 0) 				CNT3, '
                    +'    ISNULL(B.CNT1, 0) 				CNT4, '
                    +'    ISNULL(E.CNT2, 0) 				CNT5, '
                    +'    ISNULL(F.CNT2, 0) 				CNT6, '
                    +'    ISNULL((ISNULL(B.CNT, 0)+ISNULL(B.CNT1, 0)),0) CNT7, '
                    +'    ISNULL((ISNULL(C.CNT2,0)+ISNULL(E.CNT2, 0)),0) CNT8, '
                    +'    ISNULL((ISNULL(D.CNT2,0)+ISNULL(F.CNT2,0)),0)  CNT9  '
                    +' FROM '
                    +' ( '
                    +' SELECT DISTINCT SDEPT_CLS DEPT_CD FROM GARESAPT WHERE YR = ''' + sped_Year.Text + ''' '
                    +' UNION '
                    +' SELECT DEPT_CD FROM GARESAGT WHERE YR = ''' + sped_Year.Text + ''' '
                    +' ) A,  '
                    +' (SELECT DEPT_CD, GUNBO CNT, BGUNBO CNT1 FROM GARESAGT WHERE YR = ''' + sped_Year.Text + ''' '
                    +' ) B,  '
                    +' (SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''군'' GROUP BY SDEPT_CLS '
                    +' ) C,  '
                    +' (SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''군'' AND ASSESS_RSLT = ''Y'' GROUP BY SDEPT_CLS '
                    +' ) D,  '
                    +' (SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''비'' GROUP BY SDEPT_CLS '
                    +' ) E,  '
                    +' (SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''비'' AND ASSESS_RSLT = ''Y'' GROUP BY SDEPT_CLS '
                    +' ) F,  '
                    +' CCDEPART G '
                    +' WHERE A.DEPT_CD *= B.DEPT_CD '
                    +' AND	  A.DEPT_CD *= C.DEPT_CD '
                    +' AND	  A.DEPT_CD *= D.DEPT_CD '
                    +' AND	  A.DEPT_CD *= E.DEPT_CD '
                    +' AND	  A.DEPT_CD *= F.DEPT_CD '
                    +' AND	  A.DEPT_CD *= G.DEPT_CD '
                    +' ORDER BY G.SERIALNO';

          CDSet7530R.SQL.Text := sString;
          CDSet7530R.Open;

          if CDSet7530R.IsEmpty then
          begin
             pl_Wait2.Visible := False;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;

          //보고서 create
          GA7530R := TGA7530R.create(Application);
          GA7530R.QuickRep1.PreviewInitialState := wsMaximized;
          GA7530R.QRLabel1.Caption :=  sped_Year.Text+'년도 전공의(레지던트)지원 및 합격현황';
          GA7530R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;//모래시계끝
            GA7530R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA7530R.QuickRep1.Print;

          GA7530R.Free;
       end;
    4 :  //전공의 지원현황(과별통계)
       begin
          //------------------------------------------------------------------------------+
          //	RPC Name	: gaa_sel_GARESAPT7520:					|
          //	Description	: 전공의지원(과별통계)을 조회한다.			|
          //	Relational Table: GARESAGT						|
          //------------------------------------------------------------------------------+
          CDSet7520R.Close;
          CDSet7520R.SQL.Clear;
          sString := ' SELECT '
                    +'    A.DEPT_CD		       DEPT_CD, '
                    +'    ISNULL(B.CNT, 0) 		  CNT1, '
                    +'    ISNULL(C.CNT2,0) 		  CNT2, '
                    +'    ISNULL(B.CNT1,0) 		  CNT3, '
                    +'    ISNULL(D.CNT2,0) 		  CNT4, '
                    +'    ISNULL((B.CNT+B.CNT1),0)  CNT5, '
                    +'    ISNULL((C.CNT2+D.CNT2),0) CNT6, '
                    +'    ISNULL(E.CNT2,0) 		  CNT7, '
                    +'    ISNULL(F.CNT2,0) 		  CNT8  '
                    +' FROM '
                    +' (  '
                    +' SELECT DISTINCT SDEPT_CLS DEPT_CD FROM GARESAPT WHERE YR = ''' + sped_Year.Text + ''' '
                    +' UNION '
                    +' SELECT DEPT_CD FROM GARESAGT WHERE YR = ''' + sped_Year.Text + ''' '
                    +' UNION '
                    +' SELECT APPLY2 FROM GARESAPT WHERE YR = ''' + sped_Year.Text + ''' AND APPLY2 IS NOT NULL '
                    +' ) A,  '
                    +' (SELECT DEPT_CD, GUNBO CNT, BGUNBO CNT1 FROM GARESAGT WHERE YR = ''' + sped_Year.Text + ''' '
                    +' ) B,  '
                    +' (SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''군'' GROUP BY SDEPT_CLS '
                    +' ) C,  '
                    +' (SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''비'' GROUP BY SDEPT_CLS '
                    +' ) D,  '
                    +' (SELECT APPLY2 DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''군'' GROUP BY APPLY2 '
                    +' ) E,  '
                    +' (SELECT APPLY2 DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ''' + sped_Year.Text + ''' AND MIL_CLS = ''비'' GROUP BY APPLY2 '
                    +' ) F,  '
                    +' CCDEPART G '
                    +' WHERE A.DEPT_CD =* B.DEPT_CD '
                    +' AND	  A.DEPT_CD =* C.DEPT_CD '
                    +' AND	  A.DEPT_CD =* D.DEPT_CD '
                    +' AND	  A.DEPT_CD =* E.DEPT_CD '
                    +' AND	  A.DEPT_CD =* F.DEPT_CD '
                    +' AND	  A.DEPT_CD =* G.DEPT_CD '
                    +' ORDER BY G.SERIALNO';

          CDSet7520R.SQL.Text := sString;
          CDSet7520R.Open;

          if CDSet7520R.IsEmpty then
          begin
             pl_Wait2.Visible := False;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;

          //보고서 create
          GA7520R := TGA7520R.create(Application);
          GA7520R.QuickRep1.PreviewInitialState := wsMaximized;
          GA7520R.QRLabel1.Caption :=  sped_Year.Text+'년도 전공의 지원현황 (과별통계)';
          GA7520R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;//모래시계끝
            GA7520R.QuickRep1.preview;
          end  
          else if (Sender as TBitBtn).Tag = 2 then
            GA7520R.QuickRep1.Print;

          GA7520R.Free;
       end;
    5 :  //전공의 지원현황
       begin
          Screen.Cursor := crHourGlass ;//모래시계시작
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GARESAPT7150					|
          //	Description	: 레지던트응시자테이블을 조회한다.			|
          //	Relational Table: GARESAPT						|
          //--------------------------------------------------------------------
          CDSet7510R.Close;
          CDSet7510R.SQL.Clear;
          sString := ' SELECT '
                    +'    GRAD_YR,   '
                    +'    ADDR2,     '
                    +'    ADDR,      '
                    +'    HPHONE_NO, '
                    +'    PAGER_NO,  '
                    +'    YR,        '
                    +'    EXMNO,     '
                    +'    SDEPT_CLS, '
                    +'    NM,        '
                    +'    SSN,       '
                    +'    SCHOOL,    '
                    +'    ISNULL(MED_CLG_RSLT,0) MED_CLG_RSLT, '
                    +'    ISNULL(CONV_PTS,0)	   CONV_PTS,     '
                    +'    ISNULL(INTERN_RSLT,0)	 INTERN_RSLT,  '
                    +'    ISNULL(SUBTPTS,0)	     SUBTPTS,      '
                    +'    ISNULL(INTERN_CONV_PTS,0) INTERN_CONV_PTS, '
                    +'    ISNULL(EXM_PTS,0)	     EXM_PTS,      '
                    +'    ISNULL(DOC_ADDPTS,0)	 DOC_ADDPTS,   '
                    +'    ISNULL(INTV_RSLT,0)	   INTV_RSLT,    '
                    +'    ISNULL(REAL_PTS,0)	   REAL_PTS,     '
                    +'    ISNULL(T_PT,0)	       T_PT,         '
                    +'    MIL_CLS,                             '
                    +'    ISNULL(SDEPT_RKNG,0)	SDEPT_RKNG,    '
                    +'    ISNULL(TOTAL_RKNG,0)	TOTAL_RKNG,    '
                    +'    INTERN_HOSPI,                        '
                    +'    APPLY2,                              '
                    +'    ASSESS_RSLT                          '
                    +' FROM GARESAPT '
                    +' WHERE YR = ''' + sped_Year.Text + ''' ';

          CDSet7510R.SQL.Text := sString;
          CDSet7510R.Open;

          if CDSet7510R.IsEmpty then
          begin
             pl_Wait2.Visible := False;
             ShowMessage('자료가 없습니다.');
             Exit;
          end;

          //보고서 create
          GA7510R := TGA7510R.create(Application);
          GA7510R.QuickRep1.PreviewInitialState := wsMaximized;
          GA7510R.QRLabel1.Caption :=  sped_Year.Text+'년도 전공의 지원현황';
          GA7510R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                              +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;//모래시계끝
            GA7510R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA7510R.QuickRep1.Print;

          GA7510R.Free;
       end;

    end;
  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA7010S.FormCreate(Sender: TObject);
begin
  with GADMCOS do
  begin
    if CDSet_Sysdate.Active = False then
      CDSet_Sysdate.Active := True;

    CDSet099.Active := True;
    CDSet009.Active := True;

    sped_Year.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
  end;
end;

procedure TGA7010S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA7010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7010S := nil;
   Action := caFree;
end;

procedure TGA7010S.CDSet7570RCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('MIL_CLS').AsString = '군' then
    DataSet.FieldByName('Ca_MIL_CLS').AsString := '○'
  else if DataSet.FieldByName('MIL_CLS').AsString = '비' then
    DataSet.FieldByName('Ca_MIL_CLS2').AsString := '○'
  else
  begin
    DataSet.FieldByName('Ca_MIL_CLS').AsString := '';
    DataSet.FieldByName('Ca_MIL_CLS2').AsString := '';
  end;

end;

procedure TGA7010S.CDSet7530RCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CNT7').AsInteger-DataSet.FieldByName('CNT9').AsInteger > 0 then
    DataSet.FieldByName('Ca_DIV').AsInteger := DataSet.FieldByName('CNT7').AsInteger-DataSet.FieldByName('CNT9').AsInteger;
end;

end.
