unit GB9800T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
   ExtCtrls, Grids, DBGridEH, DBGrids, Db, DBClient, Variants,
   DBCtrls, DBSumLst, ADODB, //sButtonControl, sCustomButton,
   GradRoundBtn, sButtonControl, sCustomButton;
   //sBitBtn;

type
   TGB9800S = class(TForm)
      Panel1: TPanel;
      gbx_Id: TGroupBox;
      DBGrid1: TDBGrid;
      pn_PersonAct: TPanel;
      bbt_Id_Insert: TBitBtn;
      ed_Id: TEdit;
      Label6: TLabel;
      dtp_Pay_Dt: TDateTimePicker;
      rg_JobType1: TRadioGroup;
      DS_Id: TDataSource;
      DS2: TDataSource;
      Label1: TLabel;
      rg_Kita: TRadioGroup;
      lb_Pycd: TLabel;
      dblcbx_Pycd: TDBLookupComboBox;
      DS_End: TDataSource;
      StatusBar1: TStatusBar;
      CDset_id: TADOQuery;
      CDSet2: TADOQuery;
      CDSet_End: TADOQuery;
      CDSet_EndEND_COUNT: TIntegerField;
      CDset_idID: TStringField;
      CDset_idNM: TStringField;
      CDset_idLu_JikJong: TStringField;
      CDset_idLu_JikGub: TStringField;
      CDset_idNEW_PYSTEP: TStringField;
      CDset_idIN_HOSPI_DT: TStringField;
      CDset_idLu_CostUntCd: TStringField;
      CDset_idLu_Lg_Jobtype: TStringField;
      CDset_idJOBTYPE_CD: TStringField;
      CDset_idJOBTYPE1_CD: TStringField;
      CDset_idPOSRK_CD: TStringField;
      CDset_idCOST_UNT_CD: TStringField;
      CDSet2ID: TStringField;
      CDSet2NM: TStringField;
      CDSet2Lu_JikJong: TStringField;
      CDSet2Lu_JikGub: TStringField;
      CDSet2NEW_PYSTEP: TStringField;
      CDSet2IN_HOSPI_DT: TStringField;
      CDSet2Lu_CostUntCd: TStringField;
      CDSet2Lu_Lg_Jobtype: TStringField;
      CDSet2JOBTYPE_CD: TStringField;
      CDSet2JOBTYPE1_CD: TStringField;
      CDSet2POSRK_CD: TStringField;
      CDSet2COST_UNT_CD: TStringField;
      Memo1: TMemo;
      CDSet2SSN: TStringField;
      CDSet2NORMAL_SAL: TBCDField;
      CDSet2DAY_SAL: TBCDField;
      CDSet2Ca_No: TStringField;
      ListBox1: TListBox;
    bbt_Act: TsBitBtn;
    bbt_Tax: TsBitBtn;
    bbt_Exit: TsBitBtn;
    BitBtn1: TGradRoundBtn;
    bbt_Id_Delete: TGradRoundBtn;
    bbt_Clear: TGradRoundBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_Id_InsertClick(Sender: TObject);
      procedure bbt_Id_DeleteClick(Sender: TObject);
      procedure bbt_ClearClick(Sender: TObject);
      procedure bbt_ActClick(Sender: TObject);
      procedure bbt_TaxClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure ed_IdExit(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure rg_JobType1Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn1Click(Sender: TObject);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure CDSet2AfterOpen(DataSet: TDataSet);
   private
      { Private declarations }
      ROW_CNT: string;
      ITEM_LIST: Variant;
      gJobtype: string; {처리 직종을 위한 변수}
      procedure Open_CDSet2_Procedure(ADT: string);
   public
      { Public declarations }
   end;

var
   GB9800S: TGB9800S;

implementation

uses GBDMT, mUtils, GASPLHT, comfunc, gbn_p_01, gbx_p_01;

{$R *.DFM}

procedure TGB9800S.FormShow(Sender: TObject);
begin
   {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
   if GBDMS.CDSet_Sysdate.Active = False then
      GBDMS.CDSet_Sysdate.Active := True;
   dtp_Pay_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.CDSet_Sysdate.Active := False;
   gJobtype := ''; {급여지급처리 직종을 초기화 시킴}
   if GBDMS.CDSet_Lg_Job.Active = False then
      GBDMS.CDSet_Lg_Job.Active := True;
   if GBDMS.CDSet_Py_Kind.Active = False then
      GBDMS.CDSet_Py_Kind.Active := True;
   if GBDMS.Lockup_Query.Active = False then
      GBDMS.Lockup_Query.Active := True;
   dblcbx_Pycd.KeyValue := '1';
end;

procedure TGB9800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9800S := nil;
   Action := caFree;
end;

procedure TGB9800S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB9800S.Close;
end;

procedure TGB9800S.bbt_Id_InsertClick(Sender: TObject);
var
   i, j: Integer;
begin
   if Length(ed_Id.Text) < 5 then
   begin
      ShowMessage('개인번호 5자리를 정확히 입력하십시요');
      Exit;
   end;

   {직종판단}
   case rg_JobType1.ItemIndex of
      0: gJobtype := '1';
      1: gJobtype := '2';
      2: gJobtype := '4';
   end;
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 급여기본정보테이블을 조회한다.- GB2100T에서 필요    |
   //#|      Relational Table: GBSALBCT                                            |
   //#+----------------------------------------------------------------------------+
   with CDSet_Id do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add('  SELECT   /*개인번호        */            ID,          ');
         Sql.Add('           /*직종코드        */            JOBTYPE_CD,  ');
         Sql.Add('           /*성명            */            NM,          ');
         Sql.Add('           /*주민등록번호    */            SSN,         ');
         Sql.Add('           /*직종구분        */            JOBTYPE1_CD, ');
         Sql.Add('           /*직급코드        */            POSRK_CD,    ');
         Sql.Add('           /*최신호봉        */            NEW_PYSTEP,  ');
         Sql.Add('           /*책임회계단위코드*/            COST_UNT_CD, ');
         Sql.Add('           /*입사일자        */            IN_HOSPI_DT  ');
         Sql.Add('  FROM GBSALBCT                                         ');
         Sql.Add('  WHERE ID = ' + '''' + Trim(ed_Id.Text) + '''          ');
         Sql.Add('    AND JOBTYPE1_CD  = ' + '''' + gJobtype + '''        ');
         Memo1.Text := '';
         Memo1.Text := Sql.Text;
         Open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;

   if CDSet_Id.RecordCount < 1 then
   begin
      ShowMessage('급여기본정보에 해당 직원이 없거나'
         + #13 + '선택하신 직종에 없는 개인번호입니다');
      Exit;
   end
   else
   begin
      if CDSet2.Active then {만약 CDSet2가 열려있다면-즉,CDSet2에 data가 있다면}
      begin
         //ID Check; {Duplication check}
         if CDSet2.Locate('ID', VarArrayOf([CDSet_Id.FieldByName('ID').Value])[0], []) then
         begin
            ShowMessage('같은 값이 존재합니다.');
            Abort;
         end;

         for j := 0 to CDSet_Id.RecordCount - 1 do
         begin
            CDSet2.Append;
            for i := 0 to CDSet_Id.FieldCount - 1 do
               CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
            CDSet2.Post;

            if CDSet_Id.RecordCount > 1 then
            begin
               if not CDSet_Id.EOF then
                  CDSet_Id.Next;
            end;
         end;
      end
      else
      begin
         CDSet2.Clone(CDSet_ID);
         CDSet2.Active := True;
      end;
   end;
   bbt_Id_Delete.Enabled := True;
   bbt_Clear.Enabled := True;

   ed_Id.SetFocus;
   ed_Id.SelectAll;
end;

procedure TGB9800S.Open_CDSet2_Procedure(ADT: string);
var
   B_Month: string;
begin
   B_Month := '';
   B_Month := Copy(Get_Pay_Before_Month(ADT), 1, 6);
   {직종판단}
   case rg_JobType1.ItemIndex of
      0: gJobtype := '1';
      1: gJobtype := '2';
      2: gJobtype := '4';
   end;

   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT   /*개인번호        */            A.ID,        ');
      Sql.Add('           /*직종코드        */            B.JOBTYPE_CD,  ');
      Sql.Add('           /*성명            */            B.NM,          ');
      Sql.Add('           /*주민등록번호    */            B.SSN,         ');
      Sql.Add('           /*직종구분        */            B.JOBTYPE1_CD, ');
      Sql.Add('           /*직급코드        */            B.POSRK_CD,    ');
      Sql.Add('           /*최신호봉        */            B.NEW_PYSTEP,  ');
      Sql.Add('           /*책임회계단위코드*/            B.COST_UNT_CD, ');
      Sql.Add('           /*입사일자        */            B.IN_HOSPI_DT, ');
      Sql.Add('                                           NORMAL_SAL,  ');
      Sql.Add('                 ((NORMAL_SAL * 1.5) / 23) DAY_SAL      ');
      Sql.Add('  FROM GAPWKSTT A,GBSALBCT B ,   (                       ');
      Sql.Add('    SELECT ID,SUM(NORMAL_SAL) NORMAL_SAL FROM GBMOSALT  ');
      Sql.Add('     WHERE PY_DT LIKE ' + '''' + Trim(B_Month) + '%''   ');
      Sql.Add('     AND JOBTYPE1_CD = ' + '''' + gJobtype + '''        ');
      Sql.Add('      GROUP BY ID  ) C                                  ');
      Sql.Add('  WHERE  JOBTYPE1_CD  = ' + '''' + gJobtype + '''       ');
      if gJobtype = '2' then
         Sql.Add('    AND  B.JOBTYPE_CD = ''97''                          ');
      Sql.Add('    AND  YR = ' + '''' + Trim(Copy(B_Month, 1, 4)) + ''' ');
      if Trim(ed_Id.Text) <> '' then
         Sql.Add('    AND  A.ID = ' + QuotedStr(ed_id.Text) + '           ');
      Sql.Add('    AND  A.ID = B.ID                                    ');
      Sql.Add('    AND  A.ID *= C.ID                                   ');
      Sql.Add('    AND  B.RET_DT IS NULL                               ');
      Sql.Add('    ORDER BY A.ID  ');
      Memo1.Text := Sql.Text;
      Open;
   end;
end;

procedure TGB9800S.bbt_Id_DeleteClick(Sender: TObject);
begin
   if CDSet2.RecordCount > 1 then {만약에 CDSet에 있는 data가 1건보다 크다면}
   begin
      CDSet2.Delete;
   end
   else if CDSet2.RecordCount = 1 then {만약에 CDSet에 data가 1건 있다면}
   begin
      CDSet2.delete;
      CDSet2.Active := False;
      bbt_Id_Delete.Enabled := False;
      bbt_Clear.Enabled := False;
   end;
end;

procedure TGB9800S.bbt_ClearClick(Sender: TObject);
begin
   CDSet2.Active := False;
   bbt_Id_Delete.Enabled := False;
   bbt_Clear.Enabled := False;
   //ed_Id.SetFocus;
   //ed_Id.SelectAll;
end;

procedure TGB9800S.bbt_ActClick(Sender: TObject);
var
   rc: Double;
   ipay_dt, ipay_cd, ikita, iid_wk: string;
   ijobtype1_cd: string;
   Cnt: Integer;
   msg_str1: string;
begin
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        : gba_sel_GBMOSALT2100_END                            |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|                        급여 마감처리 확인 작업                             |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
   if CDSet2.Active = False then
      exit;
   with CDSet_End do
   begin
      try
         Screen.Cursor := crSQLWait;
         Sql.Clear;
         Sql.Add(' SELECT  COUNT(*)   END_COUNT  FROM GBMOSALT        ');
         Sql.Add(' WHERE PY_DT =:PY_DT_IN               ');
         if Trim(dblcbx_Pycd.Text) <> '' then
            Sql.Add('    AND PY_CD =:PY_CD_IN              ');
         Sql.Add('    AND ISNULL(END_CLS,''N'') = ''Y'' ');
         Parameters.ParamByName('PY_DT_IN').Value := DateToStr2(dtp_Pay_Dt.Date);
         if Trim(dblcbx_Pycd.Text) <> '' then
            Parameters.ParamByName('PY_CD_IN').Value := dblcbx_Pycd.KeyValue;
         Open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;

   if CDSet_EndEnd_count.Value > 0 then
   begin
      MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   Cnt := 0;
   ITEM_LIST := VarArrayCreate([0, 0], VarOleStr);

   if not CDSet2.IsEmpty then
   begin
      CDSet2.First;
      ITEM_LIST := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);

      while not CDSet2.EOF do
      begin
         ITEM_LIST[Cnt] := CDSet2ID.Value;
         Inc(Cnt);
         CDSet2.Next;
      end;
   end;

   ROW_CNT := IntToStr(Cnt);

   if rg_Jobtype1.ItemIndex < 0 then
   begin
      MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
      Exit;
   end;

   {직종판단}
   case rg_JobType1.ItemIndex of
      0: gJobtype := '1';
      1: gJobtype := '2';
      2: gJobtype := '4';
   end;
   ijobtype1_cd := gJobtype;

   ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
   if Trim(dblcbx_Pycd.Text) = '' then
      ipay_cd := '%'
   else
      ipay_cd := dblcbx_Pycd.KeyValue;
   ikita := IntToStr(rg_Kita.ItemIndex + 1);
   iid_wk := s_UserId; //작업자

   msg_str1 := fnRadioValue(rg_Kita); {기타처리  구분 명칭}

   if CDSet2.Active then
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' + rg_JobType1.Items[rg_JobType1.ItemIndex] + ' ' +
         dblcbx_Pycd.Text + '조건으로 ' + #13 +
         '지급종류 → ' + msg_str1 + #13 +
         ROW_CNT + '명의 개인별 연월차를 계산하시겠습니까?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end
   else
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' + rg_JobType1.Items[rg_JobType1.ItemIndex] + ' ' +
         dblcbx_Pycd.Text + '조건으로 ' + #13 +
         '지급종류 → ' + msg_str1 + #13 +
         '전체 급여를 계산하시겠습니까?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end;

   //  rpc call
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '연월차계산중입니다....';
      GASPLHS.Show;
      GASPLHS.Refresh;
      rc := gbn_calc01_proc(ipay_dt,
         ipay_cd,
         gJobtype,
         ikita,
         ROW_CNT, // 처리할 개인번호 갯수
         ITEM_LIST, // 처리할 개인번호 배열
         iid_wk,
         Memo1);

   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

   if rc <= 0 then
   begin
      ShowMessage('생성된 연월차 내역이 없습니다.' + #13 +
         '확인하십시요.');
   end
   else {생성되었다면}
      showmessage(FloatToStr(rc) + ' 건 생성하였습니다.');
end;

procedure TGB9800S.bbt_TaxClick(Sender: TObject);
var
   rc: longint;
   oerrmsg: string;
   ipay_dt, ipay_cd, iid_wk: string;
   Cnt: Integer;
   i_option: string;
begin
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        : gba_sel_GBMOSALT2100_END                            |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|                        급여 마감처리 확인 작업                             |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
   with CDSet_End do
   begin
      try
         Screen.Cursor := crSQLWait;
         Sql.Clear;
         Sql.Add(' SELECT  COUNT(*)   END_COUNT  FROM GBMOSALT        ');
         Sql.Add(' WHERE PY_DT =:PY_DT_IN               ');
         if Trim(dblcbx_Pycd.Text) <> '' then
            Sql.Add('    AND PY_CD =:PY_CD_IN              ');
         Sql.Add('    AND ISNULL(END_CLS,''N'') = ''Y'' ');
         Parameters.ParamByName('PY_DT_IN').Value := DateToStr2(dtp_Pay_Dt.Date);
         if Trim(dblcbx_Pycd.Text) <> '' then
            Parameters.ParamByName('PY_CD_IN').Value := dblcbx_Pycd.KeyValue;
         Open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;

   if CDSet_EndEnd_count.Value > 0 then
   begin
      MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   if rg_Jobtype1.ItemIndex < 0 then
   begin
      MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
      Exit;
   end;

   {처리대상 직종 판단-mUtils.pas}
   case rg_JobType1.ItemIndex of
      0: gJobtype := '1';
      1: gJobtype := '2';
      2: gJobtype := '4';
   end;

   Cnt := 0;
   ITEM_LIST := VarArrayCreate([0, 0], VarOleStr);

   if not CDSet2.IsEmpty then
   begin
      CDSet2.First;
      ITEM_LIST := VarArrayCreate([0, CDSet2.RecordCount - 1], VarOleStr);

      while not CDSet2.EOF do
      begin
         ITEM_LIST[Cnt] := CDSet2ID.Value;
         Inc(Cnt);
         CDSet2.Next;
      end;
   end;

   ROW_CNT := IntToStr(Cnt);

   ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
   if Trim(dblcbx_Pycd.Text) = '' then
      ipay_cd := '%'
   else
      ipay_cd := dblcbx_Pycd.KeyValue;
   iid_wk := s_UserId; //작업자 개인번호 등록 요!!!!!

   case rg_Kita.ItemIndex of
      0: i_option := '1';
      1: i_option := '2';
   end;

   if (CDSet2.Active) then {개인별처리가 Active}
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' +
         rg_JobType1.Items[rg_JobType1.ItemIndex] + ' ' +
         dblcbx_Pycd.Text + #13 +
         rg_Kita.Items[rg_Kita.ItemIndex] + '조건으로 ' + #13 +
         ROW_CNT + '명의 ' + '개인별 세금을 계산하시겠습니까?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end
   else
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' +
         rg_JobType1.Items[rg_JobType1.ItemIndex] + ' ' +
         dblcbx_Pycd.Text +
         rg_Kita.Items[rg_Kita.ItemIndex] + '조건으로 ' + #13 +
         '전체 세금을 계산하시겠습니까?',
         mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '세금계산하는중입니다....';
      GASPLHS.Show;
      GASPLHS.Refresh;
      (*
                     rc := gbn_calc02_proc(oerrmsg      ,     //var oerrmsg: String;
                                        ipay_dt      ,
                                        ipay_cd      ,
                                        gJobtype     ,
                                        i_option     ,     // 잔액계산 여부
                                        ROW_CNT      ,     // 처리할 개인번호 갯수
                                        ITEM_LIST    ,     // 처리할 개인번호 배열
                                        iid_wk  );
                                       *)
      rc := gbx_calc01_proc(oerrmsg, //var oerrmsg: String;
         ipay_dt,
         ipay_cd,
         gJobtype,
         i_option, // 잔액계산 여부
         ROW_CNT, // 처리할 개인번호 갯수
         ITEM_LIST, // 처리할 개인번호 배열
         iid_wk,
         '0',
         '0',
         '0',
         0,
         ListBox1);

   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

   if rc <> 0 then
   begin
      ShowMessage(oerrmsg);
   end
   else
      showmessage('세금계산이 완료되었습니다.');
end;

procedure TGB9800S.ed_IdExit(Sender: TObject);
begin
   if Trim(ed_Id.Text) <> '' then
   begin
      if (Length(ed_Id.Text) > 0) and
         (Length(ed_Id.Text) < 5) then
      begin
         MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
         ed_Id.Clear;
         ed_Id.SetFocus;
      end;
   end;
end;

procedure TGB9800S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(ed_Id.Text) = 5) then
      bbt_Id_InsertClick(Sender);
end;

procedure TGB9800S.rg_JobType1Click(Sender: TObject);
begin
   if CDSet2.Active then
   begin
      CDSet_Id.Active := False;
      CDSet2.Active := False;
   end;
end;

procedure TGB9800S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
      begin
         Memo1.Visible := False;
         ListBox1.Visible := False;
      end
      else
      begin
         Memo1.Visible := True;
         ListBox1.Visible := True;
      end;
   end;
end;

procedure TGB9800S.BitBtn1Click(Sender: TObject);
begin
   Open_CDSet2_Procedure(DateToStr2(dtp_Pay_Dt.dateTime));
end;

procedure TGB9800S.CDSet2CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('Ca_No').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGB9800S.CDSet2AfterOpen(DataSet: TDataSet);
begin
   if DataSet.RecordCount > 0 then
   begin
      if bbt_Id_Delete.Enabled = False then
      begin
         bbt_Id_Delete.Enabled := True;
         bbt_Clear.Enabled := True;
      end;
   end
   else
   begin
      bbt_Id_Delete.Enabled := False;
      bbt_Clear.Enabled := False;
   end;
end;

end.

