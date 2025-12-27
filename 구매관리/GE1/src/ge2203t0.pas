unit GE2203T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   StdCtrls,
   Numedit,
   Grids,
   DBGrids,
   Mask,
   DBCtrls,
   Spin,
   Db,
   Buttons,
   ExtCtrls,
   Dialogs,
   ADODB;

type
   TGE2203S0 = class(TForm)
      Panel1: TPanel;
      btnClose: TBitBtn;
      btnPrint: TBitBtn;
      btnPreview: TBitBtn;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      DS2: TDataSource;
      Panel3: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label1: TLabel;
      stxType: TStaticText;
      SE1: TSpinEdit;
      BB_Find: TBitBtn;
      stx_DeptNm: TStaticText;
      DBEdit1: TDBEdit;
      DBEdit2: TDBEdit;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      DBGrid2: TDBGrid;
      DBGrid1: TDBGrid;
      edtSeqF: TNumEdit;
      edtSeqT: TNumEdit;
      edtOut: TEdit;
      rdoName: TRadioGroup;
      rdoSort: TRadioGroup;
      DS2203: TDataSource;
      Splitter1: TSplitter;
      CDSet2203_1: TADOQuery;
      CDSet2203: TADOQuery;
      CDSet2203CONT_M_NO: TStringField;
      CDSet2203A_CONT_SEND_CD: TStringField;
      CDSet2203A_DEPT_CD: TStringField;
      CDSet2203A_YR: TStringField;
      CDSet2203A_SEQ: TIntegerField;
      CDSet2203A_CONT_MONY: TBCDField;
      CDSet2203A_MTR_CNT: TIntegerField;
      CDSet2203A_VENDOR_CD: TStringField;
      CDSet2203A_CONT_DTE: TStringField;
      CDSet2203A_CONT_SDTE: TStringField;
      CDSet2203A_CONT_EDTE: TStringField;
      CDSet2203B_VENDOR_NM: TStringField;
      CDSet2203C_DEPT_NM: TStringField;
      CDSet2203_1OrdNum: TStringField;
      CDSet2203_1A_SEQ: TIntegerField;
      CDSet2203_1A_LINE_NO: TIntegerField;
      CDSet2203_1A_ASSET_CLS: TStringField;
      CDSet2203_1A_MTR_CD: TStringField;
      CDSet2203_1A_MTR_SUBCD: TStringField;
      CDSet2203_1A_ACCT_CD: TStringField;
      CDSet2203_1A_CASE_UNT: TStringField;
      CDSet2203_1A_CONV_QTY: TBCDField;
      CDSet2203_1A_CONT_POINT_QTY: TBCDField;
      CDSet2203_1A_PRC: TBCDField;
      CDSet2203_1A_MONY: TBCDField;
      CDSet2203_1TOT_MONY: TBCDField;
      CDSet2203_1B_MAKER_NM: TStringField;
      CDSet2203_1C_MTR_NM_KOR: TStringField;
      CDSet2203_1C_MTR_NM_ENG2: TStringField;
      CDSet2203_1C_SZ: TStringField;
      CDSet2203_1C_UNT: TStringField;
      CDSet2203_1D_ACCT_NM: TStringField;
      procedure btnCloseClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure btnPreviewClick(Sender: TObject);
      procedure BB_FindClick(Sender: TObject);
      procedure edtSeqFChange(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure edtOutExit(Sender: TObject);
      procedure DS2203DataChange(Sender: TObject; Field: TField);
      procedure edtSeqTKeyPress(Sender: TObject; var Key: Char);
      procedure edtOutKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE2203S0: TGE2203S0;

implementation

uses
   GE2203B0,
   DBT0,
   GEFunc,
   GEWait;

{$R *.DFM}

procedure TGE2203S0.FormCreate(Sender: TObject);
begin
   SE1.Value := StrToInt(FormatDateTime('YYYY', Date));
   stx_DeptNm.Caption := GetDeptNm(edtOut.Text);

end;

procedure TGE2203S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE2203S0 := nil;
end;

procedure TGE2203S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE2203S0.btnPreviewClick(Sender: TObject);
begin
   GE2203R0 := TGE2203R0.Create(Application);

   with GE2203R0 do
      begin
         with CDSet_ContSend do
            begin
               Active := False;
               SQL.Clear;
               SQL.Text := ' Select                                                      '
                  + '     A.ACCT_CD                            A_ACCT_CD       ,  '
                  + '     A.CONT_SEND_CD                       A_CONT_SEND_CD  ,  '
                  + '     A.DEPT_CD                            A_DEPT_CD       ,  '
                  + '     G.DEPT_NM                            C_DEPT_NM       ,  ' //2004-07-12
                  + '     A.YR                                 A_YR            ,  '
                  + '     A.SEQ                                A_SEQ           ,  '
                  + '     A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||CONVERT(VARCHAR,A.SEQ)   ContSendNo, '
                  + '     A.LINE_NO                            A_LINE_NO       ,  '
                  + '     A.ASSET_CLS                          A_ASSET_CLS     ,  '
                  + '     A.MTR_CD                             A_MTR_CD        ,  '
                  + '     A.MTR_SUBCD                          A_MTR_SUBCD     ,  '
                  + '     C.CASE_UNT                           A_CASE_UNT      ,  '
                  + '     isnull(A.CONV_QTY,1)                 A_CONV_QTY      ,  '
                  + '     A.CONT_POINT_QTY                     A_CONT_POINT_QTY,  '
                  + '     A.PRC                                A_PRC           ,  '
                  + '     A.MONY                               A_MONY          ,  '
                  + '     E.CONT_MONY                          TOT_MONY        ,  '
                  + '     B.MAKER_NM                           B_MAKER_NM      ,  '
                  + '     C.MTR_NM_KOR                         C_MTR_NM_KOR    ,  '
                  + '     isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR)   C_MTR_NM_ENG2   ,  '
                  + '     C.SZ                                 C_SZ            ,  '
                  + '     C.UNT                                C_UNT           ,  '
                  + '     E.VENDOR_CD                          E_VENDOR_CD     ,  '
                  + '     F.VENDOR_NM                          F_VENDOR_NM     ,  '
                  + '     E.CONT_DTE                           E_CONT_DTE      ,  '
                  + '     E.CONT_SDTE                          E_CONT_SDTE     ,  '
                  + '     E.CONT_EDTE                          E_CONT_EDTE     ,  '
                  + '     E.COMMENTS                           COMMENTS        ,  ' //2004-07-22비고추가
                  + '     D.ACCT_NM                            D_ACCT_NM          '
                  + ' from                                                        '
                  + '     GECDDETT A, GEMANCOT B, GEMTCDIT C,                     '
                  + '     GCCACCTT D, GECDCMNT E, GEVNDIFT F, CCDEPART G          ' //2004-07-12
                  + ' Where                                                       '
                  + '     D.ACCT_CD          = A.ACCT_CD                          '
                  + '     And A.MAKER_CD    *= B.MAKER_CD                         '
                  + '     And A.ASSET_CLS    = C.ASSET_CLS                        '
                  + '     And A.MTR_CD       = C.MTR_CD                           '
                  + '     And A.MTR_SUBCD    = C.MTR_SUBCD                        '
                  + '     and C.BUY_REQ_YN   = ''Y''                              '
                  + '     And A.CONT_SEND_CD = E.CONT_SEND_CD                     '
                  + '     And A.DEPT_CD      = E.DEPT_CD                          '
                  + '     And A.YR           = E.YR                               '
                  + '     And A.SEQ          = E.SEQ                              '
                  + '     And E.VENDOR_CD   *= F.VENDOR_CD                        '
                  + '     And G.DEPT_CD      = A.DEPT_CD                          ' //2004-07-12
               + '     And A.CONT_SEND_CD = :I_CONT_SEND_CD                    '
                  + '     And A.DEPT_CD      = :I_DEPT_CD                         '
                  + '     And A.YR           = :I_YR                              '
                  + '     And A.SEQ     between :I_SEQ_F                          '
                  + '                       and :I_SEQ_T                          ';

               case rdoName.ItemIndex of
                  0:
                     begin
                        QRDBText1.DataField := 'C_MTR_NM_KOR'; // 한글
                        case rdoSort.ItemIndex of
                           0: SQL.Add(' order by A.SEQ, A.ACCT_CD');
                           1: SQL.Add(' order by A.SEQ, A.LINE_NO');
                           2: SQL.Add(' order by A.SEQ, A.MTR_CD');
                        end;
                     end;
                  1:
                     begin
                        QRDBText1.DataField := 'C_MTR_NM_ENG2'; // 영문
                        case rdoSort.ItemIndex of
                           0: SQL.Add(' order by A.SEQ,A.ACCT_CD,C.MTR_NM_ENG2');
                           1: SQL.Add(' order by A.SEQ,A.LINE_NO,C.MTR_NM_ENG2');
                           2: SQL.Add(' order by A.SEQ,A.MTR_CD ,C.MTR_NM_ENG2');
                        end;
                     end;
               end;                               // case end;

               Parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
               Parameters.ParamByName('I_DEPT_CD').Value := edtOut.Text;
               Parameters.ParamByName('I_YR').Value := SE1.Text;
               Parameters.ParamByName('I_SEQ_F').Value := StrToInt(edtSeqF.Text);
               Parameters.ParamByName('I_SEQ_T').Value := StrToInt(edtSeqT.Text);

               Active := True;

               if stxType.Caption = 'H' then
                  begin
                     QRLabel6.Caption := '단가계약 품목 선납납품 지시서';
                     QRLabel6.Width := 377;
                     QRLabel6.Alignment := taCenter;
                     QRDBText6.Enabled := False;
                     QRDBText14.Enabled := False;
                     QRExpr2.Enabled := False;
                  end
               else
                  begin
                     QRLabel6.Caption := '단가계약 품목 납품 지시서';

                     QRLabel6.Width := 298;
                     QRLabel6.Alignment := taCenter;
                     QRDBText6.Enabled := True;
                     QRDBText14.Enabled := True;
                     QRExpr2.Enabled := True;
                  end;

            end;
      end;

   GE2203R0.QuickRep1.PrinterSettings.Copies := 2; (*두장씩출력하도록 수정*)
   if (TBitBtn(Sender).Name = 'btnPreview') then
      GE2203R0.QuickRep1.PreviewModal
   else
      GE2203R0.QuickRep1.Print;
   //   GE2203R0.Free;
end;

procedure TGE2203S0.BB_FindClick(Sender: TObject);
var
   bIsData: Boolean;
begin
   if (edtSeqF.Text = '') or (edtSeqT.Text = '') then
      begin
         MessageBox(Self.Handle, '납품지시번호를 입력하세요!!', '확인', mb_IconInformation);
         Exit;
      end;

   ShowWait(1);
   Application.ProcessMessages;

   with CDSet2203 do
      begin
         Active := False;
         SQL.Clear;
         SQL.Text := ' Select A.CONT_SEND_CD || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || CONVERT(VARCHAR,A.SEQ) CONT_M_NO , '
            + '        A.CONT_SEND_CD               A_CONT_SEND_CD ,  '
            + '        A.DEPT_CD                    A_DEPT_CD      ,  '
            + '        A.YR                         A_YR           ,  '
            + '        A.SEQ                        A_SEQ          ,  '
            + '        A.CONT_MONY                  A_CONT_MONY    ,  '
            + '        A.MTR_CNT                    A_MTR_CNT      ,  '
            + '        A.VENDOR_CD                  A_VENDOR_CD    ,  '
            + '        A.CONT_DTE                   A_CONT_DTE     ,  '
            + '        A.CONT_SDTE                  A_CONT_SDTE    ,  '
            + '        A.CONT_EDTE                  A_CONT_EDTE    ,  '
            + '        B.VENDOR_NM                  B_VENDOR_NM    ,  '
            + '        C.DEPT_NM                    C_DEPT_NM         '
            + '  from  GECDCMNT A, GEVNDIFT B, CCDEPART C             '
            + ' Where  C.DEPT_CD      = A.DEPT_CD                     '
            + '   and  B.VENDOR_CD    = A.VENDOR_CD                   '
            + '   and  A.CONT_SEND_CD = :I_CONT_SEND_CD               '
            + '   and  A.DEPT_CD      = :I_DEPT_CD                    '
            + '   and  A.YR           = :I_YR                         '
            + '   and  A.SEQ      between :I_SEQ1                     '
            + '                       and :I_SEQ2                     '
            + ' order by CONT_SEND_CD, DEPT_CD, YR, SEQ               ';

         Parameters.ParamByName('I_CONT_SEND_CD').Value := stxType.Caption;
         Parameters.ParamByName('I_DEPT_CD').Value := edtOut.Text;
         Parameters.ParamByName('I_YR').Value := SE1.Text;
         Parameters.ParamByName('I_SEQ1').Value := StrToIntDef(edtSeqF.Text, 0);
         Parameters.ParamByName('I_SEQ2').Value := StrToIntDef(edtSeqT.Text, 0);

         Active := True;

         bIsData := (RecordCount > 0);
         btnPrint.Enabled := bIsData;
         btnPreview.Enabled := bIsData;
      end;

   HideWait;
end;

procedure TGE2203S0.edtSeqFChange(Sender: TObject);
begin
   //   edtSeqT.Text := edtSeqF.Text;
end;

procedure TGE2203S0.edtOutExit(Sender: TObject);
begin
   stx_DeptNm.Caption := GetDeptNm(edtOut.Text);
end;

procedure TGE2203S0.DS2203DataChange(Sender: TObject; Field: TField);
begin
   if (CDSet2203.RecordCount <= 0) then
      Exit;

   with CDSet2203_1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' Select A.ACCT_CD || CONVERT(VARCHAR,A.SEQ) OrdNum  , '
            + '        A.SEQ                     A_SEQ           , '
            + '        A.LINE_NO                 A_LINE_NO       , '
            + '        A.ASSET_CLS               A_ASSET_CLS     , '
            + '        A.MTR_CD                  A_MTR_CD        , '
            + '        A.MTR_SUBCD               A_MTR_SUBCD     , '
            + '        A.ACCT_CD                 A_ACCT_CD       , '
            + '        C.CASE_UNT                A_CASE_UNT      , '
            + '        isnull(A.CONV_QTY,1)      A_CONV_QTY      , '
            + '        A.CONT_POINT_QTY          A_CONT_POINT_QTY, '
            + '        A.PRC                     A_PRC           , '
            + '        A.MONY                    A_MONY          , '
            + '        E.CONT_MONY               TOT_MONY        , '
            + '        B.MAKER_NM                B_MAKER_NM      , '
            + '        C.MTR_NM_KOR              C_MTR_NM_KOR    , '
            + '        C.MTR_NM_ENG2             C_MTR_NM_ENG2   , '
            + '        C.SZ                      C_SZ            , '
            + '        C.UNT                     C_UNT           , '
            + '        D.ACCT_NM                 D_ACCT_NM         '
            + '  from  GECDDETT A, GEMANCOT B, GEMTCDIT C,         '
            + '        GCCACCTT D, GECDCMNT E                      '
            + ' Where  D.ACCT_CD      = A.ACCT_CD                  '
            + '   And  A.MAKER_CD    *= B.MAKER_CD                 '
            + '   And  A.ASSET_CLS    = C.ASSET_CLS                '
            + '   And  A.MTR_CD       = C.MTR_CD                   '
            + '   And  A.MTR_SUBCD    = C.MTR_SUBCD                '
            + '   and  C.BUY_REQ_YN   = ''Y''                      '
            + '   And  A.CONT_SEND_CD = E.CONT_SEND_CD             '
            + '   And  A.DEPT_CD      = E.DEPT_CD                  '
            + '   And  A.YR           = E.YR                       '
            + '   And  A.SEQ          = E.SEQ                      '
            + '   And  A.CONT_SEND_CD = :I_CONT_SEND_CD            '
            + '   And  A.DEPT_CD      = :I_DEPT_CD                 '
            + '   And  A.YR           = :I_YR                      '
            + '   And  A.SEQ          = :I_SEQ                     ';
         with Parameters do
            begin
               ParamByName('I_CONT_SEND_CD').Value := CDSet2203.FieldByName('A_CONT_SEND_CD').AsString;
               ParamByName('I_DEPT_CD').Value := CDSet2203.FieldByName('A_DEPT_CD').AsString;
               ParamByName('I_YR').Value := CDSet2203.FieldByName('A_YR').AsString;
               ParamByName('I_SEQ').Value := CDSet2203.FieldByName('A_SEQ').AsInteger;
            end;
         Open;
      end;
end;

procedure TGE2203S0.edtSeqTKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      BB_FindClick(BB_Find);
end;

procedure TGE2203S0.edtOutKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      stx_DeptNm.Caption := GetDeptNm(edtOut.Text);

end;

end.
