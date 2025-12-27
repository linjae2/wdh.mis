unit uUploadMain;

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
   FileCtrl,
   StdCtrls,
   Buttons,
   ExtCtrls,
   ShellAPI,
   INIFiles,
   ComCtrls,
   ShellCtrls,
   MaskSearch,
   myDialogs,
   FileList;

type
   TfUploadMain = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Panel6: TPanel;
      Panel4: TPanel;
      DriveComboBox1: TDriveComboBox;
      Panel5: TPanel;
      DirectoryListBox1: TDirectoryListBox;
      Panel7: TPanel;
      GroupBox1: TGroupBox;
      Label1: TLabel;
      Edit1: TEdit;
      BitBtn2: TBitBtn;
      Panel8: TPanel;
      Label6: TLabel;
      Panel9: TPanel;
      CheckBox1: TCheckBox;
      OpenDialog1: TOpenDialog;
      Splitter1: TSplitter;
      Panel10: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Edit2: TEdit;
      Edit3: TEdit;
      Edit4: TEdit;
      Panel11: TPanel;
      Memo2: TMemo;
      Panel12: TPanel;
      Panel13: TPanel;
      Memo1: TMemo;
      Panel14: TPanel;
      Panel15: TPanel;
      Splitter2: TSplitter;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Panel16: TPanel;
      BitBtn3: TBitBtn;
      BitBtn1: TBitBtn;
      Label11: TLabel;
      ComboBox1: TComboBox;
      ComboBox2: TComboBox;
      FileListBox1: TFileList;
      CheckBox2: TCheckBox;
      ShellChangeNotifier1: TShellChangeNotifier;
      ComboBox3: TComboBox;
    Label12: TLabel;
      procedure CheckBox1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure DirectoryListBox1Change(Sender: TObject);
      procedure ComboBox2Change(Sender: TObject);
      procedure FileListBox1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FileListBox1DblClick(Sender: TObject);
      procedure ShellChangeNotifier1Change;
      procedure ComboBox3Change(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
   private
      { Private declarations }
      function getFilter: string;
   public
      { Public declarations }
   end;

var
   fUploadMain: TfUploadMain;

const
   ErrUINT = High(Cardinal);

implementation

{$R *.dfm}

function ExecuteAndWait(const CommandLine: string): cardinal;
var
   tSI: TStartupInfo;
   tPI: TProcessInformation;
   dwI: DWORD;
   // VarU : UINT;
begin
   Result := ErrUINT;
   FillChar(tSI, sizeof(TStartupInfo), 0);
   tSI.cb := sizeof(TStartupInfo);

   if (CreateProcess(nil, pchar(CommandLine), nil, nil, False, 0, nil, nil, tSI, tPI)) then
   begin
      dwI := WaitForSingleObject(tPI.hProcess, INFINITE);

      if (dwI = WAIT_OBJECT_0) then

         if (GetExitCodeProcess(tPI.hProcess, dwI)) then
            Result := dwI;

      CloseHandle(tPI.hProcess);
      CloseHandle(tPI.hThread);
   end;

end;

procedure TfUploadMain.CheckBox1Click(Sender: TObject);
begin
   GroupBox1.Enabled := CheckBox1.Checked;
end;

procedure TfUploadMain.BitBtn2Click(Sender: TObject);
begin
   if SameText(Trim(Edit1.Text), EmptyStr) then
      self.OpenDialog1.InitialDir := ExtractShortPathName(ExtractFilePath(ParamStr(0)))
   else
      self.OpenDialog1.InitialDir := ExtractShortPathName(ExtractFilePath(Trim(Edit1.Text)));

   if self.OpenDialog1.Execute then
   begin
      self.Edit1.Text := self.OpenDialog1.FileName;
   end;
end;

procedure TfUploadMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TfUploadMain.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TfUploadMain.FormShow(Sender: TObject);
var
   ConfigINI: TINIFile;
   FileName: string;
begin
   FileName := StringReplace(application.ExeName, '.exe', '.ini', [rfReplaceAll]);
   ConfigINI := TINIFile.Create(FileName);
   try
      self.CheckBox1.Checked := ConfigINI.ReadBool('Info', 'UPXUse', True);
      self.Edit1.Text := ConfigINI.ReadString('Info', 'UPXPath', 'C:\WINDOWS\UPX.EXE');

      self.Edit2.Text := ConfigINI.ReadString('Info', 'Server', 'app.snudh.org');
      self.Edit3.Text := ConfigINI.ReadString('Info', 'User', 'app_manager');
      self.Edit4.Text := ConfigINI.ReadString('Info', 'Password', 'Manager');
      self.ComboBox3.ItemIndex := ConfigINI.ReadInteger('Info', 'HomeDir', 0);

      ComboBox1.ItemIndex := ConfigINI.ReadInteger('Info', 'SubDir', 1);
      ComboBox2.ItemIndex := ConfigINI.ReadInteger('Info', 'Filter_' + intTostr(ComboBox3.ItemIndex), 0);

      self.DirectoryListBox1.Directory := ConfigINI.ReadString('Info', 'DefaultDir_' + intTostr(ComboBox3.ItemIndex), 'C:\');

      ShellChangeNotifier1.Root := DirectoryListBox1.Directory;

      CheckBox2.Checked := ConfigINI.ReadBool('Info', 'AutoClose', True);

   finally
      ConfigINI.Free;
   end;
end;

procedure TfUploadMain.BitBtn3Click(Sender: TObject);
var
   cmdstr: string;
   filedata, UPFiles: TStringList;
   filepath, filename, SrcPath: string;
   idx: integer;
   FileItem: TListItem;
begin
   screen.Cursor := crHourGlass;
   try
      filedata := TStringList.Create;
      UPFiles := TStringList.Create;

      try

         filedata.Clear;
         UPFiles.Clear;

         if SELF.FileListBox1.SelCount > 1 then
         begin
            for idx := 0 to self.FileListBox1.Items.Count - 1 do
            begin
               if self.FileListBox1.Items.Item[idx].Selected then
               begin
                  FileItem := self.FileListBox1.Items.Item[idx];
                  SrcPath := ExtractShortPathName(FileItem.SubItems[8] + FileItem.SubItems[6]);
                  UPFiles.Add(SrcPath);
               end;

               self.FileListBox1.Items.Item[idx].Selected := False;
            end;
         end
         else
         begin
            if FileListBox1.Selected = nil then
            begin
               ShowMessage('선택된 파일이 없습니다.');
               Exit;
            end
            else
            begin
               FileItem := self.FileListBox1.Selected;
               SrcPath := ExtractShortPathName(FileItem.SubItems[8] + FileItem.SubItems[6]);
               UPFiles.Add(SrcPath);
            end;
         end;

         self.Memo2.Lines.Clear;
         filepath := ExtractFilePath(ParamStr(0));

         try
            if FileExists(filepath + 'Result.txt') then
               DeleteFile(filepath + 'Result.txt');

            if FileExists(filepath + 'UploadStart.bat') then
               DeleteFile(filepath + 'UploadStart.bat');

            if FileExists(filepath + 'ftp_command.txt') then
               DeleteFile(filepath + 'ftp_command.txt');
         except
         end;

         if (CheckBox1.Checked) and
            not SameText(Trim(Edit1.Text), EmptyStr) then
         begin
            for idx := 0 to UPFiles.Count - 1 do
            begin
               if pos('.exe', LowerCase(UPFiles.Strings[idx])) >= 0 then
               begin
                  cmdstr := Edit1.Text + ' ' + UPFiles.Strings[idx] + ' >> ' + filepath + 'Result.txt';
                  memo2.Lines.Add(cmdstr);
               end;
            end;
         end;

         filedata.Text := memo1.Lines.Text;

         filedata.Text := stringreplace(filedata.Text, '$FTP_SERVER$', Edit2.Text, [rfReplaceAll]);
         filedata.Text := stringreplace(filedata.Text, '$USER$', Edit3.Text, [rfReplaceAll]);
         filedata.Text := stringreplace(filedata.Text, '$PASSWORD$', Edit4.Text, [rfReplaceAll]);
         filedata.Text := stringreplace(filedata.Text, '$HOME_DIR$', self.ComboBox3.Text + self.ComboBox1.Text, [rfReplaceAll]);

         for idx := 0 to UPFiles.Count - 1 do
         begin
            cmdstr := 'put ' + UPFiles.Strings[idx];
            filedata.Add(cmdstr);
         end;
         filedata.Add('bye');

         filename := filepath + 'ftp_command.txt';
         filedata.SaveToFile(filename);

         cmdstr := 'c:\windows\system32\ftp.exe -n -s:' + filename + ' >> ' + filepath + 'Result.txt';
         memo2.Lines.Add(cmdstr);
         memo2.Lines.SaveToFile(filepath + 'UploadStart.bat');

         cmdstr := filepath + 'UploadStart.bat';

         if FileExists(cmdstr) then
            ExecuteAndWait(cmdstr)
         else
            ShowMessage('"' + cmdstr + '"에서 업로드 배치 파일을 찾을 수 없습니다.');

      finally
         filedata.Clear;
         filedata.Free;
         UPFiles.Clear;
         UPFiles.Free;

         memo2.Clear;
         filename := filepath + 'Result.txt';

         if FileExists(filename) then
            memo2.Lines.LoadFromFile(filename);
      end;

   finally
      screen.Cursor := crDefault;

      MessageDlgTimer('Transfer Complete!');
      if self.CheckBox2.Checked then
         BitBtn1.Click;
   end;

end;

procedure TfUploadMain.DirectoryListBox1Change(Sender: TObject);
var
   sr: TSearchRec;
   FileAttrs: Integer;
   sPath, sFile: string;
begin

   screen.Cursor := crHourGlass;
   try
      //faHidden + faSysFile + faVolumeID + faDirectory + faArchive + faAnyFile;
      //   FileAttrs := faArchive;
      FileAttrs := faReadOnly +
         faHidden +
         faSysFile +
         faVolumeID +
         faDirectory +
         faArchive +
         faSymLink +
         faAnyFile;

      with FileListBox1 do
      begin
         Items.BeginUpdate;

         sPath := DirectoryListBox1.Directory;

         if sPath[length(sPath)] <> '\' then
            sPath := sPath + '\';

         sFile := getFilter;

         Clear;

         if FindFirst(sPath + sFile, FileAttrs, sr) = 0 then
         begin
            repeat
               try
                  if sr.Attr = faArchive then
                  begin
                     AddFile(sPath + sr.Name);
                  end
                  else
                  begin
                     if not ((sr.Name = '.') or (sr.Name = '..')) then
                        AddFile(sPath + sr.Name).Caption := sr.Name;
                  end;
               except
               end;

            until FindNext(sr) <> 0;
            FindClose(sr);
         end;

         Items.EndUpdate;
      end;

      //FileList1.Mask := '*.exe';

      if pos(Copy(self.ComboBox1.Items[0], 2, 3), self.DirectoryListBox1.Directory) > 0 then
         self.ComboBox1.ItemIndex := 0
      else
         if pos(Copy(self.ComboBox1.Items[1], 2, 3), self.DirectoryListBox1.Directory) > 0 then
            self.ComboBox1.ItemIndex := 1
         else
            if pos(Copy(self.ComboBox1.Items[2], 2, 3), self.DirectoryListBox1.Directory) > 0 then
               self.ComboBox1.ItemIndex := 2
            else
               if pos(Copy(self.ComboBox1.Items[3], 2, 3), self.DirectoryListBox1.Directory) > 0 then
                  self.ComboBox1.ItemIndex := 3
               else
                  if pos(Copy(self.ComboBox1.Items[4], 2, 3), self.DirectoryListBox1.Directory) > 0 then
                     self.ComboBox1.ItemIndex := 4
                  else
                     self.ComboBox1.ItemIndex := 0;
   finally
      screen.Cursor := crDefault;
   end;
end;

function TfUploadMain.getFilter: string;
var
   p: integer;
begin
   p := pos('|', self.ComboBox2.Text);

   if p >= 0 then
      Result := copy(self.ComboBox2.Text, p + 1, length(self.ComboBox2.Text) - p)
   else
      Result := '*.*';
end;

procedure TfUploadMain.ComboBox2Change(Sender: TObject);
var
   p: integer;
begin
   p := pos('|', self.ComboBox2.Text);

   if p >= 0 then
   begin
      DirectoryListBox1Change(self.DirectoryListBox1);
   end;

end;

procedure TfUploadMain.FileListBox1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_F5 then
      DirectoryListBox1Change(DirectoryListBox1)
   else
      if (key = $41) and (Shift = [ssCtrl]) then
         FileListBox1.SelectAll;

end;

procedure TfUploadMain.FileListBox1DblClick(Sender: TObject);
begin
   if self.FileListBox1.Selected <> nil then
   begin
      if self.FileListBox1.Selected.SubItems.Strings[1] = '파일 폴더' then
      begin
         DirectoryListBox1.Directory := DirectoryListBox1.Directory + '\' + self.FileListBox1.Selected.Caption;
         exit;
      end;
   end;

   self.BitBtn3.Click;
end;

procedure TfUploadMain.ShellChangeNotifier1Change;
begin
   DirectoryListBox1Change(DirectoryListBox1);
end;

procedure TfUploadMain.ComboBox3Change(Sender: TObject);
var
   ConfigINI: TINIFile;
   FileName: string;
begin
   FileName := StringReplace(application.ExeName, '.exe', '.ini', [rfReplaceAll]);
   ConfigINI := TINIFile.Create(FileName);
   try
      self.DirectoryListBox1.Directory := ConfigINI.ReadString('Info', 'DefaultDir_' + intTostr(ComboBox3.ItemIndex), 'C:\');

      ShellChangeNotifier1.Root := DirectoryListBox1.Directory;

      ComboBox2.ItemIndex := ConfigINI.ReadInteger('Info', 'Filter_' + intTostr(ComboBox3.ItemIndex), 0);

   finally
      ConfigINI.Free;
   end;

end;

procedure TfUploadMain.FormCloseQuery(Sender: TObject;
   var CanClose: Boolean);
var
   ConfigINI: TINIFile;
   FileName: string;
begin
   try
      FileName := StringReplace(application.ExeName, '.exe', '.ini', [rfReplaceAll]);

      ConfigINI := TINIFile.Create(FileName);
      try
         ConfigINI.WriteString('Info', 'DefaultDir_' + intTostr(ComboBox3.ItemIndex), Label6.Caption);
         ConfigINI.WriteBool('Info', 'UPXUse', CheckBox1.Checked);
         ConfigINI.WriteString('Info', 'UPXPath', Edit1.Text);

         ConfigINI.WriteString('Info', 'Server', Edit2.Text);
         ConfigINI.WriteString('Info', 'User', Edit3.Text);
         ConfigINI.WriteString('Info', 'Password', Edit4.Text);
         ConfigINI.WriteInteger('Info', 'HomeDir', self.ComboBox3.ItemIndex);

         ConfigINI.WriteInteger('Info', 'Filter_' + intTostr(ComboBox3.ItemIndex), Self.ComboBox2.ItemIndex);

         ConfigINI.WriteInteger('Info', 'SubDir', self.ComboBox1.ItemIndex);

         ConfigINI.WriteBool('Info', 'AutoClose', self.CheckBox2.Checked);

      finally
         ConfigINI.Free;
      end;
   except
   end;

end;

end.

