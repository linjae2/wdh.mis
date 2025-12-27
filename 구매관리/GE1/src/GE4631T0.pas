//--------------------------------------------------------------------------------//
//  Form Id     : GE4631S0
//  Description : 재고 결산관리 제조회사별 순위 현황 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4631T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin;

type
  TGE4631S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label11: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    RadioGroup1: TRadioGroup;
    RadioGroup2: TRadioGroup;
    Label4: TLabel;
    Label9: TLabel;
    Panel_Acct: TPanel;
    Label5: TLabel;
    Panel_Mony: TPanel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    SpinEdit_F: TSpinEdit;
    SpinEdit_T: TSpinEdit;
    Label8: TLabel;
    RadioGroup3: TRadioGroup;
    Label10: TLabel;
    CheckBox1: TCheckBox;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    combx_acct: TComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4631S0: TGE4631S0;
  iStart: integer;
implementation

uses GE4631B0, DBT1, DBT9, GEFunc, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4631S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4631S0 := nil;
end;

procedure TGE4631S0.BitBtn1Click(Sender: TObject);
begin
  close;
end;

procedure TGE4631S0.Bbt_PreviewClick(Sender: TObject);
var
  SUM_INDEX, PUTIN_SUM_MONY, sand, s: String;
  TempStringLst: Tstringlist;
  i, j: integer;
begin
{  s := '';
  TempStringLst := TStringList.Create;
  TempStringLst.Add('제조회사코드'+#9+ '제조회사명'+#9+ '자산구분'  +#9+ '물품코드'+#9+ '물품부코드' +#9
                    + '한글명'    +#9+ '영문명'   +#9+ '규격'+#9+ '단위'+#9
                    +'계정과목'+#9 + '입고수량'+#9+ '입고금액'+#9 );
 }
  ShowWait(1);
  Application.ProcessMessages;
  GE4631R0 := TGE4631R0.Create(Application);
  with GE4631R0 do begin
    CDSet_MAKER.Active := False;
    with CDSet_Maker.SQL do begin
    	Clear;
      ADD('Select                                                             ');
      ADD('     MAX(F.MAKER_CD)       MAKER_CD,                               ');
      ADD('     MAX(F.MAKER_NM)       MAKER_NM,                               ');
      ADD('     MAX(F.NAT_YN)         NAT_YN,                                 ');
      ADD('     F.ASSET_CLS           ASSET_CLS,                              ');
      ADD('     F.MTR_CD              MTR_CD,                                 ');
      ADD('     F.MTR_SUBCD           MTR_SUBCD,                              ');
      ADD('     MAX(F.MTR_NM_KOR)     MTR_NM_KOR,                             ');
      ADD('     MAX(F.MTR_NM_ENG2)    MTR_NM_ENG2,                            ');
      ADD('     MAX(F.SZ)             SZ,                                     ');
      ADD('     MAX(F.UNT)            UNT,                                    ');
      ADD('     MAX(F.ACCT_CD)        ACCT_CD,                                ');
      ADD('   SUM(isnull(F.QTY,0))            SUM_QTY,                          ');
      ADD('   SUM(isnull(F.PUTIN_MONY,0))     PUTIN_MONY,                       ');
      ADD('   MAX(F.PUTIN_SUM_MONY) PUTIN_SUM_MONY                    ');
      ADD('FROM                                                               ');
      ADD('  (select                                                          ');
      ADD('     C.MAKER_CD       MAKER_CD,                                    ');
      ADD('     D.MAKER_NM       MAKER_NM,                                    ');
      ADD('     D.NAT_YN         NAT_YN,                                      ');
      ADD('     C.ASSET_CLS      ASSET_CLS,                                   ');
      ADD('     C.MTR_CD         MTR_CD,                                      ');
      ADD('     C.MTR_SUBCD      MTR_SUBCD,                                   ');
      ADD('     C.MTR_NM_KOR     MTR_NM_KOR,                                  ');
      ADD('     C.MTR_NM_ENG2    MTR_NM_ENG2,                                 ');
      ADD('     C.SZ             SZ,                                          ');
      ADD('     C.UNT            UNT,                                         ');
      ADD('     C.ACCT_CD        ACCT_CD,                                     ');
      ADD('     A.QTY            QTY,                                         ');
      ADD('     A.PUTIN_MONY     PUTIN_MONY,                                  ');
      ADD('     E.PUTIN_SUM_MONY PUTIN_SUM_MONY                               ');
      ADD('   from                                                            ');
      ADD('     GEMDPIDT A, GEMDPICT B, GEMTCDIT C, GEMANCOT D,               ');
      ADD('     (select                                                       ');
      ADD('        C.MAKER_CD        MAKER_CD,                                ');
      ADD('        SUM(isnull(A.PUTIN_MONY, 0)) PUTIN_SUM_MONY                           ');
      ADD('      from GEMDPIDT A, GEMDPICT B, GEMTCDIT C                      ');
      ADD('      Where A.PUTIN_CLS  = B.PUTIN_CLS                             ');	
      ADD('        And A.DEPT_CD    = B.DEPT_CD                               ');
      ADD('        And A.YR         = B.YR                                    ');
      ADD('        And A.SEQ        = B.SEQ                                   ');
      ADD('        And A.ASSET_CLS  = C.ASSET_CLS                             ');
      ADD('        And A.MTR_CD     = C.MTR_CD                                ');
      ADD('        And A.MTR_SUBCD  = C.MTR_SUBCD                             ');
      ADD('        And C.BUY_REQ_YN = ''Y''                                     ');
      if Trim(combx_acct.text) <> '' then
	      ADD('     And C.ACCT_CD    = '''+combx_acct.text+'''                 ');
      ADD('        And A.DEPT_CD    = '''+combx_MgtDept.Text+'''                              ');
      ADD('        And B.PUTIN_DTE between '''+FormatDateTime('yyyy-mm-dd',GE4631S0.DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd',GE4631S0.DTP_T.Date)+'''      ');
      ADD('      Group  BY C.MAKER_CD                                         ');
      ADD('     ) E                                                           ');
      ADD('   Where A.PUTIN_CLS  = B.PUTIN_CLS                                ');
      ADD('     And A.DEPT_CD    = B.DEPT_CD                                  ');
      ADD('     And A.YR         = B.YR                                       ');
      ADD('     And A.SEQ        = B.SEQ                                      ');
      ADD('     And A.ASSET_CLS  = C.ASSET_CLS                                ');
      ADD('     And A.MTR_CD     = C.MTR_CD                                   ');
      ADD('     And A.MTR_SUBCD  = C.MTR_SUBCD                                ');
      ADD('     And C.BUY_REQ_YN = ''Y''                                        ');
      ADD('     And C.MAKER_CD   *= D.MAKER_CD                              ');
      ADD('     And E.MAKER_CD   = C.MAKER_CD                                 ');
      ADD('     And A.DEPT_CD    = '''+combx_MgtDept.Text+'''                                 ');
      if Trim(combx_acct.text) <> '' then
	      ADD('     And C.ACCT_CD    = '''+combx_acct.text+'''                 ');
			if not(CheckBox1.Checked) then
      	ADD('     And D.NAT_YN     = ''1''                   ');
      ADD('     And B.PUTIN_DTE between '''+FormatDateTime('yyyy-mm-dd',GE4631S0.DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd',GE4631S0.DTP_T.Date)+'''      ');
      ADD('  ) F                                                              ');
      ADD('Group By F.ASSET_CLS, F.MTR_CD, F.MTR_SUBCD  order by PUTIN_SUM_MONY, MAKER_CD                       ');
//      ParamByName('I_DEPT_CD').value   := combx_MgtDept.Text;
//      ParamByName('PUTIN_DTE_F').value := DateToStr(GE4631S0.DTP_F.Date);
//      ParamByName('PUTIN_DTE_T').value := DateToStr(GE4631S0.DTP_T.Date);
//      ParamByName('I_ACCT_CD').value   := combx_acct.text;

//      begin
//        if not(CheckBox1.Checked) then ParamByName('I_NAT_YN').value := '1'
//                                  else ParamByName('I_NAT_YN').value := '';
      end;
    CDSet_MAKER.Active := True;
//    CDSet_MAKER.AddIndex(Sum_Index, 'PUTIN_SUM_MONY;MAKER_CD', [ixDescending]); // 금액을 내림차순으로 정렬

{   CDSet_MAKER.First;
    for j := 0 to (CDSet_MAKER.RecordCount-1) do begin
      s := '';
      for i := 0 to (CDSet_MAKER.FieldCount -1) do begin
        s := s + (CDSet_MAKER.Fields[i].AsString) + #9 ;
      end;
      TempStringLst.Add(S);
      CDSet_MAKER.Next;
    end;
    TempStringLst.SaveToFile('제조회사별 순위현황' + '.xls');
    HideWait;
    MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK],0);
    TempStringLst.Free;
}
  end;

  HideWait;

  if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4631R0.QuickRep1.PreviewModal
                                          else GE4631R0.QuickRep1.Print;
  GE4631R0.Close;
end;

procedure TGE4631S0.RadioGroup1Click(Sender: TObject);
begin
   Panel_Acct.Visible := (RadioGroup1.ItemIndex = 1); // 계정과목 선택
   if Panel_Acct.Visible = false then
      combx_acct.Text := '';
end;

procedure TGE4631S0.FormCreate(Sender: TObject);
begin
  //iStart := 0;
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

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);  
end;

procedure TGE4631S0.RadioGroup2Click(Sender: TObject);
begin
   Panel_Mony.Visible := (RadioGroup2.ItemIndex = 0); // 입고금액순 선택
end;

procedure TGE4631S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

   with DM9 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;





   with CDSet_ACC do
     begin
     active := false;
     CDSet_ACC.Parameters.ParamByName('deptcd').value := combx_MgtDept.text;
     active := true;
     //if not(Active) then Open;
     First;
     combx_acct.Clear;
     while not EOF do
     begin
      combx_acct.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
      Next;
     end;
   end;
   end;

end;

procedure TGE4631S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4631S0.FormShow(Sender: TObject);
begin
    DTP_F.Date := date;
    DTP_T.Date := date;
end;

end.
