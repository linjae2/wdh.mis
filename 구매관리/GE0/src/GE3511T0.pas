//--------------------------------------------------------------------------------//
//  Form Id     : GE3512S0
//  Description : 구매 출력관리 미 계약 명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 10
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3511T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   Spin,
   Qrctrls;

type
   TGE3511S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      BitBtn2: TBitBtn;
      Bbt_Preview: TBitBtn;
      Label11: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      Label1: TLabel;
      Label4: TLabel;
      rg1: TRadioGroup;
      Panel_Maker: TPanel;
      Label5: TLabel;
      DBText1: TDBText;
      DBLCBx_Maker: TDBLookupComboBox;
      edMaker_Cd: TEdit;
      Label3: TLabel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure bbtExitClick(Sender: TObject);
      procedure DBLCBx_MakerClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3511S0: TGE3511S0;

implementation

//uses GE3512B0, DModule1, GE8206T0, GeFunc, GE3511B0;
uses GE8206T0,
   GeFunc,
   GE3511B0,
   DBT2;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3511S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM2.CDS_Maker.Active := False;
   Action := caFree;

end;

procedure TGE3511S0.Bbt_PreviewClick(Sender: TObject);
begin
   GE3511R0 := TGE3511R0.Create(Application);
   if GE3511R0.CDSet_Maker_All.RecordCount > 0 then
   begin
      if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
         GE3511R0.QuickRep1.Preview
      else                                        // 출력 버튼 클릭...
         GE3511R0.QuickRep1.Print;
   end
   else
      MessageBox(Self.Handle, '해당 자료가 없습니다.', '확인', MB_ICONINFORMATION);
   GE3511R0.Free;
end;

procedure TGE3511S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;
   Panel_Maker.Visible := False;
end;

procedure TGE3511S0.rg1Click(Sender: TObject);
begin                                             // 전체, 업체 별 선택
   case rg1.ItemIndex of
      0:
         begin
            Panel_Maker.Visible := False;
            edMaker_Cd.Text := '';
            DM2.CDS_Maker.Active := False;
         end;
      1:
         begin
            Panel_Maker.Visible := True;
            DM2.CDS_Maker.Active := True;
         end;
   end;
end;

procedure TGE3511S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3511S0.DBLCBx_MakerClick(Sender: TObject);
begin
   edMaker_Cd.Text := DBText1.Field.Value;
end;

procedure TGE3511S0.FormDestroy(Sender: TObject);
begin
   GE3511S0 := nil;
end;

end.
