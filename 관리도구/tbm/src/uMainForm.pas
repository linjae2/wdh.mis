unit uMainForm;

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
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   DBCtrls,
   DB,
   ADODB,
   Mask,
   Clipbrd,
   Gauges,
   Menus,
   ActnList,
   DBTables,
   ComCtrls,
   INIFiles;

type
   TfrmMainForm = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Splitter1 : TSplitter;
      dbg_Table : TDBGrid;
      Panel4 : TPanel;
      Panel5 : TPanel;
      Panel6 : TPanel;
      bbtnPrint : TBitBtn;
      bbtnExcelTrans : TBitBtn;
      bbtnClose : TBitBtn;
      Panel7 : TPanel;
      DBLookupComboBox1 : TDBLookupComboBox;
      qryTables : TADOQuery;
      dsTables : TDataSource;
      qryTableGroup : TADOQuery;
      dsTableGroup : TDataSource;
      qryColumns : TADOQuery;
      dsColumns : TDataSource;
      qryColumnsTNAME : TStringField;
      qryColumnsCNAME : TStringField;
      qryColumnsCOMMENT : TStringField;
      qryColumnsDATATYPE : TStringField;
      qryColumnsLENGTH : TIntegerField;
      qryColumnsPREC : TWordField;
      qryColumnsSCALE : TWordField;
      qryColumnsSTATUS : TWordField;
      qryColumnsNULLYN : TStringField;
      qryColumnsPK : TStringField;
      qryTablesname : TStringField;
      qryTablescomment : TStringField;
      qryTablesremarks : TStringField;
      Panel8 : TPanel;
      dbeTableName : TDBEdit;
      dbeTableComments : TDBEdit;
      Label1 : TLabel;
      Label2 : TLabel;
      Label3 : TLabel;
      ebeTableRemarks : TDBEdit;
      qryColumnsREMARKS : TStringField;
      bbtnSave : TBitBtn;
      qryTablestableid : TIntegerField;
      qryColumnsTABLEID : TIntegerField;
      bbtnRefresh : TBitBtn;
      qry : TADOQuery;
      qryColumnsFLAG : TStringField;
      qryColumnsCOLUMNID : TSmallintField;
      bbtnXMLExport : TBitBtn;
      bbtnConnect : TBitBtn;
      ComboBox1 : TComboBox;
      edKeyWord : TEdit;
      Label5 : TLabel;
      cbx_group : TCheckBox;
      qryTableGroupTableGroup : TStringField;
      SaveDialog1 : TSaveDialog;
      qryColumnsTCOMMENT : TStringField;
      qryColumnsTREMARKS : TStringField;
      Panel11 : TPanel;
      rg_prtkind : TRadioGroup;
      rg_rptkind : TRadioGroup;
      rgExcel : TRadioGroup;
      Gauge : TGauge;
      Panel12 : TPanel;
      qryExcel : TADOQuery;
      dsExcel : TDataSource;
      Panel13 : TPanel;
      dbgExcel : TDBGrid;
      Panel14 : TPanel;
      Label9 : TLabel;
      cbTableID : TComboBox;
      Label10 : TLabel;
      cbTableName : TComboBox;
      Label11 : TLabel;
      cbColumnID : TComboBox;
      Label12 : TLabel;
      cbColumnName : TComboBox;
      bbtnExcelOpen : TBitBtn;
      OpenDialog1 : TOpenDialog;
      conExcel : TADOConnection;
      DataSetExcel : TADODataSet;
      cbWorkSheet : TComboBox;
      Label13 : TLabel;
      GroupBox1 : TGroupBox;
      Label4 : TLabel;
      Label6 : TLabel;
      cbID : TComboBox;
      cbName : TComboBox;
      bbtnDBApply : TBitBtn;
      Splitter2 : TSplitter;
      cbx_AutoSave : TCheckBox;
      rg_isValid : TRadioGroup;
      dbcbx_isReport : TDBCheckBox;
      qryTablesisrepoting : TStringField;
      cbxisReporting : TCheckBox;
      PopupMenu1 : TPopupMenu;
      GenerateSelectScriptuseParameters1 : TMenuItem;
      GenerateSelectScriptuseQuotedStr1 : TMenuItem;
      N1 : TMenuItem;
      INSERT1 : TMenuItem;
      INSERT2 : TMenuItem;
      N2 : TMenuItem;
      INSERTScriptuseParameters1 : TMenuItem;
      INSERTScriptuseString1 : TMenuItem;
      N3 : TMenuItem;
      INSERTScriptuseString2 : TMenuItem;
      INSERTScriptuseParameters2 : TMenuItem;
      edCon : TEdit;
      Panel9 : TPanel;
      dbeColumnRemarks : TDBMemo;
      Panel10 : TPanel;
      DBText1 : TDBText;
      DBText2 : TDBText;
      Label7 : TLabel;
      Panel15 : TPanel;
      SpeedButton1 : TSpeedButton;
      qryRowData : TADOQuery;
      plRowData : TPanel;
      dsRowData : TDataSource;
      DBGrid1 : TDBGrid;
      Panel17 : TPanel;
      SpeedButton2 : TSpeedButton;
      PageControl1 : TPageControl;
      TabSheet1 : TTabSheet;
      dbgColumns : TDBGrid;
      TabSheet2 : TTabSheet;
      TabSheet3 : TTabSheet;
      memo_Script : TMemo;
      TabControl1 : TTabControl;
      qryinfo : TADOQuery;
      dsInfo : TDataSource;
      PopupMenu2 : TPopupMenu;
      ShowHelpText1 : TMenuItem;
      qryHelp : TADOQuery;
      pl_Script : TPanel;
      RichEdit1 : TRichEdit;
      Panel19 : TPanel;
      dbgInfo : TDBGrid;
      Panel18 : TPanel;
      Panel20 : TPanel;
      Panel21 : TPanel;
      BitBtn2 : TBitBtn;
      BitBtn4 : TBitBtn;
      SpeedButton3 : TSpeedButton;
      BitBtn1 : TBitBtn;
      qryTablesrowcnt : TFloatField;
      procedure dsTableGroupDataChange(Sender : TObject; Field : TField);
      procedure bbtnCloseClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormDestroy(Sender : TObject);
      procedure bbtnSaveClick(Sender : TObject);
      procedure bbtnRefreshClick(Sender : TObject);
      procedure qryColumnsAfterEdit(DataSet : TDataSet);
      procedure FormCreate(Sender : TObject);
      procedure qryTablesAfterScroll(DataSet : TDataSet);
      procedure bbtnPrintClick(Sender : TObject);
      procedure dbgColumnsKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbtnConnectClick(Sender : TObject);
      procedure bbtnExcelTransClick(Sender : TObject);
      procedure bbtnXMLExportClick(Sender : TObject);
      procedure ComboBox1Click(Sender : TObject);
      procedure ComboBox1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure edKeyWordChange(Sender : TObject);
      procedure DBLookupComboBox1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure cbx_groupClick(Sender : TObject);
      procedure qryTableGroupAfterOpen(DataSet : TDataSet);
      procedure bbtnExcelOpenClick(Sender : TObject);
      procedure cbWorkSheetChange(Sender : TObject);
      procedure BindingColumnChange(Sender : TObject);
      procedure bbtnDBApplyClick(Sender : TObject);
      procedure dbg_TableKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure dbgColumnsTitleClick(Column : TColumn);
      procedure dbgExcelTitleClick(Column : TColumn);
      procedure dbg_TableTitleClick(Column : TColumn);
      procedure AutoScripting(Sender : TObject);
      procedure edConKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure edConEnter(Sender : TObject);
      procedure Panel2Resize(Sender : TObject);
      procedure SpeedButton1Click(Sender : TObject);
      procedure SpeedButton2Click(Sender : TObject);
      procedure qryRowDataAfterOpen(DataSet : TDataSet);
      procedure DBGrid1TitleClick(Column : TColumn);
      procedure TabControl1Change(Sender : TObject);
      procedure PageControl1Change(Sender : TObject);
      procedure ShowHelpText1Click(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure qryinfoAfterOpen(DataSet : TDataSet);
      procedure SpeedButton3Click(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
   private
      { Private declarations }
      ConfigINI : TINIFile;

      procedure Refresh;
      procedure qryColumnsOpen(aTName : string; abAllTable : Boolean = false);
   public
      { Public declarations }
   end;

var
   frmMainForm : TfrmMainForm;

implementation
uses
   GCCommon,
   uMainMDI,
   uTableLayout,
   uTableLayout2,
   GWFuncs,
   uQueryForm,
   uConChange;

{$R *.dfm}

procedure TfrmMainForm.dsTableGroupDataChange(Sender : TObject; Field : TField);
var
   keyword : string;
begin
   if not self.qryTables.Active then
      Exit;

   qryTables.Filtered := false;

   self.qryTables.Filter := EmptyStr;

   if cbx_group.Checked then
      qryTables.Filter := 'name like ' + QuotedStr(qryTableGroup.FieldByName('TableGroup').AsString + '%');

   if cbxisReporting.Checked then
      if SameText(Trim(self.qryTables.Filter), EmptyStr) then
         self.qryTables.Filter := ' isrepoting = ''Y'' '
      else
         self.qryTables.Filter := '(' + self.qryTables.Filter + ') and ( isrepoting = ''Y'')';

   qryTables.Filtered := not SameText(Trim(self.qryTables.Filter), EmptyStr);
end;

procedure TfrmMainForm.bbtnCloseClick(Sender : TObject);
begin
   Close;
end;

procedure
TfrmMainForm.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TfrmMainForm.FormDestroy(Sender : TObject);
var
   i : integer;
begin
   try

      ConfigINI.WriteBool('Info', 'cbx_group', cbx_group.Checked);
      ConfigINI.WriteBool('Info', 'cbxisReporting', cbxisReporting.Checked);

      ConfigINI.WriteInteger('Info', 'rg_prtkind', rg_prtkind.ItemIndex);
      ConfigINI.WriteInteger('Info', 'rg_rptkind', rg_rptkind.ItemIndex);

      ConfigINI.WriteInteger('Info', 'rgExcel', rgExcel.ItemIndex);
      ConfigINI.WriteInteger('Info', 'ComboBox1', ComboBox1.ItemIndex);

      ConfigINI.WriteString('Info', 'DBLookupComboBox1', VarToStr(DBLookupComboBox1.KeyValue));

      ConfigINI.WriteInteger('Info', 'cbID', cbID.ItemIndex);
      ConfigINI.WriteInteger('Info', 'cbName', cbName.ItemIndex);

   finally
      ConfigINI.Free;
      frmMainForm := nil;
   end;

end;

procedure TfrmMainForm.bbtnSaveClick(Sender : TObject);
var
   rptyn : string;
begin
   with qry do
   begin
      try
         rptyn := 'N';
         if dbcbx_isReport.Checked then
            rptyn := dbcbx_isReport.ValueChecked;

         Close;
         SQL.Clear;
         SQL.Add(' begin ');
         SQL.Add('     if exists (select 1 ');
         SQL.Add('                  from tabcomments ');
         SQL.Add('                 where tableid = ' + intTostr(qryTables.FieldByName('TABLEID').AsInteger) + ') ');
         SQL.Add('         begin ');
         SQL.Add('             update tabcomments ');
         SQL.Add('                set comment = ' + QuotedStr(dbeTableComments.Text) + ' ');
         SQL.Add('                  , remarks = ' + QuotedStr(ebeTableRemarks.Text) + ' ');
         SQL.Add('                  , isrepoting = ' + QuotedStr(rptyn) + ' ');
         SQL.Add('              where tableid = ' + intTostr(qryTables.FieldByName('TABLEID').AsInteger) + ' ');
         SQL.Add('         end ');
         SQL.Add('     else ');
         SQL.Add('         begin ');
         SQL.Add('             insert into tabcomments (tableid, comment, remarks, isrepoting) ');
         SQL.Add('             values (' + intTostr(qryTables.FieldByName('TABLEID').AsInteger) + ',');
         SQL.Add(QuotedStr(dbeTableComments.Text) + ',');
         SQL.Add(QuotedStr(ebeTableRemarks.Text) + ',');
         SQL.Add(QuotedStr(rptyn) + ') ');
         SQL.Add('         end ');
         SQL.Add('end ');

         //         SQLWriter(qry);

         ExecSQL;
      except
         on e : exception do
         begin
            showmessage(e.ClassName + e.Message);
         end;
      end;

      qryColumns.DisableControls;
      try
         qryColumns.First;

         while not qryColumns.Eof do
         begin
            try
               Close;
               SQL.Clear;

               if SameText(Trim(qryColumns.FieldByName('FLAG').AsString), 'U') then
               begin
                  SQL.Add('begin ');
                  SQL.Add('     if exists (select 1 ');
                  SQL.Add('                  from colcomments ');
                  SQL.Add('                 where tableid = ' + intTostr(qryColumns.FieldByName('TABLEID').AsInteger) + ' ');
                  SQL.Add('                   and columnid = ' + intTostr(qryColumns.FieldByName('COLUMNID').AsInteger) + ') ');
                  SQL.Add('         begin ');
                  SQL.Add('             update colcomments ');
                  SQL.Add('                set comment = ' + QuotedStr(qryColumns.FieldByName('COMMENT').AsString) + ' ');
                  SQL.Add('                  , remarks = ' + QuotedStr(qryColumns.FieldByName('REMARKS').AsString) + ' ');
                  SQL.Add('              where tableid = ' + intTostr(qryColumns.FieldByName('TABLEID').AsInteger) + ' ');
                  SQL.Add('                and columnid = ' + intTostr(qryColumns.FieldByName('COLUMNID').AsInteger) + ' ');
                  SQL.Add('         end ');
                  SQL.Add('     else ');
                  SQL.Add('         begin ');
                  SQL.Add('             insert into colcomments (tableid, columnid, comment, remarks) ');
                  SQL.Add('             values (' + intTostr(qryColumns.FieldByName('TABLEID').AsInteger) + ',');
                  SQL.Add(intTostr(qryColumns.FieldByName('COLUMNID').AsInteger) + ',');
                  SQL.Add(QuotedStr(qryColumns.FieldByName('COMMENT').AsString) + ',');
                  SQL.Add(QuotedStr(qryColumns.FieldByName('REMARKS').AsString) + ') ');
                  SQL.Add('         end ');
                  SQL.Add(' end ');

                  ExecSQL;
               end;
            except
               on e : exception do
               begin
                  //                  SQLWriter(qry);
                  showmessage(e.ClassName + e.Message);
               end;
            end;

            qryColumns.Next;
         end;

         qryColumns.First;
      finally
         qryColumns.EnableControls;
      end;
   end;
end;

procedure TfrmMainForm.Refresh;
var
   ConStr : string;
begin
   ConStr := frmMainMDI.ADOConnection1.ConnectionString;

   self.qryTables.Close;

   if pos('SQLOLEDB', ConStr) > 0 then
   begin
      self.qryTables.SQL.Text := ' select a.id as tableid, a.name, 0.0 as rowcnt, b.comment, b.remarks, b.isrepoting ' + #13
         + '   from sysobjects a, tabcomments b ' + #13
         + '  where a.type = ''U'' ' + #13
         + '    and a.id *= b.tableid ' + #13
         + '  order by a.name ';
   end;

   self.qryTables.Open;

   self.qryColumns.Close;
   //   self.qryColumns.Open;

   self.qryTableGroup.Close;
   self.qryTableGroup.Open;

end;

procedure TfrmMainForm.bbtnRefreshClick(Sender : TObject);
begin
   Refresh;
end;

procedure TfrmMainForm.qryColumnsAfterEdit(DataSet : TDataSet);
begin

   if not (DataSet.State in [dsInsert, dsEdit]) then
      DataSet.Edit;

   DataSet.FieldByName('FLAG').AsString := 'U';

end;

procedure TfrmMainForm.FormCreate(Sender : TObject);
var
   FileName : string;
   i, cnt : integer;
begin
   FileName := StringReplace(application.ExeName, '.exe', '.ini', [rfReplaceAll]);
   ConfigINI := TINIFile.Create(FileName);

   cnt := ConfigINI.ReadInteger('ConAlias', 'Count', 0);

   self.ComboBox1.Items.Clear;
   if cnt = 0 then
   begin
      ConfigINI.WriteString('ConAlias', 'Alias1', 'jocs');
      ConfigINI.WriteString('ConAlias', 'Alias2', 'jmis');
      ConfigINI.WriteString('ConAlias', 'Alias3', 'ocs');
      ConfigINI.WriteString('ConAlias', 'Alias4', 'mis');

      ConfigINI.WriteInteger('ConAlias', 'Count', 4);

      ConfigINI.WriteString('ConStrings', 'jocs', 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=jocs;Password=jocs123;User ID=jocs;Server Name=192.168.2.168;Network Protocol=Winsock;Server Port Address=3000;');
      ConfigINI.WriteString('ConStrings', 'jmis', 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=jmis;Password=jmis123;User ID=jmis;Server Name=192.168.2.168;Network Protocol=Winsock;Server Port Address=3000;');
      ConfigINI.WriteString('ConStrings', 'ocs', 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=ocs;Password=ocs123;User ID=ocs;Server Name=172.16.90.235;Network Protocol=Winsock;Server Port Address=5000;');
      ConfigINI.WriteString('ConStrings', 'mis', 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis;Password=mis123;User ID=mis;Server Name=172.16.90.235;Network Protocol=Winsock;Server Port Address=5000;');
   end;

   cnt := ConfigINI.ReadInteger('ConAlias', 'Count', 0);
   for i := 1 to cnt do
   begin
      self.ComboBox1.Items.Add(ConfigINI.ReadString('ConAlias', 'Alias' + intTostr(i), ''));
   end;

   ComboBox1.ItemIndex := ConfigINI.ReadInteger('Info', 'ComboBox1', 1);

   bbtnConnect.Click;

   Refresh;
   PageControl1.ActivePageIndex := 0;
end;

procedure TfrmMainForm.qryTablesAfterScroll(DataSet : TDataSet);
var
   TName : string;
begin
   self.pl_Script.Visible := False;

   TName := Trim(self.qryTables.FieldByName('name').AsString);

   case self.PageControl1.ActivePageIndex of
      0 :
         begin
            qryColumnsOpen(TName);
         end;
      1 :
         begin
            PageControl1Change(self.PageControl1);
         end;
   end;

   try
      if qryExcel.Active then
         qryExcel.Locate(self.cbTableID.Text, TName, [loCaseInsensitive, loPartialKey]);
   except
   end;
end;

procedure TfrmMainForm.qryColumnsOpen(aTName : string; abAllTable : Boolean = false);
var
   ConStr : string;
begin
   ConStr := frmMainMDI.ADOConnection1.ConnectionString;

   with qryColumns do
   begin
      close;
      sql.Clear;

      sql.Add(' select a.id as TABLEID, b.colid as COLUMNID, a.name as TNAME, b.name AS CNAME, ');
      sql.Add(' f.comment as TCOMMENT, f.remarks as TREMARKS, ');
      sql.Add(' e.comment as COMMENT, e.remarks as REMARKS, d.name AS DATATYPE, ');
      sql.add(' b.length AS LENGTH, b.prec AS PREC, b.scale AS SCALE, b.status AS STATUS, ');
      sql.add(' case when b.status = 8 then '''' else ''N'' end AS NULLYN, ');
      sql.add(' case when b.name = c.cname1 or ');
      sql.add('                                  b.name = c.cname2 or ');
      sql.add('                                  b.name = c.cname3 or ');
      sql.add('                                  b.name = c.cname4 or ');
      sql.add('                                  b.name = c.cname5 or ');
      sql.add('                                  b.name = c.cname6 or ');
      sql.add('                                  b.name = c.cname7 or ');
      sql.add('                                  b.name = c.cname8 or ');
      sql.add('                                  b.name = c.cname9 or ');
      sql.add('                                  b.name = c.cname10 then ''PK'' else '''' end as PK, ');
      sql.add(' ''S'' AS FLAG ');
      sql.add(' from sysobjects a, syscolumns b, systypes d,( ');
      sql.add(' select      aa.name as tname, ');
      sql.add('             isnull(index_col(aa.name, indid, 1),'''') + case when keycnt > 1 then '''' else '''' end cname1, ');
      sql.add('             isnull(index_col(aa.name, indid, 2),'''') + case when keycnt > 2 then '''' else '''' end cname2, ');
      sql.add('             isnull(index_col(aa.name, indid, 3),'''') + case when keycnt > 3 then '''' else '''' end cname3, ');
      sql.add('             isnull(index_col(aa.name, indid, 4),'''') + case when keycnt > 4 then '''' else '''' end cname4, ');
      sql.add('             isnull(index_col(aa.name, indid, 5),'''') + case when keycnt > 5 then '''' else '''' end cname5, ');
      sql.add('             isnull(index_col(aa.name, indid, 6),'''') + case when keycnt > 6 then '''' else '''' end cname6, ');
      sql.add('             isnull(index_col(aa.name, indid, 7),'''') + case when keycnt > 7 then '''' else '''' end cname7, ');
      sql.add('             isnull(index_col(aa.name, indid, 8),'''') + case when keycnt > 8 then '''' else '''' end cname8, ');
      sql.add('             isnull(index_col(aa.name, indid, 9),'''') + case when keycnt > 9 then '''' else '''' end cname9, ');
      sql.add('             isnull(index_col(aa.name, indid, 10),'''') cname10 ');
      sql.add(' from sysindexes bb, sysobjects aa ');
      sql.add(' where bb.id = object_id(aa.name) ');
      sql.add(' and bb.indid > 0 ');
      sql.add(' and bb.status & 2048 = 2048 ');

      if pos('SQLOLEDB', ConStr) <= 0 then
         sql.add(' and bb.status2 & 2 = 2 ');

      if not SameText(aTName, '%') then
         sql.add(' and aa.name = ' + quotedstr(aTName));

      sql.add(' and aa.type = ''U'' ');
      sql.add(' ) c, colcomments e, tabcomments f ');
      sql.add(' where a.id = b.id ');
      sql.add(' and b.usertype = d.usertype ');

      if pos('SQLOLEDB', ConStr) <= 0 then
         sql.add(' and a.name *= c.tname ');

      sql.add(' and b.id *= f.tableid ');
      sql.add(' and b.id *= e.tableid ');
      sql.add(' and b.colid *= e.columnid ');

      if not SameText(aTName, '%') then
         sql.add(' and a.name = ' + quotedstr(aTName));

      sql.add(' and a.type = ''U'' ');

      if abAllTable then
      begin
         sql.Add(' and a.id in (');
         sql.Add(' select a.id ');
         sql.Add(' from sysobjects a , tabcomments b ');
         sql.Add(' where a.type = ''U'' ');

         if cbx_group.Checked then
            sql.Add('   and a.name like ' + QuotedStr(qryTableGroup.FieldByName('TableGroup').AsString + '%'));

         if cbxisReporting.Checked then
         begin
            sql.Add('   and a.id = b.tableid ');
            sql.Add('   and b.isrepoting = ' + QuotedStr('Y'));
         end
         else
         begin
            sql.Add('   and a.id *= b.tableid ');
         end;
         sql.Add(' )');
      end;

      sql.add(' order by a.name, b.colid ');

      sql.SaveToFile('Work.SQL');

      open;
   end;

end;

procedure TfrmMainForm.bbtnPrintClick(Sender : TObject);
var
   bm : TBookMark;
begin
   bm := Self.qryTables.GetBookmark;

   Self.qryColumns.DisableControls;
   Self.qryTables.DisableControls;
   try

      if rg_prtkind.ItemIndex = 1 then
      begin
         qryColumnsOpen('%', True);
      end;

      if rg_rptkind.ItemIndex = 0 then
      begin
         if not assigned(frmTableLayout) then
            frmTableLayout := TfrmTableLayout.Create(Self);

         frmTableLayout.QuickRep1.Preview;

         frmTableLayout.Close;
         frmTableLayout.Free;
      end
      else
      begin
         if not assigned(frmTableLayout2) then
            frmTableLayout2 := TfrmTableLayout2.Create(Self);

         frmTableLayout2.QuickRep1.Preview;

         frmTableLayout2.Close;
         frmTableLayout2.Free;
      end;

      if self.qryTables.BookmarkValid(bm) then
      begin
         Self.qryTables.GotoBookmark(bm);
      end;
      Self.qryTables.FreeBookmark(bm);

   finally
      Self.qryColumns.EnableControls;
      Self.qryTables.EnableControls;

   end;

end;

procedure TfrmMainForm.dbgColumnsKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
var
   DataList : TStringList;
   Rec : TStringList;
   Data : string;
   i, j : integer;
begin
   if key = vk_Return then
      dbgColumns.DataSource.DataSet.Next;

   if ([ssCtrl] = Shift) then
   begin
      if (Char(key) = 'V') then
      begin
         DataList := TStringList.Create;
         Rec := TStringList.Create;

         DataList.Clear;

         Data := Clipboard.AsText;
         Data := StringReplace(Data, ' ', '', [rfReplaceAll]);
         Data := StringReplace(Data, ',', '，', [rfReplaceAll]);
         Data := StringReplace(Data, '|', '│', [rfReplaceAll]);
         Data := StringReplace(Data, #9, '|', [rfReplaceAll]);
         Data := StringReplace(Data, #$D#$A, ',', [rfReplaceAll]);
         DataList.CommaText := Data;

         for i := 0 to DataList.Count - 1 do
         begin
            Data := DataList.Strings[i];

            Rec.Clear;
            ExtractStrings(['|'], [], PAnsiChar(Data), Rec);
            if Rec.Count < 2 then
               Continue;

            qryColumns.DisableControls;
            try
               qryColumns.First;
               while not qryColumns.Eof do
               begin
                  if SameText(Trim(Rec.Strings[cbID.ItemIndex]), Trim(qryColumns.FieldByName('CNAME').AsString)) then
                  begin
                     if not (qryColumns.State in [dsInsert, dsEdit]) then
                        qryColumns.Edit;

                     qryColumns.FieldByName('COMMENT').AsString := Trim(Rec.Strings[cbName.ItemIndex]);

                     qryColumns.Next;
                     Break;
                  end;

                  qryColumns.Next;
               end;
            finally
               qryColumns.First;
               qryColumns.EnableControls;
            end;
         end;

      end
      else
         if (Char(key) = 'A') then
      begin
         qryColumns.First;
         while not qryColumns.Eof do
         begin
            dbgColumns.SelectedRows.CurrentRowSelected := True;
            qryColumns.Next;
         end;
         qryColumns.First;

      end;
   end;
end;

procedure TfrmMainForm.bbtnConnectClick(Sender : TObject);
var
   strDB, strCon, strAlias : string;
   strIdent : string;

begin

   if self.ComboBox1.ItemIndex >= 0 then
   begin
      strCon := ConfigINI.ReadString('ConStrings', self.ComboBox1.Text, EmptyStr);

      edCon.Text := strCon;
   end
   else
   begin
      strCon := edCon.Text;
   end;

   if SameText(strCon, EmptyStr) then
   begin
      ShowMessage('DB를 선택하거나 연결문자열을 입력하신후 연결하십시오.');
      exit;
   end;

   frmMainMDI.ADOConnection1.Close;
   frmMainMDI.ADOConnection1.ConnectionString := strCon;
   frmMainMDI.ADOConnection1.Open;

   if frmMainMDI.ADOConnection1.Connected then
   begin
      frmMainMDI.pl_Connection.Caption := self.ComboBox1.Text + ' : ' + strCon;
      bbtnRefresh.Click;

      strAlias := ConfigINI.ReadString('ConAlias', 'Alias' + intTostr(ComboBox1.ItemIndex + 1), ComboBox1.Items.Strings[ComboBox1.ItemIndex]);
      if self.ComboBox1.Items.IndexOf(strAlias) < 0 then
         self.ComboBox1.Items.Add(strAlias);

      strIdent := Trim(self.ComboBox1.Items.Strings[ComboBox1.ItemIndex]);

      if SameText(strIdent, EmptyStr) then
         strIdent := 'UserDB' + FormatFloat('00', ComboBox1.Items.Count);

      ConfigINI.WriteString('ConStrings', strIdent, strCon);

   end
   else
   begin
      frmMainMDI.pl_Connection.Caption := self.ComboBox1.Text + 'DB에 연결되지 않았습니다.';
   end;

end;

procedure TfrmMainForm.bbtnExcelTransClick(Sender : TObject);
var
   bm : TBookMark;
begin
   Screen.Cursor := crHourGlass;
   bm := Self.qryTables.GetBookmark;

   Self.qryColumns.DisableControls;
   Self.qryTables.DisableControls;
   try

      //CDSToExcel(Self.qryTables, Gauge);

      if self.qryTables.BookmarkValid(bm) then
         Self.qryTables.GotoBookmark(bm);
      Self.qryTables.FreeBookmark(bm);

      if rg_prtkind.ItemIndex = 0 then
      begin
         CDSToExcel(Self.qryColumns, Gauge, ADDSheet);
      end
      else
      begin
         qryTables.First;

         case rgExcel.ItemIndex of
            0, 1 :                                //Sheet ADD or Book ADD
               begin
                  while not qryTables.Eof do
                  begin
                     try
                        CDSToExcel(Self.qryColumns, Gauge, TXSLADDType(rgExcel.ItemIndex));
                     except
                     end;
                     qryTables.Next;
                  end;
               end;
            2 :                                   // One Sheet
               begin
                  try
                     qryColumnsOpen('%', True);
                     CDSToExcel(Self.qryColumns, Gauge, ADDBook);
                  except
                  end;
               end;
         end;
      end;

   finally
      Screen.Cursor := crDefault;

      Self.qryColumns.EnableControls;
      Self.qryTables.EnableControls;

   end;
end;

procedure TfrmMainForm.bbtnXMLExportClick(Sender : TObject);
var
   strPath : string;
begin

   Screen.Cursor := crHourGlass;
   try

      Self.SaveDialog1.InitialDir := ExtractFilePath(ParamStr(0));
      Self.SaveDialog1.FileName := 'TableListExport.xml';

      if Self.SaveDialog1.Execute then
      begin
         if FileExists(Self.SaveDialog1.FileName) then
         begin
            DeleteFile(Self.SaveDialog1.FileName);
         end;

         self.qryTables.SaveToFile(Self.SaveDialog1.FileName, pfXML);

         strPath := ExtractFilePath(Self.SaveDialog1.FileName);

         self.qryColumns.SaveToFile(strPath + dbeTableName.Text + '.xml', pfXML);

      end;
   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TfrmMainForm.ComboBox1Click(Sender : TObject);
begin
   self.bbtnConnect.Click;
end;

procedure TfrmMainForm.ComboBox1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      bbtnConnect.Click;
end;

procedure TfrmMainForm.edKeyWordChange(Sender : TObject);
var
   KeyWord : string;
begin
   KeyWord := Trim(edKeyWord.Text);

   if length(KeyWord) > 0 then
   begin
      if KeyWord[1] in ['A'..'z'] then
         qryTables.Locate('NAME', KeyWord, [loCaseInsensitive, loPartialKey])
      else
         qryTables.Locate('COMMENT', KeyWord, [loCaseInsensitive, loPartialKey]);
   end;
end;

procedure TfrmMainForm.DBLookupComboBox1KeyDown(Sender : TObject;
   var Key : Word; Shift : TShiftState);
begin
   if key = vk_Delete then
      DBLookupComboBox1.KeyValue := '';
end;

procedure TfrmMainForm.cbx_groupClick(Sender : TObject);
begin
   dsTableGroupDataChange(dsTableGroup, nil);
end;

procedure TfrmMainForm.qryTableGroupAfterOpen(DataSet : TDataSet);

begin
   //   DBLookupComboBox1.KeyValue := Self.qryTableGroup.Fields.Fields[0].AsString;

   DBLookupComboBox1.KeyValue := ConfigINI.ReadString('Info', 'DBLookupComboBox1', Self.qryTableGroup.Fields.Fields[0].AsString);

   dsTableGroupDataChange(dsTableGroup, dsTableGroup.DataSet.Fields.Fields[0]);

   try

      cbx_group.Checked := ConfigINI.ReadBool('Info', 'cbx_group', True);
      cbxisReporting.Checked := ConfigINI.ReadBool('Info', 'cbxisReporting', True);
      rg_prtkind.ItemIndex := ConfigINI.ReadInteger('Info', 'rg_prtkind', 1);
      rg_rptkind.ItemIndex := ConfigINI.ReadInteger('Info', 'rg_rptkind', 1);
      rgExcel.ItemIndex := ConfigINI.ReadInteger('Info', 'rgExcel', 1);

      cbID.ItemIndex := ConfigINI.ReadInteger('Info', 'cbID', 1);
      cbName.ItemIndex := ConfigINI.ReadInteger('Info', 'cbName', 1);

   finally
   end;

end;

procedure TfrmMainForm.bbtnExcelOpenClick(Sender : TObject);
var
   i, j, row : integer;
   SchemaInfo : TSchemaInfo;
   ls_FieldName : string;
begin
   if self.OpenDialog1.Execute then
   begin
      conExcel.Close;

      conExcel.ConnectionString := 'Provider=MSDASQL.1;'
         + 'Persist Security Info=False;'
         + 'Extended Properties="DSN=Excel Files;'
         + 'DBQ=' + Self.OpenDialog1.FileName + ';'
         + 'DefaultDir=' + ExtractFilePath(Self.OpenDialog1.FileName) + ';'
         + 'DriverId=790;'
         + 'MaxBufferSize=2048;'
         + 'PageTimeout=5;"';

      conExcel.Open;
   end;

   Screen.Cursor := crHourGlass;
   try

      if conExcel.Connected then
      begin
         try
            SchemaInfo := TSchemaInfo(20);
            DataSetExcel.Close;
            conExcel.OpenSchema(SchemaInfo, EmptyParam, EmptyParam, DataSetExcel);
            if not DataSetExcel.IsEmpty then
            begin
               DataSetExcel.First;

               cbWorkSheet.Clear;
               while not DataSetExcel.Eof do
               begin
                  if SameText(DataSetExcel.FieldByName('TABLE_TYPE').AsString, 'SYSTEM TABLE') then
                     cbWorkSheet.Items.Add(DataSetExcel.FieldByName('TABLE_NAME').AsString);

                  DataSetExcel.Next;
               end;

            end;
            DataSetExcel.Close;

         except
            on e : exception do
            begin
               ShowMessage('엑셀파일 정보조회중 오류 : ' + e.ClassName + e.Message);
            end;
         end;

      end;                                        // if connected

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TfrmMainForm.cbWorkSheetChange(Sender : TObject);
var
   i, j, row : integer;
   SchemaInfo : TSchemaInfo;
   ls_FieldName : string;

begin

   if cbWorkSheet.ItemIndex < 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   try

      if conExcel.Connected then
      begin
         try
            SchemaInfo := TSchemaInfo(4);
            DataSetExcel.Close;
            conExcel.OpenSchema(SchemaInfo, EmptyParam, EmptyParam, DataSetExcel);

            DataSetExcel.Filtered := False;
            DataSetExcel.Filter := 'TABLE_NAME = ' + QuotedStr(cbWorkSheet.Text);
            DataSetExcel.Filtered := True;

            if not DataSetExcel.IsEmpty then
            begin
               DataSetExcel.First;

               cbTableID.Clear;
               while not DataSetExcel.Eof do
               begin
                  cbTableID.Items.Add(DataSetExcel.FieldByName('COLUMN_NAME').AsString);

                  DataSetExcel.Next;
               end;
            end;

            cbTableName.Items.Assign(cbTableID.Items);
            cbColumnID.Items.Assign(cbTableID.Items);
            cbColumnName.Items.Assign(cbTableID.Items);

            DataSetExcel.Close;

         except
            on e : exception do
            begin
               ShowMessage('엑셀파일 정보조회중 오류 : ' + e.ClassName + e.Message);
            end;
         end;

      end;                                        // if connected

   finally
      Screen.Cursor := crDefault;
   end;

   with qryExcel do
   begin
      Close;
      sql.Clear;
      sql.Text := 'select * from [' + cbWorkSheet.Text + ']';
      try
         Open;

         for i := 0 to dbgExcel.Columns.Count - 1 do
            dbgExcel.Columns.Items[i].Width := 150;

      except
         showmessage('Sheet가 존재하지 않습니다.');
      end;

      if isEmpty then
      begin
         showmessage('데이터가 없습니다.');
      end;
   end;

end;

procedure TfrmMainForm.BindingColumnChange(Sender : TObject);
var
   i : integer;
begin
   for i := 0 to dbgExcel.Columns.Count - 1 do
      dbgExcel.Columns.Items[i].Color := clWindow;

   if cbTableID.ItemIndex >= 0 then
      dbgExcel.Columns.Items[cbTableID.ItemIndex].Color := cbTableID.Color;

   if cbTableName.ItemIndex >= 0 then
      dbgExcel.Columns.Items[cbTableName.ItemIndex].Color := cbTableName.Color;

   if cbColumnID.ItemIndex >= 0 then
      dbgExcel.Columns.Items[cbColumnID.ItemIndex].Color := cbColumnID.Color;

   if cbColumnName.ItemIndex >= 0 then
      dbgExcel.Columns.Items[cbColumnName.ItemIndex].Color := cbColumnName.Color;
end;

procedure TfrmMainForm.bbtnDBApplyClick(Sender : TObject);
var
   iSuccess, i, j : integer;
begin
   if not self.qryExcel.Active then
   begin
      showmessage('선택된 엑셀 자료가 존재하지 않습니다.');
      exit;
   end;

   if not SameText(Trim(qryExcel.FieldByName(cbTableID.Text).AsString), Trim(qryTables.FieldByName('name').AsString)) then
   begin
      if not qryExcel.Locate(self.cbTableID.Text, Trim(qryTables.FieldByName('name').AsString), [loCaseInsensitive, loPartialKey]) then
      begin
         showMessage('엑셀정보에서 현재 선택된 작업대상 테이블에 대한 정보를 찾을 수 없습니다.');
         exit;
      end;
   end;

   iSuccess := 0;
   while not qryExcel.Eof do
   begin
      if iSuccess >= qryColumns.RecordCount then
         Break;

      qryColumns.DisableControls;
      try
         qryColumns.First;

         if not SameText(Trim(qryExcel.FieldByName(cbTableID.Text).AsString), EmptyStr) then
            if not SameText(Trim(qryExcel.FieldByName(cbTableID.Text).AsString), Trim(qryTables.FieldByName('name').AsString)) then
               Break;

         if not SameText(Trim(qryExcel.FieldByName(cbTableName.Text).AsString), EmptyStr) then
         begin
            if not (qryTables.State in [dsInsert, dsEdit]) then
               qryTables.Edit;

            qryTables.FieldByName('COMMENT').AsString := qryExcel.FieldByName(cbTableName.Text).AsString;
         end;

         while not qryColumns.Eof do
         begin
            if SameText(Trim(qryExcel.FieldByName(cbColumnID.Text).AsString), Trim(qryColumns.FieldByName('CNAME').AsString)) then
            begin
               if not (qryColumns.State in [dsInsert, dsEdit]) then
                  qryColumns.Edit;

               qryColumns.FieldByName('COMMENT').AsString := Trim(qryExcel.FieldByName(cbColumnName.Text).AsString);

               inc(iSuccess);

               qryColumns.Next;
               Break;
            end;

            qryColumns.Next;

         end;
      finally
         qryColumns.First;
         qryColumns.EnableControls;
      end;

      qryExcel.Next;
   end;

   if cbx_AutoSave.Checked then
      self.bbtnSave.Click;

end;

procedure TfrmMainForm.dbg_TableKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = vk_Return) then
   begin
      bbtnDBApply.Click;
      if self.qryTables.Eof then
         self.qryTables.First
      else
         self.qryTables.Next;
   end;
end;

procedure TfrmMainForm.dbgColumnsTitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TfrmMainForm.dbgExcelTitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TfrmMainForm.dbg_TableTitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TfrmMainForm.AutoScripting(Sender : TObject);
var
   strSQL, inputStr, selCols, pkCols : string;
   TopNRow, i : integer;
   lstCols : TStringList;

begin
   inputStr := InputBox('Top n Row? ', 'Select할 자료양을 입력하세요.(전체자료는 "0"을 입력)', '10') + #13;

   if tryStrToInt(inputStr, TopNRow) then
      TopNRow := 0;

   lstCols := TStringList.Create;
   try

      lstCols.Clear;
      if dbgColumns.SelectedRows.Count > 0 then
      begin

         qryColumns.First;
         while not qryColumns.Eof do
         begin
            if dbgColumns.SelectedRows.CurrentRowSelected then
            begin
               lstCols.Add(qryColumns.FieldByName('CNAME').AsString);
            end;
            qryColumns.Next;
         end
      end
      else
      begin
         lstCols.Add(qryColumns.FieldByName('CNAME').AsString);
      end;

      selCols := lstCols.CommaText;

      qryColumns.First;

      pkCols := GetPrimaryKeyCols(qryColumns.FieldByName('TNAME').AsString);

      lstCols.Clear;
      lstCols.CommaText := pkCols;

      strSQL := '/* SQL */' + #13#10
         + 'begin ' + #13#10#9;

      case TMenuItem(Sender).Tag of
         1 :
            begin
               pkCols := lstCols.Strings[0] + ' = :' + lstCols.Strings[0] + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + 'AND ' + lstCols.Strings[i] + ' = :' + lstCols.Strings[i] + #13#10#9#9;
                  end;
               end;

               strSQL := strSQL
                  + 'SET ROWCOUNT ' + intTostr(TopNRow) + #13#10#13#10#9
                  + 'SELECT ' + #13#10#9#9
                  + 'DISTINCT ' + #13#10#9#9
                  + selCols + #13#10#9
                  + 'FROM ' + qryColumns.FieldByName('TNAME').AsString + #13#10#9
                  + 'WHERE ' + pkCols + #13#10#9
                  + 'SET ROWCOUNT 0 ' + #13#10;
            end;
         2 :
            begin
               pkCols := lstCols.Strings[0] + ' = ' + QuotedStr(lstCols.Strings[0]) + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + 'AND ' + lstCols.Strings[i] + ' = ' + QuotedStr(lstCols.Strings[i]) + #13#10#9#9;
                  end;
               end;

               strSQL := strSQL
                  + 'SET ROWCOUNT ' + intTostr(TopNRow) + #13#10#13#10#9
                  + 'SELECT ' + #13#10#9#9
                  + 'DISTINCT ' + #13#10#9#9
                  + selCols + #13#10#9
                  + 'FROM ' + qryColumns.FieldByName('TNAME').AsString + #13#10#9
                  + 'WHERE ' + pkCols + #13#10#9
                  + 'SET ROWCOUNT 0 ' + #13#10;
            end;
         3 :
            begin
               lstCols.CommaText := selCols;
               pkCols := ' :' + lstCols.Strings[0] + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + ', :' + lstCols.Strings[i] + #13#10#9#9;
                  end;
               end;

               strSQL := strSQL
                  + 'INSERT INTO ' + qryColumns.FieldByName('TNAME').AsString + ' ( '
                  + selCols + ') ' + #13#10#9
                  + 'VALUES ('
                  + pkCols + ')' + #13#10#9;
            end;
         4 :
            begin
               lstCols.CommaText := selCols;
               pkCols := QuotedStr(lstCols.Strings[0]) + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + ', ' + QuotedStr(lstCols.Strings[i]);
                  end;
               end;

               strSQL := strSQL
                  + 'INSERT INTO ' + qryColumns.FieldByName('TNAME').AsString + ' ( ' + #13#10#9#9
                  + selCols + ') ' + #13#10#9
                  + 'VALUES ('
                  + pkCols + ')' + #13#10#9;
            end;
         5 :
            begin
               lstCols.CommaText := selCols;
               selCols := lstCols.Strings[0] + ' = :' + lstCols.Strings[0] + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     selCols := selCols + ', ' + lstCols.Strings[i] + ' = :' + lstCols.Strings[i] + #13#10#9#9;
                  end;
               end;

               lstCols.CommaText := pkCols;
               pkCols := lstCols.Strings[0] + ' = :' + lstCols.Strings[0] + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + 'AND ' + lstCols.Strings[i] + ' = :' + lstCols.Strings[i] + #13#10#9#9;
                  end;
               end;

               strSQL := strSQL
                  + 'UPDATE ' + qryColumns.FieldByName('TNAME').AsString + #13#10#9
                  + 'SET ' + #13#10#9#9
                  + selCols + #13#10#9
                  + 'FROM ' + qryColumns.FieldByName('TNAME').AsString + #13#10#9
                  + 'WHERE ' + pkCols + #13#10#9;
            end;
         6 :
            begin
               lstCols.CommaText := selCols;
               selCols := lstCols.Strings[0] + ' = ' + QuotedStr(lstCols.Strings[0]) + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     selCols := selCols + ', ' + lstCols.Strings[i] + ' = ' + QuotedStr(lstCols.Strings[i]) + #13#10#9#9;
                  end;
               end;

               lstCols.CommaText := pkCols;
               pkCols := lstCols.Strings[0] + ' = ' + QuotedStr(lstCols.Strings[0]) + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + 'AND ' + lstCols.Strings[i] + ' = ' + QuotedStr(lstCols.Strings[i]) + #13#10#9#9;
                  end;
               end;

               strSQL := strSQL
                  + 'SELECT ' + #13#10#9#9
                  + 'DISTINCT ' + #13#10#9#9
                  + selCols + #13#10#9
                  + 'FROM ' + qryColumns.FieldByName('TNAME').AsString + #13#10#9
                  + 'WHERE ' + pkCols + #13#10#9;
            end;
         7 :
            begin
               pkCols := lstCols.Strings[0] + ' = :' + lstCols.Strings[0] + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + 'AND ' + lstCols.Strings[i] + ' = :' + lstCols.Strings[i] + #13#10#9#9;
                  end;
               end;

               strSQL := strSQL
                  + 'DELETE FROM ' + qryColumns.FieldByName('TNAME').AsString + #13#10#9#9
                  + 'WHERE ' + pkCols + #13#10#9;
            end;
         8 :
            begin
               pkCols := lstCols.Strings[0] + ' = ' + QuotedStr(lstCols.Strings[0]) + #13#10#9#9;
               for i := 1 to lstCols.Count - 1 do
               begin
                  if not SameText(Trim(lstCols.Strings[i]), EmptyStr) then
                  begin
                     pkCols := pkCols + 'AND ' + lstCols.Strings[i] + ' = ' + QuotedStr(lstCols.Strings[i]) + #13#10#9#9;
                  end;
               end;

               strSQL := strSQL
                  + 'DELETE FROM ' + qryColumns.FieldByName('TNAME').AsString + #13#10#9#9
                  + 'WHERE ' + pkCols + #13#10#9;
            end;
      end;

      strSQL := strSQL
         + 'end';

      ClipBoard.AsText := strSQL;

      if not Assigned(frmQuery) then
      begin
         frmQuery := TfrmQuery.Create(Self);
      end;

      case frmQuery.PageControl1.ActivePageIndex of
         0 : frmQuery.Memo1.Lines.Add(strSQL);
         1 : frmQuery.Memo2.Lines.Add(strSQL);
         2 : frmQuery.Memo3.Lines.Add(strSQL);
         3 : frmQuery.Memo4.Lines.Add(strSQL);
         4 : frmQuery.Memo5.Lines.Add(strSQL);
         5 : frmQuery.Memo6.Lines.Add(strSQL);
         6 : frmQuery.Memo7.Lines.Add(strSQL);
      end;
      frmQuery.ADOQuery1.Close;
      frmQuery.BringToFront;

      frmQuery.Show;
      frmQuery.BringToFront;

   finally
      lstCols.Clear;
      lstCols.Free;
   end;
end;

procedure TfrmMainForm.edConKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   ComboBox1.ItemIndex := -1;

   if key = vk_Return then
      bbtnConnect.Click;

end;

procedure TfrmMainForm.edConEnter(Sender : TObject);
begin
   ComboBox1.ItemIndex := -1;
end;

procedure TfrmMainForm.Panel2Resize(Sender : TObject);
begin
   dbg_Table.Columns.Items[1].Width := TPanel(Sender).ClientWidth - (dbg_Table.Columns.Items[0].Width + dbg_Table.Columns.Items[2].Width + 29);
end;

procedure TfrmMainForm.SpeedButton1Click(Sender : TObject);
var
   strSQL, inputStr, selCols, pkCols : string;
   TopNRow, i : integer;
   lstCols : TStringList;

   qry : TADOQuery;
   bm : TBookMark;
begin

   inputStr := InputBox('Top n Row? ', 'Select할 자료양을 입력하세요.(전체자료는 "0"을 입력)', '100') + #13;

   if tryStrToInt(inputStr, TopNRow) then
      TopNRow := 0;

   lstCols := TStringList.Create;

   bm := qryColumns.GetBookmark;
   qryColumns.DisableControls;
   try

      lstCols.Clear;
      if dbgColumns.SelectedRows.Count > 0 then
      begin
         qryColumns.First;
         while not qryColumns.Eof do
         begin
            if dbgColumns.SelectedRows.CurrentRowSelected then
            begin
               lstCols.Add(qryColumns.FieldByName('CNAME').AsString);
            end;
            qryColumns.Next;
         end
      end
      else
      begin
         lstCols.Add(qryColumns.FieldByName('CNAME').AsString);
      end;

      selCols := lstCols.CommaText;
   finally
      qryColumns.EnableControls;

      if qryColumns.BookmarkValid(bm) then
         qryColumns.GotoBookmark(bm);

      qryColumns.FreeBookmark(bm);

      lstCols.Clear;
      lstCols.Free;
   end;

   try

      qryRowData.Close;

      qryRowData.SQL.Text := ' BEGIN ' + #13
         + ' SET ROWCOUNT ' + intTostr(TopNRow) + #13
         + ' SELECT DISTINCT ' + selCols + ' FROM ' + #13
         + Self.qryColumns.FieldByName('TNAME').AsString + #13
         + ' SET ROWCOUNT 0 ' + #13
         + ' END ';
      qryRowData.Open;
   finally
      self.plRowData.Left := TPanel(TSpeedButton(Sender).Parent).Left + TSpeedButton(Sender).Width - self.plRowData.Width;
      self.plRowData.Visible := True;
   end;
end;

procedure TfrmMainForm.SpeedButton2Click(Sender : TObject);
begin
   self.qryRowData.Close;
   self.plRowData.Visible := False;
end;

procedure TfrmMainForm.qryRowDataAfterOpen(DataSet : TDataSet);
var
   Field : TField;
   i : integer;
begin
   frmMainForm.qryColumns.First;
   while not frmMainForm.qryColumns.Eof do
   begin
      Field := DataSet.FindField(frmMainForm.qryColumns.FieldByName('CNAME').AsString);
      if Field <> nil then
      begin
         Field.DisplayLabel := frmMainForm.qryColumns.FieldByName('COMMENT').AsString;
      end;
      frmMainForm.qryColumns.Next;
   end;

   for i := 0 to DBGrid1.Columns.Count - 1 do
   begin
      DBGrid1.Columns.Items[i].Width := 100;
      DBGrid1.Columns.Items[i].Title.Alignment := taCenter;
   end;

end;

procedure TfrmMainForm.DBGrid1TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TfrmMainForm.TabControl1Change(Sender : TObject);
begin
   with Self.qryinfo do
   begin
      Close;
      SQL.Clear;

      dbgInfo.PopupMenu := nil;
      self.pl_Script.Visible := False;

      case TabControl1.TabIndex of
         0 :
            begin
               SQL.Add(' select ''ALTER TABLE '' + tabnm.name + '' ADD CONSTRAINT '' + indnm.name + '' FOREIGN KEY('' + cols.fokeys + '')REFERENCES '' + refnm.name + ''('' + cols.refkeys + '') '' AS SCRIPT ');
               SQL.Add('   from sysobjects    indnm, ');
               SQL.Add('        sysobjects    tabnm, ');
               SQL.Add('        sysobjects    refnm, ');
               SQL.Add('        (select m.tableid, ');
               SQL.Add('                m.reftabid, ');
               SQL.Add('                m.constrid, ');
               SQL.Add('                max(case when c.colid = m.fokey1 then        c.name else '''' end)+ ');
               SQL.Add('                max(case when c.colid = m.fokey2 then '', '' + c.name else '''' end)+ ');
               SQL.Add('                max(case when c.colid = m.fokey3 then '', '' + c.name else '''' end)+ ');
               SQL.Add('                max(case when c.colid = m.fokey4 then '', '' + c.name else '''' end)+ ');
               SQL.Add('                max(case when c.colid = m.fokey5 then '', '' + c.name else '''' end)+ ');
               SQL.Add('                max(case when c.colid = m.fokey6 then '', '' + c.name else '''' end)+ ');
               SQL.Add('                max(case when c.colid = m.fokey7 then '', '' + c.name else '''' end) as fokeys, ');
               SQL.Add('                max(case when d.colid = m.refkey1 then      d.name else '''' end)+ ');
               SQL.Add('                max(case when d.colid = m.refkey2 then '', ''+d.name else '''' end)+ ');
               SQL.Add('                max(case when d.colid = m.refkey3 then '', ''+d.name else '''' end)+ ');
               SQL.Add('                max(case when d.colid = m.refkey4 then '', ''+d.name else '''' end)+ ');
               SQL.Add('                max(case when d.colid = m.refkey5 then '', ''+d.name else '''' end)+ ');
               SQL.Add('                max(case when d.colid = m.refkey6 then '', ''+d.name else '''' end)+ ');
               SQL.Add('                max(case when d.colid = m.refkey7 then '', ''+d.name else '''' end) as refkeys ');
               SQL.Add('           from sysreferences m, ');
               SQL.Add('                syscolumns    c, ');
               SQL.Add('                syscolumns    d  ');
               SQL.Add('          where m.tableid  = c.id ');
               SQL.Add('            and m.reftabid = d.id ');
               SQL.Add('            and m.tableid  = object_id(' + QuotedStr(qryTables.FieldByName('name').AsString) + ') ');
               SQL.Add('          group by m.tableid, m.reftabid, m.constrid ) cols ');
               SQL.Add('  where cols.tableid  = tabnm.id and ');
               SQL.Add('        cols.constrid = indnm.id and ');
               SQL.Add('        cols.reftabid = refnm.id ');
            end;
         1 :
            begin
               SQL.Add(' sp_helpindex ' + QuotedStr(qryTables.FieldByName('name').AsString) + ' ');
            end;
         2 :
            begin
               SQL.Add(' sp_helpconstraint ' + QuotedStr(qryTables.FieldByName('name').AsString) + ' ');
            end;
         3 :
            begin
               SQL.Add(' sp_help ' + QuotedStr(qryTables.FieldByName('name').AsString) + ' ');
            end;
         4 :
            begin
               dbgInfo.PopupMenu := Self.PopupMenu2;

               //SQL.Add(' sp_depends ' + QuotedStr(qryTables.FieldByName('name').AsString) + ' ');
               SQL.Add(' select d.name, d.type ');
               SQL.Add('   from sysdepends	m, sysobjects d ');
               SQL.Add('  where m.depid = object_id(' + QuotedStr(qryTables.FieldByName('name').AsString) + ') ');
               SQL.Add('    and m.id = d.id ');
            end;
         5 :
            begin
               SQL.Add(' select * from sysindexes where id = object_id(' + QuotedStr(qryTables.FieldByName('name').AsString) + ') ');
            end;
         6 :
            begin
               SQL.Add(' select * from sysconstraints where tableid = object_id(' + QuotedStr(qryTables.FieldByName('name').AsString) + ') ');
            end;
         7 :
            begin
               SQL.Add(' select * from sysreferences where tableid = object_id(' + QuotedStr(qryTables.FieldByName('name').AsString) + ') ');
            end;
         8 :
            begin
               SQL.Add(' select * from sysreferences where reftabid = object_id(' + QuotedStr(qryTables.FieldByName('name').AsString) + ') ');
            end;
      end;

      try
         Open;
      except
      end;

   end;
end;

procedure TfrmMainForm.PageControl1Change(Sender : TObject);
var
   i : integer;
   Script : string;
begin
   case PageControl1.ActivePageIndex of
      1 :
         begin
            Self.TabControl1Change(Self.TabControl1);
         end;
      2 :
         begin
            with self.qryColumns do
            begin
               First;
               Memo_Script.Clear;

               Memo_Script.Lines.Add('CREATE TABLE ' + FieldByName('TName').AsString + '(');
               while not Eof do
               begin

                  if pos(FieldByName('DataType').AsString, 'datetime,int,text') > 0 then
                  begin
                     Script := FieldByName('CName').AsString + ' ' +
                        FieldByName('DataType').AsString;
                  end
                  else
                  begin

                     Script := FieldByName('CName').AsString + ' ' +
                        FieldByName('DataType').AsString + '(';

                     if FieldByName('Prec').AsInteger > 0 then
                        Script := Script + FieldByName('Prec').AsString + ',' + FieldByName('Scale').AsString + ') '
                     else
                        Script := Script + FieldByName('Length').AsString + ') ';

                  end;

                  if FieldByName('NULLYN').AsString = 'N' then
                     Script := Script + ' NOT NULL ';

                  if FieldByName('PK').AsString = 'PK' then
                     Script := Script + ' Primary Key ';

                  Next;
                  if not Eof then
                     Script := Script + ','
                  else
                     Script := Script + ')';

                  memo_Script.Lines.Add(Script);
               end;

               Memo_Script.Lines.Add('');
            end;

            //Self.TabControl1Change(Self.TabControl1);
         end;

   end;
end;

procedure TfrmMainForm.ShowHelpText1Click(Sender : TObject);
var
   strSQL : string;
begin
   with Self.qryHelp do
   begin
      (*
      /*****************************************************************************/
      /*  PROCEDURE 명 : 스크립트 소스 조회                                        */
      /*  DB 명        : ocs                                                       */
      /*  Procedure ID : sp_myhelptext2                                             */
      /*  내    용     :                                                           */
      /*  개발일자     : 2006.05.25                                                */
      /*  개 발 자     : 정재홍(nilriri2@hotmail.com)                              */
      /*  예    제     : sp_myhelptext2  sp_help                                    */
      /*****************************************************************************/

      /* 이미 존재하는 프로시져이면 삭제한다. */
      if exists ( select 1
                    from sysobjects
                   where type = 'P'
                     and name = 'sp_myhelptext2')
      begin
          DROP procedure sp_myhelptext2
      end
      go

      create procedure sp_myhelptext2(
      @tname varchar(50)
      )
      as
      begin

          if exists ( select 1
                        from syscomments m
                       where m.id = object_id(@tname) )
          begin

              declare @type varchar(5),
                      @crdate varchar(20),
                      @idx integer,
                      @len integer,
                      @cnt integer,
                      @seqno numeric(5)

              -- object 명으로 type을 찾아온다.
              select @type = type,
                     @crdate = crdate
                from sysobjects
              where id = (select distinct id
                            from syscomments m
                           where m.id = object_id(@tname))

              create table #scriptdate (seqno numeric(5) identity, data varchar(1000) null)

              insert into #scriptdate (data) values ('/*****************************************************************************/')
              insert into #scriptdate (data) values ('/*  PROCEDURE 명 :                                                           */')
              insert into #scriptdate (data) values ('/*  DB 명        :                                                           */')
              insert into #scriptdate (data) values ('/*  Procedure ID : ' + @tname + '                                            */')
              insert into #scriptdate (data) values ('/*  내    용     :                                                           */')
              insert into #scriptdate (data) values ('/*  개발일자     :                                                           */')
              insert into #scriptdate (data) values ('/*  생성일자     : ' + @crdate + '                                           */')
              insert into #scriptdate (data) values ('/*  개 발 자     :                                                           */')
              insert into #scriptdate (data) values ('/*  예    제     : ' + @tname + '                                            */')
              insert into #scriptdate (data) values ('/*****************************************************************************/')
              insert into #scriptdate (data) values ('if exists ( select 1                                                           ')
              insert into #scriptdate (data) values ('              from sysobjects                                                  ')
              insert into #scriptdate (data) values ('             where type = ''' + @type + '''                                    ')
              insert into #scriptdate (data) values ('               and name = ''' + @tname + ''')                                  ')
              insert into #scriptdate (data) values ('begin                                                                          ')
              insert into #scriptdate (data) values ('    DROP procedure ' + @tname + '                                              ')
              insert into #scriptdate (data) values ('end                                                                            ')
              insert into #scriptdate (data) values ('go                                                                             ')

              declare
                      @field varchar(260)

              declare cur_text cursor for
                  select  m.text
                  from syscomments m
                  where m.id = object_id(@tname)
                  order by m.colid

              open cur_text

              fetch cur_text into @field

              while (@@sqlstatus = 0)
              begin

                  set @field = str_replace(@field, char(9) , '    ')
                  set @field = str_replace(@field, char(10)+char(13) , char(11))
                  set @field = str_replace(@field, char(10) , char(11))
                  set @field = str_replace(@field, char(13) , null)

                  select @seqno = isnull(max(seqno), 0) from #scriptdate

                  select @len = len(data) from #scriptdate where seqno = @seqno

                  set @cnt = charindex(char(11), @field) - 1

                  if (@cnt < 0) set @cnt = 0

                  if @len >= 255
                      insert into #scriptdate (data) values (substring(@field, 1, @cnt))
                  else
                      update #scriptdate set data = data + substring(@field, 1, @cnt)
                      where seqno = @seqno

                      set @field = substring(@field, charindex(char(11), @field) + 1, len(@field) - charindex(char(11), @field) )

                  set @idx = 0
                  while (charindex(char(11), @field) > 0) and (@idx < 50)
                  begin
                      insert into #scriptdate (data) values ( substring(@field, 1, charindex(char(11), @field) - 1) )

                      set @field = substring(@field, charindex(char(11), @field) + 1, len(@field) - charindex(char(11), @field) )

                      set @idx = @idx + 1
                  end

                  select @seqno = isnull(max(seqno), 0) from #scriptdate

                  if @idx = 0
                      update #scriptdate set data = data + @field where seqno = @seqno
                  else
                      insert into #scriptdate (data) values ( @field )

                  fetch cur_text into @field
              end

              select * from #scriptdate

              close cur_text

              deallocate cursor cur_text
          end else
          begin
              select null seqno, null data
          end
      end
      go

      sp_myhelptext2 'sp_myhelptext2'
      go

      *)
      strSQL := 'sp_myhelptext2 ' + QuotedStr(qryinfo.FieldByName('name').AsString);

      Close;
      SQL.Text := strSQL;

      try
         try
            Open;

            if not isEmpty then
            begin
               RichEdit1.Lines.Clear;
               First;
               while not Eof do
               begin
                  RichEdit1.Lines.Add(Fields.Fields[1].AsString);
                  memo_Script.Lines.Add(Fields.Fields[1].AsString);
                  Next;
               end;
            end;
            self.pl_Script.BringToFront;
            self.pl_Script.Visible := True;
         except
         end;
      finally
         Close;
      end;
   end;
end;

procedure TfrmMainForm.BitBtn1Click(Sender : TObject);
begin
   if self.SaveDialog1.Execute then
   begin
      try
         if fileexists(self.SaveDialog1.FileName) then
            deletefile(self.SaveDialog1.FileName);

         RichEdit1.Lines.SaveToFile(self.SaveDialog1.FileName);
      except
      end;

      showmessage(self.SaveDialog1.FileName + '으로 저장되었습니다.');

   end;
end;

procedure TfrmMainForm.BitBtn3Click(Sender : TObject);
var
   i, idx : integer;
   Rs : _RecordSet;
begin
   idx := 1;

   try

      for i := 0 to 20 do
      begin
         Rs := qryinfo.NextRecordset(idx);

         if idx <> 0 then
         begin
            qryinfo.Recordset := Rs;

            if qryinfo.RecordCount > 0 then
            begin
               Break;
            end;
         end;
      end;

   except
      qryinfo.Open;
   end;

end;

procedure TfrmMainForm.qryinfoAfterOpen(DataSet : TDataSet);
begin
   self.dbgInfo.Tag := 0;
end;

procedure TfrmMainForm.SpeedButton3Click(Sender : TObject);
const
   ConConst : string = 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=$DBName$;Password=$Password$;User ID=$User$;Server Name=$Server$;Network Protocol=Winsock;Server Port Address=$Port$;';
var
   ConStr : string;
   cnt : integer;
begin
   if not Assigned(fConChange) then
      fConChange := TfConChange.Create(Self);

   fConChange.ShowModal;

   with fConChange do
   begin
      if ModalResult = mrOk then
      begin
         self.ComboBox1.Items.Add(e_Alias.Text);

         ConStr := ConConst;

         ConStr := StringReplace(ConStr, '$Server$', e_server.Text, [rfReplaceAll]);
         ConStr := StringReplace(ConStr, '$DBName$', e_db.Text, [rfReplaceAll]);
         ConStr := StringReplace(ConStr, '$User$', e_user.Text, [rfReplaceAll]);
         ConStr := StringReplace(ConStr, '$Password$', e_password.Text, [rfReplaceAll]);
         ConStr := StringReplace(ConStr, '$Port$', e_port.Text, [rfReplaceAll]);

         edCon.Text := ConStr;

         cnt := ConfigINI.ReadInteger('ConAlias', 'Count', 0);
         inc(cnt);

         ConfigINI.WriteString('ConAlias', 'Alias' + intTostr(cnt), e_Alias.Text);

         ConfigINI.WriteInteger('ConAlias', 'Count', cnt);

         ConfigINI.WriteString('ConStrings', e_Alias.Text, ConStr);

         self.ComboBox1.ItemIndex := self.ComboBox1.Items.IndexOf(e_Alias.Text);

         self.bbtnConnect.Click;

      end;
   end;

   fConChange.Hide;

end;

procedure TfrmMainForm.BitBtn2Click(Sender : TObject);
begin
   pl_Script.Visible := False;
end;

end.

