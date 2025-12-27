unit GE9501T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      DBCtrls, StdCtrls, Buttons, Grids, DBGrids,
  ComCtrls, ExtCtrls, Dialogs,     ADODB;

type
  TGE9501S0 = class(TForm)
    bbt_Query3: TBitBtn;
    bbt_Exit3: TBitBtn;
    DSItem: TDataSource;
    DSSafe: TDataSource;
    DSSub: TDataSource;
    DSDate: TDataSource;
    stxDept: TStaticText;
    edtDept: TEdit;
    DS2: TDataSource;
    CDSetSafe: TADOQuery;
    CDSetDate: TADOQuery;
    CDSetSub: TADOQuery;
    CDSet2: TADOQuery;
    CDSet3: TADOQuery;
    CDSetDateA_ASSET_CLS: TStringField;
    CDSetDateA_MTR_CD: TStringField;
    CDSetDateA_MTR_SUBCD: TStringField;
    cboAcct: TComboBox;
    stxAcct: TStaticText;
    pgControl: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Label3: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    DTP: TDateTimePicker;
    PanelBottom: TPanel;
    btnPrint: TBitBtn;
    Bbt_Preview: TBitBtn;
    TabSheet3: TTabSheet;
    Splitter1: TSplitter;
    Panel3: TPanel;
    Label10: TLabel;
    Label8: TLabel;
    Label5: TLabel;
    SpeedButton1: TSpeedButton;
    Label17: TLabel;
    dtpFrom: TDateTimePicker;
    dtpTo: TDateTimePicker;
    Edit1: TEdit;
    DBGrid4: TDBGrid;
    Panel5: TPanel;
    Panel4: TPanel;
    Label9: TLabel;
    stcBefore: TStaticText;
    Panel6: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    stcIn: TStaticText;
    stcOut: TStaticText;
    stcCurr: TStaticText;
    stx_Total: TStaticText;
    DBGrid2: TDBGrid;
    CDSetItem: TADOQuery;
    DBGrid3: TDBGrid;
    CDSetItemA_ASSET_CLS: TStringField;
    CDSetItemB_ACCT_CD: TStringField;
    CDSetItemA_MTR_CD: TStringField;
    CDSetItemA_MTR_SUBCD: TStringField;
    CDSetItemB_MTR_NM_KOR: TStringField;
    CDSetItemB_SZ: TStringField;
    CDSetItemB_UNT: TStringField;
    CDSetItemB_VENDOR_CD: TStringField;
    CDSetItemD_VENDOR_NM: TStringField;
    CDSetItemA_DTE: TStringField;
    CDSetItemA_STOCK_QTY: TBCDField;
    CDSetItemA_PUTIN_QTY: TBCDField;
    CDSetItemA_TOUT_QTY: TBCDField;
    CDSetItemC_CURR_STCK_QTY: TBCDField;
    CDSetItemC_MON_AVR_USE: TBCDField;
    CDSetItemC_PROT_STCK: TBCDField;
    CDSetItemC_SOME_STCK: TBCDField;
    CDSetItemC_FIR_STCK_QTY: TBCDField;
    CDSetDateA_MTR_NM_KOR: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure pgControlChange(Sender: TObject);
    procedure bbt_Query3Click(Sender: TObject);
    procedure cboAcctClick(Sender: TObject);
    procedure DSDateDataChange(Sender: TObject; Field: TField);
    procedure edtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cboAcctKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure CDSet3AfterOpen(DataSet: TDataSet);
    procedure edtDeptExit(Sender: TObject);
    procedure CDSetSubAfterClose(DataSet: TDataSet);
    procedure CDSet3AfterClose(DataSet: TDataSet);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE9501S0: TGE9501S0;
  BEFOREQTY, TQTY, TMONY : DOUBLE;
implementation

uses MonAveUseT0, GEFunc , DBT0, DBT1, GE9501B0,   GEWait;
//   DModule3;

{$R *.DFM}


procedure TGE9501S0.FormCreate(Sender: TObject);
begin
   DTP.Date     := Date;
   dtpFrom.Date := Date;
   dtpTo.Date   := Date;
end;



procedure TGE9501S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GE9501S0 := nil;
   Action   := caFree;
end;



procedure TGE9501S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;



procedure TGE9501S0.pgControlChange(Sender: TObject);
begin
    case pgControl.ActivePage.TabIndex of
      0 :
        begin
            cboAcct.Visible := True;
            stxAcct.Visible := True;
            dtpFrom.Visible := False;
            dtpTo.Visible := False;
            Label1.Caption := '계정과목';
            PanelBottom.Visible := True;
        end;
      1 :
        begin
            cboAcct.Visible := False;
            stxAcct.Visible := False;
            dtpFrom.Visible := True;
            dtpTo.Visible := True;
            Label1.Caption := '기    간';
            PanelBottom.Visible := False;
        end;
    end;
end;




procedure TGE9501S0.bbt_Query3Click(Sender: TObject);
begin
    case pgControl.ActivePage.TabIndex of
      0 :
        begin
            if (edtDept.text = '') or (cboAcct.Text = '') then
            begin
              MessageBox(Self.Handle, '부서, 계정과목을 입력하세요.', '선납재고현황', mb_IconInformation);
              Exit;
            end;
        end;
      1 :
        begin
            if (edtDept.text = '') THEN begin
              MessageBox(Self.Handle, '부서를 입력하세요.', '기간별 선납 입출고현황', mb_IconInformation);
              exit;
            end;
        end;
    end;


   ShowWait(1);
   Application.ProcessMessages;

   case pgControl.ActivePage.TabIndex of
     0 : begin
//          CDSetItem.DisableControls;
          CDSetItem.Active := False;
          CDSetItem.SQL.Clear;
          CDSetItem.SQL.Text := '    SELECT  A.ASSET_CLS                 A_ASSET_CLS,          '
                              + '            B.ACCT_CD                   B_ACCT_CD,            '
                              + '            A.MTR_CD                    A_MTR_CD,             '
                              + '            A.MTR_SUBCD                 A_MTR_SUBCD,          '
                              + '            B.MTR_NM_KOR                B_MTR_NM_KOR,         '
                              + '            B.SZ                        B_SZ,                 '
                              + '            B.UNT                       B_UNT,                '
                              + '            B.VENDOR_CD                 B_VENDOR_CD,          '
                              + '            D.VENDOR_NM                 D_VENDOR_NM,          '
                              + '            A.DTE                       A_DTE,                '
                              + '            isnull(A.STOCK_QTY,0)       A_STOCK_QTY,          '
                              + '            isnull(A.PUTIN_QTY,0)       A_PUTIN_QTY,          '
                              + '            isnull(A.TOUT_QTY,0)        A_TOUT_QTY,           '
                              + '            isnull(C.CURR_STCK_QTY,0)   C_CURR_STCK_QTY,      '
                              + '            C.MON_AVR_USE               C_MON_AVR_USE,        '
                              + '            C.PROT_STCK                 C_PROT_STCK,          '
                              + '            C.SOME_STCK                 C_SOME_STCK,          '
                              + '            isnull(C.FIR_STCK_QTY,0)    C_FIR_STCK_QTY        '
                              + '       FROM GESSTMTT A, GEMTCDIT B, GEMDPSRT C,GEVNDIFT D     '
                              + '     WHERE A.ASSET_CLS              = C.ASSET_CLS              '
                              + '        AND A.MTR_CD                = C.MTR_CD                '
                              + '        AND A.MTR_SUBCD             = C.MTR_SUBCD             '
                              + '        AND B.PREORDER_YN           = ''Y''                   '
                              + '        AND A.MTR_CD                = B.MTR_CD                '
                              + '        AND A.ASSET_CLS             = B.ASSET_CLS             '
                              + '        AND A.MTR_SUBCD             = B.MTR_SUBCD             '
                              + '        AND B.VENDOR_CD             = D.VENDOR_CD             '
                              + '        AND B.ACCT_CD               = :I_ACCT_CD              '
                              + '        AND B.MGT_DEPT              = :I_MGT_DEPT             '
                              + '        AND A.DTE                   =(SELECT MAX(DTE)         '
                              + '                                        FROM GESSTMTT B       '
                              + '                                       WHERE B.MTR_CD    = B.MTR_CD    '
                              + '                                         AND B.ASSET_CLS = B.ASSET_CLS '
                              + '                                         AND B.MTR_SUBCD = B.MTR_SUBCD '
                              + '                                         AND B.DTE      <= :I_DTE )    '
                              + '     Order   By A.MTR_CD                                               ';

          with CDSetItem.Parameters do begin
            ParamByName('I_MGT_DEPT').Value := edtDept.Text;
            ParamByName('I_ACCT_CD').Value  := cboAcct.Text;
            ParamByName('I_DTE').Value      := FormatDateTime('YYYY-MM-DD', DTP.Date);
          end;
          CDSetItem.Active := True;
      end;
      1 :
        begin
         //CDSetSub.Close ;
         //CDSet3.Close;
         CDSetDate.Active := False;
         CDSetDate.SQL.Clear;
         CDSetDate.SQL.Text := ' SELECT  /*+ Rule */                           '
                             + '         distinct                              '
                             + '         A.ASSET_CLS        A_ASSET_CLS,       '
                             + '         A.MTR_CD           A_MTR_CD   ,       '
                             + '         A.MTR_SUBCD        A_MTR_SUBCD,       '
                             + '         A.MTR_NM_KOR       A_MTR_NM_KOR       '
                             + '   FROM GEMTCDIT A, GESSTMTT B                 '
                             + '  WHERE A.PREORDER_YN  = ''Y''                 '
                             + '    AND A.ASSET_CLS    = B.ASSET_CLS           '
                             + '    AND A.MTR_CD       = B.MTR_CD              '
                             + '    AND A.MTR_SUBCD    = B.MTR_SUBCD           '
                             + '    AND A.MGT_DEPT     = :I_MGT_DEPT           '
                             + '    AND B.DTE BETWEEN :I_DTE_F AND :I_DTE_T    ';
        with CDSetDate.Parameters do begin
            ParamByName('I_MGT_DEPT').Value := edtDept.Text;
            ParamByName('I_DTE_F').Value    := DateToStr(dtpFrom.Date);
            ParamByName('I_DTE_T').Value    := DateToStr(dtpTo.Date);
         end;
         CDSetDate.Active := True;
     end;
   end; { case end }
   HideWait;
end;




procedure TGE9501S0.cboAcctClick(Sender: TObject);
begin
    stxAcct.Caption := '';
    CDSet2.Active := False;
    CDSet2.Parameters.ParamByName('I_ACCT_CD').value := cboAcct.Text;
    CDSet2.Active := True;
    stxAcct.Caption := CDSet2.FieldByName('ACCT_NM').AsString;
end;



procedure TGE9501S0.DSDateDataChange(Sender: TObject; Field: TField);
VAR
A, B : DOUBLE;
cIn, cOut : Currency;
begin
    if (CDSetDate.RecordCount <= 0) then Exit;

    CDSet3.Active := false;
    (*전일재고량*)
    CDSet3.SQL.Clear;
    CDSet3.SQL.Text := ' SELECT A.DTE                   DTE,                   '
                     + '        A.B_M_STCK_QTY          B_M_STCK_QTY           '
                     + ' FROM GEMTSTDT A                                       '
                     + ' WHERE A.MTR_CD = :I_MTR_CD                            '
                     + '   AND A.MTR_SUBCD = :I_MTR_SUBCD                      '
                     + '   AND A.ASSET_CLS = :I_ASSET_CLS                      '
                     + '   AND A.DTE = (SELECT MAX(DTE)                        '
                     + '                  FROM GEMTSTDT B                      '
                     + '                 WHERE A.ASSET_CLS = B.ASSET_CLS       '
                     + '                   AND A.MTR_CD = B.MTR_CD             '
                     + '                   AND A.MTR_SUBCD = B.MTR_SUBCD       '
                     + '                   AND DTE < :I_DTE_F )                ';
    with CDSet3.Parameters do begin
      ParamByName('I_ASSET_CLS').Value := CDSetDate.FieldByName('A_ASSET_CLS').asstring;
      ParamByName('I_MTR_CD').Value    := CDSetDate.FieldByName('A_MTR_CD').asstring;
      ParamByName('I_MTR_SUBCD').Value := CDSetDate.FieldByName('A_MTR_SUBCD').asstring;
      ParamByName('I_DTE_F').Value     := FormatDateTime('YYYY-MM-DD',Dtpfrom.Date);
    end;
    CDSet3.Active := True;

    (*기간별입출고현황조회*)
    CDSetsub.Active := False;
    CDSetsub.SQL.clear;
    CDSetsub.SQL.Text := ' select  /*+first_rows*/                                         '
                       + '         A.PUTIN_DTE                                  DTE,       '
                       + '         A.VENDOR_CD                                  DEPT_CD,   '
                       + '         A.PRE_PUTIN_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ)  SUB_DOC_NO,  '
                       + '         B.QTY                                        I_QTY,     '
                       + '         convert(numeric(12,2),0  )                   O_QTY,     '
                       + '         convert(numeric(12,2),0.0)                   T_QTY      '
                       + '   from GESINCMT A, GESINDET B                                   '
                       + '   Where A.PRE_PUTIN_CD = B.PRE_PUTIN_CD                         '
                       + '     And A.DEPT_CD   = B.DEPT_CD                                 '
                       + '     And A.YR        = B.YR                                      '
                       + '     And A.SEQ       = B.SEQ                                     '
                       + '     And A.DEPT_CD   like  :I_DEPT_CD                            '
                       + '     And B.ASSET_CLS = :I_ASSET_CLS                              '
                       + '     And B.MTR_CD    = :I_MTR_CD                                 '
                       + '     And B.MTR_SUBCD = :I_MTR_SUBCD                              '
                       + '     And A.PUTIN_DTE between :I_DTE_F and :I_DTE_T               '
                       + '   UNION ALL                                                     '
                       + '   select                                                        '
                       + '          B.TOUT_DTE                                  DTE,       '
                       + '          B.RECE_DEPT_CD                              DEPT_CD,   '
                       + '          B.PRE_TOUT_CD||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(varchar,B.SEQ) SUB_DOC_NO, '
                       + '          convert(numeric(12,2),0)                    I_QTY,     '
                       + '          A.QTY                                       QTY2,      '
                       + '          convert(numeric(12,2),0.0)                  T_QTY      '
                       + '   from GESOTDET A, GESOTCMT B                                   '
                       + '   Where A.PRE_TOUT_CD  = B.PRE_TOUT_CD                          '
                       + '     And A.DEPT_CD   = B.DEPT_CD                                 '
                       + '     And A.YR        = B.YR                                      '
                       + '     And A.SEQ       = B.SEQ                                     '
                       + '     And A.DEPT_CD   like :I_DEPT_CD1                            '
                       + '     And A.ASSET_CLS = :I_ASSET_CLS1                             '
                       + '     And A.MTR_CD    = :I_MTR_CD1                                '
                       + '     And A.MTR_SUBCD = :I_MTR_SUBCD1                             '
                       + '     And B.TOUT_DTE between :I_DTE_F1 and :I_DTE_T1              '
                       + '   order by  DTE,SUB_DOC_NO,DEPT_CD                              ';

    with CDSetsub.Parameters do
    begin
      if Trim(edtDept.Text) = '' then
         ParamByName('I_DEPT_CD').value := '%'
      else
         ParamByName('I_DEPT_CD').value := edtDept.Text;

      ParamByName('I_ASSET_CLS').value := CDSetDate.FieldByName('A_ASSET_CLS').asstring;
      ParamByName('I_MTR_CD').value := CDSetDate.FieldByName('A_MTR_CD').asstring;
      ParamByName('I_MTR_SUBCD').value := CDSetDate.FieldByName('A_MTR_SUBCD').asstring;
      ParamByName('I_DTE_F').value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);
      ParamByName('I_DTE_T').value := FormatDateTime('YYYY-MM-DD', Dtpto.Date);

      if Trim(edtDept.Text) = '' then
         ParamByName('I_DEPT_CD1').value := '%'
      else
         ParamByName('I_DEPT_CD1').value := edtDept.Text;

      ParamByName('I_ASSET_CLS1').value := CDSetDate.FieldByName('A_ASSET_CLS').asstring;
      ParamByName('I_MTR_CD1').value := CDSetDate.FieldByName('A_MTR_CD').asstring;
      ParamByName('I_MTR_SUBCD1').value := CDSetDate.FieldByName('A_MTR_SUBCD').asstring;
      ParamByName('I_DTE_F1').value := FormatDateTime('YYYY-MM-DD', Dtpfrom.Date);
      ParamByName('I_DTE_T1').value := FormatDateTime('YYYY-MM-DD', Dtpto.Date);
    end;
    CDSetsub.Active := True;

    cIn  := 0;
    cOut := 0;


      with CDSetSub do begin
      First;
      while not(EOF) do
      begin
        A := TQTY + FieldByName('I_QTY').AsFloat - FieldByName('O_QTY').AsFloat;
        //B := TMONY + FieldByName('PUTIN_MONY').AsFloat - FieldByName('TOUT_MONY').AsFloat;
        TQTY := A;
        //TMONY := B;

        Edit;
        //IF cdSETSUB.STATE <> DSEDIT THEN  CDSetsub.Edit;
        FieldByName('T_QTY').Value := TQTY;
        //FieldByName('T_MONY').Value := TMONY;
        Post;
        cIn  := cIn + CDSETSUB.FieldByName('I_QTY').Value;
        cOut := cOut + CDSETSUB.FieldByName('O_QTY').Value;
        Next;
      end;

      END;
      stcIn.Caption     := formatcurr('#,##0', cIn);
      stcOut.Caption    := formatcurr('#,##0', cOut);
      stcCurr.Caption   := formatcurr('#,##0', cIn - cOut);
      stx_Total.Caption := formatcurr('#,##0', cIn + BEFOREQTY - cOut);
end;


procedure TGE9501S0.edtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

    if key = VK_RETURN then
    BEGIN
       edtDeptExit(Sender);
    END;
end;



procedure TGE9501S0.cboAcctKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key = VK_RETURN then cboAcctClick(Sender);
end;



procedure TGE9501S0.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key = VK_RETURN then SpeedButton1Click(Sender);
end;


procedure TGE9501S0.SpeedButton1Click(Sender: TObject);
begin
    if CDSetDate.active = true then
    CDSETDATE.Locate('A_MTR_CD', TRIM(EDIT1.TEXT), []);
end;

procedure TGE9501S0.FormShow(Sender: TObject);
begin
  pgControl.ActivePage := TabSheet1;
end;

procedure TGE9501S0.BitBtn1Click(Sender: TObject);
begin 
  if (MonAveUseS0 = nil) then
    Application.CreateForm(TMonAveUseS0, MonAveUseS0)
  else
    BringWindowToTop(MonAveUseS0.Handle);

end;

procedure TGE9501S0.Bbt_PreviewClick(Sender: TObject);
begin
  if (edtDept.text = '') or (cboAcct.Text = '') then begin
    MessageBox(Self.Handle, '부서, 계정과목을 입력하세요.', '선납물품재고현황', mb_IconInformation);
    Exit;
  end;

  Application.ProcessMessages;
  GE9501R0 := TGE9501R0.Create(Application);

  bbt_Query3Click(Sender);   //2004-04-22 자체 active하지 않고. 조회버튼 클릭이벤트 태움
  {
  ShowWait(1);
  CDSetSafe.Active := False;
  with EPSafe.SelectRPC.Params do begin
    ParamByName('I_MGT_DEPT').Value := edtDept.Text;
    ParamByName('I_ACCT_CD').Value  := cboAcct.Text;
    ParamByName('I_DTE').Value      := FormatDateTime('YYYY-MM-DD', Date);
  end;
  CDSetSafe.Active := True;
  HideWait;
  }


  if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE9501R0.QuickRep1.PreviewModal
  else
     GE9501R0.QuickRep1.Print;

  GE9501R0.Close;

end;

procedure TGE9501S0.CDSet3AfterOpen(DataSet: TDataSet);
begin
    if CDSET3.RecordCount = 0 then
    begin
       BEFOREQTY := 0;
       stcBefore.Caption := '0';
       //stcbeforekemak.Caption := '0';
       TQTY := 0;
       TMONY := 0;
    end
    else begin
       BEFOREQTY := CDSet3.FieldByName('B_M_STCK_QTY').Value;
       stcBefore.Caption := formatfloat('#,##0', CDSet3.FieldByName('B_M_STCK_QTY').Value);
       //stcbeforekemak.Caption := formatfloat('#,##0', CDSet3.FieldByName('SUM_MONY').Value);
       TQTY := CDSet3.FieldByName('B_M_STCK_QTY').AsFloat;
       //TMONY := CDSet3.FieldByName('SUM_MONY').AsFloat;
    end;
end;

procedure TGE9501S0.edtDeptExit(Sender: TObject);
begin
   if edtDept.Text = '' then exit;

   with DM1 do
   begin
       CDSet_Eqal.Active := False;
       CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := edtDept.Text;
       CDSet_Eqal.Active := True;
       stxDept.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;

       CDSet_ACCT_CD.Active := False;
       CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := edtDept.text;
       CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14             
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

procedure TGE9501S0.CDSetSubAfterClose(DataSet: TDataSet);
begin
   stcIn.Caption      := '0';
   stcOut.Caption     := '0';
   stcCurr.Caption    := '0';
   stx_Total.Caption  := '0';
end;

procedure TGE9501S0.CDSet3AfterClose(DataSet: TDataSet);
begin
   stcBefore.Caption := '0';
   //stcbeforekemak.Caption := '0';
end;

end.

