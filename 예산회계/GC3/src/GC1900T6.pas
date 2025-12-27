(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 :
   작  성  자 :
   프로그램명 : GC1900S6 - 현금출납장
   관련 TABLE : 1. GCSLIPFT (전표)
   개      요 : 1. 계정에 대한 전표내역을 조회
   사용 RPC   : <DA서버 : gca_d_02.sql>
                  1. gca_sel_GCSLIPFT_ACCN - RPC Stubs호출
   특기사항   : 월계, 누계를 그리드에 보여줘야 함..

   수  정  일 :
   수  정  자 :
   수정  내용 :
 =============================================================================*)
unit GC1900T6;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Grids, ComCtrls, StdCtrls, Buttons, Db, DBClient, ExtCtrls,Mask, Menus;

type
  TGC1900S6 = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    sgd_data: TStringGrid;
    Panel3: TPanel;
    bbt_exit: TBitBtn;
    Label7: TLabel;
    bbt_Excel: TBitBtn;
    dtp_from_dte: TDateTimePicker;
    dtp_to_dte: TDateTimePicker;
    ed_hospi: TEdit;
    combx_hospi: TComboBox;
    bbt_select: TBitBtn;
    bbt_print1: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_selectClick(Sender: TObject);
    procedure sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure bbt_print2Click(Sender: TObject);
    procedure combx_hospiChange(Sender: TObject);
    procedure ed_hospiChange(Sender: TObject);
    procedure bbt_exitClick(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC1900S6: TGC1900S6;

implementation

uses mUtils, GCCommon, GCCMNDMT, GC1900B4, GC1900B8;

{$R *.DFM}

procedure TGC1900S6.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGC1900S6.FormShow(Sender: TObject);
var
  sCodeNm : String;
begin
  sgd_data.Cells[1,0] := '회계일자';
  sgd_data.Cells[2,0] := '전표번호';
  sgd_data.Cells[3,0] := '적요';
  sgd_data.Cells[4,0] := '지급처';
  sgd_data.Cells[5,0] := '수입';
  sgd_data.Cells[6,0] := '지출';
  sgd_data.Cells[7,0] := '잔액';

  dtp_from_dte.Date   := StrToDate(gSysDate);
  dtp_to_dte.Date     := dtp_from_dte.Date;


  with GCCmnDMS do
  begin
    CDSet18.DisableConstraints;
    CDSet18.First;
    while Not(CDSet18.Eof) do     //사업장 콤보박스에 정보
    begin
      sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ','R')
               + CDSet18.FieldByName('CCD').Value;
      combx_hospi.Items.Append(sCodeNm);
      CDSet18.Next;
    end;
    CDSet18.EnableConstraints;


 end;  //end-with




end;

procedure TGC1900S6.bbt_selectClick(Sender: TObject);
var
   rc   : LongInt;
   iLp  : Integer;
   fAmt, fMDSum, fMCSum, fDSum, fCSum : Double;
   sOldMM : String;
   vhospi ,
   vfis_dte ,
   vslp_cd ,
   vbil_no ,
   vslpno ,
   vd_mony ,
   vc_mony ,
   vremainder ,
   vd_title ,
   vc_title ,
   vtitle ,
   vvendor : Variant;
begin
  ClearStringGrid(sgd_data,2);
  bbt_print1.Enabled := False;

  sOldMM := '';
  fMDSum := 0;
  fMCSum := 0;
  fDSum  := 0;
  fCSum  := 0;
  fAmt   := 0;

  ClearStringGrid(sgd_data,2);

//  Screen.Cursor := crHourGlass;
  ShowWait(001);  (* 작업처리 표시화면 show *)
  Application.ProcessMessages;

  (*서버위치 : gca_d_02_c.pas  (gca_d_02.sql) *)
  {rc := gca_sel_GCSLIPFT_ACCN(ed_hospi.Text ,
                              FormatDateTime('YYYYMMDD', dtp_from_dte.Date)   ,
                              FormatDateTime('YYYYMMDD', dtp_to_dte.Date)   ,
                              vhospi ,
                              vfis_dte ,
                              vslp_cd ,
                              vbil_no ,
                              vslpno ,
                              vd_mony ,
                              vc_mony ,
                              vremainder ,
                              vd_title ,
                              vc_title ,
                              vtitle ,
                              vvendor);} //2002-07-10 ksh

  if RpcCallNoError(Sel, rc, 'gca_sel_GCSLIPFT_ACCN', RpcErrorMsg) then
  begin

    for iLp := 0 to rc-1 do
    begin
      if vfis_dte[iLp] <> '00' then
      begin
        if (Copy(vfis_dte[iLp],1,6) <> sOldMM) then
          begin
            if sOldMM <> '' then
            begin   (* 소계 출력 *)
              sgd_data.RowCount := sgd_data.RowCount+1;
              sgd_data.Cells[3,sgd_data.RowCount-1] := FormatMaskText('####-##;0;', sOldMM) + '  월계';
              sgd_data.Cells[5,sgd_data.RowCount-1] := FormatFloat('#,##0', fMDSum);
              sgd_data.Cells[6,sgd_data.RowCount-1] := FormatFloat('#,##0', fMCSum);

              sgd_data.RowCount := sgd_data.RowCount+1;
              sgd_data.Cells[3,sgd_data.RowCount-1] := FormatMaskText('####-##;0;', sOldMM) +'  누계';
              sgd_data.Cells[5,sgd_data.RowCount-1] := FormatFloat('#,##0', fDSum);
              sgd_data.Cells[6,sgd_data.RowCount-1] := FormatFloat('#,##0', fCSum);
              sgd_data.Cells[7,sgd_data.RowCount-1] := FormatFloat('#,##0', fAmt);
              fMDSum := 0;
              fMCSum := 0;

              if Copy(vfis_dte[iLp], 1,4) <> Copy(sOldMM,1,4) then
              begin
                fDSum := 0;
                fCsum := 0;

                if (vc_mony[iLp] > 0) then fCsum := fAmt
                else if (vd_mony[iLp] > 0) then fDsum := fAmt ;
              end;
            end;
            sOldMM := Copy(vfis_dte[iLp],1,6);
         end;
      end;

      if sgd_data.Cells[3,1] <> '' then
         sgd_data.RowCount := sgd_data.RowCount+1;

      if vfis_dte[iLp] <> '00' then
      begin
        sgd_data.Cells[1,sgd_data.RowCount-1] := FormatMaskText('####-##-##;0;', vfis_dte[iLp]);
        fMDSum := fMDSum + To_Number(vd_mony[iLp]);
        fMCSum := fMCSum + To_Number(vc_mony[iLp]);
      end;

      (* Data Display *)
      sgd_data.Cells[2,sgd_data.RowCount-1] := vslpno[iLp];
      sgd_data.Cells[3,sgd_data.RowCount-1] := vtitle[iLp];
      sgd_data.Cells[4,sgd_data.RowCount-1] := vvendor[iLp];
      sgd_data.Cells[5,sgd_data.RowCount-1] := FormatFloat('#,##0', To_Number(vd_mony[iLp]));
      sgd_data.Cells[6,sgd_data.RowCount-1] := FormatFloat('#,##0', To_Number(vc_mony[iLp]));
      fAmt := fAmt + To_Number(vremainder[iLp]);
      sgd_data.Cells[7,sgd_data.RowCount-1] := FormatFloat('#,##0', fAmt);

      fDSum  := fDsum  + To_Number(vd_mony[iLp]);
      fCSum  := fCSum  + To_Number(vc_mony[iLp]);

    end;
    StatusBar1.SimpleText := '조회건수 총' + IntToStr(rc) + ' 건';
  end;

  (* 마지막 소계 출력 *)
  if sOldMM <> '' then
  begin
    sgd_data.RowCount := sgd_data.RowCount+1;
    sgd_data.Cells[3,sgd_data.RowCount-1] := FormatMaskText('####-##;0;', sOldMM) + '  월계';
    sgd_data.Cells[5,sgd_data.RowCount-1] := FormatFloat('#,##0', fMDSum);
    sgd_data.Cells[6,sgd_data.RowCount-1] := FormatFloat('#,##0', fMCSum);

    sgd_data.RowCount := sgd_data.RowCount+1;
    sgd_data.Cells[3,sgd_data.RowCount-1] := FormatMaskText('####-##;0;', sOldMM) + '  누계';
    sgd_data.Cells[5,sgd_data.RowCount-1] := FormatFloat('#,##0', fDSum);
    sgd_data.Cells[6,sgd_data.RowCount-1] := FormatFloat('#,##0', fCSum);
    sgd_data.Cells[7,sgd_data.RowCount-1] := FormatFloat('#,##0', fAmt);
  end;

  HideWait;  (*작업처리표시화면 Free*)
  bbt_print1.Enabled := True;
  //  Screen.Cursor := crDefault;

end;

procedure TGC1900S6.sgd_dataDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
 TW: integer;
begin
  (* 컬럼들의 left, center, right 정렬하기 *)
  with sgd_data.Canvas do
  begin
    if Pos('월계', sgd_data.Cells[3,ARow]) > 0 then
    begin
       Brush.color := $00DADADA;
       Font.Color  := clBlack;
    end;
    if Pos('누계', sgd_data.Cells[3,ARow]) > 0 then
    begin
       Brush.color := $00BADADA;
       Font.Color  := clBlack;
    end;
       
    FillRect(Rect);
    TW := TextWidth(sgd_data.Cells[ACol, ARow]);

    if ARow = 0  then  //title행은 중앙 정렬
       TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top+2, sgd_data.Cells[ACol,ARow])
    else
      begin
        if ACol in  [5,6,7] then    //금액은 오른쪽 정렬
          TextOut(Rect.Right - TW - 2, Rect.Top+2, sgd_data.Cells[ACol,ARow])
        else if ACol = 1 then      //회계일 중앙정렬
          TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top+2, sgd_data.Cells[ACol,ARow])
        else  TextOut(Rect.Left+2, Rect.Top+2, sgd_data.Cells[ACol,ARow]);
      end;
  end;

end;

procedure TGC1900S6.bbt_print2Click(Sender: TObject);
begin
  try
    ShowWait(001);  (* 작업처리 표시화면 show *)
    Application.ProcessMessages;

    GC1900R8 := TGC1900R8.Create(Application);
    with GC1900R8.EP_1.SelectRPC.Params do
    begin
       GC1900R8.CDSet1.Close;
       GC1900R8.qrlbl_Term.Caption     := DateToStr(dtp_from_dte.Date) + ' - ' +
                                          DateToStr(dtp_to_dte.Date);
       GC1900R8.qrlbl_hospi.Caption    := Copy(combx_hospi.Text,1,50);

       ParamByName('i_from_dte').Value := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
       ParamByName('i_to_dte').Value   := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
       ParamByName('i_hospi').Value    := ed_hospi.Text;   //사업장
    end;
    GC1900R8.CDSet1.Open;
    HideWait;  (*작업처리표시화면 Free*)
    if GC1900R8.CDSet1.Eof then
       MessageDlg('출력자료가 없습니다.', mtWarning, [mbOK],0)
    else GC1900R8.QuickRep1.PreviewModal;

  finally
    GC1900R8.CDSet1.CLose;
    GC1900R8.QuickRep1.Free;
    GC1900R8.Free;
    GC1900R8 := nil;
    Application.ProcessMessages;
  end;

end;

procedure TGC1900S6.combx_hospiChange(Sender: TObject);
begin
  ed_hospi.Text := TRim(Copy(combx_hospi.Text,51,10));
end;

procedure TGC1900S6.ed_hospiChange(Sender: TObject);
var
  i : Integer;
begin
  combx_hospi.ItemIndex := -1;
//계정과목 표시
  for i := 0 to combx_hospi.Items.Count -1 do
  begin
    if ed_hospi.Text = Copy(combx_hospi.Items.Strings[i], 51, 10) then
    begin
      combx_hospi.ItemIndex := i;  break;
    end;
  end;
end;

procedure TGC1900S6.bbt_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC1900S6.bbt_ExcelClick(Sender: TObject);
begin
  sgd_Data.ColCount := 13;
  GridToExcel(sgd_Data);
  sgd_Data.ColCount := 9;
end;

procedure TGC1900S6.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_RETURN then PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

end.
