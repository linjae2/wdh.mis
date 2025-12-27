unit GE2303T2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, DBClient, Provider , StdCtrls, ComCtrls,
  Buttons, ExtCtrls, ShellAPI, ADODB, DBGridEH, DBSumLst ;

type
  TGE2303S2 = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Bbt_Search: TBitBtn;
    dtp_DteF: TDateTimePicker;
    ed_Dept: TEdit;
    dtp_DteT: TDateTimePicker;
    stx_DeptNm: TStaticText;
    Panel4: TPanel;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    Label4: TLabel;
    DataSource2: TDataSource;
    DBGrid2: TDBGrid;
    Bbt_Excel: TBitBtn;
    Splitter1: TSplitter;
    combx_Vendor: TComboBox;
    combx_vendornm: TComboBox;
    Label5: TLabel;
    Panel5: TPanel;
    rb_1: TRadioButton;
    rb_2: TRadioButton;
    rb_3: TRadioButton;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1CONT_NO: TStringField;
    CDSet1CONT_SEND_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1YR: TStringField;
    CDSet1SEQ: TIntegerField;
    CDSet1VENDOR_CD: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1CONT_DTE: TStringField;
    CDSet1CONT_EDTE: TStringField;
    CDSet1MTR_CNT: TIntegerField;
    CDSet2CONT_NO: TStringField;
    CDSet2CONT_SEND_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2YR: TStringField;
    CDSet2SEQ: TIntegerField;
    CDSet2ASSET_CLS: TStringField;
    CDSet2MTR_CD: TStringField;
    CDSet2MTR_SUBCD: TStringField;
    CDSet2MTR_NM_KOR: TStringField;
    CDSet2VENDOR_CD: TStringField;
    CDSet2VENDOR_NM: TStringField;
    CDSet2CONT_DTE: TStringField;
    CDSet2CONT_EDTE: TStringField;
    CDSet2PUTIN_DTE: TStringField;
    CDSet2PUTIN_NO: TStringField;
    CDSet2DELAY_DATE: TIntegerField;
    CDSet2CONT_QTY: TBCDField;
    CDSet2PUTIN_QTY: TBCDField;
    CDSet2PUTIN_MONY: TBCDField;
    CDSet2caDELAY_DATE: TStringField;
    CDSet1PUTIN_DTE: TStringField;
    CDSet1MONY: TBCDField;
    CDSet1REAL_SUM: TIntegerField;
    DBSL_Result: TDBSumList;
    Label6: TLabel;
    lb_Tot_Sum: TLabel;
    Label7: TLabel;
    lbl_UnempIns: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    CDSet1PUTIN_MONY: TBCDField;
    procedure ed_DeptExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_ExcelClick(Sender: TObject);
    procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rb_1Click(Sender: TObject);
    procedure combx_VendorExit(Sender: TObject);
    procedure combx_VendorKeyPress(Sender: TObject; var Key: Char);
    procedure combx_vendornmExit(Sender: TObject);
    procedure combx_vendornmKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
  private
    { Private declarations }
    procedure selectData(aDEPT_CD, aVENDOR_CD, aFROM_DATE, aTO_DATE : String);
  public
    { Public declarations }
  end;

var
  GE2303S2: TGE2303S2;

implementation
uses DBT1, GeFunc, DBT0;
{$R *.DFM}
procedure TGE2303S2.selectData(aDEPT_CD, aVENDOR_CD, aFROM_DATE, aTO_DATE : String);
begin
   //납품지시 물품상세내역
   with   CDSet2 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
                + ' SELECT BB.CONT_SEND_CD||''-''||BB.DEPT_CD||replicate('' '',5-LEN(BB.DEPT_CD))||''-''||BB.YR||''-''||convert(varchar,BB.SEQ )          CONT_NO   '
                + '       ,BB.CONT_SEND_CD                                                                 CONT_SEND_CD                                             '
                + '       ,BB.DEPT_CD                                                                      DEPT_CD                                                  '
                + '       ,BB.YR                                                                           YR                                                       '
                + '       ,BB.SEQ                                                                          SEQ                                                      '
                + '       ,BB.ASSET_CLS                                                                    ASSET_CLS                                                '
                + '       ,BB.MTR_CD                                                                       MTR_CD                                                   '
                + '       ,BB.MTR_SUBCD                                                                    MTR_SUBCD                                                '
                + '       ,BB.MTR_NM_KOR                                                                   MTR_NM_KOR                                               '
                + '       ,BB.VENDOR_CD                                                                    VENDOR_CD                                                '
                + '       ,BB.VENDOR_NM                                                                    VENDOR_NM                                                '
                + '       ,BB.CONT_DTE                                                                     CONT_DTE                                                 '
                + '       ,BB.CONT_EDTE                                                                    CONT_EDTE                                                '
                + '       ,AA.PUTIN_DTE                                                                    PUTIN_DTE                                                '
                + '       ,AA.PUTIN_NO                                                                     PUTIN_NO                                                 '
                + '       ,datediff(day,  convert(datetime,BB.CONT_EDTE),convert(datetime,isnull(AA.PUTIN_DTE,''9999-12-31'')))  DELAY_DATE                         '
                + '       ,BB.CONT_QTY                                                                      CONT_QTY                                                '
                + '       ,isnull(AA.PUTIN_QTY, 0)                                                          PUTIN_QTY                                               '
                + '       ,isnull(AA.PUTIN_MONY,0)                                                          PUTIN_MONY                                              '
                + '    FROM                                                                                                                                         '
                + '        ( SELECT   substring(A.SUB_DOC_NO, 1,1)                             CONT_SEND_CD                                                         '
                + '                   ,str_replace(substring(A.SUB_DOC_NO, 2,5), ''-'',null)   DEPT_CD                                                              '
                + '                   ,substring(A.SUB_DOC_NO, 7,4)                            YR                                                                   '
                + '                   ,convert(int,substring(A.SUB_DOC_NO, 11,5))              SEQ                                                                  '
                + '                   ,A.PUTIN_DTE                                             PUTIN_DTE                                                            '
                + '                   ,A.PUTIN_CLS||''-''||A.DEPT_CD||replicate('' '',5-LEN(A.DEPT_CD))||''-''||A.YR||''-''||convert(varchar,A.SEQ)   PUTIN_NO      '
                + '                   ,B.LINE_NO                                          LINE_NO                                                                   '
                + '                   ,B.ASSET_CLS                                        ASSET_CLS                                                                 '
                + '                   ,B.MTR_CD                                           MTR_CD                                                                    '
                + '                   ,B.MTR_SUBCD                                        MTR_SUBCD                                                                 '
                + '                   ,B.QTY                                              PUTIN_QTY                                                                 '
                + '                   ,B.PUTIN_MONY                                       PUTIN_MONY                                                                '
                + '             FROM  GEMDPICT  A,  GEMDPIDT B                                                                                                      '
                + '            WHERE  A.PUTIN_CLS  = ''A''                                                                                                          '
                + '              AND  A.DEPT_CD    = ''' + aDEPT_CD + '''                                                                                           '
                + '              AND  A.VENDOR_CD  like isnull(rtrim(''' + aVENDOR_CD + ''') ,''%'')                                                                '
                + '              AND  A.PUTIN_DTE  >= ''' + aFROM_DATE + '''                                                                                        '
                + '              AND  A.SUB_DOC_NO like ''R%''                                                                                                      '
                + '              AND  A.BACK_RSN   IS NULL                                                                                                          '
                + '              AND  B.PUTIN_CLS  = A.PUTIN_CLS                                                                                                    '
                + '              AND  B.DEPT_CD    = A.DEPT_CD                                                                                                      '
                + '              AND  B.YR         = A.YR                                                                                                           '
                + '              AND  B.SEQ        = A.SEQ  ) AA ,                                                                                                  '
                + '          (                                                                                                                                      '
                + '            SELECT A.CONT_SEND_CD                               CONT_SEND_CD                                                                     '
                + '                  ,A.DEPT_CD                                    DEPT_CD                                                                          '
                + '                  ,A.YR                                         YR                                                                               '
                + '                  ,A.SEQ                                        SEQ                                                                              '
                + '                  ,A.CONT_DTE                                   CONT_DTE                                                                         '
                + '                  ,A.CONT_EDTE                                  CONT_EDTE                                                                        '
                + '                  ,A.VENDOR_CD                                  VENDOR_CD                                                                        '
                + '                  ,C.VENDOR_NM                                  VENDOR_NM                                                                        '
                + '                  ,B.ASSET_CLS                                  ASSET_CLS                                                                        '
                + '                  ,B.MTR_CD                                     MTR_CD                                                                           '
                + '                  ,B.MTR_SUBCD                                  MTR_SUBCD                                                                        '
                + '                  ,D.MTR_NM_KOR ||''(''||D.SZ||'')''                MTR_NM_KOR                                                                   '
                + '                  ,B.CONT_POINT_QTY                             CONT_QTY                                                                         '
                + '                  ,B.MONY                                       CONT_MONY                                                                        '
                + '             FROM  GECDCMNT A, GECDDETT B, GEVNDIFT C, GEMTCDIT D                                                                                '
                + '            WHERE A.CONT_SEND_CD = ''R''                                                                                                         '
                + '              AND A.DEPT_CD      = ''' + aDEPT_CD + '''                                                                                          '
                + '              AND A.VENDOR_CD  like isnull(rtrim(''' + aVENDOR_CD + ''' ),''%'')                                                                 '
                + '              AND A.CONT_DTE     BETWEEN  ''' + aFROM_DATE + '''  AND ''' + aTO_DATE + '''                                                       '
                + '              AND B.CONT_SEND_CD = A.CONT_SEND_CD                                                                                                '
                + '              AND B.DEPT_CD      = A.DEPT_CD                                                                                                     '
                + '              AND B.YR           = A.YR                                                                                                          '
                + '              AND B.SEQ          = A.SEQ                                                                                                         '
                + '              AND C.VENDOR_CD    = A.VENDOR_CD                                                                                                   '
                + '              AND D.ASSET_CLS    = B.ASSET_CLS                                                                                                   '
                + '              and D.MTR_CD       = B.MTR_CD                                                                                                      '
                + '              and D.MTR_SUBCD    = B.MTR_SUBCD ) BB                                                                                              '
                + ' WHERE AA.CONT_SEND_CD = BB.CONT_SEND_CD                                                                                                         '
                + '   AND AA.DEPT_CD      = BB.DEPT_CD                                                                                                              '
                + '   AND AA.YR           = BB.YR                                                                                                                   '
                + '   AND AA.SEQ          = BB.SEQ                                                                                                                  '
                + '   AND AA.ASSET_CLS    = BB.ASSET_CLS                                                                                                            '
                + '   AND AA.MTR_CD       = BB.MTR_CD                                                                                                               '
                + '   AND AA.MTR_SUBCD    = BB.MTR_SUBCD                                                                                                            '
                + ' union all                                                                                                                                       '
                + ' SELECT A.CONT_SEND_CD||''-''||A.DEPT_CD||replicate('' '',5-LEN(A.DEPT_CD))||''-''||A.YR||''-''||convert(varchar,A.SEQ )          CONT_NO        '
                + '       ,A.CONT_SEND_CD                                                                 CONT_SEND_CD                                              '
                + '       ,A.DEPT_CD                                                                      DEPT_CD                                                   '
                + '       ,A.YR                                                                           YR                                                        '
                + '       ,A.SEQ                                                                          SEQ                                                       '
                + '       ,B.ASSET_CLS                                                                    ASSET_CLS                                                 '
                + '       ,B.MTR_CD                                                                       MTR_CD                                                    '
                + '       ,B.MTR_SUBCD                                                                    MTR_SUBCD                                                 '
                + '       ,D.MTR_NM_KOR                                                                   MTR_NM_KOR                                                '
                + '       ,A.VENDOR_CD                                                                    VENDOR_CD                                                 '
                + '       ,C.VENDOR_NM                                                                    VENDOR_NM                                                 '
                + '       ,A.CONT_DTE                                                                     CONT_DTE                                                  '
                + '       ,A.CONT_EDTE                                                                    CONT_EDTE                                                 '
                + '       ,''미입고''                                                                     PUTIN_DTE                                                 '
                + '       ,''미입고''                                                                     PUTIN_NO                                                  '
                + '       ,0                                                                              DELAY_DATE                                                '
                + '       ,B.CONT_POINT_QTY                                                               CONT_QTY                                                  '
                + '       ,0                                                                              PUTIN_QTY                                                 '
                + '       ,0                                                                              PUTIN_MONY                                                '
                + '    FROM  GECDCMNT A, GECDDETT B, GEVNDIFT C, GEMTCDIT D                                                                                         '
                + '   WHERE A.CONT_SEND_CD = ''R''                                                                                                                  '
                + '     AND A.DEPT_CD      = ''' + aDEPT_CD + '''                                                                                                   '
                + '     AND A.VENDOR_CD  like isnull(rtrim(''' + aVENDOR_CD + ''' ),''%'')                                                                          '
                + '     AND A.CONT_DTE     BETWEEN  ''' + aFROM_DATE + '''  AND ''' + aTO_DATE + '''                                                                '
                + '     AND B.CONT_SEND_CD = A.CONT_SEND_CD                                                                                                         '
                + '     AND B.DEPT_CD      = A.DEPT_CD                                                                                                              '
                + '     AND B.YR           = A.YR                                                                                                                   '
                + '     AND B.SEQ          = A.SEQ                                                                                                                  '
                + '     AND C.VENDOR_CD    = A.VENDOR_CD                                                                                                            '
                + '     AND D.ASSET_CLS    = B.ASSET_CLS                                                                                                            '
                + '     and D.MTR_CD       = B.MTR_CD                                                                                                               '
                + '     and D.MTR_SUBCD    = B.MTR_SUBCD                                                                                                            '
                + '     and B.CONT_POINT_QTY - isnull(B.PUTIN_SUM_QTY,0) <> 0                                                                                       '
                + ' ORDER BY  CONT_SEND_CD                                                                                                                          '
                + '          ,DEPT_CD                                                                                                                               '
                + '          ,YR                                                                                                                                    '
                + '          ,SEQ                                                                                                                                   '
                + '          ,ASSET_CLS                                                                                                                             '
                + '          ,MTR_CD                                                                                                                                '
                + '          ,MTR_SUBCD                                                                                                                             '
                + '          ,PUTIN_DTE                                                                                                                             ' ;

      Open;
   end;

   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
                + ' SELECT AA.*, ISNULL(BB.PUTIN_MONY, 0) PUTIN_MONY FROM                                                                                 '
                + '( SELECT A.CONT_SEND_CD||''-''||A.DEPT_CD||replicate('' '',5-LEN(A.DEPT_CD))||''-''||A.YR||''-''||convert(varchar,A.SEQ )  CONT_NO     '
                + '        ,A.CONT_SEND_CD                                                                 CONT_SEND_CD                                   '
                + '        ,A.DEPT_CD                                                                      DEPT_CD                                        '
                + '        ,A.YR                                                                           YR                                             '
                + '        ,A.SEQ                                                                          SEQ                                            '
                + '        ,A.VENDOR_CD                                                                    VENDOR_CD                                      '
                + '        ,C.VENDOR_NM                                                                    VENDOR_NM                                      '
                + '        ,A.CONT_DTE                                                                     CONT_DTE                                       '
                + '        ,A.CONT_EDTE                                                                    CONT_EDTE                                      '
                + '        ,count(1)                                                                       MTR_CNT                                        '
                + '        ,case when (D.IN_SUM) is null then 0 else   D.IN_SUM end                        REAL_SUM                                       '
                + '        ,(case when  sum(B.CONT_POINT_QTY)-sum(isnull(B.PUTIN_SUM_QTY,0)) > 0 then ''미입고''                                          '
                + '              else  (select max(AA.PUTIN_DTE)                                                                                          '
                + '                       from GEMDPICT AA, GEMDPIDT BB                                                                                   '
                + '                      where AA.PUTIN_CLS  = ''A''                                                                                      '
                + '                        and AA.DEPT_CD    = ''' + aDEPT_CD + '''                                                                       '
                + '                        and AA.PUTIN_DTE >= ''' + aFROM_DATE + '''                                                                     '
                + '                        and BB.PUTIN_CLS  = AA.PUTIN_CLS                                                                               '
                + '                        and BB.DEPT_CD    = AA.DEPT_CD                                                                                 '
                + '                        and BB.YR         = AA.YR                                                                                      '
                + '                        and BB.SEQ        = AA.SEQ                                                                                     '
                + '                        and AA.SUB_DOC_NO = A.CONT_SEND_CD||A.DEPT_CD||replicate(''-'',5-LEN(A.DEPT_CD))||A.YR||convert(varchar,A.SEQ) '
                + '                    group by  AA.SUB_DOC_NO)                                                                                           '
                + '           end)     PUTIN_DTE                                                                                                          '
                + '                                                                                                                                       '
                + '        ,sum(B.MONY) MONY                                                                                                              '
                + '                                                                                                                                       '
                + '     FROM  GECDCMNT A, GECDDETT B, GEVNDIFT C,                                                                                         '
                + '     (SELECT CONT_SEND_CD, DEPT_CD, YR, SEQ, COUNT(1) IN_SUM FROM GECDDETT                                                             '
                + '     WHERE 1=1                                                                                                                         '
                + '     AND CONT_SEND_CD = ''R''                                                                                                          '
                + '     AND DEPT_CD = ''' + aDEPT_CD + '''                                                                                                '
                + '     AND PUTIN_SUM_QTY IS NOT NULL                                                                                                     '
                + '     GROUP BY CONT_SEND_CD, DEPT_CD, YR, SEQ) D                                                                                        '
                + '    WHERE A.CONT_SEND_CD = ''R''                                                                                                       '
                + '      AND A.DEPT_CD      = ''' + aDEPT_CD + '''                                                                                        '
                + '      AND A.VENDOR_CD  like isnull(rtrim(''' + aVENDOR_CD + ''' ),''%'')                                                               '
                + '      AND A.CONT_DTE     BETWEEN  ''' + aFROM_DATE + '''  AND ''' + aTO_DATE + '''                                                     '
                + '      AND B.CONT_SEND_CD = A.CONT_SEND_CD                                                                                              '
                + '      AND B.DEPT_CD      = A.DEPT_CD                                                                                                   '
                + '      AND B.YR           = A.YR                                                                                                        '
                + '      AND B.SEQ          = A.SEQ                                                                                                       '
                + '      AND C.VENDOR_CD    = A.VENDOR_CD                                                                                                 '
                + '      AND A.CONT_SEND_CD *= D.CONT_SEND_CD                                                                                             '
                + '      AND A.DEPT_CD      *= D.DEPT_CD                                                                                                  '
                + '      AND A.YR           *= D.YR                                                                                                       '
                + '      AND A.SEQ          *= D.SEQ                                                                                                      '
                + '  GROUP BY   A.CONT_SEND_CD                                                                                                            '
                + '            ,A.DEPT_CD                                                                                                                 '
                + '            ,A.YR                                                                                                                      '
                + '            ,A.SEQ                                                                                                                     '
                + '            ,A.VENDOR_CD                                                                                                               '
                + '            ,C.VENDOR_NM                                                                                                               '
                + '            ,A.CONT_DTE                                                                                                                '
                + '            ,A.CONT_EDTE                                                                                                               '
                + '            ,D.IN_SUM  ) AA,                                                                                                           '
                + '(       SELECT      substring(A.SUB_DOC_NO, 1,1)                             CONT_SEND_CD                                              '
                + '                   ,str_replace(substring(A.SUB_DOC_NO, 2,5), ''-'',null)   DEPT_CD                                                      '
                + '                   ,substring(A.SUB_DOC_NO, 7,4)                            YR                                                         '
                + '                   ,convert(int,substring(A.SUB_DOC_NO, 11,5))              SEQ                                                        '
                + '                   ,SUM(B.PUTIN_MONY)                                       PUTIN_MONY                                                 '
                + '             FROM  GEMDPICT  A,  GEMDPIDT B                                                                                            '
                + '            WHERE  A.PUTIN_CLS  = ''A''                                                                                                '
                + '              AND  A.DEPT_CD    = ''' + aDEPT_CD + '''                                                                                 '
                + '              AND  A.VENDOR_CD  like isnull(rtrim(''' + aVENDOR_CD + ''') ,''%'')                                                      '
                + '              AND  A.PUTIN_DTE  >= ''' + aFROM_DATE + '''                                                                              '
                + '              AND  A.SUB_DOC_NO like ''R%''                                                                                            '
                + '              AND  A.BACK_RSN   IS NULL                                                                                                '
                + '              AND  B.PUTIN_CLS  = A.PUTIN_CLS                                                                                          '
                + '              AND  B.DEPT_CD    = A.DEPT_CD                                                                                            '
                + '              AND  B.YR         = A.YR                                                                                                 '
                + '              AND  B.SEQ        = A.SEQ                                                                                                '
                + '              GROUP BY                                                                                                                 '
                + '                    substring(A.SUB_DOC_NO, 1,1)                                                                                       '
                + '                   ,str_replace(substring(A.SUB_DOC_NO, 2,5), ''-'',null)                                                                '
                + '                   ,substring(A.SUB_DOC_NO, 7,4)                                                                                       '
                + '                   ,convert(int,substring(A.SUB_DOC_NO, 11,5))         ) BB                                                            '
                + ' WHERE AA.CONT_SEND_CD *= BB.CONT_SEND_CD                                                                                              '
                + ' AND AA.DEPT_CD *= BB.DEPT_CD                                                                                                          '
                + ' AND AA.YR *= BB.YR                                                                                                                    '
                + ' AND AA.SEQ *= BB.SEQ                                                                                                                  ';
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

end;



procedure TGE2303S2.ed_DeptExit(Sender: TObject);
begin
   // 관리부서를 선택하고나면, 그 관리부서를 변수로 해서 선택된 관리부서가 관리하는 거래처 코드를 조회
  with DM1 do begin
    CDSet_Vendor.Active := False;
    CDSet_Vendor.Parameters.ParamByName('I_MANA_DEPT_CD').value  := ed_Dept.Text;
    CDSet_Vendor.Active := True;
    CDSet_Vendor.First;
    Combx_Vendor.Items.Clear;
    combx_vendornm.Items.Clear;
    while not CDSet_Vendor.EOF do begin
      addCombo_CODE(combx_Vendor, CDSet_Vendor.FieldbyName('VENDOR_CD').AsString, CDSet_Vendor.FieldByName('VENDOR_NM').AsString);
      addCombo_CODE(combx_vendornm, CDSet_Vendor.FieldbyName('VENDOR_NM').AsString, CDSet_Vendor.FieldByName('VENDOR_CD').AsString);

      CDSet_Vendor.Next;
    end;
  end;
  stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

procedure TGE2303S2.FormShow(Sender: TObject);
begin
  dtp_DteF.Date := Date;
  dtp_DteT.Date := Date;
  ed_Dept.Text  := s_DeptCD;
  stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
  rb_1.Checked    := true;
end;

procedure TGE2303S2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE2303S2 := nil;
end;

procedure TGE2303S2.Bbt_SearchClick(Sender: TObject);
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

procedure TGE2303S2.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TGE2303S2.Bbt_ExcelClick(Sender: TObject);
var
  oldFilter : String;
  sTitle    : String;
begin
  with CDSet2 do
  begin
     sTitle := '납품지시 대비 입고현황';
     oldFilter := Filter;  //oldFilter저장
     DisableControls;
     Filtered := False;
     Filter   := '';
     Filtered := True;

     if rb_2.Checked  then //이행(정상입고)
        Filter := ' (DELAY_DATE <= 0) '
     else if rb_3.Checked then
        Filter   := ' (DELAY_DATE > 0 ) or (DELAY_DATE = null) ';

     QryToExcel(CDSet2,1,sTitle);
     Filtered := False;
     Filter   := oldFilter;
     Filtered := True;
     EnableControls;
  end;
end;

procedure TGE2303S2.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then ed_DeptExit(Sender);
end;

procedure TGE2303S2.rb_1Click(Sender: TObject);
begin   
   rb_1.Font.Color := clBlack;
   rb_2.Font.Color := clBlack;
   rb_3.Font.Color := clBlack;

   (* 자기꺼 체크되면 다른거 체크 false *)
   if rb_1.Checked then
   begin
      rb_1.Font.Color := clRed;
      rb_2.Checked    := False;
      rb_3.Checked    := False;
   end
   else if rb_2.Checked then
   begin
      rb_1.Checked    := False;
      rb_2.Font.Color := clRed;
      rb_3.Checked    := False;
   end
   else if rb_3.Checked then
   begin
      rb_1.Checked    := False;
      rb_2.Checked    := False;
      rb_3.Font.Color := clRed;
   end ;

end;

procedure TGE2303S2.combx_VendorExit(Sender: TObject);
begin                                      
   setCombo_CODE(combx_VendorNm, combx_Vendor.Text);
end;

procedure TGE2303S2.combx_VendorKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then combx_VendorExit(Sender);
end;

procedure TGE2303S2.combx_vendornmExit(Sender: TObject);
begin
  combx_Vendor.ItemIndex := combx_Vendor.Items.IndexOf( getCombo_CODE(combx_VendorNm) );

end;

procedure TGE2303S2.combx_vendornmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key <> #13 then Exit;
   //ComboBox에 Enter시 drop시킴
   SendMessage(combx_vendornm.handle, CB_SHOWDROPDOWN, Integer(True), 0);
   combx_Vendor.ItemIndex   := combx_VendorNm.Items.IndexOf(combx_VendorNm.Text); 
end;

procedure TGE2303S2.CDSet1AfterScroll(DataSet: TDataSet);
begin
   with CDSet2 do
   begin
      Filtered := False;
      Filter := '';
      Filtered := True;

      Filtered := False;
      Filter := Filter + ' CONT_NO   = ''' + CDSet1.FieldByName('CONT_NO').AsString + '''';
      Filtered := True;
   end;   
end;

procedure TGE2303S2.CDSet1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      FieldByName('caDELAY_DATE').AsString := '0';

      if FieldByName('PUTIN_NO').AsString = '미입고' then
         FieldByName('caDELAY_DATE').AsString := ''
      else if StrToIntDef(FieldByname('DELAY_DATE').AsString,0) > 0 then
         FieldByName('caDELAY_DATE').AsString :=  IntToStr(FieldByname('DELAY_DATE').AsInteger) ;
   end;         


end;

procedure TGE2303S2.FormCreate(Sender: TObject);
begin
   ed_Dept.Text := s_DeptCD;
   ed_DeptExit(Sender);
end;

procedure TGE2303S2.DBSL_ResultSumListChanged(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    // 2008-03-06 납품지시별 물품건수 및 납품지시별 입고 건수 sum 내역 볼수 있도록 추가..약무계장(안성숙) 요청...
//////////// 2008-03-06 (*)

//    lb_Tot_Sum.Caption  := format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
    lb_Tot_Sum.Caption  := format('%16.0n ',[DBSL_Result.SumCollection.items[0].SumValue]);
    lbl_UnempIns.Caption  := format('%16.0n ',[DBSL_Result.SumCollection.items[1].SumValue]);
    Label9.Caption  := format('%16.0n ',[DBSL_Result.SumCollection.items[2].SumValue]);
    Label11.Caption  := format('%16.0n ',[DBSL_Result.SumCollection.items[3].SumValue]);
////////////////////////
  end;
end;

end.
