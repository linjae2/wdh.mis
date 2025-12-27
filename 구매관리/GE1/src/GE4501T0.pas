//--------------------------------------------------------------------------------//
//  Form Id     : GE4501S0
//  Description : 재고 결산관리 계정별 물품입출고현황출력
//  Remark      : 특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 7, 2
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//
unit GE4501T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   Spin, ShellAPI;

type
  TGE4501S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    bbt_CLose: TBitBtn;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Label11: TLabel;
    dtp_Dte: TDateTimePicker;
    Label1: TLabel;
    Cbo_acct1: TComboBox;
    Label2: TLabel;
    Cbo_acct2: TComboBox;
    Label3: TLabel;
    rg1: TRadioGroup;
    bbt_Print: TBitBtn;
    Bbt_Preview: TBitBtn;
    dtp_Dte_t: TDateTimePicker;
    Label4: TLabel;
    Bbt_Excel2: TBitBtn;
    Memo1: TMemo;
    BitBtn1: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure rg1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure Cbo_acct1Change(Sender: TObject);
    procedure bbt_CLoseClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4501S0: TGE4501S0;

implementation

uses GE4501B0, DBT1, GEFunc,   GE4501B1,   GE4501B2, GEWait, DBT0 ;

{$R *.DFM}
procedure TGE4501S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_onlyMgtDept.Close;

   Action := caFree;

end;

procedure TGE4501S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;

   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

    Cbo_acct1.Items.Clear;
    Cbo_acct2.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      Active := False;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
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

procedure TGE4501S0.FormCreate(Sender: TObject);
begin
  dtp_Dte.Date := Date;
  with DM1.CDSet_onlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;


end;

procedure TGE4501S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4501S0.FormShow(Sender: TObject);
begin
  combx_MgtDept.ItemIndex := combx_MgtDept.Items.IndexOf(s_DeptCD);
  combx_MgtDeptClick(Sender);
end;

procedure TGE4501S0.rg1Click(Sender: TObject);
var
   year, month, day:word;
begin
      if rg1.ItemIndex = 0 then begin
         dtp_Dte.Date        := Date;
         dtp_Dte_t.Visible   := False;
         Label4.Visible      := False;

      end
      else begin

         DecodeDate(Date, year, month, day);
         dtp_Dte.Date := StrToDate(IntToStr(year) + '-01-01');

         dtp_Dte_t.Date      := Date;
         dtp_Dte_t.Visible   := True;
         Label4.Visible      := True;
      end;
end;

procedure TGE4501S0.BitBtn1Click(Sender: TObject);
var CaSum : Real;
    sXLS  : String;
begin
//신청부서가 아닌 이동진료에서 사용한 물품 분리  산출
//예를 들어 신청은 원무팀에서 했어도 사용은 이동진료에서 했으면 이것을 분리해서 표기
//메뉴->재고단가재계산 후 영림쌤에게 드리는 출력물임
    ShowWait(1);
    Application.ProcessMessages;
    GE4501R2 := TGE4501R2.Create(Application);
    if rg1.ItemIndex = 0 then
       dtp_Dte_t.Date := dtp_Dte.Date;

    with GE4501R2 do
    begin
        GE4501R2.setQuery(combx_MgtDept.Text
                         ,stx_MgtDeptNm.Caption
                         ,FormatDateTime('YYYY-MM', dtp_Dte.Date)
                         ,FormatDateTime('YYYY-MM', dtp_Dte_t.Date)
                         ,Cbo_acct1.Text
                         ,Cbo_acct2.Text);
    Memo1.Lines.Text := CDSet_InOut.SQL.Text;
    end;

    HideWait;
    if GE4501R2.CDSet_InOut.RecordCount < 1 then
    begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
    end;

    GE4501R2.CDSet_InOut.First;
    while Not GE4501R2.CDSet_InOut.EOF do begin
      GE4501R2.CDSet_InOut.Edit;
      GE4501R2.CDSet_InOut.FieldByName('BASIC_MONY').Value;
      GE4501R2.CDSet_InOut.FieldByName('PUTIN_SUM_MONY').Value;
      GE4501R2.CDSet_InOut.FieldByName('END_MONY').Value;
      GE4501R2.CDSet_InOut.Next;
    end;

    GE4501R2.QuickRep1.PreviewModal;

   GE4501R2.Close;
end;

procedure TGE4501S0.Bbt_PreviewClick(Sender: TObject);
var CaSum : Real;
    sXLS  : String;
begin
    ShowWait(1);
    Application.ProcessMessages;
    GE4501R1 := TGE4501R1.Create(Application);
    if rg1.ItemIndex = 0 then
       dtp_Dte_t.Date := dtp_Dte.Date;

    with GE4501R1 do
    begin
        GE4501R1.setQuery(combx_MgtDept.Text
                         ,stx_MgtDeptNm.Caption
                         ,FormatDateTime('YYYY-MM', dtp_Dte.Date)
                         ,FormatDateTime('YYYY-MM', dtp_Dte_t.Date)
                         ,Cbo_acct1.Text
                         ,Cbo_acct2.Text);
    Memo1.Lines.Text := CDSet_InOut.SQL.Text;
    end;

    HideWait;
    if GE4501R1.CDSet_InOut.RecordCount < 1 then
    begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
    end;

    GE4501R1.CDSet_InOut.First;
    while Not GE4501R1.CDSet_InOut.EOF do begin
      GE4501R1.CDSet_InOut.Edit;
      GE4501R1.CDSet_InOut.FieldByName('BASIC_MONY').Value;
      GE4501R1.CDSet_InOut.FieldByName('PUTIN_SUM_MONY').Value;
      GE4501R1.CDSet_InOut.FieldByName('END_MONY').Value;
      GE4501R1.CDSet_InOut.Next;
    end;

    if TBitBtn(Sender) = Bbt_Excel2 then
    begin{ 엑셀저장버튼클릭시... }
        AddTitle(GE4501R1.CDSet_InOut);
        sXLS := '계정별물품입출고현황출력(기간별)';

        PutData(GE4501R1.CDSet_InOut, sXLS);
        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
    end

   else if (TBitBtn(Sender) = Bbt_Preview) then
      GE4501R1.QuickRep1.PreviewModal
   else
     GE4501R1.QuickRep1.Print;

   GE4501R1.Close;
end;

procedure TGE4501S0.Cbo_acct1Change(Sender: TObject);
begin
   Cbo_acct2.TEXT := Cbo_acct1.TEXT;
end;

procedure TGE4501S0.bbt_CLoseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4501S0.FormDestroy(Sender: TObject);
begin
  GE4501S0 := nil;
end;

procedure TGE4501S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible then Memo1.Visible := False
    else Memo1.Visible := True;
  end;

end;


end.
