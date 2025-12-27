unit GB1340T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
  DBCtrls, Db, DBClient, ADODB;

type
  TGB1340S = class(TForm)
    bbt_9501R: TBitBtn;
    bbt_Insert: TBitBtn;
    Panel1: TPanel;
    DBGridEH1: TDBGridEH;
    bbt_Delete: TBitBtn;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    bbt_Save: TBitBtn;
    ed_Id: TEdit;
    DS1: TDataSource;
    DS2: TDataSource;
    StatusBar1: TStatusBar;
    lb_Id: TLabel;
    lb_Name1: TLabel;
    ed_Nm: TEdit;
    bbt_Exit: TBitBtn;
    gbx_ReadOnly: TGroupBox;
    lb_Nm: TLabel;
    lb_JobNm: TLabel;
    lb_PosrkNm: TLabel;
    lb_CostUntNm: TLabel;
    lb_Ssn: TLabel;
    lb_InHospiDt: TLabel;
    lb_RetDt: TLabel;
    lb_Pystep: TLabel;
    Label1: TLabel;
    dbed_NM: TDBEdit;
    dbed_Ssn: TDBEdit;
    dbed_CostUntNm: TDBEdit;
    dbed_JobNm: TDBEdit;
    dbed_PosrkNm: TDBEdit;
    dbed_InHospiDt: TDBEdit;
    dbed_RetDt: TDBEdit;
    dbed_Newpystep: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit6: TDBEdit;
    gbx_Modify: TGroupBox;
    lb_Careins: TLabel;
    lb_Addr: TLabel;
    Label3: TLabel;
    lb_AddrNm: TLabel;
    lb_CareFix: TLabel;
    sbt_AddrNm: TSpeedButton;
    dbed_Careins: TDBEdit;
    dbed_Addrzip: TDBEdit;
    dbed_Addr: TDBEdit;
    dbed_NpenGrcd: TDBEdit;
    ed_Town: TEdit;
    Timer_Save: TTimer;
    pn_Save: TPanel;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_PosrkNm: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1CAREINS_NO: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1NPEN_GRCD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1SEX: TStringField;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2REL_CD: TStringField;
    CDSet2Lu_RelNm: TStringField;
    CDSet2SSN: TStringField;
    CDSet2NM: TStringField;
    CDSet2GAIN_DT: TStringField;
    CDSet2LOSE_DT: TStringField;
    CDSet2TRT_AREA: TStringField;
    CDSet2FM_ALW_CLS: TStringField;
    CDSet2EDIT_DT: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet2SEQ: TIntegerField;
    CDSet2FM_ALW_FDT: TStringField;
    CDSet2FM_ALW_TDT: TStringField;
    Memo1: TMemo;
    CDSet012: TADOQuery;
    DataSource12: TDataSource;
    CDSet2SPSE: TStringField;
    CDSet2DTAX_SPRT: TIntegerField;
    CDSet2ROLD_SPRT: TIntegerField;
    CDSet2CRIPPLE: TIntegerField;
    CDSet2BRNGUP: TStringField;
    CDSet2EDUMONY: TBCDField;
    CDSet2EDUMONY2: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet2NewRecord(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure ed_IdChange(Sender: TObject);
    procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1NPEN_GRCDChange(Sender: TField);
    procedure CDSet1CAREINS_NOChange(Sender: TField);
    procedure CDSet1ADDR_ZIPChange(Sender: TField);
    procedure ed_TownKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1ADDRChange(Sender: TField);
    procedure sbt_AddrNmClick(Sender: TObject);
    procedure bbt_9501RClick(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure Timer_SaveTimer(Sender: TObject);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure CDSet2AfterInsert(DataSet: TDataSet);
    procedure CDSet2BeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    iResult : String;
  public
    { Public declarations }
  end;

var
  GB1340S: TGB1340S;

implementation

uses mUtils, GB1112T, GBDMT, GB5201T, GB1340B, GASPLHT, PCLASS1, PCLASS2;

{$R *.DFM}

procedure TGB1340S.FormShow(Sender: TObject);
begin
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
  if CDSet012.Active = False then CDSet012.Active := True;
end;

procedure TGB1340S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet2 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    Post;
                end;
        mrCancel : Cancel;
    end;
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
  if CDSet012.Active = True then CDSet012.Active := False;
end;

procedure TGB1340S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1340S := nil;
  Action := caFree;
end;

procedure TGB1340S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1340S.Close;
end;

procedure TGB1340S.ed_IdChange(Sender: TObject);
begin
  ed_Nm.Clear;
  
  if CDSet2.Active = True then
  begin
    CDSet1.Active := False;
    CDSet2.Active := False;
    lb_AddrNm.Caption := '';
    bbt_Save.Enabled   := False;
    bbt_Delete.Enabled := False;
  end;
end;

procedure TGB1340S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( key = vk_Return ) and
     (Length(Trim(ed_Id.Text)) <> 0) then
    bbt_QueryClick(Sender);
end;

procedure TGB1340S.bbt_QueryClick(Sender: TObject);
begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                                     |
//#|      Description     : 급기본정보테이블을 조회한다.                        |
//#|                        1340T에서 필요함                                    |
//#|      Relational Table: GBSALBCT, GAINSAMT                                  |
//#|      AUTHOR          :                                                     |
//#+----------------------------------------------------------------------------+
  with CDSet1 do
  begin
     Try
          memo1.Text := '';
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          Sql.Clear;
          Sql.Add('  SELECT                                                     ');
          Sql.Add('           /*개인번호         */     A.ID                  ID    ,  ');
          Sql.Add('           /*성별             */     CASE SUBSTRING(B.SSN,7,1) WHEN ''1'' THEN ''남'' ELSE ''여'' END   SEX ,  ');
          Sql.Add('           /*성명             */     A.NM                  NM          ,  ');
          Sql.Add('           /*주민등록번호     */     B.SSN                 SSN         ,  ');
          Sql.Add('           /*직종코드         */     A.JOBTYPE_CD          JOBTYPE_CD  ,  ');
          Sql.Add('           /*직급코드         */     A.POSRK_CD            POSRK_CD    ,  ');
          Sql.Add('           /*호봉             */     A.NEW_PYSTEP          NEW_PYSTEP  ,  ');
          Sql.Add('           /*책임회계단위코드 */     A.COST_UNT_CD         COST_UNT_CD ,  ');
          Sql.Add('           /*입사일자         */     A.IN_HOSPI_DT         IN_HOSPI_DT ,  ');
          Sql.Add('           /*퇴직일자         */     A.RET_DT              RET_DT      ,  ');
          Sql.Add('           /*의료보험증번호   */     SUBSTRING(A.CAREINS_NO,1,5)  CAREINS_NO  , ');
          Sql.Add('           /*국민연금등급     */     A.NPEN_GRCD           NPEN_GRCD   ,  ');
          Sql.Add('           /*우편번호(인사마스터)*/  B.ADDR_ZIP          ADDR_ZIP    ,  ');
          Sql.Add('           /*주소(인사마스터) */     B.ADDR              ADDR           ');
          Sql.Add('    FROM  GBSALBCT A, GAINSAMT B      ');
          Sql.Add('    WHERE 1 = 1 ');
          if Trim(ed_Id.Text) <> '' then
          Sql.Add('        AND  A.ID =' + '''' + Trim(ed_Id.Text) + '''    ');
          Sql.Add('        AND  A.ID *= B.ID              ');
          memo1.Text := Sql.Text;
          open;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
  end;                                                 

  if CDSet1.RecordCount < 1 then {GBSALBCT에 직원 자료가 없다면}
  begin
    MessageDlg('급여기본정보에 해당 직원자료가 없습니다.' + #13 +
               '개인번호를 확인 후 조회하십시요.', mtWarning, [mbOK],0 );
    ed_Id.SelectAll;
    Exit;
  end;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 의료보험 가족사항 정보를 급여기본정보테이블과       |
//#|                        JOIN하여  조회한다.    (GB9110T에서 필요함)         |
//#|      Relational Table: GBCAREFT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
  with CDSet2 do
  begin
     memo1.Text := '';
     Sql.Clear;
     Sql.Add('  SELECT  *                                                     ');
{     Sql.Add('           /*개인번호        */   ID              ID         ,  ');
     Sql.Add('           /*관계            */   REL_CD          REL_CD     ,  ');
     Sql.Add('           /*주민번호        */   SSN             SSN        ,  ');
     Sql.Add('           /*성명            */   NM              NM         ,  ');
     Sql.Add('           /*자격취득일자    */   GAIN_DT         GAIN_DT    ,  ');
     Sql.Add('           /*자격상실일자    */   LOSE_DT         LOSE_DT    ,  ');
     Sql.Add('           /*진료지역        */   TRT_AREA        TRT_AREA   ,  ');
     Sql.Add('           /*가족수당적용여부*/   FM_ALW_CLS      FM_ALW_CLS ,  ');
     Sql.Add('           /*수정일          */   EDIT_DT         EDIT_DT    ,  ');
     Sql.Add('           /*수정자          */   EDIT_ID         EDIT_ID    ,  ');
     Sql.Add('           /*순번            */   SEQ             SEQ        ,  ');
     Sql.Add('           /*가족수당시작일자*/   FM_ALW_FDT      FM_ALW_FDT ,  ');
     Sql.Add('           /*가족수당종료일자*/   FM_ALW_TDT      FM_ALW_TDT    ');
}
     Sql.Add('    FROM  GBCAREFT                                              ');
     Sql.Add('    WHERE 1 = 1 ');
     if Trim(ed_Id.Text) <> '' then
     Sql.Add('     AND  ID  =' + '''' + Trim(ed_Id.Text) + '''  ');
     if Trim(ed_Id.Text) <> '' then
     memo1.Text := Sql.Text;
     open;
  end;


  {의료보험가족사항테이블에 자료가 등록되지 않았다면}
  if CDSet2.RecordCount < 1 then
  begin
    if MessageDlg('해당 개인번호 직원의 의료보험가족사항 자료가 없습니다.'
                  +#13+'신규로 입력하시겠습니까?',
                   mtConfirmation, [mbYes,mbNo],0) = mrNo then
    begin
      lb_AddrNm.Caption := '';
      ed_Id.SelectAll;
      ed_Id.SetFocus;
    end
    else
    begin
      if Length(CDSet1RET_DT.Value ) > 0 then {퇴직 일i자가 입력되어 있다면}
      begin
        if MessageDlg('퇴직일자가 들어있습니다. ' + #13 +
                      '계속하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrNo then
        begin
          ed_Id.Clear;
          ed_Nm.Clear;
          ed_Id.SetFocus;
          lb_AddrNm.Caption := '';
          Exit;
        end;
      end;

      bbt_InsertClick(Sender);
      bbt_Save.Enabled   := True;
      bbt_Delete.Enabled := True;
    end;
  end
  else {의료보험 가족사항테이블에 등록되어 있다면}
  begin
    bbt_Save.Enabled   := True;
    bbt_Delete.Enabled := True;
    DBGridEH1.SetFocus;
  end;
end;

procedure TGB1340S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('개인번호를 조회 후 입력하십시요!');
    Exit;
  end;
  CDSet2.Append;
  DBGridEH1.SetFocus;
end;

procedure TGB1340S.CDSet2NewRecord(DataSet: TDataSet);
var s_Cur : String;
begin
  CDSet2ID.Value      := ed_ID.Text;
  DBGridEH1.SelectedField := CDSet2Lu_RelNm;
  DBGridEH1.EditorMode := True;
  DBGridEH1.SetFocus;
  bbt_Save.Enabled := True;
end;

procedure TGB1340S.bbt_DeleteClick(Sender: TObject);
begin
  if CDSet2.IsEmpty then
  begin
    ShowMessage('입력된 내용이 없습니다!');
    Exit;
  end;

  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
     iResult := FAllTableFieldDeleteQuery_I(CDSet2,'GBCAREFT');
     //iResult := FGBCAREFT_D1( CDSet2.FieldByName('ID').AsString,
     //                         CDSet2.FieldByName('SSN').AsString,
     //                         CDSet2.FieldByName('SEQ').AsInteger);
     if iResult = 'OK' then
          CDSet2.Delete;

    if CDSet2.RecordCount < 1 then
    begin
      bbt_Delete.Enabled := False;
    end
  end;
end;

procedure TGB1340S.bbt_SaveClick(Sender: TObject);
var
  i_cnt : Integer;
  iResult : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('개인별 조회 후 저장하십시요!');
    ed_Id.SetFocus;
    Exit;
  end;

  if not CDSet2.Active then
  begin
    ShowMessage('조회 후 저장하십시요!');
    Exit;
  end;

  if Length( CDSet2SSN.Value ) <> 13 then
  begin
    ShowMessage('주민등록번호를 정확히 입력하십시요 !');
    DBGridEH1.SelectedField := CDSet2SSN;
    DBGridEH1.EditorMode := True;
    DBGridEH1.SetFocus;
    Exit;
  end;

  if Length( CDSet2REL_CD.Value ) = 0 then
  begin
    ShowMessage('관계를 정확히 선택하십시요 !');
    DBGridEH1.SelectedField := CDSet2Lu_RelNm;
    DBGridEH1.EditorMode := True;
    DBGridEH1.SetFocus;
    Exit;
  end;

  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                try
                    if iResult = 'OK' then
                    begin
                         CDSet2.Post;
           {수당시작일만 있고, 수당 종료일이 없는 인원수를 count하여
            급여기본정보(GBSALBCT)의 부양가족 수에 반영한다. BEGIN }
{* → 복지과 요청시 remark를 handling한다.
                  i_cnt := 0;
                  With CDSet2 do
                  begin
                    First;
                    While Not Eof do
                    begin
                      if ( Length(CDSet2FM_ALW_FDT.Value) = 8 ) and
                         ( Length(CDSet2FM_ALW_TDT.Value) = 0 ) then
                          Inc(i_cnt);
                      Next;
                    end;
                    First;
                  end;

                  if MessageDlg('급여기본정보의 부양가족 수를 '+IntToStr(i_cnt)+'으로 수정하시겠습니까?',
                              mtInformation, [mbYes,mbNo],0) = mrNo then
                     Exit ;

                  //조건에 해당하는 자료 추가
                  rc := gba_upd_GBSALBCT1340_sprt( i_cnt,
                                                   CDSet1ID.Value);

                  if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT1340_sprt',RpcErrorMsg) then
                    ShowMessage('급여기본정보의 부양가족 수정에 실패하였습니다.'+#13+
                                '확인하십시요.');
*)
           {수당시작일만 있고, 수당 종료일이 없는 인원수를 count하여
            급여기본정보(GBSALBCT)의 부양가족 수에 반영한다. END }
                    end;
                finally
                end;
              end;
      mrNo : CDSet2.Cancel;
  end;

  {저장 후 개인번호로 focus를 보내달라는 요청(김성철) 1999.12.30}
  ed_Id.SetFocus;
  ed_Id.SelectAll;
end;




procedure TGB1340S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle,WM_KEYDOWN,VK_TAB,0);
end;

procedure TGB1340S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  {F4를 누르면 화면 Clear시킴}
  if key = vk_F4 then
  begin
    ed_Id.Clear;
    ed_Nm.Clear;
    CDSet1.Active := False;
    CDSet2.Active := False;
    ed_Id.SetFocus;
  end;
  {F5를 누르면 carrot이 ed_Id로 이동}
  if  key = VK_F5  then
  begin
    ed_Id.SetFocus;
    ed_Id.SelectAll;
  end;
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;  
end;

procedure TGB1340S.ed_NmKeyPress(Sender: TObject; var Key: Char);
begin
 if (Key = #13) and (Length(Trim(ed_NM.Text)) > 0) then
  begin
    GB1112S := TGB1112S.Create(Self);
    Try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         GB1112S := TGB1112S.Create(Application);
         with GB1112S.CDSetnm do
         begin
               Sql.Clear;
               Sql.Add(' SELECT * FROM GAINSAMT ');
               Sql.Add(' WHERE NM LIKE ' + '''' + Trim(ed_Nm.Text) + '%'' ');
               Open;
         end;
    finally
         GASPLHS.Hide;
         GASPLHS.Free;
    end;

    if GB1112S.CDSetnm.IsEmpty then
    begin
      ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 '+#13+
                  '인사마스터에 없습니다 !');
      GB1112S.Free;
      Exit;
    end;

    // 동명이인이 없고 한명뿐이라면 바로 화면에 띄운다.
    if ( GB1112S.CDSetnm.RecordCount = 1 ) then
    begin
      ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      bbt_QueryClick(Sender);
      GB1112S.Free;
      Exit;
    end;

    //동명이인이 있을 경우 화면을 띄운다
    if GB1112S.ShowModal = mrOk then
    begin
      ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      bbt_QueryClick(Sender);
    end;
    GB1112S.Free;
  end;
end;

procedure TGB1340S.CDSet1AfterOpen(DataSet: TDataSet);
begin
    if (Length(CDSet1ADDR_ZIP.Value) > 0) and
       (Length(CDSet1ADDR_ZIP.Value) < 6) Then
    begin
      MessageDlg('우편번호가 부정확하게 입력되어 있습니다.'+#13+
                 '인사과에 확인하십시요.',mtWarning, [mbOK], 0 );
      lb_AddrNm.Caption := '';
      exit;
    end;
//###############################################################################
//#|	RPC Name	: 					|
//#|	Description	: 우편번호를 조회한다.				        |
//#|	Relational Table: GAZIPNOT						|
//###############################################################################
    with GBDMS.CDSet_Zip do
    begin
          Sql.Clear;
          Sql.Add('  SELECT  ZIPCODE, ZIPNM  FROM GAZIPNOT  ');
          Sql.Add('  WHERE ZIPNM LIKE ISNULL(''%''||:ZIPNM_IN||''%'',ZIPNM) ');
          Sql.Add('    AND ZIPCODE  = ISNULL(:ZIPCODE_IN],ZIPCODE) ');
          Sql.Add('  ORDER BY ZIPCODE, ZIPNM ');
          //GBDMS.EP_Zip.SelectRPC.Params.ParamByName('ZIPCODE_i').Value :=
          //                                           CDSet1ADDR_ZIP.Value ;
          //GBDMS.EP_Zip.SelectRPC.Params.ParamByName('ZIPNM_i').Value := '';
          Parameters.ParamByName('ZIPCODE_IN').Value := CDSet1ADDR_ZIP.Value ;
          Parameters.ParamByName('ZIPNM_IN').Value :=  '';
          open;
    end;

    if GBDMS.CDSet_Zip.RecordCount < 1 Then
    begin
      ShowMessage('해당 우편번호가 존재하지 않습니다!');
      lb_AddrNm.Caption := '';
      exit;
    end;

    lb_AddrNm.Caption := GBDMS.CDSet_ZipZIPNM.Value;
end;

procedure TGB1340S.CDSet1ADDR_ZIPChange(Sender: TField);
var
   rc : integer;
   RpcErrorMsg: TPchar;
begin
  if Length( CDSet1ADDR_ZIP.NewValue) <> 6 then
  begin
    MessageDlg('우편번호은 6자리 입니다.',mtInformation, [mbOK],0);
    dbed_Addrzip.SelectAll;
    dbed_Addrzip.SetFocus;
    Exit;
  end;

    lb_AddrNm.Caption := '';

//###############################################################################
//#|	RPC Name	: 					|
//#|	Description	: 우편번호를 조회한다.				        |
//#|	Relational Table: GAZIPNOT						|
//###############################################################################
    with GBDMS.CDSet_Zip do
    begin
          Sql.Clear;
          Sql.Add('  SELECT  ZIPCODE, ZIPNM  FROM GAZIPNOT  ');
          Sql.Add('  WHERE ZIPNM LIKE ISNULL(''%''||:ZIPNM_IN||''%'',ZIPNM) ');
          Sql.Add('    AND ZIPCODE  = ISNULL(:ZIPCODE_IN],ZIPCODE) ');
          Sql.Add('  ORDER BY ZIPCODE, ZIPNM ');
          //GBDMS.EP_Zip.SelectRPC.Params.ParamByName('ZIPCODE_i').Value :=
          //                                           CDSet1ADDR_ZIP.Value ;
          //GBDMS.EP_Zip.SelectRPC.Params.ParamByName('ZIPNM_i').Value := '';
          Parameters.ParamByName('ZIPCODE_IN').Value := CDSet1ADDR_ZIP.Value ;
          Parameters.ParamByName('ZIPNM_IN').Value :=  '';
          open;
    end;

    if GBDMS.CDSet_Zip.RecordCount < 1 Then
    begin
      ShowMessage('해당 우편번호가 존재하지 않습니다!');
      dbed_Addrzip.Clear;
      dbed_Addrzip.SetFocus;
      exit;
    end;

    lb_AddrNm.Caption := GBDMS.CDSet_ZipZIPNM.Value;

(*    if MessageDlg('급여기본정보의 우편번호를 수정하시겠습니까?',
                  mtWarning,[mbYes,mbNo],0)= mrNo then
       Exit;

    {조건에 해당하는 자료 추가}
    rc := gba_upd_GBSALBCT1340_addrzip( CDSet1ADDR_ZIP.NewValue,
                                        CDSet1ID.Value);

    if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT1340_addrzip',RpcErrorMsg) then
      ShowMessage('급여기본정보의 우편번호 수정에 실패하였습니다.'+#13+
                  '확인하십시요.')
    else
      ShowMessage('수정하였습니다.');
*)
end;

procedure TGB1340S.CDSet1ADDRChange(Sender: TField);
var
   rc : integer;
   RpcErrorMsg: TPchar;
begin
  if MessageDlg('급여기본정보의 주소를 수정하시겠습니까?',
                mtWarning,[mbYes,mbNo],0)= mrNo then
     Exit;
(*
  {조건에 해당하는 자료 추가}
  rc := gba_upd_GBSALBCT1340_addr( CDSet1ADDR_ZIP.NewValue,
                                   CDSet1ADDR.NewValue,
                                   CDSet1ID.Value);

  if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT1340_addr',RpcErrorMsg) then
    ShowMessage('급여기본정보의 주소 수정에 실패하였습니다.'+#13+
                '확인하십시요.')
  else
    ShowMessage('수정하였습니다.');   *)
end;

procedure TGB1340S.CDSet1NPEN_GRCDChange(Sender: TField);
var
   rc : integer;
   RpcErrorMsg: TPchar;
begin
  if Length( CDSet1NPEN_GRCD.NewValue) <> 2 then
  begin
    MessageDlg('국민연금 등급은 2자리 입니다.',mtInformation, [mbOK],0);
    dbed_NpenGrcd.SelectAll;
    dbed_NpenGrcd.SetFocus;
    Exit;
  end;

  if MessageDlg('급여기본정보의 국민연금등급과 금액을 수정하시겠습니까?',
                mtWarning,[mbYes,mbNo],0)= mrNo then
     Exit;
(*
  {조건에 해당하는 자료 추가}
  rc := gba_upd_GBSALBCT1340_npen( CDSet1NPEN_GRCD.NewValue,
                                   CDSet1ID.Value);

  if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT1340_npen',RpcErrorMsg) then
    ShowMessage('급여기본정보의 국민연금 등급/금액 수정에 실패하였습니다.'+#13+
                '확인하십시요.')
  else
    ShowMessage('수정하였습니다.');   *)
end;

procedure TGB1340S.CDSet1CAREINS_NOChange(Sender: TField);
var
   rc : integer;
   RpcErrorMsg: TPchar;
begin
  if MessageDlg('급여기본정보의 의료보험증 번호를 수정하시겠습니까?',
                mtWarning,[mbYes,mbNo],0)= mrNo then
     Exit;
(*
  {조건에 해당하는 자료 추가}
  rc := gba_upd_GBSALBCT1340_careno( CDSet1CAREINS_NO.NewValue,
                                     CDSet1ID.Value);

  if not RpcCallNoError(upd,rc,'gba_upd_GBSALBCT1340_careno',RpcErrorMsg) then
    ShowMessage('급여기본정보의 의료보험증 번호 수정에 실패하였습니다.'+#13+
                '확인하십시요.')
  else
    ShowMessage('수정하였습니다.');   *)
end;

procedure TGB1340S.ed_TownKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 Then
  begin
    if Length(ed_Town.Text) = 0 Then
      SelectNext(ActiveControl as TWinControl, True, True)
    else
    begin
      {우편번호 및 주소 가져오기 - Form 실행}
      GB5201S := TGB5201S.Create(Application);
      GB5201S.ShowModal;

      if GBDMS.CDSet_Zip.Active = True Then
      begin
        CDSet1.Edit;
        CDSet1ADDR_ZIP.Value := GBDMS.CDSet_ZipZIPCODE.Value;
        lb_AddrNm.Caption := GBDMS.CDSet_ZipZIPNM.Value;

        ed_Town.Text := '';
        dbed_ADDR.SetFocus;
      end;
    end;
  end;
end;

procedure TGB1340S.sbt_AddrNmClick(Sender: TObject);
begin
  MessageDlg('주소 일부를 입력하고 Enter를 누르면 조회됩니다.',
             mtInformation,[mbOK],0);
  ed_Town.SetFocus;           
end;

procedure TGB1340S.bbt_9501RClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('개인번호를 조회 후 출력하십시요!');
    ed_Id.SetFocus;
    Exit;
  end;

  if CDSet2.State in [dsInsert, dsEdit] then
  begin
    ShowMessage('수정사항을 저장 후 출력하십시요!');
    DBGridEH1.SetFocus;
    Exit;
  end;
  GB1340R := TGB1340R.Create(Self);
  GB1340R.QuickRep1.PreviewInitialState := wsMaximized;
  GB1340R.QuickRep1.Preview;
  GB1340R.Close;
end;

procedure TGB1340S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  if not Column.Field.Calculated then
  begin
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet2.IndexName := Column.Field.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet2.IndexName := Column.Field.KeyFields;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB1340S.Timer_SaveTimer(Sender: TObject);
begin
  pn_Save.Visible := True;

  if Timer_Save.Interval = 1000 Then
  begin
    pn_Save.Visible := False;
    Timer_Save.Enabled := False;
    Timer_Save.Interval := 1;
  end
  else
    Timer_Save.Interval := 1000;
end;

procedure TGB1340S.DBGridEH1ColExit(Sender: TObject);
var d_tmp : TDate;
    i_tmp : Integer;
begin
  if ( DBGridEH1.SelectedField = CDSet2GAIN_DT ) and
     ( Length(CDSet2GAIN_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet2GAIN_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if ( DBGridEH1.SelectedField = CDSet2LOSE_DT ) and
     ( Length(CDSet2LOSE_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet2LOSE_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if ( DBGridEH1.SelectedField = CDSet2FM_ALW_FDT ) and
     ( Length(CDSet2FM_ALW_FDT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet2FM_ALW_FDT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if ( DBGridEH1.SelectedField = CDSet2FM_ALW_TDT ) and
     ( Length(CDSet2FM_ALW_TDT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet2FM_ALW_TDT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }
end;

procedure TGB1340S.CDSet2AfterInsert(DataSet: TDataSet);
begin
  if CDSet2.State in [dsEdit,dsInsert] then
  begin
    CDSet2.FieldByName('EDIT_ID').AsString := s_UserId;
    GBDMS.CDSet_Sysdate.Active := True;
    CDSet2.FieldByName('EDIT_DT').AsString := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
    GBDMS.CDSet_Sysdate.Active := False;
    CDSet2.FieldByName('ID').AsString := Trim(ed_Id.Text);
    CDSet2.FieldByName('SEQ').AsInteger := FGBCAREFT_MAXSEQ_S1(Trim(ed_Id.Text));
  end;
end;


procedure TGB1340S.CDSet2BeforePost(DataSet: TDataSet);
begin
     if CDSet2.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSet2,'GBCAREFT')
     else if CDSet2.State in [DsEdit] then
          iResult := FAllTableFieldUpDateQuery_I(CDSet2,'GBCAREFT');
end;

end.
