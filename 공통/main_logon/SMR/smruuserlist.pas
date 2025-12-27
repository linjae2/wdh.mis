unit smruuserlist;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, Grids, UltraGrid;

type
  TSMRFUSERLIST = class(TForm)
    Panel1: TPanel;
    EditSEARCH: TEdit;
    Panel4: TPanel;
    BitBtnSEARCH: TBitBtn;
    UltraGridMEDDEPT: TUltraGrid;
    UltraGridUSER: TUltraGrid;
    BitBtn1: TBitBtn;
    BitBtnSELECT: TBitBtn;
    procedure BitBtnSEARCHClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure UltraGridMEDDEPTClick(Sender: TObject);
    procedure EditSEARCHKeyPress(Sender: TObject; var Key: Char);
    procedure UltraGridUSERDblClick(Sender: TObject);
    procedure UltraGridUSERSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
    procedure GetMeddept();
  public
    SelectedUser: String;
  end;

var
  SMRFUSERLIST: TSMRFUSERLIST;

implementation

uses ComFunc, smr_dta_server_c, DLLUnit;

{$R *.dfm}

const
  MEDDEPT_DEPTNAME = 0;
  MEDDEPT_GRPGUBN  = 1;
  MEDDEPT_DEPTCODE = 2;

  USER_ID          = 0;
  USER_HNAME       = 1;
  USER_DEPTNAME    = 2;

procedure TSMRFUSERLIST.BitBtnSEARCHClick(Sender: TObject);
var
  cnt, i: Integer;
  v_userid, v_hname, v_deptname: Variant;
begin
  if EditSEARCH.Text = '' then Exit;
  
  Screen.Cursor := crHourGlass;
  try
    with UltraGridUSER do begin
      Clear();
      RowCount := 2;

      cnt := smr_dta_cousermt_qry03(EditSEARCH.Text, v_userid, v_hname, v_deptname);
      if IsRpcError('wms_dta_cousermt_qry03', cnt) then Exit;

      if cnt > 0 then RowCount := cnt + 1;

      for i := 0 to cnt -1 do begin
        Cells[USER_ID, i+1] := v_userid[i];
        Cells[USER_HNAME, i+1] := v_hname[i];
        Cells[USER_DEPTNAME, i+1] := v_deptname[i];
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TSMRFUSERLIST.FormCreate(Sender: TObject);
begin
  with UltraGridMEDDEPT do begin
    ColWidths[MEDDEPT_GRPGUBN] := -1;
    ColWidths[MEDDEPT_DEPTCODE] := -1;
  end;
  
  GetMedDept();
end;

procedure TSMRFUSERLIST.GetMeddept();
var
  cnt, i: Integer;
  v_grpgubn, v_meddept, v_deptname: Variant;
begin
  with UltraGridMEDDEPT do begin
    Clear();
    RowCount := 2;
    cnt := smr_dta_codeptmt_qry01(v_grpgubn, v_meddept, v_deptname);
    if IsRpcError('wms_dta_codeptmt_qry01', cnt) then Exit;

    if cnt > 0 then RowCount := cnt + 1;
    for i := 0 to cnt -1 do begin
      Cells[MEDDEPT_DEPTNAME, i+1] := v_deptname[i];
      Cells[MEDDEPT_GRPGUBN, i+1] := v_grpgubn[i];
      Cells[MEDDEPT_DEPTCODE, i+1] := v_meddept[i];
    end;
  end;
end;

procedure TSMRFUSERLIST.UltraGridMEDDEPTClick(Sender: TObject);
var
  v_userid, v_hname, v_deptname: Variant;
  cnt, i: Integer;
begin
  if UltraGridMEDDEPT.Cells[MEDDEPT_GRPGUBN, UltraGridMEDDEPT.Row] = '' then Exit;

  Screen.Cursor := crHourGlass;
  try
    with UltraGridUSER do begin
      Clear();
      RowCount := 2;

      if UltraGridMEDDEPT.Cells[MEDDEPT_GRPGUBN, UltraGridMEDDEPT.Row] = 'M' then  // 진료과 부서이면
        cnt := smr_dta_cousermt_qry01(UltraGridMEDDEPT.Cells[MEDDEPT_DEPTCODE, UltraGridMEDDEPT.Row],
                                      v_userid, v_hname, v_deptname);
      if UltraGridMEDDEPT.Cells[MEDDEPT_GRPGUBN, UltraGridMEDDEPT.Row] = 'W' then  // 진료과 이외의 부서
        cnt := smr_dta_cousermt_qry02(UltraGridMEDDEPT.Cells[MEDDEPT_DEPTCODE, UltraGridMEDDEPT.Row],
                                      v_userid, v_hname, v_deptname);

      if IsRpcError('wms_dta_cousermt_qry01', cnt) then Exit;

      if cnt > 0 then RowCount := cnt + 1;

      for i := 0 to cnt -1 do begin
        Cells[USER_ID, i+1] := v_userid[i];
        Cells[USER_HNAME, i+1] := v_hname[i];
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TSMRFUSERLIST.EditSEARCHKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;

    BitBtnSEARCH.Click();
  end;
end;

procedure TSMRFUSERLIST.UltraGridUSERDblClick(Sender: TObject);
begin
  BitBtnSELECT.Click();
end;

procedure TSMRFUSERLIST.UltraGridUSERSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  with UltraGridUSER do begin
    BitBtnSELECT.Enabled := Cells[0, ARow] <> '';
    SelectedUser := Cells[0, ARow];
  end;
end;

procedure TSMRFUSERLIST.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

procedure TSMRFUSERLIST.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
end;

end.
