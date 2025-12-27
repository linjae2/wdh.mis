unit GEWait;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  ComCtrls, StdCtrls, ExtCtrls;

type
  TGEWaitFrm = class(TForm)
    Bevel1: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    Animate1: TAnimate;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

procedure ShowWait(nMsg : Integer);
procedure HideWait;

const
  cnStr : array[1..8] of String = ('자료를 조회하고 있습니다.',
                                   '변경사항을 저장하고 있습니다.',
                                   '해당 자료를 삭제하고 있습니다.',
                                   '기초 자료를 설정하고 있습니다.',
                                   '납품지시 리스트를 생성하고 있습니다.',
                                   '단가와 재고량을 재계산하고 있습니다.',
                                   '출력할 자료를 조회하고 있습니다.',
                                   '선택된 자료를 읽고 있습니다.');

var
  GEWaitFrm: TGEWaitFrm;

implementation

{$R *.DFM}

procedure ShowWait(nMsg : Integer);
begin
   if (FindWindow('TGEWaitFrm', nil) > 0) then Exit;

   Screen.Cursor := crHourGlass;
   GEWaitFrm := TGEWaitFrm.Create(Application);
   GEWaitFrm.Label1.Caption := cnStr[nMsg];
   GEWaitFrm.Show;
end;

procedure HideWait;
begin
//   if (FindWindow('TGEWaitFrm', nil) <= 0) then Exit;

   GEWaitFrm.Free;
   Screen.Cursor := crDefault;
end;

procedure TGEWaitFrm.FormCreate(Sender: TObject);
begin
   Animate1.Play(1, 8, 8);
   Application.ProcessMessages;
end;

procedure TGEWaitFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Animate1.Stop;
end;

end.
