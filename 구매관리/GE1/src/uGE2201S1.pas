unit uGE2201S1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls,
  ComCtrls
, uGE2201S1_01, RzButton, AdvObj;

type
  PReqItem = ^TReqItem;
  TReqItem = Record
    ASSET_CLS, MTR_CD, MTR_SUBCD, ACCT_CD, ACCT_NM: String;
    MTR_NM_KOR, SZ, UNT, CASE_UNT: String; CONQTY: Integer;
    LINE_NO
  , STOCK_QTY, REQ_QTY, AUTH_QTY: Integer;
    PRC, MONY: Integer;
    CONT_SDTE, CONT_EDTE, CONT_DTE: TDateTime;
    VENDOR_CD, VENDOR_NM: String;
  end;

  PGecdcmnt = ^TGecdcmnt;
  TGecdcmnt = Record
    CLS: Char;
    ACCT_CD, ACCT_NM, VENDOR_CD: String;
    CONT_SDTE, CONT_EDTE, CONT_DTE: TDateTime;
    MTR_NM_KOR: String;
    SEQNO, MTRCNT: Integer;
    BUDNO: String;
    MONY: Double;
  end;
  AGecdcmnt = Array of TGecdcmnt;

  TGE2201S1 = class(TForm)
    Panel1: TPanel;
    acg_ReqList: TAdvColumnGrid;
    Label13: TLabel;
    ed_MgtDept: TEdit;
    cb_MgtDeptnm: TComboBox;
    Panel2: TPanel;
    BitBtn8: TBitBtn;
    Bbt_Transmit: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label8: TLabel;
    dtp_ConDte: TDateTimePicker;
    Panel3: TPanel;
    BitBtnClear: TRzBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acg_ReqListEditCellDone(Sender: TObject; ACol, ARow: Integer);
    procedure acg_ReqListCellValidate(Sender: TObject; ACol, ARow: Integer; var Value: String; var Valid: Boolean);
    procedure acg_ReqListEditingDone(Sender: TObject);
    procedure acg_ReqListAutoDeleteRow(Sender: TObject; ARow: Integer);
    procedure acg_ReqListCanDeleteRow(Sender: TObject; ARow: Integer; var CanDelete: Boolean);
    procedure acg_ReqListCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure acg_ReqListKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BitBtn8Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure Bbt_TransmitClick(Sender: TObject);
    procedure BitBtnClearClick(Sender: TObject);

  private
    { Private declarations }
    GE2201S1_01: TGE2201S1_01;
    ConCnt: Integer;
    cdcmnts: AGecdcmnt;
    SENDDATE: TDateTime;


    function GetMtrInfo(const cls, mtrcd, subcd: String; var item: Pointer): Boolean;
    procedure ApplyReqMtr(const row: integer; const p: Pointer);
    function CheckDuplicate(const item: Pointer): Integer;

    procedure acg_ReqList_init();
    procedure acg_ReqList_Clear();
    procedure acg_ReqList_header();

  public
    tmp_no : String; //2016.02.01 추가
    { Public declarations }
  end;

var
  GE2201S1: TGE2201S1;

implementation

uses
  Math, StrUtils
, DateUtils
, DBT1, GeFunc
, uMtrType, uMtrSql
, DebugPrint, uLoggerConst, uLogger, uDM, GE2401B0, GE2203B0;

{$R *.dfm}

type
  PBudget = ^TBudget;
  TBudget = Record
    ACCT_CD, ACCT_NM: String;
    BASE, ADD, TRANS, ESTI: Integer;
    MtrCnt: Integer;
    BudMoney, MtrMoney: Double;
  end;

const
  ACG_REQLIST_OBJECT1           =  0;
  ACG_REQLIST_OBJECT2           =  1;
  ACG_REQLIST_ASSET_CLS         =  2;
  ACG_REQLIST_MTR_CD            =  3;
  ACG_REQLIST_MTR_SUBCD         =  4;
  ACG_REQLIST_ACCT_CD           =  5;
  ACG_REQLIST_MTR_NM_KOR        =  6;
  ACG_REQLIST_SZ                =  7;
  ACG_REQLIST_UNIT              =  8;

  ACG_REQLIST_SOMSTOCK          =  9;
  ACG_REQLIST_CURSTOCK          = 10;
  ACG_REQLIST_MONSTOCK          = 11;

  ACG_REQLIST_REQQTY            = 12;
  ACG_REQLIST_PRC               = 13;
  ACG_REQLIST_MONEY             = 14;

  ACG_REQLIST_VENDOR            = 15;
  ACG_REQLIST_SENDDATE          = 16;

  ACG_REQLIST_OBJCONT           = 17;

{ TGE2201S1 }

procedure TGE2201S1.FormCreate(Sender: TObject);
var
  cur: TDateTime;
  year: Word;
  idx: Integer;
begin
  ConCnt    := 0;
  cur       := GetCurrentDateTime();
  //cur       := EncodeDate(2011, 8, 1);
  year := YearOf(cur);
  dtp_ConDte.DateTime := Trunc(cur);
  SENDDATE := cur + 7;
  for idx := Low(MgtDepts) to High(MgtDepts) do begin
    cb_MgtDeptnm.AddItem(MgtDepts[idx].name, TObject(@MgtDepts[idx]));
  end;

  if s_DeptCd <> '' then begin
    ed_MgtDept.Text         := s_DeptCd;
    //ed_Dept.Text            := s_DeptCd;
    idx                     := DEPTIndexOf(s_DeptCd);
    cb_MgtDeptnm.ItemIndex  := idx;
    //cb_MgtDeptnmClick(cb_MgtDeptnm);
    if (idx < 0) then begin
      cb_MgtDeptnm.Text     := GetDeptNm(s_DeptCd);
    end;
  end;
  GE2201S1_01 := TGE2201S1_01.Create(self);
  acg_ReqList_init();
  BitBtnClear.Click();
end;

procedure TGE2201S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  BitBtnClear.Click();
  if (GE2201S1_01 <> Nil) then begin
    GE2201S1_01.Destroy;
    GE2201S1_01 := Nil;
  end;
  Action := caFree;
  GE2201S1 := Nil;
end;

procedure TGE2201S1.acg_ReqList_Clear;
var
  idx: Integer;
  p: Pointer;
begin
  for idx := 1 to acg_ReqList.RowCount - 1 do begin
    p := Pointer(acg_ReqList.Objects[ACG_REQLIST_OBJECT1   , idx]);
    acg_ReqList.Objects[ACG_REQLIST_OBJECT1   , idx] := Nil;
    if (p <> Nil) then Dispose(p) else
    begin
      p := Pointer(acg_ReqList.Objects[ACG_REQLIST_OBJECT2   , idx]);
      if (p <> Nil) then Dispose(p);
    end;
  end;

  acg_ReqList.Clear();
  acg_ReqList.RowCount  := 2;
  acg_ReqList_header();
end;

procedure TGE2201S1.acg_ReqList_header;
begin
  acg_ReqList.Columns[ACG_REQLIST_MTR_CD      ].Header := '물품코드';
  acg_ReqList.Columns[ACG_REQLIST_MTR_SUBCD   ].Header := '물품 부코드';
  acg_ReqList.Columns[ACG_REQLIST_ACCT_CD     ].Header := '계정코드';

  acg_ReqList.Columns[ACG_REQLIST_MTR_NM_KOR  ].Header := '물 품 명               ';
  acg_ReqList.Columns[ACG_REQLIST_SZ          ].Header := '규    격';
  acg_ReqList.Columns[ACG_REQLIST_UNIT        ].Header := '단    위';

  acg_ReqList.Columns[ACG_REQLIST_SOMSTOCK    ].Header := '적  정';
  acg_ReqList.Columns[ACG_REQLIST_CURSTOCK    ].Header := '재  고';
  acg_ReqList.Columns[ACG_REQLIST_MONSTOCK    ].Header := '월평균';

  acg_ReqList.Columns[ACG_REQLIST_REQQTY      ].Header := '수  량';
  acg_ReqList.Columns[ACG_REQLIST_PRC         ].Header := '단    가';
  acg_ReqList.Columns[ACG_REQLIST_MONEY       ].Header := '금    액';

  acg_ReqList.Columns[ACG_REQLIST_VENDOR      ].Header := '거 래 처';
  acg_ReqList.Columns[ACG_REQLIST_SENDDATE    ].Header := '납품일자';

  //acg_ReqList.Columns[ACG_REQLIST_MAYBPRC     ].Header := '추정단가';
  //acg_ReqList.Columns[ACG_REQLIST_MONY        ].Header := '합 계';
end;

procedure TGE2201S1.acg_ReqList_init;
begin
  acg_ReqList.RowCount  := 2;
  acg_ReqList.ColCount  := 18;
  acg_ReqList.FixedCols := 1;
  acg_ReqList_Clear();

  with acg_ReqList.Columns[ACG_REQLIST_OBJECT1] do begin
    Width := 10; ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_OBJECT2] do begin
    Width := 0; ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_OBJCONT] do begin
    Width := 0; ReadOnly := True;
  end;

  with acg_ReqList.Columns[ACG_REQLIST_ASSET_CLS] do begin
    Width := 0; ReadOnly  := True;
    ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_CD] do begin
    Width := 65; EditLength := 7;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taCenter;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_SUBCD] do begin
    Width := 0; ReadOnly  := True;
    ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_ACCT_CD] do begin
    Width := 0; ReadOnly  := True;
    ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MTR_NM_KOR] do begin
    Width := 250;// ReadOnly  := True;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_SZ] do begin
    Width := 120; ReadOnly  := True;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_UNIT] do begin
    Width := 80; ReadOnly  := True;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taCenter;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;

  with acg_ReqList.Columns[ACG_REQLIST_SOMSTOCK] do begin
    Width := 50; ReadOnly  := True;
    Editor := edNumeric;
    FloatFormat := '%.0n  ';
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_CURSTOCK] do begin
    Width := 50; ReadOnly  := True;
    Editor := edNumeric;
    FloatFormat := '%.0n  ';
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MONSTOCK] do begin
    Width := 50; ReadOnly  := True;
    Editor := edNumeric;
    FloatFormat := '%.0n  ';
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;

  with acg_ReqList.Columns[ACG_REQLIST_REQQTY] do begin
    Width := 60;
    Editor := edNumeric;
    FloatFormat := '%.0n  ';
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_PRC] do begin
    Width := 80;
    Editor := edNumeric;
    FloatFormat := '%.0n  ';
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MONEY] do begin
    Width := 100;
    //Editor := edNumeric;
    //FloatFormat := '%.0n  ';
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;

  with acg_ReqList.Columns[ACG_REQLIST_VENDOR] do begin
    Width     := 100;
    ReadOnly  := True;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;

  with acg_ReqList.Columns[ACG_REQLIST_SENDDATE] do begin
    Width := 80;      ReadOnly  := True; //2019.01.17추가
    Editor := edDateEdit;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    //Alignment := taRightJustify;
    with Font do begin Name := '굴림'; Height := -11; Size := 8; Style := []; end;
  end;


  acg_ReqList.FloatFormat := '%.0n';
  //acg_ReqList.Options := acg_ReqList.Options + [goRowSelect];
  //acg_mtrdetail.Navigation.AllowCtrlEnter := True;
  acg_ReqList.ScrollBarAlways                     := saNone;
  acg_ReqList.ActiveRowShow                       := True;
  acg_ReqList.Navigation.AdvanceOnEnter           := True;
  acg_ReqList.Navigation.AllowDeleteRow           := True;
  acg_ReqList.MouseActions.WheelAction            := waScroll;
end;

function TGE2201S1.GetMtrInfo(const cls, mtrcd, subcd: String; var item: Pointer): Boolean;
var
  mtr: TMtrDetail;
  p: PReqItem;
begin
  //p := PReqItem(item);
  Result := gemtcdit_s00(cls, mtrcd, subcd, @mtr) = 1;
  if (Result) then begin
    Result := ed_MgtDept.Text = mtr.ITEM.MGT_DEPT;
    if (Result) then begin
      // 거래처 및 단가 계약 여부 조회.
      // 또는 최근 계약 단가 조회.
      New(p);
      p^.ASSET_CLS    := mtr.ITEM.ASSET_CLS;
      p^.MTR_CD       := mtr.ITEM.MTR_CD;
      p^.MTR_SUBCD    := mtr.ITEM.MTR_SUBCD;
      p^.MTR_NM_KOR   := mtr.ITEM.MTR_NM_KOR;

      p^.ACCT_CD      := mtr.ITEM.ACCT_CD;
      p^.ACCT_NM      := mtr.ACCT_NM;

      p^.SZ           := mtr.ITEM.SZ;
      p^.UNT          := mtr.ITEM.UNT;

      p^.CASE_UNT     := mtr.CASE_UNT;
      p^.CONQTY       := mtr.CONV_QTY;

      p^.VENDOR_CD    := '';
      p^.VENDOR_NM    := '';
      p^.CONT_SDTE    := 0;
      p^.CONT_EDTE    := 0;
      p^.CONT_DTE     := 0;
      if (mtr.PRC_CONT_YN = 'Y') and
         (dtp_ConDte.DateTime + 1 > mtr.LST_CONT_DTE) and
         (dtp_ConDte.DateTime < mtr.LAST_CONT_EDTE + 1) then begin
        p^.VENDOR_NM   := gevndift_s00(mtr.VENDOR_CD);
        if (p^.VENDOR_NM <> '') then begin
          p^.CONT_SDTE    := mtr.LST_CONT_DTE;
          p^.CONT_EDTE    := mtr.LAST_CONT_EDTE;
          p^.VENDOR_CD    := mtr.VENDOR_CD;
        end;
      end;
      p^.PRC          := Trunc(mtr.LST_PRC);
    end;
  end;
  item := p;
end;

procedure TGE2201S1.ApplyReqMtr(const row: integer; const p: Pointer);
begin
  dtp_ConDte.Enabled := False;
  BitBtn8.Enabled    := True;
  acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , row] := TObject(p);
  acg_ReqList.Cells[ACG_REQLIST_ASSET_CLS       , row] := PReqItem(p)^.ASSET_CLS;
  acg_ReqList.Cells[ACG_REQLIST_MTR_CD          , row] := PReqItem(p)^.MTR_CD;
  acg_ReqList.Cells[ACG_REQLIST_MTR_SUBCD       , row] := PReqItem(p)^.MTR_SUBCD;
  acg_ReqList.Cells[ACG_REQLIST_MTR_NM_KOR      , row] := PReqItem(p)^.MTR_NM_KOR;

  acg_ReqList.Cells[ACG_REQLIST_SZ              , row] := PReqItem(p)^.SZ + '  ';
  acg_ReqList.Cells[ACG_REQLIST_UNIT            , row] := PReqItem(p)^.UNT;

  acg_ReqList.Ints[ACG_REQLIST_REQQTY           , row] := PReqItem(p)^.REQ_QTY;
  acg_ReqList.Ints[ACG_REQLIST_PRC              , row] := PReqItem(p)^.PRC;
  acg_ReqList.Cells[ACG_REQLIST_MONEY           , row] := FormatFloat('#,##0 ', PReqItem(p)^.MONY);

  if (PReqItem(p)^.VENDOR_CD = '') then
    acg_ReqList.Cells[ACG_REQLIST_VENDOR          , row] := '일반' else
    acg_ReqList.Cells[ACG_REQLIST_VENDOR          , row] := PReqItem(p)^.VENDOR_NM;
  if (PReqItem(p)^.VENDOR_CD <> '') then
    acg_ReqList.Dates[ACG_REQLIST_SENDDATE        , row] := PReqItem(p)^.CONT_DTE;
end;

function TGE2201S1.CheckDuplicate(const item: Pointer): Integer;
var
  idx: Integer;
  p: PReqItem;
begin
  Result := 0;
  for idx := 1 to acg_ReqList.RowCount - 1 do begin
    p := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1   , idx]);
    if (p <> Nil)                                 AND
       (PReqItem(item)^.ASSET_CLS = p^.ASSET_CLS) AND
       (PReqItem(item)^.MTR_CD    = p^.MTR_CD)    AND
       (PReqItem(item)^.MTR_SUBCD = p^.MTR_SUBCD) then begin
      Result := idx;
      Break;
    end;
    //acg_ReqList.Objects[ACG_REQLIST_OBJECT1   , idx] := Nil;
    //if (p <> Nil) then Dispose(p);
  end;
end;

procedure TGE2201S1.acg_ReqListEditCellDone(Sender: TObject; ACol, ARow: Integer);
var
  pBud: PBudget;
  pitem: PReqItem;
  MtrCnt, Money, BudRow: Integer;
  budmon: Double;
  i, row: Integer;
begin
  BudRow  := 0; pBud := Nil;
  pitem   := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , ARow]);
  pBud    := PBudget( acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , ARow]);
  LogWrite(TraceValue, 'TGE2201S1'
                     , 'acg_ReqListEditCellDone  == START =='
                     + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
                     + '         RowCount = ' + IntToStr(acg_ReqList.RowCount)
  );

  if (pitem = Nil) then begin
    LogWrite(TraceValue, 'TGE2201S1'
                       , 'acg_ReqListEditCellDone  == EXIT =='
                       + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
                       + '         RowCount = ' + IntToStr(acg_ReqList.RowCount)
    );
    Exit;
  end;
  LogWrite(TraceValue, 'TGE2201S1'
                     , 'acg_ReqListEditCellDone'
                     + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
                     + '         MTRCD = ' + pitem^.MTR_CD + '         품명 : ' + pitem^.MTR_NM_KOR
  );

  if (pitem  <> Nil) then begin
    for i := 1 to acg_ReqList.RowCount - 2 do begin
      if (Pointer(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, i]) <> Nil) then Continue;
      if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i])^.ACCT_CD = pItem^.ACCT_CD) then begin
        pBud    := PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i]);
        BudRow  := i;
        break;
      end;
    end;
  end;

  if (ACol = ACG_REQLIST_MTR_CD) then begin
    if (pitem  <> Nil) then begin
      LogWrite(TraceValue, 'TGE2201S1'
                         , 'acg_ReqListEditCellDone'
                         + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
                         + '         RowCount = ' + IntToStr(acg_ReqList.RowCount)
                         + '         품명 : ' + pitem^.MTR_NM_KOR
      );


      if (pBud = Nil) then begin
        New(pBud); pBud^.ACCT_CD := pItem^.ACCT_CD; pBud^.ACCT_NM := pItem^.ACCT_NM;
        acg_ReqList.Objects[ACG_REQLIST_OBJECT2,   ARow]    := TObject(pBud);

        acg_ReqList.InsertRows(ARow, 1);
        BudRow                                              := ARow; Inc(ARow);
        acg_ReqList.Objects[ACG_REQLIST_OBJECT1, BudRow]    := Nil;
        acg_ReqList.Objects[ACG_REQLIST_OBJECT2, BudRow]    := TObject(pBud);

        acg_ReqList.Alignments[ACG_REQLIST_MTR_CD, BudRow]  := taLeftJustify;
        acg_ReqList.RowColor[BudRow]                        := clScrollBar;
        acg_ReqList.MergeCells(ACG_REQLIST_MTR_CD, BudRow, acg_ReqList.ColCount, 1);
      end else
      if (BudRow > 0) then begin
        acg_ReqList.Objects[ACG_REQLIST_OBJECT2, ARow  ]    := TObject(pBud);
        for i := BudRow + 1 to acg_ReqList.RowCount - 2 do begin
          if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i]) <> pBud) then begin
            LogWrite(TraceValue, 'TGE2201S1'
                               , 'acg_ReqListEditCellDone  MoveRow'
                               + '         ' + IntToStr(ARow) + ' ==> ' + IntToStr(i)
                               + '         REQQTY = ' + IntToStr(acg_ReqList.Ints[ACG_REQLIST_REQQTY           , ARow])
            );
            acg_ReqList.MoveRow(ARow, i);
            LogWrite(TraceValue, 'TGE2201S1'
                               , 'acg_ReqListEditCellDone  MoveRow'
                               + '         ' + IntToStr(ARow) + ' ==> ' + IntToStr(i)
                               + '         REQQTY = ' + IntToStr(acg_ReqList.Ints[ACG_REQLIST_REQQTY           , ARow])
            );
            ARow := i;
            Break;
          end;
        end;
      end;
      // 예산 배정잔액 조회.
      pBud^.BudMoney := 0;
      if (GetBudReminidedMoney(ed_MgtDept.Text, pBud^.ACCT_CD, trunc(dtp_ConDte.Date), budmon)) then begin
        pBud^.BudMoney := budmon;
      end;
      if (acg_ReqList.Row <> ARow) then begin
        acg_ReqList.Row := ARow;
      end;
    end;
  end else
  if (ACol = ACG_REQLIST_SENDDATE) then begin
    pitem^.CONT_DTE := acg_ReqList.Dates[ACG_REQLIST_SENDDATE, ARow];
    SENDDATE := pitem^.CONT_DTE;
  end else
  if (ACol = ACG_REQLIST_REQQTY) or (ACol = ACG_REQLIST_PRC) then begin
    LogWrite(TraceValue, 'TGE2201S1'
                       , 'acg_ReqListEditCellDone'
                       + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']' + CRLF
                       + '         MTRCD = ' + pitem^.MTR_CD + '         품명 : ' + pitem^.MTR_NM_KOR + CRLF
                       + '         수량 = ' + FormatFloat('#,##0  ', pitem^.REQ_QTY) + '  단가 = ' + FormatFloat('#,##0  ', pitem^.PRC) + '  금액 = ' + FormatFloat('#,##0  ', pitem^.MONY)
    );
    pitem^.REQ_QTY  := acg_ReqList.Ints[ACG_REQLIST_REQQTY           , ARow];
    pitem^.PRC      := acg_ReqList.Ints[ACG_REQLIST_PRC              , ARow];
    pitem^.MONY     := pitem^.REQ_QTY * pitem^.PRC;
    LogWrite(TraceValue, 'TGE2201S1'
                       , 'acg_ReqListEditCellDone'
                       + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']' + CRLF
                       + '         MTRCD = ' + pitem^.MTR_CD + '         품명 : ' + pitem^.MTR_NM_KOR + CRLF
                       + '         수량 = ' + FormatFloat('#,##0  ', pitem^.REQ_QTY) + '  단가 = ' + FormatFloat('#,##0  ', pitem^.PRC) + '  금액 = ' + FormatFloat('#,##0  ', pitem^.MONY)
    );
    acg_ReqList.Cells[ACG_REQLIST_MONEY, ARow] := FormatFloat('#,##0  ', pitem^.MONY);
  end;
  if (pitem <> Nil) and (pitem^.MONY = 0) then
    acg_ReqList.RowFontColor[ARow] := clRed else
    acg_ReqList.RowFontColor[ARow] := clBlack;

  if (pBud <> Nil) AND (BudRow > 0) then begin
    MtrCnt := 0; Money := 0;
    for i := BudRow + 1 to acg_ReqList.RowCount - 2 do begin
      if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i]) <> pBud) then Break;
      pitem := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , i]);
      if (pitem = Nil) then Continue;
      Inc(MtrCnt);
      Money := Money + pitem^.MONY;
    end;
    // 예산 배정 잔액을 확인하고 검토한다.
    if ((pBud^.BudMoney - Money) < 0) then
      acg_ReqList.RowFontColor[BudRow] := clRed else
      acg_ReqList.RowFontColor[BudRow] := clBlack;
    acg_ReqList.Cells[ACG_REQLIST_MTR_CD, BudRow]   :=
                            '      예산 : [' + pBud^.ACCT_CD + ', ' + pBud^.ACCT_NM + ']'
                          + '  배정잔액 : ' + FormatFloat('#,##0', pBud^.BudMoney)
                          + '      건수 : '
                          + FormatFloat('#,##0', MtrCnt) + ', 금액 : ' + FormatFloat('#,##0', Money);
    pBud^.MtrMoney := Money;
  end;
  //if (pBud = Nil) and (pitem  <> Nil) and (ACol = ACG_REQLIST_MTR_CD) then begin
  //  acg_ReqList.InsertRows(ARow, 1);
  //  acg_ReqList.Alignments[ACG_REQLIST_MTR_CD, ARow] := taLeftJustify;
  //  acg_ReqList.Cells[ACG_REQLIST_MTR_CD, ARow]   := '      예산배정 : [' + pitem^.ACCT_CD + ', ' + pitem^.ACCT_NM + ']';
  //  acg_ReqList.RowColor[Arow]                    := clScrollBar;
  //  acg_ReqList.MergeCells(ACG_REQLIST_MTR_CD, ARow, acg_ReqList.ColCount, 1);
  //  //acg_ReqList.RepaintCell(ACG_REQLIST_ASSET_CLS, ARow);
  //  acg_ReqList.Row := ARow + 1;
  //end;
end;

procedure TGE2201S1.acg_ReqListCellValidate(Sender: TObject; ACol, ARow: Integer; var Value: String; var Valid: Boolean);
var
  row: Integer;
  pitem: PReqItem;
  mrs: TModalResult;
  mtr: PCONTITEM;
begin
  Valid := False;
  pitem := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , ARow]);
  LogWrite(TraceValue, 'TGE2201S1'
                     , 'acg_ReqListCellValidate  == START =='
                     + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
  );

  if (pitem  = nil) and (ACol = ACG_REQLIST_MTR_CD) then begin
    Value := Trim(Value);
    if (Value = '') then begin
    end else
    if (Length(Value) <= 7) then begin
      Valid := GetMtrInfo('1', Value, '01', Pointer(pitem));
      if (Valid) then Valid := pitem <> nil;
      if (Valid) then begin
        pitem^.LINE_NO    := 0;
        pitem^.REQ_QTY    := 0;
        pitem^.MONY       := pitem^.REQ_QTY * pitem^.PRC;
        row := CheckDuplicate(pitem);
        //Valid := row = 0;
        if (row = 0) then begin
          LogWrite(TraceValue, 'TGE2201S1'
                             , 'acg_ReqListCellValidate'
                             + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']' + CRLF
                             + '         MTRCD = ' + pitem^.MTR_CD + '         품명 : ' + pitem^.MTR_NM_KOR
          );
          mrs := 0;
          //if (pitem^.VENDOR_CD <> '') then // 계약 정보를 조회한다.
          mrs := GE2201S1_01.SearchContract(pitem, dtp_ConDte.DateTime); // else 최근 계약 단가 조회.
          if (mrs >= 1) then begin
            //if (mrs > 1) then begin
            //  mrs := GE2201S1_01.ShowModal();
            //  LogWrite(TraceValue, 'TGE2201S1'
            //                     , 'acg_ReqListCellValidate'
            //                     + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']  ShowModal'
            //  );
            //end;
            mtr := GE2201S1_01.Active;
            if (mtr <> Nil) then begin
              pitem^.CONT_SDTE := mtr^.CONT_SDTE;
              pitem^.CONT_EDTE := mtr^.CONT_EDTE;
              pitem^.VENDOR_CD := mtr^.VENDOR_CD;
              pitem^.VENDOR_NM := mtr^.VENDOR_NM;
              pitem^.PRC       := trunc(mtr^.PRC);
            end else
            if (mtr = Nil) then Valid := False;
          end;
          if (Valid) then begin
            if (pitem^.PRC = 0) then begin
              pitem^.VENDOR_CD := '';
              pitem^.VENDOR_NM := '';
            end;
            if (pitem^.VENDOR_CD <> '') then pitem^.CONT_DTE := SENDDATE;//dtp_ConDte.Date + 10;
            ApplyReqMtr(ARow, pitem);
            row := acg_ReqList.RowCount;
            acg_ReqList.InsertRows(row, 1);
            acg_ReqList.EditMode := False;
            //acg_ReqList.Col := ACG_REQLIST_REQQTY;
          end;
        end
        else begin // 중복자료 있음.
          acg_ReqList.Row := row;
          acg_ReqList.Col := ACG_REQLIST_REQQTY;
          Value := '';
          Dispose(pitem);
        end;
      end;
    end;
  end else
  if (pitem <> nil) then begin
    if (ACol = ACG_REQLIST_SENDDATE) then begin
      if (dtp_ConDte.Date + 7 > acg_ReqList.Dates[ACG_REQLIST_SENDDATE, ARow]) then begin
        ShowMessage('발주일 7일 이후로 납기일을 설정 할 수 있습니다!!');
      end else begin
        Valid := True;
      end;
    end else
    if (ACol = ACG_REQLIST_REQQTY) or
      ((ACol = ACG_REQLIST_PRC)) then begin
      pitem^.REQ_QTY    := acg_ReqList.Ints[ACG_REQLIST_REQQTY , ARow];
      pitem^.PRC        := acg_ReqList.Ints[ACG_REQLIST_PRC    , ARow];
      pitem^.MONY       := pitem^.REQ_QTY * pitem^.PRC;
      acg_ReqList.Cells[ACG_REQLIST_MONEY           , ARow] := FormatFloat('#,##0 ', pitem^.MONY);
      Valid := True;
    end;
  end;
  LogWrite(TraceValue, 'TGE2201S1'
                     , 'acg_ReqListCellValidate  == END   =='
                     + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
  );
end;

procedure TGE2201S1.acg_ReqListEditingDone(Sender: TObject);
var
  p: PReqItem;
  Money: Integer;
begin
  LogWrite(TraceValue, 'TGE2201S1'
                     , 'acg_ReqListEditingDone  == START =='
                     //+ '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
  );
  //acg_ReqList.InsertRows(ARow, 1);
  //acg_ReqList.MergeCells(ACG_REQLIST_ASSET_CLS, ARow, 10, 1);
  //acg_ReqList.Alignments[ACG_REQLIST_ASSET_CLS, ARow] := taLeftJustify;
  //acg_ReqList.Cells[ACG_REQLIST_ASSET_CLS, ARow] := '예산배정222 : ';
end;

procedure TGE2201S1.acg_ReqListAutoDeleteRow(Sender: TObject; ARow: Integer);
var
  pBud: PBudget;

  i, row: Integer;
begin
  pBud    := PBudget (acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , ARow - 1]);

  for i := ARow - 1 DownTo 1 do begin
    if (PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, i]) = Nil) then begin
      if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i]) = pBud) then begin
        row := i;
      end;
      Break;
    end;
  end;

  if (pBud <> Nil) and (pBud^.MtrCnt = 0) then begin
    acg_ReqList.Objects[ACG_REQLIST_OBJECT2, row] := Nil;
    acg_ReqList.RemoveRowsEx(row, 1);
    Dispose(pBud);

    if (acg_ReqList.RowCount = 2) then begin
      dtp_ConDte.Enabled := True;
    end;
  end else begin
    // 예산 배정 잔액을 확인하고 검토한다.
    //if (pBud^.BudMoney - Money > 0) then
    //  acg_ReqList.RowFontColor[row] := clRed else
    //  acg_ReqList.RowFontColor[row] := clBlack;
    //acg_ReqList.Cells[ACG_REQLIST_MTR_CD, row]   :=
    //                        '      예산 : [' + pBud^.ACCT_CD + ', ' + pBud^.ACCT_NM + ']'
    //                      + '  배정잔액 : ' + FormatFloat('#,##0', pBud^.BudMoney)
    //                      + '      건수 : '
    //                      + FormatFloat('#,##0', MtrCnt) + ', 금액 : ' + FormatFloat('#,##0', Money);
  end;
end;

procedure TGE2201S1.acg_ReqListCanDeleteRow(Sender: TObject; ARow: Integer; var CanDelete: Boolean);
var
  pBud: PBudget;
  pitem: PReqItem;

  i, row: Integer;
begin
  if (Not CanDelete) then Exit;

  row       := 0;
  CanDelete := False;

  pBud    := PBudget (acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , ARow]);
  pitem   := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , ARow]);
  if (pitem = Nil) then Exit;

  for i := ARow DownTo 1 do begin
    if (PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, i]) = Nil) then begin
      if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i]) = pBud) then begin
        row := i;
      end;
      Break;
    end;
  end;
  if (row > 0) then begin
    pBud^.MtrCnt := 0; pBud^.MtrMoney := 0;
    for i := row + 1 to acg_ReqList.RowCount - 2 do begin
      if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i]) <> pBud) then Break;
      pitem   := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, i]);
      if (pitem = PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, ARow])) then Continue;
      Inc(pBud^.MtrCnt);
      pBud^.MtrMoney := pBud^.MtrMoney + pitem^.MONY;
    end;

    if (pBud^.MtrCnt = 0) then begin
      //acg_ReqList.Objects[ACG_REQLIST_OBJECT2, row] := Nil;
      //acg_ReqList.RemoveRowsEx(row, 1);
      //Dispose(pBud);
    end else begin
    end;

    pitem := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, ARow]);
    acg_ReqList.Objects[ACG_REQLIST_OBJECT1, ARow] := Nil;
    //acg_ReqList.Objects[ACG_REQLIST_OBJECT2, ARow] := Nil;
    Dispose(pitem);
    CanDelete := True;
  end;
end;

procedure TGE2201S1.acg_ReqListCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
var
  row: Integer;
  pitem: PReqItem;
begin
  LogWrite(TraceValue, 'TGE2201S1'
                     , 'acg_ReqListCanEditCell  == START =='
                     + '         [' + IntToStr(ARow) + ', ' + IntToStr(ACol) + ']'
  );

  if (Not CanEdit) then Exit;
  CanEdit := False;
  if (acg_ReqList.Objects[ACG_REQLIST_OBJCONT, ARow] = Nil) then begin
    pitem   := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , ARow]);
    if (pitem = Nil) and (Pointer(acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , ARow]) = Nil) and
       (ACG_REQLIST_MTR_CD = ACol) and (acg_ReqList.RowCount - 1 = ARow) then
      CanEdit  := True else
    if (pitem <> Nil) then begin
      if (ACol = ACG_REQLIST_REQQTY  )                              then CanEdit := True else
      if (pitem^.VENDOR_CD <> '') and (ACol = ACG_REQLIST_SENDDATE) then CanEdit := True else
      if (pitem^.VENDOR_CD =  '') and (ACol = ACG_REQLIST_PRC     ) then CanEdit := True;
    end;
  end;
  if (CanEdit) then begin
    // 2011.10.20
    // 어떤 이유인지 모르겠지만 Row Move 하면서 값이 초기화된다.
    if (pitem <> Nil) and (ACol = ACG_REQLIST_REQQTY) then
      acg_ReqList.Ints[ACG_REQLIST_REQQTY           , ARow] := pitem^.REQ_QTY;
  end;
end;

procedure TGE2201S1.acg_ReqListKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_INSERT) then begin
    acg_ReqList.Row := acg_ReqList.RowCount - 1;
    acg_ReqList.Col := ACG_REQLIST_MTR_CD;
  end;
end;

procedure TGE2201S1.BitBtn8Click(Sender: TObject);
const
  query_iR0 =  // 계약/납품지시 명세 테이블 등록
      'INSERT INTO GECDCMNT'
    + '    (CONT_SEND_CD, DEPT_CD, YR, SEQ'
    + '   , CONT_DTE, VENDOR_CD, CONT_SDTE, CONT_EDTE'
    + '   , OCC_CD, CONT_CLS'
    + '   , CONT_MONY, MTR_CNT'
    + '   , ID, USER_DATE, HOSPI, BUD_SEQNO, COMMENTS)'
    + ' VALUES(:CLS, :DEPT_CD, :YR, :SEQ'
    + '      , :DTE, :VENDOR_CD, :DTE, :CONT_EDTE'
    + '      , :OCC_CD, :CONT_CLS'
    + '      , Convert(Numeric(16, 2), :MONY), Convert(Numeric(4), :CNT)'
    + '      , :ID, Convert(Varchar(10), GetDate(), 102), :HOSPI, :BUD_SEQNO, NULL)';

  //query_uR0 =
  //    'UPDATE GECDCMNT'
  //  + '   SET BUD_AGRE_YN = :BUD_YN'
  //  + '     , BUD_AGRE_NO = :BUD_NO'
  //  + '  WHERE CONT_SEND_CD = :CLS AND DEPT_CD = :DEPT_CD AND YR = :YR AND SEQ = :SEQ';


  query_iK0 =
      'INSERT INTO GEBRCMST'
    + '    (BUY_CLS, DEPT_CD, YR, SEQ'
    + '   , DTE, BUY_REQ_RSN, BUY_NO'
    + '   , BUD_AGRE_YN, BUD_AGRE_NO, REG_CD, BUY_REQ_CLS, EZ_SEND'
    + '   , TOT_MONY, MTR_CNT'
    + '   , ID, USER_DATE, HOSPI, BUD_SEQNO)'
    + ' VALUES(:CLS, :DEPT_CD, :YR, :SEQ'
    + '      , :DTE, NULL, NULL'
    + '      , NULL, NULL, ''2'', ''1'', ''N'''
    + '      , Convert(Numeric(16, 2), :MONY), Convert(Numeric(4), :CNT)'
    + '      , :ID, Convert(Varchar(10), GetDate(), 102), :HOSPI, :BUD_SEQNO)';

  //query_i10 =
  //    'INSERT INTO GECDDETT'                                                              + CRLF
  //  + '    (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO'                                      + CRLF
  //  + '   , ASSET_CLS, MTR_CD, MTR_SUBCD'                                                 + CRLF
  //  + '   , CASE_UNT, CONV_QTY, ACCT_CD'                                                  + CRLF
  //  + '   , CONT_POINT_QTY, PRC, MONY, MAKER_CD)'                                         + CRLF
  //  + ' VALUES(:CLS, :DEPT_CD, :YR, :SEQ, :LINE_NO'                              + CRLF
  //  + '      , :ASSET_CLS, :MTR_CD, :MTR_SUBCD'                                           + CRLF
  //  + '      , :CASE_UNT, :CONV_QTY, :ACCT_CD'                                            + CRLF
  //  + '      , Convert(numeric(12,2), :QTY), Convert(numeric(17,2), :PRC)'
  //  + '      , Convert(numeric(16,2), :MONY), rTrim(:MAKER_CD))';

  query_iR1 = // 계약/납품지시 명세 테이블 등록
      'INSERT INTO GECDDETT'                                                              + CRLF
    + '    (CONT_SEND_CD, DEPT_CD, YR, SEQ, LINE_NO'                                      + CRLF
    + '   , ASSET_CLS, MTR_CD, MTR_SUBCD'                                                 + CRLF
    + '   , CASE_UNT, CONV_QTY, ACCT_CD'                                                  + CRLF
    + '   , CONT_POINT_QTY, PRC, MONY, MAKER_CD)'                                         + CRLF
    + ' VALUES(:CLS, :DEPT_CD, :YR, :SEQ, :LINE_NO'                              + CRLF
    + '      , :ASSET_CLS, :MTR_CD, :MTR_SUBCD'                                           + CRLF
    + '      , :CASE_UNT, :CONV_QTY, :ACCT_CD'                                            + CRLF
    + '      , Convert(numeric(12,2), :QTY), Convert(numeric(17,2), :PRC)'
    + '      , Convert(numeric(16,2), :MONY), rTrim(:MAKER_CD))';

  query_iK1 =
      'INSERT INTO GEBRDEST'                                                              + CRLF
    + '    (BUY_CLS, DEPT_CD, YR, SEQ, LINE_NO'                                           + CRLF
    + '   , ASSET_CLS, MTR_CD, MTR_SUBCD'                                                 + CRLF
    + '   , CASE_UNT, CONV_QTY, ACCT_CD'                                                  + CRLF
    + '   , REQ_QTY, AUTH_QTY, MAYB_PRC, MONY, FXASSET_MGTNO, REQ_DTE)'                   + CRLF
    + ' VALUES(:CLS, :DEPT_CD, :YR, :SEQ, :LINE_NO'                                       + CRLF
    + '      , :ASSET_CLS, :MTR_CD, :MTR_SUBCD'                                           + CRLF
    + '      , :CASE_UNT, :CONV_QTY, :ACCT_CD'                                            + CRLF
    + '      , Convert(float, :QTY), Convert(float, :QTY), Convert(float, :PRC)'          + CRLF
    + '      , Convert(float, :MONY), NULL, :REQ_DTE)';

var
  cls, dept, yr, hospi: String;
  pBud: PBudget;
  pitem1, pitem2: PReqItem;
  pcnt1, pcnt2: PGecdcmnt;
  budmon: Double;
  
  i, j, MtrCnt, row: Integer;
  IsValided: Boolean;
  ErrMsg: String;
begin
  row := acg_ReqList.RowCount - 1;
  i := 1; ConCnt := 0;
  dept := ed_MgtDept.Text;
  yr   := FormatDateTime('YYYY', dtp_ConDte.DateTime);
  IsValided := True; ErrMsg := '';
  while i <= row do begin
    MtrCnt  := 1;
    pBud    := PBudget (acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , i]);
    pitem1  := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , i]);
    if (pBud = Nil) and (pitem1 = Nil) then Break;

    if (IsValided) and (pitem1 = Nil) and (pBud <> Nil) then begin
      pBud^.BudMoney := 0;
      if (GetBudReminidedMoney(dept, pBud^.ACCT_CD, trunc(dtp_ConDte.Date), budmon)) then begin
        pBud^.BudMoney := budmon;
      end;
      LogWrite(TraceValue, 'TGE2201S1'
                         , '저장'
                         + '        예산 배정 : [' + pBud^.ACCT_CD + ', ' + pBud^.ACCT_NM + ']'
                         + '  배정잔액 : ' + FormatFloat('#,##0', pBud^.BudMoney)
                         + ', 추산금액 : ' + FormatFloat('#,##0', pBud^.MtrMoney)
      );
      if ((pBud^.BudMoney - pBud^.MtrMoney) < 0) then IsValided := False;
      if (Not IsValided) then
        ErrMsg := '예산 배정 : [' + pBud^.ACCT_CD + ', ' + pBud^.ACCT_NM + ']' + CRLF
                + '  배정잔액 : ' + FormatFloat('#,##0', pBud^.BudMoney)
                + ', 추산금액 : ' + FormatFloat('#,##0', pBud^.MtrMoney);
      if (IsValided) then pBud^.MtrMoney := 0;
    end else
    if (ISValided) then begin
      MtrCnt := 0;
      for j := i to row do begin
        if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, i]) = Nil) or (Not ISValided) then Break;
        pitem2  := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, j]);
        if (pitem2 = Nil) then Break;

        if (pitem2 <> Nil)                         and
           (pitem1^.ACCT_CD   = pitem2^.ACCT_CD  ) and
           (pitem1^.VENDOR_CD = pitem2^.VENDOR_CD) and
           (pitem1^.CONT_DTE  = pitem2^.CONT_DTE ) then begin
          if (i + MtrCnt < j) then begin
            acg_ReqList.MoveRow(j, i + MtrCnt);
            LogWrite(TraceValue, 'TGE2201S1'
                               , '저장'
                               + '        계약정보 정렬[' + FormatFloat('00', ConCnt) + ']'
                               + ' MoveRow(' + IntToStr(j) + ', ' + IntToStr(i + MtrCnt) + ')'
            );
          end;
          Inc(MtrCnt);
          pBud^.MtrMoney := pBud^.MtrMoney + pitem2^.MONY;
        end;
      end;
      Inc(ConCnt);
    end;
    if (IsValided) and ((pBud^.BudMoney - pBud^.MtrMoney) < 0) then begin
      IsValided := False;
      ErrMsg := '예산 배정 : [' + pBud^.ACCT_CD + ', ' + pBud^.ACCT_NM + ']' + CRLF
              + '  배정잔액 : ' + FormatFloat('#,##0', pBud^.BudMoney)
              + ', 추산액 : ' + FormatFloat('#,##0', pBud^.MtrMoney);
    end;
    Inc(i, MtrCnt);
  end;

  if (Not IsValided) then begin
    MessageDlg('예산배정 잔액을 초과했습니다.' + CRLF + CRLF
             + ErrMsg
             , mtError, [mbOK], 0);
    Exit;
  end;

  SetLength(cdcmnts, ConCnt);
  for i := Low(cdcmnts) to High(cdcmnts) do begin cdcmnts[i].SEQNO := 0; cdcmnts[i].BUDNO := ''; end;

  i := 1; ConCnt := 0;
  while i <= row do begin
    MtrCnt := 1;
    pBud    := PBudget (acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , i]);
    pitem1  := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , i]);
    if (pBud = Nil) then Break;
    cdcmnts[ConCnt].ACCT_CD     := pBud^.ACCT_CD;
    cdcmnts[ConCnt].ACCT_NM     := pBud^.ACCT_NM;

    if (pitem1 = Nil) then begin
      // 예산 배정 정보 Row
      LogWrite(TraceValue, 'TGE2201S1'
                         , '저장'
                         + '        예산 배정 ' +  pBud^.ACCT_NM + '    Row = ' + IntToStr(i)
      );
    end else
    if (pitem1^.MONY > 0) then begin
      MtrCnt := 0;
      cdcmnts[ConCnt].CLS := #00;
      if (pitem1^.VENDOR_CD = '') then begin
        cdcmnts[ConCnt].CLS := 'K'
      end else begin
        cdcmnts[ConCnt].CLS := 'R';
      end;
      cdcmnts[ConCnt].VENDOR_CD   := pitem1^.VENDOR_CD;
      cdcmnts[ConCnt].CONT_SDTE   := trunc(dtp_ConDte.DateTime);
      cdcmnts[ConCnt].CONT_EDTE   := trunc(pitem1^.CONT_DTE);

      cdcmnts[ConCnt].SEQNO       := 0;
      cdcmnts[ConCnt].MTRCNT      := 0;
      cdcmnts[ConCnt].MONY        := 0;
      cdcmnts[ConCnt].MTR_NM_KOR  := pitem1^.MTR_NM_KOR;

      for j := i to row do begin
        if (PBudget(acg_ReqList.Objects[ACG_REQLIST_OBJECT2, j]) = Nil) then Break;
        pitem2  := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1, j]);
        if (pitem2 = Nil) then Break;

        if (pitem1^.ACCT_CD   = pitem2^.ACCT_CD  ) and
           (pitem1^.VENDOR_CD = pitem2^.VENDOR_CD) and
           (pitem1^.CONT_DTE  = pitem2^.CONT_DTE ) then begin
          acg_ReqList.Objects[ACG_REQLIST_OBJCONT, j] := TObject(@cdcmnts[ConCnt]);
          Inc(cdcmnts[ConCnt].MTRCNT); Inc(MtrCnt);
          cdcmnts[ConCnt].MONY := cdcmnts[ConCnt].MONY + pitem2^.MONY;
        end else Break;
      end;
      LogWrite(TraceValue, 'TGE2201S1'
                         , '저장'
                         + '        계약정보(' + FormatFloat('00', ConCnt) + ') : ' +  pitem1^.VENDOR_NM + CRLF
                         + '         납기일 : ' + IfThen(cdcmnts[ConCnt].CONT_EDTE > 0, FormatDateTime('YYYY.MM.DD', cdcmnts[ConCnt].CONT_EDTE))
                         + '           건명 : ' + cdcmnts[ConCnt].MTR_NM_KOR + IfThen(cdcmnts[ConCnt].MTRCNT > 1, '외 ' + IntToStr(cdcmnts[ConCnt].MTRCNT - 1) + '건')
      );
      Inc(ConCnt);
    end;
    Inc(i, MtrCnt);
  end;

  hospi := GetHospI(dept);
  if DM.syb.Active then DM.syb.Close;
  DM.sybdb.StartTransaction();
  try
    for i := 1 to row do begin
      pBud    := PBudget (acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , i]);
      pitem1  := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , i]);
      if (pBud <> Nil) and (pitem1 = Nil) then Continue;

      pcnt1 := PGecdcmnt(acg_ReqList.Objects[ACG_REQLIST_OBJCONT, i]);
      if (pcnt1 = Nil) or (pcnt1^.MTRCNT = 0) then Continue;

      if (pcnt1 <> pcnt2) then MtrCnt := 0;

      if (pcnt1^.SEQNO = 0) and (pcnt1^.CLS <> '') then begin
        pcnt1^.SEQNO := GetNextSEQ(pcnt1^.CLS, dept, yr);
        if (pcnt1^.CLS = 'R') then begin
          DM.syb.SQL.Text := query_iR0;
          DM.syb.ParamByName('VENDOR_CD'      ).AsString  := pcnt1^.VENDOR_CD;
          DM.syb.ParamByName('CONT_EDTE'      ).AsString  := FormatDateTime('yyyy-mm-dd', pcnt1^.CONT_EDTE);

          DM.syb.ParamByName('OCC_CD'         ).AsString  := '2'; // '2' : 수시, '3' : 선납
          DM.syb.ParamByName('CONT_CLS'       ).AsString  := 'R'; // 'R' : 수시, 'H' : 선납
        end else
        if (pcnt1^.CLS = 'K') then begin
          DM.syb.SQL.Text := query_iK0;
          //DM.syb.ParamByName('DTE'            ).AsString  := FormatDateTime('yyyy-mm-dd', pcnt1^.CONT_SDTE);
        end;
        DM.syb.ParamByName('CLS'            ).AsString      := pcnt1^.CLS;
        DM.syb.ParamByName('DEPT_CD'        ).AsString      := dept;
        DM.syb.ParamByName('YR'             ).AsString      := yr;
        DM.syb.ParamByName('SEQ'            ).AsInteger     := pcnt1^.SEQNO;

        DM.syb.ParamByName('DTE'            ).AsString      := FormatDateTime('yyyy-mm-dd', pcnt1^.CONT_SDTE);

        DM.syb.ParamByName('CNT'            ).AsString      := FormatFloat('0', pcnt1^.MTRCNT);
        DM.syb.ParamByName('MONY'           ).AsString      := FormatFloat('0', pcnt1^.MONY);
        DM.syb.ParamByName('ID'             ).AsString      := s_UserId;
        DM.syb.ParamByName('HOSPI'          ).AsString      := hospi;
        DM.syb.ParamByName('BUD_SEQNO'      ).AsInteger     := 0;           // 예산항목번호- 재고자산인 경우 default로 셋팅
        DM.syb.ExecSQL();
      end;

      if (pitem1^.MONY > 0) then begin
        Inc(MtrCnt);
        if (pcnt1^.CLS = 'R') then begin
          DM.syb.SQL.Text := query_iR1;
          DM.syb.ParamByName('MAKER_CD'             ).AsString     := '';
        end else
        if (pcnt1^.CLS = 'K') then begin
          DM.syb.SQL.Text := query_iK1;
          DM.syb.ParamByName('REQ_DTE'              ).AsString     := FormatDateTime('YYYY-MM-DD', pcnt1^.CONT_SDTE);
        end;
        DM.syb.ParamByName('CLS'            ).AsString      := pcnt1^.CLS;
        DM.syb.ParamByName('DEPT_CD'        ).AsString      := dept;
        DM.syb.ParamByName('YR'             ).AsString      := yr;
        DM.syb.ParamByName('SEQ'            ).AsInteger     := pcnt1^.SEQNO;

        pitem1^.LINE_NO := MtrCnt;
        DM.syb.ParamByName('LINE_NO'              ).AsInteger     := MtrCnt;
        DM.syb.ParamByName('ASSET_CLS'            ).AsString      := pitem1^.ASSET_CLS;
        DM.syb.ParamByName('MTR_CD'               ).AsString      := pitem1^.MTR_CD;
        DM.syb.ParamByName('MTR_SUBCD'            ).AsString      := pitem1^.MTR_SUBCD;

        DM.syb.ParamByName('CASE_UNT'             ).AsString      := pitem1^.UNT;
        DM.syb.ParamByName('CONV_QTY'             ).AsInteger     := pitem1^.CONQTY;
        DM.syb.ParamByName('ACCT_CD'              ).AsString      := pitem1^.ACCT_CD;

        DM.syb.ParamByName('QTY'                  ).AsString      := FormatFloat('0', pitem1^.REQ_QTY);
        DM.syb.ParamByName('PRC'                  ).AsString      := FormatFloat('0', pitem1^.PRC);
        DM.syb.ParamByName('MONY'                 ).AsString      := FormatFloat('0', pitem1^.MONY);
        DM.syb.ExecSQL();
      end;
      pcnt2 := pcnt1;
    end;

    // 예산내역 반영.
    for i := Low(cdcmnts) to High(cdcmnts) do begin
      if (cdcmnts[i].SEQNO > 0) AND (cdcmnts[i].MONY > 0) then begin
        cdcmnts[i].BUDNO := '';
        if (cdcmnts[i].CLS = 'K') then begin
          cdcmnts[i].BUDNO := GEBRCMST_BUD(cdcmnts[i].CLS, dept, yr, cdcmnts[i].SEQNO);
        end else
        if (cdcmnts[i].CLS = 'R') then begin
          //DM.syb.SQL.Text := query_uR0;
          cdcmnts[i].BUDNO := GECDCMNT_BUD(cdcmnts[i].CLS, dept, yr, cdcmnts[i].SEQNO);
        end;
      end;
    end;

    DM.sybdb.Commit();
    //DM.sybdb.Rollback();
  except
    DM.sybdb.Rollback();
    for i := 1 to row do begin
      acg_ReqList.Objects[ACG_REQLIST_OBJCONT, i] := Nil;
    end;
    raise;
  end;

  BitBtn8.Enabled       := False;
  Bbt_Preview.Enabled   := True;
//2016.02.01
//  Bbt_Transmit.Enabled  := True;
  acg_ReqList.RemoveRowsEx(acg_ReqList.RowCount - 1, 1);
  i := 1; ConCnt := 0; pcnt2 := Nil;
  while i < acg_ReqList.RowCount do begin
    pBud    := PBudget  (acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , i]);
    pitem1  := PReqItem (acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , i]);
    pcnt1   := PGecdcmnt(acg_ReqList.Objects[ACG_REQLIST_OBJCONT, i]);
    if (pitem1 = Nil) then begin
      acg_ReqList.RemoveRowsEx(i, 1);
      Dispose(pBud);
      Continue;
    end else
    if (pcnt1 = Nil) then begin
      acg_ReqList.RemoveRowsEx(i, 1);
      Continue;
    end else
    if (pcnt2 <> pcnt1) then begin
      pcnt2 := pcnt1;
      acg_ReqList.InsertRows(i, 1);
      MtrCnt                                              := i; Inc(i);
      acg_ReqList.Objects[ACG_REQLIST_OBJCONT, MtrCnt]    := TObject(pcnt2);
      acg_ReqList.Alignments[ACG_REQLIST_MTR_CD, MtrCnt]  := taLeftJustify;
      acg_ReqList.RowColor[MtrCnt]                        := clScrollBar;
      acg_ReqList.MergeCells(ACG_REQLIST_MTR_CD, MtrCnt, acg_ReqList.ColCount, 1);

      acg_ReqList.FontStyles[ACG_REQLIST_MTR_CD, MtrCnt] := [fsBold];
      acg_ReqList.Cells[ACG_REQLIST_MTR_CD, MtrCnt]   :=
                              pcnt2^.CLS + '-' + dept + '-' + yr + '-' + FormatFloat('0000', pcnt2^.SEQNO) + '  건명 : "'
                            + pcnt2^.MTR_NM_KOR + IfThen(pcnt2^.MTRCNT > 1, '외 ' + IntToStr(pcnt2^.MTRCNT - 1) + '건') + '"'
                            + '        금액 : ' + FormatFloat('#,##0', pcnt2^.MONY) + '원' 
    end;
    acg_ReqList.Objects[ACG_REQLIST_OBJECT2       , i] := Nil;
    Inc(i);
  end;
end;

procedure TGE2201S1.FormResize(Sender: TObject);
begin
  //Label2.Caption := 'Width : ' + Format('%d', [self.Width]);
end;

procedure TGE2201S1.Bbt_PreviewClick(Sender: TObject);
const
  query_R0 =
      'SELECT A.ACCT_CD A_ACCT_CD, A.CONT_SEND_CD A_CONT_SEND_CD, A.DEPT_CD A_DEPT_CD'     + CRLF
    + '     , G.DEPT_NM C_DEPT_NM, A.YR A_YR, A.SEQ A_SEQ'                                 + CRLF
    + '     , A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||CONVERT(VARCHAR,A.SEQ)   ContSendNo'
    + '     , A.LINE_NO A_LINE_NO, A.ASSET_CLS A_ASSET_CLS, A.MTR_CD A_MTR_CD, A.MTR_SUBCD A_MTR_SUBCD'
    + '     , C.CASE_UNT A_CASE_UNT, isnull(A.CONV_QTY, 1) A_CONV_QTY,  '
    + '     A.CONT_POINT_QTY                     A_CONT_POINT_QTY,  '
    + '     A.PRC                                A_PRC           ,  '
    + '     A.MONY                               A_MONY          ,  '
    + '     E.CONT_MONY                          TOT_MONY        ,  '
    + '     B.MAKER_NM                           B_MAKER_NM      ,  '
    + '     C.MTR_NM_KOR                         C_MTR_NM_KOR    ,  '
    + '     isnull(C.MTR_NM_ENG2,C.MTR_NM_KOR)   C_MTR_NM_ENG2   ,  '
    + '     C.SZ                                 C_SZ            ,  '
    + '     C.UNT                                C_UNT           ,  '
    + '     E.VENDOR_CD                          E_VENDOR_CD     ,  '
    + '     F.VENDOR_NM || '' '' ||E.VENDOR_CD   F_VENDOR_NM     ,  '
    + '     E.CONT_DTE                           E_CONT_DTE      ,  '
    + '     E.CONT_SDTE                          E_CONT_SDTE     ,  '
    + '     E.CONT_EDTE                          E_CONT_EDTE     ,  '
    + '     E.COMMENTS                           COMMENTS        ,  ' //2004-07-22비고추가
    + '     D.ACCT_NM                            D_ACCT_NM          '
    + ' from                                                        '
    + '     GECDDETT A, GEMANCOT B, GEMTCDIT C,                     '
    + '     GCCACCTT D, GECDCMNT E, GEVNDIFT F, CCDEPART G          ' //2004-07-12
    + ' Where                                                       '
    + '     D.ACCT_CD          = A.ACCT_CD                          '
    + '     And A.MAKER_CD    *= B.MAKER_CD                         '
    + '     And A.ASSET_CLS    = C.ASSET_CLS                        '
    + '     And A.MTR_CD       = C.MTR_CD                           '
    + '     And A.MTR_SUBCD    = C.MTR_SUBCD                        '
    + '     and C.BUY_REQ_YN   = ''Y''                              '
    + '     And A.CONT_SEND_CD = E.CONT_SEND_CD                     '
    + '     And A.DEPT_CD      = E.DEPT_CD                          '
    + '     And A.YR           = E.YR                               '
    + '     And A.SEQ          = E.SEQ                              '
    + '     And E.VENDOR_CD   *= F.VENDOR_CD                        '
    + '     And G.DEPT_CD      = A.DEPT_CD                          ' //2004-07-12
    + '     And C.PRC_CONT_YN  = ''Y''                              '
    + '     And A.CONT_SEND_CD = :I_CONT_SEND_CD                    '
    + '     And A.DEPT_CD      = :I_DEPT_CD                         '
    + '     And A.YR           = :I_YR                              '
    + '     And A.SEQ     between :I_SEQ_F                          '
    + '                       and :I_SEQ_T                          '
    + ' order by A.SEQ, A.ACCT_CD';

  query_K0 =
      'SELECT A.BUY_CLS            A_BUY_CLS       '
    + '        , A.DEPT_CD            A_DEPT_CD       '
    + '        , A.YR                 A_YR            '
    + '        , A.SEQ                A_SEQ           '
    + '        , A.DTE                A_DTE           '
    + '        , isnull(A.TOT_MONY,0) A_TOT_MONY      '
    + '        , A.MTR_CNT            A_MTR_CNT       '
    + '        , A.BUY_REQ_RSN        A_BUY_REQ_RSN   '
    + '        , A.BUD_AGRE_NO        A_BUD_AGRE_NO   '
    + '        , C.ACCT_CD            C_ACCT_CD       '
    + '        , isnull(B.MAYB_PRC,0) B_MAYB_PRC      '
    + '        , isnull(B.MONY,0)     B_MONY          '
    + '        , B.REQ_DTE            B_REQ_DTE       '
    + '        , B.CASE_UNT           B_CASE_UNT      '
    + '        , isnull(B.AUTH_QTY,0) B_REQ_QTY       '
    + '        , isnull(B.CONV_QTY,0) CONV_QTY        '
    + '        , C.ASSET_CLS          C_ASSET_CLS     '
    + '        , C.MTR_CD             C_MTR_CD        '
    + '        , C.MTR_SUBCD          C_MTR_SUBCD     '
    + '        , C.MTR_NM_KOR         C_MTR_NM_KOR    '
    + '        , C.SZ                 C_SZ            '
    + '        , C.UNT                C_UNT           '
    + '        , C.CMT                C_CMT           '
    + '        , A.HOSPI              A_HOSPI         '
    + '        , A.BUD_SEQNO          A_BUD_SEQNO     '
    + '        , B.BUD_ACCT_MP        BUD_ACCT_MP     '
    + '        , A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR ||''-''||convert(varchar,A.SEQ)  BuyReqNO '
    + '        , C.MGT_DEPT           MGT_DEPT        '
    + '        , ''''                 USE_DEPT        '
    + '        , ''''                 USE_REQ_DTE     '
    + ' FROM  	GEBRCMST A, GEBRDEST B, GEMTCDIT C'
    + ' WHERE   A.BUY_CLS    = B.BUY_CLS              '
    + '   AND   A.DEPT_CD    = B.DEPT_CD              '
    + '   AND   A.YR         = B.YR                   '
    + '   AND   A.SEQ        = B.SEQ                  '
    + '   AND   C.ASSET_CLS  = B.ASSET_CLS            '
    + '   AND   C.MTR_CD     = B.MTR_CD               '
    + '   AND   C.MTR_SUBCD  = B.MTR_SUBCD            '
    + '   And   C.ASSET_CLS  = ''1''                  '  //재고자산 제외2005-01-25               
    + '   AND   C.BUY_REQ_YN = ''Y''                  '
    + '   AND   A.BUY_CLS    = :I_BUY_CLS             '
    + '   AND   A.DEPT_CD    = :I_DEPT_CD             '
    + '   AND   A.YR         = :I_YR                  '
    + '   AND   A.SEQ        = :I_SEQ                 ';
var
  i: Integer;
  dept, yr: String;

begin
  dept := ed_MgtDept.Text;
  yr   := FormatDateTime('YYYY', dtp_ConDte.DateTime);

  Screen.Cursor := crHourGlass;
  if (GE2401R0 = NIL) then GE2401R0 := TGE2401R0.Create(Application);
  if (GE2203R0 = NIL) then GE2203R0 := TGE2203R0.Create(Application);
  GE2203R0.QRDBText1.DataField := 'C_MTR_NM_KOR';   // 한글

  GE2203R0.CDSet_ContSend.Close();
  GE2203R0.CDSet_ContSend.SQL.Clear();
  GE2203R0.CDSet_ContSend.SQL.Text := query_R0;

  GE2401R0.CDSet_Buy.Close();
  GE2401R0.CDSet_Buy.SQL.Clear();
  GE2401R0.CDSet_Buy.SQL.Text := query_K0;

  for i := Low(cdcmnts) to High(cdcmnts) do begin
    if (cdcmnts[i].SEQNO > 0) AND (cdcmnts[i].MONY > 0) then begin
      cdcmnts[i].BUDNO := '';
      if (cdcmnts[i].CLS = 'K') then
      begin
           //2016.02.01 물품납품 지시에서 출력하는 경우 사용부서 결재라인  예외처리 -s
           GE2401R0.fUList := Nil;

           GE2401R0.CDSet_Buy.Parameters.ParamByName('I_BUY_CLS'       ).value := cdcmnts[i].CLS;  //구매
           GE2401R0.CDSet_Buy.Parameters.ParamByName('I_DEPT_CD'       ).value := dept;
           GE2401R0.CDSet_Buy.Parameters.ParamByName('I_YR'            ).value := yr;
           GE2401R0.CDSet_Buy.Parameters.ParamByName('I_SEQ'           ).value := cdcmnts[i].SEQNO;
           GE2401R0.CDSet_Buy.Open();
           tmp_no := cdcmnts[i].CLS+'-'+ dept + '-'+ yr+ '-' + IntToStr(cdcmnts[i].SEQNO);     //2016.02.01 추가
           GE2401R0.QuickRep1.Print();
           GE2401R0.CDSet_Buy.Close();
      end
      else if (cdcmnts[i].CLS = 'R') then
      begin
           GE2203R0.CDSet_ContSend.Parameters.ParamByName('I_CONT_SEND_CD'    ).Value := cdcmnts[i].CLS;
           GE2203R0.CDSet_ContSend.Parameters.ParamByName('I_DEPT_CD'         ).Value := dept;
           GE2203R0.CDSet_ContSend.Parameters.ParamByName('I_YR'              ).Value := yr;
           GE2203R0.CDSet_ContSend.Parameters.ParamByName('I_SEQ_F'           ).Value := cdcmnts[i].SEQNO;
           GE2203R0.CDSet_ContSend.Parameters.ParamByName('I_SEQ_T'           ).Value := cdcmnts[i].SEQNO;
           GE2203R0.CDSet_ContSend.Open();
           GE2203R0.QuickRep1.Print();
           GE2203R0.CDSet_ContSend.Close();
      end;
    end;
  end;

  Screen.Cursor := crDefault;
  GE2203R0.CDSet_ContSend.Close();
  GE2401R0.CDSet_Buy.Close();
end;

procedure TGE2201S1.Bbt_TransmitClick(Sender: TObject);
const
  syb_uR0 =
      'UPDATE GECDCMNT SET'
    + '     EZTRAN = rTrim(:EZTRAN)'                                            + CRLF
    + ' WHERE  CONT_SEND_CD = :CLS And DEPT_CD = :DEPT_CD'                      + CRLF
    + '   And  YR = :YR And SEQ = :SEQ';

  syb_uK0 =
      'UPDATE GEBRCMST SET'
    + '     ACPTNO = :ACPTNO, ACPT_DTE = :ACPT_DTE'                             + CRLF
    + '   , EZ_SEND = rTrim(:EZTRAN)'                                           + CRLF
    + ' WHERE  BUY_CLS = :CLS AND DEPT_CD = :DEPT_CD'                           + CRLF
    + '   AND  YR = :YR And SEQ = :SEQ';

  ora_iR0 =
      'INSERT INTO MIS_STORAGE_MAIN'                                            + CRLF
    + '    (TR_NO, TR_KIND, TR_DETAIL_YN'                                       + CRLF
    + '   , SLIP_CLS, DEPT, YEAR, SEQ, SUB_SLIP_NO'                             + CRLF
    + '   , JOBDATE, VENDOR, DUEDATE, SEND_END_CD'                              + CRLF
    + '   , TOTAL_MONEY, COUNT, OCC_CD, CONT_CLS'                               + CRLF
    + '   , NAT_YN, EXP_NM, CUR_CNT, CHRG'                                      + CRLF
    + '   , ID, USER_DATE, COMMENTS, MTR_CNT)'                                  + CRLF
    + ' VALUES(:TR_NO, :TR_KIND, :TR_DETAIL_YN'                                 + CRLF
    + '      , :CLS, :DEPT, :YEAR, :SEQ, :SUB_SLIP_NO'                     + CRLF
    + '      , :JOBDATE, :VENDOR, :DUEDATE, :SEND_END_CD'                       + CRLF
    + '      , TO_NUMBER(:MONEY), :MTR_CNT, :OCC_CD, :CONT_CLS'                        + CRLF
    + '      , :NAT_YN, :EXP_NM, :CUR_CNT, :CHRG'                               + CRLF
    + '      , :ID, SYSDATE, NULL, :MTR_CNT)';

  ora_iK0 =
      'INSERT INTO MIS_GEBRCMST'                                                + CRLF
    + '    (TR_NO, TR_KIND, BUY_CLS, DEPT_CD, YR, SEQ, DTE'                     + CRLF
    + '   , TOT_MONY, MTR_CNT, BUY_REQ_CLS, BUY_NO'                             + CRLF
    + '   , ACPTNO, ACPT_DTE, CNSLT_END_CLS, PROC_END_CD, PROC_END_YN'          + CRLF
    + '   , BUD_AGRE_YN, BUD_AGRE_NO, SELECT_CLS'                               + CRLF
    + '   , ID, USER_DATE, DTE_FROM, DTE_TO'                                    + CRLF
    + '   , RETURN_CODE, RETURN_DATE, DEPT_NM, CONFIRM_YN)'                     + CRLF
    + ' VALUES(:TR_NO, :TR_KIND, :BUY_CLS, :DEPT_CD, :YR, :SEQ, :DTE'           + CRLF
    + '      , TO_NUMBER(:MONEY), :MTR_CNT, :BUY_REQ_CLS, NULL'                 + CRLF
    + '      , :ACPTNO, :ACPT_DTE, NULL, NULL, NULL'                            + CRLF
    + '      , :BUD_AGRE_YN, :BUD_AGRE_NO, rTrim(:SELECT_CLS)'                  + CRLF
    + '      , rTrim(:ID), TO_DATE(:USER_DATE, ''YYYYMMDD''), rTrim(:DTE_FROM), rTrim(:DTE_TO)'   + CRLF
    + '      , NULL, NULL, :DEPT_NM, rTrim(:CONFIRM_YN))';


  ora_iR1 =
      'INSERT INTO MIS_STORAGE_DETAIL'                                          + CRLF
    + '    (TR_NO, LINE_NO, TR_KIND'                                            + CRLF
    + '   , ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, ACCT_CD, ACCT_NM' + CRLF
    + '   , QTY, PRICE, MONEY, MAKER_CD'                                        + CRLF
    + '   , LST_PUTIN_DTE, ACPTNO'                                              + CRLF
    + '   , MTR_NM_KOR, SZ, UNT)'                                               + CRLF
    + ' VALUES(:TR_NO, :LINE_NO, :TR_KIND'                                      + CRLF
    + '      , :ASSET_CLS, :MTR_CD, :MTR_SUBCD, :CASE_UNT, :CONV_QTY, :ACCT_CD, :ACCT_NM'               + CRLF
    + '      , :QTY, TO_NUMBER(:UNI_PRC), TO_NUMBER(:MONEY), :MAKER_CD'                                 + CRLF
    + '      , NULL, NULL'                 + CRLF
    + '      , :MTR_NM_KOR, :SZ, :UNT)';

  ora_iK1 =
      'INSERT INTO MIS_GEBRDEST'                                                + CRLF
    + '    (TR_NO, LINE_NO, TR_KIND, BUY_CLS, DEPT_CD, YR, SEQ'                 + CRLF
    + '   , ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, REQ_DTE'          + CRLF
    + '   , ACCT_CD, CURR_STCK_QTY, REQ_QTY, AUTH_QTY, MAYB_PRC, MONY'          + CRLF
//    + '   , CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, BID_NO, SEQ_NO, BID_CLS'    + CRLF
    + '   , FXASSET_MGTNO, MGT_CLS, VENDOR_CD, MEMO, SEND_NO, VENDOR_NM, ACCT_NM' + CRLF
    + '   , SZ, UNT, MTR_NM_KOR)'                                               + CRLF
    + ' VALUES(:TR_NO, :LINE_NO, :TR_KIND, :BUY_CLS, :DEPT_CD, :YR, :SEQ'       + CRLF
    + '      , :ASSET_CLS, :MTR_CD, :MTR_SUBCD, :CASE_UNT, :CONV_QTY, :REQ_DTE' + CRLF
    + '      , :ACCT_CD, 0, :QTY, :QTY, TO_NUMBER(:UNI_PRC), TO_NUMBER(:MONEY)' + CRLF
//                  + '        ,   ' + FloatToStr(FieldByName('CNSLT_SUM_QTY').AsFloat)
//                  + '        , ''' + FieldByName('CNSLT_END_CLS').AsString + ''''
//                  + '        , ''' + ACPTNO + ''''
//                  + '        , ''' + FieldByName('BID_NO').AsString + ''''
//                  + '        ,   ' + IntToStr(FieldByName('SEQ_NO').AsInteger)
//                  + '        , ''' + FieldByName('BID_CLS').AsString + ''''
    + '      , NULL, NULL, NULL, NULL, NULL, NULL, :ACCT_NM'
    + '      , :SZ, :UNT, :MTR_NM_KOR'
    + ')';
var
  i, row: Integer;
  dept, yr: String;
  ez_no, tr_no: String;
  pitem: PReqItem;

  ACPDTE: TDateTime;
  ACPYR, ACPDATE, ACPTNO: String;
begin
  dept := ed_MgtDept.Text;
  yr   := FormatDateTime('YYYY', dtp_ConDte.DateTime);
  row  := 1;

  // TO-DO : 기 전송여부를 체크한다.
  if Not DM.oradb.Connected then DM.oradb.Open;
  if DM.ora.Active then DM.ora.Close();

  try try
    DM.sybdb.StartTransaction();
    try
      ACPDTE  := GetCurrentDateTime();
      ACPYR   := FormatDateTime('YYYY', ACPDTE);
      ACPDATE := FormatDateTime('YYYYMMDD', ACPDTE);
      DM.oradb.StartTransaction();
      try

  for i := Low(cdcmnts) to High(cdcmnts) do begin
    if (cdcmnts[i].SEQNO > 0) AND (cdcmnts[i].MONY > 0) then begin
      ez_no   := cdcmnts[i].CLS + ConCatDept(dept) + yr + Format('%5.5d', [cdcmnts[i].SEQNO]);
      tr_no   := cdcmnts[i].CLS + ConCatDept(dept) + ACPDATE + Format('%6.6d', [GetNextTrSEQ(cdcmnts[i].CLS, dept, ACPDATE)]);
      if (cdcmnts[i].CLS = 'K') then begin
        ACPTNO := 'LEZ---' + ACPYR + IntToStr(GetNextSEQ('L', 'EZ', ACPYR));

        DM.ora.SQL.Text := ora_iK0;
        DM.ora.ParamByName('TR_NO'          ).AsString  := tr_no;
        DM.ora.ParamByName('TR_KIND'        ).AsString  := 'I';////IfThen(TR_KIND = 'Y', 'D', 'I');
        DM.ora.ParamByName('BUY_CLS'        ).AsString  := cdcmnts[i].CLS;
        DM.ora.ParamByName('DEPT_CD'        ).AsString  := dept;
        DM.ora.ParamByName('YR'             ).AsString  := yr;
        DM.ora.ParamByName('SEQ'            ).AsInteger := cdcmnts[i].SEQNO;
        DM.ora.ParamByName('DTE'            ).AsString  := FormatDateTime('YYYY-MM-DD', cdcmnts[i].CONT_SDTE);

        DM.ora.ParamByName('MONEY'          ).AsString  := FormatFloat('##0', cdcmnts[i].MONY);  // 합계금액
        DM.ora.ParamByName('MTR_CNT'        ).AsInteger := cdcmnts[i].MTRCNT;
        DM.ora.ParamByName('BUY_REQ_CLS'    ).AsString  := '1';

        DM.ora.ParamByName('ACPTNO'         ).AsString  := ACPTNO;
        DM.ora.ParamByName('ACPT_DTE'       ).AsString  := FormatDateTime('YYYY.MM.DD', ACPDTE);

        DM.ora.ParamByName('BUD_AGRE_YN'    ).AsString  := 'Y';
        DM.ora.ParamByName('BUD_AGRE_NO'    ).AsString  := cdcmnts[i].BUDNO;
        DM.ora.ParamByName('SELECT_CLS'     ).AsString  := '';

        DM.ora.ParamByName('ID'             ).AsString  := '';
        DM.ora.ParamByName('USER_DATE'      ).AsString  := FormatDateTime('YYYYMMDD', ACPDTE);
        DM.ora.ParamByName('DTE_FROM'       ).AsString  := '';
        DM.ora.ParamByName('DTE_TO'         ).AsString  := '';

        DM.ora.ParamByName('DEPT_NM'        ).AsString  := cb_MgtDeptnm.Text;
        DM.ora.ParamByName('CONFIRM_YN'     ).AsString  := '';

        LogWrite(TraceValue, 'TGE2201S1', 'Bbt_TransmitClick : ora_iK0' + CRLF + SQLDebug(DM.ora));
        DM.ora.ExecSQL();

        DM.syb.SQL.Text := syb_uK0;
        DM.syb.ParamByName('CLS'            ).AsString  := cdcmnts[i].CLS;
        DM.syb.ParamByName('DEPT_CD'        ).AsString  := dept;
        DM.syb.ParamByName('YR'             ).AsString  := yr;
        DM.syb.ParamByName('SEQ'            ).AsInteger := cdcmnts[i].SEQNO;

        DM.syb.ParamByName('ACPTNO'         ).AsString  := ACPTNO;
        DM.syb.ParamByName('ACPT_DTE'       ).AsString  := FormatDateTime('YYYY-MM-DD', ACPDTE);;
        DM.syb.ParamByName('EZTRAN'         ).AsString  := 'Y';
        DM.syb.ExecSQL();
      end else
      if (cdcmnts[i].CLS = 'R') then begin
        DM.ora.SQL.Text := ora_iR0;
        DM.ora.ParamByName('TR_NO'          ).AsString  := tr_no;
        DM.ora.ParamByName('TR_KIND'        ).AsString  := 'I';////IfThen(TR_KIND = 'Y', 'D', 'I');
        DM.ora.ParamByName('TR_DETAIL_YN'   ).AsString  := 'Y';
        DM.ora.ParamByName('CLS'            ).AsString  := cdcmnts[i].CLS;
        DM.ora.ParamByName('DEPT'           ).AsString  := dept;
        DM.ora.ParamByName('YEAR'           ).AsString  := yr;
        DM.ora.ParamByName('SEQ'            ).AsInteger := cdcmnts[i].SEQNO;
        DM.ora.ParamByName('SUB_SLIP_NO'    ).AsString  := ez_no;

        DM.ora.ParamByName('JOBDATE'        ).AsString  := FormatDateTime('YYYY-MM-DD', cdcmnts[i].CONT_SDTE);   // 전표 방행일
        DM.ora.ParamByName('VENDOR'         ).AsString  := cdcmnts[i].VENDOR_CD;
        DM.ora.ParamByName('DUEDATE'        ).AsString  := FormatDateTime('YYYY-MM-DD', cdcmnts[i].CONT_EDTE);
        DM.ora.ParamByName('SEND_END_CD'    ).AsString  := '';

        DM.ora.ParamByName('MONEY'          ).AsString  := FormatFloat('##0', cdcmnts[i].MONY);  // 합계금액
        DM.ora.ParamByName('MTR_CNT'        ).AsInteger := cdcmnts[i].MTRCNT;
        //DM.ora.ParamByName('COUNT'          ).AsInteger := cdcmnts[i].MTRCNT;
        DM.ora.ParamByName('OCC_CD'         ).AsString  := '2'; // 1:정규, 2:수시, 3:선납
        DM.ora.ParamByName('CONT_CLS'       ).AsString  := '2';  // 계약구분 (1:수의, 2:단가)

        DM.ora.ParamByName('NAT_YN'         ).AsString  := '1';  // 국적구분 1:국내, 2:국외
        DM.ora.ParamByName('EXP_NM'         ).AsString  := cdcmnts[ConCnt].MTR_NM_KOR + IfThen(cdcmnts[ConCnt].MTRCNT > 1, '외 ' + IntToStr(cdcmnts[ConCnt].MTRCNT - 1) + '건');  // 건명
        DM.ora.ParamByName('CUR_CNT'        ).AsString  := '';  // 화폐단위
        DM.ora.ParamByName('CHRG'           ).AsString  := '';  // 담당.

        DM.ora.ParamByName('ID'             ).AsString  := '';
        //DM.ora.ParamByName('USER_DATE'      ).AsString  := FormatDateTime('YYYYMMDD', ACPDTE);

        LogWrite(TraceValue, 'TGE2201S1', 'Bbt_TransmitClick : ora_iR0' + CRLF + SQLDebug(DM.ora));
        DM.ora.ExecSQL();

        DM.syb.SQL.Text := syb_uR0;
        DM.syb.ParamByName('CLS'            ).AsString  := cdcmnts[i].CLS;
        DM.syb.ParamByName('DEPT_CD'        ).AsString  := dept;
        DM.syb.ParamByName('YR'             ).AsString  := yr;
        DM.syb.ParamByName('SEQ'            ).AsInteger := cdcmnts[i].SEQNO;

        DM.syb.ParamByName('EZTRAN'         ).AsString  := 'Y';
        DM.syb.ExecSQL();
      end;


      if (cdcmnts[i].CLS IN ['K', 'R']) then begin
        if (cdcmnts[i].CLS = 'K') then begin
          DM.ora.SQL.Text := ora_iK1;

          DM.ora.ParamByName('BUY_CLS'        ).AsString  := cdcmnts[i].CLS;
          DM.ora.ParamByName('DEPT_CD'        ).AsString  := dept;
          DM.ora.ParamByName('YR'             ).AsString  := yr;
          DM.ora.ParamByName('SEQ'            ).AsInteger := cdcmnts[i].SEQNO;

          DM.ora.ParamByName('REQ_DTE'          ).AsString  := FormatDateTime('YYYY-MM-DD', dtp_ConDte.Date); // 요구일자
        end else
        if (cdcmnts[i].CLS = 'R') then begin
          DM.ora.SQL.Text := ora_iR1;

          DM.ora.ParamByName('MAKER_CD'       ).AsString  := '';
        end;
        DM.ora.ParamByName('TR_NO'          ).AsString  := tr_no;
        DM.ora.ParamByName('TR_KIND'        ).AsString  := 'I';////IfThen(TR_KIND = 'Y', 'D', 'I');


        while(row < acg_ReqList.RowCount) do begin
          if (@cdcmnts[i] <> PGecdcmnt(acg_ReqList.Objects[ACG_REQLIST_OBJCONT, row])) then Break;
          pitem  := PReqItem(acg_ReqList.Objects[ACG_REQLIST_OBJECT1       , row]);
          if (pitem <>  Nil) then begin
            DM.ora.ParamByName('LINE_NO'          ).AsInteger := pitem^.LINE_NO;

            DM.ora.ParamByName('ASSET_CLS'        ).AsString := pitem^.ASSET_CLS;
            DM.ora.ParamByName('MTR_CD'           ).AsString := pitem^.MTR_CD;
            DM.ora.ParamByName('MTR_SUBCD'        ).AsString := pitem^.MTR_SUBCD;
            
            DM.ora.ParamByName('CASE_UNT'         ).AsString  := pitem^.CASE_UNT;
            DM.ora.ParamByName('CONV_QTY'         ).AsInteger := pitem^.CONQTY;


            DM.ora.ParamByName('ACCT_CD'          ).AsString  := pitem^.ACCT_CD;
            DM.ora.ParamByName('QTY'              ).AsInteger := pitem^.REQ_QTY;
            DM.ora.ParamByName('UNI_PRC'          ).AsString  := FormatFloat('##0', pitem^.PRC);
            DM.ora.ParamByName('MONEY'            ).AsString  := FormatFloat('##0', pitem^.MONY);

            DM.ora.ParamByName('ACCT_NM'          ).AsString  := pitem^.ACCT_NM;

            DM.ora.ParamByName('SZ'               ).AsString  := pitem^.SZ;
            DM.ora.ParamByName('UNT'              ).AsString  := pitem^.UNT;
            DM.ora.ParamByName('MTR_NM_KOR'       ).AsString  := pitem^.MTR_NM_KOR;
            LogWrite(TraceValue, 'TGE2201S0', 'Bbt_TransmitClick : ora_i00' + CRLF + SQLDebug(DM.ora));
            DM.ora.ExecSQL();
          end;
          inc(row);
        end;
      end;
    end;
  end;
  DM.oradb.Commit();
  Bbt_Transmit.Enabled := False;
      except
        DM.oradb.Rollback();
        raise;
      end;
      Dm.sybdb.Commit();
    except
      DM.sybdb.Rollback();
      raise;
    end;
  except
    raise;
  end;
  finally
    HideWait;
  end;
end;

procedure TGE2201S1.BitBtnClearClick(Sender: TObject);
begin
  acg_ReqList_Clear();
  acg_ReqList_init();
  dtp_ConDte.Enabled    := True;
  BitBtn8.Enabled       := False;
  Bbt_Preview.Enabled   := False;
  Bbt_Transmit.Enabled  := False;
end;

end.
