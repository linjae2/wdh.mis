unit GC5320T2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  StdCtrls, Buttons, DBCtrls, ComCtrls, ExtCtrls, Grids;

type
  TGC5320S2 = class(TForm)
    pn_cond: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    UpDown1: TUpDown;
    pn_job: TPanel;
    bbt_Exit: TBitBtn;
    sgd_data1: TStringGrid;
    ed_YR: TEdit;
    ed_Dept: TEdit;
    combx_Dept: TComboBox;
    bbt_select: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ed_DeptChange(Sender: TObject);
    procedure combx_DeptChange(Sender: TObject);
    procedure bbt_selectClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_ExitClick(Sender: TObject);
    procedure sgd_data1DrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GC5320S2: TGC5320S2;

implementation

uses GCCommon, gca_d_02_c, gca_d_05_c;
{$R *.DFM}

procedure TGC5320S2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TGC5320S2.FormShow(Sender: TObject);
var
  sCodeNm : String;
  rc ,  iRows : LongInt;
  vDEPT_CD,
  vDEPT_NM,
  vDEPT_ENGNM,
  vHSP_CLS,
  vDEPT_RNK,
  vDEPT_PLACE,
  vSUP_DEPT_CD,
  vDEPT_LEVEL,
  vACT_UNT_YN,
  vDP_YN,
  vDPCD,
  vPRSGWCD,
  vTRND_YN,
  vAS_DPCD,
  vAS_DP_SEQ,
  vAS_FC_CL,
  vPRTH_SEQ,
  vPHONE,
  vCHA_DEPT_CD,
  vCHA_DTE,
  vFACOM_CD,
  vGA_YN,
  vGC_YN,
  vGE_YN,
  vREGDTE,
  vREG_USR,
  vEDIT_DT,
  vEDIT_ID,
  vARTICLE_YN,
  vGAR_DTE : Variant;
  iLp : Integer;
begin

  sgd_data1.Cells[1, 0]  := '부서명';
  sgd_data1.Cells[2, 0]  := '의료기기명';
  sgd_data1.Cells[3, 0]  := '신청수량';
  sgd_data1.Cells[4, 0]  := '화폐구분';
  sgd_data1.Cells[5, 0]  := '신청금액';
  sgd_data1.Cells[6, 0]  := '신청금액(천원)';
  sgd_data1.Cells[7, 0]  := '진행상황';
  sgd_data1.Cells[8, 0]  := '신청구매요구번호';
  sgd_data1.Cells[9, 0]  := '예산합의번호';
  sgd_data1.Cells[10, 0] := '합의일자';
  sgd_data1.Cells[11, 0] := '합의수량';
  sgd_data1.Cells[12, 0] := '합의금액';
  sgd_data1.Cells[13, 0] := '의공구매요구번호';
  sgd_data1.Cells[14, 0] := '물품번호';
  sgd_data1.Cells[15, 0] := '승인수량';
  sgd_data1.Cells[16, 0] := '접수번호';
  sgd_data1.Cells[17, 0] := '계약번호';
  sgd_data1.Cells[18, 0] := '자산번호';
  combx_Dept.Items.Clear;

  //서버위치 : gca_d_02_c.pas  부서코드.코드명을 읽어서 조건콤보박스에 설정함*/
  rc := gca_sel_CCDEPART( iRows,
                       vDEPT_CD,
                       vDEPT_NM,
                       vDEPT_ENGNM,
                       vHSP_CLS,
                       vDEPT_RNK,
                       vDEPT_PLACE,
                       vSUP_DEPT_CD,
                       vDEPT_LEVEL,
                       vACT_UNT_YN,
                       vDP_YN,
                       vDPCD,
                       vPRSGWCD,
                       vTRND_YN,
                       vAS_DPCD,
                       vAS_DP_SEQ,
                       vAS_FC_CL,
                       vPRTH_SEQ,
                       vPHONE,
                       vCHA_DEPT_CD,
                       vCHA_DTE,
                       vFACOM_CD,
                       vGA_YN,
                       vGC_YN,
                       vGE_YN,
                       vREGDTE,
                       vREG_USR,
                       vEDIT_DT,
                       vEDIT_ID,
                       vARTICLE_YN,
                       vGAR_DTE) ;

  if RPCCallNoError(SEL , rc, 'gca_sel_CCCDEPART', RPCErrorMsg) then
  begin
    for iLp := 0 to (rc-1) do
    begin
      sCodeNm := StrPAD(vDEPT_NM[iLp], 60,' ','R')
                       + vDEPT_CD[iLp];
      combx_Dept.Items.Append(sCodeNm);
    end;
  end;

  ed_YR.Text := Copy(DateToStr(Date), 1,4);
end;

procedure TGC5320S2.ed_DeptChange(Sender: TObject);
var
 i : Integer;
begin
  combx_Dept.ItemIndex := -1;
//부서 표시
  for i := 0 to combx_Dept.Items.Count -1 do
  begin
    if Trim(ed_Dept.Text) = Trim(Copy(combx_Dept.Items.Strings[i], 61, 10)) then
    begin
      combx_Dept.ItemIndex := i;  break;
    end;
  end;
end;

procedure TGC5320S2.combx_DeptChange(Sender: TObject);
begin
  ed_Dept.Text := Trim(Copy(combx_Dept.Text, 61,10));
end;

procedure TGC5320S2.bbt_selectClick(Sender: TObject);
var
  rc, iRows : LongInt;
  iLp : Integer;
  vFIS_YR,                   (*회계년도   *)
  vCOST_UNT,                 (*부서       *)
  vCOST_NM,                  (*부서명     *)
  vHOSPI,                    (*사업장     *)
  vHOSPI_NM,                 (*사업장명   *)
  vPRIOR_SEQ,                (*신청등급   *)
  vRNK,                      (*의공등급   *)
  vMED_EQUIP_NM,             (*의료기기명 *)
  vCUR_CD,                   (*화폐구분   *)
  vQTY,                      (*신청수량   *)
  vREQ_MONY,                 (*신청금액   *)
  vALLO_MONY,                (*신청금액(원)*)
  vBUY_REQ_NO,               (*신청구매번호 *)
  vCONT_CD,                  (*계약코드   *)
  vREASON,                   (*신청사유   *)
  vPURPOSE,                  (*용도       *)
  vCOMMENTS,                 (*비고       *)
  vSTATUS,                   (*진행상태   *)
  vBUD_AGRE_NO,              (*합의번호   *)
  vBUD_DTE,                  (*합의일자   *)
  vAGRE_QTY,                 (*합의수량   *)
  vAGRE_MONY,                (*합의금액   *)
  vMTR_NO,                   (*물품코드   *)
  vAUTH_QTY,                 (*승인수량   *)
  vMSG_REQ_NO,               (*의공구매번호*)
  vACPT_NO,                  (*접수번호   *)
  vCNSLT_NO,                 (*품의번호   *)
  vBID_NO,                   (*입찰번호   *)
  vCONT_NO,                  (*계약번호   *)
  vPUTIN_NO,                 (*입고번호   *)
  vMGTNO : Variant;          (*자산번호   *)
begin

  {rc := 0;
  iRows := 0;

  ClearStringGrid(sgd_Data1, 2);
  ShowWait(001);
  Application.ProcessMessages;

  rc :=  geb_sel_GEBRCMST04(ed_YR.Text ,
                           ed_Dept.Text,
                           irows,
                           vFIS_YR,                   (*회계년도   *)
                           vCOST_UNT,                 (*부서       *)
                           vCOST_NM,                  (*부서명     *)
                           vHOSPI,                    (*사업장     *)
                           vHOSPI_NM,                 (*사업장명   *)
                           vPRIOR_SEQ,                (*신청등급   *)
                           vRNK,                      (*의공등급   *)
                           vMED_EQUIP_NM,             (*의료기기명 *)
                           vCUR_CD,                   (*화폐구분   *)
                           vQTY,                      (*신청수량   *)
                           vREQ_MONY,                 (*신청금액   *)
                           vALLO_MONY,                (*신청금액(원)*)
                           vBUY_REQ_NO,               (*신청구매번호 *)
                           vCONT_CD,                  (*계약코드   *)
                           vREASON,                   (*신청사유   *)
                           vPURPOSE,                  (*용도       *)
                           vCOMMENTS,                 (*비고       *)
                           vSTATUS,                   (*진행상태   *)
                           vBUD_AGRE_NO,              (*합의번호   *)
                           vBUD_DTE,                  (*합의일자   *)
                           vAGRE_QTY,                 (*합의수량   *)
                           vAGRE_MONY,                (*합의금액   *)
                           vMTR_NO,                   (*물품코드   *)
                           vAUTH_QTY,                 (*승인수량   *)
                           vMSG_REQ_NO,               (*의공구매번호*)
                           vACPT_NO,                  (*접수번호   *)
                           vCNSLT_NO,                 (*품의번호   *)
                           vBID_NO,                   (*입찰번호   *)
                           vCONT_NO,                  (*계약번호   *)
                           vPUTIN_NO,                 (*입고번호   *)
                           vMGTNO);                   (*자산번호   *)


  if RPCCallNoError(SEL , rc, 'geb_sel_GEBRCMST04', RPCErrorMsg) then
  begin
    sgd_data1.RowCount := rc +1;
    for iLp := 0 to (rc-1) do
    begin
      sgd_data1.Cells[1, iLp+1]  := vCOST_NM[iLp] ;                                         (*부서명        *)
      sgd_data1.Cells[2, iLp+1]  := vMED_EQUIP_NM[iLp] ;                                    (*의료기기명    *)
      sgd_data1.Cells[3, iLp+1]  := FormatFloat('#,##0', To_Number(vQTY[iLp]));             (*신청수량*)
      sgd_data1.Cells[4, iLp+1]  := vCUR_CD[iLp];                                           (*화폐구분      *)
      sgd_data1.Cells[5, iLp+1]  := FormatFloat('#,##0', To_Number(vREQ_MONY[iLp]));        (*신청금액*)
      sgd_data1.Cells[6, iLp+1]  := FormatFloat('#,##0', To_Number(vALLO_MONY[iLp]));       (*신청금액(천원)*)
      sgd_data1.Cells[7, iLp+1]  := vSTATUS[iLp];                                           (*진행상황      *)
      sgd_data1.Cells[8, iLp+1]  := vBUY_REQ_NO[iLp];                                       (*신청구매요구번호 *)
      sgd_data1.Cells[9, iLp+1]  := vBUD_AGRE_NO[iLp];                                      (*예산합의번호  *)
      sgd_data1.Cells[10, iLp+1] := vBUD_DTE[iLp];                                (*합의일자      *)
      sgd_data1.Cells[11, iLp+1] := FormatFloat('#,##0', To_Number(vAGRE_QTY[iLp]));        (*합의수량      *)
      sgd_data1.Cells[12, iLp+1] := FormatFloat('#,##0', To_Number(vAGRE_MONY[iLp]));       (*합의금액      *)
      sgd_data1.Cells[13, iLp+1] := vMSG_REQ_NO[iLp];                                       (*의공구매요구번호*)
      sgd_data1.Cells[14, iLp+1] := vMTR_NO[iLp];                                           (*물품번호      *)
      sgd_data1.Cells[15, iLp+1] := FormatFloat('#,##0', To_Number(vAUTH_QTY[iLp]));        (*승인수량      *)
      sgd_data1.Cells[16, iLp+1] := vACPT_NO[iLp];                                          (*접수번호      *)
      sgd_data1.Cells[17, iLp+1] := vCONT_NO[iLp];                                          (*계약번호      *)
      sgd_data1.Cells[18, iLp+1] := vMGTNO[iLp];                                            (*자산번호      *)
    end;
  end
  else if rc = 0 then
  begin
    HideWait;
    MessageDlg('조회자료가 없습니다', mtInformation, [mbOK], 0);
  end;
  HideWait;
  }
end;

procedure TGC5320S2.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5320S2.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC5320S2.sgd_data1DrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
 TW: integer;
begin
  (* 컬럼들의 left, center, right 정렬하기 *)
  with sgd_data1.Canvas do
  begin
    FillRect(Rect);
    TW := TextWidth(sgd_data1.Cells[ACol, ARow]);

    if ARow = 0  then  //title행은 중앙 정렬
       TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top+2, sgd_data1.Cells[ACol, ARow])
    else
      begin
        if ACol in [3,5,6,11,12,15] then    //금액란은 오른쪽정렬
          TextOut(Rect.Right - TW - 2, Rect.Top+2, sgd_data1.Cells[ACol, ARow])
        else                                //그외왼쪽정렬
          TextOut(Rect.Left+2, Rect.Top+2, sgd_data1.Cells[ACol, ARow]);
      end;
  end;



  {sgd_data1.Cells[1, 0]  := '부서명';
  sgd_data1.Cells[2, 0]  := '의료기기명';
  sgd_data1.Cells[3, 0]  := '신청수량';
  sgd_data1.Cells[4, 0]  := '화폐구분';
  sgd_data1.Cells[5, 0]  := '신청금액';
  sgd_data1.Cells[6, 0]  := '신청금액(천원)';
  sgd_data1.Cells[7, 0]  := '진행상황';
  sgd_data1.Cells[8, 0]  := '신청구매요구번호';
  sgd_data1.Cells[9, 0]  := '예산합의번호';
  sgd_data1.Cells[10, 0] := '합의일자';
  sgd_data1.Cells[11, 0] := '합의수량';
  sgd_data1.Cells[12, 0] := '합의금액';
  sgd_data1.Cells[13, 0] := '의공구매요구번호';
  sgd_data1.Cells[14, 0] := '물품번호';
  sgd_data1.Cells[15, 0] := '승인수량';
  sgd_data1.Cells[16, 0] := '접수번호';
  sgd_data1.Cells[17, 0] := '계약번호';
  sgd_data1.Cells[18, 0] := '자산번호'; }

end;

end.
