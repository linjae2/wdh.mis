//--------------------------------------------------------------------------------//
//  Form Id     : GE4501S0
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE2108T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   Spin, ShellAPI;

type
  TGE2108S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label13: TLabel;
    stx_MgtDeptNm: TStaticText;
    Label11: TLabel;
    dtp_Dte: TDateTimePicker;
    Label1: TLabel;
    Cbo_acct1: TComboBox;
    Label2: TLabel;
    Cbo_acct2: TComboBox;
    Label3: TLabel;
    rg1: TRadioGroup;
    BitBtn1: TBitBtn;
    dtp_Dte_t: TDateTimePicker;
    Label4: TLabel;
    stx_MgtDeptCd: TStaticText;
    Label5: TLabel;
    asset_cls_combx: TComboBox;
    asset_cls_nm: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure rg1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure Cbo_acct1Change(Sender: TObject);
    procedure asset_cls_combxChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
  	dept_cd : String;
    buy_req_cls :String; //일반, 단가계약
    hCallForm : THandle;    
    { Public declarations }
  end;

var
  GE2108S0: TGE2108S0;

implementation

uses DBT0, GEFunc, GEWait, DBT1, DBT9, GE2108B0, GE2101T0, GE2102T0, GE2107T0;



{$R *.DFM}
procedure TGE2108S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_onlyMgtDept.Close;

   Action := caFree;
   GE2108S0 := nil;
end;

procedure TGE2108S0.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TGE2108S0.Bbt_PreviewClick(Sender: TObject);
var CaSum : Real;
    sXLS : String;
begin

  ShowWait(1);
  Application.ProcessMessages;
  GE2108R0 := TGE2108R0.Create(Application);

  with GE2108R0 do begin
    ADOQuery1.Active := False;
    with ADOQuery1.SQL do begin
    	Clear;
      ADD('select                                                                                                         ');
      ADD('    A.BUY_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || convert(char, A.SEQ) SEQ,                           ');
      ADD('    C.MTR_NM_KOR || (case when D.cnt>1 then ''외 ''||rtrim(convert(char, D.cnt))||''건'' else '''' end)  MTR_NM_KOR, ');
      ADD('    A.BUY_REQ_RSN BUY_REQ_RSN,                                                                                 ');
      ADD('    A.TOT_MONY  TOT_MONY,                                                                                      ');
      ADD('    A.EZ_SEND EZ_SEND                                                                                          ');	
      ADD('from                                                                                                           ');
      ADD('    GEBRCMST A, GEBRDEST B, GEMTCDIT C,                                                                        ');
      ADD('    (                                                                                                          ');
      ADD('    select count(B.SEQ) cnt, B.SEQ  from GEBRCMST A, GEBRDEST B                                                ');
      ADD('    where A.DEPT_CD = '''+stx_MgtDeptCd.Caption+'''                            ');
      ADD('    and A.DTE between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtp_Dte_t.Date)+'''                                                            ');
      if Trim(Cbo_acct1.Text) <> '' then
	      ADD('    and B.ACCT_CD between '''+Cbo_acct1.Text+''' and '''+Cbo_acct1.Text+'''                                                                    ');
      ADD('    and B.ASSET_CLS = '''+asset_cls_combx.Text+'''                                                                                      ');
      ADD('    and A.BUY_CLS = ''K''                                                                                        ');
      ADD('    and A.SEQ = B.SEQ                                                                                          ');
      ADD('    and A.DEPT_CD = B.DEPT_CD                                                                                  ');
      ADD('    and A.YR = B.YR                                                                                            ');
      ADD('    and A.BUY_REQ_CLS = '''+IntToStr(rg1.ItemIndex+1)+'''                                                                                         ');
      ADD('    group by B.SEQ                                                                                             ');
      ADD('    ) D                                                                                                        ');
      ADD('                                                                                                               ');
      ADD('where                                                                                                          ');
      ADD('    A.DEPT_CD = '''+stx_MgtDeptCd.Caption+'''                                                                                          ');
      ADD('    and A.DTE between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtp_Dte_t.Date)+'''                                                            ');
      if Trim(Cbo_acct1.Text) <> '' then
	      ADD('    and B.ACCT_CD between '''+Cbo_acct1.Text+''' and '''+Cbo_acct1.Text+'''                                                                    ');
      ADD('    and B.ASSET_CLS = '''+asset_cls_combx.Text+'''                                                                                      ');
      ADD('    and A.BUY_CLS = ''K''                                                                                        ');
      ADD('    and A.SEQ = B.SEQ                                                                                          ');
      ADD('    and A.DEPT_CD = B.DEPT_CD                                                                                  ');
      ADD('    and A.YR = B.YR                                                                                            ');
      ADD('    and B.MTR_CD = C.MTR_CD                                                                                    ');
      ADD('    and B.ACCT_CD = C.ACCT_CD                                                                                  ');
      ADD('    and B.ASSET_CLS = C.ASSET_CLS                                                                              ');
      ADD('    and B.MTR_SUBCD = C.MTR_SUBCD                                                                              ');
      ADD('    and D.SEQ = A.SEQ                                                                                          ');
      ADD('    and A.BUY_REQ_CLS = '''+IntToStr(rg1.ItemIndex+1)+'''                                                      ');
      ADD('    and B.LINE_NO = ( select MIN(B.LINE_NO)                                                                                          ');
      ADD('from                                                                                                           ');
      ADD('    GEBRCMST A, GEBRDEST B, GEMTCDIT C,                                                                        ');
      ADD('    (                                                                                                          ');
      ADD('    select count(B.SEQ) cnt, B.SEQ  from GEBRCMST A, GEBRDEST B                                                ');
      ADD('    where A.DEPT_CD = '''+stx_MgtDeptCd.Caption+'''                            ');
      ADD('    and A.DTE between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtp_Dte_t.Date)+'''                                                            ');
      if Trim(Cbo_acct1.Text) <> '' then
	      ADD('    and B.ACCT_CD between '''+Cbo_acct1.Text+''' and '''+Cbo_acct1.Text+'''                                                                    ');
      ADD('    and B.ASSET_CLS = '''+asset_cls_combx.Text+'''                                                                                      ');
      ADD('    and A.BUY_CLS = ''K''                                                                                        ');
      ADD('    and A.SEQ = B.SEQ                                                                                          ');
      ADD('    and A.DEPT_CD = B.DEPT_CD                                                                                  ');
      ADD('    and A.YR = B.YR                                                                                            ');
      ADD('    and A.BUY_REQ_CLS = '''+IntToStr(rg1.ItemIndex+1)+'''                                                                                         ');
      ADD('    group by B.SEQ                                                                                             ');
      ADD('    ) D                                                                                                        ');
      ADD('                                                                                                               ');
      ADD('where                                                                                                          ');
      ADD('    A.DEPT_CD = '''+stx_MgtDeptCd.Caption+'''                                                                                          ');
      ADD('    and A.DTE between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtp_Dte_t.Date)+'''                                                            ');
      if Trim(Cbo_acct1.Text) <> '' then
	      ADD('    and B.ACCT_CD between '''+Cbo_acct1.Text+''' and '''+Cbo_acct1.Text+'''                                                                    ');
      ADD('    and B.ASSET_CLS = '''+asset_cls_combx.Text+'''                                                                                      ');
      ADD('    and A.BUY_CLS = ''K''                                                                                        ');
      ADD('    and A.SEQ = B.SEQ                                                                                          ');
      ADD('    and A.DEPT_CD = B.DEPT_CD                                                                                  ');
      ADD('    and A.YR = B.YR                                                                                            ');
      ADD('    and B.MTR_CD = C.MTR_CD                                                                                    ');
      ADD('    and B.ACCT_CD = C.ACCT_CD                                                                                  ');
      ADD('    and B.ASSET_CLS = C.ASSET_CLS                                                                              ');
      ADD('    and B.MTR_SUBCD = C.MTR_SUBCD                                                                              ');
      ADD('    and D.SEQ = A.SEQ                                                                                          ');
      ADD('    and A.BUY_REQ_CLS = '''+IntToStr(rg1.ItemIndex+1)+'''                                                      ');
      ADD('    )               ');
    end;
//    ADOQuery1.SQL.SaveToFile('c:\aaa.sql');

    ADOQuery1.Active := True;
    HideWait;
    if ADOQuery1.RecordCount < 1 then begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
  end;

   if (TBitBtn(Sender).Name = 'Bbt_Preview') then
      GE2108R0.QuickRep1.PreviewModal
   else
     GE2108R0.QuickRep1.Print;

   GE2108R0.Close;
end;



procedure TGE2108S0.FormCreate(Sender: TObject);
begin

  if (GE2101S0 <> nil) then begin
		rg1.ItemIndex := 0;
    stx_MgtDeptCd.Caption := GE2101S0.ed_Dept.Text;
    end
  else if (GE2102S0 <> nil)  then begin
		rg1.ItemIndex := 1;
    stx_MgtDeptCd.Caption := GE2102S0.ed_Dept.Text;
    end
  else if (GE2107S0 <> nil)  then begin
 		rg1.ItemIndex := 0;
    stx_MgtDeptCd.Caption := GE2107S0.ed_Dept.Text;
    end;


asset_cls_combx.ItemIndex := 0;
asset_cls_combxChange(Sender);

//	dept_cd := 'PHM';
  dtp_Dte.Date := Date;
  dtp_Dte_t.Date := Date;
//  stx_MgtDeptCd.Caption := dept_cd;

   if stx_MgtDeptCd.Caption = '' then exit;

   with DM9 do
   begin
     ADOQuery1.Active := False;
     ADOQuery1.Parameters.ParamByName('DEPTCD').value := stx_MgtDeptCd.Caption;
     ADOQuery1.Active := True;
     stx_MgtDeptNm.Caption := ADOQuery1.FieldByName('DEPT_NM').AsString;
   end;

    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := stx_MgtDeptCd.Caption;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14      
      Active := True;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        Cbo_acct1.Items.Add(FieldByName('ACCT_CD').AsString);
        Cbo_acct2.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;


end;

procedure TGE2108S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//   if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE2108S0.FormShow(Sender: TObject);
begin
//  combx_MgtDept.ItemIndex := combx_MgtDept.Items.IndexOf(s_DeptCD);
//  combx_MgtDeptClick(Sender);
end;

procedure TGE2108S0.rg1Click(Sender: TObject);
var
   year, month, day:word;
begin
{      if rg1.ItemIndex = 0 then begin
         dtp_Dte.Date        := Date;

         BitBtn2.Visible     := True;
         Bbt_Preview.Visible := True;
         Bbt_Excel1.Visible  := True;
         Bbt_Excel2.Visible  := False;
         BitBtn1.Visible     := False;
         BitBtn3.Visible     := False;
         dtp_Dte_t.Visible   := False;
         Label4.Visible      := False;

      end
      else begin

         DecodeDate(Date, year, month, day);
         dtp_Dte.Date := StrToDate(IntToStr(year) + '-01-01');

         dtp_Dte_t.Date      := Date;
         BitBtn2.Visible     := False;
         Bbt_Preview.Visible := False;

         BitBtn1.Visible     := True;
         BitBtn3.Visible     := True;

         dtp_Dte_t.Visible   := True;
         Label4.Visible      := True;

         Bbt_Excel2.Visible  := True;
         Bbt_Excel1.Visible  := False;
      end;
      }
end;

procedure TGE2108S0.BitBtn3Click(Sender: TObject);
begin

  ShowWait(1);
  Application.ProcessMessages;
  GE2108R0 := TGE2108R0.Create(Application);

  with GE2108R0 do begin
    ADOQuery1.Active := False;
    with ADOQuery1.SQL do begin
    	Clear;
      ADD('select                                                                                                         ');
      ADD('    A.BUY_CLS || ''-'' || A.DEPT_CD || ''-'' || A.YR || ''-'' || convert(char, A.SEQ) SEQ,                           ');
      ADD('    C.MTR_NM_KOR || (case when D.cnt>1 then ''외 ''||rtrim(convert(char, D.cnt))||''건'' else '''' end)  MTR_NM_KOR, ');
      ADD('    A.BUY_REQ_RSN BUY_REQ_RSN,                                                                                 ');
      ADD('    A.TOT_MONY  TOT_MONY,                                                                                      ');
      ADD('    A.EZ_SEND EZ_SEND                                                                                          ');	
      ADD('from                                                                                                           ');
      ADD('    GEBRCMST A, GEBRDEST B, GEMTCDIT C,                                                                        ');
      ADD('    (                                                                                                          ');
      ADD('    select count(B.SEQ) cnt, B.SEQ  from GEBRCMST A, GEBRDEST B                                                ');
      ADD('    where A.DEPT_CD = ''PHM''                                                                                    ');
      ADD('    and A.DTE between ''2004-05-20'' and ''2004-05-20''                                                            ');
      ADD('    and B.ACCT_CD between ''1314'' and ''1314''                                                                    ');
      ADD('    and B.ASSET_CLS = ''1''                                                                                      ');
      ADD('    and A.BUY_CLS = ''K''                                                                                        ');
      ADD('    and A.SEQ = B.SEQ                                                                                          ');
      ADD('    and A.DEPT_CD = B.DEPT_CD                                                                                  ');
      ADD('    and A.YR = B.YR                                                                                            ');
      ADD('    group by B.SEQ                                                                                             ');
      ADD('    ) D                                                                                                        ');
      ADD('                                                                                                               ');
      ADD('where                                                                                                          ');
      ADD('    A.DEPT_CD = ''PHM''                                                                                          ');	
      ADD('    and A.DTE between ''2004-05-20'' and ''2004-05-20''                                                            ');
      ADD('    and B.ACCT_CD between ''1314'' and ''1314''                                                                    ');
      ADD('    and B.ASSET_CLS = ''1''                                                                                      ');
      ADD('    and A.BUY_CLS = ''K''                                                                                        ');
      ADD('    and A.SEQ = B.SEQ                                                                                          ');
      ADD('    and A.DEPT_CD = B.DEPT_CD                                                                                  ');
      ADD('    and A.YR = B.YR                                                                                            ');
      ADD('    and B.MTR_CD = C.MTR_CD                                                                                    ');
      ADD('    and B.ACCT_CD = C.ACCT_CD                                                                                  ');
      ADD('    and B.ASSET_CLS = C.ASSET_CLS                                                                              ');
      ADD('    and B.MTR_SUBCD = C.MTR_SUBCD                                                                              ');
      ADD('    and B.LINE_NO = 1                                                                                          ');
      ADD('    and D.SEQ = A.SEQ                                                                                          ');
    end;

    ADOQuery1.Active := True;
    HideWait;
    if ADOQuery1.RecordCount < 1 then begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      exit;
    end;
  end;


   if (TBitBtn(Sender).Name = 'BitBtn3') then
      GE2108R0.QuickRep1.PreviewModal
   else
     GE2108R0.QuickRep1.Print;


   GE2108R0.Close;

end;

procedure TGE2108S0.Cbo_acct1Change(Sender: TObject);
begin
   Cbo_acct2.TEXT := Cbo_acct1.TEXT;
end;

procedure TGE2108S0.asset_cls_combxChange(Sender: TObject);
begin
	if asset_cls_combx.ItemIndex = 0 then
  	asset_cls_nm.Caption := '재고자산'
  else if asset_cls_combx.ItemIndex = 1 then
  	asset_cls_nm.Caption := '고정자산'
  else if asset_cls_combx.ItemIndex = 2 then
  	asset_cls_nm.Caption := '부외자산'
  else if asset_cls_combx.ItemIndex = 3 then
  	asset_cls_nm.Caption := '직접비용'
end;

procedure TGE2108S0.FormActivate(Sender: TObject);
begin

  if (GE2101S0 <> nil) then begin
		rg1.ItemIndex := 0;
    stx_MgtDeptCd.Caption := GE2101S0.ed_Dept.Text;
    end
  else if (GE2102S0 <> nil)  then begin
		rg1.ItemIndex := 1;
    stx_MgtDeptCd.Caption := GE2102S0.ed_Dept.Text;
    end
  else if (GE2107S0 <> nil)  then begin
 		rg1.ItemIndex := 0;
    stx_MgtDeptCd.Caption := GE2107S0.ed_Dept.Text;
    end;    
//  end;


end;

end.
