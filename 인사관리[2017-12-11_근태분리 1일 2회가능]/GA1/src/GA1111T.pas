unit GA1111T;

interface

uses
  Windows , Messages, SysUtils, Variants, Classes , Graphics, Controls, Forms   ,
  Dialogs , ComCtrls, Grids   , DBGrids , StdCtrls, Buttons , AdvCombo, ColCombo,
  ExtCtrls, DB      , ADODB   , BaseGrid, AdvGrid , AdvCGrid, Menus   , QuickRpt,
  AdvObj  ;

type
  TGA1111S = class(TForm)
    Panel2: TPanel;
    rgPrintOption: TRadioGroup;
    Panel3: TPanel;
    cb_deptcd: TColumnComboBox;
    edtID: TEdit;
    edtNM: TEdit;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    bbt_find: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_close: TBitBtn;
    chbIncludeRetiree: TCheckBox;
    bbt_print: TBitBtn;
    chbJustGapoint: TCheckBox;
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    AdoQry: TADOQuery;
    advCGrid: TAdvColumnGrid;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    QRCompositeReport2: TQRCompositeReport;
    BitBtn1: TBitBtn;
    ADOPhoto: TADOQuery;
    ADOList: TADOQuery;
    BitBtn2: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure edtIDKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_findClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure rgPrintOptionClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure QRCompositeReport1AddReports(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitControl;
    procedure InitCombo(aCombo: TColumnComboBox);
    procedure InitPrintOption(aOpt: Integer);
    procedure GetQry(aOpt: Integer; aQry: TADOQuery; aID: String=''; aDeptCD: String='');
    procedure InitGrid(advGrid: TAdvColumnGrid);
    procedure DispGrid(aOpt: Integer; aQry: TADOQuery; advGrid: TAdvColumnGrid);
    procedure DeleteGrid(IsAll: Boolean);
  public
    { Public declarations }
  end;

var
  GA1111S: TGA1111S;

implementation

{$R *.dfm}

uses ComObj , DBTables, Jpeg   , Clipbrd, ExcelXP ,
     GADMCOT, mutils  , GA0000T, GA1108B, GA1109B;

procedure TGA1111S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1111S := nil;
   Action  := Cafree;
end;

procedure TGA1111S.bbt_closeClick(Sender: TObject);
begin
   close;
end;

procedure TGA1111S.InitControl;
begin
   InitCombo(cb_deptcd);
   edtID.Text := '';
   chbJustGapoint.Checked    := False;
   chbIncludeRetiree.Checked := False;
   rgPrintOption.ItemIndex   := 0;
   InitPrintOption(rgPrintOption.ItemIndex);
end;

procedure TGA1111S.InitCombo(aCombo: TColumnComboBox);
var
  i: Integer;
begin
   aCombo.ComboItems.Clear;
   with AdoQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := '  SELECT DEPT_CD, DEPT_NM            '
                + '    FROM CCDEPART                    '
                + '   WHERE GA_YN IS NOT NULL           '
                + '  ORDER BY CONVERT(INT, GA_YN), SEQ1 ';
      Open;

      if RecordCount <= 0 then exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('DEPT_NM').AsString);
            Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
      end;
   end;
   aCombo.ItemIndex := -1;
end;

procedure TGA1111S.InitPrintOption(aOpt: Integer);
begin
   edtID.Text          := '';
   edtNM.Text          := '';
   cb_deptcd.ItemIndex := -1;
   edtID.Enabled       := (aOpt = 0);
   cb_deptcd.Enabled   := (aOpt = 2);
end;

procedure TGA1111S.GetQry(aOpt: Integer; aQry: TADOQuery; aID: String=''; aDeptCD: String='');
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT  a.ID                          ');
      SQL.Add('       , a.NM                          ');
      SQL.Add('       , d.DEPT_NM   DEPTNM            ');
      SQL.Add('       , b.CODNAME   JOBTYPENM         ');
      SQL.Add('       , c.CODNAME   POSRKNM            ');
      SQL.Add('   FROM GAINSAMT a,                    ');
      SQL.Add('        CCCODEST b,                    ');
      SQL.Add('        CCCODEST c,                    ');
      SQL.Add('        CCDEPART d                     ');
      SQL.Add('  WHERE b.CODEGUBN = ''005''           ');
      SQL.Add('    AND c.CODEGUBN = ''007''           ');
      SQL.Add('    AND a.DEPT_CD    *= d.DEPT_CD      ');
      SQL.Add('    AND a.JOBTYPE_CD *= b.CCD          ');
      SQL.Add('    AND a.POSRK_CD   *= c.CCD          ');

      if not chbIncludeRetiree.Checked then
         SQL.Add('    AND LTRIM(RTRIM(RET_DTE)) IS NULL  ');

      if aOpt = 0 then
         SQL.Add('    AND (a.ID = ''' + aID + ''' OR a.NM like ''%' + aID + '%'')');

      if aOpt = 2 then
         SQL.Add('    AND a.DEPT_CD = '''+ aDeptCD + '''');
      Open;
   end;
end;

procedure TGA1111S.InitGrid(advGrid: TAdvColumnGrid);
begin
   advGrid.ClearRows(1, advGrid.RowCount-1);
end;

procedure TGA1111S.DispGrid(aOpt: Integer; aQry: TADOQuery; advGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   InitGrid(advGrid);

   if aQry.RecordCount <= 0 then
   begin
      advGrid.RowCount := 2;
      MessageDlg('찾을 정보가 없습니다.', mtInformation, [mbOK], 0);
   end
   else
      advGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;

   if (aOpt = 0) and (aQry.RecordCount = 1) then
   begin
      edtId.Text := aQry.FieldByName('ID').AsString;
      edtNM.Text := aQry.FieldByName('NM').AsString;
   end;

   for i:=0 to aQry.RecordCount-1 do
   begin
      advGrid.Cells[0,i+1] := aQry.FieldByName('ID').AsString;
      advGrid.Cells[1,i+1] := aQry.FieldByName('NM').AsString;
      advGrid.Cells[2,i+1] := aQry.FieldByName('DEPTNM').AsString;
      advGrid.Cells[3,i+1] := aQry.FieldByName('JOBTYPENM').AsString;
      advGrid.Cells[4,i+1] := aQry.FieldByName('POSRKNM').AsString;
      aQry.Next;
   end;

end;

procedure TGA1111S.DeleteGrid(IsAll: Boolean);
begin
   if IsAll then
      advCGrid.ClearRows(1, advCGrid.RowCount-1)
   else begin
      advCGrid.ClearRows(advCGrid.Row, 1);
      advCGrid.RowCount := 2;
   end;

   if advCGrid.RowCount = 1 then
      advCGrid.RowCount := 2;
end;

procedure TGA1111S.edtIDKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      bbt_findClick(nil);
end;

procedure TGA1111S.bbt_findClick(Sender: TObject);
begin
   if (rgPrintOption.ItemIndex = 0) and (Trim(edtID.Text) = '') then
   begin
      MessageDlg('검색대상을 입력하세요', mtInformation, [mbOK], 0);
      if edtID.CanFocus then edtID.SetFocus;
      exit;
   end;

   GetQry(rgPrintOption.ItemIndex, AdoQry, edtId.Text, Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]));
   DispGrid(rgPrintOption.ItemIndex, AdoQry, advCGrid);

end;

procedure TGA1111S.N1Click(Sender: TObject);
begin
   if Sender is TMenuItem then
      DeleteGrid(Boolean((Sender as TMenuItem).Tag));
end;

procedure TGA1111S.rgPrintOptionClick(Sender: TObject);
begin
   InitPrintOption(rgPrintOption.ItemIndex);
end;

procedure TGA1111S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA1111S.bbt_PreviewClick(Sender: TObject);
begin
   if Trim(advCGrid.Cells[0, advCGrid.Row]) = '' then
   begin
      MessageDlg('출력대상이 존재하지 않습니다. 조회후 출력하십시오.' , mtInformation, [mbOK], 0);
      exit;
   end;

   try
      Screen.Cursor := crHourGlass;
     if not chbJustGapoint.Checked then
     begin
        if not Assigned(GA1108R) then
           GA1108R :=  TGA1108R.Create(Application);
        GA1108R.Disp_PersonalInfo(Trim(advCGrid.Cells[0, advCGrid.Row]));
     end;

     if not Assigned(GA1109R) then
        GA1109R :=  TGA1109R.Create(Application);

     GA1109R.Disp_PersonalInfo(Trim(advCGrid.Cells[0, advCGrid.Row]));

     if (Sender is TBitBtn) then
     begin
        if (Sender as TBitBtn).Tag = 1 then
        begin
            with GA0000S.QRCompositeReport1 do
            begin
               Reports.Clear;
               if not chbJustGapoint.Checked then
                  Reports.Add(GA1108R.QuickRep1);
               Reports.Add(GA1109R.QuickRep1);
               Preview
            end;
        end
        else
           QRCompositeReport2.Print;
     end;

   finally
      Screen.Cursor := crDefault;
   end;


end;

procedure TGA1111S.QRCompositeReport1AddReports(Sender: TObject);
begin
    with QRCompositeReport2 do
    begin
       Reports.Clear;
       if not chbJustGapoint.Checked then
          Reports.Add(GA1108R.QuickRep1);
       Reports.Add(GA1109R.QuickRep1);
    end;
end;

procedure TGA1111S.BitBtn1Click(Sender: TObject);
const
  qry_S00 =
              'SELECT *'
            + ' FROM jmis..GAINSAMT'
            + ' WHERE isNull(rtrim(RET_DTE), ''29991231'') >= getdate()'

            //+ ' WHERE ID = ''D0004'' and isNull(rtrim(RET_DTE), ''29991231'') >= getdate()'
            + '   and ID not like ''A%'' and ID not like ''U%''';

  qry_S01 =
              'SELECT PHOTO'
            + ' FROM jmis..GAPHOTOT'
            + ' WHERE ID = :ID';
var
  pExcel    : ExcelApplication;
  WorkBook  : ExcelWorkbook;
  Sheet     : ExcelWorksheet;
  ID        : String;
  XL, XArr, XTitle: Variant;
  BlobField       : TBlobField;
  BS              : TBlobStream;
  bmp       : TBitmap;
  image     : TJPEGImage;
  gr        : TGraphic;
  idx, pidx : Integer;
begin
  self.ADOList.SQL.Text := qry_S00;
  ADOList.Open;
  if Not(ADOList.Eof) then begin
    idx := 1; pidx := 0;
    //엑셀을 실행
    try
      pExcel := CoExcelApplication.Create;; //(ExcelApplication)CreateOLEObject('Excel.Application');
    except
    end;
    if VarIsEmpty(pExcel) then begin //현재 Excel이 실행되어 있지 않을경우 생성
      try
      except
        MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
        Exit;
      end;
    end;
    WorkBook := pExcel.Workbooks.Add(EmptyParam, LOCALE_USER_DEFAULT);
    pExcel.Visible[LOCALE_USER_DEFAULT] := true;
    Sheet := WorkBook.ActiveSheet as ExcelWorksheet;

    ADOPhoto.SQL.Text := qry_S01;
    while Not (ADOList.Eof) do begin
      inc(idx, 1);
      Sheet.Cells.Item[idx, 2].Value := ADOList.FieldByName('ID'   ).Value;
      Sheet.Cells.Item[idx, 3].Value := ADOList.FieldByName('NM'   ).Value;
      if ADOPhoto.Active then ADOPhoto.Close();
      ID := ADOList.FieldByName('ID'        ).AsString;
      ADOPhoto.Parameters.ParamByName('ID'   ).Value := ID;
      ADOPhoto.Open();

      if Not (ADOPhoto.Eof) then begin
    BlobField := TBlobField(ADOPhoto.FieldByName('PHOTO'));
    BS := TBlobStream(ADOPhoto.CreateBlobStream(BlobField, bmRead));
    try
      bmp := TBitmap.Create();
      bmp.LoadFromStream(BS);
      Clipboard.Assign(bmp);
    finally
      BS.Free;
      gr.Free;
    end;
    Sheet.Paste(Sheet.Cells.Item[idx, 7], False, LOCALE_USER_DEFAULT);
    end;

      ADOList.Next;
    end;
  end;
end;

procedure TGA1111S.BitBtn2Click(Sender: TObject);
var
  idx: Integer;
begin
   if Trim(advCGrid.Cells[0, advCGrid.Row]) = '' then
   begin
      MessageDlg('출력대상이 존재하지 않습니다. 조회후 출력하십시오.' , mtInformation, [mbOK], 0);
      exit;
   end;

   try
      Screen.Cursor := crHourGlass;
      for idx := 1 to advCGrid.RowCount do begin
     if not chbJustGapoint.Checked then
     begin
        if not Assigned(GA1108R) then
           GA1108R :=  TGA1108R.Create(Application);
        GA1108R.Disp_PersonalInfo(Trim(advCGrid.Cells[0, idx]));
     end;

     if not Assigned(GA1109R) then
        GA1109R :=  TGA1109R.Create(Application);


     GA1109R.Disp_PersonalInfo(Trim(advCGrid.Cells[0, idx]));
     QRCompositeReport2.Print;
   end;
   finally
      Screen.Cursor := crDefault;
   end;

end;

end.
