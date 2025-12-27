unit GE4403T0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
    DBCtrls, StdCtrls, Buttons, Grids, DBGrids,
    ComCtrls, ExtCtrls, Dialogs, ADODB, ShellAPI;

type
    TGE4403S0 = class(TForm)
        pgControl: TPageControl;
        TabSheet1: TTabSheet;
        TabSheet2: TTabSheet;
        DBGrid1: TDBGrid;
        Panel1: TPanel;
        DBGrid2: TDBGrid;
        Panel2: TPanel;
        TabSheet3: TTabSheet;
        Panel3: TPanel;
        dtpFrom: TDateTimePicker;
        dtpTo: TDateTimePicker;
        Label10: TLabel;
        Label8: TLabel;
        Label3: TLabel;
        Label1: TLabel;
        Label12: TLabel;
        DTP: TDateTimePicker;
        stcTotal: TStaticText;
        Label4: TLabel;
        Label2: TLabel;
        BitBtn1: TBitBtn;
        Label7: TLabel;
        bbt_Query3: TBitBtn;
        DSItem: TDataSource;
        DSSafe: TDataSource;
        DSSub: TDataSource;
        DSDate: TDataSource;
        stxDept: TStaticText;
        Splitter1: TSplitter;
        Panel5: TPanel;
        DBGrid4: TDBGrid;
        Panel4: TPanel;
        Label9: TLabel;
        stcBefore: TStaticText;
        DBGrid3: TDBGrid;
        Panel6: TPanel;
        Label13: TLabel;
        Label14: TLabel;
        Label15: TLabel;
        stcIn: TStaticText;
        stcOut: TStaticText;
        stcCurr: TStaticText;
        edtDept: TEdit;
        DS2: TDataSource;
        Label5: TLabel;
        Edit1: TEdit;
        SpeedButton1: TSpeedButton;
        Label6: TLabel;
        stcbeforekemak: TStaticText;
        stx_Total: TStaticText;
        Label16: TLabel;
        CDSetItem: TADOQuery;
        CDSetSafe: TADOQuery;
        CDSetDate: TADOQuery;
        CDSetSub: TADOQuery;
        CDSet2: TADOQuery;
        CDSet3: TADOQuery;
        CDSetSubDTE: TStringField;
        CDSetSubDEPT_CD: TStringField;
        CDSetSubSUB_DOC_NO: TStringField;
        CDSetSubAVE_PRC: TBCDField;
        CDSetSubI_QTY: TBCDField;
        CDSetSubPUTIN_MONY: TBCDField;
        CDSetSubO_QTY: TBCDField;
        CDSetSubTOUT_MONY: TBCDField;
        CDSetSubT_QTY: TBCDField;
        CDSetSubT_MONY: TBCDField;
        CDSetSafeA_MTR_CD: TStringField;
        CDSetSafeA_MTR_SUBCD: TStringField;
        CDSetSafeA_CURR_STCK_QTY: TBCDField;
        CDSetSafeA_MON_AVR_USE: TBCDField;
        CDSetSafeA_PROT_STCK: TBCDField;
        CDSetSafeA_SOME_STCK: TBCDField;
        CDSetSafeB_ACCT_CD: TStringField;
        CDSetSafeB_MTR_NM_KOR: TStringField;
        CDSetSafeB_MTR_NM_ENG2: TStringField;
        CDSetSafeB_SZ: TStringField;
        CDSetSafeB_UNT: TStringField;
        CDSetSafeVENDOR_CD: TStringField;
        CDSetSafeVENDOR_NM: TStringField;
        Label17: TLabel;
        cboAcct: TComboBox;
        stxAcct: TStaticText;
        chkOption: TCheckBox;
        pn_print: TPanel;
        RG_PFC: TRadioGroup;
        bbt_Preview: TBitBtn;
        bbt_Print: TBitBtn;
        Bbt_Excel2: TBitBtn;
        CDSetDateASSET_CLS: TStringField;
        CDSetDateMTR_CD: TStringField;
        CDSetDateMTR_SUBCD: TStringField;
        CDSetDateMTR_NM_ENG2: TStringField;
        CDSetDateMTR_NM_KOR: TStringField;
        CDSetDateSZ: TStringField;
        CDSetDateUNT: TStringField;
        CDSetDateACCT_CD: TStringField;
        CDSetDateGMTR_CD: TStringField;
        CDSetItemACCT_CD: TStringField;
        CDSetItemACCT_NM: TStringField;
        CDSetItemASSET_CLS: TStringField;
        CDSetItemMTR_CD: TStringField;
        CDSetItemMTR_SUBCD: TStringField;
        CDSetItemMTR_NM_KOR: TStringField;
        CDSetItemMTR_NM_ENG2: TStringField;
        CDSetItemSZ: TStringField;
        CDSetItemUNT: TStringField;
        CDSetItemMON_AVR_USE: TBCDField;
        CDSetItemSOME_STCK: TBCDField;
        CDSetItemPROT_STCK: TBCDField;
        CDSetItemCURR_STCK_QTY: TBCDField;
        CDSetItemAVE_PRC: TBCDField;
        CDSetItemMONY: TBCDField;
        CDSetItemMGT_CLS: TStringField;
        rg_Nm: TRadioGroup;
        bbt_Exit3: TBitBtn;
        Memo2: TMemo;
        Memo1: TMemo;
        procedure bbt_ExitClick(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure FormCreate(Sender: TObject);
        procedure pgControlChange(Sender: TObject);
        procedure bbt_Query3Click(Sender: TObject);
        procedure cboAcctClick(Sender: TObject);
        procedure DSDateDataChange(Sender: TObject; Field: TField);
        procedure edtDeptKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
        procedure cboAcctKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
        procedure Edit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
        procedure SpeedButton1Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure BitBtn1Click(Sender: TObject);
        procedure CDSetItemAfterOpen(DataSet: TDataSet);
        procedure CDSet3AfterOpen(DataSet: TDataSet);
        procedure edtDeptExit(Sender: TObject);
        procedure CDSetSubAfterClose(DataSet: TDataSet);
        procedure CDSet3AfterClose(DataSet: TDataSet);
        procedure bbt_PreviewClick(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4403S0: TGE4403S0;
  BEFOREQTY, TQTY, TMONY: DOUBLE;

implementation

uses MonAveUseT0, GEFunc, DBT0, DBT1, GE4403B0, GEWait, GE4504B0, GE4503B0,
  GE4503B1;
//   DModule3;

{$R *.DFM}

procedure TGE4403S0.FormCreate(Sender: TObject);
begin
  DTP.Date          := Date;
  dtpFrom.Date      := Date;
  dtpTo.Date        := Date;
  edtDept.Text      := s_DeptCd;
  stxDept.Caption   := GetDeptNm(edtDept.Text);
end;

procedure TGE4403S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GE4403S0 := nil;
  Action := caFree;
end;

procedure TGE4403S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE4403S0.pgControlChange(Sender: TObject);
begin
  case pgControl.ActivePage.TabIndex of
    0: begin
      RG_PFC.Visible  := False;
      rg_Nm.Visible   := False;
      cboAcct.Visible := True;
      stxAcct.Visible := True;
    end;

    1: begin
      rg_Nm.Visible   := True;
      cboAcct.Visible := True;
      stxAcct.Visible := True;
    end;

    2: begin
      RG_PFC.Visible  := True;
      rg_Nm.Visible   := False;
      cboAcct.Visible := False;
      stxAcct.Visible := False;
    end;
  end; { case end }
end;

procedure TGE4403S0.bbt_Query3Click(Sender: TObject);
begin
  if pgControl.ActivePage.TabIndex <> 2 then begin
    if (edtDept.text = '') then begin
      MessageBox(Self.Handle, '부서를 입력하세요.', '물품재고현황조회', mb_IconInformation);
      exit;
    end;
  end;

  ShowWait(1);
  Application.ProcessMessages;

  case pgControl.ActivePage.TabIndex of
    0: begin //재고현황
      CDSetItem.Active := False;
      CDSetItem.SQL.Clear;
      CDSetItem.SQL.Text := CDSetItem.SQL.Text
                    + #13#10 + '  SELECT P.ACCT_CD                 ACCT_CD,                                                  '
                    + #13#10 + '         Y.ACCT_NM                 ACCT_NM,                                                  '
                    + #13#10 + '         P.ASSET_CLS               ASSET_CLS,                                                '
                    + #13#10 + '         P.MTR_CD                  MTR_CD,                                                   '
                    + #13#10 + '         P.MTR_SUBCD               MTR_SUBCD,                                                '
                    + #13#10 + '         P.MTR_NM_KOR              MTR_NM_KOR,                                               '
                    + #13#10 + '         P.MTR_NM_ENG2             MTR_NM_ENG2,                                              '
                    + #13#10 + '         P.SZ                      SZ,                                                       '
                    + #13#10 + '         P.UNT                     UNT,                                                      '
                    + #13#10 + '         isnull(Q.MON_AVR_USE, 0)  MON_AVR_USE,                                              '
                    + #13#10 + '         isnull(Q.SOME_STCK, 0)    SOME_STCK,                                                '
                    + #13#10 + '         isnull(Q.PROT_STCK,0)     PROT_STCK,                                                '
                    + #13#10 + '         isnull(Q.B_M_STCK_QTY, 0) CURR_STCK_QTY,                                            '
                    + #13#10 + '         isnull(Q.AVE_PRC, P.LST_PRC)    AVE_PRC,                                            '
                    + #13#10 + '         isnull(Q.QTY_MONY, 0)     MONY,                                                     '
                    + #13#10 + '         P.MGT_CLS                 MGT_CLS                                                   '
                    + #13#10 + '  FROM   GEMTCDIT P,                                                                         '
                    + #13#10 + '        (SELECT                                                                              '
                    + #13#10 + '               B.ASSET_CLS     ASSET_CLS,                                                    '
                    + #13#10 + '               B.MTR_CD        MTR_CD,                                                       '
                    + #13#10 + '               B.MTR_SUBCD     MTR_SUBCD,                                                    '
                    + #13#10 + '               ( SELECT AVE_PRC                                                              '
                    + #13#10 + '                 FROM GEMAVPRT                                                               '
                    + #13#10 + '                 WHERE   ASSET_CLS = B.ASSET_CLS                                             '
                    + #13#10 + '                     AND MTR_CD = B.MTR_CD                                                   '
                    + #13#10 + '                     AND MTR_SUBCD = B.MTR_SUBCD                                             '
                    + #13#10 + '                     AND OCC_DTE <= ''' + FormatDateTime('YYYY-MM-DD', DTP.Date) + '''            '
                    + #13#10 + '                 GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                                       '
                    + #13#10 + '                 HAVING OCC_DTE = MAX(OCC_DTE))  AVE_PRC,                                    '
                    + #13#10 + '              (  SELECT B_M_STCK_QTY                                                         '
                    + #13#10 + '                 FROM GEMTSTDT                                                               '
                    + #13#10 + '                 WHERE   ASSET_CLS = B.ASSET_CLS                                             '
                    + #13#10 + '                     AND MTR_CD = B.MTR_CD                                                   '
                    + #13#10 + '                     AND MTR_SUBCD = B.MTR_SUBCD                                             '
                    + #13#10 + '                     AND DTE <=  ''' + FormatDateTime('YYYY-MM-DD', DTP.Date) + '''               '
                    + #13#10 + '                 GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                                       '
                    + #13#10 + '                 HAVING DTE = MAX(DTE) ) B_M_STCK_QTY,                                       '
                    + #13#10 + '              (  SELECT B_M_STCK_MONY                                                        '
                    + #13#10 + '                 FROM GEMTSTDT                                                               '
                    + #13#10 + '                 WHERE   ASSET_CLS = B.ASSET_CLS                                             '
                    + #13#10 + '                     AND MTR_CD = B.MTR_CD                                                   '
                    + #13#10 + '                     AND MTR_SUBCD = B.MTR_SUBCD                                             '
                    + #13#10 + '                     AND DTE <= ''' + FormatDateTime('YYYY-MM-DD', DTP.Date) + '''                '
                    + #13#10 + '                 GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD                                       '
                    + #13#10 + '                 HAVING DTE = MAX(DTE) ) QTY_MONY,                                           '
                    + #13#10 + '               D.MON_AVR_USE   MON_AVR_USE,                                                  '
                    + #13#10 + '               D.PROT_STCK     PROT_STCK,                                                    '
                    + #13#10 + '               D.SOME_STCK     SOME_STCK                                                     '
                    + #13#10 + '          FROM GEMTINIT B, GEMDPSRT D                                                        '
                    + #13#10 + '         WHERE B.ASSET_CLS  = D.ASSET_CLS                                                    '
                    + #13#10 + '           AND B.MTR_CD     = D.MTR_CD                                                       '
                    + #13#10 + '           AND B.MTR_SUBCD  = D.MTR_SUBCD                                                    '
                    + #13#10 + '           AND B.MGT_DEPT   = ''' + edtDept.Text + '''                                           '
                    + #13#10 + '           AND B.INIT_YM    = substring(''' + FormatDateTime('YYYY-MM-DD', DTP.Date) + ''',1,7)  '
                    + #13#10 + '        ) Q,                                                                                 '
                    + #13#10 + '        GCCACCTT Y                                                                           '
                    + #13#10 + '  WHERE P.ASSET_CLS  = Q.ASSET_CLS                                                           '
                    + #13#10 + '    AND P.MTR_CD     = Q.MTR_CD                                                              '
                    + #13#10 + '    AND P.MTR_SUBCD  = Q.MTR_SUBCD                                                           '
                    + #13#10 + '    AND P.ACCT_CD   *= Y.ACCT_CD                                                             '
                    + #13#10 + '    AND P.MTR_CD  BETWEEN isnull(rtrim('''' ) , P.MTR_CD)                                    '
                    + #13#10 + '                      AND isnull(rtrim('''' ) , P.MTR_CD)                                    '
                    + #13#10 + '    AND P.ACCT_CD BETWEEN isnull(rtrim(''' + cboAcct.Text + '''), P.ACCT_CD)                     '
                    + #13#10 + '                      AND isnull(rtrim(''' + cboAcct.Text + '''), P.ACCT_CD)                     ';
                if not chkOption.Checked then
                    CDSetItem.SQL.Text := CDSetItem.SQL.Text
                        + #13#10 + '    AND Q.B_M_STCK_QTY <> 0               ';
                CDSetItem.SQL.Text := CDSetItem.SQL.Text
                    + #13#10 + ' ORDER BY  ASSET_CLS, MTR_CD, MTR_SUBCD   ';

                Memo2.Text := CDSetItem.SQL.Text;
                CDSetItem.Active := True;
            end;
    1: begin //안전재고량 이하 품목
                CDSetSafe.Active := False;
                CDSetSafe.SQL.Clear;
                CDSetSafe.SQL.Text := ' SELECT  A.MTR_CD         A_MTR_CD        ,                      '
                    + #13#10 + '         A.MTR_SUBCD      A_MTR_SUBCD     ,                      '
                    + #13#10 + '         C.B_M_STCK_QTY   A_CURR_STCK_QTY ,                      '
                    + #13#10 + '         A.MON_AVR_USE    A_MON_AVR_USE   ,                      '
                    + #13#10 + '         A.PROT_STCK      A_PROT_STCK     ,                      '
                    + #13#10 + '         A.SOME_STCK      A_SOME_STCK     ,                      '
                    + #13#10 + '         B.ACCT_CD        B_ACCT_CD       ,                      '
                    + #13#10 + '         B.MTR_NM_KOR     B_MTR_NM_KOR    ,                      '
                    + #13#10 + '         B.MTR_NM_ENG2    B_MTR_NM_ENG2   ,                      '
                    + #13#10 + '         B.SZ             B_SZ            ,                      '
                    + #13#10 + '         B.UNT            B_UNT           ,                      '
                    + #13#10 + '         B.VENDOR_CD      VENDOR_CD       ,                      '
                    + #13#10 + '         D.VENDOR_NM      VENDOR_NM                              '
                    + #13#10 + ' FROM    GEMDPSRT A                                              '
                    + #13#10 + '        ,GEMTCDIT B                                              '
                    + #13#10 + '        ,GEMTSTDT C                                              '
                    + #13#10 + '        ,GEVNDIFT D                                              '
                    + #13#10 + ' WHERE   B.ASSET_CLS     =  A.ASSET_CLS                          '
                    + #13#10 + ' AND     B.MTR_CD        =  A.MTR_CD                             '
                    + #13#10 + ' AND     B.MTR_SUBCD     =  A.MTR_SUBCD                          '
                    + #13#10 + ' AND     A.ASSET_CLS     =  C.ASSET_CLS                          '
                    + #13#10 + ' AND     A.MTR_CD        =  C.MTR_CD                             '
                    + #13#10 + ' AND     A.MTR_SUBCD     =  C.MTR_SUBCD                          '
                    + #13#10 + ' AND     C.DTE           = (SELECT  Max(BB.DTE)                  '
                    + #13#10 + '                              FROM  GEMTSTDT BB                  '
                    + #13#10 + '                             WHERE  BB.ASSET_CLS  = C.ASSET_CLS  '
                    + #13#10 + '                               AND  BB.MTR_CD     = C.MTR_CD     '
                    + #13#10 + '                               AND  BB.MTR_SUBCD  = C.MTR_SUBCD  '
                    + #13#10 + '                               AND  BB.DTE       <= :I_DTE       '
                    + #13#10 + '                           )                                     '
                    + #13#10 + ' AND     B.MGT_DEPT      = :I_MGT_DEPT                           '
                    + #13#10 + ' AND     B.ACCT_CD  like isnull(rtrim( :I_ACCT_CD ), B.ACCT_CD)  '
                    + #13#10 + ' AND     B.BUY_REQ_YN    = ''Y''                                 '
                    + #13#10 + ' AND     isnull(B.MGT_CLS,''N'')   <> ''Y''                      '
                    + #13#10 + ' AND     C.B_M_STCK_QTY <  isnull(A.PROT_STCK,0)                 '
                    + #13#10 + ' AND     D.VENDOR_CD     = B.VENDOR_CD                           '
                    + #13#10 + ' Order   By A.MTR_CD                                             ';
                with CDSetSafe.Parameters do
                begin
                    ParamByName('I_MGT_DEPT').Value := edtDept.Text;
                    ParamByName('I_ACCT_CD').Value := cboAcct.Text;
                    ParamByName('I_DTE').Value := FormatDateTime('YYYY-MM-DD', Date);
                end;
                Memo2.Text := CDSetSafe.SQL.Text;
                CDSetSafe.Active := True;
            end;
      2: begin //기간별 입출고 현황
        CDSetSub.Close;
        CDSet3.Close;
        CDSetDate.Active := False;
        CDSetDate.SQL.Clear;
        CDSetDate.SQL.Clear;
        CDSetDate.SQL.Text := CDSetDate.SQL.Text
          + #13#10 + ' select   CC.ASSET_CLS                         ASSET_CLS    '
          + #13#10 + '         ,CC.MTR_CD                            MTR_CD       '
          + #13#10 + '         ,CC.MTR_SUBCD                         MTR_SUBCD    '
          + #13#10 + '         ,CC.MTR_NM_ENG2                       MTR_NM_ENG2  '
          + #13#10 + '         ,CC.MTR_NM_KOR                        MTR_NM_KOR   '
          + #13#10 + '         ,CC.SZ                                SZ           '
          + #13#10 + '         ,CC.UNT                               UNT          '
          + #13#10 + '         ,CC.ACCT_CD                           ACCT_CD      '
          + #13#10 + '         ,CC.MTR_CD||''-''||CC.MTR_SUBCD       GMTR_CD      '
          + #13#10 + '    from GEMTINIT DD, GEMTCDIT CC,  GEMTSTDT AA  '
          + #13#10 + '   where AA.ASSET_CLS =  CC.ASSET_CLS            '
          + #13#10 + '     and AA.MTR_CD    =  CC.MTR_CD               '
          + #13#10 + '     and AA.MTR_SUBCD =  CC.MTR_SUBCD            '
          + #13#10 + '     and CC.ASSET_CLS = ''1''                    '
          + #13#10 + '     and AA.DTE  between isnull(rtrim(''' + FormatDateTime('YYYY-MM-DD', dtpFrom.Date) + '''), AA.DTE)  '
          + #13#10 + '                     and isnull(rtrim(''' + FormatDateTime('YYYY-MM-DD', dtpTo.Date) + '''), AA.DTE)    '
          + #13#10 + '     and DD.ASSET_CLS = CC.ASSET_CLS     '
          + #13#10 + '     and DD.MTR_CD    = CC.MTR_CD        '
          + #13#10 + '     and DD.MTR_SUBCD = CC.MTR_SUBCD     '
          + #13#10 + '     and DD.MGT_DEPT  = ''' + edtDept.Text + ''''
          + #13#10 + '     and DD.INIT_YM between isnull(rtrim(''' + Copy(FormatDateTime('YYYY-MM-DD', dtpFrom.Date), 1, 7) + '''  ), DD.INIT_YM )'
          + #13#10 + '                        and isnull(rtrim(''' + Copy(FormatDateTime('YYYY-MM-DD', dtpTo.Date), 1, 7) + '''  ), DD.INIT_YM )  '
          + #13#10 + ' group by CC.ASSET_CLS, CC.MTR_CD, CC.MTR_SUBCD, CC.MTR_NM_ENG2, CC.MTR_NM_KOR, CC.SZ, CC.UNT, CC.ACCT_CD                   ';
        Memo2.Text        := CDSetDate.SQL.Text;
        CDSetDate.Active  := True;
      end; { case 2 end }
    end; { case end }
    HideWait;
end;

procedure TGE4403S0.cboAcctClick(Sender: TObject);
begin
    stxAcct.Caption := '';
    CDSet2.Active := False;
    CDSet2.Parameters.ParamByName('I_ACCT_CD').value := cboAcct.Text;
    CDSet2.Active := True;
    stxAcct.Caption := CDSet2.FieldByName('ACCT_NM').AsString;
end;

//// 2008-10-30 (*)
{
procedure TGE4403S0.DSDateDataChange(Sender: TObject; Field: TField);
var
    A, B: DOUBLE;
    cIn, cOut: Currency;
    aaa, bbb: string;
begin
    if (CDSetDate.RecordCount <= 0) then Exit;

    CDSet3.Active := false;
   (*전일재고량,전재고금액*)
    CDSet3.SQL.Clear;
    CDSet3.SQL.Text := ' select isnull(A.B_M_STCK_QTY,0)                  B_M_STCK_QTY, '
        + '        A.B_M_STCK_MONY                           SUM_MONY      '
        + '  from  GEMTSTDT A                                                           '
        + ' Where  A.ASSET_CLS = :I_ASSET_CLS                                           '
        + '   And  A.MTR_CD    = :I_MTR_CD                                              '
        + '   AND  A.MTR_SUBCD = :I_MTR_SUBCD                                           '
        + '   And  A.DTE       = (Select Max(P.DTE)                                     '
        + '                        from  GEMTSTDT P                                     '
        + '                       Where  P.ASSET_CLS = A.ASSET_CLS                      '
        + '                         And  P.MTR_CD    = A.MTR_CD                         '
        + '                         And  P.MTR_SUBCD = A.MTR_SUBCD                      '
        + '                         And  P.DTE      < :I_DTE_F     )                    ';
    with CDSet3.Parameters do
    begin
        ParamByName('I_ASSET_CLS').Value := CDSetDate.FieldByName('ASSET_CLS').asstring;
        ParamByName('I_MTR_CD').Value := CDSetDate.FieldByName('MTR_CD').asstring;
        ParamByName('I_MTR_SUBCD').Value := CDSetDate.FieldByName('MTR_SUBCD').asstring;
        ParamByName('I_DTE_F').Value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);

    end;
    CDSet3.Active := True;

   (*기간별입출고현황조회*)
    with CDSetsub do
    begin
        Close;
        SQL.Clear;
        SQL.BeginUpdate;
        SQL.Add('  select  /*+first_rows*/                                                                         ');
        SQL.Add('        A.PUTIN_DTE                                                                  DTE,          ');
        SQL.Add('        C.VENDOR_NM                                                                  DEPT_CD,      ');
        SQL.Add('        A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)    SUB_DOC_NO,   ');
        SQL.Add('        B.PRC                                                                        AVE_PRC,      ');
        SQL.Add('        B.QTY * (CASE WHEN A.PUTIN_CLS =''C'' THEN -1 ELSE 1 END)                    I_QTY,        ');
      /// 2006-04-29 재수정..moon 아무리 생각해도 이것이 맞는거 같은디..ㅋㅋ 아님 말구...
        SQL.Add('        (CASE WHEN A.PUTIN_CLS =''C'' THEN round(B.QTY *D.AVE_PRC,0) *-1 ELSE isnull(B.PUTIN_MONY,0) END) PUTIN_MONY, ');
      //일집계에서 입고 금액 가져온다...2006-02-14
      //SQL.Add('        PUTIN_SUM_MONY                                                               PUTIN_MONY, ');
        SQL.Add('        convert(numeric(12,2),0  )                                                   O_QTY,        ');
        SQL.Add('        convert(numeric(16,2),0  )                                                   TOUT_MONY,    ');
      //SQL.Add('        convert(numeric(12,2),0.0)                                                   T_QTY,        ');
      //SQL.Add('        convert(numeric(16,2),0.0)                                                   T_MONY        ');
      /// 일집계에서 재고를 가져오는걸로 바꾼다...이인재샘 확인했다...2006-02-14
        SQL.Add('         B_M_STCK_QTY                                                                 T_QTY,       ');
        SQL.Add('         B_M_STCK_MONY                                                                T_MONY       ');
        SQL.Add('  from GEMDPICT A, GEMDPIDT B, GEVNDIFT C, GEMAVPRT D ,GEMTSTDT E                                  ');
        SQL.Add('  Where A.PUTIN_CLS = B.PUTIN_CLS                                                                  ');
        SQL.Add('    And A.DEPT_CD   = B.DEPT_CD                                                                    ');
        SQL.Add('    And A.YR        = B.YR                                                                         ');
        SQL.Add('    And A.SEQ       = B.SEQ                                                                        ');
        SQL.Add('    And A.DEPT_CD   like  :I_DEPT_CD                                                               ');
        SQL.Add('    And B.ASSET_CLS = :I_ASSET_CLS                                                                 ');
        SQL.Add('    And B.MTR_CD    = :I_MTR_CD                                                                    ');
        SQL.Add('    And B.MTR_SUBCD = :I_MTR_SUBCD                                                                 ');
        SQL.Add('    And A.PUTIN_DTE between :I_DTE_F and :I_DTE_T                                                  ');
        SQL.Add('    And C.VENDOR_CD = A.VENDOR_CD                                                                  ');
        SQL.Add('    And D.ASSET_CLS = B.ASSET_CLS                                                                  ');
        SQL.Add('    And D.MTR_CD    = B.MTR_CD                                                                     ');
        SQL.Add('    And D.MTR_SUBCD = B.MTR_SUBCD                                                                  ');
        SQL.Add('    And D.OCC_DTE   = A.PUTIN_DTE                                                                  ');
        SQL.Add('    And D.ASSET_CLS = E.ASSET_CLS                                                                  ');
        SQL.Add('    And D.MTR_CD    = E.MTR_CD                                                                     ');
        SQL.Add('    And D.MTR_SUBCD = E.MTR_SUBCD                                                                  ');
        SQL.Add('    And E.DTE       = A.PUTIN_DTE                                                                  ');
        SQL.Add('    And B.QTY <> 0                                                                                 ');
        SQL.Add('  UNION ALL                                                                                        ');
        SQL.Add('  select                                                                                           ');
        SQL.Add('         B.TOUT_DTE                                                                 DTE,           ');
        SQL.Add('         D.DEPT_NM                                                                  DEPT_CD,       ');
        SQL.Add('         B.TOUT_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(varchar,B.SEQ)   SUB_DOC_NO,    ');
        SQL.Add('         C.AVE_PRC                                                                  AVE_PRC,       ');
        SQL.Add('         convert(numeric(12,2),0)                                                   I_QTY,         ');
        SQL.Add('         convert(numeric(16,2),0)                                                   PUTIN_MONY,    ');
        SQL.Add('         A.QTY  * (CASE WHEN B.TOUT_CLS =''C'' THEN -1 ELSE 1 END)                  QTY2,          ');
      /// 2006-04-29 재수정..moon 아무리 생각해도 이것이 맞는거 같은디..ㅋㅋ 아님 말구...
        SQL.Add('         round(A.QTY * C.AVE_PRC,0) * (CASE WHEN B.TOUT_CLS =''C'' THEN -1 ELSE 1 END)  TOUT_MONY, ');
      //일집계에서 불출+조정 금액 가져온다...2006-02-14
      //SQL.Add('         (TOUT_SUM_MONY + ADJ_SUM_MONY)                                             TOUT_MONY, ');
      //SQL.Add('         convert(numeric(12,2),0.0)                                                 T_QTY,         ');
      //SQL.Add('         convert(numeric(16,2),0.0)                                                 T_MONY         ');
      /// 일집계에서 재고를 가져오는걸로 바꾼다...이인재샘 확인했다...2006-02-14
        SQL.Add('         B_M_STCK_QTY                                                                 T_QTY,       ');
        SQL.Add('         B_M_STCK_MONY                                                                T_MONY       ');

        SQL.Add('  from GEMDPODT A, GEMDPOCT B, GEMAVPRT C, CCDEPART D ,GEMTSTDT E                                  ');
        SQL.Add('  Where A.TOUT_CLS  = B.TOUT_CLS                                                                   ');
        SQL.Add('    And A.DEPT_CD   = B.DEPT_CD                                                                    ');
        SQL.Add('    And A.YR        = B.YR                                                                         ');
        SQL.Add('    And A.SEQ       = B.SEQ                                                                        ');
        SQL.Add('    And A.DEPT_CD   like :I_DEPT_CD1                                                               ');
        SQL.Add('    And A.ASSET_CLS = :I_ASSET_CLS1                                                                ');
        SQL.Add('    And A.MTR_CD    = :I_MTR_CD1                                                                   ');
        SQL.Add('    And A.MTR_SUBCD = :I_MTR_SUBCD1                                                                ');
        SQL.Add('    And C.ASSET_CLS = A.ASSET_CLS                                                                  ');
        SQL.Add('    And C.MTR_CD    = A.MTR_CD                                                                     ');
        SQL.Add('    And C.MTR_SUBCD = A.MTR_SUBCD                                                                  ');
        SQL.Add('    And C.OCC_DTE   = B.TOUT_DTE                                                                   ');
        SQL.Add('    And E.ASSET_CLS = A.ASSET_CLS                                                                  ');
        SQL.Add('    And E.MTR_CD    = A.MTR_CD                                                                     ');
        SQL.Add('    And E.MTR_SUBCD = A.MTR_SUBCD                                                                  ');
        SQL.Add('    And E.DTE       = B.TOUT_DTE                                                                   ');
        SQL.Add('    And B.TOUT_DTE between :I_DTE_F1 and :I_DTE_T1                                                 ');
        SQL.Add('    And D.DEPT_CD   = B.RECE_DEPT_CD                                                               ');
        SQL.Add('    And A.QTY <> 0                                                                                 ');
        SQL.Add('  order by  DTE,SUB_DOC_NO,DEPT_CD                                                                 ');
        Memo2.Text := CDSetsub.SQL.Text;
        SQL.EndUpdate;

        if Trim(edtDept.Text) = '' then
            Parameters.ParamByName('I_DEPT_CD').value := '%'
        else
            Parameters.ParamByName('I_DEPT_CD').value := edtDept.Text;

        Parameters.ParamByName('I_ASSET_CLS').value := CDSetDate.FieldByName('ASSET_CLS').asstring;
        Parameters.ParamByName('I_MTR_CD').value := CDSetDate.FieldByName('MTR_CD').asstring;
        Parameters.ParamByName('I_MTR_SUBCD').value := CDSetDate.FieldByName('MTR_SUBCD').asstring;
        Parameters.ParamByName('I_DTE_F').value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);
        Parameters.ParamByName('I_DTE_T').value := FormatDateTime('YYYY-MM-DD', Dtpto.Date);

        if Trim(edtDept.Text) = '' then
            Parameters.ParamByName('I_DEPT_CD1').value := '%'
        else
            Parameters.ParamByName('I_DEPT_CD1').value := edtDept.Text;

        Parameters.ParamByName('I_ASSET_CLS1').value := CDSetDate.FieldByName('ASSET_CLS').asstring;
        Parameters.ParamByName('I_MTR_CD1').value := CDSetDate.FieldByName('MTR_CD').asstring;
        Parameters.ParamByName('I_MTR_SUBCD1').value := CDSetDate.FieldByName('MTR_SUBCD').asstring;
        Parameters.ParamByName('I_DTE_F1').value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);
        Parameters.ParamByName('I_DTE_T1').value := FormatDateTime('YYYY-MM-DD', Dtpto.Date);
        Open;
    end;

    cIn := 0;
    cOut := 0;

    with CDSetSub do
    begin
        TQTY := 0;
        TMONY := 0;
        TQTY := StrToFloat(DeleteComma(stcBefore.caption));
        TMONY := StrToFloat(DeleteComma(stcbeforekemak.caption));
        DisableControls;
        First;
        while not (EOF) do
        begin
            TQTY := TQTY + CDSetSub.FieldByName('I_QTY').AsFloat - CDSetSub.FieldByName('O_QTY').AsFloat;
            TMONY := TMONY + CDSetSub.FieldByName('PUTIN_MONY').AsFloat - CDSetSub.FieldByName('AVE_PRC').AsFloat;
            Edit;
         //IF cdSETSUB.STATE <> DSEDIT THEN  CDSetsub.Edit;
            FieldByName('T_QTY').Value := TQTY;
            FieldByName('T_MONY').Value := TQTY * CDSetSub.FieldByName('AVE_PRC').AsFloat;
            Post;

            cIn := cIn + CDSETSUB.FieldByName('I_QTY').Value;
            cOut := cOut + CDSETSUB.FieldByName('O_QTY').Value;
            Next;
        end;
        First;
        EnableControls;
    end;
    stcIn.Caption := formatcurr('#,##0', cIn);
    stcOut.Caption := formatcurr('#,##0', cOut);
    stcCurr.Caption := formatcurr('#,##0', cIn - cOut);
    stx_Total.Caption := formatcurr('#,##0', cIn + BEFOREQTY - cOut);
end;
}
procedure TGE4403S0.DSDateDataChange(Sender: TObject; Field: TField);
var
    A, B: DOUBLE;
    cIn, cOut: Currency;
    aaa, bbb: string;
begin
    if (CDSetDate.RecordCount <= 0) then Exit;

   (*기간별입출고현황조회*)
    with CDSetsub do
    begin
        Close;
        SQL.Clear;
        SQL.BeginUpdate;
        SQL.Add('  select  /*+first_rows*/                                                                         ');
        SQL.Add('        A.PUTIN_DTE                                                                  DTE,          ');
        SQL.Add('        C.VENDOR_NM                                                                  DEPT_CD,      ');
        SQL.Add('        A.PUTIN_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)    SUB_DOC_NO,   ');
        SQL.Add('        B.PRC                                                                        AVE_PRC,      ');
        SQL.Add('        B.QTY * (CASE WHEN A.PUTIN_CLS =''C'' THEN -1 ELSE 1 END)                    I_QTY,        ');
      /// 2006-04-29 재수정..moon 아무리 생각해도 이것이 맞는거 같은디..ㅋㅋ 아님 말구...
        SQL.Add('        (CASE WHEN A.PUTIN_CLS =''C'' THEN round(B.QTY *D.AVE_PRC,0) *-1 ELSE isnull(B.PUTIN_MONY,0) END) PUTIN_MONY, ');
      //일집계에서 입고 금액 가져온다...2006-02-14
      //SQL.Add('        PUTIN_SUM_MONY                                                               PUTIN_MONY, ');
        SQL.Add('        convert(numeric(12,2),0  )                                                   O_QTY,        ');
        SQL.Add('        convert(numeric(16,2),0  )                                                   TOUT_MONY,    ');
      //SQL.Add('        convert(numeric(12,2),0.0)                                                   T_QTY,        ');
      //SQL.Add('        convert(numeric(16,2),0.0)                                                   T_MONY        ');
      /// 일집계에서 재고를 가져오는걸로 바꾼다...이인재샘 확인했다...2006-02-14
        SQL.Add('         B_M_STCK_QTY                                                                 T_QTY,       ');
        SQL.Add('         B_M_STCK_MONY                                                                T_MONY       ');
        SQL.Add('  from GEMDPICT A, GEMDPIDT B, GEVNDIFT C, GEMAVPRT D ,GEMTSTDT E                                  ');
        SQL.Add('  Where A.PUTIN_CLS = B.PUTIN_CLS                                                                  ');
        SQL.Add('    And A.DEPT_CD   = B.DEPT_CD                                                                    ');
        SQL.Add('    And A.YR        = B.YR                                                                         ');
        SQL.Add('    And A.SEQ       = B.SEQ                                                                        ');
        SQL.Add('    And A.DEPT_CD   like  :I_DEPT_CD                                                               ');
        SQL.Add('    And B.ASSET_CLS = :I_ASSET_CLS                                                                 ');
        SQL.Add('    And B.MTR_CD    = :I_MTR_CD                                                                    ');
        SQL.Add('    And B.MTR_SUBCD = :I_MTR_SUBCD                                                                 ');
        SQL.Add('    And A.PUTIN_DTE between :I_DTE_F and :I_DTE_T                                                  ');
        SQL.Add('    And C.VENDOR_CD = A.VENDOR_CD                                                                  ');
        SQL.Add('    And D.ASSET_CLS = B.ASSET_CLS                                                                  ');
        SQL.Add('    And D.MTR_CD    = B.MTR_CD                                                                     ');
        SQL.Add('    And D.MTR_SUBCD = B.MTR_SUBCD                                                                  ');
        SQL.Add('    And D.OCC_DTE   = A.PUTIN_DTE                                                                  ');
        SQL.Add('    And D.ASSET_CLS = E.ASSET_CLS                                                                  ');
        SQL.Add('    And D.MTR_CD    = E.MTR_CD                                                                     ');
        SQL.Add('    And D.MTR_SUBCD = E.MTR_SUBCD                                                                  ');
        SQL.Add('    And E.DTE       = A.PUTIN_DTE                                                                  ');
        SQL.Add('    And B.QTY <> 0                                                                                 ');
        SQL.Add('  UNION ALL                                                                                        ');
        SQL.Add('  select                                                                                           ');
        SQL.Add('         B.TOUT_DTE                                                                 DTE,           ');
        SQL.Add('         D.DEPT_NM                                                                  DEPT_CD,       ');
        SQL.Add('         B.TOUT_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(varchar,B.SEQ)   SUB_DOC_NO,    ');
        SQL.Add('         C.AVE_PRC                                                                  AVE_PRC,       ');
        SQL.Add('         convert(numeric(12,2),0)                                                   I_QTY,         ');
        SQL.Add('         convert(numeric(16,2),0)                                                   PUTIN_MONY,    ');
        SQL.Add('         A.QTY  * (CASE WHEN B.TOUT_CLS =''C'' THEN -1 ELSE 1 END)                  QTY2,          ');
      /// 2006-04-29 재수정..moon 아무리 생각해도 이것이 맞는거 같은디..ㅋㅋ 아님 말구...
        SQL.Add('         round(A.QTY * C.AVE_PRC,0) * (CASE WHEN B.TOUT_CLS =''C'' THEN -1 ELSE 1 END)  TOUT_MONY, ');
      //일집계에서 불출+조정 금액 가져온다...2006-02-14
      //SQL.Add('         (TOUT_SUM_MONY + ADJ_SUM_MONY)                                             TOUT_MONY, ');
      //SQL.Add('         convert(numeric(12,2),0.0)                                                 T_QTY,         ');
      //SQL.Add('         convert(numeric(16,2),0.0)                                                 T_MONY         ');
      /// 일집계에서 재고를 가져오는걸로 바꾼다...이인재샘 확인했다...2006-02-14
        SQL.Add('         B_M_STCK_QTY                                                                 T_QTY,       ');
        SQL.Add('         B_M_STCK_MONY                                                                T_MONY       ');

        SQL.Add('  from GEMDPODT A, GEMDPOCT B, GEMAVPRT C, CCDEPART D ,GEMTSTDT E                                  ');
        SQL.Add('  Where A.TOUT_CLS  = B.TOUT_CLS                                                                   ');
        SQL.Add('    And A.DEPT_CD   = B.DEPT_CD                                                                    ');
        SQL.Add('    And A.YR        = B.YR                                                                         ');
        SQL.Add('    And A.SEQ       = B.SEQ                                                                        ');
        SQL.Add('    And A.DEPT_CD   like :I_DEPT_CD1                                                               ');
        SQL.Add('    And A.ASSET_CLS = :I_ASSET_CLS1                                                                ');
        SQL.Add('    And A.MTR_CD    = :I_MTR_CD1                                                                   ');
        SQL.Add('    And A.MTR_SUBCD = :I_MTR_SUBCD1                                                                ');
        SQL.Add('    And C.ASSET_CLS = A.ASSET_CLS                                                                  ');
        SQL.Add('    And C.MTR_CD    = A.MTR_CD                                                                     ');
        SQL.Add('    And C.MTR_SUBCD = A.MTR_SUBCD                                                                  ');
        SQL.Add('    And C.OCC_DTE   = B.TOUT_DTE                                                                   ');
        SQL.Add('    And E.ASSET_CLS = A.ASSET_CLS                                                                  ');
        SQL.Add('    And E.MTR_CD    = A.MTR_CD                                                                     ');
        SQL.Add('    And E.MTR_SUBCD = A.MTR_SUBCD                                                                  ');
        SQL.Add('    And E.DTE       = B.TOUT_DTE                                                                   ');
        SQL.Add('    And B.TOUT_DTE between :I_DTE_F1 and :I_DTE_T1                                                 ');
        SQL.Add('    And D.DEPT_CD   = B.RECE_DEPT_CD                                                               ');
        SQL.Add('    And A.QTY <> 0                                                                                 ');
        SQL.Add('  order by  DTE,SUB_DOC_NO,DEPT_CD                                                                 ');
        Memo2.Text := CDSetsub.SQL.Text;
        SQL.EndUpdate;

        if Trim(edtDept.Text) = '' then
            Parameters.ParamByName('I_DEPT_CD').value := '%'
        else
            Parameters.ParamByName('I_DEPT_CD').value := edtDept.Text;

        Parameters.ParamByName('I_ASSET_CLS').value := CDSetDate.FieldByName('ASSET_CLS').asstring;
        Parameters.ParamByName('I_MTR_CD').value := CDSetDate.FieldByName('MTR_CD').asstring;
        Parameters.ParamByName('I_MTR_SUBCD').value := CDSetDate.FieldByName('MTR_SUBCD').asstring;
        Parameters.ParamByName('I_DTE_F').value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);
        Parameters.ParamByName('I_DTE_T').value := FormatDateTime('YYYY-MM-DD', Dtpto.Date);

        if Trim(edtDept.Text) = '' then
            Parameters.ParamByName('I_DEPT_CD1').value := '%'
        else
            Parameters.ParamByName('I_DEPT_CD1').value := edtDept.Text;

        Parameters.ParamByName('I_ASSET_CLS1').value := CDSetDate.FieldByName('ASSET_CLS').asstring;
        Parameters.ParamByName('I_MTR_CD1').value := CDSetDate.FieldByName('MTR_CD').asstring;
        Parameters.ParamByName('I_MTR_SUBCD1').value := CDSetDate.FieldByName('MTR_SUBCD').asstring;
        Parameters.ParamByName('I_DTE_F1').value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);
        Parameters.ParamByName('I_DTE_T1').value := FormatDateTime('YYYY-MM-DD', Dtpto.Date);
        Open;
    end;

    CDSetSub.First;

    CDSet3.Active := false;
   (*전일재고량,전재고금액*)
    CDSet3.SQL.Clear;
    CDSet3.SQL.Text := ' select isnull(A.B_M_STCK_QTY,0)                  B_M_STCK_QTY, '
        + '        A.B_M_STCK_MONY                           SUM_MONY      '
        + '  from  GEMTSTDT A                                                           '
        + ' Where  A.ASSET_CLS = :I_ASSET_CLS                                           '
        + '   And  A.MTR_CD    = :I_MTR_CD                                              '
        + '   AND  A.MTR_SUBCD = :I_MTR_SUBCD                                           '
        + '   And  A.DTE       = (Select Max(P.DTE)                                     '
        + '                        from  GEMTSTDT P                                     '
        + '                       Where  P.ASSET_CLS = A.ASSET_CLS                      '
        + '                         And  P.MTR_CD    = A.MTR_CD                         '
        + '                         And  P.MTR_SUBCD = A.MTR_SUBCD                      '
        + '                         And  P.DTE      < :I_DTE_F     )                    ';
    with CDSet3.Parameters do
    begin
        ParamByName('I_ASSET_CLS').Value := CDSetDate.FieldByName('ASSET_CLS').asstring;
        ParamByName('I_MTR_CD').Value    := CDSetDate.FieldByName('MTR_CD').asstring;
        ParamByName('I_MTR_SUBCD').Value := CDSetDate.FieldByName('MTR_SUBCD').asstring;

        if CDSetSub.RecordCount > 0 then
           ParamByName('I_DTE_F').Value  := Trim(CDSetSub.FieldByName('DTE').AsString)
        else
           ParamByName('I_DTE_F').Value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);

    end;
    CDSet3.Active := True;


    cIn := 0;
    cOut := 0;

    with CDSetSub do
    begin
        TQTY := 0;
        TMONY := 0;
        TQTY := StrToFloat(DeleteComma(stcBefore.caption));
        TMONY := StrToFloat(DeleteComma(stcbeforekemak.caption));
        DisableControls;
        First;
        while not (EOF) do
        begin
            TQTY := TQTY + CDSetSub.FieldByName('I_QTY').AsFloat - CDSetSub.FieldByName('O_QTY').AsFloat;
            TMONY := TMONY + CDSetSub.FieldByName('PUTIN_MONY').AsFloat - CDSetSub.FieldByName('AVE_PRC').AsFloat;
            Edit;
         //IF cdSETSUB.STATE <> DSEDIT THEN  CDSetsub.Edit;
            FieldByName('T_QTY').Value := TQTY;
            FieldByName('T_MONY').Value := TQTY * CDSetSub.FieldByName('AVE_PRC').AsFloat;
            Post;

            cIn := cIn + CDSETSUB.FieldByName('I_QTY').Value;
            cOut := cOut + CDSETSUB.FieldByName('O_QTY').Value;
            Next;
        end;
        First;
        EnableControls;
    end;
    stcIn.Caption := formatcurr('#,##0', cIn);
    stcOut.Caption := formatcurr('#,##0', cOut);
    stcCurr.Caption := formatcurr('#,##0', cIn - cOut);
    stx_Total.Caption := formatcurr('#,##0', cIn + BEFOREQTY - cOut);
end;
///////////////////////////////////////////////////////////////////////////////

procedure TGE4403S0.edtDeptKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if key = VK_RETURN then
    begin
        edtDeptExit(Sender);
    end;
end;

procedure TGE4403S0.cboAcctKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if key = VK_RETURN then
        cboAcctClick(Sender);
end;

procedure TGE4403S0.Edit1KeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if key = VK_RETURN then
        SpeedButton1Click(Sender);
end;

procedure TGE4403S0.SpeedButton1Click(Sender: TObject);
begin
    if CDSetDate.Active = True then
    begin
        if CDSETDATE.Locate('MTR_CD', TRIM(EDIT1.TEXT), [loPartialKey, loCaseInsensitive]) = False then
        begin
            MessageDlg('해당 물품이 없습니다' + #13 + '확인 후 다시 조회하세요', mtInformation, [mbOK], 0);
            Exit;
        end;
    end;
end;

procedure TGE4403S0.FormShow(Sender: TObject);
begin
    pgControl.ActivePage := TabSheet1;
end;

procedure TGE4403S0.BitBtn1Click(Sender: TObject);
begin
    if (MonAveUseS0 = nil) then
        Application.CreateForm(TMonAveUseS0, MonAveUseS0)
    else
        BringWindowToTop(MonAveUseS0.Handle);

end;

procedure TGE4403S0.CDSetItemAfterOpen(DataSet: TDataSet);
var
    cTotMony: Currency;
begin
    cTotMony := 0;
    with CDSetItem do
    begin
        DisableControls;
        while not (CDSetItem.EOF) do
        begin
            cTotMony := cTotMony + FieldByName('Mony').Value;
            Next;
        end;
        First;
        EnableControls;
    end;
    stcTotal.Caption := Format('%n', [cTotMony]);
end;

procedure TGE4403S0.CDSet3AfterOpen(DataSet: TDataSet);
begin
    if CDSET3.RecordCount = 0 then
    begin
        BEFOREQTY := 0;
        stcBefore.Caption := '0';
        stcbeforekemak.Caption := '0';
        TQTY := 0;
        TMONY := 0;
    end
    else
    begin
        BEFOREQTY := CDSet3.FieldByName('B_M_STCK_QTY').Value;
        stcBefore.Caption := formatfloat('#,##0', CDSet3.FieldByName('B_M_STCK_QTY').Value);
        stcbeforekemak.Caption := formatfloat('#,##0', CDSet3.FieldByName('SUM_MONY').Value);
        TQTY := CDSet3.FieldByName('B_M_STCK_QTY').AsFloat;
        TMONY := CDSet3.FieldByName('SUM_MONY').AsFloat;
    end;
end;

procedure TGE4403S0.edtDeptExit(Sender: TObject);
begin
    if edtDept.Text = '' then
        exit;

    with DM1 do
    begin
        CDSet_Eqal.Active := False;
        CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := edtDept.Text;
        CDSet_Eqal.Active := True;
        stxDept.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;

        CDSet_ACCT_CD.Active := False;
        CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := edtDept.text;
        CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value := ''; //2005-02-14
        CDSet_ACCT_CD.active := True;
        CDSet_ACCT_CD.First;
        cboAcct.Clear;
        while not CDSet_ACCT_CD.EOF do
        begin
            cboAcct.Items.Add(CDSet_ACCT_CD.FieldbyName('ACCT_CD').AsString); // 계정과목코드
            CDSet_ACCT_CD.Next;
        end;

    end;
end;

procedure TGE4403S0.CDSetSubAfterClose(DataSet: TDataSet);
begin

    stcIn.Caption := '0';
    stcOut.Caption := '0';
    stcCurr.Caption := '0';
    stx_Total.Caption := '0';
end;

procedure TGE4403S0.CDSet3AfterClose(DataSet: TDataSet);
begin
    stcBefore.Caption := '0';
    stcbeforekemak.Caption := '0';
end;

procedure TGE4403S0.bbt_PreviewClick(Sender: TObject);
var
    sXLS: string;
    lsFROM_MTR, lsTO_MTR: string;
begin
  lsFROM_MTR := '';
  lsTO_MTR := '';
  case pgControl.ActivePage.TabIndex of
    0: begin//재고원장출력
      ShowWait(1);
      Application.ProcessMessages;
      if Trim(edtDept.Text) <> '14AA' then begin
        GE4503R0 := TGE4503R0.Create(Application);
        GE4503R0.QuickRep1.PreviewInitialState := wsMaximized;
        with GE4503R0 do begin
          GE4503R0.setQuery(chkOption.Checked
                            , edtDept.Text
                            , stxDept.Caption
                            , FormatDateTime('YYYY-MM-DD', DTP.date)
                            , cboAcct.Text, cboAcct.Text
                            , '', '');

                        QRGroup1.Expression := '';
                        QRGroup2.Expression := '';
                        QRGroup1.Enabled := False;
                        QRGroup2.Enabled := False;
                        QRBand3.Enabled := False;
                        QRBand4.Enabled := False;
                    end; { with end }

                    if TBitBtn(Sender) = Bbt_Excel2 then
                    begin { 엑셀저장버튼클릭시... }
                        AddTitle(GE4503R0.CDSet_Inventory);

                        sXLS := '물품재고현황 출력';

                        PutData(GE4503R0.CDSet_Inventory, sXLS);
                        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                            ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
                    end
                    else if TBitBtn(Sender) = Bbt_Preview then // 미리보기 버튼 클릭...
                        GE4503R0.QuickRep1.PreviewModal
                    else
                        GE4503R0.QuickRep1.Print;

                    GE4503R0.Close;
                end
                else
                begin
                    GE4503R1 := TGE4503R1.Create(Application);
                    GE4503R1.QuickRep1.PreviewInitialState := wsMaximized;
                    with GE4503R1 do
                    begin
                        GE4503R1.setQuery(chkOption.Checked
                            , edtDept.Text
                            , stxDept.Caption
                            , FormatDateTime('YYYY-MM-DD', DTP.date)
                            , cboAcct.Text, cboAcct.Text
                            , '', '');

                        QRGroup1.Expression := '';
                        QRGroup2.Expression := '';
                        QRGroup1.Enabled := False;
                        QRGroup2.Enabled := False;
                        QRBand3.Enabled := False;
                        QRBand4.Enabled := False;
                    end; { with end }

                    if TBitBtn(Sender) = Bbt_Excel2 then
                    begin { 엑셀저장버튼클릭시... }
                        AddTitle(GE4503R1.CDSet_Inventory);

                        sXLS := '물품재고현황 출력';

                        PutData(GE4503R1.CDSet_Inventory, sXLS);
                        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                            ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
                    end
                    else if TBitBtn(Sender) = Bbt_Preview then // 미리보기 버튼 클릭...
                        GE4503R1.QuickRep1.PreviewModal
                    else
                        GE4503R1.QuickRep1.Print;

                    GE4503R1.Close;
                end;
            end;

        1:
            begin

                GE4403R0 := TGE4403R0.Create(Application);
                GE4403R0.QuickRep1.PreviewInitialState := wsMaximized;
                if not (CDSetSafe.Active) then
                    bbt_Query3Click(Sender); //2004-04-22 자체 active하지 않고. 조회버튼 클릭이벤트 태움
                case rg_Nm.ItemIndex of
                    0: GE4403R0.QRDBText6.DataField := 'B_MTR_NM_ENG2';
                    1: GE4403R0.QRDBText6.DataField := 'B_MTR_NM_KOR';
                end;

                if TBitBtn(Sender) = Bbt_Excel2 then
                begin
                    QryToExcel(CDSetSafe, 1, '');
                end
                else if TBitBtn(Sender) = bbt_Preview then // 미리보기 버튼 클릭...
                    GE4403R0.QuickRep1.PreviewModal
                else
                    GE4403R0.QuickRep1.Print;

                GE4403R0.Close;
            end;

        2: //입출고현황출력
            begin
                if not CDSetDate.Active then
                    Exit;
                if CDSetDate.RecordCount < 1 then
                    Exit;
                ShowWait(1);
                Application.ProcessMessages;

                GE4504R0 := TGE4504R0.Create(Application);
                GE4504R0.QuickRep1.PreviewInitialState := wsMaximized;

                if RG_PFC.ItemIndex = 1 then
                begin
                    lsFROM_MTR := CDSetDate.FieldByName('MTR_CD').AsString;
                    lsTO_MTR := CDSetDate.FieldByName('MTR_CD').AsString;
                end;

                with GE4504R0 do
                begin
                    GE4504R0.setQuery(False
                        , edtDept.Text
                        , stxDept.Caption
                        , FormatDateTime('YYYY-MM-DD', dtpFrom.Date)
                        , FormatDateTime('YYYY-MM-DD', dtpTo.Date)
                        , '', ''
                        , lsFROM_MTR, lsTO_MTR);

                    Memo2.Text := GE4504R0.CDSet_Mtrio.SQL.Text;

               //한글 영문 조회
                    QRDBT3.DataField := 'MTR_NM_KOR';

                    if CDSet_Mtrio.Eof then
                    begin
                        MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0);
                        Exit;
                    end;
                end;

                if TBitBtn(Sender) = Bbt_Excel2 then
                begin { 엑셀저장버튼클릭시... }
                    AddTitle(GE4504R0.CDSet_Mtrio);

                    sXLS := '물품수불현황 출력';

                    PutData(GE4504R0.CDSet_Mtrio, sXLS);
                    if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                        ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
                end
                else if (TBitBtn(Sender) = bbt_Preview) then
                    GE4504R0.QuickRep1.PreviewModal
                else
                    GE4504R0.QuickRep1.Print;

                GE4504R0.CDSet_Mtrio.Active     := False;
                GE4504R0.CDSet_before.Active    := False;
                GE4504R0.CDSet_Mtrio.Filtered   := False;
                GE4504R0.CDSet_before.Filtered  := False;

                GE4504R0.Free;
    end;
  end; { case end }
end;

procedure TGE4403S0.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
    if Key = VK_F12 then begin
        if Memo2.Visible then
            Memo2.Visible := False
        else
            Memo2.Visible := True;
    end;
end;

end.

