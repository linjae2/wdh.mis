unit GG1220T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls;

type
  TGG1220S0 = class(TForm)
    bbt_Print: TBitBtn;
    bbt_Cancel: TBitBtn;
    bbt_Exit: TBitBtn;
    cbx_Dept: TCheckBox;
    cbx_Code: TCheckBox;
    cbx_Date: TCheckBox;
    dtp_Fromdate: TDateTimePicker;
    dtp_Todate: TDateTimePicker;
    gbx_PrintSeq: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Panel1: TPanel;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    bbt_Preview: TBitBtn;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbx_DeptClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1220S0: TGG1220S0;

implementation

uses GG1220B, GEWait;

{$R *.DFM}

procedure TGG1220S0.bbt_ExitClick(Sender: TObject);
begin
  GG1220S0.Close;
end;

procedure TGG1220S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1220S0 := nil;
  Action := caFree;
end;

procedure TGG1220S0.FormShow(Sender: TObject);
begin
  dtp_Fromdate.Date := Date;
  dtp_Todate.Date := Date;
end;

procedure TGG1220S0.cbx_DeptClick(Sender: TObject);
var SeqCaption, SeqName: String;
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).hint; //Name;
  if ( (Sender as TCheckBox).Checked ) then
  begin
    if (pn_Seq1.Caption = '') then
    begin
        pn_Seq1.Caption := SeqCaption;
        pn_Seq1.Hint := SeqName;
    end
    else if (pn_Seq2.Caption = '') then
    begin
        pn_Seq2.Caption := SeqCaption;
        pn_Seq2.Hint := SeqName;
    end
    else
    begin
        pn_Seq3.Caption := SeqCaption;
        pn_Seq3.Hint := SeqName;
    end;
  end
  else
  begin
    if pn_Seq1.Caption = SeqCaption then
    begin
      pn_Seq1.Caption := '';
      pn_Seq1.Hint := '';
    end
    else if pn_Seq2.Caption = SeqCaption then
    begin
      pn_Seq2.Caption := '';
      pn_Seq2.Hint := '';
    end
    else if pn_Seq3.Caption = SeqCaption then
    begin
      pn_Seq3.Caption := '';
      pn_Seq3.Hint := '';
    end;
  end;
end;

procedure TGG1220S0.bbt_CancelClick(Sender: TObject);
begin
  cbx_Dept.Checked := False;
  cbx_Dept.State := cbUnchecked;
  cbx_Code.Checked := False;
  cbx_Code.State := cbUnchecked;
  cbx_Date.Checked := False;
  cbx_Date.State := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq2.Caption := '';
  pn_Seq3.Caption := '';
  dtp_Fromdate.Date := Date;
  dtp_Todate.Date := Date;
end;

procedure TGG1220S0.bbt_PreviewClick(Sender: TObject);

begin

  if dtp_Fromdate.Date > dtp_Todate.Date then
  begin
    MessageDlg('시작일이 종료일보다 큽니다.',mtError,[mbOK],0);
    dtp_Fromdate.Date := Date;
    dtp_Todate.Date := Date;
    dtp_FromDate.SetFocus;
  end
  else
  begin
  //ShowMessage(pn_Seq1.Hint+','+pn_Seq2.Hint+','+pn_Seq3.Hint+' 순으로 출력합니다');
  ShowWait(1);
  Application.ProcessMessages;

  GG1220R0 := TGG1220R0.Create(Application);
  with GG1220R0 do
  begin

    CDSet_1220.Active := False;
    with EP_1220.SelectRPC.Params do
    begin
      ParamByName('I_REP_END_DTE_F').value := formatdatetime('yyyymmdd',dtp_Fromdate.Date);
      ParamByName('I_REP_END_DTE_T').value := formatdatetime('yyyymmdd',dtp_Todate.Date);
    end;
    CDSet_1220.Active := True;
    if CDSet_1220.recordcount = 0 then
    begin
    HideWait;
    MessageDlg('자료가 없습니다.', mtInformation, [mbOK],0);
    exit;
    end;

    CDSet_1220.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint+pn_Seq3.Hint;

    HideWait;
    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GG1220R0.QuickRep1.Preview
    else
      GG1220R0.QuickRep1.Print;

    GG1220R0.Close;
  end;
  END;
end;

end.
