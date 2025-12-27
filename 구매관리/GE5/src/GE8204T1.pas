{==============================================================================
   화일이름 : GE8204T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 출력관리 부서별 약품 사용현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
  사용테이블: 물품기본정보 --- 제조회사(+)
                               거래처정보(+)
                               계정과목
삭제:ge1_sel_CCDEPART_02
 ==============================================================================}
unit GE8204T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   Grids,
   DBGrids,
   StdCtrls,
   ExtCtrls,
   Mask,
   DBCtrls,
   Buttons,
   Dialogs,
   ADODB
, uMtrType, BaseGrid, AdvGrid, AdvCGrid, AdvObj;

type
  PGCCACCTT = ^TGCCACCTT;
  TGCCACCTT = Record
    ASSET_CLS, ACCT_CD, ACCT_NM: String;
  end;

   TGE8204S1 = class(TForm)
     Panel1: TPanel;
     bbt_Exit: TBitBtn;
     Panel2: TPanel;
     bbt_Select: TBitBtn;
     bbtSelect: TBitBtn;
     cb_MgtDeptnm: TComboBox;
     ed_MgtDept: TEdit;
     Label4: TLabel;
    Label10: TLabel;
    spdKor: TSpeedButton;
    spdEng: TSpeedButton;
    edtKor: TEdit;
    edtMtr: TEdit;
    edtEng: TEdit;
    cb_Acct: TComboBox;
    Label41: TLabel;
    acg_ReqList: TAdvColumnGrid;
     procedure bbt_ExitClick(Sender: TObject);
     procedure bbt_SelectClick(Sender: TObject);
     procedure bbtSelectClick(Sender: TObject);
     procedure FormCreate(Sender: TObject);
      procedure dbgdDataTitleClick(Column: TColumn);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cb_MgtDeptnmClick(Sender: TObject);
    procedure cb_AcctKeyPress(Sender: TObject; var Key: Char);
    procedure acg_ReqListCheckBoxClick(Sender: TObject; ACol,
      ARow: Integer; State: Boolean);

  private
    { Private declarations }
    ASSET_CLS: String;
    MtrCount, SelCount: Integer;
    procedure SetHCallForm(const Value: THandle);
    procedure SetMgtDept(const Value: String);

  public
    { Public declarations }
    IsOk: Boolean;
    slMarkItem: TStringList;
    FhCallForm: THandle;

  private
    { Private declarations }
    procedure acg_ReqList_init();
    procedure acg_ReqList_Clear();
    procedure acg_ReqList_header();
    procedure ApplyMtr(const row: integer; const p: PMTRITEM);


    procedure cb_Acct_Clear();
    public
    { public declarations }

      property hCallForm: THandle Write SetHCallForm;
      property MgtDept: String Write SetMgtDept;
  end;

const
  WM_MTRSELECT     = WM_USER + $00000101;


var
   GE8204S1: TGE8204S1;

implementation

uses
   DBT3,
   GeFunc,
   DBT1,
   DBT0,
   GEWait //Main5, GE1101T0
, uDM, uMtrSql, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

const
  ACG_REQLIST_OBJECT          =  0;
  ACG_REQLIST_CHECKBOX        =  1;
  ACG_REQLIST_ASSET_CLS       =  2;
  ACG_REQLIST_MTR_CD          =  3;
  ACG_REQLIST_MTR_SUBCD       =  4;
  ACG_REQLIST_MTR_NM_KOR      =  5;
  ACG_REQLIST_MTR_SZ          =  6;
  ACG_REQLIST_MTR_UNT         =  7;
  ACG_REQLIST_PRC             =  8;
  ACG_REQLIST_COUNTS          =  9;

procedure TGE8204S1.FormCreate(Sender: TObject);
var
  idx: Integer;
var
   liInx: Integer;
begin
  for idx := Low(MgtDepts) to High(MgtDepts) do begin
    cb_MgtDeptnm.AddItem(MgtDepts[idx].name, TObject(@MgtDepts[idx]));
  end;
  IsOk := False;
  acg_ReqList_init();
end;

procedure TGE8204S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  slMarkItem.Free;
  Action    := caFree;
  acg_ReqList_Clear();
  cb_Acct_Clear();
  GE8204S1  := nil;
end;

procedure TGE8204S1.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE8204S1.bbt_SelectClick(Sender: TObject);
const
  query_s00 =
      'SELECT a.ASSET_CLS, a.MTR_CD, a.MTR_SUBCD'
    + '     , IsNull(rTrim(a.MTR_NM_KOR), a.MTR_NM_ENG2) MTR_NM_KOR'
    + '     , a.MTR_NM_ENG2'
    + '     , a.MGT_DEPT, a.MTR_NM_ENG2, a.SZ, a.UNT'
    + '     , *'
    + ' FROM GEMTCDIT a LEFT JOIN GCCACCTT b'
    + '   ON a.ACCT_CD = b.ACCT_CD'
    + ' WHERE a.MGT_DEPT = :MGT_DEPT'
    + '   AND a.ACCT_CD = IsNull(rTrim(:ACCT_CD), a.ACCT_CD)'
    + '   AND a.ASSET_CLS = IsNull(rTrim(:ASSET_CLS), a.ASSET_CLS)'
    + '   AND a.MTR_CD like :MTR_CD'
    + '   AND UPPER(IsNull(a.MTR_NM_KOR , '''')) like UPPER(:MTR_NM_KOR)'
    + '   AND UPPER(IsNull(a.MTR_NM_ENG2, '''')) like UPPER(:MTR_NM_ENG)';
var
  idx: Integer;
  ACCT_CD: String;

  mtr: PMTRITEM;
  //sAssetCls: string;
  //i: Integer;
  //lsMGT_DEPT: string;
begin
  if (ed_MgtDept.Text = '') then begin
    MessageBox(Self.Handle
          , '관리부서를 선택하세요!!'
          , '물품 조회'
          , mb_IconInformation);
    Exit;
  end;
  ASSET_CLS := EmptyStr; ACCT_CD := EmptyStr;

  acg_ReqList_Clear();
  if (cb_Acct.ItemIndex >= 0) then
    ACCT_CD   := PGCCACCTT(cb_Acct.Items.Objects[cb_Acct.ItemIndex])^.ACCT_CD;

  //if (cb_Frct.ItemIndex >= 0) then
  //  ASSET_CLS := PDEPTRec(cb_Frct.Items.Objects[cb_Frct.ItemIndex])^.code;


  ShowWait(1, Self);
  Application.ProcessMessages;
  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text     := query_s00;
  DM.syb.ParamByName('MGT_DEPT'         ).AsString := ed_MgtDept.Text;
  DM.syb.ParamByName('ACCT_CD'          ).AsString := ACCT_CD;
  DM.syb.ParamByName('ASSET_CLS'        ).AsString := ASSET_CLS;
  DM.syb.ParamByName('MTR_CD'           ).AsString := '%' + Trim(edtMtr.Text) + '%';
  DM.syb.ParamByName('MTR_NM_KOR'       ).AsString := '%' + Trim(edtKor.Text) + '%';
  DM.syb.ParamByName('MTR_NM_ENG'       ).AsString := '%' + Trim(edtEng.Text) + '%';
  LogWrite(TraceValue, 'TGE8204S0', 'bbt_SelectClick' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open(); DM.syb.FetchAll;
  MtrCount := DM.syb.RecordCount;
  if (MtrCount > 1) then acg_ReqList.RowCount := MtrCount + 1;
  idx := 1;
  while not DM.syb.Eof do begin
    New(mtr);
    mtr^.ASSET_CLS         := DM.syb.FieldByName('ASSET_CLS'         ).AsString;
    mtr^.MTR_CD            := DM.syb.FieldByName('MTR_CD'            ).AsString;
    mtr^.MTR_SUBCD         := DM.syb.FieldByName('MTR_SUBCD'         ).AsString;
    mtr^.MGT_DEPT          := DM.syb.FieldByName('MGT_DEPT'          ).AsString;
    mtr^.MTR_NM_KOR        := DM.syb.FieldByName('MTR_NM_KOR'        ).AsString;
    mtr^.SZ                := DM.syb.FieldByName('SZ'                ).AsString;
    mtr^.UNT               := DM.syb.FieldByName('UNT'               ).AsString;

    ApplyMtr(idx, mtr);
    Inc(idx); DM.syb.Next;
  end;
  DM.syb.Close;
  HideWait(Self);
end;

procedure TGE8204S1.bbtSelectClick(Sender: TObject);
begin
  IsOk := FhCallForm <> 0;
  Close;
end;

procedure TGE8204S1.dbgdDataTitleClick(Column: TColumn);
begin
   // if CDSet1.Active then CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGE8204S1.cb_MgtDeptnmClick(Sender: TObject);
const
  CDSet_ACCT_CD =
      'SELECT DISTINCT A.ASSET_CLS, A.MGT_DEPT_CD , A.ACCT_CD, B.ACCT_NM'
    + ' FROM GEMGTACT A JOIN GCCACCTT B ON A.ACCT_CD = B.ACCT_CD'
    + ' WHERE A.MGT_DEPT_CD = ISNULL(RTRIM(:MGT_DEPT_CD), A.MGT_DEPT_CD)'
    + '   AND A.ASSET_CLS = ISNULL(RTRIM(:ASSET_CLS), A.ASSET_CLS)'
    + ' ORDER BY A.ACCT_CD';
var
  p: PDEPTRec;
  pAcct: PGCCACCTT;
begin
  p := PDEPTRec(cb_MgtDeptnm.Items.Objects[cb_MgtDeptnm.ItemIndex]);
  if (p = Nil) then begin
    ed_MgtDept.Text         := '';
    ed_MgtDept.SetFocus();
  end else
  begin
    ed_MgtDept.Text         := p^.code;
  end;
  cb_Acct_Clear();
  if (p <> Nil) then begin
    if (DM.syb.Active) then DM.syb.Close;
    DM.syb.SQL.Text := CDSet_ACCT_CD;
    DM.syb.ParamByName('MGT_DEPT_CD'  ).AsString := p^.code;
    DM.syb.ParamByName('ASSET_CLS'    ).AsString := '';
    DM.syb.Open(); DM.syb.FetchAll;
    while Not DM.syb.Eof do begin
      New(pAcct);
      pAcct^.ASSET_CLS  := DM.syb.FieldByName('ASSET_CLS' ).AsString;
      pAcct^.ACCT_CD    := DM.syb.FieldByName('ACCT_CD'   ).AsString;
      pAcct^.ACCT_NM    := DM.syb.FieldByName('ACCT_NM'   ).AsString;
      cb_Acct.AddItem(pAcct^.ACCT_CD + '   ' + pAcct^.ACCT_NM, TObject(pAcct));
      DM.syb.Next;
    end;
  end;
end;

procedure TGE8204S1.acg_ReqList_Clear;
var
  idx: Integer;
  p: PMTRITEM;
  state: Boolean;
  mtr: TMtrDetail;
begin
  for idx := 1 to acg_ReqList.RowCount - 1 do begin
    p := PMTRITEM(acg_ReqList.Objects[ACG_REQLIST_OBJECT    , idx]);
    if (p <> Nil) then begin
      if (IsOk) then begin
        acg_ReqList.GetCheckBoxState(ACG_REQLIST_CHECKBOX, idx, state);
        if (state) then begin
          gemtcdit_s00(p^.ASSET_CLS, p^.MTR_CD, p^.MTR_SUBCD, @mtr);
          SendMessage(FhCallForm, WM_MTRSELECT, Integer(@mtr), 0);
        end;
      end;
      Dispose(p);
    end;
  end;

  IsOk := False;
  MtrCount := 0; SelCount := 0;
  bbtSelect.Enabled := SelCount > 0;

  acg_ReqList.Clear();
  acg_ReqList.RowCount := 2;
  acg_ReqList_header();
end;

procedure TGE8204S1.acg_ReqList_header;
begin
  acg_ReqList.Columns[ACG_REQLIST_CHECKBOX    ].Header := '선택';
  acg_ReqList.Columns[ACG_REQLIST_MTR_CD      ].Header := '물품코드';
  acg_ReqList.Columns[ACG_REQLIST_MTR_SUBCD   ].Header := 'SUB';

  if (spdEng.Down) then
    acg_ReqList.Columns[ACG_REQLIST_MTR_NM_KOR  ].Header := '물 품 명(영)' else
    acg_ReqList.Columns[ACG_REQLIST_MTR_NM_KOR  ].Header := '물 품 명';
  acg_ReqList.Columns[ACG_REQLIST_MTR_SZ        ].Header := '규  격';
  acg_ReqList.Columns[ACG_REQLIST_MTR_UNT       ].Header := '단  위';
  acg_ReqList.Columns[ACG_REQLIST_PRC           ].Header := '단  가';
end;

procedure TGE8204S1.acg_ReqList_init;
begin
  acg_ReqList.RowCount := 2;
  acg_ReqList.ColCount := ACG_REQLIST_COUNTS;

  acg_ReqList.FixedCols:= 1;
  acg_ReqList_Clear();

  with acg_ReqList.Columns[ACG_REQLIST_OBJECT] do begin
    Width := 10;
    ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_CHECKBOX] do begin
    Width := 35;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taCenter;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_ASSET_CLS] do begin
    Width := 0;
    ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_CD] do begin
    Width := 80;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taCenter;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_SUBCD] do begin
    Width := 0;
    ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_NM_KOR] do begin
    Width := 350;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_SZ] do begin
    Width := 120;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_UNT] do begin
    Width := 60;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_PRC] do begin
    Width := 60;
    HeaderAlignment := taCenter;
    Editor := edNumeric;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;



  //acg_mtrdetail.FloatFormat := '%.0n';
  acg_ReqList.Options := acg_ReqList.Options + [goRowSelect];
  //acg_ReqList.Navigation.AllowCtrlEnter := True;
  acg_ReqList.ActiveRowShow                       := True;
  acg_ReqList.Navigation.AdvanceOnEnter           := True;
  acg_ReqList.MouseActions.WheelAction            := waScroll;
end;

procedure TGE8204S1.ApplyMtr(const row: integer; const p: PMTRITEM);
begin
  acg_ReqList.Objects[ACG_REQLIST_OBJECT    , row] := TObject(p);
  acg_ReqList.AddCheckBox(ACG_REQLIST_CHECKBOX, row, false, false);
  acg_ReqList.Cells[ACG_REQLIST_ASSET_CLS   , row] := p^.ASSET_CLS;
  acg_ReqList.Cells[ACG_REQLIST_MTR_CD      , row] := p^.MTR_CD;
  acg_ReqList.Cells[ACG_REQLIST_MTR_SUBCD   , row] := p^.MTR_SUBCD;
  acg_ReqList.Cells[ACG_REQLIST_MTR_NM_KOR  , row] := p^.MTR_NM_KOR;
  //if (spdKor.Down) then
  //  acg_ReqList.Cells[ACG_REQLIST_MTR_NM_KOR  , row] := p^.MTR_NM_KOR else
  //  acg_ReqList.Cells[ACG_REQLIST_MTR_NM_KOR  , row] := p^.MTR_NM_ENG2;
  acg_ReqList.Cells[ACG_REQLIST_MTR_SZ      , row] := p^.SZ;
  acg_ReqList.Cells[ACG_REQLIST_MTR_UNT     , row] := p^.UNT + ' ';
end;

procedure TGE8204S1.cb_Acct_Clear;
var
  idx, nCnt: Integer;
  p: Pointer;
begin
  nCnt := cb_Acct.Items.Count - 1;
  for idx := 0 to nCnt do begin
    p := cb_Acct.Items.Objects[idx];
    if (p <> Nil) then begin
      Dispose(p);
    end;
  end;
  cb_Acct.Clear();
end;

procedure TGE8204S1.cb_AcctKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #08{VK_BACK}) then
    cb_Acct.ItemIndex := -1 else
  if (Key = #13    ) then begin
    Key := #00;
    Perform(WM_NEXTDLGCTL,0,0);
  end;
end;

procedure TGE8204S1.SetHCallForm(const Value: THandle);
begin
  FhCallForm            := Value;
  cb_MgtDeptnm.Enabled  := True;  
end;

procedure TGE8204S1.SetMgtDept(const Value: String);
var
  idx: Integer;
begin
  if (ed_MgtDept.Text <> Value) then begin
    cb_MgtDeptnm.ItemIndex := DEPTIndexOf(Value);
    cb_MgtDeptnmClick(cb_MgtDeptnm);
    if (ed_MgtDept.Text = '') then ed_MgtDept.Text := Value;
    if (Value <> '') then acg_ReqList_Clear();
  end;
  cb_MgtDeptnm.Enabled := Value = '';
end;

procedure TGE8204S1.acg_ReqListCheckBoxClick(Sender: TObject; ACol, ARow: Integer; State: Boolean);
begin
  if (State) then Inc(SelCount) else Dec(SelCount);
  bbtSelect.Enabled := SelCount > 0;
end;

end.

