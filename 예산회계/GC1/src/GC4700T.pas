unit GC4700T;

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
   myDialogs,
   Mask,
   DBCtrls,
   ExtCtrls,
   StdCtrls,
   Buttons,
   ComCtrls,
   DB,
   ADODB,
   QuickRpt;

type
   TGC4700S = class(TForm)
      pn_input: TPanel;
      bbt_select: TBitBtn;
      pn_data: TPanel;
      Panel3: TPanel;
      bbt_exit: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_New: TBitBtn;
      bbt_save: TBitBtn;
      bbt_print: TBitBtn;
      Label1: TLabel;
      Med_FisYr: TMaskEdit;
      Med_Quarter: TEdit;
      UpDown1: TUpDown;
      Label69: TLabel;
      CDSet1: TADOQuery;
      Bevel9: TBevel;
      Bevel7: TBevel;
      Bevel5: TBevel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Bevel6: TBevel;
      Label22: TLabel;
      Label23: TLabel;
      Label26: TLabel;
      Label15: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      Label33: TLabel;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit10: TDBEdit;
      DBEdit11: TDBEdit;
      DBEdit12: TDBEdit;
      DBEdit1: TDBEdit;
      DBEdit16: TDBEdit;
      DBEdit17: TDBEdit;
      DBEdit14: TDBEdit;
      DBEdit15: TDBEdit;
      DBEdit25: TDBEdit;
      DBEdit24: TDBEdit;
      DBEdit26: TDBEdit;
      DBEdit21: TDBEdit;
      Bevel1: TBevel;
      Label5: TLabel;
      Label6: TLabel;
      DBEdit6: TDBEdit;
      DBEdit5: TDBEdit;
      Label7: TLabel;
      Label9: TLabel;
      Label14: TLabel;
      Bevel2: TBevel;
      Label8: TLabel;
      Label16: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Label27: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      DBEdit2: TDBEdit;
      DBEdit7: TDBEdit;
      DBEdit8: TDBEdit;
      DBEdit9: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit18: TDBEdit;
      Label30: TLabel;
      Label34: TLabel;
      Label35: TLabel;
      Label36: TLabel;
      DBEdit19: TDBEdit;
      DBEdit20: TDBEdit;
      DBEdit22: TDBEdit;
      DBEdit23: TDBEdit;
      DBEdit27: TDBEdit;
      DBEdit28: TDBEdit;
      Bevel3: TBevel;
      Label37: TLabel;
      Label40: TLabel;
      DBEdit29: TDBEdit;
      Bevel4: TBevel;
      Label38: TLabel;
      Label39: TLabel;
      DBEdit30: TDBEdit;
      Label41: TLabel;
      DBEdit31: TDBEdit;
      DataSource1: TDataSource;
      CDSet1FIS_YR: TStringField;
      CDSet1QUARTER: TStringField;
      CDSet1STD_MONY1: TBCDField;
      CDSet1STD_MONY2: TBCDField;
      CDSet1STD_MONY3: TBCDField;
      CDSet1STD_MONY4: TBCDField;
      CDSet1STD_MONY5: TBCDField;
      CDSet1ETC_MONY1: TBCDField;
      CDSet1ETC_MONY2: TBCDField;
      CDSet1ETC_MONY3: TBCDField;
      CDSet1ETC_MONY4: TBCDField;
      CDSet1ETC_MONY5: TBCDField;
      CDSet1ETC_MONY6: TBCDField;
      CDSet1ETC_MONY7: TBCDField;
      CDSet1ETC_MONY8: TBCDField;
      CDSet1ETC_MONY9: TBCDField;
      CDSet1ETC_MONY10: TBCDField;
      CDSet1ADD_MONY1: TBCDField;
      CDSet1ADD_MONY2: TBCDField;
      CDSet1ADD_MONY3: TBCDField;
      CDSet1ADD_MONY4: TBCDField;
      CDSet1ADD_MONY5: TBCDField;
      CDSet1ADD_MONY6: TBCDField;
      CDSet1ADD_MONY7: TBCDField;
      CDSet1ADD_MONY8: TBCDField;
      CDSet1ADD_MONY9: TBCDField;
      CDSet1ADD_MONY10: TBCDField;
      CDSet1FRE_MONY1: TBCDField;
      CDSet1BIL_MONY1: TBCDField;
      CDSet1BIL_MONY2: TBCDField;
      CDSet1TRA_BANK: TStringField;
      CDSet1TRA_AGENT: TStringField;
      CDSet1TRA_ACCNO: TStringField;
      CDSet1FLAG: TStringField;
      CDSetReport: TADOQuery;
      Bevel8: TBevel;
      Label10: TLabel;
      Label42: TLabel;
      Label43: TLabel;
      DBEdit32: TDBEdit;
      DBEdit33: TDBEdit;
      CDSet1SUB_MONY2: TBCDField;
      CDSet1SUB_MONY1: TBCDField;
      procedure bbt_exitClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBEdit3KeyPress(Sender: TObject; var Key: Char);
      procedure Med_FisYrChange(Sender: TObject);
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_NewClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC4700S: TGC4700S;

implementation

uses GCCmnDMT,
   GC4700T1,
   GC4700T2,
   GCCommon,
   mUtils,
   GC4600T,
   GC1000T;

{$R *.dfm}

procedure TGC4700S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC4700S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet18.Close;
      CDSet18.Open;
   end;
end;

procedure TGC4700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC4700S := nil;
end;

procedure TGC4700S.DBEdit3KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SelectNext(TWinControl(Sender), True, True)
end;

procedure TGC4700S.Med_FisYrChange(Sender: TObject);
begin
   CDSet1.Close;
end;

procedure TGC4700S.bbt_selectClick(Sender: TObject);
begin
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT *, '' '' FLAG FROM GCTAXAMT '
         + ' WHERE FIS_YR = ''' + Med_FisYr.Text + ''' AND QUARTER = ''' + Med_Quarter.Text + '''';
      Open;
      if RecordCount = 0 then
         Append;
      DBEdit33.SetFocus;
   end;
end;

procedure TGC4700S.bbt_NewClick(Sender: TObject);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      if MessageDlg('수정자료를 저장하시겠습니까', mtConfirmation, [mbYes] + [mbNO], 0) = mrYes then
         bbt_saveClick(Sender);
   end;

   Med_Fisyr.SetFocus;
   CDSet1.Close;
end;

procedure TGC4700S.bbt_DeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCTAXAMT  '
            + '  where FIS_YR  = ''' + CDSet1.FieldByName('FIS_YR').AsString + ''''
            + '    and QUARTER = ''' + CDSet1.FieldByName('QUARTER').AsString + '''';
         wQuery.ExecSQL;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;
   end;

   CDSet1.Delete;
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC4700S.bbt_saveClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if not CDSet1.Active then
      Exit;

   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   try
      with CDSet1 do
      begin
         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         wQuery.SQL.Clear;

         if FieldByName('FLAG').AsString = 'I' then
         begin
            wQuery.SQL.Text := ' insert into GCTAXAMT '
               + ' (    FIS_YR          '
               + '    , QUARTER         '
               + '    , STD_MONY1       '
               + '    , STD_MONY2       '
               + '    , STD_MONY3       '
               + '    , STD_MONY4       '
               + '    , STD_MONY5       '
               + '    , ETC_MONY1       '
               + '    , ETC_MONY2       '
               + '    , ETC_MONY3       '
               + '    , ETC_MONY4       '
               + '    , ETC_MONY5       '
               + '    , ETC_MONY6       '
               + '    , ETC_MONY7       '
               + '    , ETC_MONY8       '
               + '    , ETC_MONY9       '
               + '    , ETC_MONY10      '
               + '    , ADD_MONY1       '
               + '    , ADD_MONY2       '
               + '    , ADD_MONY3       '
               + '    , ADD_MONY4       '
               + '    , ADD_MONY5       '
               + '    , ADD_MONY6       '
               + '    , ADD_MONY7       '
               + '    , ADD_MONY8       '
               + '    , ADD_MONY9       '
               + '    , ADD_MONY10      '
               + '    , FRE_MONY1       '
               + '    , BIL_MONY1       '
               + '    , BIL_MONY2       '
               // 공제대상매입금액/세액추가 (2005-01-13)
            + '    , SUB_MONY1       '
               + '    , SUB_MONY2       '
               + '    , TRA_BANK        '
               + '    , TRA_AGENT       '
               + '    , TRA_ACCNO       '
               + '  )                   '
               + ' VALUES               '
               + '  (   rtrim(''' + FieldByName('FIS_YR').AsString + ''') '
               + '    , rtrim(''' + FieldByName('QUARTER').AsString + ''') '
               + '    , ' + IntToStr(StrToIntDef(FieldByName('STD_MONY1').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('STD_MONY2').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('STD_MONY3').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('STD_MONY4').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('STD_MONY5').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY1').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY2').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY3').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY4').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY5').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY6').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY7').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY8').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY9').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY10').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY1').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY2').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY3').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY4').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY5').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY6').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY7').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY8').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY9').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY10').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('FRE_MONY1').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('BIL_MONY1').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('BIL_MONY2').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('SUB_MONY1').AsString, 0))
               + '    , ' + IntToStr(StrToIntDef(FieldByName('SUB_MONY2').AsString, 0))
               + '    , rtrim(''' + FieldByName('TRA_BANK').AsString + ''') '
               + '    , rtrim(''' + FieldByName('TRA_AGENT').AsString + ''') '
               + '    , rtrim(''' + FieldByName('TRA_ACCNO').AsString + ''') '
               + ' ) ';
            wQuery.ExecSQL;
         end
         else
            if FieldByName('FLAG').AsString = 'U' then
         begin
            wQuery.SQL.Text := ' update GCTAXAMT  '
               + '    set STD_MONY1	 = ' + IntToStr(StrToIntDef(FieldByName('STD_MONY1').AsString, 0))
               + '      , STD_MONY2	 = ' + IntToStr(StrToIntDef(FieldByName('STD_MONY2').AsString, 0))
               + '      , STD_MONY3	 = ' + IntToStr(StrToIntDef(FieldByName('STD_MONY3').AsString, 0))
               + '      , STD_MONY4	 = ' + IntToStr(StrToIntDef(FieldByName('STD_MONY4').AsString, 0))
               + '      , STD_MONY5	 = ' + IntToStr(StrToIntDef(FieldByName('STD_MONY5').AsString, 0))
               + '      , ETC_MONY1	 = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY1').AsString, 0))
               + '      , ETC_MONY2	 = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY2').AsString, 0))
               + '      , ETC_MONY3  = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY3').AsString, 0))
               + '      , ETC_MONY4  = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY4').AsString, 0))
               + '      , ETC_MONY5  = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY5').AsString, 0))
               + '      , ETC_MONY6  = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY6').AsString, 0))
               + '      , ETC_MONY7  = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY7').AsString, 0))
               + '      , ETC_MONY8  = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY8').AsString, 0))
               + '      , ETC_MONY9  = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY9').AsString, 0))
               + '      , ETC_MONY10 = ' + IntToStr(StrToIntDef(FieldByName('ETC_MONY10').AsString, 0))
               + '      , ADD_MONY1  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY1').AsString, 0))
               + '      , ADD_MONY2  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY2').AsString, 0))
               + '      , ADD_MONY3  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY3').AsString, 0))
               + '      , ADD_MONY4  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY4').AsString, 0))
               + '      , ADD_MONY5  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY5').AsString, 0))
               + '      , ADD_MONY6  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY6').AsString, 0))
               + '      , ADD_MONY7  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY7').AsString, 0))
               + '      , ADD_MONY8  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY8').AsString, 0))
               + '      , ADD_MONY9  = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY9').AsString, 0))
               + '      , ADD_MONY10 = ' + IntToStr(StrToIntDef(FieldByName('ADD_MONY10').AsString, 0))
               + '      , FRE_MONY1  = ' + IntToStr(StrToIntDef(FieldByName('FRE_MONY1').AsString, 0))
               + '      , BIL_MONY1  = ' + IntToStr(StrToIntDef(FieldByName('BIL_MONY1').AsString, 0))
               + '      , BIL_MONY2  = ' + IntToStr(StrToIntDef(FieldByName('BIL_MONY2').AsString, 0))
               // 공제대상매입금액/세액추가 (2005-01-13)
            + '      , SUB_MONY1  = ' + IntToStr(StrToIntDef(FieldByName('SUB_MONY1').AsString, 0))
               + '      , SUB_MONY2  = ' + IntToStr(StrToIntDef(FieldByName('SUB_MONY2').AsString, 0))
               + '      , TRA_BANK   = rtrim(''' + FieldByName('TRA_BANK').AsString + ''' ) '
               + '      , TRA_AGENT  = rtrim(''' + FieldByName('TRA_AGENT').AsString + ''' ) '
               + '      , TRA_ACCNO  = rtrim(''' + FieldByName('TRA_ACCNO').AsString + ''' ) '
               + '  where FIS_YR	   = ''' + FieldByName('FIS_YR').AsString + ''' '
               + '    and QUARTER    = ''' + FieldByName('QUARTER').AsString + ''' ';
            wQuery.ExecSQL;
         end;
      end;

   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   bbt_selectClick(Sender);
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC4700S.bbt_printClick(Sender: TObject);
var
   yy, mm, dd: Word;
   sStartDate: string;
   sEndDate: string;
begin

   if not CDSet1.Active then
      Exit;

   if not Assigned(GC4700S1) then
      GC4700S1 := TGC4700S1.Create(self);

   if not Assigned(GC4700S2) then
      GC4700S2 := TGC4700S2.Create(self);
   try
      ShowWait(001);                              //자료를 조회하고 있습니다.
      Application.ProcessMessages;

      //      Application.CreateForm(TGC4700S1, GC4700S1);
      //      Application.CreateForm(TGC4700S2, GC4700S2);

      GC4700S1.CDSet1.Clone(CDSet1);
      GC4700S2.CDSet1.Clone(CDSet1);

      // 매출,매입의 금액은 자동으로 가져온다.
      with CDSetReport do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select a.SUP_MONY          SUP_MONY_1,                           ' + #13
            + '        a.TAX               TAX_1,                                ' + #13
            + '        b.SUP_MONY          SUP_MONY_2,                           ' + #13
            + '        b.TAX               TAX_2,                                ' + #13
            + '        c.SUP_MONY          SUP_MONY_3,                           ' + #13
            + '        c.TAX               TAX_3,                                ' + #13
            + '        d.SUP_MONY          SUP_MONY_4,                           ' + #13
            + '        d.TAX               TAX_4,                                ' + #13
            + '        e.SUP_MONY          SUP_MONY_5,                           ' + #13
            + '        e.TAX               TAX_5                                 ' + #13
            + '  from                                                            ' + #13
            // 매출 정상 금액 + #13
         + '      (                                                           ' + #13
            + '        SELECT ISNULL(SUM(SUP_MONY),0)             SUP_MONY,      ' + #13
            + '               ISNULL(SUM(TAX),0)                  TAX            ' + #13
            + '          FROM GCTAXBLT                                           ' + #13
            + '         where FIS_YR  = ''' + Med_FisYr.Text + '''            ' + #13
            + '           and QUARTER = ''' + Med_Quarter.Text + '''            ' + #13
            + '           and BUY_YN  = ''1''                                    ' + #13
            + '           and MTR_CLS_CD = ''1''                                 ' + #13
            + '      ) a,                                                        ' + #13
            // 매출 영세 금액 + #13
         + '      (                                                           ' + #13
            + '        SELECT ISNULL(SUM(SUP_MONY),0)             SUP_MONY,      ' + #13
            + '               ISNULL(SUM(TAX),0)                  TAX            ' + #13
            + '          FROM GCTAXBLT                                           ' + #13
            + '         where FIS_YR  = ''' + Med_FisYr.Text + '''            ' + #13
            + '           and QUARTER = ''' + Med_Quarter.Text + '''            ' + #13
            + '           and BUY_YN  = ''1''                                    ' + #13
            + '           and MTR_CLS_CD = ''3''                                 ' + #13
            + '      ) b,                                                        ' + #13
            // 매출 확정신고 금액 + #13
         + '      (                                                           ' + #13
            + '        SELECT ISNULL(SUM(SUP_MONY),0)             SUP_MONY,      ' + #13
            + '               ISNULL(SUM(TAX),0)                  TAX            ' + #13
            + '          FROM GCTAXBLT                                           ' + #13
            + '         where FIS_YR  = ''' + Med_FisYr.Text + '''            ' + #13
            + '           and QUARTER = ''' + Med_Quarter.Text + '''            ' + #13
            + '           and BUY_YN  = ''1''                                    ' + #13
            + '           and MTR_CLS_CD = ''7''                                 ' + #13
            + '      ) c,                                                        ' + #13
            // 매입 정상금액 + #13
         + '      (                                                           ' + #13
            + '        SELECT ISNULL(SUM(SUP_MONY),0)             SUP_MONY,      ' + #13
            + '               ISNULL(SUM(TAX),0)                  TAX            ' + #13
            + '          FROM GCTAXBLT                                           ' + #13
            + '         where FIS_YR  = ''' + Med_FisYr.Text + '''            ' + #13
            + '           and QUARTER = ''' + Med_Quarter.Text + '''            ' + #13
            + '           and BUY_YN  = ''2''                                    ' + #13
            + '           and MTR_CLS_CD = ''1''                                 ' + #13
            + '      ) d,                                                        ' + #13
            // 매입 불공제,확정신고,영세 금액 + #13
         + '      (                                                           ' + #13
            + '        SELECT ISNULL(SUM(SUP_MONY),0)             SUP_MONY,      ' + #13
            + '               ISNULL(SUM(TAX),0)                  TAX            ' + #13
            + '          FROM GCTAXBLT                                           ' + #13
            + '         where FIS_YR  = ''' + Med_FisYr.Text + '''            ' + #13
            + '           and QUARTER = ''' + Med_Quarter.Text + '''            ' + #13
            + '           and BUY_YN  = ''2''                                    ' + #13
            + '           and MTR_CLS_CD IN (''3'',''4'',''7'')                  ' + #13
            + '      ) e                                                         ' + #13;

         SQLWriter(CDSetReport);
         Open;
      end;

      // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
      sStartDate := Copy(BeginOfQuarter(StrToInt(Med_FisYr.Text), StrToInt(Med_Quarter.Text)), 3, 6);
      sEndDate := Copy(EndOfQuarter(StrToInt(Med_FisYr.Text), StrToInt(Med_Quarter.Text)), 3, 6);

      with GC4700S1 do
      begin
         Qrl_Yr1.Caption := Copy(Med_FisYr.Text, 1, 1);
         Qrl_Yr2.Caption := Copy(Med_FisYr.Text, 2, 1);
         Qrl_Yr3.Caption := Copy(Med_FisYr.Text, 3, 1);
         Qrl_Yr4.Caption := Copy(Med_FisYr.Text, 4, 1);

         if StrToInt(Med_Quarter.Text) in [1, 3] then
         begin
            Qrl_Mark1.Left := 248;
            Qrl_Mark2.Left := 292;
         end
         else
         begin
            Qrl_Mark1.Left := 292;
            Qrl_Mark2.Left := 248;
         end;

         // 분기 ( 1월~6월 : 1기 7월~12월 : 2기 )
         if StrToInt(Med_Quarter.Text) < 3 then
            Qrl_Quarter.Caption := '1'
         else
            Qrl_Quarter.Caption := '2';

         Qrl_Date.Caption := '(' +
            IntToStr(StrToInt(Copy(sStartDate, 3, 2))) + '월1일~' +
            IntToStr(StrToInt(Copy(sEndDate, 3, 2))) + '월' +
            IntToStr(StrToInt(Copy(sEndDate, 5, 2))) + '일' +
            ')';

         Qrl_1_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_1').AsFloat);
         Qrl_1_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_1').AsFloat);
         Qrl_3_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_2').AsFloat);
         Qrl_5_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_3').AsFloat);
         Qrl_5_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_3').AsFloat);
         Qrl_8_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_4').AsFloat +
            CDSetReport.FieldByName('SUP_MONY_5').AsFloat);
         Qrl_8_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_4').AsFloat +
            CDSetReport.FieldByName('TAX_5').AsFloat);
         // 공제받지못할매입금액 = 불공제금액 - 공제대상매입금액
         Qrl_12_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_5').AsFloat -
            CDSet1.FieldByName('SUB_MONY1').AsFloat);
         // 공제받지못할매입세액 = 불공제세액 - 공제대상매입세액
         Qrl_12_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_5').AsFloat -
            CDSet1.FieldByName('SUB_MONY2').AsFloat);
         // 합계
         Qrl_7_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_1').AsFloat +
            CDSet1.FieldByName('STD_MONY1').AsFloat +
            CDSetReport.FieldByName('SUP_MONY_2').AsFloat +
            CDSetReport.FieldByName('SUP_MONY_3').AsFloat);

         Qrl_7_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_1').AsFloat +
            CDSet1.FieldByName('STD_MONY2').AsFloat +
            CDSetReport.FieldByName('TAX_3').AsFloat);

         // 합계
         Qrl_11_1.Caption := FormatFloat('#,##0', To_Number(Qrl_8_1.Caption) +
            CDSet1.FieldByName('ETC_MONY1').AsFloat +
            CDSet1.FieldByName('ETC_MONY3').AsFloat +
            CDSet1.FieldByName('ETC_MONY5').AsFloat);
         Qrl_11_2.Caption := FormatFloat('#,##0', To_Number(Qrl_8_2.Caption) +
            CDSet1.FieldByName('ETC_MONY2').AsFloat +
            CDSet1.FieldByName('ETC_MONY4').AsFloat +
            CDSet1.FieldByName('ETC_MONY6').AsFloat +
            CDSet1.FieldByName('ETC_MONY7').AsFloat +
            CDSet1.FieldByName('ETC_MONY8').AsFloat);

         // 합계
         Qrl_13_1.Caption := FormatFloat('#,##0', To_Number(Qrl_11_1.Caption) - To_Number(Qrl_12_1.Caption));
         Qrl_13_2.Caption := FormatFloat('#,##0', To_Number(Qrl_11_2.Caption) - To_Number(Qrl_12_2.Caption));

         // 납부(환급)세액
         Qrl_Tot.Caption := FormatFloat('#,##0', To_Number(Qrl_7_2.Caption) - To_Number(Qrl_13_2.Caption));
         // 차가감납부할세액
         Qrl_Tot1.Caption := FormatFloat('#,##0', To_Number(Qrl_Tot.Caption) -
            (CDSet1.FieldByName('ETC_MONY9').AsFloat + CDSet1.FieldByName('ETC_MONY10').AsFloat) -
            CDSet1.FieldByName('STD_MONY3').AsFloat -
            (CDSet1.FieldByName('ADD_MONY2').AsFloat +
            CDSet1.FieldByName('ADD_MONY4').AsFloat +
            CDSet1.FieldByName('ADD_MONY6').AsFloat +
            CDSet1.FieldByName('ADD_MONY8').AsFloat +
            CDSet1.FieldByName('ADD_MONY10').AsFloat));

      end;

      with GC4700S2 do
      begin
         Qrl_26_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_3').AsFloat);
         Qrl_26_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_3').AsFloat);
         Qrl_30_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_3').AsFloat);
         Qrl_30_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_3').AsFloat);

         Qrl_37_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_5').AsFloat - CDSet1.FieldByName('SUB_MONY1').AsFloat);
         Qrl_37_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_5').AsFloat - CDSet1.FieldByName('SUB_MONY2').AsFloat);

         Qrl_40_1.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('SUP_MONY_5').AsFloat - CDSet1.FieldByName('SUB_MONY1').AsFloat);
         Qrl_40_2.Caption := FormatFloat('#,##0', CDSetReport.FieldByName('TAX_5').AsFloat - CDSet1.FieldByName('SUB_MONY2').AsFloat);
      end;

      HideWait;

      GC1000S.QRCompositeReport1.Reports.Clear;
      GC1000S.QRCompositeReport1.Reports.Add(GC4700S1.QuickRep1);
      GC1000S.QRCompositeReport1.Reports.Add(GC4700S2.QuickRep1);
      GC1000S.QRCompositeReport1.Preview;

   finally
      GC4700S1.Free;
      GC4700S2.Free;
      GC4700S1 := nil;
      GC4700S2 := nil;

      Application.ProcessMessages;
   end;
end;

procedure TGC4700S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
   CDSet1.FieldByName('FIS_YR').AsString := Med_FisYr.Text;
   CDSet1.FieldByName('QUARTER').AsString := Med_Quarter.Text;
end;

procedure TGC4700S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC4700S.FormShow(Sender: TObject);
begin
   Med_FisYr.Text := GC4600S.Med_FisYr.Text;
   Med_Quarter.Text := GC4600S.Med_Quarter.Text;

   bbt_select.Click;
end;

end.
