unit GB9805T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, RzPanel, DBCtrls, ComCtrls, GradRoundBtn, ExtCtrls,
  DB, ADODB, Grids, BaseGrid, AdvGrid, DBAdvGrid, RzRadGrp, AdvCGrid;

type
  TGB9805S = class(TForm)
    pn_1: TPanel;
    GradRoundBtn1: TGradRoundBtn;
    GradRoundBtn3: TGradRoundBtn;
    GradRoundBtn6: TGradRoundBtn;
    dtp_Pay_Dt: TDateTimePicker;
    dblcbx_Pycd: TDBLookupComboBox;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    RzPanel6: TRzPanel;
    ed_Id: TEdit;
    bbt_Id_Insert: TGradRoundBtn;
    bbt_Id_Delete: TGradRoundBtn;
    bbt_Clear: TGradRoundBtn;
    GradRoundBtn2: TGradRoundBtn;
    StatusBar1: TStatusBar;
    Bevel1: TBevel;
    DBAdvGrid1: TDBAdvGrid;
    DS2: TDataSource;
    CDSet2: TADOQuery;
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
    CDSet2SSN: TStringField;
    CDSet2NORMAL_SAL: TBCDField;
    CDSet2DAY_SAL: TBCDField;
    CDSet2Ca_No: TStringField;
    Label1: TLabel;
    CDSet_End: TADOQuery;
    CDSet_EndEND_COUNT: TIntegerField;
    DS_End: TDataSource;
    rg_JobType: TRzRadioGroup;
    RzPanel3: TRzPanel;
    Memo1: TMemo;
    ListBox1: TListBox;
    CDset_id: TADOQuery;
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
    DS_Id: TDataSource;
    AdvColumnGrid1: TAdvColumnGrid;
    CdSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure GradRoundBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GradRoundBtn3Click(Sender: TObject);
    procedure CDSet2AfterOpen(DataSet: TDataSet);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure ed_IdExit(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GradRoundBtn2Click(Sender: TObject);
    procedure GradRoundBtn6Click(Sender: TObject);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure rg_JobTypeClick(Sender: TObject);
  private
    { Private declarations }
     ROW_CNT: string;
     ITEM_LIST: Variant;
     gJobtype: string; {처리 직종을 위한 변수}

     procedure Open_CDSet2_Procedure(ADT: string; aQry: TAdoQuery);
     procedure InitGrid(aGrid: TAdvColumnGrid);
     procedure DispEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

     function  IsExistInList(ID: String): Boolean;
     function  RtnJobType(Idx: Integer): String;

  public
    { Public declarations }
  end;

var
  GB9805S: TGB9805S;

implementation

uses GBDMT, mUtils, GASPLHT, comfunc, gbn_p_ja_01, gbx_p_ja_01;

{$R *.dfm}

procedure TGB9805S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9805S := nil;
   Action := caFree;
end;

procedure TGB9805S.GradRoundBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGB9805S.FormShow(Sender: TObject);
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

   InitGrid(AdvColumnGrid1);
end;


procedure TGB9805S.Open_CDSet2_Procedure(ADT: string; aQry: TAdoQuery);
var
   B_Month: string;
begin
   B_Month := ADT;
//   B_Month := Copy(Get_Pay_Before_Month(ADT), 1, 6);
   {직종판단}

   gJobtype := RtnJobType(rg_JobType.ItemIndex);
{
  SELECT   /*개인번호        */            A.ID,                     
           /*직종코드        */            B.JOBTYPE_CD,             
           /*성명            */            B.NM,                     
           /*주민등록번호    */            B.SSN,                    
           /*직종구분        */            B.JOBTYPE1_CD,            
           /*직급코드        */            B.POSRK_CD,               
           /*최신호봉        */            B.NEW_PYSTEP,             
           /*책임회계단위코드*/            B.COST_UNT_CD,            
           /*입사일자        */            B.IN_HOSPI_DT,            
                                           NORMAL_SAL,               
           FLOOR((NORMAL_SAL / 209 * 8 * 1.5) * 0.1) * 10  DAY_SAL
  FROM GAPWKSTT A,
       GBSALBCT B,                                                  
       (                                                             
          SELECT ID,SUM(NORMAL_SAL) NORMAL_SAL FROM GBMOSALT         
           WHERE PY_DT     = '20091231'         
           AND JOBTYPE1_CD = '1'              
            GROUP BY ID  ) C                                         
 WHERE JOBTYPE1_CD  = '1'                      
    AND  YR = '2009'             
    AND  A.ID = B.ID                                                 
    AND  A.ID *= C.ID                                                
    AND  B.RET_DT IS NULL                                            
    ORDER BY A.ID  

}
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT   /*개인번호        */            A.ID,                   ');
      Sql.Add('           /*직종코드        */            B.JOBTYPE_CD,           ');
      Sql.Add('           /*성명            */            B.NM,                   ');
      Sql.Add('           /*주민등록번호    */            B.SSN,                  ');
      Sql.Add('           /*직종구분        */            B.JOBTYPE1_CD,          ');
      Sql.Add('                                           D.DEPT_NM COST_UNT_NM,  ');
      Sql.Add('           /*책임회계단위코드*/            B.COST_UNT_CD,          ');
      Sql.Add('                                           E.CODNAME CU_DUTYP_NM,  ');
      Sql.Add('           /*직급코드        */            B.POSRK_CD,             ');
      Sql.Add('           /*입사일자        */            B.IN_HOSPI_DT,          ');
      Sql.Add('                                           NORMAL_SAL,             ');
      Sql.Add('           FLOOR((NORMAL_SAL / 209 * 8 * 1.5) * 0.1) * 10  DAY_SAL ');
      Sql.Add('  FROM GAPWKSTT A,                                                 ');
      Sql.Add('       GBSALBCT B,                                                 ');
      Sql.Add('       (                                                           ');
      Sql.Add('          SELECT ID,SUM(NORMAL_SAL) NORMAL_SAL FROM GBMOSALT       ');
      Sql.Add('           WHERE PY_DT =  '     + '''' + Trim(B_Month) + '''       ');
      Sql.Add('           AND JOBTYPE1_CD = '  + '''' + gJobtype + '''            ');
      Sql.Add('            GROUP BY ID  ) C,                                      ');
      Sql.Add('       CCDEPART D,                                                 ');
      Sql.Add('       (   SELECT CCD, CODNAME                                     ');
      Sql.Add('             FROM CCCODEST                                         ');
      Sql.Add('            WHERE CODEGUBN = ''007'' ) E                           ');
      Sql.Add(' WHERE JOBTYPE1_CD  = ' + '''' + gJobtype + '''                    ');
      if gJobtype = '2' then
         Sql.Add('    AND  B.JOBTYPE_CD = ''97''                                  ');
      Sql.Add('    AND  YR = ' + '''' + Trim(Copy(B_Month, 1, 4)) + '''           ');
      if Trim(ed_Id.Text) <> '' then
         Sql.Add('    AND  A.ID = ' + QuotedStr(ed_id.Text) + '                   ');
      Sql.Add('    AND  A.ID = B.ID                                               ');
      Sql.Add('    AND  A.ID *= C.ID                                              ');
      Sql.Add('    AND  B.RET_DT IS NULL                                          ');
      Sql.Add('    AND  B.COST_UNT_CD *= D.DEPT_CD                                ');
      Sql.Add('    AND  B.POSRK_CD    *= E.CCD                                    ');
      Sql.Add('    AND  LEN(A.ID)      = 7                                        ');
      Sql.Add('    ORDER BY A.ID                                                  ');


      Open;
   end;
end;

procedure TGB9805S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := 2;
end;

procedure TGB9805S.DispEmpList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
////////////////
{
 SELECT   /*개인번호        */            A.ID,
          /*직종코드        */            B.JOBTYPE_CD,
          /*성명            */            B.NM,
          /*주민등록번호    */            B.SSN,
          /*직종구분        */            B.JOBTYPE1_CD,
          /*직급코드        */            B.POSRK_CD,
          /*최신호봉        */            B.NEW_PYSTEP,
          /*책임회계단위코드*/            B.COST_UNT_CD,
          /*입사일자        */            B.IN_HOSPI_DT,
                                          NORMAL_SAL,
          FLOOR((NORMAL_SAL / 209 * 8 * 1.5) * 0.1) * 10  DAY_SAL
}
////////////////////////


   if aQry.RecordCount < 1 then exit;

   aGrid.RowCount := aQry.RecordCount + 1;

   aQry.First;
   for i:=0 to aQry.RecordCount-1 do
   begin
      aGrid.Cells[1, i+1] := aQry.FieldByName('ID').AsString;
      aGrid.Cells[2, i+1] := aQry.FieldByName('NM').AsString;
      aGrid.Cells[3, i+1] := aQry.FieldByName('POSRK_NM').AsString;
      aGrid.Cells[4, i+1] := aQry.FieldByName('IN_HOSPI_DT').AsString;
      aGrid.Cells[5, i+1] := aQry.FieldByName('COST_UNT_NM').AsString;
      aGrid.Cells[6, i+1] := FormatFloat('#,##0', aQry.FieldByName('NORMAL_SAL').AsInteger);
      aGrid.Cells[7, i+1] := FormatFloat('#,##0', aQry.FieldByName('DAY_SAL').AsInteger);

      aQry.Next;
   end;

end;

function  TGB9805S.IsExistInList(ID: String): Boolean;
var
  i: Integer;
begin
   Result := False;
   if Trim(ID) = '' then exit;

   for i:=0 to AdvColumnGrid1.RowCount-1 do
   begin
      if AnsiCompareText(Trim(ID), Trim(AdvColumnGrid1.Cells[1,i+1])) = 0 then
      begin
         Result := True;
         exit;
      end;
   end;
end;

function  TGB9805S.RtnJobType(Idx: Integer): String;
begin
   Result := '1';

   case Idx of
      0: Result := '1';
      1: Result := '6';
   end;
end;

procedure TGB9805S.GradRoundBtn3Click(Sender: TObject);
var
  rc: Double;
  ipay_dt, ipay_cd, ikita, iid_wk: string;
  ijobtype1_cd: string;
  Cnt: Integer;
  msg_str1: string;
  i: Integer;
begin
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        : gba_sel_GBMOSALT2100_END                            |
   //#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
   //#|                        급여 마감처리 확인 작업                             |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
//   if not CDSet2.Active then
//      exit;

   with CdSet1 do
   begin
      try
         Screen.Cursor := crSQLWait;
         Sql.Clear;
         Sql.Add(' SELECT COUNT(*)   END_COUNT          ');
         Sql.Add('   FROM GBMOSALT                      ');
         Sql.Add('  WHERE PY_DT =:PY_DT_IN              ');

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

   if CdSet1.FieldByName('END_COUNT').AsInteger > 0 then
   begin
      MessageDlg('이미 마감처리된 자료입니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   Cnt := 0;
   ITEM_LIST := VarArrayCreate([0, 0], VarOleStr);

   for i:=0 to AdvColumnGrid1.RowCount-1 do
   begin
      if Trim(AdvColumnGrid1.Cells[2, i+1]) = '' then Continue;

      ITEM_LIST[Cnt] := Trim(AdvColumnGrid1.Cells[2, i+1]);
      Inc(Cnt);
   end;

   ROW_CNT := IntToStr(Cnt);

   if rg_JobType.ItemIndex < 0 then
   begin
      MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
      Exit;
   end;

   {직종판단}
   gJobtype     := RtnJobType(rg_JobType.ItemIndex);
   ijobtype1_cd := gJobtype;

   ipay_dt := DateToStr2(dtp_Pay_Dt.Date);
   if Trim(dblcbx_Pycd.Text) = '' then
      ipay_cd := '%'
   else
      ipay_cd := dblcbx_Pycd.KeyValue;

   iid_wk := s_UserId; //작업자

   if Cnt > 0 then
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                    dblcbx_Pycd.Text + '조건으로 ' + #13 +
                    ROW_CNT + '명의 개인별 연월차를 계산하시겠습니까?',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end
   else
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                    dblcbx_Pycd.Text + '조건으로 ' + #13 +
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

      rc := gbn_calc01_ja_proc(ipay_dt,
                               ipay_cd,
                               gJobtype,
                               ikita,
                               ROW_CNT, // 처리할 개인번호 갯수
                               ITEM_LIST, // 처리할 개인번호 배열
                               iid_wk,
                               memo1);

   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

   if rc <= 0 then
      ShowMessage('생성된 연월차 내역이 없습니다.' + #13 + '확인하십시요.')
   else {생성되었다면}
      showmessage(FloatToStr(rc) + ' 건 생성하였습니다.');
end;

procedure TGB9805S.CDSet2AfterOpen(DataSet: TDataSet);
begin
   if DataSet.RecordCount > 0 then
   begin
      bbt_Id_Delete.Enabled := not bbt_Id_Delete.Enabled;
      bbt_Clear.Enabled     := not bbt_Id_Delete.Enabled;
   end;
end;

procedure TGB9805S.CDSet2CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('Ca_No').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGB9805S.ed_IdExit(Sender: TObject);
begin
   if Trim(ed_Id.Text) <> '' then
   begin
      if (Length(ed_Id.Text) > 0) and
         (Length(ed_Id.Text) < 7) then
      begin
         MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
         ed_Id.Clear;
         ed_Id.SetFocus;
      end;
   end;
end;

procedure TGB9805S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(ed_Id.Text) = 7) then
      bbt_Id_InsertClick(Sender);
end;

procedure TGB9805S.GradRoundBtn2Click(Sender: TObject);
begin
   InitGRid(AdvColumnGrid1);
   Open_CDSet2_Procedure(DateToStr2(dtp_Pay_Dt.dateTime), CdSet1);
   DispEmpList(CdSet1, AdvColumnGrid1);
end;

procedure TGB9805S.GradRoundBtn6Click(Sender: TObject);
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
         Sql.Add('   FROM GBMOSALT                      ');
         Sql.Add(' WHERE PY_DT =:PY_DT_IN               ');

         if Trim(dblcbx_Pycd.Text) <> '' then
            Sql.Add('    AND PY_CD =:PY_CD_IN           ');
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

   if rg_Jobtype.ItemIndex < 0 then
   begin
      MessageDlg('직종을 선택하십시요', mtWarning, [mbOK], 0);
      Exit;
   end;

   {처리대상 직종 판단-mUtils.pas}
   gJobtype := RtnJobType(rg_JobType.ItemIndex);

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

   i_option := '1';

   if (CDSet2.Active) then {개인별처리가 Active}
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' +
                    rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                    dblcbx_Pycd.Text + #13 +
                    ROW_CNT + '명의 ' + '개인별 세금을 계산하시겠습니까?',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end
   else
   begin
      if MessageDlg(DateToStr(dtp_Pay_Dt.Date) + ' ' +
                     rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                     dblcbx_Pycd.Text +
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
      rc := gbx_calc01_proc_ja(oerrmsg, //var oerrmsg: String;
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

procedure TGB9805S.bbt_Id_InsertClick(Sender: TObject);
var
   i, j: Integer;
begin
   if Length(ed_Id.Text) < 7 then
   begin
      ShowMessage('개인번호 7자리를 정확히 입력하십시요');
      Exit;
   end;

   {직종판단}
   gJobtype := RtnJobType(rg_JobType.ItemIndex);

   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 급여기본정보테이블을 조회한다.- GB2100T에서 필요    |
   //#|      Relational Table: GBSALBCT                                            |
   //#+----------------------------------------------------------------------------+
   with CdSet1 do
   begin
      try
         Screen.Cursor := crSqlWait;
         Sql.Clear;
         Sql.Add('  SELECT   /*개인번호        */         A.ID,                        ');
         Sql.Add('           /*직종코드        */         A.JOBTYPE_CD,                ');
         Sql.Add('           /*성명            */         A.NM,                        ');
         Sql.Add('           /*주민등록번호    */         A.SSN,                       ');
         Sql.Add('           /*직종구분        */         A.JOBTYPE1_CD,               ');
         Sql.Add('           /*직급코드        */         A.POSRK_CD,                  ');
         Sql.Add('           /*직급코드        */         C.CODNAME       POSRK_NM,    ');
         Sql.Add('           /*최신호봉        */         A.NEW_PYSTEP,                ');
         Sql.Add('           /*책임회계단위코드*/         A.COST_UNT_CD,               ');
         Sql.Add('           /*책임회계단위코드*/         B.DEPT_CD       COST_UNT_NM, ');
         Sql.Add('           /*입사일자        */         A.IN_HOSPI_DT                ');
         Sql.Add('  FROM GBSALBCT A,                                                   ');
         Sql.Add('       CCDEPART B,                                                   ');
         Sql.Add('       (SELECT CCD, CODNAME                                          ');
         Sql.Add('          FROM CCCODEST                                              ');
         Sql.Add('         WHERE CODEGUBN = ''007'')   C                               ');
         Sql.Add('  WHERE A.ID = ' + '''' + Trim(ed_Id.Text) + '''                     ');
         Sql.Add('    AND A.JOBTYPE1_CD  = ' + '''' + gJobtype + '''                   ');
         Sql.Add('    AND A.COST_UNT_CD *= B.DEPT_CD                                   ');
         Sql.Add('    AND A.POSRK_CD    *= C.CCD                                       ');


         Memo1.Text := '';
         Memo1.Text := Sql.Text;
         Open;
      finally
         Screen.Cursor := crArrow;
      end;
   end;

   if CdSet1.RecordCount < 1 then
   begin
      ShowMessage('급여기본정보에 해당 직원이 없거나' + #13 + '선택하신 직종에 없는 개인번호입니다');
      Exit;
   end
   else
   begin
      if IsExistInList(ed_Id.Text) then
      begin
         ShowMessage('같은 값이 존재합니다.');
         exit;
      end;

      if (Trim(AdvColumnGrid1.Cells[2, AdvColumnGrid1.RowCount-1]) <> '') then
         AdvColumnGrid1.RowCount := AdvColumnGrid1.RowCount + 1;

      AdvColumnGrid1.Cells[1, AdvColumnGrid1.RowCount-1] := IntToStr(AdvColumnGrid1.RowCount-1);
      AdvColumnGrid1.Cells[2, AdvColumnGrid1.RowCount-1] := CdSet1.FieldByName('ID').AsString;
      AdvColumnGrid1.Cells[3, AdvColumnGrid1.RowCount-1] := CdSet1.FieldByName('NM').AsString;
      AdvColumnGrid1.Cells[4, AdvColumnGrid1.RowCount-1] := CdSet1.FieldByName('POSRK_NM').AsString;
      AdvColumnGrid1.Cells[5, AdvColumnGrid1.RowCount-1] := Copy(CdSet1.FieldByName('IN_HOSPI_DT').AsString,1,4) + '-' +
                                                            Copy(CdSet1.FieldByName('IN_HOSPI_DT').AsString,5,2) + '-' +
                                                            Copy(CdSet1.FieldByName('IN_HOSPI_DT').AsString,7,2);
      AdvColumnGrid1.Cells[6, AdvColumnGrid1.RowCount-1] := CdSet1.FieldByName('COST_UNT_NM').AsString;
      AdvColumnGrid1.Cells[7, AdvColumnGrid1.RowCount-1] := '0';
      AdvColumnGrid1.Cells[8, AdvColumnGrid1.RowCount-1] := '0';

   end;
   bbt_Id_Delete.Enabled := True;
   bbt_Clear.Enabled := True;

   ed_Id.SetFocus;
   ed_Id.SelectAll;
end;

procedure TGB9805S.bbt_Id_DeleteClick(Sender: TObject);
begin
   if MessageDlg(Format('%s(%s)내역을 삭제하시겠습니까?, ',[AdvColumnGrid1.Cells[3,AdvColumnGrid1.Row],
                                                            AdvColumnGrid1.Cells[2,AdvColumnGrid1.Row]]),
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   if AdvColumnGrid1.Row = 1 then
   begin
      AdvColumnGrid1.ClearRows(AdvColumnGrid1.Row, 1);
      bbt_Id_Delete.Enabled := False;
      bbt_Clear.Enabled := False;
   end
   else
      AdvColumnGrid1.RemoveRows(AdvColumnGrid1.Row, 1);
end;

procedure TGB9805S.bbt_ClearClick(Sender: TObject);
begin
   bbt_Id_Delete.Enabled := False;
   bbt_Clear.Enabled := False;
end;

procedure TGB9805S.rg_JobTypeClick(Sender: TObject);
begin
   if CDSet2.Active then
   begin
      CDSet_Id.Active := False;
      CDSet2.Active   := False;
   end;
end;

end.
