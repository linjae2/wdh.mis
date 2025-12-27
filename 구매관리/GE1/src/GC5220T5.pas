unit GC5220T5;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, StdCtrls, DBCtrls, Variants, ComCtrls, Buttons, ExtCtrls, ADODB;

type
  TGE5220S0 = class(TForm)
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_select: TBitBtn;
    bbt_Exit: TBitBtn;
    Label1: TLabel;
    dtp_From: TDateTimePicker;
    Label7: TLabel;
    dtp_To: TDateTimePicker;
    Label2: TLabel;
    ed_Dept: TEdit;
    Label4: TLabel;
    ed_Acct: TEdit;
    CDSet1: TADOQuery;
    Memo1: TMemo;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1COST_UNT: TStringField;
    CDSet1YR_BASE: TBCDField;
    CDSet1Q_BASE: TBCDField;
    CDSet1ESTI_MONY: TBCDField;
    CDSet1USED_MONY: TBCDField;
    CDSet1Q_ESTI_MONY: TBCDField;
    CDSet1Q_USED_MONY: TBCDField;
    CDSet1CaJAN1: TFloatField;
    CDSet1CaJAN2: TFloatField;
    CDSet1CaJAN3: TFloatField;
    CDSet1CaJAN4: TFloatField;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel7: TPanel;
    Panel6: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Panel11: TPanel;
    Panel12: TPanel;
    Panel13: TPanel;
    Panel14: TPanel;
    Panel15: TPanel;
    CDSetAC: TADOQuery;
    DSAC: TDataSource;
    bbt_print: TBitBtn;
    CDSet1LuCOST_UNT: TStringField;
    Panel16: TPanel;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_selectClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ed_DeptChange(Sender: TObject);
    procedure ed_AcctChange(Sender: TObject);
    procedure dblcombx_AcctClick(Sender: TObject);
    procedure dblcombx_DeptClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5220S0: TGE5220S0;

implementation

uses DBT0, GECommon, GEFunc;

{$R *.DFM}

procedure TGE5220S0.CDSet1CalcFields(DataSet: TDataSet);
begin
  with CDSet1 do begin
    FieldByName('CaJAN1').AsFloat := FieldByName('Q_BASE').AsFloat  - FieldByName('Q_ESTI_MONY').AsFloat;
    FieldByName('CaJAN2').AsFloat := FieldByName('Q_BASE').AsFloat  - FieldByName('Q_USED_MONY').AsFloat;
    FieldByName('CaJAN3').AsFloat := FieldByName('YR_BASE').AsFloat - FieldByName('ESTI_MONY').AsFloat;
    FieldByName('CaJAN4').AsFloat := FieldByName('YR_BASE').AsFloat - FieldByName('USED_MONY').AsFloat;
  end;
end;

procedure TGE5220S0.bbt_selectClick(Sender: TObject);
var
  wAcctcd, wCostunt, wSQuarter, wEQuarter, wYear, wBudCd : string;
begin
  try
    ShowWait(001);
    Application.ProcessMessages;

    wYear     := Copy(FormatDateTime('YYYYMMDD', dtp_From.Date), 1, 4);
    wAcctcd   := Trim(ed_Acct.Text) + '%';
    wCostunt  := Trim(ed_Dept.Text) + '%';
    wSQuarter := Format('%2.2d', [(StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_From.Date), 5, 2)) - 1) div 3 * 3 + 1]);
    wEQuarter := Format('%2.2d', [(StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_To.Date), 5, 2)) - 1) div 3 * 3 + 1]);
    wBudCd    := Trim(VarToStr(dblcombx_Bud_Cd.KeyValue)) + '%';

    with CDSet1 do begin
      Close;
      Sql.Clear;
      // 목단위까지 조회하기 위하여 쿼리문 수정함 (04-12-14)
      SQL.Text := ' SELECT AA.ACCT_CD,                                                            '
               + '         REPLICATE('''', (AA.LEVL-3)*2) + AA.ACCT_NM           ACCT_NM,         '
               + '         CASE WHEN AA.LEVL = 3 THEN NULL ELSE CC.COST_UNT END  COST_UNT,        '
               + '         SUM(ISNULL(CC.YR_BASE,0))           YR_BASE,                           '
               + '         SUM(ISNULL(CC.Q_BASE,0))            Q_BASE,                            '
               + '         SUM(ISNULL(CC.ESTI_MONY,0))         ESTI_MONY,                         '
               + '         SUM(ISNULL(CC.USED_MONY,0))         USED_MONY,                         '
               + '         SUM(ISNULL(CC.Q_ESTI_MONY,0))       Q_ESTI_MONY,                       '
               + '         SUM(ISNULL(CC.Q_USED_MONY,0))       Q_USED_MONY                        '
               + '    from GCCACCTT AA, GCCACCTT_CON BB,                                          '
               + '( SELECT E.ACCT_CD                           ACCT_CD  ,                         '
               + '         E.ACCT_NM                           ACCT_NM  ,                         '
               + '         A.COST_UNT                          COST_UNT ,                         '
               + '         FLOOR(ISNULL(A.YR_BASE,0)/1000)     YR_BASE  ,                         '
               + '         FLOOR(ISNULL(B.Q_BASE,0)/1000)      Q_BASE   ,                         '
               + '         FLOOR(ISNULL(C.ESTI_MONY,0)/1000)   ESTI_MONY ,                        '
               + '         FLOOR(ISNULL(C.USED_MONY,0)/1000)   USED_MONY ,                        '
               + '         FLOOR(ISNULL(D.ESTI_MONY,0)/1000)   Q_ESTI_MONY ,                      '
               + '         FLOOR(ISNULL(D.USED_MONY,0)/1000)   Q_USED_MONY                        '
               + '    FROM GCCACCTT E,                                                            '
               + '       ( SELECT ACCT_CD,                                                        '
               + '                COST_UNT,                                                       '
               + '                ISNULL(SUM(BASE_BUD),0)+ISNULL(SUM(ADD_BUD),0)+                 '
               + '                ISNULL(SUM(TRANS_BUD),0)     YR_BASE                            '
               + '           FROM GCBGEXTT                                                        '
               + '          WHERE FIS_YR     =   ''' + wYear    + '''                             '
               + '            AND COST_UNT  LIKE ''' + wCostUnt + '''                             '
               + '            AND ACCT_CD   LIKE ''' + wAcctCd  + '''                             '
               + '            AND BUD_CD    LIKE ''' + wBudCd   + '''                             '
               + '          GROUP BY ACCT_CD, COST_UNT )  A,                                      '
               + '       ( SELECT ACCT_CD,                                                        '
               + '                COST_UNT,                                                       '
               + '                ISNULL(SUM(BASE_BUD),0)  Q_BASE                                 '
               + '           FROM GCBGEXTT                                                        '
               + '          WHERE FIS_YR     =   ''' + wYear    + '''                             '
               + '            AND COST_UNT  LIKE ''' + wCostUnt + '''                             '
               + '            AND ACCT_CD   LIKE ''' + wAcctCd  + '''                             '
               + '            AND BUD_CD    LIKE ''' + wBudCd   + '''                             '
               + '            AND FIS_MONTH BETWEEN '''+wSQuarter+''' AND '''+wEQuarter+'''       '
               + '          GROUP BY ACCT_CD, COST_UNT )  B,                                      '
               + '       ( SELECT ACCT_CD,                                                        '
               + '                COST_UNT,                                                       '
               + '                ISNULL(SUM(ESTI_MONY),0) ESTI_MONY,                             '
               + '                ISNULL(SUM(USED_MONY),0) USED_MONY                              '
               + '           FROM GCBGAGRT                                                        '
               + '          WHERE FIS_YR   =   ''' + wYear    + '''                               '
               + '            AND BUD_DTE  <= '''+FormatDateTime('YYYYMMDD',dtp_To.Date)+'''      '
               + '            AND COST_UNT  LIKE ''' + wCostUnt + '''                             '
               + '            AND ACCT_CD   LIKE ''' + wAcctCd  + '''                             '
               + '            AND BUD_CD    LIKE ''' + wBudCd   + '''                             '
               + '            AND AGRE_STEP = ''3''                                               '
               + '          GROUP BY ACCT_CD, COST_UNT ) C,                                       '
               + '       ( SELECT ACCT_CD,                                                        '
               + '                COST_UNT,                                                       '
               + '                ISNULL(SUM(ESTI_MONY),0) ESTI_MONY,                             '
               + '                ISNULL(SUM(USED_MONY),0) USED_MONY                              '
               + '           FROM GCBGAGRT                                                        '
               + '          WHERE BUD_DTE BETWEEN '''+FormatDateTime('YYYYMMDD',dtp_From.Date)+''''
               + '            AND '''+FormatDateTime('YYYYMMDD', dtp_To.Date)+'''                 '
               + '            AND COST_UNT  LIKE ''' + wCostUnt + '''                             '
               + '            AND ACCT_CD   LIKE ''' + wAcctCd  + '''                             '
               + '            AND BUD_CD    LIKE ''' + wBudCd   + '''                             '
               + '            AND AGRE_STEP = ''3''                                               '
               + '          GROUP BY ACCT_CD, COST_UNT ) D                                        '
               + '    WHERE B.ACCT_CD  =* A.ACCT_CD                                               '
               + '      AND C.ACCT_CD  =* A.ACCT_CD                                               '
               + '      AND D.ACCT_CD  =* A.ACCT_CD                                               '
               + '      AND E.ACCT_CD  =* A.ACCT_CD                                               '
               + '      AND B.COST_UNT =* A.COST_UNT                                              '
               + '      AND C.COST_UNT =* A.COST_UNT                                              '
               + '      AND D.COST_UNT =* A.COST_UNT                                              '
               + ' ) CC                                                                           '
               + '   WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)'
               + '     AND BB.ACCT_CD in ( SELECT DISTINCT ACCT_CD                                '
               + '                           FROM GCBGEXTT                                        '
               + '                          WHERE FIS_YR      = ''' + wYear    + '''              '
               + '                            AND COST_UNT LIKE ''' + wCostUnt + '''              '
               + '                            AND ACCT_CD  LIKE ''' + wAcctCd  + '''              '
               + '                            AND BUD_CD   LIKE ''' + wBudCd   + ''')             '
               + '     AND AA.LEVL >= 3                                                           '
               + '     AND BB.ACCT_CD *= CC.ACCT_CD                                               '
               + '   GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL,CASE WHEN AA.LEVL=3 THEN NULL ELSE CC.COST_UNT END ';
      memo1.Text := sql.Text;                                                                    
      Open;                                                                                      
    end;                                                                                         
                                                                                                 
    bbt_Print.Enabled := Not (CDSet1.Eof);
                                                                                                 
  finally
    HideWait;                                                                                    
  end;
end;
                                                                                                 
procedure TGE5220S0.FormClose(Sender: TObject; var Action : TCloseAction);
begin
  Action := caFree;
end;

procedure TGE5220S0.FormShow(Sender: TObject);
begin
  CDSetAC.Close;
  CDSetAC.Open;

  dtp_From.Date := StrToDate(Copy(gSysDate, 1,8) + '01');
  dtp_To.Date   := StrToDate2(GetLastDate(dtp_From.Date) );
end;

procedure TGE5220S0.ed_DeptChange(Sender: TObject);
begin
  dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGE5220S0.ed_AcctChange(Sender: TObject);
begin
  dblcombx_acct.KeyValue := ed_acct.Text;
end;

procedure TGE5220S0.dblcombx_AcctClick(Sender: TObject);
begin
  ed_acct.Text := dblcombx_acct.KeyValue;
end;

procedure TGE5220S0.dblcombx_DeptClick(Sender: TObject);
begin
  ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGE5220S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE5220S0.BitBtn1Click(Sender: TObject);
begin
  GC9003S1 := TGC9003S1.Create(Application);
  GC9003S1.ShowModal;
  // 인수를 받는다.
  if Length(GC9003S1.sDeptCd) > 0 then
     ed_Dept.Text    := GC9003S1.sDeptCd;
  GC9003S1.Free;    
end;

procedure TGE5220S0.BitBtn2Click(Sender: TObject);
begin
  GCCommon.st_Gb := '1';
  GC9002S1 := TGC9002S1.Create(Application);
  GC9002S1.ShowModal;
  // 인수를 받는다.
  if Length(GC9002S1.sAcctCd) > 0 then
     ed_Acct.Text    := GC9002S1.sAcctCd;

  GC9002S1.Free;   
end;

procedure TGE5220S0.bbt_printClick(Sender: TObject);
begin
  try
    ShowWait(001);
    Application.ProcessMessages;

    CDSet1.DisableControls;
    GC5220S8 := TGC5220S8.Create(Application);
    GC5220S8.Qrl_date.Caption := '조회기간:' + FormatDateTime('YYYYMMDD', dtp_From.Date) + '~' + FormatDateTime('YYYYMMDD', dtp_To.Date);
    GC5220S8.QuickRep1.PreviewModal;

  finally
    CDSet1.EnableControls;
    GC5220S8 := nil;
    GC5220S8.Free;
  end;
end;

end.
