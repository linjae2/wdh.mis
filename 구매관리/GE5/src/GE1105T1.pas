unit GE1105T1;

interface

uses Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms
, ExtCtrls, StdCtrls, Db, Buttons, DBCtrls, Grids, variants, Dialogs, BaseGrid, AdvGrid, AdvCGrid
, GE8206T0, GE8206T1, GE8204T1
, uMtrType, AdvObj;

type
  PSET = ^TSET;
  TSET = Record
    DMD_SET_CD, SET_NM: String;
    state: Char;
  end;

  PSETITEM = ^TSETITEM;
  TSETITEM = Record
    pS: PSET;
    ASSET_CLS, MTR_CD, MTR_SUBCD: String;
    MTR_NM_KOR, MTR_SZ, UNT: String;
    QTY: Integer;
    state: Char;
  end;

  TGE1105S1 = class (TForm)
    Panel7: TPanel;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    Panel3: TPanel;
    Panel4: TPanel;
    Splitter1: TSplitter;
    Panel5: TPanel;
    Panel9: TPanel;
    bbtExit: TBitBtn;
    bbtDelete: TBitBtn;
    bbtMtr_find: TBitBtn;
    bbtSave: TBitBtn;
    acg_mtrset: TAdvColumnGrid;
    acg_mtrdetail: TAdvColumnGrid;
    Label9: TLabel;
    spbDept: TSpeedButton;
    Edit_DeptCd: TEdit;
    Dept_StaticTxt1: TStaticText;
    procedure FormCreate (Sender: TObject);
    procedure FormShow (Sender: TObject);

    procedure FormClose (Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy (Sender: TObject);

    procedure bbtExitClick(Sender: TObject);
    procedure bbt_QueryClick (Sender: TObject);
    procedure bbtSaveClick (Sender: TObject);
    procedure Edit_DeptCdExit (Sender: TObject);
    procedure spbDeptClick (Sender: TObject);
    procedure bbt_PrintClick (Sender: TObject);
    procedure BitBtnClick (Sender: TObject);

    procedure acg_mtrsetCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure acg_mtrsetCellValidate(Sender: TObject; ACol, ARow: Integer; var Value: String; var Valid: Boolean);
    procedure acg_mtrsetRowChanging(Sender: TObject; OldRow, NewRow: Integer; var Allow: Boolean);
    procedure acg_mtrdetailCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure acg_mtrdetailCellValidate(Sender: TObject; ACol, ARow: Integer; var Value: String; var Valid: Boolean);
    procedure acg_mtrdetailEditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure acg_mtrdetailCanDeleteRow(Sender: TObject; ARow: Integer; var CanDelete: Boolean);

    procedure bbtMtr_findClick(Sender: TObject);
    procedure bbtDeleteClick(Sender: TObject);
    procedure Edit_DeptCdKeyPress(Sender: TObject; var Key: Char);

    private
    { Private declarations }
      DelRows: TList;
      reqdept, mgtdept: String;

      procedure OnDeptSelected(var Msg: TMessage); message WM_DEPTSELECT;
      procedure OnMtrSelected(var Msg: TMessage); message WM_MTRSELECT;

      procedure MtrToSetItem(const mtr: PMtrDetail; const p: PSETITEM);
      function CheckDuplication(const cls, mtrcd, subcd: String): Integer;
      function GetMtrInfo(const cls, mtrcd, subcd: String; var item: PSETITEM): Integer;

      procedure acg_mtrset_init();
      procedure acg_mtrset_Clear();
      procedure acg_mtrset_header();
      procedure ApplySetInfo(Const row: integer; const p: PSET);

      procedure acg_mtrdetail_search(const pitem: PSET);
      procedure acg_mtrdetail_init();
      procedure acg_mtrdetail_Clear();
      procedure acg_mtrdetail_header();
      procedure ApplyReqMtr(const row: integer; const p: PSETITEM);

    public
    { Public declarations }
      //sOwner: string;
      //hOwner: THandle;

    public
      { Public declarations }
      constructor Create(AOwner: TComponent); override;
      destructor Destroy; override;
  end;

var
  GE1105S1: TGE1105S1;

implementation

uses DBT0, DBT1, GEWait, GEFunc, GE1105B0//, ge2_t_02_c
, uDM, uMtrSql
, DebugPrint, uLoggerConst, uLogger;


{$R *.DFM}

const
  ASSET_CLS           =  '1';
  MTR_SUBCD           = '01';

const
  ACG_MTRSET_OBJECT         =  0;
  ACG_MTRSET_SET_CD         =  1;
  ACG_MTRSET_SET_NM         =  2;

  ACG_MTRDETAIL_OBJECT          =  0;
  ACG_MTRDETAIL_ASSET_CLS       =  1;
  ACG_MTRDETAIL_MTR_CD          =  2;
  ACG_MTRDETAIL_MTR_SUBCD       =  3;
  ACG_MTRDETAIL_MTR_NM_KOR      =  4;
  ACG_MTRDETAIL_MTR_SZ          =  5;
  ACG_MTRDETAIL_MTR_UNT         =  6;
  ACG_MTRDETAIL_QTY             =  7;


constructor TGE1105S1.Create(AOwner: TComponent);
begin
  DelRows := TList.Create();
  inherited;
end;

destructor TGE1105S1.Destroy;
begin
  DelRows.Free;
  inherited;
end;

procedure TGE1105S1.FormCreate (Sender: TObject);
begin
  LogWrite(TraceValue, 'TGE1105S1', 'FormCreate');

  mgtdept := '';
  reqdept := '';

  Edit_DeptCd.Text := s_WDeptCD;   // 청구 소속 부서를 조회한다.
  //Dept_StaticTxt1.Caption := GetDeptName(s_WDeptCD);
  Dept_StaticTxt1.Caption := GetDeptNm(s_WDeptCD);

  acg_mtrset_init();
  acg_mtrdetail_init();
end;

procedure TGE1105S1.FormShow (Sender: TObject);
begin
  bbt_Query.Click();
end;

procedure TGE1105S1.FormClose (Sender: TObject; var Action: TCloseAction);
begin
  //if (GE8206S0 <> Nil) then GE8206S0.UnSetCallHandle(Handle);
  //if (GE8204S0 <> Nil) then GE8204S0.UnSetCallHandle(Handle);

  acg_mtrdetail_Clear();
  acg_mtrset_Clear();
  Action    := caFree;
end;

procedure TGE1105S1.FormDestroy (Sender: TObject);
begin
  GE1105S1 := nil;
end;

procedure TGE1105S1.bbtExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE1105S1.bbt_QueryClick (Sender: TObject);
const
  qry_S00 = 'SELECT distinct DEPT_CD, DMD_SET_CD, SET_NM'                       + CRLF
          + ' FROM GEREQSTT'                                                    + CRLF
          + ' WHERE DEPT_CD    = :DEPT_CD'                                      + CRLF
          + ' ORDER BY DMD_SET_CD';
var
  row: Integer;
  pitem: PSET;
begin
  ShowWait (1, Self);
  Application.ProcessMessages;

  acg_mtrdetail_Clear();
  acg_mtrset_Clear();

  reqdept := Edit_DeptCd.Text;
  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text     := qry_S00;
  DM.syb.ParamByName('DEPT_CD' ).AsString := reqdept;
  LogWrite(TraceValue, 'TGE1105S0', 'bbt_QueryClick' + CRLF + SQLDebug(DM.syb));

  DM.syb.Open(); DM.syb.FetchAll;
  while not DM.syb.Eof do begin
    New(pitem);
    pitem^.DMD_SET_CD   := DM.syb.FieldByName('DMD_SET_CD' ).AsString;
    pitem^.SET_NM       := DM.syb.FieldByName('SET_NM'     ).AsString;
    pitem^.state        := #00;
    row := acg_mtrset.RowCount - 1;
    ApplySetInfo(row, pitem);
    acg_mtrset.InsertRows(row + 1, 1);

    DM.syb.Next;
  end;
  if DM.syb.Active then DM.syb.Close;
  HideWait (Self);

  acg_mtrdetail_Clear();
  row := acg_mtrset.Row;
  pitem := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT        , row]);
  if (pitem <> nil) then begin
    acg_mtrdetail_search(pitem);
    bbtDelete.Enabled := True;
  end;
end;

procedure TGE1105S1.bbtSaveClick (Sender: TObject);
const
  query_d00 =
        'DELETE FROM GEREQSTT WHERE DEPT_CD = :DEPT_CD AND DMD_SET_CD = :DMD_SET_CD'
      + '   AND ASSET_CLS = :ASSET_CLS AND MTR_CD = :MTR_CD AND MTR_SUBCD = :MTR_SUBCD';

  query_u00 =
        'UPDATE GEREQSTT SET'
      + '     SET_NM = :SET_NM'
      + ' WHERE DEPT_CD = :DEPT_CD AND DMD_SET_CD = :DMD_SET_CD';

  query_u01 =
        'UPDATE GEREQSTT SET'
      + '     QTY = :QTY, SET_NM = :SET_NM, SEQ = :SEQ'
      + ' WHERE DEPT_CD = :DEPT_CD AND DMD_SET_CD = :DMD_SET_CD'
      + '   AND ASSET_CLS = :ASSET_CLS AND MTR_CD = :MTR_CD AND MTR_SUBCD = :MTR_SUBCD';

  query_i00 =
        'INSERT INTO GEREQSTT'
      + '     (DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD'
      + '    , QTY, SET_NM, SEQ)'
      + ' VALUES(:DEPT_CD, :DMD_SET_CD, :ASSET_CLS, :MTR_CD, :MTR_SUBCD'
      + '      , :QTY, RTRIM(:SET_NM), :SEQ)';
var
  idx, RowCount: Integer;
  iset: PSET;
  item: PSETITEM;
begin
  iset := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT, acg_mtrset.Row]);
  if (iset = nil) then Exit;

  if DM.syb.Active then DM.syb.Close();
  DM.sybdb.StartTransaction();
  try
    if (iset^.state = 'E') then begin
      DM.syb.SQL.Text := query_u00;
      DM.syb.ParamByName('DEPT_CD'      ).AsString    := Edit_DeptCd.Text;
      DM.syb.ParamByName('DMD_SET_CD'   ).AsString    := iset^.DMD_SET_CD;
      DM.syb.ParamByName('SET_NM'       ).AsString    := iset^.SET_NM;
      DM.syb.ExecSQL();
      if DM.syb.Active then DM.syb.Close();
    end;

    RowCount := DelRows.Count - 1;
    if (RowCount >= 0) then begin
      DM.syb.SQL.Text := query_d00;
      DM.syb.ParamByName('DEPT_CD'      ).AsString    := Edit_DeptCd.Text;
      DM.syb.ParamByName('DMD_SET_CD'   ).AsString    := iset^.DMD_SET_CD;
      for idx := 0 to RowCount do begin
        item := PSETITEM(DelRows[idx]);
        DM.syb.ParamByName('ASSET_CLS'    ).AsString    := item^.ASSET_CLS;
        DM.syb.ParamByName('MTR_CD'       ).AsString    := item^.MTR_CD;
        DM.syb.ParamByName('MTR_SUBCD'    ).AsString    := item^.MTR_SUBCD;
        DM.syb.ExecSQL();
      end;
    end;

    RowCount := acg_mtrdetail.RowCount - 1;
    for idx := 1 to RowCount do begin
      item := PSETITEM(acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT, idx]);
      if (item = Nil) or (item^.state = #00) then Continue;
      if (item^.state = 'I') then
        DM.syb.SQL.Text := query_i00 else
      if (item^.state = 'E') then
        DM.syb.SQL.Text := query_u01 else
        Continue;

      DM.syb.ParamByName('DEPT_CD'      ).AsString    := Edit_DeptCd.Text;
      DM.syb.ParamByName('DMD_SET_CD'   ).AsString    := iset^.DMD_SET_CD;
      DM.syb.ParamByName('SET_NM'       ).AsString    := iset^.SET_NM;

      DM.syb.ParamByName('ASSET_CLS'    ).AsString    := item^.ASSET_CLS;
      DM.syb.ParamByName('MTR_CD'       ).AsString    := item^.MTR_CD;
      DM.syb.ParamByName('MTR_SUBCD'    ).AsString    := item^.MTR_SUBCD;
      DM.syb.ParamByName('QTY'          ).AsInteger   := item^.QTY;
      DM.syb.ParamByName('SEQ'          ).AsInteger   := idx;
      DM.syb.ExecSQL();
    end;
    DM.syb.Close();
    DM.sybdb.Commit();
  except
    DM.syb.Close();
    DM.sybdb.Rollback();
  end;
  //acg_mtrdetail_Clear();
  //acg_mtrdetail_search(iset);
  RowCount := DelRows.Count - 1;
  for idx := 0 to RowCount do begin
    item := PSETITEM(DelRows[idx]);
    if (item <> Nil) then Dispose(item);
  end;
  RowCount := acg_mtrdetail.RowCount - 1;
  for idx := 1 to RowCount do begin
    item := PSETITEM(acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT, idx]);
    if (item <> Nil) and (item^.state <> #00) then item^.state := #00;
  end;
  DelRows.Clear();
  bbtDelete.Enabled := True;
end;

procedure TGE1105S1.Edit_DeptCdExit (Sender: TObject);
var
  deptnm: String;
begin
  if (reqdept <> Edit_DeptCd.Text) then begin
    deptnm := GetDeptNm(Edit_DeptCd.Text);
    if (deptnm = '') then begin
      MessageDlg ('등록되지 않은 부서 코드입니다!!', mtInformation, [mbOK], 0);
      Edit_DeptCd.SelectAll;
      Edit_DeptCd.SetFocus();
    end
    else begin
      Dept_StaticTxt1.Caption := deptnm;
      bbt_Query.Click();
    end;
  end;
end;

procedure TGE1105S1.spbDeptClick (Sender: TObject);
begin
  if (GE8206S0 = nil) then Application.CreateForm (TGE8206S0, GE8206S0);
  GE8206S0.hCallForm := Self.Handle;
  GE8206S0.BringToFront;
end;

procedure TGE1105S1.bbt_PrintClick (Sender: TObject);
begin
     GE1105R0 := TGE1105R0.Create (Application);
     GE1105R0.QRL_DeptNm.Caption := '부 서 명 : ' + Dept_StaticTxt1.Caption;

     //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
     GE1105R0.QuickRep1.Print;
     GE1105R0.Close;
end;

procedure TGE1105S1.BitBtnClick (Sender: TObject);
begin
//     if MessageDlg (CDSet1.FieldByName ('MTR_CD').AsString + '을 SET 목록에서 삭제 하시겠습니까?',
//          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//     begin
//          ADOQuery9.Close;
//          with ADOQuery9 do
//          begin
//               SQL.Clear;
//               with SQL do
//               begin
//                    ADD (' delete  GEREQSTT                  ');
//                    ADD ('  where                            ');
//                    ADD ('	(DEPT_CD      =''' + Edit_DeptCd.Text + ''') ');
//                    ADD ('    and	(DMD_SET_CD   =''' + CDSet1.FieldByName ('DMD_SET_CD').AsString + ''') ');
//                    ADD ('    and	(ASSET_CLS    =''' + CDSet1.FieldByName ('ASSET_CLS').AsString + ''') ');
//                    ADD ('    and	(MTR_CD       =''' + CDSet1.FieldByName ('MTR_CD').AsString + ''')    ');
//                    ADD ('    and	(MTR_SUBCD    =''' + CDSet1.FieldByName ('MTR_SUBCD').AsString + ''') ');
//               end;
//          end;
//
//          try
//               ADOQuery9.ExecSQL;
//          except
//               MessageDlg ('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK], 0);
//               exit;
//          end;
//     end;
//     CDSet0AfterScroll (nil); //2005-01-10 CDSet1 재오픈
end;

procedure TGE1105S1.acg_mtrset_init;
begin
  acg_mtrset.RowCount := 2;
  acg_mtrset.ColCount := 3;
  acg_mtrset.FixedCols:= 1;
  acg_mtrset_Clear();

  with acg_mtrset.Columns[ACG_MTRSET_OBJECT] do begin
    Width := 10;
    acg_mtrset.Columns[ACG_MTRSET_OBJECT].ReadOnly := True;
  end;
  with acg_mtrset.Columns[ACG_MTRSET_SET_CD] do begin
    Width         :=  50;
    EditLength    := 3;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taCenter;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_mtrset.Columns[ACG_MTRSET_SET_NM] do begin
    Width :=  120;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;

  //acg_mtrlist.FloatFormat := '%.0n';
  //acg_mtrset.Options := acg_mtrset.Options + [goRowSelect];
  acg_mtrset.ActiveRowShow                        := True;
  acg_mtrset.Navigation.AdvanceOnEnter            := True;
  acg_mtrset.MouseActions.WheelAction             := waScroll;
end;

procedure TGE1105S1.acg_mtrset_Clear;
var
  idx, RowCount: Integer;
begin
  RowCount := acg_mtrset.RowCount - 1;
  for idx := 1 to RowCount do begin
    if (acg_mtrset.Objects[ACG_MTRSET_OBJECT, idx] <> Nil) then begin
      Dispose(PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT, idx]));
      acg_mtrset.Objects[ACG_MTRSET_OBJECT, idx] := Nil;
    end;
  end;
  acg_mtrset.Clear();
  acg_mtrset.RowCount := 2;
  acg_mtrset_header();
end;

procedure TGE1105S1.acg_mtrset_header;
begin
  acg_mtrset.Columns[ACG_MTRSET_SET_CD      ].Header := '코드';
  acg_mtrset.Columns[ACG_MTRSET_SET_NM      ].Header := 'SET 명';
end;

procedure TGE1105S1.ApplySetInfo(const row: integer; const p: PSET);
begin
  acg_mtrset.Objects[ACG_MTRSET_OBJECT        , row] := TObject(p);
  acg_mtrset.Cells[ACG_MTRSET_SET_CD          , row] := p^.DMD_SET_CD;
  acg_mtrset.Cells[ACG_MTRSET_SET_NM          , row] := p^.SET_NM;
end;

procedure TGE1105S1.ApplyReqMtr(const row: integer; const p: PSETITEM);
begin
  acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT    , row] := TObject(p);
  acg_mtrdetail.Cells[ACG_MTRDETAIL_ASSET_CLS   , row] := p^.ASSET_CLS;
  acg_mtrdetail.Cells[ACG_MTRDETAIL_MTR_CD      , row] := p^.MTR_CD;
  acg_mtrdetail.Cells[ACG_MTRDETAIL_MTR_SUBCD   , row] := p^.MTR_SUBCD;
  acg_mtrdetail.Cells[ACG_MTRDETAIL_MTR_NM_KOR  , row] := p^.MTR_NM_KOR;
  acg_mtrdetail.Cells[ACG_MTRDETAIL_MTR_SZ      , row] := p^.MTR_SZ;
  acg_mtrdetail.Cells[ACG_MTRDETAIL_MTR_UNT     , row] := p^.UNT;
  acg_mtrdetail.Ints[ACG_MTRDETAIL_QTY          , row] := p^.QTY;
end;

procedure TGE1105S1.acg_mtrdetail_Clear;
var
  idx, RowCount: Integer;
begin
  for idx := 0 to DelRows.Count - 1 do begin
    Dispose(DelRows[idx]);
  end;
  RowCount := acg_mtrdetail.RowCount - 1;
  for idx := 1 to RowCount do begin
    if (acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT, idx] <> Nil) then
      Dispose(PSETITEM(acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT, idx]));
  end;

  mgtdept := '';
  DelRows.Clear();

  bbtDelete.Enabled := False;
  bbtSave.Enabled   := False;

  acg_mtrdetail.RowCount := 2;
  acg_mtrdetail.Clear();
  acg_mtrdetail_header();
end;

procedure TGE1105S1.acg_mtrdetail_header;
begin
  acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_CD      ].Header := '물품코드';
  acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_SUBCD   ].Header := 'SUB';
  acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_NM_KOR  ].Header := '물 품 명';
  acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_SZ      ].Header := '규  격';
  acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_UNT     ].Header := '단  위';
  acg_mtrdetail.Columns[ACG_MTRDETAIL_QTY         ].Header := '수  량';
end;

procedure TGE1105S1.acg_mtrdetail_init;
begin
  acg_mtrdetail.RowCount := 2;
  acg_mtrdetail.ColCount := 8;
  acg_mtrdetail.FixedCols:= 1;
  acg_mtrdetail_Clear();

  with acg_mtrdetail.Columns[ACG_MTRDETAIL_OBJECT] do begin
    Width := 10;
    ReadOnly := True;
  end;
  with acg_mtrdetail.Columns[ACG_MTRDETAIL_ASSET_CLS] do begin
    Width := 0;
    ReadOnly := True;
  end;
  with acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_CD] do begin
    Width         := 80;
    EditLength    :=  7;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taCenter;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_SUBCD] do begin
    Width := 0;
    ReadOnly := True;
  end;
  with acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_NM_KOR] do begin
    Width := 350;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_SZ] do begin
    Width := 100;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_mtrdetail.Columns[ACG_MTRDETAIL_MTR_UNT] do begin
    Width := 40;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_mtrdetail.Columns[ACG_MTRDETAIL_QTY] do begin
    Width := 60;
    HeaderAlignment := taCenter;
    Editor := edNumeric;
    FloatFormat := '%.0n  ';
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;


  //acg_mtrdetail.FloatFormat := '%.0n';
  //acg_mtrdetail.Options := acg_mtrdetail.Options + [goRowSelect] - [goRangeSelect];
  acg_mtrdetail.Options := acg_mtrdetail.Options - [goRangeSelect];
  //acg_mtrdetail.Navigation.AllowCtrlEnter := True;
  acg_mtrdetail.ActiveRowShow                       := True;
  acg_mtrdetail.Navigation.AdvanceOnEnter           := True;
  acg_mtrdetail.Navigation.AllowDeleteRow           := True;
  acg_mtrdetail.MouseActions.WheelAction            := waScroll;
end;

procedure TGE1105S1.acg_mtrdetail_search(const pitem: PSET);
const
  qry_s00 =
       'SELECT a.DMD_SET_CD, a.ASSET_CLS, a.MTR_CD, a.MTR_SUBCD'
     + '     , b.MTR_NM_KOR, b.SZ, a.QTY, b.MGT_DEPT'
     + '     , IsNull(rTrim(c.USE_UNT), b.UNT) USE_UNT, IsNull(c.USE_CONV_QTY, 1) USE_CONV_QTY'
     + ' FROM GEREQSTT a JOIN GEMTCDIT b'
     + '   on a.ASSET_CLS = b.ASSET_CLS and a.MTR_CD = b.MTR_CD'
     + '  and a.MTR_SUBCD = b.MTR_SUBCD LEFT JOIN GEMDPSRT c'
     + '   on c.ASSET_CLS = b.ASSET_CLS and c.MTR_CD = b.MTR_CD'
     + '  and c.MTR_SUBCD = b.MTR_SUBCD'
     + ' WHERE a.DEPT_CD = :DEPT_CD'
     + '   AND a.DMD_SET_CD = :DMD_SET_CD';
var
  row: Integer;
  item: PSETITEM;
  deptcd: String;
begin
  //SetdClear();
  if DM.syb.Active then DM.syb.Close;

  DM.syb.SQL.Text     := qry_S00;         
  DM.syb.ParamByName('DEPT_CD'          ).AsString := Edit_DeptCd.Text;
  DM.syb.ParamByName('DMD_SET_CD'       ).AsString := pitem^.DMD_SET_CD;
  LogWrite(TraceValue, 'TGE1105S0', 'acg_mtrdetail_search' + CRLF + SQLDebug(DM.syb));

  DM.syb.Open(); DM.syb.FetchAll;
  while not DM.syb.Eof do begin
    deptcd            := DM.syb.FieldByName('MGT_DEPT'        ).AsString;
    if (mgtdept = ''    ) then begin
      mgtdept := deptcd;
    end;
    if (mgtdept = deptcd) then begin
      New(item);
      item^.ASSET_CLS   := DM.syb.FieldByName('ASSET_CLS'       ).AsString;
      item^.MTR_CD      := DM.syb.FieldByName('MTR_CD'          ).AsString;
      item^.MTR_SUBCD   := DM.syb.FieldByName('MTR_SUBCD'       ).AsString;
      item^.MTR_NM_KOR  := DM.syb.FieldByName('MTR_NM_KOR'      ).AsString;
      item^.MTR_SZ      := DM.syb.FieldByName('SZ'              ).AsString;
      item^.UNT         := DM.syb.FieldByName('USE_UNT'         ).AsString;
      item^.QTY         := DM.syb.FieldByName('QTY'             ).AsInteger;
      item^.state       := #00;
      row := acg_mtrdetail.RowCount - 1;
      ApplyReqMtr(row, item);
      acg_mtrdetail.InsertRows(row + 1, 1);
    end;
    DM.syb.Next;
  end;
  DM.syb.Close();
  acg_mtrdetail.Enabled := True;
end;

procedure TGE1105S1.acg_mtrsetRowChanging(Sender: TObject; OldRow, NewRow: Integer; var Allow: Boolean);
var
  pitem: PSET;
begin
  Allow := False;
  pitem := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT        , OldRow]);
  if (pitem = nil) or (pitem^.state = #00) then begin
    pitem := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT        , NewRow]);
    Allow := true;
    acg_mtrdetail_Clear();
    if (pitem <> nil) then begin
      acg_mtrdetail_search(pitem);
      bbtDelete.Enabled := True;
    end else
    if (pitem = nil) then bbtDelete.Enabled := False;
  end;
end;

procedure TGE1105S1.acg_mtrsetCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
var
  pitem: PSET;
begin
  CanEdit := False;
  pitem := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT        , ARow]);
  if (pitem  = nil) and (ACol = ACG_MTRSET_SET_CD) then CanEdit := True else
  if (pitem <> nil) and (ACol = ACG_MTRSET_SET_NM) then CanEdit := True;
end;

procedure TGE1105S1.acg_mtrsetCellValidate(Sender: TObject; ACol, ARow: Integer; var Value: String; var Valid: Boolean);
var
  pitem: PSET;
begin
  Valid := False;
  pitem := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT        , ARow]);
  if (pitem  = nil) and (ACol = ACG_MTRSET_SET_CD) then begin
    Value := Trim(Value);
    if (Value = '') then begin
      Valid := True;
    end else
    if (Length(Value) <= 3) then begin
      New(pitem);
      pitem^.DMD_SET_CD := Value;
      ApplySetInfo(ARow, pitem);
      acg_mtrset.InsertRows(ARow + 1, 1);
      acg_mtrset.EditMode   := False;
      acg_mtrdetail.Enabled := True;
      Valid := True;
    end;
  end else
  if (pitem <> nil) and (ACol = ACG_MTRSET_SET_NM)    then begin
    Value := Trim(Value);
    if (pitem^.SET_NM <> Value) then begin
      if (pitem^.state = #00) then pitem^.state := 'E';
      pitem^.SET_NM      := Trim(acg_mtrset.Cells[ACol, ARow]);
      bbtSave.Enabled    := True;
    end;
    Valid := true;
  end;
end;

procedure TGE1105S1.acg_mtrdetailCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
var
  pitem: PSETITEM;
begin
  CanEdit := False;
  pitem := PSETITEM(acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT        , ARow]);
  if (pitem  = nil) and (ACol = ACG_MTRDETAIL_MTR_CD) then begin
    CanEdit := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT        , acg_mtrset.Row]) <> Nil;
  end;
  if (pitem <> nil) and (ACol = ACG_MTRDETAIL_QTY)    then CanEdit := True;
end;

procedure TGE1105S1.acg_mtrdetailCellValidate(Sender: TObject; ACol, ARow: Integer; var Value: String; var Valid: Boolean);
var
  row: Integer;
  pitem: PSETITEM;
begin
  Valid := False;
  pitem := PSETITEM(acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT        , ARow]);
  if (pitem  = nil) and (ACol = ACG_MTRDETAIL_MTR_CD) then begin
    Value := Trim(Value);
    if (Value = '') then begin
      Valid := True;
    end else
    if (Length(Value) <= 7) then begin
      row := GetMtrInfo(ASSET_CLS, Value, MTR_SUBCD, pitem);
      Valid := row >= 0;
      if (Valid) then acg_mtrdetail.EditMode := False;
      if (row > 0) then begin
        Value := '';
        acg_mtrdetail.Row := row;
      end else
      if (Valid) and (pitem <> nil) then begin
        pitem^.pS := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT        , acg_mtrset.Row]);
        pitem^.QTY := 0;
        ApplyReqMtr(ARow, pitem);
        acg_mtrdetail.InsertRows(acg_mtrdetail.RowCount, 1);
        bbtSave.Enabled := True;
      end;
    end;
  end else
  if (pitem <> nil) and (ACol = ACG_MTRDETAIL_QTY)    then Valid := true;
  bbtDelete.Enabled := acg_mtrdetail.RowCount > 2;
end;

procedure TGE1105S1.acg_mtrdetailEditCellDone(Sender: TObject; ACol, ARow: Integer);
var
  pitem: PSETITEM;
begin
  pitem := PSETITEM(acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT        , ARow]);
  if (pitem <> nil) and (ACol = ACG_MTRDETAIL_QTY)    then begin
    if (pitem^.QTY <> acg_mtrdetail.Ints[ACol, ARow]) then begin
      if (pitem^.state = #00) then pitem^.state := 'E';
      pitem^.QTY      := acg_mtrdetail.Ints[ACol, ARow];
      bbtSave.Enabled := True;
    end;
  end;
end;

procedure TGE1105S1.acg_mtrdetailCanDeleteRow(Sender: TObject; ARow: Integer; var CanDelete: Boolean);
var
  p: PSETITEM;
begin
  CanDelete := False;
  p := PSETITEM(acg_mtrdetail.Objects[ACG_MTRDETAIL_OBJECT        , ARow]);
  CanDelete := p <> Nil;
  if (CanDelete) then begin
    if (p^.state = 'I') then Dispose(p) else
    begin
      //if (p^.MONY <> 0) then Begin
      //  Dec(MTR_CNT);
      //  REQMONEY := REQMONEY - p^.MONY;
      //end;
      //stx_MtrCnt.Caption  := FormatFloat('#,##0  ', MTR_CNT);
      //stx_SumMony.Caption := FormatFloat('#,##0  ', REQMONEY);
      DelRows.Add(p);
      bbtSave.Enabled := True;
    end;
  end;
end;

procedure TGE1105S1.MtrToSetItem(const mtr: PMtrDetail; const p: PSETITEM);
begin
  p^.state       := 'I';
  p^.ASSET_CLS   := mtr^.ITEM.ASSET_CLS;
  p^.MTR_CD      := mtr^.ITEM.MTR_CD;
  p^.MTR_SUBCD   := mtr^.ITEM.MTR_SUBCD;
  p^.MTR_NM_KOR  := mtr^.ITEM.MTR_NM_KOR;
  p^.MTR_SZ      := mtr^.ITEM.SZ;
  p^.UNT         := mtr^.USE_UNT;
  //p^.MTR_SZ      := mtr^.SZ;
  p^.QTY         := 0;
end;

function TGE1105S1.CheckDuplication(const cls, mtrcd, subcd: String): Integer;
var
  idx, RowCount: Integer;
  p: PSETITEM;
begin
  Result := -1;
  RowCount := acg_mtrdetail.RowCount - 1;
  for idx := 1 to RowCount do begin
    p := PSETITEM(acg_mtrdetail.Objects[ACG_MTRSET_OBJECT, idx]);
    if (p = nil) then Continue;
    if (p^.MTR_CD = mtrcd) then begin
      Result := idx; Break;
    end;
  end;
end;

function TGE1105S1.GetMtrInfo(const cls, mtrcd, subcd: String; var item: PSETITEM): Integer;
var
  mtr: TMtrDetail;
begin
  Result := CheckDuplication(cls, mtrcd, subcd);
  if (Result < 0) then begin
    if (gemtcdit_s00(cls, mtrcd, subcd, @mtr) = 1) then begin
      if (mgtdept = '') then mgtdept := mtr.ITEM.MGT_DEPT;
      if (mgtdept = mtr.ITEM.MGT_DEPT) then begin
        New(item);
        MtrToSetItem(@mtr, item);
        Result := 0;
      end;
    end;
  end;
end;

procedure TGE1105S1.OnDeptSelected(var Msg: TMessage);
//var
//  pitem: PDEPTTYPE;
begin
//  pitem := PDEPTTYPE(Msg.WParam);
//  Edit_DeptCd.Text := pitem^.code;
//  Dept_StaticTxt1.Caption := pitem^.name;
//  Msg.Result := 1;
//  bbt_Query.Click();
end;

procedure TGE1105S1.OnMtrSelected(var Msg: TMessage);
var
  row: Integer;
  p: PMtrDetail;
  item: PSETITEM;
begin
  Msg.Result := 0;
  p := PMtrDetail(Msg.WParam);
  if (p = Nil) then Exit;
  if (p^.ITEM.ASSET_CLS = ASSET_CLS) and (p^.ITEM.MTR_SUBCD = MTR_SUBCD) then begin
    if (mgtdept = '') then mgtdept := p^.ITEM.MGT_DEPT;
    if (mgtdept = p^.ITEM.MGT_DEPT) then begin
//      Msg.Result := 0;
      row := CheckDuplication(ASSET_CLS, p^.ITEM.MTR_CD, MTR_SUBCD);
      if (row < 0) then begin
        New(item);
        MtrToSetItem(p, item);
        row := acg_mtrdetail.RowCount - 1;
        ApplyReqMtr(row, item);
        acg_mtrdetail.InsertRows(row + 1, 1);
        bbtSave.Enabled := True;
      end else
      begin
        acg_mtrdetail.Row := row;
        BringToFront();
      end;
    end;
  end;
end;

procedure TGE1105S1.bbtMtr_findClick(Sender: TObject);
begin
  if (GE8204S1 = Nil) then begin
    Application.CreateForm(TGE8204S1, GE8204S1);
  end;
  GE8204S1.hCallForm := Handle;
  if (mgtdept <> '') then
    GE8204S1.MgtDept := mgtdept;
  GE8204S1.Show();
  GE8204S1.BringToFront();
end;

procedure TGE1105S1.bbtDeleteClick(Sender: TObject);
const
  query_d00 =
        'DELETE FROM GEREQSTT WHERE DEPT_CD = :DEPT_CD AND DMD_SET_CD = :DMD_SET_CD';
var
  row: Integer;
  iset: PSET;
  item: PSETITEM;
begin
  row := acg_mtrset.Row;
  iset := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT, row]);
  if (iset = nil) then Exit;

  if MessageDlg('''' + iset^.SET_NM + ''''
              + ' SET목록을 삭제 하시겠습니까?'
              , mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
    if DM.syb.Active then DM.syb.Close();
    DM.sybdb.StartTransaction();
    try
      if (iset^.state <> 'I') then begin
        DM.syb.SQL.Text := query_d00;
        DM.syb.ParamByName('DEPT_CD'      ).AsString    := Edit_DeptCd.Text;
        DM.syb.ParamByName('DMD_SET_CD'   ).AsString    := iset^.DMD_SET_CD;
        DM.syb.ExecSQL();
        if DM.syb.Active then DM.syb.Close();
      end;
      DM.syb.Close();
      DM.sybdb.Commit();
    except
      DM.sybdb.Rollback();
      raise;
    end;
    Dispose(iset);
    acg_mtrdetail_Clear();
    acg_mtrset.RemoveRowsEx(row, 1);
    row := acg_mtrset.Row;
    iset := PSET(acg_mtrset.Objects[ACG_MTRSET_OBJECT, row]);
    if (iset = nil) then Exit;
    acg_mtrdetail_search(iset);
    bbtDelete.Enabled := True;
  end;
end;

procedure TGE1105S1.Edit_DeptCdKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #00;
    Perform(WM_NEXTDLGCTL,0,0);
  end;
end;

end.



