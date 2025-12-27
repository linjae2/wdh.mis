//--------------------------------------------------------------------------------//
//  Form Id     : GE4604S0
//  Description : 재고 결산관리 제조회사별 물품입고현황 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 8
//  AUTHOR      : 강 윤 덕
//  수정이력    : 수정일자 : 1999, 7, 20
//                수 정 자 : 박 선 미
//                수정내역 :
//--------------------------------------------------------------------------------//
unit GE4604T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,  Provider;

type
  TGE4604S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label2: TLabel;
    RadioGroup1: TRadioGroup;
    Label9: TLabel;
    Label11: TLabel;
    Label1: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Panel_Etc: TPanel;
    Label4: TLabel;
    RadioGroup2: TRadioGroup;
    Panel_Mony: TPanel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    SpinEdit_F: TSpinEdit;
    SpinEdit_T: TSpinEdit;
    Panel_Maker: TPanel;
    Label5: TLabel;
    Label8: TLabel;
    RadioGroup3: TRadioGroup;
    Edit_Maker: TEdit;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4604S0: TGE4604S0;

implementation

uses GE4604B0, DBT1, DBT9, GEFunc, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4604S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE4604S0 := nil;
end;

procedure TGE4604S0.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4604S0 := nil;
end;


procedure TGE4604S0.Bbt_PreviewClick(Sender: TObject);
var
  iStart, iEnd, i: Integer;
  fSumMonyStart, fSumMonyEnd: Real;
  Sum_Index, PUTIN_SUM_MONY: String;
begin
  ShowWait(1);
  Application.ProcessMessages;
  GE4604R0 := TGE4604R0.Create(Application);
  with GE4604R0 do begin
    CDSet_Maker.Active := False;
    with CDSet_Maker.SQL do begin
    	Clear;
      ADD('select                                                   ');
      ADD('     A.ASSET_CLS          ASSET_CLS,                     ');
      ADD('     A.MTR_CD             MTR_CD,                        ');
      ADD('     A.MTR_SUBCD          MTR_SUBCD,                     ');
      ADD('     C.MTR_NM_KOR         MTR_NM_KOR,                    ');	
      ADD('     C.MTR_NM_ENG2        MTR_NM_ENG2,                   ');
      ADD('     C.SZ                 SZ,                            ');
      ADD('     C.UNT                UNT,                           ');
      ADD('     B.PUTIN_DTE          PUTIN_DTE,                     ');
      ADD('     B.VENDOR_CD          VENDOR_CD,                     ');
      ADD('     isnull(A.QTY, 0)        QTY,                     ');
      ADD('     isnull(A.PRC, 0)        PRC,                     ');
      ADD('     isnull(A.PUTIN_MONY, 0) PUTIN_MONY,              ');
      ADD('     A.MAKER_CD           MAKER_CD,                      ');
      ADD('     C.ACCT_CD            ACCT_CD,                       ');
      ADD('     D.MAKER_NM           MAKER_NM,                      ');
      ADD('     D.NAT_YN             NAT_YN                         ');
      ADD('from GEMDPIDT A, GEMDPICT B, GEMTCDIT C, GEMANCOT D      ');
      ADD('Where A.PUTIN_CLS  = B.PUTIN_CLS                         ');
      ADD('  And A.DEPT_CD    = B.DEPT_CD                           ');
      ADD('  And A.YR         = B.YR                                ');
      ADD('  And A.SEQ        = B.SEQ                               ');
      ADD('  AND A.MAKER_CD  *= D.MAKER_CD                       ');
      ADD('  And A.ASSET_CLS  = C.ASSET_CLS                         ');
      ADD('  And A.MTR_CD     = C.MTR_CD                            ');
      ADD('  And A.MTR_SUBCD  = C.MTR_SUBCD                         ');	
      ADD('  And C.BUY_REQ_YN = ''Y''                                 ');
      ADD('  ANd B.DEPT_CD    = '''+combx_MgtDept.Text+'''                         ');
      ADD('  And B.PUTIN_DTE  BETWEEN '''+FormatDateTime('yyyy-mm-dd',DTP_F.Date)+''' AND '''+FormatDateTime('yyyy-mm-dd',DTP_T.Date)+''' ');
      if Trim(edit_maker.Text) <> '' then
	      ADD('  and A.MAKER_CD   = '''+edit_maker.Text+'''        ');
      if  RadioGroup1.ItemIndex = 0 then begin
        case RadioGroup2.ItemIndex of
          0: ADD(' order by  PUTIN_MONY   ');
          1: ADD(' order by  MAKER_NM     ');
          2: ADD(' order by  MAKER_CD     ');
        end;// case end...
      end;
//      ParamByName('I_DEPT_CD').value   := combx_MgtDept.Text;
//      ParamByName('PUTIN_DTE_F').value := FormatDateTime('yyyy-mm-dd',DTP_F.Date);
//      ParamByName('PUTIN_DTE_T').value := FormatDateTime('yyyy-mm-dd',DTP_T.Date);
//      ParamByName('I_MAKER_CD').value  := edit_maker.Text;
    end;
    CDSet_Maker.Active := True;

    IF  RadioGroup1.ItemIndex = 0 THEN BEGIN
      case RadioGroup2.ItemIndex of
        0: BEGIN
//          CDSet_Maker.AddIndex(Sum_Index, 'PUTIN_MONY', [ixDescending]); // 금액을 내림차순으로 정렬
          QRGroup1.Enabled  := FALSE;
          QRBand1.Enabled   := FALSE;
        END;
        1: begin // 제조회사 명순
//          CDSet_Maker.IndexFieldNames := 'MAKER_NM';  // 제조회사명 순으로 정렬
          QRLABEL17.Enabled := FALSE;
          QRLABEL20.Enabled := FALSE;
          QRLABEL21.Enabled := FALSE;
          QRLABEL23.Enabled := FALSE;
        end;
        2: begin // 제조회사 코드순
//          CDSet_Maker.IndexFieldNames := 'MAKER_CD'; // 제조회사 코드순으로 정렬
          QRLABEL17.Enabled := FALSE;
          QRLABEL20.Enabled := FALSE;
          QRLABEL21.Enabled := FALSE;
          QRLABEL23.Enabled := FALSE;
        end;
      end;// case end...
    END;

    if GE4604S0.RadioGroup3.ItemIndex = 1 then BEGIN// 외국회사 포함 여부 (1 : 포함안함)
      CDSet_Maker.Filtered := false;
      CDSet_Maker.Filter := 'NAT_YN = ''1'''; // (1 : 국내)
      CDSet_Maker.Filtered := True;
    END;
  end;

  HideWait;
  if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4604R0.QuickRep1.PreviewModal // 미리보기 버튼 클릭...
                                          else GE4604R0.QuickRep1.Print;
  GE4604R0.Close;
end;



procedure TGE4604S0.RadioGroup1Click(Sender: TObject);
begin
  Panel_Maker.Visible := (RadioGroup1.ItemIndex = 1 );
  Panel_Etc.Visible := not(RadioGroup1.ItemIndex = 1 );

  IF Panel_Maker.Visible= FALSE THEN
     Edit_Maker.Text := '';
end;


procedure TGE4604S0.RadioGroup2Click(Sender: TObject);
begin
  Panel_Mony.Visible := (RadioGroup2.ItemIndex = 0) ;
end;


procedure TGE4604S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

  with DM9 do
    begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
      CDSet_Eqal.Active := True;
      stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
    end;
end;


procedure TGE4604S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;



procedure TGE4604S0.FormCreate(Sender: TObject);
begin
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



procedure TGE4604S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;



end.
