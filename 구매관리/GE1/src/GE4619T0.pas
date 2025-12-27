{==============================================================================
   화일이름 : GE4619T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 동일성분 물품 구입 현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4619T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids, DBGrids, DBCtrls, Dialogs;

type
  TGE4619S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label11: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Close: TBitBtn;
    Label3: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_CloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_MgtDeptClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4619S0: TGE4619S0;

implementation

uses
   DBT3, GE4619B0, DBT1, GeFunc, DBT0, GEWait;

{$R *.DFM}

procedure TGE4619S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;

  with DM1.CDSet_onlymgtdept do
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

procedure TGE4619S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE4619S0 := nil;
end;

procedure TGE4619S0.bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4619S0.bbt_PreviewClick(Sender: TObject);
var
   sDateF, sDateT : String;
   bIsData : Boolean;
begin
   ShowWait(1);
   Application.ProcessMessages;

   sDateF := FormatDateTime('YYYY-MM', DTP_F.Date);
   sDateT := FormatDateTime('YYYY-MM', DTP_T.Date);

   with DM1 do begin
      with CDSet4619.Parameters do begin
         ParamByName('I_PUTIN_CLS').Value   := 'A';
         ParamByName('I_DEPT_CD').Value     := combx_MgtDept.Text;
         ParamByName('I_PUTIN_DTE_F').Value := sDateF+'-01';
         ParamByName('I_PUTIN_DTE_T').Value := sDateT+'-31';
      end;

      CDSet4619.Active := True;
//      CDSet4619.IndexFieldNames := 'MTR_NM_ENG2;SZ;MTR_CD;PUTIN_DTE';
      HideWait;
      bIsData := (CDSet4619.RecordCount > 0);
   end;

   if bIsData then begin
      GE4619R0 := TGE4619R0.Create(Application);
      GE4619R0.QRLabel4.Caption := '부    서 : ' + combx_MgtDept.Text;
      GE4619R0.QRLabel3.Caption := '기준년월 : ' + sDateF + ' ~ ' + sDateT;
      if (TBitBtn(Sender).Name = 'bbt_Preview') then GE4619R0.qrPrint.PreviewModal
                                                else GE4619R0.qrPrint.Print;
      GE4619R0.Free;
   end else
      ShowMessage('자료가 없습니다.!!');

   DM1.CDSet4619.Active := False;
end;

procedure TGE4619S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_MgtDeptClick(Sender);

end;

procedure TGE4619S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;

   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

end;

end.

