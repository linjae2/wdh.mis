unit GC5910T;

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
   ExtCtrls,
   Grids,
   ComCtrls,
   Buttons,
   ADODB,
   DB,
   Variants,
   DBGrids;

type
   TGC5910S = class(TForm)
      Panel1: TPanel;
      bbt_select: TBitBtn;
      up_YR: TUpDown;
      ed_YR: TEdit;
      Label2: TLabel;
      Label6: TLabel;
      combx_kbn: TComboBox;
      Panel3: TPanel;
      bbt_exit: TBitBtn;
      bbt_Print: TBitBtn;
      bbt_Excel: TBitBtn;
      Panel2: TPanel;
      sgd_List: TStringGrid;
      procedure sgd_ListDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_PrintClick(Sender: TObject);
      procedure ed_YRChange(Sender: TObject);
      procedure combx_kbnClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
   private
   public
   end;

var
   GC5910S: TGC5910S;

implementation

uses mUtils,
   GCCommon,
   GC5910T1,
   GC7DMT,
   gca_p_40;

{$R *.DFM}

procedure TGC5910S.sgd_ListDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   (* 컬럼들의 left, center, right 정렬하기 *)
   with sgd_List.Canvas do
   begin
      FillRect(Rect);
      TW := TextWidth(sgd_List.Cells[ACol, ARow]);

      if ARow = 0 then                            // title행은 중앙 정렬
         TextOut((Rect.Left + Rect.Right - TW) div 2, Rect.Top + 2, sgd_List.Cells[ACol, ARow])
      else
         if ACol in [0, 1] then                   //계정과목은 왼쪽 정렬
         TextOut(Rect.Left + 2, Rect.Top + 2, sgd_List.Cells[ACol, ARow])
      else                                        //그외는 오른쪽 정렬
         TextOut(Rect.Right - TW - 2, Rect.Top + 2, sgd_List.Cells[ACol, ARow]);
   end;
end;

procedure TGC5910S.bbt_selectClick(Sender: TObject);
var
   rc: LongInt;
   vlevl, vacct_cd, vacct_cdnm, vpre_bud, vcurr_bud: Variant;
   iLp, iSize, iLevl: Integer;
begin

   sgd_List.RowCount := 2;
   sgd_List.Rows[1].Clear;
   bbt_Print.Enabled := False;
   bbt_Excel.Enabled := False;

   ShowWait(001);
   Application.ProcessMessages;

   (*Server위치 := gca_p_40_c.pas*)
   rc := gca_p_selGCBGLIST(ed_YR.Text
      , Copy(combx_kbn.Text, 1, 2)
      , ''
      , vlevl
      , vacct_cd
      , vacct_cdnm
      , vpre_bud
      , vcurr_bud);

   if rc > 0 then
   begin
      bbt_Print.Enabled := True;
      bbt_Excel.Enabled := True;
      sgd_List.RowCount := rc + 1;

      for iLp := 0 to (rc - 1) do
      begin
         with sgd_List do
         begin
            iLevl := StrToIntDef(vLevl[iLp], 0);

            //관,항,목,세목에 따라 (2칸씩 안으로) 들여쓰기 한다.
            iSize := (iLevl - 1) * 2;

            Cells[1, iLp + 1] := strPAD('', iSize, ' ', 'L') + vAcct_cdnm[iLp];
            Cells[2, iLp + 1] := FormatFloat('#,##0', To_Number(vpre_bud[iLp]));
            Cells[3, iLp + 1] := FormatFloat('#,##0', To_Number(vcurr_bud[iLp]));
            Cells[4, iLp + 1] := FormatFloat('#,##0', To_Number(vcurr_bud[iLp]) - to_Number(vpre_bud[iLp]));
            Cells[5, iLp + 1] := vLevl[iLp];      (* Hidden필드 *)
         end;
      end;
   end;
   HideWait;
end;

procedure TGC5910S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5910S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC5910S := nil;
end;

procedure TGC5910S.FormShow(Sender: TObject);
begin
   ed_YR.Text := Copy(gSysDate, 1, 4);
   combx_Kbn.ItemIndex := 0;

   with sgd_List do
   begin
      Cells[1, 0] := '계 정 과 목';
      Cells[2, 0] := '전  기';
      Cells[3, 0] := '당  기';
      Cells[4, 0] := '증  감';
   end;
end;

procedure TGC5910S.bbt_PrintClick(Sender: TObject);
begin
   GC5910S1 := TGC5910S1.Create(Application);
   GC5910S1.QuickRep1.PreviewModal;
   Application.ProcessMessages;
   GC5910S1 := nil;
   GC5910S1.Free;
end;

procedure TGC5910S.ed_YRChange(Sender: TObject);
begin
   sgd_List.RowCount := 2;
   sgd_List.Rows[1].Clear;
   bbt_Print.Enabled := False;
   bbt_Excel.Enabled := False;
end;

procedure TGC5910S.combx_kbnClick(Sender: TObject);
begin
   ed_YRChange(Sender);
end;

procedure TGC5910S.bbt_ExcelClick(Sender: TObject);
begin
   GridToExcel(sgd_List);
end;

end.
