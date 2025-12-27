//--------------------------------------------------------------------------------//
//  Form Id     : GE4416S0
//  Description : 전표번호조회
//  Remark      : 기간, 부서코드의 조건에 따라 조회
//  Table       : 지출결의공통(GEOGDCMT),
//                인사(GAINSAMT)
//  DATE        : 1999
//  AUTHOR      : 강 윤 덕
//  수정이력    : 수정일자 : 1999, 6, 18
//                수 정 자 : 박 선 미
//                수정내역 :
//--------------------------------------------------------------------------------//


unit GE4416T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, 
   DBCtrls,   ADODB;

type
  TGE4416S0 = class(TForm)
    Panel1: TPanel;
    bbt_Query: TBitBtn;
    DBGrid1: TDBGrid;
    gbx_QueryCondition: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    bbt_Exit: TBitBtn;
    Label2: TLabel;
    DS_Slip: TDataSource;
    SpeedButton1: TSpeedButton;
    combx_Dept: TComboBox;
    stx_DeptNm: TStaticText;
    CDSet_Slip: TADOQuery;
    CDSet_Slipcolidnm: TStringField;
    CDSet_SlipSlipNo: TStringField;
    CDSet_SlipA_SLP_CLS: TStringField;
    CDSet_SlipA_DEPT_CD: TStringField;
    CDSet_SlipA_YR: TStringField;
    CDSet_SlipA_SEQ: TStringField;
    CDSet_SlipA_CONT_NO: TStringField;
    CDSet_SlipA_MAK_DTE: TStringField;
    CDSet_SlipA_OG_MONY: TFloatField;
    CDSet_SlipA_EXP_NM: TStringField;
    CDSet_SlipA_USER_DATE: TStringField;
    CDSet_SlipA_ID: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSet_Slip_backupCalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure combx_DeptClick(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4416S0: TGE4416S0;

implementation

uses DBT1, GE8206T0, DBT9, GEFunc, DBT0;

{$R *.DFM}

procedure TGE4416S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE4416S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GE4416S0 := nil;
  Action := caFree;
end;

procedure TGE4416S0.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      Combx_Dept.text := sDeptCd;
   end
   else
   begin
      Combx_Dept.text := s_DeptCD;
   end;
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4416S0.bbt_QueryClick(Sender: TObject);
begin
   if Combx_Dept.Text = '' then
   begin
    MessageDlg('부서코드를 입력하세요!!',mtwarning,[mbYes],0);
    exit;
   end
   else
   begin
     ShowWait(1);
     Application.ProcessMessages;

     CDSet_Slip.Close;
     CDSet_Slip.Parameters.ParamByName('I_DEPT_CD').value := Trim(Combx_Dept.Text);
     CDSet_Slip.Parameters.ParamByName('MAK_DTE_F').value := FormatDateTime('YYYY-MM-DD', DTP_F.Date);
     CDSet_Slip.Parameters.ParamByName('MAK_DTE_T').value := FormatDateTime('YYYY-MM-DD', DTP_T.Date);
     CDSet_Slip.Open;     

     HideWait;

     if CDSet_Slip.RecordCount < 1 then
     MessageDlg(stx_DeptNm.Caption + '에 해당되는 자료가 없습니다.',mtinformation,[mbYes],0);
   end;

end;

procedure TGE4416S0.CDSet_Slip_backupCalcFields(DataSet: TDataSet);
begin
   With DataSet do
   begin
     FieldByName('SlipNo').Value := FieldByName('SLP_CLS').Value
                                 + '-' + FieldByName('DEPT_CD').Value
                                 + '-' + FieldByName('YR').Value
                                 + '-' + FieldByName('SEQ').Value ;


     //FieldByName('colidnm').Value := FieldByName('A_ID').AsString
      //                             + ' ' + FieldByName('B_NM').AsString;


   end;

end;

procedure TGE4416S0.FormCreate(Sender: TObject);
begin

	with DM9.CDSet_Dept do begin
  	Close;
    Open;
	  while not EOF do
    begin
      combx_Dept.Items.Add(DM9.CDSet_Dept.FieldbyName('DEPT_CD').AsString);
      Next;
    end;
  end;

end;

procedure TGE4416S0.combx_DeptClick(Sender: TObject);
begin
  if combx_Dept.Text = '' then exit;

  with DM9 do
  begin
    CDSet_Eqal.Close;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_Dept.Text;
    CDSet_Eqal.Open;
    stx_DeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;

end;

procedure TGE4416S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_DeptClick(Sender);

end;

procedure TGE4416S0.SpeedButton1Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0, GE8206S0);
//  GE8206S0.ShowModal;
  GE8206S0.hCallForm := Self.Handle;
  combx_Dept.Text    := sDeptCd;
  stx_DeptNm.Caption := sDeptNm;
//  GE8206S0.Free;

end;

procedure TGE4416S0.FormActivate(Sender: TObject);
begin
  if (GE8206S0 = nil) or (Self.Handle <> GE8206S0.hCallForm) then Exit;

  combx_Dept.Text    := sDeptCd;
  stx_DeptNm.Caption := sDeptNm;
  GE8206S0.hCallForm := 0;
  GE8206S0.Close;
end;

end.
