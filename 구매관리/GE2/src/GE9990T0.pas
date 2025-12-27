unit GE9990T0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
    StdCtrls, ExtCtrls, ComCtrls, Buttons, Dialogs, Db, Math,
    ADODB, DBTables, Gauges;

type
    TGE9990S0 = class(TForm)
        Bevel1: TBevel;
        Label1: TLabel;
        Label2: TLabel;
        Label3: TLabel;
        Label4: TLabel;
        DS_CC182: TDataSource;
        CDS_CC182: TADOQuery;
        CDS_CC182CODEGUBN: TStringField;
        CDS_CC182CCD: TStringField;
        CDS_CC182CODNAME: TStringField;
        CDS_CC182ETC: TStringField;
        InOutQuery: TADOQuery;
        Label5: TLabel;
        Label7: TLabel;
        Label6: TLabel;
        edtDept: TEdit;
        stc_dept: TStaticText;
        dtpFrom: TDateTimePicker;
        dtpTo: TDateTimePicker;
        Cbo_acct1: TComboBox;
        Cbo_acct2: TComboBox;
        ed_MtrCd1: TEdit;
        ed_MtrCd2: TEdit;
        SpeedButton1: TSpeedButton;
        SpeedButton2: TSpeedButton;
        lstMsg: TListBox;
        DEBUG_tx: TMemo;
        SelQuery: TADOQuery;
        ExeQuery: TADOQuery;
        Gauge1: TGauge;
        StatusBar1: TStatusBar;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure FormCreate(Sender: TObject);
        procedure SpeedButton1Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure edtDeptExit(Sender: TObject);
        procedure edtDeptKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure SpeedButton2Click(Sender: TObject);
    private
      { Private declarations }
        function SETMANAGE_STOCK(aMGT_DEPT: string;
            aFROM_DTE: string;
            aTO_DTE: string;
            aFROM_ACCT: string;
            aTO_ACCT: string;
            aFROM_MTR: string;
            aTO_MTR: string): Integer;

    public
      { Public declarations }
    end;

var
    GE9990S0: TGE9990S0;

implementation

uses
    GeFunc, Main, DBT1, DBT0, GEWait, GECommon;

{$R *.DFM}

function TGE9990S0.SETMANAGE_STOCK(aMGT_DEPT: string;
    aFROM_DTE: string;
    aTO_DTE: string;
    aFROM_ACCT: string;
    aTO_ACCT: string;
    aFROM_MTR: string;
    aTO_MTR: string): Integer;

var
   //ExeQuery: TADOQuery;
   //InOutQuery: TADOQuery;
   //SelQuery: TADOQuery;
    llRc: Integer;
    liInx: Integer;
    lsStep: string;
    lsCurrMGT_DEPT: string;
    lsCurrUSER_DEPT: string;
    lsCurrASSET_CLS: string;
    lsCurrMTR_CD: string;
    lsCurrMTR_SUBCD: string;
    lsCurrDTE: string;
    lfCurrPUTIN_SUM_QTY: Double;
    lfCurrREAL_STCK: Double;
    lfCurrBACK_POUT_SUM_QTY: Double;
    lfCurrTOUT_SUM_QTY: Double;
    lfCurrBACK_PUTIN_SUM_QTY: Double;
    lfCurrADJ_SUM_QTY: Double;
    lfPrevB_M_STCK_QTY: Double;
    lfCurrB_M_STCK_QTY: Double;
    lfCurrTemp: Double;
    lfCurrBAD_SUM_QTY: Double;
    lfCurrOCS_SUM_QTY: Double;
begin
    try
        Result := 0;
        screen.Cursor := crHourGlass;
        lsCurrASSET_CLS := '''';
        lsCurrMTR_CD := '''';
        lsCurrMTR_SUBCD := '''';
        lsCurrMGT_DEPT := '''';
        lsCurrUSER_DEPT := '''';

        lsCurrDTE := '''';
        lfCurrPUTIN_SUM_QTY := 0.0;
        lfCurrREAL_STCK := 0;
        lfCurrBACK_POUT_SUM_QTY := 0.0;
        lfCurrTOUT_SUM_QTY := 0.0;
        lfCurrBACK_PUTIN_SUM_QTY := 0.0;
        lfCurrADJ_SUM_QTY := 0.0;
        lfPrevB_M_STCK_QTY := 0.0;
        lfCurrB_M_STCK_QTY := 0.0;
        lfCurrBAD_SUM_QTY := 0;
        lfCurrOCS_SUM_QTY := 0;

        llRc := 0;
        lsStep := '''';
        Result := llRc;
        try
            with ExeQuery do
            begin
                InOutQuery.Close;
            //먼저 일통계,이동평균단가 테이블 내역을 삭제하고 시작하는걸로 하자고..만일을 대비해서....
           (*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*)
                SQL.Clear;
                lsSTep := '재고자산 일통계 정보 삭제';
                SQL.Text := SQL.Text
                    + '   delete                                                                                       '
                    + '     from GEUSDLDT                                                                              '
                    + '    where DTE   between  ''' + aFROM_DTE + '''                                                  '
                    + '                    and  ''' + aTO_DTE + '''                                                    '
                    + '      and DTE Not like ''%00''                                                                  '
                    + '      and DTE > ''2004-09-00''                                                                  '
                    + '      and ASSET_CLS = ''1''                                                                     '
                    + '      and MTR_CD  BETWEEN isnull(rtrim(''' + aFROM_MTR + '''  ), MTR_CD)                        '
                    + '                  AND isnull(rtrim(''' + aTO_MTR + '''  ), MTR_CD)                              '
                    + '      and exists (select 1                                                                      '
                    + '                    from GEMTCDIT B                                                             '
                    + '                   where B.ASSET_CLS = GEUSDLDT.ASSET_CLS                                       '
                    + '                     and B.MTR_CD    = GEUSDLDT.MTR_CD                                          '
                    + '                     and B.MTR_SUBCD = GEUSDLDT.MTR_SUBCD                                       '
                    + '                     and B.MGT_DEPT  = rtrim(''' + aMGT_DEPT + ''')                             '
                    + '                     and B.ACCT_CD   between isnull(rtrim(''' + aFROM_ACCT + '''),B.ACCT_CD)    '
                    + '                                         and isnull(rtrim(''' + aTO_ACCT + '''),B.ACCT_CD) )    ';

                ExecSQL;

                InOutQuery.SQL.Clear;
                lsStep := '기간별 입출고내역조회';
                InOutQuery.SQL.Text := InOutQuery.SQL.Text
                    + #13 + ' select MGR_DEPT                            MGR_DEPT                                                      '
                    + #13 + '       ,USER_DEPT                           USER_DEPT                                                      '
                    + #13 + '       ,ASSET_CLS                           ASSET_CLS                                                      '
                    + #13 + '       ,MTR_CD                              MTR_CD                                                         '
                    + #13 + '       ,MTR_SUBCD                           MTR_SUBCD                                                      '
                    + #13 + '       ,DTE                                 DTE                                                            '
                    + #13 + '       ,sum(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY                                                  '
                    + #13 + '       ,sum(BACK_POUT_SUM_QTY    )          BACK_POUT_SUM_QTY                                              '
                    + #13 + '       ,sum(TOUT_SUM_QTY         )          TOUT_SUM_QTY                                                   '
                    + #13 + '       ,sum(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY                                             '
                    + #13 + '       ,sum(ADJ_SUM_QTY          )          ADJ_SUM_QTY                                                    '
                    + #13 + '       ,sum(OCS_SUM_QTY          )          OCS_SUM_QTY                                                    '
                    + #13 + '       ,sum(REAL_STCK            )          REAL_STCK                                                    '
                    + #13 + '   from (                                                                                                  '
                    + #13 + '   SELECT  C.MGT_DEPT                                                              MGR_DEPT            '
                    + #13 + '           ,A.DEPT_CD                                                              USER_DEPT           '
                    + #13 + '           ,A.PUTIN_DTE    /*일출고내역조회*/                                     DTE                      '
                    + #13 + '           ,B.ASSET_CLS                                                           ASSET_CLS                '
                    + #13 + '           ,B.MTR_CD                                                              MTR_CD                   '
                    + #13 + '           ,B.MTR_SUBCD                                                           MTR_SUBCD                '
                    + #13 + '           ,(case when A.PUTIN_CLS = ''A'' then B.QTY else 0 end)                 PUTIN_SUM_QTY            '
                    + #13 + '           ,(case when A.PUTIN_CLS = ''C'' then B.QTY else 0 end)                 BACK_POUT_SUM_QTY        '
                    + #13 + '           , 0                                                                    TOUT_SUM_QTY             '
                    + #13 + '           , 0                                                                    BACK_PUTIN_SUM_QTY       '
                    + #13 + '           , 0                                                                    ADJ_SUM_QTY              '
                    + #13 + '           , 0                                                                    OCS_SUM_QTY              '
                    + #13 + '           , 0                                                                    REAL_STCK           '
                    + #13 + '       FROM GEUSDICT A                                                                                     '
                    + #13 + '           ,GEUSDIDT B                                                                                     '
                    + #13 + '           ,GEMTCDIT C                                                                                     '
                    + #13 + '           ,CCDEPART D                                                                                     '
                    + #13 + '      WHERE A.PUTIN_CLS            = B.PUTIN_CLS                                                           '
                    + #13 + '        AND A.DEPT_CD              = B.DEPT_CD                                                             '
                    + #13 + '        AND A.YR                   = B.YR                                                                  '
                    + #13 + '        AND A.SEQ                  = B.SEQ                                                                 '
                    + #13 + '        AND C.ASSET_CLS            = B.ASSET_CLS                                                           '
                    + #13 + '        AND C.MTR_CD               = B.MTR_CD                                                              '
                    + #13 + '        AND C.MTR_SUBCD            = B.MTR_SUBCD                                                           '
                    + #13 + '        AND RTRIM(A.SEND_DEPT_CD) *= D.DEPT_CD                                                             '
                    + #13 + '        AND C.ACCT_CD    BETWEEN isnull(rtrim(''' + aFROM_ACCT + ''' ), C.ACCT_CD  )                       '
                    + #13 + '                             AND isnull(rtrim(''' + aTO_ACCT + ''' ), C.ACCT_CD  )                         '
                    + #13 + '        AND A.DEPT_CD              = ''' + aMGT_DEPT + '''                                                 '
                    + #13 + '        AND B.MTR_CD     BETWEEN isnull(rtrim(''' + aFROM_MTR + '''  ), B.MTR_CD    )                      '
                    + #13 + '                             AND isnull(rtrim(''' + aTO_MTR + '''  ), B.MTR_CD    )                        '
                    + #13 + '        AND A.PUTIN_DTE  BETWEEN isnull(rtrim(''' + aFROM_DTE + '''  ), A.PUTIN_DTE )                      '
                    + #13 + '                             AND isnull(rtrim(''' + aTO_DTE + '''  ), A.PUTIN_DTE )                        '
                    + #13 + '  union all                                                                                                '
                    + #13 + '   SELECT   C.MGT_DEPT                                                            MGR_DEPT                 '
                    + #13 + '           ,A.DEPT_CD                                                             USER_DEPT                '
                    + #13 + '           ,A.TOUT_DTE                                                            DTE                      '
                    + #13 + '           ,B.ASSET_CLS                                                           ASSET_CLS                '
                    + #13 + '           ,B.MTR_CD                                                              MTR_CD                   '
                    + #13 + '           ,B.MTR_SUBCD                                                           MTR_SUBCD                '
                    + #13 + '           ,0                                                                     PUTIN_SUM_QTY            '
                    + #13 + '           ,0                                                                     BACK_POUT_SUM_QTY        '
                    + #13 + '           ,(case when A.TOUT_CLS not in (''C'',''D'',''T'') then B.QTY else 0 end)   TOUT_SUM_QTY         '
                    + #13 + '           ,(case when A.TOUT_CLS = ''C'' then B.QTY else 0 end)                      BACK_PUTIN_SUM_QTY   '
                    + #13 + '           ,(case when A.TOUT_CLS in (''D'',''T'') then B.QTY else 0 end)             ADJ_SUM_QTY          '
                    + #13 + '           , 0                                                                    OCS_SUM_QTY              '
                    + #13 + '           ,(case when A.TOUT_CLS in (''D'',''T'') then B.REAL_STCK else 0 end)       REAL_STCK           '
                    + #13 + '       FROM GEUSDOCT A                                                                                     '
                    + #13 + '          , GEUSDODT B                                                                                     '
                    + #13 + '          , GEMTCDIT C                                                                                     '
                    + #13 + '           ,CCDEPART D                                                                                     '
                    + #13 + '      WHERE A.TOUT_CLS             = B.TOUT_CLS                                                            '
                    + #13 + '        AND A.DEPT_CD              = B.DEPT_CD                                                             '
                    + #13 + '        AND A.YR                   = B.YR                                                                  '
                    + #13 + '        AND A.SEQ                  = B.SEQ                                                                 '
                    + #13 + '        AND RTRIM(A.RECE_DEPT_CD)  *= D.DEPT_CD                                                            '
                    + #13 + '        AND C.ASSET_CLS            = B.ASSET_CLS                                                           '
                    + #13 + '        AND C.MTR_CD               = B.MTR_CD                                                              '
                    + #13 + '        AND C.MTR_SUBCD            = B.MTR_SUBCD                                                           '
                    + #13 + '        AND C.ACCT_CD    BETWEEN isnull(rtrim(''' + aFROM_ACCT + '''), C.ACCT_CD  )                       '
                    + #13 + '                             AND isnull(rtrim(''' + aTO_ACCT + '''), C.ACCT_CD  )                         '
                    + #13 + '        AND A.DEPT_CD              = ''' + aMGT_DEPT + '''                                                '
                    + #13 + '        AND B.MTR_CD    BETWEEN isnull(rtrim(''' + aFROM_MTR + '''  ), B.MTR_CD    )                       '
                    + #13 + '                            AND isnull(rtrim(''' + aTO_MTR + '''  ), B.MTR_CD    )                        '
                    + #13 + '        AND A.TOUT_DTE  BETWEEN isnull(rtrim(''' + aFROM_DTE + '''  ), A.TOUT_DTE  )                       '
                    + #13 + '                            AND isnull(rtrim(''' + aTO_DTE + '''  ), A.TOUT_DTE  )                         '
                    + #13 + '        UNION ALL                                                                                      '
                    + #13 + '        SELECT   C.MGT_DEPT                                                            MGR_DEPT        '
                    + #13 + '                ,A.USE_DEPT_CD                                                         USER_DEPT       '
                    + #13 + '                ,A.DTE                                                                 DTE             '
                    + #13 + '                ,A.ASSET_CLS                                                           ASSET_CLS       '
                    + #13 + '                ,A.MTR_CD                                                              MTR_CD          '
                    + #13 + '                ,A.MTR_SUBCD                                                           MTR_SUBCD       '
                    + #13 + '                ,IN_QTY                                                                PUTIN_SUM_QTY   '
                    + #13 + '                ,0                                                                     BACK_POUT_SUM_QTY   '
                    + #13 + '                ,0                                                                     TOUT_SUM_QTY        '
                    + #13 + '                ,0                                                                     BACK_PUTIN_SUM_QTY  '
                    + #13 + '                ,0                                                                     ADJ_SUM_QTY         '
                    + #13 + '                ,USE_QTY                                                               OCS_SUM_QTY         '
                    + #13 + '                ,CURR_QTY                                                              REAL_STCK           '
                    + #13 + '                                                                                                        '
                    + #13 + '        FROM GEUSSTDT A, GEMTCDIT C                                                                     '
                    + #13 + '        WHERE 1 = 1                                                                                     '
                    + #13 + '        AND A.MTR_CD    BETWEEN isnull(rtrim(''' + aFROM_MTR + '''  ), A.MTR_CD    )                    '
                    + #13 + '                            AND isnull(rtrim(''' + aTO_MTR + '''  ), A.MTR_CD    )                      '
                    + #13 + '        AND A.ASSET_CLS            = C.ASSET_CLS                                                        '
                    + #13 + '        AND A.MTR_CD               = C.MTR_CD                                                           '
                    + #13 + '        AND A.MTR_SUBCD            = C.MTR_SUBCD                                                        '
                    + #13 + '        AND A.DTE  BETWEEN isnull(rtrim(''' + aFROM_DTE + '''  ), A.DTE  )                              '
                    + #13 + '                   AND isnull(rtrim(''' + aTO_DTE + '''  ), A.DTE  )                                    '
                    + #13 + ' )  KK                                                                                                     '
                    + #13 + ' group by  MGR_DEPT,USER_DEPT,ASSET_CLS                                                                    '
                    + #13 + '         , MTR_CD                                                                                          '
                    + #13 + '         , MTR_SUBCD                                                                                       '
                    + #13 + '         , DTE                                                                                             ';

                SQLWriter(InOutQuery);
                InOutQuery.Open;

                if InOutQuery.RecordCount = 0 then
                begin
               //llRc := rollback_work2(ExeQuery);
               //DM0.ADOConnection1.RollbackTrans;
                    llRc := 1;
                    Result := 0;
                    Exit;
                end;

                Gauge1.Progress := 0;
                Gauge1.MaxValue := InOutQuery.RecordCount;
                InOutQuery.First;
                liInx := 0;
                while not (InOutQuery.EOF) do
                begin
                    Inc(liInx);
                    Gauge1.Progress := Gauge1.Progress + 1;
                    Application.ProcessMessages;
                    lsCurrMGT_DEPT := InOutQuery.FieldByName('MGR_DEPT').AsString;
                    lsCurrUSER_DEPT := InOutQuery.FieldByName('USER_DEPT').AsString;
                    lsCurrASSET_CLS := InOutQuery.FieldByName('ASSET_CLS').AsString;
                    lsCurrMTR_CD := InOutQuery.FieldByName('MTR_CD').AsString;
                    lsCurrMTR_SUBCD := InOutQuery.FieldByName('MTR_SUBCD').AsString;
                    lsCurrDTE := InOutQuery.FieldByName('DTE').AsString;
                    lfCurrPUTIN_SUM_QTY := InOutQuery.FieldByName('PUTIN_SUM_QTY').AsFloat;
                    lfCurrBACK_POUT_SUM_QTY := InOutQuery.FieldByName('BACK_POUT_SUM_QTY').AsFloat;
                    lfCurrTOUT_SUM_QTY := InOutQuery.FieldByName('TOUT_SUM_QTY').AsFloat;
                    lfCurrBACK_PUTIN_SUM_QTY := InOutQuery.FieldByName('BACK_PUTIN_SUM_QTY').AsFloat;
                    lfCurrADJ_SUM_QTY := InOutQuery.FieldByName('ADJ_SUM_QTY').AsFloat;
                    lfCurrOCS_SUM_QTY := InOutQuery.FieldByName('OCS_SUM_QTY').AsFloat;
                    lfCurrREAL_STCK := InOutQuery.FieldByName('REAL_STCK').AsFloat;

                    lfPrevB_M_STCK_QTY := 0;

                    lsStep := '전일 재고량, 재고액 조회';
                    SelQuery.Close;
                    SelQuery.SQL.Clear;
{
                    SelQuery.SQL.ADD('   select CONVERT(numeric(8,2), B_M_STCK_QTY)   B_M_STCK_QTY   ');
                    SelQuery.SQL.ADD('     from GEUSDLDT                                   ');
                    SelQuery.SQL.ADD('    where ASSET_CLS = ''' + lsCurrASSET_CLS + ''' ');
                    SelQuery.SQL.ADD('      and MTR_CD    = ''' + lsCurrMTR_CD + ''' ');
                    SelQuery.SQL.ADD('      and MTR_SUBCD = ''' + lsCurrMTR_SUBCD + ''' ');
                    SelQuery.SQL.ADD('      and USE_DEPT_CD    = ''' + lsCurrUSER_DEPT + ''' ');
                    SelQuery.SQL.ADD('      and MANA_DEPT_CD   = ''' + lsCurrMGT_DEPT + ''' ');
                    SelQuery.SQL.ADD('      and DTE      <  ''' + lsCurrDTE + ''' ');
                    SelQuery.SQL.ADD(' group by ASSET_CLS, MTR_CD, MTR_SUBCD               ');
                    SelQuery.SQL.ADD('   having DTE = MAX(DTE)                             ');
}
                    SelQuery.SQL.ADD('   select CONVERT(numeric(8,2), B_M_STCK_QTY)   B_M_STCK_QTY   ');
                    SelQuery.SQL.ADD('     from GEUSDLDT                                   ');
                    SelQuery.SQL.ADD('    where ASSET_CLS = ''' + lsCurrASSET_CLS + ''' ');
                    SelQuery.SQL.ADD('      and MTR_CD    = ''' + lsCurrMTR_CD + ''' ');
                    SelQuery.SQL.ADD('      and MTR_SUBCD = ''' + lsCurrMTR_SUBCD + ''' ');
                    SelQuery.SQL.ADD('      and USE_DEPT_CD    = ''' + lsCurrUSER_DEPT + ''' ');
                    SelQuery.SQL.ADD('      and MANA_DEPT_CD   = ''' + lsCurrMGT_DEPT + ''' ');
                    SelQuery.SQL.ADD('      and DTE     =  (SELECT MAX(DTE) FROM GEUSDLDT  ');
                    SelQuery.SQL.ADD('                      WHERE ASSET_CLS = ''' + lsCurrASSET_CLS + ''' ');
                    SelQuery.SQL.ADD('                       and MTR_CD    = ''' + lsCurrMTR_CD + ''' ');
                    SelQuery.SQL.ADD('                       and MTR_SUBCD = ''' + lsCurrMTR_SUBCD + ''' ');
                    SelQuery.SQL.ADD('                       and USE_DEPT_CD    = ''' + lsCurrUSER_DEPT + ''' ');
                    SelQuery.SQL.ADD('                       and MANA_DEPT_CD   = ''' + lsCurrMGT_DEPT + ''' ');
                    SelQuery.SQL.ADD('                       AND DTE  < ''' + lsCurrDTE + ''' )');
                    SelQuery.open;

                    lfPrevB_M_STCK_QTY := SelQuery.Fields[0].AsFloat;

                    if (lfCurrADJ_SUM_QTY = 0) then
                    begin

                    //현재고량 = 전일재고량+입고량-반출량-불출량+반입량-조정량
                        lfCurrB_M_STCK_QTY := lfPrevB_M_STCK_QTY
                            + lfCurrPUTIN_SUM_QTY
                            - lfCurrBACK_POUT_SUM_QTY
                            - lfCurrTOUT_SUM_QTY
                            + lfCurrBACK_PUTIN_SUM_QTY
                            - lfCurrOCS_SUM_QTY
                            - lfCurrADJ_SUM_QTY;
                        if lfCurrREAL_STCK <> 0 then
                            lfCurrB_M_STCK_QTY := lfCurrREAL_STCK;
                    end
                    else
                    begin
                        lfCurrB_M_STCK_QTY := lfCurrREAL_STCK;
                    end;

                    // Modify by Lee In-Jae 2005-03-24
                    //
                    SQL.Clear;
                    lsStep := '물품코드 [' + lsCurrASSET_CLS + '-' + lsCurrMTR_CD + '-' + lsCurrMTR_SUBCD + ']-' +
                        ' 관리부서로 등록';
                    SQL.Text := 'If not EXISTS(                                                           ' + #13#10
                        + '   Select 1 FROM GEMTINIT                                                ' + #13#10
                        + '          WHERE	ASSET_CLS = ''' + lsCurrASSET_CLS + '''                 ' + #13#10
                        + '          		AND	MTR_CD = ''' + lsCurrMTR_CD + '''                   ' + #13#10
                        + '             AND	MTR_SUBCD = ''' + lsCurrMTR_SUBCD + '''                ' + #13#10
                        + '             AND	INIT_YM = substring(''' + aFROM_DTE + ''',1,7))          ' + #13#10
                        + '   INSERT INTO GEMTINIT(INIT_YM, MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD) ' + #13#10
                        + '          VALUES(substring(''' + aFROM_DTE + ''',1,7 )                    ' + #13#10
                        + '               , ''' + aMGT_DEPT + '''                                     ' + #13#10
                        + '               , ''' + lsCurrASSET_CLS + '''                            ' + #13#10
                        + '               , ''' + lsCurrMTR_CD + '''                            ' + #13#10
                        + '               , ''' + lsCurrMTR_SUBCD + '''                           )';
                    DEBUG_tx.Text := SQL.Text;
                    ExecSQL;

                    SQL.Clear;
                    lsStep := '물품코드 [' + lsCurrASSET_CLS + '-' + lsCurrMTR_CD + '-' + lsCurrMTR_SUBCD + ']-' +
                        lsCurrDTE;
                    SQL.Text := SQL.Text
                        + ' insert into GEUSDLDT ( USE_DEPT_CD                                     '
                        + '                      , MANA_DEPT_CD                                    '
                        + '                      , ASSET_CLS                                       '
                        + '                      , MTR_CD                                          '
                        + '                      , MTR_SUBCD                                       '
                        + '                      , DTE                                             '
                        + '                      , B_M_STCK_QTY                                    '
                        + '                      , PUTIN_SUM_QTY                                   '
                        + '                      , TOUT_SUM_QTY                                    '
                        + '                      , BACK_PUTIN_SUM_QTY                              '
                        + '                      , BACK_POUT_SUM_QTY                               '
                        + '                      , ADJ_SUM_QTY                                     '
                        + '                      , BAD_SUM_QTY                                     '
                        + '                      , OCS_SUM_QTY )                                   '
                        + '           values     ( ''' + lsCurrUSER_DEPT + '''                    '
                        + '                      , ''' + lsCurrMGT_DEPT + '''                    '
                        + '                      , ''' + lsCurrASSET_CLS + '''                    '
                        + '                      , ''' + lsCurrMTR_CD + '''                    '
                        + '                      , ''' + lsCurrMTR_SUBCD + '''                    '
                        + '                      , ''' + lsCurrDTE + '''                    '
                        + '                      ,' + FloatToStr(lfCurrB_M_STCK_QTY)
                        + '                      ,' + FloatToStr(lfCurrPUTIN_SUM_QTY)
                        + '                      ,' + FloatToStr(lfCurrTOUT_SUM_QTY)
                        + '                      ,' + FloatToStr(lfCurrBACK_PUTIN_SUM_QTY)
                        + '                      ,' + FloatToStr(lfCurrBACK_POUT_SUM_QTY)
                        + '                      ,' + FloatToStr(lfCurrADJ_SUM_QTY)
                        + '                      ,' + FloatToStr(lfCurrBAD_SUM_QTY)
                        + '                      ,' + FloatToStr(lfCurrOCS_SUM_QTY)
                        + '                      )                                                 ';
                    DEBUG_tx.Text := SQL.Text;
                    ExecSQL;
                    InOutQuery.Next;
                end;
            end;

        except
            on E: Exception do
            begin
            //llRc := rollback_work2(ExeQuery);
            //DM0.ADOConnection1.RollbackTrans;

                if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
                Showmessage(lsStep + E.Message);
                Result := -1;
                Exit;
            end;
        end;
      //llRc := commit_work2(ExeQuery);
      //DM0.ADOConnection1.CommitTrans;
        llRc := 1;
        Result := InOutQuery.RecordCount;
    finally
        screen.Cursor := crDefault;
    end;
end;

procedure TGE9990S0.FormCreate(Sender: TObject);
begin
    dtpFrom.Date := Date;
    dtpTo.Date := Date;
end;

procedure TGE9990S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    Action := caFree;
    GE9990S0 := nil;
end;

procedure TGE9990S0.SpeedButton1Click(Sender: TObject);
var
    llRc: Integer;
begin

    llRc := 0;
   //부서가 안들어오면 못하게
    if Trim(edtDept.Text) = '' then
    begin
        Showmessage('자산 부서를 입력하십시오');
        edtDept.SetFocus;
        Exit;
    end;
    if (Copy(FormatDateTime('yyyy-mm-dd', dtpFrom.Date), 1, 7) <= '2005-01') or
        (Copy(FormatDateTime('yyyy-mm-dd', dtpTo.Date), 1, 7) <= '2005-01') then
    begin
        MessageDlg('2005년 1월을 포함한 이전의 작업은 할 수 없습니다.' + #13 +
            '이후 날짜로 입력하십시요!!', mtWarning, [mbOK], 0);
        dtpFrom.SetFocus;
        exit;
    end;
    lstMsg.Items.clear;
    with CDS_CC182 do
    begin
        Active := False;
        with CDS_CC182.Parameters do
        begin
            ParamByName('I_CODEGUBN').Value := '182';
            ParamByName('I_CCD').Value := edtDept.Text;
        end;
        Active := True;

        if RecordCount > 0 then
        begin
            if (dtpFrom.Date - StrToDate(FieldByName('CODNAME').AsString)) < 0 then
            begin
                MessageDlg('최종마감일' + '(' + FieldByName('CODNAME').AsString + ')' +
                    '이후 날짜로 입력하십시요!!', mtWarning, [mbOK], 0);
                Exit;
            end;
        end;
    end;

    lstMsg.Items.Add('시작시간:' + FormatDateTime('hh:mm:ss', Now));

   (*물품별 자산관리부서 자산입출고 수불계산프로시져 호출*)
{
    llRc := SETMANAGE_STOCK(Trim(edtDept.Text)
        , FormatDateTime('yyyy-mm-dd', dtpFrom.Date)
        , FormatDateTime('yyyy-mm-dd', dtpTo.Date)
        , Trim(Cbo_acct1.Text)
        , Trim(Cbo_acct2.Text)
        , Trim(ed_MtrCd1.Text)
        , Trim(ed_MtrCd2.Text));
}

{ // 2020.10.12 재고재계산 백업 Start..
    try
        screen.Cursor := crHourGlass;
        Gauge1.Progress := 0;
        with SelQuery do
        begin
            Sql.Clear;
            Sql.Add(' SELECT * FROM GEMTCDIT ');
            Sql.Add(' WHERE RTRIM(MTR_CD) BETWEEN ISNULL(:AMTR_CD ,MTR_CD) ');
            Sql.Add('                         AND ISNULL(:BMTR_CD ,MTR_CD) ');
            Sql.Add('   AND MGT_DEPT  = RTRIM(:ADEPT_CD)    ');
            Parameters.ParamByName('AMTR_CD').Value := Trim(ed_MtrCd1.Text);
            Parameters.ParamByName('BMTR_CD').Value := Trim(ed_MtrCd2.Text);
            Parameters.ParamByName('ADEPT_CD').Value := Trim(edtDept.Text);
            Open;
            if RecordCount > 0 then
            begin
                Gauge1.MaxValue := RecordCount;
                First;
                while not Eof do
                begin
                    with ExeQuery do
                    begin
                        Sql.Clear;
                        Sql.Text := ' EXEC PROC_STOCK_GEUSDLDT ' + QuotedStr(Trim(edtDept.Text)) + ' , ' +
                            QuotedStr(FormatDateTime('yyyy-mm-dd', dtpFrom.Date)) + ' , ' +
                            QuotedStr(FormatDateTime('yyyy-mm-dd', dtpTo.Date)) + ' , ' +
                            QuotedStr(Trim(SelQuery.FieldByName('MTR_CD').AsString));
                        ExecSql;
                    end;
                    Gauge1.Progress := Gauge1.Progress + 1;
                    Application.ProcessMessages;
                    Next;
                end;
            end;
        end;
    except on E: Exception do
        begin
            llRc := -1;
            screen.Cursor := crDefault;
            MessageDlg('작업 실패!!!', mtInformation, [mbOK], 0);
            Exit;
        end;
    end;
    screen.Cursor := crDefault;
    if llRc >= 0 then
    begin
        lstMsg.Items.Add('종료시간:' + FormatDateTime('hh:mm:ss', Now));
        MessageDlg('작업 성공!!!', mtInformation, [mbOK], 0);
    end;
} // 2020.10.12 재고재계산 백업 End...
end;

procedure TGE9990S0.FormShow(Sender: TObject);
begin
    edtDept.Text := s_DeptCD; // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
end;

procedure TGE9990S0.edtDeptExit(Sender: TObject);
begin
   //관리부서에 대한 부서명을 stc_dept에 출력
    edtDept.Text := Uppercase(edtDept.Text);

    with DM1 do
    begin
        CDSet_Eqal.Active := False;
        CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := edtDept.Text;
        CDSet_Eqal.Active := True;
        stc_dept.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;

      //계정과목코드를 콤보에 입력
        CDSet_acct_cd.Active := False;
        CDSet_acct_cd.Parameters.ParamByName('I_MGT_DEPT_CD').Value := edtDept.Text;
        CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value := ''; //2005-02-14
        CDSet_acct_cd.Active := True;
        Cbo_acct1.Items.Clear;
        Cbo_acct2.Items.Clear;

        while not CDSet_acct_cd.Eof do
        begin
            addCombo_Code(Cbo_acct1, CDSet_acct_cd.FieldByName('ACCT_CD').AsString,
                CDSet_acct_cd.FieldByName('ACCT_NM').AsString);
            addCombo_Code(Cbo_acct2, CDSet_acct_cd.FieldByName('ACCT_CD').AsString,
                CDSet_acct_cd.FieldByName('ACCT_NM').AsString);
            CDSet_acct_cd.Next;
        end;
    end;
end;

procedure TGE9990S0.edtDeptKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_RETURN then
        edtDeptExit(SEnder);
end;

procedure TGE9990S0.SpeedButton2Click(Sender: TObject);
begin
    Close;
end;

end.

