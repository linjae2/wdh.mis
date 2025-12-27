{==============================================================================
   화일이름 : GE5508T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 사용부서재고 출력관리 사용부서 일반약품 관리카드 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고     : 구분.의약품계 : 계정과목 == 1311,1312,1314,1316
                   원내제제 :     "       13151,13152
                   임상약품 :     "       13171,13172
                   무상분여약품 : 물품코드.관리구분 == '5'
                   약국재료 : 계정과목 == 1321
              일반약품 : 물품코드.관리구분 == '0', '2', '4', '5'
 ==============================================================================}
unit GE5508T0;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, DBCtrls,
    StdCtrls, ExtCtrls, ComCtrls, Buttons, Dialogs, Grids, DBGrids, DB, ADODB;

type
    TGE5508S0 = class(TForm)
        Panel1: TPanel;
        btnClose: TBitBtn;
        btnPrint: TBitBtn;
        btnPreview: TBitBtn;
        Label13: TLabel;
        Label11: TLabel;
        Label1: TLabel;
        Label2: TLabel;
        Label5: TLabel;
        dtpDateF: TDateTimePicker;
        dtpDateT: TDateTimePicker;
        rdoSelect: TRadioGroup;
        rdoDrug: TRadioGroup;
        rdoType: TRadioGroup;
        Panel2: TPanel;
        Label3: TLabel;
        Label4: TLabel;
        edtMtrF: TEdit;
        edtMtrT: TEdit;
        dblupFrm: TDBLookupComboBox;
        Memo1: TMemo;
        cboUseDept: TComboBox;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure btnPreviewClick(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure rdoSelectClick(Sender: TObject);
        procedure btnCloseClick(Sender: TObject);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure edtMtrFChange(Sender: TObject);
        procedure FormDestroy(Sender: TObject);
        procedure FormShow(Sender: TObject);
    private
      { Private declarations }
    public
      { Public declarations }
    end;

var
    GE5508S0: TGE5508S0;

implementation

uses
    DBT1, GE5508B0, GEFunc, DBT0, GEWait;

{$R *.DFM}

procedure TGE5508S0.FormCreate(Sender: TObject);
var
    i: Integer;
begin
   (*//   edtDept.Text    := s_DeptCD;
   //   stxDept.Caption := s_DeptNM;
      dtpDateF.Date   := Date;
      dtpDateT.Date   := Date;

      with DM1.CDSet_UseDept do
      begin
        if not(Active) then Open;
           First;
           while not EOF do
           begin
             cboUseDept.Items.Add(FieldbyName('DEPT_CD').AsString);
             Next;
           end;
      end;
      for i := 1 to (cboUseDept.Items.Count - 1) do
      begin
         if ExtractCd(cboUseDept.Items.Strings[i]) = Trim(s_DeptCD) then
         begin
           cboUseDept.ItemIndex := i;
           break;
         end;
      end;
     *)
end;

procedure TGE5508S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    DM0.CDS158.Close;
    Action := caFree;
end;

procedure TGE5508S0.btnCloseClick(Sender: TObject);
begin
    Close;
end;

procedure TGE5508S0.btnPreviewClick(Sender: TObject);
var
    sDateF, sDateT, input: string;
    DeptCd: string;
begin
    ShowWait(7);
    Application.ProcessMessages;

    sDateF := FormatDateTime('YYYY-MM-01', dtpDateF.Date);
    sDateT := FormatDateTime('YYYY-MM-DD', LastDay(dtpDateT.Date));

    GE5508R0 := TGE5508R0.Create(Application);
    with GE5508R0, CDSet1 do
    begin
        QRLabel17.Caption := '부    서 : ' + cboUseDept.Text;
        QRLabel4.Caption := '기    간 : ' + sDateF + ' ~ ' + sDateT;
        QRLabel21.Caption := '약품구분 : ' + rdoDrug.Items[rdoDrug.ItemIndex];

        Close;
        Filter := '';
        Filtered := False;

        input := '';

        case rdoDrug.ItemIndex of // 약품구분
            0..2: input := IntToStr(rdoDrug.ItemIndex + 1);
            3: input := '9'; // 기타 9 (약국재료)
            4: input := '';
        end;

        DeptCd := Trim(Copy(cboUseDept.Text, 1, Pos('-', cboUseDept.Text) - 1));

        SQL.Clear;
        sQL.BeginUpdate;
        SQL.Add('  SELECT * FROM   (                                                    ');
        SQL.Add('  select  A.ASSET_CLS                ASSETCLS,                         ');
        Sql.Add('          A.MTR_CD                   MTRCD,                            ');
        Sql.Add('          A.MTR_SUBCD                MTRSUBCD,                         ');
        Sql.Add('          A.MTR_NM_KOR               MTRNMKOR,                         ');
        Sql.Add('          A.SZ                       SZ,                               ');
        Sql.Add('          A.FRM_CLS                  FRMCLS,                           ');
        Sql.Add('          A.ACCT_CD                  ACCTCD,                           ');
        Sql.Add('          A.DRUG_CLS                 DRUGCLS,                          ');
        Sql.Add('          A.DRUG_MGT_CLS             DRUGMGTCLS,                       ');
        Sql.Add('          C.UNT                      UNT,                              ');
        Sql.Add('          B.DTE                      DTE,                              ');
        Sql.Add('          substring(B.DTE,1,7)       MONTH,                            ');
        Sql.Add('          B.B_M_STCK_QTY             BMSTCKQTY,                        ');
        Sql.Add('          B.PUTIN_SUM_QTY            PUTINQTY,                         ');
        Sql.Add('          isnull(B.ADJ_SUM_QTY,0) + isnull(B.BAD_SUM_QTY,0) + isnull(B.TOUT_SUM_QTY,0) TOUTQTY, ');
        Sql.Add('          B.BACK_PUTIN_SUM_QTY       BACKPUTINQTY,                     ');
        Sql.Add('          B.BACK_POUT_SUM_QTY        BACKPOUTQTY,                      ');
        Sql.Add('          B.BAD_SUM_QTY              BADQTY,                           ');
        Sql.Add('          D.B_M_STCK_QTY             BEFQTY                            ');
      //Sql.Add('          isnull(E.B_M_STCK_QTY, 0)  LASTQTY                           ');
        Sql.Add('  from    GEMTCDIT A, GEUSDSTT C, GEUSDLDT D, GEUSDLDT B   ');
        Sql.Add('  where   1 = 1                                                        ');
        Sql.Add('      and B.USE_DEPT_CD  = ''' + DeptCd + '''                        ');
        Sql.Add('      and B.ASSET_CLS    = ''1''                                       ');
        Sql.Add('      and B.MTR_CD between isnull(rtrim( ''' + edtmtrF.Text + ''' ),B.MTR_CD)            ');
        Sql.Add('                       and isnull(rtrim( ''' + edtMtrT.Text + '''),B.MTR_CD)            ');
        Sql.Add('      and B.DTE between ''' + sDateF + ''' and ''' + sDateT + '''              ');
        Sql.Add('      and D.USE_DEPT_CD  =* B.USE_DEPT_CD                              ');
        Sql.Add('      and D.ASSET_CLS    =* B.ASSET_CLS                                ');
        Sql.Add('      and D.MTR_CD       =* B.MTR_CD                                   ');
        Sql.Add('      and D.MTR_SUBCD    =* B.MTR_SUBCD                                ');
        Sql.Add('      and D.DTE          =*                                            ');
        Sql.Add('                  (select max(BB.DTE)                                  ');
        Sql.Add('                   from   GEUSDLDT BB                                  ');
        Sql.Add('                   where  1 = 1                                        ');
        Sql.Add('                      and  BB.USE_DEPT_CD  = B.USE_DEPT_CD         ');
        Sql.Add('                      and BB.ASSET_CLS    = B.ASSET_CLS                ');
        Sql.Add('                      and BB.MTR_CD       = B.MTR_CD                   ');
        Sql.Add('                      and BB.MTR_SUBCD    = B.MTR_SUBCD                ');
        Sql.Add('                      and BB.DTE          <  ''' + sDateF + '''        ');
        Sql.Add('                  )                                                    ');
        if Trim(input) <> '' then
        Sql.Add('      and RTRIM(A.DRUG_CLS)  =  ' + QuotedStr(input) + '               ');
        if (Trim(dblupFrm.KeyValue) <> '%') and (Trim(dblupFrm.KeyValue) <> '') then
        Sql.Add('      and RTRIM(A.FRM_CLS)  =  ' + QuotedStr(Trim(dblupFrm.KeyValue)) + '  ');
        Sql.Add('      and A.DRUG_MGT_CLS = ''0''                                       ');
{        Sql.Add('      and A.DRUG_MGT_CLS IN ( SELECT DISTINCT ISNULL(RTRIM(DRUG_MGT_CLS),''0'') FROM GEMTRCLT GG  ');
        Sql.Add('                              WHERE A.ASSET_CLS = GG.ASSET_CLS         ');
        Sql.Add('                                AND A.MTR_CD = GG.MTR_CD               ');
        Sql.Add('                                AND A.MTR_SUBCD = GG.MTR_SUBCD         ');
        Sql.Add('                                AND CHA_DTETM BETWEEN CONVERT(DATETIME, ' + QuotedStr(sDateF) + ')  ');
        Sql.Add('                                                  AND CONVERT(DATETIME, ' + QuotedStr(sDateT) + ')) ');
}
        Sql.Add('      and A.ASSET_CLS    = B.ASSET_CLS                                 ');
        Sql.Add('      and A.MTR_CD       = B.MTR_CD                                    ');
        Sql.Add('      and A.MTR_SUBCD    = B.MTR_SUBCD                                 ');
        Sql.Add('      and C.USE_DEPT_CD  = B.USE_DEPT_CD                               ');
        Sql.Add('      and C.ASSET_CLS    = B.ASSET_CLS                                 ');
        Sql.Add('      and C.MTR_CD       = B.MTR_CD                                    ');
        Sql.Add('      and C.MTR_SUBCD    = B.MTR_SUBCD                                 ');
        Sql.Add('      ) PP                                                             ');
        Sql.Add('  WHERE  1 = 1                                                         ');
        Sql.Add('    AND (PUTINQTY <> 0 OR   TOUTQTY <> 0 OR BACKPUTINQTY <> 0  OR BACKPOUTQTY <> 0 ) ');
        Sql.Add('   order by ASSETCLS, MTRCD, MTRSUBCD, DTE                          ');
{
      SQL.Add('  select  A.ASSET_CLS                ASSETCLS,                         ');
      Sql.Add('          A.MTR_CD                   MTRCD,                            ');
      Sql.Add('          A.MTR_SUBCD                MTRSUBCD,                         ');
      Sql.Add('          A.MTR_NM_KOR               MTRNMKOR,                         ');
      Sql.Add('          A.SZ                       SZ,                               ');
      Sql.Add('          A.FRM_CLS                  FRMCLS,                           ');
      Sql.Add('          A.ACCT_CD                  ACCTCD,                           ');
      Sql.Add('          A.DRUG_CLS                 DRUGCLS,                          ');
      Sql.Add('          A.DRUG_MGT_CLS             DRUGMGTCLS,                       ');
      Sql.Add('          C.UNT                      UNT,                              ');
      Sql.Add('          B.DTE                      DTE,                              ');
      Sql.Add('          substring(B.DTE,1,7)       MONTH,                            ');
      Sql.Add('          B.B_M_STCK_QTY             BMSTCKQTY,                        ');
      Sql.Add('          B.PUTIN_SUM_QTY            PUTINQTY,                         ');
      Sql.Add('          isnull(B.ADJ_SUM_QTY,0) + isnull(B.BAD_SUM_QTY,0) + isnull(B.TOUT_SUM_QTY,0) TOUTQTY, ');
      Sql.Add('          B.BACK_PUTIN_SUM_QTY       BACKPUTINQTY,                     ');
      Sql.Add('          B.BACK_POUT_SUM_QTY        BACKPOUTQTY,                      ');
      Sql.Add('          B.BAD_SUM_QTY              BADQTY,                           ');
      Sql.Add('          D.B_M_STCK_QTY             BEFQTY,                           ');
      Sql.Add('          isnull(E.B_M_STCK_QTY, 0)  LASTQTY                           ');
      Sql.Add('  from                                                                 ');
      Sql.Add('          GEMTCDIT A, GEUSDSTT C, GEUSDLDT D, GEUSDLDT B,GEUSDLDT  E   ');
      Sql.Add('  where   1 = 1                                                        ');
      Sql.Add('      and B.USE_DEPT_CD  = ''' + DeptCd + '''                        ');
      Sql.Add('      and B.ASSET_CLS    = ''1''                                       ');
      Sql.Add('      and B.MTR_CD between isnull(rtrim( ''' + edtmtrF.Text + ''' ),B.MTR_CD)            ');
      Sql.Add('                       and isnull(rtrim( ''' + edtMtrT.Text + '''),B.MTR_CD)            ');
      Sql.Add('      and B.DTE between ''' + sDateF + ''' and ''' + sDateT + '''              ');
      Sql.Add('      and D.USE_DEPT_CD  = B.USE_DEPT_CD                               ');
      Sql.Add('      and D.ASSET_CLS    = B.ASSET_CLS                                 ');
      Sql.Add('      and D.MTR_CD       = B.MTR_CD                                    ');
      Sql.Add('      and D.MTR_SUBCD    = B.MTR_SUBCD                                 ');
      Sql.Add('      and D.DTE          =                                             ');
      Sql.Add('                  (select max(BB.DTE)                                  ');
      Sql.Add('                   from   GEUSDLDT BB                                  ');
      Sql.Add('                   where  1 = 1                                        ');
      Sql.Add('                      and  BB.USE_DEPT_CD  = B.USE_DEPT_CD         ');
      Sql.Add('                      and BB.ASSET_CLS    = B.ASSET_CLS                ');
      Sql.Add('                      and BB.MTR_CD       = B.MTR_CD                   ');
      Sql.Add('                      and BB.MTR_SUBCD    = B.MTR_SUBCD                ');
      Sql.Add('                      and BB.DTE          <  ''' + sDateF + '''        ');
      Sql.Add('                  )                                                    ');
      Sql.Add('      and E.USE_DEPT_CD   = B.USE_DEPT_CD                              ');
      Sql.Add('      and E.ASSET_CLS     = B.ASSET_CLS                                ');
      Sql.Add('      and E.MTR_CD        = B.MTR_CD                                   ');
      Sql.Add('      and E.MTR_SUBCD     = B.MTR_SUBCD                                ');
      Sql.Add('      and E.DTE           = (SELECT  Max(BBB.DTE)                      ');
      Sql.Add('                             FROM    GEUSDLDT  BBB                     ');
      Sql.Add('                             WHERE   1 = 1                             ');
      Sql.Add('                             and   BBB.USE_DEPT_CD  = B.USE_DEPT_CD  ');
      Sql.Add('                                     AND     BBB.ASSET_CLS    = B.ASSET_CLS                    ');
      Sql.Add('                                     AND     BBB.MTR_CD       = B.MTR_CD                       ');
      Sql.Add('                                     AND     BBB.MTR_SUBCD    = B.MTR_SUBCD                    ');
      Sql.Add('                                     AND     B.DTE        Not Like ''%-00''                    ');
      Sql.Add('                                     AND     BBB.DTE         <= substring(B.DTE, 1, 8)+ ''31'')');
      Sql.Add('      and A.DRUG_CLS  like isnull(rtrim( ''' + input + '''  ) , A.DRUG_CLS  )    ');
      Sql.Add('      and A.FRM_CLS   like isnull(rtrim( ''' + Trim(dblupFrm.KeyValue) + ''' ) , A.FRM_CLS )   ');
      Sql.Add('      and A.DRUG_MGT_CLS = ''0''                                       ');
      Sql.Add('      and A.ASSET_CLS    = B.ASSET_CLS                                 ');
      Sql.Add('      and A.MTR_CD       = B.MTR_CD                                    ');
      Sql.Add('      and A.MTR_SUBCD    = B.MTR_SUBCD                                 ');
      Sql.Add('      and C.USE_DEPT_CD  = B.USE_DEPT_CD                               ');
      Sql.Add('      and C.ASSET_CLS    = B.ASSET_CLS                                 ');
      Sql.Add('      and C.MTR_CD       = B.MTR_CD                                    ');
      Sql.Add('      and C.MTR_SUBCD    = B.MTR_SUBCD                                 ');
      Sql.Add('   order by A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, B.DTE                  ');
}
        Sql.EndUpdate;
        SQLWriter(CDSet1);
        CDSet1.Open;

        HideWait;

      //  ShowMessage(input);
        with CDSet1 do
        begin
            case rdoType.ItemIndex of
                0: Filter := '(ACCTCD = ''11312'' or ' //주사약품 1311
                    + ' ACCTCD = ''11314'' or ' //마약     1312
                        + ' ACCTCD = ''11313'' or ' //마취약품 1313
                        + ' ACCTCD = ''11311'')   '; //일반약품 1314
                1: Filter := '(ACCTCD = ''13151'' or '
                    + ' ACCTCD = ''1316''  or '
                        + ' ACCTCD = ''13152'')';
                2: Filter := '(ACCTCD = ''13171'' or '
                    + ' ACCTCD = ''13172'')';
                3: Filter := '(DRUGMGTCLS = ''5'')';
                4: Filter := '(ACCTCD = ''11315'')'; //약국재료
                5: Filter := '';
            end;
            Filtered := True;
        end;

        if (CDSet1.RecordCount > 0) then
        begin
            if (TBitBtn(Sender).Name = 'btnPreview') then
                QuickRep1.PreviewModal
            else
                QuickRep1.Print;
        end
        else
            MessageBox(Self.Handle, '자료가 없습니다.', '일반약품 관리카드',
                mb_IconInformation);

        CDSet1.Close;
        Close;
    end;
end;

procedure TGE5508S0.rdoSelectClick(Sender: TObject);
begin
    case rdoSelect.ItemIndex of
        0:
            begin
                Panel2.Visible := True;
                edtMtrF.SetFocus;
            end;
        1:
            begin
                Panel2.Visible := False;
                edtMtrF.Text := '';
                edtMtrT.Text := '';
            end;
    end;
end;

procedure TGE5508S0.FormKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if (Key = vk_Return) then
        SelectNext(ActiveControl, True, True);
    if (Key = VK_F12) then
    begin
        if Memo1.Visible = False then Memo1.Visible := True
        else Memo1.Visible := False;
    end;
end;

procedure TGE5508S0.edtMtrFChange(Sender: TObject);
begin
    edtMtrT.Text := edtMtrF.Text;
end;

procedure TGE5508S0.FormDestroy(Sender: TObject);
begin
    GE5508S0 := nil;
end;

procedure TGE5508S0.FormShow(Sender: TObject);
var
    i: Integer;
begin
    dtpDateF.Date := Date;
    dtpDateT.Date := Date;

    with DM1.CDSet_UseDept do
    begin
        if not (Active) then
            Open;
        First;
        while not EOF do
        begin
            cboUseDept.Items.Add(FieldbyName('DEPT_CD').AsString);
            Next;
        end;
    end;
    for i := 1 to (cboUseDept.Items.Count - 1) do
    begin
        if ExtractCd(cboUseDept.Items.Strings[i]) = Trim(s_DeptCD) then
        begin
            cboUseDept.ItemIndex := i;
            break;
        end;
    end;

    with DM0.CDS158 do
    begin
        parameters.ParamByName('I_CODEGUBN').Value := '158';
        if not (Active) then
        begin
            Open;
            InsertRecord(['%', '%']);
        end;
        dblupFrm.KeyValue := '%';
    end;
end;

end.

