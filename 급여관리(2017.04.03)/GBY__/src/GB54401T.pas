unit GB54401T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, DBClient,
   ADODB, AdvCombo, ColCombo, Grids, BaseGrid, AdvGrid, NumEdit, DBGrids,
   GradRoundBtn;

type
   TGB54401S = class(TForm)
      bbt_Query: TBitBtn;
      Panel1: TPanel;
      GroupBox1: TGroupBox;
      dtp_Adj_Dt: TDateTimePicker;
      ed_Id: TEdit;
      Label5: TLabel;
      lb_Id: TLabel;
      bbt_Exit: TBitBtn;
      DS1: TDataSource;
      Label45: TLabel;
      StatusBar1: TStatusBar;
      CDSet1: TADOQuery;
      Panel6: TPanel;
      Panel7: TPanel;
      Panel8: TPanel;
      Panel9: TPanel;
      ne_sTotmon: TNumEdit;
      ne_sTotbon: TNumEdit;
      ne_sAppbon: TNumEdit;
      ne_total1: TNumEdit;
      Panel4: TPanel;
      ne_sNontot: TNumEdit;
      Panel10: TPanel;
      Panel11: TPanel;
      Panel12: TPanel;
      ne_total2: TNumEdit;
      ne_sIncded: TNumEdit;
      ne_sRinamt: TNumEdit;
      Panel13: TPanel;
      Panel14: TPanel;
      Panel15: TPanel;
      Panel16: TPanel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Label22: TLabel;
      Panel17: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      ne_sBasded: TNumEdit;
      ne_sSpuamt: TNumEdit;
      ne_sFamded: TNumEdit;
      ne_bonins: TNumEdit;
      ne_sSptype: TNumEdit;
      ne_sByang1: TNumEdit;
      Panel18: TPanel;
      Panel19: TPanel;
      Panel20: TPanel;
      Panel21: TPanel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Label7: TLabel;
      ne_sOldded: TNumEdit;
      ne_sHndded: TNumEdit;
      ne_sWomded: TNumEdit;
      ne_sOldnum: TNumEdit;
      ne_sHndnum: TNumEdit;
      ne_sWomtyp: TNumEdit;
      Panel22: TPanel;
      ne_sRchded: TNumEdit;
      ne_sRchild: TNumEdit;
      Panel23: TPanel;
      ne_sSosded: TNumEdit;
      Panel24: TPanel;
      ne_sPerded: TNumEdit;
      Panel25: TPanel;
      Panel26: TPanel;
      Panel27: TPanel;
      Panel28: TPanel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      ne_sInsded: TNumEdit;
      ne_sMedded: TNumEdit;
      ne_sEduded: TNumEdit;
      Panel29: TPanel;
      ne_sHusded: TNumEdit;
      Panel30: TPanel;
      Panel31: TPanel;
      ne_sGided1: TNumEdit;
      ne_total3: TNumEdit;
      Panel32: TPanel;
      ne_sPyjded: TNumEdit;
      Panel33: TPanel;
      Panel34: TPanel;
      Panel35: TPanel;
      Panel36: TPanel;
      Panel37: TPanel;
      Panel38: TPanel;
      Panel39: TPanel;
      Panel40: TPanel;
      Panel41: TPanel;
      Label23: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      Panel42: TPanel;
      Panel43: TPanel;
      Panel44: TPanel;
      Panel45: TPanel;
      Panel46: TPanel;
      Label27: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Panel47: TPanel;
      Panel48: TPanel;
      Panel49: TPanel;
      Panel50: TPanel;
      Panel51: TPanel;
      Panel53: TPanel;
      ne_sRrincs: TNumEdit;
      ne_sJhtaxd: TNumEdit;
      ne_sSectax: TNumEdit;
      ne_sVenamt: TNumEdit;
      ne_sCarded: TNumEdit;
      ne_11: TNumEdit;
      ne_sStdamt: TNumEdit;
      ne_sOuttax: TNumEdit;
      ne_sSodgam: TNumEdit;
      ne_sJoogam: TNumEdit;
      ne_12: TNumEdit;
      ne_sGamtax: TNumEdit;
      ne_sInctax: TNumEdit;
      ne_13: TNumEdit;
      ne_sHustax: TNumEdit;
      ne_14: TNumEdit;
      ne_sForded: TNumEdit;
      ne_sTded03: TNumEdit;
      Panel54: TPanel;
      Panel55: TPanel;
      Panel56: TPanel;
      Panel57: TPanel;
      Panel58: TPanel;
      Panel59: TPanel;
      Panel60: TPanel;
      Panel61: TPanel;
      ne_sRedtax: TNumEdit;
      ne_sBrdtax: TNumEdit;
      ne_sPrrtax: TNumEdit;
      ne_sTrdtax: TNumEdit;
      ne_sRestax: TNumEdit;
      ne_sBrstax: TNumEdit;
      ne_sPrstax: TNumEdit;
      ne_sTrstax: TNumEdit;
      ne_sNontax: TNumEdit;
      ne_sBrntax: TNumEdit;
      ne_sPrntax: TNumEdit;
      ne_sTrntax: TNumEdit;
      ne_total4: TNumEdit;
      ne_total5: TNumEdit;
      ne_total6: TNumEdit;
      ne_total7: TNumEdit;
      Panel62: TPanel;
      Panel2: TPanel;
      AdvStringGrid1: TAdvStringGrid;
      cb_deptcd: TColumnComboBox;
      bbt_Treeview: TBitBtn;
      Memo1: TMemo;
      ne_sTotBmon: TNumEdit;
      ne_sTotBbon: TNumEdit;
      NumEdit3: TNumEdit;
      NumEdit4: TNumEdit;
      NumEdit5: TNumEdit;
      Panel3: TPanel;
      Panel5: TPanel;
      Panel63: TPanel;
      Panel64: TPanel;
      Panel65: TPanel;
      NumEdit1: TNumEdit;
      Panel66: TPanel;
      NumEdit2: TNumEdit;
      Panel67: TPanel;
      NumEdit6: TNumEdit;
      Panel68: TPanel;
      NumEdit7: TNumEdit;
      dis_name: TEdit;
      ADOQuery1: TADOQuery;
      GradRoundBtn1: TGradRoundBtn;
    NumEdit8: TNumEdit;
    Panel52: TPanel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure ed_IdChange(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_TreeviewClick(Sender: TObject);
      procedure cb_deptcdChange(Sender: TObject);
      procedure AdvStringGrid1ClickCell(Sender: TObject; ARow,
         ACol: Integer);
      procedure AdvStringGrid1ClickSort(Sender: TObject; ACol: Integer);
      procedure GradRoundBtn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
      procedure CDDataSet_CDSet1_Open_Procedure(ADJMT_DT, ID: string);
      procedure Open_DataSet_DisPlay_Procedure;
      procedure Clear_Value_Edit;
      procedure CDDataSet_Open_Procedure(ADJMT_DT, ID, JOBTYPE1_CD: string);
   public
      { Public declarations }
      gJobtype: string;
   end;

var
   GB54401S: TGB54401S;

implementation

uses GBDMT, mUtils, GASPLHT, GB1112T, comfunc, GB5410_2005B, GB5410_2007B,
  GB5410_2009B;

{$R *.DFM}

procedure TGB54401S.FormShow(Sender: TObject);
begin
   {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
      Sql.Add('  WHERE GA_YN IS NOT NULL ');
      Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
      Open;

      cb_deptcd.ComboItems.Clear;
      with cb_deptcd.ComboItems.Add do
      begin
         Strings.Add('전체부서');
         Strings.Add('9999');
      end;
      First;
      while not Eof do
      begin
         with cb_deptcd.ComboItems.Add do
         begin
            Strings.Add(Fields[1].AsString);
            Strings.Add(Fields[0].AsString);
         end;
         Next;
      end;
   end;

   cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept);

end;

procedure TGB54401S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB54401S := nil;
   Action := caFree;
end;

procedure TGB54401S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGB54401S.bbt_QueryClick(Sender: TObject);
begin
   if length(ed_Id.Text) < 5 then
   begin
      ShowMessage('개인번호 5자리를 정확히 입력하십시요.');
      ed_Id.SetFocus;
      Exit;
   end;

   CDDataSet_CDSet1_Open_Procedure(DateToStr2(dtp_Adj_Dt.Date), Trim(ed_Id.Text));
   Clear_Value_Edit;
   Open_DataSet_DisPlay_Procedure;
end;

procedure TGB54401S.ed_IdChange(Sender: TObject);
begin
   {개인번호를 수정하면 ClientDataSet을 close한다.}
   //CDSet1.Active := False;
end;

procedure TGB54401S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(ed_Id.Text) = 5) then
   begin
      bbt_QueryClick(Sender); {5자리이면서 Enter키를 치면 bbt_Query call}
   end;
end;

procedure TGB54401S.CDSet1CalcFields(DataSet: TDataSet);
begin
   (*
     if CDSet1.Active then
     begin
       { 급여총액합계 14-114 }
       CDSet1Ca_Py_Sum.Value  := ( CDSet1NOW_PY_SUM.Value +
                                   CDSet1PRE_PY_SUM.Value +
                                   CDSet1PRE_PY_SUM1.Value );
       { 상여총액합계 15-114 }
       CDSet1Ca_Bns_Sum.Value := ( CDSet1NOW_B_SUM.Value +
                                   CDSet1PRE_B_SUM.Value +
                                   CDSet1PRE_B_SUM2.Value );
       { 현근무지합계 16-111 }
       CDSet1Ca_Now_Sum.Value := ( CDSet1NOW_PY_SUM.Value +
                                   CDSet1NOW_B_SUM.Value  );
       { 전근무지1합계 16-112 }
       CDSet1Ca_Pre_Sum1.Value := ( CDSet1PRE_PY_SUM.Value +
                                    CDSet1PRE_B_SUM.Value  );
       { 전근무지2합계 16-113 }
       CDSet1Ca_Pre_Sum2.Value := ( CDSet1PRE_PY_SUM1.Value +
                                    CDSet1PRE_B_SUM2.Value  );
       { 계 - 합계 16-114 }
       CDSet1Ca_Sum_Sum.Value := ( CDSet1Ca_Py_Sum.Value +
                                   CDSet1Ca_Bns_Sum.Value  );
       { 의료비 3% }
       CDSet1Ca_Medmony.Value := ( CDSet1WKINCM.Value * 0.03 );
       { 기부금 5% }
       CDSet1Ca_Outgo.Value   := ( CDSet1WKINCM_MN.Value * 0.05 );

       { 계 - 결정세액 }
       CDSet1Ca_Dc_Tax.Value := ( CDSet1Incm_Dcsn.Value  +
                                  CDSet1Dc_Spc_Tax.Value +
                                  CDSet1Dc_R_Tax.Value   );
       { 계 - 종(전)근무지 기납부세액 }
       CDSet1Ca_Pre_Tax.Value := ( CDSet1Pre_Jitax.Value +
                                   CDSet1Pre_Jstax.Value +
                                   CDSet1Pre_Jrtax.Value  );
       { 계 - 주(현)근무지 기납부세액 }
       CDSet1Ca_Now_Tax.Value := ( CDSet1Now_Jitax.Value +
                                   CDSet1Now_Jstax.Value +
                                   CDSet1Now_Jrtax.Value  );
       { 계 - 차감징수세액 }
       CDSet1Ca_Gap_Tax.Value := ( CDSet1Gap_Jitax.Value +
                                   CDSet1Gap_Jstax.Value +
                                   CDSet1Gap_Jrtax.Value  );
       { 신용카드 10% }
       { 2000년도부터는 dbed_Credit5의 Visible을 False로,
                        dbed_Ca_Credit의 Visible을 True로 변경해야함.}
       CDSet1Ca_Credit.Value  := ( CDSet1WKINCM_MN.Value * 0.1 );
     end;
    *)
end;

procedure TGB54401S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_F4 then
   begin
      {화면 Clear}
      CDSet1.Active := False;
      ed_ID.Clear;
      ed_ID.SetFocus;
   end
   else if Key = vk_F5 then
   begin
      {ID입력하는 곳으로}
      ed_ID.SelectAll;
      ed_ID.SetFocus;
   end
   else if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5440                                |
#|      Description     : 년말정산테이블을 조회한다. (GB5440T에서 필요함)     |
#|      AUTHOR          : 모름/수정자 김대현                                  |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}

procedure TGB54401S.CDDataSet_CDSet1_Open_Procedure(ADJMT_DT, ID: string);
begin
   with CDSet1 do
   begin
      try
         Sql.Clear;
         Sql.Add(' SELECT  * FROM GBYRADJMT    ');
         Sql.Add(' WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
         Sql.Add('   AND ID = ' + '''' + Trim(ID) + '''       ');
         Memo1.Text := '';
         Memo1.Text := Sql.Text;
         Open;
      finally
      end;
   end;
end;

procedure TGB54401S.bbt_TreeviewClick(Sender: TObject);
var
   nCol, nRow: Integer;
begin
   with ADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT ID,NM FROM GBSALBCT ');
      Sql.Add(' WHERE RET_DT IS  NULL ');
      if Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) <> '' then
      begin
         if Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) <> '9999' then
         begin
            Sql.Add('  AND COST_UNT_CD = ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) + ''' ');
         end;
      end;
      Open;
      if RecordCount > 0 then
      begin
         for nCol := 0 to AdvStringGrid1.ColCount - 1 do
         begin
            for nRow := 1 to AdvStringGrid1.RowCount - 1 do
            begin
               AdvStringGrid1.Cells[nCol, nRow] := '';
            end;
         end;
         First;
         nRow := 1;
         while not Eof do
         begin
            with AdvStringGrid1 do
            begin
               Cells[0, nRow] := IntToStr(nRow);
               Cells[1, nRow] := Trim(Fields[0].AsString);
               Cells[2, nRow] := Trim(Fields[1].AsString);
            end;
            Inc(nRow);
            AdvStringGrid1.RowCount := nRow;
            Next;
         end;

      end;
   end;
end;

procedure TGB54401S.Clear_Value_Edit;
begin
   ///ed_id.Text := '';
   dis_name.Text := '';
   ne_sTotmon.Value := 0;
   ne_sTotbon.Value := 0;
   ne_sTotBmon.Value := 0;
   ne_sTotBbon.Value := 0;
   ne_sNontot.Value := 0;
   ne_total2.Value := 0;
   ne_sIncded.Value := 0;
   ne_sRinamt.Value := 0;
   ne_sBasded.Value := 0;
   ne_sSptype.Value := 0;
   ne_sSpuamt.Value := 0;
   ne_sByang1.Value := 0;
   ne_sFamded.Value := 0;
   ne_sHndnum.Value := 0;
   ne_sWomtyp.Value := 0;
   ne_sOldnum.Value := 0;
   ne_sOldded.Value := 0;
   ne_sRchild.Value := 0;
   ne_sRchded.Value := 0;
   ne_sSosded.Value := 0;
   ne_sPerded.Value := 0;
   ne_sInsded.Value := 0;
   ne_sMedded.Value := 0;
   ne_sEduded.Value := 0;
   ne_sHusded.Value := 0;
   ne_sGided1.Value := 0;
   ne_total3.Value := 0;
   ne_sPyjded.Value := 0;
   ne_sRrincs.Value := 0;
   ne_sJhtaxd.Value := 0;
   ne_sSectax.Value := 0;
   ne_sVenamt.Value := 0;
   ne_sCarded.Value := 0;
   ne_11.Value := 0;
   NumEdit8.Value := 0;   
   ne_sStdamt.Value := 0;
   ne_sOuttax.Value := 0;
   ne_sGamtax.Value := 0;
   ne_sInctax.Value := 0;
   ne_13.Value := 0;
   ne_sHustax.Value := 0;
   ne_14.Value := 0;
   ne_sForded.Value := 0;
   ne_sRedtax.Value := 0;
   ne_sRestax.Value := 0;
   ne_sNontax.Value := 0;
   ne_sRedtax.Value := 0;
   ne_sBrstax.Value := 0;
   ne_sBrntax.Value := 0;
   ne_sRedtax.Value := 0;
   ne_sBrstax.Value := 0;
   ne_sBrntax.Value := 0;
   ne_sTrdtax.Value := 0;
   ne_sTrstax.Value := 0;
   ne_sTrntax.Value := 0;
   ne_sHndded.Value := 0;
   ne_sWomded.Value := 0;
   ne_total1.Value := 0;
   NumEdit4.Value := 0;
   NumEdit2.Value := 0;
   ne_sPrrtax.Value := 0; //현세액 소득세
   ne_sPrstax.Value := 0; //현세액 주민세
   ne_sPrntax.Value := 0; //현세액 농특세

end;

procedure TGB54401S.Open_DataSet_DisPlay_Procedure;
begin
   with CDSet1 do
   begin
      if Trim(Fields[0].AsString) = '' then
         exit;
      ed_Id.Text := FieldByName('ID').AsString;
      //dis_ssn.Text := Copy(FieldByName('SSN').AsString, 1, 6) + '-' + Copy(FieldByName('SSN').AsString, 7, 8);
      dis_name.Text := FieldByName('NM').AsString;

      ne_bonins.Value := 1;
      ne_sTotmon.Value := StrToFloatDef(FieldByName('NOW_P_SUM').AsString, 0);
      ne_sTotbon.Value := StrToFloatDef(FieldByName('NOW_B_SUM').AsString, 0);

      ne_sTotBmon.Value := StrToFloatDef(FieldByName('PRE_P_SUM1').AsString, 0) +
         StrToFloatDef(FieldByName('PRE_P_SUM2').AsString, 0); //종전
      ne_sTotBbon.Value := StrToFloatDef(FieldByName('PRE_B_SUM1').AsString, 0) +
         StrToFloatDef(FieldByName('PRE_B_SUM2').AsString, 0); //종전

      //인정상여
      ne_sAppbon.Value := StrToFloatDef(FieldByName('NOW_PB_SUM').AsString, 0); //
      NumEdit3.Value := StrToFloatDef(FieldByName('PRE_PB_SUM1').AsString, 0) +
         StrToFloatDef(FieldByName('PRE_PB_SUM2').AsString, 0); //

      ///계
      ne_total1.Value := ne_sTotmon.Value + ne_sTotbon.Value + ne_sAppbon.Value;
      NumEdit4.Value := ne_sTotBmon.Value + ne_sTotBbon.Value + NumEdit3.Value;

      //기타비과세
      ne_sNontot.Value := StrToFloatDef(FieldByName('OTHER_TAX').AsString, 0);
      //계
      NumEdit2.Value := NumEdit1.Value + NumEdit5.Value + ne_sNontot.Value;

      ne_total2.Value := StrToFloatDef(FieldByName('WK_P_SUM').AsString, 0); //총급여
      ne_sIncded.Value := StrToFloatDef(FieldByName('WKINCM_D').AsString, 0); //근로소득공제
      ne_sRinamt.Value := StrToFloatDef(FieldByName('WKINCM').AsString, 0); //근로소득금액

      ne_sBasded.Value := StrToFloatDef(FieldByName('G_PERSON').AsString, 0); //본인공제
      ne_sSptype.Value := StrToIntDef(FieldByName('MATE_VAL').AsString, 0); //배우자공제인원
      ne_sSpuamt.Value := StrToFloatDef(FieldByName('G_MATE').AsString, 0); //부녀자공제금액
      ne_sByang1.Value := StrToFloatDef(FieldByName('SPSE_VAL').AsString, 0); //부양가족수
      ne_sFamded.Value := StrToFloatDef(FieldByName('G_SPSE_AMT').AsString, 0); //부양공제금액
      ne_sHndded.Value := StrToFloatDef(FieldByName('A_SPRT_AMT').AsString, 0); //장애자
      ne_sHndnum.Value := StrToFloatDef(FieldByName('SPRT_VAL').AsString, 0); //장애자
      ne_sWomtyp.Value := StrToIntDef(FieldByName('WOMAN_CHK').AsString, 0); //부녀자
      ne_sWomded.Value := StrToFloatDef(FieldByName('A_HUSEH').AsString, 0); //부녀자
      ne_sOldnum.Value := (StrToFloatDef(FieldByName('OLD60_VAL').AsString, 0) +
         StrToFloatDef(FieldByName('OLD70_VAL').AsString, 0)); //경로우대
      ne_sOldded.Value := StrToFloatDef(FieldByName('A_OLD_SAMT').AsString, 0); //경로우대
      ne_sRchild.Value := StrToIntDef(FieldByName('CHILD_VAL').AsString, 0); //자녀양육
      ne_sRchded.Value := StrToFloatDef(FieldByName('A_CHILD_AMT').AsString, 0);
      ne_sSosded.Value := StrToFloatDef(FieldByName('PRIME_AMT').AsString, 0); //소수
      ///----------------------- 기본,추가공제 항목 끝----------------------------//
      ne_sPerded.Value := StrToFloatDef(FieldByName('PENSI_AMT').AsString, 0); //연금보험료
      ne_sInsded.Value := StrToFloatDef(FieldByName('INSURE_AMT').AsString, 0); //보험료
      ne_sMedded.Value := StrToFloatDef(FieldByName('MEDI_AMT').AsString, 0); //의료비
      ne_sEduded.Value := StrToFloatDef(FieldByName('EDUCA_AMT').AsString, 0); //교육비
      ne_sHusded.Value := StrToFloatDef(FieldByName('HFUND_AMT').AsString, 0); //주택자금
      ne_sGided1.Value := StrToFloatDef(FieldByName('GIFT_AMT').AsString, 0); //기부금
      NumEdit6.Value := StrToFloatDef(FieldByName('MARR_AMT').AsString, 0); //혼인,이사,...
      ne_total3.Value := ne_sInsded.Value + ne_sMedded.Value +
         ne_sEduded.Value + ne_sHusded.Value +
         ne_sGided1.Value + NumEdit6.Value;
      ne_sPyjded.Value := StrToFloatDef(FieldByName('STAND_TAX').AsString, 0); //표준

      ne_sRrincs.Value := StrToFloatDef(FieldByName('DED_WKINCM').AsString, 0); //차감소득
      ne_sJhtaxd.Value := StrToFloatDef(FieldByName('JP_INCOM_D').AsString, 0); //개인연금
      ne_sSectax.Value := StrToFloatDef(FieldByName('JS_INCOM_D').AsString, 0); //연금저축
      ne_sVenamt.Value := StrToFloatDef(FieldByName('JT_INCOM_D').AsString, 0); //투자조합
      ne_sCarded.Value := StrToFloatDef(FieldByName('JP_CARD_D').AsString, 0); //신용카드
      ne_11.Value := StrToFloatDef(FieldByName('JP_COMP_D').AsString, 0); //우리사주
      ne_sStdamt.Value := StrToFloatDef(FieldByName('TS_INCOM_D').AsString, 0); //종합소득과세
      ne_sOuttax.Value := StrToFloatDef(FieldByName('CALC_INCOM').AsString, 0); //산출세액
      ne_sGamtax.Value := StrToFloatDef(FieldByName('REMIT_TAX').AsString, 0); //감면세액
      ne_sInctax.Value := StrToFloatDef(FieldByName('WK_INCOM').AsString, 0); //근로소득세액
      ne_13.Value := StrToFloatDef(FieldByName('JNAP_TAX').AsString, 0); //납세조합세액
      ne_sHustax.Value := StrToFloatDef(FieldByName('H_INCOM').AsString, 0); //주택차입금세액
      NumEdit7.Value := StrToFloatDef(FieldByName('GOVE_GIFT').AsString, 0); //정치자금세액공제
      ne_14.Value := StrToFloatDef(FieldByName('STOCK_AMT').AsString, 0); //장기증권
      ne_sForded.Value := StrToFloatDef(FieldByName('NAP_FORE').AsString, 0); //외국인납부세액
      NumEdit8.Value := StrToFloatDef(FieldByName('JR_INCOM_D').AsString, 0); //외국인납부세액

      ne_sRedtax.Value := StrToFloatDef(FieldByName('CALC_JITAX').AsString, 0); //결정세액 소득세
      ne_sRestax.Value := StrToFloatDef(FieldByName('CALC_JSTAX').AsString, 0); //결정세액 주민세
      ne_sNontax.Value := StrToFloatDef(FieldByName('CALC_JRTAX').AsString, 0); //결정세액 농특세

      ne_sBrdtax.Value := StrToFloatDef(FieldByName('PRE_JITAX').AsString, 0); //종전세액 소득세
      ne_sBrstax.Value := StrToFloatDef(FieldByName('PRE_JSTAX').AsString, 0); //종전세액 주민세
      ne_sBrntax.Value := StrToFloatDef(FieldByName('PRE_JRTAX').AsString, 0); //종전세액 농특세

      ne_sPrrtax.Value := StrToFloatDef(FieldByName('NOW_JITAX').AsString, 0); //현세액 소득세
      ne_sPrstax.Value := StrToFloatDef(FieldByName('NOW_JSTAX').AsString, 0); //현세액 주민세
      ne_sPrntax.Value := StrToFloatDef(FieldByName('NOW_JRTAX').AsString, 0); //현세액 농특세

      ne_sTrdtax.Value := StrToFloatDef(FieldByName('GAP_JITAX').AsString, 0); //차감징수세액 소득세
      ne_sTrstax.Value := StrToFloatDef(FieldByName('GAP_JSTAX').AsString, 0); //차감징수세액 주민세
      ne_sTrntax.Value := StrToFloatDef(FieldByName('GAP_JRTAX').AsString, 0); //차감징수세액 농특세

      ne_sTded03.Value := StrToFloatDef(FieldByName('TAX_SUM').AsString, 0); //세액공제계

      ne_total4.Value := StrToFloatDef(FieldByName('CALC_JITAX').AsString, 0) +
         StrToFloatDef(FieldByName('CALC_JSTAX').AsString, 0) +
         StrToFloatDef(FieldByName('CALC_JRTAX').AsString, 0);

      ne_total5.Value := StrToFloatDef(FieldByName('PRE_JITAX').AsString, 0) +
         StrToFloatDef(FieldByName('PRE_JRTAX').AsString, 0) +
         StrToFloatDef(FieldByName('PRE_JSTAX').AsString, 0);

      ne_total6.Value := StrToFloatDef(FieldByName('NOW_JITAX').AsString, 0) +
         StrToFloatDef(FieldByName('NOW_JRTAX').AsString, 0) +
         StrToFloatDef(FieldByName('NOW_JSTAX').AsString, 0);

      ne_total7.Value := StrToFloatDef(FieldByName('GAP_JITAX').AsString, 0) +
         StrToFloatDef(FieldByName('GAP_JRTAX').AsString, 0) +
         StrToFloatDef(FieldByName('GAP_JSTAX').AsString, 0);
   end;

end;

procedure TGB54401S.cb_deptcdChange(Sender: TObject);
begin
   bbt_TreeviewClick(nil);
end;

procedure TGB54401S.AdvStringGrid1ClickCell(Sender: TObject; ARow,
   ACol: Integer);
begin
   if Trim(AdvStringGrid1.Cells[1, AdvStringGrid1.Row]) <> '' then
   begin
      CDDataSet_CDSet1_Open_Procedure(DateToStr2(dtp_Adj_Dt.Date), Trim(AdvStringGrid1.Cells[1, AdvStringGrid1.Row]));
      Clear_Value_Edit;
      Open_DataSet_DisPlay_Procedure;
   end;
end;

procedure TGB54401S.AdvStringGrid1ClickSort(Sender: TObject;
   ACol: Integer);
var
   nRow: Integer;
begin
   for nRow := 1 to AdvStringGrid1.RowCount - 1 do
   begin
      AdvStringGrid1.Cells[0, nRow] := IntToStr(nRow);
   end;
end;

procedure TGB54401S.GradRoundBtn1Click(Sender: TObject);
var
   sDate: string;
   s_RepDt: string;
begin
   sDate := DateToStr2(dtp_Adj_Dt.Date);
   s_RepDt := DateToStr2(NOW);

 if (Copy(sDate, 1, 4) = '2005') or (Copy(sDate, 1, 4) = '2006') then
   begin
   GB5410_2005R := TGB5410_2005R.Create(Application);
   with GB5410_2005R do
   begin
      GB5410_2005R.QuickRep1.PreviewInitialState := wsMaximized;
      CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
      GB5410_2005R.ADOQuery1.Active := True;
      if CDSet1.RecordCount < 1 then
      begin
         Screen.Cursor := crArrow;
         ShowMessage('자료가 없습니다.');
         GB5410_2005R.Close;
         GB5410_2005R.Free;
         Exit;
      end
      else
      begin
         GB5410_2005R.QRLabel109.Caption := Copy(DateToStr2(NOW), 1, 4) + ' 년 ' +
            Copy(DateToStr2(NOW), 5, 2) + ' 월 ' +
            Copy(DateToStr2(NOW), 7, 2) + ' 일 ';
         GB5410_2005R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
         GB5410_2005R.QuickRep1.Preview;
         GB5410_2005R.Close;
      end;
   end;
 end
 else if (Copy(sDate, 1, 4) = '2007') or (Copy(sDate, 1, 4) = '2008')  then
   begin
     GB5410_2007R := TGB5410_2007R.Create(Application);
     with GB5410_2007R do
     begin
        GB5410_2007R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2007R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
        begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2007R.Close;
           GB5410_2007R.Free;
           Exit;
        end
        else
        begin
           GB5410_2007R.QRLabel109.Caption := Copy(DateToStr2(NOW), 1, 4) + ' 년 ' +
              Copy(DateToStr2(NOW), 5, 2) + ' 월 ' +
              Copy(DateToStr2(NOW), 7, 2) + ' 일 ';
           GB5410_2007R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
           GB5410_2007R.QuickRep1.Preview ;

           GB5410_2007R.Close;
        end;
     end;
   end
 else if (Copy(sDate, 1, 4) >= '2009') then
   begin
     GB5410_2009R := TGB5410_2009R.Create(Application);
     with GB5410_2009R do
     begin
        GB5410_2009R.QuickRep1.PreviewInitialState := wsMaximized;
        CDDataSet_Open_Procedure(Trim(sDate), Trim(ed_Id.Text), Trim(gJobtype));
        GB5410_2009R.ADOQuery1.Active := True;
        if CDSet1.RecordCount < 1 then
        begin
           Screen.Cursor := crArrow;
           ShowMessage('자료가 없습니다.');
           GB5410_2009R.Close;
           GB5410_2009R.Free;
           Exit;
        end
        else
        begin
           GB5410_2009R.QRLabel109.Caption := Copy(DateToStr2(NOW), 1, 4) + ' 년 ' +
              Copy(DateToStr2(NOW), 5, 2) + ' 월 ' +
              Copy(DateToStr2(NOW), 7, 2) + ' 일 ';
           GB5410_2009R.QRLabel129.Caption := Copy(DateToStr2(dtp_Adj_Dt.Date), 1, 4);
          GB5410_2009R.QuickRep1.Preview ;
           GB5410_2009R.Close;
        end;
     end;
   end;

end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5410                                |
#|      Description     : 년말정산테이블을 조회한다.(근로소득원천징수영수증용)|
#|      AUTHOR          :                                                     |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}

procedure TGB54401S.CDDataSet_Open_Procedure(ADJMT_DT, ID, JOBTYPE1_CD: string);
begin
   try
      GASPLHS := TGASPLHS.Create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
  if (Copy(Trim(ADJMT_DT),1,4) = '2005') or (Copy(Trim(ADJMT_DT),1,4) = '2006') then
    begin
      with GB5410_2005R.CDSet1 do
      begin
         Sql.Clear;
         Sql.Add('   SELECT     A.*,B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
         Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
         Sql.Add('    WHERE 1 = 1   ');
         if Trim(ID) <> '' then
            Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
         Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
         Sql.Add('    AND CARD_CLS = ''D0''  ');
         Sql.Add('    GROUP BY ID ) C        ');
         Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
         if Trim(ID) <> '' then
            Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
         if Trim(JOBTYPE1_CD) <> '' then
            Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
         Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
         Sql.Add('     AND A.ID *= C.ID  ');
         Sql.Add('    ORDER BY A.ID ');

         Memo1.Text := '';
         Memo1.Text := Sql.Text;
         Open;
      end;
   end
 else if (Copy(Trim(ADJMT_DT),1,4) = '2007') or (Copy(Trim(ADJMT_DT),1,4) = '2008')  then
      begin
        with GB5410_2007R.CDSet1 do
        begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
           // 중간정산자들의 연말정산 내역을 엑셀로 내려받기 위한 일시적 쿼리(2007-02-14 신정선 요청)
           // Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if Trim(JOBTYPE1_CD) <> '' then
              Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');


           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
        end;
      end
    else if  (Copy(Trim(ADJMT_DT),1,4) >= '2009') then
      begin
        with GB5410_2009R.CDSet1 do
        begin
           Sql.Clear;
           Sql.Add('   SELECT     A.*,B.DEPT_NM,DAMT  FROM  GBYRADJMT A, CCDEPART B,');
           Sql.Add('   ( SELECT ID,SUM(ADJMT_AMT) DAMT FROM GBYRADJT_CARD ');
           Sql.Add('    WHERE 1 = 1   ');
           if Trim(ID) <> '' then
              Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''       ');
           Sql.Add('    AND ADJMT_YR = ' + '''' + Copy(Trim(ADJMT_DT),1,4) + '''     ');
           Sql.Add('    AND CARD_CLS = ''D0''  ');
           Sql.Add('    GROUP BY ID ) C        ');

           Sql.Add('   WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
           // 중간정산자들의 연말정산 내역을 엑셀로 내려받기 위한 일시적 쿼리(2007-02-14 신정선 요청)
           // Sql.Add('   WHERE ADJMT_DT LIKE ' + QuotedStr(Copy(Trim(ADJMT_DT),1,4)+'%') + ' ');

           if Trim(ID) <> '' then
              Sql.Add('     AND A.ID = ' + '''' + Trim(ID) + '''       ');
           if Trim(JOBTYPE1_CD) <> '' then
              Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
           Sql.Add('     AND A.COST_UNT_CD *= B.DEPT_CD  ');
           Sql.Add('     AND A.ID *= C.ID  ');


           Memo1.Text := '';
           Memo1.Text := Sql.Text;
           Open;
        end;
      end;
    finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;
end;

procedure TGB54401S.FormCreate(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Adj_Dt.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
   GBDMS.CDSet_Sysdate.Active := False;
end;

end.

