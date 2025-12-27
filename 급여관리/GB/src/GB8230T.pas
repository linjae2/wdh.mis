unit GB8230T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin, Db,
   DBClient, FileCtrl, QUICKRPT, Printers, ADODB, //sButtonControl,  sCustomButton,
   GradRoundBtn, RzPanel, RzRadGrp;

type
   TGB8230S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Label11: TLabel;
      ed_Id: TEdit;
      DS1: TDataSource;
      Label5: TLabel;
      sped_Year: TSpinEdit;
      Label2: TLabel;
      stgd_List: TStringGrid;
      Panel3: TPanel;
      Label1: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Label22: TLabel;
      Label23: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      Label27: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      Label30: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      Label33: TLabel;
      Label34: TLabel;
      Label35: TLabel;
      Label36: TLabel;
      Label37: TLabel;
      Label38: TLabel;
      Label39: TLabel;
      Label40: TLabel;
      Label41: TLabel;
      Label42: TLabel;
      Label43: TLabel;
      Label44: TLabel;
      pn_Desc: TPanel;
      CDSet1: TADOQuery;
      StatusBar1: TStatusBar;
      Memo1: TMemo;
      Label3: TLabel;
      SpinEdit1: TSpinEdit;
      SpinEdit2: TSpinEdit;
    rg_File1: TRadioGroup;
    RzPanel1: TRzPanel;
    rg_File: TRzRadioGroup;
    bbt_Exit: TBitBtn;
    bbt_8230R: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Add_Id: TBitBtn;
    bbt_Del_Id: TBitBtn;
    bbt_AllDel: TBitBtn;
    ed_NM: TEdit;
    AQuery: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_Exit1Click(Sender: TObject);
      procedure bbt_8230R1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure ed_IdExit(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_Add_Id1Click(Sender: TObject);
      procedure bbt_Del_Id1Click(Sender: TObject);
      procedure Label1Click(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
   private
      { Private declarations }
      procedure CDDataSet_CDSet1_Open_Procedure(m_ID: string);
      procedure prQueryRet;
      function fn_SameId_Check(Id: string): Boolean;
      procedure Preview_CDDataSet_CDSet2_Open_Procedure(ID, PY_YR, FPY_MM, LPY_MM: string);
   public
      m_RowIndex: Integer;
      { Public declarations }
   end;

var
   GB8230S: TGB8230S;

implementation

uses GB8230B, mUtils, GBDMT, GASPLHT,comfunc, GB1112T;

{$R *.DFM}

procedure TGB8230S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB8230S := nil;
   Action := caFree;
end;

procedure TGB8230S.bbt_Exit1Click(Sender: TObject);
begin
   // 폼을 닫는다.
   GB8230S.Close;
end;

procedure TGB8230S.bbt_8230R1Click(Sender: TObject);
var
   i: Integer;
   sDate: string;
begin
   if Length(Trim(stgd_List.Cells[1, 1])) = 0 then
   begin
      ShowMessage('먼저 개인에 대하여 조회하여 주십시요!');
      Exit;
   end;

   {system-date를 가져와서 레포트에 찍는 루틴}
   GBDMS.CDSet_Sysdate.Active := True;
   sDate := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GBDMS.CDSet_Sysdate.Active := False;

   GB8230R := TGB8230R.Create(Application);
   GB8230R.QuickRep1.PreviewInitialState := wsMaximized;
   GB8230R.qrlb_Y.Caption := sped_Year.Text + '년';
   GB8230R.qrlb_Sysdate.Caption := sDate;

   if (Sender as TBitBtn).Name = 'bbt_8230R' then
   begin
      if MessageDlg('인쇄 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;

      try
         sysDelay(1);
         for i := 1 to stgd_List.RowCount - 1 do
         begin
            if Length(Trim(stgd_List.Cells[1, i])) = 0 then
               Continue;

            try
               Preview_CDDataSet_CDSet2_Open_Procedure(stgd_List.Cells[1, i], sped_Year.Text, SpinEdit1.Text,
                  SpinEdit2.Text);
               if GB8230R.CDSet2.RecordCount > 0 then
               begin
                  m_RowIndex := i;
                  GB8230R.QuickRep1.Print;
               end;
            except
            end;
         end;
      finally
         GB8230R.Close;
      end;
   end
   else
   begin
      if stgd_List.Cells[1, stgd_List.Row] = '' then
         Exit;

      m_RowIndex := stgd_List.Row;

      Preview_CDDataSet_CDSet2_Open_Procedure(stgd_List.Cells[1, stgd_List.Row], sped_Year.Text, SpinEdit1.Text,
         SpinEdit2.Text);


      if GB8230R.CDSet2.RecordCount < 1 then
      begin
         ShowMessage('자료가 없습니다.');
         Exit;
      end;

      GB8230R.QuickRep1.Preview;

      GB8230R.Close;
   end;
end;

procedure TGB8230S.FormCreate(Sender: TObject);
begin
   stgd_List.Cells[1, 0] := '개인번호';
   stgd_List.Cells[2, 0] := '성명';
   stgd_List.Cells[3, 0] := '주민등록번호';
   stgd_List.Cells[4, 0] := '입사일';
   stgd_List.Cells[5, 0] := '직종';
   stgd_List.Cells[6, 0] := '직급';
//   stgd_List.Cells[7, 0] := '호봉';
   stgd_List.Cells[7, 0] := '부서';
   stgd_List.Cells[8, 0] := '은행구좌번호';
   stgd_List.Cells[9, 0] := '배부장';
end;

procedure TGB8230S.ed_IdExit(Sender: TObject);
begin
{   if (Length(Trim(ed_Id.Text)) > 0) and (Length(Trim(ed_Id.Text)) < 7) then
   begin
      MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      ed_ID.SelectAll;
      ed_Id.SetFocus;
   end;
}
end;

procedure TGB8230S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
//   if (key = vk_Return) and (Length(Trim(ed_Id.Text)) = 7) then
{
   IF (key = vk_Return)  THEN
   BEGIN

    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GBDMS.ADOConnection1;

     With AQuery Do
      Begin
         Close;
         SQL.Clear;
         SQL.Add('  SELECT  ID, NM                                       ');
         SQL.Add('  FROM    GAINSAMT                                     ');
         SQL.Add('  where ((ID =''' + Trim(ed_Id.TEXT) + ''' ) or        ');
         SQL.Add('         (NM =''' + Trim(ed_Id.TEXT) + ''' ) )         ');
         Open;
         first;
        if AQuery.RecordCount > 0 then
          begin
          ed_Id.Text :=AQuery.FieldByName('ID').AsString;
          ed_NM.Text :=AQuery.FieldByName('NM').AsString;
          end
        else
          begin
          showmessage('해당 사번 또는 성명으로 존재하는 직원이 없습니다.');
          exit;
          end;
      End;
        AQuery.Close;
        AQuery.Free;

    TRy
    if fn_SameId_Check(ed_ID.Text) then
      begin
         Exit;
      end;
      prQueryRet;
    FInally
       ed_ID.SelectAll;
       ed_ID.SetFocus;
    ENd;
   END;
}
     if (Key = vk_Return) and (Length(Trim(ed_Id.Text)) > 0) then
     begin
          GB1112S := TGB1112S.Create(Self);
          try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               GB1112S := TGB1112S.Create(Application);
               with GB1112S.CDSetnm do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT * FROM GAINSAMT                            ');
                    Sql.Add(' WHERE ((ID =' + '''' + Trim(ed_Id.Text) + ''') or ');
                    Sql.Add('       (NM =' + '''' + Trim(ed_Id.Text) + ''') )   ');
                    Open;
               end;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;

          if GB1112S.CDSetnm.IsEmpty then
          begin
               ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
                    '인사마스터에 없습니다 !');
               GB1112S.Free;
               Exit;
          end;
                //동명이인이 없을경우 조회한다
          if ( GB1112S.CDSetnm.RecordCount = 1 ) then
          begin
              ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
              ed_Nm.Text := GB1112S.CDSetnmNM.Value;
              GB1112S.Free;
              bbt_Add_Id1Click(Sender);
              Exit;
          end;
              //동명이인이 있을 경우 화면을 띄운다
          if GB1112S.ShowModal = mrOk then
          begin
               ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
               ed_Nm.Text := GB1112S.CDSetnmNM.Value;
               GB1112S.Free;
          end;
          bbt_Add_Id1Click(Sender);
     end;

end;

procedure TGB8230S.prQueryRet;
var
   n_Row, n_Error: Integer;
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      CDDataSet_CDSet1_Open_Procedure(ed_ID.Text);

      if CDSet1.RecordCount < 1 then
      begin
         bbt_Add_Id.Enabled := False;
         ShowMessage('해당 자료가 없습니다');
         Exit;
      end;

      if stgd_List.RowCount <> 2 then
         stgd_List.RowCount := stgd_List.RowCount + 1
      else
      begin
         if Length(stgd_List.Cells[1, 1]) <> 0 then
            stgd_List.RowCount := stgd_List.RowCount + 1;
      end;

      n_Row := stgd_List.RowCount - 1;
      with CDSet1 do
      begin
         stgd_List.Cells[1, n_Row] := FieldByName('ID').AsString;
         stgd_List.Cells[2, n_Row] := FieldByName('NM').AsString;
         stgd_List.Cells[3, n_Row] := Copy(FieldByName('SSN').AsString, 1, 6) + '-' +
            Copy(FieldByName('SSN').AsString, 7, Length(FieldByName('SSN').AsString));
         if Length(FieldByName('IN_HOSPI_DT').AsString) = 8 then
            stgd_List.Cells[4, n_Row] := InsertBar(FieldByName('IN_HOSPI_DT').AsString);
         stgd_List.Cells[5, n_Row] := FieldByName('JOBTYPE_NAME').AsString;
         //stgd_List.Cells[5,n_Row] := FieldByName('JOBTYPE_CD').AsString;
         stgd_List.Cells[6, n_Row] := FieldByName('POSRK_NAME').AsString;
         //stgd_List.Cells[6,n_Row] := FieldByName('POSRK_CD').AsString;
//         stgd_List.Cells[7, n_Row] := FieldByName('NEW_PYSTEP').AsString;
         //stgd_List.Cells[8,n_Row] := FieldByName('COST_UNT_CD').AsString; //부서
         stgd_List.Cells[7, n_Row] := FieldByName('DEPT_NAME').AsString; //부서
         stgd_List.Cells[8, n_Row] := FieldByName('PY_BOOK_1').AsString; //은행구좌번호
         stgd_List.Cells[9, n_Row] := FieldByName('SPSE').AsString + ' ' + //배우자
         FieldByName('DTAX_SPRT').AsString + ' ' + //세공제부양가족
         FieldByName('SPRT').AsString; //부양가족
      end;
      bbt_Add_Id.Enabled := True;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB8230S.bbt_Add_Id1Click(Sender: TObject);
begin
   if Length(Trim(ed_Id.Text)) = 7 then
   begin
      try
         if fn_SameId_Check(ed_ID.Text) then
         begin
            Exit;
         end;

         prQueryRet;
      finally
         ed_ID.SelectAll;
         ed_ID.SetFocus;
      end;
   end;
end;

function TGB8230S.fn_SameId_Check(Id: string): Boolean;
var
   i: Integer;
   chk: Boolean;
begin
   chk := False;
   for i := 1 to stgd_List.RowCount - 1 do
   begin
      if stgd_List.Cells[1, i] = Id then
      begin
         ShowMessage('이미 추가한 개인번호입니다 !');
         chk := True;
         stgd_List.Row := i;
         Break;
      end;
   end;

   if chk then
      fn_SameId_Check := True
   else
      fn_SameId_Check := False;
end;

procedure TGB8230S.bbt_Del_Id1Click(Sender: TObject);
var
   i: Integer;
begin
   with stgd_List do
   begin
      if (Sender as TBitBtn).Name = 'bbt_Del_Id' then
      begin {개인 삭제}
         if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
            Exit;

         if Length(Cells[1, Row]) = 0 then
            Exit;

         // 첫번째 행이면
         if (RowCount = 2) and (Length(Cells[1, 1]) = 0) then
         begin
            Exit;
         end
         else if (RowCount = 2) and (Length(Cells[1, 1]) <> 0) then
         begin
            Rows[RowCount - 1].Clear;
            Exit;
         end;

         // 행을 위로 옮기고 마지막행을 clear하고 행수를 줄인다.
         for i := Row + 1 to RowCount - 1 do
         begin
            Rows[i - 1] := Rows[i];
         end;
         Rows[RowCount - 1].Clear;
         RowCount := RowCount - 1;
      end
      else
      begin {모두 삭제}
         if MessageDlg('모두 삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
            Exit;
         RowCount := 2;
         Rows[1].Clear;
      end;
   end;
end;

procedure TGB8230S.Label1Click(Sender: TObject);
begin
   pn_Desc.Caption := (Sender as TLabel).Hint;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBSALBCT8230                                |
#|      Description     : 급여기본정보테이블을 조회한다.8230T에서 필요함 |
#|      Relational Table: GBSALBCT                                            |
#|      AUTHOR          : 야정호                                              |
#+----------------------------------------------------------------------------+}

procedure TGB8230S.CDDataSet_CDSet1_Open_Procedure(m_ID: string);
begin
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('   SELECT   A.ID,           /* Y */ /*개인번호*/ ');
      Sql.Add('            A.NM,           /*성명*/             ');
      Sql.Add('            A.SSN,          /*주민등록번호*/     ');
      Sql.Add('            A.IN_HOSPI_DT,  /*입사일자*/         ');
      Sql.Add('            A.JOBTYPE_CD,   /*직종코드*/         ');
      Sql.Add('            B.JOBTYPE_NAME,   /*직종코드*/         ');
      Sql.Add('            A.POSRK_CD,     /*직급코드*/         ');
      Sql.Add('            B.POSRK_NAME,     /*직급코드*/         ');
      Sql.Add('            A.NEW_PYSTEP,   /*최신호봉*/         ');
      Sql.Add('            A.COST_UNT_CD,  /*부서*/             ');
      Sql.Add('            B.DEPT_NAME,  /*부서*/             ');
      Sql.Add('            A.PY_BOOK_1,    /*은행구좌번호*/     ');
      Sql.Add('            A.SPSE,         /*배우자*/           ');
      Sql.Add('            A.DTAX_SPRT,    /*세공제부양가족*/   ');
      Sql.Add('            A.SPRT,         /*부양가족*/         ');
      Sql.Add('            A.ROLD_SPRT,    /*경로부양*/         ');
      Sql.Add('            A.CRIPPLE,      /*장애자*/           ');
      Sql.Add('            A.F_HUSEH,                           ');
      Sql.Add('            A.NO_HOUSE,                          ');
      Sql.Add('            A.DINCME_D                           ');
      Sql.Add('   FROM  GBSALBCT A,GAINSAMT_VIEW B            ');
      Sql.Add('   WHERE 1  =  1  ');
      Sql.Add('     AND  A.ID *= B.ID ');
      if Trim(m_ID) <> '' then
         Sql.Add('     AND  A.ID = ' + '''' + Trim(m_ID) + '''     ');
      memo1.Text := '';
      memo1.Text := Sql.Text;
      Open;
   end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT8230                                |
#|      Description     : 월별급여테이블을 조회한다.                          |
#|                        개인 급여 및 각종수당, 세금공제 명세서              |
#|      Relational Table: GBMOSALT                                            |
#|      AUTHOR          : 야정호/수정자 김대현                                |
#+----------------------------------------------------------------------------+}

procedure TGB8230S.Preview_CDDataSet_CDSet2_Open_Procedure(ID, PY_YR, FPY_MM, LPY_MM: string);
var
   FMT, LMT: string;
   s_todate,s_todate_1: string;
begin
   if StrtoInt(FPY_MM) < 10 then
      FMT := '0' + FPY_MM
   else
      FMT := FPY_MM;
   if StrtoInt(LPY_MM) < 10 then
      LMT := '0' + LPY_MM
   else
      LMT := LPY_MM;

 s_todate_1  := Trim(PY_YR) + LMT+'01'  ;
 s_todate :=   Copy(getBeForeMonth('1', (s_todate_1)),1,6)+ '01';

   with GB8230R.CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('  SELECT  SUBSTRING(PY_DT,5,2)	PY_DT               ');
      Sql.Add('         ,PY_DT           PY_DT1                   ');
      Sql.ADD('         ,isnull(PYMT_HUND   , 0 )  PYMT_HUND      '); //본봉100%
      Sql.ADD('         ,isnull(PYMT_BON    , 0 )  PYMT_BON       '); //본봉
      Sql.ADD('         ,isnull(DUTY_ALW    , 0 )  DUTY_ALW       '); //직책수당
      Sql.ADD('         ,isnull(JOB_ALW     , 0 )  JOB_ALW        '); //직무수당
      Sql.ADD('         ,isnull(TRT_ALW     , 0 )  TRT_ALW        '); //진료수당
      Sql.ADD('         ,isnull(PRTRT_ALW   , 0 )  PRTRT_ALW      '); //선택진료수당
      Sql.ADD('         ,isnull(TECH_ALW    , 0 )  TECH_ALW       '); //기술수당
      Sql.ADD('         ,isnull(JD_ALW      , 0 )  JD_ALW         '); //전담수당
      Sql.ADD('         ,isnull(MNTR_ALW    , 0 )  MNTR_ALW       '); //출납수당
      Sql.ADD('         ,isnull(SPEC_ALW    , 0 )  SPEC_ALW       '); //별정수당
      Sql.ADD('         ,isnull(AUDT_ALW    , 0 )  AUDT_ALW       '); //감사수당
      Sql.ADD('         ,isnull(SEC_ALW     , 0 )  SEC_ALW        '); //비서수당
      Sql.ADD('         ,isnull(LDR_ALW     , 0 )  LDR_ALW        '); //반장수당
      Sql.ADD('         ,isnull(FXMN_ALW    , 0 )  FXMN_ALW       '); //정액수당
      Sql.ADD('         ,isnull(LTERM_ALW   , 0 )  LTERM_ALW      '); //장기근속수당
      Sql.ADD('         ,isnull(LVSPRT_ALW  , 0 )  LVSPRT_ALW     '); //가계보조수당
      Sql.ADD('         ,isnull(MEAL_SPRT_M , 0 )  MEAL_SPRT_M    '); //급식보조비
      Sql.ADD('         ,isnull(TRAF_SPRT_M , 0 )  TRAF_SPRT_M    '); //교통보조비
      Sql.ADD('         ,isnull(FAMLY_ALW   , 0 )  FAMLY_ALW      '); //가족수당
      Sql.ADD('         ,isnull(DNGR_ALW    , 0 )  DNGR_ALW       '); //위험수당
      Sql.ADD('         ,isnull(DWOO_ALW    , 0 )  DWOO_ALW       '); //대우수당
      Sql.ADD('         ,isnull(OTH1_ALW    , 0 )  OTH1_ALW       '); //대민업무지원비
      Sql.ADD('         ,isnull(OTH2_ALW    , 0 )  OTH2_ALW       '); //보건수당
      Sql.ADD('         ,isnull(OTH3_ALW    , 0 )  OTH3_ALW       '); //기타수당
      Sql.ADD('         ,isnull(OTH5_ALW    , 0 )  OTH5_ALW       '); //장애인진료수당
      Sql.ADD('         ,isnull(BNS_ALW     , 0 )  BNS_ALW        '); //상여수당
      Sql.ADD('         ,isnull(SDAY_ALW    , 0 )  SDAY_ALW       '); //행사지원수당
      Sql.ADD('         ,isnull(OTHER_PY1   , 0 )  OTHER_PY1      '); //감정수당
      Sql.ADD('         ,(isnull(OTHER_PY2  , 0 ) + isnull(BOOK_MAGA, 0 ))  OTHER_PY2  '); //기타지급
      Sql.ADD('         ,isnull(TEEN_FEE    , 0 )  TEEN_FEE       '); //중고학자금
      Sql.ADD('         ,isnull(UNIV_SPRT   , 0 )  UNIV_SPRT      '); //대학학비보조
      Sql.ADD('         ,isnull(PRMT_ALW    , 0 )  PRMT_ALW       '); //업무보조비
      Sql.ADD('         ,isnull(HOLI_ALW    , 0 )  HOLI_ALW       '); //휴일근무수당
      Sql.ADD('         ,isnull(OT_ALW      , 0 )  OT_ALW         '); //시간외수당
      Sql.ADD('         ,isnull(NGT_ALW     , 0 )  NGT_ALW        '); //야간근무수당
      Sql.ADD('         ,isnull(NNGT_ALW    , 0 )  NNGT_ALW       '); //통상야근수당
      Sql.ADD('         ,isnull(PTM_PTMPY   , 0 )  PTM_PTMPY      '); //단시간시간급
      Sql.ADD('         ,isnull(PTM_OTPY    , 0 )  PTM_OTPY       '); //단시간ＯＴ수당
      Sql.ADD('         ,isnull(COO_TRT_ALW , 0 )  COO_TRT_ALW    '); //야간가산금
      Sql.ADD('         ,isnull(BNS         , 0 )  BNS            '); //상여금
      Sql.ADD('         ,isnull(SPC_BNS     , 0 )  SPC_BNS        '); //특별상여금
      Sql.ADD('         ,isnull(PTRAIN_MN   , 0 )  PTRAIN_MN      '); //가계지원비
      Sql.ADD('         ,isnull(ATT_ALW     , 0 )  ATT_ALW        '); //정근수당
      Sql.ADD('         ,isnull(INCNTIV     , 0 )  INCNTIV        '); //성과급
      Sql.ADD('         ,isnull(NOREST_ALW  , 0 )  NOREST_ALW     '); //연월차수당
      Sql.ADD('         ,isnull(WFARE_ALW   , 0 )  WFARE_ALW      '); //선택적복지수당
      Sql.ADD('         ,isnull(OTH_WFARE   , 0 )  OTH_WFARE      '); //선택적복지초과
      Sql.ADD('         ,isnull(OTHER_PY3   , 0 )  OTHER_PY3      '); //급여조정액
      Sql.ADD('         ,(isnull(PY_GATAX_C , 0 ) + isnull(BNS_GATAX_C, 0) )  PAY_GATAX    '); //'갑근세징수액
      Sql.ADD('         ,(isnull(PY_RES_TAX , 0 ) + isnull(BNS_RES_TAX, 0) )  PAY_RES_TAX  '); //'급여주민세
      Sql.ADD('         ,isnull(JAEH_SVG    , 0 )   JAEH_SVG      '); //재형저축
      Sql.ADD('         ,isnull(WKER_SVG    , 0 )   WKER_SVG      '); //근로자장기저축
      Sql.ADD('         ,isnull(RURAL_TAX   , 0 )   RURAL_TAX     '); //농어촌특별세
      Sql.ADD('         ,isnull(EXEMPT      , 0 )   EXEMPT        '); //비과세
      Sql.ADD('         ,isnull(TEACH_MN    , 0 )   TEACH_MN      '); //교원공제금
      Sql.ADD('         ,isnull(TEACH_LND   , 0 )   TEACH_LND     '); //교원공제대출
      Sql.ADD('         ,isnull(NPEN_MONY   , 0 )   NPEN_MONY     '); //국민연금
      Sql.ADD('         ,isnull(CAREINS_MN  , 0 )   CAREINS_MN    '); //건강보험료전체
      Sql.ADD('         ,isnull(SPARE_1     , 0 )   SPARE_1       '); //장기요양보험
      Sql.ADD('         ,isnull(SPARE_2     , 0 )   SPARE_2       '); //건강보험료
      Sql.ADD('         ,isnull(VILBNK_RPY  , 0 )   VILBNK_RPY    '); //마을금고상환
      Sql.ADD('         ,isnull(UNFEE_DED   , 0 )   UNFEE_DED     '); //노조회비
      Sql.ADD('         ,isnull(DON_DED     , 0 )   DON_DED       '); //기숙사비
      Sql.ADD('         ,isnull(LFUND_DED   , 0 )   LFUND_DED     '); //장기발전기금
      Sql.ADD('         ,isnull(ASCN_DED    , 0 )   ASCN_DED      '); //간호협회비
      Sql.ADD('         ,isnull(HAMSU_DED   , 0 )   HAMSU_DED     '); //함수회비
      Sql.ADD('         ,isnull(PARKI_DED   , 0 )   PARKI_DED     '); //주차요금
      Sql.ADD('         ,isnull(BNKLN_DED   , 0 )   BNKLN_DED     '); //은행대출상환
      Sql.ADD('         ,isnull(DONAT_MONY  , 0 )   DONAT_MONY    '); //기부금
      Sql.ADD('         ,isnull(OTH_TENNIS  , 0 )   OTH_TENNIS    '); //의치과회비
      Sql.ADD('         ,isnull(OTH_INLAB   , 0 )   OTH_INLAB     '); //정산예치금
      Sql.ADD('         ,isnull(EMP_INS     , 0 )   EMP_INS       '); //고용보험
      Sql.ADD('         ,isnull(INDI_INS    , 0 )   INDI_INS      '); //산재보험
      Sql.ADD('         ,isnull(D_MONY_SUM  , 0 )   D_MONY_SUM    '); //공제액계
      Sql.ADD('         ,isnull(PY_T_SUM    , 0 )   PY_T_SUM      '); //급여총액
      Sql.ADD('         ,isnull(NETINCOM    , 0 )   NETINCOM      '); //실수령액
      Sql.ADD('         ,isnull(CREDIT_FS   , 0 )   CREDIT_FS     '); //채권가압류
      Sql.ADD('         ,isnull(ONWTCH_MN   , 0 )   ONWTCH_MN     '); //당직비
      Sql.ADD('         ,isnull(TVAC_BON    , 0 )   TVAC_BON      '); //효도휴가비
      Sql.ADD('         ,isnull(STVAC_BON   , 0 )   STVAC_BON     '); //효도휴가비
      Sql.ADD('         ,isnull(RSRCH_ALW   , 0 )   RSRCH_ALW     '); //연구보조비
      Sql.ADD('         ,isnull(NT_TEACH_S  , 0 )   NT_TEACH_S    '); //국고교원보조
      Sql.ADD('         ,isnull(FX_EDU_S    , 0 )   FX_EDU_S      '); //정액교육지원비
      Sql.ADD('         ,isnull(TEXT_RSRCH  , 0 )   TEXT_RSRCH    '); //교재연구비
      Sql.ADD('         ,isnull(PROF_RSRCH  , 0 )   PROF_RSRCH    '); //교수직연구비
      Sql.ADD('         ,isnull(PROF_DENBN  , 0 )   PROF_DENBN    '); //교수직치과성과급
      Sql.ADD('         ,isnull(TVAC_WKALW  , 0 )   TVAC_WKALW    '); //명절근무수당
      Sql.ADD('         ,isnull(SP_C_ALW    , 0 )   SP_C_ALW      '); //별정직책수당
      Sql.ADD('         ,isnull(SP_P_ALW    , 0 )   SP_P_ALW      '); //별정업무보조수당
      Sql.ADD('         ,isnull(SP_E_ALW    , 0 )   SP_E_ALW      '); //별정전문직수당
      Sql.ADD('         ,isnull(NORMAL_SAL  , 0 )   NORMAL_SAL    '); //통상임금
      Sql.ADD('         ,isnull(OTH_D_MN2   , 0 )   OTH_D_MN2     '); //생휴공제
      Sql.ADD('         ,isnull(OTH_D_MN1   , 0 )   OTH_D_MN1     '); //기타공제1
      Sql.ADD('         ,isnull(DEPOSIT     , 0 )   DEPOSIT       '); //정산예치금
      Sql.ADD('         ,isnull(OTH_DR      , 0 )   OTH_DR        '); //차액보전금
      Sql.ADD('         ,isnull(NPEN_DCSN   , 0 )   NPEN_DCSN     '); //연차수당
      Sql.ADD('         ,isnull(CON_TRT_ALW , 0 )   CON_TRT_ALW   ');
      Sql.ADD('         ,isnull(UNFEE_MN    , 0 )   UNFEE_MN      '); //노동기금
      Sql.ADD('         ,isnull(RETCOM_ALW  , 0 )   RETCOM_ALW    '); //정산갑근
      Sql.ADD('         ,isnull(RETCOM_D_MN , 0 )   RETCOM_D_MN   '); //정산주민
      Sql.ADD('         ,isnull(EM_DANG_ALW , 0 )   EM_DANG_ALW   '); //1월갑근
      Sql.ADD('         ,isnull(HEALTH_ALW  , 0 )   HEALTH_ALW    '); //보육수당
      Sql.ADD('         ,isnull(IM_DANG_ALW , 0 )   IM_DANG_ALW   '); //1월주민
      Sql.ADD('         ,isnull(INCENTIVE   , 0 )   INCENTIVE     '); //격려금
      Sql.ADD('         ,isnull(SELF_DEVELOP, 0 )   SELF_DEVELOP  '); //자기개발비

      Sql.Add('    FROM GBMOSALT                           ');

// 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
// rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여 Backup ~
{
      if rg_file.ItemIndex = 0 then
         Sql.Add('    FROM GBMOSALT                           ')
      else if rg_file.ItemIndex = 1 then
         Sql.Add('    FROM GBSASOCT                           ')
      else
         Sql.Add('    FROM GBCAMOSALT                         ');
}
// 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
// rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여 ~ Backup 

      Sql.Add('   WHERE 1   =  1                              ');
      Sql.Add('     AND  (PY_DT >= ' + '''' + Trim(PY_YR) + FMT + '01'' ');
      Sql.Add('     AND   PY_DT < ' + '''' + Trim(s_todate) + ''') ');

// 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
// rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여 Start~
      if rg_file.ItemIndex = 0 then
         Sql.Add('   AND PY_CD = ''1''                        ')
      else if rg_file.ItemIndex = 1 then
         Sql.Add('   AND PY_CD = ''2''                        ')
      else
         Sql.Add('   AND PY_CD = ''3''                        ');
// 2021.01.15 오성진샘 ...GB2102S-직종별 급여상여 계산 처리 화면의 지급코드 구분별로 조회되도록 요청
// rg_file.ItemIndex = 0 : 일반급여, rg_file.ItemIndex = 1 : 특별급여, rg_file.ItemIndex = 2 : 소급분급여  End.

      if Trim(ID) <> '' then
      Sql.Add('     AND  ID = ' + '''' + Trim(ID) + '''        ');
      Sql.Add('   ORDER BY 2                                   ');

      memo1.Text := '';
      memo1.Text := Sql.Text;
      Open;
   end;
end;

procedure TGB8230S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB8230S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
   GBDMS.CDSet_Sysdate.Active := False;
end;

end.

