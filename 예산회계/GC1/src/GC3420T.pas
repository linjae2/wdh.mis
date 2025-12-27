unit GC3420T;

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
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   Db,
   DBClient,
   Mask,
   DBCtrls,
   ADODB;

type
   TGC3420S = class(TForm)
      Panel2: TPanel;
      Panel3: TPanel;
      DS1: TDataSource;
      BitBtnDel: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      Panel1: TPanel;
      Label16: TLabel;
      Label5: TLabel;
      Label2: TLabel;
      BitBtnSel: TBitBtn;
      DBGrid1: TDBGrid;
      Panel4: TPanel;
      Panel8: TPanel;
      Panel6: TPanel;
      Panel7: TPanel;
      Panel9: TPanel;
      Panel24: TPanel;
      Panel25: TPanel;
      DBC_MgtNo: TComboBox;
      pnl_LeaseCls: TPanel;
      pnl_BnkCd: TPanel;
      btnPrint: TBitBtn;
      Panel16: TPanel;
      Panel22: TPanel;
      pnl_F_Sum: TPanel;
      pnl_FI_Sum: TPanel;
      pnl_Sum: TPanel;
      pnl_I_Sum: TPanel;
      Panel14: TPanel;
      Panel5: TPanel;
      Panel10: TPanel;
      Panel11: TPanel;
      Panel12: TPanel;
      CDSet1: TADOQuery;
      CDSet1LEASE_MGTNO: TStringField;
      CDSet1PY_DTE: TStringField;
      CDSet1IJA_RAT: TBCDField;
      CDSet1CUR_CD: TStringField;
      CDSet1PRINCP: TBCDField;
      CDSet1F_PRINCP: TBCDField;
      CDSet1RPY_PRINCP: TBCDField;
      CDSet1RPY_F_PRINCP: TBCDField;
      CDSet1RPY_IJA: TBCDField;
      CDSet1RPY_F_IJA: TBCDField;
      CDSet1IJA: TBCDField;
      CDSet1F_IJA: TBCDField;
      CDSet1REMAINDER: TBCDField;
      CDSet1REG_USR: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1CaPY_DTE: TStringField;
      CDSet1CaRPY_CNT: TStringField;
      CDSetLea: TADOQuery;
      CDMgtNo: TADOQuery;
      CDMgtNoLEASE_MGTNO: TStringField;
      CDMgtNoLEASE_CLS_CD: TStringField;
      CDMgtNoBNK_CD: TStringField;
      CDMgtNoACCNO: TStringField;
      CDMgtNoMGTNO: TStringField;
      CDMgtNoLEDGER_NO: TStringField;
      CDMgtNoLEASE_NM: TStringField;
      CDMgtNoCUR_CD: TStringField;
      CDMgtNoBOR_GBN: TStringField;
      CDMgtNoHOSPI: TStringField;
      CDMgtNoSDTE: TStringField;
      CDMgtNoEDTE: TStringField;
      CDMgtNoEXC_RAT: TBCDField;
      CDMgtNoIJA_RAT: TBCDField;
      CDMgtNoPRINCP: TBCDField;
      CDMgtNoF_PRINCP: TBCDField;
      CDMgtNoIJA: TBCDField;
      CDMgtNoF_IJA: TBCDField;
      CDMgtNoRPY_PRD_CD: TStringField;
      CDMgtNoRES_TERM: TIntegerField;
      CDMgtNoRPY_TERM: TIntegerField;
      CDSet1FLAG: TStringField;
      CDMgtNoLuBNK_CD: TStringField;
      CDMgtNoLuLEASE_CLS_CD: TStringField;
      CDMgtNoFRPY_DTE: TStringField;
      CDMgtNoLuCUR_CD: TStringField;
      CDSet1RPY_CNT: TBCDField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure DBC_MgtNoChange(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure btnPrintClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure DBGrid1ColEnter(Sender: TObject);
   private
      fFRPY_SUM, fFRPY_ISUM, fF_SUM, fFI_SUM: Extended;
      fFRPY_PRINCP, fFRPY_IJA, fF_PRINCP, fF_IJA: Extended;
      fRPY_SUM, fRPY_ISUM, f_SUM, fI_SUM: Extended;
      fRPY_PRINCP, fRPY_IJA, f_PRINCP, f_IJA: Extended;
      procedure InsertRpyCnt(sRpyCd: Integer; sSDTE: string);
      procedure LoadMgtNo;                        // 리스관리번호 조회
      procedure CalcF_RPY;                        // 외화 미상환금액
      procedure CalcF_RPYIja;                     // 외화이자 미상환금액
      procedure CalcRPY;                          // 원화 미상환금액
      procedure CalcRPYIja;                       // 원화 미상환이자
      procedure GetSumMony;                       // 합계금액
   public
      { Public declarations }
   end;

var
   GC3420S: TGC3420S;

implementation

uses GCCMNDMT,
   GCCommon,
   GC3420T1,
   mUtils;

{$R *.DFM}

// 리스관리번호와 리스건명을 로드한다.

procedure TGC3420S.LoadMgtNo;
begin
   // 입력, 수정을 하기 위하여 쿼리를 오픈한다.
   try
      Screen.Cursor := crHourGlass;

      DBC_MgtNo.Items.Clear;

      with CDMgtNo do
      begin
         DisableControls;
         Close;
         Open;
         while not eof do
         begin
            DBC_MgtNo.Items.Add(FieldByName('LEASE_MGTNO').AsString);
            Next;
         end;
      end;

   finally
      CDMgtNo.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

// 종료

procedure TGC3420S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 저장

procedure TGC3420S.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   try
      with CDSet1 do
      begin
         DisableControls;
         First;
         {
          while not eof do begin
            if (FieldByName(DBGrid1.Columns[3].FieldName).AsFloat = 0) or
               (FieldByName(DBGrid1.Columns[5].FieldName).AsFloat = 0) or
               (FieldByName(DBGrid1.Columns[7].FieldName).AsFloat = 0) or
               (FieldByName(DBGrid1.Columns[9].FieldName).AsFloat = 0) then begin
              MessageDlgTimer('모든 회차의 자료를 입력하십시오..');
              EnableControls;
              Exit;
            end;

            Next;
          end;
         }
         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         First;
         while not EOF do
         begin
            wQuery.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into GCLERPLT '
                  + '  (  LEASE_MGTNO      '
                  + '  ,  RPY_CNT          '
                  + '  ,  PY_DTE           '
                  + '  ,  IJA_RAT          '
                  + '  ,  CUR_CD           '
                  + '  ,  PRINCP           '
                  + '  ,  F_PRINCP         '
                  + '  ,  RPY_PRINCP       '
                  + '  ,  RPY_F_PRINCP     '
                  + '  ,  IJA              '
                  + '  ,  F_IJA            '
                  + '  ,  RPY_IJA          '
                  + '  ,  RPY_F_IJA        '
                  + '  ,  REMAINDER        '
                  + '  ,  REG_USR          '
                  + '  ,  REGDTE     )     '
                  + ' VALUES               '
                  + '  (  rtrim(''' + FieldByName('LEASE_MGTNO').AsString + ''') '
                  + '   , ' + FieldByName('RPY_CNT').AsString
                  + '   , rtrim(''' + FieldByName('PY_DTE').AsString + ''') '
                  + '   , ' + FieldByName('IJA_RAT').AsString
                  + '   , rtrim(''' + FieldByName('CUR_CD').AsString + ''') '
                  + '   , ' + FieldByName('PRINCP').AsString
                  + '   , ' + FieldByName('F_PRINCP').AsString
                  + '   , ' + FieldByName('RPY_PRINCP').AsString
                  + '   , ' + FieldByName('RPY_F_PRINCP').AsString
                  + '   , ' + FieldByName('IJA').AsString
                  + '   , ' + FieldByName('F_IJA').AsString
                  + '   , ' + FieldByName('RPY_IJA').AsString
                  + '   , ' + FieldByName('RPY_F_IJA').AsString
                  + '   , ' + FieldByName('REMAINDER').AsString
                  + '   , rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '   ,       ''' + gSysDate + '''                           ) ';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCLERPLT  '
                  + '    set PY_DTE	      = rtrim(''' + FieldByName('PY_DTE').AsString + ''') '
                  + '      , REG_USR       = rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '      , CUR_CD        = rtrim(''' + FieldByName('CUR_CD').AsString + ''') '
                  + '      , REGDTE		    =       ''' + gSysDate + ''' '
                  + '      , IJA_RAT	      = ' + FieldByName('IJA_RAT').AsString
                  + '      , PRINCP	      = ' + FieldByName('PRINCP').AsString
                  + '      , F_PRINCP	    = ' + FieldByName('F_PRINCP').AsString
                  + '      , RPY_PRINCP	  = ' + FieldByName('RPY_PRINCP').AsString
                  + '      , RPY_F_PRINCP	= ' + FieldByName('RPY_F_PRINCP').AsString
                  + '      , IJA	          = ' + FieldByName('IJA').AsString
                  + '      , F_IJA	        = ' + FieldByName('F_IJA').AsString
                  + '      , RPY_IJA	      = ' + FieldByName('RPY_IJA').AsString
                  + '      , RPY_F_IJA	    = ' + FieldByName('RPY_F_IJA').AsString
                  + '  where LEASE_MGTNO	  = rtrim(''' + FieldByName('LEASE_MGTNO').AsString + ''') '
                  + '    and RPY_CNT	      = ' + FieldByName('RPY_CNT').AsString;
               wQuery.ExecSQL;
            end;

            Next;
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

   CDSet1.EnableControls;
   CDSet1.First;
   MessageDlgTimer('저장이 완료되었습니다.');
end;

// 추가

procedure TGC3420S.BitBtnNewClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Append;
end;

// 삭제

procedure TGC3420S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('[ ' + CDSet1.FieldByName('LEASE_MGTNO').AsString + ' ] 의 ' +
      FloatToStr(CDSet1.FieldByName('RPY_CNT').AsFloat) + '회차 자료를 삭제하시겠습니까 ?',
      mtInformation, [mbOK, mbCancel], 0) = mrCancel then
      Exit;
   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      CDSet1.Edit;
      CDSet1.FieldByName(DBGrid1.Columns[2].FieldName).AsFloat := 0;
      CDSet1.FieldByName(DBGrid1.Columns[3].FieldName).AsFloat := 0;
      CDSet1.FieldByName(DBGrid1.Columns[4].FieldName).AsFloat := 0;
      CDSet1.FieldByName(DBGrid1.Columns[5].FieldName).AsFloat := 0;
      CDSet1.FieldByName(DBGrid1.Columns[6].FieldName).AsFloat := 0;
      CDSet1.FieldByName(DBGrid1.Columns[7].FieldName).AsFloat := 0;
      CDSet1.FieldByName(DBGrid1.Columns[8].FieldName).AsFloat := 0;
      CDSet1.FieldByName(DBGrid1.Columns[9].FieldName).AsFloat := 0;
      CDSet1.Post;

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' update GCLERPLT  '
            + '    set PRINCP	      = ' + CDSet1.FieldByName('PRINCP').AsString
            + '      , F_PRINCP	    = ' + CDSet1.FieldByName('F_PRINCP').AsString
            + '      , RPY_PRINCP	  = ' + CDSet1.FieldByName('RPY_PRINCP').AsString
            + '      , RPY_F_PRINCP	= ' + CDSet1.FieldByName('RPY_F_PRINCP').AsString
            + '      , F_IJA	        = ' + CDSet1.FieldByName('F_IJA').AsString
            + '      , RPY_IJA	      = ' + CDSet1.FieldByName('RPY_IJA').AsString
            + '      , RPY_F_IJA	    = ' + CDSet1.FieldByName('RPY_F_IJA').AsString
            + '  where LEASE_MGTNO	  = rtrim(''' + CDSet1.FieldByName('LEASE_MGTNO').AsString + ''') '
            + '    and RPY_CNT	      = ' + CDSet1.FieldByName('RPY_CNT').AsString;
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

   GetSumMony;
   MessageDlgTimer('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 조회

procedure TGC3420S.BitBtnSelClick(Sender: TObject);
var
   wDisplay: string;
begin
   Pnl_F_SUM.Caption := '0';
   Pnl_FI_SUM.Caption := '0.0';
   Pnl_SUM.Caption := '0';
   Pnl_I_SUM.Caption := '0.0';

   if DBC_MgtNo.Text = '' then
   begin
      MessageDlgTimer('리스관리번호를 입력하십시오.', mtInformation, [mbOK], 0);
      DBC_MgtNo.SetFocus;
      Exit;
   end;

   if (Pnl_LeaseCls.Caption = '') and (Pnl_BnkCd.Caption = '') then
   begin
      MessageDlg('등록되어 있지 않은 리스관리번호입니다.', mtInformation, [mbOK], 0);
      DBC_MgtNo.SetFocus;
      DBC_MgtNo.SelectAll;
      Exit;
   end;

   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select LEASE_MGTNO	,                             '
            + '        RPY_CNT	,	                                '
            + '        PY_DTE	,	                                  '
            + '        ISNULL(IJA_RAT, 0) 	      IJA_RAT,        '
            + '        CUR_CD	,	                                  '
            + '        ISNULL(PRINCP, 0)  	      PRINCP, 	      '
            + '        ISNULL(F_PRINCP, 0)	      F_PRINCP,	      '
            + '        ISNULL(RPY_PRINCP, 0)	    RPY_PRINCP,     '
            + '        ISNULL(RPY_F_PRINCP, 0)	  RPY_F_PRINCP,   '
            + '        ISNULL(RPY_IJA, 0)	        RPY_IJA,        '
            + '        ISNULL(RPY_F_IJA, 0)	      RPY_F_IJA,      '
            + '        ISNULL(IJA, 0)		          IJA,            '
            + '        ISNULL(F_IJA, 0)		        F_IJA,          '
            + '        ISNULL(REMAINDER, 0)	      REMAINDER,      '
            + '        REG_USR,                                   '
            + '        REGDTE,	                                  '
            + '        '' ''                      FLAG            '
            + '   from GCLERPLT                                   '
            + '  where LEASE_MGTNO =''' + DBC_MgtNo.Text + '''        '
            + '  order by RPY_CNT, PY_DTE                         ';
         Open;

         // 리스관리번호가 존재하지 않을 경우.
         if RecordCount < 1 then
         begin
            // 리스상환계획의 납입회차, 납입일자를 Default로 등록한다.
            InsertRpyCnt(StrToIntDef(CDMgtNo.FieldByName('RPY_PRD_CD').AsString, 0),
               CDMgtNo.FieldByName('FRPY_DTE').AsString); // 최초상환일자로 변경
         end;

         First;

         if FieldByName('RPY_F_PRINCP').AsFloat = 0 then
         begin
            Edit;
            FieldByName('RPY_F_PRINCP').AsFloat := CDMgtNo.FieldByName('F_PRINCP').AsFloat;
            FieldByName('RPY_F_IJA').AsFloat := CDMgtNo.FieldByName('F_IJA').AsFloat;
            FieldByName('RPY_PRINCP').AsFloat := CDMgtNo.FieldByName('PRINCP').AsFloat;
            FieldByName('RPY_IJA').AsFloat := CDMgtNo.FieldByName('IJA').AsFloat;
            Post;
         end;
      end;

      // 외화일경우 화폐코드를 넣어준다.
      if CDMgtNo.FieldByName('LuCUR_CD').AsString = '' then
         wDisplay := '\#,##0'
      else
         wDisplay := CDMgtNo.FieldByName('LuCUR_CD').AsString + '#,##0';
      CDSet1RPY_F_PRINCP.DisplayFormat := wDisplay;
      CDSet1F_PRINCP.DisplayFormat := wDisplay;
      CDSet1RPY_F_IJA.DisplayFormat := wDisplay;
      CDSet1F_IJA.DisplayFormat := wDisplay;

   finally
      CDSet1.EnableControls;
      // 합계금액
      GetSumMony;
      HideWait;
      DBGrid1.SelectedIndex := 3;
      DBGrid1.SetFocus;
   end;
end;

// 20회 납입회차, 납입일자를 구한다.

procedure TGC3420S.InsertRpyCnt(sRpyCd: Integer; sSDTE: string);
var
   yyyy, mm, dd, dd1: Word;
   i: integer;
   wDTE, wSDTE, wEDTE: TDateTime;
   wLastDate: string;
begin
   try
      DecodeDate(StrToDate2(sSDTE), yyyy, mm, dd1);
      // 말일자인 경우 에러처리하기위함.
      try
         wSDTE := EncodeDate(yyyy, mm, dd1);
      except
         wLastDate := GetLastDate(EncodeDate(yyyy, mm, 1));
         wSDTE := StrToDate(Copy(wLastDate, 1, 4) + '-' + Copy(wLastDate, 5, 2) + '-' + Copy(wLastDate, 7, 2));
      end;

      // 말일자인 경우 에러처리하기위함.
      wEDTE := GetLastRpyDate(CDMgtNo.FieldByName('RPY_TERM').AsInteger,
         CDMgtNo.FieldByName('FRPY_DTE').AsString);

      i := 1;
      wDTE := wSDTE;
      DecodeDate(wDTE, yyyy, mm, dd1);

      // 최초상환일자부터 시작한다. (2004-07-20)
      CDSet1.Append;
      CDSet1.FieldByName('RPY_CNT').AsFloat := i;
      CDSet1.FieldByName('PY_DTE').AsString := DateToStr2(wDTE);
      CDSet1.Post;

      // 상환기간만큼 회차를 입력한다.
      while wDTE <= wEDTE do
      begin
         Inc(i);

         // 납입주기에 따른 회차 계산
         case sRpyCd of
            1:
               begin                              // 년별
                  yyyy := yyyy + 1;
               end;
            2:
               begin                              // 반기별
                  mm := mm + 6;
                  if mm > 12 then
                  begin
                     yyyy := yyyy + 1;
                     mm := mm - 12;
                  end;
               end;
            3:
               begin                              // 분기별
                  mm := mm + 3;
                  if mm > 12 then
                  begin
                     yyyy := yyyy + 1;
                     mm := mm - 12;
                  end;
               end;
            4:
               begin                              // 월별
                  mm := mm + 1;
                  if mm > 12 then
                  begin
                     yyyy := yyyy + 1;
                     mm := 1;
                  end;
               end;
         end;

         // 말일자인 경우 에러처리하기위함.
         try
            wDTE := EncodeDate(yyyy, mm, dd1);
         except
            wLastDate := GetLastDate(EncodeDate(yyyy, mm, 1));
            wDTE := StrToDate(Copy(wLastDate, 1, 4) + '-' + Copy(wLastDate, 5, 2) + '-' + Copy(wLastDate, 7, 2));
         end;

         DecodeDate(wDTE, yyyy, mm, dd);

         if wDTE > wEDTE then
            Break;

         CDSet1.Append;
         CDSet1.FieldByName('RPY_CNT').AsFloat := i;
         CDSet1.FieldByName('PY_DTE').AsString := DateToStr2(wDTE);
         CDSet1.Post;
      end;

   finally
   end;
end;

// 저장 전 처리

procedure TGC3420S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   if CDMgtNo.Active then
      CDMgtNo.Active := False;
   Action := caFree;
   GC3420S := nil;
end;

procedure TGC3420S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC3420S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_DELETE) then
      TDBComboBox(Sender).Text := '';
end;

// 화면이 뜰때

procedure TGC3420S.FormShow(Sender: TObject);
begin
   fFRPY_SUM := 0;
   fFRPY_ISUM := 0;
   fF_SUM := 0;
   fFI_SUM := 0;
   fRPY_SUM := 0;
   fRPY_ISUM := 0;
   f_SUM := 0;
   fI_SUM := 0;
   fFRPY_PRINCP := 0;
   fFRPY_IJA := 0;
   fF_PRINCP := 0;
   fF_IJA := 0;
   fRPY_PRINCP := 0;
   fRPY_IJA := 0;
   f_PRINCP := 0;
   f_IJA := 0;

   LoadMgtNo;

   DBC_MgtNo.Text := '';
end;

procedure TGC3420S.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 1 => 제 1회
   CDSet1.FieldByName('CaRPY_CNT').AsString := '제 ' +
      Format('%2s', [FloatToStr(CDSet1.FieldByName('RPY_CNT').AsFloat)]) + ' 회';
   // 19961025 => 1999년 10월 25일
   CDSet1.FieldByName('CaPY_DTE').AsString :=
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 1, 4) + '년 ' +
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 5, 2) + '월 ' +
      Copy(CDSet1.FieldByName('PY_DTE').AsString, 7, 2) + '일';
   GetSumMony;
end;

procedure TGC3420S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
      begin
         if (DBGrid1.SelectedIndex = 3) or (DBGrid1.SelectedIndex = 5) or
            (DBGrid1.SelectedIndex = 7) then
            DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 2
         else
            DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
      end
      else
      begin
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
         if not CDSet1.Eof then
         begin
            CDSet1.Next;
            DBGrid1.SelectedIndex := 3;
            DBGrid1.SetFocus;
         end
         else
            BitBtnSav.SetFocus;
      end;
   end;
end;

// 더이상의 입력은 방지한다.

procedure TGC3420S.DBC_MgtNoChange(Sender: TObject);
begin
   Pnl_F_SUM.Caption := '0';
   Pnl_FI_SUM.Caption := '0.0';
   Pnl_SUM.Caption := '0';
   Pnl_I_SUM.Caption := '0.0';

   if CDSet1.Active then
      CDSet1.Close;
   Pnl_LeaseCls.Caption := '';
   Pnl_BnkCd.Caption := '';
   if (DBC_MgtNo.Text <> '') and (CDMgtNo.Locate('LEASE_MGTNO', DBC_MgtNo.Text, [loCaseInsensitive])) then
   begin
      Pnl_LeaseCls.Caption := CDMgtNo.FieldByName('LuLEASE_CLS_CD').AsString;
      Pnl_BnkCd.Caption := CDMgtNo.FieldByName('LuBNK_CD').AsString;
   end;
   if Length(DBC_MgtNo.Text) >= 8 then
      BitBtnSelClick(Sender);
end;

procedure TGC3420S.CDSet1BeforePost(DataSet: TDataSet);
begin
   CDSet1.FieldByName('LEASE_MGTNO').AsString := DBC_MgtNo.Text;
   CDSet1.FieldByName('CUR_CD').AsString := CDMgtNo.FieldByName('CUR_CD').AsString;
   CDSet1.FieldByName('IJA_RAT').AsFloat := CDMgtNo.FieldByName('IJA_RAT').AsFloat;
   CDSet1.FieldByName('REG_USR').Value := s_USERID;

   // 마직막 회차에서는 상환내역을 체크하지 않는다.
   if CDSet1.RecNo = CDSet1.RecordCount then
      Exit;

   if ((CDSet1.FieldByName('RPY_F_PRINCP').AsFloat = 0) and
      ((CDSet1.FieldByName('F_PRINCP').AsFloat <> 0) or
      (CDSet1.FieldByName('F_IJA').AsFloat <> 0))) or
      ((CDSet1.FieldByName('RPY_PRINCP').AsFloat = 0) and
      ((CDSet1.FieldByName('PRINCP').AsFloat <> 0) or
      (CDSet1.FieldByName('IJA').AsFloat <> 0))) then
   begin
      MessageDlg('전회차 상환내역을 먼저 입력하십시오.', mtInformation, [mbOK], 0);
      CDSet1.Cancel;
      Abort;
      CDSet1.Prior;
      DBGrid1.SelectedIndex := 3;
   end;
end;

// 외화미상환금액을 계산한다.

procedure TGC3420S.CalcF_RPY;
var
   wRPY_PRINCP: Extended;
   wPRINCP: Extended;
begin
   with CDSet1 do
   begin
      // 외화미상환금액
      wRPY_PRINCP := FieldByName('RPY_F_PRINCP').AsFloat;
      wPRINCP := FieldByName('F_PRINCP').AsFloat;
      if CDSet1.State in [dsEdit] then
         Post;

      try
         DisableControls;
         if CDSet1.RecNo = CDSet1.RecordCount then
         begin
            Edit;
            FieldByName('RPY_F_PRINCP').AsFloat := wRPY_PRINCP - wPRINCP;
         end
         else
         begin
            Next;
            Edit;
            FieldByName('RPY_F_PRINCP').AsFloat := wRPY_PRINCP - wPRINCP;
            Post;
            Prior;
         end;

      finally
         EnableControls;
      end;
   end;
end;

// 외화미상환이자를 계산한다.

procedure TGC3420S.CalcF_RPYIja;
var
   wRPY_IJA: Extended;
   wIJA: Extended;
   wRPY_CNT: ShortInt;
begin
   with CDSet1 do
   begin
      // 외화미상환이자
      wRPY_IJA := FieldByName('RPY_F_IJA').AsFloat;
      wIJA := FieldByName('F_IJA').AsFloat;
      if CDSet1.State in [dsEdit] then
         Post;

      try
         DisableControls;
         if CDSet1.RecNo = CDSet1.RecordCount then
         begin
            Edit;
            FieldByName('RPY_F_IJA').AsFloat := wRPY_IJA - wIJA;
         end
         else
         begin
            Next;
            Edit;
            FieldByName('RPY_F_IJA').AsFloat := wRPY_IJA - wIJA;
            Post;
            Prior;
         end;

      finally
         EnableControls;
      end;
   end;
end;

// 원화 미상환금액을 계산한다.

procedure TGC3420S.CalcRPY;
var
   wRPY_PRINCP: Extended;
   wPRINCP: Extended;
   wRPY_CNT: ShortInt;
begin
   with CDSet1 do
   begin
      // 원화미상환금액
      wRPY_PRINCP := FieldByName('RPY_PRINCP').AsFloat;
      wPRINCP := FieldByName('PRINCP').AsFloat;
      if CDSet1.State in [dsEdit] then
         Post;

      try
         DisableControls;
         if CDSet1.RecNo = CDSet1.RecordCount then
         begin
            Edit;
            FieldByName('RPY_PRINCP').AsFloat := wRPY_PRINCP - wPRINCP;
         end
         else
         begin
            Next;
            Edit;
            FieldByName('RPY_PRINCP').AsFloat := wRPY_PRINCP - wPRINCP;
            Post;
            Prior;
         end;

      finally
         EnableControls;
      end;
   end;
end;

// 원화미상환이자를 계산한다.

procedure TGC3420S.CalcRPYIja;
var
   wRPY_IJA: Extended;
   wIJA: Extended;
   wRPY_CNT: ShortInt;
begin
   with CDSet1 do
   begin
      // 원화미상환이자
      wRPY_IJA := FieldByName('RPY_IJA').AsFloat;
      wIJA := FieldByName('IJA').AsFloat;
      if CDSet1.State in [dsEdit] then
         Post;

      try
         DisableControls;
         if CDSet1.RecNo = CDSet1.RecordCount then
         begin
            Edit;
            FieldByName('RPY_IJA').AsFloat := wRPY_IJA - wIJA;
         end
         else
         begin
            Next;
            Edit;
            FieldByName('RPY_IJA').AsFloat := wRPY_IJA - wIJA;
            Post;
            Prior;
         end;

      finally
         EnableControls;
      end;
   end;

   if not CDSet1.Eof then
   begin
      DBGrid1.SelectedIndex := 3;
      DBGrid1.SetFocus;
      CDSet1.Next;
   end;
end;

procedure TGC3420S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes: BitBtnSavClick(Sender);
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 다음회차 미상환원금계산

procedure TGC3420S.DBGrid1ColExit(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.State <> dsEdit) then
      Exit;
   if (DBGrid1.SelectedIndex = 3) then
      CalcF_Rpy;
   if (DBGrid1.SelectedIndex = 5) then
      CalcF_RpyIja;
   if (DBGrid1.SelectedIndex = 7) then
      CalcRpy;
   if (DBGrid1.SelectedIndex = 9) then
      CalcRpyIja;
end;

// 출력

procedure TGC3420S.btnPrintClick(Sender: TObject);
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      Application.CreateForm(TGC3420S1, GC3420S1);
      GC3420S1.CDSet1.Clone(CDSet1);
      CDSet1.First;
      GC3420S1.qrl_LeaCls.Caption := '리스구분:' + pnl_LeaseCls.Caption;
      GC3420S1.qrl_BnkCd.Caption := '금융기관:' + pnl_BnkCd.Caption;
      GC3420S1.qrl_LedgerNo.Caption := '계약번호:' + CDMgtNo.FieldByName('LEDGER_NO').AsString;
      GC3420S1.QuickRep1.Preview;
   finally
      GC3420S1 := nil;
      GC3420S1.Free;
   end;
end;

procedure TGC3420S.CDSet1NewRecord(DataSet: TDataSet);
begin
   fFRPY_PRINCP := 0;
   fFRPY_IJA := 0;
   fF_PRINCP := 0;
   fF_IJA := 0;
   fRPY_PRINCP := 0;
   fRPY_IJA := 0;
   f_PRINCP := 0;
   f_IJA := 0;
   CDSet1.FieldByName('REMAINDER').AsString := '0';
   CDSet1.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC3420S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if Field = CDSet1RPY_F_PRINCP then
      fFRPY_PRINCP := CDSet1.FieldByName('RPY_F_PRINCP').AsFloat;
   if Field = CDSet1RPY_F_IJA then
      fFRPY_IJA := CDSet1.FieldByName('RPY_F_IJA').AsFloat;
   if Field = CDSet1F_PRINCP then
      fF_PRINCP := CDSet1.FieldByName('F_PRINCP').AsFloat;
   if Field = CDSet1F_IJA then
      fF_IJA := CDSet1.FieldByName('F_IJA').AsFloat;
   if Field = CDSet1RPY_PRINCP then
      fRPY_PRINCP := CDSet1.FieldByName('RPY_PRINCP').AsFloat;
   if Field = CDSet1RPY_IJA then
      fRPY_IJA := CDSet1.FieldByName('RPY_IJA').AsFloat;
   if Field = CDSet1PRINCP then
      f_PRINCP := CDSet1.FieldByName('PRINCP').AsFloat;
   if Field = CDSet1IJA then
      f_IJA := CDSet1.FieldByName('IJA').AsFloat;
end;

// 금액의 합계를 보여준다.

procedure TGC3420S.GetSumMony;
var
   bBookMark: TBookMark;
begin
   //전표값을 표현하는 로직. 총계에서 빼주고 다시 값을 세팅한다.
   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
   begin
      fFRPY_SUM := fFRPY_SUM + CDSet1.FieldByName('RPY_F_PRINCP').AsFloat - fFRPY_PRINCP;
      fFRPY_ISUM := fFRPY_ISUM + CDSet1.FieldByName('RPY_F_IJA').AsFloat - fFRPY_IJA;
      fF_SUM := fF_SUM + CDSet1.FieldByName('F_PRINCP').AsFloat - fF_PRINCP;
      fFI_SUM := fFI_SUM + CDSet1.FieldByName('F_IJA').AsFloat - fF_IJA;
      fRPY_SUM := fRPY_SUM + CDSet1.FieldByName('RPY_PRINCP').AsFloat - fRPY_PRINCP;
      fRPY_ISUM := fRPY_ISUM + CDSet1.FieldByName('RPY_IJA').AsFloat - fRPY_IJA;
      f_SUM := f_SUM + CDSet1.FieldByName('PRINCP').AsFloat - f_PRINCP;
      fI_SUM := fI_SUM + CDSet1.FieldByName('IJA').AsFloat - f_IJA;
   end;
   Pnl_F_SUM.Caption := FormatFloat('#,##0', fF_SUM);
   Pnl_FI_SUM.Caption := FormatFloat('#,##0.00', fFI_SUM);
   Pnl_SUM.Caption := FormatFloat('#,##0', f_SUM);
   Pnl_I_SUM.Caption := FormatFloat('#,##0.00', fI_SUM);

   fFRPY_PRINCP := CDSet1.FieldByName('RPY_F_PRINCP').AsFloat;
   fFRPY_IJA := CDSet1.FieldByName('RPY_F_IJA').AsFloat;
   fF_PRINCP := CDSet1.FieldByName('F_PRINCP').AsFloat;
   fF_IJA := CDSet1.FieldByName('F_IJA').AsFloat;
   fRPY_PRINCP := CDSet1.FieldByName('RPY_PRINCP').AsFloat;
   fRPY_IJA := CDSet1.FieldByName('RPY_IJA').AsFloat;
   f_PRINCP := CDSet1.FieldByName('PRINCP').AsFloat;
   f_IJA := CDSet1.FieldByName('IJA').AsFloat;

   if CDSet1.State = dsBrowse then
   begin
      bBookMark := CDSet1.GetBookmark;
      CDSet1.DisableControls;
      fFRPY_SUM := 0;
      fFRPY_ISUM := 0;
      fF_SUM := 0;
      fFI_SUM := 0;
      fRPY_SUM := 0;
      fRPY_ISUM := 0;
      f_SUM := 0;
      fI_SUM := 0;
      CDSet1.First;
      while not CDSet1.EOF do
      begin
         fFRPY_SUM := fFRPY_SUM + CDSet1.FieldByName('RPY_F_PRINCP').AsFloat;
         fFRPY_ISUM := fFRPY_ISUM + CDSet1.FieldByName('RPY_F_IJA').AsFloat;
         fF_SUM := fF_SUM + CDSet1.FieldByName('F_PRINCP').AsFloat;
         fFI_SUM := fFI_SUM + CDSet1.FieldByName('F_IJA').AsFloat;
         fRPY_SUM := fRPY_SUM + CDSet1.FieldByName('RPY_PRINCP').AsFloat;
         fRPY_ISUM := fRPY_ISUM + CDSet1.FieldByName('RPY_IJA').AsFloat;
         f_SUM := f_SUM + CDSet1.FieldByName('PRINCP').AsFloat;
         fI_SUM := fI_SUM + CDSet1.FieldByName('IJA').AsFloat;
         CDSet1.Next;
      end;
      if CDSet1.BookmarkValid(bBookMark) then
         CDSet1.GotoBookmark(bBookMark);
      CDSet1.FreeBookmark(bBookMark);
      CDSet1.EnableControls;

      Pnl_F_SUM.Caption := FormatFloat('#,##0', fF_SUM);
      Pnl_FI_SUM.Caption := FormatFloat('#,##0.00', fFI_SUM);
      Pnl_SUM.Caption := FormatFloat('#,##0', f_SUM);
      Pnl_I_SUM.Caption := FormatFloat('#,##0.00', fI_SUM);
   end;
end;

procedure TGC3420S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('RPY_CNT').Value = 0 then
      Abort;
end;

procedure TGC3420S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC3420S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet02.Close;
   GCCmnDMS.CDSet02.Open;

   GCCmnDMS.CDSet08.Close;
   GCCmnDMS.CDSet08.Open;

   // 리스구분코드를 가져온다
   CDSetLea.Close;
   CDSetLea.Open;
end;

procedure TGC3420S.DBGrid1ColEnter(Sender: TObject);
begin
   if not (DBGrid1.SelectedIndex in [3, 5, 7, 9]) then
      DBGrid1.SelectedIndex := 3;
end;

end.
