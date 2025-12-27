unit uQueryForm;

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
   DB,
   ADODB,
   Grids,
   DBGrids,
   StdCtrls,
   ExtCtrls,
   ComCtrls,
   Buttons,
   writexls,
   Gauges;

type
   TfrmQuery = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      Panel3: TPanel;
      Splitter1: TSplitter;
      Memo1: TMemo;
      DataSource1: TDataSource;
      ADOQuery1: TADOQuery;
      Memo2: TMemo;
      DBGrid1: TDBGrid;
      TabSheet3: TTabSheet;
      TabSheet4: TTabSheet;
      TabSheet5: TTabSheet;
      TabSheet6: TTabSheet;
      TabSheet7: TTabSheet;
      Memo3: TMemo;
      Memo4: TMemo;
      Memo5: TMemo;
      Memo6: TMemo;
      Memo7: TMemo;
      SaveDialog1: TSaveDialog;
      OpenDialog1: TOpenDialog;
      Panel5: TPanel;
      BitBtn5: TBitBtn;
      Panel4: TPanel;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      BitBtn3: TBitBtn;
      BitBtn4: TBitBtn;
      XlsWriter: TXlsWriter;
      Gauge: TGauge;
      SaveDialog2: TSaveDialog;
      Panel6: TPanel;
      BitBtn6: TBitBtn;
      Label1: TLabel;
      BitBtn7: TBitBtn;
      procedure BitBtn1Click(Sender: TObject);
      procedure ADOQuery1AfterOpen(DataSet: TDataSet);
      procedure BitBtn2Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
      procedure BitBtn5Click(Sender: TObject);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure BitBtn6Click(Sender: TObject);
      procedure BitBtn7Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   frmQuery: TfrmQuery;

implementation
uses
   uMainMdi,
   uMainForm,
   GCCommon;

{$R *.dfm}

procedure TfrmQuery.BitBtn1Click(Sender: TObject);
begin
   with self.ADOQuery1 do
   begin
      Close;
      SQL.Clear;
      case self.PageControl1.ActivePageIndex of
         0: SQL.Assign(Self.Memo1.Lines);
         1: SQL.Assign(Self.Memo2.Lines);
         2: SQL.Assign(Self.Memo3.Lines);
         3: SQL.Assign(Self.Memo4.Lines);
         4: SQL.Assign(Self.Memo5.Lines);
         5: SQL.Assign(Self.Memo6.Lines);
         6: SQL.Assign(Self.Memo7.Lines);
      end;
      Open;
   end;
end;

procedure TfrmQuery.ADOQuery1AfterOpen(DataSet: TDataSet);
begin
   self.BitBtn7.Click;
end;

procedure TfrmQuery.BitBtn2Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmQuery.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TfrmQuery.FormDestroy(Sender: TObject);
begin
   frmQuery := nil;
end;

procedure TfrmQuery.BitBtn3Click(Sender: TObject);
begin
   if self.OpenDialog1.Execute then
   begin
      case self.PageControl1.ActivePageIndex of
         0: Self.Memo1.Lines.LoadFromFile(self.OpenDialog1.FileName);
         1: Self.Memo2.Lines.LoadFromFile(self.OpenDialog1.FileName);
         2: Self.Memo3.Lines.LoadFromFile(self.OpenDialog1.FileName);
         3: Self.Memo4.Lines.LoadFromFile(self.OpenDialog1.FileName);
         4: Self.Memo5.Lines.LoadFromFile(self.OpenDialog1.FileName);
         5: Self.Memo6.Lines.LoadFromFile(self.OpenDialog1.FileName);
         6: Self.Memo7.Lines.LoadFromFile(self.OpenDialog1.FileName);
      end;
   end;
end;

procedure TfrmQuery.BitBtn4Click(Sender: TObject);
begin
   if self.OpenDialog1.Execute then
   begin
      case self.PageControl1.ActivePageIndex of
         0: Self.Memo1.Lines.SaveToFile(self.SaveDialog1.FileName);
         1: Self.Memo2.Lines.SaveToFile(self.SaveDialog1.FileName);
         2: Self.Memo3.Lines.SaveToFile(self.SaveDialog1.FileName);
         3: Self.Memo4.Lines.SaveToFile(self.SaveDialog1.FileName);
         4: Self.Memo5.Lines.SaveToFile(self.SaveDialog1.FileName);
         5: Self.Memo6.Lines.SaveToFile(self.SaveDialog1.FileName);
         6: Self.Memo7.Lines.SaveToFile(self.SaveDialog1.FileName);
      end;
   end;
end;

procedure TfrmQuery.BitBtn5Click(Sender: TObject);
begin
   if self.SaveDialog2.Execute then
      XlsWriter.ExcelWrite(self.ADOQuery1, Gauge, self.SaveDialog2.FileName);
end;

procedure TfrmQuery.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TfrmQuery.BitBtn6Click(Sender: TObject);
begin
   DBGrid1.ReadOnly := not DBGrid1.ReadOnly;

   Label1.Visible := not DBGrid1.ReadOnly;
end;

procedure TfrmQuery.BitBtn7Click(Sender: TObject);
var
   Field: TField;
   i: integer;
begin
   TBitBtn(Sender).ParentShowHint := not TBitBtn(Sender).ParentShowHint;

   frmMainForm.qryColumns.First;
   while not frmMainForm.qryColumns.Eof do
   begin
      Field := ADOQuery1.FindField(frmMainForm.qryColumns.FieldByName('CNAME').AsString);
      if Field <> nil then
      begin

         if TBitBtn(Sender).ParentShowHint then
            Field.DisplayLabel := frmMainForm.qryColumns.FieldByName('CNAME').AsString
         else
            Field.DisplayLabel := frmMainForm.qryColumns.FieldByName('COMMENT').AsString;

         try
            if Field.DataType in [ftInteger, ftWord, ftFloat, ftCurrency] then
            begin
               TFloatField(Field).DisplayFormat := '#,##0';
               TFloatField(Field).EditFormat := '0';
            end;
         except
         end;
      end;
      frmMainForm.qryColumns.Next;
   end;

   for i := 0 to DBGrid1.Columns.Count - 1 do
   begin
      DBGrid1.Columns.Items[i].Width := 100;
      DBGrid1.Columns.Items[i].Title.Alignment := taLeftJustify; //taCenter;
      DBGrid1.Columns.Items[i].Width := Self.Canvas.TextWidth(DBGrid1.Columns.Items[i].Title.Caption) + 10;

   end;

end;

end.

