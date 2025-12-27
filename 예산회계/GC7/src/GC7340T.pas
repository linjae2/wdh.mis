//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7340S - 고정자산관리월보)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7340T;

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
   ADODB;

type
   TGC7340S = class(TForm)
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
      ed_mon : TEdit;
      UpDown1 : TUpDown;
      Panel4 : TPanel;
      Panel5 : TPanel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      CDSet1 : TADOQuery;
      DBGrid1 : TDBGrid;
      Panel6 : TPanel;
      Label1 : TLabel;
      DBLCBOXHOSPI : TDBLookupComboBox;
      Panel7 : TPanel;
      BitBtn1 : TBitBtn;
      CDSet1ACCT_CD : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1HOSPI_NM : TStringField;
      CDSet1PRE_CNT : TIntegerField;
      CDSet1PRE_MONY : TBCDField;
      CDSet1ACQ_CNT : TIntegerField;
      CDSet1ACQ_MONY : TBCDField;
      CDSet1DEAL_CNT : TIntegerField;
      CDSet1DEAL_MONY : TBCDField;
      CDSet1MONY : TBCDField;
      CDSet1PRE_DPRC : TBCDField;
      CDSet1M_DPRC : TBCDField;
      CDSet1RED_DPRC : TBCDField;
      CDSet1DPRC : TBCDField;
      CDSet1CAREMAINDER : TBCDField;
      Panel9 : TPanel;
      Panel8 : TPanel;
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
      procedure BitBtn1Click(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7340S : TGC7340S;

implementation

uses GC7DMT,
   mUtils,
   GC7340T1,
   GC7000T,
   GCCommon                                       //GC7340T1,
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGC7340S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7340S.BitBtnSelClick(Sender : TObject);
var
   lsYYYYMM, lsYYYYLM, ACQ_DTE, lsHospi, lsDPRC_PRE, lsDPRC_CURR : string;
   liInx : Integer;
   liMon : Integer;
begin
   Screen.Cursor := crHourGlass;
   CDSet1.DisableControls;
   // 월검사
   liMon := StrToInt(ed_mon.Text);
   //if ((Length(ed_Year.Text) < 4) or (StrToInt(ed_mon.Text) <= 0) or (StrToInt(ed_mon.Text) > 12)) then
   //begin
   //   Screen.Cursor := crDefault;
   //   MessageDlgTimer('회계년월을 확인하시오');
   //   exit;
   //end;

   // 월검사
   if Length(Trim(ed_mon.Text)) = 1 then
      ed_mon.Text := '0' + ed_mon.Text;

   lsYYYYMM := ed_Year.Text + ed_mon.Text;
   lsYYYYLM := lsYYYYMM;
   ACQ_DTE  := lsYYYYMM;

   lsDPRC_PRE := ''; lsDPRC_CURR := '';
   if (liMon in [1..12]) then begin
     //전월/당월 감가상각충당금 컬럼설정
     lsDPRC_CURR := Trim('DPRC' + FormatFloat('00', StrToInt(ed_mon.Text)));

     for liInx := 1 to StrToIntDef(ed_mon.Text, 0) - 1 do
     begin
        if liInx > 1 then
           lsDPRC_PRE := lsDPRC_PRE + ' + ';
        lsDPRC_PRE := lsDPRC_PRE + Trim(' DPRC' + FormatFloat('00', liInx));
     end;
   end else
   begin
     lsYYYYMM := ed_Year.Text + '00';
     lsYYYYLM := ed_Year.Text + '12';
     ACQ_DTE  := ed_Year.Text;
     for liInx := 1 to 13 - 1 do
     begin
        lsDPRC_CURR := lsDPRC_CURR + 'IsNull(DPRC' + FormatFloat('00', liInx) + ', 0) +'
     end;
     lsDPRC_CURR := lsDPRC_CURR + '0';
   end;



   CDSet1.Active := False;

   lsHospi := Trim(VarToStr(DBLCBOXHOSPI.KeyValue) + '%');

   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' select ACCT_CD, HOSPI, HOSPI_NM                                                                                                             ');
      SQL.Add('      , PRE_CNT, PRE_MONY                                                                                                                    ');
      SQL.Add('      , ACQ_CNT, ACQ_MONY                                                                                                                             ');
      SQL.Add('      , DEAL_CNT, DEAL_MONY                                                                                                                            ');
      SQL.Add('      , PRE_MONY + ACQ_MONY - DEAL_MONY   MONY                                                                                               ');
      SQL.Add('      , PRE_DPRC                                                                                                                             ');
      SQL.Add('      , M_DPRC                                                                                                                               ');
      SQL.Add('      , RED_DPRC                                                                                                                             ');
      SQL.Add('      , PRE_DPRC + M_DPRC - RED_DPRC      DPRC                                                                                               ');
      SQL.Add('      , (PRE_MONY + ACQ_MONY - DEAL_MONY) - (PRE_DPRC + M_DPRC - RED_DPRC) CAREMAINDER                                                       ');
      SQL.Add('   from (  select A.ACCT_CD                                                                                                        ACCT_CD   ');
      SQL.Add('                 ,B.HOSPI                                                                                                          HOSPI     ');
      SQL.Add('                 ,B.CODNAME                                                                                                        HOSPI_NM  ');
      SQL.Add('                 ,count(distinct (case when sign(' + lsYYYYMM + ' - B.ACQ_YYMM) = 1 then B.MGTNO else null end))                   PRE_CNT   '); (*취득년월가 조회년월 이전일경우 고정자산 전기말        *)
      SQL.Add('                 ,sum( (case when sign(' + lsYYYYMM + ' - B.ACQ_YYMM) = 1 then ACQ_PRC else 0 end))                                PRE_MONY  ');

      SQL.Add('                 ,count(distinct (case when ACQ_DTE like ''' + ACQ_DTE + '%'' then B.MGTNO else null end))                   ACQ_CNT   '); (*취득년월가 조회년월 일경우     고정자산 당기증가      *)
      SQL.Add('                 ,sum( (case when ACQ_DTE like ''' + ACQ_DTE + '%'' then B.ACQ_PRC else 0 end))                              ACQ_MONY  ');
      SQL.Add('                 ,count(distinct (case when DEAL_DTE like ''' + ACQ_DTE + '%'' then B.MGTNO else null end))                  DEAL_CNT  '); (*취득년월가 조회년월 일경우     고정자산 당기증가      *)
      SQL.Add('                 ,sum( (case when DEAL_DTE like ''' + ACQ_DTE + '%'' then B.ACQ_PRC else 0 end))                             DEAL_MONY ');

      //SQL.Add('                 ,count(distinct (case when sign(' + lsYYYYMM + ' - B.ACQ_YYMM) = 0 then B.MGTNO else null end))                   ACQ_CNT   '); (*취득년월가 조회년월 일경우     고정자산 당기증가      *)
      //SQL.Add('                 ,sum( (case when sign(' + lsYYYYMM + ' - B.ACQ_YYMM) = 0 then B.ACQ_PRC else 0 end))                              ACQ_MONY  ');
      //SQL.Add('                 ,count(distinct (case when sign(' + lsYYYYMM + ' - B.DEAL_YYMM) = 0 then B.MGTNO else null end))                  DEAL_CNT  '); (*폐기년월가 조회년월 일경우     고정자산 당기감소      *)
      //SQL.Add('                 ,sum( (case when sign(' + lsYYYYMM + ' - B.DEAL_YYMM) = 0 then B.ACQ_PRC else 0 end))                             DEAL_MONY ');

      SQL.Add('                 ,isnull( sum( C.PRE_DPRC_SUM ), 0)                                                                                PRE_DPRC  '); (*조회년월 기초상각비            감가상각충당금 전기말  *)
      SQL.Add('                 ,isnull( sum(C.DPRC ) ,0)                                                                                         M_DPRC    '); (*조회년월 감가상각 충당금       감가상각충당금 당기증가*)
      SQL.Add('                 ,isnull( sum((case when DEAL_DTE like ''' + ACQ_DTE + '%'' then C.PRE_DPRC_SUM + C.DPRC else 0 end)),0)     RED_DPRC  '); (*폐기년월가 조회년월일경우      감가상각충당금 당기감소*)
      SQL.Add('             from GCFXMGDT A,                                                                                                                ');
      (*고정자산                              *)
      (*처분일자가 조회년월 01일 이후인것들   *)
      (*취득일자가 조회년월 31일 이전인것들   *)
      SQL.Add('                 (select  A.MGTNO,                                                                                                           ');
      SQL.Add('                          A.SEQNO,                                                                                                           ');
      SQL.Add('                          A.ACQ_PRC, A.ACQ_DTE, IsNull(rTrim(A.DEAL_DTE), ''99991231'') DEAL_DTE,                                            ');
      SQL.Add('                          convert(int, substring(A.ACQ_DTE, 1,6)) ACQ_YYMM,                                                                  ');
      SQL.Add('                          convert(int, isnull(substring(A.DEAL_DTE, 1,6), ''999999'')) DEAL_YYMM,                                            ');
      SQL.Add('                          B.ACCT_CD,                                                                                                         ');
      SQL.Add('                          B.HOSPI,                                                                                                           ');
      SQL.Add('                          C.CODNAME                                                                                                          ');
      SQL.Add('                     from GCFXASDT A, GCFXASTT B, CCCODEST C                                                                                 ');
      SQL.Add('                    where (A.DEAL_DTE is null or A.DEAL_DTE >= ''' + lsYYYYLM + ''' || ''01'')                                               ');
      SQL.Add('                      and A.ACQ_DTE  <= ''' + lsYYYYLM + ''' || ''31''                                                                       ');
      SQL.Add('                      and B.MGTNO    = A.MGTNO                                                                                               ');
      SQL.Add('                      and B.HOSPI  like isnull( rtrim(''' + lsHospi + '''), B.HOSPI )                                                           ');
      SQL.Add('                      and C.CODEGUBN = ''101''                                                                                               ');
      SQL.Add('                      and C.CCD      = B.HOSPI                                                ) B,                                           ');
      (*조회년월 감가상각내역 *)
      SQL.Add('                  (select MGTNO,                                                                                                             ');
      SQL.Add('                          SEQNO,                                                                                                             ');
      if lsDPRC_PRE <> '' then
      begin
         SQL.Add('                          PRE_DPRC_SUM + isnull(' + lsDPRC_PRE + ' , 0)    PRE_DPRC_SUM ,                                                     ');
      end
      else
      begin
         SQL.Add('                          PRE_DPRC_SUM     PRE_DPRC_SUM ,                                                     ');
      end;
      SQL.Add('                          isnull(' + lsDPRC_CURR + ', 0)     DPRC                                                                            ');
      SQL.Add('                     from GCFADYDT                                                                                                           ');
      SQL.Add('                    where FIS_YR = ''' + Copy(lsYYYYMM, 1, 4) + ''' ) C                                                                        ');
      SQL.Add('            where A.COST_UNT like  rtrim( ''' + Trim(DBLCBoxCUFA.KeyValue) + ''' ) || ''%''                                                  ');

      (*의료소모비품(의공학과) , 사무용비품,관상용동.식물,토지,미술품및골동품 *)
      { 내용년수가 0인 고정자산에 대해서도 당월 증가분에 반영해 달라고 하여 주석처리함.}

//      if not cbx_zerodata.Checked then
//         SQL.Add('              AND A.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'', ''12310'', ''12443'')                                                   ');
//    고정자산 구분이 1: 고정자산 2: 부외자산중 고정자산인 경우만 보여주도록...
      SQL.Add('              AND A.ACCT_CD NOT IN (SELECT CD.ACCT_CD FROM GCFXMGDT CD WHERE CD.FXKIND = ''2'' )                                            ');

      SQL.Add('              and B.ACCT_CD  = A.ACCT_CD                                                                                                    ');
      SQL.Add('              and B.MGTNO    *= C.MGTNO                                                                                                      ');
      SQL.Add('              and B.SEQNO    *= C.SEQNO                                                                                                      ');
      SQL.Add('           group by A.ACCT_CD, B.HOSPI, B.CODNAME                                                                                            ');
      //SQL.Add('        ) AA      ORDER BY HOSPI                                                                                                                           ');
      SQL.Add('        ) AA                                                                                                                           ');

      //SQLWriter(CDSet1);
      LogWrite(TraceValue, 'TGC7340S', 'BitBtnSelClick' + CRLF + SQLDebug(CDSet1));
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

procedure TGC7340S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7340S := nil;
end;

procedure TGC7340S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   ed_mon.Text := smm;
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 사업장
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;

end;

procedure TGC7340S.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7340S.BackKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
   end;
end;

procedure TGC7340S.Bbt_PreviewClick(Sender : TObject);
var
   sAnd : string;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;

   GC7340S1 := TGC7340S1.Create(Application);
   GC7340S1.CDSet1.Clone(CDSet1);
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7340S1.QuickRep1.Preview
   else
      GC7340S1.QuickRep1.Print;

   GC7340S1.Close;
end;

procedure TGC7340S.DBLCBOXHOSPIKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (key = vk_Back) or (key = vk_Delete) then
   begin
      DBLCBOXHOSPI.KeyValue := '';
   end;
end;

procedure TGC7340S.BitBtn1Click(Sender : TObject);
var
   scYmd, sMonth, st_Hospi : string;
begin
   Screen.Cursor := crHourGlass;
   CDSet1.DisableControls;
   // 월검사
   if ((Length(ed_Year.Text) < 4) or (StrToInt(ed_mon.Text) <= 0) or (StrToInt(ed_mon.Text) > 12)) then
   begin
      Screen.Cursor := crDefault;
      MessageDlgTimer('회계년월을 확인하시오');
      exit;
   end;
   // 월검사
   if Length(ed_mon.Text) = 1 then
      sMonth := '0' + ed_mon.Text
   else
      sMonth := ed_mon.Text;
   scYmd := ed_Year.Text + sMonth;

   CDSet1.Active := False;
   st_Hospi := Trim(VarToStr(DBLCBOXHOSPI.KeyValue) + '%');
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' Exec GC7340S ''' + scYmd + ''',''' + Trim(DBLCBoxCUFA.KeyValue) + ''',''' + st_Hospi + '''');
      //    Open;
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

end.
