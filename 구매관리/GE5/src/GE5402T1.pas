unit GE5402T1;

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
   ComCtrls,
   Buttons,
   Grids,
   DBGrids,
   Spin,
   ExtCtrls,
   Dialogs,
   Mask,
   DBCtrls,
   ShellAPI,
   ADODB;

type
   TGE5402S1 = class(TForm)
      pgeTab: TPageControl;
      TabSheet1: TTabSheet;
      Panel1: TPanel;
      DBGrid2: TDBGrid;
      TabSheet2: TTabSheet;
      Panel3: TPanel;
      Label11: TLabel;
      DBGrid4: TDBGrid;
      TabSheet3: TTabSheet;
      Panel2: TPanel;
      Label9: TLabel;
      DBGrid1: TDBGrid;
      DBGrid5: TDBGrid;
      Label8: TLabel;
      Label12: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Label22: TLabel;
      stxType: TStaticText;
      Label17: TLabel;
      stxDept: TStaticText;
      btnSearch: TBitBtn;
      dtpFrom: TDateTimePicker;
      dtpTo: TDateTimePicker;
      Label10: TLabel;
      edtFrom: TEdit;
      stcDept: TStaticText;
      DS4: TDataSource;
      DS5: TDataSource;
      DS6: TDataSource;
      DS7: TDataSource;
      DS8: TDataSource;
      Label26: TLabel;
      edtDept: TEdit;
      cboAcct: TComboBox;
      stxAcct: TStaticText;
      Label2: TLabel;
      Splitter1: TSplitter;
      stxYr: TStaticText;
      edtNum: TEdit;
      Splitter2: TSplitter;
      Panel4: TPanel;
      Label23: TLabel;
      DBGrid3: TDBGrid;
      stxQty: TStaticText;
      btnGo: TBitBtn;
      meAcctNM: TMemo;
      Panel5: TPanel;
      BitBtn3: TBitBtn;
      bbt_Preview: TBitBtn;
      bbt_Print: TBitBtn;
      Label7: TLabel;
      Label13: TLabel;
      stxTact: TStaticText;
      cboDept: TComboBox;
      Label14: TLabel;
      combx_MtrFrctCls: TComboBox;
      stx_MtrFrcCls: TStaticText;
      Label15: TLabel;
      stxTact1: TStaticText;
      cboDept1: TComboBox;
      Label16: TLabel;
      combx_MtrFrctCls1: TComboBox;
      stx_MtrFrcCls1: TStaticText;
      Label1: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      dtp_From: TDateTimePicker;
      dtp_To: TDateTimePicker;
      sbt: TSpeedButton;
      sbt2: TSpeedButton;
      Label5: TLabel;
      stx_SumInQty: TStaticText;
      Label6: TLabel;
      stx_SumOutQty: TStaticText;
      RG_PFC: TRadioGroup;
      P_PFS: TPanel;
      CB0: TCheckBox;
      CB_Money: TCheckBox;
      DBEdit1: TDBEdit;
      Bbt_Excel: TBitBtn;
      cbxStock: TCheckBox;
      CDSet4: TADOQuery;
      CDSet5: TADOQuery;
      CDSet6: TADOQuery;
      CDSet7: TADOQuery;
      CDSet3: TADOQuery;
      CDSet8: TADOQuery;
      ADOQuery1: TADOQuery;
      CDS_QR: TADOQuery;
      Memo1: TMemo;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCreate(Sender: TObject);
      procedure pgeTabChange(Sender: TObject);
      procedure btnSearchClick(Sender: TObject);
      procedure DS4DataChange(Sender: TObject; Field: TField);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure edtDeptExit(Sender: TObject);
      procedure dtpFromChange(Sender: TObject);
      procedure edtDeptChange(Sender: TObject);
      procedure cboAcctChange(Sender: TObject);
      procedure DS7DataChange(Sender: TObject; Field: TField);
      procedure CDSet8AfterOpen(DataSet: TDataSet);
      procedure btnGoClick(Sender: TObject);
      procedure edtFromKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_PrintClick(Sender: TObject);
      procedure cboDept1Change(Sender: TObject);
      procedure cboDeptChange(Sender: TObject);
      procedure combx_MtrFrctClsChange(Sender: TObject);
      procedure combx_MtrFrctCls1Change(Sender: TObject);
      procedure sbtClick(Sender: TObject);
      procedure sbt2Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
    procedure cboAcctEnter(Sender: TObject);
   private
      { Private declarations }
      cCurr: Double;                              //Integer를 Double로 바꿈(2000/04/04, 배병헌)
      sAdd, sData: string;
      TempStringLst: Tstringlist;

   public
      { Public declarations }
   end;

var
   GE5402S1: TGE5402S1;

implementation

uses
   //  DBT1, GEFunc, DBT0, DBT3, GE5402B2, GE5402B3, GE5402B0,GE5402B4;
   DBT1,
   GEFunc,
   DBT0,
   DBT3,
   GEWait,
   GE5402B0,
   GE5402B4,
   GE5402B3,
   GE5402B2;

{$R *.DFM}

procedure TGE5402S1.FormCreate(Sender: TObject);
begin
   ShowWait(4);
   Application.ProcessMessages;

   cCurr := 0;
   dtpFrom.Date := Date;
   dtpTo.Date := Date;
   dtp_From.Date := Date;
   dtp_To.Date := Date;
   edtDept.Text := s_DeptCD;
   stcDept.Caption := s_DeptNM;
   stxDept.Caption := s_DeptCD;
   stxYr.Caption := FormatDateTime('yyyy', dtpFrom.Date);
   edtDeptExit(Sender);
   {
     cboAcct.Items.Clear;
     with DM3, CDAcctNM do begin
       EPAcctNM.SelectRPC.Params.ParamByName('I_MGT_DEPT_CD').Value := '';
       EPAcctNM.SelectRPC.Params.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
       if Active then First
                 else Open;
       cboAcct.Items.Add('ALL');
       while not(EOF) do begin
         cboAcct.Items.Add(FieldByName('A_ACCT_CD').AsString);
         meAcctNM.Lines.Add(FieldByName('B_ACCT_NM').AsString);
         Next;
       end;
       Close;
     end;
   }
   cboDept.Items.Clear;
   cboDept1.Items.Clear;
   with DM3, CDTact2 do
      begin
         SQLWriter(CDTact2);
         Open;
         while not (EOF) do
            begin
               cboDept.Items.Add(FieldByName('MGT_DEPT_CD').AsString);
               cboDept1.Items.Add(FieldByName('MGT_DEPT_CD').AsString);
               Next;
            end;
         Close;
      end;

   HideWait;
end;

procedure TGE5402S1.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5402S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE5402S1 := nil;
end;

procedure TGE5402S1.pgeTabChange(Sender: TObject);
var
   i: integer;
begin
   i := pgeTab.ActivePage.TabIndex;
   edtFrom.Visible := Boolean(i);
   btnGo.Visible := edtFrom.Visible;
   btnGo.Tag := i;
   cboAcct.Visible := edtFrom.Visible;
   stxAcct.Visible := edtFrom.Visible;
   cboAcct.Text := '';
   stxAcct.Caption := '';
   dtpFrom.Visible := (i <> 0);
   dtpTo.Visible := (i = 2);
   RG_PFC.Visible := (i = 2);
   P_PFS.Visible := (i = 1);
   btnSearch.ShowHint := (i <> 0);
   //재고현황조회일때만 Excel저장 버튼 보이기 2001-07-28
   Bbt_Excel.Visible := (pgeTab.ActivePage = TabSheet1);
end;

procedure TGE5402S1.btnSearchClick(Sender: TObject);
var
   sTmp, Input: string;
begin
   try
      ShowWait(1);
      Application.ProcessMessages;

      if (cboAcct.ItemIndex <= 0) then
         sTmp := '%'
      else
         sTmp := cboAcct.Text;

      case pgeTab.ActivePage.TabIndex of
         0:
            begin                                 //------------------ 입고 내역 ------------------
               CDSet4.Close;
               if Trim(edtNum.Text) = '' then
                  sTmp := '%'
               else
                  sTmp := edtNum.Text;

               with CDSet4 do
                  begin
                     with SQL do
                        begin
                           Clear;
                           ADD('SELECT                                                                                         ');
                           ADD('             A.DEPT_CD                  DEPT_CD,                                               ');
                           ADD('             A.PUTIN_DTE                PUTIN_DTE,                                             ');
                           ADD('             A.PUTIN_CLS                PUTIN_CLS,                                             ');
                           ADD('             A.YR                       YR,                                                    ');
                           ADD('             A.SEQ                      SEQ,                                                   ');
                           ADD('             A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) HHH,      ');
                           ADD('             A.SEND_DEPT_CD             SEND_DEPT_CD,                                          ');
                           ADD('             A.MTR_CNT                  MTR_CNT,                                               ');
                           ADD('             A.BACK_RSN                 BACK_RSN,                                              ');
                           ADD('             B.DEPT_NM                  DEPT_NM,                                               ');
                           ADD('             C.CODNAME                  CODNAME                                                ');
                           ADD('  FROM                                                                                         ');
                           ADD('    GEUSDICT A, CCDEPART B, (SELECT CCD, CODNAME                                               ');
                           ADD('                               FROM CCCODEST                                                   ');
                           ADD('                              WHERE CODEGUBN = ''164''  ) C                                    ');
                           ADD(' WHERE                                                                                         ');
                           ADD('        C.CCD       =* isnull(A.BACK_RSN, ''N'')                                               ');
                           ADD('   AND  A.SEND_DEPT_CD *= B.DEPT_CD                                                            ');
                           ADD('   AND  A.PUTIN_CLS    = ''' + Trim(stxType.Caption) + '''                                         ');
                           ADD('   AND  A.DEPT_CD      = ''' + Trim(stxDept.Caption) + '''                                         ');
                           if sTmp = '%' then
                              ADD('   AND 	A.YR    like  ''%''	                           ')
                           else
                              ADD('   AND 	A.YR    like  ''' + Trim(stxYr.Caption) + '''	                           ');

                           ADD('   AND 	convert(char, A.SEQ)  like ''' + sTmp + '''                                                          ');
                           ADD('   AND 	A.PUTIN_DTE BETWEEN ''' + FormatDateTime('yyyy-mm-dd', dtp_From.Date) + ''' AND ''' + FormatDateTime('yyyy-mm-dd', dtp_To.Date) + ''' ');

                        end;                      // SQL end
                  end;
               SQLWriter(CDSet4);
               CDSet4.Open;
            end;
         1:
            begin                                 //------------------ 재고현황 조회 ------------------
               CDSet6.Close;
               with CDSet6 do
                  begin
                     SQL.Clear;
                     SQL.ADD('select                                                                                                ');
                     SQL.ADD('    C.MGT_DEPT                                           MGT_DEPT,                                    ');
                     SQL.ADD('    C.ACCT_CD                                            ACCT_CD,                                     ');
                     SQL.ADD('    C.MTR_FRCT_CLS                                       MTR_FRCT_CLS,                                ');
                     SQL.ADD('    C.ASSET_CLS                                          ASSET_CLS,                                   ');
                     SQL.ADD('    C.MTR_CD                                             MTR_CD,                                      ');
                     SQL.ADD('    C.MTR_SUBCD                                          MTR_SUBCD,                                   ');
                     SQL.ADD('    isnull(isnull(C.MTR_NM_KOR, C.MTR_NM_ENG2), C.MTR_NM_ENG1) MTR_NM_KOR,                            ');
                     SQL.ADD('    C.SZ                                                 SZ,                                          ');
                     SQL.ADD('    C.FRM_CLS                                            FRM_CLS,                                     ');
                     SQL.ADD('    A.UNT                                                UNT,                                         ');
                     //SQL.ADD('    A.CONV_UNT                                           UNT,                                         ');
                     SQL.ADD('    isnull(A.MON_AVR_USE, 0)                             MON_AVR_USE,                                 ');
                     SQL.ADD('    isnull(A.SOME_STCK, 0)                               SOME_STCK,                                   ');
                     SQL.ADD('    isnull(A.PROT_STCK, 0)                               PROT_STCK,                                   ');
                     SQL.ADD('    B.B_M_STCK_QTY                                       B_M_STCK_QTY,                                ');
                     SQL.ADD('    D.AVE_PRC / A.CONV_QTY                               CONV_AVE_PRC,                                ');
                     SQL.ADD('    B.B_M_STCK_QTY * (D.AVE_PRC / A.CONV_QTY)            STOCK_MONEY                                  ');
                     SQL.ADD('from GEUSDSTT A, GEUSDLDT B, GEMTCDIT C, GEMAVPRT D                                                   ');
                     SQL.ADD('where C.ASSET_CLS    = A.ASSET_CLS                                                                    ');
                     SQL.ADD('  and C.MTR_CD       = A.MTR_CD                                                                       ');
                     SQL.ADD('  and C.MTR_SUBCD    = A.MTR_SUBCD                                                                    ');
                     SQL.ADD('  and C.BUY_REQ_YN   = ''Y''                                                                          ');
                     SQL.ADD('  and C.ACCT_CD      like ''' + sTmp + '''                                                                ');
                     SQL.ADD('  And C.MGT_DEPT     = isnull(rtrim(''' + cboDept1.Text + '''), C.MGT_DEPT)                               ');
                     SQL.ADD('  and B.USE_DEPT_CD  = A.USE_DEPT_CD                                                                  ');
                     //2005-01-15           SQL.ADD('  and B.MANA_DEPT_CD = A.MANA_DEPT_CD                                                                 ');
                     SQL.ADD('  and B.ASSET_CLS    = A.ASSET_CLS                                                                    ');
                     SQL.ADD('  and B.MTR_CD       = A.MTR_CD                                                                       ');
                     SQL.ADD('  and B.MTR_SUBCD    = A.MTR_SUBCD                                                                    ');
                     SQL.ADD('  and B.DTE          = (select max(AA.DTE)                                                            ');
                     SQL.ADD('                     from GEUSDLDT AA                                                                 ');
                     SQL.ADD('                     where AA.USE_DEPT_CD  =  A.USE_DEPT_CD                                           ');
                     //2005-01-15           SQL.ADD('                       and AA.MANA_DEPT_CD =  A.MANA_DEPT_CD                                          ');
                     SQL.ADD('                       and AA.ASSET_CLS    =  A.ASSET_CLS                                             ');
                     SQL.ADD('                       and AA.MTR_CD       =  A.MTR_CD                                                ');
                     SQL.ADD('                       and AA.MTR_SUBCD    =  A.MTR_SUBCD                                             ');
                     SQL.ADD('                       and AA.DTE          <= ''' + FormatDateTime('yyyy-mm-dd', dtpFrom.Date) + ''')     ');
                     SQL.ADD('  and A.USE_DEPT_CD  = ''' + edtDept.Text + '''                                                           ');
                     SQL.ADD('  and A.MTR_CD       like  rtrim(''' + edtFrom.Text + ''') + ''%''                                        ');
                     SQL.ADD('  AND D.ASSET_CLS    = A.ASSET_CLS                                                                    ');
                     SQL.ADD('  and D.MTR_CD       = A.MTR_CD                                                                       ');
                     SQL.ADD('  and D.MTR_SUBCD    = A.MTR_SUBCD                                                                    ');
                     SQL.ADD('  AND D.OCC_DTE      = (select max(BB.OCC_DTE)                                                        ');
                     SQL.ADD('                     from GEMAVPRT BB                                                                 ');
                     SQL.ADD('                     where BB.ASSET_CLS    =  A.ASSET_CLS                                             ');
                     SQL.ADD('                       and BB.MTR_CD       =  A.MTR_CD                                                ');
                     SQL.ADD('                       and BB.MTR_SUBCD    =  A.MTR_SUBCD                                             ');
                     SQL.ADD('                       and BB.OCC_DTE      <= ''' + FormatDateTime('yyyy-mm-dd', dtpFrom.Date) + ''')     ');
                     SQL.ADD('  AND isnull(C.MTR_FRCT_CLS,''%'') LIKE  rtrim(''' + combx_MtrFrctCls1.Text + ''') + ''%''               ');
                     SQL.ADD(' Order BY C.MGT_DEPT, C.ACCT_CD, C.MTR_FRCT_CLS, C.ASSET_CLS, C.MTR_CD,                               ');
                     SQL.ADD('          C.MTR_SUBCD                                                                                 ');
                     Memo1.Text := SQL.Text;
                     {$IFDEF DEBUG}
                     Memo1.Visible := True;

                     {$ENDIF}
                  end;
               SQLWriter(CDSet6);
               CDSet6.Open;
               if CDSet6.IsEmpty then
                  Exit;

               // 물품에 재고가 있는 경우만 자료를 가져오게.
               CDSet6.Filtered := False;
               if cbxStock.Checked then
                  with CDSet6 do
                     begin
                        Filter := 'B_M_STCK_QTY > ''' + IntToStr(0) + '''';
                        Filtered := True;
                     end;
               //물품코드입력되어있으면 그위치로 이동 2001-04-26이창남
               if Trim(edtFrom.Text) <> '' then
                  btnGoClick(Sender);
            end;
         2:
            begin                                 //------------------ 기간별 입출고 현황 조회------------------
               CDSet7.Close;
               with CDSet7 do
                  begin
                     SQL.Clear;
                     SQL.ADD('select /*+rule*/                                                                     ');
                     SQL.ADD('   A.ASSET_CLS,                                                                      ');
                     SQL.ADD('   A.MTR_CD,                                                                         ');
                     SQL.ADD('   A.MTR_SUBCD,                                                                      ');
                     SQL.ADD('   B.MTR_NM_KOR||'' (''||B.SZ||'')'' B_MTR_NM_KOR,                                   ');
                     SQL.ADD('   B.ACCT_CD                                                                         ');
                     SQL.ADD('from GEUSDSTT A, GEMTCDIT B                                                          ');
                     SQL.ADD('where A.USE_DEPT_CD  = ''' + edtDept.Text + '''                                          ');
                     //         SQL.ADD('  and A.MANA_DEPT_CD = isnull(rtrim('''+cboDept.Text+'''), A.MANA_DEPT_CD)           '); 2005-01-15
                     SQL.ADD('  and B.ACCT_CD      like ''' + sTmp + '''                                               ');
                     SQL.ADD('  and B.ASSET_CLS    = A.ASSET_CLS                                                   ');
                     SQL.ADD('  and B.MTR_CD       = A.MTR_CD                                                      ');
                     SQL.ADD('  and B.MTR_SUBCD    = A.MTR_SUBCD                                                   ');
                     SQL.ADD('  and isnull(B.MTR_FRCT_CLS,''%'') LIKE rtrim(''' + combx_MtrFrctCls.Text + ''') + ''%'' ');
                  end;
               SQLWriter(CDSet7);
               CDSet7.Open;
               if CDSet7.IsEmpty then
                  Exit;
               //물품코드입력되어있으면 그위치로 이동 2001-04-26이창남
               if Trim(edtFrom.Text) <> '' then
                  btnGoClick(Sender);
            end;
      end;
   finally
      HideWait;
   end;
end;

procedure TGE5402S1.DS4DataChange(Sender: TObject; Field: TField);
begin
   CDSet5.Active := False;

   if (CDSet4.FieldByName('DEPT_CD').AsString = '') then
      Exit;

   with CDSet5 do
      begin
         with SQL do
            begin
               Clear;
               ADD('select  A.MTR_CD		MTR_CD,    ');
               ADD('	      A.MTR_SUBCD		MTR_SUBCD, ');
               ADD('        A.DMD_QTY		DMD_QTY,   ');
               ADD('			  A.QTY			QTY,       ');
               ADD('        B.MTR_NM_KOR		MTR_NM_KOR,');
               ADD('     	  B.SZ			SZ,        ');
               ADD('    	  C.UNT			UNT        ');
               ADD('  from GEUSDIDT A, GEMTCDIT B, GEUSDSTT C ');
               ADD('  where 	C.USE_DEPT_CD  = A.DEPT_CD         ');
               //2005-01-15         ADD('    and C.MANA_DEPT_CD = B.MGT_DEPT        ');
               ADD('    and C.ASSET_CLS    = B.ASSET_CLS       ');
               ADD('    and C.MTR_CD       = B.MTR_CD          ');
               ADD('    and C.MTR_SUBCD    = B.MTR_SUBCD       ');
               ADD('    and A.ASSET_CLS    = B.ASSET_CLS       ');
               ADD('    and A.MTR_CD       = B.MTR_CD          ');
               ADD('    and A.MTR_SUBCD    = B.MTR_SUBCD       ');
               ADD('    and B.BUY_REQ_YN   = ''Y''               ');
               ADD('    and A.PUTIN_CLS    = ''A''               ');
               ADD('    and A.DEPT_CD      = ''' + stxDept.Caption + '''         ');
               ADD('    and A.YR           = ''' + stxYr.Caption + '''             ');
               ADD('    and A.SEQ          = convert(integer, ''' + CDSet4.FieldByName('SEQ').AsString + ''')      ');
            end;
      end;

   CDSet5.Active := True;
end;

procedure TGE5402S1.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_return) then
      SelectNext(ActiveControl, True, True);
end;

procedure TGE5402S1.edtDeptExit(Sender: TObject);
begin
   stcDept.Caption := GetDeptNM(edtDept.Text);
end;

procedure TGE5402S1.dtpFromChange(Sender: TObject);
begin
   stxYr.Caption := FormatDateTime('yyyy', dtpFrom.Date);
end;

procedure TGE5402S1.edtDeptChange(Sender: TObject);
begin
   stxDept.Caption := edtDept.Text;
end;

procedure TGE5402S1.cboAcctChange(Sender: TObject);
begin
   if (cboAcct.ItemIndex = 0) then
      stxAcct.Caption := ''
   else
      stxAcct.Caption := meAcctNM.Lines.Strings[cboAcct.ItemIndex - 1];
end;

procedure TGE5402S1.DS7DataChange(Sender: TObject; Field: TField);
var
   InQty, OutQty,nTemp: Double;
begin
   InQty := 0;
   OutQty := 0;
   CDSet3.Close;
   with CDSet7 do
      begin
         CDSet3.Parameters.ParamByName('USE_DEPT_CD').Value := edtDept.Text;
         //  CDSet3.Parameters.ParamByName('MANA_DEPT_CD').Value := cboDept.Text;  2005-01-15
         CDSet3.Parameters.ParamByName('ASSET_CLS').Value := FieldByName('ASSET_CLS').AsString;
         CDSet3.Parameters.ParamByName('MTR_CD').Value := FieldByName('MTR_CD').AsString;
         CDSet3.Parameters.ParamByName('MTR_SUBCD').Value := FieldByName('MTR_SUBCD').AsString;
         CDSet3.Parameters.ParamByName('DTE').Value := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
      end;

   with CDSet3 do
      begin
         SQLWriter(CDSet3);

         Open;
         try
            // 이월재고수량 구하기
            //AsInteger를 AsFloat로 바꿈(2000/04/04, 배병헌)
            cCurr := FieldByName('B_M_STCK_QTY').AsFloat;
         except
            cCurr := 0;
         end;
         Close;
      end;
   //IntegerToStr을 FloatToStr로 바꿈(2000/04/04, 배병헌)
   //stxQty.Caption := FloatToStr(cCurr);
   stxQty.Caption := FormatFloat('#,###',cCurr);
   CDSet8.Close;
   with CDSet7 do
      begin
{/*
select
     aa.Dte,
     substring(aa.Dte, 1, 7) mon,
     aa.Num,
     aa.Dept,
     aa.inQty,
     aa.outQty,
     bb.DEPT_NM,
     convert(float, 0)                  CurrQty
from
  (select
     A.PUTIN_DTE                                        Dte,
     A.PUTIN_CLS||'-'||A.DEPT_CD||'-'||A.YR||'-'||convert(char, A.SEQ) Num,
     A.SEND_DEPT_CD                                     Dept,
     B.QTY                                              inQty,
     0                                                  outQty
   from GEUSDICT A, GEUSDIDT B
   where B.DEPT_CD   = :I_DEPT_CD
     and B.ASSET_CLS = :I_ASSET_CLS
     and B.MTR_CD    = :I_MTR_CD
     and B.MTR_SUBCD = :I_MTR_SUBCD
     and A.PUTIN_DTE between :I_DTE_F and :I_DTE_T
     and A.PUTIN_CLS = B.PUTIN_CLS
     and A.PUTIN_CLS <> 'S'
     and A.DEPT_CD   = B.DEPT_CD
     and A.YR        = B.YR
     and A.SEQ       = B.SEQ
     and B.QTY <> 0       --2004-09-24 통계약품조정시 반납정보 0으로 생성되는것을 제외하기 위해 추가
   union all

   select
     C.TOUT_DTE                                        Dte,
     C.TOUT_CLS||'-'||C.DEPT_CD||'-'||C.YR||'-'||convert(char, C.SEQ) Num,
     C.RECE_DEPT_CD                                    Dept,
     0                                                 inQty,
     D.QTY                                             outQty
   from GEUSDOCT C, GEUSDODT D
   where D.DEPT_CD   = :II_DEPT_CD
     and D.ASSET_CLS = :II_ASSET_CLS
     and D.MTR_CD    = :II_MTR_CD
     and D.MTR_SUBCD = :II_MTR_SUBCD
     and C.TOUT_DTE between :II_DTE_F and :II_DTE_T
     and C.TOUT_CLS <> 'S'
     and C.TOUT_CLS  = D.TOUT_CLS
     and C.DEPT_CD   = D.DEPT_CD
     and C.YR        = D.YR
     and C.SEQ       = D.SEQ
     and D.QTY <> 0        --2004-09-24 통계약품조정시 반납정보 0으로 생성되는것을 제외하기 위해 추가
     ) aa,
  CCDEPART bb               
where bb.DEPT_CD =* aa.Dept
order by aa.Dte
*/}      
         CDSet8.Parameters.ParamByName('I_DEPT_CD').Value := edtDept.Text;
         CDSet8.Parameters.ParamByName('I_ASSET_CLS').Value := FieldByName('ASSET_CLS').AsString;
         CDSet8.Parameters.ParamByName('I_MTR_CD').Value := FieldByName('MTR_CD').AsString;
         CDSet8.Parameters.ParamByName('I_MTR_SUBCD').Value := FieldByName('MTR_SUBCD').AsString;
         CDSet8.Parameters.ParamByName('I_DTE_F').Value := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
         CDSet8.Parameters.ParamByName('I_DTE_T').Value := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
         CDSet8.Parameters.ParamByName('II_DEPT_CD').Value := edtDept.Text;
         CDSet8.Parameters.ParamByName('II_ASSET_CLS').Value := FieldByName('ASSET_CLS').AsString;
         CDSet8.Parameters.ParamByName('II_MTR_CD').Value := FieldByName('MTR_CD').AsString;
         CDSet8.Parameters.ParamByName('II_MTR_SUBCD').Value := FieldByName('MTR_SUBCD').AsString;
         CDSet8.Parameters.ParamByName('II_DTE_F').Value := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
         CDSet8.Parameters.ParamByName('II_DTE_T').Value := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
      end;
   SQLWriter(CDSet8);
   CDSet8.Open;
   CDSet8.DisableControls;
   nTemp := StrToIntDef(stxQty.Caption,0);
   nTemp := cCurr;
   CDSet8.First;
   while not (CDSet8.EOF) do
      begin
         InQty := InQty + CDSet8.FieldByName('inQty').AsFloat;
         OutQty := OutQty + CDSet8.FieldByName('outQty').AsFloat;
         nTemp := nTemp + CDSet8.FieldByName('inQty').AsFloat - CDSet8.FieldByName('outQty').AsFloat;
         CDSet8.Edit;
         CDSet8.FieldByName('CurrQty').AsFloat := nTemp;
         CDSet8.Post;
         CDSet8.Next;
      end;
   CDSet8.First;
   CDSet8.EnableControls;
   stx_SumInQty.Caption := FloatToStr(InQty);
   stx_SumInQty.Caption := FormatFloat('#,###',InQty);
   stx_SumOutQty.Caption := FloatToStr(OutQty);
   stx_SumOutQty.Caption := FormatFloat('#,###',OutQty);

end;

procedure TGE5402S1.CDSet8AfterOpen(DataSet: TDataSet);
begin
{
   with CDSet8 do
      begin
         DisableControls;
         while not (EOF) do
            begin
               cCurr := cCurr
                  + FieldByName('inqty').AsFloat
                  - FieldByName('outqty').AsFloat;
               //AsInteger를 AsFloat로 바꿈(2000/04/04, 배병헌)
               Edit;
               FieldByName('CurrQty').AsFloat := cCurr;
               Post;
               Next;
            end;
         First;
         EnableControls;
      end;
}
end;

procedure TGE5402S1.btnGoClick(Sender: TObject);
begin
   try
      case btnGo.Tag of
         1:
            begin
               if not (CDSet6.Active) then
                  Exit;
               if sbt.Caption = '물품코드' then
                  begin
                     if CDSet6.Locate('MTR_CD', edtFrom.Text, []) then
                        DBGrid2.SetFocus;
                  end
               else
                  if CDSet6.Locate('MTR_NM_KOR', edtFrom.Text, [loPartialKey]) then
                  DBGrid2.SetFocus
            end;
         2:
            begin
               if not (CDSet7.Active) then
                  Exit;
               if sbt2.Caption = '물품코드' then
                  begin
                     if CDSet7.Locate('MTR_CD', edtFrom.Text, []) then
                        DBGrid4.SetFocus;
                  end
               else
                  if CDSet7.Locate('B_MTR_NM_KOR', edtFrom.Text, [loPartialKey]) then
                  DBGrid4.SetFocus
            end;
      end;
   except
   end;
end;

procedure TGE5402S1.edtFromKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Return) then
      btnGoClick(Sender);
end;

procedure TGE5402S1.bbt_PrintClick(Sender: TObject);
var
   mtrcd, sXLS: string;
   lsAsset_cls, lsMtr_cd, lsMtr_subcd: string;
begin

   case pgeTab.ActivePage.TabIndex of
      0:
         begin                                    //-------------------- 입고내역 출력 --------------------
            GE5402R0 := TGE5402R0.Create(Self);

            GE5402R0.QRLabel4.Caption := '사용 부서 : ' + stxDept.Caption;
            GE5402R0.QRLabel23.Caption := '조회 기간 : '
               + FormatDateTime('yyyy-mm-dd', dtp_From.Date)
               + ' - '
               + FormatDateTime('yyyy-mm-dd', dtp_To.Date);

            if (TBitBtn(Sender).Name = 'bbt_Print') then
               GE5402R0.QuickRep1.Print
            else
               GE5402R0.QuickRep1.PreviewModal;
         end;

      1:
         begin                                    //-------------------- 재고현황 출력 --------------------
            if CB_Money.Checked = True then
               begin                              //재고금액 출력
                  GE5402R4 := TGE5402R4.Create(Self);

                  GE5402R4.CDS.Clone(CDSet6);

                  GE5402R4.CDS.Filtered := False;
                  if CB0.Checked = False then
                     begin
                        GE5402R4.CDS.Filter := 'B_M_STCK_QTY > ''' + IntToStr(0) + '''';
                        GE5402R4.CDS.Filtered := True;
                     end;

                  GE5402R4.QRLabel4.Caption := '사 용  부 서 : ' + stxDept.Caption;
                  GE5402R4.QRLabel23.Caption := '조회기준일자 : '
                     + FormatDateTime('yyyy-mm-dd', dtpFrom.Date);

                  //------------------------- 엑셀저장버튼클릭시... ---------------------
                  if TBitBtn(Sender).Name = 'Bbt_Excel' then
                     begin
                        AddTitle(GE5402R4.CDS);
                        sXLS := edtDept.Text;
                        sXLS := sXLS + '_재고현황';

                        PutData(GE5402R4.CDS, sXLS);
                        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);

                     end
                  else
                     if (TBitBtn(Sender).Name = 'bbt_Print') then
                     GE5402R4.QuickRep1.Print
                  else
                     GE5402R4.QuickRep1.PreviewModal;

                  GE5402R4.CDS.Filtered := False;
                  GE5402R4.Free;
               end
            else
               begin                              //재고금액 출력 안함
                  GE5402R3 := TGE5402R3.Create(Self);

                  GE5402R3.CDS.Clone(CDSet6);

                  //        if CB0.Checked = False then GE5402R3.CDS.Filtered := True;
                  GE5402R3.CDS.Filtered := False;
                  if CB0.Checked = False then
                     begin
                        GE5402R3.CDS.Filter := 'B_M_STCK_QTY > ''' + IntToStr(0) + '''';
                        GE5402R3.CDS.Filtered := True;
                     end;

                  GE5402R3.QRLabel4.Caption := '사 용  부 서 : ' + stxDept.Caption;
                  GE5402R3.QRLabel23.Caption
                     := '조회기준일자 : ' + FormatDateTime('yyyy-mm-dd', dtpFrom.Date);

                  if TBitBtn(Sender).Name = 'Bbt_Excel' then
                     begin                        // 엑셀저장버튼클릭시...
                        AddTitle(GE5402R3.CDS);
                        sXLS := edtDept.Text;
                        sXLS := sXLS + '_재고현황';

                        PutData(GE5402R3.CDS, sXLS);
                        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);

                     end
                  else
                     if (TBitBtn(Sender).Name = 'bbt_Print') then
                     GE5402R3.QuickRep1.Print
                  else
                     GE5402R3.QuickRep1.PreviewModal;
                  GE5402R3.CDS.Filtered := False;

                  GE5402R3.Free;
               end;
         end;

      2:
         begin                                    //--------------------기간별 입출고 현황 출력 --------------------
            if (CDSet7.Active = False) or
               ((RG_PFC.ItemIndex = 0) and (CDSet8.RecordCount = 0)) then
               begin
                  ShowMessage('출력할 자료가 없습니다!');
                  Exit;
               end;

            Screen.Cursor := crHourGlass;

            GE5402R2 := TGE5402R2.Create(Self);
            GE5402R2.QRLabel4.Caption
               := '사용부서 : ' + edtDept.Text + ' ' + stcDept.Caption;
            GE5402R2.QRLabel23.Caption := '조회기간 : '
               + FormatDateTime('yyyy-mm-dd', dtpFrom.Date)
               + ' ~ '
               + FormatDateTime('yyyy-mm-dd', dtpTo.Date);
            CDS_QR.Close;
            if RG_PFC.ItemIndex = 0 then
               begin
                  lsAsset_cls := CDSet7.FieldByName('ASSET_CLS').AsString;
                  lsMtr_cd := CDSet7.FieldByName('MTR_CD').AsString;
                  lsMtr_subcd := CDSet7.FieldByName('MTR_SUBCD').AsString;
               end
            else
               begin
                  lsAsset_cls := '';
                  lsMtr_cd := '';
                  lsMtr_subcd := '';
               end;

            with CDS_QR do
               begin
                  with SQL do
                     begin
                        Clear;

                        ADD('SELECT                                                                                      ');
                        ADD('           CC.ACCT_CD                                            ACCT_CD                    ');
                        ADD('       ,   DD.ACCT_NM                                            ACCT_NM                    ');
                        ADD('       ,   CC.ASSET_CLS                                          ASSET_CLS                  ');
                        ADD('       ,   CC.MTR_CD                                             MTR_CD                     ');
                        ADD('       ,   CC.MTR_SUBCD                                          MTR_SUBCD                  ');
                        ADD('       ,   isnull(isnull(CC.MTR_NM_KOR,CC.MTR_NM_ENG2),CC.MTR_NM_ENG1) MTR_NM               ');
                        ADD('       ,   CC.SZ                                                 SZ                         ');
                        ADD('       ,   CC.UNT                                                UNT                        ');
                        ADD('       ,   EE.CONV_QTY 	                                        CONV_QTY                   ');
                        ADD('       ,   EE.CONV_UNT                                           CONV_UNT                   ');
                        ADD('       ,   AA.Dte                                                DTE                        ');
                        ADD('       ,   AA.Num                                                NUM                        ');
                        ADD('       ,   BB.DEPT_NM                                            DEPT_NM                    ');
                        ADD('       ,   AA.Dept                                               DEPT                       ');
                        ADD('       ,  convert(float, 0)                                      BeforeQty                  ');
                        ADD('       ,  AA.inQty                                               INQTY                      ');
                        ADD('       ,  AA.outQty                                              OUTQTY                     ');
                        ADD('       ,  convert(float, 0)                                      CurrQty                    ');
                        ADD('FROM   (SELECT                                                                              ');
                        ADD('                A.PUTIN_DTE                                        Dte                      ');
                        ADD('               ,A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) Num ');
                        ADD('               ,A.SEND_DEPT_CD                                     Dept                     ');
                        ADD('               ,B.ASSET_CLS                                        ASSET_CLS                ');
                        ADD('               ,B.MTR_CD                                           MTR_CD                   ');
                        ADD('               ,B.MTR_SUBCD                                        MTR_SUBCD                ');
                        ADD('               ,B.QTY                                              inQty                    ');
                        ADD('               ,0                                                  outQty                   ');
                        ADD('        FROM    GEUSDICT A                                                                  ');
                        ADD('               ,GEUSDIDT B                                                                  ');
                        ADD('        WHERE   B.DEPT_CD         = ''' + edtDept.Text + '''                                ');
                        ADD('        AND     B.ASSET_CLS       = isnull(rtrim(''' + lsAsset_cls + '''), B.ASSET_CLS)     ');
                        ADD('        AND     B.MTR_CD          = isnull(rtrim(''' + lsMtr_cd + '''), B.MTR_CD)           ');
                        ADD('        AND     B.MTR_SUBCD       = isnull(rtrim(''' + lsMtr_subcd + '''), B.MTR_SUBCD)     ');
                        ADD('        AND     A.PUTIN_DTE Between ''' + FormatDateTime('YYYY-MM-DD', dtpFrom.Date) + ''' and ''' + FormatDateTime('YYYY-MM-DD', dtpTo.Date) + ''' ');
                        ADD('        AND     A.PUTIN_CLS       = B.PUTIN_CLS                                             ');
                        ADD('        AND     A.DEPT_CD         = B.DEPT_CD                                               ');
                        ADD('        AND     A.YR              = B.YR                                                    ');
                        ADD('        AND     A.SEQ             = B.SEQ                                                   ');
                        ADD('                                                                                            ');
                        ADD('       union all                                                                            ');
                        ADD('                                                                                            ');
                        ADD('        SELECT                                                                              ');
                        ADD('                C.TOUT_DTE                                        Dte                       ');
                        ADD('               ,C.TOUT_CLS||''-''||C.DEPT_CD||''-''||C.YR||''-''||convert(char, C.SEQ) Num  ');
                        ADD('               ,C.RECE_DEPT_CD                                    Dept                      ');
                        ADD('               ,D.ASSET_CLS                                       ASSET_CLS                 ');
                        ADD('               ,D.MTR_CD                                          MTR_CD                    ');
                        ADD('               ,D.MTR_SUBCD                                       MTR_SUBCD                 ');
                        ADD('               ,0                                                 inQty                     ');
                        ADD('               ,D.QTY * (CASE WHEN C.TOUT_CLS = ''C'' THEN -1 ELSE 1 END) outQty            ');
                        ADD('        FROM    GEUSDOCT C                                                                  ');
                        ADD('               ,GEUSDODT D                                                                  ');
                        ADD('        WHERE   D.DEPT_CD         = ''' + edtDept.Text + '''                                              ');
                        ADD('        AND     D.ASSET_CLS       = isnull(rtrim(''' + CDSet7.FieldByName('ASSET_CLS').AsString + '''), D.ASSET_CLS)                       ');
                        ADD('        AND     D.MTR_CD          = isnull(rtrim(''' + CDSet7.FieldByName('MTR_CD').AsString + '''), D.MTR_CD)                             ');
                        ADD('        AND     D.MTR_SUBCD       = isnull(rtrim(''' + CDSet7.FieldByName('MTR_SUBCD').AsString + '''), D.MTR_SUBCD)                       ');
                        ADD('        AND     C.TOUT_DTE  Between ''' + FormatDateTime('YYYY-MM-DD', dtpFrom.Date) + ''' and ''' + FormatDateTime('YYYY-MM-DD', dtpTo.Date) + ''' ');
                        ADD('        AND     C.TOUT_CLS        = D.TOUT_CLS                                              ');
                        ADD('        AND     C.DEPT_CD         = D.DEPT_CD                                               ');
                        ADD('        AND     C.YR              = D.YR                                                    ');
                        ADD('        AND     C.SEQ             = D.SEQ                                                   ');
                        ADD('       ) AA                                                                                 ');
                        ADD('       ,CCDEPART BB                                                                         ');
                        ADD('       ,GEMTCDIT CC                                                                         ');
                        ADD('       ,GCCACCTT DD                                                                         ');
                        ADD('       ,GEUSDSTT EE                                                                         ');
                        ADD('WHERE   AA.Dept         *= BB.DEPT_CD                                                       ');
                        ADD('AND     AA.ASSET_CLS    = CC.ASSET_CLS                                                      ');
                        ADD('AND     AA.MTR_CD       = CC.MTR_CD                                                         ');
                        ADD('AND     AA.MTR_SUBCD    = CC.MTR_SUBCD                                                      ');
                        ADD('AND     CC.ACCT_CD      = DD.ACCT_CD                                                        ');
                        ADD('AND     (AA.inQty      <> 0  OR AA.outQty <> 0)                                             ');
                        ADD('AND     EE.USE_DEPT_CD  = ''' + edtDept.Text + '''                                          ');
                        ADD('AND     AA.ASSET_CLS    = EE.ASSET_CLS                                                      ');
                        ADD('AND     AA.MTR_CD       = EE.MTR_CD                                                         ');
                        ADD('AND     AA.MTR_SUBCD    = EE.MTR_SUBCD                                                      ');
                        ADD(' ORDER BY DTE                                                                               ');
                     end;

               end;
            SQLWriter(CDS_QR);
            CDS_QR.Open;
            //      CDS_QR.IndexFieldNames:='ACCT_CD;ASSET_CLS;MTR_CD;MTR_SUBCD;DTE;NUM';

            with CDS_QR do
               begin
                  First;
                  while not (EOF) do
                     begin
                        mtrcd := FieldByName('MTR_CD').AsString;

                        with CDSet3.Parameters do
                           begin
                              ParamByName('USE_DEPT_CD').Value := edtDept.Text;
                              //2005-01-15            ParamByName('MANA_DEPT_CD').Value := cboDept.Text;
                              ParamByName('ASSET_CLS').Value := FieldByName('ASSET_CLS').AsString;
                              ParamByName('MTR_CD').Value := FieldByName('MTR_CD').AsString;
                              ParamByName('MTR_SUBCD').Value := FieldByName('MTR_SUBCD').AsString;
                              ParamByName('DTE').Value := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
                           end;

                        with CDSet3 do
                           begin
                              SQLWriter(CDSet3);
                              Open;
                              try
                                 cCurr := FieldByName('B_M_STCK_QTY').AsFloat;
                              except
                                 cCurr := 0;
                              end;
                              Close;
                           end;

                        while not (EOF) and (mtrcd = FieldByName('MTR_CD').AsString) do
                           begin
                              CDS_QR.Edit;
                              CDS_QR.FieldByName('BeforeQty').AsFloat := cCurr;
                              cCurr := cCurr
                                 + CDS_QR.FieldByName('INQTY').AsFloat
                                 - CDS_QR.FieldByName('OUTQTY').AsFloat;
                              CDS_QR.FieldByName('CurrQty').AsFloat := cCurr;
                              //            Post;
                              CDS_QR.Next;
                           end;
                     end;                         //while end;
               end;

            GE5402R2.CDS_QR.Clone(CDS_QR);
            //      GE5402R2.CDS_QR.IndexFieldNames:='ACCT_CD;ASSET_CLS;MTR_CD;MTR_SUBCD;DTE;NUM';

            Screen.Cursor := crDefault;

            if (TBitBtn(Sender).Name = 'bbt_Print') then
               GE5402R2.QuickRep1.Print
            else
               GE5402R2.QuickRep1.PreviewModal;
            GE5402R2.Free;
         end;

   end;

end;

procedure TGE5402S1.cboDept1Change(Sender: TObject);
begin
   cboAcct.Items.Clear;
   stxTact1.Caption := GetDeptNm(cboDept1.Text);
   with DM3, CDAcctNM do
      begin
         CDAcctNM.Parameters.ParamByName('I_MGT_DEPT_CD').Value := cboDept1.Text;
         CDAcctNM.Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
         if Active then
            First
         else
         begin
            SQLWriter(CDAcctNM);
            Open;
         end;
         cboAcct.Items.Add('ALL');
         while not (EOF) do
            begin
               cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
               meAcctNM.Lines.Add(FieldByName('ACCT_NM').AsString);
               Next;
            end;
         Close;
      end;

   // 관리부서에 따른 물품분류을 조회한다.
   with DM3, CDSet_FrctCls do
      begin
         combx_MtrFrctCls1.Items.Clear;
         Active := False;
         CDSet_FrctCls.Parameters.ParamByName('I_MGT_DEPT').value := cboDept1.Text;
         Active := True;
         if RecordCount <= 0 then
            exit;
         First;
         while not EOF do
            begin
               combx_MtrFrctCls1.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
               Next;
            end;
      end;
end;

procedure TGE5402S1.cboDeptChange(Sender: TObject);
begin
   cboAcct.Items.Clear;
   stxTact.Caption := GetDeptNm(cboDept.Text);
   with DM3, CDAcctNM do
      begin
         CDAcctNM.Parameters.ParamByName('I_MGT_DEPT_CD').Value := cboDept.Text;
         CDAcctNM.Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
         if Active then
            First
         else
         begin
            SQLWriter(CDAcctNM);
            Open;
         end;
         cboAcct.Items.Add('ALL');
         while not (EOF) do
            begin
               cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
               meAcctNM.Lines.Add(FieldByName('ACCT_NM').AsString);
               Next;
            end;
         Close;
      end;

   // 관리부서에 따른 물품분류을 조회한다.
   with DM3, CDSet_FrctCls do
      begin
         combx_MtrFrctCls.Items.Clear;
         Active := False;
         CDSet_FrctCls.Parameters.ParamByName('I_MGT_DEPT').value := cboDept.Text;
         Active := True;
         if RecordCount <= 0 then
            exit;
         First;
         while not EOF do
            begin
               combx_MtrFrctCls.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
               Next;
            end;
      end;
end;

procedure TGE5402S1.combx_MtrFrctClsChange(Sender: TObject);
begin
   if combx_MtrFrctCls.Text = '' then
      exit;
   with DM3 do
      begin
         CDSet_FrcClsNm.Active := False;
         CDSet_FrcClsNm.Parameters.ParamByName('I_MTR_FRCT_CLS').Value := combx_MtrFrctCls.Text;
         CDSet_FrcClsNm.Active := True;
         stx_MtrFrcCls.Caption := CDSet_FrcClsNm.FieldByName('MTR_FRCT_NM').AsString;
      end;

end;

procedure TGE5402S1.combx_MtrFrctCls1Change(Sender: TObject);
begin
   if combx_MtrFrctCls1.Text = '' then
      exit;
   with DM3 do
      begin
         CDSet_FrcClsNm.Active := False;
         CDSet_FrcClsNm.Parameters.ParamByName('I_MTR_FRCT_CLS').Value := combx_MtrFrctCls1.Text;
         CDSet_FrcClsNm.Active := True;
         stx_MtrFrcCls1.Caption := CDSet_FrcClsNm.FieldByName('MTR_FRCT_NM').AsString;
      end;
end;

procedure TGE5402S1.sbtClick(Sender: TObject);
begin
   if sbt.Caption = '물품코드' then
      sbt.Caption := '물 품 명'
   else
      sbt.Caption := '물품코드';
end;

procedure TGE5402S1.sbt2Click(Sender: TObject);
begin
   if sbt2.Caption = '물품코드' then
      sbt2.Caption := '물 품 명'
   else
      sbt2.Caption := '물품코드';
end;

procedure TGE5402S1.FormShow(Sender: TObject);
begin
   edtDept.CharCase := ecUpperCase;
   edtDept.ImeMode := imSAlpha;
   edtFrom.CharCase := ecUpperCase;
   cboDept1Change(NIL);
end;

procedure TGE5402S1.cboAcctEnter(Sender: TObject);
begin
{  if Trim(cboDept1.Text) = '' then
  begin
    ShowMessage('자산부서를 먼저 선택하시기 바랍니다.');
    Exit;
  end;
}
end;

end.
