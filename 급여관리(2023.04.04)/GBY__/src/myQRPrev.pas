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
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ImgList, QRPrntr, Buttons, ComCtrls, ToolWin, QuickRpt, QRPrev,
   Menus, Printers, JPEG, GifImage, Gauges, ExtCtrls, ExtDlgs, QRExtra,
   Clipbrd, QRExport, QRCtrls, DB, DBTables, StdCtrls, Grids;

type
   TQRQRPPreviewInterface = class(TQRPreviewInterface)
   public
      function Show(AQRPrinter: TQRPrinter): TWinControl; override;
      function ShowModal(AQRPrinter: TQRPrinter): TWinControl; override;
   end;

   TQRFileHeader = record
      FormatVersion: word; { File format version }
      QRVersion: word; { QR version }
      PageSize: TQRPaperSize;
      PageCount: integer;
      CreateDateTime: TDateTime;
      Portrait: boolean; { field added in header version 2 }
      Compression: byte; { 0 - no compression, 1 - splay }
      EmptySpace: array[0..100] of byte;
   end;

  //  TmyQRPreview = class(TQRStandardPreview)
   TmyQRPreview = class(TForm)

      ToolBar1: TToolBar;
      ToolButton1: TToolButton;
      btnZoomFit: TToolButton;
      btnZoom100: TToolButton;
      btnZoomToWidth: TToolButton;
      Separator1: TToolButton;
      btnFirstPage: TToolButton;
      btnPreviousPage: TToolButton;
      btnNextPage: TToolButton;
      btnLastPage: TToolButton;
      Separator2: TToolButton;
      btnPrintSetup: TToolButton;
      btnPrint: TToolButton;
      Separator3: TToolButton;
      btnSaveReport: TToolButton;
      btnLoadReport: TToolButton;
      Images: TImageList;
      btnZoomIn: TToolButton;
      btnZoomOut: TToolButton;
      PopupMenu1: TPopupMenu;
      WMFExport: TMenuItem;
      QRPExport1: TMenuItem;
      JPGExport1: TMenuItem;
      psd_main: TPrinterSetupDialog;
      sd: TSaveDialog;
      GIFExport1: TMenuItem;
      spd_main: TSavePictureDialog;
      ToolButton2: TToolButton;
      iml_empty: TImageList;
      btnSplit: TToolButton;
      ToolButton4: TToolButton;
      pl_preview: TPanel;
      QRPreview2: TQRPreview;
      QRPreview: TQRPreview;
      CSVExport: TMenuItem;
      HTMLExport: TMenuItem;
      ASCIIExport: TMenuItem;
      N1: TMenuItem;
      N2: TMenuItem;
      QRTextFilter1: TQRTextFilter;
      QRCSVFilter1: TQRCSVFilter;
      QRHTMLFilter1: TQRHTMLFilter;
      cbGotoPage: TComboBox;
      btnClipboard: TToolButton;
      ToolButton7: TToolButton;
      btnExit: TToolButton;
      EXcelExport: TMenuItem;
      PopupMenu2: TPopupMenu;
      HorizontalSplit: TMenuItem;
      VerticalSplit: TMenuItem;
      OnePageView: TMenuItem;
      ed_Focus: TEdit;
      btnSearch: TToolButton;
      cb_Result: TComboBox;
      btnMatchCase: TToolButton;
      ToolButton3: TToolButton;
      btnStayOnTop: TToolButton;
      Panel1: TPanel;
      StatusBar: TStatusBar;
      Gauge: TGauge;
      procedure btnPreviousPageClick(Sender: TObject);
      procedure btnNextPageClick(Sender: TObject);
      procedure btnZoomInClick(Sender: TObject);
      procedure btnZoomOutClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure QRPreviewPageAvailable(Sender: TObject; PageNum: Integer);
      procedure FormCreate(Sender: TObject);
      procedure btnLoadReportClick(Sender: TObject);
      procedure btnPrintSetupClick(Sender: TObject);
      procedure btnZoomFitClick(Sender: TObject);
      procedure btnZoom100Click(Sender: TObject);
      procedure btnZoomToWidthClick(Sender: TObject);
      procedure btnFirstPageClick(Sender: TObject);
      procedure btnLastPageClick(Sender: TObject);
      procedure QRPreviewProgressUpdate(Sender: TObject; Progress: Integer);
      procedure btnPrintClick(Sender: TObject);
      procedure QRPExport1Click(Sender: TObject);
      procedure GIFExport1Click(Sender: TObject);
      procedure JPGExport1Click(Sender: TObject);
      procedure WMFExportClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
         MousePos: TPoint; var Handled: Boolean);
      procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
         MousePos: TPoint; var Handled: Boolean);
      procedure FormResize(Sender: TObject);
      procedure ReportExport(Sender: TObject);
      procedure cbGotoPageChange(Sender: TObject);
      procedure btnClipboardClick(Sender: TObject);
      procedure btnExitClick(Sender: TObject);
      procedure ScreenSplit(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
         WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
      procedure btnSearchClick(Sender: TObject);
      procedure cb_ResultChange(Sender: TObject);
      procedure cb_ResultKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure btnStayOnTopClick(Sender: TObject);
   private
    { Private declarations }
      FQuickReport: TQuickRep;
      FQRPrinter: TQRPrinter;
      FFromPage, FToPage, FNumCopies: integer;
      FDuplex: Boolean;
      FCompositeError: Boolean;

      FWorkFileName: string;

      FCompRepList: TList;

      function StrInMetafile(AMetafile: TMetafile): boolean;

      function MultiByteReplace(AValue: string): string; overload;
      function MultiByteReplace(AValue: WideString): WideString; overload;
      function TempFilename: string;

      function SaveWMF: boolean;
//      function CombineQRP(sFileName: string; sList: TStrings): integer;
      function RangeFromQRP(sFileName, dFileName: string): boolean;

      procedure Init;
      procedure GotoPage(Page: integer);
      procedure UpdateButtons;

      function getQuickReport: TQuickRep;

      function getFirstPage: integer;
      function getLastPage: integer;
      function getNumCopies: integer;
      function getDuplex: Boolean;

      procedure SaveToGif(AReport: TQuickRep; AGauge: TGauge);
      procedure SaveToJpeg(AReport: TQuickRep; AGauge: TGauge);
      procedure SaveToEXcel(XLSFileName: string; AGauge: TGauge);
      procedure QRCompRepAdd(Sender: TObject);

   public
    { Public declarations }
      bPleaseInit: Boolean;
      bCanPrint: boolean;

      constructor CreatePreview(AOwner: TComponent; aQRPrinter: TQRPrinter);

      property QRPrinter: TQRPrinter read FQRPrinter write FQRPrinter;

      property QuickReport: TQuickRep read getQuickReport write FQuickReport;

      property FromPage: integer read getFirstPage write FFromPage;
      property ToPage: integer read getLastPage write FToPage;
      property NumCopies: integer read getNumCopies write FNumCopies;
      property Duplex: Boolean read getDuplex write FDuplex;
   end;
{
   TmyMetaRec = class
      sData: string;
      iRect: TRect;
      iType: DWORD;
   end;
}
function MetaEnum(
   DC: THandle;
   HandleTable: pointer;
   MetaRec: Pointer;
   Count: word;
   dummy: pointer): shortint stdcall;

procedure RegisterMyQRPreview(aCompRepPointer: Pointer = nil);

var
   myQRPreview: TmyQRPreview;
   FSearchBusy: Boolean;
   FFound: Boolean;
   FSearchStr: string;
   FMatchCase: Boolean;
   pCompRep: Pointer;

//   myMetaRec: TmyMetaRec;
//   myMetaRecList: TStringList;

implementation

{$R *.dfm}

procedure RegisterMyQRPreview(aCompRepPointer: Pointer = nil);
begin
   RegisterPreviewClass(TQRQRPPreviewInterface);

   pCompRep := aCompRepPointer;

end;

function TQRQRPPreviewInterface.Show(AQRPrinter: TQRPrinter): TWinControl;
begin
   Result := TmyQRPreview.CreatePreview(Application, AQRPrinter);

   TmyQRPreview(Result).Show;
end;

function TQRQRPPreviewInterface.ShowModal(AQRPrinter: TQRPrinter): TWinControl;
begin
   Result := TmyQRPreview.CreatePreview(Application, AQRPrinter);

   TmyQRPreview(Result).ShowModal;
end;

function MetaEnum(
   DC: THandle;
   HandleTable: pointer;
   MetaRec: Pointer;
   Count: word;
   dummy: pointer): shortint stdcall;
var
   aStr: string;
   Ofs: integer;
   Len: integer;
//   myRect: TRect;
   iType: DWORD;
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
   end else
      Result := 1;
end;

function TmyQRPreview.StrInMetafile(AMetafile: TMetafile): boolean;
{
var
   i, row, col: integer;
   tmp: string;
   first: boolean;
   ileft, iwidth, iheight: integer;
}
begin
   while FSearchBusy do Application.ProcessMessages;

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

function TmyQRPreview.MultiByteReplace(AValue: string): string;
var
   i: integer;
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

      end else
      begin
         Result := Result + AValue[i];
         inc(i);
      end;
   end;
end;

function TmyQRPreview.MultiByteReplace(AValue: WideString): WideString;
var
   i: integer;
begin
   Result := EmptyStr;
   for i := 0 to Length(AValue) do
   begin
      if ByteType(AValue, i) in [mbLeadByte, mbTrailByte] then
      begin
         if (ByteType(AValue, i) = mbLeadByte) and (ByteType(AValue, i + 1) = mbTrailByte) then
            Result := Result + Copy(AValue, i, 1);
      end else
      begin
         Result := Result + Copy(AValue, i, 1);
      end;
   end;
end;

function TmyQRPreview.TempFilename: string;
var
   AName,
      ADir: array[0..80] of char;
begin
   GetTempPath(30, adir);
   GetTempFilename(aDir, 'QRP', 0, aName);
   result := StrPas(aName);
end;

function TmyQRPreview.getQuickReport: TQuickRep;
var
   i: integer;
begin
   if Self.FQuickReport <> nil then
      Result := Self.FQuickReport
   else
      Result := TQuickRep(QRPrinter.Master);
end;

function TmyQRPreview.getFirstPage: integer;
begin
   Result := FFromPage;
   if Result <= 0 then Result := 1;
end;

function TmyQRPreview.getLastPage: integer;
begin
   Result := FToPage;
   if Result <= 0 then Result := QRPrinter.PageCount;
end;

function TmyQRPreview.getNumCopies: integer;
begin
   Result := FNumCopies;
   if Result <= 0 then Result := 1;
end;

function TmyQRPreview.getDuplex: Boolean;
begin
   Result := FDuplex;
end;

function TmyQRPreview.SaveWMF: boolean;
var
   nIdx: integer;
   aMetafile: TMetafile;

   StoreDir, FileName, FileExt, TargetFileName: string;
begin

   StoreDir := ExtractFilePath(FWorkFileName);
   FileName := ExtractFileName(FWorkFileName);
   FileExt := ExtractFilePath(FWorkFileName);

   FileName := StringReplace(FileName, FileExt, '', [rfReplaceAll]);

   try

      for nIdx := 1 to QRPrinter.PageCount do
      begin
         aMetaFile := QRPrinter.GetPage(nIdx);

         aMetaFile.Enhanced := True;

         TargetFileName := StoreDir + FileName + FormatFloat('_000', nIdx) + '.wmf';

         if FileExists(TargetFileName) then DeleteFile(TargetFileName);

         aMetaFile.SaveToFile(TargetFileName);
      end;

      result := True;
   finally
      DeleteFile(TempFileName);
   end;
end;

function TmyQRPreview.RangeFromQRP(sFileName, dFileName: string): boolean;
var
   plDest: TQRPageList;
   nIdx: integer;
   aMetafile: TMetafile;
   aFileHeader: TQRFileHeader;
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

      Result := True;
   finally
      plDest.free;
   end;
end;
(*
function TmyQRPreview.CombineQRP(sFileName: string; sList: TStrings): integer;
var
   plSrc, plDest: TQRPageList;
   FileCount, nIdx: integer;
   aMetafile: TMetafile;
   aFileHeader: TQRFileHeader;
begin
  {
  Some simple error checking to make sure the correct parameters
  have been passed in.
  }
   result := 0;

   if sFileName = '' then
      result := -1;

   if (sList = nil) then
      result := -2;

   if (sList.Count = 0) then
      result := -3;

   if result = 0 then
   begin
    {
    Each page of a rendered report is stored in the qrprinter's
    PageList.  We'll need two of them to merge the QRP files
    }

      plSrc := TQRPageList.Create;
      plDest := TQRPageList.Create;
    {
    The PageList object has a TQRStream to hold the data.  The source
    pagelist will create it's TQRStream when we load the QRP files.
    The destination PageList will need to have it's TQRStream created
    by us first
    }
      plDest.Stream := TQRStream.Create(100000);

      with plSrc do
      begin
      { Loop through the list of file names }
         for FileCount := 0 to (sList.Count - 1) do
         begin

        { Clear the PageList of the previous file's data }
            Clear;

        { Load the QRP file, which will create the TQRStream that it needs }
            LoadFromFile(sList[FileCount]);

        { Loop through each page and add it to the destination PageList }
            for nIdx := 1 to PageCount do
            begin
          { Retrieve the current page as a metafile }
               aMetaFile := GetPage(nIdx);

          { Add it to the destination }
               plDest.AddPage(AMetafile);
            end;
         end;

      {
      At this point the destination PageList has all of the pages from
      the list of QRP files.  It's header will have the pagecount of the
      the last QRP file to be read in.  Here's where we fix it.
      }
         with plDest.Stream do
         begin
        // Go to the start of the stream
            Position := 0;

        // Read in the header block
            Read(aFileHeader, SizeOf(TQRFileHeader));

        {
        Update the pagecount member of the header with the actual
        count of pages
        }
            aFileHeader.PageCount := plDest.PageCount;

        { Go back to the start again }
            Position := 0;

        { Write the updated header back into the PageList }
            write(aFileHeader, SizeOf(TQRFileHeader));
         end;

      // Everything should be all set, now save the file.
         plDest.SaveToFile(sFileName);
      end;
    { All done, free the pagelists }

      plDest.free;
      plSrc.free;
   end;
end;
*)

constructor TmyQRPreview.CreatePreview(AOwner: TComponent; aQRPrinter: TQRPrinter);
var
   RepCnt: integer;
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
         end else
         begin
            QuickReport := TQRCompositeReport(pCompRep^).Reports.Items[0];

            if not Assigned(FCompRepList) then
               FCompRepList := TList.Create;
            FCompRepList.Clear;

            for RepCnt := 0 to TQRCompositeReport(pCompRep^).Reports.Count - 1 do
               FCompRepList.Assign(TQRCompositeReport(pCompRep^).Reports);

         end;
      end else
      begin
         QuickReport := TQuickRep(QRPrinter.Master);
      end;

      QRPreview2.QRPrinter := aQRPrinter;

      QRPreview.QRPrinter := aQRPrinter;

      if (QRPrinter <> nil) and (QRPrinter.Title <> '') then
         Caption := QRPrinter.Title;

      self.StatusBar.Panels[3].Text := '[ ' + QuickReport.Name + ' ]';
   except
      Screen.Cursor := crDefault;
   end;
end;

procedure TmyQRPreview.Init;
var
   OffSet: integer;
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
   i: integer;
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

procedure TmyQRPreview.FormClose(Sender: TObject;
   var Action: TCloseAction);
begin
   // preview modal 로 띄우지 않을경우 여러개 떠있을때는 미리보기 화면 닫으면 안됨...
   //QRPrinter.ClosePreview(Self);
   Action := caFree;
end;

procedure TmyQRPreview.FormShow(Sender: TObject);
begin
  { Signal ourselves that we need to update the form }
   bPleaseInit := True;

end;

procedure TmyQRPreview.FormCreate(Sender: TObject);
begin
  { We can disable functionality at runtime }
   bCanPrint := True;
   FWorkFileName := 'QRp' + FormatDateTime('yyyyMMddhhmmss', now) + '.gif';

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

procedure TmyQRPreview.btnPreviousPageClick(Sender: TObject);
begin
   Application.ProcessMessages;

   if QRPreview2.Visible then
   begin
      if QRPreview.PageNumber > 1 then
         QRPreview.PageNumber := QRPreview.PageNumber - 1;

      QRPreview2.PageNumber := QRPreview.PageNumber + 1;
   end else
   begin
      if QRPreview.PageNumber > 1 then
         QRPreview.PageNumber := QRPreview.PageNumber - 1;
   end;
   //Caption := '[ ' + QRPreview.QRPrinter.Title + ' ]' + IntToStr(QRPreview.PageNumber) + ' / ' + IntToStr(QRPrinter.PageCount);
   UpdateButtons;
end;

procedure TmyQRPreview.btnNextPageClick(Sender: TObject);
begin
   Application.ProcessMessages;

   if QRPreview2.Visible then
   begin
      if QRPreview.PageNumber < (QRPrinter.PageCount - 1) then
         QRPreview.PageNumber := QRPreview.PageNumber + 1;

      QRPreview2.PageNumber := QRPreview.PageNumber + 1;
   end else
   begin
      if QRPreview.PageNumber < QRPrinter.PageCount then
         QRPreview.PageNumber := QRPreview.PageNumber + 1;
   end;
   //Caption := '[ ' + QRPreview.QRPrinter.Title + ' ]' + IntToStr(QRPreview.PageNumber) + ' / ' + IntToStr(QRPrinter.PageCount);
   UpdateButtons;
end;

procedure TmyQRPreview.btnZoomInClick(Sender: TObject);
begin
   Application.ProcessMessages;
   with QRPreview do
      Zoom := Zoom + 10;

   if QRPreview2.Visible then
   begin
      with QRPreview2 do
      begin
         Zoom := Zoom + 10;
      end;
   end;
end;

procedure TmyQRPreview.btnZoomOutClick(Sender: TObject);
begin
   Application.ProcessMessages;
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
end;

procedure TmyQRPreview.QRPreviewPageAvailable(Sender: TObject;
   PageNum: Integer);
begin
   Init;

   Caption := QRPreview.QRPrinter.Title;

{
   if PageNum = 1 then
      Caption := QRPreview.QRPrinter.Title + ' - 1 page'
   else
      Caption := QRPreview.QRPrinter.Title + ' - ' + IntToStr(PageNum) + ' pages';
}
   case QRPreview.QRPrinter.Status of
      mpReady: StatusBar.Panels[2].Text := 'Ready';
      mpBusy: StatusBar.Panels[2].Text := 'Busy';
      mpFinished: begin
            StatusBar.Panels[2].Text := 'Finished';
            Self.cbGotoPage.ItemIndex := 0;
            Screen.Cursor := crArrow;
         end;
   end;

   UpdateButtons;
end;

procedure TmyQRPreview.btnLoadReportClick(Sender: TObject);
begin
   with TOpenDialog.Create(Application) do
   begin
      try
         Title := 'Load report';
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
               ShowMessage('Error!  File does not exist');
      finally
         free;
      end;
   end;
end;

procedure TmyQRPreview.btnPrintSetupClick(Sender: TObject);
begin
   if FCompositeError then
   begin
      Qrprinter.PrintSetup;

      NumCopies := Qrprinter.Copies;
      Duplex := Qrprinter.Duplex;
      FromPage := Qrprinter.FirstPage;
      ToPage := Qrprinter.LastPage;
   end else
   begin
      QuickReport.PrinterSetup;

      NumCopies := QuickReport.PrinterSettings.Copies;
      Duplex := QuickReport.PrinterSettings.Duplex;
      FromPage := QuickReport.PrinterSettings.FirstPage;
      ToPage := QuickReport.PrinterSettings.LastPage;
   end;
end;

procedure TmyQRPreview.btnZoomFitClick(Sender: TObject);
begin
   Application.ProcessMessages;

   QRPreview.ZoomToFit;

   QRPreview2.ZoomToFit;

end;

procedure TmyQRPreview.btnZoom100Click(Sender: TObject);
begin
   Application.ProcessMessages;

   with QRPreview do
      Zoom := 100;

   if QRPreview2.Visible then
   begin
      with QRPreview2 do
      begin

         Zoom := 100;
      end;
   end;
end;

procedure TmyQRPreview.btnZoomToWidthClick(Sender: TObject);
begin
   Application.ProcessMessages;

   QRPreview.ZoomToWidth;
   QRPreview2.ZoomToWidth;

end;

procedure TmyQRPreview.btnFirstPageClick(Sender: TObject);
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
   //Caption := '[ ' + QRPreview.QRPrinter.Title + ' ] 1 / ' + IntToStr(QRPrinter.PageCount);

   UpdateButtons;
end;

procedure TmyQRPreview.btnLastPageClick(Sender: TObject);
begin
   Application.ProcessMessages;


   if QRPreview2.Visible then
   begin
      QRPreview2.PageNumber := QRPrinter.PageCount;
      QRPreview.PageNumber := QRPrinter.PageNumber - 1;
   end else
   begin
      QRPreview.PageNumber := QRPrinter.PageCount;
   end;
   //Caption := '[ ' + QRPreview.QRPrinter.Title + ' ]' + IntToStr(QRPreview.PageNumber) + ' / ' + IntToStr(QRPrinter.PageCount);
   UpdateButtons;

end;

procedure TmyQRPreview.QRPreviewProgressUpdate(Sender: TObject;
   Progress: Integer);
begin
   with QRPreview do
   begin
      //StatusBar.Panels.Items[0].Text := intTostr(Progress) + '%';
      self.Gauge.Progress := Progress;

      StatusBar.Panels.Items[1].Text := '[ Page ' + intTostr(PageNumber) + ' of ' + intTostr(QRPrinter.PageCount) + ' ]';

      btnSplit.Enabled := self.QRPrinter.PageCount > 1;

   end;
   //Caption := '[ ' + QRPreview.QRPrinter.Title + ' ]' + IntToStr(QRPreview.PageNumber) + ' / ' + IntToStr(QRPrinter.PageCount);
end;

procedure TmyQRPreview.SaveToGif(AReport: TQuickRep; AGauge: TGauge);
var
   BMP: TBitMap;
   GIF: TGifImage; //uses 절에 GifImage 추가...
   StoredUnits: TQRUnit;
   i: integer;
   StoreDir, FileName, FileExt, TargetFileName: string;
begin
   StoreDir := ExtractFilePath(FWorkFileName);
   FileName := ExtractFileName(FWorkFileName);
   FileExt := ExtractFileExt(FWorkFileName);

   FileName := StringReplace(FileName, FileExt, '', [rfReplaceAll]);

   //AReport.Prepare;
   StoredUnits := AReport.Units;
   AReport.Units := Pixels;
   Screen.Cursor := crHourGlass;
   try
      AGauge.MaxValue := AReport.QRPrinter.PageCount;
      for i := 1 to AReport.QRPrinter.PageCount do begin

         if not ((i >= FromPage) and (i <= ToPage)) then Continue;

         BMP := TBitMap.Create;
         GIF := TGifImage.Create;
         try
            BMP.Width := Round(AReport.Page.Width);
            BMP.Height := Round(AReport.Page.Length);
//          QuickReport1.QRPrinter.PageNumber:=i;
            BMP.Canvas.Draw(0, 0, AReport.QRPrinter.GetPage(i));
            GIF.Assign(BMP);
            TargetFileName := StoreDir + FileName + FormatFloat('_000', i) + '.gif';
            if FileExists(TargetFileName) then DeleteFile(TargetFileName);
            GIF.SaveToFile(TargetFileName);
         finally
            BMP.Free;
            GIF.Free;
         end;
         AGauge.Progress := i;
      end;
   finally
      AReport.Units := StoredUnits;
      Screen.Cursor := crDefault;
   end;

end;

procedure TmyQRPreview.SaveToJpeg(AReport: TQuickRep; AGauge: TGauge);
var
   BMP: TBitMap;
   JPG: TJpegImage;
   StoredUnits: TQRUnit;
   i: integer;
   StoreDir, FileName, FileExt, TargetFileName: string;
begin
   StoreDir := ExtractFilePath(FWorkFileName);
   FileName := ExtractFileName(FWorkFileName);
   FileExt := ExtractFilePath(FWorkFileName);

   FileName := StringReplace(FileName, FileExt, '', [rfReplaceAll]);

   //AReport.Prepare;

   StoredUnits := AReport.Units;

   AReport.Units := Pixels;

   Screen.Cursor := crHourGlass;

   try
      AGauge.MaxValue := AReport.QRPrinter.PageCount;
      for i := 1 to AReport.QRPrinter.PageCount do begin

         if not ((i >= FromPage) and (i <= ToPage)) then Continue;

         BMP := TBitMap.Create;
         JPG := TJpegImage.Create;
         try
            BMP.Width := Round(AReport.Page.Width);
            BMP.Height := Round(AReport.Page.Length);
//          QuickReport1.QRPrinter.PageNumber:=i;
            BMP.Canvas.Draw(0, 0, AReport.QRPrinter.GetPage(i));
            JPG.Assign(BMP);
            JPG.CompressionQuality := 95;
            JPG.Compress;
            TargetFileName := StoreDir + FileName + FormatFloat('_000', i) + '.jpg';
            if FileExists(TargetFileName) then DeleteFile(TargetFileName);
            JPG.SaveToFile(TargetFileName);
         finally
            try BMP.FreeImage; except end;
            try BMP.Free; except end;
            try JPG.Free; except end;
         end;

         AGauge.Progress := i;
      end;
   finally
      AReport.Units := StoredUnits;
      Screen.Cursor := crDefault;
   end;
end;

procedure TmyQRPreview.btnPrintClick(Sender: TObject);
{
var
  SrcFileName, DestFileName, CopyFileName: string;
  i: integer;
  RepeatPrint: boolean;
  CopyList: TStringList;
}
begin

   if FCompositeError then
      QRPrinter.Print
   else
      QuickReport.Print;

{
   1. QuickReport.Print;
   2. QuickReport.QRPrinter.Print;

   두 메소드의 차이점이 뭔지 모르겠다...

   2번의 경우 출력물에 약간 영향이 있는듯 싶다..

  if (FromPage > 0) or (QRPrinter.Master = nil) then
  begin

    SrcFileName := TempFileName;
    DestFileName := TempFileName;
    CopyFileName := TempFileName;

    QRPrinter.Save(SrcFileName);

    RangeFromQRP(SrcFileName, DestFileName);

    //with TQRPrinter.Create(QuickReport) do
      with TQRPrinter.Create do
    begin
      PrinterIndex := QuickReport.PrinterSettings.PrinterIndex;

      if NumCopies > 1 then begin
        CopyList := TStringList.Create;

        for i := 1 to NumCopies do
          CopyList.Add(DestFileName);

        CombineQRP(CopyFileName, CopyList);

        CopyList.Free;

        Load(CopyFileName);
      end
      else
        Load(DestFileName);

      Print;
      Free;
    end;

    DeleteFile(CopyFileName);
    DeleteFile(DestFileName);
    DeleteFile(SrcFileName);

  end else
  begin
    QuickReport.PrinterSettings.PrinterIndex := QRPrinter.PrinterIndex;

    if NumCopies > 1 then
    begin
      QRPrinter.Copies := NumCopies;

      RepeatPrint := QRPrinter.Copies = 1;
    end else
    begin
      RepeatPrint := False;
    end;

    if RepeatPrint then
    begin
      for i := 1 to NumCopies do
        QRPrinter.Print;
    end else
    begin
      QuickReport.PrinterSettings.Copies := NumCopies;
      QRPrinter.Print;
    end;
  end;
}
end;

procedure TmyQRPreview.QRPExport1Click(Sender: TObject);
var
   SrcFileName: string;
begin
   SrcFileName := TempFileName;
   try
      QRPrinter.Save(SrcFileName);

      if sd.Execute then
      begin
         if FileExists(sd.FileName) then DeleteFile(sd.FileName);

         RangeFromQRP(SrcFileName, sd.FileName);
      end;
   finally
      DeleteFile(SrcFileName);
   end;


end;

procedure TmyQRPreview.GIFExport1Click(Sender: TObject);
begin
   try
      with sPd_main do
      begin
         InitialDir := ExtractFilePath(ParamStr(0));
         FileName := ExtractFileName(FWorkFileName);
         Filter := 'GIF Image (*.gif)|*.gif'; //JPEG Image File (*.jpg)|*.jpg,*.jpeg
         DefaultExt := 'gif';
      end;

      if sPd_main.Execute then
      begin
         FWorkFileName := sPd_main.FileName;

         if FileExists(FWorkFileName) then
         begin
            ShowMessage(FWorkFileName + '이 이미 존재합니다.' + #13#13 +
               '다른 파일명을 지정하십시오.' + #13);
            exit;
         end;
         SaveToGif(QuickReport, Gauge);
      end;
   finally
   end;

end;

procedure TmyQRPreview.JPGExport1Click(Sender: TObject);
begin
   try
      with sPd_main do
      begin
         InitialDir := ExtractFilePath(ParamStr(0));
         FileName := ExtractFileName(FWorkFileName);
         Filter := 'JPEG Image File (*.jpg)|*.jpg,*.jpeg';
         DefaultExt := 'jpg';
      end;


      if sPd_main.Execute then
      begin
         FWorkFileName := sPd_main.FileName;

         if FileExists(FWorkFileName) then
         begin
            ShowMessage(FWorkFileName + '이 이미 존재합니다.' + #13#13 +
               '다른 파일명을 지정하십시오.' + #13);
            exit;
         end;
         SaveToJpeg(QuickReport, Gauge);
      end;
   finally
   end;

end;

procedure TmyQRPreview.WMFExportClick(Sender: TObject);
var
   FileExt: string;
begin
   try
      with sd do
      begin
         InitialDir := ExtractFilePath(ParamStr(0));
         FileName := ExtractFileName(FWorkFileName);
         FileExt := ExtractFileExt(FileName);
         FileName := StringReplace(FileName, FileExt, '.wmf', [rfReplaceAll]);
         Filter := 'Window Meta File (*.wmf)|*.wmf';
         DefaultExt := 'wmf';
      end;


      if sd.Execute then
      begin
         FWorkFileName := sd.FileName;

         if FileExists(FWorkFileName) then
         begin
            ShowMessage(FWorkFileName + '이 이미 존재합니다.' + #13#13 +
               '다른 파일명을 지정하십시오.' + #13);
            exit;
         end;
         SaveWMF;

      end;
   finally
   end;


end;

procedure TmyQRPreview.FormDestroy(Sender: TObject);
begin
   try
      if Assigned(FCompRepList) then
      begin
         FCompRepList.Clear;
         FCompRepList.Free;
      end;
   except
   end;

   myQRPreview := nil;
end;

procedure TmyQRPreview.FormMouseWheelDown(Sender: TObject;
   Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
   if QRPreview2.Visible then
      if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
         QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
      else
         QRPreview2.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
   else
      QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
end;

procedure TmyQRPreview.FormMouseWheelUp(Sender: TObject;
   Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
   if QRPreview2.Visible then
      if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
         QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0)
      else
         QRPreview2.Perform(WM_VSCROLL, SB_LINEUP, 0)
   else
      QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0);

end;

procedure TmyQRPreview.FormResize(Sender: TObject);
begin
   if self.QRPreview2.Visible then
   begin
      self.QRPreview.Width := self.ClientWidth div 2;
   end;

end;

procedure TmyQRPreview.ReportExport(Sender: TObject);
var
   FileExt: string;
begin
   try

      with sd do
      begin
         InitialDir := ExtractFilePath(ParamStr(0));
         FileName := 'QRp' + FormatDateTime('yyyyMMddhhmmss', now);

         if Sender = Self.CSVExport then
         begin
            Filter := '콤마로 구분된 텍스트 파일 (*.csv)|*.csv';
            DefaultExt := 'csv';
         end else if Sender = Self.HTMLExport then
         begin
            Filter := 'HTML 파일 (*.htm)|*.htm';
            DefaultExt := 'htm';
         end else if Sender = Self.ASCIIExport then
         begin
            Filter := '텍스트 파일 (*.txt)|*.txt';
            DefaultExt := 'txt';
         end else if Sender = Self.EXcelExport then
         begin
            Filter := 'Excel 파일 (*.xls)|*.xls';
            DefaultExt := 'xls';
         end;

      end;

      if sd.Execute then
      begin
         FileExt := LowerCase(ExtractFileExt(sd.FileName));

         if FileExists(sd.FileName) then
         begin
            ShowMessage(sd.FileName + '이 이미 존재합니다.' + #13#13 +
               '다른 파일명을 지정하십시오.' + #13);
            exit;
         end;

         with Self.QRPrinter do
         begin

            if pos('csv', FileExt) > 0 then
               ExportToFilter(TQRCommaSeparatedFilter.Create(sd.FileName))
            else if pos('txt', FileExt) > 0 then
               ExportToFilter(TQRAsciiExportFilter.Create(sd.FileName))
            else if pos('htm', FileExt) > 0 then
               ExportToFilter(TQRHTMLDocumentFilter.Create(sd.FileName))
            else if pos('xls', FileExt) > 0 then
               Self.SaveToEXcel(sd.FileName, Gauge)
            else
               ShowMessage('지원되지 않는 파일 형식입니다.');

         end;
      end;
   finally
   end;

end;

procedure TmyQRPreview.cbGotoPageChange(Sender: TObject);
begin
   GotoPage(cbGotoPage.ItemIndex + 1);
end;

procedure TmyQRPreview.GotoPage(Page: integer);
begin

   if QRPreview2.Visible then
   begin
      if Qrprinter.PageCount <= Page then Page := Qrprinter.PageCount - 1;

      if Page < 1 then Page := 1;

      QRPreview.PageNumber := Page;

      QRPreview2.PageNumber := QRPreview.PageNumber + 1;
   end else
   begin
      QRPreview.PageNumber := Page;
   end;

   UpdateButtons;

   ed_focus.SetFocus;

end;

procedure TmyQRPreview.btnClipboardClick(Sender: TObject);
var
   AFormat: Word;
   AData: THandle;
   APalette: HPalette;
   BMP: TBitMap;
   StoredUnits: TQRUnit;
begin

   BMP := TBitMap.Create;
   StoredUnits := QuickReport.Units;
   try

      QuickReport.Units := Pixels;


      BMP.Width := Round(QuickReport.Page.Width);
      BMP.Height := Round(QuickReport.Page.Length);

      //BMP.Width := Round(QRPrinter.PaperWidth);
      //BMP.Height := Round(QRPrinter.PaperLength);

      BMP.Canvas.Draw(0, 0, TGraphic(QRPrinter.GetPage(QRPreview.PageNumber)));

      BMP.SaveToClipboardFormat(AFormat, AData, APalette);

      ClipBoard.SetAsHandle(AFormat, AData);

   finally
      BMP.FreeImage;
      BMP.Free;
      QuickReport.Units := StoredUnits;
   end;

end;

procedure TmyQRPreview.btnExitClick(Sender: TObject);
begin
   try QuickReport.Cancel; except end;

   Close;
end;

procedure TmyQRPreview.SaveToEXcel(XLSFileName: string; AGauge: TGauge);
var
   CSVData: TStringList;
   CSVFilter: TQRCommaSeparatedFilter;
   CSVFileName: string;
   idxRowCount: integer;
begin
   CSVFileName := TempFilename;
   CSVData := TStringList.Create;
   CSVFilter := TQRCommaSeparatedFilter.Create(CSVFileName);

   Self.ToolBar1.Enabled := False;
   try
      CSVData.Clear;

      QRPrinter.ExportToFilter(CSVFilter);

      CSVData.LoadFromFile(CSVFileName);

      Screen.Cursor := crHourGlass;
      AGauge.MaxValue := CSVData.Count;

      for idxRowCount := 0 to CSVData.Count - 1 do
      begin
         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], #9, '', [rfReplaceAll]);
         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], #10, '', [rfReplaceAll]);
         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], #13, '', [rfReplaceAll]);

         CSVData.Strings[idxRowCount] := MultiByteReplace(CSVData.Strings[idxRowCount]);

         CSVData.Strings[idxRowCount] := StringReplace(CSVData.Strings[idxRowCount], '","', '"' + #9 + '"', [rfReplaceAll]);

         AGauge.Progress := idxRowCount;


      end;

      CSVFileName := StringReplace(CSVFileName, 'csv', 'xls', [rfReplaceAll]);

      CSVData.SaveToFile(XLSFileName);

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

procedure TmyQRPreview.ScreenSplit(Sender: TObject);
var
   SplitKind: integer;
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
         0: begin
               QRPreview.Align := alClient;
               QRPreview.Zoom := 100;
            end;
         1: begin
               QRPreview.Align := alTop;
               QRPreview.Height := pl_preview.Height div 2;
               QRPreview.ZoomToWidth;
               QRPreview2.ZoomToWidth;
            end;
         2: begin
               QRPreview.Align := alLeft;
               QRPreview.Width := pl_preview.Width div 2;
               QRPreview.ZoomToFit;
               QRPreview2.ZoomToFit;
            end;
      end;
      QRPreview2.Visible := TMenuItem(Sender).Tag > 0;

   end;

end;

procedure TmyQRPreview.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if self.ActiveControl = cb_Result then Exit;

   case key of
      vk_Home: btnFirstPage.Click;
      vk_End: btnLastPage.Click;
      VK_PRIOR: btnPreviousPage.Click;
      VK_NEXT: btnNextPage.Click;
      vk_Up: begin
            if Sender <> cbGotoPage then

               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
                     QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0)
                  else
                     QRPreview2.Perform(WM_VSCROLL, SB_LINEUP, 0)
               else
                  QRPreview.Perform(WM_VSCROLL, SB_LINEUP, 0);

         end;
      vk_Down: begin
            if Sender <> cbGotoPage then

               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
                     QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
                  else
                     QRPreview2.Perform(WM_VSCROLL, SB_LINEDOWN, 0)
               else
                  QRPreview.Perform(WM_VSCROLL, SB_LINEDOWN, 0);


         end;
      vk_Left: begin
            if Sender <> cbGotoPage then
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
                     QRPreview.Perform(WM_HSCROLL, SB_LINELEFT, 0)
                  else
                     QRPreview2.Perform(WM_HSCROLL, SB_LINELEFT, 0)
               else
                  QRPreview.Perform(WM_HSCROLL, SB_LINELEFT, 0);

         end;
      vk_Right: begin
            if Sender <> cbGotoPage then
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
                     QRPreview.Perform(WM_HSCROLL, SB_LINERIGHT, 0)
                  else
                     QRPreview2.Perform(WM_HSCROLL, SB_LINERIGHT, 0)
               else
                  QRPreview.Perform(WM_HSCROLL, SB_LINERIGHT, 0);
         end;
   end;
end;

procedure TmyQRPreview.FormMouseWheel(Sender: TObject; Shift: TShiftState;
   WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
   if ssMiddle in Shift then
      case wheeldelta of
         120: begin
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
                     QRPreview.Zoom := QRPreview.Zoom + 10
                  else
                     QRPreview2.Zoom := QRPreview2.Zoom + 10
               else
                  QRPreview.Zoom := QRPreview.Zoom + 10;
            end;
         -120: begin
               if QRPreview2.Visible then
                  if PtInRect(QRPreview.BoundsRect, Mouse.CursorPos) then
                     QRPreview.Zoom := QRPreview.Zoom - 10
                  else
                     QRPreview2.Zoom := QRPreview2.Zoom - 10
               else
                  QRPreview.Zoom := QRPreview.Zoom - 10;
            end;
      end;

end;

procedure TmyQRPreview.btnSearchClick(Sender: TObject);
var
   i: integer;
   APage: TMetafile;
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
               cb_Result.Items.Add('Page ' + IntToStr(I));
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

procedure TmyQRPreview.cb_ResultChange(Sender: TObject);
var
   Page: integer;
begin

   if TryStrToint(Copy(cb_Result.Text, 5, 3), Page) then
   begin

      self.GotoPage(Page);

   end;

end;

procedure TmyQRPreview.cb_ResultKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      btnSearch.Click;
end;

procedure TmyQRPreview.btnStayOnTopClick(Sender: TObject);
begin
   if btnStayOnTop.Down then
      FormStyle := fsStayOnTop
   else
      FormStyle := fsNormal;

end;

procedure TmyQRPreview.QRCompRepAdd(Sender: TObject);
begin
   // 컴포지트 레포트를 추가해준다.
   TQRCompositeReport(Sender).Reports.Clear;
   TQRCompositeReport(Sender).Reports.Assign(FCompRepList);
end;



end.

