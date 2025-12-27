// 프로그램명 : 결재라인 관리(GA0300S)
unit GA0300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ExtCtrls, Inifiles, Spin;

type
  TGA0300S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    lbx_Item: TListBox;
    lbx_Approval: TListBox;
    bbt_OK: TBitBtn;
    bbt_Cancel: TBitBtn;
    spbtn_Right: TSpeedButton;
    spbtn_Left: TSpeedButton;
    Label1: TLabel;
    Label2: TLabel;
    SpinButton1: TSpinButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure bbt_OKClick(Sender: TObject);
    procedure spbtn_RightClick(Sender: TObject);
    procedure spbtn_LeftClick(Sender: TObject);
    procedure SpinButton1DownClick(Sender: TObject);
    procedure SpinButton1UpClick(Sender: TObject);
    procedure lbx_ItemDblClick(Sender: TObject);
    procedure lbx_ApprovalDblClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0300S: TGA0300S;

implementation

uses
 mUtils ;

{$R *.DFM}

procedure TGA0300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA0300S := nil;
  Action := CaFree;
end;

procedure TGA0300S.FormCreate(Sender: TObject);
var
  GAINI : TIniFile;
  i     : Integer;
begin
  try
    GAINI := TIniFile.Create('..\cfg\GA.INI');

    if Not GaIni.SectionExists('APPROVAL') then
    begin
      GaIni.WriteString('APPROVAL', '사원','');
      GaIni.WriteString('APPROVAL', '팀장','');
      GaIni.WriteString('APPROVAL', '과장','');
      GaIni.WriteString('APPROVAL', '병원장','');

      lbx_Item.Items.Delete(lbx_Item.Items.IndexOf('사원'));
      lbx_Item.Items.Delete(lbx_Item.Items.IndexOf('팀장'));
      lbx_Item.Items.Delete(lbx_Item.Items.IndexOf('과장'));
      lbx_Item.Items.Delete(lbx_Item.Items.IndexOf('병원장'));
      lbx_Approval.Items.Add('사원');
      lbx_Approval.Items.Add('팀장');
      lbx_Approval.Items.Add('과장');
      lbx_Approval.Items.Add('병원장');
    end
    else
    begin
      GAINI.ReadSection('APPROVAL',lbx_Approval.Items);
      for i := 0 to lbx_Approval.Items.Count-1 do
        lbx_Item.Items.Delete(lbx_Item.Items.IndexOf(lbx_Approval.Items[i]));
    end;
  finally
    GAINI.Free;
  end;
end;

procedure TGA0300S.bbt_OKClick(Sender: TObject);
var
  GAINI : TIniFile;
  i     : Integer;
begin
  if lbx_Approval.Items.Count = 0 then
  begin
    ShowMessage('결재라인을 선택하세요 !');
    Exit;
  end;

  if lbx_Approval.Items.Count > 4  then
  begin
    ShowMessage('결재라인을 4가지까지 입니다 !');
    Exit;
  end;

  if lbx_Approval.Items.Count < 2   then
  begin
    ShowMessage('결재라인을 2가지 이상이어야 합니다 !');
    Exit;
  end;

  try
    GAINI := TIniFile.Create('..\cfg\GA.INI');

    st_Approval.Clear;

    if Not GAINI.SectionExists('APPROVAL') then
    begin
      for i := 0 to lbx_Approval.Items.Count-1 do
      begin
        GAINI.WriteString('APPROVAL', lbx_Approval.Items[i],'');
        st_Approval.Add(lbx_Approval.Items[i]);
      end;
    end
    else
    begin
      GAINI.EraseSection('APPROVAL');

      for i := 0 to lbx_Approval.Items.Count-1 do
      begin
        GAINI.WriteString('APPROVAL', lbx_Approval.Items[i],'');
        st_Approval.Add(lbx_Approval.Items[i]);
      end;
    end;

    Close;

  finally
    GAINI.Free;
  end;
end;

procedure TGA0300S.spbtn_RightClick(Sender: TObject);
begin
  if lbx_Item.ItemIndex < 0 then
  begin
    ShowMessage('구성원을 선택하세요 !');
    Exit;
  end;

  if lbx_Approval.Items.Count = 4 then
  begin
    ShowMessage('결재라인은 4까지 가능합니다 !');
    Exit;
  end;

  with lbx_Item do
  begin
    if lbx_Approval.Items.IndexOf(Items[ItemIndex]) >= 0 then
    begin
      ShowMessage('이미 선택한 결재라인 입니다 !');
      Exit;
    end;

    lbx_Approval.Items.Add(Items[ItemIndex]);
    Items.Delete(ItemIndex);
  end;
end;

procedure TGA0300S.spbtn_LeftClick(Sender: TObject);
begin
  if lbx_Approval.ItemIndex < 0 then
  begin
    ShowMessage('결재라인을 선택하세요 !');
    Exit;
  end;

  with lbx_Approval do
  begin
    if lbx_Item.Items.IndexOf(Items[ItemIndex]) < 0 then
      lbx_Item.Items.Add(Items[ItemIndex]);
    Items.Delete(ItemIndex);
  end;
end;

procedure TGA0300S.SpinButton1DownClick(Sender: TObject);
var
  i : Integer;
  sString : String;
begin
  if lbx_Approval.ItemIndex < 0 then
  begin
    ShowMessage('대상을 선택하세요 !');
    Exit;
  end;

  if lbx_Approval.ItemIndex =  lbx_Approval.Items.Count-1 then
    Exit;

  i := lbx_Approval.ItemIndex;

  sString := lbx_Approval.Items[lbx_Approval.ItemIndex+1];
  lbx_Approval.Items[lbx_Approval.ItemIndex+1] := lbx_Approval.Items[lbx_Approval.ItemIndex];
  lbx_Approval.Items[lbx_Approval.ItemIndex] := sString;

  lbx_Approval.ItemIndex := i+1;
end;

procedure TGA0300S.SpinButton1UpClick(Sender: TObject);
var
  i : Integer;
  sString : String;
begin
  if lbx_Approval.ItemIndex < 0 then
  begin
    ShowMessage('대상을 선택하세요 !');
    Exit;
  end;

  if lbx_Approval.ItemIndex =  0 then
    Exit;

  i := lbx_Approval.ItemIndex;

  sString := lbx_Approval.Items[lbx_Approval.ItemIndex-1];
  lbx_Approval.Items[lbx_Approval.ItemIndex-1] := lbx_Approval.Items[lbx_Approval.ItemIndex];
  lbx_Approval.Items[lbx_Approval.ItemIndex] := sString;

  lbx_Approval.ItemIndex := i-1;
end;

procedure TGA0300S.lbx_ItemDblClick(Sender: TObject);
begin
  spbtn_RightClick(Sender);
end;

procedure TGA0300S.lbx_ApprovalDblClick(Sender: TObject);
begin
  spbtn_LeftClick(Sender);
end;

procedure TGA0300S.bbt_CancelClick(Sender: TObject);
begin
  Close;
end;

end.
