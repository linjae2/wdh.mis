unit GB1130T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Db, DBClient, DBTables, ComCtrls, StdCtrls, Grids, ExtCtrls, Buttons, Variants,
   ADODB, SERPCOMM, BaseGrid, AdvGrid;

type
   TGB1130S = class(TForm)
      pn_Button: TPanel;
      bbt_BatchInput: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_BatchDelete: TBitBtn;
      btn_Clear: TBitBtn;
      Panel1: TPanel;
      rg_Proc_Jobtype: TRadioGroup;
      rg_Inp: TRadioGroup;
      Panel2: TPanel;
      Label1: TLabel;
      stgd_Atrrb: TStringGrid;
      Panel3: TPanel;
      ed_Item: TEdit;
      stgd_Fldnm: TStringGrid;
      DataSource1: TDataSource;
      Timer1: TTimer;
      Panel4: TPanel;
      OpenDialog1: TOpenDialog;
      DS2: TDataSource;
      Panel5: TPanel;
      Label2: TLabel;
      sbt_OpenFile: TSpeedButton;
      Label3: TLabel;
      Label4: TLabel;
      ed_OpenFile: TEdit;
      Panel7: TPanel;
      ed_SrhCnt: TEdit;
      ed_PfmCnt: TEdit;
      ed_ErrCnt: TEdit;
      Panel8: TPanel;
      HeaderControl1: THeaderControl;
      Panel9: TPanel;
      Panel6: TPanel;
      HeaderControl2: THeaderControl;
      lbx_Error: TListBox;
      CDSet1: TADOQuery;
      CDSet1ID: TStringField;
      CDSet1SSN: TStringField;
      CDSet1RINSU_CP: TStringField;
      CDSet1RINSU_NO: TStringField;
      CDSet1RET_PEN_CP: TStringField;
      CDSet1RET_PEN_NO: TStringField;
      CDSet1PYBON_CLS: TStringField;
      CDSet1OTH_CLS: TStringField;
      CDSet2: TADOQuery;
      Memo1: TMemo;
      stgd_FldTy: TStringGrid;
      AdvStringGrid1: TAdvStringGrid;
      Panel10: TPanel;
      CheckBox1: TCheckBox;
      DateTimePicker1: TDateTimePicker;
      CheckBox2: TCheckBox;
      procedure rg_InpClick(Sender: TObject);
      procedure stgd_AtrrbSelectCell(Sender: TObject; Col, Row: Integer;
         var CanSelect: Boolean);
      procedure sbt_OpenFileClick(Sender: TObject);
      procedure btn_ClearClick(Sender: TObject);
      procedure bbt_BatchInputClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_BatchDeleteClick(Sender: TObject);
      procedure rg_Proc_JobtypeClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      { Private declarations }
      i_JobWrk: Integer;
      oerrmsg: string;
      ROW_CNT: string;
      IN_TYPE: string;
      iw_type: string;
      IN_FIELD: string;
      JOB_TYPE: string;
      ITEM_LIST: Variant;
      gJobtype: string; {처리 직종을 위한 변수}
      procedure pr_Error_List(Err_Id: string; Err_Cd: Integer);
      procedure CDDataSet_CDSet1_Open_Procedure(m_JOBTYPE1_CD: string);
      procedure CDDataSet_CDSet2_Open_Procedure(m_JOBTYPE1_CD, m_FIELDNAME, FieldType: string);
   public
      { Public declarations }
   end;

var
   GB1130S: TGB1130S;
procedure sysDelay(aMs: Longint);

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB1130S.rg_InpClick(Sender: TObject);
begin
   if rg_Inp.ItemIndex = 0 then
      HeaderControl2.Sections.Items[0].Text := '개인번호 ERROR'
   else
      HeaderControl2.Sections.Items[0].Text := '주민번호 ERROR';
end;

procedure TGB1130S.stgd_AtrrbSelectCell(Sender: TObject; Col, Row: Integer;
   var CanSelect: Boolean);
begin
   ed_Item.ReadOnly := False;
   ed_Item.Text := stgd_Atrrb.Cells[Col, Row];
   ed_Item.ReadOnly := True;
end;

procedure TGB1130S.sbt_OpenFileClick(Sender: TObject);
begin
   OpenDialog1.Options := [ofFileMustExist];
   //OpenDialog1.Filter := 'CSV files (*.csv)|';
   {
   if (lb_List.Items.Count > 0) then
   begin
    if (MessageDlg('일괄입력 File을 덧붙이기를 하시겠습니까 ?',
        mtConfirmation,[mbYes,mbNo],0) = mrNo) then
      lb_List.Clear;
   end;
   }
   if OpenDialog1.Execute then
   begin
      ed_OpenFile.Text := (OpenDialog1.FileName);
      AdvStringGrid1.LoadFromXLS(OpenDialog1.FileName);
      //AdvStringGrid1.LoadFromCSV(OpenDialog1.FileName);
      ed_SrhCnt.Text := IntToStr(AdvStringGrid1.RowCount);
      lbx_Error.Clear;
      ed_PfmCnt.Clear;
      ed_ErrCnt.Clear;
   end;
end;

procedure TGB1130S.btn_ClearClick(Sender: TObject);
begin
   lbx_Error.Clear;
   ed_OpenFile.Clear;
   ed_SrhCnt.Clear;
   ed_PfmCnt.Clear;
   ed_ErrCnt.Clear;
end;

procedure TGB1130S.bbt_BatchInputClick(Sender: TObject);
var
   Cnt, i, j, kcnt: Integer;
   sID, sError, sKey, sFieldNm, sValue, IN_FIELD_TY: string;
   bool_Srch: Boolean;
begin
   if CheckBox2.Checked = True then
   begin
      lbx_Error.Items.Clear;
      sysDelay(1);

      sFieldNm := stgd_Fldnm.Cells[stgd_Atrrb.Col, stgd_Atrrb.Row];
      IN_FIELD_TY := stgd_FldTY.Cells[stgd_Atrrb.Col, stgd_Atrrb.Row];
      IN_FIELD := sFieldNm;

      Cnt := 0;
      //// 프로시져의 내용을 소스 내부로 옮기자....굳이 프로시져로 갈 필요는 없을듯..
      Query1 := TADOQuery.Create(Application);
      Query1.Connection := GBDMS.ADOConnection1;
      //GBDMS.ADOConnection1.BeginTrans;

      kcnt := 0;
      for i := 0 to AdvStringGrid1.RowCount - 1 do
      begin
         if Trim(AdvStringGrid1.Cells[0, i]) <> '' then
         begin
            sKey := Trim(AdvStringGrid1.Cells[0, i]); /// ID
            sValue := Trim(AdvStringGrid1.Cells[1, i]); /// Value
            try
               with Query1 do
               begin
                  Sql.Clear;
                  //Sql.Add(' UPDATE GBYRADJT_CARD SET  ');
                  Sql.Add(' UPDATE GAINSAMT SET  ');
                  if IN_FIELD_TY = 'N' then
                     Sql.Add(' ' + IN_FIELD + ' = ' + sValue)
                  else if IN_FIELD_TY = 'C' then
                     Sql.Add(' ' + IN_FIELD + ' = ' + '''' + sValue + ''' ');

                  if rg_Inp.ItemIndex = 0 then
                     Sql.Add(' WHERE LTRIM(RTRIM(ID)) = ' + '''' + sKey + ''' ')
                  else
                     Sql.Add(' WHERE LTRIM(RTRIM(SSN)) = ' + '''' + sKey + ''' ');
                  //Sql.Add('    AND  ADJMT_YR = ''2005''  ');
                  //Sql.Add(' AND SEQ = 1 ');
                  Memo1.Text := Sql.Text;
                  ExecSql;
                  lbx_Error.Items.Add(sKey + ' -->  입력완료!!');
                  lbx_Error.Repaint;
                  INC(kcnt);
                  ed_ErrCnt.Text := IntToStr(kcnt);
                  ed_ErrCnt.Repaint;
               end;
            except
               on E: Exception do
               begin
                  pr_Error_List(sKey, 1);
               end;
            end;
            Inc(Cnt);
         end;
      end;
      eXIT;
   end;
   if Length(Trim(ed_OpenFile.Text)) = 0 then
   begin
      ShowMessage('일괄입력할 파일을 선택하세요 !');
      Exit;
   end;

   if not FileExists(Trim(ed_OpenFile.Text)) then
   begin
      ShowMessage('파일이 존재하지 않습니다. 확인하세요 !');
      Exit;
   end;

   if Length(Trim(ed_Item.Text)) = 0 then
   begin
      ShowMessage('일괄처리대상 항목을 선택하세요 !');
      Exit;
   end;

   if MessageDlg(ed_Item.Text + '을(를) 일괄 입력하시겠습니까 ?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   if rg_Inp.ItemIndex = 0 then
   begin
      j := 5;
      IN_TYPE := 'I';
   end
   else
   begin
      j := 13;
      IN_TYPE := 'J';
   end;

   bbt_BatchDeleteClick(nil);

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '항목일괄입력 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      lbx_Error.Items.Clear;
      sysDelay(1);

      sFieldNm := stgd_Fldnm.Cells[stgd_Atrrb.Col, stgd_Atrrb.Row];
      IN_FIELD_TY := stgd_FldTY.Cells[stgd_Atrrb.Col, stgd_Atrrb.Row];
      IN_FIELD := sFieldNm;

      Cnt := 0;
      //// 프로시져의 내용을 소스 내부로 옮기자....굳이 프로시져로 갈 필요는 없을듯..
      Query1 := TADOQuery.Create(Application);
      Query1.Connection := GBDMS.ADOConnection1;
      //GBDMS.ADOConnection1.BeginTrans;

      kcnt := 0;
      for i := 0 to AdvStringGrid1.RowCount - 1 do
      begin
         if Trim(AdvStringGrid1.Cells[0, i]) <> '' then
         begin
            sKey := Trim(AdvStringGrid1.Cells[0, i]); /// ID
            sValue := Trim(AdvStringGrid1.Cells[1, i]); /// Value
            try
               with Query1 do
               begin
                  Sql.Clear;
                  if CheckBox1.Checked = False then
                     Sql.Add(' UPDATE GBSALBCT SET  ')
                  else
                     Sql.Add(' UPDATE GBMOSALT SET  ');
                  ;
                  if IN_FIELD_TY = 'N' then
                     Sql.Add(' ' + IN_FIELD + ' = ' + sValue)
                  else if IN_FIELD_TY = 'C' then
                     Sql.Add(' ' + IN_FIELD + ' = ' + '''' + sValue + ''' ');

                  if rg_Inp.ItemIndex = 0 then
                     Sql.Add(' WHERE LTRIM(RTRIM(ID)) = ' + '''' + sKey + ''' ')
                  else
                     Sql.Add(' WHERE LTRIM(RTRIM(SSN)) = ' + '''' + sKey + ''' ');
                  if CheckBox1.Checked = True then
                  begin
                     Sql.Add('    AND  PY_DT = ''' + Trim(DateToStr2(DateTimePicker1.Date)) + '''  ');
                  end;
                  Memo1.Text := Sql.Text;
                  ExecSql;
                  lbx_Error.Items.Add(sKey + ' -->  입력완료!!');
                  lbx_Error.Repaint;
                  INC(kcnt);
                  ed_ErrCnt.Text := IntToStr(kcnt);
                  ed_ErrCnt.Repaint;
               end;
            except
               on E: Exception do
               begin
                  pr_Error_List(sKey, 1);
               end;
            end;
            Inc(Cnt);
         end;
      end;
      //GBDMS.ADOConnection1.CommitTrans;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
      Query1.Free;
   end;
end;

procedure TGB1130S.bbt_ExitClick(Sender: TObject);
begin
   GB1130S.Close;
end;

procedure TGB1130S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB1130S := nil;
   Action := caFree;
end;

procedure TGB1130S.pr_Error_List(Err_Id: string; Err_Cd: Integer);
begin
   with lbx_Error do
   begin
      case Err_Cd of
         0: Items.Add(Err_Id + '    ' + '입력방법이 틀립니다 !');
         1: Items.Add(Err_Id + '    ' + '급여기본정보에 등록되지 않은 번호입니다 !');
         2: Items.Add(Err_Id + '    ' + '자릿수가 초과되었습니다 !');
      end;
   end;
   lbx_Error.Refresh;
end;

procedure sysDelay(aMs: Longint);
var
   TickCount: LongInt;
begin
   aMs := aMs * 1000;
   TickCount := GetTickCount;
   while GetTickCount - TickCount < aMs do
      Application.ProcessMessages;
end;

procedure TGB1130S.bbt_BatchDeleteClick(Sender: TObject);
var
   nRow, nRow2: Integer;
   rv: LongInt;
   s_job_kind, sValue, sFieldNm: string;
   oerrmsg: string;
   JOB_TYPE: string;
   IN_FIELD, IN_FIELD_TY: string;
begin
   if Length(Trim(ed_Item.Text)) = 0 then
   begin
      ShowMessage('일괄처리대상 항목을 선택하세요 !');
      Exit;
   end;

   if rg_Proc_Jobtype.ItemIndex < 0 then
   begin
      MessageDlg('처리대상 직종을 선택하십시요.', mtWarning,
         [mbOK], 0);
      Exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '직종항목일괄초기화 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      {직종판단함수 Call - mUtils}
      s_job_kind := JobType1Check(rg_Proc_JobType.ItemIndex + 1);

      JOB_TYPE := s_job_kind;
      sysDelay(1);

      CDDataSet_CDSet1_Open_Procedure(s_job_kind);

      nRow := CDSet1.RecordCount;
      if nRow = 0 then
      begin
         ShowMessage('삭제할 대상이 없습니다 !');
         Exit;
      end;

      ed_PfmCnt.Text := IntToStr(nRow);

      sValue := stgd_Fldnm.Cells[stgd_Atrrb.Col, stgd_Atrrb.Row];
      IN_FIELD_TY := stgd_FldTY.Cells[stgd_Atrrb.Col, stgd_Atrrb.Row];

      sFieldNm := sValue;
      IN_FIELD := sFieldNm;

      CDDataSet_CDSet2_Open_Procedure(s_job_kind, IN_FIELD, IN_FIELD_TY);
      nRow2 := CDSet2.RecordCount;

      if Messagedlg('총 ' + IntToStr(nRow) + ' 명중 ' + IntToStr(nRow2) + ' 명의 ' + ed_Item.Text + ' 내용을' +
         ' 정말로 삭제하시겠습니까 ?', mtWarning, [mbYes, mbNo], 0) = mrNo then
      begin
         ed_PfmCnt.Text := '';
         Exit;
      end;

      try
         //// 프로시져의 내용을 소스 내부로 옮기자....굳이 프로시져로 갈 필요는 없을듯..
         Query1 := TADOQuery.Create(Application);
         Query1.Connection := GBDMS.ADOConnection1;
         //GBDMS.ADOConnection1.BeginTrans;
         with Query1 do
         begin
            Sql.Clear;
            if CheckBox1.Checked = False then
               Sql.Add(' UPDATE GBSALBCT SET  ')
            else
               Sql.Add(' UPDATE GBMOSALT SET  ');
            Sql.Add(IN_FIELD + ' =  NULL ');
            Sql.Add(' WHERE 1   =   1  ');
            if Trim(s_job_kind) <> '' then
               Sql.Add('   AND JOBTYPE1_CD = ISNULL( ' + '''' + s_job_kind + ''', JOBTYPE1_CD ) ');
            Sql.Add('   AND ( RTRIM(LTRIM(' + IN_FIELD + '))  IS NOT NULL ) ');
            {
                        if IN_FIELD_TY = 'N' then
                           Sql.Add('    AND (' + m_FIELDNAME + ' IS NOT NULL AND ' + m_FIELDNAME + ' <> 0)  ')
                        else if IN_FIELD_TY = 'C' then
                           Sql.Add('    AND (' + m_FIELDNAME + ' IS NOT NULL AND RTRIM(LTRIM(' + m_FIELDNAME +
                              ')) IS NOT NULL)  ');
            }

            if CheckBox1.Checked = False then
               Sql.Add('    AND  RTRIM(LTRIM(RET_DT)) IS NULL  ');
            if CheckBox1.Checked = True then
            begin
               Sql.Add('    AND  PY_DT = ''' + Trim(DateToStr2(DateTimePicker1.Date)) + '''  ');
            end;
            ExecSql;
         end;
         ed_ErrCnt.Text := IntToStr(nRow2);
         //GBDMS.ADOConnection1.CommitTrans;
         ShowMessage('일괄삭제되었습니다 !');
      except
         //ShowMessage('삭제오류가 발생되어 작업이 취소되었습니다 !');
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
      Query1.Free;
   end;
end;

procedure TGB1130S.rg_Proc_JobtypeClick(Sender: TObject);
var
   I, J: Integer;
begin
   {직종판단함수 Call}
   gJobtype := JobType1Check(rg_Proc_JobType.ItemIndex);

   stgd_Atrrb.Cells[0, 0] := '감사수당코드     ';
   stgd_Atrrb.Cells[1, 0] := '결근일수         ';
   stgd_Atrrb.Cells[2, 0] := '고교학자금구분   ';
   stgd_Atrrb.Cells[3, 0] := '교원공제구좌수   ';
   stgd_Atrrb.Cells[4, 0] := '교원공제대출금   ';
   stgd_Atrrb.Cells[5, 0] := '교원공제번호     ';
   stgd_Atrrb.Cells[6, 0] := '국민연금등급코드 ';
   stgd_Atrrb.Cells[7, 0] := '근태감봉구분     ';
   stgd_Atrrb.Cells[0, 1] := '근태감봉시작일자 ';
   stgd_Atrrb.Cells[1, 1] := '근태감봉종료일자 ';
   stgd_Atrrb.Cells[2, 1] := '근태기타근태코드1';
   stgd_Atrrb.Cells[3, 1] := '근태기타1시작일자';
   stgd_Atrrb.Cells[4, 1] := '근태기타1종료일자';
   stgd_Atrrb.Cells[5, 1] := '근태기타근태코드2';
   stgd_Atrrb.Cells[6, 1] := '근태기타근태코드3';
   stgd_Atrrb.Cells[7, 1] := '근태병가구분     ';
   stgd_Atrrb.Cells[0, 2] := '근태병가시작일자 ';
   stgd_Atrrb.Cells[1, 2] := '근태병가종료일자 ';
   stgd_Atrrb.Cells[2, 2] := '근태연수구분     ';
   stgd_Atrrb.Cells[3, 2] := '근태연수시작일자 ';
   stgd_Atrrb.Cells[4, 2] := '근태연수종료일자 ';
   stgd_Atrrb.Cells[5, 2] := '근태정직구분     ';
   stgd_Atrrb.Cells[6, 2] := '근태정직시작일자 ';
   stgd_Atrrb.Cells[7, 2] := '근태정직종료일자 ';
   stgd_Atrrb.Cells[0, 3] := '근태파견구분     ';
   stgd_Atrrb.Cells[1, 3] := '근태파견시작일자 ';
   stgd_Atrrb.Cells[2, 3] := '근태파견종료일자 ';
   stgd_Atrrb.Cells[3, 3] := '근태휴직구분     ';
   stgd_Atrrb.Cells[4, 3] := '근태휴직시작일자 ';
   stgd_Atrrb.Cells[5, 3] := '근태휴직종료일자 ';
   stgd_Atrrb.Cells[6, 3] := '기숙사비코드     ';
   stgd_Atrrb.Cells[7, 3] := '기술수당코드     ';
   stgd_Atrrb.Cells[0, 4] := '기타공제금액     ';
   stgd_Atrrb.Cells[1, 4] := '생휴공제         ';
   stgd_Atrrb.Cells[2, 4] := '기타공제코드1    ';
   stgd_Atrrb.Cells[3, 4] := '기타공제코드2    ';
   stgd_Atrrb.Cells[4, 4] := '기타공제코드3    ';
   stgd_Atrrb.Cells[5, 4] := '기타공제코드4    ';
   stgd_Atrrb.Cells[6, 4] := '기타공제코드5    ';
   stgd_Atrrb.Cells[7, 4] := '기타수당코드1    ';
   stgd_Atrrb.Cells[0, 5] := '기타수당코드2    ';
   stgd_Atrrb.Cells[1, 5] := '기타수당코드3    ';
   stgd_Atrrb.Cells[2, 5] := '기타수당코드4    ';
   stgd_Atrrb.Cells[3, 5] := '기타수당코드5    ';
   stgd_Atrrb.Cells[4, 5] := '기타지급1        ';
   stgd_Atrrb.Cells[5, 5] := '기타지급2        ';
   stgd_Atrrb.Cells[6, 5] := '내과임상회비코드 ';
   stgd_Atrrb.Cells[7, 5] := '노조회비코드     ';
   stgd_Atrrb.Cells[0, 6] := '단시간근무시간   ';
   stgd_Atrrb.Cells[1, 6] := '단시간시간외시간 ';
   stgd_Atrrb.Cells[2, 6] := '단시간주휴일수   ';
   stgd_Atrrb.Cells[3, 6] := '단퇴보험가입번호 ';
   stgd_Atrrb.Cells[4, 6] := '단퇴보험가입회사 ';
   stgd_Atrrb.Cells[5, 6] := '대우수당코드     ';
   stgd_Atrrb.Cells[6, 6] := '대학학자금       ';
   stgd_Atrrb.Cells[7, 6] := '반장수당코드     ';
   stgd_Atrrb.Cells[0, 7] := '배우자           ';
   stgd_Atrrb.Cells[1, 7] := '별정수당코드     ';
   stgd_Atrrb.Cells[2, 7] := '별정업무보조수당코드';
   stgd_Atrrb.Cells[3, 7] := '별정전문직수당코드';
   stgd_Atrrb.Cells[4, 7] := '별정직책수당코드 ';
   stgd_Atrrb.Cells[5, 7] := '부양가족         ';
   stgd_Atrrb.Cells[6, 7] := '비서수당코드     ';
   stgd_Atrrb.Cells[7, 7] := '세공제부양가족   ';
   stgd_Atrrb.Cells[0, 8] := '업무보조수당코드 ';
   stgd_Atrrb.Cells[1, 8] := '위험수당코드     ';
   stgd_Atrrb.Cells[2, 8] := '은행대출금코드   ';
   stgd_Atrrb.Cells[3, 8] := '의국회비코드     ';
   stgd_Atrrb.Cells[4, 8] := '의료보험증번호   ';
   stgd_Atrrb.Cells[5, 8] := '장기발전기금코드 ';
   stgd_Atrrb.Cells[6, 8] := '정산예치금       ';
   stgd_Atrrb.Cells[7, 8] := '정액수당코드     ';
   stgd_Atrrb.Cells[0, 9] := '주차요금코드     ';
   stgd_Atrrb.Cells[1, 9] := '중고학자금       ';
   stgd_Atrrb.Cells[2, 9] := '중학학자금구분   ';
   stgd_Atrrb.Cells[3, 9] := '직책수당코드     ';
   stgd_Atrrb.Cells[4, 9] := '출납수당코드     ';
   stgd_Atrrb.Cells[5, 9] := '테니스회비코드   ';
   stgd_Atrrb.Cells[6, 9] := '퇴직연금가입번호 ';
   stgd_Atrrb.Cells[7, 9] := '퇴직연금가입회사 ';
   stgd_Atrrb.Cells[0, 10] := '퇴직일자         ';
   stgd_Atrrb.Cells[1, 10] := '특근기타시간3    ';
   stgd_Atrrb.Cells[2, 10] := '특근기타시간4    ';
   stgd_Atrrb.Cells[3, 10] := '특근명절근무일수 ';
   stgd_Atrrb.Cells[4, 10] := '특근시간외근무시간';
   stgd_Atrrb.Cells[5, 10] := '특근야간근무시간 ';
   stgd_Atrrb.Cells[6, 10] := '특근통상야근     ';
   stgd_Atrrb.Cells[7, 10] := '특근휴근일수     ';
   stgd_Atrrb.Cells[0, 11] := '파견지구분       ';
   stgd_Atrrb.Cells[1, 11] := '함수회비코드     ';
   stgd_Atrrb.Cells[2, 11] := '협회비코드       ';
   stgd_Atrrb.Cells[3, 11] := '고용보험취득신고일  ';
   stgd_Atrrb.Cells[4, 11] := '고용보험상실신고일  ';
   stgd_Atrrb.Cells[5, 11] := '의료보험등급코드 ';
   stgd_Atrrb.Cells[6, 11] := '급여계좌번호    ';
   stgd_Atrrb.Cells[7, 11] := '호봉';
   stgd_Atrrb.Cells[0, 12] := '직책수당코드';
   stgd_Atrrb.Cells[1, 12] := '국민연금금액';
   stgd_Atrrb.Cells[2, 12] := '국민건강보험';
   stgd_Atrrb.Cells[3, 12] := '진료';
   stgd_Atrrb.Cells[4, 12] := '건강정산';
   stgd_Atrrb.Cells[5, 12] := '직급코드';
   stgd_Atrrb.Cells[6, 12] := '교원공제금액';
   stgd_Atrrb.Cells[7, 12] := '보건수당';
   stgd_Atrrb.Cells[0, 13] := '노동조합비';
   stgd_Atrrb.Cells[1, 13] := '중간정산1';
   stgd_Atrrb.Cells[2, 13] := '중간정산2';
   stgd_Atrrb.Cells[3, 13] := '효도휴가비';
   stgd_Atrrb.Cells[4, 13] := '고용보험';
   stgd_Atrrb.Cells[5, 13] := '실지급액';
   stgd_Atrrb.Cells[6, 13] := '보전일수';

   stgd_Fldnm.Cells[0, 0] := 'AUDT_ALWCD';
   stgd_Fldnm.Cells[1, 0] := 'ABS_DAYS';
   stgd_Fldnm.Cells[2, 0] := 'HIGH_CLS';
   stgd_Fldnm.Cells[3, 0] := 'TEACH_NUM';
   stgd_Fldnm.Cells[4, 0] := 'TEACH_LND';
   stgd_Fldnm.Cells[5, 0] := 'TEACH_NO';
   stgd_Fldnm.Cells[6, 0] := 'NPEN_GRCD';
   stgd_Fldnm.Cells[7, 0] := 'WK_CUT_CLS';
   stgd_Fldnm.Cells[0, 1] := 'WK_CUT_FDT';
   stgd_Fldnm.Cells[1, 1] := 'WK_CUT_TDT';
   stgd_Fldnm.Cells[2, 1] := 'WK_OTH1';
   stgd_Fldnm.Cells[3, 1] := 'WK_OTH1_FDT';
   stgd_Fldnm.Cells[4, 1] := 'WK_OTH1_TDT';
   stgd_Fldnm.Cells[5, 1] := 'WK_OTH2';
   stgd_Fldnm.Cells[6, 1] := 'WK_OTH3';
   stgd_Fldnm.Cells[7, 1] := 'WK_SIC_CLS';
   stgd_Fldnm.Cells[0, 2] := 'WK_SIC_FDT';
   stgd_Fldnm.Cells[1, 2] := 'WK_SIC_TDT';
   stgd_Fldnm.Cells[2, 2] := 'WK_EDU_CLS';
   stgd_Fldnm.Cells[3, 2] := 'WK_EDU_FDT';
   stgd_Fldnm.Cells[4, 2] := 'WK_EDU_TDT';
   stgd_Fldnm.Cells[5, 2] := 'WK_SSP_CLS';
   stgd_Fldnm.Cells[6, 2] := 'WK_SSP_FDT';
   stgd_Fldnm.Cells[7, 2] := 'WK_SSP_TDT';
   stgd_Fldnm.Cells[0, 3] := 'WK_PA_CLS';
   stgd_Fldnm.Cells[1, 3] := 'WK_PA_FDT';
   stgd_Fldnm.Cells[2, 3] := 'WK_PA_TDT';
   stgd_Fldnm.Cells[3, 3] := 'WK_SUS_CLS';
   stgd_Fldnm.Cells[4, 3] := 'WK_SUS_FDT';
   stgd_Fldnm.Cells[5, 3] := 'WK_SUS_TDT';
   stgd_Fldnm.Cells[6, 3] := 'DON_DEDCD';
   stgd_Fldnm.Cells[7, 3] := 'TECH_ALWCD';
   stgd_Fldnm.Cells[0, 4] := 'OTH_D_MN1';
   stgd_Fldnm.Cells[1, 4] := 'OTH_D_MN2';
   stgd_Fldnm.Cells[2, 4] := 'OTH1_DEDCD';
   stgd_Fldnm.Cells[3, 4] := 'OTH2_DEDCD';
   stgd_Fldnm.Cells[4, 4] := 'OTH3_DEDCD';
   stgd_Fldnm.Cells[5, 4] := 'OTH4_DEDCD';
   stgd_Fldnm.Cells[6, 4] := 'OTH5_DEDCD';
   stgd_Fldnm.Cells[7, 4] := 'OTH1_ALWCD';
   stgd_Fldnm.Cells[0, 5] := 'OTH2_ALWCD';
   stgd_Fldnm.Cells[1, 5] := 'OTH3_ALWCD';
   stgd_Fldnm.Cells[2, 5] := 'OTH4_ALWCD';
   stgd_Fldnm.Cells[3, 5] := 'OTH5_ALWCD';
   stgd_Fldnm.Cells[4, 5] := 'OTH_PY1';
   stgd_Fldnm.Cells[5, 5] := 'OTH_PY2';
   stgd_Fldnm.Cells[6, 5] := 'IMMI_DEDCD';
   stgd_Fldnm.Cells[7, 5] := 'UNFEE_DEDCD';
   stgd_Fldnm.Cells[0, 6] := 'OT_PTM_WTM';
   stgd_Fldnm.Cells[1, 6] := 'OT_PTM_OTM';
   stgd_Fldnm.Cells[2, 6] := 'OT_TM2';
   stgd_Fldnm.Cells[3, 6] := 'RINSU_NO';
   stgd_Fldnm.Cells[4, 6] := 'RINSU_CP';
   stgd_Fldnm.Cells[5, 6] := 'DWOO_ALWCD';
   stgd_Fldnm.Cells[6, 6] := 'UNIV_FEE';
   stgd_Fldnm.Cells[7, 6] := 'LDR_ALWCD';
   stgd_Fldnm.Cells[0, 7] := 'SPSE';
   stgd_Fldnm.Cells[1, 7] := 'SPEC_ALWCD';
   stgd_Fldnm.Cells[2, 7] := 'SP_P_ALWCD';
   stgd_Fldnm.Cells[3, 7] := 'SP_E_ALWCD';
   stgd_Fldnm.Cells[4, 7] := 'SP_C_ALWCD';
   stgd_Fldnm.Cells[5, 7] := 'SPRT';
   stgd_Fldnm.Cells[6, 7] := 'SEC_ALWCD';
   stgd_Fldnm.Cells[7, 7] := 'DTAX_SPRT';
   stgd_Fldnm.Cells[0, 8] := 'PRMT_ALWCD';
   stgd_Fldnm.Cells[1, 8] := 'DNGR_ALWCD';
   stgd_Fldnm.Cells[2, 8] := 'BNKLN_DEDCD';
   stgd_Fldnm.Cells[3, 8] := 'DOCT_DEDCD';
   stgd_Fldnm.Cells[4, 8] := 'CAREINS_NO';
   stgd_Fldnm.Cells[5, 8] := 'LFUND_DEDCD';
   stgd_Fldnm.Cells[6, 8] := 'DEPOSIT';
   stgd_Fldnm.Cells[7, 8] := 'FXMN_ALWCD';
   stgd_Fldnm.Cells[0, 9] := 'PARKI_DEDCD';
   stgd_Fldnm.Cells[1, 9] := 'TEEN_FEE';
   stgd_Fldnm.Cells[2, 9] := 'MIDDLE_CLS';
   stgd_Fldnm.Cells[3, 9] := 'DUTY_ALWCD';
   stgd_Fldnm.Cells[4, 9] := 'MNTR_ALWCD';
   stgd_Fldnm.Cells[5, 9] := 'TENI_DEDCD';
   stgd_Fldnm.Cells[6, 9] := 'RET_PEN_NO';
   stgd_Fldnm.Cells[7, 9] := 'RET_PEN_CP';
   stgd_Fldnm.Cells[0, 10] := 'RET_DT';
   stgd_Fldnm.Cells[1, 10] := 'OT_TM3';
   stgd_Fldnm.Cells[2, 10] := 'OT_TM4';
   stgd_Fldnm.Cells[3, 10] := 'OT_TM1';
   stgd_Fldnm.Cells[4, 10] := 'OT_OVR_TM';
   stgd_Fldnm.Cells[5, 10] := 'OT_NGT_TM';
   stgd_Fldnm.Cells[6, 10] := 'OT_NORMAL';
   stgd_Fldnm.Cells[7, 10] := 'OT_HOL_WK';
   stgd_Fldnm.Cells[0, 11] := 'PA_PL_CLS';
   stgd_Fldnm.Cells[1, 11] := 'HAMSU_DEDCD';
   stgd_Fldnm.Cells[2, 11] := 'ASCN_DEDCD';
   stgd_Fldnm.Cells[3, 11] := 'GO_GAIN_DT';
   stgd_Fldnm.Cells[4, 11] := 'GO_LOSE_DT';
   stgd_Fldnm.Cells[5, 11] := 'WK_ABS_CLS';
   stgd_Fldnm.Cells[6, 11] := 'PY_BOOK_1';
   stgd_Fldnm.Cells[7, 11] := 'NEW_PYSTEP';
   stgd_Fldnm.Cells[0, 12] := 'DUTY_ALWCD';
   stgd_Fldnm.Cells[1, 12] := 'NPEN_MONY';
   stgd_Fldnm.Cells[2, 12] := 'SPARE_2';
   stgd_Fldnm.Cells[3, 12] := 'PYSTEP_DTE';
   stgd_Fldnm.Cells[4, 12] := 'OTH_D_MN1';
   stgd_Fldnm.Cells[5, 12] := 'POSRK_CD';
   stgd_Fldnm.Cells[6, 12] := 'TEACH_MN';
   stgd_Fldnm.Cells[7, 12] := 'WOBO_MN';
   stgd_Fldnm.Cells[0, 13] := 'UNFEE_DED';
   stgd_Fldnm.Cells[1, 13] := 'RET_M_NY';
   stgd_Fldnm.Cells[2, 13] := 'RET_M_NY2';
   stgd_Fldnm.Cells[3, 13] := 'TVAC_BON';
   stgd_Fldnm.Cells[4, 13] := 'EMP_INS';
   stgd_Fldnm.Cells[5, 13] := 'NETINCOM';
   stgd_Fldnm.Cells[6, 13] := 'CLNC_ACT_YN';

   stgd_FldTy.Cells[0, 0] := 'C';
   stgd_FldTy.Cells[1, 0] := 'N';
   stgd_FldTy.Cells[2, 0] := 'C';
   stgd_FldTy.Cells[3, 0] := 'N';
   stgd_FldTy.Cells[4, 0] := 'N';
   stgd_FldTy.Cells[5, 0] := 'S';
   stgd_FldTy.Cells[6, 0] := 'C';
   stgd_FldTy.Cells[7, 0] := 'C';
   stgd_FldTy.Cells[0, 1] := 'C';
   stgd_FldTy.Cells[1, 1] := 'C';
   stgd_FldTy.Cells[2, 1] := 'C';
   stgd_FldTy.Cells[3, 1] := 'C';
   stgd_FldTy.Cells[4, 1] := 'C';
   stgd_FldTy.Cells[5, 1] := 'C';
   stgd_FldTy.Cells[6, 1] := 'C';
   stgd_FldTy.Cells[7, 1] := 'C';
   stgd_FldTy.Cells[0, 2] := 'C';
   stgd_FldTy.Cells[1, 2] := 'C';
   stgd_FldTy.Cells[2, 2] := 'C';
   stgd_FldTy.Cells[3, 2] := 'C';
   stgd_FldTy.Cells[4, 2] := 'C';
   stgd_FldTy.Cells[5, 2] := 'C';
   stgd_FldTy.Cells[6, 2] := 'C';
   stgd_FldTy.Cells[7, 2] := 'C';
   stgd_FldTy.Cells[0, 3] := 'C';
   stgd_FldTy.Cells[1, 3] := 'C';
   stgd_FldTy.Cells[2, 3] := 'C';
   stgd_FldTy.Cells[3, 3] := 'C';
   stgd_FldTy.Cells[4, 3] := 'C';
   stgd_FldTy.Cells[5, 3] := 'C';
   stgd_FldTy.Cells[6, 3] := 'C';
   stgd_FldTy.Cells[7, 3] := 'C';
   stgd_FldTy.Cells[0, 4] := 'N';
   stgd_FldTy.Cells[1, 4] := 'N';
   stgd_FldTy.Cells[2, 4] := 'C';
   stgd_FldTy.Cells[3, 4] := 'C';
   stgd_FldTy.Cells[4, 4] := 'C';
   stgd_FldTy.Cells[5, 4] := 'C';
   stgd_FldTy.Cells[6, 4] := 'C';
   stgd_FldTy.Cells[7, 4] := 'C';
   stgd_FldTy.Cells[0, 5] := 'C';
   stgd_FldTy.Cells[1, 5] := 'C';
   stgd_FldTy.Cells[2, 5] := 'C';
   stgd_FldTy.Cells[3, 5] := 'C';
   stgd_FldTy.Cells[4, 5] := 'N';
   stgd_FldTy.Cells[5, 5] := 'N';
   stgd_FldTy.Cells[6, 5] := 'C';
   stgd_FldTy.Cells[7, 5] := 'C';
   stgd_FldTy.Cells[0, 6] := 'N';
   stgd_FldTy.Cells[1, 6] := 'N';
   stgd_FldTy.Cells[2, 6] := 'N';
   stgd_FldTy.Cells[3, 6] := 'C';
   stgd_FldTy.Cells[4, 6] := 'C';
   stgd_FldTy.Cells[5, 6] := 'C';
   stgd_FldTy.Cells[6, 6] := 'N';
   stgd_FldTy.Cells[7, 6] := 'C';
   stgd_FldTy.Cells[0, 7] := 'C';
   stgd_FldTy.Cells[1, 7] := 'C';
   stgd_FldTy.Cells[2, 7] := 'C';
   stgd_FldTy.Cells[3, 7] := 'C';
   stgd_FldTy.Cells[4, 7] := 'C';
   stgd_FldTy.Cells[5, 7] := 'N';
   stgd_FldTy.Cells[6, 7] := 'C';
   stgd_FldTy.Cells[7, 7] := 'N';
   stgd_FldTy.Cells[0, 8] := 'C';
   stgd_FldTy.Cells[1, 8] := 'C';
   stgd_FldTy.Cells[2, 8] := 'C';
   stgd_FldTy.Cells[3, 8] := 'C';
   stgd_FldTy.Cells[4, 8] := 'C';
   stgd_FldTy.Cells[5, 8] := 'C';
   stgd_FldTy.Cells[6, 8] := 'N';
   stgd_FldTy.Cells[7, 8] := 'C';
   stgd_FldTy.Cells[0, 9] := 'C';
   stgd_FldTy.Cells[1, 9] := 'N';
   stgd_FldTy.Cells[2, 9] := 'C';
   stgd_FldTy.Cells[3, 9] := 'C';
   stgd_FldTy.Cells[4, 9] := 'C';
   stgd_FldTy.Cells[5, 9] := 'C';
   stgd_FldTy.Cells[6, 9] := 'C';
   stgd_FldTy.Cells[7, 9] := 'C';
   stgd_FldTy.Cells[0, 10] := 'C';
   stgd_FldTy.Cells[1, 10] := 'N';
   stgd_FldTy.Cells[2, 10] := 'N';
   stgd_FldTy.Cells[3, 10] := 'N';
   stgd_FldTy.Cells[4, 10] := 'N';
   stgd_FldTy.Cells[5, 10] := 'N';
   stgd_FldTy.Cells[6, 10] := 'N';
   stgd_FldTy.Cells[7, 10] := 'N';
   stgd_FldTy.Cells[0, 11] := 'C';
   stgd_FldTy.Cells[1, 11] := 'C';
   stgd_FldTy.Cells[2, 11] := 'C';
   stgd_FldTy.Cells[3, 11] := 'C';
   stgd_FldTy.Cells[4, 11] := 'C';
   stgd_FldTy.Cells[5, 11] := 'C';
   stgd_FldTy.Cells[6, 11] := 'C';
   stgd_FldTy.Cells[7, 11] := 'C';
   stgd_FldTy.Cells[0, 12] := 'C';
   stgd_FldTy.Cells[1, 12] := 'N';
   stgd_FldTy.Cells[2, 12] := 'N';
   stgd_FldTy.Cells[3, 12] := 'C';
   stgd_FldTy.Cells[4, 12] := 'N';
   stgd_FldTy.Cells[5, 12] := 'C';
   stgd_FldTy.Cells[6, 12] := 'N';
   stgd_FldTy.Cells[7, 12] := 'N';
   stgd_FldTy.Cells[0, 13] := 'N';
   stgd_FldTy.Cells[1, 13] := 'C';
   stgd_FldTy.Cells[2, 13] := 'C';
   stgd_FldTy.Cells[3, 13] := 'N';
   stgd_FldTy.Cells[4, 13] := 'N';
   stgd_FldTy.Cells[5, 13] := 'N';
   stgd_FldTy.Cells[6, 13] := 'C';
end;

procedure TGB1130S.FormShow(Sender: TObject);
begin
   {{ TODO : 전체적인 그리드 및 각 필드에 대한 정보 변경요 }
   rg_Proc_JobtypeClick(Sender);
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSALBCT1130                                |
//#|      Description     : 급여기본정보테이블을 조회한다.1130T에서 필요함      |
//#|      Relational Table: GBSALBCT                                            |
//#|      AUTHOR          : 야정호2                                             |
//#+----------------------------------------------------------------------------+

procedure TGB1130S.CDDataSet_CDSet1_Open_Procedure(m_JOBTYPE1_CD: string);
begin
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT  ID,  SSN, RINSU_CP, RINSU_NO, RET_PEN_CP, RET_PEN_NO,   ');
      Sql.Add('          PYBON_CLS, OTH_CLS FROM GBSALBCT                        ');
      Sql.Add('  WHERE  1   =   1  ');
      if Trim(m_JOBTYPE1_CD) <> '' then
         Sql.Add('    AND JOBTYPE1_CD = ISNULL(' + '''' + m_JOBTYPE1_CD + ''',JOBTYPE1_CD)  ');
      Sql.Add('    AND RTRIM(LTRIM(RET_DT)) IS NULL  ');
      Open;
   end;
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSALBCT1131                                |
//#|      Description     : 급여기본정보테이블을 조회한다.1130T에서 필요함      |
//#|      Relational Table: GBSALBCT                                            |
//#|      AUTHOR          : 야정호2                                             |
//#+----------------------------------------------------------------------------+

procedure TGB1130S.CDDataSet_CDSet2_Open_Procedure(m_JOBTYPE1_CD, m_FIELDNAME, FieldType: string);
begin
   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT  ID,  SSN, RINSU_CP, RINSU_NO, RET_PEN_CP, RET_PEN_NO,   ');
      if CheckBox1.Checked = False then
         Sql.Add('          PYBON_CLS, OTH_CLS FROM GBSALBCT                        ')
      else
         Sql.Add('          PYBON_CLS, OTH_CLS FROM GBMOSALT                        ');
      Sql.Add('  WHERE  1   =   1  ');
      if Trim(m_JOBTYPE1_CD) <> '' then
         Sql.Add('    AND JOBTYPE1_CD = ISNULL(' + '''' + m_JOBTYPE1_CD + ''',JOBTYPE1_CD)  ');
      if FieldType = 'N' then
         Sql.Add('    AND (' + m_FIELDNAME + ' IS NOT NULL AND ' + m_FIELDNAME + ' <> 0)  ')
      else if FieldType = 'C' then
         Sql.Add('    AND (' + m_FIELDNAME + ' IS NOT NULL AND RTRIM(LTRIM(' + m_FIELDNAME + ')) IS NOT NULL)  ');

      if CheckBox1.Checked = False then
         Sql.Add('    AND  RTRIM(LTRIM(RET_DT)) IS NULL  ');
      Memo1.Text := sQL.Text;
      Open;
   end;
end;

procedure TGB1130S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if memo1.Visible = False then
      begin
         Memo1.Visible := True;
         Panel10.Visible := True;
      end
      else
      begin
         memo1.Visible := False;
         Panel10.Visible := False;
      end;
   end;
end;

end.

