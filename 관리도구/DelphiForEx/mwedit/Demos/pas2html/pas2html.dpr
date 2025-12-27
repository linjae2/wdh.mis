{$APPTYPE Console}

program pas2html;

uses
  Windows,
  Classes,
  mwCustomEdit,
  mwPasSyn,
  mwHtmlExport;

var
  mwCustomEdit1: TmwCustomEdit;
  mwPasSyn1    : TmwPasSyn;
  mwHtmlExport1: TmwHtmlExport;
  sl           : TStringList;
begin
  mwCustomEdit1 := TmwCustomEdit.Create(nil);
  try
    mwPasSyn1 := TmwPasSyn.Create(mwCustomEdit1);
    mwCustomEdit1.HighLighter := mwPasSyn1;
    mwHtmlExport1 := TmwHtmlExport.Create(mwCustomEdit1);
    with mwPasSyn1 do begin
      sl := TStringList.Create;
      EnumUserSettings(sl);
      if sl.Count > 0 then UseUserSettings(sl.Count-1);
      sl.Free;
    end;
    with mwCustomEdit1 do begin
      Lines.Clear;
      if CanPaste then begin  // otherwise EAbort if no text in clipboard
        PasteFromClipboard;
        SelectAll;
        mwPasSyn1.Exporter := mwHtmlExport1;
        mwHtmlExport1.CreateHTMLFragment := true;
        mwHtmlExport1.CopyToClipboardFormat(mwCustomEdit1,mwPasSyn1,CF_TEXT);
        mwPasSyn1.Exporter := nil;
      end;
    end;
  finally
    mwCustomEdit1.Free;
  end;
end.

