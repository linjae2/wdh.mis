unit mainunit;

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
   Grids,
   ExtCtrls,
   FileCtrl, ComCtrls, SynEditHighlighter, SynHighlighterPas, SynEdit,
   SynMemo, LsFileExplorer28;

type
   TForm1 = class(TForm)
      Panel2: TPanel;
      Panel8: TPanel;
      Panel13: TPanel;
      Panel14: TPanel;
      Splitter6: TSplitter;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      Panel9: TPanel;
      Panel18: TPanel;
      Label1: TLabel;
      TabSheet2: TTabSheet;
      Panel16: TPanel;
      Panel17: TPanel;
      TabSheet3: TTabSheet;
      Splitter2: TSplitter;
      Panel1: TPanel;
      Splitter3: TSplitter;
      Panel5: TPanel;
      Panel7: TPanel;
      ListBox1: TListBox;
      Panel4: TPanel;
      ListBox3: TListBox;
      Panel6: TPanel;
      Panel3: TPanel;
      Splitter4: TSplitter;
      StringGrid1: TStringGrid;
      Panel10: TPanel;
      Panel11: TPanel;
      Memo2: TMemo;
      Panel12: TPanel;
      Memo3: TMemo;
      SynMemo1: TSynMemo;
      SynPasSyn1: TSynPasSyn;
      LsDirTree211: TLsDirTree21;
      LsDirTreeCombo281: TLsDirTreeCombo28;
      LsFilelistView281: TLsFilelistView28;
    TabSheet4: TTabSheet;
    Panel15: TPanel;
    StringGrid2: TStringGrid;
      procedure ListBox1DblClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure LsFilelistView281DblClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
      function getFormCaption(pasName: string): string;

      procedure ParametersParsing(Sender: TObject);
      procedure SearchProcBlock(Sender: TObject);
      procedure SourceParsing(FileName: string);

   end;

var
   Form1: TForm1;

implementation

{$R *.dfm}

function ConvUnicode(NumStr: string): string;
var
   n, m: Integer;
   Str, UStr: TStringList;
   UniStr: WideString;
begin
   Result := EmptyStr;

   Str := TStringList.Create;
   UStr := TStringList.Create;
   try
      NumStr := StringReplace(NumStr, '''', '|', [rfReplaceAll]);

      Str.Clear;
      ExtractStrings(['|'], [], PChar(NumStr), Str);
      if Str.Count < 1 then
         Exit;

      for n := 0 to Str.Count - 1 do begin
         if pos('#', Str[n]) > 0 then begin
            UStr.Clear;
            ExtractStrings(['#'], [' '], PChar(Str[n]), UStr);
            Str[n] := EmptyStr;

            SetLength(UniStr, UStr.Count);
            for m := 0 to UStr.Count - 1 do
               UniStr[m + 1] := WideChar(StrTointDef(UStr[m], 0));

            Str[n] := UniStr;
         end;

      end;

      for n := 0 to Str.Count - 1 do
         Result := Result + Str[n]

   finally
      Str.Free;
      UStr.Free;
   end;

end;

function TForm1.getFormCaption(pasName: string): string;
var
   i, j, p: integer;
   dfm: TStrings;
   dfmName: string;
   data: string;
begin

   Result := EmptyStr;
   dfm := TStringList.Create;
   try

      dfm.Clear;

      dfmName := ExtractFileExt(pasName);

      dfmName := StringReplace(pasName, dfmName, '.dfm', [rfReplaceAll]);

      if not FileExists(dfmName) then
         exit;

      dfm.LoadFromFile(dfmName);

      for i := 1 to dfm.Count - 1 do begin
         data := dfm.Strings[i];

         if pos('object', LowerCase(data)) > 0 then
            break;

         if (pos('caption', LowerCase(data)) > 0) then begin
            p := pos('=', LowerCase(data));
            result := Trim(copy(data, p + 1, length(data) - p));
            result := ConvUnicode(result);
            exit;
         end;
      end;
   finally
      dfm.Clear;
      dfm.Free;
   end;
end;

procedure TForm1.SourceParsing(FileName: string);
var
   i, j, p: integer;
   data, frmCaption: string;
begin
   self.ListBox1.Clear;
   self.ListBox3.Clear;

   for i := 0 to self.synMemo1.Lines.Count - 1 do begin
      data := self.synMemo1.Lines.Strings[i];

      if pos('implementation', LowerCase(data)) > 0 then
         break;

      if (pos('class(tform)', LowerCase(data)) > 0) then begin
         p := pos('=', LowerCase(data));
         data := Trim(copy(data, 1, p - 1));

         //   self.StringGrid2.Rows[0].CommaText := 'No,ClassName,Caption,Prototype,Body';

         if (self.StringGrid2.Cols[1].indexOf(data) < 0) and
            not SameText(trim(data), emptystr) then begin
            frmCaption := getFormCaption(FileName);

            self.StringGrid2.RowCount := self.StringGrid2.RowCount + 1;

            self.StringGrid2.Cols[1].Add(data);
            self.StringGrid2.Cols[2].Add(frmCaption);

            //self.StringGrid2.Cells[1, self.StringGrid2.RowCount - 1] := data;
         end;

      end;

      if (pos('procedure', LowerCase(data)) > 0) {and
      (pos('sender', LowerCase(data)) <= 0)}then begin
         p := pos('(', LowerCase(data));
         data := Trim(copy(data, 1, p - 1));

         if (self.ListBox1.Items.IndexOf(data) < 0) and
            not SameText(trim(data), emptystr) then
            self.ListBox1.Items.Add(data);

      end;

      if pos('function', LowerCase(data)) > 0 then begin
         p := pos('(', LowerCase(data));
         if p > 0 then begin
            data := Trim(copy(data, 1, p - 1));
         end
         else begin
            p := pos(':', LowerCase(data));

            data := Trim(copy(data, 1, p - 1));
         end;

         if (self.ListBox3.Items.IndexOf(data) < 0) and
            not SameText(trim(data), emptystr) then
            self.ListBox3.Items.Add(data);

      end;
   end;
end;

procedure TForm1.ParametersParsing(Sender: TObject);
var
   data, block, key, kind, stype, return, default: string;
   i, j, p, p2: integer;

   varblock, varlist: TStrings;

begin

   varblock := TStringList.Create;
   varlist := TStringList.Create;
   try

      data := synMemo1.Lines.Text;

      key := TListBox(Sender).Items.Strings[TListBox(Sender).itemindex];

      self.StringGrid2.RowCount := self.StringGrid2.RowCount + 1;
      self.StringGrid2.Cols[3].Add(key);

      p := pos(key + '(', data);

      data := copy(data, p + length(key) + 1, 1000);

      if sender = ListBox3 then begin
         p := pos(')', data);

         return := copy(data, p + 2, length(data) - p);

         p := pos(';', return);

         return := copy(return, 1, p - 1);
      end;

      p := pos(')', data);

      data := copy(data, 1, p - 1);

      varblock.Clear;
      ExtractStrings([';'], [], PAnsiChar(data), varblock);

      for i := 1 to self.StringGrid1.RowCount - 1 do
         self.StringGrid1.Rows[i].Clear;

      for i := 0 to varblock.Count - 1 do begin
         block := Trim(varblock.Strings[i]);

         //               procedure SetDocType(const Value: TDocType);

         p := pos('=', block);
         if p > 0 then begin

            default := copy(block, p + 1, length(block) - p);
            block := copy(block, 1, p - 1);
         end;

         kind := Trim(LowerCase(copy(block, 1, 3)));

         if (kind = 'var') then begin
            delete(block, 1, 3);
         end
         else begin
            kind := Trim(LowerCase(copy(block, 1, 5)));
            if (kind = 'const') then
               delete(block, 1, 5)
            else
               kind := EmptyStr;
         end;

         block := Trim(block);
         p := pos(':', block);
         if p > 0 then begin
            stype := copy(block, p + 1, length(block) - p);

            delete(block, p, length(block) - p + 1)
         end;

         varlist.Clear;

         block := Trim(block);
         ExtractStrings([','], [], PAnsiChar(block), varlist);

         for j := 1 to varlist.Count do begin
            self.StringGrid1.Cells[0, i + j] := intTostr(i + j);
            self.StringGrid1.Cells[1, i + j] := Trim(kind);
            self.StringGrid1.Cells[2, i + j] := Trim(varlist.Strings[j - 1]);
            self.StringGrid1.Cells[3, i + j] := Trim(stype);
            self.StringGrid1.Cells[4, i + j] := Trim(default);
            if sender = ListBox3 then
               self.StringGrid1.Cells[5, i + j] := Trim(return);
         end;

      end;

   finally
      varblock.Clear;
      varblock.Free;

      varlist.Clear;
      varlist.Free;
   end;
end;

procedure TForm1.SearchProcBlock(Sender: TObject);
var
   data, block, key, kind, stype, return: string;
   i, j, k, p, p2, cnt: integer;

   varblock, varlist: TStrings;

begin

   varblock := TStringList.Create;
   varlist := TStringList.Create;
   try

      for i := 0 to synMemo1.Lines.Count - 1 do begin
         if pos('implementation', synMemo1.Lines.Strings[i]) > 0 then begin
            k := i + 1;
            break;
         end;
      end;

      key := TListBox(Sender).Items.Strings[TListBox(Sender).itemindex];
      key := Trim(stringreplace(key, 'procedure', '', [rfReplaceAll]));
      key := Trim(stringreplace(key, 'function', '', [rfReplaceAll]));

      for j := k to synMemo1.Lines.Count - 1 do begin
         if (pos(key, synMemo1.Lines.Strings[j]) > 0) and
            ((pos('procedure', synMemo1.Lines.Strings[j]) > 0) or
            (pos('function', synMemo1.Lines.Strings[j]) > 0)) then begin
            k := j;
            break;
         end;
      end;

      cnt := 0;
      memo2.Clear;

      self.Memo2.Lines.Add(synMemo1.Lines.Strings[j]);
      inc(k);
      for j := k to synMemo1.Lines.Count - 1 do begin
         data := ' ' + synMemo1.Lines.Strings[j] + ' ';
         if (pos(' begin ', data) > 0) or
            (pos(' except ', data) > 0) or
            (pos(' finally ', data) > 0) or
            (pos(' case ', data) > 0) then
            inc(cnt);

         if (pos(' end ', data) > 0) or
            (pos(' end; ', data) > 0) then
            dec(cnt);

         self.Memo2.Lines.Add(data);

         if (pos(' end; ', data) > 0) and (cnt = 0) then
            break;
      end;

      self.StringGrid2.RowCount := self.StringGrid2.RowCount + 1;
      self.StringGrid2.Cols[4].Add(self.Memo2.Text);

   finally
      varblock.Clear;
      varblock.Free;

      varlist.Clear;
      varlist.Free;
   end;
end;

procedure TForm1.ListBox1DblClick(Sender: TObject);
begin
   ParametersParsing(Sender);
   SearchProcBlock(Sender);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
   self.StringGrid1.Rows[0].CommaText := 'No,kind,Name,Type,Default,Return';
   self.StringGrid2.Rows[0].CommaText := 'No,ClassName,Caption,Prototype,Body';
end;

procedure TForm1.LsFilelistView281DblClick(Sender: TObject);
var
   FileName: string;
begin
   if LsFilelistView281.Selected.SubItems[5] = 'file' then begin
      FileName := LsFilelistView281.Selected.SubItems[4];
      synMemo1.Lines.LoadFromFile(FileName);
      SourceParsing(FileName);
      Self.PageControl1.ActivePageIndex := 2;
   end
   else begin
      self.LsFilelistView281.OpenItem;
   end;     
end;

end.

