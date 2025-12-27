{==============================================================================
   화일이름 : GE2403T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 
   화일설명 : 구매/재고 구매요구관리 단가계약만료 도래명세서 출력
              단가계약공통, 명세, 물품코드정보, 거래처 정보, 제조회사
              을 Query하여 자료를 조회한다.
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE2403T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,         ADODB, ShellAPI;

type
  TGE2403S0 = class(TForm)
    Panel1: TPanel;
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    BBPreview: TBitBtn;
    lb_Date: TLabel;
    lb_Dept: TLabel;
    dtp_Date: TDateTimePicker;
    rg_Select: TRadioGroup;
    Label3: TLabel;
    Combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    pn_AcctCd: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    ed_AcctCdF: TEdit;
    ed_AcctCdT: TEdit;
    Combx_MgtDeptnm: TComboBox;
    CDSet_ConXpire: TADOQuery;
    CDSet_ConXpirePRC_CONT_NO: TStringField;
    CDSet_ConXpireA_PRC_CONT_CLS: TStringField;
    CDSet_ConXpireA_DEPT_CD: TStringField;
    CDSet_ConXpireA_YR: TStringField;
    CDSet_ConXpireA_SEQ: TIntegerField;
    CDSet_ConXpireA_CONT_DTE: TStringField;
    CDSet_ConXpireA_VENDOR_CD: TStringField;
    CDSet_ConXpireB_CONT_WAY_CD: TStringField;
    CDSet_ConXpireA_EXT_EDTE: TStringField;
    CDSet_ConXpireA_REQ_DEPT_CD: TStringField;
    CDSet_ConXpireB_ACCT_CD: TStringField;
    CDSet_ConXpireB_MAKER_CD: TStringField;
    CDSet_ConXpireB_PRC: TBCDField;
    CDSet_ConXpireB_ASSET_CLS: TStringField;
    CDSet_ConXpireB_MTR_CD: TStringField;
    CDSet_ConXpireB_MTR_SUBCD: TStringField;
    CDSet_ConXpireC_MTR_NM_KOR: TStringField;
    CDSet_ConXpireC_SZ: TStringField;
    CDSet_ConXpireC_UNT: TStringField;
    CDSet_ConXpireD_VENDOR_NM: TStringField;
    CDSet_ConXpireE_MAKER_NM: TStringField;
    Bbt_Excel: TBitBtn;
    CDSet_ConXpireTOUT_QTY: TBCDField;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure BBPreviewClick(Sender: TObject);
    procedure rg_SelectClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Combx_MgtDeptnmClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE2403S0: TGE2403S0;

implementation

uses GE2403B0,  DBT1, GeFunc, DBT0, GEWait;

{$R *.DFM}

procedure TGE2403S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE2403S0 := nil;
end;

procedure TGE2403S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE2403S0.BBPreviewClick(Sender: TObject);
var
   sXLS : STring;
begin
   GE2403R0 := TGE2403R0.Create(Application);
   ShowWait(7);
   Application.ProcessMessages;

   with CDSet_ConXpire do
   begin
      Filter := '';
      Filtered := False;
      //ge1_d_03.sql geu_sel_GEUNCNCT_02:  단가계약공통 테이블을 조회
      Close;
      Sql.BeginUpdate;
      SQL.Clear;
      SQL.Add( ' select A.PRC_CONT_CLS||A.DEPT_CD||A.YR||convert(varchar,A.SEQ)  PRC_CONT_NO  ' );
      SQL.Add(  '      , A.PRC_CONT_CLS        A_PRC_CONT_CLS                                 ' );
      SQL.Add(  '      , A.DEPT_CD             A_DEPT_CD                                      ' );
      SQL.Add(  '      , A.YR                  A_YR                                           ' );
      SQL.Add(  '      , A.SEQ                 A_SEQ                                          ' );
      SQL.Add(  '      , A.CONT_DTE            A_CONT_DTE                                     ' );
      SQL.Add(  '      , A.VENDOR_CD           A_VENDOR_CD                                    ' );
      SQL.Add(  '      , B.CONT_WAY_CD         B_CONT_WAY_CD                                  ' );
      SQL.Add(  '      , A.EXT_EDTE            A_EXT_EDTE                                     ' );
      SQL.Add(  '      , A.REQ_DEPT_CD         A_REQ_DEPT_CD                                  ' );
      SQL.Add(  '      , B.ACCT_CD             B_ACCT_CD                                      ' );
      SQL.Add(  '      , B.MAKER_CD            B_MAKER_CD                                     ' );
      SQL.Add(  '      , B.PRC                 B_PRC                                          ' );
      SQL.Add(  '      , B.ASSET_CLS           B_ASSET_CLS                                    ' );
      SQL.Add(  '      , B.MTR_CD              B_MTR_CD                                       ' );
      SQL.Add(  '      , B.MTR_SUBCD           B_MTR_SUBCD                                    ' );
      SQL.Add(  '      , C.MTR_NM_KOR          C_MTR_NM_KOR                                   ' );
      SQL.Add(  '      , C.SZ                  C_SZ                                           ' );
      SQL.Add(  '      , C.UNT                 C_UNT                                          ' );
      SQL.Add(  '      , D.VENDOR_NM           D_VENDOR_NM                                    ' );
      SQL.Add(  '      , E.MAKER_NM            E_MAKER_NM                                     ' );
      SQL.Add(  '      , isnull((select SUM(QTY)                                              ' );
      SQL.Add(  '                 from GEMDPOCT AA, GEMDPODT BB                               ' );
      SQL.Add(  '                where AA.TOUT_DTE between A.CONT_SDTE and A.EXT_EDTE         ' );
      SQL.Add(  '                  and AA.TOUT_CLS <> ''C''                                   ' );
      SQL.Add(  '                  and AA.DEPT_CD  = A.REQ_DEPT_CD                            ' );
      SQL.Add(  '                  and BB.TOUT_CLS = AA.TOUT_CLS                              ' );
      SQL.Add(  '                  and BB.DEPT_CD  = AA.DEPT_CD                               ' );
      SQL.Add(  '                  and BB.YR       = AA.YR                                    ' );
      SQL.Add(  '                  and BB.SEQ      = AA.SEQ                                   ' );
      SQL.Add(  '                  and BB.ASSET_CLS = B.ASSET_CLS                             ' );
      SQL.Add(  '                  and BB.MTR_CD    = B.MTR_CD                                ' );
      SQL.Add(  '                  and BB.MTR_SUBCD = B.MTR_SUBCD),0) TOUT_QTY                ' );
      SQL.Add(  '   from GEUNCNCT A, GEUNCNDT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E           ' );
      SQL.Add(  '  where                                                                      ' );
      SQL.Add(  '        A.PRC_CONT_CLS = B.PRC_CONT_CLS                                      ' );
      SQL.Add(  '    and A.DEPT_CD      = B.DEPT_CD                                           ' );
      SQL.Add(  '    and A.YR           = B.YR                                                ' );
      SQL.Add(  '    and A.SEQ          = B.SEQ                                               ' );
      SQL.Add(  '    and B.ASSET_CLS    = C.ASSET_CLS                                         ' );
      SQL.Add(  '    and B.MTR_CD       = C.MTR_CD                                            ' );
      SQL.Add(  '    and B.MTR_SUBCD    = C.MTR_SUBCD                                         ' );
      SQL.Add(  '    and C.BUY_REQ_YN   = ''Y''                                               ' );
      SQL.Add(  '    and A.VENDOR_CD    = D.VENDOR_CD                                         ' );
      SQL.Add(  '    and B.MAKER_CD    *= E.MAKER_CD                                          ' );
      if Trim(Combx_MgtDept.Text) <> '' then
      SQL.Add(  '    and A.REQ_DEPT_CD  = ''' + Trim(Combx_MgtDept.Text) + '''                ' );
      SQL.Add(  '    and A.EXT_EDTE    = ''' + Trim(FormatDateTime('YYYY-MM-DD',dtp_Date.Date)) + '''  ' );
      if ((Trim(ed_AcctCdF.Text) <> '') and (Trim(ed_AcctCdT.Text) <> '')) then
      begin
          SQL.Add(  '    and B.ACCT_CD between ISNULL(RTRIM(LTRIM( ''' + Trim(ed_AcctCdF.Text) + ''' )) , B.ACCT_CD )           ' );
          SQL.Add(  '                      and ISNULL(RTRIM(LTRIM( ''' + Trim(ed_AcctCdF.Text) + ''' )) , B.ACCT_CD )           ' );
      end;
      //parameters.ParamByName('I_DEPT_CD').Value := Combx_MgtDept.Text;
      //parameters.ParamByName('I_DTE').Value     := FormatDateTime('YYYY-MM-DD',dtp_Date.Date);
      //parameters.ParamByName('ACCT_CD_F').Value := ed_AcctCdF.Text;
      //parameters.ParamByName('ACCT_CD_T').Value := ed_AcctCdT.Text;
      Memo1.Text := Sql.Text;
      Sql.EndUpdate;
      Open;

      HideWait;
      if RecordCount < 1 then begin
         MessageDlg('출력할 자료가 없습니다.!!', mtInformation, [mbOK],0);
         exit;
      end;
   end;

   if TBitBtn(Sender) =Bbt_Excel  then
   begin
      AddTitle(CDSet_ConXpire);

      sXLS := '단가계약만료 도래명세서';

      PutData(CDSet_ConXpire, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
          ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
   end
   else if (TBitBtn(Sender).Name = 'BBPreview') then GE2403R0.QuickRep1.PreviewModal
                                           else GE2403R0.QuickRep1.Print;

   GE2403R0.Close;
end;

procedure TGE2403S0.rg_SelectClick(Sender: TObject);
begin
   case rg_select.ItemIndex of
     0 : pn_AcctCd.Visible := False;
     1 : pn_AcctCd.Visible := True;
   end;
   ed_AcctCdF.Text  := '';
   ed_AcctCdT.Text  := '';
end;

procedure TGE2403S0.FormShow(Sender: TObject);
begin
  dtp_Date.Date := date;
  Combx_MgtDept.Text := s_DeptCD;  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE2403S0.FormCreate(Sender: TObject);
begin
   // 관리부서 코드  from  관리부서별 계정과목
  //with DM1.CDSet_OnlyMgtDept do
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      combx_MgtDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString);     // 관리부서코드
      Next;
    end;
  end;

end;

procedure TGE2403S0.Combx_MgtDeptClick(Sender: TObject);
begin
  stx_MgtDeptNm.Caption := GetDeptNm(Combx_MgtDept.Text);
end;

procedure TGE2403S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Combx_MgtDeptClick(Sender);
end;

procedure TGE2403S0.Combx_MgtDeptnmClick(Sender: TObject);
begin
   Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
   stx_MgtDeptNm.caption   := Combx_MgtDeptnm.Text;
end;

end.
