{==============================================================================
   화일이름 : GE8108T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 공통관리 약품 선정회사   관리
   수정이력 :
      수정일자 :
      수 정 자 :
      수정내역 :
 ==============================================================================}
unit GE8108T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Db,
      DBCtrls ;

type
  TGE8108S0 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    EP1: TEnteraProvider;
    CDSet1: TClientDataSet;
    DS1: TDataSource;
    CDSet1ASSET_CLS: TStringField;
    CDSet1MTR_CD: TStringField;
    CDSet1MTR_SUBCD: TStringField;
    CDSet1MAKER_CD: TStringField;
    CDSet1PRC: TStringField;
    CDSet1CHO_DTE: TStringField;
    CDSet1CHO_CLS_CD: TStringField;
    CDSet1CHO_RANK: TIntegerField;
    CDSet1Lu_maker_nm: TStringField;
    bt_Delete: TBitBtn;
    bt_Save: TBitBtn;
    bt_append: TBitBtn;
    bbtExit: TBitBtn;
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    CDSet1CHO_YN: TStringField;
    CDSet1MAKER_CNTRY: TStringField;
    CDSet1MAKER_SUP_YN: TStringField;
    CDSet1ORG_YN: TStringField;
    CDSet1INS_YN: TStringField;
    CDSet1INS_FEE: TFloatField;
    CDSet1MAKER_PROD_ST: TStringField;
    CDSet1MAKER_YR_PROD: TFloatField;
    CDSet1USE_YN: TStringField;
    CDSet1UPDT_DTE: TStringField;
    CDSet1UPDTPS: TStringField;
    BitBtn1: TBitBtn;
    procedure bbtExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bt_SaveClick(Sender: TObject);
    procedure bt_DeleteClick(Sender: TObject);
    procedure bt_appendClick(Sender: TObject);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure Edit1Change(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE8108S0: TGE8108S0;

implementation

uses DBT2, DBT0;

{$R *.DFM}

procedure TGE8108S0.bbtExitClick(Sender: TObject);
begin
 with CDSet1 do
    if (changecount > 0) or (State in [dsEdit, dsInsert]) then
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
             mrYes : ApplyUpdates(0);
             mrCancel : exit;
        end;

//    CDSet1.Active := False;

   release;
   GE8108S0 := nil;
end;

procedure TGE8108S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   action := cafree;
   GE8108S0 := nil;
end;

procedure TGE8108S0.bt_SaveClick(Sender: TObject);
begin
   CDSet1.Edit;
   CDSet1.FieldByName('ASSET_CLS').Value := Edit1.Text;
   CDSet1.FieldByName('MTR_CD').Value    := Edit2.Text;
   CDSet1.FieldByName('MTR_SUBCD').Value := Edit3.Text;

   if MessageDlg('추가, 수정, 삭제 내역을 저장 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0)
      = mrYes then
      // 저장 버튼은 추가 삭제 작업 후 DB에 반영 시 최종 작업이다.
      CDSet1.ApplyUpdates(0);
end;

procedure TGE8108S0.bt_DeleteClick(Sender: TObject);
begin
   CDSet1.Edit;
   CDSet1.FieldByName('ASSET_CLS').Value := Edit1.Text;
   CDSet1.FieldByName('MTR_CD').Value    := Edit2.Text;
   CDSet1.FieldByName('MTR_SUBCD').Value := Edit3.Text;

   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0)
      = mrYes then
      CDSet1.Delete;   // 삭제 버튼을 선택 시 작업 한다.
end;

procedure TGE8108S0.bt_appendClick(Sender: TObject);
begin
   // 추가 버튼을 선택 시 작업 한다.
   CDSet1.Append;
   CDSet1.FieldByName('ASSET_CLS').Value := Edit1.Text;
   CDSet1.FieldByName('MTR_CD').Value    := Edit2.Text;
   CDSet1.FieldByName('MTR_SUBCD').Value := Edit3.Text;
end;

procedure TGE8108S0.DBGrid1TitleClick(Column: TColumn);
begin
   CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGE8108S0.Edit1Change(Sender: TObject);
begin
   CDSet1.Close;
   with EP1.SelectRPC.Params do begin
      ParamByName('I_ASSET_CLS').Value := Edit1.Text;
      ParamByName('I_MTR_CD').Value    := Edit2.Text;
      ParamByName('I_MTR_SUBCD').Value := Edit3.Text;
   end;
   CDSet1.Open;
end;

procedure TGE8108S0.BitBtn1Click(Sender: TObject);
begin
//  if GE8203S0 = nil then  //제조회사 조회
//     Application.CreateForm(TGE8203S0, GE8203S0);
end;

end.                               
