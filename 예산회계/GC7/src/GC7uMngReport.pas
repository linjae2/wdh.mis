unit GC7uMngReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Grids, AdvObj, BaseGrid, AdvGrid, AdvCGrid,
  Mask, RzEdit, RzPanel, RzButton, RzCmboBx;

type
  TMngReportF = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    AdvColumnGrid2: TAdvColumnGrid;
    Panel5: TPanel;
    RzPanel7: TRzPanel;
    RzPanel8: TRzPanel;
    RzPanel9: TRzPanel;
    RzPanel10: TRzPanel;
    rz_equipnm: TRzEdit;
    RzPanel11: TRzPanel;
    rz_acqdt: TRzEdit;
    RzPanel12: TRzPanel;
    rz_acqsep: TRzEdit;
    RzPanel13: TRzPanel;
    rz_acqmon: TRzEdit;
    RzPanel14: TRzPanel;
    RzPanel1: TRzPanel;
    rz_sz: TRzEdit;
    RzPanel2: TRzPanel;
    rz_comp: TRzEdit;
    RzPanel3: TRzPanel;
    RzPanel4: TRzPanel;
    rz_loc: TRzEdit;
    RzPanel5: TRzPanel;
    RzPanel6: TRzPanel;
    rz_tel: TRzEdit;
    RzPanel15: TRzPanel;
    cbAcctNm: TComboBox;
    cbAcctList: TRzComboBox;
    RzPanel16: TRzPanel;
    RzBitBtnPatRefresh: TRzBitBtn;
    acg_fxasd: TAdvColumnGrid;
    Panel6: TPanel;
    Button1: TButton;
    btn_print: TButton;
    rz_depart: TRzEdit;
    rz_equip: TRzEdit;
    tx_mgtno: TRzEdit;
    rz_assprd: TRzEdit;
    rz_medgrd: TRzEdit;
    rz_rabel: TRzEdit;
    rz_medsep: TRzEdit;
    btn_add: TButton;
    btn_del: TButton;
    btn_save: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure RzBitBtnPatRefreshClick(Sender: TObject);
    procedure acg_fxasdDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure btn_saveClick(Sender: TObject);
    procedure btn_addClick(Sender: TObject);
    procedure btn_delClick(Sender: TObject);
    procedure AdvColumnGrid2CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure tx_mgtnoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tx_mgtnoEnter(Sender: TObject);
    procedure tx_mgtnoExit(Sender: TObject);
    procedure btn_printClick(Sender: TObject);
  private
    { Private declarations }
    Fmgtno: String;
    Fseqno: Integer;

    EIdel: TIdleEvent;

    // 관리번호 컨트에  새롭게 포커스 될때 SelectAll 처리 목적
    procedure OnIdleEditMtgNoSelProc(Sender: TObject; var Done: Boolean);

    procedure ClearForm();


  public
    { Public declarations }
  end;


var
  MngReportF: TMngReportF;

implementation

uses uDM
, GC7MngPrintReport;

const
  FL_OBJECT      = 0;
  FL_MGTNONO     = 1;  
  FL_MGTNOSQ     = 2;
  FL_MODELNM     = 3;  // 물품명
  FL_MGTNADT     = 4;
  FL_MODELSZ     = 5;


{$R *.dfm}


procedure TMngReportF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;



procedure TMngReportF.FormCreate(Sender: TObject);
const
  qry_s00 = 'SELECT a.ACCT_CD, b.ACCT_NM'
    + #13#10'   FROM (SELECT distinct ACCT_CD from GCFXASTT) a join GCCACCTT b'
    + #13#10'       on a.ACCT_CD = b.ACCT_CD';
var
  acct_cd: String;
  sel_idx: Integer;
begin
  if DM.syb.Active then DM.syb.Close();
  cbAcctNm  .Clear();
  cbAcctList.Clear();
  sel_idx := -1;

  DM.syb.SQL.Text := qry_s00;
  try
    DM.syb.Open();

    while not DM.syb.Eof do
    begin
      acct_cd := DM.syb.FieldByName('ACCT_CD').AsString;
      cbAcctNm.Items.Add(acct_cd);
      if (acct_cd = '12350') then
      begin
        sel_idx := cbAcctList.Items.Add(DM.syb.FieldByName('ACCT_NM').AsString);
      end else
        cbAcctList.Items.Add(DM.syb.FieldByName('ACCT_NM').AsString);
      DM.syb.Next;
    end;

    if (sel_idx >= 0) then cbAcctList.ItemIndex := sel_idx;

  finally
    if DM.syb.Active then DM.syb.Close();
  end;

  acg_fxasd.MergeCells(1, 0, 2, 1);
  acg_fxasd.Align := alClient;
  acg_fxasd.Options := acg_fxasd.Options + [goRowSelect];


  ClearForm();
end;

procedure TMngReportF.RzBitBtnPatRefreshClick(Sender: TObject);
const
  qry_s00 = 'select MGTNO, SEQNO, convert(datetime, ACQ_DTE) ACQ_DTE, MODEL_NM, SZ, DEAL_DTE'
    + #13#10'  FROM GCFXASDT where ACCT_CD = IsNull(rTrim(:ACCT_CD), ACCT_CD)'
    + #13#10' order by case when rTrim(DEAL_DTE) is null then 0 else 99999 end, MGTNO, SEQNO';
var
  nRows: Integer;
begin
  acg_fxasd.Clear();
  acg_fxasd.RowCount := 2;

  acg_fxasd.ShowColumnHeaders();
  acg_fxasd.MergeCells(1, 0, 2, 1);

  if DM.syb.Active then DM.syb.Close();

  DM.syb.SQL.Text := qry_s00;
  DM.syb.ParamByName('ACCT_CD').AsString := cbAcctNm.Items.Strings[cbAcctList.ItemIndex];
  try
    DM.syb.Open();
    if Not (DM.syb.Eof) then begin
      acg_fxasd.RowCount := DM.syb.RecordCount + 1;
      nRows := 0;
      while not DM.syb.Eof do
      begin
        Inc(nRows);
        acg_fxasd.Cells[FL_MGTNONO, nRows] := DM.syb.FieldByName('MGTNO'        ).AsString;
        acg_fxasd.Cells[FL_MGTNOSQ, nRows] := DM.syb.FieldByName('SEQNO'        ).AsString;
        acg_fxasd.Cells[FL_MODELNM, nRows] := DM.syb.FieldByName('MODEL_NM'     ).AsString;
        acg_fxasd.Cells[FL_MODELSZ, nRows] := DM.syb.FieldByName('SZ'           ).AsString;
        acg_fxasd.Cells[FL_MGTNADT, nRows] := formatDateTime('yyyy.mm.dd', DM.syb.FieldByName('ACQ_DTE'      ).AsDateTime);
        DM.syb.Next;
      end;
    end;
  finally
    if DM.syb.Active then DM.syb.Close();
  end;
end;

procedure TMngReportF.acg_fxasdDblClickCell(Sender: TObject; ARow, ACol: Integer);
const
  qry_s00 = 'SELECT a.MGTNO, a.SEQNO, convert(datetime, a.ACQ_DTE) ACQ_DTE'
    + #13#10'  , a.ACQ_PRC, b.HOSPI, cm.CODNAME, b.POS'
    + #13#10'  , a.MODEL_NM, a.SZ, DEAL_DTE'
    + #13#10'  , a.VENDOR_CD, vm.VENDOR_NM, IsNull(rTrim(vm.PHONE1), vm.PHONE2) PHONE'
    + #13#10'  , dp.DEPT_NM, ac.ACCT_NM'
    + #13#10'  , mt.WARRANTY, mt.MACHGRADE, mt.LABEL, mt.MACHCODE'
    + #13#10'  FROM GCFXASDT a JOIN  GCFXASTT b on b.MGTNO = a.MGTNO'
    + #13#10'     JOIN  CCDEPART dp ON dp.DEPT_CD = b.ASSET_USE_DEPT'
    + #13#10'     JOIN  GCCACCTT ac ON ac.ACCT_CD = b.ACCT_CD'
    + #13#10'   LEFT JOIN GEVNDIFT vm on vm.VENDOR_CD = a.VENDOR_CD'
    + #13#10'   LEFT JOIN CCCODEST cm on cm.CODEGUBN = "101" AND cm.CCD = b.HOSPI'
    + #13#10'   LEFT JOIN GCFXMRTT mt ON mt.MGTNO = a.MGTNO AND mt.SEQNO = a.SEQNO'
    + #13#10'  WHERE a.MGTNO = :MGTNO and a.SEQNO = :SEQNO';

  qry_s01 = 'SELECT MGDATE, MGSEQ, CHCONTENT, CHRESULT, MACHETC'
    + #13#10'  FROM GCFXMRDT'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO';
var
  mgtno: String;
  seqno, idx: Integer;
begin
  if (ARow <= 0) then Exit;
  mgtno := acg_fxasd.Cells[FL_MGTNONO, ARow];
  seqno := StrToIntDef(acg_fxasd.Cells[FL_MGTNOSQ, ARow], -1);

  if (Trim(mgtno) = '') or (seqno < 0) then Exit;
  ClearForm();

  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := qry_s00;
  DM.syb.ParamByName('MGTNO'    ).AsString  := mgtno;
  DM.syb.ParamByName('SEQNO'    ).AsInteger := seqno;
  try
    DM.syb.Open();
    if DM.syb.RecordCount = 0 then raise Exception.Create('DB Error!!!!') else
    if DM.syb.RecordCount > 1 then raise Exception.Create('DB Error!!!!') else
    begin
      tx_mgtno.Text     := mgtno + '-' + FormatFloat('00', seqno);
      rz_depart.Text    := DM.syb.FieldByName('DEPT_NM'        ).AsString;
      rz_equip.Text     := DM.syb.FieldByName('ACCT_NM'        ).AsString;
      rz_equipnm.Text   := DM.syb.FieldByName('MODEL_NM'       ).AsString;
      rz_acqdt.Text     := FormatDateTime('yyyy.MM.dd', DM.syb.FieldByName('ACQ_DTE'        ).AsDateTime);
      rz_acqsep.Text    := DM.syb.FieldByName('CODNAME'        ).AsString;
      rz_assprd.Text    := DM.syb.FieldByName('WARRANTY'       ).AsString;
      rz_sz.Text        := DM.syb.FieldByName('SZ'             ).AsString;
      rz_acqmon.Text    := FormatFloat('#,##0', DM.syb.FieldByName('ACQ_PRC'        ).AsFloat);
      rz_comp.Text      := DM.syb.FieldByName('VENDOR_NM'      ).AsString;
      rz_medgrd.Text    := DM.syb.FieldByName('MACHGRADE'      ).AsString;
      rz_loc.Text       := DM.syb.FieldByName('POS'            ).AsString;
      rz_rabel.Text     := DM.syb.FieldByName('LABEL'          ).AsString;
      rz_tel.Text       := DM.syb.FieldByName('PHONE'          ).AsString;
      rz_medsep.Text    := DM.syb.FieldByName('MACHCODE'       ).AsString;
    end;
  finally
    if DM.syb.Active then DM.syb.Close();
  end;


  DM.syb.SQL.Text := qry_s01;
  DM.syb.ParamByName('MGTNO'    ).AsString  := mgtno;
  DM.syb.ParamByName('SEQNO'    ).AsInteger := seqno;
  try
    DM.syb.Open();
    if Not (DM.syb.Eof) then begin
      AdvColumnGrid2.RowCount := DM.syb.RecordCount + 1;
      idx := 1;
      repeat
        AdvColumnGrid2.Dates[1, idx] := DM.syb.FieldByName('MGDATE'     ).AsDateTime;
        AdvColumnGrid2.Cells[2, idx] := DM.syb.FieldByName('CHCONTENT'  ).AsString;
        AdvColumnGrid2.Cells[3, idx] := DM.syb.FieldByName('CHRESULT'   ).AsString;
        AdvColumnGrid2.Cells[4, idx] := DM.syb.FieldByName('MACHETC'    ).AsString;

        AdvColumnGrid2.Dates[5, idx] := DM.syb.FieldByName('MGDATE'     ).AsDateTime;
        AdvColumnGrid2.Ints [6, idx] := DM.syb.FieldByName('MGSEQ'      ).AsInteger;
        DM.syb.Next; Inc(idx);
      until DM.syb.Eof; 

    end;
  finally
    if DM.syb.Active then DM.syb.Close();
  end;
  btn_add.Enabled := True;
  btn_save.Enabled := True;
  btn_del.Enabled := True;

  Fmgtno := mgtno;
  Fseqno := seqno;
end;

procedure TMngReportF.ClearForm;
begin
  tx_mgtno.Text     := '';
  rz_depart.Text    := '';
  rz_equip.Text     := '';
  rz_equipnm.Text   := '';
  rz_acqdt.Text     := '';
  rz_acqsep.Text    := '';
  rz_assprd.Text    := '';
  rz_sz.Text        := '';
  rz_acqmon.Text    := '';
  rz_comp.Text      := '';
  rz_medgrd.Text    := '';
  rz_loc.Text       := '';
  rz_rabel.Text     := '';
  rz_tel.Text       := '';
  rz_medsep.Text    := '';

  AdvColumnGrid2.Clear();
  AdvColumnGrid2.RowCount := 2;
  AdvColumnGrid2.ShowColumnHeaders;
end;

procedure TMngReportF.btn_saveClick(Sender: TObject);
const
  qry_s00 = 'SELECT 1 FROM GCFXMRTT'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO';

  qry_i00 = 'INSERT INTO GCFXMRTT(MGTNO, SEQNO, WARRANTY, MACHGRADE, LABEL, MACHCODE)'
    + #13#10'   VALUES(:MGTNO, :SEQNO, :WARRANTY, :MACHGRADE, :LABEL, :MACHCODE)';

  qry_u00 = 'update GCFXMRTT SET'
    + #13#10'       WARRANTY = :WARRANTY'
    + #13#10'     , MACHGRADE = :MACHGRADE'
    + #13#10'     , LABEL = :LABEL'
    + #13#10'     , MACHCODE = :MACHCODE'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO';


  qry_iu0 = 'IF EXISTS(SELECT 1 FROM GCFXMRTT'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO)'
    + #13#10' UPDATE GCFXMRTT SET'
    + #13#10'       WARRANTY = :WARRANTY'
    + #13#10'     , MACHGRADE = :MACHGRADE'
    + #13#10'     , LABEL = :LABEL'
    + #13#10'     , MACHCODE = :MACHCODE'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO'
    + #13#10'ELSE'
    + #13#10' INSERT INTO GCFXMRTT(MGTNO, SEQNO, WARRANTY, MACHGRADE, LABEL, MACHCODE)'
    + #13#10'   VALUES(:MGTNO, :SEQNO, :WARRANTY, :MACHGRADE, :LABEL, :MACHCODE)';


  qry_i01 = 'DECLARE @MGSEQ INTEGER'
    + #13#10'SELECT @MGSEQ = IsNull(MAX(MGSEQ), 0) + 1 FROM GCFXMRDT'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO'
    + #13#10'    AND MGDATE = :MGDATE'
    + #13#10
    + #13#10'INSERT INTO GCFXMRDT(MGTNO, SEQNO, MGDATE, MGSEQ, CHCONTENT, CHRESULT, MACHETC)'
    + #13#10'   VALUES(:MGTNO, :SEQNO, :MGDATE, @MGSEQ, :CHCONTENT, :CHRESULT, :MACHETC)';

  qry_u01 =  'UPDATE GCFXMRDT SET'
    + #13#10'     CHCONTENT = :CHCONTENT'
    + #13#10'   , CHRESULT = :CHRESULT'
    + #13#10'   , MACHETC = :MACHETC'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO'
    + #13#10'    AND MGDATE = :MGDATE and MGSEQ = :MGSEQ';

  qry_d01 = 'DELETE FROM GCFXMRDT'
    + #13#10'  WHERE MGTNO = :MGTNO and SEQNO = :SEQNO'
    + #13#10'    AND MGDATE = :MGDATE and MGSEQ = :MGSEQ';

var
  mgtno: String;
  seqno: Integer;

  nRows: Integer;
begin

  //mgtno := acg_fxasd.Cells[FL_MGTNONO, acg_fxasd.row];
  //seqno := StrToIntDef(acg_fxasd.Cells[FL_MGTNOSQ, acg_fxasd.row], -1);

  {
  DM.syb.SQL.Text := qry_s00;
  DM.syb.ParamByName('MGTNO'      ).AsString  := Fmgtno;
  DM.syb.ParamByName('SEQNO'      ).AsInteger := Fseqno;
  DM.syb.Open();

  if DM.syb.Eof then
    DM.syb.SQL.Text := qry_i00
  else
    DM.syb.SQL.Text := qry_u00;

  ParamAsNullString(DM.syb.ParamByName('WARRANTY'   ), Trim(rz_assprd.Text));
  ParamAsNullString(DM.syb.ParamByName('MACHGRADE'  ), Trim(rz_medgrd.Text));
  ParamAsNullString(DM.syb.ParamByName('LABEL'      ), Trim(rz_rabel.Text));
  ParamAsNullString(DM.syb.ParamByName('MACHCODE'   ), Trim(rz_medsep.Text));
  DM.syb.ParamByName('MGTNO'      ).AsString  := Fmgtno;
  DM.syb.ParamByName('SEQNO'      ).AsInteger := Fseqno;

  DM.syb.ExecSQL();
  }

  DM.Begin_Tranction();
  try
    DM.syb.SQL.Text := qry_iu0;

    ParamAsNullString(DM.syb.ParamByName('WARRANTY'   ), Trim(rz_assprd.Text));
    ParamAsNullString(DM.syb.ParamByName('MACHGRADE'  ), Trim(rz_medgrd.Text));
    ParamAsNullString(DM.syb.ParamByName('LABEL'      ), Trim(rz_rabel.Text));
    ParamAsNullString(DM.syb.ParamByName('MACHCODE'   ), Trim(rz_medsep.Text));
    DM.syb.ParamByName('MGTNO'      ).AsString  := Fmgtno;
    DM.syb.ParamByName('SEQNO'      ).AsInteger := Fseqno;

    DM.syb.ExecSQL();


    for nRows := 1 to AdvColumnGrid2.RowCount - 1 do
    begin
      if AdvColumnGrid2.Cells[1, nRows] = '' then Continue;

      if (AdvColumnGrid2.RowHeights[nRows] = 0) then
      begin
        DM.syb.SQL.Text := qry_d01;

        DM.syb.ParamByName('MGTNO'      ).AsString  := Fmgtno;
        DM.syb.ParamByName('SEQNO'      ).AsInteger := Fseqno;

        ParamAsNullDateTime(DM.syb.ParamByName('MGDATE'     ), 'yyyy.MM.dd', AdvColumnGrid2.Dates[5, nRows]);
        ParamAsNullInteger (DM.syb.ParamByName('MGSEQ'      ), AdvColumnGrid2.Ints[6, nRows]);
      end else
      if (AdvColumnGrid2.Ints[6, nRows] = 0) then
      begin
        DM.syb.SQL.Text := qry_i01;
        DM.syb.ParamByName('MGTNO'      ).AsString  := Fmgtno;
        DM.syb.ParamByName('SEQNO'      ).AsInteger := Fseqno;

        ParamAsNullDateTime(DM.syb.ParamByName('MGDATE'     ), 'yyyy.MM.dd', AdvColumnGrid2.Dates[1, nRows]);
        ParamAsNullString  (DM.syb.ParamByName('CHCONTENT'  ), AdvColumnGrid2.Cells[2, nRows]);
        ParamAsNullString  (DM.syb.ParamByName('CHRESULT'   ), AdvColumnGrid2.Cells[3, nRows]);
        ParamAsNullString  (DM.syb.ParamByName('MACHETC'    ), AdvColumnGrid2.Cells[4, nRows]);
      end else
      begin
        DM.syb.SQL.Text := qry_u01;
        DM.syb.ParamByName('MGTNO'      ).AsString  := Fmgtno;
        DM.syb.ParamByName('SEQNO'      ).AsInteger := Fseqno;

        ParamAsNullDateTime(DM.syb.ParamByName('MGDATE'     ), 'yyyy.MM.dd', AdvColumnGrid2.Dates[1, nRows]);
        ParamAsNullInteger (DM.syb.ParamByName('MGSEQ'      ), AdvColumnGrid2.Ints[6, nRows]);
        ParamAsNullString  (DM.syb.ParamByName('CHCONTENT'  ), AdvColumnGrid2.Cells[2, nRows]);
        ParamAsNullString  (DM.syb.ParamByName('CHRESULT'   ), AdvColumnGrid2.Cells[3, nRows]);
        ParamAsNullString  (DM.syb.ParamByName('MACHETC'    ), AdvColumnGrid2.Cells[4, nRows]);
      end;
      DM.syb.ExecSQL();
    end;
    DM.Commit_Tranction();
    ShowMessage('저장 완료!');
    ClearForm();

    Fmgtno := '';
    Fseqno := 0;
    btn_add.Enabled := False;
    btn_save.Enabled := False;
    btn_del.Enabled := False;

  except
    DM.Rollback_Tranction();
  end;
end;

procedure TMngReportF.btn_addClick(Sender: TObject);
begin
  AdvColumnGrid2.InsertRows(1, 1);
end;

procedure TMngReportF.btn_delClick(Sender: TObject);
begin
  AdvColumnGrid2.RowHeights[AdvColumnGrid2.Row] := 0;
end;

procedure TMngReportF.AdvColumnGrid2CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
  if (ARow > 0) and (Acol = 1) then
    CanEdit := AdvColumnGrid2.Ints[6, ARow] = 0;
end;

procedure TMngReportF.tx_mgtnoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  idx: Integer;
  msno: String;
begin
  //Label2.Caption := tx_mgtno.Text;
  msno := tx_mgtno.Text;
  for idx := 1 to acg_fxasd.RowCount - 1 do
  begin
    if (acg_fxasd.Cells[FL_MGTNONO, idx] >= msno) then
    begin
      acg_fxasd.LockUpdate := True;
      try
        acg_fxasd.Row := idx;
        acg_fxasd.TopRow := idx;
      finally
        acg_fxasd.LockUpdate := False;
      end;
        break;
    end;
  end;
end;

procedure TMngReportF.tx_mgtnoEnter(Sender: TObject);
begin
  if Not Assigned(EIdel) then
  begin
    EIdel := Application.OnIdle;
    Application.OnIdle := Self.OnIdleEditMtgNoSelProc;
  end;
end;

procedure TMngReportF.OnIdleEditMtgNoSelProc(Sender: TObject;
  var Done: Boolean);
begin
  tx_mgtno.SelectAll;
  Application.OnIdle := EIdel;
  EIdel := Nil;
end;

procedure TMngReportF.tx_mgtnoExit(Sender: TObject);
begin
  if (Fmgtno <> '') and (Fseqno > 0) then
  begin
    tx_mgtno.Text := Fmgtno + '-' + FormatFloat('00', Fseqno);
  end;
    
end;

procedure TMngReportF.btn_printClick(Sender: TObject);
begin
//
  Application.CreateForm(TMngPrint, MngPrint);
  MngPrint.DS1.DatabaseName := DM.sybdb.DatabaseName;
  MngPrint.DS1.SQL.Text := 'SELECT a.MGTNO, a.SEQNO, convert(datetime, a.ACQ_DTE) ACQ_DTE'
    + #13#10'  , a.ACQ_PRC, b.HOSPI, cm.CODNAME, b.POS'
    + #13#10'  , a.MODEL_NM, a.SZ, DEAL_DTE'
    + #13#10'  , a.VENDOR_CD, vm.VENDOR_NM, IsNull(rTrim(vm.PHONE1), vm.PHONE2) PHONE'
    + #13#10'  , dp.DEPT_NM, ac.ACCT_NM'
    + #13#10'  , mt.WARRANTY, mt.MACHGRADE, mt.LABEL, mt.MACHCODE'
    + #13#10'  , md.MGDATE, md.MGSEQ, md.CHCONTENT, md.CHRESULT, md.MACHETC'
    + #13#10'  , dp.DEPT_NM, ac.ACCT_CD'
    + #13#10'  FROM GCFXASDT a JOIN  GCFXASTT b on b.MGTNO = a.MGTNO'
    + #13#10'     JOIN  CCDEPART dp ON dp.DEPT_CD = b.ASSET_SENTA_DEPT'
    + #13#10'     JOIN  GCCACCTT ac ON ac.ACCT_CD = b.ACCT_CD'
    + #13#10'   LEFT JOIN GEVNDIFT vm on vm.VENDOR_CD = a.VENDOR_CD'
    + #13#10'   LEFT JOIN CCCODEST cm on cm.CODEGUBN = "101" AND cm.CCD = b.HOSPI'
    + #13#10'   LEFT JOIN GCFXMRTT mt ON mt.MGTNO = a.MGTNO AND mt.SEQNO = a.SEQNO'
    + #13#10'   JOIN GCFXMRDT md ON md.MGTNO = a.MGTNO AND md.SEQNO = a.SEQNO'
    + #13#10'  WHERE b.ACCT_CD = :ACCT_CD'
    + #13#10'    AND a.MGTNO = IsNull(:MGTNO, a.MGTNO) and a.SEQNO = IsNull(:SEQNO, a.SEQNO)';
  MngPrint.DS1.ParamByName('ACCT_CD').AsString := cbAcctNm.Items.Strings[cbAcctList.ItemIndex];
  ParamAsNullString (MngPrint.DS1.ParamByName('MGTNO'), Fmgtno);
  ParamAsNullInteger(MngPrint.DS1.ParamByName('SEQNO'), Fseqno);
  MngPrint.DS1.Open;
  MngPrint.QuickRep1.Preview;
end;

end.
