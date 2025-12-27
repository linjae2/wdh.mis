unit frmMainT1;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
   StdCtrls, ExtCtrls, ComCtrls, Buttons, Dialogs, Db, Math,
   ADODB, DBTables, Gauges;

type
   TfrmMain2 = class(TForm)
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
      pnProgress: TPanel;
      lstMsg: TListBox;
      DEBUG_tx: TMemo;
      SelQuery: TADOQuery;
      ExeQuery: TADOQuery;
      Gauge1: TGauge;
      StatusBar1: TStatusBar;
      CheckBox1: TCheckBox;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCreate(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure edtDeptExit(Sender: TObject);
      procedure edtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton2Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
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
   frmMain2: TfrmMain2;

implementation

uses
   GeFunc, Main, DBT1, DBT0, GEWait, GECommon;

{$R *.DFM}

function TfrmMain2.SETMANAGE_STOCK(aMGT_DEPT: string;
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

   lsCurrASSET_CLS: string;
   lsCurrMTR_CD: string;
   lsCurrMTR_SUBCD: string;
   lsCurrDTE: string;
   lfCurrPUTIN_SUM_QTY: Double;
   lfCurrBACK_POUT_SUM_QTY: Double;
   lfCurrTOUT_SUM_QTY: Double;
   lfCurrBACK_PUTIN_SUM_QTY: Double;
   lfCurrADJ_SUM_QTY: Double;
   lfCurrPUTIN_SUM_MONY: Double;
   lfCurrBACK_POUT_SUM_MONY: Double;
   lfPrevB_M_STCK_QTY: Double;
   lfPrevB_M_STCK_MONY: Double;
   lfPrevAVE_PRC: Double;
   lfCurrB_M_STCK_QTY: Double;
   lfCurrB_M_STCK_MONY: Double;
   lfCurrAVE_PRC: Double;
   lfCurrTOUT_SUM_MONY: Double;
   lfCurrBACK_PUTIN_SUM_MONY: Double;
   lfCurrADJ_SUM_MONY: Double;

   lfCurrTemp: Double;

begin
   try
      Result := 0;
      screen.Cursor := crHourGlass;
      lsCurrASSET_CLS := '''';
      lsCurrMTR_CD := '''';
      lsCurrMTR_SUBCD := '''';
      lsCurrDTE := '''';
      lfCurrPUTIN_SUM_QTY := 0.0;
      lfCurrBACK_POUT_SUM_QTY := 0.0;
      lfCurrTOUT_SUM_QTY := 0.0;
      lfCurrBACK_PUTIN_SUM_QTY := 0.0;
      lfCurrADJ_SUM_QTY := 0.0;
      lfCurrPUTIN_SUM_MONY := 0.0;
      lfCurrBACK_POUT_SUM_MONY := 0.0;
      lfPrevB_M_STCK_QTY := 0.0;
      lfPrevB_M_STCK_MONY := 0.0;
      lfPrevAVE_PRC := 0.0;
      lfCurrB_M_STCK_QTY := 0.0;
      lfCurrB_M_STCK_MONY := 0.0;
      lfCurrAVE_PRC := 0.0;
      lfCurrTOUT_SUM_MONY := 0.0;
      lfCurrBACK_PUTIN_SUM_MONY := 0.0;
      lfCurrADJ_SUM_MONY := 0.0;

      llRc := 0;
      lsStep := '''';
      Result := llRc;
      try

         {ExeQuery := TADOQuery.Create(Application);
         ExeQuery.Connection := DM0.ADOConnection1;
         ExeQuery.LockType := ltBatchOptimistic;

         InOutQuery := TADOQuery.Create(Application);
         InOutQuery.Connection := DM0.ADOConnection1;
         InOutQuery.LockType := ltBatchOptimistic;

         SelQuery := TADOQuery.Create(Application);
         SelQuery.Connection := DM0.ADOConnection1;
         SelQuery.LockType := ltBatchOptimistic;}
         //showmessage(DM0.ADOConnection1.ConnectionString);

         //llRc := begin_work2(ExeQuery);
         //DM0.ADOConnection1.BeginTrans ;
         with ExeQuery do
         begin
            InOutQuery.Close;

            //먼저 일통계,이동평균단가 테이블 내역을 삭제하고 시작하는걸로 하자고..만일을 대비해서....
           (*개원일이 2004-09-01이라서 이전재고를 09-00로 설정해놓은 상태임.*)
            if CheckBox1.Checked = False then
            begin
               SQL.Clear;
               lsSTep := '재고자산 일통계 정보 삭제';
               SQL.Text := SQL.Text
                  + '   delete                                                                                       '
                  + '     from GEMTSTDT                                                                              '
                  + '    where DTE   between  ''' + aFROM_DTE + '''                                                  '
                  + '                    and  ''' + aTO_DTE + '''                                                    '
                  + '      and DTE Not like ''%00''                                                                  '
                  + '      and DTE > ''2004-09-00''                                                                  '
                  + '      and ASSET_CLS = ''1''                                                                     '
                  + '      and MTR_CD  BETWEEN isnull(rtrim(''' + aFROM_MTR + '''  ), MTR_CD)                        '
                  + '                  AND isnull(rtrim(''' + aTO_MTR + '''  ), MTR_CD)                              '
                  + '      and exists (select 1                                                                      '
                  + '                    from GEMTCDIT B                                                             '
                  + '                   where B.ASSET_CLS = GEMTSTDT.ASSET_CLS                                       '
                  + '                     and B.MTR_CD    = GEMTSTDT.MTR_CD                                          '
                  + '                     and B.MTR_SUBCD = GEMTSTDT.MTR_SUBCD                                       '
                  + '                     and B.MGT_DEPT  = rtrim(''' + aMGT_DEPT + ''')                             '
                  + '                     and B.ACCT_CD   between isnull(rtrim(''' + aFROM_ACCT + '''),B.ACCT_CD)    '
                  + '                                         and isnull(rtrim(''' + aTO_ACCT + '''),B.ACCT_CD) )    ';

               ExecSQL;
            end;

            SQL.Clear;
            lsSTep := '재고자산 이동평균단가 정보 삭제';
            SQL.Text := SQL.Text
               + ' delete                                                                                         '
               + '   from GEMAVPRT                                                                                '
               + '  where OCC_DTE   between  ''' + aFROM_DTE + '''                                                '
               + '                      and  ''' + aTO_DTE + '''                                                  '
               + '    and OCC_DTE Not like ''%00''                                                                '
               + '    and OCC_DTE > ''2004-09-00''                                                                '
               + '    and ASSET_CLS = ''1''                                                                       '
               + '    and MTR_CD  BETWEEN isnull(rtrim(''' + aFROM_MTR + '''  ), MTR_CD)                          '
               + '                    AND isnull(rtrim(''' + aTO_MTR + '''  )  , MTR_CD)                          '
               + '    and exists (select 1  from GEMTCDIT B                                                       '
               + '                 where B.ASSET_CLS = GEMAVPRT.ASSET_CLS                                         '
               + '                   and B.MTR_CD    = GEMAVPRT.MTR_CD                                            '
               + '                   and B.MTR_SUBCD = GEMAVPRT.MTR_SUBCD                                         '
               + '                   and B.MGT_DEPT  = rtrim(''' + aMGT_DEPT + ''')                               '
               + '                   and B.ACCT_CD   between isnull(rtrim(''' + aFROM_ACCT + '''),B.ACCT_CD)      '
               + '                                       and isnull(rtrim(''' + aTO_ACCT + '''),B.ACCT_CD) )     ';
            ExecSQL;

            InOutQuery.SQL.Clear;
            lsStep := '기간별 입출고내역조회';
            InOutQuery.SQL.Text := InOutQuery.SQL.Text
               + ' select ASSET_CLS                           ASSET_CLS                                                      '
               + '       ,MTR_CD                              MTR_CD                                                         '
               + '       ,MTR_SUBCD                           MTR_SUBCD                                                      '
               + '       ,DTE                                 DTE                                                            '
               + '       ,sum(PUTIN_SUM_QTY        )          PUTIN_SUM_QTY                                                  '
               + '       ,sum(BACK_POUT_SUM_QTY    )          BACK_POUT_SUM_QTY                                              '
               + '       ,sum(TOUT_SUM_QTY         )          TOUT_SUM_QTY                                                   '
               + '       ,sum(BACK_PUTIN_SUM_QTY   )          BACK_PUTIN_SUM_QTY                                             '
               + '       ,sum(ADJ_SUM_QTY          )          ADJ_SUM_QTY                                                    '
               + '       ,sum(PUTIN_SUM_MONY       )          PUTIN_SUM_MONY                                                 '
               + '       ,sum(BACK_POUT_SUM_MONY   )          BACK_POUT_SUM_MONY                                             '
               + '   from (                                                                                                  '
               + '   SELECT   A.PUTIN_DTE    /*일출고내역조회*/                                     DTE                      '
               + '           ,B.ASSET_CLS                                                           ASSET_CLS                '
               + '           ,B.MTR_CD                                                              MTR_CD                   '
               + '           ,B.MTR_SUBCD                                                           MTR_SUBCD                '
               + '           ,(case when A.PUTIN_CLS = ''A'' then B.QTY else 0 end)                 PUTIN_SUM_QTY            '
               + '           ,(case when A.PUTIN_CLS = ''C'' then B.QTY else 0 end)                 BACK_POUT_SUM_QTY        '
               + '           , 0                                                                    TOUT_SUM_QTY             '
               + '           , 0                                                                    BACK_PUTIN_SUM_QTY       '
               + '           , 0                                                                    ADJ_SUM_QTY              '
               + '           ,(case when A.PUTIN_CLS = ''A'' then B.PUTIN_MONY else 0 end)          PUTIN_SUM_MONY           '
               + '           ,(case when A.PUTIN_CLS = ''C'' then B.PUTIN_MONY else 0 end)          BACK_POUT_SUM_MONY       '
               + '       FROM GEMDPICT A                                                                                     '
               + '           ,GEMDPIDT B                                                                                     '
               + '           ,GEMTCDIT C                                                                                     '
               + '                                                                                                           '
               + '      WHERE A.PUTIN_CLS            = B.PUTIN_CLS                                                           '
               + '        AND A.DEPT_CD              = B.DEPT_CD                                                             '
               + '        AND A.YR                   = B.YR                                                                  '
               + '        AND A.SEQ                  = B.SEQ                                                                 '
               + '                                                                                                           '
               + '        AND C.ASSET_CLS            = B.ASSET_CLS                                                           '
               + '        AND C.MTR_CD               = B.MTR_CD                                                              '
               + '        AND C.MTR_SUBCD            = B.MTR_SUBCD                                                           '
               + '                                                                                                           '
               + '        AND C.ACCT_CD    BETWEEN isnull(rtrim(''' + aFROM_ACCT + ''' ), C.ACCT_CD  )                       '
               + '                             AND isnull(rtrim(''' + aTO_ACCT +   ''' ), C.ACCT_CD  )                       '
               + '                                                                                                           '
               + '        AND A.DEPT_CD              = ''' + aMGT_DEPT + '''                                                 '
               + '        AND B.QTY                 <> 0                                                                     '
               + '        AND B.MTR_CD     BETWEEN isnull(rtrim(''' + aFROM_MTR +  '''  ), B.MTR_CD    )                     '
               + '                             AND isnull(rtrim(''' + aTO_MTR +    '''  ), B.MTR_CD    )                     '
               + '        AND A.PUTIN_DTE  BETWEEN isnull(rtrim(''' + aFROM_DTE +  '''  ), A.PUTIN_DTE )                     '
               + '                             AND isnull(rtrim(''' + aTO_DTE +    '''  ), A.PUTIN_DTE )                     '
               + '  union all                                                                                                '
               + '   SELECT    A.TOUT_DTE                                                           DTE                      '
               + '           ,B.ASSET_CLS                                                           ASSET_CLS                '
               + '           ,B.MTR_CD                                                              MTR_CD                   '
               + '           ,B.MTR_SUBCD                                                           MTR_SUBCD                '
               + '           ,0                                                                     PUTIN_SUM_QTY            '
               + '           ,0                                                                     BACK_POUT_SUM_QTY        '
               + '           ,(case when A.TOUT_CLS not in (''C'',''D'',''T'') then B.QTY else 0 end)   TOUT_SUM_QTY         '
               + '           ,(case when A.TOUT_CLS = ''C'' then B.QTY else 0 end)                      BACK_PUTIN_SUM_QTY   '
               + '           ,(case when A.TOUT_CLS in (''D'',''T'') then B.QTY else 0 end)             ADJ_SUM_QTY          '
               + '           , 0                                                                    PUTIN_SUM_MONY           '
               + '           , 0                                                                    BACK_POUT_SUM_MONY       '
               + '       FROM GEMDPOCT A                                                                                     '
               + '          , GEMDPODT B                                                                                     '
               + '          , GEMTCDIT C                                                                                     '
               + '      WHERE A.TOUT_CLS             = B.TOUT_CLS                                                            '
               + '        AND A.DEPT_CD              = B.DEPT_CD                                                             '
               + '        AND A.YR                   = B.YR                                                                  '
               + '        AND A.SEQ                  = B.SEQ                                                                 '
               + '                                                                                                           '
               + '        AND C.ASSET_CLS            = B.ASSET_CLS                                                           '
               + '        AND C.MTR_CD               = B.MTR_CD                                                              '
               + '        AND C.MTR_SUBCD            = B.MTR_SUBCD                                                           '
               + '        AND C.ACCT_CD    BETWEEN isnull(rtrim(''' + aFROM_ACCT +  '''), C.ACCT_CD  )                         '
               + '                             AND isnull(rtrim(''' + aTO_ACCT +    '''), C.ACCT_CD  )                         '
               + '                                                                                                           '
               + '        AND A.DEPT_CD              = ''' + aMGT_DEPT +  '''                                                  '
               + '        AND B.QTY                 <> 0                                                                     '
               + '        AND B.MTR_CD    BETWEEN isnull(rtrim(''' + aFROM_MTR +  '''  ), B.MTR_CD    )                        '
               + '                            AND isnull(rtrim(''' + aTO_MTR +  '''  ), B.MTR_CD    )                        '
               + '        AND A.TOUT_DTE  BETWEEN isnull(rtrim(''' + aFROM_DTE + '''  ), A.TOUT_DTE  )                        '
               + '                            AND isnull(rtrim(''' + aTO_DTE +  '''  ), A.TOUT_DTE  )                        '
               + ' )  KK                                                                                                     '
               + ' group by  ASSET_CLS                                                                                       '
               + '         , MTR_CD                                                                                          '
               + '         , MTR_SUBCD                                                                                       '
               + '         , DTE                                                                                             ';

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
               pnProgress.Caption := IntToStr(liInx) + '/' + IntToStr(InOutQuery.RecordCount);
               pnProgress.Repaint;
               Gauge1.Progress := Gauge1.Progress + 1;
               Application.ProcessMessages;
               lsCurrASSET_CLS := InOutQuery.FieldByName('ASSET_CLS').AsString;
               lsCurrMTR_CD := InOutQuery.FieldByName('MTR_CD').AsString;
               lsCurrMTR_SUBCD := InOutQuery.FieldByName('MTR_SUBCD').AsString;
               lsCurrDTE := InOutQuery.FieldByName('DTE').AsString;
               lfCurrPUTIN_SUM_QTY := InOutQuery.FieldByName('PUTIN_SUM_QTY').AsFloat;
               lfCurrBACK_POUT_SUM_QTY := InOutQuery.FieldByName('BACK_POUT_SUM_QTY').AsFloat;
               lfCurrTOUT_SUM_QTY := InOutQuery.FieldByName('TOUT_SUM_QTY').AsFloat;
               lfCurrBACK_PUTIN_SUM_QTY := InOutQuery.FieldByName('BACK_PUTIN_SUM_QTY').AsFloat;
               lfCurrADJ_SUM_QTY := InOutQuery.FieldByName('ADJ_SUM_QTY').AsFloat;
               lfCurrPUTIN_SUM_MONY := InOutQuery.FieldByName('PUTIN_SUM_MONY').AsFloat;
               lfCurrBACK_POUT_SUM_MONY := InOutQuery.FieldByName('BACK_POUT_SUM_MONY').AsFloat;

               lfPrevB_M_STCK_MONY := 0;
               lfPrevB_M_STCK_QTY := 0;
               lfPrevAVE_PRC := 0;
               lfCurrAVE_PRC := 0;

               lsStep := '전일 재고량, 재고액 조회';
               SelQuery.Close;
               //SelQuery.ConnectionString := '';
               //SelQuery.ConnectionString := 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';
               SelQuery.SQL.Clear;
               SelQuery.SQL.ADD('   select CONVERT(numeric(10,2), B_M_STCK_MONY)  B_M_STCK_MONY  ');
               SelQuery.SQL.ADD('         ,CONVERT(numeric(8,2), B_M_STCK_QTY)   B_M_STCK_QTY   ');
               SelQuery.SQL.ADD('     from GEMTSTDT                                   ');
               SelQuery.SQL.ADD('    where ASSET_CLS = ''' + lsCurrASSET_CLS + ''' ');
               SelQuery.SQL.ADD('      and MTR_CD    = ''' + lsCurrMTR_CD + ''' ');
               SelQuery.SQL.ADD('      and MTR_SUBCD = ''' + lsCurrMTR_SUBCD + ''' ');
               SelQuery.SQL.ADD('      and DTE      <  ''' + lsCurrDTE + ''' ');
               SelQuery.SQL.ADD(' group by ASSET_CLS, MTR_CD, MTR_SUBCD               ');
               SelQuery.SQL.ADD('   having DTE = MAX(DTE)                             ');
               //SelQuery.SQL.ADD('      and DTE      = ( SELECT DISTINCT MAX(DTE) from GEMTSTDT  '      );
               //SelQuery.SQL.ADD('    where ASSET_CLS = ''' + lsCurrASSET_CLS + ''' '         );
               //SelQuery.SQL.ADD('      and MTR_CD    = ''' + lsCurrMTR_CD + ''' '            );
               //SelQuery.SQL.ADD('      and MTR_SUBCD = ''' + lsCurrMTR_SUBCD + ''' '         );
               //SelQuery.SQL.ADD('      and DTE      <  ''' + lsCurrDTE + ''' ) '             );
               //showmessage(SelQuery.SQL.Text);
               //showmessage(DM0.ADOConnection1.ConnectionString);
               SelQuery.open;

               if SelQuery.RecordCount > 0 then
               begin
                  lfPrevB_M_STCK_MONY := SelQuery.FieldByName('B_M_STCK_MONY').AsFloat;
                  lfPrevB_M_STCK_QTY := SelQuery.FieldByName('B_M_STCK_QTY').AsFloat;
               end;

               SelQuery.Close;
               SelQuery.SQL.Clear;
               lsStep := '전일 이동평균단가 조회';
               SelQuery.SQL.ADD('   select CONVERT(numeric(9), AVE_PRC)    preAVE_PRC    ');
               SelQuery.SQL.ADD('         ,CONVERT(numeric(9), AVE_PRC)    currAVE_PRC   ');
               SelQuery.SQL.ADD('     from GEMAVPRT                                   ');
               SelQuery.SQL.ADD('    where ASSET_CLS = ''' + lsCurrASSET_CLS + ''' ');
               SelQuery.SQL.ADD('      and MTR_CD    = ''' + lsCurrMTR_CD + ''' ');
               SelQuery.SQL.ADD('      and MTR_SUBCD = ''' + lsCurrMTR_SUBCD + ''' ');
               //SelQuery.SQL.ADD('      and OCC_DTE  <  ''' + lsCurrDTE + ''' '             );
               //SelQuery.SQL.ADD(' group by ASSET_CLS, MTR_CD, MTR_SUBCD               ' );
               //SelQuery.SQL.ADD('   having OCC_DTE = MAX(OCC_DTE)                     ' );

               SelQuery.SQL.ADD('      and OCC_DTE      = ( SELECT DISTINCT MAX(OCC_DTE) from GEMAVPRT  ');
               SelQuery.SQL.ADD('    where ASSET_CLS = ''' + lsCurrASSET_CLS + ''' ');
               SelQuery.SQL.ADD('      and MTR_CD    = ''' + lsCurrMTR_CD + ''' ');
               SelQuery.SQL.ADD('      and MTR_SUBCD = ''' + lsCurrMTR_SUBCD + ''' ');
               SelQuery.SQL.ADD('      and OCC_DTE      <  ''' + lsCurrDTE + ''' ) ');

               SelQuery.open;

               if SelQuery.RecordCount > 0 then
               begin
                  lfPrevAVE_PRC := SelQuery.FieldByName('preAVE_PRC').AsFloat;
                  lfCurrAVE_PRC := SelQuery.FieldByName('currAVE_PRC').AsFloat;
               end;

               //               if lsCurrMTR_CD = 'ACVC' then showmessage('aaaa');
                              //현재고량 = 전일재고량+입고량-반출량-불출량+반입량-조정량
               lfCurrB_M_STCK_QTY :=    lfPrevB_M_STCK_QTY
                                      + lfCurrPUTIN_SUM_QTY
                                      - lfCurrBACK_POUT_SUM_QTY
                                      - lfCurrTOUT_SUM_QTY
                                      + lfCurrBACK_PUTIN_SUM_QTY
                                      - lfCurrADJ_SUM_QTY;

               if lfCurrPUTIN_SUM_QTY <> 0 then //입고수량이 존재할경우 이동평균단가 재계산
               begin
                  // (전일재고금액+입고금액)이 0 인 경우 skip - 2005.04.07
                  lfCurrTemp := 0;
                  try
                     lfCurrTemp := (lfPrevB_M_STCK_MONY + lfCurrPUTIN_SUM_MONY) / (lfPrevB_M_STCK_QTY + lfCurrPUTIN_SUM_QTY);
                  except
                     on E: Exception do
                     begin
                        lfCurrTemp := 0;
                     end;
                  end;
                  if (lfPrevB_M_STCK_MONY + lfCurrPUTIN_SUM_MONY) = 0 then
                     lfCurrAVE_PRC := 0
                  else
                     //당일 이동평균단가(소수다섯자리이하절사) = (전일재고금액+입고금액)/(전일재고량+입고량)
                     //lfCurrAVE_PRC := Round5_Up_Date((lfPrevB_M_STCK_MONY + lfCurrPUTIN_SUM_MONY) / (lfPrevB_M_STCK_QTY
                     //   + lfCurrPUTIN_SUM_QTY));
                     lfCurrAVE_PRC := Round5_Up_Date(lfCurrTemp);

                  //lfCurrAVE_PRC := RoundTo((lfPrevB_M_STCK_MONY + lfCurrPUTIN_SUM_MONY) / (lfPrevB_M_STCK_QTY + lfCurrPUTIN_SUM_QTY),-5) ;
               end;

               lfCurrBACK_POUT_SUM_MONY := round(lfCurrBACK_POUT_SUM_QTY * lfCurrAVE_PRC);
               lfCurrTOUT_SUM_MONY := round(lfCurrTOUT_SUM_QTY * lfCurrAVE_PRC);
               lfCurrBACK_PUTIN_SUM_MONY := round(lfCurrBACK_PUTIN_SUM_QTY * lfCurrAVE_PRC);
               lfCurrADJ_SUM_MONY := round(lfCurrADJ_SUM_QTY * lfCurrAVE_PRC);


               //lfCurrBACK_POUT_SUM_MONY := (lfCurrBACK_POUT_SUM_QTY * lfCurrAVE_PRC);
               //lfCurrTOUT_SUM_MONY := (lfCurrTOUT_SUM_QTY * lfCurrAVE_PRC);
               //lfCurrBACK_PUTIN_SUM_MONY := (lfCurrBACK_PUTIN_SUM_QTY * lfCurrAVE_PRC);
               //lfCurrADJ_SUM_MONY := (lfCurrADJ_SUM_QTY * lfCurrAVE_PRC);


               lfCurrB_M_STCK_MONY := lfPrevB_M_STCK_MONY
                                    + lfCurrPUTIN_SUM_MONY
                                    - lfCurrBACK_POUT_SUM_MONY
                                    - lfCurrTOUT_SUM_MONY
                                    + lfCurrBACK_PUTIN_SUM_MONY
                                    - lfCurrADJ_SUM_MONY;

               if (lfCurrB_M_STCK_QTY = 0) and (lfCurrB_M_STCK_MONY <> 0) then
               begin
                  //현재고수량이 0일경우 현재고금액을 0으로 바꿔주고..출고금액에 남은 현재고금액을 더해주다.

                  if lfCurrTOUT_SUM_MONY > 0 then
                  begin
                     lfCurrTOUT_SUM_MONY := lfCurrTOUT_SUM_MONY + lfCurrB_M_STCK_MONY;
                  end
                  else if lfCurrBACK_PUTIN_SUM_MONY > 0 then
                  begin
                     lfCurrBACK_PUTIN_SUM_MONY := lfCurrBACK_PUTIN_SUM_MONY + lfCurrB_M_STCK_MONY;
                  end
                  else if lfCurrADJ_SUM_MONY > 0 then
                  begin
                     lfCurrADJ_SUM_MONY := lfCurrADJ_SUM_MONY + lfCurrB_M_STCK_MONY;
                  end;
                  lfCurrB_M_STCK_MONY := 0;
               end;
               //
               if ((lfCurrB_M_STCK_QTY > 0) and (lfCurrB_M_STCK_MONY < 0)) then
                  lfCurrB_M_STCK_MONY := ABS(lfCurrB_M_STCK_MONY);

               // Modify by Lee In-Jae 2005-03-24
               //
               SQL.Clear;
               lsStep := '물품코드 [' + lsCurrASSET_CLS + '-' + lsCurrMTR_CD + '-' + lsCurrMTR_SUBCD + ']-' + ' 관리부서로 등록';
               SQL.Text := 'If not EXISTS(                                                           ' + #13#10
                  + '   Select 1 FROM GEMTINIT                                                ' + #13#10
                  + '          WHERE	ASSET_CLS = ''' + lsCurrASSET_CLS + '''                 ' + #13#10
                  + '          		AND	MTR_CD = ''' + lsCurrMTR_CD + '''                       ' + #13#10
                  + '             AND	MTR_SUBCD = ''' + lsCurrMTR_SUBCD + '''                 ' + #13#10
                  + '             AND	INIT_YM = substring(''' + aFROM_DTE + ''',1,7))         ' + #13#10
                  + '   INSERT INTO GEMTINIT(INIT_YM, MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD) ' + #13#10
                  + '          VALUES(substring(''' + aFROM_DTE + ''',1,7 )                   ' + #13#10
                  + '               , ''' + aMGT_DEPT + '''                                   ' + #13#10
                  + '               , ''' + lsCurrASSET_CLS + '''                             ' + #13#10
                  + '               , ''' + lsCurrMTR_CD + '''                                ' + #13#10
                  + '               , ''' + lsCurrMTR_SUBCD + '''                             )';
{$IFDEF DEBUG}
               DEBUG_tx.Visible := true;
               DEBUG_tx.Text := SQL.Text;
{$ENDIF}
               ExecSQL;

               if CheckBox1.Checked = False then
               begin
                  SQL.Clear;
                  lsStep := '물품코드 [' + lsCurrASSET_CLS + '-' + lsCurrMTR_CD + '-' + lsCurrMTR_SUBCD + ']-' + lsCurrDTE  + '  일통계자료 생성';

                  SQL.Text := SQL.Text
                     + ' insert into GEMTSTDT ( ASSET_CLS                                       '
                     + '                      , MTR_CD                                          '
                     + '                      , MTR_SUBCD                                       '
                     + '                      , DTE                                             '
                     + '                      , B_M_STCK_QTY                                    '
                     + '                      , B_M_STCK_MONY                                   '
                     + '                      , PUTIN_SUM_QTY                                   '
                     + '                      , TOUT_SUM_QTY                                    '
                     + '                      , BACK_PUTIN_SUM_QTY                              '
                     + '                      , BACK_POUT_SUM_QTY                               '
                     + '                      , ADJ_SUM_QTY                                     '
                     + '                      , PUTIN_SUM_MONY                                  '
                     + '                      , TOUT_SUM_MONY                                   '
                     + '                      , BACK_PUTIN_SUM_MONY                             '
                     + '                      , BACK_POUT_SUM_MONY                              '
                     + '                      , ADJ_SUM_MONY  )                                 '
                     + '           values     ( ''' + lsCurrASSET_CLS + '''                    '
                     + '                      , ''' + lsCurrMTR_CD + '''                    '
                     + '                      , ''' + lsCurrMTR_SUBCD + '''                    '
                     + '                      , ''' + lsCurrDTE + '''                    '
//                     + '                      ,' + FloatToStr(lfCurrB_M_STCK_QTY)
//                     + '                      ,' + FloatToStr(RoundTo(lfCurrB_M_STCK_QTY, 2))
                     + '                      ,' + FloatToStr((Round(lfCurrB_M_STCK_QTY*1000)/1000))
                     + '                      ,' + FloatToStr(lfCurrB_M_STCK_MONY)
                     + '                      ,' + FloatToStr(lfCurrPUTIN_SUM_QTY)
                     + '                      ,' + FloatToStr(lfCurrTOUT_SUM_QTY)
                     + '                      ,' + FloatToStr(lfCurrBACK_PUTIN_SUM_QTY) 
                     + '                      ,' + FloatToStr(lfCurrBACK_POUT_SUM_QTY)  
                     + '                      ,' + FloatToStr(lfCurrADJ_SUM_QTY)        
                     + '                      ,' + FloatToStr(lfCurrPUTIN_SUM_MONY)     
                     + '                      ,' + FloatToStr(lfCurrTOUT_SUM_MONY)      
                     + '                      ,' + FloatToStr(lfCurrBACK_PUTIN_SUM_MONY)
                     + '                      ,' + FloatToStr(lfCurrBACK_POUT_SUM_MONY) 
                     + '                      ,' + FloatToStr(lfCurrADJ_SUM_MONY)       
                     + '                      )                                                 ';
{$IFDEF DEBUG}
                  DEBUG_tx.Visible := true;
                  DEBUG_tx.Text := SQL.Text;
{$ENDIF}
                  ExecSQL;
               end;
               SQL.Clear;
               lsStep := '물품코드 [' + lsCurrASSET_CLS + '-' + lsCurrMTR_CD + '-' + lsCurrMTR_SUBCD + ']-' +  lsCurrDTE  + '  이동평균단가자료 생성';
               SQL.Text := SQL.Text
                  + ' insert into GEMAVPRT ( ASSET_CLS                                                                        '
                  + '                       ,MTR_CD                                                                           '
                  + '                       ,MTR_SUBCD                                                                        '
                  + '                       ,OCC_DTE                                                                          '
                  + '                       ,PRC_CLS                                                                          '
                  + '                       ,T_STCK                                                                           '
                  + '                       ,T_STCK_MONY                                                                      '
                  + '                       ,AVE_PRC         )                                                                '
                  + '               values ( ''' + lsCurrASSET_CLS +   '''                                                     '
                  + '                      , ''' + lsCurrMTR_CD +      '''                                                     '
                  + '                      , ''' + lsCurrMTR_SUBCD +   '''                                                     '
                  + '                      , ''' + lsCurrDTE +         '''                                                     '
                  + '                      , (case when ' + FloatToStr(lfCurrPUTIN_SUM_QTY) + ' > 0 then ''A'' else null end) '
//                  + '                      , ' + FloatToStr(RoundTo(lfCurrB_M_STCK_QTY, 2))
                     + '                      ,' + FloatToStr((Round(lfCurrB_M_STCK_QTY*1000)/1000))
                  + '                      , ' + FloatToStr(lfCurrB_M_STCK_MONY)
                  + '                      , ' + FloatToStr(lfCurrAVE_PRC)
                  + '                      )                                                                                   ';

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

procedure TfrmMain2.FormCreate(Sender: TObject);
begin
   dtpFrom.Date := Date;
   dtpTo.Date := Date;
end;

procedure TfrmMain2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   frmMain2 := nil;
end;

procedure TfrmMain2.SpeedButton1Click(Sender: TObject);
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
   llRc := SETMANAGE_STOCK(Trim(edtDept.Text)
      , FormatDateTime('yyyy-mm-dd', dtpFrom.Date)
      , FormatDateTime('yyyy-mm-dd', dtpTo.Date)
      , Trim(Cbo_acct1.Text)
      , Trim(Cbo_acct2.Text)
      , Trim(ed_MtrCd1.Text)
      , Trim(ed_MtrCd2.Text));

   if llRc >= 0 then
   begin
      lstMsg.Items.Add('기간별 재계산 건수:' + IntToStr(llRc));
      lstMsg.Items.Add('종료시간:' + FormatDateTime('hh:mm:ss', Now));
      MessageDlg('작업 성공!!!', mtInformation, [mbOK], 0);
   end;
end;

procedure TfrmMain2.FormShow(Sender: TObject);
begin
   edtDept.Text := s_DeptCD; // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
end;

procedure TfrmMain2.edtDeptExit(Sender: TObject);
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

procedure TfrmMain2.edtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      edtDeptExit(SEnder);
end;

procedure TfrmMain2.SpeedButton2Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmMain2.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if CheckBox1.Visible then
         CheckBox1.Visible := False
      else
         CheckBox1.Visible := True;
   end;
end;

end.

