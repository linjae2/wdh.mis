{==============================================================================
   화일이름 : GE6316T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 조회/출력관리 년도별 제제분류별 내역 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE6316T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Grids,
  DBGrids, StdCtrls, ExtCtrls, Spin, Buttons, Db,  Provider ;

type
  TGE6316S0 = class(TForm)
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    Panel2: TPanel;
    Label6: TLabel;
    Label2: TLabel;
    BitBtn3: TBitBtn;
    sedYear: TSpinEdit;
    rdoType: TRadioGroup;
    DBGrid1: TDBGrid;
    dsr1: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_CloseClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CDSet1AfterClose(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE6316S0: TGE6316S0;

implementation

uses
   DBT3, GE6316B0, GEFunc;

{$R *.DFM}

procedure TGE6316S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

procedure TGE6316S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM3.CDSet6316.Close;
   
   Action   := caFree;
   GE6316S0 := nil;
end;

procedure TGE6316S0.bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6316S0.bbt_PreviewClick(Sender: TObject);
begin
   GE6316R0 := TGE6316R0.Create(Self);
   GE6316R0.QRLabel5.Caption := '제제분류 : ' + rdoType.Items.Strings[rdoType.ItemIndex];
   if (TBitBtn(Sender).Name = 'bbt_Preview') then GE6316R0.QuickRep1.PreviewModal
                                             else GE6316R0.QuickRep1.Print;
   GE6316R0.Free;
end;

procedure TGE6316S0.BitBtn3Click(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   with DM3, CDSet6316 do begin
      Close;
      with Parameters do begin
         ParamByName('I_DTE').Value         := IntToStr(sedYear.Value);
         ParamByName('I_PROD_KND_CD').Value := IntToStr(rdoType.ItemIndex + 1);
      end;
      Open;

      bbt_Print.Enabled   := (RecordCount > 0);
      bbt_Preview.Enabled := bbt_Print.Enabled;
   end;

   HideWait(Self);
end;

procedure TGE6316S0.CDSet1AfterClose(DataSet: TDataSet);
begin
   bbt_Print.Enabled   := False;
   bbt_Preview.Enabled := False;
end;

end.

