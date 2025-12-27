unit GEWait;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   StdCtrls,
   ExtCtrls,
   ComCtrls;

type
   TGEWaitFrm = class(TForm)
      Bevel1: TBevel;
      Label1: TLabel;
      Animate1: TAnimate;
      Label2: TLabel;
    GW_1: TMemo;
    GW_1_1: TMemo;
    GW_1_2: TMemo;
    GW_1_3: TMemo;
    GW_1_4: TMemo;
    GW_1_5: TMemo;
      procedure FormCreate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

const
   cnStr: array[1..10] of string = ('자료를 조회하고 있습니다.',
      '변경사항을 저장하고 있습니다.',
      '해당 자료를 삭제하고 있습니다.',
      '기초 자료를 설정하고 있습니다.',
      '납품지시 리스트를 생성하고 있습니다.',
      '단가와 재고량을 재계산하고 있습니다.',
      '출력할 자료를 조회하고 있습니다.',
      '단가를 재계산하고 있습니다.',
      '현재고량을 재계산하고 있습니다.',
      '자료를 전송하고 있습니다.');
var
   GEWaitFrm: TGEWaitFrm;

implementation

{$R *.DFM}

procedure TGEWaitFrm.FormCreate(Sender: TObject);
begin
   Animate1.Play(1, 23, 23);
   Application.ProcessMessages;
end;

procedure TGEWaitFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Animate1.Stop;
end;

end.
