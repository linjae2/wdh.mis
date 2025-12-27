unit GC1280T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Grids, StdCtrls, Buttons, ComCtrls, ExtCtrls, DBCtrls, Db,  Mask, en,
  ADODB ADODB, MaskUtils;

type
  TGC1280S1 = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label2: TLabel;
    Panel2: TPanel;
    Label5: TLabel;
    ed_acct_nm: TEdit;
    sgd_data: TStringGrid;
    Panel3: TPanel;
    bbt_print1: TBitBtn;
    bbt_print2: TBitBtn;
    bbt_Excel: TBitBtn;
    bbt_exit: TBitBtn;
    dtp_from_dte: TDateTimePicker;
    dtp_to_dte: TDateTimePicker;
    ed_DEPT: TEdit;
    dblcombx_dept_cd: TDBLookupComboBox;
    ed_AcctCD1: TEdit;
    dblcbx_acctcd1: TDBLookupComboBox;
    ed_ACCTCD2: TEdit;
    dblcbx_acctcd2: TDBLookupComboBox;
    bbt_select: TBitBtn;
    DS_mgtDept: TDataSource;
    DS_Acct: TDataSource;
    CDSet_MgtDept: TADOQuery;
    CDSet_mgtAcct: TADOQuery;
    CDSet_Acct: TADOQuery;
    CDSet_gcslnpyt: TADOQuery;
    CDSet_gcslnpytPUTIN_DTE: TStringField;
    CDSet_gcslnpytDEPT_CD: TStringField;
    CDSet_gcslnpytACCT_CD: TStringField;
    CDSet_gcslnpytPUTIN_NO: TStringField;
    CDSet_gcslnpytVENDOR_CD: TStringField;
    CDSet_gcslnpytVENDOR_NM: TStringField;
    CDSet_gcslnpytJEGO_MONY: TBCDField;
    CDSet_gcslnpytSAC_MONY: TBCDField;
    CDSet_gcslnpytRPLC_DTE: TStringField;
    CDSet_gcslnpytRPLC_SLPNO: TStringField;
    CDSet_gcslnpytOG_SCHDTE: TStringField;
    CDSet_gcslnpytOG_DTE: TStringField;
    bbt_back: TSpeedButton;
    bbt_next: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure dblcombx_dept_cdClick(Sender: TObject);
    procedure dblcbx_acctcd2Click(Sender: TObject);
    procedure ed_DEPTChange(Sender: TObject);
    procedure ed_AcctCD1Change(Sender: TObject);
    procedure bbt_selectClick(Sender: TObject);
    procedure CDSet_mgtAcctAfterScroll(DataSet: TDataSet);
    procedure bbt_backClick(Sender: TObject);
    procedure bbt_nextClick(Sender: TObject);
    procedure bbt_exitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_print1Click(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC1280S1: TGC1280S1;

implementation

uses mUtils, GCCommon, GCCMNDMT, GC1280B1;

{$R *.DFM}

procedure TGC1280S1.FormShow(Sender: TObject);
begin
  sgd_data.Cells[0,0] := '입고일자';
  sgd_data.Cells[1,0] := '부서';
  sgd_data.Cells[2,0] := '계정과목';
  sgd_data.Cells[3,0] := '입고번호';
  sgd_data.Cells[4,0] := '거래처';
  sgd_data.Cells[5,0] := '입고금액';
  sgd_data.Cells[6,0] := '회계금액';
  sgd_data.Cells[7,0] := '대체일자';
  sgd_data.Cells[8,0] := '지출예정일자';
  sgd_data.Cells[9,0] := '지출일자';

  dtp_from_dte.Date := StrToDate(gSysDate_1);
  dtp_to_dte.Date   := dtp_from_dte.Date;

  CDSet_mgtAcct.AfterScroll := CDSet_mgtAcctAfterScroll;
end;

procedure TGC1280S1.sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
 TW: integer;
begin
  // 컬럼들의 left, center, right 정렬하기
  with sgd_data.Canvas do begin
    if ACol >= 3 then begin
      if Pos('소계', sgd_data.Cells[3,ARow]) > 0 then begin
        Brush.color := $00EADADA;
        Font.Color  := clBlack;
      end;

      if Pos('월계', sgd_data.Cells[3,ARow]) > 0 then begin
        Brush.color := $00CADADA;
        Font.Color  := clBlack;
      end;
      if Pos('누계', sgd_data.Cells[3,ARow]) > 0 then begin
        Brush.color := $00BADADA;
        Font.Color  := clBlack;
      end;
    end;

    FillRect(Rect);
    TW := TextWidth(sgd_data.Cells[ACol, ARow]);

    // title행은 중앙 정렬
    if ARow = 0  then
      TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top+2, sgd_data.Cells[ACol,ARow])
    else begin
      //금액은 오른쪽 정렬
      if ACol in  [5,6] then
        TextOut(Rect.Right - TW - 2, Rect.Top+2, sgd_data.Cells[ACol,ARow])
      // 일자 중앙정렬  
      else if ACol in [0,2,7,8,9] then
        TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top+2, sgd_data.Cells[ACol,ARow])
      else
        TextOut(Rect.Left+2, Rect.Top+2, sgd_data.Cells[ACol,ARow]);
    end;
  end;
end;

procedure TGC1280S1.dblcombx_dept_cdClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_dept_cd.KeyValue;
   ed_AcctCd1.Text := '';
   ed_AcctCd2.Text := '';

   CDSet_Acct.Filtered  := False;
   CDSet_Acct.Filter    := '';
   CDSet_Acct.Filtered  := True;

   if ed_Dept.Text <> '' then
   begin
      CDSet_Acct.Filtered  := False;
      CDSet_Acct.Filter    := 'DEPT_CD = ''' + ed_DEPT.Text + '''';
      CDSet_Acct.Filtered  := True;
   end;
end;

procedure TGC1280S1.dblcbx_acctcd2Click(Sender: TObject);
begin
  ed_AcctCd1.Text := dblCbx_acctcd1.KeyValue;
  ed_AcctCd2.Text := dblCbx_acctcd2.KeyValue;
end;

procedure TGC1280S1.ed_DEPTChange(Sender: TObject);
begin
  dblCombx_dept_cd.KeyValue := ed_Dept.Text;
  dblcombx_dept_cdClick(sender);
end;

procedure TGC1280S1.ed_AcctCD1Change(Sender: TObject);
begin
  dblCbx_acctcd1.KeyValue := ed_AcctCd1.Text;
  dblCbx_acctcd2.KeyValue := ed_AcctCd2.Text;
end;

procedure TGC1280S1.bbt_selectClick(Sender: TObject);
begin
  bbt_back.Enabled   := False;
  bbt_next.Enabled   := False;
  bbt_print1.Enabled := False;
  bbt_print2.Enabled := False;
  bbt_Excel.Enabled  := False;

  with CDSet_mgtAcct do begin
    Filtered  := False;
    Filter    := '';
    Filtered  := True;

    Filtered  := False;
    if ed_DEPT.Text <> '' then Filter  := 'DEPT_CD = ''' + ed_DEPT.Text + '''';
        
    if ed_AcctCD1.Text <> '' then begin
       if Filter <> '' then Filter := Filter +  ' and ';
       Filter := Filter + ' ACCT_CD >= ''' + ed_AcctCD1.Text + '''';
    end;

    if ed_AcctCD2.Text <> '' then begin
       if Filter <> '' then Filter := Filter + ' and ';
       Filter := Filter + ' ACCT_CD <= ''' + ed_AcctCD2.Text + '''';
    end;
    Filtered  := True;

    if IsEmpty then Exit;

    bbt_back.Enabled   := True;
    bbt_next.Enabled   := True;
    bbt_print1.Enabled := True;
    bbt_print2.Enabled := True;
    bbt_Excel.Enabled  := True;
  end;
end;

procedure TGC1280S1.CDSet_mgtAcctAfterScroll(DataSet: TDataSet);
var
  iRow : Integer;
  fjego_mony, fsac_mony, fog_mony : Double;
  sOldMM : String;
begin
  ClearStringGrid(sgd_data,2);
  fjego_mony := 0;
  fsac_mony  := 0;
  fog_mony   := 0;
  sOldMM     := '';
  ed_acct_nm.Text :=  CDSet_mgtAcct.FieldByName('ACCT_NM').AsString;

  with CDSet_gcslnpyt do begin
    DisableControls;
    Close;
    Sql.Clear;
    SQL.Text := ' SELECT  a.PUTIN_DTE              PUTIN_DTE ,                                      '
              + '         a.DEPT_CD                DEPT_CD   ,                                      '
              + '         a.ACCT_CD                ACCT_CD   ,                                      '
              + '         a.PUTIN_NO               PUTIN_NO  ,                                      '
              + '         a.VENDOR_CD              VENDOR_CD ,                                      '
              + '         a.VENDOR_NM              VENDOR_NM ,                                      '
              + '         MAX(a.JEGO_MONY )        JEGO_MONY ,                                      '
              + '         MAX(a.SAC_MONY  )        SAC_MONY  ,                                      '
              + '         MAX(a.RPLC_DTE  )        RPLC_DTE  ,                                      '
              + '         MAX(a.RPLC_SLPNO)        RPLC_SLPNO,                                      '
              + '         MAX(a.OG_SCHDTE )        OG_SCHDTE ,                                      '
              + '         MAX(a.OG_DTE    )        OG_DTE                                           '
              + ' FROM (                                                                            '
              + '            SELECT A.FIS_DTE                     PUTIN_DTE,                        '
              + '                   A.COST_UNT                    DEPT_CD    ,                      '
              + '                   A.ACCT_CD                     ACCT_CD    ,                      '
              + '                   A.PUTIN_NO                    PUTIN_NO   ,                      '
              + '                   A.VENDOR_CD                   VENDOR_CD  ,                      '
              + '                   B.VENDOR_NM                   VENDOR_NM  ,                      '
              + '                   0                             JEGO_MONY  ,                      '
              + '                   A.MONY                        SAC_MONY   ,                      '
              + '                   SUBSTRING(A.RPLC_SLPNO,1,8)   RPLC_DTE   ,                      '
              + '                   SUBSTRING(A.RPLC_SLPNO,1,13)  RPLC_SLPNO ,                      '
              + '                   A.OG_SCHDTE                   OG_SCHDTE  ,                      '
              + '                   A.OG_DTE                      OG_DTE                            '
              + '             FROM GCSLNPYT A, GEVNDIFT B                                           '
              + '            WHERE A.PUTIN_NO LIKE ''A%''                                           '
              + '              AND A.COST_UNT LIKE rtrim(:iCOST_UNT) + ''%''                        '
              + '              AND A.FIS_DTE  BETWEEN :iFIS_DTE1 AND :iFIS_DTE2                     '
              + '              AND A.ACCT_CD  BETWEEN :iACCT_CD1 AND :iACCT_CD2                     '
              + '              AND B.BIZSNO   = A.VENDOR_CD                                         '
              + '              AND A.SLP_CD   = ''6''                                               '
              + '        UNION ALL                                                                  '
              + '           SELECT /*+  ORDERED */                                                  '
              + '                  CONVERT(VARCHAR(10),CONVERT(DATE,A.PUTIN_DTE),112) PUTIN_DTE,    '
              + '                  B.DEPT_CD                                DEPT_CD,                '
              + '                  C.ACCT_CD                                ACCT_CD,                '
              + '                  B.PUTIN_CLS+B.DEPT_CD+REPLICATE('' '',5-LEN(B.DEPT_CD))+B.YR+CONVERT(VARCHAR(4), B.SEQ)  PUTIN_NO,'
              + '                  D.BIZSNO                                 VENDOR_CD,              '
              + '                  D.VENDOR_NM                              VENDOR_NM,              '
              + '                  SUM(B.PUTIN_MONY)                        JEGO_MONY,              '
              + '                  0                                        SAC_MONY,               '
              + '                  ''''                                     RPLC_DTE,               '
              + '                  ''''                                     RPLC_SLPNO,             '
              + '                  ''''                                     OG_SCHDTE,              '
              + '                  ''''                                     OG_DTE                  '
              + '             FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C, GEVNDIFT D                   '
              + '            WHERE A.PUTIN_DTE BETWEEN Str_replace(CONVERT(VARCHAR(10),CONVERT(DATE,:iPUTIN_DTE1),102),''.'',''-'') '
              + '                                  AND Str_replace(CONVERT(VARCHAR(10),CONVERT(DATE,:iPUTIN_DTE2),102),''.'',''-'') '
              + '              AND A.DEPT_CD   LIKE rtrim(:iDEPT_CD) + ''%''                        '
              + '              AND A.PUTIN_CLS IN (''A'')                                           '
              + '              AND B.PUTIN_CLS = A.PUTIN_CLS                                        '
              + '              AND B.DEPT_CD   = A.DEPT_CD                                          '
              + '              AND B.YR        = A.YR                                               '
              + '              AND B.SEQ       = A.SEQ                                              '
              + '              AND C.ACCT_CD   BETWEEN :iACCT_CD3 AND :iACCT_CD4                    '
              + '              AND C.ASSET_CLS = B.ASSET_CLS                                        '
              + '              AND C.MTR_CD    = B.MTR_CD                                           '
              + '              AND C.MTR_SUBCD = B.MTR_SUBCD                                        '
              + '              AND D.VENDOR_CD = A.VENDOR_CD                                        '
              + '            GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, B.SEQ,C.ACCT_CD,D.BIZSNO,D.VENDOR_NM '
              + '       ) a                                                                         '    
              + ' GROUP BY a.ACCT_CD, a.PUTIN_DTE, a.DEPT_CD, a.PUTIN_NO, a.VENDOR_CD, a.VENDOR_NM  ';

    Parameters.ParamByName('iCOST_UNT' ).Value  := ed_Dept.Text;
    Parameters.ParamByName('iDEPT_CD' ).Value   := ed_Dept.Text;
    Parameters.ParamByName('iFIS_DTE1').Value   := FormatDateTime('YYYYMMDD',dtp_from_dte.Date);
    Parameters.ParamByName('iFIS_DTE2').Value   := FormatDateTime('YYYYMMDD',dtp_to_dte.Date  );
    Parameters.ParamByName('iPUTIN_DTE1').Value := FormatDateTime('YYYYMMDD',dtp_from_dte.Date);
    Parameters.ParamByName('iPUTIN_DTE2').Value := FormatDateTime('YYYYMMDD',dtp_to_dte.Date  );
    
    // 계정코드
    if ed_AcctCD1.Text = '' then begin
      Parameters.ParamByName('iACCT_CD1').Value := '0';
      Parameters.ParamByName('iACCT_CD3').Value := '0';
    end
    else begin
      Parameters.ParamByName('iACCT_CD1').Value := ed_AcctCD1.Text;
      Parameters.ParamByName('iACCT_CD3').Value := ed_AcctCD1.Text;
    end;
    if ed_AcctCD1.Text = '' then begin
      Parameters.ParamByName('iACCT_CD2').Value := '9';
      Parameters.ParamByName('iACCT_CD4').Value := '9';
    end
    else begin
      Parameters.ParamByName('iACCT_CD2').Value := ed_AcctCD2.Text;
      Parameters.ParamByName('iACCT_CD4').Value := ed_AcctCD2.Text;
    end;

    Open;

    if IsEmpty then Exit;

    First;
    for iRow := 1 to RecordCount do begin
      // 월소계, 출력
      if (Copy(FieldByName('PUTIN_DTE').AsString,1,6) <> sOldMM) then begin
        // 소계 출력
        if sOldMM <> '' then begin
          sgd_data.RowCount := sgd_data.RowCount+1;
          sgd_data.Cells[3,sgd_data.RowCount-1] := FormatMaskText('####-##;0;', sOldMM) + '   월계';
          sgd_data.Cells[5,sgd_data.RowCount-1] := FormatFloat('#,##0', fjego_mony);
          sgd_data.Cells[6,sgd_data.RowCount-1] := FormatFloat('#,##0', fsac_mony );
          sgd_data.Cells[9,sgd_data.RowCount-1] := FormatFloat('#,##0', fog_mony  );

          fjego_mony := 0;
          fsac_mony  := 0;
          fog_mony   := 0;
        end;
        sOldMM := Copy(FieldByName('PUTIN_DTE').AsString,1,6);
      end;

      if sgd_data.Cells[3,1] <> '' then sgd_data.RowCount := sgd_data.RowCount+1;

      sgd_data.Cells[ 0, sgd_data.RowCount-1] := FormatMaskText('####-##-##;0;',FieldByName('PUTIN_DTE').AsString);
      sgd_data.Cells[ 1, sgd_data.RowCount-1] := FieldByName('DEPT_CD'  ).AsString;
      sgd_data.Cells[ 2, sgd_data.RowCount-1] := FieldByName('ACCT_CD'  ).AsString;
      sgd_data.Cells[ 3, sgd_data.RowCount-1] := FieldByName('PUTIN_NO' ).AsString;
      sgd_data.Cells[ 4, sgd_data.RowCount-1] := FieldByName('VENDOR_CD').AsString + ' ' + FieldByName('VENDOR_NM').AsString;
      sgd_data.Cells[ 5, sgd_data.RowCount-1] := FormatFloat('#,##0', FieldByName('JEGO_MONY').AsFloat);
      sgd_data.Cells[ 6, sgd_data.RowCount-1] := FormatFloat('#,##0', FieldByName('SAC_MONY' ).AsFloat);
      sgd_data.Cells[ 7, sgd_data.RowCount-1] := FormatMaskText('####-##-##;0;',FieldByName('RPLC_DTE' ).AsString);
      sgd_data.Cells[ 8, sgd_data.RowCount-1] := FormatMaskText('####-##-##;0;',FieldByName('OG_SCHDTE').AsString);
      sgd_data.Cells[ 9, sgd_data.RowCount-1] := FormatMaskText('####-##-##;0;',FieldByName('OG_DTE'   ).AsString);
      
      fjego_mony := fjego_mony + FieldByName('JEGO_MONY').AsFloat;
      fsac_mony  := fsac_mony  + FieldByName('SAC_MONY' ).AsFloat;
      if FieldByName('OG_DTE').AsString <> '' then fog_mony := fog_mony + FieldByName('SAC_MONY' ).AsFloat;

      Next;
    end;

    First;
    EnableControls;
  end;

  // 마지막 소계 출력
  if sOldMM <> '' then begin
    sgd_data.RowCount := sgd_data.RowCount+1;
    sgd_data.Cells[3,sgd_data.RowCount-1] := FormatMaskText('####-##;0;', sOldMM) + '   월계';
    sgd_data.Cells[5,sgd_data.RowCount-1] := FormatFloat('#,##0', fjego_mony);
    sgd_data.Cells[6,sgd_data.RowCount-1] := FormatFloat('#,##0', fsac_mony );
    sgd_data.Cells[9,sgd_data.RowCount-1] := FormatFloat('#,##0', fog_mony );
  end;
end;

procedure TGC1280S1.bbt_backClick(Sender: TObject);
begin
  if (ed_AcctCD1.Text <> '') and (ed_AcctCD2.Text <> '') and (ed_AcctCD1.Text = ed_AcctCD2.Text) then Exit;
  if not CDSet_mgtAcct.Bof then CDset_mgtAcct.Prior;
end;

procedure TGC1280S1.bbt_nextClick(Sender: TObject);
begin
  if (ed_AcctCD1.Text <> '') and (ed_AcctCD2.Text <> '') and (ed_AcctCD1.Text = ed_AcctCD2.Text) then Exit;
  if not CDSet_mgtAcct.Eof then CDset_mgtAcct.Next;
end;

procedure TGC1280S1.bbt_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC1280S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action  := caFree;
  GC1280S1 := nil;
end;

procedure TGC1280S1.bbt_print1Click(Sender: TObject);
begin
  try
    GC1280R1 := TGC1280R1.Create(Application);

    with GC1280R1.CDSet_gcslnpyt do begin
      Close;
      
      Parameters.ParamByName('iCOST_UNT' ).Value  := ed_Dept.Text;
      Parameters.ParamByName('iDEPT_CD' ).Value   := ed_Dept.Text;
      Parameters.ParamByName('iFIS_DTE1').Value   := FormatDateTime('YYYYMMDD',dtp_from_dte.Date);
      Parameters.ParamByName('iFIS_DTE2').Value   := FormatDateTime('YYYYMMDD',dtp_to_dte.Date  );
      Parameters.ParamByName('iPUTIN_DTE1').Value := FormatDateTime('YYYYMMDD',dtp_from_dte.Date);
      Parameters.ParamByName('iPUTIN_DTE2').Value := FormatDateTime('YYYYMMDD',dtp_to_dte.Date  );

      // 해당계정만 출력
      if Sender = bbt_print1 then begin
        Parameters.ParamByName('iACCT_CD1').Value := CDSet_mgtAcct.FieldByName('ACCT_CD').AsString;
        Parameters.ParamByName('iACCT_CD2').Value := CDSet_mgtAcct.FieldByName('ACCT_CD').AsString;
        Parameters.ParamByName('iACCT_CD3').Value := CDSet_mgtAcct.FieldByName('ACCT_CD').AsString;
        Parameters.ParamByName('iACCT_CD4').Value := CDSet_mgtAcct.FieldByName('ACCT_CD').AsString;
      end
      // 전체계정출력
      else if Sender = bbt_print2 then begin
        // 계정코드
        if ed_AcctCD1.Text = '' then begin
          Parameters.ParamByName('iACCT_CD1').Value := '0';
          Parameters.ParamByName('iACCT_CD3').Value := '0';
        end
        else begin
          Parameters.ParamByName('iACCT_CD1').Value := ed_AcctCD1.Text;
          Parameters.ParamByName('iACCT_CD3').Value := ed_AcctCD1.Text;
        end;
        if ed_AcctCD1.Text = '' then begin
          Parameters.ParamByName('iACCT_CD2').Value := '9';
          Parameters.ParamByName('iACCT_CD4').Value := '9';
        end
        else begin
          Parameters.ParamByName('iACCT_CD2').Value := ed_AcctCD2.Text;
          Parameters.ParamByName('iACCT_CD4').Value := ed_AcctCD2.Text;
        end;
      end;

      Open;
    end;
    
    GC1280R1.qrlbl_Term.Caption  := DateToStr(dtp_from_dte.Date) + ' - ' + DateToStr(dtp_to_dte.Date);
    GC1280R1.QuickRep1.Preview;
    
  finally
    GC1280R1 := nil;
    GC1280R1.Free;
  end;
end;

procedure TGC1280S1.bbt_ExcelClick(Sender: TObject);
begin
  GridToExcel(sgd_Data);
end;

procedure TGC1280S1.EnterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
end;

procedure TGC1280S1.FormCreate(Sender: TObject);
begin
  CDSet_mgtDept.Close;
  CDSet_mgtDept.Open;
  CDSet_mgtAcct.AfterScroll := nil;
  CDSet_mgtAcct.Close;
  CDSet_mgtAcct.Open;
  CDSet_Acct.Clone(CDSet_mgtAcct);
end;

end.
