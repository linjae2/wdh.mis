(********************************************************
   만든이 : nilriri™(정재홍:nilriri2@hotmail.com);
   만든날 : 2005년 6월 3일
   저작권 : 자유롭게 수정및 배포가능하고 기능개선이나
            버그수정사항에 대해서는 관련 사이트에 게시해 주시기 바랍니다.
            이 소스사용으로 발생되는 제반 문제에는 책임지지 않습니다.^^;

   추가적으로 gif.pas파일이 필요하나 관련 사이트 자료실에서
   다운로드받아 사용할 수 있다.
 ********************************************************

   [사용방법]
   1. 프로젝트에 myQRPrev Unit을 Add시킨다.

   /////////////////////////////////////////////////////////////////////////////
   2. 아래처럼 프로젝트 메인폼의 uses절에 해당 유닛명을 추가한다.
   /////////////////////////////////////////////////////////////////////////////
   implementation

   uses
      myqrprev, uSampleReport1, uSampleReport2;

   {$R *.DFM}
   /////////////////////////////////////////////////////////////////////////////

   /////////////////////////////////////////////////////////////////////////////
   3. 메인폼의 Create이벤트에서 사용자정의 미리보기화면을 등록한다.
   /////////////////////////////////////////////////////////////////////////////
   procedure TfrmMain.FormCreate(Sender: TObject);
   begin
      // 여기를 주석처리하면 델파이 기본미리보기로 실행됨...

      // Composite 레포트를 사용할경우 인수로 해당 컴포넌트의 포인터를 넘겨준다.
      // TQRCompositeReport컴포넌트는 프로젝트 내에서 데이터모듈등에 위치시키고
      // 오직 한개만 사용한다.
      //RegisterMyQRPreview(@QRCompositeReport1);

      // 일반적인 레포트만 사용할경우
      //RegisterMyQRPreview(nil);

      // 일반적인 레포트 사용시에는 포인터값을 지정하지 않아도 된다.
      RegisterMyQRPreview;

   end;
   /////////////////////////////////////////////////////////////////////////////

   /////////////////////////////////////////////////////////////////////////////
   4. 일반적인 레포트인경우
   /////////////////////////////////////////////////////////////////////////////
   procedure TfrmMain.Button1Click(Sender: TObject);
   begin
      if not Assigned(rptSampleReport1) then
         rptSampleReport1 := TrptSampleReport1.Create(self);

      rptSampleReport1.Preview;

   end;
   /////////////////////////////////////////////////////////////////////////////

   /////////////////////////////////////////////////////////////////////////////
   5. 컴포지트 레포트인경우
   /////////////////////////////////////////////////////////////////////////////
   procedure TfrmMain.Button2Click(Sender: TObject);
   begin
      //해당 레포트가 메모리상에 생성되어있지않으면..
      if not Assigned(rptSampleReport1) then
         rptSampleReport1 := TrptSampleReport1.Create(self);

      if not Assigned(rptSampleReport2) then
         rptSampleReport2 := TrptSampleReport2.Create(self);

      // 레포트를 추가해주기전에 우선 클리어 시킨다.
      QRCompositeReport1.Reports.Clear;
      // 생성된 레포트를 preview전에 add시킨다.
      QRCompositeReport1.Reports.Add(rptSampleReport1);
      QRCompositeReport1.Reports.Add(rptSampleReport2);

      // 미리보기를 실행한다.
      QRCompositeReport1.Preview;

      //QRCompositeReport1.free는 실행하지 않는다..
      // 다음에 다시 실행할때. 메모리 참조에러가 난다..
      // 동적으로 생성하는 경우는 예외..^^;

   end;
   /////////////////////////////////////////////////////////////////////////////
   procedure TfrmMain.QRCompositeReport1AddReports(Sender: TObject);
   begin
      // 컴포지트 레포트의 AddReports 이벤트에 보통은 다음과 같이
      // 생성된 레포트들을 추가해주지만 여기서는 동적 이벤트 할당이
      // 자동으로 이루어지기 때문에 혹시 코딩이 되어있다면 주석처리하거나 삭제한다.
      QRCompositeReport1.Reports.Add(rptSampleReport1);
      QRCompositeReport1.Reports.Add(rptSampleReport2);
   end;
   /////////////////////////////////////////////////////////////////////////////

*********************************************************)
unit myQRPrev;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   ImgList,
   QRPrntr,
   Buttons,
   ComCtrls,
   ToolWin,
   QuickRpt,
   QRPrev,
   Menus,
   Printers,
   WinSpool,
   JPEG,
   GifImage,
   Gauges,
   ExtCtrls,
   ExtDlgs,
   QRExtra,
   Clipbrd,
   QRExport,
   QRCtrls,
   DB,
   DBTables,
   StdCtrls,
   Grids;

type
   PFileEntry = ^TFileEntry;
   TFileEntry = record
      Name : string;
      Bitmap : TBitmap;
   end;

   TQRQRPPreviewInterface = class(TQRPreviewInterface)
   public
      function Show(AQRPrinter : TQRPrinter) : TWinControl; override;
      function ShowModal(AQRPrinter : TQRPrinter) : TWinControl; override;
   end;

   TQRFileHeader = record
      FormatVersion : word;                       { File format version }
      QRVersion : word;                           { QR version }
      PageSize : TQRPaperSize;
      PageCount : integer;
      CreateDateTime : TDateTime;
      Portrait : boolean;                         { field added in header version 2 }
      Compression : byte;                         { 0 - no compression, 1 - splay }
      EmptySpace : array[0..100] of byte;
   end;

   TmyQRPreview = class(TForm)

      ToolBar1 : TToolBar;
      btnZoomFit : TToolButton;
      btnZoom100 : TToolButton;
      btnZoomToWidth : TToolButton;
      Separator1 : TToolButton;
      btnFirstPage : TToolButton;
      btnPreviousPage : TToolButton;
      btnNextPage : TToolButton;
      btnLastPage : TToolButton;
      Separator2 : TToolButton;
      btnPrintSetup : TToolButton;
      btnPrint : TToolButton;
      Separator3 : TToolButton;
      btnSaveReport : TToolButton;
      btnLoadReport : TToolButton;
      Images : TImageList;
      btnZoomIn : TToolButton;
      btnZoomOut : TToolButton;
      sd : TSaveDialog;
      ToolButton2 : TToolButton;
      iml_empty : TImageList;
      btnSplit : TToolButton;
      ToolButton4 : TToolButton;
      pl_preview : TPanel;
      QRPreview2 : TQRPreview;
      QRPreview : TQRPreview;
      QRTextFilter1 : TQRTextFilter;
      QRCSVFilter1 : TQRCSVFilter;
      QRHTMLFilter1 : TQRHTMLFilter;
      cbGotoPage : TComboBox;
      btnClipboard : TToolButton;
      ToolButton7 : TToolButton;
      btnExit : TToolButton;
      PopupMenu2 : TPopupMenu;
      HorizontalSplit : TMenuItem;
      VerticalSplit : TMenuItem;
      OnePageView : TMenuItem;
      ed_Focus : TEdit;
      btnSearch : TToolButton;
      cb_Result : TComboBox;
      btnMatchCase : TToolButton;
      btnStayOnTop : TToolButton;
      Panel1 : TPanel;
      StatusBar : TStatusBar;
      Gauge : TGauge;
      procedure btnPreviousPageClick(Sender : TObject);
      procedure btnNextPageClick(Sender : TObject);
      procedure btnZoomInClick(Sender : TObject);
      procedure btnZoomOutClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure QRPreviewPageAvailable(Sender : TObject; PageNum : Integer);
      procedure FormCreate(Sender : TObject);
      procedure btnLoadReportClick(Sender : TObject);
      procedure btnPrintSetupClick(Sender : TObject);
      procedure btnZoomFitClick(Sender : TObject);
      procedure btnZoom100Click(Sender : TObject);
      procedure btnZoomToWidthClick(Sender : TObject);
      procedure btnFirstPageClick(Sender : TObject);
      procedure btnLastPageClick(Sender : TObject);
      procedure QRPreviewProgressUpdate(Sender : TObject; Progress : Integer);
      procedure btnPrintClick(Sender : TObject);
      procedure FormDestroy(Sender : TObject);
      procedure FormMouseWheelDown(Sender : TObject; Shift : TShiftState;
         MousePos : TPoint; var Handled : Boolean);
      procedure FormMouseWheelUp(Sender : TObject; Shift : TShiftState;
         MousePos : TPoint; var Handled : Boolean);
      procedure FormResize(Sender : TObject);
      procedure ReportExport(Sender : TObject);
      procedure cbGotoPageChange(Sender : TObject);
      procedure btnClipboardClick(Sender : TObject);
      procedure btnExitClick(Sender : TObject);
      procedure ScreenSplit(Sender : TObject);
      procedure FormKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormMouseWheel(Sender : TObject; Shift : TShiftState;
         WheelDelta : Integer; MousePos : TPoint; var Handled : Boolean);
      procedure btnSearchClick(Sender : TObject);
      procedure cb_ResultChange(Sender : TObject);
      procedure cb_ResultKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure btnStayOnTopClick(Sender : TObject);
      procedure myShowHint(Sender : TObject; Shift : TShiftState; X,
         Y : Integer);
      procedure cbGotoPageEnter(Sender : TObject);
      procedure cb_ResultEnter(Sender : TObject);
      procedure ToolBar1MouseMove(Sender : TObject; Shift : TShiftState; X,
         Y : Integer);
   private
      { Private declarations }
      FQuickReport : TQuickRep;
      FQRPrinter : TQRPrinter;
      FFromPage, FToPage, FNumCopies : integer;
      FDuplex : Boolean;
      FCompositeError : Boolean;

      FCompRepList : TList;

      procedure ShowHint(Sender : TObject);

      function StrInMetafile(AMetafile : TMetafile) : boolean;
      //      function MetafileExport(AMetafile: TMetafile): boolean;

      function MultiByteReplace(AValue : string) : string; overload;
      function MultiByteReplace(AValue : WideString) : WideString; overload;
      function TempFilename(aExt : string) : string;

      procedure Init;
      procedure GotoPage(Page : integer);
      procedure UpdateButtons;

      function getQuickReport : TQuickRep;

      function getFirstPage : integer;
      function getLastPage : integer;
      function getNumCopies : integer;
      function getDuplex : Boolean;

      procedure SaveToWMF;
      procedure RangeFromQRP(sFileName, dFileName : string);
      procedure SaveToGif;
      procedure SaveToJpeg;
      procedure SaveToEXcel;

      procedure QRCompRepAdd(Sender : TObject);
      procedure RescaleImage(Source, Target : TBitmap);

   public
      { Public declarations }
      bPleaseInit : Boolean;
      bCanPrint : boolean;

      constructor CreatePreview(AOwner : TComponent; aQRPrinter : TQRPrinter);

      property QRPrinter : TQRPrinter read FQRPrinter write FQRPrinter;

      property QuickReport : TQuickRep read getQuickReport write FQuickReport;

      property FromPage : integer read getFirstPage write FFromPage;
      property ToPage : integer read getLastPage write FToPage;
      property NumCopies : integer read getNumCopies write FNumCopies;
      property Duplex : Boolean read getDuplex write FDuplex;
   end;
   {
      TmyMetaRec = class
         sData: string;
         iRect: TRect;
         iType: DWORD;
      end;
   }
function Compare(Item1, Item2 : Pointer) : Integer;
function MetaEnum(
   DC : THandle;
   HandleTable : pointer;
   MetaRec : Pointer;
   Count : word;
   dummy : pointer) : shortint stdcall;

procedure RegisterMyQRPreview(aCompRepPointer : Pointer = nil; aFormStyle : TFormStyle = fsStayOnTop);

const
   VALUE_SEPARATION = '　';
var
   myQRPreview : TmyQRPreview;
   FSearchBusy : Boolean;
   FFound : Boolean;
   FSearchStr : string;
   FMatchCase : Boolean;
   pCompRep : Pointer;
   FFormStyle : TFormStyle;

   //   myMetaRec: TmyMetaRec;
   //   myMetaRecList: TStringList;

implementation

//uses GraphicEx;

{$R *.dfm}

procedure RegisterMyQRPreview(aCompRepPointer : Pointer = nil; aFormStyle : TFormStyle = fsStayOnTop);
begin
   RegisterPreviewClass(TQRQRPPreviewInterface);

   pCompRep := aCompRepPointer;

   FFormStyle := aFormStyle;

end;

function TQRQRPPreviewInterface.Show(AQRPrinter : TQRPrinter) : TWinControl;
begin
   Result := TmyQRPreview.CreatePreview(Application, AQRPrinter);

   // 기본값 지정...
   TmyQRPreview(Result).FormStyle := fsStayOnTop;
   TmyQRPreview(Result).Visible := False;
   // main form이 mdi이면서 preview를 mdi child로 지정한경우
   if (Application.MainForm.FormStyle = fsMDIForm) and
      (FFormStyle = fsMDIChild) then
   begin
      TmyQRPreview(Result).FormStyle := FFormStyle;

      TmyQRPreview(Result).Visible := (FFormStyle = fsMDIChild);
   end;

   TmyQRPreview(Result).Show;
end;

function TQRQRPPreviewInterface.ShowModal(AQRPrinter : TQRPrinter) : TWinControl;
begin
   Result := TmyQRPreview.CreatePreview(Application, AQRPrinter);

   // showmodal인 경우는 항상 최상위 폼으로
   TmyQRPreview(Result).FormStyle := fsStayOnTop;
   TmyQRPreview(Result).Visible := False;

   TmyQRPreview(Result).ShowModal;
end;

function MetaEnum(DC : THandle; HandleTable : pointer; MetaRec : Pointer;
   Count : word; dummy : pointer) : shortint stdcall;
var
   aStr : string;
   Ofs : integer;
   Len : integer;
   //   myRect: TRect;
   iType : DWORD;
begin
   try
      aStr := '';
      iType := tagENHMETARECORD(MetaRec^).iType;
      if iType in [EMR_EXTTEXTOUTW, EMR_EXTTEXTOUTA] then
      begin
         //         myRect := (tagEMREXTTEXTOUTA(Metarec^).rclBounds);
         Ofs := (tagEMREXTTEXTOUTA(Metarec^).EMRText.offString);
         Len := (tagEMREXTTEXTOUTA(Metarec^).EMRText.nChars);
         aStr := WideCharLenToString(PWideChar(PChar(Metarec) + Ofs), Len);
         {
                  try
                     myMetaRec := TmyMetaRec.Create;

                     myMetaRec.sData := aStr;
                     myMetaRec.iRect := myRect;
                     myMetaRec.iType := iType;

                     myMetaRecList.AddObject(inttostr(myRect.Top), myMetaRec);

                  except
                  end;
         }
      end;

      if not FMatchCase then
         aStr := AnsiUppercase(aStr);
   except

   end;

   if Pos(FSearchStr, aStr) > 0 then
   begin
      FFound := True;
      Result := 0;
   end
   else
      Result := 1;
end;

function TmyQRPreview.StrInMetafile(AMetafile : TMetafile) : boolean;
begin
   while FSearchBusy do
      Application.ProcessMessages;

   FSearchBusy := true;

   FFound := false;

   EnumEnhMetafile(0, AMetafile.Handle, @MetaEnum, nil, Rect(0, 0, 0, 0));

   FSearchBusy := false;
   Result := FFound;
end;
(*
function TmyQRPreview.MetafileExport(AMetafile: TMetafile): boolean;
{
var
   i, row, col: integer;
   tmp: string;
   first: boolean;
   ileft, iwidth, iheight: integer;
}
begin
   while FSearchBusy do
      Application.ProcessMessages;

   FSearchBusy := true;

   FFound := false;

   //   myMetaRecList := TStringList.Create;

   EnumEnhMetafile(0, AMetafile.Handle, @MetaEnum, nil, Rect(0, 0, 0, 0));

   FSearchBusy := false;
   {
      row := 0;
      first := true;
      for i := 0 to myMetaRecList.Count - 1 do
      begin
         ileft := TmyMetaRec(myMetaRecList.Objects[i]).iRect.Left;
         iwidth := TmyMetaRec(myMetaRecList.Objects[i]).iRect.Right - TmyMetaRec(myMetaRecList.Objects[i]).iRect.Left;
         iheight := TmyMetaRec(myMetaRecList.Objects[i]).iRect.Bottom - TmyMetaRec(myMetaRecList.Objects[i]).iRect.Top;

         if first then
         begin
            tmp := '<tr><td width =' + inttostr(iwidth) + '>';
            first := false;
         end else if TmyMetaRec(myMetaRecList.Objects[i]).iRect.Top > row then
         begin
            tmp := '</tr><tr><td width =' + inttostr(iwidth) + '>';
            row := TmyMetaRec(myMetaRecList.Objects[i]).iRect.Top;
            col := 0;
         end
         else
            tmp := '<td>';

         if ileft > col then
         begin
            col := ileft;
            tmp := tmp + '<td>&nbsp;</td>'
         end;

         tmp := tmp + TmyMetaRec(myMetaRecList.Objects[i]).sData + '</td>';

         self.Memo1.Lines.Add(tmp);
      end;

      myMetaRecList.Clear;
      myMetaRecList.Free;
   }
   Result := FFound;
end;
*)

function TmyQRPreview.MultiByteReplace(AValue : string) : string;
var
   i : integer;
begin
   i := 1;
   Result := EmptyStr;
   while length(AValue) >= i do
   begin
      if ByteType(AValue, i) in [mbLeadByte, mbTrailByte] then
      begin
         // 한글표시 컬럼이 짤렸을경우를 처리하기위해서..
         if (AValue[i] >= #1) and (AValue[i + 1] = '"') then
         begin
            Result := Result + '"';
            inc(i, 2);
         end
         else
         begin
            Result := Result + AValue[i] + AValue[i + 1];
            inc(i, 2);
         end;

      end
      else
      begin
         Result := Result + AValue[i];
         inc(i);
      end;
   end;
end;

function TmyQRPreview.MultiByteReplace(AValue : WideString) : WideString;
var
   i : integer;
begin
   Result := EmptyStr;
   for i := 0 to Length(AValue) do
   begin
      if ByteType(AValue, i) in [mbLeadByte, mbTrailByte] then
      begin
         if (ByteType(AValue, i) = mbLeadByte) and (ByteType(AValue, i + 1) = mbTrailByte) then
            Result := Result + Copy(AValue, i, 1);
      end
      else
      begin
         Result := Result + Copy(AValue, i, 1);
      end;
   end;
end;

function TmyQRPreview.TempFilename(aExt : string) : string;
var
   ADir : array[0..80] of Char;
begin
   GetTempPath(30, ADir);
   Result := StrPas(ADir);
   Result := ExtractShortPathName(Result);

   Result := Result + 'Q' + FormatDateTime('yyyyMMddHHnnsszzz', now) + '.' + aExt;

end;

function TmyQRPreview.getQuickReport : TQuickRep;
begin
   if Self.FQuickReport <> nil then
      Result := Self.FQuickReport
   else
      Result := TQuickRep(QRPrinter.Master);
end;

function TmyQRPreview.getFirstPage : integer;
begin
   Result := FFromPage;
   if Result <= 0 then
      Result := 1;
end;

function TmyQRPreview.getLastPage : integer;
begin
   Result := FToPage;
   if Result <= 0 then
      Result := QRPrinter.PageCount;
end;

function TmyQRPreview.getNumCopies : integer;
begin
   Result := FNumCopies;
   if Result <= 0 then
      Result := 1;
end;

function TmyQRPreview.getDuplex : Boolean;
begin
   Result := FDuplex;
end;

procedure TmyQRPreview.RangeFromQRP(sFileName, dFileName : string);
var
   plDest : TQRPageList;
   nIdx : integer;
   aMetafile : TMetafile;
   aFileHeader : TQRFileHeader;
begin

   plDest := TQRPageList.Create;
   try

      plDest.Stream := TQRStream.Create(100000);
      plDest.Clear;

      for nIdx := 1 to QRPrinter.PageCount do
      begin
         if ((nIdx >= FromPage) and (nIdx <= ToPage)) or (FromPage = 0) then
         begin
            aMetaFile := QRPrinter.GetPage(nIdx);

            plDest.AddPage(AMetafile);
         end;
      end;

      with plDest.Stream do
      begin
         Position := 0;

         Read(aFileHeader, SizeOf(TQRFileHeader));

         aFileHeader.PageCount := plDest.PageCount;

         Position := 0;

         write(aFileHeader, SizeOf(TQRFileHeader));
      end;

      plDest.SaveToFile(DFileName);

   finally
      plDest.free;
   end;
end;

constructor TmyQRPreview.CreatePreview(AOwner : TComponent; aQRPrinter : TQRPrinter);
var
   RepCnt : integer;
begin
   inherited Create(AOwner);

   Screen.Cursor := crHourGlass;
   try

      QRPrinter := aQRPrinter;
      FCompositeError := False;

      if TQRCompositeWinControl = (QRPrinter.Master).ClassType then
      begin
         TQRCompositeReport(pCompRep^).OnAddReports := QRCompRepAdd;

         if (pCompRep = nil) or
            (TQRCompositeReport(pCompRep^).Reports = nil) or
            (TQRCompositeReport(pCompRep^).Reports.Count < 1) then
         begin
            MessageBox(0, 'Composite Report Binding Error' + #13#10#13#10 +
               '혼합형 보고서 미리보기 오류입니다.     ' + #13#10 +
               '일부 기능을 사용할 수 없습니다.     ',
               '▒ 미리보기 오류', MB_ICONINFORMATION or MB_OK);

            btnClipboard.Enabled := False;
            btnSaveReport.Enabled := False;
            FCompositeError := True;

            QuickReport := nil;
         end
         else
         begin
            QuickReport := TQRCompositeReport(pCompRep^).Reports.Items[0];

            if not Assigned(FCompRepList) then
               FCompRepList := TList.Create;
            FCompRepList.Clear;

            for RepCnt := 0 to TQRCompositeReport(pCompRep^).Reports.Count - 1 do
               FCompRepList.Assign(TQRCompositeReport(pCompRep^).Reports);

         end;
      end
      else
      begin
         QuickReport := TQuickRep(QRPrinter.Master);
      end;

      QRPreview2.QRPrinter := aQRPrinter;

      QRPreview.QRPrinter := aQRPrinter;

      if (QRPrinter <> nil) and (QRPrinter.Title <> '') then
         Caption := QRPrinter.Title;

      if QuickReport.Parent <> nil then
         self.StatusBar.Panels[3].Text := '[ ' + QuickReport.Parent.Name + '.' + QuickReport.Name + ' ]'
      else
         self.StatusBar.Panels[3].Text := '[ ' + QuickReport.Name + ' ]';

      Screen.Cursor := crDefault;
   except
      Screen.Cursor := crDefault;
   end;
end;

procedure TmyQRPreview.Init;
var
   OffSet : integer;
begin
   if bPleaseInit then
   begin
      QRPreview.ZoomToFit;
      QRPreview2.ZoomToFit;

      if not bCanPrint then
      begin
         btnPrint.Enabled := bCanPrint;
         btnPrint.Visible := bCanPrint;

         OffSet := btnNextPage.Left - btnPrint.Left;
         btnNextPage.Left := btnNextPage.Left - Offset;
         btnPreviousPage.Left := btnPreviousPage.Left - Offset;
         btnZoomIn.Left := btnZoomIn.Left - Offset;
         btnZoomOut.Left := btnZoomOut.Left - Offset;
         btnExit.Left := btnExit.Left - Offset;
      end;
      UpdateButtons;

      bPleaseInit := False;
   end;
end;

procedure TmyQRPreview.UpdateButtons;
var
   i : integer;
begin
   with QRPreview do
   begin
      btnFirstPage.Enabled := PageNumber > 1;
      btnPreviousPage.Enabled := PageNumber > 1;
      btnNextPage.Enabled := PageNumber < QRPrinter.PageCount;
      btnLastPage.Enabled := PageNumber < QRPrinter.PageCount;

      StatusBar.Panels.Items[1].Text := 'Page ' + intTostr(PageNumber) + ' of ' + intTostr(QRPrinter.PageCount);
   end;

   if QRPreview2.Visible then
   begin
      with QRPreview2 do
      begin

         btnFirstPage.Enabled := PageNumber > 2;
         btnPreviousPage.Enabled := PageNumber > 2;
         btnNextPage.Enabled := PageNumber < QRPrinter.PageCount;
         btnLastPage.Enabled := PageNumber < QRPrinter.PageCount;

         StatusBar.Panels.Items[1].Text := 'Page ' + intTostr(PageNumber) + ' of ' + intTostr(QRPrinter.PageCount);
      end;
   end;

   if (Self.cbGotoPage.ItemIndex + 1) <> QRPreview.PageNumber then
      Self.cbGotoPage.ItemIndex := QRPreview.PageNumber - 1;

   if Self.cbGotoPage.Items.Count < QRPrinter.PageCount then
      for i := cbGotoPage.Items.Count + 1 to QRPrinter.PageCount do
         cbGotoPage.Items.Add(intTostr(i));

   // 화면상의 커서 포커스를 항상 edit박스에서 유지한다.
   ed_Focus.SetFocus;

end;

procedure TmyQRPreview.FormClose(Sender : TObject;
   var Action : TCloseAction);
begin
   // preview modal 로 띄우지 않을경우 여러개 떠있을때는 미리보기 화면 닫으면 안됨...
   //QRPrinter.ClosePreview(Self);
   Action := caFree;
end;

procedure TmyQRPreview.FormShow(Sender : TObject);
begin
   { Signal ourselves that we need to update the form }
   bPleaseInit := True;

end;

procedure TmyQRPreview.FormCreate(Sender : TObject);
begin
   { We can disable functionality at runtime }
   bCanPrint := True;

   with self.Gauge do
   begin
      parent := self.StatusBar;
      BringToFront;
      left := 2;
      top := 4;
      width := self.StatusBar.Panels[0].Width - 4;
      height := self.StatusBar.Height - 6;
   end;

end;

procedure TmyQRPreview.btnPreviousPageClick(Sender : TObject);
begin
   Application.ProcessMessages;

   if QRPreview2.Visible then
   begin
      if QRPreview.PageNumber > 1 then
         QRPreview.PageNumber := QRPreview.PageNumber - 1;

      QRPreview2.PageNumber := QRPreview.PageNumber + 1;
   end
   else
   begin
      if QRPreview.PageNumber > 1 then
         QRPreview.PageNumber := QRPreview.PageNumber - 1;
   end;

   UpdateButtons;
end;

procedure TmyQRPreview.btnNextPageClick(Sender : TObject);
begin
   Application.ProcessMessages;

   if QRPreview2.Visible then
   begin
      if QRPreview.PageNumber < (QRPrinter.PageCount - 1) then
         QRPreview.PageNumber := QRPreview.PageNumber + 1;

      QRPreview2.PageNumber := QRPreview.PageNumber + 1;
   end
   else
   begin
      if QRPreview.PageNumber < QRPrinter.PageCount then
         QRPreview.PageNumber := QRPreview.PageNumber + 1;
   end;

   UpdateButtons;
end;

procedure TmyQRPreview.btnZoomInClick(Sender : TObject);
begin
   with QRPreview do
      Zoom := Zoom + 10;

   if QRPreview2.Visible then
   begin
      with QRPreview2 do
      begin
         Zoom := Zoom + 10;
      end;
   end;

   QRPreview.Refresh;
   QRPreview2.Refresh;
   Application.ProcessMessages;
end;

procedure TmyQRPreview.btnZoomOutClick(Sender : TObject);
begin
   with QRPreview do
      if Zoom > 10 then
         Zoom := Zoom - 10;

   if QRPreview2.Visible then
   begin
      with QRPreview2 do
      begin
         if Zoom > 10 then
            Zoom := Zoom - 10;
      end;
   end;

   QRPreview.Refresh;
   QRPreview2.Refresh;
   Application.ProcessMessages;
end;

procedure TmyQRPreview.QRPreviewPageAvailable(Sender : TObject;
   PageNum : Integer);
begin
   Init;

   Caption := QRPreview.QRPrinter.Title;

   if SameText(Caption, EmptyStr) then
      Caption := '보고서 미리보기';

   {
      if PageNum = 1 then
         Caption := QRPreview.QRPrinter.Title + ' - 1 page'
      else
         Caption := QRPreview.QRPrinter.Title + ' - ' + IntToStr(PageNum) + ' pages';
   }
   case QRPreview.QRPrinter.Status of
      mpReady : StatusBar.Panels[2].Text := 'Ready';
      mpBusy : StatusBar.Panels[2].Text := 'Busy';
      mpFinished :
         begin
            StatusBar.Panels[2].Text := 'Finished';
            Self.cbGotoPage.ItemIndex := 0;
            Screen.Cursor := crDefault;
         end;
   end;

   UpdateButtons;
end;

procedure TmyQRPreview.btnLoadReportClick(Sender : TObject);
begin
   with TOpenDialog.Create(Application) do
   begin
      try
         Title := '레포트 불러오기';
         Filter := 'QuickReport file (*.' + cQRPDefaultExt + ')|*.' + cqrpDefaultExt;
         if Execute then
            if FileExists(FileName) then
            begin
               //QuickReport := nil;
               QRPrinter.Load(Filename);

               QRPreview.PageNumber := 1;
               QRPreview.PreviewImage.PageNumber := 1;

               if QRPrinter.PageCount > 1 then
               begin
                  QRPreview2.PageNumber := 2;
                  QRPreview2.PreviewImage.PageNumber := 2;
               end;

               UpdateButtons;
            end
            else
               MessageDlgTimer('Error!  File does not exist');
      finally
         free;
      end;
   end;
end;

procedure TmyQRPreview.btnPrintSetupClick(Sender : TObject);
begin
   //if FCompositeError then
   begin
      Qrprinter.PrintSetup;

      NumCopies := Qrprinter.Copies;
      Duplex := Qrprinter.Duplex;
      FromPage := Qrprinter.FirstPage;
      ToPage := Qrprinter.LastPage;
   end {
   else
   begin
      QuickReport.PrinterSetup;

      NumCopies := QuickReport.PrinterSettings.Copies;
      Duplex := QuickReport.PrinterSettings.Duplex;
      FromPage := QuickReport.PrinterSettings.FirstPage;
      ToPage := QuickReport.PrinterSettings.LastPage;
   end};
end;

procedure TmyQRPreview.btnZoomFitClick(Sender : TObject);
begin
   QRPreview.ZoomToFit;

   QRPreview2.ZoomToFit;

   QRPreview.Refresh;
   QRPreview2.Refresh;
   Application.ProcessMessages;
end;

procedure TmyQRPreview.btnZoom100Click(Sender : TObject);
begin
   with QRPreview do
      Zoom := 100;

   if QRPreview2.Visible then
   begin
      with QRPreview2 do
      begin

         Zoom := 100;
      end;
   end;

   QRPreview.Refresh;
   QRPreview2.Refresh;
   Application.ProcessMessages;
end;

procedure TmyQRPreview.btnZoomToWidthClick(Sender : TObject);
begin
   QRPreview.ZoomToWidth;
   QRPreview2.ZoomToWidth;

   QRPreview.Refresh;
   QRPreview2.Refresh;
   Application.ProcessMessages;
end;

procedure TmyQRPreview.btnFirstPageClick(Sender : TObject);
begin
   Application.ProcessMessages;

   with QRPreview do
      if PageNumber > 1 then
         PageNumber := 1;

   if QRPreview2.Visible then
   begin
      with QRPreview2 do
      begin
         if PageNumber > 1 then
            PageNumber := QRPreview.PageNumber + 1;
      end;
   end;

   UpdateButtons;
end;

procedure TmyQRPreview.btnLastPageClick(Sender : TObject);
begin
   Application.ProcessMessages;

   if QRPreview2.Visible then
   begin
      QRPreview2.PageNumber := QRPrinter.PageCount;
      QRPreview.PageNumber := QRPrinter.PageNumber - 1;
   end
   else
   begin
      QRPreview.PageNumber := QRPrinter.PageCount;
   end;

   UpdateButtons;

end;

procedure TmyQRPreview.QRPreviewProgressUpdate(Sender : TObject;
   Progress : Integer);
begin
   with QRPreview do
   begin
      Gauge.Visible := True;
      //StatusBar.Panels.Items[0].Text := intTostr(Progress) + '%';

      self.Gauge.Progress := Progress;

      StatusBar.Panels.Items[1].Text := 'Page ' + intTostr(PageNumber) + ' of ' + intTostr(QRPrinter.PageCount);

      btnSplit.Enabled := self.QRPrinter.PageCount > 1;

   end;
end;

procedure TmyQRPreview.SaveToWMF;
var
   nIdx : integer;
   aMetafile : TMetafile;

   StoreDir, FileName, FileExt, TargetFileName : string;
begin

   StoreDir := ExtractFilePath(Self.sd.FileName);
   FileName := ExtractFileName(Self.sd.FileName);
   FileExt := ExtractFilePath(Self.sd.FileName);

   FileName := StringReplace(FileName, FileExt, '', [rfReplaceAll]);
   Screen.Cursor := crHourGlass;
   try
      Gauge.Visible := True;
      Self.Gauge.MaxValue := Self.QRPrinter.PageCount;

      for nIdx := 1 to QRPrinter.PageCount do
      begin
         aMetaFile := QRPrinter.GetPage(nIdx);

         aMetaFile.Enhanced := True;

         TargetFileName := StoreDir + FileName + FormatFloat('_000', nIdx) + '.wmf';

         if FileExists(TargetFileName) then
            DeleteFile(TargetFileName);

         aMetaFile.SaveToFile(TargetFileName);

         Self.Gauge.Progress := nIdx;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TmyQRPreview.SaveToGif;
var
   BMP : TBitMap;
   GIF : TGifImage;                               //uses 절에 GifImage 추가...
   StoredUnits : TQRUnit;
   i : integer;
   StoreDir, FileName, FileExt, TargetFileName : string;
begin
   StoreDir := ExtractFilePath(Self.sd.FileName);
   FileName := ExtractFileName(Self.sd.FileName);
   FileExt := ExtractFileExt(Self.sd.FileName);

   FileName := StringReplace(FileName, FileExt, '', [rfReplaceAll]);

   StoredUnits := Self.QuickReport.Units;
   Self.QuickReport.Units := Pixels;
   Screen.Cursor := crHourGlass;
   try
      Gauge.Visible := True;
      Gauge.MaxValue := Self.QuickReport.QRPrinter.PageCount;
      for i := 1 to Self.QuickReport.QRPrinter.PageCount do
      begin

         if not ((i >= FromPage) and (i <= ToPage)) then
            Continue;

         BMP := TBitMap.Create;
         GIF := TGifImage.Create;
         try
            Self.QuickReport.Page.Zoom := 100;
            BMP.Width := Round(Self.QuickReport.Page.Width);
            BMP.Height := Round(Self.QuickReport.Page.Length);
            BMP.Canvas.Draw(0, 0, Self.QuickReport.QRPrinter.GetPage(i));
            GIF.Assign(BMP);
            TargetFileName := StoreDir + FileName + FormatFloat('_000', i) + '.gif';
            if FileExists(TargetFileName) then
               DeleteFile(TargetFileName);
            GIF.SaveToFile(TargetFileName);
         finally
            BMP.Free;
            GIF.Free;
         end;
         Gauge.Progress := i;
      end;
   finally
      Self.QuickReport.Units := StoredUnits;
      Screen.Cursor := crDefault;
   end;

end;

procedure TmyQRPreview.SaveToJpeg;
var
   BMP : TBitMap;
   JPG : TJpegImage;
   StoredUnits : TQRUnit;
   i : integer;
   StoreDir, FileName, FileExt, TargetFileName : string;
begin
   StoreDir := ExtractFilePath(Self.sd.FileName);
   FileName := ExtractFileName(Self.sd.FileName);
   FileExt := ExtractFileExt(Self.sd.FileName);

   FileName := StringReplace(FileName, FileExt, '', [rfReplaceAll]);

   StoredUnits := Self.QuickReport.Units;

   Self.QuickReport.Units := Pixels;

   Screen.Cursor := crHourGlass;

   try
      Gauge.Visible := True;
      Gauge.MaxValue := Self.QuickReport.QRPrinter.PageCount;
      for i := 1 to Self.QuickReport.QRPrinter.PageCount do
      begin

         if not ((i >= FromPage) and (i <= ToPage)) then
            Continue;

         BMP := TBitMap.Create;
         JPG := TJpegImage.Create;
         try
            Self.QuickReport.Page.Zoom := 100;
            BMP.Width := Round(Self.QuickReport.Page.Width);
            BMP.Height := Round(Self.QuickReport.Page.Length);
            BMP.Canvas.Draw(0, 0, Self.QuickReport.QRPrinter.GetPage(i));
            JPG.Assign(BMP);
            JPG.CompressionQuality := 95;
            JPG.Compress;
            TargetFileName := StoreDir + FileName + FormatFloat('_000', i) + '.jpg';
            if FileExists(TargetFileName) then
               DeleteFile(TargetFileName);
            JPG.SaveToFile(TargetFileName);
         finally
            try
               BMP.FreeImage;
            except
            end;
            try
               BMP.Free;
            except
            end;
            try
               JPG.Free;
            except
            end;
         end;

         Gauge.Progress := i;
      end;
   finally
      Self.QuickReport.Units := StoredUnits;
      Screen.Cursor := crDefault;
   end;
end;

procedure TmyQRPreview.SaveToEXcel;
var
   CSVData : TStringList;
   CSVFilter : TQRCommaSeparatedFilter;
   CSVFileName : string;
   idxRowCount : integer;
begin
   CSVFileName := TempFilename('csv');
   CSVData := TStringList.Create;
   CSVFilter := TQRCommaSeparatedFilter.Create(CSVFileName);

   Self.ToolBar1.Enabled := False;
   try
      CSVData.Clear;

      QRPrinter.ExportToFilter(CSVFilter);

      CSVData.LoadFromFile(CSVFileName);

      Screen.Cursor := crHourGlass;
      Gauge.Visible := True;
      Gauge.MaxValue := CSVData.Count;

      for idxRowCount := 0 to CSVData.Count - 1 do
      begin
         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], #9, '', [rfReplaceAll]);
         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], #10, '', [rfReplaceAll]);
         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], #13, '', [rfReplaceAll]);

         CSVData.Strings[idxRowCount] := MultiByteReplace(CSVData.Strings[idxRowCount]);

         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], '","', '"' + #9 + '"', [rfReplaceAll]);

         Gauge.Progress := idxRowCount;

      end;

      CSVFileName := StringReplace(CSVFileName, 'csv', 'xls', [rfReplaceAll]);

      CSVData.SaveToFile(Self.sd.FileName);

      DeleteFile(CSVFileName);

   finally
      Self.ToolBar1.Enabled := True;
      Screen.Cursor := crDefault;

      QRCSVFilter1.Separator := ',';
      CSVData.Clear;
      CSVData.Free;
      CSVFilter.Free;
   end;

end;

procedure TmyQRPreview.btnPrintClick(Sender : TObject);
begin
   QRPrinter.Print;

   {
   //   if FCompositeError then
      begin
         QRPrinter.Print
      end
      else
      begin
         if Assigned(pCompRep) then
         begin
            TQRCompositeReport(pCompRep^).Print;
         end
         else
         begin
            QuickReport.Print;
         end;
      end;
   }
end;

procedure TmyQRPreview.FormDestroy(Sender : TObject);
begin
   try
      if Assigned(FCompRepList) then
      begin
         FCompRepList.Clear;
         FCompRepList.Free;
         FCompRepList := nil;
      end;
   except
   end;

   try
      QuickReport.Printer.Free;
   except
   end;
   try
      QRPrinter := nil;
   except
   end;
   try
      myQRPreview := nil;
   except
   end;

end;

procedure TmyQRPreview.FormMouseWheelDown(Sender : TObject;
   Shift : TShiftState; MousePos : TPoint; var Handled : Boolean);
begin
   if QRPreview2.Visible then
      if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
         QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
      else
         QRPreview2.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
   else
      QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
end;

procedure TmyQRPreview.FormMouseWheelUp(Sender : TObject;
   Shift : TShiftState; MousePos : TPoint; var Handled : Boolean);
begin
   if QRPreview2.Visible then
      if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
         QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0)
      else
         QRPreview2.Perform(WM_VSCROLL, SB_LINEUP, 0)
   else
      QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0);

end;

procedure TmyQRPreview.FormResize(Sender : TObject);
begin
   if self.QRPreview2.Visible then
   begin
      self.QRPreview.Width := self.ClientWidth div 2;
   end;
end;

procedure TmyQRPreview.ReportExport(Sender : TObject);
var
   FileExt : string;
   WorkFileName : string;
begin
   try

      with sd do
      begin

         InitialDir := ExtractFilePath(ParamStr(0));
         FileName := 'QRp' + FormatDateTime('yyyyMMddhhmmss', now);

         FileExt := ExtractFileExt(FileName);

         FileName := StringReplace(FileName, FileExt, '', [rfReplaceAll]);

         FilterIndex := 1;

         DefaultExt := '';

      end;

      if sd.Execute then
      begin

         if FileExists(sd.FileName) then
         begin
            if (MessageDlg('해당 파일이 지정하신 위치에 존재합니다. ' + #13#10#13#10 +
               '기존 자료는 삭제됩니다.덮어 쓰시겠습니까?    ' + #13#10, mtConfirmation, [mbYes, mbNo], 0) <> mrYes) then
            begin
               Exit;
            end;

         end;

         with Self.QRPrinter do
         begin

            FileExt := ExtractFileExt(sd.FileName);
            if Length(FileExt) <= 2 then
            begin
               case sd.FilterIndex of
                  1 : FileExt := 'qrp';
                  2 : FileExt := 'csv';
                  3 : FileExt := 'htm';
                  4 : FileExt := 'txt';
                  5 : FileExt := 'xls';
                  6 : FileExt := 'gif';
                  7 : FileExt := 'jpg';
               else
                  FileExt := 'qrp';
               end;

               sd.FileName := sd.FileName + '.' + FileExt;
            end;

            if pos('qrp', FileExt) > 0 then
            begin
               WorkFileName := TempFileName('qrp');
               try
                  QRPrinter.Save(WorkFileName);

                  RangeFromQRP(WorkFileName, sd.FileName);
               finally
                  DeleteFile(WorkFileName);
               end;
            end
            else
               if pos('gif', FileExt) > 0 then
               SaveToGif
            else
               if pos('jpg', FileExt) > 0 then
               self.SaveToJpeg
            else
               if pos('wmf', FileExt) > 0 then
               SaveToWMF
            else
               if pos('csv', FileExt) > 0 then
               ExportToFilter(TQRCommaSeparatedFilter.Create(sd.FileName))
            else
               if pos('txt', FileExt) > 0 then
               ExportToFilter(TQRAsciiExportFilter.Create(sd.FileName))
            else
               if pos('htm', FileExt) > 0 then
               ExportToFilter(TQRHTMLDocumentFilter.Create(sd.FileName))
            else
               if pos('xls', FileExt) > 0 then
               Self.SaveToEXcel
            else
               MessageDlgTimer('지원되지 않는 파일 형식입니다.');

         end;
      end;
   finally
   end;

end;

procedure TmyQRPreview.cbGotoPageChange(Sender : TObject);
begin
   GotoPage(cbGotoPage.ItemIndex + 1);
end;

procedure TmyQRPreview.GotoPage(Page : integer);
begin

   if QRPreview2.Visible then
   begin
      if Qrprinter.PageCount <= Page then
         Page := Qrprinter.PageCount - 1;

      if Page < 1 then
         Page := 1;

      QRPreview.PageNumber := Page;

      QRPreview2.PageNumber := QRPreview.PageNumber + 1;
   end
   else
   begin
      QRPreview.PageNumber := Page;
   end;

   UpdateButtons;

   ed_focus.SetFocus;

end;

procedure TmyQRPreview.btnExitClick(Sender : TObject);
begin
   try
      QuickReport.Cancel;
   except
   end;

   Close;
end;

procedure TmyQRPreview.btnClipboardClick(Sender : TObject);
var
   AFormat : Word;
   AData : THandle;
   APalette : HPalette;
   BMP, TARGET : TBitMap;
   StoredUnits : TQRUnit;
begin

   BMP := TBitMap.Create;
   TARGET := TBitMap.Create;

   StoredUnits := QuickReport.Units;
   try

      QuickReport.Units := Pixels;

      BMP.Width := Round(QuickReport.Page.Width);
      BMP.Height := Round(QuickReport.Page.Length);

      if QRPreview.Zoom <> 100 then
      begin

         BMP.Canvas.Draw(0, 0, TGraphic(QRPrinter.GetPage(QRPreview.PageNumber)));

         SELF.RescaleImage(BMP, TARGET);

         TARGET.SaveToClipboardFormat(AFormat, AData, APalette);
      end
      else
      begin
         BMP.Canvas.Draw(0, 0, TGraphic(QRPrinter.GetPage(QRPreview.PageNumber)));

         BMP.SaveToClipboardFormat(AFormat, AData, APalette);
      end;

      ClipBoard.SetAsHandle(AFormat, AData);

   finally
      BMP.FreeImage;
      BMP.Free;

      TARGET.FreeImage;
      TARGET.Free;

      QuickReport.Units := StoredUnits;
   end;

end;

procedure TmyQRPreview.ScreenSplit(Sender : TObject);
var
   SplitKind : integer;
begin
   if QRPrinter.PageCount > 1 then
   begin
      QRPreview2.PageNumber := 1;
      QRPreview2.PreviewImage.PageNumber := 1;

      QRPreview2.PageNumber := 2;
      QRPreview2.PreviewImage.PageNumber := 2;

      SPlitKind := TMenuItem(Sender).Tag;
      if not (SplitKind in [0..2]) then
      begin
         if QuickReport.Page.Orientation = poLandscape then
            SplitKind := 1
         else
            SplitKind := 2;
      end;

      case SplitKind of
         0 :
            begin
               QRPreview.Align := alClient;
               QRPreview.Zoom := 100;
            end;
         1 :
            begin
               QRPreview.Align := alTop;
               QRPreview.Height := pl_preview.Height div 2;
               QRPreview.ZoomToWidth;
               QRPreview2.ZoomToWidth;
            end;
         2 :
            begin
               QRPreview.Align := alLeft;
               QRPreview.Width := pl_preview.Width div 2;
               QRPreview.ZoomToFit;
               QRPreview2.ZoomToFit;
            end;
      end;
      QRPreview2.Visible := TMenuItem(Sender).Tag > 0;

   end;

end;

procedure TmyQRPreview.FormKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if self.ActiveControl = cb_Result then
      Exit;

   case key of
      vk_Home : btnFirstPage.Click;
      vk_End : btnLastPage.Click;
      VK_PRIOR : btnPreviousPage.Click;
      VK_NEXT : btnNextPage.Click;
      vk_Up :
         begin
            if Sender <> cbGotoPage then

               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
                     QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0)
                  else
                     QRPreview2.Perform(WM_VSCROLL, SB_LINEUP, 0)
               else
                  QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0);

         end;
      vk_Down :
         begin
            if Sender <> cbGotoPage then

               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
                     QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
                  else
                     QRPreview2.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
               else
                  QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0);

         end;
      vk_Left :
         begin
            if Sender <> cbGotoPage then
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
                     QRPreview.Perform(WM_HSCROLL, SB_LINELEFT, 0)
                  else
                     QRPreview2.Perform(WM_HSCROLL, SB_LINELEFT, 0)
               else
                  QRPreview.Perform(WM_HSCROLL, SB_LINELEFT, 0);

         end;
      vk_Right :
         begin
            if Sender <> cbGotoPage then
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
                     QRPreview.Perform(WM_HSCROLL, SB_LINERIGHT, 0)
                  else
                     QRPreview2.Perform(WM_HSCROLL, SB_LINERIGHT, 0)
               else
                  QRPreview.Perform(WM_HSCROLL, SB_LINERIGHT, 0);
         end;
   end;
end;

procedure TmyQRPreview.FormMouseWheel(Sender : TObject; Shift : TShiftState;
   WheelDelta : Integer; MousePos : TPoint; var Handled : Boolean);
begin
   if ssMiddle in Shift then
      case wheeldelta of
         120 :
            begin
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
                     QRPreview.Zoom := QRPreview.Zoom + 10
                  else
                     QRPreview2.Zoom := QRPreview2.Zoom + 10
               else
                  QRPreview.Zoom := QRPreview.Zoom + 10;
            end;
         -120 :
            begin
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, ScreenToClient(Mouse.CursorPos)) then
                     QRPreview.Zoom := QRPreview.Zoom - 10
                  else
                     QRPreview2.Zoom := QRPreview2.Zoom - 10
               else
                  QRPreview.Zoom := QRPreview.Zoom - 10;
            end;
      end;

end;

procedure TmyQRPreview.btnSearchClick(Sender : TObject);
var
   i : integer;
   APage : TMetafile;
begin
   try
      Screen.Cursor := crHourglass;

      FMatchCase := btnMatchCase.Down;

      if FMatchCase then
         FSearchStr := Trim(cb_Result.Text)
      else
         FSearchStr := AnsiUppercase(Trim(cb_Result.Text));

      cb_Result.Items.Clear;

      for i := 1 to QRPrinter.PageCount do
      begin
         APage := QRPrinter.GetPage(I);
         try
            if StrInMetafile(APage) then
            begin
               cb_Result.Items.Add('Page' + VALUE_SEPARATION + IntToStr(I));
            end;
         finally
            APage.Free;
         end;
      end;
   finally
      if cb_Result.Items.Count = 0 then
      begin
         cb_Result.Items.Add('Not Found!');
      end;

      cb_Result.Items.Insert(0, 'Search Keyword is ' + QuotedStr(Trim(cb_Result.Text)));

      self.ed_Focus.SetFocus;
      Screen.Cursor := crDefault;
   end;

end;

procedure TmyQRPreview.cb_ResultChange(Sender : TObject);
var
   Page, iPos : integer;
   sPage : string;
begin
   sPage := Trim(cb_Result.Text);

   iPos := Pos(VALUE_SEPARATION, sPage);

   Delete(sPage, 1, ipos);

   if TryStrToint(sPage, Page) then
   begin

      self.GotoPage(Page);

   end;

end;

procedure TmyQRPreview.cb_ResultKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      btnSearch.Click;
end;

procedure TmyQRPreview.btnStayOnTopClick(Sender : TObject);
begin
   if btnStayOnTop.Down then
      FormStyle := fsStayOnTop
   else
      FormStyle := fsNormal;

end;

procedure TmyQRPreview.QRCompRepAdd(Sender : TObject);
begin
   // 컴포지트 레포트를 추가해준다.
   TQRCompositeReport(Sender).Reports.Clear;
   TQRCompositeReport(Sender).Reports.Assign(FCompRepList);
end;

procedure TmyQRPreview.RescaleImage(Source, Target : TBitmap);
var
   NewWidth,
      NewHeight : Integer;
begin
   NewWidth := Round(QuickReport.Page.Width * (QRPreview.Zoom / 100));
   NewHeight := Round(QuickReport.Page.Length * (QRPreview.Zoom / 100));

   Target.PixelFormat := pf32bit;
   Target.Width := NewWidth;
   Target.Height := NewHeight;
   Target.Palette := Source.Palette;

   SetStretchBltMode(Target.Canvas.Handle, COLORONCOLOR);

   StretchBlt(Target.Canvas.Handle, 0, 0, NewWidth, NewHeight, Source.Canvas.Handle, 0, 0,
      Source.Width, Source.Height, SRCCOPY);

   //GraphicEX.Stretch(NewWidth,NewHeight,sfTriangle,0,Source,Target);
end;

function Compare(Item1, Item2 : Pointer) : Integer;

begin
   Result := CompareText(PFileEntry(Item1).Name, PFileEntry(Item2).Name);
end;

procedure TmyQRPreview.ShowHint(Sender : TObject);
begin
   try
      Gauge.Visible := False;
      self.StatusBar.Panels.Items[0].Text := TControl(Sender).Hint;
   except

   end;
end;

procedure TmyQRPreview.myShowHint(Sender : TObject; Shift : TShiftState; X,
   Y : Integer);
begin
   ShowHint(Sender);
end;

procedure TmyQRPreview.cbGotoPageEnter(Sender : TObject);
begin
   ShowHint(Sender);
end;

procedure TmyQRPreview.cb_ResultEnter(Sender : TObject);
begin
   ShowHint(Sender);
end;

procedure TmyQRPreview.ToolBar1MouseMove(Sender : TObject;
   Shift : TShiftState; X, Y : Integer);
begin
   try
      Gauge.Visible := True;
      self.StatusBar.Panels.Items[0].Text := EmptyStr;
   except

   end;
end;

end.
