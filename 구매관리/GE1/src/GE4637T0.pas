{==============================================================================
   화일이름 : GE4637T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고출력관리 방사선과 물품분류 및 수가 코드 입고현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4637T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,     ADODB;

type
  TGE4637S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    DTP_T: TDateTimePicker;
    StaticText1: TStaticText;
    RadioGroup1: TRadioGroup;
    Label11: TLabel;
    Label2: TLabel;
    Panel2: TPanel;
    Label3: TLabel;
    cbobunryu: TComboBox;
    DS_Bunryu: TDataSource;
    stx_DeptbunryuNm: TStaticText;
    CDSet_Bunryu: TADOQuery;
    CDSet_Bnm: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbobunryuClick(Sender: TObject);
    procedure cbobunryuKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4637S0: TGE4637S0;

implementation

uses GE4637B0, DBT9, GeFunc, DBT0, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4637S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE4637S0 := nil;
end;


procedure TGE4637S0.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4637S0 := nil;
end;


procedure TGE4637S0.Bbt_PreviewClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4637R0 := TGE4637R0.Create(Application);
  with GE4637R0 do
  begin

    CDSet_4637.Close;
    with CDSet_4637.SQL do
    begin
    	Clear;
      ADD('SELECT    X.ASSET_CLS          ASSET_CLS,                                               ');
      ADD('          X.MTR_CD             MTR_CD,                                                  ');
      ADD('          X.MTR_SUBCD          MTR_SUBCD,                                               ');
      ADD('          X.PRC                PRC,                                                     ');
      ADD('          X.PUTIN_DTE          PUTIN_DTE,                                               ');
      ADD('          isnull(Y.CONT_PRC, 0)  CONT_PRC,                                              ');
      ADD('          isnull(Y.CONT_DTE, '''')  CONT_DTE,                                             ');
      ADD('          Z.FEECD              FEECD,                                                   ');
      ADD('          Z.MTR_FRCT_CLS       MTR_FRCT_CLS,                                            ');
      ADD('          Z.MTR_NM_KOR         MTR_NM_KOR,                                              ');
      ADD('          Z.MTR_NM_ENG2        MTR_NM_ENG2,                                             ');
      ADD('          Z.SZ                 SZ,                                                      ');
      ADD('          Z.EDI_NO             EDI_NO,                                                  ');
      ADD('          Z.VENDOR_CD          VENDOR_CD,                                               ');
      ADD('          K.VENDOR_NM          VENDOR_NM                                                ');
      ADD('    FROM GEMTCDIT Z, GEVNDIFT K,                                                        ');
      ADD('               (select                                                                  ');
      ADD('                 Q.ASSET_CLS       ASSET_CLS,                                           ');
      ADD('                 Q.MTR_CD          MTR_CD,                                              ');
      ADD('                 Q.MTR_SUBCD       MTR_SUBCD,                                           ');
      ADD('                 (isnull(A.PRC,0))    PRC,                                              ');
      ADD('                 B.PUTIN_DTE       PUTIN_DTE                                            ');
      ADD('                  from                                                                  ');
      ADD('                     GEMDPIDT A, GEMDPICT B,                                            ');	
      ADD('                            (Select Max(BB.PUTIN_DTE) PUTIN_DTE,                        ');
      ADD('                                 AA.ASSET_CLS ASSET_CLS,                                ');
      ADD('                                 AA.MTR_CD    MTR_CD,                                   ');
      ADD('                                 AA.MTR_SUBCD MTR_SUBCD                                 ');
      ADD('                               from  GEMDPIDT AA, GEMDPICT BB, GEMTCDIT C               ');
      ADD('                             WHERE AA.PUTIN_CLS  = BB.PUTIN_CLS                         ');
      ADD('                               And   AA.DEPT_CD    = BB.DEPT_CD                         ');
      ADD('                               And  AA.YR          = BB.YR                              ');
      ADD('                               And  AA.SEQ         = BB.SEQ                             ');
      ADD('                               And  AA.ASSET_CLS   = C.ASSET_CLS                        ');
      ADD('                               And  AA.MTR_CD      = C.MTR_CD                           ');
      ADD('                               And  AA.MTR_SUBCD   = C.MTR_SUBCD                        ');
      ADD('                               And  AA.DEPT_CD     = C.MGT_DEPT                         ');
      ADD('                               AND  BB.DEPT_CD     = '''+Trim(combx_MgtDept.Text)+'''                              ');
      ADD('                               AND  BB.PUTIN_DTE  <= '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''                       ');
      ADD('                             GROUP BY AA.ASSET_CLS, AA.MTR_CD, AA.MTR_SUBCD) Q          ');
      ADD('                Where  A.PUTIN_CLS  = B.PUTIN_CLS                                       ');
      ADD('                  And  A.DEPT_CD    = B.DEPT_CD                                         ');
      ADD('                  And  A.YR         = B.YR                                              ');
      ADD('                  And  A.SEQ        = B.SEQ                                             ');
      ADD('                  And  A.ASSET_CLS  = Q.ASSET_CLS                                       ');
      ADD('                  And  A.MTR_CD     = Q.MTR_CD                                          ');
      ADD('                  AND  A.MTR_SUBCD  = Q.MTR_SUBCD                                       ');
      ADD('                  AND  B.PUTIN_DTE = Q.PUTIN_DTE) X,                                    ');
      ADD('                                                                                        ');
      ADD('                 (select                                                                ');
      ADD('                 Q.ASSET_CLS       ASSET_CLS,                                           ');
      ADD('                 Q.MTR_CD          MTR_CD,                                              ');
      ADD('                 Q.MTR_SUBCD       MTR_SUBCD,                                           ');
      ADD('                 MAX(A.CONT_PRC)   CONT_PRC,                                            ');
      ADD('                 MAX(A.CONT_DTE)   CONT_DTE                                             ');
      ADD('                from                                                                    ');
      ADD('                   GEBFCSTT A,                                                          ');
      ADD('                            (Select Max(B.CONT_DTE) CONT_DTE,                           ');
      ADD('                                 B.ASSET_CLS ASSET_CLS,                                 ');
      ADD('                                 B.MTR_CD    MTR_CD,                                    ');
      ADD('                                 B.MTR_SUBCD MTR_SUBCD                                  ');
      ADD('                               from  GEBFCSTT B, GEMTCDIT C                             ');
      ADD('                             WHERE                                                      ');
      ADD('                                    B.ASSET_CLS   = C.ASSET_CLS                         ');
      ADD('                               And  B.MTR_CD      = C.MTR_CD                            ');
      ADD('                               And  B.MTR_SUBCD   = C.MTR_SUBCD                         ');	
      ADD('                                        AND  C.MGT_DEPT    =  '''+Trim(combx_MgtDept.Text)+'''                     ');
      ADD('                               AND  B.CONT_DTE   <= '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''                        ');
      ADD('                               GROUP BY B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD) Q           ');
      ADD('                Where                                                                   ');
      ADD('                       A.ASSET_CLS  = Q.ASSET_CLS                                       ');
      ADD('                  And  A.MTR_CD     = Q.MTR_CD                                          ');
      ADD('                  AND  A.MTR_SUBCD  = Q.MTR_SUBCD                                       ');
      ADD('                  AND  A.CONT_DTE   < Q.CONT_DTE                                        ');
      ADD('                GROUP BY Q.ASSET_CLS, Q.MTR_CD, Q.MTR_SUBCD) Y                          ');
      ADD('                                                                                        ');
      ADD('WHERE                                                                                   ');
      ADD('     X.ASSET_CLS    *= Y.ASSET_CLS                                                      ');
      ADD('AND  X.MTR_CD       *= Y.MTR_CD                                                         ');
      ADD('AND  X.MTR_SUBCD    *= Y.MTR_SUBCD                                                      ');
      ADD('AND  X.ASSET_CLS    = Z.ASSET_CLS                                                       ');
      ADD('AND  X.MTR_CD       = Z.MTR_CD                                                          ');
      ADD('AND  X.MTR_SUBCD    = Z.MTR_SUBCD                                                       ');
      ADD('AND  K.VENDOR_CD =* Z.VENDOR_CD                                                         ');
      ADD('ORDER BY Z.FEECD                                                        ');     
//      ParamByName('I_DEPT_CD').value   := combx_MgtDept.Text;
//      ParamByName('I_PUTIN_DTE').value := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
    end;
    CDSet_4637.Open;
//    CDSet_4637.IndexFieldNames := 'FEECD';

    IF RadioGroup1.ItemIndex = 1 then
    begin
      CDSet_4637.Filtered := False;
      CDSet_4637.Filter := 'MTR_FRCT_CLS = '''+ cbobunryu.TEXT+ '''';
      CDSet_4637.Filtered := True;
    end;
  end;

  HideWait;

  if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4637R0.QuickRep1.PreviewModal
  else
     GE4637R0.QuickRep1.Print;

  GE4637R0.Close;



end;


procedure TGE4637S0.RadioGroup1Click(Sender: TObject);
begin
  Panel2.Visible := (RadioGroup1.ItemIndex = 1);
  if Panel2.Visible = false then
    cbobunryu.Text := '';
end;


procedure TGE4637S0.FormShow(Sender: TObject);
begin
  Panel2.Visible := false;
  DTP_T.Date := date;

  CDSet_Bunryu.Active := False;
  with CDSet_Bunryu do begin
  	with SQL do begin
  	Clear;
    Add(' Select     MTR_FRCT_CLS    ');
    Add('    from    GESTMTST            ');
    Add('   Where    MGT_DEPT = '''+Trim(combx_MgtDept.text)+'''     ');
//    EP_Bunryu.SelectRPC.Params.ParamByName('DEPT_CD').value := combx_MgtDept.text;
		end;
    CDSet_Bunryu.active := True;
    if CDSet_Bunryu.recordcount = 0 then exit;
    CDSet_Bunryu.First;
    Cbobunryu.Clear;
    while not EOF do
    begin
      cbobunryu.Items.Add(FieldbyName('MTR_FRCT_CLS').AsString); // 물품분류코드
      Next;
    end; // while end
  end; // CDSet_Bunryu end
end;



procedure TGE4637S0.cbobunryuClick(Sender: TObject);
begin
  with CDSet_Bnm do begin
    Active := False;
    with SQL do begin
    	Clear;
      ADD('Select     MTR_FRCT_CLS,                                ');
      ADD('           MTR_FRCT_NM                                  ');
      ADD('   from   GESTMTST                                      ');
      ADD('  Where   (   MTR_FRCT_CLS like '''+Trim(cbobunryu.Text)+''' || ''%''   )  ');
    end;
//    EP_Bnm.SelectRPC.Params.ParamByName('I_MTR_FRCT_CLS').value := cbobunryu.Text;
    Active := True;
    if recordcount = 0 then exit;
    stx_DeptbunryuNm.Caption := FieldByName('MTR_FRC_NM').AsString;
  end;
end;



procedure TGE4637S0.cbobunryuKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if key = VK_RETURN then cbobunryuClick(Sender);
end;

end.
