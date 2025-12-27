unit GC5901T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Db,    Grids, DBGrids, StdCtrls, Buttons,
  ExtCtrls, ADODB;

type
  TGC5901S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    rg_Search: TRadioGroup;
    ed_Search: TEdit;
    bbt_Search: TBitBtn;
    DBGrid1_cd: TDBGrid;
    DS_Like: TDataSource;
    Bbt_Sel: TBitBtn;
    bbt_Exit: TBitBtn;
    Label1: TLabel;
    CDSet_like: TADOQuery;
    CDSet_likeDEPT_CD: TStringField;
    CDSet_likeDEPT_NM: TStringField;
    procedure bbt_SearchClick(Sender: TObject);
    procedure ed_SearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_ExitClick(Sender: TObject);
    procedure rg_SearchClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_SelClick(Sender: TObject);
    procedure DBGrid1_cdDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC5901S: TGC5901S;

implementation

uses GCCommon, GC7DMT, GC7100T, GC7410T, GC7400T, GC7490T;//, GC7490T;


{$R *.DFM}

procedure TGC5901S.bbt_SearchClick(Sender: TObject);
  var st_cond : String;
begin

  if TBitBtn(Sender).Name = 'bbt_Search' then begin
    Application.ProcessMessages;
  end;
  CDSet_Like.Active := False;

  st_cond := Trim('%' + ed_Search.Text + '%');     // 조회조건
  // 부서코드 조회
  with CDSet_Like do begin
    Close;
    Sql.Clear;
    Sql.Add(' SELECT DEPT_CD, DEPT_NM FROM CCDEPART ');
    case rg_Search.ItemIndex of
      0: begin
           Sql.Add('WHERE  DEPT_CD LIKE  :Search_txt');
           Sql.Add(' ORDER BY DEPT_CD ');
         end;
      1: begin
           Sql.Add('WHERE  DEPT_NM LIKE  :Search_txt');
           Sql.Add(' ORDER BY DEPT_NM ');
         end;
    end;
    Parameters.ParamByName('Search_txt').Value := st_cond;
    Close;
    Open;
  end;
  CDSet_Like.Active := True;
  Screen.Cursor := crDefault;
end;

procedure TGC5901S.ed_SearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then bbt_SearchClick(bbt_Search);
end;

procedure TGC5901S.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC5901S.rg_SearchClick(Sender: TObject);
begin
  if rg_Search.ItemIndex = 0 then ed_Search.ImeMode := imsAlpha
                             else ed_Search.ImeMode := imsHanguel;

  ed_Search.SelectAll;
  ed_Search.SetFocus;
end;

procedure TGC5901S.FormShow(Sender: TObject);
begin
  ed_Search.SetFocus;
end;

procedure TGC5901S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GC7103S := nil;
end;

procedure TGC5901S.Bbt_SelClick(Sender: TObject);
begin
// 완성되면 열어줄것
  if label1.Caption = 'S' then begin
//    GC7100S.CDSet1.Edit;
    GC7100S.dbed_SENTA.Field.Text     := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7100S.dblcombx_SENTA.Field.Text := CDSet_like.FieldByName('DEPT_NM').AsString;
    Close;
  end
  else if label1.Caption = 'U' then begin
//    GC7100S.CDSet1.Edit;
    GC7100S.dbed_CUO.Field.Text     := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7100S.dblcombx_CUO.Field.Text := CDSet_like.FieldByName('DEPT_NM').AsString;
    Close;
  end
  else if label1.Caption = 'K' then begin
    //GC7410S.CDSet1.Edit;
    GC7410S.ed_dept.Text           := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7410S.DBLCBoxCU.KeyValue     := CDSet_like.FieldByName('DEPT_CD').AsString;
    Close;
  end
  else if label1.Caption = 'D' then begin
    //GC7410S.CDSet1.Edit;
    GC7410S.ed_use_dept.Text           := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7410S.DBLCBoxCU1.KeyValue        := CDSet_like.FieldByName('DEPT_CD').AsString;
    Close;
  end
  else if label1.Caption = 'T' then begin
    //GC7410S.CDSet1.Edit;
    GC7410S.ed_senta.Text             := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7410S.DBLCBoxSenta.KeyValue     := CDSet_like.FieldByName('DEPT_CD').AsString;
    Close;
  end
  else if label1.Caption = 'K1' then begin
    //GC7400S.CDSet1.Edit;
    GC7400S.ed_dept.Text           := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7400S.DBLCBoxCU.KeyValue     := CDSet_like.FieldByName('DEPT_CD').AsString;
    Close;
  end
  else if label1.Caption = 'D1' then begin
    //GC7400S.CDSet1.Edit;
    GC7400S.ed_use_dept.Text           := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7400S.DBLCBoxCU1.KeyValue        := CDSet_like.FieldByName('DEPT_CD').AsString;
    Close;
  end
  else if label1.Caption = 'T1' then begin
    //GC7400S.CDSet1.Edit;
    GC7400S.ed_senta.Text             := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7400S.DBLCBoxSenta.KeyValue     := CDSet_like.FieldByName('DEPT_CD').AsString;
    Close;
  end
  else if label1.Caption = 'L1' then begin
    //GC7400S.CDSet1.Edit;
    GC7490S.ed_senta_f.Text             := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7490S.DBLCBoxSentaF.KeyValue     := CDSet_like.FieldByName('DEPT_CD').AsString;
    Close;
  end

  else begin
    GC7100S.CDSet1.Edit;
    GC7100S.dbed_CUOP.Field.Text     := CDSet_like.FieldByName('DEPT_CD').AsString;
    GC7100S.dblcombx_CUOP.Field.Text := CDSet_like.FieldByName('DEPT_NM').AsString;
    Close;
  end;

end;

procedure TGC5901S.DBGrid1_cdDblClick(Sender: TObject);
begin
    Bbt_SelClick(sender);
end;

end.
