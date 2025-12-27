//--------------------------------------------------------------------------------//
//  Form Id     :  GE8206SO
//  Description : 부서코드 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//

unit GC9003T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
    Db,  StdCtrls, ExtCtrls, Grids, DBGrids,
  Buttons,  endbclient;

type
  TGC9003S1 = class(TForm)
    bbt_Exit: TBitBtn;
    DBGrid1: TDBGrid;
    CDSet_like: TClientDataSet;
    DS_Like: TDataSource;
    EP_like: TEnteraProvider;
    rg_Search: TRadioGroup;
    ed_Search: TEdit;
    bbt_Search: TBitBtn;
    EP_Nm: TEnteraProvider;
    CDSet_likeDEPT_CD: TStringField;
    CDSet_likeDEPT_NM: TStringField;
    Bbt_Sel: TBitBtn;
    procedure bbt_ExitClick(Sender: TObject);
    procedure rg_SearchClick(Sender: TObject);
    procedure bbt_SearchClick(Sender: TObject);
    procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_SelClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure rg_SearchExit(Sender: TObject);
  private
    { Private declarations }
  public
    sDeptCd, sDeptNm : String;
    { Public declarations }
  end;


var
  GC9003S1: TGC9003S1;

implementation

uses
   GCCMNDMT, GC5100T;

{$R *.DFM}

procedure TGC9003S1.bbt_ExitClick(Sender: TObject);
begin
   close;
end;

procedure TGC9003S1.rg_SearchClick(Sender: TObject);
begin
  ed_Search.SelectAll;
  ed_Search.SetFocus;
end;

procedure TGC9003S1.bbt_SearchClick(Sender: TObject);
begin
  if TBitBtn(Sender).Name = 'bbt_Search' then
  begin
//    ShowWait(1, Self);
    Application.ProcessMessages;
  end;

  CDSet_Like.Active := False;
  case rg_Search.ItemIndex of
    0 : begin
         CDSet_Like.ProviderName := 'EP_Like';
         EP_Like.SelectRPC.Params.ParamByName('Deptcd').value := ed_Search.Text;
        end;
    1 : begin
         CDSet_Like.ProviderName := 'EP_Nm';
         EP_Nm.SelectRPC.Params.ParamByName('I_DEPT_NM').value := ed_Search.Text;
        end;
  end;
  CDSet_Like.Active := True;

//  HideWait(Self);
end;

procedure TGC9003S1.ed_SearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then bbt_SearchClick(bbt_Search);
end;

procedure TGC9003S1.FormShow(Sender: TObject);
begin
  ed_Search.SetFocus;
  DBGrid1.Visible := True;
end;

procedure TGC9003S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5100S := nil;
end;

procedure TGC9003S1.Bbt_SelClick(Sender: TObject);
begin
  DBGrid1DblClick(Sender);
end;

procedure TGC9003S1.DBGrid1DblClick(Sender: TObject);
begin
  sDeptCd := CDSet_Like.FieldByName('DEPT_CD').AsString;
  sDeptNm := CDSet_Like.FieldByName('DEPT_NM').AsString;
  close;
end;

procedure TGC9003S1.rg_SearchExit(Sender: TObject);
begin
  case rg_Search.ItemIndex of
    0 : begin
        ed_Search.ImeMode := imSAlpha;
        end;
    1 : begin
        ed_Search.ImeMode := imSHanguel;
        end;
  end;
end;

end.

