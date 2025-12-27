{==============================================================================
   화일이름  GE5207T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 사용부서재고 통계약품 사용현황 집계관리
              재고 : 파손 + 실재고 + 입고량
              비고 : (T/Y/D) : T : 지금까지의 비고누계 Total
                               Y : 어제까지의 비고누계 Total
                               D : 오늘발생한 비고(재고차이분)
              계산방법; D = (재고 - 전날T)-현품
                        Y = 전날 T
                        T = D + Y
              반납량 := 환자반납+ 비품반납

   특이사항 : 2004-09-09 설대병원은 Night를 N1(00:00:01 ~ 07:00), N2(20:00:01 ~ 24:00)로 구분해서 관리하였으나
                         치과병원은 하나로만 사용한다고 해서 N1만을 Nigth(응급)으로 사용하고
                         N2는 치과병원에서만 관리하는 외래항목으로 사용함.
                         설대병원은 Day(07:00:01 ~ 15:00), EVE(15:00:01 ~ 20:00)로 구분해서 관리하였으나
                         치과병원은 추가라는 항목으로  하나만 사용하므로 DAY필드에만 값을 쓰게 함
 ==============================================================================}
unit GE5207T0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ExtCtrls, ComCtrls, StdCtrls, Buttons, Db,
    DBCtrls, ShellAPI, ADODB, Variants;

type
    TGE5207S0 = class(TForm)
        Panel1: TPanel;
        dbgd_QtyMgt: TDBGrid;
        Label1: TLabel;
        dtp_Dte: TDateTimePicker;
        Label7: TLabel;
        edtUser: TEdit;
        stxDept: TStaticText;
        Bbt_Search: TBitBtn;
        btnSave: TBitBtn;
        btnPrint: TBitBtn;
        btnPreview: TBitBtn;
        btnClose: TBitBtn;
        DS_QtyMgt: TDataSource;
        Panel2: TPanel;
        Bbt_Query: TBitBtn;
        Label2: TLabel;
        dtp_TDte: TDateTimePicker;
        Label3: TLabel;
        sbt_MtrCnt: TStaticText;
        pn_Query: TPanel;
        pn_Search: TPanel;
        sgd_OCS: TStringGrid;
        ed_Check: TEdit;
        rg_DrugCls: TRadioGroup;
        Panel3: TPanel;
        SpeedButton1: TSpeedButton;
        Bbt_Excel: TBitBtn;
        CDSet_QtyMgt: TADOQuery;
        CDSet_InOutQty: TADOQuery;
        ADOQuery2: TADOQuery;
        CDSet_GetCurrQty: TADOQuery;
        CDSet_GetDmgSum: TADOQuery;
        CDSet_BeforeT: TADOQuery;
        CDSet_GetEmgBack: TADOQuery;
        CDSet_QtyMgtASSET_CLS: TStringField;
        CDSet_QtyMgtMTR_CD: TStringField;
        CDSet_QtyMgtMTR_SUBCD: TStringField;
        CDSet_QtyMgtN1: TFloatField;
        CDSet_QtyMgtNOR: TFloatField;
        CDSet_QtyMgtDAY: TFloatField;
        CDSet_QtyMgtEVE: TFloatField;
        CDSet_QtyMgtN2: TFloatField;
        CDSet_QtyMgtUSE_QTY: TFloatField;
        CDSet_QtyMgtBACK_QTY: TFloatField;
        CDSet_QtyMgtEMG_BACK_QTY: TFloatField;
        CDSet_QtyMgtMTR_NM_ENG2: TStringField;
        CDSet_QtyMgtSZ: TStringField;
        CDSet_QtyMgtUNT: TStringField;
        CDSet_QtyMgtInQty: TFloatField;
        CDSet_QtyMgtOutQty: TFloatField;
        CDSet_QtyMgtDamageQty: TFloatField;
        CDSet_QtyMgtDamageSumQty: TFloatField;
        CDSet_QtyMgtRealStck: TFloatField;
        CDSet_QtyMgtBeforeStck: TFloatField;
        CDSet_QtyMgtCurrStck: TFloatField;
        CDSet_QtyMgtStck: TFloatField;
        CDSet_QtyMgtT: TFloatField;
        CDSet_QtyMgtY: TFloatField;
        CDSet_QtyMgtD: TFloatField;
        CDSet_QtyMgtMGT_DEPT: TStringField;
        CDSet_QtyMgtACCT_CD: TStringField;
        CDSet_QtyMgtDRUG_MGT_CLS: TStringField;
        CDSet_QtyMgtDRUG_CLS: TStringField;
        CDSet_QtyMgtETC: TStringField;
        CDSet_QtyMgtFlg: TStringField;
        CDSet_QtyMgtStateFlg: TStringField;
        CDSet_QtyMgtTYD: TStringField;
        CDSet_QtyMgtOR_QTY: TFloatField;
        Memo1: TMemo;
        CDSet_QtyMgtSngStck: TFloatField;
        CDSet_QtyMgtSum_Stck: TFloatField;
        StatusBar1: TStatusBar;
        procedure FormCreate(Sender: TObject);
        procedure Bbt_SearchClick(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure edtUserExit(Sender: TObject);
        procedure btnCloseClick(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure edtUserKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dbgd_QtyMgtKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dtp_DteChange(Sender: TObject);
        procedure Bbt_QueryClick(Sender: TObject);
        procedure btnSaveClick(Sender: TObject);
        procedure dbgd_QtyMgtColExit(Sender: TObject);
        procedure dtp_TDteChange(Sender: TObject);
        procedure btnPreviewClick(Sender: TObject);
        procedure SpeedButton1Click(Sender: TObject);
        procedure Bbt_ExcelClick(Sender: TObject);
        procedure CDSet_QtyMgtAfterEdit(DataSet: TDataSet);
        procedure CDSet_QtyMgtAfterOpen(DataSet: TDataSet);
        procedure CDSet_QtyMgtCalcFields(DataSet: TDataSet);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
    private
        pMsgTitle: PChar;
        sAdd, sData: string;
        TempStringLst: Tstringlist;

        function GetBeforeT: Real;
        procedure StringGridInit;
        procedure SetQtyMgtQuery(aKbn: string);
          { Private declarations }
    public
          { Public declarations }
    end;

var
    GE5207S0: TGE5207S0;

implementation

uses
    DBT1, GEFunc, DBT0, ge2_t_03_c, GE5207B1, GE5207B2, GEgValue, GEWait;

{$R *.DFM}
//CDSet_QtyMgt의 SQL문 설정

procedure TGE5207S0.SetQtyMgtQuery(aKbn: string);
var
    lsDrugCls: string;
begin
    lsDrugCls := '';

    with CDSet_QtyMgt do
    begin
        Close;
        if aKBN = 'OCS' then
        begin
            case rg_DrugCls.ItemIndex of
                0: lsDrugCls := ' And A.DRUG_CLS IN (''1'',''2'')';
                1: lsDrugCls := ' And A.DRUG_CLS Not IN (''1'',''2'')';
                    //0: lsDrugCls := ' And A.DRUG_CLS IN ('+''''+'1'+''''+','+''''+'2'+''''+')';
                    //1: lsDrugCls := ' And A.DRUG_CLS Not IN ('+''''+'1'+''''+','+''''+'2'+''''+')';
            end;
               //ge2_d_03.sql geu_sel_GEUSDSTT_07:   --EP_OCS
            SQL.BeginUpdate;
            SQL.Clear;
            SQL.ADD(' select  /*+RULE*/                                                      ');
            SQL.ADD('         A.ASSET_CLS                                     ASSET_CLS,     ');
            SQL.ADD('         A.MTR_CD                                        MTR_CD,        ');
            SQL.ADD('         A.MTR_SUBCD                                     MTR_SUBCD,     ');
            SQL.ADD('         convert(float,0)                                OR_QTY,        '); //2004-09-16 <OR수술실> 추가
            SQL.ADD('         convert(float,0)                                N1,            ');
            SQL.ADD('         convert(float,0)                                NOR,           ');
            SQL.ADD('         convert(float,0)                                DAY,           ');
            SQL.ADD('         convert(float,0)                                EVE,           ');
            SQL.ADD('         convert(float,0)                                N2,            ');
            SQL.ADD('         convert(float,0)                                USE_QTY,       ');
            SQL.ADD('         convert(float,0)                                BACK_QTY,      ');
            SQL.ADD('         convert(float,0)                                EMG_BACK_QTY,  ');
            SQL.ADD('         A.MTR_NM_ENG2                                   MTR_NM_ENG2,   ');
            SQL.ADD('         A.SZ                                            SZ,            ');
            SQL.ADD('         B.UNT                                           UNT,           ');
            SQL.ADD('         convert(float,0)                                InQty,         ');
            SQL.ADD('         convert(float,0)                                OutQty,        ');
            SQL.ADD('         convert(float,0)                                DamageQty,     ');
            SQL.ADD('         convert(float,0)                                DamageSumQty,  ');
            SQL.ADD('         convert(float,0)                                RealStck,      ');
            SQL.ADD('         convert(float,0)                                BeforeStck,    ');
            SQL.ADD('         convert(float,0)                                CurrStck,      ');
            SQL.ADD('         convert(float,0)                                SngStck,       ');
            SQL.ADD('         convert(float,0)                                Stck,          ');
            SQL.ADD('         convert(float,0)                                Sum_Stck,      ');
            SQL.ADD('         convert(float,0)                                T,             ');
            SQL.ADD('         convert(float,0)                                Y,             ');
            SQL.ADD('         convert(float,0)                                D,             ');
            SQL.ADD('         A.MGT_DEPT                                      MGT_DEPT,      ');
            SQL.ADD('         A.ACCT_CD                                       ACCT_CD,       ');
            SQL.ADD('         A.DRUG_MGT_CLS                                  DRUG_MGT_CLS,  ');
            SQL.ADD('         A.DRUG_CLS                                      DRUG_CLS,      ');
            SQL.ADD('         convert(varchar,'''' )                          ETC,           ');
            SQL.ADD('         convert(varchar,'''' )                          Flg,           ');
            SQL.ADD('         convert(varchar,''I'')                          StateFlg       ');
            SQL.ADD('  from GEMTCDIT A, GEUSDSTT B                                           ');
            SQL.ADD('  Where                                                                 ');
            SQL.ADD('       B.USE_DEPT_CD  = ''' + edtUser.Text + '''                        ');
            SQL.ADD('  AND  B.ASSET_CLS    = A.ASSET_CLS                                     ');
            SQL.ADD('  AND  B.MTR_CD       = A.MTR_CD                                        ');
            SQL.ADD('  AND  B.MTR_SUBCD    = A.MTR_SUBCD                                     ');
            SQL.ADD('  AND  A.MGT_DEPT     = ''' + gsPHM + '''                               ');
            SQL.ADD('  AND  A.DRUG_MGT_CLS IN (''1'',''2'',''3'')                            ');
            SQL.ADD(lsDrugCls);
            SQL.ADD(' ORDER BY DRUG_MGT_CLS,MTR_NM_ENG2                                      ');
            SQL.EndUpdate;
        end
        else
        begin
            case rg_DrugCls.ItemIndex of (* 약품구분 165 *)
                0: lsDrugCls := ' And C.DRUG_CLS IN (''1'',''2'')';
                1: lsDrugCls := ' And C.DRUG_CLS Not IN (''1'',''2'')';
                    //0: lsDrugCls := ' And C.DRUG_CLS IN ('+''''+'1'+''''+','+''''+'2'+''''+')';       (* 주사, 수액 *)
                    //1: lsDrugCls := ' And C.DRUG_CLS Not IN ('+''''+'1'+''''+','+''''+'2'+''''+')';   (* 경구및외용,복지부허가임상,회사의뢰임상*)
            end;
               //ge2_d_03.sql geu_sel_GEUSSTDT:    --EP_QtyMgt
            SQL.BeginUpdate;
            SQL.Clear;
            Sql.ADD(' select  /*+RULE*/                                                      ');
            Sql.ADD('         A.ASSET_CLS                                     ASSET_CLS,    ');
            Sql.ADD('         A.MTR_CD                                        MTR_CD,       ');
            Sql.ADD('         A.MTR_SUBCD                                     MTR_SUBCD,    ');
            Sql.ADD('         A.OR_QTY                                        OR_QTY,       '); //2004-09-16 <OR수술실> 추가
            Sql.ADD('         A.N1                                            N1,           ');
            Sql.ADD('         A.NOR                                           NOR,          ');
            Sql.ADD('         A.DAY                                           DAY,          ');
            Sql.ADD('         A.EVE                                           EVE,          ');
            Sql.ADD('         A.N2                                            N2,           ');
            Sql.ADD('         A.USE_QTY                                       USE_QTY,      ');
            Sql.ADD('         A.BACK_QTY                                      BACK_QTY,     ');
            Sql.ADD('         isnull(A.EMG_BACK_QTY,0)                        EMG_BACK_QTY, ');
            Sql.ADD('         C.MTR_NM_ENG2                                   MTR_NM_ENG2,  ');
            Sql.ADD('         C.SZ                                            SZ,           ');
            Sql.ADD('         B.UNT                                           UNT,          ');
            Sql.ADD('         A.IN_QTY                                        InQty,        ');
            Sql.ADD('         A.OUT_QTY                                       OutQty,       ');
            Sql.ADD('         A.DMG_QTY                                       DamageQty,    ');
            Sql.ADD('         A.DMG_SUM_QTY                                   DamageSumQty, ');
            Sql.ADD('         A.REAL_STCK                                     RealStck,     ');
            Sql.ADD('         A.BEFORE_QTY                                    BeforeStck,   ');
            Sql.ADD('         A.CURR_QTY                                      CurrStck,     ');
            Sql.ADD('         A.SNG_QTY                                       SngStck,      ');
            Sql.ADD('         A.STCK                                          Stck,         ');
            SQL.ADD('         convert(float,0)                                Sum_Stck,      ');
            Sql.ADD('         A.T                                             T,            ');
            Sql.ADD('         A.Y                                             Y,            ');
            Sql.ADD('         A.D                                             D,            ');
            Sql.ADD('         C.MGT_DEPT                                      MGT_DEPT,     ');
            Sql.ADD('         C.ACCT_CD                                       ACCT_CD,      ');
            Sql.ADD('         C.DRUG_MGT_CLS                                  DRUG_MGT_CLS, ');
            Sql.ADD('         C.DRUG_CLS                                      DRUG_CLS,     ');
            Sql.ADD('         convert(varchar,A.T)||''/''||convert(varchar,A.Y)||''/''||convert(varchar,A.D)  ETC, ');
            Sql.ADD('         convert(varchar,'''')                           Flg,          ');
            Sql.ADD('         convert(varchar,'''')                           StateFlg      ');
            Sql.ADD('  from GEUSSTDT A, GEUSDSTT B, GEMTCDIT C                              ');
            Sql.ADD('  Where  A.DTE          = ''' + FormatDateTime('YYYY-MM-DD', dtp_TDte.Date) + '''');
            Sql.ADD('    AND  A.USE_DEPT_CD  = ''' + edtUser.Text + '''                       ');
            Sql.ADD('    AND  A.USE_DEPT_CD  = B.USE_DEPT_CD                                  ');
            Sql.ADD('    AND  A.ASSET_CLS    = B.ASSET_CLS                                    ');
            Sql.ADD('    AND  A.MTR_CD       = B.MTR_CD                                       ');
            Sql.ADD('    AND  A.MTR_SUBCD    = B.MTR_SUBCD                                    ');
            Sql.ADD('    AND  A.ASSET_CLS    = C.ASSET_CLS                                    ');
            Sql.ADD('    AND  A.MTR_CD       = C.MTR_CD                                       ');
            Sql.ADD('    AND  A.MTR_SUBCD    = C.MTR_SUBCD                                    ');
            Sql.ADD('    AND  C.MGT_DEPT     = ''' + gsPHM + '''                              ');
            Sql.ADD(lsDrugCls);
            Sql.ADD(' ORDER BY DRUG_MGT_CLS,MTR_NM_ENG2                                      ');
            SQL.EndUpdate;
        end;
    end;
end;

{전일 T  구하기}

function TGE5207S0.GetBeforeT: Real;
begin
    CDSet_BeforeT.Close;
    with CDSet_BeforeT do
    begin
          //ge2_d_03.sql geu_sel_GEUSSTDT_02:
        SQL.Clear;
        SQL.Text := ' SELECT /*+rule*/                                             '
            + '       isnull(A.T,0) T                                             '
            + '  FROM GEUSSTDT A                                                  '
            + ' WHERE A.ASSET_CLS    = :I_ASSET_CLS                               '
            + '   AND A.MTR_CD       = :I_MTR_CD                                  '
            + '   AND A.MTR_SUBCD    = :I_MTR_SUBCD                               '
            + '   AND A.USE_DEPT_CD  = :I_DEPT_CD                                 '
               //2005-01-15              + '   AND A.MANA_DEPT_CD = :I_MANA_DEPT                               '
        + '   AND A.DTE          = (select Max(AA.DTE)                        '
            + '                           from GEUSSTDT AA                        '
            + '                          WHERE AA.USE_DEPT_CD  = A.USE_DEPT_CD    '
               //2005-01-15              + '                           AND  AA.MANA_DEPT_CD = A.MANA_DEPT_CD   '
        + '                           AND  AA.ASSET_CLS    = A.ASSET_CLS      '
            + '                           AND  AA.MTR_CD       = A.MTR_CD         '
            + '                           AND  AA.MTR_SUBCD    = A.MTR_SUBCD      '
            + '                           AND  AA.DTE         < :I_DTE            '
            + '                          )                                        ';

        parameters.ParamByName('I_ASSET_CLS').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
        parameters.ParamByName('I_MTR_CD').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
        parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
        parameters.ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_TDte.Date);
        parameters.ParamByName('I_DEPT_CD').Value := edtUser.Text;
          //2005-01-15    parameters.ParamByName('I_MANA_DEPT').Value    := gsPHM;
    end;
    CDSet_BeforeT.Open;
    if CDSet_BeforeT.RecordCount > 0 then
        Result := CDSet_BeforeT.FieldByName('T').Value {전일 T}
    else
        Result := 0;
end;

procedure TGE5207S0.StringGridInit;
var
    i: Integer;
begin
    with sgd_OCS, CDSet_QtyMgt do
    begin
        for i := 1 to (RowCount) do
        begin
            Cells[0, i] := '0'; {파손누계량}
            Cells[1, i] := '0'; {처음파손량}
            Cells[2, i] := '0'; {처음사용량}
            Cells[3, i] := '0'; {처음현재고량}
            Cells[4, i] := '0'; {처음재고}
            Cells[5, i] := '0'; {처음반납량}
        end;

        DisableControls;
        RowCount := RecordCount + 2;
        First;
        for i := 1 to (RecordCount) do
        begin
            Cells[0, i] := FieldByName('DamageSumQty').Value;
            Cells[1, i] := FieldByName('DamageQty').Value;
            Cells[2, i] := FieldByName('USE_QTY').Value;
            Cells[3, i] := FieldByName('CurrStck').Value;
            Cells[4, i] := FieldByName('Stck').Value;
            Cells[5, i] := FieldByName('BACK_QTY').Value;
            Next;
        end;
        EnableControls;
    end;
end;

procedure TGE5207S0.FormCreate(Sender: TObject);
begin
    if s_DeptCD = gsHIT then
        edtUser.ReadOnly := False;

    edtUser.Text := s_DeptCD;
    stxDept.Caption := s_DeptNM;
    pMsgTitle := StrAlloc(256);
    StrPCopy(pMsgTitle, '통계약품 사용현황 집계 관리');

    edtUserExit(sender);
end;

procedure TGE5207S0.Bbt_SearchClick(Sender: TObject);
var
    BackQty, UseQty, OutQty: Real;
    DrugCls: string;
begin
    if Trim(edtUser.Text) = '' then
    begin
        MessageDlg('사용부서를 입력하십시요!!', mtWarning, [mbOk], 0);
        edtUser.SetFocus;
        Exit;
    end;

    try
        ShowWait(1);
        Application.ProcessMessages;
        CDSet_QtyMgt.DisableControls; //2004-08-19

        ed_Check.Text := '생성';

        pn_Search.Visible := True;
        pn_Query.Visible := False;

        SetQtyMgtQuery('OCS'); //CDSet_QtyMgt의 SQL문 설정
        Memo1.Text := CDSet_QtyMgt.Sql.Text;
        CDSet_QtyMgt.Open;

        if CDSet_QtyMgt.RecordCount < 1 then
        begin
            MessageDlg('자료가 없습니다.', mtInformation, [mbOk], 0);
            Exit;
        end;

        btnSave.Enabled := (CDSet_QtyMgt.RecordCount > 0);
        btnPreview.Enabled := (CDSet_QtyMgt.RecordCount > 0);
        btnPrint.Enabled := (CDSet_QtyMgt.RecordCount > 0);
        Bbt_Excel.Enabled := (CDSet_QtyMgt.RecordCount > 0);

        Application.ProcessMessages;

        CDSet_QtyMgt.First;
        while not (CDSet_QtyMgt.EOF) do
        begin
            Application.ProcessMessages;

               {현재고량, 전일재고량 조회}
            CDSet_GetCurrQty.Close;
            with CDSet_GetCurrQty do
            begin
                    //ge2_d_03.sql geu_sel_GEUSDLDT_02:
                SQL.Clear;
                SQL.Text := ' select /*+ORDERED*/                                                                '
                    + '         F.B_M_STCK_QTY                                                F_B_M_STCK_QTY,    '
                    + '         D.B_M_STCK_QTY  + D.BACK_PUTIN_SUM_QTY                        C_B_M_STCK_QTY     '
                    + '    from GEUSDLDT D, GEUSDLDT F                                    '
                    + '    where D.USE_DEPT_CD  = :I_USE_DEPT_CD                          '
                         //2005-01-15                    + '    abd D.MANA_DEPT_CD = :I_MANA_DEPT_CD                          '
                + '     and D.ASSET_CLS    = :I_ASSET_CLS                             '
                    + '     and D.MTR_CD       = :I_MTR_CD                                '
                    + '     and D.MTR_SUBCD    = :I_MTR_SUBCD                             '
                    + '     and D.DTE          =                                          '
                    + '                 (select max(E.DTE)                                '
                    + '                  from   GEUSDLDT E                                '
                    + '                  where                                            '
                    + '                         E.USE_DEPT_CD  = D.USE_DEPT_CD            '
                         //2005-01-15 + '                     and E.MANA_DEPT_CD = D.MANA_DEPT_CD           '
                + '                     and E.ASSET_CLS    = D.ASSET_CLS              '
                    + '                     and E.MTR_CD       = D.MTR_CD                 '
                    + '                     and E.MTR_SUBCD    = D.MTR_SUBCD              '
                    + '                     and E.DTE          <= :I_DTE                  '
                    + '                 )                                                 '
                         //2005-01-15 + '     and F.MANA_DEPT_CD = D.MANA_DEPT_CD                           '
                + '     and F.USE_DEPT_CD  = D.USE_DEPT_CD                            '
                    + '     and F.ASSET_CLS    = D.ASSET_CLS                              '
                    + '     and F.MTR_CD       = D.MTR_CD                                 '
                    + '     and F.MTR_SUBCD    = D.MTR_SUBCD                              '
                    + '     and F.DTE          =                                          '
                    + '                 (select max(EE.DTE)                               '
                    + '                  from   GEUSDLDT EE                               '
                    + '                  where                                            '
                    + '                         EE.USE_DEPT_CD  = F.USE_DEPT_CD           '
                         //2005-01-15 + '                     and EE.MANA_DEPT_CD = F.MANA_DEPT_CD          '
                + '                     and EE.ASSET_CLS    = F.ASSET_CLS             '
                    + '                     and EE.MTR_CD       = F.MTR_CD                '
                    + '                     and EE.MTR_SUBCD    = F.MTR_SUBCD             '
                    + '                     and EE.DTE          < :I_DTE2 )               ';

                    //2005-01-15         parameters.ParamByName('I_MANA_DEPT_CD').Value := CDSet_QtyMgt.FieldByName('MGT_DEPT').AsString;
                parameters.ParamByName('I_USE_DEPT_CD').Value := edtUser.Text;
                parameters.ParamByName('I_ASSET_CLS').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
                parameters.ParamByName('I_MTR_CD').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
                parameters.ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
                parameters.ParamByName('I_DTE2').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
            end;
            CDSet_GetCurrQty.Open;

            CDSet_QtyMgt.Edit;
            if CDSet_GetCurrQty.RecordCount > 0 then
            begin
                CDSet_QtyMgt.FieldByName('BeforeStck').Value := CDSet_GetCurrQty.FieldByName('F_B_M_STCK_QTY').Value; {전일재고}
                CDSet_QtyMgt.FieldByName('CurrStck').Value := 0;
            end
            else
            begin
                CDSet_QtyMgt.FieldByName('BeforeStck').Value := 0;
                CDSet_QtyMgt.FieldByName('CurrStck').Value := 0;
            end;

               {--------------------------- 파손누계량 조회 -----------------------------}
            CDSet_GetDmgSum.Close;
            with CDSet_GetDmgSum do
            begin
                    //ge2_d_03.sql geu_sel_GEUSSTDT_01:
                SQL.Clear;
                SQL.Text := ' SELECT /*+RULE*/                           '
                    + '       isnull(SUM(DMG_QTY - SNG_QTY),0) DMG_SUM_QTY   '
                    + '  FROM GEUSSTDT                             '
                    + ' WHERE DTE          < :I_DTE                '
                    + '  AND  ASSET_CLS    = :I_ASSET_CLS          '
                    + '  AND  MTR_CD       = :I_MTR_CD             '
                    + '  AND  MTR_SUBCD    = :I_MTR_SUBCD          '
                    + '  AND  USE_DEPT_CD  = :I_DEPT_CD            ';
                    //2005-01-15 + '  AND  MANA_DEPT_CD = :I_MGT_DEPT           ';

                parameters.ParamByName('I_ASSET_CLS').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
                parameters.ParamByName('I_MTR_CD').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
                parameters.ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
                parameters.ParamByName('I_DEPT_CD').Value := edtUser.Text;
                    //2005-01-15 parameters.ParamByName('I_MGT_DEPT').Value  := gsPHM;
            end;
            CDSet_GetDmgSum.Open;
            CDSet_QtyMgt.Edit;

            if CDSet_GetDmgSum.RecordCount > 0 then
                CDSet_QtyMgt.FieldByName('DamageSumQty').Value := CDSet_GetDmgSum.FieldByName('DMG_SUM_QTY').Value {파손누계량}
            else
                CDSet_QtyMgt.FieldByName('DamageSumQty').Value := 0;

               {입고량, 불출량 조회}
            CDSet_InOutQty.Close;
            with CDSet_InOutQty do
            begin
                    //ge2_d_03.sql geu_sel_GEUSDIDT_convert(int, 0)1:
                SQL.Clear;
                SQl.Text := ' SELECT SUM(PUTIN_QTY) PUTIN_QTY,                                          '
                    + '        SUM(TOUT_QTY) TOUT_QTY                                             '
                    + ' FROM                                                                      '
                    + '      (                                                                    '
                    + '         SELECT /*+RULE*/                                                  '
                    + '                 isnull(ROUND(SUM(B.QTY),2), 0)    PUTIN_QTY,              '
                    + '                 convert(int, 0)                   TOUT_QTY                '
                    + '          FROM  GEUSDICT A, GEUSDIDT B                                     '
                    + '         WHERE  A.PUTIN_CLS = B.PUTIN_CLS                                  '
                    + '          AND   A.DEPT_CD   = B.DEPT_CD                                    '
                    + '          AND   A.YR        = B.YR                                         '
                    + '          AND   A.SEQ       = B.SEQ                                        '
                    + '          AND   A.DEPT_CD   = :I_DEPT_CD                                   '
                    + '          AND   A.PUTIN_CLS = ''A''                                        '
                    + '          AND   A.PUTIN_DTE = :I_DTE                                       '
                    + '          AND   B.ASSET_CLS = :I_ASSET_CLS                                 '
                    + '          AND   B.MTR_CD    = :I_MTR_CD                                    '
                    + '          AND   B.MTR_SUBCD = :I_MTR_SUBCD                                 '
                    + '         UNION ALL                                                         '
                    + '         SELECT /*+RULE*/                                                  '
                    + '                 convert(int, 0)                    PUTIN_QTY,             '
                    + '                 isnull(ROUND(SUM(B.QTY),2),0)      TOUT_QTY               '
                    + '          FROM  GEUSDOCT A, GEUSDODT B                                     '
                    + '         WHERE  A.TOUT_CLS  = B.TOUT_CLS                                   '
                    + '          AND   A.DEPT_CD   = B.DEPT_CD                                    '
                    + '          AND   A.YR        = B.YR                                         '
                    + '          AND   A.SEQ       = B.SEQ                                        '
                    + '          AND   A.DEPT_CD   = :I_DEPT_CD2                                  '
                    + '          AND   A.TOUT_CLS  = ''B''                                        '
                    + '          AND   A.TOUT_DTE  = :I_DTE2                                      '
                    + '          AND   B.ASSET_CLS = :I_ASSET_CLS2                                '
                    + '          AND   B.MTR_CD    = :I_MTR_CD2                                   '
                    + '          AND   B.MTR_SUBCD = :I_MTR_SUBCD2                                '
                    + '         UNION ALL                                                         '
                    + '         SELECT /*+RULE*/                                                  '
                    + '                 convert(int, 0)                    PUTIN_QTY,             '
                    + '                 isnull(ROUND(SUM(B.QTY),2),0)      TOUT_QTY               '
                    + '          FROM  GEUSDOCT A, GEUSDODT B                                     '
                    + '         WHERE  A.TOUT_CLS  = B.TOUT_CLS                                   '
                    + '          AND   A.DEPT_CD   = B.DEPT_CD                                    '
                    + '          AND   A.YR        = B.YR                                         '
                    + '          AND   A.SEQ       = B.SEQ                                        '
                    + '          AND   A.DEPT_CD   = :I_DEPT_CD3                                  '
                    + '          AND   A.TOUT_CLS  = ''C''                                        '
                    + '          AND   A.TOUT_DTE  = :I_DTE3                                      '
                    + '          AND   B.ASSET_CLS = :I_ASSET_CLS3                                '
                    + '          AND   B.MTR_CD    = :I_MTR_CD3                                   '
                    + '          AND   B.MTR_SUBCD = :I_MTR_SUBCD3                                '
                    + '          AND   A.BACK_RSN IN (''5'',''6'',''7'',''8'',''A'',''B'',''C'')  '
                    + '      )  KK                                                                ';

                parameters.ParamByName('I_DEPT_CD').Value := edtUser.Text;
                parameters.ParamByName('I_ASSET_CLS').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
                parameters.ParamByName('I_MTR_CD').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
                parameters.ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
                parameters.ParamByName('I_DEPT_CD2').Value := edtUser.Text;
                parameters.ParamByName('I_ASSET_CLS2').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
                parameters.ParamByName('I_MTR_CD2').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                parameters.ParamByName('I_MTR_SUBCD2').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
                parameters.ParamByName('I_DTE2').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
                parameters.ParamByName('I_DEPT_CD3').Value := edtUser.Text;
                parameters.ParamByName('I_ASSET_CLS3').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
                parameters.ParamByName('I_MTR_CD3').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                parameters.ParamByName('I_MTR_SUBCD3').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
                parameters.ParamByName('I_DTE3').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
            end;
            CDSet_InOutQty.Open;
            CDSet_QtyMgt.Edit;

            if CDSet_InOutQty.RecordCount > 0 then
            begin
                CDSet_QtyMgt.FieldByName('InQty').Value := CDSet_InOutQty.FieldByName('PUTIN_QTY').Value; {입고량}
                CDSet_QtyMgt.FieldByName('OutQty').Value := CDSet_InOutQty.FieldByName('TOUT_QTY').Value; {불출량}
                    //        showmessage(CDSet_QtyMgt.FieldByName('MTR_CD').AsString + ':' +CDSet_QtyMgt.FieldByName('OutQty').AsString);
            end
            else
            begin
                CDSet_QtyMgt.FieldByName('InQty').Value := 0;
                CDSet_QtyMgt.FieldByName('OutQty').Value := 0;
            end;

               {병동 사용량( N1, 정규, DAY, EVE) 조회}
               (* 2004-05-24 LCN OCS연결완료 될때까지 잠시막음
               CDSet_GetUseQty.Close;
               with EP_GetUseQty.SelectRpc.Params do begin
                 parameters.ParamByName('I_DEPT_CD').Value := edtUser.Text;
                 parameters.ParamByName('I_MTR_CD').Value  := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                 parameters.ParamByName('I_DTE').Value     := DateToStr2(dtp_Dte.Date);
               end;

               with CDSet_QtyMgt do begin
                  CDSet_GetUseQty.Open;
                  Edit;
                  if CDSet_GetUseQty.RecordCount > 0 then begin
                     FieldByName('OR_QTY').Value   := CDSet_GetUseQty.FieldByName('OR_QTY').Value;
                     FieldByName('N1').Value       := CDSet_GetUseQty.FieldByName('N1').Value; {N1}
                     FieldByName('NOR').Value      := CDSet_GetUseQty.FieldByName('NOR').Value; {정규}
                     FieldByName('DAY').Value      := CDSet_GetUseQty.FieldByName('DAY').Value; {DAY}
                     FieldByName('EVE').Value      := CDSet_GetUseQty.FieldByName('EVE').Value; {EVE}
                     FieldByName('N2').Value       := CDSet_GetUseQty.FieldByName('N2').Value; {N2}
                     FieldByName('USE_QTY').Value  := CDSet_GetUseQty.FieldByName('USE_QTY').Value;{사용량= N1+정규+DAY+EVE}
                     FieldByName('BACK_QTY').Value := CDSet_GetUseQty.FieldByName('BACK_QTY').Value; {반납량<- 직접입력}
                  end
                  else begin
                     FieldByName('OR_QTY').Value   := 0;
                     FieldByName('N1').Value       := 0;
                     FieldByName('NOR').Value      := 0;
                     FieldByName('DAY').Value      := 0;
                     FieldByName('N2').Value       := 0;
                     FieldByName('USE_QTY').Value  := 0;
                     FieldByName('BACK_QTY').Value := 0;
                  end;
               end; // with end *)
               (* 임시로 생성. OCS 연결완료시 삭제 요 *)
            CDSet_QtyMgt.Edit;
            CDSet_QtyMgt.FieldByName('OR_QTY').Value := 0;
            CDSet_QtyMgt.FieldByName('N1').Value := 0;
            CDSet_QtyMgt.FieldByName('NOR').Value := 0;
            CDSet_QtyMgt.FieldByName('DAY').Value := 0;
            CDSet_QtyMgt.FieldByName('N2').Value := 0;
            CDSet_QtyMgt.FieldByName('USE_QTY').Value := 0;
            CDSet_QtyMgt.FieldByName('BACK_QTY').Value := 0;
               (*요기까지 .. 임시생성한거랍니당. *)

            BackQty := CDSet_QtyMgt.FieldByName('BACK_QTY').AsFloat;
            OutQty := CDSet_QtyMgt.FieldByName('OutQty').AsFloat;
            UseQty := CDSet_QtyMgt.FieldByName('USE_QTY').AsFloat;


               {비품반납량 조회}
                // Modify by 김준열.....비품반납에 따른 계산로직 추가  <2006-09-04>
            with CDSet_GetEmgBack do
            begin
                    //ge2_d_03.sql geu_sel_GEEMMOCT_01:
                Close;
                SQL.Clear;
                SQL.Text := ' SELECT /*+rule*/                         '
                    + '      isnull(sum(B.QTY),0) EMG_BACK_QTY   '
                    + '  FROM GEUSDOCT A, GEUSDODT B             '
                    + ' WHERE A.TOUT_DTE     = :I_DTE            '
                    + '  AND  A.DEPT_CD = :I_DEPT_CD        '
                    + '  AND  A.TOUT_CLS     = B.TOUT_CLS        '
                    + '  AND  A.DEPT_CD      = B.DEPT_CD         '
                    + '  AND  A.YR           = B.YR              '
                    + '  AND  A.SEQ          = B.SEQ             '
                    + '  AND  A.TOUT_CLS     = ''C''             '
//                    + '  AND  A.BACK_RSN     = ''4''             '
                    + '  AND  B.ASSET_CLS    = :I_ASSET_CLS      '
                    + '  AND  B.MTR_CD       = :I_MTR_CD         '
                    + '  AND  B.MTR_SUBCD    = :I_MTR_SUBCD      ';

                parameters.ParamByName('I_ASSET_CLS').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
                parameters.ParamByName('I_MTR_CD').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
                parameters.ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
                parameters.ParamByName('I_DEPT_CD').Value := edtUser.Text;
                Open;
            end;


               {비품반납량 조회}
{*
            with CDSet_GetEmgBack do
            begin
                    //ge2_d_03.sql geu_sel_GEEMMOCT_01:
                Close;
                SQL.Clear;
                SQL.Text := ' SELECT /*+rule*/                         '
                    + '      isnull(sum(B.QTY),0) EMG_BACK_QTY   '
                    + '  FROM GEEMMOCT A, GEEMMODT B             '
                    + ' WHERE A.TOUT_DTE     = :I_DTE            '
                    + '  AND  A.RECE_DEPT_CD = :I_DEPT_CD        '
                    + '  AND  A.TOUT_CLS     = B.TOUT_CLS        '
                    + '  AND  A.DEPT_CD      = B.DEPT_CD         '
                    + '  AND  A.YR           = B.YR              '
                    + '  AND  A.SEQ          = B.SEQ             '
                    + '  AND  A.TOUT_CLS     = ''C''             '
                    + '  AND  A.BACK_RSN     = ''4''             '
                    + '  AND  B.ASSET_CLS    = :I_ASSET_CLS      '
                    + '  AND  B.MTR_CD       = :I_MTR_CD         '
                    + '  AND  B.MTR_SUBCD    = :I_MTR_SUBCD      ';

                parameters.ParamByName('I_ASSET_CLS').Value := CDSet_QtyMgt.FieldByName('ASSET_CLS').AsString;
                parameters.ParamByName('I_MTR_CD').Value := CDSet_QtyMgt.FieldByName('MTR_CD').AsString;
                parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_QtyMgt.FieldByName('MTR_SUBCD').AsString;
                parameters.ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
                parameters.ParamByName('I_DEPT_CD').Value := edtUser.Text;
                Open;
            end;
*}
            CDSet_QtyMgt.Edit;
            if CDSet_GetEmgBack.RecordCount > 0 then
                CDSet_QtyMgt.FieldByName('EMG_BACK_QTY').Value := CDSet_GetEmgBack.FieldByName('EMG_BACK_QTY').AsFloat
            else
                CDSet_QtyMgt.FieldByName('EMG_BACK_QTY').Value := 0;

            CDSet_QtyMgt.FieldByName('USE_QTY').Value := UseQty + OutQty; {사용량= N1+정규+DAY+EVE + 불출수량}

               {현재고량을 Client에서 처리 => 현재고량: 조회해온 현재고량-사용량+ 환자반납량}
            CDSet_QtyMgt.FieldByName('CurrStck').Value := CDSet_QtyMgt.FieldByName('BeforeStck').AsFloat
                + CDSet_QtyMgt.FieldByName('EMG_BACK_QTY').Value
                // Modify by 김준열.....비품반납에 따른 계산로직 추가  <2006-09-04>
                + CDSet_QtyMgt.FieldByName('InQty').AsFloat
                - UseQty
                + BackQty
                - OutQty;
               // 전산상의 현재고를 가져오지 않고 현재고:= 원부+ 입고+반납-사용량으로 계산

            CDSet_QtyMgt.FieldByName('StateFlg').Value := '';

               {실재고(=원부-사용량-파손누계+반납량+비품반납), 재고(=입고+실재고)를 Default로 셋팅}
            CDSet_QtyMgt.FieldByName('RealStck').Value := CDSet_QtyMgt.FieldByName('BeforeStck').AsFloat
                //+ CDSet_QtyMgt.FieldByName('InQty').AsFloat
                + CDSet_QtyMgt.FieldByName('EMG_BACK_QTY').Value
                // Modify by 김준열.....비품반납에 따른 계산로직 추가  <2006-09-04>
                - CDSet_QtyMgt.FieldByName('USE_QTY').AsFloat
                - CDSet_QtyMgt.FieldByName('DamageSumQty').AsFloat
                + CDSet_QtyMgt.FieldByName('BACK_QTY').AsFloat;

            CDSet_QtyMgt.FieldByName('Stck').Value := CDSet_QtyMgt.FieldByName('InQty').AsFloat
                + CDSet_QtyMgt.FieldByName('RealStck').AsFloat
                + CDSet_QtyMgt.FieldByName('DamageSumQty').AsFloat;

               //  showmessage(CDSet_QtyMgt.FieldByName('MTR_CD').AsString + ':' +CDSet_QtyMgt.FieldByName('OutQty').AsString);
            CDSet_QtyMgt.Next;
        end;
        StringGridInit; //파손누계량 셋팅
        CDSet_QtyMgt.First;
    finally
        HideWait;
        CDSet_QtyMgt.EnableControls; //2004-08-19
    end;
end;

procedure TGE5207S0.FormShow(Sender: TObject);
begin
    dtp_TDte.Date := Date;
    dtp_Dte.Date := Date;

     //Width := 1012;
     //Height := 630;
    sgd_OCS.Cells[0, 0] := '파손누계량';
    sgd_OCS.Cells[1, 0] := '처음파손량';
    sgd_OCS.Cells[2, 0] := '처음사용량';
    sgd_OCS.Cells[3, 0] := '처음현재고량';
    sgd_OCS.Cells[4, 0] := '처음재고';
    sgd_OCS.Cells[5, 0] := '처음반납량';
end;

procedure TGE5207S0.edtUserExit(Sender: TObject);
begin
    if Trim(edtUser.Text) = '' then
        Exit;
    stxDept.Caption := GetDeptNm(edtUser.Text);
    if (stxDept.Caption = '') then
    begin
        MessageDlg('틀린 부서코드입니다', mtWarning, [mbOk], 0);
        edtUser.SetFocus;
    end;
end;

procedure TGE5207S0.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5207S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    StrDispose(pMsgTitle);
    Action := Cafree;
    GE5207S0 := nil;
end;

procedure TGE5207S0.edtUserKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = Vk_Return then
        stxDept.Caption := GetDeptNm(edtUser.Text);
end;

procedure TGE5207S0.dbgd_QtyMgtKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_Return then
    begin
        if dbgd_QtyMgt.SelectedIndex = 14 then
            dbgd_QtyMgt.SelectedIndex := dbgd_QtyMgt.SelectedIndex + 1;

        PostMessage(dbgd_QtyMgt.Handle, wm_KeyDown, vk_Tab, 0);
        Key := 0;
    end;
end;

procedure TGE5207S0.dtp_DteChange(Sender: TObject);
begin
    dtp_TDte.Date := dtp_Dte.Date;
end;

procedure TGE5207S0.Bbt_QueryClick(Sender: TObject);
var
    DrugCls: string;
begin
    if edtUser.Text = '' then
    begin
        MessageDlg('사용부서를 입력하십시요!!', mtWarning, [mbOk], 0);
        edtUser.SetFocus;
        Exit;
    end;

    ed_Check.Text := '수정';
    pn_Query.Visible := True;
    pn_Search.Visible := False;

    if TBitBtn(Sender).Name = 'Bbt_Query' then
    begin
        ShowWait(1);
        Application.ProcessMessages;
    end;

    with CDSet_QtyMgt do
    begin
        Close;
        SetQtyMgtQuery('QtyMgt'); //CDSet_QtyMgt의 SQL설정
        Memo1.Text := Sql.Text;
        Open;

        HideWait;
        if RecordCount < 1 then
        begin
            MessageDlg('자료가 없습니다.', mtInformation, [mbOk], 0);
            Exit;
        end;
        First;
        btnSave.Enabled := (CDSet_QtyMgt.RecordCount > 0);
        btnPreview.Enabled := (CDSet_QtyMgt.RecordCount > 0);
        btnPrint.Enabled := (CDSet_QtyMgt.RecordCount > 0);
        Bbt_Excel.Enabled := (CDSet_QtyMgt.RecordCount > 0);
    end;
    StringGridInit;
    CDSet_QtyMgt.First;
end;

procedure TGE5207S0.btnSaveClick(Sender: TObject);
var
    rv, nTot, i, k: LongInt;
    ROW_CNT, USE_DEPT_CD, MANA_DEPT_CD, DTE, INS_UPD, ID, USER_DTE, TOUT_CLS_CD, YR: string;
    ASSET_CLS, MTR_CD, MTR_SUBCD, IN_QTY, OUT_QTY, BACK_QTY, BACK_QTY_MINUS, EMG_BACK_QTY, OR_QTY,
        N1, NOR, DAY, EVE, N2, DMG_QTY, SNG_QTY, DMG_SUM_QTY, REAL_STCK, USE_QTY, DMG_SUM_QTY_MINUS,
        USE_QTY_MINUS, BEFORE_QTY, CURR_QTY, STCK, STCK_MINUS, T, Y, D, STATEFLG, ETC: Variant;

    procedure CreateVariant;
    begin
        nTot := (CDSet_QtyMgt.RecordCount - 1);

        ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
        MTR_CD := VarArrayCreate([0, nTot], varOleStr);
        MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
        IN_QTY := VarArrayCreate([0, nTot], varOleStr);
        OUT_QTY := VarArrayCreate([0, nTot], varOleStr);
        BACK_QTY := VarArrayCreate([0, nTot], varOleStr);
        BACK_QTY_MINUS := VarArrayCreate([0, nTot], varOleStr);
        EMG_BACK_QTY := VarArrayCreate([0, nTot], varOleStr);
        OR_QTY := VarArrayCreate([0, nTot], varOleStr);
        N1 := VarArrayCreate([0, nTot], varOleStr);
        NOR := VarArrayCreate([0, nTot], varOleStr);
        DAY := VarArrayCreate([0, nTot], varOleStr);
        EVE := VarArrayCreate([0, nTot], varOleStr);
        N2 := VarArrayCreate([0, nTot], varOleStr);
        DMG_QTY := VarArrayCreate([0, nTot], varOleStr);
        SNG_QTY := VarArrayCreate([0, nTot], varOleStr); //상계..
        DMG_SUM_QTY := VarArrayCreate([0, nTot], varOleStr);
        DMG_SUM_QTY_MINUS := VarArrayCreate([0, nTot], varOleStr);
        REAL_STCK := VarArrayCreate([0, nTot], varOleStr);
        USE_QTY := VarArrayCreate([0, nTot], varOleStr);
        USE_QTY_MINUS := VarArrayCreate([0, nTot], varOleStr);
        BEFORE_QTY := VarArrayCreate([0, nTot], varOleStr);
        CURR_QTY := VarArrayCreate([0, nTot], varOleStr);
        STCK := VarArrayCreate([0, nTot], varOleStr);
        STCK_MINUS := VarArrayCreate([0, nTot], varOleStr);
        T := VarArrayCreate([0, nTot], varOleStr);
        Y := VarArrayCreate([0, nTot], varOleStr);
        D := VarArrayCreate([0, nTot], varOleStr);
        STATEFLG := VarArrayCreate([0, nTot], varOleStr);
        ETC := VarArrayCreate([0, nTot], varOleStr);
    end;
begin
    if edtUser.Text = '' then
    begin
        MessageDlg('사용부서를 입력하십시요!!', mtWarning, [mbOk], 0);
        edtUser.SetFocus;
        Exit;
    end;

    case rg_DrugCls.ItemIndex of
        0: TOUT_CLS_CD := '1';
        1: TOUT_CLS_CD := '2';
    end;

    try
        if (CDSet_QtyMgt.State in [dsEdit, dsInsert]) then
            CDSet_QtyMgt.Post;
        ShowWait(2);
        Application.ProcessMessages;
        CreateVariant;
        i := 0;
        with CDSet_QtyMgt do
        begin
            DisableControls;
            First;
            while not (EOF) do
            begin
                ASSET_CLS[i] := FieldByName('ASSET_CLS').AsString;
                MTR_CD[i] := FieldByName('MTR_CD').AsString;
                MTR_SUBCD[i] := FieldByName('MTR_SUBCD').AsString;
                IN_QTY[i] := FieldByName('InQTY').AsString;
                OUT_QTY[i] := FieldByName('OutQTY').AsString;
                if (FieldByName('BACK_QTY').AsFloat - StrToFloat(sgd_OCS.Cells[5, i + 1])) = 0 then
                begin
                    BACK_QTY[i] := FieldByName('BACK_QTY').AsString;
                    BACK_QTY_MINUS[i] := '0';
                end
                else
                begin
                    BACK_QTY_MINUS[i] := FloatToStr(FieldByName('BACK_QTY').AsFloat
                        - StrToFloat(sgd_OCS.Cells[5, i + 1]));
                    BACK_QTY[i] := FloatToStr(StrToFloat(sgd_OCS.Cells[5, i + 1]) +
                        StrToFloat(BACK_QTY_MINUS[i]));
                end;
                EMG_BACK_QTY[i] := FieldByName('EMG_BACK_QTY').AsString;
                OR_QTY[i] := FieldByName('OR_QTY').AsString;
                N1[i] := FieldByName('N1').AsString;
                NOR[i] := FieldByName('NOR').AsString;
                DAY[i] := FieldByName('DAY').AsString;
                EVE[i] := FieldByName('EVE').AsString;
                N2[i] := FieldByName('N2').AsString;
                DMG_QTY[i] := FieldByName('DamageQty').AsString;
                SNG_QTY[i] := FieldByName('SngStck').AsString;
                if (FieldByName('DamageSumQty').AsFloat
                    - StrToFloat(sgd_OCS.Cells[0, i + 1])) = 0 then
                begin
                    DMG_SUM_QTY[i] := FieldByName('DamageSumQty').AsString;
                    DMG_SUM_QTY_MINUS[i] := '0';
                end
                else
                begin
                    DMG_SUM_QTY_MINUS[i] := FloatToStr(FieldByName('DamageSumQty').AsFloat -
                        StrToFloat(sgd_OCS.Cells[0, i + 1]));
                    DMG_SUM_QTY[i] := FloatToStr(StrToFloat(sgd_OCS.Cells[0, i + 1]) +
                        StrToFloat(DMG_SUM_QTY_MINUS[i]));
                end;
                REAL_STCK[i] := FieldByName('RealStck').AsString;
                if (FieldByName('USE_QTY').AsFloat - StrToFloat(sgd_OCS.Cells[2, i + 1])) = 0 then
                begin
                    USE_QTY[i] := FieldByName('USE_QTY').AsString;
                    USE_QTY_MINUS[i] := '0';
                end
                else
                begin // 변경된 사용량
                    USE_QTY_MINUS[i] := FloatToStr(FieldByName('USE_QTY').AsFloat - StrToFloat(sgd_OCS.Cells[2, i + 1]));
                    USE_QTY[i] := FloatToStr(StrToFloat(sgd_OCS.Cells[2, i + 1]) + StrToFloat(USE_QTY_MINUS[i]));
                end;
                BEFORE_QTY[i] := FieldByName('BeforeStck').AsString;
                CURR_QTY[i] := FieldByName('CurrStck').AsString;
                if (FieldByName('Stck').AsFloat - StrToFloat(sgd_OCS.Cells[4, i + 1])) = 0 then
                begin
                    STCK[i] := FieldByName('Stck').AsString;
                    STCK_MINUS[i] := '0';
                end
                else
                begin
                    STCK_MINUS[i] := FloatToStr(FieldByName('Stck').AsFloat - StrToFloat(sgd_OCS.Cells[4, i + 1]));
                    STCK[i] := FloatToStr(StrToFloat(sgd_OCS.Cells[4, i + 1]) + StrToFloat(STCK_MINUS[i]));
                end;
                T[i] := FieldByName('T').AsString;
                Y[i] := FieldByName('Y').AsString;
                D[i] := FieldByName('D').AsString;
                STATEFLG[i] := FieldByName('StateFlg').AsString;
                ETC[i] := FieldByName('ETC').AsString; {단순히 누락여부 체크용, parameter는 아님}
                if ETC[i] = '' then
                begin
                    HideWait;
                    MessageDlg('비고란(T/Y/D)이 누락되었습니다.', mtWarning, [mbOk], 0);
                    EnableControls;
                    Exit;
                end;
                Inc(i);
                Next;
            end;
            EnableControls;
        end;

        if (i <= 0) then
        begin
            HideWait;
            MessageDlg('선택된 자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
        end;

        YR := Copy(FormatDateTime('YYYY-MM-DD', dtp_TDte.Date), 1, 4);
        ROW_CNT := IntToStr(CDSet_QtyMgt.RecordCount);
        USE_DEPT_CD := edtUser.Text;
        MANA_DEPT_CD := gsPHM;
        DTE := FormatDateTime('YYYY-MM-DD', dtp_TDte.Date);
        ID := s_UserId;
        USER_DTE := FormatDateTime('yyyy-mm-dd', Date);
        if ed_Check.Text = '생성' then
            INS_UPD := 'I'
        else
            INS_UPD := 'U';

        rv := ge2_t_03_022(ROW_CNT
            , USE_DEPT_CD
            , MANA_DEPT_CD
            , DTE
            , INS_UPD
            , ID
            , USER_DTE
            , ASSET_CLS
            , MTR_CD
            , MTR_SUBCD
            , IN_QTY
            , OUT_QTY
            , BACK_QTY
            , BACK_QTY_MINUS
            , EMG_BACK_QTY
            , OR_QTY
            , N1
            , NOR
            , DAY
            , EVE
            , N2
            , DMG_QTY
            , DMG_SUM_QTY
            , DMG_SUM_QTY_MINUS
            , REAL_STCK
            , USE_QTY
            , USE_QTY_MINUS
            , BEFORE_QTY
            , CURR_QTY
            , SNG_QTY
            , STCK
            , STCK_MINUS
            , T
            , Y
            , D
            , STATEFLG
            , TOUT_CLS_CD
            , YR);

        if (rv <= 0) then
            Exit;
    // 재고재계산 로직을 이곳에 붙인다...
    // 2006-07-27
        for k := 0 to StrToInt(ROW_CNT) - 1 do
        begin
            if (Trim(MTR_CD[k]) <> '') and (Trim(STATEFLG[k]) <> '') then
            begin
                nTot := SetStock_GEUSLTDT(MTR_CD[k], DTE, USE_DEPT_CD);
                if (nTot <= 0) then
                begin
                    ShowMessage('실패');
                    Abort;
                end;
            end;
        end;
        HideWait;


        MessageBox(Self.Handle, '변경사항을 저장 완료했습니다.', pMsgTitle,
            MB_ICONINFORMATION);
        Bbt_QueryClick(btnSave);
    finally
        CDSet_QtyMgt.EnableControls;
    end;
end;

procedure TGE5207S0.dbgd_QtyMgtColExit(Sender: TObject);
var
    D, Y, T: Real;
    j: Integer;
begin
    if CDSet_QtyMgt.State in [DsEdit, DsInsert] then
    begin
        j := dbgd_QtyMgt.SelectedIndex;
        if (j = 15) or (j = 22) then
            Exit; //   Flg <= 별다른 용도 없음 .. 지우지 말것.

        if Trim(dbgd_QtyMgt.Fields[j].Text) = '' then
        begin
            MessageDlg('수량을 입력하세요.!!', mtWarning, [mbOK], 0);
            SendMessage(dbgd_QtyMgt.handle, WM_KEYDOWN, VK_Right, 1);
            PostMessage(dbgd_QtyMgt.Handle, WM_KeyDown, Vk_Left, 0);
            Exit;
        end;
        if Trim(CDSet_QtyMgt.FieldByName('StateFlg').Value) = '' then
            Exit;
        if dbgd_QtyMgt.Columns.Items[dbgd_QtyMgt.SelectedIndex].ReadOnly then
            Exit;
        if not (CDSet_QtyMgt.State in [dsInsert, dsEdit]) then
            CDSet_QtyMgt.Edit;

        with CDSet_QtyMgt do
        begin
            case dbgd_QtyMgt.SelectedIndex of
                3..14:
                    begin {반납, 입고, 파손, 실재고}
                              {사용량 = 불출 + OR + 응급 + 정규 + 추가 + 외래 + 상계}
                        FieldByName('USE_QTY').AsFloat :=
                            FieldByName('OutQty').AsFloat {불출}
                            + FieldByName('OR_QTY').AsFloat {OR}
                            + FieldByName('N1').AsFloat {응급}
                            + FieldByName('NOR').AsFloat {정규}
                            + FieldByName('DAY').AsFloat {추가}
                            + FieldByName('N2').AsFloat {외래}
                            + FieldByName('SngStck').AsFloat; {상계}

                              {파손누계 = 전일 누계 + 파손 - 상계}
                        FieldByName('DamageSumQty').AsFloat := (FieldByName('DamageQty').AsFloat -
                            StrToFloatDef(sgd_OCS.Cells[1, RecNo], 0)
                            - FieldByName('SngStck').AsFloat) {DamageQty - 처음파손량:= 변경된 파손량}
                            + StrToFloatDef(sgd_OCS.Cells[0, RecNo], 0);
                              (*
                                                               {재고 = 입고량+반납량+파손량+실재고.(<= 입고량은 이미 현재고에 반영된 상태)}
                                                               {현품 = 재고 := 원부 + 반납 + 비품 + 입고 - 사용량}
                                                            FieldByName('Stck').AsFloat := FieldByName('InQty').AsFloat {InQty}
                                                                 + FieldByName('DamageSumQty').Value {DamageSumQty}
                                                                 - FieldByName('SngStck').Value {상계}
                                                                 + FieldByName('RealStck').Value; {RealStck}

                                                               {현재고량을 Client에서 처리 => 현재고량: 처음 현재고량-변경된 사용량}
                                                               {현품 = 재고 := 원부 + 반납 + 비품 + 입고 - 사용량}
                                                            FieldByName('CurrStck').AsFloat := StrToFloat(sgd_OCS.Cells[3, RecNo])
                                                                 - (FieldByName('USE_QTY').AsFloat
                                                                 - StrToFloatDef(sgd_OCS.Cells[2, RecNo], 0)) {사용량 증감}
                                                                 + (FieldByName('BACK_QTY').AsFloat
                                                                 - StrToFloatDef(sgd_OCS.Cells[5, RecNo], 0)) {반납량 증감}
                                                                 - FieldByName('SngStck').asFloat {상계}
                                                                 - FieldByName('OutQty').asFloat;

                                                           FieldByName('RealStck').Value := FieldByName('BeforeStck').AsFloat
                                                                                          - FieldByName('USE_QTY').AsFloat
                                                                                          - FieldByName('DamageSumQty').AsFloat
                                                                                          + FieldByName('BACK_QTY').AsFloat;
                              *)
                        FieldByName('CurrStck').AsFloat := FieldByName('BeforeStck').AsFloat
                            + FieldByName('BACK_QTY').AsFloat
                            + FieldByName('EMG_BACK_QTY').AsFloat
                            + FieldByName('InQty').AsFloat
                            - FieldByName('USE_QTY').AsFloat;

                              //FieldByName('Stck').AsFloat := FieldByName('CurrStck').AsFloat;
                              //Stck = 입고 + 실재고
                        FieldByName('Stck').Value := FieldByName('InQty').AsFloat + FieldByName('RealStck').AsFloat
                            + FieldByName('DamageSumQty').AsFloat;

                              //현재고량에 그 날의 불출량을 빼줌 (By Bae, Byung Heon, On June 21st, 2000)
                              {D = (재고 - 전날T)-현품}
                        Y := 0;
                        D := 0;
                        T := 0;
                        Y := GetBeforeT; {전날 T}
                        D := StrToFloat(FormatFloat('##0.##', ((CDSet_QtyMgt.FieldByName('Stck').AsFloat) - Y -
                            CDSet_QtyMgt.FieldByName('CurrStck').AsFloat)));
                              //D := StrToFloat(FormatFloat('##0.##', ((FieldByName('Stck').AsFloat) - GetBeforeT -
                              //                                        FieldByName('CurrStck').AsFloat)));
                              //Y := GetBeforeT; {전날 T}
                        T := D + Y;
                        FieldByName('ETC').Value := FloatToStr(T) + '/' + FloatToStr(Y) + '/' + FloatToStr(D);

                        FieldByName('D').Value := D;
                        FieldByName('Y').Value := Y;
                        FieldByName('T').Value := T;

                        FieldByName('TYD').AsString := FormatFloat('#,##0.##', FieldByName('T').AsFloat) + '/'
                            + FormatFloat('#,##0.##', FieldByName('Y').AsFloat) + '/'
                            + FormatFloat('#,##0.##', FieldByName('D').AsFloat);

                    end;
                    (*
                                        6..11:
                                             begin
                                                     {사용량 = OR_QTY + N1 + 정규 + Day + Eve + N2}
                                                     {사용량 = 불출 + OR + 응급 + 정규 + 추가 + 외래 + 상계}
                                                  FieldByName('USE_QTY').AsFloat := FieldByName('OR_QTY').AsFloat {OR_QTY}
                                                       + FieldByName('N1').AsFloat {N1}
                                                       + FieldByName('NOR').AsFloat {NOR}
                                                       + FieldByName('DAY').AsFloat {DAY}
                                                       + FieldByName('EVE').AsFloat {EVE}
                                                       + FieldByName('N2').AsFloat; {N2}

                                                  {현품 = 재고 := 원부 + 반납 + 비품 + 입고 - 사용량}
                                                  FieldByName('CurrStck').AsFloat
                                                       := StrToFloat(sgd_OCS.Cells[3, RecNo])
                                                       - (FieldByName('USE_QTY').AsFloat - StrToFloatDef(sgd_OCS.Cells[2, RecNo], 0))
                                                       + (FieldByName('BACK_QTY').AsFloat - StrToFloatDef(sgd_OCS.Cells[5, RecNo], 0)) {반납량 증감}
                                                       - FieldByName('OutQty').asFloat;
                                                     //현재고량에 그 날의 불출량을 빼줌 By Bae, byung Heon, On June 21st, 2000

                                                  {D = (재고 - 전날T)-현품}
                                                  D := StrToFloat(FormatFloat('##0.##',
                                                       ((FieldByName('Stck').AsFloat) -
                                                       GetBeforeT -
                                                       FieldByName('CurrStck').AsFloat)));
                                                  Y := GetBeforeT; {전날 T}
                                                  T := D + Y;
                                                  FieldByName('ETC').Value
                                                       := FloatToStr(T) + '/' + FloatToStr(Y) + '/' + FloatToStr(D);
                                                  FieldByName('D').AsFloat := D;
                                                  FieldByName('Y').AsFloat := Y;
                                                  FieldByName('T').AsFloat := T;
                                             end;
                    *)
            end;
            Post;
        end; {with end}
    end;
end;

procedure TGE5207S0.dtp_TDteChange(Sender: TObject);
begin
    dtp_Dte.Date := dtp_TDte.Date;
end;

procedure TGE5207S0.btnPreviewClick(Sender: TObject);
begin
    if not (CDSet_QtyMgt.Active) then
    begin
        MessageDlg('조회를 먼저 하십시요', mtWarning, [mbOk], 0);
        Exit;
    end;
    if CDSet_QtyMgt.RecordCount < 1 then
    begin
        MessageDlg('출력할 자료가 없습니다.', mtInformation, [mbOk], 0);
        Exit;
    end;

     //2001-08-13모두 A4로 출력하게 함..
    GE5207R2 := TGE5207R2.Create(Application);
    with GE5207R2 do
    begin
        GE5207R2.CDSet_QtyMgt.Clone(GE5207S0.CDSet_QtyMgt);
          //    GE5207R2.CDSet_QtyMgt.IndexFieldNames:='DRUG_MGT_CLS;DRUG_CLS;MTR_NM_ENG2';
        case rg_DrugCls.ItemIndex of
            0:
                begin
                    QRLabel1.Caption := '통계약품(주사) 일일 집계표';
                    QRLabel2.Caption := '통계약품(주사) 일일 집계표';
                end;
            1:
                begin
                    QRLabel1.Caption := '통계약품(산제) 일일 집계표';
                    QRLabel2.Caption := '통계약품(산제) 일일 집계표';
                end;
        end;
        if TBitBtn(Sender).Name = 'btnPreview' then
            QuickRep1.PreviewModal
        else
            QuickRep1.Print;
        Close;
    end;

     {2001-08-13  과별로 A4와 132컬럼용으로 출력바꾸는거 삭제 -> 모두 A4로 변경
       if edtUser.Text = 'PHMK' then begin // 약물동력학계는 A4 출력
         GE5207R2 := TGE5207R2.Create(Application);
         with GE5207R2 do begin
           GE5207R2.CDSet_QtyMgt.CloneCursor(GE5207S0.CDSet_QtyMgt, True);
           GE5207R2.CDSet_QtyMgt.IndexFieldNames:='DRUG_MGT_CLS;DRUG_CLS;MTR_NM_ENG2';
           case rg_DrugCls.ItemIndex of
             0 : begin
               QRLabel1.Caption := '통계약품(주사) 일일 집계표';
               QRLabel2.Caption := '통계약품(주사) 일일 집계표';
             end;
             1 : begin
               QRLabel1.Caption := '통계약품(산제) 일일 집계표';
               QRLabel2.Caption := '통계약품(산제) 일일 집계표';
             end;
           end;
           if TBitBtn(Sender).Name = 'btnPreview' then QuickRep1.PreviewModal
                                                  else QuickRep1.Print;
           Close;
         end;
       end
       else begin
         GE5207R1 := TGE5207R1.Create(Application);
         with GE5207R1 do begin
           GE5207R1.CDSet_QtyMgt.CloneCursor(GE5207S0.CDSet_QtyMgt, True);
           GE5207R1.CDSet_QtyMgt.IndexFieldNames:='DRUG_MGT_CLS;DRUG_CLS;MTR_NM_ENG2';
           case rg_DrugCls.ItemIndex of
             0 : begin
               QRLabel1.Caption := '통계약품(주사) 일일 집계표';
               QRLabel2.Caption := '통계약품(주사) 일일 집계표';
             end;
             1 : begin
               QRLabel1.Caption := '통계약품(산제) 일일 집계표';
               QRLabel2.Caption := '통계약품(산제) 일일 집계표';
             end;
           end;
           if TBitBtn(Sender).Name = 'btnPreview' then QuickRep1.PreviewModal
                                                  else QuickRep1.Print;
           Close;
         end;
       end;  }
end;

procedure TGE5207S0.SpeedButton1Click(Sender: TObject);
var
    D, Y, T: Real;
begin
    try
        Screen.Cursor := crHourGlass;
        CDSet_QtyMgt.DisableControls;
        if not (CDSet_QtyMgt.Active) then
        begin
            MessageDlg('조회버튼을 먼저 누르십시요.', mtWarning, [mbOk], 0);
            Exit;
        end;
        with CDSet_QtyMgt do
        begin
            First;
            while not (EOF) do
            begin
                Y := 0;
                D := 0;
                T := 0;
                    {D = (재고 - 전날T)-현품}
                Y := GetBeforeT; {전날 T}
                D := StrToFloat(FormatFloat('##0.##', ((FieldByName('Stck').Value) - Y - FieldByName('CurrStck').Value)));
                T := D + Y;
                    //D := StrToFloat(FormatFloat('##0.##', ((FieldByName('Stck').Value) - GetBeforeT - FieldByName('CurrStck').Value)));
                    //      D := (FieldByName('Stck').AsFloat) - GetBeforeT - FieldByName('CurrStck').AsFloat;
                    //Y := GetBeforeT; {전날 T}
                    //T := D + Y;
                Edit;
                FieldByName('ETC').Value := FloatToStr(T) + '/' + FloatToStr(Y) + '/' + FloatToStr(D);
                FieldByName('D').Value := D;
                FieldByName('Y').Value := Y;
                FieldByName('T').Value := T;
                FieldByName('TYD').AsString := FormatFloat('#,##0.##', FieldByName('T').AsFloat) + '/'
                    + FormatFloat('#,##0.##', FieldByName('Y').AsFloat) + '/'
                    + FormatFloat('#,##0.##', FieldByName('D').AsFloat);
                Post;
                Next;
            end;
        end;
        CDSet_QtyMgt.First;
    finally
        Screen.Cursor := crDefault;
        CDSet_QtyMgt.EnableControls;
    end;
end;

procedure TGE5207S0.Bbt_ExcelClick(Sender: TObject);
var
    lsTitle: string;
begin
    case rg_DrugCls.ItemIndex of
        0: lsTitle := '일일(주사) 집계표' + FormatDateTime('YYYY-MM-DD', dtp_TDte.Date);
        1: lsTitle := '일일(산제) 집계표' + FormatDateTime('YYYY-MM-DD', dtp_TDte.Date);
    end;

    ShowWait(12);
    Application.ProcessMessages;
    AddTitle(CDSet_QtyMgt);
    PutData(CDSet_QtyMgt, lsTitle);
    if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
    begin
        ShellExecute(handle, PChar('OPEN'), PChar(lsTitle + '.xls'), '', '', SW_SHOW);
    end;
    HideWait;
end;

procedure TGE5207S0.CDSet_QtyMgtAfterEdit(DataSet: TDataSet);
begin
    with DataSet do
    begin
        if Trim(FieldByName('StateFlg').Value) = '' then
            FieldByName('StateFlg').Value := 'E';
    end;
end;

procedure TGE5207S0.CDSet_QtyMgtAfterOpen(DataSet: TDataSet);
begin
    sbt_MtrCnt.Caption := IntToStr(CDSet_QtyMgt.RecordCount);
end;

procedure TGE5207S0.CDSet_QtyMgtCalcFields(DataSet: TDataSet);
begin
    with DataSet do
    begin
        FieldByName('TYD').AsString := FormatFloat('#,##0.##', FieldByName('T').AsFloat) + '/'
            + FormatFloat('#,##0.##', FieldByName('Y').AsFloat) + '/'
            + FormatFloat('#,##0.##', FieldByName('D').AsFloat);
    end;
end;

procedure TGE5207S0.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = VK_F12 then
    begin
        if Memo1.Visible = False then
            Memo1.Visible := True
        else
            Memo1.Visible := False;
    end;
end;

end.

