unit GG1200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, DBClient, Provider,
  EntProv, endbclient, eprovider;

type
  TGG1200S0 = class(TForm)
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    dtp_Fromdate: TDateTimePicker;
    dtp_Todate: TDateTimePicker;
    Label3: TLabel;
    Label4: TLabel;
    Panel1: TPanel;
    bbt_Preview: TBitBtn;
    pn_Equip_Mgtno: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    ed_mgtno_f: TEdit;
    ed_mgtno_t: TEdit;
    rg_Print: TRadioGroup;
    pn_Dept_Cd: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    ed_dept_f: TEdit;
    ed_dept_t: TEdit;
    sbt_1030: TSpeedButton;
    sbt_1130_1: TSpeedButton;
    DBLuCbo1: TDBLookupComboBox;
    DBLuCbo2: TDBLookupComboBox;
    EP_DEPT: TEnteraProvider;
    CDSET_DEPT: TClientDataSet;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure rg_PrintClick(Sender: TObject);
    procedure sbt_1030Click(Sender: TObject);
    procedure DBLuCbo1Click(Sender: TObject);
    procedure DBLuCbo2Click(Sender: TObject);
    procedure ed_dept_fKeyPress(Sender: TObject; var Key: Char);
    procedure ed_dept_tKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1200S0: TGG1200S0;

implementation

uses GG1200B, GG1030T, GG0000T, GGDMT;

{$R *.DFM}

procedure TGG1200S0.bbt_ExitClick(Sender: TObject);
begin
  GG1200S0.Close;
end;

procedure TGG1200S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1200S0 := nil;
  Action := caFree;
end;

procedure TGG1200S0.FormShow(Sender: TObject);
begin
  dtp_Fromdate.Date := Date;
  dtp_Todate.Date := Date;
end;

procedure TGG1200S0.bbt_PreviewClick(Sender: TObject);
begin

  case rg_Print.ItemIndex of
  0 : begin
      if (ed_mgtno_f.Text = '') and  (ed_mgtno_t.Text = '') then
        begin
        MessageDlg('장비번호를 입력하세요.',mtInformation,[mbOK],0);
        exit;
        end
      else if (ed_mgtno_f.Text <> '') and  (ed_mgtno_t.Text = '') then
        begin
        ed_mgtno_t.Text := ed_mgtno_f.Text;
        end;
      end;


  1 : begin
      if (ed_dept_f.Text = '') and  (ed_dept_t.Text = '') then
        begin
        MessageDlg('부서코드를 입력하세요.',mtInformation,[mbOK],0);
        exit;
        end
      else if (ed_dept_f.Text <> '') and  (ed_dept_t.Text = '') then
        begin
        ed_dept_t.Text := ed_dept_f.Text;
        end;
      end;
  end;




  if dtp_Fromdate.Date > dtp_Todate.Date then
  begin
    MessageDlg('시작일이 종료일보다 큽니다.',mtInformation,[mbOK],0);
    dtp_Fromdate.Date := Date;
    dtp_Todate.Date := Date;
    dtp_FromDate.SetFocus;
  end
  else
  begin
//    ShowWait(1);
    Application.ProcessMessages;

    if GG1200R0 = nil then
    GG1200R0 := TGG1200R0.Create(Application);

  case rg_Print.ItemIndex of

    0 : begin
    with GG1200R0 do
    begin
      CDSet0.Active := False;

      {case rg_Print.ItemIndex of
      //A.EQUIP_MGTNO between nvl($I_EQUIP_MGTNO_F[char], A.EQUIP_MGTNO) and nvl($I_EQUIP_MGTNO_T[char], A.EQUIP_MGTNO)
      0 : input := 'A.EQUIP_MGTNO between ' + 'nvl('+''''+ed_mgtno_f.Text+''''+', A.EQUIP_MGTNO)' + ' and '
                                      + 'nvl('+''''+ed_mgtno_t.Text+''''+', A.EQUIP_MGTNO)';
      end;
      showmessage(input); }
      EP0.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO_F').value := ed_mgtno_f.Text;
      EP0.SelectRPC.Params.ParamByName('I_EQUIP_MGTNO_T').value := ed_mgtno_t.Text;
      //EP0.SelectRPC.Params.ParamByName('i_input').value := input;
      EP0.SelectRPC.Params.ParamByName('I_MGTDEPT').value := s_DeptCd;
      CDSet0.IndexFieldNames := 'EQUIP_MGTNO';
      CDSet0.Active := True;

      if CDSet0.RecordCount = 0 then
      begin
//      HideWait;
      MessageDlg('해당하는 장비번호의 자료가 없습니다.', mtInformation, [mbOK],0);
      exit;
      end;

    end;
//    HideWait;
    end;  //0
    1 :
    begin
      CDSet_dept.Active := False;
      EP_dept.SelectRPC.Params.ParamByName('I_ASSET_OPER_DEPT_F').value := ed_dept_f.Text;
      EP_dept.SelectRPC.Params.ParamByName('I_ASSET_OPER_DEPT_T').value := ed_dept_t.Text;
      EP_dept.SelectRPC.Params.ParamByName('I_MGTDEPT').value := s_DeptCd;
      CDSet_dept.IndexFieldNames := 'EQUIP_MGTNO';
      CDSet_dept.Active := True;

      if CDSet_dept.RecordCount = 0 then
      begin
//      HideWait;
      MessageDlg('해당하는 부서의 자료가 없습니다.', mtInformation, [mbOK],0);
      exit;
      end;
      GG1200R0.CDSet0.Data := CDSet_DEPT.Data;
//      HideWait;
    end; // 1
  end; //case
    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
      GG1200R0.QuickRep1.Preview
    else
      GG1200R0.QuickRep1.Print;

    GG1200R0.Close;
  end;
end;

procedure TGG1200S0.rg_PrintClick(Sender: TObject);
begin
  if rg_Print.ItemIndex = 1 then
  begin
    pn_Dept_Cd.Visible := True;
    pn_Equip_Mgtno.Visible := False;
  end
  else
  begin
    pn_Dept_Cd.Visible := False;
    pn_Equip_Mgtno.Visible := True;
  end;
end;

procedure TGG1200S0.sbt_1030Click(Sender: TObject);
begin
  if GG1030S0 = nil then
  begin
    GG1030S0 := TGG1030S0.Create(Application);
    GG1030S0.Show;
  end
  else
  begin
    GG1030S0.WindowState := wsNormal;
    GG1030S0.Show;
  end;
end;

procedure TGG1200S0.DBLuCbo1Click(Sender: TObject);
begin
  ed_dept_f.Text := DBLuCbo1.KeyValue;
end;

procedure TGG1200S0.DBLuCbo2Click(Sender: TObject);
begin
  ed_dept_t.Text := DBLuCbo2.KeyValue;
end;

procedure TGG1200S0.ed_dept_fKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if TEdit(Sender).Name = 'ed_dept_f' then
    begin
      DBLUCbo1.KeyValue := ed_dept_f.Text;
    end;
    //PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

procedure TGG1200S0.ed_dept_tKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if TEdit(Sender).Name = 'ed_dept_t' then
    begin
      DBLUCbo2.KeyValue := ed_dept_t.Text;
    end;
    //PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

end.
