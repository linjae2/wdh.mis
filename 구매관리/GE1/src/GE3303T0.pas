unit GE3303T0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, ExtCtrls, DB, ADODB, StdCtrls, ComCtrls, Buttons;

type
  TGE3303S0 = class(TForm)
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    Bbt_Excel: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Bbt_Search: TBitBtn;
    dtp_DteF: TDateTimePicker;
    ed_Dept: TEdit;
    dtp_DteT: TDateTimePicker;
    stx_DeptNm: TStaticText;
    combx_Vendor: TComboBox;
    combx_vendornm: TComboBox;
    Panel5: TPanel;
    rb_1: TRadioButton;
    rb_2: TRadioButton;
    rb_3: TRadioButton;
    DataSource1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1CONT_NO: TStringField;
    CDSet1VENDOR_CD: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1CONT_DTE: TStringField;
    CDSet1MTR_CNT: TIntegerField;
    CDSet1PUTIN_DTE: TStringField;
    CDSet1MONY: TBCDField;
    DataSource2: TDataSource;
    CDSet2: TADOQuery;
    CDSet2CONT1_NO: TStringField;
    CDSet2ASSET_CLS: TStringField;
    CDSet2MTR_CD: TStringField;
    CDSet2MTR_SUBCD: TStringField;
    CDSet2MTR_NM_KOR: TStringField;
    CDSet2VENDOR_CD: TStringField;
    CDSet2VENDOR_NM: TStringField;
    CDSet2CONT_DTE: TStringField;
    CDSet2PUTIN_DTE: TStringField;
    CDSet2PUTIN_NO: TStringField;
    CDSet2PUTIN_QTY: TBCDField;
    CDSet2PUTIN_MONY: TBCDField;
    Panel4: TPanel;
    Splitter1: TSplitter;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    Label4: TLabel;
    DBGrid2: TDBGrid;
    Label6: TLabel;
    Memo1: TMemo;
    CDSet2CONT_NO: TStringField;
    Button1: TButton;
    CDSet2TOT_QTY: TBCDField;
    CDSet1CONT_QTY: TBCDField;
    CDSet1FCONT_DTE: TStringField;
    CDSet1SUB_DOC: TStringField;
    CDSet1SUB_DOC_NO: TStringField;
    CDSet1PUTIN_QTY: TBCDField;
    CDSet1QTY: TBCDField;
    CDSet1EZ_DEL_DATE: TStringField;
    CDSet1EZ_DEL_REASON: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure ed_DeptExit(Sender: TObject);
    procedure combx_VendorExit(Sender: TObject);
    procedure combx_VendorKeyPress(Sender: TObject; var Key: Char);
    procedure combx_vendornmExit(Sender: TObject);
    procedure combx_vendornmKeyPress(Sender: TObject; var Key: Char);
    procedure rb_1Click(Sender: TObject);
    procedure Bbt_ExcelClick(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
    procedure selectData(aDEPT_CD, aVENDOR_CD, aFROM_DATE, aTO_DATE : String);
  public
    { Public declarations }
  end;

procedure setCombo_CODE_LOC(aComboBox: TComboBox; aCODE: string);
var
  GE3303S0: TGE3303S0;

implementation

uses DBT1, GeFunc, DBT0;

{$R *.dfm}


procedure setCombo_CODE_LOC(aComboBox: TComboBox; aCODE: string);
var
    liInx: Integer;
begin
    for liInx := 0 to aComboBox.Items.Count - 1 do
    begin
        if TLabel(aComboBox.Items.Objects[liInx]).Caption = aCODE then
        begin
            aComboBox.ItemIndex := liInx;
            exit;
        end;
    end;
    aComboBox.ItemIndex := -1;
end;



procedure TGE3303S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3303S0 := nil;
end;

procedure TGE3303S0.FormShow(Sender: TObject);
begin
  dtp_DteF.Date := Date;
  dtp_DteT.Date := Date;
  ed_Dept.Text  := s_DeptCD;
  stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
  ed_DeptExit(Sender);
  rb_1.Checked  := true;

end;

procedure TGE3303S0.CDSet2CalcFields(DataSet: TDataSet);
begin
//with DataSet do
// begin
//    FieldByName('caDELAY_DATE').AsString := '0';

//    if FieldByName('PUTIN_NO').AsString = '미입고' then
//       FieldByName('caDELAY_DATE').AsString := ''
//    else if StrToIntDef(FieldByname('DELAY_DATE').AsString,0) > 0 then
//       FieldByName('caDELAY_DATE').AsString :=  IntToStr(FieldByname('DELAY_DATE').AsInteger) ;
// end;

end;

procedure TGE3303S0.CDSet1AfterScroll(DataSet: TDataSet);
begin
   with CDSet2 do
   begin

      Filtered := False;
      Filter := '';
      Filtered := True;

      Filtered := False;
      Filter := Filter + ' CONT_NO1  = ''' + CDSet1.FieldByName('CONT_NO').AsString + ''''
                       + ' and VENDOR_CD = ''' + CDSet1.FieldByName('VENDOR_CD').AsString + '''' ;

      Filtered := True;

   end;
end;

procedure TGE3303S0.ed_DeptExit(Sender: TObject);
begin
   // 관리부서를 선택하고나면, 그 관리부서를 변수로 해서 선택된 관리부서가 관리하는 거래처 코드를 조회
   with DM1 do begin
      CDSet_Vendor.Active := False;
      CDSet_Vendor.Parameters.ParamByName('I_MANA_DEPT_CD').value  := ed_Dept.Text;
      CDSet_Vendor.Active := True;
      CDSet_Vendor.First;
      Combx_Vendor.Items.Clear;
      combx_vendornm.Items.Clear;
      while not CDSet_Vendor.EOF do
      begin
         addCombo_CODE(combx_Vendor, CDSet_Vendor.FieldbyName('VENDOR_CD').AsString, CDSet_Vendor.FieldByName('VENDOR_NM').AsString);
         addCombo_CODE(combx_vendornm, CDSet_Vendor.FieldbyName('VENDOR_NM').AsString, CDSet_Vendor.FieldByName('VENDOR_CD').AsString);
        CDSet_Vendor.Next;
      end;
   end;
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE3303S0.combx_VendorExit(Sender: TObject);
begin
   setCombo_CODE_LOC(combx_VendorNm, combx_Vendor.Text);
end;

procedure TGE3303S0.combx_VendorKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then combx_VendorExit(Sender);
end;

procedure TGE3303S0.combx_vendornmExit(Sender: TObject);
begin
   combx_Vendor.ItemIndex := combx_Vendor.Items.IndexOf( getCombo_CODE(combx_VendorNm) );
end;

procedure TGE3303S0.combx_vendornmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key <> #13 then Exit;
   //ComboBox에 Enter시 drop시킴
   SendMessage(combx_vendornm.handle, CB_SHOWDROPDOWN, Integer(True), 0);
   combx_Vendor.ItemIndex   := combx_VendorNm.Items.IndexOf(combx_VendorNm.Text);

end;

procedure TGE3303S0.rb_1Click(Sender: TObject);
begin
   rb_1.Font.Color := clBlack;
   rb_2.Font.Color := clBlack;
   rb_3.Font.Color := clBlack;

   if (Sender is TRadioButton) then
      (Sender as TRadioButton).Font.Color := clRed;
end;

procedure TGE3303S0.Bbt_ExcelClick(Sender: TObject);
var
  oldFilter : String;
  sTitle    : String;
begin
  with CDSet2 do
  begin
     sTitle := '일반 구매요구 대비 입고현황';
     oldFilter := Filter;  //oldFilter저장
     DisableControls;
     Filtered := False;
     Filter   := '';
     Filtered := True;

     if rb_2.Checked  then //이행(정상입고)
         Filter := ' PUTIN_DTE <> ''미입고'' '
     else if rb_3.Checked then
         Filter   := ' PUTIN_DTE = ''미입고'' ';

     QryToExcel(CDSet2,1,sTitle);
     Filtered := False;
     Filter   := oldFilter;
     Filtered := True;
     EnableControls;
  end;

end;

procedure TGE3303S0.Bbt_SearchClick(Sender: TObject);
var
   sDelayCond : String;
begin
   ShowWait(1);
   Application.ProcessMessages;

   CDSet2.DisableControls;
   CDSet1.DisableControls;
   selectData(ed_Dept.Text, combx_Vendor.Text, FormatDateTime('YYYY-MM-DD',dtp_DteF.Date), FormatDateTime('YYYY-MM-DD',dtp_DteT.Date) );
   CDSet2.EnableControls;
   CDSet1.EnableControls;
   HideWait;
end;

procedure TGE3303S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE3303S0.selectData(aDEPT_CD, aVENDOR_CD, aFROM_DATE, aTO_DATE : String);
begin
   //물품상세내역

   with   CDSet2 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
                + ' SELECT BB.CONT_NO  CONT_NO ,                                                                                                                  '
                + #13#10 + '        BB.BUY_CLS||''-''||BB.DEPT_CD||replicate('' '',5-LEN(BB.DEPT_CD))||''-''||BB.YR||''-''||convert(varchar,BB.SEQ )  CONT_NO1,   '
                + #13#10 + '        BB.ASSET_CLS                                                                    ASSET_CLS                         ,           '
                + #13#10 + '        BB.MTR_CD                                                                       MTR_CD                            ,           '
                + #13#10 + '        BB.MTR_SUBCD                                                                    MTR_SUBCD                         ,           '
                + #13#10 + '        BB.MTR_NM_KOR                                                                   MTR_NM_KOR                        ,           '
                + #13#10 + '        BB.VENDOR_CD                                                                    VENDOR_CD                         ,           '
                + #13#10 + '        BB.VENDOR_NM                                                                    VENDOR_NM                         ,           '
                + #13#10 + '        BB.DTE                                                                          CONT_DTE                          ,           '
                + #13#10 + '        isnull(AA.PUTIN_DTE, ''미입고'')                                                PUTIN_DTE                         ,           '
                + #13#10 + '        AA.PUTIN_NO                                                                     PUTIN_NO                          ,           '
                + #13#10 + '        BB.TOT_QTY                                                                      TOT_QTY                           ,           '
                + #13#10 + '        isnull(BB.CONT_QTY, 0)                                                          CONT_QTY                          ,           '
                + #13#10 + '        isnull(BB.TOT_MONY, 0)                                                          TOT_MONY                          ,           '
                + #13#10 + '        isnull(AA.PUTIN_QTY, 0)                                                         PUTIN_QTY                         ,           '
                + #13#10 + '        isnull(AA.PUTIN_MONY,0)                                                         PUTIN_MONY                                    '
                + #13#10 + '  FROM (                                                                                                                              '
                + #13#10 + '        SELECT substring(A.SUB_DOC_NO, 1,1)                             CONT_SEND_CD                                     ,            '
                + #13#10 + '               str_replace(substring(A.SUB_DOC_NO, 2,5), ''-'',null)    DEPT_CD                                          ,            '
                + #13#10 + '		          substring(A.SUB_DOC_NO, 7,4)                             YR                                                ,            '
                + #13#10 + '		          convert(int,substring(A.SUB_DOC_NO, 11,5))               SEQ                                               ,            '
                + #13#10 + '		          A.PUTIN_DTE                                              PUTIN_DTE                                         ,            '
                + #13#10 + '		          A.PUTIN_CLS||''-''||A.DEPT_CD||replicate('' '',5-LEN(A.DEPT_CD))||''-''||A.YR||''-''||convert(varchar,A.SEQ)  PUTIN_NO, '
                + #13#10 + '		          B.ASSET_CLS                                        ASSET_CLS                                                  ,         '
                + #13#10 + '		          B.MTR_CD                                           MTR_CD                                                     ,         '
                + #13#10 + '		          B.MTR_SUBCD                                        MTR_SUBCD                                                  ,         '
                + #13#10 + '		          Max(B.QTY)                                         PUTIN_QTY                                                  ,         '
                + #13#10 + '		          Max(B.PUTIN_MONY)                                  PUTIN_MONY                                                           '
                + #13#10 + '         FROM  GEMDPICT  A,  GEMDPIDT B                                                                                               '
                + #13#10 + '        WHERE  A.PUTIN_CLS  = ''A''                                                                                                   '
                + #13#10 + '          AND  A.DEPT_CD    = ''' + aDEPT_CD + '''                                                                                    '
               // + #13#10 + '          AND  A.SEND_DEPT_CD  <> A.DEPT_CD                                                                                         '
                + #13#10 + '          AND  A.VENDOR_CD  like isnull(rtrim('''+ aVENDOR_CD +''') ,''%'')                                                           '
                + #13#10 + '          AND  A.PUTIN_DTE  >= '''+ aFROM_DATE + '''                                                                                  '
               // + #13#10 + '    	    AND  A.BACK_RSN   IS NULL                                                                                                 '
                + #13#10 + '          AND  B.PUTIN_CLS  = A.PUTIN_CLS                                                                                             '
                + #13#10 + '	        AND  B.DEPT_CD    = A.DEPT_CD                                                                                               '
                + #13#10 + '	        AND  B.YR         = A.YR                                                                                                    '
                + #13#10 + '	        AND  B.SEQ        = A.SEQ                                                                                                   '
                + #13#10 + '     Group By  substring(A.SUB_DOC_NO, 1,1)                             ,                                                             '
                + #13#10 + '               str_replace(substring(A.SUB_DOC_NO, 2,5), ''-'',null)    ,                                                             '
                + #13#10 + '		          substring(A.SUB_DOC_NO, 7,4)                             ,                                                              '
                + #13#10 + '		          convert(int,substring(A.SUB_DOC_NO, 11,5))               ,                                                              '
                + #13#10 + '		          A.PUTIN_DTE                                              ,                                                              '
                + #13#10 + '		          A.PUTIN_CLS||''-''||A.DEPT_CD||replicate('' '',5-LEN(A.DEPT_CD))||''-''||A.YR||''-''||convert(varchar,A.SEQ),           '
                + #13#10 + '		          B.ASSET_CLS                                                                                                 ,           '
                + #13#10 + '		          B.MTR_CD                                                                                                    ,           '
                + #13#10 + '		          B.MTR_SUBCD                                                                                                             '
                + #13#10 + '	                                        ) AA ,                                                                                      '
                + #13#10 + '        (SELECT A.DTE                                                                            DTE            ,                     '
                + #13#10 + '                A.BUY_CLS                                                                        BUY_CLS        ,                     '
                + #13#10 + '                A.DEPT_CD                                                                        DEPT_CD        ,                     '
                + #13#10 + '                A.YR                                                                             YR             ,                     '
                + #13#10 + '                A.SEQ                                                                            SEQ            ,                     '
                + #13#10 + '                C.CONT_SEND_CD||''-''||C.DEPT_CD||''-''||C.YR||''-''||convert(varchar,C.SEQ)     CONT_NO        ,                     '
                + #13#10 + '                C.CONT_SEND_CD                                                                   CONT_SEND_CD   ,                     '
                + #13#10 + '                C.DEPT_CD                                                                        DEPT_CD1       ,                     '
                + #13#10 + '                C.YR                                                                             YR1            ,                     '
                + #13#10 + '                C.SEQ                                                                            SEQ1           ,                     '
                + #13#10 + '                E.VENDOR_CD                                                                      VENDOR_CD      ,                     '
                + #13#10 + '                D.VENDOR_NM                                                                      VENDOR_NM      ,                     '
                + #13#10 + '                B.ASSET_CLS                                                                      ASSET_CLS      ,                     '
                + #13#10 + '                B.MTR_CD                                                                         MTR_CD         ,                     '
                + #13#10 + '                B.MTR_SUBCD                                                                      MTR_SUBCD      ,                     '
                + #13#10 + '                E.MTR_NM_KOR ||''(''||E.SZ||'')''                                                MTR_NM_KOR     ,                     '
                + #13#10 + '                C.CONT_POINT_QTY                                                                 CONT_QTY       ,                     '
                + #13#10 + '                B.MONY                                                                           TOT_MONY       ,                     '
                + #13#10 + '                B.AUTH_QTY                                                                       TOT_QTY                              '
                + #13#10 + '           from GEBRCMST A,                                                                                                           '
                + #13#10 + '                GEBRDEST B,                                                                                                           '
                + #13#10 + '                GECDDETT C,                                                                                                           '
                + #13#10 + '                GEVNDIFT D,                                                                                                           '
                + #13#10 + '                GEMTCDIT E                                                                                                            '
                + #13#10 + '          where B.BUY_CLS    = A.BUY_CLS                                                                                              '
                + #13#10 + '            and B.DEPT_CD    = A.DEPT_CD                                                                                              '
                + #13#10 + '            and B.YR         = A.YR                                                                                                   '
                + #13#10 + '            and B.SEQ        = A.SEQ                                                                                                  '
                + #13#10 + '            and ( rtrim(Str_replace(substring(A.BUY_NO,2,5),''-'','''')) = rtrim( ''' + aDEPT_CD + ''' )                              '
                + #13#10 + '                 or  A.DEPT_CD  = rtrim( ''' + aDEPT_CD + '''))                                                                       '
                + #13#10 + '            and A.DTE between ''' + aFROM_DATE + ''' and  ''' + aTO_DATE + '''                                                        '
                + #13#10 + '            and C.ACPTNO     =* A.ACPTNO                                                                                              '
                + #13#10 + '            and C.ASSET_CLS  =* B.ASSET_CLS                                                                                           '
                + #13#10 + '            and C.MTR_CD     =* B.MTR_CD                                                                                              '
                + #13#10 + '            and C.MTR_SUBCD  =* B.MTR_SUBCD                                                                                           '
                + #13#10 + '            and B.ASSET_CLS  = E.ASSET_CLS                                                                                            '
                + #13#10 + '            and B.MTR_CD     = E.MTR_CD                                                                                               '
                + #13#10 + '            and B.MTR_SUBCD  = E.MTR_SUBCD                                                                                            '
                + #13#10 + '            and D.VENDOR_CD  like isnull(rtrim(''' + aVENDOR_CD + ''' ),''%'')                                                        '
                + #13#10 + '            and D.VENDOR_CD  = E.VENDOR_CD ) BB                                                                                       '
                + #13#10 + '  WHERE AA.YR           =* BB.YR                                                                                                      '
                + #13#10 + '    AND AA.CONT_SEND_CD||AA.DEPT_CD||AA.YR||convert(varchar,AA.SEQ) =* BB.CONT_SEND_CD||BB.DEPT_CD1||BB.YR1||convert(varchar,BB.SEQ1) '
                + #13#10 + '    AND BB.ASSET_CLS    = ''1''                                                                                                       '
                + #13#10 + '    AND AA.ASSET_CLS    =* BB.ASSET_CLS                                                                                               '
                + #13#10 + '    AND AA.MTR_CD       =* BB.MTR_CD                                                                                                  '
                + #13#10 + '    AND AA.MTR_SUBCD    =* BB.MTR_SUBCD                                                                                               ';
      Open;
   end;

   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
                + #13#10 + ' SELECT  AAA.CONT_NO                                    CONT_NO                                                     '
                + #13#10 + '        ,AAA.VENDOR_CD                                  VENDOR_CD                                                   '
                + #13#10 + '        ,AAA.VENDOR_NM                                  VENDOR_NM                                                   '
                + #13#10 + '        ,AAA.CONT_DTE                                   CONT_DTE                                                    '
                + #13#10 + '        ,AAA.MTR_CNT                                    MTR_CNT                                                     '
                + #13#10 + '        ,AAA.CONT_QTY                                   CONT_QTY                                                    '
                + #13#10 + '        ,CASE WHEN BBB.PUTIN_DTE IS NULL THEN B_MONY ELSE C_MONY END  MONY                                          '
                + #13#10 + '        ,isnull(AAA.FCONT_DTE, ''미계약'')                 FCONT_DTE                                                '
                //+ #13#10 + '        ,CASE WHEN BBB.SUB_DOC IS NULL THEN isnull(BBB.SUB_DOC,'''')  ELSE  BBB.SUB_DOC END  SUB_DOC              '
                + #13#10 + '        ,CASE WHEN AAA.SUB_DOC IS NULL THEN isnull(AAA.SUB_DOC,'''')  ELSE  AAA.SUB_DOC1 END  SUB_DOC               '
                + #13#10 + '        ,isnull(BBB.PUTIN_DTE, ''미입고'')                  PUTIN_DTE                                               '
                + #13#10 + '        ,CASE WHEN BBB.SUB_DOC_NO IS NULL THEN isnull(BBB.SUB_DOC_NO,'''')  ELSE  BBB.SUB_DOC_NO END  SUB_DOC_NO    '
                + #13#10 + '        ,AAA.PUTIN_QTY                                  PUTIN_QTY                                                   '
                + #13#10 + '        ,AAA.QTY                                        QTY                                                         '
                + #13#10 + '        ,AAA.EZ_DEL_DATE                                EZ_DEL_DATE                                                 '
                + #13#10 + '        ,AAA.EZ_DEL_REASON                              EZ_DEL_REASON                                               '
                + #13#10 + '      FROM (                                                                                                                                    '
                + #13#10 + '              SELECT A.BUY_CLS||''-''||A.DEPT_CD||replicate('' '',5-LEN(A.DEPT_CD))||''-''||A.YR||''-''||convert(varchar,A.SEQ ) CONT_NO ,      '
                + #13#10 + '                     C.CONT_SEND_CD                                                                 CONT_SEND_CD                       ,        '
                + #13#10 + '                     C.DEPT_CD                                                                      DEPT_CD                            ,        '
                + #13#10 + '                     C.YR                                                                           YR                                 ,        '
                + #13#10 + '                     C.SEQ                                                                          SEQ                                ,        '
                + #13#10 + '                     A.SEQ                                                                          ASEQ                               ,        '
                + #13#10 + '                     E.VENDOR_CD                                                                    VENDOR_CD                          ,        '
                + #13#10 + '                     D.VENDOR_NM                                                                    VENDOR_NM                          ,        '
                + #13#10 + '                     A.DTE                                                                          CONT_DTE                           ,        '
                + #13#10 + '                     F.CONT_DTE                                                                     FCONT_DTE                          ,        '
                + #13#10 + '                     count(1)                                                                       MTR_CNT                            ,        '
                + #13#10 + '                     sum(isnull(C.CONT_POINT_QTY,0))                                                CONT_QTY                           ,        '
                + #13#10 + '                     sum(isnull(C.PUTIN_SUM_QTY,0))                                                 PUTIN_QTY                          ,        '
                + #13#10 + '                     sum(isnull(C.CONT_POINT_QTY,0)) - sum(isnull(C.PUTIN_SUM_QTY,0))               QTY                                ,        '
                + #13#10 + '                     sum(B.MONY)                                                                    B_MONY                             ,        '
                + #13#10 + '                     sum(C.MONY)                                                                    C_MONY                             ,        '
                + #13#10 + '                     C.CONT_SEND_CD||C.DEPT_CD||replicate('' '',5-LEN(C.DEPT_CD))||C.YR||convert(varchar,C.SEQ )         SUB_DOC       ,        '
                + #13#10 + '                     C.CONT_SEND_CD||''-''||C.DEPT_CD||replicate('' '',5-LEN(C.DEPT_CD))||''-''||C.YR||''-''||convert(varchar,C.SEQ ) SUB_DOC1, '
                + #13#10 + '                     A.EZ_DEL_DATE ,A.EZ_DEL_REASON                                                                                             '
                + #13#10 + '               FROM  GEBRCMST A, GEBRDEST B, GECDDETT C, GEVNDIFT D, GEMTCDIT E   ,GECDCMNT F                                                   '
                + #13#10 + '              WHERE B.BUY_CLS    = A.BUY_CLS                                                                                                    '
                + #13#10 + '                and B.DEPT_CD    = A.DEPT_CD                                                                                                    '
                + #13#10 + '                and B.YR         = A.YR                                                                                                         '
                + #13#10 + '                and B.SEQ        = A.SEQ                                                                                                        '
                + #13#10 + '                and ( rtrim(Str_replace(substring(A.BUY_NO,2,5),''-'','''')) = rtrim( ''' + aDEPT_CD + ''' )                                    '
                + #13#10 + '                     or  A.DEPT_CD  = rtrim( ''' + aDEPT_CD + '''))                                                                             '
                + #13#10 + '                and A.DTE between ''' + aFROM_DATE + ''' and  ''' + aTO_DATE + '''                                                              '
                + #13#10 + '                and C.ACPTNO     =* A.ACPTNO                                                                                                    '
                + #13#10 + '                and C.ASSET_CLS  =* B.ASSET_CLS                                                                                                 '
                + #13#10 + '                and C.MTR_CD     =* B.MTR_CD                                                                                                    '
                + #13#10 + '                and C.MTR_SUBCD  =* B.MTR_SUBCD                                                                                                 '
                + #13#10 + '                and B.ASSET_CLS  = ''1''                                                                                                        '
                + #13#10 + '                and B.ASSET_CLS  = E.ASSET_CLS                                                                                                  '
                + #13#10 + '                and B.MTR_CD     = E.MTR_CD                                                                                                     '
                + #13#10 + '                and B.MTR_SUBCD  = E.MTR_SUBCD                                                                                                  '
                + #13#10 + '                and E.VENDOR_CD like isnull(rtrim(''' + aVENDOR_CD + ''' ),''%'')                                                               '
                + #13#10 + '                and D.VENDOR_CD  = E.VENDOR_CD                                                                                                  '
                + #13#10 + '                and  F.CONT_SEND_CD =* C.CONT_SEND_CD                                                                                           '
                + #13#10 + '                and  F.DEPT_CD      =* C.DEPT_CD                                                                                                '
                + #13#10 + '                and  F.YR           =* C.YR                                                                                                     '
                + #13#10 + '                and  F.SEQ          =* C.SEQ                                                                                                    '
                + #13#10 + '              GROUP BY                                                                                                                          '
                + #13#10 + '                    A.BUY_CLS||''-''||A.DEPT_CD||replicate('' '',5-LEN(A.DEPT_CD))||''-''||A.YR||''-''||convert(varchar,A.SEQ ),                '
                + #13#10 + '                    C.CONT_SEND_CD,                                                                                                             '
                + #13#10 + '                    C.DEPT_CD,                                                                                                                  '
                + #13#10 + '                    C.YR,                                                                                                                       '
                + #13#10 + '                    C.SEQ,A.SEQ ,                                                                                                               '
                + #13#10 + '                    E.VENDOR_CD,                                                                                                                '
                + #13#10 + '                    D.VENDOR_NM,                                                                                                                '
                + #13#10 + '                    A.DTE ,F.CONT_DTE,                                                                                                          '
                + #13#10 + '                    C.CONT_SEND_CD||C.DEPT_CD||replicate('' '',5-LEN(C.DEPT_CD))||C.YR||convert(varchar,C.SEQ )   ,                             '
                + #13#10 + '                    C.CONT_SEND_CD||''-''||C.DEPT_CD||replicate('' '',5-LEN(C.DEPT_CD))||''-''||C.YR||''-''||convert(varchar,C.SEQ ) ,          '
                + #13#10 + '                    A.EZ_DEL_DATE ,A.EZ_DEL_REASON                                                                                              '
                + #13#10 + '              ) AAA,                                                                                                                            '
                + #13#10 + '            ( SELECT CONT_SEND_CD||DEPT_CD||replicate('' '',5-LEN(DEPT_CD))|| YR||convert(varchar,SEQ) SUB_DOC                                  '
                + #13#10 + '                     ,AA.SUB_DOC_NO,                                                                                                            '
                + #13#10 + '                      max(AA.PUTIN_DTE) PUTIN_DTE                                                                                               '
                + #13#10 + '               FROM( SELECT  substring(AA.SUB_DOC_NO, 1,1)                               CONT_SEND_CD,                                          '
                + #13#10 + '                             str_replace(substring(AA.SUB_DOC_NO, 2,5), ''-'',null)      DEPT_CD,                                               '
                + #13#10 + '                             substring(AA.SUB_DOC_NO, 7,4)                               YR,                                                    '
                + #13#10 + '                             convert(int,substring(AA.SUB_DOC_NO, 11,5))                 SEQ,                                                   '
                + #13#10 + '                             PUTIN_DTE                                                                                                          '
                + #13#10 + '                            ,AA.PUTIN_CLS||''-''||AA.DEPT_CD||''-''||AA.YR||''-''||convert(varchar,AA.SEQ)    SUB_DOC_NO                        '
                + #13#10 + '                      from  GEMDPICT AA, GEMDPIDT BB                                                                                            '
                + #13#10 + '                     where AA.PUTIN_CLS  = ''A''                                                                                                '
                + #13#10 + '                       and AA.DEPT_CD    = ''' + aDEPT_CD + '''                                                                                 '
                + #13#10 + '                       and AA.PUTIN_DTE >= ''' + aFROM_DATE + '''                                                                               '
                + #13#10 + '                       and BB.PUTIN_CLS  = AA.PUTIN_CLS                                                                                         '
                + #13#10 + '                       and BB.DEPT_CD    = AA.DEPT_CD                                                                                           '
                + #13#10 + '                       and BB.YR         = AA.YR                                                                                                '
                + #13#10 + '                       and BB.SEQ        = AA.SEQ                                                                                               '
                + #13#10 + '                     )AA                                                                                                                        '
                + #13#10 + '              group by  CONT_SEND_CD||DEPT_CD||replicate('' '',5-LEN(DEPT_CD))|| YR||convert(varchar,SEQ),AA.SUB_DOC_NO                         '
                + #13#10 + '             ) BBB                                                                                                                              '
                //+ #13#10 + '      where AAA.CONT_SEND_CD||AAA.DEPT_CD||replicate('' '',5-LEN(AAA.DEPT_CD))||AAA.YR||convert(varchar,AAA.SEQ ) *= BBB.SUB_DOC                '
                + #13#10 + '         where AAA.SUB_DOC *= BBB.SUB_DOC                                                                                                       '
                + #13#10 + 'order by AAA.ASEQ                                                                                                                               ';
      Open;
      Filtered := False;
      Filter   := '';
      Filtered := True;

      Filtered := False;
      if rb_2.Checked  then //이행(정상입고)
         Filter := ' PUTIN_DTE <> ''미입고'' '
      else if rb_3.Checked then
         Filter   := ' PUTIN_DTE = ''미입고'' ';

      Filtered := True;
   end;
   Memo1.Lines.Add(CDSet1.SQL.Text);
   Memo1.Lines.Add(CDSet2.SQL.Text);
end;

procedure TGE3303S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then ed_DeptExit(Sender);
end;

procedure TGE3303S0.Button1Click(Sender: TObject);
begin
   Memo1.Visible := not Memo1.Visible;
end;

end.
