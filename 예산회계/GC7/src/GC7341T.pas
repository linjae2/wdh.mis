//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7341S - 고정자산관리연보)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7341T;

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
   ComCtrls,
   ExtCtrls,
   DBCtrls,
   Db,
   Variants,
   Buttons,
   Mask,
   DBGrids,
   ADODB,
   CheckLst;

type
   TGC7341S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label2 : TLabel;
      DS1 : TDataSource;
      BitBtnEnd : TBitBtn;
      DBLCBoxCUFA : TDBLookupComboBox;
      BitBtnSel : TBitBtn;
      Label5 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      Panel4 : TPanel;
      Panel5 : TPanel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      CDSet1 : TADOQuery;
      DBGrid1 : TDBGrid;
      Panel6 : TPanel;
      CDSet1ACCT_CD : TStringField;
      CDSet1PRE_MONY : TBCDField;
      CDSet1ACQ_MONY : TBCDField;
      CDSet1DEAL_MONY : TBCDField;
      CDSet1MONY : TBCDField;
      CDSet1PRE_DPRC : TBCDField;
      CDSet1M_DPRC : TBCDField;
      CDSet1RED_DPRC : TBCDField;
      CDSet1DPRC : TBCDField;
      CDSet1CAREMAINDER : TBCDField;
      Label1 : TLabel;
      DBLCBOXHOSPI : TDBLookupComboBox;
      CDSet1HOSPI_NM : TStringField;
      Panel7 : TPanel;
      CDSet1HOSPI : TStringField;
      CDSet1PRE_CNT : TIntegerField;
      CDSet1ACQ_CNT : TIntegerField;
      CDSet1DEAL_CNT : TIntegerField;
      Panel9 : TPanel;
      Panel8 : TPanel;
      GroupBox1 : TGroupBox;
      Label3 : TLabel;
      CheckListBox1 : TCheckListBox;
      CheckBox1 : TCheckBox;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure BackKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure DBLCBOXHOSPIKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure CheckBox1Click(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7341S : TGC7341S;

implementation

uses GC7DMT,
   mUtils,
   GC7341T1,
   GC7000T,
   GCCommon;

{$R *.DFM}

procedure TGC7341S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7341S.BitBtnSelClick(Sender : TObject);
var
   scYmd, sMonth, st_Hospi, st_Acctcd : string;
   AcctCDList : TStringList;
   idx : integer;
begin
   Screen.Cursor := crHourGlass;
   CDSet1.DisableControls;
   // 년검사
   if (Length(ed_Year.Text) < 4) then
   begin
      Screen.Cursor := crDefault;
      MessageDlgTimer('회계년도를 확인하시오');
      exit;
   end;
   scYmd := ed_Year.Text;

   CDSet1.Active := False;
   st_Hospi := Trim(VarToStr(DBLCBOXHOSPI.KeyValue) + '%');
   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Clear;
      SQL.Text := ' select ACCT_CD                                                                                                                              ' + #13
         + '      , HOSPI                                                                                                                                ' + #13
         + '      , HOSPI_NM                                                                                                                             ' + #13
         + '      , PRE_CNT                                                                                                                              ' + #13
         + '      , PRE_MONY                                                                                                                             ' + #13
         + '      , ACQ_CNT                                                                                                                              ' + #13
         + '      , ACQ_MONY                                                                                                                             ' + #13
         + '      , DEAL_CNT                                                                                                                             ' + #13
         + '      , DEAL_MONY                                                                                                                            ' + #13
         + '      , PRE_DPRC                                                                                                                             ' + #13
         + '      , PRE_MONY + ACQ_MONY - DEAL_MONY   MONY                                                                                               ' + #13
         + '      , PRE_DPRC                                                                                                                             ' + #13
         + '      , M_DPRC                                                                                                                               ' + #13
         + '      , RED_DPRC                                                                                                                             ' + #13
         + '      , PRE_DPRC + M_DPRC - RED_DPRC      DPRC                                                                                               ' + #13
         + '      , (PRE_MONY + ACQ_MONY - DEAL_MONY) - (PRE_DPRC + M_DPRC - RED_DPRC) CAREMAINDER                                                       ' + #13
         + '   from (  select A.ACCT_CD                                                                                                        ACCT_CD   ' + #13
         + '                 ,B.HOSPI                                                                                                          HOSPI     ' + #13
         + '                 ,B.CODNAME                                                                                                        HOSPI_NM  ' + #13
         (*취득년도가 조회년도 이전일경우 고정자산 전기말        *)+ #13
      + '                 ,count(distinct (case when sign(' + ed_year.Text + ' - B.ACQ_YR) = 1 then B.MGTNO else null end))                 PRE_CNT   ' + #13
         + '                 ,sum( (case when sign(' + ed_year.Text + ' - B.ACQ_YR) = 1 then ACQ_PRC else 0 end))                              PRE_MONY  ' + #13
         (*취득년도가 조회년도 일경우     고정자산 당기증가      *)+ #13
      + '                 ,count(distinct (case when sign(' + ed_year.Text + ' - B.ACQ_YR) = 0 then B.MGTNO else null end))                 ACQ_CNT   ' + #13
         + '                 ,sum( (case when sign(' + ed_year.Text + ' - B.ACQ_YR) = 0 then B.ACQ_PRC else 0 end))                            ACQ_MONY  ' + #13
         (*폐기년도가 조회년도 일경우     고정자산 당기감소      *)+ #13
      + '                 ,count(distinct (case when sign(' + ed_year.Text + ' - B.DEAL_YR) = 0 then B.MGTNO else null end))                DEAL_CNT  ' + #13
         + '                 ,sum( (case when sign(' + ed_year.Text + ' - B.DEAL_YR) = 0 then B.ACQ_PRC else 0 end))                           DEAL_MONY ' + #13
         (*조회년도 기초상각비            감가상각충당금 전기말  *)+ #13
      + '                 ,isnull( sum( C.PRE_DPRC_SUM ), 0)                                                                                PRE_DPRC  ' + #13
         (*조회년도 감가상각 충당금       감가상각충당금 당기증가*)+ #13
      + '                 ,isnull( sum(C.DPRC ) ,0)                                                                                         M_DPRC    ' + #13
         (*폐기년도가 조회년도일경우      감가상각충당금 당기감소*)+ #13
      + '                 ,isnull( sum((case when sign(' + ed_year.Text + ' - B.DEAL_YR) = 0 then C.PRE_DPRC_SUM + C.DPRC else 0 end)),0)   RED_DPRC  ' + #13
         + '             from GCFXMGDT A,                                                                                                                ' + #13
         (*고정자산                                  *)+ #13
      (*처분일자가 조회년도 01월01일 이후인것들   *)+ #13
      (*취득일자가 조회년도 12월31일 이전인것들   *)+ #13
      + '                 (select  A.MGTNO,                                                                                                           ' + #13
         + '                          A.SEQNO,                                                                                                           ' + #13
         + '                          A.ACQ_PRC,                                                                                                         ' + #13
         + '                          convert(int, substring(A.ACQ_DTE, 1,4)) ACQ_YR,                                                                    ' + #13
         + '                          convert(int, isnull(substring(A.DEAL_DTE, 1,4), ''9999'')) DEAL_YR,                                                ' + #13
         + '                          B.ACCT_CD,                                                                                                         ' + #13
         + '                          B.HOSPI,                                                                                                           ' + #13
         + '                          C.CODNAME                                                                                                          ' + #13
         + '                     from GCFXASDT A, GCFXASTT B, CCCODEST C                                                                                 ' + #13
         + '                    where (A.DEAL_DTE is null or A.DEAL_DTE >= ''' + ed_year.Text + ''' || ''0101'')                                         ' + #13
         + '                      and A.ACQ_DTE  <= ''' + ed_year.Text + ''' || ''1231''                                                                 ' + #13
         + '                      and B.MGTNO    = A.MGTNO                                                                                               ' + #13
         + '                      and B.HOSPI  like isnull( rtrim(''' + st_Hospi + '''), B.HOSPI )                                                           ' + #13
         + '                      and C.CODEGUBN = ''101''                                                                                               ' + #13
         + '                      and C.CCD      = B.HOSPI                                                ) B,                                           ' + #13
         (*조회년도 감가상각내역 *)+ #13
      + '                  (select MGTNO,                                                                                                             ' + #13
         + '                          SEQNO,                                                                                                             ' + #13
         + '                          PRE_DPRC_SUM,                                                                                                      ' + #13
         + '                          isnull(DPRC01+DPRC02+DPRC03+DPRC04+DPRC05+DPRC06+DPRC07+                                                           ' + #13
         + '                                 DPRC08+DPRC09+DPRC10+DPRC11+DPRC12, 0)     DPRC                                                             ' + #13
         + '                     from GCFADYDT                                                                                                           ' + #13
         + '                    where FIS_YR = ''' + ed_year.Text + ''' ) C                                                                              ' + #13
         + '            where A.COST_UNT like  rtrim( ''' + Trim(DBLCBoxCUFA.KeyValue) + ''' ) || ''%''                                                  ' + #13;

      (*의료소모비품(의공학과) , 사무용비품,관상용동.식물,토지,미술품및골동품 *)
   //+ '              AND A.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'', ''12310'', ''12443'')                                                   '

      AcctCDList := TStringList.Create;
      try
         AcctCDList.Clear;

         for idx := 0 to CheckListBox1.Items.Count - 1 do
            if CheckListBox1.Checked[idx] then
               AcctCDList.Add('''' + Trim(Copy(CheckListBox1.Items[idx], 1, 7)) + '''');

         st_Acctcd := AcctCDList.CommaText;

         if AcctCDList.Count > 0 then
            Sql.Add(' AND   B.ACCT_CD NOT IN (' + st_Acctcd + ')');

      finally
         AcctCDList.Clear;
         AcctCDList.Free;
      end;

      SQL.Text := SQL.Text
         + '              and B.ACCT_CD  =  A.ACCT_CD                                                                                                    ' + #13
         + '              and C.MGTNO    = B.MGTNO                                                                                                      ' + #13
         + '              and C.SEQNO    = B.SEQNO                                                                                                      ' + #13
         + '           group by A.ACCT_CD, B.HOSPI, B.CODNAME                                                                                            ' + #13
         + '        ) AA                                                                                                                                 ' + #13;

      SQLWriter(CDSet1);

      Open;
   end;
   CDSet1.Active := True;
   CDSet1.EnableControls;
   Screen.Cursor := crDefault;
   if CDSet1.RecordCount <= 0 then
   begin
      MessageDlgTimer(' 자료 확인하시오');
      ed_Year.SetFocus;
   end;

end;

procedure TGC7341S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7341S := nil;
end;

procedure TGC7341S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 사업장
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;

end;

procedure TGC7341S.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7341S.BackKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
   end;
end;

procedure TGC7341S.Bbt_PreviewClick(Sender : TObject);
var
   sAnd : string;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;

   GC7341S1 := TGC7341S1.Create(Application);
   GC7341S1.CDSet1.Clone(CDSet1);
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7341S1.QuickRep1.Preview
   else
      GC7341S1.QuickRep1.Print;

   GC7341S1.Close;
end;

procedure TGC7341S.DBLCBOXHOSPIKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (key = vk_Back) or (key = vk_Delete) then
   begin
      DBLCBOXHOSPI.KeyValue := '';
   end;
end;

procedure TGC7341S.CheckBox1Click(Sender : TObject);
var
   idx : integer;
begin
   for idx := 0 to CheckListBox1.Items.Count - 1 do
      CheckListBox1.Checked[idx] := CheckBox1.Checked;
end;

end.
