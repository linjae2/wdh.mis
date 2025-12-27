unit uExcelGEBRDEST;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls, StdCtrls;

type
  TExcelGEBRDEST = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ExcelGEBRDEST: TExcelGEBRDEST;

implementation

uses ExcelXP, uDM;

{$R *.dfm}

procedure TExcelGEBRDEST.Button1Click(Sender: TObject);
const
  query = 'Insert into GEBRDEST_INJAE(ASSET_CLS, MTR_CD, MTR_SUBCD, MAYB_PRC, REQ_QTY, VENDOR_NM)'
        + '  VALUES(''1'', :MTR_CD, ''01'', :MAYB_PRC, :REQ_QTY, rTrim(:VENDOR_NM))';
var
  pExcel    : ExcelApplication;
  WBk: _Workbook;
  WS: _WorkSheet;
  fn: String;
  VENDOR_NM: String;
  idx, i, d, r, rows, sheets: Integer;
  prc, qty: Double;
  prcs: Variant;


  idx_mtr, idx_prc: integer;
  s: String;
begin
  //AdvColumnGrid1.RowCount := 10000;
  AdvColumnGrid1.ColCount := 10000;
  fn := '';
  with TOpenDialog.Create(self) do begin
    Title  := '레포트 불러오기';
    Filter := 'Excel files |*.xls;*.xlsc';
    if Execute then
      if FileExists(FileName) then begin
        fn := FileName;
      end;
    Free;
  end;

  if (fn = '') then exit;

  try
    pExcel := CoExcelApplication.Create;
    //pExcel := CreateOLEObject('Excel.Application');
  except
    raise Exception.Create('시스템에 Excel이 설치되어 있지 않습니다!');
  end;

  WBk := pExcel.Workbooks.Open(fn
                             , EmptyParam, EmptyParam, EmptyParam, EmptyParam, EmptyParam
                             , EmptyParam, EmptyParam, EmptyParam, EmptyParam, EmptyParam
                             , EmptyParam, EmptyParam, EmptyParam, EmptyParam, LOCALE_USER_DEFAULT);

  DM.syb.SQL.Text := 'DELETE from GEBRDEST_INJAE';
  DM.syb.ExecSQL();

  try
    idx := 0;
    sheets := WBk.Worksheets.Count;
    DM.syb.SQL.Text := query;
    for i := 1 to sheets do begin
      //WBk.Worksheets.Item[i];
      WS := WBk.Worksheets[i] as _WorkSheet;
      if WS.Name = '요구현황' then Continue;
      if WS.Name = 'Sheet1' then Continue;

      idx_mtr := 2; idx_prc := 10;
      if WS.Visible[LOCALE_USER_DEFAULT] <> xlSheetVisible then Continue; 
      if WS.Name = '치과재료' then begin
        idx_mtr := 2; idx_prc := 10;
      end else
      if WS.Name = '특수재료' then begin
        idx_mtr := 2; idx_prc := 10;
      end else
      if WS.Name = '의약품' then begin
        idx_mtr := 2; idx_prc := 10;
      end else
      if WS.Name = '위생' then begin
        idx_mtr := 2; idx_prc := 10;
      end else
      if WS.Name = '골드' then begin
        idx_mtr := 2; idx_prc := 10;
      end;
      d := 0;
      //s := WS.Cells.Item[1, 3].Value;
      //if (trim(s) = '') then d := 1;
      rows := WS.Rows.Count;
      for r := 2 to rows do begin
        s := WS.Cells.Item[r, idx_mtr].Value;
        if (trim(s) = '') then Break;
        //if (trim(s) <> 'EP무') then continue;
        //AdvColumnGrid1.Cells[2, idx + 3] := WS.Cells.Item[r - 2, idx_mtr].Value;
        Inc(idx);
        if (AdvColumnGrid1.RowCount <= idx) then AdvColumnGrid1.InsertRows(idx, 10, False);
        prc := WS.Cells.Item[r, idx_prc].Value;
        qty := WS.Cells.Item[r, idx_prc - 1].Value;
        VENDOR_NM := WS.Cells.Item[r, idx_mtr + 5].Value;
        AdvColumnGrid1.Cells[2, idx] := trim(s);
        DM.syb.ParamByName('MTR_CD'     ).AsString := s;
        DM.syb.ParamByName('MAYB_PRC'   ).AsFloat  := prc;
        DM.syb.ParamByName('REQ_QTY'    ).AsFloat  := qty;
        DM.syb.ParamByName('VENDOR_NM'  ).AsString := VENDOR_NM;

        DM.syb.ExecSQL();
      end;
    end;
  finally
    WBk.Close(False, EmptyParam, EmptyParam, LOCALE_USER_DEFAULT);
  end;
end;

end.
