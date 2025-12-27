//--------------------------------------------------------------------------------//
//  Form Id     : GE3513S0
//  Description : 구매요구관리 계정과목별 계약LISt 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 2
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3513T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,  QRCTRLS, ADODB ;

type
  TGE3513S0 = class(TForm)
    Panel1: TPanel;
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    Bbt_Preview: TBitBtn;
    lb_Date: TLabel;
    DTP_F: TDateTimePicker;
    rg_Select: TRadioGroup;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBLCBx_ACCT_F: TDBLookupComboBox;
    DBLCBx_ACCT_T: TDBLookupComboBox;
    Label13: TLabel;
    DBText1: TDBText;
    DBLCBx_Dept: TDBLookupComboBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBx_DeptClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3513S0: TGE3513S0;

implementation

uses  GE3513B0, DBT1;

{$R *.DFM}

procedure TGE3513S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3513S0 := nil;
end;

procedure TGE3513S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE3513S0.Bbt_PreviewClick(Sender: TObject);
var
     cntData : TADOQuery;
     i : Integer;
begin
      GE3513R0 := TGE3513R0.Create(Application);
      cntData := TADOQuery.Create(Bbt_Preview);
      case RG_Select.ItemIndex of
        0 : cntData := GE3513R0.CDSet_Cont;  // 일반계약
        1 : cntData := GE3513R0.CDSet_PRC;   // 단가계약
        2 : cntData := GE3513R0.CDSet_All;   // 전체
      end;

      cntData.Active := True;


      for i := 0 to (GE3513R0.ComponentCount - 1) do
         if (GE3513R0.Components[i] is TQRDBText) then
            TQRDBText(GE3513R0.Components[i]).DataSet := cntData;

      GE3513R0.QuickRep1.DataSet := cntData;

      if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
         GE3513R0.QuickRep1.PreviewModal
      else                               // 출력 버튼 클릭...
         GE3513R0.QuickRep1.Print;

      cntData := nil;
      cntData.Free;
      GE3513R0.Free;

end;

procedure TGE3513S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE3513S0.DBLCBx_DeptClick(Sender: TObject);
begin
 with DM1 do
   begin
    CDSet_ACCT_CD.Active := False;
    CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := DBText1.Field.Value;
    CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14    
    CDSet_ACCT_CD.Active := True;
   end;
end;

end.
