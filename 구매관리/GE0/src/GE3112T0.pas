{==============================================================================
   화일이름 : GE3112T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 구매관리 계약통지서 조회/출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3112T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   Buttons,
   ExtCtrls,
   ComCtrls,
   Spin,
   Grids,
   DBGrids,
   DBCtrls,
   Db,
   NumEdit,
   DBSumLst,
   QuickRpt,
   ADODB;

type
   TGE3112S0 = class(TForm)
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbtPrint: TBitBtn;
      bbtPreview: TBitBtn;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      DS1: TDataSource;
      Panel2: TPanel;
      dbgd1: TDBGrid;
      Panel3: TPanel;
      Label2: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label1: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      DBText1: TDBText;
      DBText2: TDBText;
      DBText3: TDBText;
      DBText4: TDBText;
      DBText6: TDBText;
      DBText8: TDBText;
      DBText9: TDBText;
      Label3: TLabel;
      bbtFind: TBitBtn;
      stCurrency: TStaticText;
      rg4: TRadioGroup;
      DBLookupComboBox1: TDBLookupComboBox;
      Label12: TLabel;
      bbtPrint1: TBitBtn;
      bbtPreview1: TBitBtn;
      stxPrc_Sum: TStaticText;
      Label18: TLabel;
      DBSumList1: TDBSumList;
      combx_Curunt: TComboBox;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDS_AcptDte: TADOQuery;
      CDS_AcptDte1: TADOQuery;
      CDSet1CONT_NO: TStringField;
      CDSet1REQ_DEPT_CD: TStringField;
      CDSet1CNSLT_NO: TStringField;
      CDSet1CONT_DTE: TStringField;
      CDSet1CONT_YEAR: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1CONT_WAY_CD: TStringField;
      CDSet1CONT_SDTE: TStringField;
      CDSet1CONT_EDTE: TStringField;
      CDSet1CUR_UNT: TStringField;
      CDSet1CONT_MONY: TBCDField;
      CDSet1MTR_CNT: TIntegerField;
      CDSet1EXP_NM: TStringField;
      CDSet1OCC_CD: TStringField;
      CDSet1SEND_END_CD: TStringField;
      CDSet1CONT_CLS: TStringField;
      CDSet1CHRG: TStringField;
      CDSet1ID: TStringField;
      CDSet1USER_DATE: TStringField;
      CDSet1LINE_NO: TIntegerField;
      CDSet1CNSLT_GRP_CD: TStringField;
      CDSet1ASSET_CLS: TStringField;
      CDSet1MTR_CD: TStringField;
      CDSet1MTR_SUBCD: TStringField;
      CDSet1CASE_UNT: TStringField;
      CDSet1CONV_QTY: TBCDField;
      CDSet1ACCT_CD: TStringField;
      CDSet1REQ_QTY: TBCDField;
      CDSet1QTY: TBCDField;
      CDSet1PRC: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1MAKER_CD: TStringField;
      CDSet1PUTIN_SUM_QTY: TBCDField;
      CDSet1LST_PUTIN_DTE: TStringField;
      CDSet1PUTIN_END_YN: TStringField;
      CDSet1ACPTNO: TStringField;
      CDSet1MTR_NM_KOR: TStringField;
      CDSet1SZ: TStringField;
      CDSet1UNT: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1PRESI: TStringField;
      CDSet1ADDR: TStringField;
      CDSet1PHONE1: TStringField;
      CDSet1BIZSNO: TStringField;
      CDSet1MAKER_NM: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1DEPT_NM1: TStringField;
      CDSet1CODNAME: TStringField;
      CDSet2CONT_NO: TStringField;
      CDSet2CNSLT_NO: TStringField;
      CDSet2CONT_DTE: TStringField;
      CDSet2CONT_YEAR: TStringField;
      CDSet2REQ_DEPT_CD: TStringField;
      CDSet2VENDOR_CD: TStringField;
      CDSet2CONT_SDTE: TStringField;
      CDSet2CONT_EDTE: TStringField;
      CDSet2EXT_EDTE: TStringField;
      CDSet2CUR_UNT: TStringField;
      CDSet2CONT_MONY: TBCDField;
      CDSet2MTR_CNT: TIntegerField;
      CDSet2EXP_NM: TStringField;
      CDSet2BID_NO: TStringField;
      CDSet2CHRG: TStringField;
      CDSet2ID: TStringField;
      CDSet2USER_DATE: TStringField;
      CDSet2LINE_NO: TIntegerField;
      CDSet2CONT_WAY_CD: TStringField;
      CDSet2CNSLT_GRP_CD: TStringField;
      CDSet2ASSET_CLS: TStringField;
      CDSet2MTR_CD: TStringField;
      CDSet2MTR_SUBCD: TStringField;
      CDSet2CASE_UNT: TStringField;
      CDSet2CONV_QTY: TBCDField;
      CDSet2ACCT_CD: TStringField;
      CDSet2REQ_QTY: TBCDField;
      CDSet2QTY: TBCDField;
      CDSet2PRC: TBCDField;
      CDSet2MONY: TBCDField;
      CDSet2MAKER_CD: TStringField;
      CDSet2BUY_REQ_NO: TStringField;
      CDSet2MTR_NM_KOR: TStringField;
      CDSet2SZ: TStringField;
      CDSet2UNT: TStringField;
      CDSet2VENDOR_NM: TStringField;
      CDSet2PRESI: TStringField;
      CDSet2ADDR: TStringField;
      CDSet2PHONE1: TStringField;
      CDSet2BIZSNO: TStringField;
      CDSet2MAKER_NM: TStringField;
      CDSet2DEPT_NM: TStringField;
      CDSet2DEPT_NM1: TStringField;
      CDSet2CODNAME: TStringField;
      stxType: TStaticText;
      stxDept: TEdit;
      sedYear: TSpinEdit;
      edtNum: TNumEdit;
      CDSet1DTE: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet1DEPT_CD: TStringField;
      bbt_GWApprove: TBitBtn;
    CDSet1CONT_SEND_CD: TStringField;
    CDSet1YR: TStringField;
    CDSet1SEQ: TIntegerField;
    CDSet2PRC_CONT_CLS: TStringField;
    CDSet2YR: TStringField;
    CDSet2SEQ: TIntegerField;
      procedure bbtExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtPreviewClick(Sender: TObject);
      procedure bbtFindClick(Sender: TObject);
      procedure edtNumKeyPress(Sender: TObject; var Key: Char);
      procedure FormActivate(Sender: TObject);
      procedure bbtPreview1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBSumList1SumListChanged(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      DataSet: TDataSet;
      cur_idx: Integer;
      { Public declarations }
   end;

var
   GE3112S0: TGE3112S0;

implementation

uses GE3112B0,
   DBT2,
   DBT0,
   DBT1,   
   GE3113B0,
   GeFunc,
   GEWait,
   GWFuncs;

{$R *.DFM}

procedure TGE3112S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3112S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet1.Active := False;
   CDSet2.Active := False;
   CDS_AcptDte.Active := False;

   Action := caFree;

end;

procedure TGE3112S0.bbtPreviewClick(Sender: TObject);
begin
   GE3112R0 := TGE3112R0.Create(Application);

   case rg4.ItemIndex of
      0:
         begin                                    // 일반계약 --- 접수일자를 조회 한다.
            CDS_AcptDte.Active := False;
            with CDS_AcptDte do
            begin
               //ge0_d_01.sql gec_sel_GECDCMNT_08:
               SQL.Clear;
               SQL.Text := ' Select Max(ACPT_DTE) MaxAcptDte              '
                  + '  From   GECDDETT A, GEBRCMST B               '
                  + '  Where  A.ACPTNO       = B.ACPTNO            '
                  + '  And    A.CONT_SEND_CD = :I_CONT_SEND_CD     '
                  + '  And    A.DEPT_CD      = :I_DEPT_CD          '
                  + '  And    A.YR           = :I_YR               '
                  + '  And    A.SEQ          = :I_SEQ              ';

               parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
            end;                                  // with end
            CDS_AcptDte.Active := True;

            // 접수일자 인쇄
            GE3112R0.QRL_AcptDte.Caption
               := CDS_AcptDte.FieldByName('MaxAcptDte').AsString;
            //      GE3112R0.PRC_SUM.Enabled := False;  // 단가 합계

            GE3112R0.CDSet1.SQL.Clear;
            GE3112R0.CDSet1.SQL := CDSet1.SQL;
            with GE3112R0.CDSet1 do
            begin
               parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
            end;

         end;
      1:
         begin                                    // 단가계약 --- 접수일자를 조회 한다.
            CDS_AcptDte1.Active := False;
            with CDS_AcptDte1 do
            begin
               //ge0_d_01.sql geu_sel_GEUNCNDT_04:
               SQL.Clear;
               SQL.Text := ' Select Max(ACPT_DTE) MaxAcptDte                                                      '
                  + '  From   GEUNCNDT A, GEBRCMST B                                                       '
                  + '  WHERE  B.BUY_CLS      = substring(A.BUY_REQ_NO,1 ,1)                                '
                  + '  AND    B.DEPT_CD      = rtrim(Str_replace(substring(A.BUY_REQ_NO,2 ,5),''-'','''')) '
                  + '  AND    B.YR           = substring(A.BUY_REQ_NO,7 ,4)                                '
                  + '  AND    B.SEQ          = convert(int,substring(A.BUY_REQ_NO,11,5))                   '
                  + '  AND    A.PRC_CONT_CLS = :I_PRC_CONT_CLS                                             '
                  + '  AND    A.DEPT_CD      = :I_DEPT_CD                                                  '
                  + '  AND    A.YR           = :I_YR                                                       '
                  + '  AND    A.SEQ          = :I_SEQ                                                      ';

               parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
            end;                                  // with end
            CDS_AcptDte1.Active := True;

            // 접수일자 인쇄
            GE3112R0.QRL_AcptDte.Caption
               := CDS_AcptDte1.FieldByName('MaxAcptDte').AsString;
            //      GE3112R0.PRC_SUM.Enabled := True;  // 단가 합계

            GE3112R0.CDSet1.SQL.Clear;
            GE3112R0.CDSet1.SQL := CDSet2.SQL;
            with GE3112R0.CDSet1 do
            begin
               parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
            end;

            //      GE3112R0.PRC_SUM.Caption := stxPrc_Sum.Caption;
         end;
   end;

   //부서명
   with GE3112R0.CDSet2 do
   begin
      //ge0_d_01.sql gec_sel_deptnm:
      SQL.Clear;
      SQL.Text := ' SELECT distinct                                                                                         '
         //               + '          rtrim(D.DEPT_NM)  DEPT_NM2	                                                                 '
      + '          rtrim(convert(varchar, '''')) DEPT_NM2                                                         '
         + '  FROM    GECDCMNT   A                                                                                   '
         + '         ,GECNSTDT   B                                                                                   '
         + '         ,GEBRCMST   C                                                                                   '
         + '         ,CCDEPART   D                                                                                   '
         + '  WHERE   D.DEPT_CD          = isnull(rtrim(Str_replace(substring(C.BUY_NO,2,5),''-'','''')), C.DEPT_CD) '
         + '  AND     B.CNSLT_CLS        = substring(A.CNSLT_NO,1,1)                                                 '
         + '  AND     B.DEPT_CD          = rtrim(Str_replace(substring(A.CNSLT_NO,2,5),''-'',''''))                  '
         + '  AND     B.YR               = substring(A.CNSLT_NO,7,4)                                                 '
         + '  AND     B.SEQ              = convert(int,substring(A.CNSLT_NO,11,5))                                   '
         + '  AND     C.BUY_CLS          = substring(B.BUY_REQ_NO,1,1)                                               '
         + '  AND     C.DEPT_CD          = rtrim(Str_replace(substring(B.BUY_REQ_NO,2,5),''-'',''''))                '
         + '  AND     C.YR               = substring(B.BUY_REQ_NO,7,4)                                               '
         + '  AND     C.SEQ              = convert(int,substring(B.BUY_REQ_NO,11,5))                                 '
         + '  AND     A.CONT_SEND_CD     = :I_CONT_SEND_CD                                                           '
         + '  AND     A.DEPT_CD          = :I_DEPT_CD                                                                '
         + '  AND     A.YR               = :I_YR                                                                     '
         + '  AND     A.SEQ              = :I_SEQ                                                                    ';

      parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
      parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
      parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
      parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
   end;

   GE3112R0.CDSet1.Active := True;
   GE3112R0.CDSet2.Active := True;

   //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
   if Sender = bbtPreview then
      GE3112R0.QuickRep.Preview
   else
      if Sender = bbtPrint then
      GE3112R0.QuickRep.Print
   else
      if Sender = bbt_GWApprove then
   begin
      if not DS1.DataSet.Active or (DS1.DataSet.RecordCount = 0) then
      begin
         ShowMessage('계약자료가 존재하지 않습니다.' + #13#13 + '계약내용을 조회후 작업하십시오.');
         Exit;
      end;

      // 연동문서 구분문자와 사용할 그룹웨어 URL주소, 인덱스, 데이터셋, 테이블명을 인수로 전달.
      if rg4.ItemIndex = 0 then
         GWFuncs.ReportSend2GW('NOTI', CDSet1, 'GECDCMNT') //일반계약
      else
         GWFuncs.ReportSend2GW('NOTI', CDSet2, 'GEUNCNCT'); // 단가계약

      Exit;
   end;

   GE3112R0.CDSet1.Active := False;
   GE3112R0.CDSet2.Active := False;

   GE3112R0.Free;
end;

procedure TGE3112S0.bbtFindClick(Sender: TObject);
//var  cur_idx : Integer;
begin
   case rg4.ItemIndex of
      0:
         begin                                    // 일반계약/납품
            stxPrc_Sum.Visible := False;
            Label18.Visible := False;

            with CDSet1 do
            begin
               Active := False;
               //ge0_d_01.sql gec_sel_GECDCMNT_03:--EP1
               SQL.Clear;
               SQL.Text := ' SELECT  '
                  + '         A.CONT_SEND_CD                   CONT_SEND_CD             '
                  + '        ,A.YR                             YR             '
                  + '        ,A.SEQ                            SEQ             '
                  + '        ,A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) CONT_NO             '
                  + '        ,A.REQ_DEPT_CD                                REQ_DEPT_CD                                         '
                  + '        ,A.CNSLT_NO                                   CNSLT_NO                                            '
                  + '        ,A.CONT_DTE                                   CONT_DTE                                            '
                  + '        ,substring(A.CONT_DTE,1,4)                    CONT_YEAR                                           '
                  + '        ,substring(A.CONT_DTE,6,2)                    CONT_MON                                            '
                  + '        ,substring(A.CONT_DTE,9,2)                    CONT_DAY                                            '
                  + '        ,A.VENDOR_CD                                  VENDOR_CD                                           '
                  + '        ,A.CONT_WAY_CD                                CONT_WAY_CD                                         '
                  + '        ,A.CONT_SDTE                                  CONT_SDTE                                           '
                  + '        ,A.CONT_EDTE                                  CONT_EDTE                                           '
                  + '        ,A.CUR_UNT                                    CUR_UNT                                             '
                  + '        ,A.CONT_MONY                                  CONT_MONY                                           '
                  + '        ,A.MTR_CNT                                    MTR_CNT                                             '
                  + '        ,A.EXP_NM                                     EXP_NM                                              '
                  + '        ,A.OCC_CD                                     OCC_CD                                              '
                  + '        ,A.SEND_END_CD                                SEND_END_CD                                         '
                  + '        ,A.CONT_CLS                                   CONT_CLS                                            '
                  + '        ,A.CHRG                                       CHRG                                                '
                  + '        ,A.ID                                         ID                                                  '
                  + '        ,A.USER_DATE                                  USER_DATE                                           '
                  + '        ,B.LINE_NO                                    LINE_NO                                             '
                  + '        ,B.CNSLT_GRP_CD                               CNSLT_GRP_CD                                        '
                  + '        ,B.ASSET_CLS                                  ASSET_CLS                                           '
                  + '        ,B.MTR_CD                                     MTR_CD                                              '
                  + '        ,B.MTR_SUBCD                                  MTR_SUBCD                                           '
                  + '        ,B.CASE_UNT                                   CASE_UNT                                            '
                  + '        ,B.CONV_QTY                                   CONV_QTY                                            '
                  + '        ,B.ACCT_CD                                    ACCT_CD                                             '
                  + '        ,B.REQ_QTY                                    REQ_QTY                                             '
                  + '        ,B.CONT_POINT_QTY                             QTY                                                 '
                  + '        ,B.PRC                                        PRC                                                 '
                  + '        ,B.MONY                                       MONY                                                '
                  + '        ,B.MAKER_CD                                   MAKER_CD                                            '
                  + '        ,B.PUTIN_SUM_QTY                              PUTIN_SUM_QTY                                       '
                  + '        ,B.LST_PUTIN_DTE                              LST_PUTIN_DTE                                       '
                  + '        ,B.PUTIN_END_YN                               PUTIN_END_YN                                        '
                  + '        ,B.ACPTNO                                     ACPTNO                                              '
                  + '        ,C.MTR_NM_KOR                                 MTR_NM_KOR                                          '
                  + '        ,C.SZ                                         SZ                                                  '
                  + '        ,C.UNT                                        UNT                                                 '
                  + '        ,D.VENDOR_NM                                  VENDOR_NM                                           '
                  + '        ,D.PRESI                                      PRESI                                               '
                  + '        ,D.ADDR                                       ADDR                                                '
                  + '        ,D.PHONE1                                     PHONE1                                              '
                  + '        ,substring(D.BIZSNO,1,3)||''-''||substring(D.BIZSNO,4,2)||''-''||substring(D.BIZSNO,6,5) BIZSNO   '
                  + '        ,E.MAKER_NM                                   MAKER_NM                                            '
                  + '        ,A.DEPT_CD                                    DEPT_CD                                            '
                  + '        ,F.DEPT_NM                                    DEPT_NM                                             '
                  + '        ,F.DEPT_NM||''장''                            DEPT_NM1                                          '
                  + '        ,G.CODNAME                                    CODNAME                                             '
                  + '        ,SUBSTRING(A.CONT_SDTE, 1, 4)||''년''||                                                          '
                  + '         SUBSTRING(A.CONT_SDTE, 6, 2)||''월''||                                                          '
                  + '         SUBSTRING(A.CONT_SDTE, 9, 2)||''일''         DTE                                                 '
                  + ' FROM    GECDCMNT A                                                                                       '
                  + '        ,GECDDETT B                                                                                       '
                  + '        ,GEMTCDIT C                                                                                       '
                  + '        ,GEVNDIFT D                                                                                       '
                  + '        ,GEMANCOT E                                                                                       '
                  + '        ,CCDEPART F                                                                                       '
                  + '        ,CCCODEST G                                                                                       '
                  + ' WHERE   A.CONT_SEND_CD    = B.CONT_SEND_CD                                                               '
                  + ' AND     A.DEPT_CD         = B.DEPT_CD                                                                    '
                  + ' AND     A.YR              = B.YR                                                                         '
                  + ' AND     A.SEQ             = B.SEQ                                                                        '
                  + ' AND     B.ASSET_CLS       = C.ASSET_CLS                                                                  '
                  + ' AND     B.MTR_CD          = C.MTR_CD                                                                     '
                  + ' AND     B.MTR_SUBCD       = C.MTR_SUBCD                                                                  '
                  + ' AND     A.VENDOR_CD       = D.VENDOR_CD                                                                  '
                  + ' AND     C.BUY_REQ_YN      = ''Y''                                                                        '
                  + ' AND     B.MAKER_CD       *= E.MAKER_CD                                                                   '
                  + ' AND     A.REQ_DEPT_CD    *= F.DEPT_CD                                                                    '
                  + ' AND     G.CODEGUBN        = ''156''                                                                      '
                  + ' AND     A.CONT_WAY_CD     = G.CCD                                                                        '
                  + ' AND     A.CONT_SEND_CD    = :I_CONT_SEND_CD                                                              '
                  + ' AND     A.DEPT_CD         = :I_DEPT_CD                                                                   '
                  + ' AND     A.YR              = :I_YR                                                                        '
                  + ' AND     A.SEQ             = :I_SEQ                                                                       '
                  + ' Order   By B.LINE_NO                                                                                     ';
               SqlWriter(CDSet1);
               parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
               Active := True;
               if RecordCount = 0 then
               begin
                  ShowMessage('자료가 없습니다, 확인 후 다시 하세요!!');
                  Exit;
               end
               else
               begin
                  DS1.DataSet := CDSet1;

                  {          case CDSet1.FieldByName('CUR_UNT').AsInteger of
                              0 : stCurrency.Caption := '한국';
                              1 : stCurrency.Caption := '미국';
                              2 : stCurrency.Caption := '일본';
                              3 : stCurrency.Caption := '독일';
                              4 : stCurrency.Caption := '기타';
                            end;
                  }

                          //화폐단위 표기 변경 2003.05.28

                  cur_idx := strtoint(CDSet1.FieldByName('CUR_UNT').AsString);
                  combx_Curunt.Text := combx_Curunt.Items[cur_idx];

               end;
            end;                                  // with CDSet1 do end
         end;
      1:
         begin                                    // 단가계약
            stxPrc_Sum.Visible := True;
            Label18.Visible := True;

            with CDSet2 do
            begin
               Active := False;
               //ge0_d_01.sql geu_sel_GEUNCNCT_04:--EP2
               SQL.Clear;
               SQL.Text := ' SELECT  '
                  + '        A.PRC_CONT_CLS                   PRC_CONT_CLS             '
                  + '       ,A.YR                             YR             '
                  + '       ,A.SEQ                            SEQ             '
                  + '       ,A.PRC_CONT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) CONT_NO            '
                  + '       ,A.CNSLT_NO                                   CNSLT_NO                                           '
                  + '       ,A.CONT_DTE                                   CONT_DTE                                           '
                  + '       ,substring(A.CONT_DTE,1,4)                    CONT_YEAR                                          '
                  + '       ,A.REQ_DEPT_CD                                REQ_DEPT_CD                                        '
                  + '       ,A.VENDOR_CD                                  VENDOR_CD                                          '
                  + '       ,A.CONT_SDTE                                  CONT_SDTE                                          '
                  + '       ,A.CONT_EDTE                                  CONT_EDTE                                          '
                  + '       ,A.EXT_EDTE                                   EXT_EDTE                                           '
                  + '       ,A.CUR_UNT                                    CUR_UNT                                            '
                  + '       ,A.CONT_MONY                                  CONT_MONY                                          '
                  + '       ,A.MTR_CNT                                    MTR_CNT                                            '
                  + '       ,A.EXP_NM                                     EXP_NM                                             '
                  + '       ,A.BID_NO                                     BID_NO                                             '
                  + '       ,A.CHRG                                       CHRG                                               '
                  + '       ,A.ID                                         ID                                                 '
                  + '       ,A.USER_DATE                                  USER_DATE                                          '
                  + '       ,B.LINE_NO                                    LINE_NO                                            '
                  + '       ,B.CONT_WAY_CD                                CONT_WAY_CD                                        '
                  + '       ,B.CNSLT_GRP_CD                               CNSLT_GRP_CD                                       '
                  + '       ,B.ASSET_CLS                                  ASSET_CLS                                          '
                  + '       ,B.MTR_CD                                     MTR_CD                                             '
                  + '       ,B.MTR_SUBCD                                  MTR_SUBCD                                          '
                  + '       ,B.CASE_UNT                                   CASE_UNT                                           '
                  + '       ,B.CONV_QTY                                   CONV_QTY                                           '
                  + '       ,B.ACCT_CD                                    ACCT_CD                                            '
                  + '       ,B.REQ_QTY                                    REQ_QTY                                            '
                  + '       ,B.CONT_QTY                                   QTY                                                '
                  + '       ,B.PRC                                        PRC                                                '
                  + '       ,B.CONT_MONY                                  MONY                                               '
                  + '       ,B.MAKER_CD                                   MAKER_CD                                           '
                  + '       ,B.BUY_REQ_NO                                 BUY_REQ_NO                                         '
                  + '       ,C.MTR_NM_KOR                                 MTR_NM_KOR                                         '
                  + '       ,C.SZ                                         SZ                                                 '
                  + '       ,C.UNT                                        UNT                                                '
                  + '       ,D.VENDOR_NM                                  VENDOR_NM                                          '
                  + '       ,D.PRESI                                      PRESI                                              '
                  + '       ,D.ADDR                                       ADDR                                               '
                  + '       ,D.PHONE1                                     PHONE1                                             '
                  + '       ,substring(D.BIZSNO,1,3)||''-''||substring(D.BIZSNO,4,2)||''-''||substring(D.BIZSNO,6,5) BIZSNO  '
                  + '       ,E.MAKER_NM                                   MAKER_NM                                           '
                  + '       ,A.DEPT_CD                                    DEPT_CD                                            '
                  + '       ,F.DEPT_NM                                    DEPT_NM                                            '
                  + '       ,F.DEPT_NM||''장''                            DEPT_NM1                                           '
                  + '       ,G.CODNAME                                    CODNAME                                            '
                  + 'FROM    GEUNCNCT A                                                                                      '
                  + '       ,GEUNCNDT B                                                                                      '
                  + '       ,GEMTCDIT C                                                                                      '
                  + '       ,GEVNDIFT D                                                                                      '
                  + '       ,GEMANCOT E                                                                                      '
                  + '       ,CCDEPART F                                                                                      '
                  + '       ,CCCODEST G                                                                                      '
                  + 'WHERE   A.PRC_CONT_CLS    = B.PRC_CONT_CLS                                                              '
                  + 'AND     A.DEPT_CD         = B.DEPT_CD                                                                   '
                  + 'AND     A.YR              = B.YR                                                                        '
                  + 'AND     A.SEQ             = B.SEQ                                                                       '
                  + 'AND     B.ASSET_CLS       = C.ASSET_CLS                                                                 '
                  + 'AND     B.MTR_CD          = C.MTR_CD                                                                    '
                  + 'AND     B.MTR_SUBCD       = C.MTR_SUBCD                                                                 '
                  + 'AND     C.BUY_REQ_YN      = ''Y''                                                                       '
                  + 'AND     A.VENDOR_CD       = D.VENDOR_CD                                                                 '
                  + 'AND     B.MAKER_CD       *= E.MAKER_CD                                                                  '
                  + 'AND     A.REQ_DEPT_CD    *= F.DEPT_CD                                                                   '
                  + 'AND     G.CODEGUBN        = ''156''                                                                     '
                  + 'AND     B.CONT_WAY_CD     = G.CCD                                                                       '
                  + 'AND     A.PRC_CONT_CLS    = :I_PRC_CONT_CLS                                                             '
                  + 'AND     A.DEPT_CD         = :I_DEPT_CD                                                                  '
                  + 'AND     A.YR              = :I_YR                                                                       '
                  + 'AND     A.SEQ             = :I_SEQ                                                                      ';

               parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
               Active := True;
               if RecordCount = 0 then
               begin
                  ShowMessage('자료가 없습니다, 확인 후 다시 하세요!!');
                  Exit;
               end
               else
               begin
                  DS1.DataSet := CDSet2;

                  {          case CDSet2.FieldByName('CUR_UNT').AsInteger of
                              0 : stCurrency.Caption := '한국';
                              1 : stCurrency.Caption := '미국';
                              2 : stCurrency.Caption := '일본';
                              3 : stCurrency.Caption := '독일';
                              4 : stCurrency.Caption := '기타';
                            end;
                  }
                            //화폐단위 표기 변경 2003.05.28

                  cur_idx := strtoint(CDSet2.FieldByName('CUR_UNT').AsString);
                  combx_Curunt.Text := combx_Curunt.Items[cur_idx];

               end;
            end;                                  // with CDSet2 do end
         end;
   end;
end;

procedure TGE3112S0.edtNumKeyPress(Sender: TObject; var Key: Char);
begin
   bbtFind.SetFocus;
end;

procedure TGE3112S0.FormActivate(Sender: TObject);
begin
   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0 do
   begin
      with CDS156 do
         if not (Active) then
         begin
            parameters.ParamByName('I_CODEGUBN').Value := '156';
            Open;
         end;
   end;

   // 화폐단위을 가져오는 rtn
   with DM0 do
   begin
      with CDS157 do
         //if not(Active) then
      begin
         parameters.ParamByName('I_CODEGUBN').Value := '157';
         Open;
         First;
         combx_Curunt.Clear;
         while not EOF do
         begin
            combx_Curunt.Items.Add(FieldbyName('CODNAME').AsString);

            Next;
         end;
         combx_Curunt.ItemIndex := 0;             //.Text := combx_Curunt.Items[0];

      end;
   end;

end;

procedure TGE3112S0.bbtPreview1Click(Sender: TObject);
begin
   GE3113R0 := TGE3113R0.Create(Application);
   case rg4.ItemIndex of
      0:
         begin
            GE3113R0.CDSet1.SQL := CDSet1.SQL;
            with GE3113R0.CDSet1 do
            begin
               parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
            end;

            GE3113R0.PRC_SUM.Enabled := False;
         end;
      1:
         begin
            GE3113R0.CDSet1.SQL := CDSet2.SQL;
            with GE3113R0.CDSet1 do
            begin
               parameters.ParamByName('I_PRC_CONT_CLS').Value := stxType.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := stxDept.Text;
               parameters.ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               parameters.ParamByName('I_SEQ').Value := StrToIntDef(edtNum.Text, 0);
            end;

            GE3113R0.PRC_SUM.Caption := stxPrc_Sum.Caption
         end;
   end;

   GE3113R0.CDSet1.Active := True;

   if (TBitBtn(Sender).Name = 'bbtPreview1') then //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
      GE3113R0.QuickRep.Preview
   else
      GE3113R0.QuickRep.Print;

   GE3113R0.CDSet1.Active := False;

   GE3113R0.Free;
end;

procedure TGE3112S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
   stxDept.Text := GetDept(S_UserId);  // 2020.04.21 세미샘 요청 로그인 유저의 부서코드를 가져가도록....수정
end;

procedure TGE3112S0.DBSumList1SumListChanged(Sender: TObject);
begin
   if CDSet2.Active then
   begin                                          // 합계금액
      stxPrc_Sum.Caption := Format('%7.0n', [DBSumList1.SumCollection.items[0].SumValue]);
   end;
end;

procedure TGE3112S0.FormDestroy(Sender: TObject);
begin
   GE3112S0 := nil;
end;

end.

