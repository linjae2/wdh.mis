unit GB9806T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, BaseGrid, AdvGrid, DBAdvGrid, DB, ADODB,
  RzPanel, ComCtrls, ExtCtrls, GradRoundBtn;

type
  TGB9806S = class(TForm)
    StatusBar1: TStatusBar;
    pn_1: TPanel;
    GradRoundBtn1: TGradRoundBtn;
    GradRoundBtn3: TGradRoundBtn;
    GradRoundBtn6: TGradRoundBtn;
    Bevel1: TBevel;
    Label1: TLabel;
    dtp_Pay_Dt: TDateTimePicker;
    RzPanel1: TRzPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Id_Insert: TGradRoundBtn;
    bbt_Id_Delete: TGradRoundBtn;
    bbt_Clear: TGradRoundBtn;
    GradRoundBtn2: TGradRoundBtn;
    RzPanel6: TRzPanel;
    ed_Id: TEdit;
    CDset_id: TADOQuery;
    CDset_idID: TStringField;
    CDset_idNM: TStringField;
    CDset_idLu_JikJong: TStringField;
    CDset_idIN_HOSPI_DT: TStringField;
    CDset_idLu_CostUntCd: TStringField;
    CDset_idLu_Lg_Jobtype: TStringField;
    CDset_idJOBTYPE_CD: TStringField;
    CDset_idCOST_UNT_CD: TStringField;
    DS_Id: TDataSource;
    CDSet_End: TADOQuery;
    CDSet_EndEND_COUNT: TIntegerField;
    DS_End: TDataSource;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2Lu_JikJong: TStringField;
    CDSet2IN_HOSPI_DT: TStringField;
    CDSet2Lu_CostUntCd: TStringField;
    CDSet2Lu_Lg_Jobtype: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    DS2: TDataSource;
    DBAdvGrid1: TDBAdvGrid;
    CDSet2AMT_T: TBCDField;
    CDSet2USE_AMT: TBCDField;
    CDSet2E_USE_AMT: TBCDField;
    CDset_idAMT_T: TBCDField;
    CDset_idUSE_AMT: TBCDField;
    CDset_idE_USE_AMT: TBCDField;
    Memo1: TMemo;
    ListBox1: TListBox;
    GradRoundBtn4: TGradRoundBtn;
    AQuery: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure GradRoundBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GradRoundBtn2Click(Sender: TObject);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure GradRoundBtn3Click(Sender: TObject);
    procedure GradRoundBtn6Click(Sender: TObject);
    procedure GradRoundBtn4Click(Sender: TObject);
  private
    { Private declarations }
     ROW_CNT: string;
     ITEM_LIST: Variant;

     procedure Open_CDSet2_Procedure(ADT: string);
     procedure Set_END_CLS(aQry: TAdoQuery; YR, ID: String);


  public
    { Public declarations }
  end;

var
  GB9806S: TGB9806S;

implementation

uses GBDMT, mUtils, GASPLHT, comfunc, gbb_p_ja_01, gbx_p_w_ja_01;//, gbn_p_ja_01, gbn_p_ja_06, gbx_p_ja_01;

{$R *.dfm}

procedure TGB9806S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9806S := nil;
   Action := caFree;
end;

procedure TGB9806S.GradRoundBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGB9806S.FormShow(Sender: TObject);
begin
   {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
   if GBDMS.CDSet_Sysdate.Active = False then
      GBDMS.CDSet_Sysdate.Active := True;
   dtp_Pay_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.CDSet_Sysdate.Active := False;

   if GBDMS.CDSet_Lg_Job.Active = False then
      GBDMS.CDSet_Lg_Job.Active := True;
   if GBDMS.Lockup_Query.Active = False then
      GBDMS.Lockup_Query.Active := True;
end;

procedure TGB9806S.Open_CDSet2_Procedure(ADT: string);
var
   B_Month: string;
begin
   B_Month := ADT;

   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                    ');
      Sql.Add('        B.NM,                                                    ');
//      Sql.Add('        B.SSN,                                                   ');
      Sql.Add('        B.IN_HOSPI_DT,                                           ');
      Sql.Add('        B.JOBTYPE_CD,                                            ');
      Sql.Add('        B.COST_UNT_CD,                                           ');
      Sql.Add('        A.AMT_B +                                                ');
      Sql.Add('        A.AMT_A   AMT_T,                                         ');
      Sql.Add('        A.USE_AMT,                                               ');
      Sql.Add('        A.E_USE_AMT                                              ');
      Sql.Add('   FROM GBPYWELM A,                                              ');
      Sql.Add('        GBSALBCT B                                               ');
      Sql.Add('  WHERE A.ID = B.ID                                              ');
      Sql.Add('    AND RTRIM(A.END_CLS) = ''N''                                 ');
      Sql.Add('    AND RTRIM(B.RET_DT) IS NULL                                  ');
      Sql.Add('    AND  YR = ' + '''' + Trim(Copy(B_Month, 1, 4)) + '''         ');
      if Trim(ed_Id.Text) <> '' then
         Sql.Add('    AND  A.ID = ' + QuotedStr(ed_id.Text) + '                 ');

      Sql.Add(' ORDER BY A.ID                                                   ');

      Open;
   end;
end;

procedure TGB9806S.Set_END_CLS(aQry: TAdoQuery; YR, ID: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('UPDATE GBPYWELM SET               ');
      Sql.Add('   END_CLS = ''Y''                ');
      Sql.Add(' WHERE  YR = :YR                  ');
      Sql.Add('   AND  ID = ISNULL(RTRIM(:ID), ID)');

      Parameters.ParamByName('YR').Value := Trim(YR);
      Parameters.ParamByName('ID').Value := Trim(ID);
      ExecSQL;

   end;
end;

procedure TGB9806S.GradRoundBtn2Click(Sender: TObject);
begin
   Open_CDSet2_Procedure(DateToStr2(dtp_Pay_Dt.dateTime));
end;

procedure TGB9806S.bbt_Id_InsertClick(Sender: TObject);
var
   i, j: Integer;
begin
   if Length(ed_Id.Text) < 7 then
   begin
      ShowMessage('개인번호 7자리를 정확히 입력하십시요');
      Exit;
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
         Sql.Add('  SELECT A.ID,                                             ');
         Sql.Add('        B.NM,                                              ');
//         Sql.Add('        B.SSN,                                             ');
         Sql.Add('        B.IN_HOSPI_DT,                                     ');
         Sql.Add('        B.JOBTYPE_CD,                                      ');
         Sql.Add('        B.COST_UNT_CD,                                     ');
         Sql.Add('        A.AMT_B +                                          ');
         Sql.Add('        A.AMT_A   AMT_T,                                   ');
         Sql.Add('        A.USE_AMT,                                         ');
         Sql.Add('        A.E_USE_AMT                                        ');
         Sql.Add('   FROM GBPYWELM A,                                        ');
         Sql.Add('        GBSALBCT B                                         ');
         Sql.Add('  WHERE A.ID = B.ID                                        ');
         Sql.Add('    AND RTRIM(A.END_CLS) = ''N''                           ');
         Sql.Add('    AND RTRIM(B.RET_DT) IS NULL                            ');
      if Trim(ed_Id.Text) <> '' then
         Sql.Add('    AND  A.ID = ' + QuotedStr(ed_id.Text) + '              ');

         Open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;

   if CDSet_Id.RecordCount < 1 then
   begin
      ShowMessage('급여기본정보에 해당 직원이 없거나' + #13 + '선택하신 직원의 선택적 복지 정보가 없습니다.');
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

procedure TGB9806S.bbt_Id_DeleteClick(Sender: TObject);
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

procedure TGB9806S.bbt_ClearClick(Sender: TObject);
begin
   CDSet2.Active := False;
   bbt_Id_Delete.Enabled := False;
   bbt_Clear.Enabled := False;
end;

procedure TGB9806S.GradRoundBtn3Click(Sender: TObject);
var
  rc: Double;
  ipay_dt, iid_wk: string;
  Cnt: Integer;
  msg_str1: string;
begin

   with CDSet_End do
   begin
      try
         Screen.Cursor := crSQLWait;
         Sql.Clear;
         Sql.Add(' SELECT COUNT(*)   END_COUNT          ');
         Sql.Add('   FROM GBPYWELM                      ');
         Sql.Add('  WHERE YR =:YR                       ');
         Sql.Add('    AND ISNULL(END_CLS,''N'') = ''Y'' ');

         Parameters.ParamByName('YR').Value := Copy(DateToStr2(dtp_Pay_Dt.Date),1,4);
         Open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;
{
   if CDSet_EndEnd_count.Value > 0 then
   begin
      MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
      Exit;
   end;
}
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

   iid_wk := s_UserId; //작업자

   if CDSet2.Active then
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + '조건으로 ' + #13 +
                    ROW_CNT + '명의 개인별 선택적 복지를 계산하시겠습니까?',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end;

   //  rpc call
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '선택적복지 계산중입니다....';
      GASPLHS.Show;
      GASPLHS.Refresh;

      rc := gbb_calc01_ja_proc(ipay_dt,
                               ROW_CNT, // 처리할 개인번호 갯수
                               ITEM_LIST, // 처리할 개인번호 배열
                               iid_wk,
                               memo1)
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

   if rc <= 0 then
      ShowMessage('생성된 선택적 복지내역이 없습니다.' + #13 + '확인하십시요.')
   else {생성되었다면}
      showmessage(FloatToStr(rc) + ' 건 생성하였습니다.');
end;

procedure TGB9806S.GradRoundBtn6Click(Sender: TObject);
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
         Sql.Add(' SELECT  COUNT(*) END_COUNT           ');
         Sql.Add('   FROM GBPYWELM                      ');
         Sql.Add(' WHERE YR = :YR                       ');

         Sql.Add('    AND ISNULL(END_CLS,''N'') = ''Y'' ');
         Parameters.ParamByName('YR').Value := Copy(DateToStr2(dtp_Pay_Dt.Date),1,4);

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

   ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
   iid_wk := s_UserId; //작업자 개인번호 등록 요!!!!!

   i_option := '1';

   if (CDSet2.Active) then {개인별처리가 Active}
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' +
                    ROW_CNT + '명의 ' + '개인별 세금을 계산하시겠습니까?',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end
   else
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' +
                     '전체 세금을 계산하시겠습니까?',
                     mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '세금계산하는중입니다....';
      GASPLHS.Show;
      GASPLHS.Refresh;

      rc := gbx_w_calc01_proc_ja(oerrmsg, //var oerrmsg: String;
                                 ipay_dt,
                                 ROW_CNT, // 처리할 개인번호 갯수
                                 ITEM_LIST, // 처리할 개인번호 배열
                                 iid_wk,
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

procedure TGB9806S.GradRoundBtn4Click(Sender: TObject);
var
  rc: longint;
  oerrmsg: string;
  ipay_dt, ipay_cd, iid_wk: string;
begin
   ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
   iid_wk  := s_UserId; //작업자 개인번호 등록 요!!!!!

   if MessageDlg(Copy(DateToStr2(dtp_Pay_Dt.Date),1,4) + '년도 ' + #13 +
       '마감작업을 실시하시겠습니까?',
       mtConfirmation, [mbYes, mbNo], 0) = mrYes then
   begin
      try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
       // call rpc
         begin_work(AQuery);

         try
            if not CDSet2.IsEmpty then
            begin
               CDSet2.First;
               while not CDSet2.EOF do
               begin
                  Set_END_CLS(AQuery, Copy(DateToStr2(dtp_Pay_Dt.Date),1,4), Trim(CDSet2ID.AsString));
                  CDSet2.Next;
               end;
            end else
               Set_END_CLS(AQuery, Copy(DateToStr2(dtp_Pay_Dt.Date),1,4), '');
         except
            on E: Exception do
            begin
               rollback_work(AQuery);
               showmessage('마감작업시 에러발생 전산실로 문의!.');
               GASPLHS.Hide;
               GASPLHS.Free;
               Exit;
            end;
          end;

          showmessage('마감작업을 완료하였습니다.');
       { 작업 후 월별급여인원을 확인하기 위해 }
      finally
         GASPLHS.Hide;
         GASPLHS.Free;
      end;
      commit_work(AQuery);
   end;

end;

end.
