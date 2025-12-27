(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 : 1999
   작  성  자 : 이창남
   프로그램명 : GC3190T : 각종보고서 출력관리
   관련 TABLE :
   개      요 :
   사용 RPC   :
   수  정  일 :
   수  정  자 :
   수정  내용 :
 =============================================================================*)
unit GC3190T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   ComCtrls,
   Buttons,
   ExtCtrls,
   Spin,
   quickrpt,
   DBCtrls;

type
   TGC3190S = class(TForm)
      Panel1: TPanel;
      RGroup1: TRadioGroup;
      GBox1: TGroupBox;
      dtp_from: TDateTimePicker;
      dtp_to: TDateTimePicker;
      Label1: TLabel;
      Label2: TLabel;
      ed_hospi: TEdit;
      Label6: TLabel;
      dblcombx_hospi: TDBLookupComboBox;
      Bevel1: TBevel;
      Panel4: TPanel;
      bbt_print: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_Excel: TBitBtn;
      bbtnDateSelector: TBitBtn;
      procedure bbt_exitClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ed_hospiChange(Sender: TObject);
      procedure dblcombx_hospiClick(Sender: TObject);
      procedure RGroup1Click(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3190S: TGC3190S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   GC3730B,
   GC3740B,
   GC3750B,
   GC3760B,
   GC3780B;

{$R *.DFM}

procedure TGC3190S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC3190S.bbt_printClick(Sender: TObject);
var
   iRtn: Longint;
   sToDte, sFromDte: string;
   sTerm: string;
begin
   if dtp_from.Date > dtp_to.Date then
   begin
      MessageDlg('종료일이 시작일보다 작습니다!', mtInformation, [mbOK], 0);
      dtp_from.Date := dtp_to.Date;
      dtp_from.SetFocus;
      Exit;
   end;

   (* 출력레포트에 표시될 출력대상기간 *)
   sTerm := DateToStr(dtp_from.Date) + ' ~ ' + DateToStr(dtp_to.Date);
   (* RPC조회조건에 들어갈 시작일-종료일 *)
   sFromDte := FormatDateTime('YYYYMMDD', dtp_from.Date);
   sToDte := FormatDateTime('YYYYMMDD', dtp_to.Date);

   Screen.Cursor := crHourGlass;
   case RGroup1.ItemIndex of
      -1:
         begin
            MessageDlgTimer('출력물을 선택하십시요.');
            Screen.Cursor := crDefault;
            Exit;
         end;
      0:                                          // 결의일자별 수입이자명세서
         begin
            GC3730R := TGC3730R.Create(Application);
            with GC3730R do
            begin
               qrme_term.Lines.Text := sTerm;
               iRtn := MakeData(FormatDateTime('YYYYMMDD', dtp_from.Date),
                  FormatDateTime('YYYYMMDD', dtp_to.Date),
                  Trim(ed_hospi.Text));
               Screen.Cursor := crDefault;
               if iRtn > 0 then
                  QuickRep1.PreViewModal
               else
                  if iRtn = 0 then
                  MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0);
               Free;
            end;
         end;
      1:                                          // 예치기관별 수입이자명세서
         begin
            GC3740R := TGC3740R.Create(Application);
            with GC3740R.CDSet1 do
            begin
               GC3740R.qrme_term.Lines.Clear;
               GC3740R.qrme_term.Lines.Text := sTerm;

               Close;
               Parameters.ParamByName('i_FIS_DTE1').Value := sFromDte;
               Parameters.ParamByName('i_FIS_DTE2').Value := sToDte;
               Parameters.ParamByName('i_HOSPI').Value := Trim(ed_hospi.Text);
               Open;

               Screen.Cursor := crDefault;
               if Eof then
                  MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0)
               else
                  GC3740R.QuickRep1.PreViewModal;
               GC3740R.Close;
            end;

            GC3740R.free;
         end;

      2:                                          // 원천납부세액명세서
         begin
            GC3760R := TGC3760R.create(Application);
            with GC3760R.CDSet1 do
            begin
               GC3760R.qrme_term.Lines.Clear;
               GC3760R.qrme_Term.Lines.Text := DateToStr(dtp_from.Date) + '~' + chr(13) + DateToStr(dtp_to.Date);

               Close;
               Parameters.ParamByName('i_FIS_DTE1').Value := sFromDte;
               Parameters.ParamByName('i_FIS_DTE2').Value := sToDte;
               Parameters.ParamByName('i_FIS_DTE3').Value := sFromDte;
               Parameters.ParamByName('i_FIS_DTE4').Value := sToDte;
               Parameters.ParamByName('i_HOSPI1').Value := Trim(ed_hospi.Text);
               Parameters.ParamByName('i_HOSPI2').Value := Trim(ed_hospi.Text);
               Open;

               Screen.Cursor := crDefault;
               if Eof then
                  MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0)
               else
                  GC3760R.QuickRep1.PreViewModal;
               GC3760R.Close;
            end;

            GC3760R.Free;
         end;
      3:                                          // 예상수입이자추산보고서
         begin
            GC3750R := TGC3750R.Create(Application);
            with GC3750R do
            begin
               qrme_term.Lines.Text := sTerm;
               iRtn := MakeData(FormatDateTime('YYYYMMDD', dtp_from.Date),
                  FormatDateTime('YYYYMMDD', dtp_to.Date),
                  Trim(ed_hospi.Text));
               Screen.Cursor := crDefault;
               if iRtn > 0 then
                  QuickRep1.PreViewModal
               else
                  if iRtn = 0 then
                  MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0);
               Free;
            end;
         end;
      4:                                          // 예치기관별수입이자통계
         begin
            GC3780R := TGC3780R.create(Application);
            GC3780R.qrme_term.Lines.Clear;
            GC3780R.qrme_Term.Lines.Text := DateToStr(dtp_from.Date) + '~' + DateToStr(dtp_to.Date);

            with GC3780R.CDSet1 do
            begin
               Close;
               Parameters.ParamByName('i_HOSPI').Value := Trim(ed_hospi.Text);
               Parameters.ParamByName('i_FROM_DTE').Value := sFromDte;
               Parameters.ParamByName('i_TO_DTE').Value := sToDte;
               Open;

               Screen.Cursor := crDefault;
               if Eof then
                  MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0)
               else
                  GC3780R.QuickRep1.PreViewModal;
               GC3780R.Close;
            end;

            GC3780R.Free;
         end;
   end;
   Application.ProcessMessages;
end;

procedure TGC3190S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet18.Close;
   GCCmnDMS.CDSet18.Open;
end;

procedure TGC3190S.FormShow(Sender: TObject);
begin
   dtp_from.Date := StrToDate(gSysDate_1);
   dtp_to.Date := StrToDate(gSysDate_1);

   ed_hospi.Text := gUserHospi;                   //사업장 기본 -LogOn사용자
   ed_hospi.SetFocus;
   bbt_Excel.Visible := False;
end;

procedure TGC3190S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC3190S := nil;
end;

procedure TGC3190S.ed_hospiChange(Sender: TObject);
begin
   dblCombx_hospi.KeyValue := ed_Hospi.Text;
end;

procedure TGC3190S.dblcombx_hospiClick(Sender: TObject);
begin
   ed_Hospi.text := dblCombx_hospi.KeyValue;
end;

procedure TGC3190S.RGroup1Click(Sender: TObject);
begin
   (* 결의일자별수입이자명세서 (ItemIndex = 0)
      원천징수 납부명세서일때만(ItemIndex = 3) Excel저장 보여짐 *)
   bbt_Excel.Visible := ((RGroup1.ItemIndex = 3) or (RGroup1.ItemIndex = 0) or (RGroup1.ItemIndex = 2))
end;

procedure TGC3190S.bbt_ExcelClick(Sender: TObject);
var
   iRtn: LongInt;
begin
   try
      Screen.Cursor := crHourGlass;

      case RGroup1.ItemIndex of
         0:                                       // 결의일자별 수입이자명세서
            begin
               GC3730R := TGC3730R.Create(Application);
               with GC3730R do
               begin
                  iRtn := MakeData(FormatDateTime('YYYYMMDD', dtp_from.Date),
                     FormatDateTime('YYYYMMDD', dtp_to.Date),
                     Trim(ed_hospi.Text));
                  Screen.Cursor := crDefault;
                  if iRtn > 0 then
                     DataMoveExcel
                  else
                     MessageDlg('자료가 존재하지 않습니다.' + IntToStr(iRtn), mtWarning, [mbOK], 0);
                  Free;
               end;
            end;
         2:
            begin                                 (* 원천징수명세서 *)
               GC3760R := TGC3760R.create(Application);
               with GC3760R.CDSet1 do
               begin
                  Close;
                  Parameters.ParamByName('i_FIS_DTE1').Value := DateToStr2(dtp_From.Date);
                  Parameters.ParamByName('i_FIS_DTE2').Value := DateToStr2(dtp_To.Date);
                  Parameters.ParamByName('i_FIS_DTE3').Value := DateToStr2(dtp_From.Date);
                  Parameters.ParamByName('i_FIS_DTE4').Value := DateToStr2(dtp_To.Date);
                  Parameters.ParamByName('i_HOSPI1').Value := Trim(ed_hospi.Text);
                  Parameters.ParamByName('i_HOSPI2').Value := Trim(ed_hospi.Text);
                  Open;
                  Screen.Cursor := crDefault;

                  if Eof then
                     MessageDlg('자료가 존재하지 않습니다.', mtWarning, [mbOK], 0)
                  else
                     CDSToExcel(GC3760R.CDSet1);
                  Close;
                  Application.ProcessMessages;
               end;
               GC3760R.Free;
               GC3760R := nil;
            end;
         3:                                       // 예상수입이자추산보고서
            begin
               GC3750R := TGC3750R.Create(Application);
               with GC3750R do
               begin
                  iRtn := MakeData(FormatDateTime('YYYYMMDD', dtp_from.Date),
                     FormatDateTime('YYYYMMDD', dtp_to.Date),
                     Trim(ed_hospi.Text));
                  Screen.Cursor := crDefault;
                  if iRtn > 0 then
                     DataMoveExcel
                  else
                     MessageDlg('자료가 존재하지 않습니다.' + IntToStr(iRtn), mtWarning, [mbOK], 0);
                  Free;
               end;
            end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC3190S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_from, dtp_to);
end;

end.
