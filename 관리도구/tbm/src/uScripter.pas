unit uScripter;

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
   StdCtrls,
   ExtCtrls,
   DB,
   ADODB,
   Grids,
   DBGrids;

type
   TfrmScripter = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Memo1 : TMemo;
      Button1 : TButton;
      Button2 : TButton;
      ADOQuery1 : TADOQuery;
      Button3 : TButton;
      Button4 : TButton;
      SaveDialog1 : TSaveDialog;
      ADOQuery3 : TADOQuery;
      DBGrid1 : TDBGrid;
      DataSource1 : TDataSource;
      Splitter1 : TSplitter;
      Button5 : TButton;
      procedure Button1Click(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormDestroy(Sender : TObject);
      procedure Button3Click(Sender : TObject);
      procedure Button4Click(Sender : TObject);
      procedure Button2Click(Sender : TObject);
      procedure FormCreate(Sender : TObject);
      procedure DBGrid1DblClick(Sender : TObject);
      procedure Button5Click(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   frmScripter : TfrmScripter;

implementation
uses
   uMainMDI;

{$R *.dfm}

procedure TfrmScripter.Button1Click(Sender : TObject);
begin
   Close;
end;

procedure TfrmScripter.FormClose(Sender : TObject;
   var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TfrmScripter.FormDestroy(Sender : TObject);
begin
   frmScripter := nil;
end;

procedure TfrmScripter.Button3Click(Sender : TObject);
var
   ConStr : string;
begin
   ConStr := frmMainMDI.ADOConnection1.ConnectionString;

   with self.ADOQuery1 do
   begin
      Close;
      SQL.Text := ' select ''insert into colcomments values (object_id('''''' + t.name + ''''''), '' + convert(varchar,m.columnid) + '', '''''' + str_replace(m.comment,'''''''','' '') + '''''', ''''''+ m.remarks + '''''')'' '
         + ' from colcomments m, syscolumns d, sysobjects t '
         + ' where m.tableid = d.id '
         + ' and m.columnid = d.colid '
         + ' and m.tableid = t.id ';

      if pos('SQLOLEDB', ConStr) > 0 then
         SQL.Text := StringReplace(SQL.Text, 'str_replace', 'replace', [rfReplaceAll]);

      Open;

      self.Memo1.Clear;
      while not Eof do
      begin
         self.Memo1.Lines.Add(Fields.Fields[0].AsString);

         next;
      end;
   end;

end;

procedure TfrmScripter.Button4Click(Sender : TObject);
begin
   if self.SaveDialog1.Execute then
   begin
      try
         if fileexists(self.SaveDialog1.FileName) then
            deletefile(self.SaveDialog1.FileName);

         memo1.Lines.SaveToFile(self.SaveDialog1.FileName);
      except
      end;

      showmessage(self.SaveDialog1.FileName + '으로 저장되었습니다.');

   end;
end;

procedure TfrmScripter.Button2Click(Sender : TObject);
var
   ConStr : string;
begin
   ConStr := frmMainMDI.ADOConnection1.ConnectionString;

   with self.ADOQuery1 do
   begin
      Close;
      SQL.Text := ' select ''insert into tabcomments values(object_id('''''' + t.name + ''''''), '''''' + str_replace(m.comment,'''''''','' '') + '''''', ''''''+ m.remarks + '''''', ''''Y'''') '' '
         + ' from tabcomments m, sysobjects t '
         + ' where m.tableid = t.id ';

      if pos('SQLOLEDB', ConStr) > 0 then
         SQL.Text := StringReplace(SQL.Text, 'str_replace', 'replace', [rfReplaceAll]);

      Open;

      self.Memo1.Clear;
      while not Eof do
      begin
         self.Memo1.Lines.Add(Fields.Fields[0].AsString);

         next;
      end;
   end;

end;

procedure TfrmScripter.FormCreate(Sender : TObject);
begin
   Button5.Click;
end;

procedure TfrmScripter.DBGrid1DblClick(Sender : TObject);
var
   ConStr : string;
begin
   ConStr := frmMainMDI.ADOConnection1.ConnectionString;

   with self.ADOQuery1 do
   begin
      Close;
      SQL.Text := ' select ''insert into tabcomments values(object_id('''''' + t.name + ''''''), '''''' + str_replace(m.comment,'''''''','' '') + '''''', ''''''+ m.remarks + '''''', ''''Y'''') '' '
         + ' from tabcomments m, sysobjects t '
         + ' where m.tableid = t.id '
         + ' and t.name = ' + QuotedStr(self.ADOQuery3.Fields.Fields[0].AsString)
         + ' union all '
         + ' select ''insert into colcomments values (object_id('''''' + t.name + ''''''), '' + convert(varchar,m.columnid) + '', '''''' + str_replace(m.comment,'''''''','' '') + '''''', ''''''+ m.remarks + '''''')'' '
         + ' from colcomments m, syscolumns d, sysobjects t '
         + ' where m.tableid = d.id '
         + ' and m.columnid = d.colid '
         + ' and m.tableid = t.id '
         + ' and t.name = ' + QuotedStr(self.ADOQuery3.Fields.Fields[0].AsString);

      if pos('SQLOLEDB', ConStr) > 0 then
         SQL.Text := StringReplace(SQL.Text, 'str_replace', 'replace', [rfReplaceAll]);

      Open;

      self.Memo1.Clear;
      while not Eof do
      begin
         self.Memo1.Lines.Add(Fields.Fields[0].AsString);

         next;
      end;
   end;

end;

procedure TfrmScripter.Button5Click(Sender : TObject);
begin
   self.ADOQuery3.Close;
   self.ADOQuery3.Open;
end;

end.

