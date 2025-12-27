//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7410S - 고정자산재물조사명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7410T;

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
   DBGridEH,
   StdCtrls,
   DBCtrls,
   ExtCtrls,
   Buttons,
   ComCtrls,
   DBGrids,
   Variants,
   Db,
   QuickRpt,
   ADODB;

type
   TGC7410S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label1 : TLabel;
      BitBtnEnd : TBitBtn;
      DBGrid1 : TDBGrid;
      Label2 : TLabel;
      Label4 : TLabel;
      Label3 : TLabel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      DS1 : TDataSource;
      Label19 : TLabel;
      Label6 : TLabel;
      Panel4 : TPanel;
      Label7 : TLabel;
      DTP : TDateTimePicker;
      BitBtn2 : TBitBtn;
      BitBtn1 : TBitBtn;
      Label9 : TLabel;
      BitBtn3 : TBitBtn;
      CDSet1 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1ACCT_CD : TStringField;
      CDSet1ACCT_NM : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1SERIALNO : TStringField;
      CDSet1POS_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1lu_use_dept : TStringField;
      DBLCBoxCUFA : TDBLookupComboBox;
      cbo_acct_f : TComboBox;
      cbo_acct_t : TComboBox;
      DBLCBox101 : TDBLookupComboBox;
      RG1 : TRadioGroup;
      Panel5 : TPanel;
      Label5 : TLabel;
      Label8 : TLabel;
      DTP_F : TDateTimePicker;
      DTP_T : TDateTimePicker;
      ed_senta : TEdit;
      DBLCBoxSenta : TDBLookupComboBox;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      ed_use_dept : TEdit;
      DBLCBoxCU1 : TDBLookupComboBox;
      BitBtnSel : TBitBtn;
      RadioGroup1 : TRadioGroup;
      bbtnDateSelector : TBitBtn;
    CDSet1POS: TStringField;
      procedure BitBtnEndClick(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure cbo_acct_fClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure DTPChange(Sender : TObject);
      procedure DBLCBox101KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBoxCU1Click(Sender : TObject);
      procedure ed_use_deptKeyPress(Sender : TObject; var Key : Char);
      procedure RG1Click(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure ed_sentaKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxSentaClick(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure ed_sentaExit(Sender : TObject);
      procedure ed_deptExit(Sender : TObject);
      procedure ed_use_deptExit(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
      year, month, day : word;
      year_f, month_f, day_f : word;
      year_t, month_t, day_t : word;
   public
      { Public declarations }
   end;

var
   GC7410S : TGC7410S;

implementation

uses GC7DMT,
   mUtils,
   GC7410T4,
   GC7103T,
   GC7410T4_2,
   GCCommon;

{$R *.DFM}

procedure TGC7410S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7410S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      cbo_acct_t.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         cbo_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7410S.BitBtnSelClick(Sender : TObject);
var
   st_Acqf, st_Acqt : string;
begin

   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;

   if rg1.ItemIndex = 0 then
   begin
      st_Acqf := '19500101';                      //2005-01-04 건축물 취득일이 1993년도부터 있음
      st_Acqt := FormatDateTime('yyyymmdd', DTP.Date);
   end
   else
   begin
      st_Acqf := FormatDateTime('yyyymmdd', DTP_F.Date);
      st_Acqt := FormatDateTime('yyyymmdd', DTP_T.Date);
   end;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT                                                                                   ');
      Sql.Add('        A.MGTNO  + (CASE WHEN A.CAPITALNO > 0 THEN ''-''+ CONVERT(VARCHAR,A.CAPITALNO) ELSE '''' END)    MGTNO,                                    ');
      Sql.Add('        B.ACCT_CD                               ACCT_CD,                                  ');
      Sql.Add('        MAX(C.ACCT_NM)                          ACCT_NM,                                  ');
      Sql.Add('        B.ASSET_SENTA_DEPT                      ASSET_SENTA_DEPT,                         ');
      Sql.Add('        B.ASSET_OPER_DEPT                       ASSET_OPER_DEPT,                          ');
      Sql.Add('        B.ASSET_USE_DEPT                        ASSET_USE_DEPT,                           ');
      Sql.Add('        CONVERT(VARCHAR(10), D.SERIALNO )       SERIALNO,                                 ');
      Sql.Add('        B.POS_CD                                POS_CD,                                   ');
      Sql.Add('        B.POS                                   POS,                                      '); //2008-06-23 add...
      Sql.Add('        MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.MODEL_NM ELSE '' '' END) MODEL_NM,                 ');
      Sql.Add('        MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.SZ       ELSE '' '' END)       SZ,                 ');
      Sql.Add('        MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,                 ');
      Sql.Add('        SUM(A.ACQ_PRC)                          ACQ_PRC                                   ');
      Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCCACCTT C, CCDEPART D                                    ');
      Sql.Add('  WHERE A.MGTNO   =  B.MGTNO                                                              ');
      Sql.Add('    AND B.ACCT_CD *=  C.ACCT_CD                                                           ');
      Sql.Add('    AND A.ACQ_DTE BETWEEN ''' + st_Acqf + ''' AND ''' + st_Acqt + '''                     ');
      Sql.Add('    AND B.HOSPI   LIKE isnull(rtrim(''' + VarTostr(DBLCBox101.KeyValue) + '''),B.HOSPI)   ');
      Sql.Add('    AND B.ACCT_CD BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''),B.ACCT_CD)            ');
      Sql.Add('                      AND isnull(rtrim(''' + cbo_acct_t.Text + '''),B.ACCT_CD)            ');
      Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_Acqt + ''')        ');
      Sql.Add('   AND  B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT like isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''), COST_UNT) ) ');
      Sql.Add('    AND B.ASSET_USE_DEPT = D.DEPT_CD ');

      if Length(ed_senta.Text) > 0 then
         Sql.Add('    AND B.ASSET_SENTA_DEPT  LIKE ''' + ed_senta.Text + '''         ');
      if Length(ed_dept.Text) > 0 then
         Sql.Add('    AND B.ASSET_OPER_DEPT  LIKE ''' + ed_dept.Text + '''           ');
      if Length(ed_use_dept.Text) > 0 then
         Sql.Add('    AND B.ASSET_USE_DEPT   LIKE ''' + ed_use_dept.Text + '''       ');

      Sql.Add(' GROUP BY A.MGTNO, B.ACCT_CD, B.ASSET_SENTA_DEPT, B.ASSET_OPER_DEPT,  ');
      Sql.Add('          B.ASSET_USE_DEPT, D.SERIALNO, B.POS_CD, B.POS,  A.CAPITALNO                      ');
      Sql.Add(' ORDER BY B.ASSET_SENTA_DEPT, B.ASSET_OPER_DEPT, B.ACCT_CD, D.SERIALNO, C.MODEL_NM, A.MGTNO');

      SQLWriter(CDSet1);

      open;
   end;
   CDSet1.Active := True;
   Screen.Cursor := crDefault;

end;

procedure TGC7410S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7410S := nil;
end;

procedure TGC7410S.Bbt_PreviewClick(Sender : TObject);
begin
   if CDSet1.Active = False then
      exit;

   if CDSet1.RecordCount = 0 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;
   try

      case self.RadioGroup1.ItemIndex of
         0 :
            begin
               GC7410S4 := TGC7410S4.Create(Application);
               with GC7410S4 do
               begin

                  DecodeDate(DTP.Date, year, month, day);
                  DecodeDate(DTP_F.Date, year_f, month_f, day_f);
                  DecodeDate(DTP_T.Date, year_t, month_t, day_t);

                  if rg1.ItemIndex = 0 then
                  begin
                     QRLabel1.Caption := IntToStr(year)
                        + '년도 유형(부외)자산 재물조사표 ('
                        + IntToStr(year) + '년 ' + IntToStr(month) + '월 '
                        + IntToStr(day) + '일 현재)';
                  end
                  else
                  begin
                     QRLabel1.Caption := IntToStr(year)
                        + '년도 유형(부외)자산 재물조사표 ('
                        + IntToStr(year_f) + '년 ' + IntToStr(month_f) + '월 '
                        + IntToStr(day_f) + '일 부터 '
                        + IntToStr(year_t) + '년 ' + IntToStr(month_t) + '월 '
                        + IntToStr(day_t) + '일 현재)';
                  end;

                  CDSet1.Clone(Self.CDSet1);
                  if TBitBtn(Sender).Name = 'Bbt_Preview' then
                     QuickRep1.Preview
                  else
                     QuickRep1.Print;

                  Close;
               end;
            end;
      else
         begin
            GC7410S4_2 := TGC7410S4_2.Create(Application);
            with GC7410S4_2 do
            begin

               DecodeDate(DTP.Date, year, month, day);
               DecodeDate(DTP_F.Date, year_f, month_f, day_f);
               DecodeDate(DTP_T.Date, year_t, month_t, day_t);

               if rg1.ItemIndex = 0 then
               begin
                  QRLabel1.Caption := IntToStr(year)
                     + '년도 유형(부외)자산 재물조사표 ('
                     + IntToStr(year) + '년 ' + IntToStr(month) + '월 '
                     + IntToStr(day) + '일 현재)';
               end
               else
               begin
                  QRLabel1.Caption := IntToStr(year)
                     + '년도 유형(부외)자산 재물조사표 ('
                     + IntToStr(year_f) + '년 ' + IntToStr(month_f) + '월 '
                     + IntToStr(day_f) + '일 부터 '
                     + IntToStr(year_t) + '년 ' + IntToStr(month_t) + '월 '
                     + IntToStr(day_t) + '일 현재)';
               end;

               CDSet1.Clone(Self.CDSet1);
               if TBitBtn(Sender).Name = 'Bbt_Preview' then
                  QuickRep1.Preview
               else
                  QuickRep1.Print;

               Close;
            end;

         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGC7410S.cbo_acct_fClick(Sender : TObject);
begin
   if Cbo_Acct_T.Text = '' then
      Cbo_Acct_T.Text := Cbo_Acct_F.Text;
end;

procedure TGC7410S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         DBLCBoxCU.KeyValue := Ed_dept.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7410S.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7410S.FormShow(Sender : TObject);
begin

   Panel4.Visible := True;
   Panel5.Visible := False;

   DecodeDate(Date, year, month, day);
   DTP.date := StrToDate(IntToStr(year) + '-06-30');
   DecodeDate(DTP.Date, year, month, day);

   DecodeDate(Date, year, month, day);
   DTP_F.date := StrToDate(IntToStr(year) + '-01-01');
   DecodeDate(DTP_F.Date, year_f, month_f, day_f);

   DecodeDate(Date, year, month, day);
   DTP_T.date := StrToDate(IntToStr(year) + '-06-30');
   DecodeDate(DTP_T.Date, year_t, month_t, day_t);

   GC7DMS.pc_CDSetAC_pro;                         // 계정코드
   GC7DMS.pc_CDSetVC_pro;
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드

   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   DBLCbox101.KeyValue := '';

end;

procedure TGC7410S.DTPChange(Sender : TObject);
begin
   DecodeDate(DTP.Date, year, month, day);
end;

procedure TGC7410S.DBLCBox101KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   try
      if (key = vk_Back) or (key = vk_Delete) then
      begin
         DBLCbox101.KeyValue := '';
      end;
   except
   end;
end;

procedure TGC7410S.DBLCBoxCU1Click(Sender : TObject);
begin
   ed_use_dept.Text := DBLCBoxCU1.KeyValue;
end;

procedure TGC7410S.ed_use_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_use_dept then
      begin
         DBLCBoxCU1.KeyValue := Ed_use_dept.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7410S.RG1Click(Sender : TObject);
begin

   if rg1.ItemIndex = 0 then
   begin
      Panel4.Visible := True;
      Panel5.Visible := False;
   end
   else
   begin
      Panel4.Visible := False;
      Panel5.Visible := True;
   end;

   //      BitBtnSelClick(sender);
end;

procedure TGC7410S.BitBtn2Click(Sender : TObject);
begin
   // hidden...
   if GC7103S = nil then
   begin
      GC7103S := TGC7103S.Create(Application);
      GC7103S.Label1.Caption := 'D';
      GC7103S.Show;
   end
   else
   begin
      GC7103S.WindowState := wsNormal;
      GC7103S.Label1.Caption := 'D';
      GC7103S.Show;
   end;
end;

procedure TGC7410S.BitBtn1Click(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         ed_dept.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
         DBLCBoxCU.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;
end;

procedure TGC7410S.ed_sentaKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_senta then
      begin
         DBLCBoxSenta.KeyValue := Ed_senta.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7410S.DBLCBoxSentaClick(Sender : TObject);
begin
   ed_senta.Text := DBLCBoxSenta.KeyValue;
end;

procedure TGC7410S.BitBtn3Click(Sender : TObject);
begin
   // hidden...
   if GC7103S = nil then
   begin
      GC7103S := TGC7103S.Create(Application);
      GC7103S.Label1.Caption := 'T';
      GC7103S.Show;
   end
   else
   begin
      GC7103S.WindowState := wsNormal;
      GC7103S.Label1.Caption := 'T';
      GC7103S.Show;
   end;
end;

procedure TGC7410S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      DBLCBoxCUFA.KeyValue := '';
   end;
end;

procedure TGC7410S.ed_sentaExit(Sender : TObject);
begin
   DBLCBoxSenta.KeyValue := Ed_senta.Text;
end;

procedure TGC7410S.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Ed_dept.Text;
end;

procedure TGC7410S.ed_use_deptExit(Sender : TObject);
begin
   DBLCBoxCU1.KeyValue := Ed_use_dept.Text;
end;

procedure TGC7410S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

end.
