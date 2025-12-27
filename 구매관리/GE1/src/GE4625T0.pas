{==============================================================================
   화일이름 : GE4625T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 출력관리 수입 의약품 사용현황 출력
   수정이력 : 수정일자 : 1999.7.26
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}
unit GE4625T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, DBCtrls, Grids, DBGrids, db, Dialogs;

type
  TGE4625S0 = class(TForm)
    Panel1: TPanel;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    btnClose: TBitBtn;
    Label13: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dtpDateF: TDateTimePicker;
    dtpDateT: TDateTimePicker;
    rdoSelect: TRadioGroup;
    Panel2: TPanel;
    Label5: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    combx_acct_f: TComboBox;
    Label7: TLabel;
    combx_acct_t: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPreviewClick(Sender: TObject);
   // procedure dtpDateFChange(Sender: TObject);
   // procedure dtpDateTChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  //  procedure dblupAcctFClick(Sender: TObject);
    procedure rdoSelectClick(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure combx_acct_fClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4625S0: TGE4625S0;

implementation

uses
  GE4625B0, DBT1, DBT3, GEFunc, DBT9, GEgValue, GEWait;

{$R *.DFM}

procedure TGE4625S0.FormCreate(Sender: TObject);
begin
  // stxDept.Caption   := s_DeptCD;
  // stxDeptNM.Caption := GetDeptNM(stxDept.Caption);

  // dtpDateF.Date := Date;
  // dtpDateT.Date := Date;
  // dtpDateFChange(dtpDateF);
  // dtpDateTChange(dtpDateT);

  with DM9.CDSet_onlymgtdept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin                    
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;
//  combx_MgtDept.Text :=gsPHM;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);
end;

procedure TGE4625S0.FormActivate(Sender: TObject);
begin
   //with DM3, CDAcctNM do begin
   //   EPAcctNM.SelectRPC.Params.ParamByName('I_MGT_DEPT_CD').Value := stxDept.Caption;
   //   if not(Active) then Open;
   //end;
end;

procedure TGE4625S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4625S0 := nil;
end;

procedure TGE4625S0.btnPreviewClick(Sender: TObject);
VAR
Sum_Index, TOTMONY : String;
I : INTEGER;
begin

  IF (combx_ACCT_F.TEXT <> '') AND (combx_ACCT_T.TEXT = '') THEN
     BEGIN
     combx_ACCT_T.TEXT := combx_ACCT_F.TEXT;
     END;

  ShowWait(1);
  Application.ProcessMessages;

  GE4625R0 := TGE4625R0.Create(Application);
  with GE4625R0 do
  begin
     CDSet1.Active := False;
     with CDSet1.SQL do
     begin
        ADD(' SELECT 																							                    ');
        ADD('      P.ASSET_CLS                             ASSET_CLS,                 ');
        ADD('	     P.MTR_CD                                MTR_CD,                    ');
        ADD('	     P.MTR_SUBCD                             MTR_SUBCD,                 ');
        ADD('	     isnull(Q.TOUTQTY,0)                     TOUTQTY,                   ');
        ADD('	     isnull(Q.TOTMONY,0)                     TOTMONY,                   ');
        ADD('	     P.MTR_NM_KOR                            MTR_NM_KOR,                ');
        ADD('	     P.MTR_NM_ENG2                           MTR_NM_ENG2,               ');
        ADD('	     P.SZ                                    SZ,                        ');
        ADD('	     P.UNT                                   UNT,                       ');
        ADD('	     P.ACCT_CD                               ACCT_CD,                   ');
        ADD('	     P.MAKER_CD                              MAKER_CD,                  ');
        ADD('	     P.VENDOR_CD                             VENDOR_CD,                 ');
        ADD('	     D.ACCT_NM                               ACCT_NM,                   ');
        ADD('	     E.MAKER_NM                              MAKER_NM,                  ');
        ADD('	     F.VENDOR_NM                             VENDOR_NM                  ');
        ADD(' FROM GEMTCDIT P,                                                        ');
        ADD('      (select                                                            ');
        ADD('	     A.ASSET_CLS                             ASSET_CLS,                 ');
        ADD('	     A.MTR_CD                                MTR_CD,                    ');
        ADD('	     A.MTR_SUBCD                             MTR_SUBCD,                 ');
        ADD('	     isnull(sum(A.TOUT_SUM_QTY), 0)             TOUTQTY,                ');
        ADD('	     isnull(sum(round((A.TOUT_SUM_QTY * C.AVE_PRC), 0)),0)  TOTMONY     ');
        ADD('      from                                                               ');
        ADD('	      GEUSDLDT A, GEMTCDIT B, GEMAVPRT C                                ');
        ADD('      where                                                              ');
        ADD('             B.ASSET_CLS    = A.ASSET_CLS                                ');
        ADD('         And B.MTR_CD       = A.MTR_CD                                   ');
        ADD('         and B.MTR_SUBCD    = A.MTR_SUBCD                                ');
        ADD('         and B.BUY_REQ_YN   = ''Y''                                      ');
        ADD('         and B.INP_LIST_CD  = ''Y''                                      ');
        ADD('         and C.ASSET_CLS    = A.ASSET_CLS                                ');
        ADD('         and C.MTR_CD       = A.MTR_CD                                   ');
        ADD('         and C.MTR_SUBCD    = A.MTR_SUBCD                                ');
        ADD('         and C.OCC_DTE      = ( select max(OCC_DTE)                      ');
        ADD('			   from GEMAVPRT                                                    ');
        ADD('			  where                                                             ');
        ADD('				ASSET_CLS = A.ASSET_CLS                                           ');
        ADD('			    and MTR_CD    = A.MTR_CD                                        ');
        ADD('			    and MTR_SUBCD = A.MTR_SUBCD                                     ');
        ADD('			    and OCC_DTE  <= A.DTE)                                          ');
        ADD('    and A.MANA_DEPT_CD = '''+combx_MgtDept.Text+'''                      ');
        ADD('    And A.DTE  BETWEEN '''+FormatDateTime('yyyy-mm', dtpDateF.DATE)+'''||''-01'' AND '''+FormatDateTime('yyyy-mm', dtpDateT.DATE)+'''||''-31''   ');
        ADD(' group by A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD) Q, GCCACCTT D, GEMANCOT E, GEVNDIFT F        ');
        ADD(' Where	                                                                  ');
        ADD('         P.ASSET_CLS   *= Q.ASSET_CLS                                    ');
        ADD('    AND  P.MTR_CD      *= Q.MTR_CD                                       ');
        ADD('    AND  P.MTR_SUBCD   *= Q.MTR_SUBCD                                    ');
        ADD('    AND  E.MAKER_CD    =* P.MAKER_CD                                     ');
        ADD('    AND  F.VENDOR_CD   =* P.VENDOR_CD                                    ');
        ADD('    AND  D.ACCT_CD     =* P.ACCT_CD                                      ');
        ADD('    AND  P.MGT_DEPT     = '''+combx_MgtDept.Text+'''                     ');
        ADD('    AND  P.BUY_REQ_YN   = ''Y''                                          ');
        ADD('    And  P.INP_LIST_CD  = ''Y''                                          ');
//       ParamByName('I_DEPT_CD').value    := combx_MgtDept.Text;
//       ParamByName('TOUT_DTE_F').value   := FormatDateTime('yyyy-mm-dd', dtpDateF.DATE);
//       ParamByName('TOUT_DTE_T').value   := FormatDateTime('yyyy-mm-dd', dtpDateT.DATE);
       case GE4625S0.rdoSelect.ItemIndex of
         0 : CDSet1.sql.ADD('    ORDER BY ACCT_CD, MTR_CD           ');
         1 : CDSet1.sql.ADD('    ORDER BY ACCT_CD, TOTMONY DESC     ');
         2 : CDSet1.sql.ADD('    ORDER BY ACCT_CD, MAKER_CD         ');
         3 : CDSet1.sql.ADD('    ORDER BY ACCT_CD, VENDOR_CD        ');
         4 : CDSet1.sql.ADD('    ORDER BY TOTMONY DESC              ');
       end;

     end;
     CDSet1.Active := True;

     if GE4625S0.rdoSelect.ItemIndex < 4 then
       begin
       CDSet1.Filtered := FALSE;
       CDSet1.filter   := 'ACCT_CD >= ''' + combx_acct_f.TEXT + ''' and ' +
                          'ACCT_CD <= ''' + combx_acct_t.TEXT + '''';   // AND ' + 'TOTMONY <> ''0''';;
       GE4625R0.CDSet1.filtered := true;
       QRGROUP1.Enabled := true;
       QRGROUP1.Expression := 'CDSet1.ACCT_CD';
       QRBand1.Enabled     := true;
       qrlabel13.Caption := '계정과목 : ' + combx_acct_f.Text + ' ~ ' + combx_acct_t.Text;
       end
     ELSE
       BEGIN
       QRGROUP1.enabled := FALSE;
       QRGROUP1.Expression := '';
       QRBand1.Enabled     := FALSE;
       qrlabel13.Caption := '계정과목전체';
       END;


     qrlabel5.Caption :=  '선택내용 : ' + rdoSelect.Items[rdoSelect.ItemIndex];
     qrlabel4.Caption :=  '부    서 : ' + combx_MgtDept.Text + ' ' + stx_MgtDeptNm.Caption;
     qrlabel3.Caption :=  '기준년월 : ' + copy(DateToStr(dtpDateF.DATE),1,7) + ' ~ ' + copy(DateToStr(dtpDateT.DATE),1,7);

  end;
  HideWait;

  if TBitBtn(Sender).Name = 'btnPreview' then
     GE4625R0.QuickRep1.PreviewModal
  else
     GE4625R0.QuickRep1.Print;

  GE4625R0.Close;
end;



{procedure TGE4625S0.dtpDateFChange(Sender: TObject);
begin
   dtpDateF.Date := StrToDate(FormatDateTime('YYYY-MM-01', dtpDateF.Date));
end;

procedure TGE4625S0.dtpDateTChange(Sender: TObject);
begin
   dtpDateT.Date := LastDay(dtpDateT.Date);
end;}

//procedure TGE4625S0.dblupAcctFClick(Sender: TObject);
//begin
//   with TDBLookupComboBox(Sender) do
//      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
//end;

procedure TGE4625S0.rdoSelectClick(Sender: TObject);
begin


   Panel2.Visible := (rdoSelect.ItemIndex < 4);
   {if Panel2.Visible then begin
      dblupAcctF.ListSource := DM3.DSAcctNM;
      dblupAcctT.ListSource := DM3.DSAcctNM;
   end else begin
      dblupAcctF.ListSource := nil;
      dblupAcctT.ListSource := nil;
   end;}
end;

procedure TGE4625S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

   with DM9 do
   begin
     with CDSet_Eqal do
     begin
     Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     Active := True;
     stx_MgtDeptNm.Caption := FieldByName('DEPT_NM').AsString;
     end;

     with CDSet_ACC do
     begin
     Active := False;
     CDSet_ACC.Parameters.ParamByName('deptcd').value := combx_MgtDept.text;
     active := True;
     //if not(Active) then Open;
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

procedure TGE4625S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4625S0.FormShow(Sender: TObject);
begin
   dtpDateF.Date := date;
   dtpDateT.DATE := date;
end;

procedure TGE4625S0.btnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TGE4625S0.combx_acct_fClick(Sender: TObject);
begin
     combx_acct_t.Text :=   combx_acct_f.Text;
end;

end.
