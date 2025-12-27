unit GE5220T0;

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
    Label4: TLabel;
    CDSet1: TADOQuery;
    Memo1: TMemo;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1YR_BASE: TBCDField;
    CDSet1Q_BASE: TBCDField;
    CDSet1ESTI_MONY: TBCDField;
    CDSet1USED_MONY: TBCDField;
    CDSet1Q_ESTI_MONY: TBCDField;
    CDSet1Q_USED_MONY: TBCDField;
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
    bbt_print: TBitBtn;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    combx_acct_f: TComboBox;
    Label3: TLabel;
    combx_acct_t: TComboBox;
    CDSet1QR_ESTI_MONY: TBCDField;
    CDSet1QR_USED_MONY: TBCDField;
    CDSet1R_ESTI_MONY: TBCDField;
    CDSet1R_USED_MONY: TBCDField;
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_selectClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5220S0: TGE5220S0;

implementation

uses DBT0, GECommon, GEFunc, DBT1, GE5220B0;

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
  wSAcctcd,wEAcctcd, wCostunt, wSQuarter, wEQuarter, wYear, wSDate, wEDate : string;
begin
  try
    if Trim(combx_MgtDept.Text) = '' then
    begin
       Showmessage('부서를 선택하십시오');
       Exit;
    end;

    ShowWait(001);
    Application.ProcessMessages;


    wYear     := Copy(FormatDateTime('YYYY-MM-DD', dtp_From.Date), 1, 4);
    wSAcctcd  := Trim(combx_acct_f.Text) ;
    wEAcctcd  := Trim(combx_acct_T.Text) ;
    wCostunt  := Trim(combx_MgtDept.Text);
    wSQuarter := Format('%2.2d', [(StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_From.Date), 5, 2)) - 1) div 3 * 3 + 1]);
    wEQuarter := Format('%2.2d', [(StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_To.Date), 5, 2)) - 1) div 3 * 3 + 1]);
    wSDate    := FormatDateTime('YYYY-MM-DD', dtp_From.Date);
    wEDate    := FormatDateTime('YYYY-MM-DD', dtp_To.Date);

    with CDSet1 do begin
      Close;
      SQL.Clear;
      SQL.Text := SQL.Text
                +#13#10+'  SELECT JJ.ACCT_CD                   ACCT_CD                                                     '
                +#13#10+'       , JJ.ACCT_NM                   ACCT_NM                                                     '
                +#13#10+'       , FLOOR(SUM(ISNULL(Q_BASE     ,0))/1000)   Q_BASE                                          '
                +#13#10+'       , FLOOR(SUM(ISNULL(Q_ESTI_MONY,0))/1000)   Q_ESTI_MONY                                     '
                +#13#10+'       , FLOOR(SUM(ISNULL(Q_USED_MONY,0))/1000)   Q_USED_MONY                                     '
                +#13#10+'       , FLOOR(SUM(ISNULL(Q_BASE     ,0)-ISNULL(Q_ESTI_MONY,0))/1000) QR_ESTI_MONY           '
                +#13#10+'       , FLOOR(SUM(ISNULL(Q_BASE     ,0)-ISNULL(Q_USED_MONY,0))/1000) QR_USED_MONY           '
                +#13#10+'       , FLOOR(SUM(ISNULL(YR_BASE    ,0))/1000)   YR_BASE                                         '
                +#13#10+'       , FLOOR(SUM(ISNULL(ESTI_MONY  ,0))/1000)   ESTI_MONY                                       '
                +#13#10+'       , FLOOR(SUM(ISNULL(USED_MONY  ,0))/1000)   USED_MONY                                       '
                +#13#10+'       , FLOOR(SUM(ISNULL(YR_BASE    ,0)-ISNULL(ESTI_MONY  ,0))/1000) R_ESTI_MONY            '
                +#13#10+'       , FLOOR(SUM(ISNULL(YR_BASE    ,0)-ISNULL(USED_MONY  ,0))/1000) R_USED_MONY            '
                +#13#10+'  FROM GCCACCTT JJ                                                                                '
                +#13#10+'      ,( SELECT ACCT_CD                                                                           '
                +#13#10+'               , ISNULL(BASE_BUD,0)+ISNULL(ADD_BUD,0)+ ISNULL(TRANS_BUD,0)     YR_BASE            '
                +#13#10+'               , (CASE WHEN (FIS_MONTH BETWEEN '''+wSQuarter+''' AND '''+wEQuarter+''') THEN ISNULL(BASE_BUD,0)+ISNULL(ADD_BUD,0)+ ISNULL(TRANS_BUD,0)  '
                +#13#10+'                       ELSE 0                                                                     '
                +#13#10+'                  END) Q_BASE                                                                     '
                +#13#10+'               , 0 Q_ESTI_MONY                                                                    '
                +#13#10+'               , 0 ESTI_MONY                                                                      '
                +#13#10+'               , 0 Q_USED_MONY                                                                    '
                +#13#10+'               , 0 USED_MONY                                                                      '
                +#13#10+'          FROM GCBGEXTT                                                                           '
                +#13#10+'         WHERE FIS_YR     =   '''+wYear+'''                                                       '
                +#13#10+'           AND COST_UNT  LIKE '''+wCostunt+'''                                                    '
                +#13#10+'           AND BUD_CD    LIKE ''3''                                                               '
                +#13#10+'      UNION ALL                                                                                   '
                +#13#10+'        SELECT A.ACCT_CD     ACCT_CD                                                              '
                +#13#10+'              , 0  YR_BASE                                                                        '
                +#13#10+'              , 0  Q_BASE                                                                         '
                +#13#10+'              ,(CASE WHEN (B.DTE BETWEEN '''+wSDate+''' AND '''+wEDate+''') THEN A.MONY           '
                +#13#10+'                      ELSE 0                                                                      '
                +#13#10+'                 END     )   Q_ESTI_MONY                                                          '
                +#13#10+'              ,A.MONY        ESTI_MONY                                                            '
                +#13#10+'              ,0             Q_USED_MONY                                                          '
                +#13#10+'              ,0             USED_MONY                                                            '
                +#13#10+'          FROM GEBRDEST A, GEBRCMST B                                                             '
                +#13#10+'         WHERE B.DTE        BETWEEN '''+wYear+'-01-01'' AND '''+wEDate+'''                        '
                +#13#10+'           AND B.DEPT_CD    = '''+wCostunt+'''                                                    '
                +#13#10+'           AND A.BUY_CLS    = B.BUY_CLS                                                           '
                +#13#10+'           AND A.DEPT_CD    = B.DEPT_CD                                                           '
                +#13#10+'           AND A.YR         = B.YR                                                                '
                +#13#10+'           AND A.SEQ        = B.SEQ                                                               '
                +#13#10+'           AND B.BUY_REQ_CLS  = ''1''                                                             '
                +#13#10+'           AND B.EZ_DEL_DATE IS NULL                                                              '
                +#13#10+'      UNION ALL                                                                                   '
                +#13#10+'        SELECT A.ACCT_CD     ACCT_CD                                                              '
                +#13#10+'              , 0  YR_BASE                                                                        '
                +#13#10+'              , 0  Q_BASE                                                                         '
                +#13#10+'              ,(CASE WHEN (B.CONT_DTE BETWEEN '''+wSDate+''' AND '''+wEDate+''') THEN A.MONY      '
                +#13#10+'                      ELSE 0                                                                      '
                +#13#10+'                 END     )   Q_ESTI_MONY                                                          '
                +#13#10+'              ,A.MONY        ESTI_MONY                                                            '
                +#13#10+'              ,0             Q_USED_MONY                                                          '
                +#13#10+'              ,0             USED_MONY                                                            '
                +#13#10+'          FROM GECDDETT A, GECDCMNT B                                                             '
                +#13#10+'         WHERE B.CONT_DTE      BETWEEN '''+wYear+'-01-01'' AND '''+wEDate+'''                     '
                +#13#10+'           AND B.DEPT_CD       = '''+wCostunt+'''                                                 '
                +#13#10+'           AND A.CONT_SEND_CD  = B.CONT_SEND_CD                                                   '
                +#13#10+'           AND A.DEPT_CD       = B.DEPT_CD                                                        '
                +#13#10+'           AND A.YR            = B.YR                                                             '
                +#13#10+'           AND A.SEQ           = B.SEQ                                                            '
                +#13#10+'           AND A.CONT_SEND_CD  = ''R''                                                            '
                +#13#10+'      UNION ALL                                                                                   '
                +#13#10+'        SELECT C.ACCT_CD     ACCT_CD                                                              '
                +#13#10+'              ,0             YR_BASE                                                              '
                +#13#10+'              ,0             Q_BASE                                                               '
                +#13#10+'              ,0             Q_ESTI_MONY                                                          '
                +#13#10+'              ,0             ESTI_MONY                                                            '
                +#13#10+'              ,(CASE WHEN (B.PUTIN_DTE BETWEEN '''+wSDate+''' AND '''+wEDate+''') THEN A.PUTIN_MONY '
                +#13#10+'                      ELSE 0                                                                      '
                +#13#10+'                 END     )   Q_USED_MONY                                                          '
                +#13#10+'              ,A.PUTIN_MONY  USED_MONY                                                            '
                +#13#10+'          FROM GEMDPIDT A, GEMDPICT B, GEMTCDIT C                                                 '
                +#13#10+'         WHERE B.PUTIN_DTE BETWEEN '''+wYear+'-01-01'' AND '''+wEDate+'''                         '
                +#13#10+'           AND B.DEPT_CD    = '''+wCostunt+'''                                                    '
                +#13#10+'           AND A.PUTIN_CLS  = B.PUTIN_CLS                                                         '
                +#13#10+'           AND A.DEPT_CD    = B.DEPT_CD                                                           '
                +#13#10+'           AND A.YR         = B.YR                                                                '
                +#13#10+'           AND A.SEQ        = B.SEQ                                                               '
                +#13#10+'           AND A.PUTIN_CLS  = ''A''                                                               '
                +#13#10+'           AND C.ASSET_CLS  = A.ASSET_CLS                                                         '
                +#13#10+'           AND C.MTR_CD     = A.MTR_CD                                                            '
                +#13#10+'           AND C.MTR_SUBCD  = A.MTR_SUBCD                                                         '
                +#13#10+'             )  KK                                                                                '
                +#13#10+'    WHERE  KK.ACCT_CD = JJ.ACCT_CD                                                                '
                +#13#10+'      AND  JJ.ACCT_CD   BETWEEN isnull(rtrim('''+wSAcctcd+'''),JJ.ACCT_CD)                        '
                +#13#10+'                            AND isnull(rtrim('''+wEAcctcd+'''),JJ.ACCT_CD)                        '
                +#13#10+'      AND  JJ.BUD_CD     = ''3''                                                                  '
                +#13#10+'  GROUP BY  KK.ACCT_CD , JJ.ACCT_NM                                                               ';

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
  dtp_From.Date := StrToDate(FormatDateTime('YYYY-MM-',date) + '01');
  dtp_To.Date   := date;
end;

procedure TGE5220S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE5220S0.bbt_printClick(Sender: TObject);
begin
  try
    ShowWait(001);
    Application.ProcessMessages;

    CDSet1.DisableControls;
    GE5220R0 := TGE5220R0.Create(Application);
    GE5220R0.Qrl_Dept.Caption := '    부서:' + combx_MgtDept.Text  + ' ' + stx_MgtDeptNm.Caption;
    GE5220R0.Qrl_date.Caption := '조회기간:' + FormatDateTime('YYYY-MM-DD', dtp_From.Date) + '~' + FormatDateTime('YYYY-MM-DD', dtp_To.Date);
    GE5220R0.QuickRep1.PreviewModal;

  finally
    CDSet1.EnableControls;
    GE5220R0 := nil;
    GE5220R0.Free;
  end;
end;

procedure TGE5220S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;

    combx_MgtDept.Text :=   s_DeptCD ;    
  end;
end;

procedure TGE5220S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;

   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;


     CDSet_ACCT_CD.Active := False;
     CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.text;
     CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14     
     CDSet_ACCT_CD.active := True;

     with CDSet_ACCT_CD do
     begin
       First;
       combx_acct_f.Clear;
       combx_acct_t.Clear;
       while not EOF do
       begin
          combx_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
          combx_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
          Next;
       end;
     end;
   end;
end;

end.
