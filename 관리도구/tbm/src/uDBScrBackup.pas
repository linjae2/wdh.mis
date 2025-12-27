unit uDBScrBackup;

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
   DB,
   Grids,
   DBGrids,
   ADODB,
   ExtCtrls;

type
   Tfrmdbsrcbackup = class(TForm)
      ADOQuery1 : TADOQuery;
      DataSource1 : TDataSource;
      ADOQuery2 : TADOQuery;
      Button1 : TButton;
      Button2 : TButton;
      ADOQuery1db : TStringField;
      ADOQuery1type : TStringField;
      ADOQuery1name : TStringField;
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      DBGrid1 : TDBGrid;
      Panel5 : TPanel;
      Panel4 : TPanel;
      Memo1 : TMemo;
      Panel6 : TPanel;
      RadioGroup1 : TRadioGroup;
      procedure Button1Click(Sender : TObject);
      procedure DBGrid1DblClick(Sender : TObject);
      procedure RadioGroup1Click(Sender : TObject);
      procedure Button2Click(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormDestroy(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   frmdbsrcbackup : Tfrmdbsrcbackup;

implementation
uses
   uMainMDI;

{$R *.dfm}

procedure Tfrmdbsrcbackup.Button1Click(Sender : TObject);
var
   strpath : string;
begin
   self.ADOQuery1.First;
   while not self.ADOQuery1.Eof do
   begin
      self.ADOQuery2.close;
      self.ADOQuery2.sql.Text := ' sp_myhelptext2 ' +
         self.ADOQuery1.fieldbyname('name').AsString;
      self.ADOQuery2.Open;

      self.Memo1.Clear;
      while not self.ADOQuery2.eof do
      begin
         self.Memo1.Lines.Add(self.ADOQuery2.fieldbyname('data').AsString);
         self.ADOQuery2.next;
      end;

      strpath := ExtractFilePath(ParamStr(0));

      if not directoryExists(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString)) then
         mkdir(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString));

      if not directoryExists(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString) + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString)) then
         mkdir(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString) + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString));

      if fileexists(strpath
         + trim(self.ADOQuery1.fieldbyname('db').AsString)
         + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString)
         + '\' + self.ADOQuery1.fieldbyname('name').AsString
         +
         '.sql') then
         deletefile(strpath
            + trim(self.ADOQuery1.fieldbyname('db').AsString)
            + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString)
            + '\' + self.ADOQuery1.fieldbyname('name').AsString
            +
            '.sql');

      self.Memo1.Lines.SaveToFile(strpath +
         trim(self.ADOQuery1.fieldbyname('db').AsString) + '\' +
         trim(self.ADOQuery1.fieldbyname('type').AsString) + '\' +
         self.ADOQuery1.fieldbyname('name').AsString + '.sql');

      self.ADOQuery1.Next;

   end;
   ShowMessage('Export Complete!');
end;

procedure Tfrmdbsrcbackup.DBGrid1DblClick(Sender : TObject);
var
   strpath : string;
   ConStr : string;
begin
   ConStr := frmMainMDI.ADOConnection1.ConnectionString;

   self.ADOQuery2.close;

   if pos('SQLOLEDB', ConStr) > 0 then
      self.ADOQuery2.sql.Text := ' sp_helptext ' + self.ADOQuery1.fieldbyname('name').AsString
   else
      self.ADOQuery2.sql.Text := ' sp_myhelptext2 ' + self.ADOQuery1.fieldbyname('name').AsString;

   self.ADOQuery2.Open;

   self.Memo1.Clear;
   while not self.ADOQuery2.eof do
   begin
      if pos('SQLOLEDB', ConStr) > 0 then
         self.Memo1.Lines.Add(self.ADOQuery2.Fields.Fields[0].AsString)
      else
         self.Memo1.Lines.Add(self.ADOQuery2.Fields.Fields[1].AsString);

      self.ADOQuery2.next;
   end;

   strpath := ExtractFilePath(ParamStr(0));

   if not directoryExists(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString)) then
      mkdir(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString));

   if not directoryExists(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString) + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString)) then
      mkdir(strpath + trim(self.ADOQuery1.fieldbyname('db').AsString) + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString));

   if fileexists(strpath
      + trim(self.ADOQuery1.fieldbyname('db').AsString)
      + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString)
      + '\' + self.ADOQuery1.fieldbyname('name').AsString
      +
      '.sql') then
      deletefile(strpath
         + trim(self.ADOQuery1.fieldbyname('db').AsString)
         + '\' + trim(self.ADOQuery1.fieldbyname('type').AsString)
         + '\' + self.ADOQuery1.fieldbyname('name').AsString
         +
         '.sql');

   self.Memo1.Lines.SaveToFile(strpath +
      trim(self.ADOQuery1.fieldbyname('db').AsString) + '\' +
      trim(self.ADOQuery1.fieldbyname('type').AsString) + '\' +
      self.ADOQuery1.fieldbyname('name').AsString + '.sql');

end;

procedure Tfrmdbsrcbackup.RadioGroup1Click(Sender : TObject);
begin
   self.ADOQuery1.Close;
   case self.RadioGroup1.ItemIndex of
      0 : self.ADOQuery1.SQL.Text :=
         'select db_name() db, type, name from sysobjects where type in (''TR'',''V'',''P'')';
      1 : self.ADOQuery1.SQL.Text :=
         'select db_name() db, type, name from sysobjects where type in (''TR'')';
      2 : self.ADOQuery1.SQL.Text :=
         'select db_name() db, type, name from sysobjects where type in (''P'')';
   else
      self.ADOQuery1.SQL.Text :=
         'select db_name() db, type, name from sysobjects where type in (''V'')';
   end;
   self.ADOQuery1.Open;

end;

procedure Tfrmdbsrcbackup.Button2Click(Sender : TObject);
begin
   Close;
end;

procedure Tfrmdbsrcbackup.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure Tfrmdbsrcbackup.FormDestroy(Sender : TObject);
begin
   frmdbsrcbackup := nil;
end;

end.

