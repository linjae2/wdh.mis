unit uGE2201S1_01;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, Buttons, ExtCtrls,
  AdvObj;

type
  PCONTITEM = ^TCONTITEM;
  TCONTITEM = Record
    CONT_SDTE, CONT_EDTE: TDateTime;
    VENDOR_CD, VENDOR_NM: String;
    MAKER_CD, MAKER_NM: String;
    PRC: Double;
  end;
  ACONTITEM = Array of TCONTITEM;

  TGE2201S1_01 = class(TForm)
    Panel2: TPanel;
    Bbt_Ok: TBitBtn;
    Bbt_Cancle: TBitBtn;
    acg_ReqList: TAdvColumnGrid;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_OkClick(Sender: TObject);
  private
    { Private declarations }
    ContList: ACONTITEM; FActive: PCONTITEM;
    ContCount: Integer;

    procedure acg_ReqList_init();
    procedure acg_ReqList_Clear();
    procedure acg_ReqList_header();
    procedure ApplyReqMtr();
  public
    { Public declarations }
    function SearchContract(p: Pointer; condt: TDateTime): Integer;
    property Active: PCONTITEM read FActive;
  end;

implementation

uses
  DateUtils
, DBT1, GeFunc
, uMtrType, uMtrSql
, DebugPrint, uLoggerConst, uLogger
, uGE2201S1, uDM;

{$R *.dfm}

const
  ACG_REQLIST_OBJECT            =  0;

  ACG_REQLIST_CONTRACT          =  1;
  ACG_REQLIST_VENDOR_NM         =  2;
  ACG_REQLIST_MAKER_NM          =  3;
  ACG_REQLIST_PRC               =  4;

  ACG_REQLIST_REQQTY            = 12;

  ACG_REQLIST_MONEY             = 14;

  ACG_REQLIST_VENDOR            = 15;
  ACG_REQLIST_SENDDATE          = 16;

procedure TGE2201S1_01.acg_ReqList_Clear;
var
  idx: Integer;
  p: Pointer;
begin
  for idx := 1 to acg_ReqList.RowCount - 1 do begin
    //p := Pointer(acg_ReqList.Objects[ACG_REQLIST_OBJECT1   , idx]);
    //acg_ReqList.Objects[ACG_REQLIST_OBJECT1   , idx] := Nil;
    //if (p <> Nil) then Dispose(p) else
    //begin
    //  p := Pointer(acg_ReqList.Objects[ACG_REQLIST_OBJECT2   , idx]);
    //  if (p <> Nil) then Dispose(p);
    //end;
  end;

  acg_ReqList.Clear();
  acg_ReqList.RowCount  := 2;
  acg_ReqList_header();
end;

procedure TGE2201S1_01.acg_ReqList_header;
begin
  acg_ReqList.Columns[ACG_REQLIST_CONTRACT    ].Header := '°è¾à ±â°£    ';
  acg_ReqList.Columns[ACG_REQLIST_VENDOR_NM   ].Header := '°ø ±Þ »ç         ';
  acg_ReqList.Columns[ACG_REQLIST_MAKER_NM    ].Header := 'Á¦ Á¶ »ç';
end;

procedure TGE2201S1_01.acg_ReqList_init;
begin
  acg_ReqList.RowCount  := 2;
  acg_ReqList.ColCount  := 17;
  acg_ReqList.FixedCols := 1;
  acg_ReqList_Clear();

  with acg_ReqList.Columns[ACG_REQLIST_OBJECT] do begin
    Width := 10; ReadOnly := True;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_CONTRACT] do begin
    Width := 250; ReadOnly  := True;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taLeftJustify;
    with Font do begin Name := '±¼¸²'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_VENDOR_NM] do begin
    Width := 120; ReadOnly  := True;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taRightJustify;
    with Font do begin Name := '±¼¸²'; Height := -11; Size := 8; Style := []; end;
  end;
  with acg_ReqList.Columns[ACG_REQLIST_MAKER_NM] do begin
    Width := 80; ReadOnly  := True;
    HeaderAlignment := taCenter;
    with HeaderFont do begin Name := 'MS Sans Serif'; Height := -11; Size := 8; Style := [fsBold]; end;

    Alignment := taCenter;
    with Font do begin Name := '±¼¸²'; Height := -11; Size := 8; Style := []; end;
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

procedure TGE2201S1_01.ApplyReqMtr();
var
  i, row: Integer;
begin
  acg_ReqList.RowCount := ContCount + 1;
  for i := Low(ContList) to High(ContList) do begin
    row := i + 1;
    acg_ReqList.Objects[ACG_REQLIST_OBJECT        , row] := TObject(@ContList[i]);
    acg_ReqList.Cells[ACG_REQLIST_CONTRACT      , row] := FormatDateTime('YYYY.MM.DD', ContList[i].CONT_SDTE)
                                                          + ' ~ ' + FormatDateTime('YYYY.MM.DD', ContList[i].CONT_EDTE);
    acg_ReqList.Cells[ACG_REQLIST_VENDOR_NM     , row] := ContList[i].VENDOR_NM;
    acg_ReqList.Cells[ACG_REQLIST_MAKER_NM      , row] := ContList[i].MAKER_NM;
  end;
end;

procedure TGE2201S1_01.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ModalResult := mrCancel;
  if (FActive <> NIl) then ModalResult := mrOk;
end;

procedure TGE2201S1_01.FormShow(Sender: TObject);
begin
  FActive := Nil;
end;

function TGE2201S1_01.SearchContract(p: Pointer; condt: TDateTime): Integer;
const
  query_s00 =
       'SELECT a.ASSET_CLS, a.MTR_CD, a.MTR_SUBCD'
     + '     , Convert(DateTime, b.CONT_SDTE) as CONT_SDTE, Convert(DateTime, b.CONT_EDTE) as CONT_EDTE, a.PRC'
     + '     , b.VENDOR_CD, c.VENDOR_NM, a.MAKER_CD, d.MAKER_NM'
     + ' FROM GEUNCNDT a JOIN GEUNCNCT b'
     + '   ON b.PRC_CONT_CLS = a.PRC_CONT_CLS AND b.DEPT_CD = a.DEPT_CD AND b.YR = a.YR AND b.SEQ = a.SEQ'
     + '            LEFT JOIN GEVNDIFT c'
     + '   ON c.VENDOR_CD = b.VENDOR_CD'
     + '            LEFT JOIN GEMANCOT d'
     + '   ON d.MAKER_CD = a.MAKER_CD'
     + ' WHERE a.ASSET_CLS = :ASSET_CLS'
     + '   AND a.MTR_CD    = :MTR_CD'
     + '   AND a.MTR_SUBCD = :MTR_SUBCD'
     + '   AND Convert(DateTime, b.CONT_SDTE) <= :std'
     + '   AND Convert(DateTime, b.CONT_EDTE) >  DateAdd(dd, -1, :std)';
var
  mtr: PReqItem;
  i: Integer;
begin
  Result := 0;
  mtr := PReqItem(p);

  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text     := query_s00;
  DM.syb.ParamByName('ASSET_CLS'        ).AsString  := mtr^.ASSET_CLS;
  DM.syb.ParamByName('MTR_CD'           ).AsString  := mtr^.MTR_CD;
  DM.syb.ParamByName('MTR_SUBCD'        ).AsString  := mtr^.MTR_SUBCD;
  DM.syb.ParamByName('std'              ).AsString  := FormatDateTime('YYYY.MM.DD', condt);
  LogWrite(TraceValue, 'TGE2201S1_01', 'SearchContract' + CRLF + SQLDebug(DM.syb));

  DM.syb.Open; DM.syb.FetchAll();
  ContCount := DM.syb.RecordCount;

  SetLength(ContList, ContCount);
  for i := 0 to ContCount - 1 do begin
    ContList[i].CONT_SDTE := DM.syb.FieldByName('CONT_SDTE'         ).AsDateTime;
    ContList[i].CONT_EDTE := DM.syb.FieldByName('CONT_EDTE'         ).AsDateTime;
    ContList[i].PRC       := DM.syb.FieldByName('PRC'               ).AsFloat;
    ContList[i].VENDOR_CD := DM.syb.FieldByName('VENDOR_CD'         ).AsString;
    ContList[i].VENDOR_NM := DM.syb.FieldByName('VENDOR_NM'         ).AsString;
    ContList[i].MAKER_CD  := DM.syb.FieldByName('MAKER_CD'          ).AsString;
    ContList[i].MAKER_NM  := DM.syb.FieldByName('MAKER_NM'          ).AsString;
    DM.syb.Next;
  end;
  if DM.syb.Active then DM.syb.Close;
  if (ContCount >= 1) then ApplyReqMtr();
  if (ContCount >= 1) then FActive := @ContList[ContCount - 1];
  Result := ContCount;
end;

procedure TGE2201S1_01.FormCreate(Sender: TObject);
begin
  acg_ReqList_init();
end;

procedure TGE2201S1_01.Bbt_OkClick(Sender: TObject);
begin
  FActive := PCONTITEM(acg_ReqList.Objects[ACG_REQLIST_OBJECT, acg_ReqList.Row]);
  Close;
end;

end.
