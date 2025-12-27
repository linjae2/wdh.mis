unit POSUDONG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, StdCtrls, Buttons, UltraGrid;

type
  TPOSFDONG = class(TForm)
    EditSEARCH: TEdit;
    BitBtnSELECT: TBitBtn;
    BitBtnDESELECT: TBitBtn;
    BitBtnCLOSE: TBitBtn;
    BitBtnOK: TBitBtn;
    UltraGridMEDDEPT: TUltraGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    UltraGridUSER: TUltraGrid;
    UltraGridRECV: TUltraGrid;
    Panel3: TPanel;
    Panel4: TPanel;
    BitBtnSEARCH: TBitBtn;
    procedure EditSEARCHKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure BitBtnSELECTClick(Sender: TObject);
    procedure BitBtnCLOSEClick(Sender: TObject);
    procedure BitBtnDESELECTClick(Sender: TObject);
    procedure BitBtnOKClick(Sender: TObject);
    procedure UltraGridUSERDblClick(Sender: TObject);
    procedure UltraGridRECVDblClick(Sender: TObject);
    procedure BitBtnSEARCHClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure UltraGridMEDDEPTClick(Sender: TObject);
  private
    LoginTime: String;
    procedure GetMeddept();
    procedure AddRecvList(const deptname, userid, hname: string);
    procedure RemoveRecvList(const ARow: Integer);

    procedure SearchUser(const hname: String);
  public
  end;

var
  POSFDONG: TPOSFDONG;

implementation

uses POSUMAIN, poswms_c,UNITVDEO,POSUMAIL, ComFunc, DLLUnit;

{$R *.DFM}

const
  MEDDEPT_DEPTNAME = 0;
  MEDDEPT_GRPGUBN  = 1;
  MEDDEPT_DEPTCODE = 2;

  USER_ID          = 0;
  USER_HNAME       = 1;
  USER_DEPTNAME    = 2;

  RECV_DEPTNAME    = 0;
  RECV_ID          = 1;
  RECV_HNAME       = 2;

procedure TPOSFDONG.EditSEARCHKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;

    BitBtnSEARCH.Click();
  end;
end;

procedure TPOSFDONG.GetMeddept();
var
  cnt, i: Integer;
  v_grpgubn, v_meddept, v_deptname: Variant;
begin
  with UltraGridMEDDEPT do begin
    Clear();
    RowCount := 2;
    cnt := wms_dta_codeptmt_qry01(v_grpgubn, v_meddept, v_deptname);
    if RPC_ERROR('wms_dta_codeptmt_qry01', cnt) then Exit;

    if cnt > 0 then RowCount := cnt + 1;
    for i := 0 to cnt -1 do begin
      Cells[MEDDEPT_DEPTNAME, i+1] := v_deptname[i];
      Cells[MEDDEPT_GRPGUBN, i+1] := v_grpgubn[i];
      Cells[MEDDEPT_DEPTCODE, i+1] := v_meddept[i];
    end;
  end;
end;

procedure TPOSFDONG.FormCreate(Sender: TObject);
begin
  with UltraGridMEDDEPT do begin
    ColWidths[MEDDEPT_GRPGUBN] := -1;
    ColWidths[MEDDEPT_DEPTCODE] := -1;
  end;

  with UltraGridUSER do begin
    ColWidths[USER_DEPTNAME] := -1;
  end;

  GetMeddept();
end;

procedure TPOSFDONG.BitBtnSELECTClick(Sender: TObject);
begin
  with UltraGridUSER do begin
    if Cells[USER_ID, Row] = '' then Exit;

    AddRecvList(Cells[USER_DEPTNAME, Row], Cells[USER_ID, Row], Cells[USER_HNAME, Row]);
  end;
end;

procedure TPOSFDONG.BitBtnCLOSEClick(Sender: TObject);
begin
  Close;
end;

procedure TPOSFDONG.BitBtnDESELECTClick(Sender: TObject);
begin
  with UltraGridRECV do begin
    if Cells[RECV_ID, Row] = '' then Exit;

    RemoveRecvList(Row);
  end;
end;

procedure TPOSFDONG.BitBtnOKClick(Sender: TObject);
var
  i: Integer;
begin
  //복사
  POSFMAIL.StringGrid2.RowCount := UltraGridRECV.RowCount;
  for i := 0 to UltraGridRECV.RowCount -1 do begin
    POSFMAIL.StringGrid2.Cells[0, i+1] := UltraGridRECV.Cells[RECV_HNAME, i+1];
    POSFMAIL.StringGrid2.Cells[1, i+1] := UltraGridRECV.Cells[RECV_ID, i+1];
    POSFMAIL.StringGrid2.Cells[2, i+1] := UltraGridRECV.Cells[RECV_DEPTNAME, i+1];
    POSFMAIL.StringGrid2.Cells[3, i+1] := UltraGridRECV.Cells[RECV_ID, i+1];
  end;

  //POSFMAIL.StringGrid2. := StringGrid2;
  //보여주기
  POSFMAIL.LabelUSERID.Caption := '@동보';
  POSFMAIL.MailTo.Caption  := '';
  POSFMAIL.MailTo2.Caption := '';
  for i := 1 to UltraGridRECV.RowCount do begin
    if i <= 10 then
      POSFMAIL.MailTo.Caption  := POSFMAIL.MailTo.Caption + '/' +
                                  UltraGridRECV.Cells[RECV_HNAME,i]
    else
      POSFMAIL.MailTo2.Caption := POSFMAIL.MailTo2.Caption + '/' +
                                  UltraGridRECV.Cells[RECV_HNAME,i];
  end;
  Close;
end;

procedure TPOSFDONG.UltraGridUSERDblClick(Sender: TObject);
begin
  with UltraGridUSER do begin
    if Cells[USER_ID, Row] = '' then Exit;

    AddRecvList(Cells[USER_DEPTNAME, Row], Cells[USER_ID, Row], Cells[USER_HNAME, Row]);
  end;
end;

procedure TPOSFDONG.AddRecvList(const deptname, userid, hname: string);
var
  i: Integer;
begin
  with UltraGridRECV do begin
    // 이미 등록되어 있는 사용자는 추가 하지 않는다.
    for i := 1 to RowCount do begin
      if (Cells[RECV_DEPTNAME, i] = deptname) and
         (Cells[RECV_ID, i] = userid) and
         (Cells[RECV_HNAME, i] = hname) then begin
        Row := i;
        Exit;
      end;
    end;

    if Cells[RECV_ID, RowCount-1] <> '' then
      RowCount := RowCount + 1;

    Cells[RECV_DEPTNAME, RowCount-1]  := deptname;
    Cells[RECV_ID,       RowCount -1] := userid;
    Cells[RECV_HNAME,    RowCount-1]  := hname;
  end;
end;

procedure TPOSFDONG.UltraGridRECVDblClick(Sender: TObject);
begin
  with UltraGridRECV do begin
    if Cells[RECV_ID, Row] = '' then Exit;

    RemoveRecvList(Row);
  end;
end;

procedure TPOSFDONG.RemoveRecvList(const ARow: Integer);
begin
  if UltraGridRECV.RowCount = 2 then UltraGridRECV.Clear()
  else UltraGridRECV.DeleteRow(ARow);
end;

procedure TPOSFDONG.SearchUser(const hname: String);
var
  cnt, i: Integer;
  v_userid, v_hname, v_deptname: Variant;
begin
  Screen.Cursor := crHourGlass;
  try
    with UltraGridUSER do begin
      Clear();
      RowCount := 2;

      cnt := wms_dta_cousermt_qry03(hname, v_userid, v_hname, v_deptname);
      if RPC_ERROR('wms_dta_cousermt_qry03', cnt) then Exit;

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

procedure TPOSFDONG.BitBtnSEARCHClick(Sender: TObject);
begin
  if EditSEARCH.Text = '' then Exit;

  SearchUser(EditSEARCH.Text);
end;

procedure TPOSFDONG.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

procedure TPOSFDONG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
end;

procedure TPOSFDONG.UltraGridMEDDEPTClick(Sender: TObject);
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
        cnt := wms_dta_cousermt_qry01(UltraGridMEDDEPT.Cells[MEDDEPT_DEPTCODE, UltraGridMEDDEPT.Row],
                                      v_userid, v_hname, v_deptname);
      if UltraGridMEDDEPT.Cells[MEDDEPT_GRPGUBN, UltraGridMEDDEPT.Row] = 'W' then  // 진료과 이외의 부서
        cnt := wms_dta_cousermt_qry02(UltraGridMEDDEPT.Cells[MEDDEPT_DEPTCODE, UltraGridMEDDEPT.Row],
                                      v_userid, v_hname, v_deptname);

      if RPC_ERROR('wms_dta_cousermt_qry01', cnt) then Exit;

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

end.
