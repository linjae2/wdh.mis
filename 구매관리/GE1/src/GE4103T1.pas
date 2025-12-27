unit GE4103T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons;

type
  TGE4103S1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    rg_BackCls: TRadioGroup;
    Label1: TLabel;
    Panel8: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    stx_Cls: TStaticText;
    ed_Seq: TEdit;
    ed_Yr: TEdit;
    ed_Dept: TEdit;
    Label22: TLabel;
    rg_PrintOrder: TRadioGroup;
    rg_PrintOrder2: TRadioGroup;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    BitBtn3: TBitBtn;
    Label2: TLabel;
    Label3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rg_BackClsClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4103S1: TGE4103S1;

implementation

uses DBT1, GEWait,  GeFunc, GE4103B0, // GE4503B0, GE4107T0, GE1107B0, GE1107B1,
  GE4103B1, GE4103B2, GE4103B3;

{$R *.DFM}

procedure TGE4103S1.FormCreate(Sender: TObject);
begin
  ed_Dept.Text := GetDept(s_UserId);
  ed_Yr.Text := Copy(DateToStr(Date),1,4);
end;

procedure TGE4103S1.BitBtn3Click(Sender: TObject);
begin
  Close;
end;

procedure TGE4103S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GE4103S1 := nil;
  Action := Cafree;
end;

procedure TGE4103S1.bbt_PreviewClick(Sender: TObject);
var
   i : Integer;
begin
  if ed_Seq.Text = '' then
  begin
    MessageDlg('반납번호를 입력하십시요.!!', mtWarning, [mbOK],0);
    Exit;
  end;

  ShowWait(7);
  Application.ProcessMessages;

  GE4103R0 := TGE4103R0.Create(Application);
  GE4103R1 := TGE4103R1.Create(Application);

  if not(DM1.CDS164.Active) then DM1.CDS164.Open;

  with GE4103R0, GE4103R1 do
  begin
    with DM1.CDSet_Back do
    begin
      Active := False;
      case rg_BackCls.ItemIndex of
       0 : begin
              (*반납입고(잉여)*)
              SQL.Clear;
              SQL.Text := ' Select A.PUTIN_CLS          CLS,                                  '
                        + '        A.DEPT_CD            MGT_DEPT,                             '
                        + '        A.YR                 YR,                                   '
                        + '        A.SEQ                SEQ,                                  '
                        + '        A.LINE_NO            LINE_NO,                              '
                        + '        A.ASSET_CLS          ASSET_CLS,                            '
                        + '        A.MTR_CD             MTR_CD,                               '
                        + '        A.MTR_SUBCD          MTR_SUBCD,                            '
                        + '        A.QTY                QTY,                                  '
                        + '        D.PUTIN_DTE          DTE,                                  '
                        + '        D.SEND_DEPT_CD       USE_DEPT,                             '
                        + '        E.DEPT_NM            USE_DEPT_NM,                          '
                        + '        C.MTR_NM_KOR         MTR_NM_KOR,                           '
                        + '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG2,            '
                        + '        C.FRM_CLS            FRM_CLS,                              '
                        + '        C.DRUG_CLS           DRUG_CLS,                             '
                        + '        C.SZ                 SZ,                                   '
                        + '        C.UNT                UNT,                                  '
                        + '        C.ACCT_CD            ACCT_CD,                              '
                        + '        isnull(B.B_M_STCK_QTY,0)        CURR_QTY,                  '
                        + '        D.BACK_RSN 			BACK_RSN                                  '
                        + '  From  GEMDPIDT A, GEMTSTDT B, GEMTCDIT C, GEMDPICT D, CCDEPART E '
                        + ' Where A.ASSET_CLS    = B.ASSET_CLS                                '
                        + '   And A.MTR_CD       = B.MTR_CD                                   '
                        + '   And A.MTR_SUBCD    = B.MTR_SUBCD                                '
                        + '   And A.ASSET_CLS    = C.ASSET_CLS                                '
                        + '   And A.MTR_CD       = C.MTR_CD                                   '
                        + '   And A.MTR_SUBCD    = C.MTR_SUBCD                                '
                        + '   And C.BUY_REQ_YN   = ''Y''                                      '
                        + '   And A.PUTIN_CLS      = D.PUTIN_CLS                              '
                        + '   And A.DEPT_CD      = D.DEPT_CD                                  '
                        + '   And A.YR           = D.YR                                       '
                        + '   And A.SEQ          = D.SEQ                                      '
                        + '   And D.SEND_DEPT_CD = E.DEPT_CD                                  '
                        + '   And A.PUTIN_CLS    = ''C''                                      '
                        + '   And A.DEPT_CD      = :I_DEPT_CD                                 '
                        + '   And A.YR           = :I_YR                                      '
                        + '   And A.SEQ          = :I_SEQ                                     '
                        + '   And B.DTE          = (select Max(AA.DTE)                        '
                        + ' 		                  from GEMTSTDT AA                              '
                        + ' 		                 Where AA.ASSET_CLS  = A.ASSET_CLS              '
                        + '    		               And AA.MTR_CD     = A.MTR_CD                  '
                        + '                     And AA.MTR_SUBCD  = A.MTR_SUBCD               '
                        + '   	                 And AA.DTE   <= D.PUTIN_DTE )                 ' ;


             Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
             Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
             Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);

             GE4103R0.QRLabel3.Enabled  := False; {인수자}
             GE4103R1.QRLabel3.Enabled  := False; {인수자}

             QRLabel7.Enabled  := True; { 한줄 보이기}
             QRLabel17.Enabled := True; { " }
             QRShape12.Enabled := True; { " }
             QRShape3.Enabled  := True; { " }
             QRShape15.Enabled := True; { " }
           end;
       1 : begin
             GE4103R2 := TGE4103R2.Create(Application);
             GE4103R3 := TGE4103R3.Create(Application);
             (*반납동시불출(잉여)*)
             SQL.Clear;
             SQL.Text := ' Select A.TOUT_CLS               CLS,                               '
                       + '        A.DEPT_CD                MGT_DEPT,                          '
                       + '        A.YR                     YR,                                '
                       + '        A.SEQ                    SEQ,                               '
                       + '        A.LINE_NO                LINE_NO,                           '
                       + '        A.ASSET_CLS              ASSET_CLS,                         '
                       + '        A.MTR_CD                 MTR_CD,                            '
                       + '        A.MTR_SUBCD              MTR_SUBCD,                         '
                       + '        A.QTY                    QTY,                               '
                       + '        D.TOUT_DTE               DTE,                               '
                       + '        D.RECE_DEPT_CD           USE_DEPT,                          '
                       + '        E.DEPT_NM                USE_DEPT_NM,                       '
                       + '        C.MTR_NM_KOR             MTR_NM_KOR,                        '
                       + '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG2,             '
                       + '        C.FRM_CLS                FRM_CLS,                           '
                       + '        C.DRUG_CLS               DRUG_CLS,                          '
                       + '        C.SZ                     SZ,                                '
                       + '        C.UNT                    UNT,                               '
                       + '        C.ACCT_CD                ACCT_CD,                           '
                       + '        isnull(B.B_M_STCK_QTY,0)         CURR_QTY,                  '
                       + '        D.BACK_RSN                       BACK_RSN                   '
                       + '  From  GEMDPODT A, GEMTSTDT B, GEMTCDIT C, GEMDPOCT D, CCDEPART E  '
                       + ' Where  A.ASSET_CLS    = B.ASSET_CLS                                '
                       + '   And  A.MTR_CD       = B.MTR_CD                                   '
                       + '   And  A.MTR_SUBCD    = B.MTR_SUBCD                                '
                       + '   And  A.ASSET_CLS    = C.ASSET_CLS                                '
                       + '   And  A.MTR_CD       = C.MTR_CD                                   '
                       + '   And  A.MTR_SUBCD    = C.MTR_SUBCD                                '
                       + '   And  C.BUY_REQ_YN   = ''Y''                                      '
                       + '   And  A.TOUT_CLS     = D.TOUT_CLS                                 '
                       + '   And  A.DEPT_CD      = D.DEPT_CD                                  '
                       + '   And  A.YR           = D.YR                                       '
                       + '   And  A.SEQ          = D.SEQ                                      '
                       + '   And  D.RECE_DEPT_CD = E.DEPT_CD                                  '
                       + '   And  A.TOUT_CLS     = ''C''                                      '
                       + '   And  A.DEPT_CD      = :I_DEPT_CD                                 '
                       + '   And  A.YR           = :I_YR                                      '
                       + '   And  A.SEQ          = :I_SEQ                                     '
                       + '   And  B.DTE          = (select Max(AA.DTE)                        '
                       + '                            from GEMTSTDT AA                        '
                       + '                           Where AA.ASSET_CLS  = A.ASSET_CLS        '
                       + '                             And AA.MTR_CD     = A.MTR_CD           '
                       + '                             And AA.MTR_SUBCD  = A.MTR_SUBCD        '
                       + '                             And AA.DTE       <= D.TOUT_DTE )       '
                       + '                                                                    ';
             Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
             Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
             Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);

             GE4103R0.QRLabel3.Enabled := False; {인수자}
             GE4103R1.QRLabel3.Enabled := False; {인수자}

             QRLabel7.Enabled  := True; { 한줄 보이기}
             QRLabel17.Enabled := True; { " }
             QRShape12.Enabled := True; { " }
             QRShape3.Enabled  := True; { " }
             QRShape15.Enabled := True; { " }
           end;
       2 : begin { 반납 불출(거래처) }
              SQL.Clear;
              SQL.Text := ' Select A.TOUT_CLS                 CLS,                            '
                        + '        A.DEPT_CD                  MGT_DEPT,                       '
                        + '        A.YR                       YR,                             '
                        + '        A.SEQ                      SEQ,                            '
                        + '        A.LINE_NO                  LINE_NO,                        '
                        + '        A.ASSET_CLS                ASSET_CLS,                      '
                        + '        A.MTR_CD                   MTR_CD,                         '
                        + '        A.MTR_SUBCD                MTR_SUBCD,                      '
                        + '        A.QTY                      QTY,                            '
                        + '        D.TOUT_DTE                 DTE,                            '
                        + '        D.RECE_DEPT_CD             USE_DEPT,                       '
                        + '        E.VENDOR_NM                USE_DEPT_NM,                    '
                        + '        C.MTR_NM_KOR               MTR_NM_KOR,                     '
                        + '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG2,            '
                        + '        C.FRM_CLS                  FRM_CLS,                        '
                        + '        C.DRUG_CLS                 DRUG_CLS,                       '
                        + '        C.SZ                       SZ,                             '
                        + '        C.UNT                      UNT,                            '
                        + '        C.ACCT_CD                  ACCT_CD,                        '
                        + '        isnull(B.B_M_STCK_QTY,0)   CURR_QTY,                       '
                        + '        D.BACK_RSN                 BACK_RSN                        '
                        + '  From  GEMDPODT A, GEMTSTDT B, GEMTCDIT C, GEMDPOCT D, GEVNDIFT E '
                        + ' Where A.ASSET_CLS    = B.ASSET_CLS                                '
                        + '   And A.MTR_CD       = B.MTR_CD                                   '
                        + '   And A.MTR_SUBCD    = B.MTR_SUBCD                                '
                        + '   And A.ASSET_CLS    = C.ASSET_CLS                                '
                        + '   And A.MTR_CD       = C.MTR_CD                                   '
                        + '   And A.MTR_SUBCD    = C.MTR_SUBCD                                '
                        + '   And C.BUY_REQ_YN   = ''Y''                                      '
                        + '   And A.TOUT_CLS     = D.TOUT_CLS                                 '
                        + '   And A.DEPT_CD      = D.DEPT_CD                                  '
                        + '   And A.YR           = D.YR                                       '
                        + '   And A.SEQ          = D.SEQ                                      '
                        + '   And D.RECE_DEPT_CD *= E.VENDOR_CD                               '
                        + '   And A.TOUT_CLS     = ''C''                                      '
                        + '   And A.DEPT_CD      = :I_DEPT_CD                                 '
                        + '   And A.YR           = :I_YR                                      '
                        + '   And A.SEQ          = :I_SEQ                                     '
                        + '   And B.DTE          = (select Max(AA.DTE)                        '
                        + '                           from GEMTSTDT AA                        '
                        + '                          Where  AA.ASSET_CLS  = A.ASSET_CLS       '
                        + '                            And  AA.MTR_CD     = A.MTR_CD          '
                        + '                            And  AA.MTR_SUBCD  = A.MTR_SUBCD       '
                        + '                            And  AA.DTE       <= D.TOUT_DTE )      '
                        + '   And D.BACK_RSN IS NOT NULL                                      ';
             Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
             Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
             Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);

             GE4103R0.QRLabel3.Enabled := True; {인수자}
             GE4103R1.QRLabel3.Enabled := True; {인수자}

             GE4103R0.QRLabel7.Enabled  := False; { 한줄 감추기}
             GE4103R0.QRLabel17.Enabled := False; { " }
             GE4103R0.QRShape12.Enabled := False; { " }
             GE4103R0.QRShape3.Enabled  := False; { " }
             GE4103R0.QRShape15.Enabled := False; { " }

             GE4103R1.QRLabel7.Enabled  := False; { 한줄 감추기}
             GE4103R1.QRLabel17.Enabled := False; { " }
             GE4103R1.QRShape12.Enabled := False; { " }
             GE4103R1.QRShape3.Enabled  := False; { " }
             GE4103R1.QRShape15.Enabled := False; { " }
           end;
   3 : begin {선납 반납 불출(거래처) }
              SQL.Clear;
              SQL.Text := ' Select A.PRE_TOUT_CD              CLS,                            '
                        + '        A.DEPT_CD                  MGT_DEPT,                       '
                        + '        A.YR                       YR,                             '
                        + '        A.SEQ                      SEQ,                            '
                        + '        A.LINE_NO                  LINE_NO,                        '
                        + '        A.ASSET_CLS                ASSET_CLS,                      '
                        + '        A.MTR_CD                   MTR_CD,                         '
                        + '        A.MTR_SUBCD                MTR_SUBCD,                      '
                        + '        A.QTY                      QTY,                            '
                        + '        D.TOUT_DTE                 DTE,                            '
                        + '        D.RECE_DEPT_CD             USE_DEPT,                       '
                        + '        E.VENDOR_NM                USE_DEPT_NM,                    '
                        + '        C.MTR_NM_KOR               MTR_NM_KOR,                     '
                        + '        isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR) MTR_NM_ENG2,            '
                        + '        C.FRM_CLS                  FRM_CLS,                        '
                        + '        C.DRUG_CLS                 DRUG_CLS,                       '
                        + '        C.SZ                       SZ,                             '
                        + '        C.UNT                      UNT,                            '
                        + '        C.ACCT_CD                  ACCT_CD,                        '
                        + '        isnull(B.STOCK_QTY,0)   CURR_QTY,                       '
                        + '        D.RSNCD                 BACK_RSN                        '
                        + '  From  GESOTDET A, GESSTMTT B, GEMTCDIT C, GESOTCMT D, GEVNDIFT E '
                        + ' Where A.ASSET_CLS    = B.ASSET_CLS                                '
                        + '   And A.MTR_CD       = B.MTR_CD                                   '
                        + '   And A.MTR_SUBCD    = B.MTR_SUBCD                                '
                        + '   And A.ASSET_CLS    = C.ASSET_CLS                                '
                        + '   And A.MTR_CD       = C.MTR_CD                                   '
                        + '   And A.MTR_SUBCD    = C.MTR_SUBCD                                '
                        + '   And C.BUY_REQ_YN   = ''Y''                                      '
                        + '   And A.PRE_TOUT_CD  = D.PRE_TOUT_CD                                 '
                        + '   And A.DEPT_CD      = D.DEPT_CD                                  '
                        + '   And A.YR           = D.YR                                       '
                        + '   And A.SEQ          = D.SEQ                                      '
                        + '   And D.RECE_DEPT_CD *= E.VENDOR_CD                               '
                        + '   And A.PRE_TOUT_CD  = ''F''                                      '
                        + '   And A.DEPT_CD      = :I_DEPT_CD                                 '
                        + '   And A.YR           = :I_YR                                      '
                        + '   And A.SEQ          = :I_SEQ                                     '
                        + '   And B.DTE          = (select Max(AA.DTE)                        '
                        + '                           from GESSTMTT AA                        '
                        + '                          Where  AA.ASSET_CLS  = A.ASSET_CLS       '
                        + '                            And  AA.MTR_CD     = A.MTR_CD          '
                        + '                            And  AA.MTR_SUBCD  = A.MTR_SUBCD       '
                        + '                            And  AA.DTE       <= D.TOUT_DTE )      '
                        + '   And D.RSNCD IS NOT NULL                                      ';
             Parameters.ParamByName('I_DEPT_CD').value  := ed_Dept.Text;
             Parameters.ParamByName('I_YR').value       := ed_Yr.Text;
             Parameters.ParamByName('I_SEQ').value      := StrToIntDef(ed_Seq.Text,0);

             GE4103R0.QRLabel3.Enabled := True; {인수자}
             GE4103R1.QRLabel3.Enabled := True; {인수자}

             GE4103R0.QRLabel7.Enabled  := False; { 한줄 감추기}
             GE4103R0.QRLabel17.Enabled := False; { " }
             GE4103R0.QRShape12.Enabled := False; { " }
             GE4103R0.QRShape3.Enabled  := False; { " }
             GE4103R0.QRShape15.Enabled := False; { " }

             GE4103R1.QRLabel7.Enabled  := False; { 한줄 감추기}
             GE4103R1.QRLabel17.Enabled := False; { " }
             GE4103R1.QRShape12.Enabled := False; { " }
             GE4103R1.QRShape3.Enabled  := False; { " }
             GE4103R1.QRShape15.Enabled := False; { " }
           end;           
      end;

      case rg_PrintOrder.ItemIndex of
        0 : begin
              SQL.Add(' order by ACCT_CD ,FRM_CLS ' );
              case rg_PrintOrder2.ItemIndex of
                0 : SQL.Add( ' ,MTR_NM_ENG2' );
                1 : SQL.Add( ' ,MTR_NM_KOR'  );
              end;
            end;
        1 : begin
              SQL.Add('order by LINE_NO ');
              case rg_PrintOrder2.ItemIndex of
                0 : SQL.Add( ' ,MTR_NM_ENG2' );
                1 : SQL.Add( ' ,MTR_NM_KOR'  );
              end
            end;
         2:  begin
               SQL.Add('order by C.DRUG_CLS' );
               case rg_PrintOrder2.ItemIndex of
                 0 : SQL.Add( ' ,MTR_NM_ENG2' );
                 1 : SQL.Add( ' ,MTR_NM_KOR'  );
               end
             end;
      end;

      Active := True;

      HideWait;


      if RecordCount < 1 then
      begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;
    end; { with CDSet end }

    if rg_PrintOrder.ItemIndex = 2 then
    begin
       GE4103R0.QRGroup1.Expression := 'DM1.CDSet_Back.DRUG_CLS';
       GE4103R1.QRGroup1.Expression := 'DM1.CDSet_Back.DRUG_CLS';
    end
    else begin
      GE4103R0.QRGroup1.Expression := 'DM1.CDSet_Back.DTE';
      GE4103R1.QRGroup1.Expression := 'DM1.CDSet_Back.DTE';
    end;

    QRDBT7.DataField := 'QTY';

    case rg_PrintOrder2.ItemIndex of
      0 : QRDBT3.DataField := 'MTR_NM_ENG2';
      1 : QRDBT3.DataField := 'MTR_NM_KOR';
    end;

    if TBitBtn(Sender).Name = 'bbt_Preview' then
    begin
       GE4103R0.QuickRep1.PreviewModal;
       GE4103R1.QuickRep1.PreviewModal;
       if rg_BackCls.ItemIndex = 1 then
       begin
         GE4103R2.QuickRep1.PreviewModal;
         GE4103R3.QuickRep1.PreviewModal;
       end;
    end
    else begin
       GE4103R0.QuickRep1.Print;
       GE4103R1.QuickRep1.Print;
       if rg_BackCls.ItemIndex = 1 then
       begin
         GE4103R2.QuickRep1.Print;
         GE4103R3.QuickRep1.Print;
       end;
    end;
    GE4103R0.Close;
    GE4103R1.Close;
    if rg_BackCls.ItemIndex = 1 then
    begin
      GE4103R2.Close;
      GE4103R3.Close;
    end;
  end;
end;

procedure TGE4103S1.FormShow(Sender: TObject);
begin
   width := 386;
   Height := 382;
end;

procedure TGE4103S1.rg_BackClsClick(Sender: TObject);
begin
     case rg_BackCls.ItemIndex of
       0 : stx_Cls.Caption := 'C';
       1 : stx_Cls.Caption := 'C';
       2 : stx_Cls.Caption := 'C';
       3 : stx_Cls.Caption := 'F';
     end;
end;

end.
