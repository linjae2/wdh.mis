//-------------------------------------------------------------------------------//
//  Form Id     : GE5105S0
//  Description : 월말 재고관리
//  Remark      : 물품코드조회 => 사용부서 재고물품에 등록되어있는 물품만 조회가능
//                                즉, 사용부서가 관리하는 물품만 입력, 조회 가능
//                셋팅:
//                  - 사용량 := 현재고량-실재고량 (사용수량= 불출수량)
//                  - 수신부서 = '',
//                  - 관리부서는 물품에 따라 정해지기때문에 물품코드정보에서 물품으로 단지 참조할 뿐이다.
//                     따라서, 사용부서불출공통/명세 테이블에 셋팅하는 것이 아님.
//                  - 실재고량을 자산관리부 불출물품명세테이블의 청구수량에 셋팅
//                  - 불출구분코드= '4'; // 사용부서 월말 재고관리
//  Table       : 전표 번호,
//                사용부서  불출 공통/명세,
//                사용부서 재고물품,
//                사용부서 일통계(32일자 UPDATE),
//                CDSet_adj의 C_UNT는 물품코드정보의 단위, E_UNT는 사용부서 재고물품의 단위
//
//--------------------------------------------------------------------------------//
unit GE4105T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   StdCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   ComCtrls,
   Buttons,
   ExtCtrls,
   ADODB,
   variants,
   Dialogs,
   DBSumLst;

type
   TGE4105S1 = class(TForm)
      Panel1: TPanel;
      btnClose: TBitBtn;
      btnSave: TBitBtn;
      btnDelete: TBitBtn;
      btn8204: TBitBtn;
      DS_Adj: TDataSource;
      Panel2: TPanel;
      Label8: TLabel;
      dtp_Dte: TDateTimePicker;
      DBNavigator1: TDBNavigator;
      edtUse: TEdit;
      Label2: TLabel;
      stxDept: TStaticText;
      spdMtr: TSpeedButton;
      Label3: TLabel;
      cboAcct: TComboBox;
      Panel4: TPanel;
      dbgd_Adj: TDBGrid;
      CDSet_MtrQry: TADOQuery;
      CDSet_Cloned: TADOQuery;
      CDSet_Adj: TADOQuery;
      CDSetAll: TADOQuery;
      Memo1: TMemo;
      DataSource1: TDataSource;
      CDSet_GEMDPOCT_NO: TADOQuery;
      Panel5: TPanel;
      Label7: TLabel;
      Label11: TLabel;
      Label23: TLabel;
      Label20: TLabel;
      stxTout_cls: TStaticText;
      ed_Seq: TEdit;
      edtDept: TEdit;
      stxYear: TStaticText;
      Label1: TLabel;
      edtFrom: TEdit;
      spdGo: TSpeedButton;
      cbCheck: TCheckBox;
      combxGUBUN: TComboBox;
      Label4: TLabel;
      bbt_Query3: TBitBtn;
      Memo2: TMemo;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure btnCloseClick(Sender: TObject);
      procedure btn8204Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure dbgd_AdjColExit(Sender: TObject);
      procedure btnSaveClick(Sender: TObject);
      procedure CDSet_AdjBeforeClose(DataSet: TDataSet);
      procedure dbgd_AdjKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet_AdjBeforePost(DataSet: TDataSet);
      procedure DS_AdjDataChange(Sender: TObject; Field: TField);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure edtUseExit(Sender: TObject);
      procedure dbgd_AdjEnter(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure spdMtrClick(Sender: TObject);
      procedure dtp_DteChange(Sender: TObject);
      procedure CDSet_AdjNewRecord(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure CDSet_AdjAfterEdit(DataSet: TDataSet);
      procedure spdGoClick(Sender: TObject);
      procedure CDSet_AdjBeforeDelete(DataSet: TDataSet);
      procedure edtUseKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormDestroy(Sender: TObject);
      procedure bbt_Query3Click(Sender: TObject);
      procedure dbgd_AdjDrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure edtFromKeyPress(Sender: TObject; var Key: Char);

   private
      { Private declarations }
      iRecCount: Integer;
      pMsgTitle: PChar;
      fsTOUT_DTE: string;                         //2005-01-13 조정일자
      procedure getMtrQry(aMTR_CD, aMTR_SUBCD: string);
      function selGEMDPOCT_NO(TOUT_DTE: string; SEQ: string = ''): string;
      procedure selGEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ: string);
      procedure ADM_Date_Search_Procedure;
   public
      { Public declarations }
   end;

var
   GE4105S1: TGE4105S1;

implementation

uses DBT1,
   ge1_t_03_c,
   GeFunc,
   GE8204T0,
   DBT9,
   GEWait,
   DBT0,
   geGvalue;

{$R *.DFM}

procedure TGE4105S1.selGEMDPODT(TOUT_CLS, DEPT_CD, YR, SEQ: string);
begin

   with CDSet_Adj do
   begin
      try
         if StrToIntDef(SEQ, 0) = 0 then
            SEQ := '0';
         dtp_Dte.OnChange := nil;
         disableControls;
         Close;
         SQL.Clear;

         Sql.Add(' Select A.TOUT_DTE  A_TOUT_DTE,           ');
         Sql.Add('        A.SEQ       A_SEQ,                '); //2005-01-11
         Sql.Add('        Convert(Int,A.MTR_CNT) A_MTR_CNT, ');
         Sql.Add('        Convert(Int,B.LINE_NO) B_LINE_NO, ');
         Sql.Add('        B.ASSET_CLS B_ASSET_CLS,          ');
         Sql.Add('        B.MTR_CD  B_MTR_CD,               ');
         Sql.Add('        B.MTR_SUBCD B_MTR_SUBCD,          ');
         Sql.Add('        Isnull(Convert(numeric(12,2),B.QTY), 0) QTY, ');

         //Sql.Add('        Isnull(Convert(numeric(12,2),D.B_M_STCK_QTY),0) REAL_STCK, ');

         Sql.Add('        Isnull(Convert(numeric(12,2),B.REAL_STCK),0) REAL_STCK, ');
         Sql.Add('        Isnull(Convert(numeric(12,2),B.REAL_STCK),0) OLD_REAL_STCK, '); //2005-01-13
         Sql.Add('        C.MTR_NM_KOR C_MTR_NM_KOR,        ');
         Sql.Add('        C.FRM_CLS    C_FRM_CLS,           ');
         Sql.Add('        C.MGT_DEPT   C_MGT_DEPT,          ');
         Sql.Add('        C.SZ         C_SZ,                ');
         Sql.Add('      	 C.UNT        C_UNT,               ');
         Sql.Add('        CASE  WHEN (Isnull(Convert(numeric(12,2),B.REAL_STCK),0) > 0) THEN ''1'' ELSE ''0'' END ORDER_SEQ , ');

         //Sql.Add('        Isnull(Convert(numeric(12,2),isnull(D.B_M_STCK_QTY, 0) + isnull(D.ADJ_SUM_QTY, 0)),0)  CURR_STCK_QTY, ');

         Sql.Add('        Isnull(Convert(numeric(12,2),isnull(B.QTY, 0) + isnull(B.REAL_STCK, 0)),0)  CURR_STCK_QTY, ');
         Sql.Add('        Isnull(Convert(numeric(12,2),B.QTY), 0) OLD_QTY, ');
         Sql.Add('	       convert(varchar, '''')			 StateFlag   ');
         Sql.Add(' From GEMDPOCT A, GEMDPODT B, GEMTCDIT C, GEMTSTDT D');
         Sql.Add(' Where A.TOUT_CLS     = B.TOUT_CLS  ');
         Sql.Add('   And A.DEPT_CD      = B.DEPT_CD   ');
         Sql.Add('   And A.YR           = B.YR        ');
         Sql.Add('   And A.SEQ          = B.SEQ       ');
         Sql.Add('   And B.ASSET_CLS    = C.ASSET_CLS ');
         Sql.Add('   And B.MTR_CD       = C.MTR_CD    ');
         Sql.Add('   And B.MTR_SUBCD    = C.MTR_SUBCD ');
         Sql.Add('   And C.BUY_REQ_YN   = ''Y''       ');
         Sql.Add('   And D.ASSET_CLS    = B.ASSET_CLS ');
         Sql.Add('   And D.MTR_CD       = B.MTR_CD    ');
         Sql.Add('   And D.DTE          = ( Select	max(E.DTE) from	GEMTSTDT E ');
         Sql.Add('                      		 where ASSET_CLS    = B.ASSET_CLS');
         Sql.Add('		                         And E.MTR_CD       = B.MTR_CD   ');
         Sql.Add('		                         And E.MTR_SUBCD    = B.MTR_SUBCD');
         Sql.Add('		                         And E.DTE         <= A.TOUT_DTE )');
         Sql.Add('   And A.TOUT_CLS     = ''' + TOUT_CLS + '''');
         Sql.Add('   And A.DEPT_CD      = ''' + DEPT_CD + '''');
         Sql.Add('   And A.YR           = ''' + YR + '''');
         Sql.Add('   And A.SEQ          = ' + SEQ + '');
         Sql.Add(' Order by B.MTR_CD  ');
         Memo1.Text := SQL.Text;
         Open;
         iRecCount := 0;
         if (RecordCount = 0) then
         begin
            ed_seq.Text := '0';
            Exit;
         end;

         try
            iRecCount := CDSet_Adj.FieldByName('B_LINE_NO').Value;
            ed_seq.Text := IntToStr(FieldByName('A_SEQ').AsInteger); //2005-01-11
            if FieldByName('A_TOUT_DTE').AsString <> FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) then
               dtp_Dte.Date := StrToDate(FieldByName('A_TOUT_DTE').AsString);
            btnDelete.Enabled := True;

         except
            iRecCount := 0;
            ed_Seq.Text := '0';
            btnDelete.Enabled := False;
         end;
         First;
      finally
         EnableControls;
         //ADM_Date_Search_Procedure;
      end;
   end;

   spdMtr.Enabled := True;
   btn8204.Enabled := True;

   dbgd_Adj.SetFocus;

end;

(*-----------------------------------------------
함수명 : selGEMDPOCT_NO
개요   : 조정일자에 등록된 실재고 등록 불출번호를 조회한다.
-----------------------------------------------*)

function TGE4105S1.selGEMDPOCT_NO(TOUT_DTE: string; SEQ: string = ''): string;
begin
   Result := '';
   with CDSet_GEMDPOCT_NO do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' select    B.TOUT_CLS                      TOUT_CLS  '#13#10
         + '         , B.DEPT_CD                       DEPT_CD   '#13#10
         + '         , B.YR                            YR        '#13#10
         + '         , B.SEQ                           SEQ       '#13#10
         + '         , B.MTR_CNT                       MTR_CNT   '#13#10
         + '    from   GEMDPOCT B                                '#13#10
         + '   where   B.DEPT_CD     = ''' + edtUse.Text + '''   '#13#10
         + '     and   B.TOUT_CLS in (''D'')                     '#13#10
         + '     and   B.TOUT_DTE    = ''' + TOUT_DTE + '''   '#13#10
         + '     order by B.TOUT_CLS, B.SEQ                      ';

      {$IFDEF DEBUG}
      Memo1.Text := SQL.Text;
      Memo1.Visible := True;
      {$ENDIF}
      Open;
      if RecordCount > 0 then
         Result := IntToStr(FieldByName('SEQ').AsInteger);

   end;
end;

(*-----------------------------------------------
함수명 : getMtrQry
개요   : 재고조정 대상 물품정보를 읽어온다.
특기사항: - 현재일에 이미 실재고등록된 물품은 제외한다.
-----------------------------------------------*)

procedure TGE4105S1.getMtrQry(aMTR_CD, aMTR_SUBCD: string);
begin
   with CDSet_MtrQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' select    A.ASSET_CLS                     A_ASSET_CLS                        ');
      SQL.Add('         , A.MTR_CD                        A_MTR_CD                           ');
      SQL.Add('         , A.MTR_SUBCD                     A_MTR_SUBCD                        ');
      SQL.Add('         , isnull(A.MTR_NM_KOR,A.MTR_NM_ENG2)    A_MTR_NM_KOR                 ');
      SQL.Add('         , A.SZ                            B_SZ                               ');
      SQL.Add('         , A.UNT                           A_UNT                              ');
      SQL.Add('         , isnull(C.B_M_STCK_QTY, 0)       STCKQTY                            ');
      SQL.Add('         ,  CASE WHEN (isnull(C.B_M_STCK_QTY, 0) > 0) THEN ''1'' ELSE ''0'' END ODER_SEQ  ');
      SQL.Add('         , A.FRM_CLS                       B_FRM_CLS                          ');
      SQL.Add('         , A.MGT_DEPT                      A_MGT_DEPT                         ');
      SQL.Add('    from   GEMTCDIT A, GEMTSTDT C                                             ');
      SQL.Add('   where   C.ASSET_CLS    = A.ASSET_CLS                                       ');
      SQL.Add('     and   C.MTR_CD       = A.MTR_CD                                          ');
      SQL.Add('     and   C.MTR_SUBCD    = A.MTR_SUBCD                                       ');
      SQL.Add('     and   C.DTE          =                                                   ');
      SQL.Add('            (select max(CC.DTE)                                               ');
      SQL.Add('               from GEMTSTDT CC                                               ');
      SQL.Add('              where CC.ASSET_CLS    = A.ASSET_CLS                             ');
      SQL.Add('                and CC.MTR_CD       = A.MTR_CD                                ');
      SQL.Add('                and CC.MTR_SUBCD    = A.MTR_SUBCD                             ');
      SQL.Add('                and CC.DTE          <= ''' + Trim(FormatDateTime('YYYY-MM-DD', dtp_Dte.Date)) + '''  ');
      SQL.Add('            )                                                                 ');
      SQL.Add('     and   A.MGT_DEPT    = ''' + Trim(edtUse.Text) + '''                      ');
      SQL.Add('     and   A.ASSET_CLS   = ''1''                                              ');
      SQL.Add('     and   A.MTR_CD      = isnull(rtrim(''' + aMTR_CD + '''), A.MTR_CD)     ');

      ////// 테스트입니다......
      //+ '     and   A.MTR_CD in (''AAP6'',''AAPS'',''FRT'',''PAME5'',''PD'',''PTP4I'')     ' );
      //+ '     and   A.MTR_CD in (''BTA5'',''CFIX'',''FRT'',''PAME5'',''PD'',''PTP4I'')     ' );

      SQL.Add('     and   A.MTR_SUBCD   = isnull(rtrim(''' + aMTR_SUBCD + '''), A.MTR_SUBCD)  ');
      if cboAcct.Items.IndexOf(cboAcct.Text) > -1 then //2005-01-11 계정선택시만 하도록
         SQL.Add('     and   A.ACCT_CD = isnull(rtrim( ''' + Trim(TLabel(cboACCT.Items.Objects[cboAcct.Items.IndexOf(cboAcct.Text)]).Caption) + ''' ), A.ACCT_CD)                 ');
      (* 약품구분이 CCCODEST=166 참조 마약성이 아닌것들만 조회  *)
      if combxGUBUN.ItemIndex = 1 then
      begin
         (* 약품구분이 CCCODEST=166 참조 마약성이 아닌것들만 조회  *)
         SQL.ADD('  And  (A.DRUG_MGT_CLS NOT IN (''1'',''2'',''3'') OR A.DRUG_MGT_CLS IS NULL)   ');
      end
      else
         if combxGUBUN.ItemIndex = 2 then
      begin
         (* 약품구분이 CCCODEST=166 참조 마약성 인것들만 조회  *)
         SQL.ADD('  And  A.DRUG_MGT_CLS IN (''1'',''2'',''3'')                                   ');
      end;
      if cbCheck.Checked then
         SQL.Add(' and C.B_M_STCK_QTY <> 0 ');
      (* 계정과목별 조회로 물품일괄등록시 현재일에 실재고등록된 물품은 제외한다. 2005-01-11*)
      SQL.Add('     and   not exists (select ''Y''                                           ');
      SQL.Add('                         from GEMDPODT  KK , GEMDPOCT JJ                      ');
      SQL.Add('                        where JJ.TOUT_CLS  IN (''D'')                         ');
      SQL.Add('                          and JJ.TOUT_DTE  = ''' + Trim(FormatDateTime('YYYY-MM-DD', dtp_Dte.Date)) + '''  ');
      SQL.Add('                          and KK.TOUT_CLS  = JJ.TOUT_CLS                      ');
      SQL.Add('                          and KK.DEPT_CD   = JJ.DEPT_CD                       ');
      SQL.Add('                          and KK.YR        = JJ.YR                            ');
      SQL.Add('                          and KK.SEQ       = JJ.SEQ                           ');
      SQL.Add('                          and KK.ASSET_CLS = A.ASSET_CLS                      ');
      SQL.Add('                          and KK.MTR_CD    = A.MTR_CD                         ');
      SQL.Add('                          and KK.MTR_SUBCD = A.MTR_SUBCD  )                   ');
      // 물품의 코드 정보 정렬을 물품코드, 물품부 코드로 정리한다.
      SQL.Add('     order by ODER_SEQ DESC, A.MTR_CD, A.MTR_SUBCD    ');

      //parameters.ParamByName('DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
      //parameters.ParamByName('DTE2').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
      //parameters.ParamByName('I_USE_DEPT_CD').Value := edtUse.Text;
      //parameters.ParamByName('I_ACCT_CD').Value := '';
      //if cboAcct.Items.IndexOf(cboAcct.Text) > -1 then //2005-01-11 계정선택시만 하도록
      //     parameters.ParamByName('I_ACCT_CD').Value := TLabel(cboACCT.Items.Objects[cboAcct.Items.IndexOf(cboAcct.Text)]).Caption;

      //{$IFDEF DEBUG}
      Memo2.Text := SQL.Text;
      //Memo2.Visible := True;
//{$ENDIF}
      Open;
      Filtered := False;
      Filter := '';
      if cbCheck.Checked then
         Filter := Filter + '  STCKQTY  <> 0 ';
      Filtered := True;

   end;
end;

procedure TGE4105S1.FormCreate(Sender: TObject);
begin

   edtUse.Text := s_DeptCd;
   edtUseExit(Sender);
   edtDept.Text := edtUse.Text;
   dtp_Dte.Date := Date;
   fsTOUT_DTE := FormatDateTime('YYYY-MM-DD', Date); //2005-01-13
   stxYear.Caption := FormatDateTime('YYYY', Date);

end;

procedure TGE4105S1.FormActivate(Sender: TObject);
var
   i, nPos: Integer;
   sSubCD, sAsset, sCD: string;
begin
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
      Exit;

   GE8204S0.hCallForm := 0;
   ShowWait(5, Self);
   Application.ProcessMessages;

   for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
   begin                                          // 담아온 내용을 수행
      sSubCD := GE8204S0.slMarkItem.Strings[i];   // 자산구분을 가져온다.
      nPos := Pos(':', sSubCD);
      sAsset := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubCD, 1, nPos);

      nPos := Pos(':', sSubCD);                   // 물품코드 7자리
      sCD := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubcd, 1, nPos);
      // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

      with CDSet_Adj do
      begin
         Insert;
         FieldByName('ASSET_CLS').AsString := sAsset;
         FieldByName('MTR_CD').AsString := sCD;
         FieldByName('MTR_SUBCD').AsString := sSubCD;
         dbgd_AdjColExit(dbgd_Adj);
         Post;
      end;
   end;

   HideWait(Self);
end;

procedure TGE4105S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGE4105S1.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4105S1.btn8204Click(Sender: TObject);
begin
   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE4105S1.dbgd_AdjColExit(Sender: TObject);
var
   sAssetCls, sMtrCd, sSubCd: string;
   lsPRE_GEMDPOCT_NO: string;
begin
   lsPRE_GEMDPOCT_NO := '';
   if not (CDSet_Adj.State in [dsEdit, dsInsert]) then
      Exit;

   case dbgd_Adj.SelectedIndex of
      0..1:
         begin
            if dbgd_Adj.Fields[0].Text = '' then
            begin
               MessageDlg('물품코드를 입력하세요!', mtWarning, [mbOK], 0);
               CDSet_Adj.Cancel;
               Exit;
            end;

            sAssetCls := '1';
            sMtrCd := CDSet_Adj.FieldByName('B_MTR_CD').AsString;
            if (CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString = '') then
               CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString := '01';
            sSubCd := CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString;

            getMtrQry(sMtrCd, '');                //재고조정 대상 물품정보를 읽어온다.

            if (CDSet_MtrQry.RecordCount <= 0) then
            begin
               MessageBox(Self.Handle, '해당부서에 재고조정 대상 물품코드가 없습니다.', pMsgTitle, mb_IconInformation);
               Exit;
            end;

            CDSet_Cloned.Clone(CDSet_Adj);
            if CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
               VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
            begin
               MessageBox(Self.Handle, '중복되는 물품코드가 있습니다.', pMsgTitle,
                  mb_IconWarning);
               Exit;
               //            Abort;
            end;

            with CDSet_Adj do
            begin
               FieldByName('B_ASSET_CLS').AsString := sAssetCls;
               FieldByName('C_MTR_NM_KOR').AsString := CDSet_MtrQry.FieldByName('A_MTR_NM_KOR').AsString;
               FieldByName('C_MGT_DEPT').AsString := CDSet_MtrQry.FieldByName('A_MGT_DEPT').AsString;
               FieldByName('C_SZ').AsString := CDSet_MtrQry.FieldByName('B_SZ').AsString;
               FieldByName('C_UNT').AsString := CDSet_MtrQry.FieldByName('A_UNT').AsString;
               FieldByName('C_FRM_CLS').AsString := CDSet_MtrQry.FieldByName('B_FRM_CLS').AsString;
               FieldByName('CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
               FieldByName('REAL_STCK').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
               FieldByName('StateFlag').AsString := 'I'
            end;

            dbgd_Adj.SelectedIndex := 6;          // 실재고량
         end;
   end;                                           // case ends....
end;

procedure TGE4105S1.btnSaveClick(Sender: TObject);
var
   rv, liInx: integer;
   Mst_Save: string;
   ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY,
      oldQTY, REAL_QTY, DMD_QTY, STATE_FLG: Variant;
   liMtr_cnt, NextSEQ: Integer;

   procedure VariantCreate;
   begin
      ASSET_CLS := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      MTR_CD := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      LINE_NO := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      MGT_DEPT := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      QTY := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      oldQTY := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      REAL_QTY := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      DMD_QTY := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
      STATE_FLG := VarArrayCreate([0, CDSet_Adj.RecordCount - 1], VarOleStr);
   end;

begin
   //조정일자로 변경...20050616
   fsTOUT_DTE := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
   liMtr_cnt := 0;
   if (CDSet_Adj.State in [dsEdit, dsInsert]) then
   begin
      CDSet_Adj.Post;
   end;
   if (StrToIntDef(ed_Seq.Text, 0) = 0) then
      Mst_Save := 'I'
   else
      Mst_Save := 'E';

   if (TBitBtn(Sender).Name = 'btnDelete') then
   begin
      if (MessageBox(Self.Handle, '조정번호에 해당하는 모든 자료를 삭제합니다.'#13 +
         '삭제 작업을 계속할까요?', pMsgTitle,
         MB_ICONQUESTION + MB_YESNO) = idNo) then
         Exit;
      Mst_Save := 'D';
   end;

   ShowWait(2, Self);
   Application.ProcessMessages;

   VariantCreate;
   liInx := 0;

   with CDSet_Adj do
   begin
      DisableControls;
      First;
      while not (EOF) do
      begin
         //if (Mst_Save = 'D') then break;

         if (Trim(FieldByName('StateFlag').AsString) <> '') or (Mst_Save = 'D') then
         begin
            // if (FieldByName('QTY').AsFloat = 0) and
            //    (FIeldByName('CURR_STCK_QTY').AsFloat = FIeldByName('REAL_STCK').AsFloat) then //2005-01-13
                 // (FIeldByName('OLD_REAL_STCK').AsFloat = FIeldByName('REAL_STCK').AsFloat) then //2005-01-13
           //  begin
           //       Next;
           //       Continue;
           //  end;

            ASSET_CLS[liInx] := FieldByName('B_ASSET_CLS').AsString;
            MTR_CD[liInx] := FieldByName('B_MTR_CD').AsString;
            MTR_SUBCD[liInx] := FieldByName('B_MTR_SUBCD').AsString;
            LINE_NO[liInx] := FieldByName('B_LINE_NO').AsString;
            MGT_DEPT[liInx] := FieldByName('C_MGT_DEPT').AsString;
            QTY[liInx] := FieldByName('QTY').AsString;
            oldQTY[liInx] := FieldByName('OLD_QTY').AsString;
            if (oldQTY[liInx] = '') then
               oldQTY[liInx] := '0';
            REAL_QTY[liInx] := FieldByName('REAL_STCK').AsString;
            DMD_QTY[liInx] := '0';

            if (TrimRight(FieldByName('StateFlag').AsString) = 'I') then
               STATE_FLG[liInx] := 'I'
            else
               STATE_FLG[liInx] := 'E';

            Inc(liInx);
         end;
         inc(liMtr_cnt);
         Next;
      end;                                        { while end }
      EnableControls;
   end;

   if (liInx <= 0) and (Mst_Save <> 'D') then
   begin
      HideWait(Self);
      MessageBox(Self.Handle, '재고조정한  자료가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
      Exit;
   end;
   // 부서청구건을 불출하는 화면이 아닌경우.
   // GW_STEP, GW_DOCID는 구분자 A값과 함수호출부분 추적을 위한값을 DOCID에 넣어준다.
   NextSEQ := ge1_t_03_040(stxTout_cls.Caption
      , edtDept.Text
      , stxYear.Caption
      , ed_Seq.Text
      , fsTOUT_DTE
      , 'X'
      , liMtr_cnt
      , s_UserId
      , FormatDateTime('YYYY-MM-DD', Now)
      , Mst_Save
      , 'A'                                       // GW_STEP(1)     여기서 강제로 생성시켜주는 불출데이터(부서 청구에 의한 불출데이터가 아님.)
      , 'GE4105S1ge1_t_03_040'                    // GW_DOCID(20)
      , liInx
      , ASSET_CLS
      , MTR_CD
      , MTR_SUBCD
      , LINE_NO
      , MGT_DEPT
      , QTY
      , oldQTY
      , REAL_QTY
      , DMD_QTY
      , STATE_FLG);

   HideWait(Self);
   if NextSEQ <= 0 then
      Exit;
   ed_Seq.Text := IntToStr(NextSEQ);
   MessageBox(Self.Handle, '변경사항이 저장되었습니다.', pMsgTitle, mb_IconInformation);
   if (TBitBtn(Sender).Name = 'btnDelete') then
   begin
      ed_Seq.Text := '';
   end;
   CDSet_Adj.BeforeClose := nil;                  //저장후 재조회일때는 CLose에서 수정여부 체크안하도록
   selGEMDPODT(stxTout_cls.Caption, edtDept.Text, stxYear.Caption, ed_Seq.Text); //내역재조회
   CDSet_Adj.BeforeClose := CDSet_AdjBeforeClose;

end;

procedure TGE4105S1.CDSet_AdjBeforeClose(DataSet: TDataSet);
begin

   //2005-01-13
   btn8204.Enabled := False;
   btnDelete.Enabled := False;
   btnSave.Enabled := False;

   with DataSet do
   begin
      if not Active then
         Exit;
      if State in [dsInsert, dsEdit] then
      begin
         if Trim(FieldByName('B_MTR_CD').AsString) <> '' then
            Post;
      end;
      CDset_Cloned.Clone(CDSet_ADJ);
      with CDSet_Cloned do
      begin
         Clone(CDSet_Adj);
         Filtered := False;
         Filter := '';
         Filtered := True;
         Filtered := False;
         Filter := ' StateFlag = ''I''  or  StateFlag = ''E''  ';
         Filtered := True;

         if RecordCount > 0 then
         begin
            if MessageDlg(fsTOUT_DTE +
               '의 ' + FieldByName('A_SEQ').AsString +
               '번으로 변경중인 실재고 등록내역을  저장하시겠습니까?'
               + #13#10 + #13#10 +
               '[ 저장하지 않을경우 변경정보는 취소됩니다. ]',
               mtConfirmation, [mbYes, mbNo], 0) = mrYes then
            begin
               dtp_dte.Date := StrToDate(FieldByName('A_TOUT_DTE').AsString);
               btnSaveClick(DataSet);
            end;
         end
         else
            fsTOUT_DTE := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
      end;
   end;

end;

procedure TGE4105S1.dbgd_AdjKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case Key of
      vk_Return:
         begin
            PostMessage(dbgd_Adj.Handle, wm_KeyDown, vk_Tab, 0);
            Key := 0;
         end;
      vk_Down:
         if (CDSet_Adj.State = dsInsert) then
            Key := 0;
   end;
end;

procedure TGE4105S1.CDSet_AdjBeforePost(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if (FieldByName('B_MTR_CD').AsString <> '') and
         (FieldByName('C_MTR_NM_KOR').AsString = '') then
      begin
         HideWait(Self);
         MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;

      if (FieldByName('REAL_STCK').AsFloat > 999999999) then
      begin
         HideWait(Self);
         MessageBox(Self.Handle, '실재고량이 너무 큽니다.', pMsgTitle, mb_IconInformation);
         Abort;
         Exit;
      end;
      FieldByName('QTY').AsFloat := FieldByName('CURR_STCK_QTY').AsFloat -
         FieldByName('REAL_STCK').AsFloat;
   end;
end;

procedure TGE4105S1.DS_AdjDataChange(Sender: TObject; Field: TField);
var
   bTF: Boolean;
begin
   bTF := not ((CDSet_Adj.FieldByName('B_MTR_CD').AsString = '') or
      (Trim(CDSet_Adj.FieldByName('StateFlag').AsString) = 'I'));
   dbgd_Adj.Columns[0].ReadOnly := bTF;
   dbgd_Adj.Columns[1].ReadOnly := bTF;
   btnSave.Enabled := True;                       //2005-01-13
   //   dbgd_Adj.Columns[6].ReadOnly := bTF;
end;

procedure TGE4105S1.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Return) then
   begin
      if (ActiveControl is TDBGrid) then
         Exit;
      SelectNext(ActiveControl, True, True);
   end
   else
      if (Key = vk_F12) then
   begin
      if Memo1.Visible then
      begin
         Memo1.Visible := False;
         Memo2.Visible := False;
      end
      else
      begin
         Memo1.Visible := True;
         Memo2.Visible := True;
      end;
   end;
end;

procedure TGE4105S1.edtUseExit(Sender: TObject);
var
   liInx: Integer;
begin
   liInx := 0;
   if Trim(edtUse.Text) = '' then
      Exit;
   stxDept.Caption := GetDeptNm(edtUse.Text);
   if (stxDept.Caption = '') then
   begin
      MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
      edtUse.SetFocus;
   end;
   edtDept.Text := edtUse.Text;

   Memo1.Lines.Clear;

   cboAcct.Items.Clear;
   with DM1.CDSet_ACCT_CD do
   begin
      Close;
      parameters.ParamByName('I_MGT_DEPT_CD').Value := gsPHM; //2005-01-15
      Parameters.ParamByName('I_ASSET_CLS').value := '1'; //2005-02-14
      Open;

      while not (EOF) do
      begin
         liInx := cboAcct.Items.AddObject(FieldByName('ACCT_NM').AsString, TLabel.Create(cboAcct));
         TLabel(cboAcct.Items.Objects[liInx]).Caption := FieldByName('ACCT_CD').AsString;
         Memo1.Lines.Add(TLabel(cboACCT.Items.Objects[liInx]).Caption);

         Next;
      end;
      Close;
   end;

end;

procedure TGE4105S1.dbgd_AdjEnter(Sender: TObject);
begin
   if CDSet_Adj.Active then
      Exit;

   if (edtDept.Text = '') then
   begin
      MessageBox(Self.Handle, '부서를 입력하세요.', pMsgTitle, mb_IconInformation);
      edtUse.SetFocus;
      Exit;
   end;
   // bbt_AdjSearchClick(bbt_AdjSearch);
end;

procedure TGE4105S1.spdMtrClick(Sender: TObject);
begin
   if cboAcct.Text = '' then
      if (MessageBox(Self.Handle, '모든 계정과목 물품들을 조회하십니까?', pMsgTitle, mb_IconQuestion + mb_YesNo) = idNo) then
         Exit;

   try
      if (CDSet_Adj.Active) then
      begin
         if (CDSet_Adj.FieldByName('B_MTR_CD').AsString <> '') and
            (CDSet_Adj.State in [dsEdit, dsInsert]) then
            CDSet_Adj.Post
         else
            CDSet_Adj.Cancel;

         if (StrToIntDef(ed_Seq.Text, 0) > 0) and
            (CDSet_Adj.RecordCount > 0) then
         begin
            (*2001-01-04무조건 새번호로 생성되던거를 현재번호에 추가되도록 수정
              2005-01-11조정일에는 하나의 조정번호로만 처리한다.
            if MessageDlg(' 조회한 물품에 대해 새로운 등록번호를 생성하시겠습니까?' + chr(13) + chr(13) +
                         ' [YES-신규등록번호]   [NO-현재번호] ' , mtConfirmation , [mbYes]+[mbNo], 0) = mrYes then
            begin
              iRecCount   := 0;
              ed_Seq.Text := '0';
              bbt_AdjSearchClick(Sender);
            end;  *)
         end
         else
         begin
            iRecCount := 0;
            ed_Seq.Text := '0';
            //selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, stxYear.Caption , ed_Seq.Text);    //내역재조회
         end;
      end
      else
      begin
         iRecCount := 0;
         //2005-01-26
         ed_Seq.Text := selGEMDPOCT_NO(FormatDateTime('YYYY-MM-DD', dtp_Dte.Date));
         //selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, stxYear.Caption , ed_Seq.Text);    //내역재조회
      end;
      selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, stxYear.Caption, ed_Seq.Text); //내역재조회

      ShowWait(10, Self);
      Application.ProcessMessages;

      with CDSet_MtrQry do
      begin
         getMtrQry('', '');                       //재고조정 대상 물품정보를 읽어온다.
         CDSet_Adj.DisableControls;
         CDSet_Adj.BeforePost := nil;             //2004-08-19 CDSet_AdjBeforePost
         First;
         while not (EOF) do
         begin
            CDSet_Cloned.Clone(CDSet_Adj);
            if CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
               VarArrayOf([FieldByName('A_ASSET_CLS').AsString,
               FieldByName('A_MTR_CD').AsString,
                  FieldByName('A_MTR_SUBCD').AsString]), []) then
            begin
               Next;
               Continue;
            end;

            CDSet_Adj.Append;
            CDSet_Adj.FieldByName('B_ASSET_CLS').AsString := FieldByName('A_ASSET_CLS').AsString;
            CDSet_Adj.FieldByName('B_MTR_CD').AsString := FieldByName('A_MTR_CD').AsString;
            CDSet_Adj.FieldByName('B_MTR_SUBCD').AsString := FieldByName('A_MTR_SUBCD').AsString;
            CDSet_Adj.FieldByName('C_MTR_NM_KOR').AsString := FieldByName('A_MTR_NM_KOR').AsString;
            CDSet_Adj.FieldByName('C_MGT_DEPT').AsString := FieldByName('A_MGT_DEPT').AsString;
            CDSet_Adj.FieldByName('C_SZ').AsString := FieldByName('B_SZ').AsString;
            CDSet_Adj.FieldByName('C_UNT').AsString := FieldByName('A_UNT').AsString;
            CDSet_Adj.FieldByName('C_FRM_CLS').AsString := FieldByName('B_FRM_CLS').AsString;
            CDSet_Adj.FieldByName('CURR_STCK_QTY').AsFloat := FieldByName('STCKQTY').AsFloat;
            CDSet_Adj.FieldByName('REAL_STCK').AsFloat := FieldByName('STCKQTY').AsFloat;
            CDSet_Adj.FieldByName('StateFlag').AsString := 'I';
            //         dbgd_AdjColExit(dbgd_Adj);            2004-08-19 물품에 대한 정보를 이미 조회했는데...colexit에서 다시 조회해서 시간이 오래걸림.
            CDSet_Adj.Post;
            if (CDSet_Adj.State = dsInsert) then
               Break;
            Next;
         end;
         CDSet_Adj.First;
         dbgd_Adj.SelectedIndex := 6;             // 실재고량
         CDSet_Adj.BeforePost := CDSet_AdjBeforePost; //2004-08-19
         CDSet_Adj.EnableControls;
         Close;
      end;
   finally
      HideWait(Self);
   end;
end;

procedure TGE4105S1.dtp_DteChange(Sender: TObject);
begin
   fsTOUT_DTE := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
   {
      //일자에 재고조정내역이 있는지 체크
      lsSEQ := selGEMDPOCT_NO(FormatDateTime('YYYY-MM-DD',dtp_Dte.Date));
      with CDSet_ADJ do
      begin
         //데이터 셋이 닫혀있을경우 open조회
         if Not Active then
         begin
            selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, FormatDateTime('YYYY',dtp_Dte.Date) , lsSEQ);    //내역조회
            Exit;
         end;
         //일자와 기조회된 작업일자가 같을경우 exit
         if FormatDateTime('YYYY-MM-DD',dtp_Dte.Date) = FieldByName('A_TOUT_DTE').AsString then Exit;

         stxYear.Caption := Copy(DateToStr(dtp_Dte.Date),1,4);

         //일자에 재고조정내역이 없고 기존에 실재고 신규등록작업을 하고 있었을경우
         if  (lsSEQ  = '') and (StrToIntDef(ed_Seq.Text,0) = 0) then
         begin
            stxYear.Caption := Copy(DateToStr(dtp_Dte.Date),1,4);
            if (RecordCount > 0 ) then
            begin
               //해당일자의 현재고로 기존에 실재고 등록한 물품의 현재고량을 수정한다.
               BeforePost := nil;
               disableControls;
               First;
               while Not(EOF) do
               begin
                  //재고수량 재 설정
                  getMtrQry(FieldByName('B_MTR_CD').AsString,FieldByName('B_MTR_SUBCD').AsString);
                  if State in [dsEdit, dsInsert] then Post;
                  Edit;
                  FieldByName('CURR_STCK_QTY').AsFloat  := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
                  if FieldByName('QTY').AsFloat = 0 then
                  begin
                     FieldByName('REAL_STCK').AsFloat      := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
                  end
                  else
                  begin
                     FieldByName('QTY').AsFloat :=  FieldByName('CURR_STCK_QTY').AsFloat
                                                 -  FieldByName('REAL_STCK').AsFloat ;
                  end;
                  Next;
               end;
               BeforePost := CDSet_AdjBeforePost;
               enableControls;
               Exit;
            end;
         end;
         selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, FormatDateTime('YYYY',dtp_Dte.Date) , lsSEQ);    //내역조회

      end;
     }
end;

procedure TGE4105S1.CDSet_AdjNewRecord(DataSet: TDataSet);
begin
   dbgd_Adj.SelectedIndex := 0;
   with DataSet do
   begin
      Inc(iRecCount);
      FieldByName('A_TOUT_DTE').AsString := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
      FieldByName('B_LINE_NO').AsInteger := iRecCount;
      FieldByName('StateFlag').Value := 'I';      // insert 될때 Flag 을 삽입...
   end;

end;

procedure TGE4105S1.FormShow(Sender: TObject);
begin
   edtUseExit(nil);                               //2005-01-11
end;

procedure TGE4105S1.CDSet_AdjAfterEdit(DataSet: TDataSet);
begin
   with CDSet_Adj do
   begin
      if Trim(FieldByName('StateFlag').Value) <> 'I' then
         FieldByName('StateFlag').Value := 'E';
   end;
end;

procedure TGE4105S1.spdGoClick(Sender: TObject);
begin
   try
      if not CDSet_ADJ.Active then
         Exit;
      if CDSet_ADJ.Locate('B_MTR_CD', edtFrom.Text, []) then
         dbgd_Adj.SetFocus;
   except
   end;
end;

procedure TGE4105S1.CDSet_AdjBeforeDelete(DataSet: TDataSet);
var
   rv: longint;
begin
   if EndDayCheck(EndDay(edtUse.Text, DateToStr(Date)), dtp_Dte.Date) then
      Abort;                                      // 마감일 채크
   if DataSet.FieldByName('StateFlag').AsString = 'I' then
      Exit;

   if CDSet_Adj.RecordCount = 1 then
   begin
      btnSaveClick(nil);
      Abort;
   end;

   if MessageDlg('물품코드 ' + '''' + dbgd_Adj.Fields[0].Text + '''' + ' 의 조정을 취소하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      // 부서청구건을 불출하는 화면이 아닌경우.
      // GW_STEP, GW_DOCID는 구분자 A값과 함수호출부분 추적을 위한값을 DOCID에 넣어준다.
      rv := ge1_t_03_041(stxTout_cls.Caption,
         edtDept.Text,
         stxYear.Caption,
         ed_Seq.Text,
         '',
         FormatDateTime('YYYY-MM-DD', dtp_Dte.Date),
         IntToStr(CDSet_Adj.RecordCount - 1),
         'X',
         s_UserID,
         FormatDateTime('YYYY-MM-DD', Date),
         IntToStr(CDSet_Adj.FieldByName('B_LINE_NO').AsInteger), 'A', 'AdjBeforeDel');

      if rv <= 0 then
      begin
         MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0);
         Abort;
      end
      else
      begin
         MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

      end;
   end
   else
      abort;
end;

procedure TGE4105S1.edtUseKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      edtUseExit(Sender);
end;

procedure TGE4105S1.FormDestroy(Sender: TObject);
begin
   GE4105S1 := nil;
end;

procedure TGE4105S1.ADM_Date_Search_Procedure;
var
   lsSEQ: string;
begin
   //일자에 재고조정내역이 있는지 체크
   lsSEQ := selGEMDPOCT_NO(FormatDateTime('YYYY-MM-DD', dtp_Dte.Date));
   with CDSet_ADJ do
   begin
      //데이터 셋이 닫혀있을경우 open조회
      if not Active then
      begin
//         selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, FormatDateTime('YYYY', dtp_Dte.Date), lsSEQ); //내역조회
         selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, CDSet_GEMDPOCT_NO.FieldByName('YR').AsString, lsSEQ); //내역조회
         Exit;
      end;
      //일자와 기조회된 작업일자가 같을경우 exit
      if FormatDateTime('YYYY-MM-DD', dtp_Dte.Date) = FieldByName('A_TOUT_DTE').AsString then
         Exit;

      //stxYear.Caption := Copy(DateToStr(dtp_Dte.Date), 1, 4);
      stxYear.Caption := CDSet_GEMDPOCT_NO.FieldByName('YR').AsString;

      //일자에 재고조정내역이 없고 기존에 실재고 신규등록작업을 하고 있었을경우
      if (lsSEQ = '') and (StrToIntDef(ed_Seq.Text, 0) = 0) then
      begin
         stxYear.Caption := Copy(DateToStr(dtp_Dte.Date), 1, 4);
         if (RecordCount > 0) then
         begin
            //해당일자의 현재고로 기존에 실재고 등록한 물품의 현재고량을 수정한다.
            BeforePost := nil;
            disableControls;
            First;
            while not (EOF) do
            begin
               //재고수량 재 설정
               getMtrQry(FieldByName('B_MTR_CD').AsString, FieldByName('B_MTR_SUBCD').AsString);
               if State in [dsEdit, dsInsert] then
                  Post;
               Edit;
               CDSet_ADJ.FieldByName('CURR_STCK_QTY').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
               if CDSet_ADJ.FieldByName('QTY').AsFloat = 0 then
               begin
                  CDSet_ADJ.FieldByName('REAL_STCK').AsFloat := CDSet_MtrQry.FieldByName('STCKQTY').AsFloat;
               end
               else
               begin
                  CDSet_ADJ.FieldByName('QTY').AsFloat := CDSet_ADJ.FieldByName('CURR_STCK_QTY').AsFloat
                     - CDSet_ADJ.FieldByName('REAL_STCK').AsFloat;
               end;
               Next;
            end;
            BeforePost := CDSet_AdjBeforePost;
            enableControls;
            Exit;
         end;
      end;
//      selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, FormatDateTime('YYYY', dtp_Dte.Date), lsSEQ); //내역조회
      selGEMDPODT(stxTout_Cls.Caption, edtDept.Text, CDSet_GEMDPOCT_NO.FieldByName('YR').AsString, lsSEQ); //내역조회
   end;
end;

procedure TGE4105S1.bbt_Query3Click(Sender: TObject);
begin
   ADM_Date_Search_Procedure;
end;

procedure TGE4105S1.dbgd_AdjDrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if ((CDSet_Adj.FieldByName('REAL_STCK').AsInteger = 0) and (CDSet_Adj.FieldByName('QTY').AsInteger = 0)) then
      dbgd_Adj.Canvas.Brush.Color := clActiveBorder
   else
   begin
      if (CDSet_Adj.FieldByName('QTY').AsInteger < 0) then
         dbgd_Adj.Canvas.Brush.Color := clRed
      else
         dbgd_Adj.Canvas.Brush.Color := ClWhite;
   end;
   dbgd_Adj.DefaultDrawColumncell(Rect, DataCol, Column, state);

end;

procedure TGE4105S1.edtFromKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      spdGoClick(nil);
end;

end.

