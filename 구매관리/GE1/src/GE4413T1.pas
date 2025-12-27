unit GE4413T1;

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
   ComCtrls,
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   Db,
   ADODB,
   variants;
type
   TGE4413S1 = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel4: TPanel;
      Panel3: TPanel;
      DBGrid1: TDBGrid;
      Panel5: TPanel;
      Panel6: TPanel;
      DBGrid2: TDBGrid;
      Label5: TLabel;
      stx_cont_dte: TStaticText;
      DS_1Detail: TDataSource;
      Label9: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      stx_req_dept_cd: TStaticText;
      Label7: TLabel;
      stx_user_date: TStaticText;
      Label8: TLabel;
      stx_vendor_cd: TStaticText;
      Label10: TLabel;
      stx_mtr_cnt: TStaticText;
      Label11: TLabel;
      stx_id: TStaticText;
      DS_CONNO: TDataSource;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      stx_DeptNm: TStaticText;
      Label12: TLabel;
      sbt_SeqSearch: TSpeedButton;
      ed_Dept: TEdit;
      dtp_DteF: TDateTimePicker;
      dtp_DteT: TDateTimePicker;
      ed_YR: TEdit;
      ed_Seq: TEdit;
      Bbt_Search: TBitBtn;
      BitBtn1: TBitBtn;
      CDSet_CONNO: TADOQuery;
      CDSet_CONNOCONCD: TStringField;
      CDSet_CONNODEPTCD: TStringField;
      CDSet_CONNOYR: TStringField;
      CDSet_CONNOSEQ: TFloatField;
      CDSet_CONNOCHK: TStringField;
      CDSet_CONNOCOLNO: TStringField;
      CDSet_CONNOCaConNm: TStringField;
      CDSet_1Detail: TADOQuery;
      CDset_2Detail: TADOQuery;
      CDSet_1DetailCON_CD: TStringField;
      CDSet_1DetailDEPT_CD: TStringField;
      CDSet_1DetailYR: TStringField;
      CDSet_1DetailSEQ: TFloatField;
      CDSet_1DetailASSET_CLS: TStringField;
      CDSet_1DetailMTR_CD: TStringField;
      CDSet_1DetailMTR_SUBCD: TStringField;
      CDSet_1DetailQTY: TFloatField;
      CDSet_1DetailMTR_NM_KOR: TStringField;
      CDSet_1DetailMTR_NM_ENG2: TStringField;
      CDSet_1DetailSZ: TStringField;
      CDSet_1DetailUNT: TStringField;
      CDSet_1DetailCONT_DTE: TStringField;
      CDSet_1DetailREQ_DEPT_CD: TStringField;
      CDSet_1DetailVENDOR_CD: TStringField;
      CDSet_1DetailMTR_CNT: TIntegerField;
      CDSet_1DetailID: TStringField;
      CDSet_1DetailUSER_DATE: TStringField;
      procedure Bbt_SearchClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure sbt_SeqSearchClick(Sender: TObject);
      procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DS_CONNODataChange(Sender: TObject; Field: TField);
      procedure CDSet_CONNO1CalcFields(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure ed_DeptExit(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4413S1: TGE4413S1;

implementation

uses DBT0,
   GeFunc,
   DBT1,
   DBT9,
   GEWait;

{$R *.DFM}

procedure TGE4413S1.Bbt_SearchClick(Sender: TObject);
begin
   if ed_Dept.Text = '' then
      begin
         MessageDlg('관리부서를 입력하십시요!!', mtWarning, [mbOK], 0);
         Exit;
      end;

   ShowWait(1);
   Application.ProcessMessages;

   with CDSet_CONNo do
      begin
         Active := False;
         with SQL do
            begin
               Clear;
               ADD('  select 	  CONT_SEND_CD  CONCD,  	           ');
               ADD('         	  DEPT_CD       DEPTCD,                    ');
               ADD('							YR            YR,                        ');
               ADD('		  				convert(float, SEQ)           SEQ,                       ');
               ADD('	         	 ''1''           CHK                              ');
               ADD('   from                                                    ');
               ADD('	 GECDCMNT                                          ');
               ADD('   Where                                                   ');
               ADD('           REQ_DEPT_CD    = ''' + ed_Dept.Text + '''                     ');
               ADD('     AND   CONT_DTE between ''' + FormatDateTime('yyyy-mm-dd', dtp_DteF.Date) + ''' and ''' + FormatDateTime('yyyy-mm-dd', dtp_DteT.Date) + ''' ');
               ADD('     AND   CONT_SEND_CD   = ''N''                            ');
               ADD('                                                           ');
               ADD(' UNION ALL                                                 ');
               ADD('  select   PRC_CONT_CLS  CONCD,  	                   ');
               ADD('	      DEPT_CD       DEPTCD,                           ');
               ADD('	      YR            YR,                               ');
               ADD('	 			convert(float, SEQ)           SEQ,                        ');
               ADD('	   		''2''           CHK                               ');
               ADD('   from                                                    ');
               ADD('	 GEUNCNCT                                          ');
               ADD('   Where                                                   ');
               ADD('           REQ_DEPT_CD    = ''' + ed_Dept.Text + '''                     ');
               ADD('     AND   CONT_DTE between ''' + FormatDateTime('yyyy-mm-dd', dtp_DteF.Date) + ''' and ''' + FormatDateTime('yyyy-mm-dd', dtp_DteT.Date) + ''' ');
               ADD(' order by SEQ       ');
               //      ParamByName('I_DEPT_CD').Value      := ed_Dept.Text;
               //      ParamByName('I_CONT_DTE_F').Value   := FormatDateTime('yyyy-mm-dd', dtp_DteF.Date);
               //      ParamByName('I_CONT_DTE_T').value   := DateToStr(dtp_DteT.Date);
            end;
         Active := True;
         //    IndexFieldNames := 'SEQ';
      end;

   HideWait;
end;

procedure TGE4413S1.CDSet_CONNO1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
      begin
         FieldByName('COLNO').Value := FieldByName('CONCD').AsString + '-'
            + FieldByName('DEPTCD').AsString + '-'
            + FieldByName('YR').AsString + '-'
            + FloatToStr(FieldByName('SEQ').AsFloat);

         if FieldByName('CHK').Value = 1 then
            FieldByName('CaConNm').Value := '일반'
         else
            FieldByName('CaConNm').Value := '단가';
      end;
end;

procedure TGE4413S1.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4413S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GE4413S1 := nil;
end;

procedure TGE4413S1.sbt_SeqSearchClick(Sender: TObject);
begin
   if CDSet_CONNo.active = True then
      CDSet_CONNo.Locate('YR;SEQ', VarArrayOf([ed_YR.Text, ed_Seq.Text]), []);

end;

procedure TGE4413S1.ed_SeqKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt_SeqSearchClick(Sender);
end;

procedure TGE4413S1.DS_CONNODataChange(Sender: TObject; Field: TField);
begin
   stx_cont_dte.Caption := '';
   stx_req_dept_cd.Caption := '';
   stx_vendor_cd.Caption := '';
   stx_id.Caption := '';
   stx_mtr_cnt.caption := '0';
   stx_user_date.caption := '';

   if CDSet_CONNo.FieldByName('CHK').AsString = '1' then
      begin
         DS_1Detail.dataset := CDSet_1Detail;
         with CDSet_1Detail do                    // 일반
            begin
               Active := False;
               with SQL do
                  begin
                     Clear;
                     ADD(' select 	 B.CONT_SEND_CD   CON_CD, 	');
                     ADD('		 B.DEPT_CD        DEPT_CD,     ');
                     ADD('		 B.YR             YR,          ');
                     ADD('		 convert(float,B.SEQ)            SEQ,         ');
                     ADD('	   B.ASSET_CLS      ASSET_CLS,         ');
                     ADD('	   B.MTR_CD         MTR_CD,            ');
                     ADD('	   B.MTR_SUBCD      MTR_SUBCD,         ');
                     ADD('	  B.CONT_POINT_QTY QTY,         ');
                     ADD('	   C.MTR_NM_KOR     MTR_NM_KOR,        ');
                     ADD('		 C.MTR_NM_ENG2    MTR_NM_ENG2, ');
                     ADD('	   C.SZ             SZ,                ');
                     ADD('	   C.UNT            UNT,               ');
                     ADD('		 A.CONT_DTE       CONT_DTE,    ');
                     ADD('		 A.REQ_DEPT_CD    REQ_DEPT_CD, ');
                     ADD('		 A.VENDOR_CD      VENDOR_CD,   ');
                     ADD('		 A.MTR_CNT        MTR_CNT,     ');
                     ADD('		 A.ID             ID,          ');
                     ADD('	   A.USER_DATE      USER_DATE          ');
                     ADD('   from                                        ');
                     ADD('	GECDCMNT A, GECDDETT B, GEMTCDIT C     ');
                     ADD('                                               ');
                     ADD('   WHERE                                       ');
                     ADD('           A.CONT_SEND_CD   = B.CONT_SEND_CD   ');
                     ADD('      AND  A.DEPT_CD        = B.DEPT_CD        ');
                     ADD('      AND  A.YR             = B.YR             ');
                     ADD('      AND  A.SEQ            = B.SEQ            ');
                     ADD('      AND  B.ASSET_CLS      = C.ASSET_CLS      ');
                     ADD('      AND  B.MTR_CD         = C.MTR_CD         ');
                     ADD('      AND  B.MTR_SUBCD      = C.MTR_SUBCD      ');
                     ADD('      And  C.BUY_REQ_YN     = ''Y''              ');
                     ADD('      AND  A.CONT_SEND_CD   = ''' + CDSet_CONNo.FieldByName('CONCD').AsString + '''  ');
                     ADD('      And  A.DEPT_CD        = ''' + CDSet_CONNo.FieldByName('DEPTCD').AsString + '''       ');
                     ADD('      And  A.YR             = ''' + CDSet_CONNo.FieldByName('YR').AsString + '''            ');
                     ADD('      And  A.SEQ            = convert(int, ''' + FloatToStr(CDSet_CONNo.FieldByName('SEQ').AsFloat) + ''')    ');
                     //      ParamByName('I_CONT_SEND_CD').Value := CDSet_CONNo.FieldByName('CONCD').AsString;
                     //      ParamByName('I_DEPT_CD').Value      := CDSet_CONNo.FieldByName('DEPTCD').AsString;
                     //      ParamByName('I_YR').Value           := CDSet_CONNo.FieldByName('YR').AsString;
                     //      ParamByName('I_SEQ').Value          := CDSet_CONNo.FieldByName('SEQ').AsString;
                  end;
               Active := True;

               stx_cont_dte.Caption := FieldByName('cont_dte').AsString;
               stx_req_dept_cd.Caption := FieldByName('req_dept_cd').AsString;
               stx_vendor_cd.Caption := FieldByName('vendor_cd').AsString;
               stx_id.Caption := FieldByName('id').AsString;
               stx_mtr_cnt.Caption := FormatFloat('#,##0', FieldByName('mtr_cnt').AsFloat);
               stx_user_date.Caption := FieldByName('user_date').AsSTRING;
            end;
      end

   else

      begin
         DS_1Detail.dataset := CDSet_2Detail;
         with CDSet_2Detail do                    // 단가
            begin
               Active := False;
               with SQL do
                  begin
                     Clear;
                     ADD(' select 	 B.PRC_CONT_CLS   CON_CD, 	 ');
                     ADD('		 B.DEPT_CD        DEPT_CD,       ');
                     ADD('		 B.YR             YR,            ');
                     ADD('		 B.SEQ            SEQ,           ');
                     ADD('	   B.ASSET_CLS      ASSET_CLS,           ');
                     ADD('	   B.MTR_CD         MTR_CD,              ');
                     ADD('	   B.MTR_SUBCD      MTR_SUBCD,           ');
                     ADD('	  B.CONT_QTY       QTY,           ');
                     ADD('	   C.MTR_NM_KOR     MTR_NM_KOR,          ');
                     ADD('		 C.MTR_NM_ENG2    MTR_NM_ENG2,   ');
                     ADD('	   C.SZ             SZ,                  ');
                     ADD('	   C.UNT            UNT,                 ');
                     ADD('		 A.CONT_DTE       CONT_DTE,      ');
                     ADD('		 A.REQ_DEPT_CD    REQ_DEPT_CD,   ');
                     ADD('		 A.VENDOR_CD      VENDOR_CD,     ');
                     ADD('		 A.MTR_CNT        MTR_CNT,       ');
                     ADD('		 A.ID             ID,            ');
                     ADD('	   A.USER_DATE      USER_DATE            ');
                     ADD('   from                                          ');
                     ADD('	GEUNCNCT A, GEUNCNDT B, GEMTCDIT C       ');
                     ADD('                                                 ');
                     ADD('   WHERE                                         ');
                     ADD('           A.PRC_CONT_CLS   = B.PRC_CONT_CLS     ');
                     ADD('      AND  A.DEPT_CD        = B.DEPT_CD          ');
                     ADD('      AND  A.YR             = B.YR               ');
                     ADD('      AND  A.SEQ            = B.SEQ              ');
                     ADD('      AND  B.ASSET_CLS      = C.ASSET_CLS        ');
                     ADD('      AND  B.MTR_CD         = C.MTR_CD           ');
                     ADD('      AND  B.MTR_SUBCD      = C.MTR_SUBCD        ');
                     ADD('      And  C.BUY_REQ_YN     = ''Y''                ');
                     ADD('      AND  A.PRC_CONT_CLS   = ''' + CDSet_CONNo.FieldByName('CONCD').AsString + '''  ');
                     ADD('      And  A.DEPT_CD        = ''' + CDSet_CONNo.FieldByName('DEPTCD').AsString + '''       ');
                     ADD('      And  A.YR             = ''' + CDSet_CONNo.FieldByName('YR').AsString + '''            ');
                     ADD('      And  A.SEQ            = convert(int, ''' + FloatToStr(CDSet_CONNo.FieldByName('SEQ').AsFloat) + ''')    ');
                     //      ParamByName('I_PRC_CONT_CLS').Value := CDSet_CONNo.FieldByName('CONCD').AsString;
                     //      ParamByName('I_DEPT_CD').Value      := CDSet_CONNo.FieldByName('DEPTCD').AsString;
                     //      ParamByName('I_YR').Value           := CDSet_CONNo.FieldByName('YR').AsString;
                     //      ParamByName('I_SEQ').Value          := CDSet_CONNo.FieldByName('SEQ').AsString;
                  end;
               Active := True;

               stx_cont_dte.Caption := FieldByName('cont_dte').AsString;
               stx_req_dept_cd.Caption := FieldByName('req_dept_cd').AsString;
               stx_vendor_cd.Caption := FieldByName('vendor_cd').AsString;
               stx_id.Caption := FieldByName('id').AsString;
               stx_mtr_cnt.Caption := FormatFloat('#,##0', FieldByName('mtr_cnt').AsFloat);
               stx_user_date.Caption := FieldByName('user_date').AsSTRING;
            end;
      end;
end;

procedure TGE4413S1.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      ed_Dept.text := sDeptCd;
   end
   else
   begin
      ed_Dept.text := s_DeptCD;
   end;
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
   dtp_DteF.Date := Date;
   dtp_DteT.Date := Date;
   ed_YR.Text := FormatDateTime('YYYY', Date);
end;

procedure TGE4413S1.ed_DeptExit(Sender: TObject);
begin
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

end.
