unit GC1140T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Grids,
   DBGrids,
   DBCtrls,
   StdCtrls,
   ComCtrls,
   Buttons,
   ExtCtrls,
   Db,
   DBClient,
   Variants,
   ADODB,
   DateUtils,
   MaskUtils,
   NumEdit;

type
   TGC1140S = class(TForm)
      Panel3 : TPanel;
      Panel1 : TPanel;
      Label1 : TLabel;
      Panel2 : TPanel;
      bbt_Delete : TBitBtn;
      bbt_exit : TBitBtn;
      Panel4 : TPanel;
      DBGrid1 : TDBGrid;
      DataSource1 : TDataSource;
      ADOQuery1 : TADOQuery;
      Label3 : TLabel;
      DTP1 : TDateTimePicker;
      DTP2 : TDateTimePicker;
      bbtnDateSelector : TBitBtn;
      sbtn_select1 : TSpeedButton;
      sbtn_select2 : TSpeedButton;
      ADOQuery1DSDesigner2 : TStringField;
      ADOQuery1DSDesigner3 : TStringField;
      ADOQuery1DSDesigner4 : TStringField;
      ADOQuery1DSDesigner5 : TStringField;
      ADOQuery1DSDesigner6 : TBCDField;
      ADOQuery1DSDesigner7 : TBCDField;
      ADOQuery2 : TADOQuery;
      DataSource2 : TDataSource;
      DBGrid2 : TDBGrid;
      ADOQuery2DSDesigner : TStringField;
      ADOQuery2DSDesigner2 : TBCDField;
      ADOQuery2DSDesigner3 : TBCDField;
      ADOQuery2DSDesigner4 : TStringField;
      ADOQuery2DSDesigner5 : TStringField;
      ADOQuery2DSDesigner6 : TStringField;
      ADOQuery2DSDesigner7 : TStringField;
      ADOQuery2DSDesigner8 : TStringField;
      ADOQuery2DSDesigner9 : TStringField;
      ADOQuery2DSDesigner10 : TBCDField;
      ADOQuery2DSDesigner11 : TBCDField;
      sbtn_autoslip : TSpeedButton;
      Panel5 : TPanel;
      Panel6 : TPanel;
      Panel7 : TPanel;
      Panel8 : TPanel;
      Panel9 : TPanel;
      Panel10 : TPanel;
      Panel11 : TPanel;
      Panel15 : TPanel;
      Panel16 : TPanel;
      Panel17 : TPanel;
      Panel18 : TPanel;
      Panel12 : TPanel;
      Panel13 : TPanel;
      Panel14 : TPanel;
      Panel20 : TPanel;
      Panel21 : TPanel;
      Panel22 : TPanel;
      Panel23 : TPanel;
      Panel25 : TPanel;
      ne_233 : TNumEdit;
      NumEdit2 : TNumEdit;
      NumEdit3 : TNumEdit;
      NumEdit4 : TNumEdit;
      Panel19 : TPanel;
      Panel24 : TPanel;
      Panel26 : TPanel;
      NumEdit5 : TNumEdit;
      Panel27 : TPanel;
      ne_234 : TNumEdit;
      Panel28 : TPanel;
      Panel29 : TPanel;
      Panel30 : TPanel;
      NumEdit7 : TNumEdit;
      Panel31 : TPanel;
      NumEdit8 : TNumEdit;
      Panel32 : TPanel;
      Panel33 : TPanel;
      Panel34 : TPanel;
      NumEdit9 : TNumEdit;
      Panel35 : TPanel;
      ne_235 : TNumEdit;
      Panel36 : TPanel;
      Panel37 : TPanel;
      Panel38 : TPanel;
      NumEdit11 : TNumEdit;
      Panel39 : TPanel;
      NumEdit12 : TNumEdit;
      Panel40 : TPanel;
      Panel41 : TPanel;
      Panel42 : TPanel;
      NumEdit13 : TNumEdit;
      Panel43 : TPanel;
      NumEdit14 : TNumEdit;
      Panel44 : TPanel;
      Panel45 : TPanel;
      Panel46 : TPanel;
      ne_236 : TNumEdit;
      Panel47 : TPanel;
      NumEdit16 : TNumEdit;
      Panel48 : TPanel;
      Panel49 : TPanel;
      Panel50 : TPanel;
      ne_238 : TNumEdit;
      Panel51 : TPanel;
      ne_239 : TNumEdit;
      Panel52 : TPanel;
      Panel53 : TPanel;
      Panel54 : TPanel;
      NumEdit19 : TNumEdit;
      Panel55 : TPanel;
      NumEdit20 : TNumEdit;
      Panel56 : TPanel;
      Panel57 : TPanel;
      Panel58 : TPanel;
      NumEdit21 : TNumEdit;
      Panel59 : TPanel;
      NumEdit22 : TNumEdit;
      Panel60 : TPanel;
      Panel61 : TPanel;
      Panel62 : TPanel;
      ne_240 : TNumEdit;
      Panel63 : TPanel;
      ne_241 : TNumEdit;
      ADOCommand1 : TADOCommand;
      ADOQuery1DSDesigner : TIntegerField;
      Panel64 : TPanel;
      bbt_trs : TBitBtn;
      dtp_work : TDateTimePicker;
      Label2 : TLabel;
      bbtn_Save : TBitBtn;
      CDSetACCNO : TADOQuery;
      ADOQuery3 : TADOQuery;
      procedure bbt_exitClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure bbtnDateSelectorClick(Sender : TObject);
      procedure FormCreate(Sender : TObject);
      procedure sbtn_select1Click(Sender : TObject);
      procedure sbtn_select2Click(Sender : TObject);
      procedure sbtn_autoslipClick(Sender : TObject);
      procedure bbt_DeleteClick(Sender : TObject);
      procedure bbt_trsClick(Sender : TObject);
      procedure DBGrid1DblClick(Sender : TObject);
      procedure bbtn_SaveClick(Sender : TObject);
    procedure FormShow(Sender: TObject);
   private
      { Private declarations }

   public
      { Public declarations }
   end;

var
   GC1140S : TGC1140S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils;

{$R *.DFM}

procedure TGC1140S.bbt_exitClick(Sender : TObject);
begin
   Close;
end;

procedure TGC1140S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
   GC1140S := nil;
end;

procedure TGC1140S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

procedure TGC1140S.FormCreate(Sender : TObject);
begin
   Self.DTP1.Date := IncDay(Now, -1);
   Self.DTP2.Date := IncDay(Now, -1);

   Self.dtp_work.Date := IncDay(Now, -1);

end;

procedure TGC1140S.sbtn_select1Click(Sender : TObject);
var
   Year, Month, Day : word;
begin
     self.DBGrid1.BringToFront;

     Screen.Cursor := crHourGlass;

     self.ADOQuery1.Close;

     DecodeDate(Self.DTP1.Date, Year, Month, Day);
     self.ADOQuery1.SQL.Text := 'exec jmis..sp_aorum800_01 ''' + FormatFloat('0000', Year) + '/' + FormatFloat('00', Month) + '/' + FormatFloat('00', Day) + ''',';

     DecodeDate(Self.DTP2.Date, Year, Month, Day);

     self.ADOQuery1.SQL.Text := self.ADOQuery1.SQL.Text + '''' + FormatFloat('0000', Year) + '/' + FormatFloat('00', Month) + '/' + FormatFloat('00', Day) + ''',''1''';

     self.ADOQuery1.Open;

     Screen.Cursor := crDefault;
end;

procedure TGC1140S.sbtn_select2Click(Sender : TObject);
var
   Year, Month, Day : word;
begin
   self.DBGrid2.BringToFront;

   Screen.Cursor := crHourGlass;

   self.ADOQuery2.Close;

   DecodeDate(Self.DTP1.Date, Year, Month, Day);
   self.ADOQuery2.SQL.Text := 'exec jmis..sp_aorum800_01 ''' + FormatFloat('0000', Year) + '/' + FormatFloat('00', Month) + '/' + FormatFloat('00', Day) + ''',';

   DecodeDate(Self.DTP2.Date, Year, Month, Day);

   self.ADOQuery2.SQL.Text := self.ADOQuery2.SQL.Text + '''' + FormatFloat('0000', Year) + '/' + FormatFloat('00', Month) + '/' + FormatFloat('00', Day) + ''',''2''';

   self.ADOQuery2.Open;

   Screen.Cursor := crDefault;

end;

procedure TGC1140S.sbtn_autoslipClick(Sender : TObject);
begin
   dtp_work.Date := Self.DTP2.Date;

   self.Panel5.BringToFront;

   Screen.Cursor := crHourGlass;
   try

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 233 ';
         self.ADOQuery3.Open;
         self.ne_233.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_233.Value := 0;
         end;
      end;

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 234 ';
         self.ADOQuery3.Open;
         self.ne_234.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_234.Value := 0;
         end;
      end;

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 235 ';
         self.ADOQuery3.Open;
         self.ne_235.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_235.Value := 0;
         end;
      end;

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 236 ';
         self.ADOQuery3.Open;
         self.ne_236.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_236.Value := 0;
         end;
      end;

//////////////////////////////////////////////////////////

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 238 ';
         self.ADOQuery3.Open;
         self.ne_238.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_238.Value := 0;
         end;
      end;

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 239 ';
         self.ADOQuery3.Open;
         self.ne_239.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_239.Value := 0;
         end;
      end;

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 240 ';
         self.ADOQuery3.Open;
         self.ne_240.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_240.Value := 0;
         end;
      end;

      try
         self.ADOQuery3.Close;
         self.ADOQuery3.SQL.Text := ' select isnull(sum(MONEY),0) from jmis..GCOCSSLP where RCPDATE = ' + QuotedStr(FormatDateTime('YYYYMMDD', Self.dtp_work.Date)) + ' and SEQNO = 241 ';
         self.ADOQuery3.Open;
         self.ne_241.Value := self.ADOQuery3.Fields.Fields[0].AsFloat;
         self.ADOQuery3.Close;
      except
         on e : exception do
         begin
            self.ne_241.Value := 0;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGC1140S.bbt_DeleteClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   try
      self.ADOCommand1.CommandText :=
         ' delete '
         + '   from jmis..GCOCSSLP '
         + '  where OUTIN IN (''O'',''I'') '
         + '    and RCPDATE between ' + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ' and ' + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP2.Date))
         + '    and WORKYN = ''N'' ';

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('일일 의료수익 임시 집계 데이터가 삭제되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;
      Self.ADOQuery1.Close;
      Self.ADOQuery2.Close;
   finally
      Screen.Cursor := crDefault;
   end;



end;

procedure TGC1140S.bbt_trsClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   try

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('O') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 233, '
         + FormatFloat('0', self.ne_233.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('현금 미입금 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('O') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 234, '
         + FormatFloat('0', self.ne_234.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('현금 미입금분 정리 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('O') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 235, '
         + FormatFloat('0', self.ne_235.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('과다입금 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('O') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 236, '
         + FormatFloat('0', self.ne_236.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('과다입금분 정리 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

      ////////////////////////////////////////////////////////////////////////

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('I') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 238, '
         + FormatFloat('0', self.ne_238.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('카드미수금 회입 입원 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('O') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 239, '
         + FormatFloat('0', self.ne_239.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('카드미수금 회입 외래 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('O') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 240, '
         + FormatFloat('0', self.ne_240.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('신용카드 수수료 외래 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_02 ' + QuotedStr('I') + ', '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date)) + ', 241, '
         + FormatFloat('0', self.ne_241.Value);

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('신용카드 수수료 입원 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGC1140S.DBGrid1DblClick(Sender : TObject);
begin
   if TDBGrid(Sender).DataSource.DataSet.Fields.Fields[0].AsInteger in [233..242] then
      self.sbtn_autoslip.Click;

   self.sbtn_autoslip.Down := False;
end;

procedure TGC1140S.bbtn_SaveClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   try

      self.ADOCommand1.CommandText :=
         ' exec jmis..sp_aorum800_03 '
         + QuotedStr(FormatDateTime('YYYYMMDD', self.DTP1.Date));

      try
         self.ADOCommand1.Execute;
      except
         on e : exception do
         begin
            ShowMessage('일일 의료수익 자동결의 데이터가 저장되지 않았습니다.' + #13#10 + e.Message);
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC1140S.FormShow(Sender: TObject);
begin
   Self.DBGrid1.BringToFront;
end;

end.

