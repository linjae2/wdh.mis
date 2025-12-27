unit GC1560T;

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
   myDialogs,
   Grids,
   DBGrids,
   ComCtrls,
   DBCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   DBClient,
   ADODB,
   Variants;

type
   TGC1560S = class(TForm)
      Panel1: TPanel;
      Label1: TLabel;
      ps_Data: TPageControl;
      ts_DprcList: TTabSheet;
      Panel3: TPanel;
      Label4: TLabel;
      dtp_FisDteDrpc: TDateTimePicker;
      ts_TrsList: TTabSheet;
      DBGrid2: TDBGrid;
      Panel4: TPanel;
      Label3: TLabel;
      PnlD_MONY: TPanel;
      PnlC_MONY: TPanel;
      Panel2: TPanel;
      bbt_exit: TBitBtn;
      bbt_trs: TBitBtn;
      bbt_Delete: TBitBtn;
      DS_Dprc: TDataSource;
      DBGrid1: TDBGrid;
      Label2: TLabel;
      Label5: TLabel;
      Panel5: TPanel;
      DBGrid3: TDBGrid;
      sttxt_totTrs: TStaticText;
      Panel7: TPanel;
      sttxt_totDprc: TStaticText;
      ts_MonthList: TTabSheet;
      Panel6: TPanel;
      DBGrid4: TDBGrid;
      Panel8: TPanel;
      DBGrid5: TDBGrid;
      ts_Deal: TTabSheet;
      DS_Trs: TDataSource;
      DS_Deal: TDataSource;
      DBGrid6: TDBGrid;
      Panel9: TPanel;
      Panel10: TPanel;
      DBGrid7: TDBGrid;
      DS_Deal2: TDataSource;
      Panel11: TPanel;
      Label7: TLabel;
      dtp_FisDteDeal: TDateTimePicker;
      DS_Month: TDataSource;
      pn_SlpNo: TPanel;
      dtp_FisMonth: TDateTimePicker;
      ed_Hospi: TEdit;
      dblcombx_hospi: TDBLookupComboBox;
      bbt_select: TBitBtn;
      bbt_print1: TBitBtn;
      bbt_Excel: TBitBtn;
      CDSetMonth: TADOQuery;
      CDSetMonthACCT_CD: TStringField;
      CDSetMonthPRE_TOT: TBCDField;
      CDSetMonthCURR_ADD: TBCDField;
      CDSetMonthCURR_DIS: TBCDField;
      CDSetMonthCURR_TOT: TBCDField;
      CDSetMonthCACCT_CD: TStringField;
      CDSetMonthDRPC_PRE: TBCDField;
      CDSetMonthDRPC_ADD: TBCDField;
      CDSetMonthDRPC_DIS: TBCDField;
      CDSetMonthDRPC_CURR: TBCDField;
      CDSetMonthCURR_RSLT: TBCDField;
      CDSetMonthCaHospi: TStringField;
      CDSetMonthLuAcct_cd: TStringField;
      CDSetMonthLuCACCT_CD: TStringField;
      CDSetDprc: TADOQuery;
      CDSetDprcACCT_CD: TStringField;
      CDSetDprcCOST_UNT: TStringField;
      CDSetDprcPRE_TOT: TBCDField;
      CDSetDprcCURR_ADD: TBCDField;
      CDSetDprcCURR_DIS: TBCDField;
      CDSetDprcCURR_TOT: TBCDField;
      CDSetDprcCACCT_CD: TStringField;
      CDSetDprcDRPC_PRE: TBCDField;
      CDSetDprcDRPC_ADD: TBCDField;
      CDSetDprcDRPC_DIS: TBCDField;
      CDSetDprcDRPC_CURR: TBCDField;
      CDSetDprcDRPC_MONY: TBCDField;
      CDSetDprcRPLC_MONY: TBCDField;
      CDSetDprcSLPNO: TStringField;
      CDSetDprcRSLT_MONY: TBCDField;
      CDSetDprcCURR_RSLT: TBCDField;
      CDSetDprcCaHospi: TStringField;
      CDSetDprcLuAcct_cd: TStringField;
      CDSetDprcLuCACCT_CD: TStringField;
      CDSetTrs: TADOQuery;
      CDSetTrsFIS_DTE: TStringField;
      CDSetTrsSLP_CD: TStringField;
      CDSetTrsSEQNO: TStringField;
      CDSetTrsROWNO: TIntegerField;
      CDSetTrsHOSPI: TStringField;
      CDSetTrsVALID: TStringField;
      CDSetTrsDET_REQ_NO: TStringField;
      CDSetTrsBUD_AGRE_NO: TStringField;
      CDSetTrsACCT_CD: TStringField;
      CDSetTrsDEPT_CD: TStringField;
      CDSetTrsCOST_UNT: TStringField;
      CDSetTrsOCC_DTE: TStringField;
      CDSetTrsREGDTE: TStringField;
      CDSetTrsREG_USR: TStringField;
      CDSetTrsUPDT_DTE: TStringField;
      CDSetTrsUPDTPS: TStringField;
      CDSetTrsFUNDS_KND_CD: TStringField;
      CDSetTrsD_MONY: TBCDField;
      CDSetTrsC_MONY: TBCDField;
      CDSetTrsFUNDS_CD: TStringField;
      CDSetTrsRPLC_SLPNO: TStringField;
      CDSetTrsSLP_ACT_CD: TStringField;
      CDSetTrsTITLE: TStringField;
      CDSetTrsVENDOR: TStringField;
      CDSetTrsBNK_CD: TStringField;
      CDSetTrsACCNO: TStringField;
      CDSetTrsMGTNO: TStringField;
      CDSetTrsBIL_CD: TStringField;
      CDSetTrsBIL_NO: TStringField;
      CDSetTrsCUR_CD: TStringField;
      CDSetTrsEXC_RAT: TBCDField;
      CDSetTrsSDTE: TStringField;
      CDSetTrsEDTE: TStringField;
      CDSetTrsCOMMENTS: TStringField;
      CDSetTrsSVG_TRS_CD: TStringField;
      CDSetTrsMGTITEM1: TStringField;
      CDSetTrsMGTITEM2: TStringField;
      CDSetTrsMGTITEM3: TStringField;
      CDSetTrsCHECK_NO: TStringField;
      CDSetTrsCaRowNo: TIntegerField;
      CDSetTrsLuHOSPI: TStringField;
      CDSetTrsLuACCT_CD: TStringField;
      CDSetDealSlp: TADOQuery;
      CDSetDealSlpMGTNO: TStringField;
      CDSetDealSlpSEQNO: TStringField;
      CDSetDealSlpMODEL_NM: TStringField;
      CDSetDealSlpDEAL_DTE: TStringField;
      CDSetDealSlpDEAL_CTNT_CD: TStringField;
      CDSetDealSlpDEAL_CTNT_NM: TStringField;
      CDSetDealSlpACCT_CD: TStringField;
      CDSetDealSlpDEAL_MONY: TBCDField;
      CDSetDealSlpACQ_PRC: TBCDField;
      CDSetDealSlpPRE_DPRC_SUM: TBCDField;
      CDSetDealSlpCURR_DPRC: TBCDField;
      CDSetDealSlpCURR_DPRC_SUM: TBCDField;
      CDSetDealSlpSLPNO: TStringField;
      CDSetDealSlpCaHospi: TStringField;
      CDSetDealSlpLuAcct_cd: TStringField;
      CDSetDealSlpCaDealAdd: TFloatField;
      CDSetDealSlpCaDealDis: TFloatField;
      CDSetDealSlp2: TADOQuery;
      StringField9: TStringField;
      StringField10: TStringField;
      FloatField7: TFloatField;
      FloatField8: TFloatField;
      StringField11: TStringField;
      StringField12: TStringField;
      StringField13: TStringField;
      StringField14: TStringField;
      StringField15: TStringField;
      StringField16: TStringField;
      StringField25: TStringField;
      BCDField1: TBCDField;
      BCDField2: TBCDField;
      BCDField3: TBCDField;
      BCDField4: TBCDField;
      BCDField5: TBCDField;
      StringField26: TStringField;
      CDSetDeal: TADOQuery;
      CDSetDealMGTNO: TStringField;
      CDSetDealSEQNO: TStringField;
      CDSetDealMODEL_NM: TStringField;
      CDSetDealDEAL_DTE: TStringField;
      CDSetDealDEAL_CTNT_CD: TStringField;
      CDSetDealDEAL_CTNT_NM: TStringField;
      CDSetDealACCT_CD: TStringField;
      CDSetDealDEAL_MONY: TBCDField;
      CDSetDealACQ_PRC: TBCDField;
      CDSetDealPRE_DPRC_SUM: TBCDField;
      CDSetDealCURR_DPRC: TBCDField;
      CDSetDealCURR_DPRC_SUM: TBCDField;
      CDSetDealCaHospi: TStringField;
      CDSetDealLuAcct_cd: TStringField;
      CDSetDealCaDealAdd: TFloatField;
      CDSetDealCaDealDis: TFloatField;
      CDSetDeal2: TADOQuery;
      StringField17: TStringField;
      StringField18: TStringField;
      FloatField9: TFloatField;
      FloatField10: TFloatField;
      StringField19: TStringField;
      StringField20: TStringField;
      StringField21: TStringField;
      StringField22: TStringField;
      StringField23: TStringField;
      StringField24: TStringField;
      StringField27: TStringField;
      BCDField6: TBCDField;
      BCDField7: TBCDField;
      BCDField8: TBCDField;
      BCDField9: TBCDField;
      BCDField10: TBCDField;
      procedure bbt_selectClick(Sender: TObject);
      procedure CDSetDprcAfterOpen(DataSet: TDataSet);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure ed_HospiChange(Sender: TObject);
      procedure dtp_FisMonthChange(Sender: TObject);
      procedure CDSetDprcBeforeInsert(DataSet: TDataSet);
      procedure CDSetDprcAfterClose(DataSet: TDataSet);
      procedure bbt_trsClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure CDSetTrsAfterOpen(DataSet: TDataSet);
      procedure CDSetDealCalcFields(DataSet: TDataSet);
      procedure CDSetDealAfterScroll(DataSet: TDataSet);
      procedure ps_DataChange(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSetDeal2CalcFields(DataSet: TDataSet);
      procedure CDSetDealSlpCalcFields(DataSet: TDataSet);
      procedure CDSetDealSlp2CalcFields(DataSet: TDataSet);
      procedure CDSetDealSlpAfterScroll(DataSet: TDataSet);
      procedure CDSetDealSlpAfterClose(DataSet: TDataSet);
      procedure CDSetTrsCalcFields(DataSet: TDataSet);
      procedure bbt_Print1Click(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSetMonthCalcFields(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
      function SaveDrpcData: Longint;
      function SaveDealData: LongInt;
   public
      { Public declarations }
   end;

var
   GC1560S: TGC1560S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC1560B1,
   gca_p_40;

{$R *.DFM}

(*----------------------------------------------------------------
  함수명 : SaveDrpcData
  개요   : 감가상각 결의저장처리
  RPC서버위치 : gca_p_20_cas  (gca_p_24.pc)
  리턴값      : Rpc Call 한 결과
------------------------------------------------------------------*)

function TGC1560S.SaveDrpcData: LongInt;
var
   rc: LongInt;
   iLp: Integer;
   sSlpno: string;
   vacct_cd,
      vacct_nm,
      vcost_unt,
      vrplc_mony: Variant;
begin
   try
      ShowWait(112);
      Application.ProcessMessages;

      vacct_cd := VarArrayCreate([0, CDSetDprc.RecordCount], VarOleStr);
      vacct_nm := VarArrayCreate([0, CDSetDprc.RecordCount], VarOleStr);
      vcost_unt := VarArrayCreate([0, CDSetDprc.RecordCount], VarOleStr);
      vrplc_mony := VarArrayCreate([0, CDSetDprc.RecordCount], VarOleStr);

      if CDSetDprc.State in [dsInsert, dsEdit] then
         CDSetDprc.Post;
      CDSetDprc.DisableControls;
      CDSetDprc.First;
      iLp := 0;
      while not (CDSetDprc.Eof) do
      begin
         vacct_cd[iLp] := CDSetDprc.FieldByName('ACCT_CD').AsString;
         vacct_nm[iLp] := CDSetDprc.FieldByName('LuACCT_CD').AsString;
         vcost_unt[iLp] := CDSetDprc.FieldByName('COST_UNT').AsString;
         vrplc_mony[iLp] := CDSetDprc.FieldByName('RPLC_MONY').AsString;

         iLp := iLp + 1;
         CDSetDprc.Next;
      end;
      CDSetDprc.First;
      CDSetDprc.EnableControls;

      (* RPC서버위치 : gca_p_20_cas  (gca_p_24.pc)  *)
      rc := gca_p_saveGCFXDRPT(sSlpno,
         gUserID,
         gsAC,
         Copy(DateToStr2(dtp_FisMonth.Date), 1, 4),
         Copy(DateToStr2(dtp_FisMonth.Date), 5, 2),
         DateToStr2(dtp_FisDteDrpc.Date),
         CDSetDprc.FieldByName('SLPNO').AsString,
         ed_Hospi.Text,
         IntToStr(CDSetDprc.RecordCount),
         vacct_cd,
         vacct_nm,
         vcost_unt,
         vrplc_mony);

      if rc > 0 then
         pn_SlpNo.Caption := Copy(sSlpNo, 1, 8) + '-' + Copy(sSlpNo, 9, 1) + '-' + Copy(sSlpNO, 10, 3);
      Result := rc;

   finally
      HideWait;
   end;
end;

(*----------------------------------------------------------------
  함수명 : SaveDrpcData
  개요   : 불용처분 결의저장처리
  RPC서버위치 : gca_p_20_cas  (gca_p_25.pc)
  리턴값      : Rpc Call 한 결과
------------------------------------------------------------------*)

function TGC1560S.SaveDealData: LongInt;
var
   rc: LongInt;
   iLp: Integer;
   sSlpno: string;
   vacct_cd,
      vcost_unt,
      vtitle,
      vdeal_amt,
      vacq_prc,
      vcurr_dprc,
      vdeal_add,
      vdeal_dis: Variant;
begin
   try
      ShowWait(112);
      Application.ProcessMessages;

      vacct_cd := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);
      vcost_unt := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);
      vtitle := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);
      vdeal_amt := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);
      vacq_prc := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);
      vcurr_Dprc := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);
      vdeal_add := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);
      vdeal_dis := VarArrayCreate([0, CDSetDeal.RecordCount], VarOleStr);

      if CDSetDeal.State in [dsInsert, dsEdit] then
         CDSetDeal.Post;

      CDSetDeal.DisableControls;
      CDSetDeal.First;
      iLp := 0;
      while not (CDSetDeal.Eof) do
      begin
         vacct_cd[iLp] := CDSetDeal.FieldByName('ACCT_CD').AsString;
         vcost_unt[iLp] := gsAC;
         vtitle[iLp] := CDSetDeal.FieldByName('MODEL_NM').AsString;
         vdeal_amt[iLp] := CDSetDeal.FieldByName('DEAL_MONY').AsString;
         vacq_prc[iLp] := CDSetDeal.FieldByName('ACQ_PRC').AsString;
         vcurr_Dprc[iLp] := CDSetDeal.FieldByName('CURR_DPRC_SUM').AsString;
         if CDSetDeal.FieldByName('CaDealAdd').IsNull then
            vdeal_add[iLp] := '0'
         else
            vdeal_add[iLp] := CDSetDeal.FieldByName('CaDealAdd').AsString;
         if CDSetDeal.FieldByName('CaDealdis').IsNull then
            vdeal_dis[iLp] := '0'
         else
            vdeal_dis[iLp] := CDSetDeal.FieldByName('CaDealDis').AsString;

         iLp := iLp + 1;
         CDSetDeal.Next;
      end;
      CDSetDeal.First;
      CDSetDeal.EnableControls;

      (* RPC서버위치 : gca_p_20_cas  (gca_p_25.pc)  *)
      rc := gca_p_saveGCSDEALT(sSlpno,
         gUserID,
         gsAC,
         Copy(DateToStr2(dtp_FisMonth.Date), 1, 4),
         Copy(DateToStr2(dtp_FisMonth.Date), 5, 2),
         DateToStr2(dtp_FisDteDeal.Date),
         Replace(pn_SlpNo.Caption, '-', ''),
         ed_Hospi.Text,
         IntToStr(CDSetDeal.RecordCount),
         vacct_cd,
         vcost_unt,
         vtitle,
         vdeal_amt,
         vacq_prc,
         vcurr_dprc,
         vdeal_add,
         vdeal_dis);

      if rc > 0 then
         pn_SlpNo.Caption := Copy(sSlpNo, 1, 8) + '-' + Copy(sSlpNo, 9, 1) + '-' + Copy(sSlpNO, 10, 3);
      Result := rc;

   finally
      HideWait;
   end;
end;

procedure TGC1560S.bbt_selectClick(Sender: TObject);
begin
   if SameText(Trim(ed_Hospi.Text), EmptyStr) then
   begin
      MessageDlgTimer('사업장을 선택해 주십시오.');
      Exit;
   end;

   (* 현재 ActivePage에 대한 데이터Set에 대해 재 조회 *)
   if ps_Data.ActivePage = ts_MonthList then
      CDSetMonth.Close
   else
      if ps_Data.ActivePage = ts_DprcList then
      CDSetDprc.Close
   else
      if ps_Data.ActivePage = ts_TrsList then
      CDSetTrs.Close
   else
      if ps_Data.ActivePage = ts_Deal then
   begin
      CDSetDealSlp.Close;
      CDSetDeal.Close;
   end;

   // 재조회
   ps_DataChange(Sender);
end;

procedure TGC1560S.CDSetDprcAfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TADOQuery;
   totDprc, totTrs: Double;
begin
   totDprc := 0;
   totTrs := 0;
   pn_SlpNo.Caption := '';

   if CDSetDprc.Eof then
      Exit;

   tmpCDSet := TADOQuery.Create(CDSetDprc);
   try

      tmpCDSet.Clone(CDSetDprc);
      tmpCDSet.First;

      while not (tmpCDSet.Eof) do
      begin
         if tmpCDSet.FieldByName('SLPNO').AsString <> '' then
            pn_SlpNo.Caption := CDSetDprc.FieldByName('SLPNO').DisplayText;

         totDprc := totDprc + tmpCDSet.FieldByName('DRPC_MONY').AsFloat;
         totTrs := totTrs + tmpCDSet.FieldByName('RPLC_MONY').AsFloat;
         tmpCDSet.Next;
      end;

      sttxt_totDprc.Caption := FloatToStrF(totDprc, ffCurrency, 16, 0);
      sttxt_totTrs.Caption := FloatToStrF(totTrs, ffCurrency, 16, 0);
   finally
      tmpCDSet.Close;
      tmpCDSet.Free;
   end;
end;

procedure TGC1560S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1560S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1560S := nil;
end;

procedure TGC1560S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.Text := dblcombx_Hospi.KeyValue;
end;

procedure TGC1560S.ed_HospiChange(Sender: TObject);
begin
   dblcombx_Hospi.KeyValue := ed_Hospi.Text;
   CDSetMonth.Close;                              (*관리월보            *)
   CDSetDprc.Close;                               (*감가상각            *)
   CDSetDeal.Close;                               (*불용처분sum         *)
   CDSetDeal2.Close;                              (*불용처분Detail      *)
   CDSetDealSlp.Close;                            (*불용처분결의 sum    *)
   CDSetDealSlp2.Close;                           (*불용처분결의 Detail *)
   CDSetTrs.Close;                                (*분개내역            *)
end;

procedure TGC1560S.dtp_FisMonthChange(Sender: TObject);
begin
   dtp_FisDteDrpc.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));
   dtp_FisDteDeal.Date := StrToDate2(GetLastDate(dtp_FisMonth.Date));

   CDSetMonth.Close;                              (*관리월보            *)
   CDSetDprc.Close;                               (*감가상각            *)
   CDSetDeal.Close;                               (*불용처분sum         *)
   CDSetDeal2.Close;                              (*불용처분Detail      *)
   CDSetDealSlp.Close;                            (*불용처분결의 sum    *)
   CDSetDealSlp2.Close;                           (*불용처분결의 Detail *)
   CDSetTrs.Close;                                (*분개내역            *)
end;

procedure TGC1560S.CDSetDprcBeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC1560S.CDSetDprcAfterClose(DataSet: TDataSet);
begin
   pn_SlpNo.Caption := '';
   sttxt_totDprc.Caption := '';
   sttxt_totTrs.Caption := '';
end;

procedure TGC1560S.bbt_trsClick(Sender: TObject);
begin
   if pn_SlpNO.Caption <> '' then
      Exit;

   if ps_Data.ActivePage = ts_DprcList then
   begin
      // 감가상각결의
      if SaveDrpcData <= 0 then
         Exit;
      MessageDlgTimer('감가상각결의 전표작업이 완료되었습니다.');
   end
   else
      // 불용처분
      if ps_Data.ActivePage = ts_Deal then
   begin
      if SaveDealData <= 0 then
         Exit;
      MessageDlgTimer('불용처분결의 전표작업이 완료되었습니다.');
   end;

   bbt_Trs.Enabled := False;
   ts_TrsList.TabVisible := True;
   // 전표저장 후 분개내역으로 포커스 이동 (2005-02-24)
   ps_Data.Activepage := ts_TrsList;
   ps_DataChange(Sender);
end;

procedure TGC1560S.bbt_DeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wMsg: string;
   wSlpNo, wFisMonth, wFisYear: string;
begin
   wFisYear := Copy(DateToStr2(dtp_FisMonth.Date), 1, 4);
   wFisMonth := Copy(DateToStr2(dtp_FisMonth.Date), 5, 2);
   wSlpNo := Replace(pn_SlpNo.Caption, '-', '');

   // 메세지 추가 (2005-02-24)
   if ps_Data.ActivePage = ts_DprcList then
      wMsg := '감가상각결의내역'
   else
      if ps_Data.ActivePage = ts_Deal then
      wMsg := '불용처분결의내역';

   if MessageDlg(wMsg + '을 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   wQuery := TADOQuery.Create(Application);
   wQuery.Connection := GCCmnDMS.ADOConnection1;
   begin_work(wQuery);

   with wQuery do
   begin
      (*감가상각결의*)
      if ps_Data.ActivePage = ts_DprcList then
      begin
         // 전표삭제
         try
            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCSLIPFT                             '
               + '  WHERE FIS_DTE = SUBSTRING(''' + wSlpNo + ''', 1, 8) '
               + '    AND SLP_CD  = SUBSTRING(''' + wSlpNo + ''', 9, 1) '
               + '    AND BIL_NO  = SUBSTRING(''' + wSlpNo + ''',10, 3) '
               + '    AND HOSPI   = ''' + ed_Hospi.Text + '''           ';
            ExecSql;
         except
            on E: Exception do
            begin
               rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('감가상각결의내역 삭제중 전표삭제시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 감가상각결의수정
         try
            CLose;
            Sql.Clear;
            SQL.Text := ' UPDATE GCFXDRPT 											                                                            '
               + '    SET DPRC01 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  1 THEN 0    ELSE DPRC01 END)      '
               + '       ,DPRC02 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  2 THEN 0    ELSE DPRC02 END)      '
               + '       ,DPRC03 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  3 THEN 0    ELSE DPRC03 END)      '
               + '       ,DPRC04 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  4 THEN 0    ELSE DPRC04 END)      '
               + '       ,DPRC05 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  5 THEN 0    ELSE DPRC05 END)      '
               + '       ,DPRC06 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  6 THEN 0    ELSE DPRC06 END)      '
               + '       ,DPRC07 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  7 THEN 0    ELSE DPRC07 END)      '
               + '       ,DPRC08 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  8 THEN 0    ELSE DPRC08 END)      '
               + '       ,DPRC09 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  9 THEN 0    ELSE DPRC09 END)      '
               + '       ,DPRC10 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN 10 THEN 0    ELSE DPRC10 END)      '
               + '       ,DPRC11 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN 11 THEN 0    ELSE DPRC11 END)      '
               + '       ,DPRC12 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN 12 THEN 0    ELSE DPRC12 END)      '
               + '       ,MARK01 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  1 THEN NULL ELSE MARK01 END)      '
               + '       ,MARK02 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  2 THEN NULL ELSE MARK02 END)      '
               + '       ,MARK03 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  3 THEN NULL ELSE MARK03 END)      '
               + '       ,MARK04 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  4 THEN NULL ELSE MARK04 END)      '
               + '       ,MARK05 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  5 THEN NULL ELSE MARK05 END)      '
               + '       ,MARK06 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  6 THEN NULL ELSE MARK06 END)      '
               + '       ,MARK07 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  7 THEN NULL ELSE MARK07 END)      '
               + '       ,MARK08 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  8 THEN NULL ELSE MARK08 END)      '
               + '       ,MARK09 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  9 THEN NULL ELSE MARK09 END)      '
               + '       ,MARK10 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN 10 THEN NULL ELSE MARK10 END)      '
               + '       ,MARK11 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN 11 THEN NULL ELSE MARK11 END)      '
               + '       ,MARK12 = (CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN 12 THEN NULL ELSE MARK12 END)      '
               + ' WHERE FIS_YR  = ''' + wFisYear + '''                                                                  '
               + '   AND HOSPI   = ''' + ed_Hospi.Text + '''                                                             '
               + '   AND CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  1 THEN MARK01                                '
               + '                                                WHEN  2 THEN MARK02                                '
               + '                                                WHEN  3 THEN MARK03                                '
               + '                                                WHEN  4 THEN MARK04                                '
               + '                                                WHEN  5 THEN MARK05                                '
               + '                                                WHEN  6 THEN MARK06                                '
               + '                                                WHEN  7 THEN MARK07                                '
               + '                                                WHEN  8 THEN MARK08                                '
               + '                                                WHEN  9 THEN MARK09                                '
               + '                                                WHEN 10 THEN MARK10                                '
               + '                                                WHEN 11 THEN MARK11                                '
               + '                                                WHEN 12 THEN MARK12 END = ''' + wSlpNo + '''          ';
            ExecSql;
         except
            on E: Exception do
            begin
               rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('감가상각결의내역 삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end
         (* 불용처분결의 *)
      else
         if ps_Data.ActivePage = ts_Deal then
      begin
         // 전표삭제
         try
            Close;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCSLIPFT                             '
               + '  WHERE FIS_DTE = SUBSTRING(''' + wSlpNo + ''', 1, 8) '
               + '    AND SLP_CD  = SUBSTRING(''' + wSlpNo + ''', 9, 1) '
               + '    AND BIL_NO  = SUBSTRING(''' + wSlpNo + ''',10, 3) '
               + '    AND HOSPI   = ''' + ed_Hospi.Text + '''           ';
            ExecSql;
         except
            on E: Exception do
            begin
               rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('감가상각결의내역 삭제중 전표삭제시 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;

         // 불용처분결의삭제
         try
            CLose;
            Sql.Clear;
            SQL.Text := ' DELETE FROM GCSDEALT                                     '
               + '  WHERE DEAL_DTE LIKE  ''' + wFisYear + wFisMonth + ''' + ''%'' '
               + '    AND HOSPI =  ''' + ed_Hospi.Text + '''                  '
               + '    AND SLPNO =  ''' + wSlpNo + '''                          ';
            ExecSql;
         except
            on E: Exception do
            begin
               rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('불용처분결의내역 삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
   end;

   commit_work(wQuery);
   wQuery.Destroy;
   MessageDlg(wMsg + ' 삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
   bbt_selectClick(nil);
end;

procedure TGC1560S.CDSetTrsAfterOpen(DataSet: TDataSet);
var
   tmpCDSet: TADOQuery;
   totDSum, totCSum: Double;
begin
   totDSum := 0;
   totCSum := 0;

   if CDSetTrs.Eof then
      Exit;

   tmpCDSet := TADOQuery.Create(CDSetTrs);
   try
      tmpCDSet.Clone(CDSetTrs);
      tmpCDSet.First;
      while not (tmpCDSet.Eof) do
      begin
         totDSum := totDSum + tmpCDSet.FieldByName('D_MONY').AsFloat;
         totCSum := totCSum + tmpCDSet.FieldByName('C_MONY').AsFloat;

         tmpCDSet.Next;
      end;

      pnlD_MONY.Caption := FloatToStrF(totDSum, ffCurrency, 16, 0);
      pnlC_MONY.Caption := FloatToStrF(totCSum, ffCurrency, 16, 0);
   finally
      tmpCDSet.Close;
      tmpCDSet.Free;
   end;
end;

procedure TGC1560S.CDSetDealCalcFields(DataSet: TDataSet);
var
   Amt: Double;
begin
   (* 처분손액 = (처분금액+감가상각충당금누계) - 취득금액 *)
   Amt := (CDSetDeal.FieldByName('DEAL_MONY').AsFloat +
      CDSetDeal.FieldByName('CURR_DPRC_SUM').AsFloat) -
      CDSetDeal.FieldByName('ACQ_PRC').AsFloat;

   if CDSetDeal.State = dsBrowse then
      CDSetDeal.Edit;

   if Amt > 0 then
      CDSetDeal.FieldByName('CaDealAdd').AsFloat := Amt
   else
      CDSetDeal.FieldByName('CaDealDis').AsFloat := Amt * (-1);
   CDSetMonthCalcFields(DataSet);                 //사업장필드에 값넣음..
end;

procedure TGC1560S.CDSetDealAfterScroll(DataSet: TDataSet);
begin
   CDSetDeal2.Close;
   if CDSetDeal.Eof then
      Exit;

   with CDSetDeal2 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT (CASE '''' WHEN ''0'' THEN '' '' ELSE A.MGTNO END)        MGTNO,               '
         + '        (CASE '''' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR,A.SEQNO) END)  SEQNO,    '
         + '        (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)                                     '
         + '                       ELSE MIN(A.MODEL_NM) || ''외 '' || CONVERT(VARCHAR,COUNT(*)-1) || ''건'' END)  MODEL_NM, '
         + '        (CASE '''' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE END)     DEAL_DTE    ,        '
         + '        (CASE '''' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END) DEAL_CTNT_CD,        '
         + '        (CASE '''' WHEN ''0'' THEN '' '' ELSE D.CODNAME  END)     DEAL_CTNT_NM,        '
         + '        A.ACCT_CD                                            ACCT_CD     ,             '
         + '        ISNULL(SUM(A.DEAL_MONY)   , 0)                       DEAL_MONY   ,             '
         + '        ISNULL(SUM(A.ACQ_PRC  )   , 0)                       ACQ_PRC     ,             '
         + '        ISNULL(SUM(C.PRE_DPRC_SUM), 0)                       PRE_DPRC_SUM,             '
         + '        SUM(ISNULL(C.DPRC01,0) +                                                       '
         + '                                 ISNULL(C.DPRC02,0) +                                  '
         + '                                 ISNULL(C.DPRC03,0) +                                  '
         + '                                 ISNULL(C.DPRC04,0) +                                  '
         + '                                 ISNULL(C.DPRC05,0) +                                  '
         + '                                 ISNULL(C.DPRC06,0) +                                  '
         + '                                 ISNULL(C.DPRC07,0) +                                  '
         + '                                 ISNULL(C.DPRC08,0) +                                  '
         + '                                 ISNULL(C.DPRC09,0) +                                  '
         + '                                 ISNULL(C.DPRC10,0) +                                  '
         + '                                 ISNULL(C.DPRC11,0) +                                  '
         + '                                 ISNULL(C.DPRC12,0) )        CURR_DPRC   ,             '
         + '        SUM(ISNULL(C.PRE_DPRC_SUM, 0) +                                                '
         + '                                 ISNULL(C.DPRC01,0) +                                  '
         + '                                 ISNULL(C.DPRC02,0) +                                  '
         + '                                 ISNULL(C.DPRC03,0) +                                  '
         + '                                 ISNULL(C.DPRC04,0) +                                  '
         + '                                 ISNULL(C.DPRC05,0) +                                  '
         + '                                 ISNULL(C.DPRC06,0) +                                  '
         + '                                 ISNULL(C.DPRC07,0) +                                  '
         + '                                 ISNULL(C.DPRC08,0) +                                  '
         + '                                 ISNULL(C.DPRC09,0) +                                  '
         + '                                 ISNULL(C.DPRC10,0) +                                  '
         + '                                 ISNULL(C.DPRC11,0) +                                  '
         + '                                 ISNULL(C.DPRC12,0) )        CURR_DPRC_SUM             '
         + '  FROM GCFXASDT A,                                                                     '
         + '       GCFXASTT B,                                                                     '
         + '       GCFADYDT C,                                                                     '
         + '       GCFXMGDT E,                                                                     '
         + '      ( SELECT CCD, CODNAME                                                            '
         + '          FROM CCCODEST                                                                '
         + '         WHERE CODEGUBN = ''113''                                                      '
         + '      ) D                                                                              '
         + ' WHERE A.DEAL_DTE  LIKE ''' + Copy(DateToStr2(dtp_FisMonth.Date), 1, 6) + ''' + ''%''        '
         + '   AND A.ACCT_CD   LIKE rtrim(''' + CDSetDeal.FieldByName('ACCT_CD').AsString + ''')+''%'' '
         + '   AND E.ACCT_CD    = A.ACCT_CD                                                        '
         + '   AND B.MGTNO      = A.MGTNO                                                          '
         + '   AND B.HOSPI     LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                           '
         //              + '   AND B.ASSET_KBN  = ''1''                                                            '
      + '   AND C.FIS_YR     = ''' + Copy(DateToStr2(dtp_FisMonth.Date), 1, 4) + '''                  '
         + '   AND C.MGTNO      = A.MGTNO                                                          '
         + '   AND C.SEQNO      = A.SEQNO                                                          '
         + '   AND D.CCD        =* A.DEAL_CTNT_CD                                                  '
         + ' GROUP BY (CASE '''' WHEN ''0'' THEN '' '' ELSE A.MGTNO        END)                    '
         + '         ,(CASE '''' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR,A.SEQNO) END)          '
         + '         ,(CASE '''' WHEN ''0'' THEN '' '' ELSE A.MODEL_NM     END)                    '
         + '         ,(CASE '''' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE     END)                    '
         + '         ,(CASE '''' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END)                    '
         + '         ,(CASE '''' WHEN ''0'' THEN '' '' ELSE D.CODNAME      END)                    '
         + '         , A.ACCT_CD                                                                   ';
      Open;
   end;
end;

procedure TGC1560S.ps_DataChange(Sender: TObject);
var
   sSlpNo: string;
   wFisMonth, wFisYear: string;
begin
   wFisMonth := Copy(DateToStr2(dtp_FisMonth.Date), 5, 2);
   wFisYear := Copy(DateToStr2(dtp_FisMonth.Date), 1, 4);

   try
      (* 관리월보 *)
      if ps_Data.ActivePage = ts_MonthList then
      begin
         pn_SlpNo.Caption := '';
         if CDSetMonth.Active then
            Exit;

         ShowWait(001);
         Application.ProcessMessages;

         with CDSetMonth do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT AA.ACCT_CD                                            ACCT_CD,        ' // 계정과목(자산)
            + '        ISNULL(AA.PRE_TOT  ,0)                                PRE_TOT ,       ' // 자산전월잔액
            + '        ISNULL(AA.CURR_ADD ,0)                                CURR_ADD,       ' // 자산당월증가
            + '        ISNULL(AA.CURR_DIS ,0)                                CURR_DIS,       ' // 자산당월감소
            + '        ISNULL(AA.CURR_TOT ,0)                                CURR_TOT,       ' // 자산당월잔액
            + '        BB.ACCT_CD                                            CACCT_CD,       ' // 계정과목(충당금)
            + '        ISNULL(BB.PRE_TOT  ,0)                                DRPC_PRE,       ' // 감가상각전월잔액
            + '        ISNULL(BB.CURR_ADD ,0)                                DRPC_ADD,       ' // 감가상각당월증가
            + '        ISNULL(BB.CURR_DIS ,0)                                DRPC_DIS,       ' // 감가상각당월감소
            + '        ISNULL(BB.CURR_TOT ,0)                                DRPC_CURR,      ' // 감가상각당월잔액
            + '        ISNULL(AA.CURR_TOT,0) - ISNULL(BB.CURR_TOT,0)         CURR_RSLT       ' // 월말미상각잔액
            + '   FROM                                                                       '
               // 유형자산의 전월말잔액, 당월증가, 당월감소, 당월말잔액을 구하는 INLINEVIEW
            + '      (                                                                       '
               + '        SELECT A.ACCT_CD                                                                                                      ACCT_CD,                          '
               + '              SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM,0) ELSE 0 END)  PRE_TOT, '
               + '              SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MD_SUM ELSE 0 END)     CURR_ADD,                          '
               + '              SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MC_SUM ELSE 0 END)     CURR_DIS,                          '
               + '              SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))                                                                   CURR_TOT                           '
               + '         FROM GCSSSMNT A, GCFXMGDT B                                          '
               + '        WHERE A.FIS_YR       = ''' + wFisYear + '''                               '
               + '          AND A.FIS_MONTH   <= ''' + wFisMonth + '''                              '
               // 유형,무형자산으로 수정 (2005-02-15)
            + '          AND A.ACCT_CD     >  ''12300''                                      ' // 유형자산(12300)보다 큰것들
            + '          AND A.ACCT_CD     <  ''12600''                                      ' // 무형자산(12500)포함
            + '          AND A.HOSPI     LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''           '
               + '          AND A.MGTITEM1    IS NULL                                           '
               + '          AND A.MGTITEM2    IS NULL                                           '
               + '          AND A.MGTITEM3    IS NULL                                           '
               + '          AND A.ACCT_CD   = B.ACCT_CD                                         '
               + '        GROUP BY A.ACCT_CD                                                    '
               + '      )  AA,                                                                  '
               // 유형자산 감가상각누계액의 전월말잔액, 당월증가, 당월감소, 당월말잔액을 구하는 INLINEVIEW
            + '     (                                                                        '
               + '       SELECT C.C_ACCT_CD                   C_ACCT_CD,                        '
               + '              A.ACCT_CD                     ACCT_CD,                          '
               + '              SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN -1 THEN ISNULL(A.MC_SUM,0)-ISNULL(A.MD_SUM,0) ELSE 0 END) PRE_TOT, '
               + '              SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MC_SUM ELSE 0 END)     CURR_ADD,                         '
               + '              SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MD_SUM ELSE 0 END)     CURR_DIS,                         '
               + '              SUM(ISNULL(A.MC_SUM,0) - ISNULL(A.MD_SUM,0))                                                                   CURR_TOT                          '
               + '         FROM GCSSSMNT A, GCFXMGDT B, GCCACCTT C                              '
               + '        WHERE A.FIS_YR       = ''' + wFisYear + '''                               '
               + '          AND A.FIS_MONTH   <= ''' + wFisMonth + '''                              '
               + '          AND A.HOSPI     LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''           '
               + '          AND A.MGTITEM1    IS NULL                                           '
               + '          AND A.MGTITEM2    IS NULL                                           '
               + '          AND A.MGTITEM3    IS NULL                                           '
               + '          AND C.C_ACCT_CD = B.ACCT_CD                                         '
               + '          AND A.ACCT_CD   = C.ACCT_CD                                         '
               + '        GROUP BY C.C_ACCT_CD , A.ACCT_CD                                      '
               + '     )  BB                                                                    '
               + 'WHERE BB.C_ACCT_CD =* AA.ACCT_CD                                              '
               + '  AND AA.ACCT_CD IN (SELECT ACCT_CD FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'')   ';
            Open;
         end;
      end
         (* 월말 감가상각 결의 *)
      else
         if ps_Data.ActivePage = ts_DprcList then
      begin
         if CDSetDprc.Active then
         begin
            if CDSetDprc.FieldByName('SLPNO').AsString <> '' then
            begin
               pn_SlpNo.Caption := CDSetDprc.FieldByName('SLPNO').DisplayText;
               Exit;
            end;
         end;

         ShowWait(001);
         Application.ProcessMessages;

         pn_SlpNo.Caption := '';

         with CDSetDprc do
         begin
            Close;
            SQL.Clear;
            SQL.Text := '  SELECT AA.ACCT_CD                                                          ACCT_CD,               '
               + '         CC.COST_UNT                                                         COST_UNT,              '
               + '         ISNULL(AA.PRE_TOT  ,0)                                              PRE_TOT ,              '
               + '         ISNULL(AA.CURR_ADD ,0)                                              CURR_ADD,              '
               + '         ISNULL(AA.CURR_DIS ,0)                                              CURR_DIS,              '
               + '         ISNULL(AA.CURR_TOT ,0)                                              CURR_TOT,              '
               + '         BB.ACCT_CD                                                          CACCT_CD,              '
               + '         ISNULL(BB.PRE_TOT  ,0)                                              DRPC_PRE,              '
               + '         ISNULL(BB.CURR_ADD ,0)                                              DRPC_ADD,              '
               + '         ISNULL(BB.CURR_DIS ,0)                                              DRPC_DIS,              '
               + '         ISNULL(BB.CURR_TOT ,0)                                              DRPC_CURR,             '
               + '         ISNULL(CC.DPRC_MONY,0)                                              DRPC_MONY,             '
               + '         (CASE ISNULL(DD.SLPNO,'''') WHEN '''' THEN CC.DPRC_MONY ELSE DD.RPLC_MONY END) RPLC_MONY,  '
               + '         DD.SLPNO                                                            SLPNO,                 '
               + '         ISNULL(AA.CURR_TOT,0)-ISNULL(BB.PRE_TOT, 0)-ISNULL(DD.RPLC_MONY,0)  RSLT_MONY,             '
               + '         ISNULL(AA.CURR_TOT,0)-ISNULL(BB.CURR_TOT,0)                         CURR_RSLT              '
               + '    FROM                                                                                            '
               // 유형자산의 전월말잔액, 당월증가, 당월감소, 당월말잔액을 구하는 INLINEVIEW
            + '        (                                                                                           '
               + '           SELECT B.ACCT_CD                                                                                                     ACCT_CD,                            '
               + '                  SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN -1 THEN ISNULL(A.MD_SUM,0)-ISNULL(A.MC_SUM,0) ELSE 0 END) PRE_TOT,  '
               + '                  SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MD_SUM ELSE 0 END)    CURR_ADD,                           '
               + '                  SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MC_SUM ELSE 0 END)    CURR_DIS,                           '
               + '                  SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))                                                                  CURR_TOT                            '
               + '             FROM GCSSSMNT A, GCFXMGDT B                                                            '
               + '            WHERE FIS_YR     = ''' + wFisYear + '''                                                     '
               + '              AND FIS_MONTH <= ''' + wFisMonth + '''                                                    '
               + '              AND HOSPI     LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                               '
               + '              AND MGTITEM1  IS NULL                                                                 '
               + '              AND MGTITEM2  IS NULL                                                                 '
               + '              AND MGTITEM3  IS NULL                                                                 '
               + '              AND A.ACCT_CD *= B.ACCT_CD                                                             '
               + '            GROUP BY B.ACCT_CD                                                                      '
               + '        )  AA,                                                                                      '
               // 유형자산 감가상각누계액의 전월말잔액, 당월증가, 당월감소, 당월말잔액을 구하는 INLINEVIEW
            + '       (                       									                                                   '
               + '           SELECT C.C_ACCT_CD                 C_ACCT_CD,                                            '
               + '                  C.ACCT_CD                   ACCT_CD,                                              '
               + '                  ISNULL(A.PRE_TOT, 0)        PRE_TOT,                                              '
               + '                  ISNULL(A.CURR_ADD,0)        CURR_ADD,                                             '
               + '                  ISNULL(A.CURR_DIS,0)        CURR_DIS,                                             '
               + '                  ISNULL(A.CURR_TOT,0)        CURR_TOT                                              '
               + '            FROM (                                                                                  '
               + '                    SELECT ACCT_CD,                                                                 '
               + '                           SUM(CASE SIGN(CONVERT(NUMERIC,FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN -1 THEN ISNULL(MC_SUM,0)-ISNULL(MD_SUM,0) ELSE 0 END)  PRE_TOT, '
               + '                           SUM(CASE SIGN(CONVERT(NUMERIC,FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN MC_SUM ELSE 0 END) CURR_ADD,                            '
               + '                           SUM(CASE SIGN(CONVERT(NUMERIC,FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN MD_SUM ELSE 0 END) CURR_DIS,                            '
               + '                           SUM(ISNULL(MC_SUM,0) - ISNULL(MD_SUM,0))			                         	 '
               + '                           CURR_TOT                                                                 '
               + '                      FROM GCSSSMNT A                                                               '
               + '                     WHERE FIS_YR = ''' + wFisYear + '''                                                '
               + '                       AND FIS_MONTH <= ''' + wFisMonth + '''                                           '
               + '                       AND HOSPI     LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                      '
               + '                       AND MGTITEM1  IS NULL                                                        '
               + '                       AND MGTITEM2  IS NULL                                                        '
               + '                       AND MGTITEM3  IS NULL                                                        '
               + '                     GROUP BY ACCT_CD                                                               '
               + '                  ) A, GCFXMGDT B, GCCACCTT C                                                       '
               + '            WHERE C.C_ACCT_CD = B.ACCT_CD                                                           '
               + '              AND A.ACCT_CD   =* C.ACCT_CD                                                          '
               + '              AND C.IN_ACCT_YN = ''Y''                                                              '
               + '        )  BB,                                                                                      '
               // 고정자산 감가상각계산액을 구하는 INLINEVIEW
            + '       (                                                                                            '
               + '          SELECT B.ACCT_CD            ACCT_CD ,                                                     '
               + '                 MAX(D.COST_UNT)      COST_UNT,                                                     '
               + '                 SUM(CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  1 THEN C.DPRC01             '
               + '                                                        WHEN  2 THEN C.DPRC02                       '
               + '                                                        WHEN  3 THEN C.DPRC03                       '
               + '                                                        WHEN  4 THEN C.DPRC04                       '
               + '                                                        WHEN  5 THEN C.DPRC05                       '
               + '                                                        WHEN  6 THEN C.DPRC06                       '
               + '                                                        WHEN  7 THEN C.DPRC07                       '
               + '                                                        WHEN  8 THEN C.DPRC08                       '
               + '                                                        WHEN  9 THEN C.DPRC09                       '
               + '                                                        WHEN 10 THEN C.DPRC10                       '
               + '                                                        WHEN 11 THEN C.DPRC11                       '
               + '                                                        WHEN 12 THEN C.DPRC12 END)  DPRC_MONY       '
               + '             FROM GCFXASTT B,                                                                       '
               + '                  GCFXMGDT D,                                                                       '
               + '                  GCFADYDT C                                                                        '
               + '            WHERE C.FIS_YR           = ''' + wFisYear + '''                                             '
               + '              AND B.MGTNO            = C.MGTNO                                                      '
               + '              AND B.HOSPI            LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                      '
               + '              AND D.ACCT_CD          = B.ACCT_CD                                                    '
               + '            GROUP BY B.ACCT_CD                                                                      '
               + '        )  CC,                                                                                      '
               //  고정자산 감가상각 결의 내역을 구하는 INLINEVIEW
            + '       (                                                                                            '
               + '           SELECT ACCT_CD                                            ACCT_CD,                       '
               + '                  SUM(CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  1 THEN DPRC01                  '
               + '                                                         WHEN  2 THEN DPRC02                        '
               + '                                                         WHEN  3 THEN DPRC03                        '
               + '                                                         WHEN  4 THEN DPRC04                        '
               + '                                                         WHEN  5 THEN DPRC05                        '
               + '                                                         WHEN  6 THEN DPRC06                        '
               + '                                                         WHEN  7 THEN DPRC07                        '
               + '                                                         WHEN  8 THEN DPRC08                        '
               + '                                                         WHEN  9 THEN DPRC09                        '
               + '                                                         WHEN 10 THEN DPRC10                        '
               + '                                                         WHEN 11 THEN DPRC11                        '
               + '                                                         WHEN 12 THEN DPRC12 END)  RPLC_MONY,       '
               + '                  MAX(CASE CONVERT(NUMERIC, ''' + wFisMonth + ''') WHEN  1 THEN MARK01                  '
               + '                                                         WHEN  2 THEN MARK02                        '
               + '                                                         WHEN  3 THEN MARK03                        '
               + '                                                         WHEN  4 THEN MARK04                        '
               + '                                                         WHEN  5 THEN MARK05                        '
               + '                                                         WHEN  6 THEN MARK06                        '
               + '                                                         WHEN  7 THEN MARK07                        '
               + '                                                         WHEN  8 THEN MARK08                        '
               + '                                                         WHEN  9 THEN MARK09                        '
               + '                                                         WHEN 10 THEN MARK10                        '
               + '                                                         WHEN 11 THEN MARK11                        '
               + '                                                         WHEN 12 THEN MARK12 END)   SLPNO           '
               + '             FROM GCFXDRPT                                                                          '
               + '            WHERE FIS_YR    = ''' + wFisYear + '''                                                      '
               + '              AND HOSPI LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                                   '
               + '            GROUP BY ACCT_CD                                                                        '
               + '         ) DD                                                                                       '
               + '   WHERE AA.ACCT_CD =* BB.C_ACCT_CD                                                                 '
               + '     AND CC.ACCT_CD =* BB.C_ACCT_CD                                                                 '
               + '     AND DD.ACCT_CD =* BB.C_ACCT_CD                                                                 ';
            Open;
         end;
      end
         (*분개내역*)
      else
         if ps_Data.ActivePage = ts_TrsList then
      begin
         ShowWait(001);
         Application.ProcessMessages;

         sSlpNO := Replace(pn_SlpNo.Caption, '-', '');

         with CDSetTrs do
         begin
            Close;
            Sql.Clear;
            Sql.Text := 'select FIS_DTE,		                  '
               + ' 		  ISNULL(SLP_CD,'' '') SLP_CD,  '
               + '  		  SEQNO,	                      '
               + '  		  ROWNO,		                    '
               + '  		  HOSPI,                        '
               + '  		  VALID,                        '
               + '  		  DET_REQ_NO	,	                '
               + '  		  BUD_AGRE_NO	,	                '
               + '  		  ACCT_CD	,	                    '
               + ' 		  ISNULL(DEPT_CD,'' '') DEPT_CD,'
               + '  		  ISNULL(COST_UNT,'' '') COST_UNT,'
               + '  		  OCC_DTE	,	                    '
               + '  		  REGDTE	,	                    '
               + '  		  REG_USR	,	                    '
               + '  		  UPDT_DTE,	                    '
               + '  		  UPDTPS,	                      '
               + '  		  ISNULL(FUNDS_KND_CD,'' '') FUNDS_KND_CD, '
               + '  		  ISNULL(D_MONY,0)  D_MONY,	    '
               + '  		  ISNULL(C_MONY,0)  C_MONY,	    '
               + '  		  ISNULL(FUNDS_CD,'' '') FUNDS_CD, '
               + '  		  RPLC_SLPNO,	                  '
               + '  		  SLP_ACT_CD,                   '
               + '  		  TITLE	,                       '
               + '  		  ISNULL(VENDOR,'' '') VENDOR,  '
               + '  		  ISNULL(BNK_CD,'' '') BNK_CD,  '
               + '  		  ACCNO	,                       '
               + '  		  MGTNO	,                       '
               + '  		  BIL_CD,                       '
               + '  		  BIL_NO	,                     '
               + '  		  CUR_CD	,                     '
               + '  		  EXC_RAT	,                     '
               + '  		  SDTE	,                       '
               + '  		  EDTE	,                       '
               + '  		  COMMENTS,                     '
               + '  		  SVG_TRS_CD,                   '
               + '  		  MGTITEM1,	                    '
               + '  		  MGTITEM2,                     '
               + '  		  MGTITEM3,                     '
               + '       CHECK_NO                      '
               + '  from GCSLIPFT                      '
               + ' where FIS_DTE = ''' + Copy(sSlpNo, 1, 8) + ''''
               + '   and	SLP_CD  = ''' + Copy(sSlpNo, 9, 1) + ''''
               + '   and	BIL_NO  = ''' + Copy(sSlpNo, 10, 3) + ''''
               + '   and	DEPT_CD LIKE ''%'' '
               + ' order by FIS_DTE, SLP_CD, BIL_NO, ROWNO';
            Open;
            Last;
         end;
      end
         (*처분내역*)
      else
         if ps_Data.ActivePage = ts_Deal then
      begin
         if (CDSetDeal.Active) or (CDSetDealSlp.Active) then
         begin
            if CDSetDealSlp.FieldByName('SLPNO').AsString <> '' then
            begin
               pn_SlpNo.Caption := CDSetDealSlp.FieldByName('SLPNO').DisplayText;
               Exit;
            end;
         end;

         ShowWait(001);
         Application.ProcessMessages;

         DS_Deal.DataSet := CDSetDealSlp;
         DS_Deal2.DataSet := CDSetDealSlp2;
         pn_SlpNo.Caption := '';

         //불용처분 결의명세 테이블의 조회조건 세팅
         with CDSetDealSlp do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.MGTNO END)      MGTNO,                '
               + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR, A.SEQNO) END)  SEQNO,  '
               + '        (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)                                     '
               + '                              ELSE MIN(A.MODEL_NM) || ''외 '' || CONVERT(VARCHAR, COUNT(*)-1) || ''건'' END)  MODEL_NM, '
               + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE     END)    DEAL_DTE    ,    '
               + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END)    DEAL_CTNT_CD,    '
               + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE B.CODNAME      END)    DEAL_CTNT_NM,    '
               + '        A.ACCT_CD                                                ACCT_CD     ,         '
               + '        ISNULL(SUM(A.DEAL_MONY   ), 0)                           DEAL_MONY   ,         '
               + '        ISNULL(SUM(A.ACQ_PRC     ), 0)                           ACQ_PRC     ,         '
               + '        ISNULL(SUM(A.PRE_DPRC_SUM), 0)                           PRE_DPRC_SUM,         '
               + '        ISNULL(SUM(A.CURR_DPRC   ), 0)                           CURR_DPRC   ,         '
               + '        SUM(ISNULL(A.PRE_DPRC_SUM,0)+ ISNULL(A.CURR_DPRC,0) )    CURR_DPRC_SUM,        '
               + '        MAX(A.SLPNO)                             SLPNO                                 '
               + '   FROM GCSDEALT A,                                                                    '
               + '       (                                                                               '
               + '           SELECT CCD, CODNAME                                                         '
               + '             FROM CCCODEST                                                             '
               + '            WHERE CODEGUBN = ''113''                                                   '
               + '       )  B                                                                            '
               + '  WHERE A.DEAL_DTE LIKE ''' + Copy(DateToStr2(dtp_FisMonth.Date), 1, 6) + ''' + ''%''        '
               + '    AND A.ACCT_CD  LIKE ''%''                                                          '
               + '    AND A.HOSPI    LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                           '
               + '    AND B.CCD =* A.DEAL_CTNT_CD                                                        '
               + '  GROUP BY (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.MGTNO END)                         '
               + '          ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR, A.SEQNO) END)       '
               + '          ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.MODEL_NM END)                      '
               + '          ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE END)                      '
               + '          ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END)                  '
               + '          ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE B.CODNAME END)                       '
               + '          ,A.ACCT_CD                                                                   ';
            Open;
         end;

         if CDSetDealSlp.Eof then
         begin
            DS_Deal.DataSet := CDSetDeal;
            DS_Deal2.DataSet := CDSetDeal2;

            //불용처분 명세 조회조건 세팅
            with CDSetDeal do
            begin
               Close;
               Sql.Clear;
               SQL.Text := ' SELECT (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.MGTNO END)        MGTNO,              '
                  + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR,A.SEQNO) END)  SEQNO,   '
                  + '        (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)                                     '
                  + '                       ELSE MIN(A.MODEL_NM) || ''외 '' || CONVERT(VARCHAR,COUNT(*)-1) || ''건'' END)  MODEL_NM, '
                  + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE END)     DEAL_DTE    ,       '
                  + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END) DEAL_CTNT_CD,       '
                  + '        (CASE ''0'' WHEN ''0'' THEN '' '' ELSE D.CODNAME  END)     DEAL_CTNT_NM,       '
                  + '        A.ACCT_CD                                                  ACCT_CD     ,       '
                  + '        ISNULL(SUM(A.DEAL_MONY)   , 0)                             DEAL_MONY   ,       '
                  + '        ISNULL(SUM(A.ACQ_PRC  )   , 0)                             ACQ_PRC     ,       '
                  + '        ISNULL(SUM(C.PRE_DPRC_SUM), 0)                             PRE_DPRC_SUM,       '
                  + '        SUM(ISNULL(C.DPRC01,0) +                                                       '
                  + '                                 ISNULL(C.DPRC02,0) +                                  '
                  + '                                 ISNULL(C.DPRC03,0) +                                  '
                  + '                                 ISNULL(C.DPRC04,0) +                                  '
                  + '                                 ISNULL(C.DPRC05,0) +                                  '
                  + '                                 ISNULL(C.DPRC06,0) +                                  '
                  + '                                 ISNULL(C.DPRC07,0) +                                  '
                  + '                                 ISNULL(C.DPRC08,0) +                                  '
                  + '                                 ISNULL(C.DPRC09,0) +                                  '
                  + '                                 ISNULL(C.DPRC10,0) +                                  '
                  + '                                 ISNULL(C.DPRC11,0) +                                  '
                  + '                                 ISNULL(C.DPRC12,0) )        CURR_DPRC   ,             '
                  + '        SUM(ISNULL(C.PRE_DPRC_SUM, 0) +                                                '
                  + '                                 ISNULL(C.DPRC01,0) +                                  '
                  + '                                 ISNULL(C.DPRC02,0) +                                  '
                  + '                                 ISNULL(C.DPRC03,0) +                                  '
                  + '                                 ISNULL(C.DPRC04,0) +                                  '
                  + '                                 ISNULL(C.DPRC05,0) +                                  '
                  + '                                 ISNULL(C.DPRC06,0) +                                  '
                  + '                                 ISNULL(C.DPRC07,0) +                                  '
                  + '                                 ISNULL(C.DPRC08,0) +                                  '
                  + '                                 ISNULL(C.DPRC09,0) +                                  '
                  + '                                 ISNULL(C.DPRC10,0) +                                  '
                  + '                                 ISNULL(C.DPRC11,0) +                                  '
                  + '                                 ISNULL(C.DPRC12,0) )        CURR_DPRC_SUM             '
                  + '  FROM GCFXASDT A,                                                                     '
                  + '       GCFXASTT B,                                                                     '
                  + '       GCFADYDT C,                                                                     '
                  + '       GCFXMGDT E,                                                                     '
                  + '      ( SELECT CCD, CODNAME                                                            '
                  + '          FROM CCCODEST                                                                '
                  + '         WHERE CODEGUBN = ''113''                                                      '
                  + '      ) D                                                                              '
                  + ' WHERE A.DEAL_DTE  LIKE ''' + Copy(DateToStr2(dtp_FisMonth.Date), 1, 6) + ''' + ''%''        '
                  + '   AND A.ACCT_CD   LIKE ''%''                                                          '
                  + '   AND E.ACCT_CD    = A.ACCT_CD                                                        '
                  + '   AND B.MGTNO      = A.MGTNO                                                          '
                  + '   AND B.HOSPI     LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                           '
                  //                    + '   AND B.ASSET_KBN  = ''1''                                                            '
               + '   AND C.FIS_YR     = ''' + wFisYear + '''                                                 '
                  + '   AND C.MGTNO      = A.MGTNO                                                          '
                  + '   AND C.SEQNO      = A.SEQNO                                                          '
                  + '   AND D.CCD        =* A.DEAL_CTNT_CD                                                  '
                  + ' GROUP BY (CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.MGTNO        END)                   '
                  + '         ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR,A.SEQNO) END)         '
                  + '         ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.MODEL_NM     END)                   '
                  + '         ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE     END)                   '
                  + '         ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END)                   '
                  + '         ,(CASE ''0'' WHEN ''0'' THEN '' '' ELSE D.CODNAME      END)                   '
                  + '         , A.ACCT_CD                                                                   ';
               Open;
            end;
         end
         else
            pn_SlpNo.Caption := CDSetDealSlp.FieldByName('SLPNO').DisplayText;
      end;

   finally
      HideWait;
      bbt_Trs.Enabled := ((pn_SlpNO.Caption = '') and
         (ed_Hospi.Text <> '') and
         ((ps_Data.ActivePage = ts_DprcList) or
         (ps_Data.ActivePage = ts_Deal)));

      bbt_Delete.Enabled := ((pn_SlpNO.Caption <> '') and
         (ed_Hospi.Text <> '') and
         ((ps_Data.ActivePage = ts_DprcList) or
         (ps_Data.ActivePage = ts_Deal)));

      ts_TrsList.TabVisible := ((pn_SlpNo.Caption <> '') and
         (ed_Hospi.Text <> ''));
   end;
end;

procedure TGC1560S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet18.Close;
      CDSet18.Open;
      CDSetAC.Close;
      CDSetAC.Open;
   end;
end;

procedure TGC1560S.FormShow(Sender: TObject);
begin
   ps_Data.OnChange := nil;
   ps_Data.ActivePage := ts_MonthList;
   ps_Data.OnChange := ps_DataChange;
   dtp_FisMonth.Date := StrToDate(gSysDate_1);
   dtp_FisMonthChange(Sender);
end;

procedure TGC1560S.CDSetDeal2CalcFields(DataSet: TDataSet);
var
   Amt: Double;
begin
   (* 처분손익 = (처분금액 + 감가상각누계액 ) - 취득금액 *)
   Amt := (CDSetDeal2.FieldByName('DEAL_MONY').AsFloat +
      CDSetDeal2.FieldByName('CURR_DPRC_SUM').AsFloat) -
      CDSetDeal2.FieldByName('ACQ_PRC').AsFloat;

   if CDSetDeal2.State = dsBrowse then
      CDSetDeal.Edit;

   if Amt > 0 then
      CDSetDeal2.FieldByName('CaDealAdd').AsFloat := Amt
   else
      CDSetDeal2.FieldByName('CaDealDis').AsFloat := (Amt * (-1));
   CDSetMonthCalcFields(DataSet);                 //사업장필드에 값넣음..
end;

procedure TGC1560S.CDSetDealSlpCalcFields(DataSet: TDataSet);
var
   Amt: Double;
begin
   (* 처분손액 = (처분금액+감가상각충당금누계) - 취득금액 *)
   Amt := (CDSetDealSlp.FieldByName('DEAL_MONY').AsFloat +
      CDSetDealSlp.FieldByName('CURR_DPRC_SUM').AsFloat) -
      CDSetDealSlp.FieldByName('ACQ_PRC').AsFloat;

   if CDSetDealSlp.State = dsBrowse then
      CDSetDealSlp.Edit;

   if Amt > 0 then
      CDSetDealSlp.FieldByName('CaDealAdd').AsFloat := Amt
   else
      CDSetDealSlp.FieldByName('CaDealDis').AsFloat := Amt * (-1);

   CDSetMonthCalcFields(DataSet);                 //사업장필드에 값넣음..
end;

procedure TGC1560S.CDSetDealSlp2CalcFields(DataSet: TDataSet);
var
   Amt: Double;
begin
   (* 처분손액 = (처분금액+감가상각충당금누계) - 취득금액 *)
   Amt := (CDSetDealSlp2.FieldByName('DEAL_MONY').AsFloat +
      CDSetDealSlp2.FieldByName('CURR_DPRC_SUM').AsFloat) -
      CDSetDealSlp2.FieldByName('ACQ_PRC').AsFloat;

   if CDSetDealSlp2.State = dsBrowse then
      CDSetDealSlp2.Edit;

   if Amt > 0 then
      CDSetDealSlp2.FieldByName('CaDealAdd').AsFloat := Amt
   else
      CDSetDealSlp2.FieldByName('CaDealDis').AsFloat := Amt * (-1);

   CDSetMonthCalcFields(DataSet);                 //사업장필드에 값넣음..
end;

procedure TGC1560S.CDSetDealSlpAfterScroll(DataSet: TDataSet);
begin
   CDSetDealSlp2.Close;
   if CDSetDealSlp.Eof then
      Exit;

   //불용처분 결의명세 테이블의 조회조건 세팅
   with CDSetDealSlp2 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT (CASE '' '' WHEN ''0'' THEN '' '' ELSE A.MGTNO END)      MGTNO,                '
         + '        (CASE '' '' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR, A.SEQNO) END)  SEQNO,  '
         + '        (CASE COUNT(*) WHEN 1 THEN MIN(A.MODEL_NM)                                     '
         + '                              ELSE MIN(A.MODEL_NM) || ''외 '' || CONVERT(VARCHAR, COUNT(*)-1) || ''건'' END)  MODEL_NM, '
         + '        (CASE '' '' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE     END)    DEAL_DTE    ,    '
         + '        (CASE '' '' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END)    DEAL_CTNT_CD,    '
         + '        (CASE '' '' WHEN ''0'' THEN '' '' ELSE B.CODNAME      END)    DEAL_CTNT_NM,    '
         + '        A.ACCT_CD                                                ACCT_CD     ,         '
         + '        ISNULL(SUM(A.DEAL_MONY   ), 0)                           DEAL_MONY   ,         '
         + '        ISNULL(SUM(A.ACQ_PRC     ), 0)                           ACQ_PRC     ,         '
         + '        ISNULL(SUM(A.PRE_DPRC_SUM), 0)                           PRE_DPRC_SUM,         '
         + '        ISNULL(SUM(A.CURR_DPRC   ), 0)                           CURR_DPRC   ,         '
         + '        SUM(ISNULL(A.PRE_DPRC_SUM,0)+ ISNULL(A.CURR_DPRC,0) )    CURR_DPRC_SUM,        '
         + '        MAX(A.SLPNO)                             SLPNO                                 '
         + '   FROM GCSDEALT A,                                                                    '
         + '       (                                                                               '
         + '           SELECT CCD, CODNAME                                                         '
         + '             FROM CCCODEST                                                             '
         + '            WHERE CODEGUBN = ''113''                                                   '
         + '       )  B                                                                            '
         + '  WHERE A.DEAL_DTE LIKE ''' + Copy(DateToStr2(dtp_FisMonth.Date), 1, 6) + ''' + ''%''        '
         + '    AND A.ACCT_CD  = ''' + CDSetDealSlp.FieldByName('ACCT_CD').AsString + '''              '
         + '    AND A.HOSPI    LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''                           '
         + '    AND B.CCD =* A.DEAL_CTNT_CD                                                        '
         + '  GROUP BY (CASE '' '' WHEN ''0'' THEN '' '' ELSE A.MGTNO END)                         '
         + '          ,(CASE '' '' WHEN ''0'' THEN '' '' ELSE CONVERT(VARCHAR, A.SEQNO) END)       '
         + '          ,(CASE '' '' WHEN ''0'' THEN '' '' ELSE A.MODEL_NM END)                      '
         + '          ,(CASE '' '' WHEN ''0'' THEN '' '' ELSE A.DEAL_DTE END)                      '
         + '          ,(CASE '' '' WHEN ''0'' THEN '' '' ELSE A.DEAL_CTNT_CD END)                  '
         + '          ,(CASE '' '' WHEN ''0'' THEN '' '' ELSE B.CODNAME END)                       '
         + '          ,A.ACCT_CD                                                                   ';
      Open;
   end;
end;

procedure TGC1560S.CDSetDealSlpAfterClose(DataSet: TDataSet);
begin
   CDSetDealSlp2.Close;
   CDSetDeal2.Close;
end;

procedure TGC1560S.CDSetTrsCalcFields(DataSet: TDataSet);
begin
   if CDSetTrs.RecNo > 0 then
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecNo
   else
      CDSetTrs.FieldByName('CaRowNo').Value := CDSetTrs.RecordCount;
end;

procedure TGC1560S.bbt_Print1Click(Sender: TObject);
var
   wFisYear, wFisMonth: string;
begin
   wFisYear := Copy(DateToStr2(dtp_FisMonth.Date), 1, 4);
   wFisMonth := Copy(DateToStr2(dtp_FisMonth.Date), 5, 2);
   try
      ShowWait(005);
      Application.ProcessMessages;

      GC1560R1 := TGC1560R1.Create(Application);
      with GC1560R1 do
      begin
         qrlbl_Hospi.Caption := dblcombx_Hospi.Text;
         qrlbl_Term.Caption := Copy(DateToStr2(dtp_FisMonth.Date), 1, 4) + '년 ' +
            Copy(DateToStr2(dtp_FisMonth.Date), 5, 2) + '월';
         CDSetMonth.Close;
         with CDSetMonth do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' SELECT CC.LEVL, replicate('' '', (CC.LEVL-3)*3) + CC.ACCT_CD + '' '' + CC.ACCT_NM ACCT_NM, ' // 계정과목(자산)
            + '        ISNULL(AA.PRE_TOT  ,0)                                        PRE_TOT ,       ' // 자산전월잔액
            + '        ISNULL(AA.CURR_ADD ,0)                                        CURR_ADD,       ' // 자산당월증가
            + '        ISNULL(AA.CURR_DIS ,0)                                        CURR_DIS,       ' // 자산당월감소
            + '        ISNULL(AA.CURR_TOT ,0)                                        CURR_TOT,       ' // 자산당월잔액
            + '        BB.ACCT_CD                                                    CACCT_CD,       ' // 계정과목(충당금)
            + '        ISNULL(BB.PRE_TOT  ,0)                                        DRPC_PRE,       ' // 감가상각전월잔액
            + '        ISNULL(BB.CURR_ADD ,0)                                        DRPC_ADD,       ' // 감가상각당월증가
            + '        ISNULL(BB.CURR_DIS ,0)                                        DRPC_DIS,       ' // 감가상각당월감소
            + '        ISNULL(BB.CURR_TOT ,0)                                        DRPC_CURR,      ' // 감가상각당월잔액
            + '        ISNULL(AA.CURR_TOT,0) - ISNULL(BB.CURR_TOT,0)                 CURR_RSLT       ' // 월말미상각잔액
            + '   FROM                                                                               '
               // 유형자산의 전월말잔액, 당월증가, 당월감소, 당월말잔액을 구하는 INLINEVIEW
            + '  (                                                                               '
               + '          SELECT A.ACCT_CD                                                                                                      ACCT_CD,                            '
               + '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN -1 THEN ISNULL(A.MD_SUM,0)- ISNULL(A.MC_SUM,0) ELSE 0 END) PRE_TOT,  '
               + '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MD_SUM ELSE 0 END)     CURR_ADD,                           '
               + '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MC_SUM ELSE 0 END)     CURR_DIS,                           '
               + '                 SUM(ISNULL(A.MD_SUM,0) - ISNULL(A.MC_SUM,0))                                                                   CURR_TOT                            '
               + '            FROM GCSSSMNT A, GCFXMGDT B                                               '
               + '           WHERE A.FIS_YR       = ''' + wFisYear + '''                                    '
               + '             AND A.FIS_MONTH   <= ''' + wFisMonth + '''                                   '
               + '             AND A.ACCT_CD     >= ''12300''                                           ' // 유형자산(2200)보다 큰것들
            + '             AND ISNULL(A.HOSPI,''1'') LIKE rtrim(''' + ed_Hospi.Text + ''') + ''%''      '
               + '             AND A.MGTITEM1    IS NULL                                                '
               + '             AND A.MGTITEM2    IS NULL                                                '
               + '             AND A.MGTITEM3    IS NULL                                                '
               + '             AND A.ACCT_CD   *= B.ACCT_CD                                             '
               + '           GROUP BY A.ACCT_CD                                                         '
               + '       )  AA,                                                                         '
               // 유형자산 감가상각누계액의 전월말잔액, 당월증가, 당월감소, 당월말잔액을 구하는 INLINEVIEW
            + '      ( 										                                                           '
               + '          SELECT C.C_ACCT_CD     C_ACCT_CD,                                           '
               + '                 C.ACCT_CD       ACCT_CD,                                             '
               + '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN -1 THEN ISNULL(A.MC_SUM,0)-ISNULL(A.MD_SUM,0) ELSE 0 END)  PRE_TOT, '
               + '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MC_SUM ELSE 0 END)     CURR_ADD,                          '
               + '                 SUM(CASE SIGN(CONVERT(NUMERIC,A.FIS_MONTH)-CONVERT(NUMERIC,''' + wFisMonth + ''')) WHEN  0 THEN A.MD_SUM ELSE 0 END)     CURR_DIS,                          '
               + '                 SUM(ISNULL(A.MC_SUM,0) - ISNULL(A.MD_SUM,0))                                                                   CURR_TOT                           '
               + '            FROM                                                                      '
               + '                 ( SELECT FIS_MONTH, ACCT_CD, MC_SUM, MD_SUM                          '
               + '                     FROM GCSSSMNT  A                                                 '
               + '                    WHERE A.FIS_YR       = ''' + wFisYear + '''                           '
               + '                      AND A.FIS_MONTH   <= ''' + wFisMonth + '''                          '
               + '                      AND ISNULL(A.HOSPI,''1'') LIKE rtrim(''' + ed_Hospi.Text + ''')+''%'''
               + '                      AND A.MGTITEM1    IS NULL                                       '
               + '                      AND A.MGTITEM2    IS NULL                                       '
               + '                      AND A.MGTITEM3    IS NULL                                       '
               + '                  ) A,                                                                '
               + '                    GCFXMGDT B, GCCACCTT C                                            '
               + '           WHERE C.C_ACCT_CD   = B.ACCT_CD                                            '
               + '             AND A.ACCT_CD     =* C.ACCT_CD                                           '
               + '           GROUP BY C.C_ACCT_CD , C.ACCT_CD                                           '
               + '       )  BB ,                                                                        '
               + '       (  SELECT LEVL, ACCT_CD, ACCT_NM                                               '
               + '            FROM GCCACCTT                                                             '
               // 유형,무형자산으로 수정 (2005-02-15)
            + '           WHERE ACCT_CD > ''12300''                                                  '
               + '             AND ACCT_CD < ''12600''                                                  '
               + '       ) CC                                                                           '
               + '  WHERE BB.C_ACCT_CD  =* CC.ACCT_CD                                                   '
               + '    AND AA.ACCT_CD    =* CC.ACCT_CD                                                   '
               + '  ORDER BY CC.ACCT_CD, CC.ACCT_NM, CC.LEVL                                            ';
            Open;
         end;

         HideWait;
         if CDSetMonth.Eof then
            MessageDlg('출력자료가 없습니다.', mtInformation, [mbOK], 0)
         else
            QuickRep1.PreviewModal;
         Free;
      end;
   finally
      GC1560R1 := nil;
      HideWait;
   end;
end;

procedure TGC1560S.bbt_ExcelClick(Sender: TObject);
begin
   if ps_Data.ActivePage = ts_MonthList then
   begin
      if (not CDSetMonth.Active) or (CDSetMonth.RecordCount = 0) then
         Exit;
      CDSToExcel(CDSetMonth);
   end
   else
      if ps_Data.ActivePage = ts_DprcList then
   begin
      if (not CDSetDprc.Active) or (CDSetDprc.RecordCount = 0) then
         Exit;
      CDSToExcel(CDSetDprc);
   end
   else
      if ps_Data.ActivePage = ts_Deal then
   begin
      if (not DS_Deal.DataSet.Active) or (DS_Deal.DataSet.RecordCount = 0) then
         Exit;
      CDSToExcel(TADOQuery(DS_Deal.DataSet));
      if (not DS_Deal2.DataSet.Active) or (DS_Deal2.DataSet.RecordCount = 0) then
         Exit;
      CDSToExcel(TADOQuery(DS_Deal2.DataSet));
   end;
end;

procedure TGC1560S.CDSetMonthCalcFields(DataSet: TDataSet);
var
   sHospi: string;
begin
   sHospi := '';
   sHospi := dblcombx_hospi.Text;
   if dblcombx_hospi.Text = '' then
      sHospi := '(전체)';
   DataSet.FieldByName('CaHospi').AsString := sHospi;
end;

end.

