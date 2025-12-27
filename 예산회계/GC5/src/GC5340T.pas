unit GC5340T;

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
   Db,
   Grids,
   DBGrids,
   StdCtrls,
   DBCtrls,
   Mask,
   ADODB,
   Buttons,
   ComCtrls,
   ExtCtrls,
   Variants;

type
   TGC5340S = class(TForm)
      pn_cond: TPanel;
      Label3: TLabel;
      pn_job: TPanel;
      bbt_save: TBitBtn;
      bbt_Exit: TBitBtn;
      pn_master: TPanel;
      Label5: TLabel;
      Label6: TLabel;
      Label8: TLabel;
      Label11: TLabel;
      Label14: TLabel;
      Label16: TLabel;
      dbed_equip_nm: TDBEdit;
      dbed_Qty: TDBEdit;
      dblcombx_Cur_cd: TDBLookupComboBox;
      dbed_Req_mony: TDBEdit;
      dblcombx_Req_cd: TDBLookupComboBox;
      dbed_Rplc_Fxasset: TDBEdit;
      cbx_single: TCheckBox;
      dbme_Reason: TDBMemo;
      dbme_Purpose: TDBMemo;
      DBGrid1: TDBGrid;
      DS1: TDataSource;
      cbx_chk_yn: TCheckBox;
      DBEdit1: TDBEdit;
      Label9: TLabel;
      Label2: TLabel;
      Label15: TLabel;
      dbed_Comments: TDBEdit;
      up_YR: TUpDown;
      Label1: TLabel;
      Label4: TLabel;
      sttxt_TotReq: TStaticText;
      sttxt_totRnk: TStaticText;
      Label7: TLabel;
      Label10: TLabel;
      ed_YR: TEdit;
      ed_Dept: TEdit;
      dblcombx_dept: TDBLookupComboBox;
      bbt_select: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1LuCUR_EXCRAT: TStringField;
      CDSet1CaALLO_MONY: TFloatField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuCUR_CD: TStringField;
      CDSet1LuCONT_CD: TStringField;
      CDSet1LuREQ_CD: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1SEQNO: TIntegerField;
      CDSet1PRIOR_SEQ: TIntegerField;
      CDSet1RQDTE: TStringField;
      CDSet1VALID: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1BUD_IN_YN: TStringField;
      CDSet1CHK_YN: TStringField;
      CDSet1EQUIP_FRCT_CD: TStringField;
      CDSet1MED_EQUIP_NM: TStringField;
      CDSet1ALLO_MONY: TFloatField;
      CDSet1CUR_CD: TStringField;
      CDSet1REQ_MONY: TFloatField;
      CDSet1REQ_CD: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1CONT_NO: TStringField;
      CDSet1FXASSET_MGTNO: TStringField;
      CDSet1CONT_KND_CD: TStringField;
      CDSet1RNK: TStringField;
      CDSet1SINGLE_YN: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1RPLC_FXASSET_NO: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1HOSPI_NM: TStringField;
      CDSet1BUY_REQ_NO: TStringField;
      CDSet1RECORD_TYPE: TStringField;
      CDSet1REASON: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1QTY: TBCDField;
      StaticText1: TStaticText;
      Label13: TLabel;
      dbed_forin_amt: TDBEdit;
      CDSet1FORIN_AMT: TBCDField;
      BitBtn1: TBitBtn;
    DBCheckBox1: TDBCheckBox;
      procedure bbt_saveClick(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure bbt_selectClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure dblcombx_deptClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DS1StateChange(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSet1CHK_YNChange(Sender: TField);
      procedure BitBtn1Click(Sender: TObject);
   private
      { Private declarations }
      procedure DisplayTotReq;
      function fc_Cdset_ChangeCount: Integer;

   public
      { Public declarations }
   end;

var
   GC5340S: TGC5340S;

implementation
uses GCCommon,
   mUtils,
   GC7DMT,
   GC9003T1;
{$R *.DFM}
//------------------------------------------------------------------------------

function TGC5340S.fc_Cdset_ChangeCount: Integer;
begin
   if CDSet1.Active = False then
   begin
      Result := 0;
      exit;
   end;
   with CDSet1 do
   begin
      if State in [dsEdit, dsInsert] then
         Post;
      DisableControls;
      First;
      while not EOF do
      begin
         if FieldByName('RECORD_TYPE').AsString <> 'Q' then
         begin
            Result := 1;
            exit;
         end;
         Next;
      end;
   end;
   Result := 0;
   CDSet1.EnableControls;
end;
(*---------------------------------------------------------------------
   함수명 : DisplayTotReq
   개요   : 총 요구금액을 display 해준다.
-----------------------------------------------------------------------*)

procedure TGC5340S.DisplayTotReq;
var
   totReq, totRnk: Double;
begin
   totReq := 0;
   totRnk := 0;
   if CDSet1.Eof then
      Exit;

   try
      CDSet1.DisableControls;
      CDSet1.AfterScroll := nil;
      CDSet1.First;
      while not (CDSet1.Eof) do
      begin
         totReq := totReq + CDSet1.FieldByName('REQ_MONY').AsFloat;
         if CDSet1.FieldByName('CHK_YN').AsString = 'Y' then
            totRnk := totRnk + CDSet1.FieldByName('REQ_MONY').AsFloat;

         CDSet1.Next;
      end;

      sttxt_totReq.Caption := FormatFloat('#,##0', (totReq));
      sttxt_totRnk.Caption := FormatFloat('#,##0', (totRnk));
   finally
      CDSet1.First;
      CDSet1.AfterScroll := CDSet1AfterScroll;
      CDSet1.EnableControls;
   end;
end;

procedure TGC5340S.bbt_saveClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;

begin
   if fc_Cdset_ChangeCount = 0 then
      exit;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet1 do
      begin
         if CDSet1.State in [dsInsert, dsEdit] then
            CDSet1.Post;
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            if FieldByName('RECORD_TYPE').AsString = 'E' then
            begin
               lQuery.sql.add(' UPDATE 	GCBMBADT	                                  ');
               lQuery.sql.add(' SET    		                                          ');
               lQuery.sql.add('     HOSPI           = ''' + FieldByName('HOSPI').AsString + ''', ');
               lQuery.sql.add('     PRIOR_SEQ       = ' + IntToStr(FieldByName('PRIOR_SEQ').AsInteger) + ', ');
               lQuery.sql.add('     VALID        	 = ''' + FieldByName('VALID').AsString + ''', ');
               lQuery.sql.add('     REGDTE       	 = CONVERT(VARCHAR(08), GETDATE(), 112),   ');
               lQuery.sql.add('     REG_USR      	 = ''' + gUserId + ''',');
               lQuery.sql.add('     BUD_IN_YN    	 = ''' + FieldByName('BUD_IN_YN').AsString + ''', ');
               lQuery.sql.add('     CHK_YN       	 = ''' + FieldByName('CHK_YN').AsString + ''', ');
               lQuery.sql.add('     EQUIP_FRCT_CD	 = ''' + FieldByName('EQUIP_FRCT_CD').AsString + ''', ');
               lQuery.sql.add('     MED_EQUIP_NM 	 = ''' + FieldByName('MED_EQUIP_NM').AsString + ''', ');
               lQuery.sql.add('     QTY          	 = ' + IntToStr(FieldByName('QTY').AsInteger) + ', ');
               lQuery.sql.add('     CUR_CD       	 = ''' + FieldByName('CUR_CD').AsString + ''', ');
               lQuery.sql.add('     EXC_RAT         = 0, ');
               lQuery.sql.add('     ALLO_MONY       = ' + FloatToStr(FieldByName('ALLO_MONY').AsFloat) + ', ');
               lQuery.sql.add('     FORIN_AMT       = ' + FloatToStr(FieldByName('FORIN_AMT').AsFloat) + ', ');
               lQuery.sql.add('     REQ_MONY     	 = ' + FloatToStr(FieldByName('REQ_MONY').AsFloat) + '  * 1000.0, ');
               lQuery.sql.add('     REQ_CD       	 = ''' + FieldByName('REQ_CD').AsString + ''',');
               lQuery.sql.add('     FUNDS_KND_CD 	 = ''' + FieldByName('FUNDS_KND_CD').AsString + ''',');
               lQuery.sql.add('     CONT_CD      	 = ''' + FieldByName('CONT_CD').AsString + ''',');
               lQuery.sql.add('     PURPOSE      	 = ''' + FieldByName('PURPOSE').AsString + ''',');
               lQuery.sql.add('     BUD_AGRE_NO  	 = ''' + FieldByName('BUD_AGRE_NO').AsString + ''',');
               lQuery.sql.add('     CONT_NO      	 = ''' + FieldByName('CONT_NO').AsString + ''',');
               lQuery.sql.add('     FXASSET_MGTNO	 = ''' + FieldByName('FXASSET_MGTNO').AsString + ''',');
               lQuery.sql.add('     CONT_KND_CD  	 =  CONVERT(NUMERIC(10), ISNULL(''' + FieldByName('CONT_KND_CD').AsString + ''', ''0'')),');
               lQuery.sql.add('     RNK	        	 = ''' + FieldByName('RNK').AsString + ''',');
               lQuery.sql.add('     COMMENTS	       = ''' + FieldByName('COMMENTS').AsString + ''',');
               lQuery.sql.add('     REASON		    = ''' + FieldByName('REASON').AsString + ''',');
               lQuery.sql.add('     SINGLE_YN       = ''' + FieldByName('SINGLE_YN').AsString + ''',');
               lQuery.sql.add('     RPLC_FXASSET_NO = ' + QuotedStr(FieldByName('RPLC_FXASSET_NO').AsString));
               lQuery.sql.add(' WHERE                                                         ');
               lQuery.sql.add('       FIS_YR        = ''' + FieldByName('FIS_YR').AsString + '''');
               lQuery.sql.add('   AND COST_UNT      = ''' + FieldByName('COST_UNT').AsString + '''');
               lQuery.sql.add('   AND PRIOR_SEQ     = ' + IntToStr(FieldByName('PRIOR_SEQ').AsInteger) + ' ');

               SQLWriter(lQuery);

               lQuery.ExecSQL;
            end;
            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet1.Close;
   CDSet1.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
   bbt_selectClick(Sender);

end;

procedure TGC5340S.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
   DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
   //필드의 상태에 따라 그리드의 색깔을 바꾼다.
   if Column.ReadOnly then
      Column.Color := $00DADADA
   else
      Column.Color := clWindow;
end;

procedure TGC5340S.DBGrid1DblClick(Sender: TObject);
var
   curRec: TBookMark;
begin
   if (gUserDept <> gsPL) and (gUserID <> gsAdmin) then
      Exit;                                       //예산과가 아니면 Exit;
   if DBGrid1.SelectedField <> CDSet1.FieldByName('CHK_YN') then
      Exit;

   if CDSet1.State = dsBrowse then
      CDSet1.Edit;

   if CDSet1.FieldByName('CHK_YN').AsString = 'Y' then
   begin
      CDSet1.FieldByName('CHK_YN').AsString := 'N';
      cbx_Chk_yn.Checked := False;
   end
   else
   begin
      CDSet1.FieldByName('CHK_YN').AsString := 'Y';
      cbx_Chk_yn.Checked := True;
   end;

   CDSet1.Post;
   curRec := CDSet1.GetBookMark;
   DisplayTotReq;                                 //합계금액 재설정
   CDSet1.GotoBookMark(curRec);

end;

procedure TGC5340S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if FieldByName('CHK_YN').AsString = 'Y' then
         cbx_Chk_yn.Checked := True
      else
         cbx_Chk_yn.Checked := False;
      if gUserDept = gsPL then
         DBGrid1.SelectedField := CDSet1.FieldByName('CHK_YN')
      else
         DBGrid1.SelectedField := CDSet1.FieldByName('RNK');
   end;
end;

procedure TGC5340S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (not (CDSet1.State in [dsInsert, dsEdit])) or (fc_Cdset_ChangeCount < 1) then
      Exit;

   case MessageDlg('수정된 사항을 저장하시겠습니까?',
      mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes: bbt_SaveClick(Sender);
      mrCancel:
         begin
            DBGrid1.SetFocus;
            CanClose := False;
            Exit;
         end;
   end;
end;

procedure TGC5340S.bbt_selectClick(Sender: TObject);
var
   st_dept: string;
begin
   st_dept := Trim(ed_Dept.Text) + '%';

   try
      ShowWait(001);
      Application.ProcessMessages;

      CDSet1.DisableControls;
      CDSet1.Active := False;

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' 	SELECT 	A.FIS_YR                                            FIS_YR,     ');
         Sql.Add('           A.HOSPI                                             HOSPI,      ');
         Sql.Add('           A.COST_UNT                                          COST_UNT,   ');
         Sql.Add('           A.SEQNO                                             SEQNO,       ');
         Sql.Add('           A.PRIOR_SEQ                                         PRIOR_SEQ,   ');
         Sql.Add('           A.RQDTE                                             RQDTE,       ');
         Sql.Add('           A.VALID                                             VALID,       ');
         Sql.Add('           A.REGDTE                                            REGDTE,      ');
         Sql.Add('           A.REG_USR                                           REG_USR,     ');
         Sql.Add('           A.BUD_IN_YN                                         BUD_IN_YN,    ');
         Sql.Add('           A.CHK_YN                                            CHK_YN,       ');
         Sql.Add('           A.EQUIP_FRCT_CD                                     EQUIP_FRCT_CD,  ');
         Sql.Add('           A.MED_EQUIP_NM                                      MED_EQUIP_NM ,   ');
         Sql.Add('           ISNULL(A.QTY,0)                                     QTY,             ');
         Sql.Add('           ISNULL(A.ALLO_MONY, 0)                              ALLO_MONY,       ');
         Sql.Add('           A.CUR_CD                                            CUR_CD	,        ');
         Sql.Add('           ISNULL(A.REQ_MONY, 0) / 1000                        REQ_MONY,        ');
         Sql.Add('           ISNULL(A.FORIN_AMT, 0)                              FORIN_AMT,        ');
         Sql.Add('           A.REQ_CD                                            REQ_CD,           ');
         Sql.Add('           A.FUNDS_KND_CD                                      FUNDS_KND_CD,     ');
         Sql.Add('           A.CONT_CD                                           CONT_CD ,         ');
         Sql.Add('           A.PURPOSE                                           PURPOSE ,          ');
         Sql.Add('           A.BUD_AGRE_NO                                       BUD_AGRE_NO ,      ');
         Sql.Add('           A.CONT_NO                                           CONT_NO ,          ');
         Sql.Add('           A.FXASSET_MGTNO                                     FXASSET_MGTNO,     ');
         Sql.Add('           CONVERT(VARCHAR(4),A.CONT_KND_CD)                   CONT_KND_CD  ,     ');
         Sql.Add('           A.RNK                                               RNK	   ,           ');
         Sql.Add('           A.COMMENTS                                          COMMENTS     ,     ');
         Sql.Add('           A.REASON                                            REASON       ,     ');
         Sql.Add('           A.SINGLE_YN                                         SINGLE_YN    ,     ');
         Sql.Add('           A.RPLC_FXASSET_NO                                   RPLC_FXASSET_NO,   ');
         Sql.Add('           B.DEPT_NM                                           COST_NM      ,     ');
         Sql.Add('           C.CODNAME                                           HOSPI_NM     ,     ');
         Sql.Add('           A.BUY_REQ_NO                                        BUY_REQ_NO,        ');
         Sql.Add('           ''Q''                                               RECORD_TYPE        ');
         Sql.Add('    FROM GCBMBADT A, CCDEPART B, CCCODEST C, CCDEPART_CON D   ');
         Sql.Add('   WHERE A.FIS_YR = ''' + ed_Yr.Text + '''');
         Sql.Add('     AND A.COST_UNT = D.DEPT_CD ');
         Sql.Add('     AND ( ''' + st_dept + ''' IN (D.DEPT1, D.DEPT2, D.DEPT3, D.DEPT4, D.DEPT5, D.DEPT6) ');
         Sql.Add('           OR A.COST_UNT LIKE ''' + st_dept + ''' )');
         Sql.Add('     AND A.COST_UNT = B.DEPT_CD ');
         Sql.Add('     AND C.CODEGUBN = ''101''   ');
         Sql.Add('     AND C.CCD      = A.HOSPI  ');
         Sql.Add('  ORDER BY A.COST_UNT,  A.PRIOR_SEQ ');

         SQLWriter(CDSet1);

         Open;
      end;
      CDSet1.Active := True;
      if CDSet1.Eof then
      begin
         MessageDlg('조회자료가 없습니다.', mtInformation, [mbOK], 0);
         CDSet1.EnableControls;
         Exit;
      end;

      (* 예산과 검토여부 수정가능, 의공학과 의공등급 수정가능 *)
      if (gUserID = gsAdmin) then
      begin
         CDSet1.FieldByName('CHK_YN').ReadOnly := False;
         CDSet1.FieldByName('RNK').ReadOnly := False;
      end
      else
         if (gUserDept = gsPL) then
         CDSet1.FieldByName('CHK_YN').ReadOnly := False
      else
         if gUserDept = gsBE then
         CDSet1.FieldByName('RNK').ReadOnly := False;
      CDSet1.EnableControls;
      DisplayTotReq;                              //합계정보 dislpay
      HideWait;
   finally
      CDSet1.EnableControls;
      HideWait;
   end;

end;

procedure TGC5340S.DS1DataChange(Sender: TObject; Field: TField);
begin
   bbt_Save.Enabled := True;
end;

procedure TGC5340S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5340S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5340S := nil;
end;

procedure TGC5340S.FormShow(Sender: TObject);
begin
   ed_Yr.Text := Copy(gSysDate, 1, 4);
   ed_YR.SetFocus;

   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('157', GC7DMS.CDSet02);    //
   GC7DMS.pc_CDSet_pro('117', GC7DMS.CDSet12);    //
   GC7DMS.pc_CDSet_pro('121', GC7DMS.CDSet21);    //
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
end;

procedure TGC5340S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5340S.dblcombx_deptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5340S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5340S.CDSet1AfterClose(DataSet: TDataSet);
begin
   sttxt_totReq.Caption := '';
   sttxt_totRnk.Caption := '';
end;

procedure TGC5340S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('CUR_CD').AsString = '0' then
      CDSet1.FieldByName('CaALLO_MONY').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat
   else
      (* 1.2금액은 부대비용 *)
      CDSet1.FieldByName('CaALLO_MONY').AsFloat :=
         Round((CDSet1.FieldByName('REQ_MONY').AsFloat * (1.2) * To_Number(CDSet1.FieldByName('LuCUR_EXCRAT').AsString)) / 1000);

end;

procedure TGC5340S.DS1StateChange(Sender: TObject);
begin
   if CDSET1.State in [DSINSERT] then
      CDSET1.Cancel;
end;

procedure TGC5340S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if FieldByName('RECORD_TYPE').AsString <> 'I' then
         FieldByName('RECORD_TYPE').AsString := 'E'
   end;

end;

procedure TGC5340S.CDSet1CHK_YNChange(Sender: TField);
begin
   if CDSet1.FieldByName('CHK_YN').AsString = 'Y' then
   begin
      cbx_Chk_yn.Checked := True;
   end
   else
   begin
      cbx_Chk_yn.Checked := False;
   end;

end;

procedure TGC5340S.BitBtn1Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   Ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

end.
