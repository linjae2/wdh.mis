unit GC7520T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   Buttons,
   ComCtrls,
   DBCtrls,
   ExtCtrls;

type
   TGC7520S = class(TForm)
      Panel1 : TPanel;
      Label5 : TLabel;
      Label4 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      dtp_dealdate : TDateTimePicker;
      Label3 : TLabel;
      cbo_acct : TComboBox;
      Panel3 : TPanel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      BitBtnEnd : TBitBtn;
      Label1 : TLabel;
      cbPaper : TComboBox;
      dtp_dealdate2 : TDateTimePicker;
      Label2 : TLabel;
      bbtnDateSelector : TBitBtn;
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure FormCreate(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BitBtnEndClick(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7520S : TGC7520S;

implementation

uses
   GC7520T1,
   GC7DMT,
   mUtils,
   GCCommon,
   GC7520T2;

{$R *.dfm}

procedure TGC7520S.Bbt_PreviewClick(Sender : TObject);
var
   lsDealDate, lsDealDate2, strSQL : string;
begin
   {
         if SameText(Trim(VarToStr(DBLCBoxCUFA.KeyValue)), EmptyStr) then
         begin
            MessageDlgTimer('관리부서를 선택하십시오.');
            cbo_acct.SetFocus;
            exit;
         end;

         if cbo_acct.Items.Count < 0 then
         begin
            MessageDlgTimer('계정과목을 선택하십시오.');
            cbo_acct.SetFocus;
            exit;
         end;
   }

   lsDealDate := FormatDateTime('YYYYMMDD', dtp_dealdate.Date);
   lsDealDate2 := FormatDateTime('YYYYMMDD', dtp_dealdate2.Date);

   SCreen.cursor := crHourGlass;

   // 관리번호별 건수를 셀때 distinct하지 않도록 한다..
   // 명세쪽 레포트의 건수와 일치하지 않아서 보고서들 간의 건수를 일치시키기 위하여..
   //+ '       ,count(distinct B.MGTNO)     CNT                                                                                                                           ' + #13

   strSQL :=
      ' select B.ASSET_OPER_DEPT            ASSET_OPER_DEPT                                                                                                               ' + #13
      + '       ,C.DEPT_NM                    DEPT_NM                                                                                                                       ' + #13
      + '       ,A.ACCT_CD                    ACCT_CD                                                                                                                       ' + #13
      + '       ,D.ACCT_NM                    ACCT_NM                                                                                                                       ' + #13
      + '       ,count(B.MGTNO)     CNT                                                                                                                           ' + #13
      + '       ,sum(A.ACQ_PRC)               ACQ_PRC                                                                                                                       ' + #13
      + '       ,sum(case when isnull(rtrim(A.DEAL_DTE),''99991231'') between ''' + lsDealDate + ''' and ''' + lsDealDate2 + ''' then 1             ' + #13
      + '                            else 0                                                                                                                              ' + #13
      + '                        end)   DEAL_CNT                                                                                                                           ' + #13
      + '       ,sum(case when isnull(rtrim(A.DEAL_DTE),''99991231'') between ''' + lsDealDate + ''' and ''' + lsDealDate2 + ''' then A.ACQ_PRC      ' + #13
      + '                  else 0                                                                                                                                   ' + #13
      + '              end)   DEAL_ACQ_PRC                                                                                                                                 ' + #13
      + '   from GCFXASDT A, GCFXASTT B, CCDEPART C, GCCACCTT D                                                                                                             ' + #13
      + '  where A.ACQ_DTE <= ''' + lsDealDate2 + '''                                                                                                                        ' + #13
      + '    and isnull(rtrim(A.DEAL_DTE),''99991231'') > ''' + lsDealDate + ''' ' + #13
      + '    and A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT like isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''), COST_UNT) )                       ' + #13
      + '    and B.MGTNO    = A.MGTNO                                                                                                                                       ' + #13
      + '    and C.DEPT_CD  = B.ASSET_OPER_DEPT                                                                                                                             ' + #13
      + '    and A.ACCT_CD  like ' + QuotedStr(Trim(cbo_acct.Text) + '%') + '                                                        ' + #13
      + '    and D.ACCT_CD  = A.ACCT_CD                                                                                                                                     ' + #13
      + ' group by A.ACCT_CD, D.ACCT_NM, B.ASSET_OPER_DEPT,C.DEPT_NM                                                                                                        ' + #13;

   if cbPaper.ItemIndex = 0 then
   begin

      GC7520S1 := TGC7520S1.Create(Application);
      try
         with GC7520S1 do
         begin
            qrlbl_Title.Caption := FormatDateTime('yyyy', dtp_dealdate2.Date) + '년도 정기재물조사 과(실)별 현황';
            CDSet1.CLose;
            CDSet1.SQL.Clear;
            CDSet1.SQL.Text := strSQL;

            SQLWriter(CDSet1);
            CDSet1.Open;

            if CDSet1.IsEmpty then
            begin
               MessageDlgTimer('자료가 없습니다.');
               Exit;
            end;

            if Sender = Bbt_Preview then
               QuickRep1.Preview
            else
               QuickRep1.Print;

         end;
      finally
         SCreen.cursor := crDefault;
         if GC7520S1 <> nil then
            GC7520S1.Free;
      end;
   end
   else
   begin
      GC7520S2 := TGC7520S2.Create(Application);
      try
         with GC7520S2 do
         begin
            qrlbl_Title.Caption := FormatDateTime('yyyy', dtp_dealdate.Date) + '년도 정기재물조사 과(실)별 현황';
            CDSet1.CLose;
            CDSet1.SQL.Clear;
            CDSet1.SQL.Text := strSQL;

            SQLWriter(CDSet1);
            CDSet1.Open;

            if CDSet1.IsEmpty then
            begin
               MessageDlgTimer('자료가 없습니다.');
               Exit;
            end;

            if Sender = Bbt_Preview then
               QuickRep1.Preview
            else
               QuickRep1.Print;

         end;
      finally
         SCreen.cursor := crDefault;
         if GC7520S2 <> nil then
            GC7520S2.Free;
      end;
   end;
end;

procedure TGC7520S.FormCreate(Sender : TObject);
begin
   dtp_dealdate.Date := Date;
   dtp_dealdate2.Date := Date;
end;

procedure TGC7520S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7520S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;

   DBLCBoxCUFAClick(DBLCBoxCUFA);
end;

procedure TGC7520S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      DBLCBoxCUFA.KeyValue := '';

      cbo_acct.Clear;
   end;
end;

procedure TGC7520S.BitBtnEndClick(Sender : TObject);
begin
   CLOSE;
end;

procedure TGC7520S.DBLCBoxCUFAClick(Sender : TObject);
begin
   with GC7DMS.CDSET_ACC do
   begin
      Active := False;
      Close;
      Sql.Clear;
      Sql.Add(' Select	ACCT_CD ');
      Sql.Add(' From  GCFXMGDT ');
      Sql.Add(' where (VALID is null OR VALID = ''Y'')  ');
      Sql.Add('   And (COST_UNT like :ICOST_UNT) ');
      Sql.Add(' Order by ACCT_CD ');
      Parameters.ParamByName('ICOST_UNT').Value := DBLCBoxCUFA.KeyValue + '%';
      Active := True;
      First;
      cbo_acct.Clear;
      while not EOF do
      begin
         cbo_acct.Items.Add(FieldbyName('ACCT_CD').AsString);
         Next;
      end;
   end;

   if cbo_acct.Items.Count > 0 then
   begin
      cbo_acct.ItemIndex := 0;
   end;

end;

procedure TGC7520S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(self.dtp_dealdate, self.dtp_dealdate2);
end;

end.
