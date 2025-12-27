unit GERecalc;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, DB, ADODB, Dialogs;

type
  TfrmRecalc = class(TForm)
    edtDept: TEdit;
    stxDept: TStaticText;
    cboMgt: TComboBox;
    stxMgt: TStaticText;
    edtCd: TEdit;
    edtSub: TEdit;
    meMsg: TMemo;
    Bevel1: TBevel;
    Shape1: TShape;
    btnRun: TBitBtn;
    btnClose: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dtpFrom: TDateTimePicker;
    dtpTo: TDateTimePicker;
    Label5: TLabel;
    rg_cls: TRadioGroup;
    ADOQuery1: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCloseClick(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
    procedure cboMgtChange(Sender: TObject);
    procedure btnRunClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRecalc: TfrmRecalc;

implementation

uses
   GEFunc, ge2_t_06_c, GEWait, DBT0;

{$R *.DFM}

procedure TfrmRecalc.FormCreate(Sender: TObject);
begin
   GetMgtDeptCD(cboMgt.Items);
   cboMgt.ItemIndex := 0;
   edtDept.Text     := uInfo.s_DeptCd;
   stxDept.Caption  := uInfo.s_DeptNm;
   dtpFrom.Date     := Date;
   dtpTo.Date       := Date;
end;

procedure TfrmRecalc.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action    := caFree;
   frmRecalc := nil;
end;

procedure TfrmRecalc.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TfrmRecalc.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TfrmRecalc.edtDeptExit(Sender: TObject);
begin
   stxDept.Caption := GetDeptNM(edtDept.Text);
end;

procedure TfrmRecalc.cboMgtChange(Sender: TObject);
begin
   stxMgt.Caption := GetDeptNM(cboMgt.Text);
end;

procedure TfrmRecalc.btnRunClick(Sender: TObject);
var
   rv : LongInt;
   sMgt, sCd, sSub : string;
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

{
  sMgt := cboMgt.Text;// + '%';
  sCd  := edtCd.Text + '%';
  sSub := edtSub.Text + '%';
}
  with meMsg.Lines do begin
    clear;
    Add('재계산시작 : ' + FormatDateTime('hh:mm:ss', Time));
    Add('사용부서   : ' + edtDept.Text);
    Add('관리부서   : ' + cboMgt.Text);//sMgt);
    Add('물품코드   : ' + edtCd.Text);

  end;
  Application.ProcessMessages;
  ADOQuery1.SQL.Clear;
  (*
    CREATE PROCEDURE SETUSER_STOCK @St_Date VarChar(10),@Ed_Date VarChar(05),@Dept_cd VarChar(05),@Mana_Dept_cd VarChar(05),
                               @Mtr_Cd VarChar(07), @Gubun_Cls VarChar(01)
*)
  try
     (*물품별 사용부서입출고 수불계산 프로시져 호출*)
     ADOQuery1.SQL.Text := ' EXEC SETUSER_STOCK '
                         + '  ''' + FormatDateTime('yyyy-mm-dd', dtpFrom.Date) + ''''
                         + ', ''' + FormatDateTime('yyyy-mm-dd', dtpTo.Date)   + ''''
                         + ', ''' + edtDept.Text                               + ''''
                         + ', ''' + cboMgt.Text                                + ''''
                         + ', ''' + edtCd.Text                                 + '''';
                         //+ ', ''' + IntToStr(rg_cls.ItemIndex + 1)             + '''' ; //1: 일반약품, 2:통계약품, 3.일반물품
     Memo1.Text := ADOQuery1.SQL.Text;
   except
      on E: Exception do
      begin
         ShowMessage('물품별 사용부서입출고 수불계산 프로시져 호출 오류입니다'+#13#10 + E.Message);
         HideWait(Self);
         Exit;
      end;
   end;
   meMsg.Lines.Add('재계산종료 : ' + FormatDateTime('hh:mm:ss', Time));
   meMsg.Lines.Add('');
   HideWait(Self);
   MessageBox(Self.Handle, '재고수량 재계산이 끝났습니다.', '재고', mb_IconInformation);
end;

end.
