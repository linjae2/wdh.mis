unit GG1050T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, DBClient, Provider,
  EntProv, endbclient, eprovider;

type
  TGG1050S0 = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    ed_code: TEdit;
    st_detail: TStaticText;
    EP_FREITEM: TEnteraProvider;
    CDSET_FREITEM: TClientDataSet;
    CDSET_FREITEMCCD: TStringField;
    CDSET_FREITEMCODNAME: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ed_codeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1050S0: TGG1050S0;

implementation
uses GGDMT,  GG1040T;
{$R *.DFM}

procedure TGG1050S0.bbt_ExitClick(Sender: TObject);
begin
//  if ed_code.Text <> '' then
//  begin
{  with GGDMS, CDSet_PRE1 do
  begin
    append;
    FieldByName('EDIT_ID').value := '111';
    rc := ApplyUpdates(0);
    if rc <> 0 then
    begin
      UndoLastChange(True);
      Exit;
    end;
    showmessage('저장되었습니다 !');
  end;
  end;}
  GG1050S0.Close;
end;

procedure TGG1050S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1050S0 := nil;
  Action := caFree;
  ///////////
{  with GGDMS, CDSet_PRE1  do
  begin
    Active := False;
    with EP_PRE1.SelectRPC.Params do
    begin
      ParamByName('I_CODEGUBN').value := '141';
      ParamByName('I_EQUIP_MGTNO').value := GG1040S0.st_mgtno.Text;
    end;
    Active := True;
  end;}
  /////////////
end;

procedure TGG1050S0.ed_codeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
  begin
    with CDSet_FREITEM do
    begin
      if ed_code.Text = '' then exit;

      Active := False;
      EP_FREITEM.SelectRPC.Params.ParamByName('I_CODEGUBN').value := '141';
      EP_FREITEM.SelectRPC.Params.ParamByName('I_CCD').value := Trim(ed_code.Text);
      Active := True;

      if RecordCount < 1 then
      begin
        MessageDlg('해당코드에 대한 자료가 없습니다.!!', mtInformation, [mbOK],0);
        st_detail.Caption := '';
        exit;
      end;
      st_detail.Caption := FieldByName('CODNAME').AsString;
    end;
  end;
end;

end.
