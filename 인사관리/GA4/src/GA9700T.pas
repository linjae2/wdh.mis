unit GA9700T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Mask, ComCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Spin,
   Db, DBClient, DBGrids, ADODB;

type
   TGA9700S = class(TForm)
      Panel: TPanel;
      bbt_Query: TBitBtn;
      DS1: TDataSource;
      DBGridEH1: TDBGridEH;
      Panel1: TPanel;
      bbt_Exit: TBitBtn;
      bbt_Save: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_Insert: TBitBtn;
      rg_Find_Condition: TRadioGroup;
      gbx_Id: TGroupBox;
      lb_Id: TLabel;
      ed_Id: TEdit;
      gbx_Nm: TGroupBox;
      Label2: TLabel;
      ed_Nm: TEdit;
      gbx_Week: TGroupBox;
      Label4: TLabel;
      bbt_Preview: TBitBtn;
      bbt_Print: TBitBtn;
      DS_KJO: TDataSource;
      spbt_SaveFile: TSpeedButton;
      Svdlg_File: TSaveDialog;
      Label1: TLabel;
      sped_Year: TSpinEdit;
      Label3: TLabel;
      StatusBar1: TStatusBar;
      CDSet1: TADOQuery;
      CDSet1Lu_CostUntNm: TStringField;
      CDSet1Lu_KjoNm: TStringField;
      CDSet_KJO: TADOQuery;
      CDSet_KJOITM_LAR_CD: TStringField;
      CDSet_KJOITM_SMA_CD: TStringField;
      CDSet_KJOITM_MN: TFloatField;
      CDSet_KJOITM_OLDMN: TFloatField;
      CDSet_KJOITM_NM: TStringField;
      CDSet_KJOEDIT_DT: TStringField;
      CDSet_KJOEDIT_ID: TStringField;
      Memo1: TMemo;
      CDSet1ID: TStringField;
      CDSet1KJO_WEEK: TStringField;
      CDSet1KJO_CD: TStringField;
      CDSet1KJO_MONY: TBCDField;
      CDSet1GENAFF_CHK: TStringField;
      CDSet1BOKJI_CHK: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1PY_BOOK_1: TStringField;
      CDSet1PHONE: TStringField;
      CDSet1REM: TStringField;
      CDSet1EDIT_DT: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1WEEK_SEQ: TIntegerField;
      CDSet1NM: TStringField;
      DateTimePicker1: TDateTimePicker;
      DateTimePicker2: TDateTimePicker;
      Label5: TLabel;
      SpeedButton1: TSpeedButton;
      BitBtn1: TBitBtn;
      CDSet1POSRK_NAME: TStringField;
      CDSet1JOBTYPE_NAME: TStringField;
      CDSet1GW_DOCID: TStringField;
    CDSet1REMARK: TStringField;
    DBEdit_get: TDateTimePicker;
    CDSet1GW_STEP: TIntegerField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_QueryClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_IdExit(Sender: TObject);
      procedure bbt_InsertClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBGridEH1TitleClick(Column: TColumnEH);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure CDSet1IDChange(Sender: TField);
      procedure ed_IdChange(Sender: TObject);
      procedure ed_NmChange(Sender: TObject);
      procedure rg_Find_ConditionClick(Sender: TObject);
      procedure CDSet1KJO_CDChange(Sender: TField);
      procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1KJO_WEEKChange(Sender: TField);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure spbt_SaveFileClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton1Click(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
   private
      { Private declarations }
  //    sEnd_Yn : String; {종료자 포함여부를 묻기위한 변수}
      SeqCaption, SeqName, iResult: string; {출력순서를 받기위한 변수}
      function Insert_GBKJFEET_Data(ID: string;
         KJO_WEEK: string;
         KJO_CD: string;
         KJO_MONY: Double;
         COST_UNT_CD: string;
         PY_BOOK_1: string;
         REM: string;
         WEEK_SEQ: string): Integer;
      function Update_GBKJFEET_Data(ID: string;
         KJO_WEEK: string;
         KJO_CD: string;
         KJO_MONY: Double;
         COST_UNT_CD: string;
         PY_BOOK_1: string;
         REM: string;
         WEEK_SEQ: string): Integer;

      // 2021.05.24 같은날 같은 경조구분으로 중복입력 안되는 문제로 그룹웨어 연동까지 키값에 문제가 발생하므로 연번 추가         
      function Upsert_GBKJFEET_Data(ID: string;
         KJO_WEEK: string;
         KJO_CD: string;
         KJO_MONY: Double;
         COST_UNT_CD: string;
         PY_BOOK_1: string;
         REM: string;
         WEEK_SEQ: string): Integer;

      function Insert_Bool_Check_Value(ID, KJO_WEEK: string): Integer;
      function Search_SEQ(ID, KJO_WEEK, KJO_CD: string): Integer;

   public
      { Public declarations }
   end;

var
   GA9700S: TGA9700S;

implementation

uses mUtils, GWFuncs, GADMCOT, GASPLHT, PCLASS2, GA9700B;

{$R *.DFM}

procedure TGA9700S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := True;
   DateTimePicker1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DateTimePicker2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

   DBEdit_get.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);   

   sped_Year.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);

   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.Lockup_Query.Active := True;
   if GADMCOS.CDSet_Kjo.Active = False then
      GADMCOS.CDSet_Kjo.Active := True;
   if GADMCOS.Lockup_Query.Active = False then
      GADMCOS.Lockup_Query.Active := True;
end;

procedure TGA9700S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
   begin
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes:
               begin
                  Post;
               end;
            mrCancel: CanClose := False;
         end;
   end;
   GADMCOS.Lockup_Query.Active := False;
end;

procedure TGA9700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9700S := nil;
   Action := caFree;
end;

procedure TGA9700S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GA9700S.Close;
end;

procedure TGA9700S.rg_Find_ConditionClick(Sender: TObject);
begin
   SpeedButton1.Enabled := False;
   case rg_Find_Condition.ItemIndex of
      0:
         begin {개인번호}
            gbx_Id.Visible := True;
            gbx_Nm.Visible := False;
            gbx_Week.Visible := False;
            ed_Id.SetFocus;
            ed_Id.SelectAll;
         end;
      1:
         begin {성명}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := True;
            gbx_Week.Visible := False;
            ed_Nm.SetFocus;
            ed_Nm.SelectAll;
         end;
      2:
         begin {경조연월주}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := False;
            gbx_Week.Visible := True;
            SpeedButton1.Enabled := True;
         end;
      3:
         begin {전체선택}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := False;
            gbx_Week.Visible := False;
         end;
   end;
end;

procedure TGA9700S.ed_IdChange(Sender: TObject);
begin
   ed_Nm.Clear;
end;

procedure TGA9700S.ed_IdExit(Sender: TObject);
begin
   if (Length(ed_Id.Text) > 0) and (Length(ed_Id.Text) < 5) then
   begin
      MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      ed_Id.SetFocus;
   end;
end;

procedure TGA9700S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
//      if Length(ed_Id.Text) = 5 then
      if Length(ed_Id.Text) = 7 then
         bbt_QueryClick(Sender);
end;

procedure TGA9700S.ed_NmChange(Sender: TObject);
begin
   ed_Id.Clear;
end;

procedure TGA9700S.ed_NmKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGA9700S.bbt_QueryClick(Sender: TObject);
var
   s_wf, s_wt: string;
begin
   if (rg_Find_Condition.ItemIndex = 0) and
//      (Length(ed_Id.Text) < 5) then
      (Length(ed_Id.Text) < 7) then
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
   try
      //#+----------------------------------------------------------------------------+
      //#|      RPC Name        : gba_sel_GBKJFEET9700                                |
      //#|      Description     : 경조비테이블을 조회한다.                            |
      //#|      Relational Table: GBKJFEET                                            |
      //#+----------------------------------------------------------------------------+
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      with CDSet1 do
      begin
         Memo1.Text := '';
         Sql.Clear;
         Sql.Add('  SELECT  A.* , ');
         Sql.Add('          /* 성명           */ B.NM              NM          ');
         Sql.Add('   FROM GBKJFEET A, GBSALBCT B                                 ');
         Sql.Add('  WHERE  1  =  1                                               ');
         if rg_Find_Condition.ItemIndex = 0 then
            Sql.Add('    AND B.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID)  ');
         if rg_Find_Condition.ItemIndex = 1 then
            Sql.Add('    AND B.NM LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', B.NM)||''%''  ');
         Sql.Add('    AND A.ID = B.ID  ');
         if rg_Find_Condition.ItemIndex = 2 then
         begin
            s_wf := DateToStr2(DateTimePicker1.Date);
            s_wt := DateToStr2(DateTimePicker2.Date);
            Sql.Add('    AND A.KJO_WEEK >= ISNULL(' + '''' + Trim(s_wf) + ''', A.KJO_WEEK )   ');
            Sql.Add('    AND A.KJO_WEEK <= ISNULL(' + '''' + Trim(s_wt) + ''', A.KJO_WEEK )   ');
         end;
{2008.08.05 사용본
         if Trim(s_UserDept) = '23AA' then
         begin
            Sql.Add(' AND (A.COST_UNT_CD = ' + '''' + Trim(s_UserDept) + ''' OR A.COST_UNT_CD = ''23AO'' )');
         end
         else
         begin
            Sql.Add(' AND (A.COST_UNT_CD = ' + '''' + Trim(s_UserDept) + ''' OR A.COST_UNT_CD = ''23AO'' )');
         end;
2008.08.05 사용본         }
////2008.08.05 경조비 조회를 위해 외과의 경우 병동도 조회되도록
{///2009.04.13
         if Trim(s_UserDept) = '23AA' then
            Sql.Add(' AND (A.COST_UNT_CD = ' + '''' + Trim(s_UserDept) + ''' OR A.COST_UNT_CD = ''23AO'' )')
         else  if Trim(s_UserDept) = '12AO' then
            Sql.Add(' AND (A.COST_UNT_CD = ' + '''' + Trim(s_UserDept) + ''' OR A.COST_UNT_CD = ''12AA'' )')
         else
            Sql.Add(' AND (A.COST_UNT_CD = ' + '''' + Trim(s_UserDept) + '''  )');
///2009.04.13}

         if Trim(s_UserDept) = '23AA' then
            Sql.Add(' AND (substring(A.COST_UNT_CD,1,4)  = ' + '''' + Trim(s_UserDept) + ''' OR substring(A.COST_UNT_CD,1,4)  = ''23AO'' )')
         else  if Trim(s_UserDept) = '12AO' then
            Sql.Add(' AND (substring(A.COST_UNT_CD,1,4)  = ' + '''' + Trim(s_UserDept) + ''' OR substring(A.COST_UNT_CD,1,4)  = ''12AA'' OR substring(A.COST_UNT_CD,1,4)  = ''12BA'')')
         else
            Sql.Add(' AND (substring(A.COST_UNT_CD,1,4)  = ' + '''' + Trim(s_UserDept) + '''  )');

////2008.08.05 경조비 조회를 위해 외과의 경우 병동도 조회되도록



         Sql.Add(' ORDER BY  KJO_WEEK DESC,A.ID ');
         Memo1.Text := Sql.Text;
         Open;


{//급여에서 사용하는 내용///2009.04.13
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
   try
      //#+----------------------------------------------------------------------------+
      //#|      RPC Name        : gba_sel_GBKJFEET9700                                |
      //#|      Description     : 경조비테이블을 조회한다.                            |
      //#|      Relational Table: GBKJFEET                                            |
      //#+----------------------------------------------------------------------------+
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      with CDSet1 do
      begin
         Memo1.Text := '';
         Sql.Clear;
         Sql.Add('  SELECT  A.* , ');
         Sql.Add('          /* 성명           */ B.NM              NM,                                             ');
         Sql.Add('                               SUBSTRING(B.SSN,1,6) + ''-'' + SUBSTRING(B.SSN,7,7)   SSN,        ');
         Sql.Add('                               B.PY_BNK_CD1 PY_BNK_CD1,                                          ');
         Sql.Add('                               C.KOR_NM          KOR_NM                                          ');
         Sql.Add('   FROM GBKJFEET A, GBSALBCT B,                                           ');
         Sql.Add('(SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCCODET     ');
         Sql.Add('         where LARGRP_CD = ''C'') C                                       ');
         Sql.Add('  WHERE  1  =  1                                                          ');
         Sql.Add('  AND B.PY_BNK_CD1 = C.SMAGRP_CD                                          ');
         if rg_Find_Condition.ItemIndex = 0 then
            Sql.Add('    AND B.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID)  ');
         if rg_Find_Condition.ItemIndex = 1 then
            Sql.Add('    AND B.NM LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', B.NM)||''%''  ');
         Sql.Add('    AND A.ID = B.ID  ');
         if rg_Find_Condition.ItemIndex = 2 then
         begin
            s_wf := DateToStr2(DateTimePicker1.Date);
            s_wt := DateToStr2(DateTimePicker2.Date);
            Sql.Add('    AND A.KJO_WEEK >= ISNULL(' + '''' + Trim(s_wf) + ''', A.KJO_WEEK )   ');
            Sql.Add('    AND A.KJO_WEEK <= ISNULL(' + '''' + Trim(s_wt) + ''', A.KJO_WEEK )   ');
         end;
         if rg_Find_Condition.ItemIndex = 3 then
         begin
            s_wf := DateToStr2(DateTimePicker1.Date);
            s_wt := DateToStr2(DateTimePicker2.Date);
            Sql.Add('    AND A.EDIT_DT >= ISNULL(' + '''' + Trim(s_wf) + ''', A.EDIT_DT )   ');
            Sql.Add('    AND A.EDIT_DT <= ISNULL(' + '''' + Trim(s_wt) + ''', A.EDIT_DT )   ');
         end;
         Sql.Add(' ORDER BY  KJO_WEEK DESC,A.ID ');
         Memo1.Text := Sql.Text;
         Open;
//급여에서 사용하는 내용///2009.04.13}
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

   if CDSet1.RecordCount < 1 then
   begin
      MessageDlg('해당 자료가 없습니다.' + #13 +
         '새로 입력하려면 신규버튼을 누르십시요.',
         mtInformation, [mbOK], 0);
      DBGridEH1.EditorMode := False;

      bbt_Preview.Enabled := False;
      bbt_Print.Enabled := False;
      bbt_Delete.Enabled := False;
      bbt_Save.Enabled := False;
   end
   else
   begin
      DBGridEH1.EditorMode := True;
      bbt_Preview.Enabled := True;
      bbt_Print.Enabled := True;
      bbt_Delete.Enabled := True;
      bbt_Save.Enabled := True;      

      // 그룹웨어 연동때문에 결재 진행중인 문서의 키 값이 수정될수 있으므로, 저장버튼 막자...신규입력 버튼을 이용할 경우만 활성화 되도록..
//      bbt_Save.Enabled := False;
   end;
end;

procedure TGA9700S.bbt_InsertClick(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;
   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;

   CDSet1.Append;
   DBGridEH1.FrozenCols := 0;
   DBGridEH1.SelectedField := CDSet1ID;
   DBGridEH1.EditorMode := True;
   DBGridEH1.SetFocus;
end;

procedure TGA9700S.bbt_DeleteClick(Sender: TObject);
var
  S_SYDATE, S_ID , S_SDTE , S_CLS_CD ,S_CONN_FORMID, S_SEQ:String;
  S_RSN_CD  : String;
  S_DEPT_CD : String;
  GWDOCStatus : Integer;
  GWDOCParam : String;
begin

   // 2021.05.20 그룹웨어 연동 때문에 경조비관리 활성화 후 인사팀에서 MIS 경조비 승인 완료한 건은 지우지 못하도록 처리.
   with CDSet1 do
    begin
        if FieldByName('BOKJI_CHK').AsString = 'Y' then
        begin
            ShowMessage('결재된 경조비는 삭제할 수 없습니다!');
            Exit;
        end;

        GWDOCParam := '';

        S_SYDATE  := DateTostr2(DBEdit_get.Date)          ;
        S_ID      := CDSet1.FieldByName('ID').AsString    ;
        S_SDTE    := CDSet1.FieldByName('KJO_WEEK').AsString  ;
        S_CLS_CD  := CDSet1.FieldByName('KJO_CD').AsString;
        S_DEPT_CD := CDSet1.FieldByName('COST_UNT_CD').AsString;
        S_SEQ     := CDSet1.FieldByName('WEEK_SEQ').AsString;
        S_CONN_FORMID := 'VAC4' ;

        GWDOCParam := S_CONN_FORMID + S_CLS_CD + S_ID + S_SDTE + S_SEQ;

        GWDOCStatus := Rerurn_GWStatus(GWDOCParam);

        // 그룹웨어 연동문서 상태값 (초기값:1, 기안 및 결재중:2, 회수:3, 반송:4, 기안부서 결재완료:5, 회송:6, 기타:7)
        If GWDOCStatus = 2 Then
        Begin
            ShowMessage('그룹웨어 결재 중인 문서입니다. 삭제할 수 없습니다!');
            Exit;
        End
        Else If GWDOCStatus = 5 Then
        Begin
            ShowMessage('그룹웨어 결재가 완료된 문서입니다. 삭제할 수 없습니다!');
            Exit;
        End;

    end;

   if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBKJFEET');
      if iResult = 'OK' then
      begin
         CDSet1.Delete;
         ShowMessage('삭제되었습니다.');
      end;
      if CDSet1.RecordCount < 1 then
      begin
         bbt_Delete.Enabled := False;
         bbt_Save.Enabled := False;
      end
   end;
end;

procedure TGA9700S.bbt_SaveClick(Sender: TObject);
var
  S_SYDATE, S_ID , S_SDTE , S_CLS_CD ,S_CONN_FORMID, S_SEQ:String;
  S_RSN_CD  : String;
  S_DEPT_CD : String;
  GWDOCStatus : Integer;
  GWDOCParam : String;
begin

   // 2021.05.20 그룹웨어 연동 때문에 경조비관리 활성화 후 인사팀에서 MIS 경조비 승인 완료한 건은 수정하지 못하도록 처리.
   with CDSet1 do
    begin
        if FieldByName('BOKJI_CHK').AsString = 'Y' then
        begin
            ShowMessage('결재된 경조비는 수정할 수 없습니다!');
            bbt_QueryClick(sender);
            Exit;
        end;

        IF FieldByName('GW_DOCID').AsString <> '' THEN
        BEGIN
            IF FieldByName('GW_STEP').AsInteger = 2 THEN
            BEGIN
                ShowMessage('그룹웨어 결재 중인 문서입니다. 수정할 수 없습니다!');
                Exit;
            END
            ELSE IF  FieldByName('GW_STEP').AsInteger = 4 THEN
            BEGIN
                ShowMessage('그룹웨어 결재가 완료된 문서입니다. 수정할 수 없습니다!');
                Exit;
            END;
        END;

{
        GWDOCParam := '';

        S_SYDATE  := DateTostr2(DBEdit_get.Date)          ;
        S_ID      := CDSet1.FieldByName('ID').AsString    ;
        S_SDTE    := CDSet1.FieldByName('KJO_WEEK').AsString  ;
        S_CLS_CD  := CDSet1.FieldByName('KJO_CD').AsString;
        S_DEPT_CD := CDSet1.FieldByName('COST_UNT_CD').AsString;
        S_SEQ     := CDSet1.FieldByName('WEEK_SEQ').AsString;
        S_CONN_FORMID := 'VAC4' ;

        GWDOCParam := S_CONN_FORMID + S_CLS_CD + S_ID + S_SDTE + S_SEQ;

        GWDOCStatus := Rerurn_GWStatus(GWDOCParam);

        // 그룹웨어 연동문서 상태값 (초기값:1, 기안 및 결재중:2, 회수:3, 반송:4, 기안부서 결재완료:5, 회송:6)
        If GWDOCStatus = 2 Then
        Begin
            ShowMessage('그룹웨어 결재 중인 문서입니다. 수정할 수 없습니다!');
            Exit;
        End
        Else If GWDOCStatus = 5 Then
        Begin
            ShowMessage('그룹웨어 결재가 완료된 문서입니다. 수정할 수 없습니다!');
            Exit;
        End;
}
    end;

   case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
         begin
            CDSet1.Post;
         end;
      mrNo: CDSet1.Cancel;
   end;

   // 그룹웨어 연동때문에 결재 진행중인 문서의 키 값이 수정될수 있으므로, 수정 모드 막자...지우고 다시 입력하도록...
   //bbt_Save.Enabled := False;
end;

procedure TGA9700S.DBGridEH1TitleClick(Column: TColumnEH);
begin
   {calculated된 column은 정렬이 안된다.}
   if not Column.Field.Calculated then
   begin
      DBGridEH1.ShowHint := False;
      if not Column.Field.Lookup then
         CDSet1.IndexName := Column.Field.FieldName
      else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
         CDSet1.IndexName := Column.Field.KeyFields;
   end
   else
   begin
      DBGridEH1.ShowHint := True;
      DBGridEH1.Hint := '정렬이 안됩니다.';
   end;
end;

procedure TGA9700S.CDSet1IDChange(Sender: TField);
begin
   if Length(CDSet1ID.Value) = 0 then
      Exit;

   Screen.Cursor := crSqlWait;
   GADMCOS.CDSet_Comm_Open_Procedure(Trim(CDSet1ID.Value));
   Screen.Cursor := crArrow;

   if GADMCOS.CDSet_Comm.RecordCount < 1 then {급여마스터에 해당직원이 없다면}
   begin
      ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
      Abort;
      DBGridEH1.SelectedField := CDSet1ID;
      Exit;
   end
   else {급여마스터에 해당 직원이 있을 경우}
   begin
//      if s_UserDept = GADMCOS.CDSet_CommCOST_UNT_CD.Value then
//      if (s_UserDept = GADMCOS.CDSet_CommDEPT_CD.Value) or (s_UserDept = '23AA') then
      if (s_UserDept = GADMCOS.CDSet_CommDEPT_CD.Value) or (GADMCOS.CDSet_CommPOSRK_CD.Value = '25') then
      // 2008-03-13 신정선, 김숙영 확인 : 교육계에서 교육연구실 소속인 인턴들의 경조비를 입력할수 있도록 예외처리
      begin
         CDSet1NM.Value          := GADMCOS.CDSet_CommNM.Value;
         CDSet1COST_UNT_CD.Value := GADMCOS.CDSet_CommCOST_UNT_CD.Value;
         CDSet1PY_BOOK_1.Value   := GADMCOS.CDSet_CommPY_BOOK_1.Value;
//         CDSet1WEEK_SEQ.Value    := Search_SEQ(Trim(CDSet1ID.Value), Trim(CDSet1KJO_WEEK.Value), Trim(CDSet1KJO_CD.Value));  // 2021.05.24 WEEK_SEQ 추가..
//         CDSet1WEEK_SEQ.Value := 1;                             // 2021.05.24 WEEK_SEQ 추가..
      end
      else
      begin
         ShowMessage('소속부서 이외의 경조 사항에 대해서는 입력 하실 수 없습니다.');
         CDSet1.CancelUpdates;
         Exit;
      end;
   end;

   GADMCOS.CDSet_Comm.Active := False;
   //   DBGridEH1.SelectedField := CDSet1Lu_KjoNm;
   DBGridEH1.EditorMode := True;
   DBGridEH1.Setfocus;
end;

procedure TGA9700S.CDSet1KJO_CDChange(Sender: TField);
begin
   {경조코드를 선택하면 금액을 가져오도록 함.}
 //#+----------------------------------------------------------------------------+
 //#|      RPC Name        : gba_sel_GBPYNMMTcomm                                |
 //#|      Description     : 급여코드테이블을 조회한다.                          |
 //#|      Relational Table: GBPYNMMT                                            |//
 //#+----------------------------------------------------------------------------+
   with CDSet_KJO do
   begin
      Memo1.Text := '';
      Sql.Clear;
      SQL.Add('   SELECT  /* Y */ /*급여항목대분코드*/    ITM_LAR_CD        ITM_LAR_CD,  ');
      SQL.Add('           /* Y */ /*급여항목세분코드*/    ITM_SMA_CD        ITM_SMA_CD,  ');
      SQL.Add('                   /*급여항목금액*/        ISNULL(ITM_MN,0)     ITM_MN,      ');
      SQL.Add('                   /*급여항목금액(OLD)*/   ISNULL(ITM_OLDMN,0)  ITM_OLDMN,   ');
      SQL.Add('                   /*급여항목명*/          ITM_NM            ITM_NM,      ');
      SQL.Add('                   /*수정일*/              EDIT_DT           EDIT_DT,     ');
      SQL.Add('                   /*수정자*/              EDIT_ID           EDIT_ID      ');
      SQL.Add('   FROM GBPYNMMT                                                          ');
      SQL.Add('   WHERE ITM_LAR_CD = ''E3''                               ');
      SQL.Add('     AND ITM_SMA_CD = ' + '''' + CDSet1KJO_CD.Value + '''  ');
      memo1.Text := Sql.Text;
      Open;
   end;
   CDSet1KJO_MONY.Value := CDSet_KJOITM_MN.Value;
end;

procedure TGA9700S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA9700S.CDSet1KJO_WEEKChange(Sender: TField);
begin
   if Length(CDSet1KJO_WEEK.Value) <> 7 then
   begin
      MessageDlg('경조년도(4자리), 월(2자리),주(1자리)' + #13 +
         '형식으로 입력하십시요.', mtWarning, [mbOK], 0);
      DBGridEH1.SelectedField := CDSet1KJO_WEEK;
      Abort;
   end;
end;

procedure TGA9700S.CDSet1NewRecord(DataSet: TDataSet);
begin
   DBGridEH1.SelectedField := CDSet1ID;
   DBGridEH1.EditorMode := True;
   DBGridEH1.Setfocus;
end;

procedure TGA9700S.spbt_SaveFileClick(Sender: TObject);
var
   i_col, i_row: integer;
   outfile: TextFile;
   s_writeln, s_FileName: string;
begin
   if not CDSet1.Active then
   begin
      MessageDlg('조회 후 저장할 수 있습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;
   CDSToExcel(CDSet1);
end;

procedure TGA9700S.CDSet1BeforePost(DataSet: TDataSet);
begin
   GADMCOS.CDSet_Sysdate.Active := True;
   CDSet1.FieldByName('EDIT_DT').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
   CDSet1.FieldByName('GW_STEP').Value := 1;
   //CDSet1.FieldByName('WKATTI_SDT').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   GADMCOS.CDSet_Sysdate.Active := False;
   //CDSet1.FieldByName('VAC_RSN_CD').Value := '1111';

   // 2021.05.24 WEEK_SEQ 추가..
   CDSet1.FieldByName('WEEK_SEQ').Value := Search_SEQ(Trim(CDSet1ID.Value), Trim(CDSet1KJO_WEEK.Value), Trim(CDSet1KJO_CD.Value));

   if CDSet1.State in [DsInsert, DsEdit] then
   begin
      if CDSet1.State in [DSEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GBKJFEET')
      else if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBKJFEET');
   end;
   if iResult <> 'OK' then
      CDSet1.Cancel;
end;

procedure TGA9700S.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TGA9700S.SpeedButton1Click(Sender: TObject);
var
   wADOQuery: TADOQuery;
begin
   if MessageDlg('동일 개인번호에 동일 경조일자 일경우 자료가 변경될 수 있습니다.' + #13#13
      + '그래도 이관처리를 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GADMCOS.ADOConn;
   with wADOQuery do
   begin
      Sql.Clear;
      Sql.Add('SELECT A.*,B.ITM_MN KJO_MONY,C.PY_BOOK_1 PY_BOOK_1 FROM GAWRKSAT A, GBSALBCT C,( SELECT * FROM GBPYNMMT WHERE ITM_LAR_CD = ''E3'' ) B ');
      Sql.Add('WHERE A.CLS_CD = ''02'' ');
      Sql.Add('  AND A.RSN_CD = ''02''||B.ITM_SMA_CD ');
      Sql.Add('  AND A.ID *= C.ID ');
      Sql.Add('  AND (A.SDTE >= ' + '''' + Trim(DateToStr2(DateTimePicker1.Date)) + ''' ');
      Sql.Add('   AND A.SDTE <  ' + '''' + Trim(DateToStr2(DateTimePicker2.Date)) + ''') ');
      Sql.Add(' ORDER BY SDTE DESC,A.ID ');
      Open;
      if RecordCount > 0 then
      begin
         First;
         while not Eof do
         begin
            if Insert_Bool_Check_Value(Trim(FieldByName('ID').AsString), Trim(FieldByName('SDTE').AsString)) <> 0 then
            begin
               Update_GBKJFEET_Data(Trim(FieldByName('ID').AsString),
                  Trim(FieldByName('SDTE').AsString),
                  Trim(Copy(FieldByName('RSN_CD').AsString, 3, 2)),
                  FieldByName('KJO_MONY').AsFloat,
                  Trim(FieldByName('COST_UNT_CD').AsString),
                  Trim(FieldByName('PY_BOOK_1').AsString),
                  Trim(FieldByName('REM').AsString),
                  '0');
            end
            else
            begin
               Insert_GBKJFEET_Data(Trim(FieldByName('ID').AsString),
                  Trim(FieldByName('SDTE').AsString),
                  Trim(Copy(FieldByName('RSN_CD').AsString, 3, 2)),
                  FieldByName('KJO_MONY').AsFloat,
                  Trim(FieldByName('COST_UNT_CD').AsString),
                  Trim(FieldByName('PY_BOOK_1').AsString),
                  Trim(FieldByName('REM').AsString),
                  '0');
            end;
            Next;
         end;
      end;
   end;
   wADOQuery.Destroy;
   bbt_QueryClick(nil);
end;

function TGA9700S.Insert_GBKJFEET_Data(ID: string;
   KJO_WEEK: string;
   KJO_CD: string;
   KJO_MONY: Double;
   COST_UNT_CD: string;
   PY_BOOK_1: string;
   REM: string;
   WEEK_SEQ: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GADMCOS.ADOConn;
   try
      with wADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add('  INSERT INTO GBKJFEET (ID,KJO_WEEK,KJO_CD,KJO_MONY, ');
         Sql.Add('         COST_UNT_CD,PY_BOOK_1,REM,EDIT_DT,EDIT_ID,WEEK_SEQ ) VALUES ( ');
         Sql.Add('  ' + '''' + Trim(ID) + ''', ');
         Sql.Add('  ' + '''' + Trim(KJO_WEEK) + ''', ');
         Sql.Add('  ' + '''' + Trim(KJO_CD) + ''', ');
         Sql.Add('  ' + Trim(FloatToStr(KJO_MONY)) + ', ');
         Sql.Add('  ' + '''' + Trim(COST_UNT_CD) + ''', ');
         Sql.Add('  ' + '''' + Trim(PY_BOOK_1) + ''', ');
         Sql.Add('  ' + '''' + Trim(REM) + ''', ');
         Sql.Add('  CONVERT(CHAR(8),GETDATE(),112), ');
         Sql.Add('  ' + '''' + Trim(s_Userid) + ''', ');
         Sql.Add('  ' + Trim(WEEK_SEQ) + ' )');
         Memo1.Text := Sql.Text;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   wADOQuery1.Destroy;
   Result := iResult;
end;

function TGA9700S.Update_GBKJFEET_Data(ID: string;
   KJO_WEEK: string;
   KJO_CD: string;
   KJO_MONY: Double;
   COST_UNT_CD: string;
   PY_BOOK_1: string;
   REM: string;
   WEEK_SEQ: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GADMCOS.ADOConn;
   try
      with wADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add('UPDATE  GBKJFEET  SET ');
         Sql.Add('   KJO_CD      = ' + '''' + Trim(KJO_CD) + ''', ');
         Sql.Add('   KJO_MONY    = ' + Trim(FloatToStr(KJO_MONY)) + ', ');
         Sql.Add('   COST_UNT_CD = ' + '''' + Trim(COST_UNT_CD) + ''', ');
         Sql.Add('   PY_BOOK_1   = ' + '''' + Trim(PY_BOOK_1) + ''', ');
         Sql.Add('   REM         = ' + '''' + Trim(REM) + ''', ');
         Sql.Add('   EDIT_DT     = CONVERT(CHAR(8),GETDATE(),112), ');
         Sql.Add('   EDIT_ID     = ' + '''' + Trim(s_Userid) + ''', ');
         Sql.Add('   WEEK_SEQ    = ' + Trim(WEEK_SEQ) + ' ');
         Sql.Add('WHERE ID       = ' + '''' + Trim(ID) + ''', ');
         Sql.Add('  AND KJO_WEEK = ' + '''' + Trim(KJO_WEEK) + ''' ');
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   wADOQuery1.Destroy;
   Result := iResult;
end;

function TGA9700S.Insert_Bool_Check_Value(ID, KJO_WEEK: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GADMCOS.ADOConn;
   with wADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GBKJFEET ');
      Sql.Add('WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('  AND KJO_WEEK = ' + '''' + Trim(KJO_WEEK) + ''' ');
      Open;
      if Trim(Fields[0].AsString) = '' then
         iResult := 0
   end;

   Result := iResult;
end;

procedure TGA9700S.bbt_PreviewClick(Sender: TObject);
var
   i: Integer;
begin
   if CDSet1.IsEmpty then
   begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
   end;

   if CDSet1.RecNo = 0 then
   begin
      ShowMessage('출력할 내용을 선택하세요 !');
      Exit;
   end;

   try
      GA9700R := TGA9700R.create(Application);
      GA9700R.QuickRep1.PreviewInitialState := wsMaximized;
      try
{      
         for i := st_Approval.Count - 1 downto 0 do
         begin

            if i = st_Approval.Count - 1 then
               GA9700R.QRlbl_5.Caption := st_Approval[i]
            else if i = st_Approval.Count - 2 then
               GA9700R.QRlbl_4.Caption := st_Approval[i]
            else if i = st_Approval.Count - 3 then
               GA9700R.QRlbl_3.Caption := st_Approval[i]
            else if i = st_Approval.Count - 4 then
               GA9700R.QRlbl_2.Caption := st_Approval[i]
            else if i = st_Approval.Count - 5 then
               GA9700R.QRlbl_1.Caption := st_Approval[i];

         end;
         if st_Approval.Count <> 5 then
         begin
            if st_Approval.Count = 4 then
            begin
               GA9700R.QRShp_1.Width := 0;
               GA9700R.QRlbl_1.Caption := '';
               GA9700R.QRlbl_1.Width := 0;
               //GA9700R.QRShp_7.Left := GA9700R.QRShp_7.Left+70;
               //GA9700R.QRShp_7.Width := GA9700R.QRShp_7.Width-70;
            end
            else if st_Approval.Count = 3 then
            begin
               GA9700R.QRShp_1.Width := 0;
               GA9700R.QRlbl_1.Caption := '';
               GA9700R.QRlbl_1.Width := 0;
               GA9700R.QRShp_2.Width := 0;
               GA9700R.QRlbl_2.Caption := '';
               GA9700R.QRlbl_2.Width := 0;

               GA9700R.QRShp_7.Left := GA9700R.QRShp_7.Left + 140;
               GA9700R.QRShp_7.Width := GA9700R.QRShp_7.Width - 140;
            end
            else if st_Approval.Count = 2 then
            begin
               GA9700R.QRShp_1.Width := 0;
               GA9700R.QRlbl_1.Caption := '';
               GA9700R.QRlbl_1.Width := 0;
               GA9700R.QRShp_2.Width := 0;
               GA9700R.QRlbl_2.Caption := '';
               GA9700R.QRlbl_2.Width := 0;
               GA9700R.QRShp_3.Width := 0;
               GA9700R.QRlbl_3.Caption := '';
               GA9700R.QRlbl_3.Width := 0;

               GA9700R.QRShp_7.Left := GA9700R.QRShp_7.Left + 210;
               GA9700R.QRShp_7.Width := GA9700R.QRShp_7.Width - 210;
            end;
         end;
         with CDSet1 do
         begin
            with GA9700R do
            begin
               QRLabelDept.Caption := CDSet1.FieldByName('Lu_CostUntNm').AsString;
               QRLabelJobtype2.Caption := CDSet1.FieldByName('POSRK_NAME').AsString;
               QRLabelPosrk2.Caption := CDSet1.FieldByName('JOBTYPE_NAME').AsString;
               QRLabelNMK.Caption := CDSet1.FieldByName('NM').AsString;
               QRLabelIDK.Caption := CDSet1.FieldByName('ID').AsString;
               QRLabelTelK.Caption := CDSet1.FieldByName('PHONE').AsString;
               QRLabelDateK.Caption := InsertBar(CDSet1.FieldByName('KJO_WEEK').AsString);
               QRLabelRSNK.Caption := CDSet1.FieldByName('Lu_KjoNm').AsString;
               QRLabelBank.Caption := CDSet1.FieldByName('PY_BOOK_1').AsString;
               QRLabelNM3.Caption := CDSet1.FieldByName('NM').AsString;
            end;
         end;
}
      finally
      end;

      if (Sender as TBitBtn).Tag = 0 then
      begin
         GA9700R.QuickRep1.Preview;
         GA9700R.Close;
      end
      else if (Sender as TBitBtn).Tag = 1 then
      begin
         GA9700R.QuickRep1.Print;
         GA9700R.Close;
      end;
   finally
   end;
end;

procedure TGA9700S.BitBtn1Click(Sender: TObject);
var
 S_SYDATE ,S_ID ,S_SDTE ,S_CLS_CD ,S_CONN_FORMID, S_SEQ:String;
 S_RSN_CD  : String;
 S_DEPT_CD : String;
begin
//   ReportSend2GW('VAC3', CDSet1, 'GBKJFEET', True, CDSet1.RecNo - 1);
{
     MessageDlg('휴가원 기안 시 관련 증빙서류를 첨부하여     ' +#13#10+
                '총무팀으로 제출하여 주시기 바랍니다.        ' +#13#10+
                '(사망 관련서류는 2주일 안에 제출)           ' +#13#10+
                '▷ 문의 : 0000                              ' +#13#10
                , mtWarning, [mbOk], 0);
}

     S_SYDATE  := DateTostr2(DBEdit_get.Date)          ;
     S_ID      := CDSet1.FieldByName('ID').AsString    ;
     S_SDTE    := CDSet1.FieldByName('KJO_WEEK').AsString  ;
     S_CLS_CD  := CDSet1.FieldByName('KJO_CD').AsString;
     S_DEPT_CD := CDSet1.FieldByName('COST_UNT_CD').AsString;
     S_SEQ     := CDSet1.FieldByName('WEEK_SEQ').AsString;

     S_CONN_FORMID := 'VAC4' ;
     ReportSendGW_NEW(S_SYDATE, S_ID, S_SDTE, S_CLS_CD, S_CONN_FORMID, S_DEPT_CD, S_SEQ);

end;

function TGA9700S.Upsert_GBKJFEET_Data(ID: string;
   KJO_WEEK: string;
   KJO_CD: string;
   KJO_MONY: Double;
   COST_UNT_CD: string;
   PY_BOOK_1: string;
   REM: string;
   WEEK_SEQ: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GADMCOS.ADOConn;
   try
      with wADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add(' IF EXISTS (                                                             ');
         Sql.Add('    SELECT * FROM GBKJFEET                                               ');
         Sql.Add('     WHERE ID       = ''' + Trim(ID) + '''                               ');
         Sql.Add('       AND KJO_WEEK = ''' + Trim(KJO_WEEK) + '''                         ');
         Sql.Add('       AND KJO_CD   = ''' + Trim(KJO_CD) + '''     )                     ');
         Sql.Add(' BEGIN                                                                   ');
         Sql.Add('  INSERT INTO GBKJFEET (ID,KJO_WEEK,KJO_CD,KJO_MONY,                     ');
         Sql.Add('         COST_UNT_CD,PY_BOOK_1,REM,EDIT_DT,EDIT_ID,WEEK_SEQ ) VALUES (   ');
         Sql.Add('  ' + '''' + Trim(ID) + ''',                                             ');
         Sql.Add('  ' + '''' + Trim(KJO_WEEK) + ''',                                       ');
         Sql.Add('  ' + '''' + Trim(KJO_CD) + ''',                                         ');
         Sql.Add('  ' + Trim(FloatToStr(KJO_MONY)) + ',                                    ');
         Sql.Add('  ' + '''' + Trim(COST_UNT_CD) + ''',                                    ');
         Sql.Add('  ' + '''' + Trim(PY_BOOK_1) + ''',                                      ');
         Sql.Add('  ' + '''' + Trim(REM) + ''',                                            ');
         Sql.Add('  CONVERT(CHAR(8),GETDATE(),112),                                        ');
         Sql.Add('  ' + '''' + Trim(s_Userid) + ''',                                       ');
         Sql.Add('  (SELECT MAX(WEEK_SEQ) FROM GBKJFEET                                    ');
         Sql.Add('     WHERE ID       = ''' + Trim(ID) + '''                               ');
         Sql.Add('       AND KJO_WEEK = ''' + Trim(KJO_WEEK) + '''                         ');
         Sql.Add('       AND KJO_CD   = ''' + Trim(KJO_CD) + '''     ))                    ');
         Sql.Add(' END                                                                     ');
         Sql.Add(' ELSE                                                                    ');
         Sql.Add(' BEGIN                                                                   ');
         Sql.Add('  INSERT INTO GBKJFEET (ID,KJO_WEEK,KJO_CD,KJO_MONY,                     ');
         Sql.Add('         COST_UNT_CD,PY_BOOK_1,REM,EDIT_DT,EDIT_ID,WEEK_SEQ ) VALUES (   ');
         Sql.Add('  ' + '''' + Trim(ID) + ''',                                             ');
         Sql.Add('  ' + '''' + Trim(KJO_WEEK) + ''',                                       ');
         Sql.Add('  ' + '''' + Trim(KJO_CD) + ''',                                         ');
         Sql.Add('  ' + Trim(FloatToStr(KJO_MONY)) + ',                                    ');
         Sql.Add('  ' + '''' + Trim(COST_UNT_CD) + ''',                                    ');
         Sql.Add('  ' + '''' + Trim(PY_BOOK_1) + ''',                                      ');
         Sql.Add('  ' + '''' + Trim(REM) + ''',                                            ');
         Sql.Add('  CONVERT(CHAR(8),GETDATE(),112),                                        ');
         Sql.Add('  1                                                 )                    ');
         Sql.Add(' END                                                                     ');
         Memo1.Text := Sql.Text;
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   wADOQuery1.Destroy;
   Result := iResult;
end;

function TGA9700S.Search_SEQ(ID, KJO_WEEK, KJO_CD: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GADMCOS.ADOConn;
   with wADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT ISNULL(MAX(WEEK_SEQ), 0) + 1 FROM GBKJFEET    ');
      Sql.Add('WHERE ID       = ' + '''' + Trim(ID) + '''           ');
      Sql.Add('  AND KJO_WEEK = ' + '''' + Trim(KJO_WEEK) + '''     ');
      Sql.Add('  AND KJO_CD   = ' + '''' + Trim(KJO_CD) + '''       ');
      Open;
      if Trim(Fields[0].AsString) = '' then
      begin
         iResult := 1;
      end
      else
      begin
         iResult := Fields[0].AsInteger;
      end
   end;

   Result := iResult;
end;

end.

