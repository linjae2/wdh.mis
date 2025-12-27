unit GB9020T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, ExtCtrls, Buttons, Spin, Grids, UltraGrid, DBGridEH,
   Db, DBClient, DBSumLst, Variants, ADODB, DBGrids, Excels, ImgList,
   GradRoundBtn, sButtonControl, sCustomButton; //sButtonControl, sCustomButton,
   //sBitBtn;

type
   TGB9020S = class(TForm)
      Svdlg_File: TSaveDialog;
      DS1: TDataSource;
      pn_Progress: TPanel;
      lb_Save: TLabel;
      lb_Sort: TLabel;
      lb_Query: TLabel;
      ani_Save: TAnimate;
      ProgressBar1: TProgressBar;
      ani_Sort: TAnimate;
      ani_Query: TAnimate;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      gbx_9020: TGroupBox;
      gbx_Dept: TGroupBox;
      Label4: TLabel;
      cbx_CostNm: TComboBox;
      rg_Find_Condition: TRadioGroup;
      gbx_Nm: TGroupBox;
      Label3: TLabel;
      ed_Nm: TEdit;
      gbx_Id: TGroupBox;
      lb_Id: TLabel;
      ed_Id: TEdit;
      rg_Jobtype1: TRadioGroup;
      DBGridEH1: TDBGridEH;
      lbx_Error: TListBox;
      GroupBox1: TGroupBox;
      Label5: TLabel;
      ed_SaveFile: TEdit;
      Label6: TLabel;
      Label7: TLabel;
      sped_Year1: TSpinEdit;
      gbx_3301B: TGroupBox;
      Label8: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      cbx_Jobtype_Cd: TCheckBox;
      cbx_Nm: TCheckBox;
      pn_Seq1: TPanel;
      pn_Seq2: TPanel;
      pn_Seq3: TPanel;
      cbx_New_Pystep: TCheckBox;
      cbx_Ssn: TCheckBox;
      GroupBox2: TGroupBox;
      Label9: TLabel;
      Label13: TLabel;
      st_YMVAC_OCCR: TStaticText;
    st_CMVAC_OCCR: TStaticText;
      Label15: TLabel;
      st_YMVAC_USE: TStaticText;
      DBSL_Result: TDBSumList;
      Label19: TLabel;
      Label20: TLabel;
      st_YMVAC_PYDY: TStaticText;
      st_YRVAC_PYDY: TStaticText;
      Label22: TLabel;
      dtp_NorestDt: TDateTimePicker;
      bbt_Prize: TBitBtn;
      StatusBar1: TStatusBar;
      CDSet_Cnt: TADOQuery;
      CDSet1Ca_Serial: TStringField;
      CDSet1YR: TStringField;
      CDSet1NM: TStringField;
      CDSet1ID: TStringField;
      CDSet1SSN: TStringField;
      CDSet1Lu_JobNm: TStringField;
      CDSet1Lu_PosrkNm: TStringField;
      CDSet1Lu_CostUntNm: TStringField;
      CDSet1YMVAC_OCCR: TIntegerField;
      CDSet1YRVAC_OCCR: TIntegerField;
      CDSet1A_YRV_OCCR: TIntegerField;
      CDSet1PRVAC_OCCR: TIntegerField;
      CDSet1YMVAC_USE: TIntegerField;
      CDSet1YRVAC_USE: TIntegerField;
      CDSet1A_YRV_USE: TIntegerField;
      CDSet1YMVAC_PYDY: TIntegerField;
      CDSet1YRVAC_PYDY: TIntegerField;
      CDSet1A_YRV_PYDY: TIntegerField;
      CDSet1EDIT_DT: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1PY_T_SUM: TFloatField;
      CDSet1NOREST_ALW: TFloatField;
      CDSet1NETINCOM: TFloatField;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDSet_CntCCOUNT: TIntegerField;
      Memo1: TMemo;
      CDSet1TIME: TBCDField;
      AdvExcel1: TAdvExcel;
      bbt_Act: TGradRoundBtn;
      ImageList1: TImageList;
    CDSet1C_YRV_OCCR: TIntegerField;
    CDSet1CRVAC_OCCR: TIntegerField;
    CDSet1CMVAC_OCCR: TIntegerField;
    CDSet1CBOAC_OCCR: TIntegerField;
    bbt_Query: TsBitBtn;
    bbt_Exit: TsBitBtn;
    bbt_Cancel: TsBitBtn;
    bbt_Preview: TsBitBtn;
    BitBtn1: TsBitBtn;
    bbt_Insert: TsBitBtn;
    bbt_Delete: TsBitBtn;
    bbt_Save: TsBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_ActClick(Sender: TObject);
      procedure ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
      procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure rg_Find_ConditionClick(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure bbt_InsertClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure CDSet1IDChange(Sender: TField);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
      procedure cbx_Jobtype_CdClick(Sender: TObject);
      procedure bbt_CancelClick(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure DBSL_ResultSumListChanged(Sender: TObject);
      procedure bbt_PrizeClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
   private
      { Private declarations }
      Index_String, SeqCaption, SeqName, iResult: string; {출력순서를 받기위한 변수}
      gJobtype: string; {직종 체크용 변수}
      st_DeptCd: TStringList;
   public
      { Public declarations }
   end;

var
   GB9020S: TGB9020S;

implementation

uses GBDMT, mUtils, GASPLHT, P9010_F, GB9020B, PCLASS2;

{$R *.DFM}

procedure TGB9020S.FormShow(Sender: TObject);
begin
   Index_String := '';
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year1.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   dtp_NorestDt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.CDSet_Sysdate.Active := False;
   st_DeptCd := TStringList.Create;
   with GBDMS.CDSet098 do
   begin
      Active := True;
      First;
      while not Eof do
      begin
         cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;
   cbx_CostNm.ItemIndex := 0;
   if GBDMS.Lockup_Query.Active = False then
      GBDMS.Lockup_Query.Active := true;
end;

procedure TGB9020S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes:
               begin
                  Post;
               end;
            mrCancel: Cancel;
         end;
end;

procedure TGB9020S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9020S := nil;
   Action := caFree;
end;

procedure TGB9020S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   Close;
end;

procedure TGB9020S.bbt_ActClick(Sender: TObject);
var
   rc: longint;
   oerrmsg: string;
   oerrorid: Variant;
   iact_yy, iid_wk: string;
   slText: TStringList;
begin

   iact_yy := sped_Year1.Text; //이관작업의 작업년도임.
   iid_wk := s_UserId; //작업자 개인번호
   (*
   #+----------------------------------------------------------------------------+
   #|      RPC Name        : gba_sel_GBNOREST_cnt                                |
   #|      Description     : 연월차테이블의 기존등록된 인원수를 조회한다.        |
   #|                        ( GB9020T에서 필요함 )                              |
   #|      Relational Table: GBNOREST                                            |
   #+----------------------------------------------------------------------------+
   *)
   with CDSet_Cnt do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  /*연월차테이블의 인원수 */ COUNT(ID)  CCOUNT ');
      Sql.Add(' FROM  GBNOREST ');
      Sql.Add(' WHERE  YR  = ' + '''' + Trim(iact_yy) + '''   ');
      Open;
   end;

   if CDSet_CntCCOUNT.Value > 0 then
   begin
      if MessageDlg(iact_yy + '년도의 해당자료가 ' + IntToStr(CDSet_CntCCOUNT.Value) + '건 있습니다.' + #13 +
         '이관작업을 실시하시겠습니까?', mtWarning, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 이관작업 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      with CDSet_Cnt do
      begin
         Sql.Clear;
         Sql.Add(' DELETE FROM  GBNOREST ');
         Sql.Add(' WHERE  YR  = ' + '''' + Trim(iact_yy) + '''   ');
         ExecSql;
      end;

      oerrorid := VarArrayCreate([0, 0], VarOleStr);
      // call rpc
      (*
      /*****************************************************************************
      |    1. SYSTEM 명      : 급여관리                                            |
      |    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
      |    3. PROGRAM    명  : 인사연월차 자료 이관작업                            |
      |    4. PROGRAM    ID  :                                                     |
      |    5. 작   성    일  :                         작 성 자 :                  |
      |    6. 1 차 수 정 일  :                         수 정 자 :                  |
      |    7. 환         경  :                                                     |
      |    8. Make File      :                                                     |
      /*****************************************************************************
      *)
      lbx_Error.Clear;
      P9020_CALC01_PROCEDURE(iact_yy,
         iid_wk,
         lbx_Error,
         memo1);
      ShowMessage('자료이관을 완료 하였습니다');
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9020S.ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
begin
   ShowMessage('파일명은 "저장대화창"을 통해서만 입력됩니다.');
end;

procedure TGB9020S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_CostNm.Text)) = 0 then
         Exit;

      if cbx_CostNm.DroppedDown then
      begin
         cbx_CostNm.DroppedDown := False;
         bbt_QueryClick(Sender);
      end
      else
      begin
         cbx_CostNm.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TGB9020S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      if Length(ed_Id.Text) = 5 then
         bbt_QueryClick(Sender);
end;

procedure TGB9020S.ed_NmKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGB9020S.rg_Find_ConditionClick(Sender: TObject);
begin
   case rg_Find_Condition.ItemIndex of
      0:
         begin {개인번호}
            gbx_Id.Visible := True;
            gbx_Nm.Visible := False;
            gbx_Dept.Visible := False;
            ed_Id.SetFocus;
            ed_Id.SelectAll;
         end;
      1:
         begin {성명}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := True;
            gbx_Dept.Visible := False;
            ed_Nm.SetFocus;
            ed_Nm.SelectAll;
         end;
      2:
         begin {부서}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := False;
            gbx_Dept.Visible := True;
         end;
      3:
         begin {전체선택}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := False;
            gbx_Dept.Visible := False;
         end;
   end;
end;

procedure TGB9020S.bbt_QueryClick(Sender: TObject);
var
   s_Year: string;
   s_PyDt: string;
   s_job1: string;
   s_job2: string;
begin
   if (rg_Find_Condition.ItemIndex = 0) and
      (Length(ed_Id.Text) < 5) then
   begin
      ShowMessage('개인번호를 정확히 입력하십시요!');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
      exit;
   end;

   if (rg_Find_Condition.ItemIndex = 1) and (Length(ed_NM.Text) = 0) then
   begin
      ShowMessage('성명을 입력하십시요!');
      ed_NM.SelectAll;
      ed_NM.SetFocus;
      exit;
   end;

   {연월차 지급일자가 일반/포상으로 나뉘므로}
   s_PyDt := DateToStr2(dtp_NorestDt.Date);
   {작업대상년도는 전년도이므로 }
   s_Year := IntToStr(StrToInt(copy(s_PyDt, 1, 4)) - 1);
   {단시간근무자인지, 단시간 이외근무자인지 판단해야 함}
   if rg_Jobtype1.ItemIndex = 0 then
   begin
      s_job1 := '1';
      s_job2 := '2';
   end
   else
   begin
      s_job1 := '4';
      s_job2 := '4';
   end;
   (*
   /*#+----------------------------------------------------------------------------+*/
   /*#|      RPC Name        : gba_sel_GBNOREST9020                                |
   /*#|      Description     : 연월차테이블을 조회한다.( GB9020T에서 조회함 )      |
   /*#|      Relational Table: GBNOREST                                            |
   /*#+----------------------------------------------------------------------------+*/
     *)
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 이관작업 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      with CDSet1 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT  A.*  ,              ');
         Sql.Add('    /*성명            */     B.NM            NM         ,   ');
         Sql.Add('    /*주민번호        */     B.SSN           SSN        ,   ');
         Sql.Add('    /*직종            */     B.JOBTYPE_CD    JOBTYPE_CD ,   ');
         Sql.Add('    /*직급            */     B.POSRK_CD      POSRK_CD   ,   ');
         Sql.Add('    /*소속부서        */     B.COST_UNT_CD   COST_UNT_CD,   ');
         Sql.Add('    /* 1월급여총액    */     C.PY_T_SUM      PY_T_SUM   ,    ');
         Sql.Add('    /* 1월연월차수당  */     C.NOREST_ALW    NOREST_ALW ,    ');
         Sql.Add('    /* 1월실지급액    */     C.NETINCOM      NETINCOM        ');

         (*
                        Sql.Add('    /* Y */ /*년도    */     A.YR            YR         ,   ');
                        Sql.Add('    /* Y */ /*개인번호*/     A.ID            ID         ,   ');
                        Sql.Add('    /*성명            */     B.NM            NM         ,   ');
                        Sql.Add('    /*주민번호        */     B.SSN           SSN        ,   ');
                        Sql.Add('    /*직종            */     B.JOBTYPE_CD    JOBTYPE_CD ,   ');
                        Sql.Add('    /*직급            */     B.POSRK_CD      POSRK_CD   ,   ');
                        Sql.Add('    /*소속부서        */     B.COST_UNT_CD   COST_UNT_CD,   ');
                        Sql.Add('    /*발생월차        */     A.YMVAC_OCCR    YMVAC_OCCR ,   ');
                        Sql.Add('    /*발생연차        */     A.YRVAC_OCCR    YRVAC_OCCR ,   ');
                        Sql.Add('    /*발생누진차      */     A.A_YRV_OCCR    A_YRV_OCCR ,   ');
                        Sql.Add('    /*포상월차        */     A.PRVAC_OCCR    PRVAC_OCCR ,   ');
                        Sql.Add('    /*사용월차        */     A.YMVAC_USE     YMVAC_USE  ,   ');
                        Sql.Add('    /*사용연차        */     A.YRVAC_USE     YRVAC_USE  ,   ');
                        Sql.Add('    /*사용누진차      */     A.A_YRV_USE     A_YRV_USE  ,   ');
                        Sql.Add('    /*월차지급일수    */     A.YMVAC_PYDY    YMVAC_PYDY ,   ');
                        Sql.Add('    /*연차지급일수    */     A.YRVAC_PYDY    YRVAC_PYDY ,   ');
                        Sql.Add('    /*누진차지급일수  */     A.A_YRV_PYDY    A_YRV_PYDY ,   ');
                        Sql.Add('    /*수정일          */     A.EDIT_DT       EDIT_DT    ,   ');
                        Sql.Add('                             A.EDIT_ID       EDIT_ID    ,   ');
                        Sql.Add('    /*단시간 시간수   */     A.TIME          TIME       ,   ');
                        Sql.Add('    /* 1월급여총액   */     C.PY_T_SUM      PY_T_SUM   ,    ');
                        Sql.Add('    /* 1월연월차수당 */     C.NOREST_ALW    NOREST_ALW ,    ');
                        Sql.Add('    /* 1월실지급액   */     C.NETINCOM      NETINCOM        ');
         *)
         Sql.Add('   FROM GBNOREST A, GBSALBCT B, GBMOSALT C                  ');
         Sql.Add('   WHERE 1 = 1                                              ');
         if rg_Find_Condition.ItemIndex = 0 then
            Sql.Add('      AND B.ID          = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID )        ')
         else if rg_Find_Condition.ItemIndex = 1 then
            Sql.Add('      AND B.NM      LIKE  ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', B.NM )||''%'' ')
         else if rg_Find_Condition.ItemIndex = 2 then
            Sql.Add('      AND B.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCD[cbx_CostNm.ItemIndex]) +
               ''', B.COST_UNT_CD ) ');
         Sql.Add('      AND B.JOBTYPE1_CD IN (' + '''' + Trim(s_job1) + ''',' + '''' + Trim(s_job2) + ''')');
         Sql.Add('      AND A.YR       = ' + '''' + Trim(s_Year) + '''     ');
         Sql.Add('      AND A.ID       = B.ID                             ');
         Sql.Add('      AND A.ID       *= C.ID                             ');
         Sql.Add('      AND C.PY_DT    = ' + '''' + Trim(s_PyDt) + '''     ');
         Sql.Add(' ORDER BY A.ID ');     
         memo1.Text := Sql.Text;
         open;
      end;

      if CDSet1.RecordCount < 1 then
      begin
         MessageDlg('해당 자료가 없습니다.' + #13 +
            '새로 입력하려면 신규버튼을 누르십시요.',
            mtInformation, [mbOK], 0);
         DBGridEH1.EditorMode := False;

         bbt_Delete.Enabled := False;
         bbt_Save.Enabled := False;
      end
      else
      begin
         DBGridEH1.EditorMode := True;
         bbt_Delete.Enabled := True;
         bbt_Save.Enabled := True;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9020S.CDSet1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if RecNo > 0 then
         FieldByName('Ca_Serial').Value := RecNo
      else
         FieldByName('Ca_Serial').Value := RecordCount + 1;
   end;
end;

procedure TGB9020S.CDSet1NewRecord(DataSet: TDataSet);
var
   s_Year: string;
begin
   s_Year := copy(DateToStr2(dtp_NorestDt.Date), 1, 4);
   CDSet1YR.Value := IntToStr(StrToInt(s_Year) - 1);
   DBGridEH1.SelectedField := CDSet1ID;
   DBGridEH1.EditorMode := True;
   DBGridEH1.Setfocus;
end;

procedure TGB9020S.bbt_InsertClick(Sender: TObject);
begin
   if CDSet1.Active = False then
   begin
      ShowMessage('먼저 조회를 하시기 바랍니다.');
      Exit;
   end;
   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;

   CDSet1.Append;
   DBGridEH1.FrozenCols := 0;
   DBGridEH1.SelectedField := CDSet1ID;
   DBGridEH1.EditorMode := True;
   DBGridEH1.SetFocus;
end;

procedure TGB9020S.bbt_DeleteClick(Sender: TObject);
begin
   if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBNOREST');
      if iResult = 'OK' then
         CDSet1.Delete;
      if CDSet1.RecordCount < 1 then
      begin
         bbt_Delete.Enabled := False;
         bbt_Save.Enabled := False;
      end
   end;
end;

procedure TGB9020S.bbt_SaveClick(Sender: TObject);
begin
   case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
         begin
            if CDSet1.State in [DsEdit, DsInsert] then
               CDSet1.Post;
         end;
      mrNo: CDSet1.Cancel;
   end;
   CDSet1.Refresh;
end;

procedure TGB9020S.CDSet1IDChange(Sender: TField);
begin
   if Length(CDSet1ID.Value) = 0 then
      Exit;

   {Duplication check}
   CDSet2.Active := False;
   CDSet2.Clone(CDSet1);
   CDSet2.Active := True;
   if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0], [loCaseInsensitive]) then
   begin
      ShowMessage('같은 개인번호가 존재합니다.');
      CDSet1.delete;
      Exit;
   end;

   Screen.Cursor := crSqlWait;
   //*#+----------------------------------------------------------------------------+*/
   //*#|      RPC Name        : gba_sel_GBSALBCTCOMM                                |*/
   //*#|      Description     : 급여기본정보테이블과 인사기본정보 테이블을 조회한다.|*/
   //*#|                        (공통으로 사용)                                     |*/
   //*#|      Relational Table: GBSALBCT, GAINSAMT, GAZIPNOT                        |*/
   //*#+----------------------------------------------------------------------------+*/
   GBDMS.CDSet_Comm_Open_Procedure(CDSet1ID.Value);
   Screen.Cursor := crArrow;

   if GBDMS.CDSet_Comm.RecordCount < 1 then {급여마스터에 해당직원이 없다면}
   begin
      ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
      Abort;
      DBGridEH1.SelectedField := CDSet1ID;
      //    DBGridEH1.EditorMode := True;
      DBGridEH1.Setfocus;
      Exit;
   end
   else {급여마스터에 해당 직원이 있을 경우}
   begin
      CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
      CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
      CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
      CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
      CDSet1POSRK_CD.Value := GBDMS.CDSet_CommPOSRK_CD.Value;
   end;

   DBGridEH1.EditorMode := True;
   DBGridEH1.Setfocus;
end;

procedure TGB9020S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB9020S.cbx_Jobtype_CdClick(Sender: TObject);
var
   i, j: Shortint;
   arr_Pn: array[1..3, 1..2] of string; {출력순서를 저장하는 배열}
begin
   SeqCaption := (Sender as TCheckBox).Caption;
   SeqName := (Sender as TCheckBox).Hint;
   arr_Pn[1, 1] := pn_Seq1.Caption;
   arr_Pn[1, 2] := pn_Seq1.Hint;
   arr_Pn[2, 1] := pn_Seq2.Caption;
   arr_Pn[2, 2] := pn_Seq2.Hint;
   arr_Pn[3, 1] := pn_Seq3.Caption;
   arr_Pn[3, 2] := pn_Seq3.Hint;

   if ((Sender as TCheckBox).Checked) then
   begin
      {선택된 출력순서를 배열에 저장}
      for i := 1 to 3 do
         if arr_Pn[i, 1] = '' then
         begin
            arr_Pn[i, 1] := SeqCaption;
            arr_Pn[i, 2] := SeqName;

            break;
         end;

      if i = 4 then
         (Sender as TCheckBox).Checked := False;
   end
   else
   begin
      {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
      for i := 1 to 3 do
         if arr_Pn[i, 1] = SeqCaption then
         begin
            for j := i to 2 do
            begin
               arr_Pn[j, 1] := arr_Pn[j + 1, 1];
               arr_Pn[j, 2] := arr_Pn[j + 1, 2];
            end;

            arr_Pn[3, 1] := '';
            arr_Pn[3, 2] := '';

            break;
         end;
   end;

   pn_Seq1.Caption := arr_Pn[1, 1];
   pn_Seq1.Hint := arr_Pn[1, 2];
   pn_Seq2.Caption := arr_Pn[2, 1];
   pn_Seq2.Hint := arr_Pn[2, 2];
   pn_Seq3.Caption := arr_Pn[3, 1];
   pn_Seq3.Hint := arr_Pn[3, 2];
   Index_String := '';
   for i := 1 to 4 do
   begin
      if (i < 4) and (arr_Pn[i + 1, 2] <> '') then
         Index_String := Index_String + arr_Pn[i, 2] + ','
      else
         Index_String := Index_String + arr_Pn[i, 2];
   end;
end;

procedure TGB9020S.bbt_CancelClick(Sender: TObject);
begin
   cbx_Jobtype_Cd.Checked := False; {직    종 Clear}
   cbx_Jobtype_Cd.State := cbUnchecked;
   cbx_Nm.Checked := False; {성    명 Clear}
   cbx_Nm.State := cbUnchecked;
   cbx_New_Pystep.Checked := False; {호    봉 Clear}
   cbx_New_Pystep.State := cbUnchecked;
   cbx_Ssn.Checked := False; {주민번호 Clear}
   cbx_Ssn.State := cbUnchecked;
   pn_Seq1.Caption := '';
   pn_Seq1.Hint := '';
   pn_Seq2.Caption := '';
   pn_Seq2.Hint := '';
   pn_Seq3.Caption := '';
   pn_Seq3.Hint := '';
end;

procedure TGB9020S.bbt_PreviewClick(Sender: TObject);
var
   s_Year: string;
   gJobtype: string;
begin
   if not CDSet1.Active then
   begin
      ShowMessage('먼저 조회한 후 출력하십시요..');
      Exit;
   end;

   GB9020R := TGB9020R.Create(Application); {은행구좌 있는 사람들用}
   GB9020R.QuickRep1.PreviewInitialState := wsMaximized;

   GB9020R.CDSet_Report.Clone(CDSet1);

   {출력순서를 지정함}
   //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
   //                         +pn_Seq3.Hint;

   {system-date를 가져와서 레포트에 찍는 루틴}

   GBDMS.CDSet_Sysdate.Active := True;
   GB9020R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GBDMS.CDSet_Sysdate.Active := False;
   s_Year := copy(DateToStr2(dtp_NorestDt.Date), 1, 4);
   GB9020R.qrlb_YYYY.Caption := s_Year + ' 년 ';

   {출력순서를 레포트에 보여주는 부분}
   GB9020R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
      + pn_Seq2.Caption + '  '
      + pn_Seq3.Caption;

   if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
   begin
      GB9020R.QuickRep1.Preview;
   end
   else
      GB9020R.QuickRep1.Print;

   GB9020R.Close;
end;

procedure TGB9020S.DBSL_ResultSumListChanged(Sender: TObject);
begin
   if CDSet1.Active then
   begin
      // 합계건수
      st_YMVAC_OCCR.Caption := format('%10.0n', [DBSL_Result.SumCollection.items[0].SumValue]);
      st_YMVAC_USE.Caption := format('%10.0n', [DBSL_Result.SumCollection.items[1].SumValue]);
      st_YMVAC_PYDY.Caption := format('%10.0n', [DBSL_Result.SumCollection.items[2].SumValue]);
      st_YRVAC_PYDY.Caption := format('%10.0n', [DBSL_Result.SumCollection.items[3].SumValue]);
      st_CMVAC_OCCR.Caption := format('%10.0n', [DBSL_Result.SumCollection.items[4].SumValue]);
   end;
end;

procedure TGB9020S.bbt_PrizeClick(Sender: TObject);
begin
   //  ShowMessage('개발 중입니다. ^_^; ');
end;

procedure TGB9020S.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TGB9020S.CDSet1BeforePost(DataSet: TDataSet);
var
   s_PyDt: string;
begin
   GBDMS.CDSet_Sysdate.Active := True;
   CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
   s_PyDt := DateToStr2(dtp_NorestDt.Date);
   CDSet1.FieldByName('YR').Value := Copy(s_PyDt, 1, 4);
   GBDMS.CDSet_Sysdate.Active := False;
   if CDSet1.State in [DSEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GBNOREST')
   else if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBNOREST');
   memo1.text := iResult;
   if iResult <> 'OK' then
      CDSet1.Cancel;
end;

procedure TGB9020S.BitBtn1Click(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
   sDate, gJobtype: string;
begin
   AdvExcel1.Connect;
   if not AdvExcel1.Connected then
   begin
      MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      AdvExcel1.StartTable;

      with CDSet1 do
      begin
         if Active = False then
            exit;
         iRow := 1;
         for iCol := 0 to FieldCount - 1 do
         begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
            if (Fields[iCol].tag = 1) then
            begin
               // Title
               AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayLabel);
               Inc(Cnt);
            end;
         end;
         iRow := 2;

         First;
         while not EOF do
         begin
            Cnt := 1;
            for iCol := 0 to FieldCount - 1 do
            begin
               if (Fields[iCol].tag <> 1) then
               begin
                  Continue;
               end;

               if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                  AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
               else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                  AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                     7, 7))
               else
                  AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

               Inc(Cnt);

            end;
            Next;
            iRow := iRow + 1; //다음 row로 이동
         end;
      end;
   finally
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
   end;
end;

end.

