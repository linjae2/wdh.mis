//--------------------------------------------------------------------------------//
//  Form Id     : GE2103S0
//  Description : 구매요구 유형자산 구매요구관리(신청)
//  Remark      : 물품코드가 존재할 수 도 없을 수 도 있다.  
//  DATE        : 1999, 3, 26
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2103T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,      ADODB, variants;

type
  TGE2103S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    bbt_Delete: TBitBtn;
    dbgd_UseDept: TDBGrid;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    BitBtn6: TBitBtn;
    bbt_Save: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    Label9: TLabel;
    Label8: TLabel;
    Label11: TLabel;
    stx_MtrCnt: TStaticText;
    Combx_AdmDept: TComboBox;
    stx_AdmDept: TStaticText;
    dtp_Dte: TDateTimePicker;
    DBNavigator1: TDBNavigator;
    bbt_Insert: TBitBtn;
    Combx_AsstCls: TComboBox;
    Label7: TLabel;
    DS_UseDept: TDataSource;
    Bbt_Search: TBitBtn;
    stx_AsstCls: TStaticText;
    DS_MtrQry: TDataSource;
    Panel5: TPanel;
    Label13: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    StaticText3: TStaticText;
    ed_Yr: TEdit;
    ed_Seq: TEdit;
    ed_Dept: TEdit;
    Label5: TLabel;
    CDSet_Cloned: TADOQuery;
    CDSet_UseDept: TADOQuery;
    CDSet_UseDeptA_DTE: TStringField;
    CDSet_UseDeptA_MTR_CNT: TIntegerField;
    CDSet_UseDeptA_ADM_DEPT: TStringField;
    CDSet_UseDeptA_BUY_REQ_RSN: TStringField;
    CDSet_UseDeptA_REG_CD: TStringField;
    CDSet_UseDeptA_BUY_REQ_CLS: TStringField;
    CDSet_UseDeptA_PROC_END_YN: TStringField;
    CDSet_UseDeptA_PROC_END_DTE: TStringField;
    CDSet_UseDeptB_LINE_NO: TStringField;
    CDSet_UseDeptB_ASSET_CLS: TStringField;
    CDSet_UseDeptB_MTR_CD: TStringField;
    CDSet_UseDeptB_MTR_SUBCD: TStringField;
    CDSet_UseDeptB_MTR_NM: TStringField;
    CDSet_UseDeptB_MTR_SZ: TStringField;
    CDSet_UseDeptB_UNT: TStringField;
    CDSet_UseDeptB_REQ_DTE: TStringField;
    CDSet_UseDeptB_REQ_QTY: TFloatField;
    CDSet_UseDeptA_ID: TStringField;
    CDSet_UseDeptA_USER_DATE: TStringField;
    CDSet_UseDeptStateFlag: TStringField;
    CDSet_MtrQry: TADOQuery;
    CDSet_MtrQryASSET_CLS: TStringField;
    CDSet_MtrQryMTR_CD: TStringField;
    CDSet_MtrQryMTR_SUBCD: TStringField;
    CDSet_MtrQryMTR_NM_KOR: TStringField;
    CDSet_MtrQrySZ: TStringField;
    CDSet_MtrQryUNT: TStringField;
    CDSet_UseDeptACCT_CD: TStringField;
    CDSet_MtrQryACCT_CD: TStringField;
    Panel4: TPanel;
    Label4: TLabel;
    ed_BuyRsn: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_CloseClick(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Combx_AdmDeptClick(Sender: TObject);
    procedure Combx_AdmDeptKeyPress(Sender: TObject; var Key: Char);
    procedure Combx_AsstClsChange(Sender: TObject);
    procedure Combx_AsstClsExit(Sender: TObject);
    procedure Combx_AsstClsClick(Sender: TObject);
    procedure DS_UseDeptDataChange(Sender: TObject; Field: TField);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure ed_BuyRsnExit(Sender: TObject);
    procedure dtp_DteChange(Sender: TObject);
    procedure CDSet_UseDept1AfterDelete(DataSet: TDataSet);
    procedure CDSet_UseDept1AfterEdit(DataSet: TDataSet);
    procedure CDSet_UseDept1AfterOpen(DataSet: TDataSet);
    procedure CDSet_UseDept1BeforeDelete(DataSet: TDataSet);
    procedure CDSet_UseDept1BeforeInsert(DataSet: TDataSet);
    procedure dbgd_UseDeptColExit(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CDSet_UseDept1NewRecord(DataSet: TDataSet);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure dbgd_UseDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet_UseDept1BeforeCancel(DataSet: TDataSet);
    procedure DS_UseDeptStateChange(Sender: TObject);
    procedure ed_DeptChange(Sender: TObject);
    procedure Combx_AdmDeptChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Combx_AdmDeptExit(Sender: TObject);
  private
    { Private declarations }
  public
     sBuyReqRsn, sAdmDept, sAssetCls, sAskDate: String;  // insert시 생기는 공백을 채우기위한 변수선언
     iRecCount : Integer;      // line_no 증가 위한 변수
     dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dStateFlag : String;  // delete 함수를 위한 변수
     REQ_DTE : Variant; // 신청날짜를 담기위한 변수
    { Public declarations }
  end;

var
  GE2103S0: TGE2103S0;

implementation

uses DBT1, GE8204T0, ge1_t_01_c, GeFunc, GEWait, DBT0; //GE8201T0,

{$R *.DFM}


procedure TGE2103S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   ge2103S0 := nil;
end;

procedure TGE2103S0.bbt_CloseClick(Sender: TObject);
begin
  close;
end;

procedure TGE2103S0.BitBtn6Click(Sender: TObject);
begin
  GE8204S0           := ShowClientWindow(TGE8204S0, GE8204S0);
  GE8204S0.Temp_Dept_NM        := '';
  GE8204S0.hCallForm := Self.Handle;
  GE8204S0.cboDeptNM.Text := '';
  GE8204S0.FormCreate(Sender);

{  2004-09-16 물품코드조회 화면 변경...
   if (GE8201S0 = nil) then Application.CreateForm(TGE8201S0, GE8201S0)
                       else BringWindowToTop(GE8201S0.Handle);
   GE8201S0.hCallForm := Self.Handle;
   }
end;

procedure TGE2103S0.FormCreate(Sender: TObject);
begin
  dtp_Dte.Date := Date;
  Combx_AsstCls.Text := '2';
//  CDSet_UseDept.Open;
//  CDSet_UseDept.Insert;

  with DM1.CDSet_Dept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_AdmDept.Items.Add(FieldbyName('DEPT_CD').AsString);
      Next;
    end;
  end;
    with CDSet_UseDept do
    begin
      Active := False;
      with SQL do begin
      	Clear;
        ADD(' select 	A.DTE      A_DTE,            ');
        ADD('		A.MTR_CNT       A_MTR_CNT,      ');
        ADD('		A.ADM_DEPT      A_ADM_DEPT,     ');
        ADD('		A.BUY_REQ_RSN   A_BUY_REQ_RSN,  ');
        ADD('		A.REG_CD        A_REG_CD,       ');
        ADD('		A.BUY_REQ_CLS   A_BUY_REQ_CLS,  ');
        ADD('		A.PROC_END_YN   A_PROC_END_YN,  ');
        ADD('		A.PROC_END_DTE  A_PROC_END_DTE, ');
        ADD('		convert(char, B.LINE_NO)       B_LINE_NO,      ');
        ADD('		B.ASSET_CLS     B_ASSET_CLS,    ');
        ADD('		B.MTR_CD        B_MTR_CD,       ');
        ADD('		B.MTR_SUBCD     B_MTR_SUBCD,    ');
        ADD('		B.MTR_NM        B_MTR_NM,       ');
        ADD('		B.MTR_SZ        B_MTR_SZ,       ');
        ADD('		B.UNT           B_UNT,          ');
        ADD('		B.REQ_DTE       B_REQ_DTE,      ');
        ADD('		B.ACCT_CD       ACCT_CD,        ');   //2004-08-12     
        ADD('		B.REQ_QTY       B_REQ_QTY,      ');
        ADD('		A.ID            A_ID,           ');
        ADD('		A.USER_DATE     A_USER_DATE,    ');
        ADD('   '' '' StateFlag            ');
        ADD('   from                           ');
        ADD('	GEBRCMAT A, GEBRDEAT B    ');
        ADD('  Where A.BUY_CLS = B.BUY_CLS     ');
        ADD('   And	A.DEPT_CD = B.DEPT_CD     ');
        ADD('   And	A.YR      = B.YR          ');
        ADD('   And	A.SEQ     = B.SEQ         ');
        ADD('   And	A.BUY_CLS = ''K''           ');
        ADD('   And  A.DEPT_CD = '''+ed_Dept.Text+'''    ');
        ADD('   And  A.YR      = '''+ed_Yr.Text+'''         ');
        ADD('   And	A.SEQ     = convert(integer, '''+ed_Seq.Text+''')   ');
        ADD(' order by B_LINE_NO							 ');
      end;
      Active := True;
    end;
  
end;

procedure TGE2103S0.Combx_AdmDeptClick(Sender: TObject);
begin
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_AdmDept.Text;
    CDSet_Eqal.Active := True;
    stx_AdmDept.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;
end;

procedure TGE2103S0.Combx_AdmDeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then Combx_AdmDeptClick(Sender);
end;

procedure TGE2103S0.Combx_AsstClsChange(Sender: TObject);
begin
  case Combx_AsstCls.ItemIndex of
    0 : stx_AsstCls.Caption := '유형자산';
    1 : stx_AsstCls.Caption := '부외자산';
    2 : stx_AsstCls.Caption := '직접비용';
  end;

end;

procedure TGE2103S0.Combx_AsstClsExit(Sender: TObject);
var
 TempMark : TBookMark;
begin
  with CDSet_UseDept do
  begin
   if not(Active) then  exit;

   TempMark := GetBookmark;
   First;
   DisableControls;
     while not EOF do
     begin
       Edit;
       FieldByName('B_ASSET_CLS').Value := Combx_AsstCls.Text;
       Next;
     end;
   EnableControls;
   GotoBookmark(TempMark);
   FreeBookmark(TempMark);
  end;
end;

procedure TGE2103S0.Combx_AsstClsClick(Sender: TObject);
begin
  if Combx_AsstCls.Text = '2' then
    stx_AsstCls.Caption := '유형자산'
  else  if Combx_AsstCls.Text = '3' then
    stx_AsstCls.Caption := '부외자산'
  else  if Combx_AsstCls.Text = '4' then
    stx_AsstCls.Caption := '직접비용';
end;

procedure TGE2103S0.DS_UseDeptDataChange(Sender: TObject; Field: TField);
begin
  stx_MtrCnt.Caption := IntToStr(CDSet_UseDept.RecordCount);
end;

procedure TGE2103S0.Bbt_SearchClick(Sender: TObject);
begin
    if (ed_Dept.Text = '') then
    begin
      MessageDlg('구매요구부서를 입력하십시요.!!', mtWarning, [mbOK],0);
      Exit;
    end;

    if TBitBtn(Sender).Name = 'Bbt_Search' then
    begin
      ShowWait(1);
      Application.ProcessMessages;
    end;

    with CDSet_UseDept do
    begin
      Active := False;
      with SQL do begin
      	Clear;
        ADD(' select 	A.DTE      A_DTE,            ');
        ADD('		A.MTR_CNT       A_MTR_CNT,      ');
        ADD('		A.ADM_DEPT      A_ADM_DEPT,     ');
        ADD('		A.BUY_REQ_RSN   A_BUY_REQ_RSN,  ');
        ADD('		A.REG_CD        A_REG_CD,       ');
        ADD('		A.BUY_REQ_CLS   A_BUY_REQ_CLS,  ');
        ADD('		A.PROC_END_YN   A_PROC_END_YN,  ');
        ADD('		A.PROC_END_DTE  A_PROC_END_DTE, ');
        ADD('		convert(char, B.LINE_NO)       B_LINE_NO,      ');
        ADD('		B.ASSET_CLS     B_ASSET_CLS,    ');
        ADD('		B.MTR_CD        B_MTR_CD,       ');
        ADD('		B.MTR_SUBCD     B_MTR_SUBCD,    ');
        ADD('		B.MTR_NM        B_MTR_NM,       ');
        ADD('		B.MTR_SZ        B_MTR_SZ,       ');
        ADD('		B.UNT           B_UNT,          ');
        ADD('		B.REQ_DTE       B_REQ_DTE,      ');
        ADD('		B.REQ_QTY       B_REQ_QTY,      ');
        ADD('		A.ID            A_ID,           ');
        ADD('		A.USER_DATE     A_USER_DATE,    ');
        ADD('		B.ACCT_CD       ACCT_CD    ,    ');   //2004-08-12
        ADD('   '' '' StateFlag                ');
        ADD('   from                           ');
        ADD('	GEBRCMAT A, GEBRDEAT B    ');
        ADD('  Where A.BUY_CLS = B.BUY_CLS     ');
        ADD('   And	A.DEPT_CD = B.DEPT_CD     ');
        ADD('   And	A.YR      = B.YR          ');
        ADD('   And	A.SEQ     = B.SEQ         ');
        ADD('   And	A.BUY_CLS = ''K''           ');
        ADD('   And  A.DEPT_CD = '''+ed_Dept.Text+'''    ');
        ADD('   And  A.YR      = '''+ed_Yr.Text+'''         ');
        ADD('   And	A.SEQ     = convert(integer, '''+ed_Seq.Text+''')   ');
        ADD(' order by B_LINE_NO							 ');
      end;
      Active := True;
      iRecCount := 0;

      if (RecordCount < 1) and (TBitBtn(Sender).Name = 'Bbt_Search') then
      begin
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        HideWait;
        Exit;
      end;

      if RecordCount <1 then exit;

      Combx_AsstCls.Text := FieldbyName('B_ASSET_CLS').AsString;
      Combx_AdmDept.Text := FieldbyName('A_ADM_DEPT').AsString;
      ed_BuyRsn.Lines.Text     := FieldbyName('A_BUY_REQ_RSN').AsString;

      if TBitBtn(Sender).Name = 'Bbt_Search' then
      begin
        HideWait;
      end;

      if RecordCount > 0 then
      begin
        Last;
        iRecCount :=  FieldByName('B_LINE_NO').Value;
      end;
    end;
end;

procedure TGE2103S0.ed_BuyRsnExit(Sender: TObject);
var
 TempMark : TBookMark;
begin
  with CDSet_UseDept do
  begin
   if not(Active) then
    exit;

   TempMark := GetBookmark;
   First;
   DisableControls;
     while not EOF do
     begin
       Edit;
       FieldByName('A_BUY_REQ_RSN').Value := ed_BuyRsn.Lines.Text;
       Next;
     end;
   EnableControls;
   GotoBookmark(TempMark);
   FreeBookmark(TempMark);
  end;


end;

procedure TGE2103S0.dtp_DteChange(Sender: TObject);
var
 TempMark : TBookMark;
begin
       with CDSet_UseDept do
       begin
         if not(Active) then exit;

         TempMark := GetBookmark;
         First;
         DisableControls;
         while not EOF do
         begin
           Edit;
           if FieldByName('StateFlag').AsString <> 'I' then // 삽입되는 레코드는 삽입상태로 유지..
             FieldByName('StateFlag').AsString := 'E';
           Post;
           Next;
         end;
         EnableControls;
         GotoBookmark(TempMark);
         FreeBookmark(TempMark);
       end;

  dbgd_UseDept.SelectedIndex := 0;


end;

procedure TGE2103S0.CDSet_UseDept1AfterDelete(DataSet: TDataSet);
var
 rv : longint;
begin

end;

procedure TGE2103S0.CDSet_UseDept1AfterEdit(DataSet: TDataSet);
begin
  with CDSet_UseDept do
  begin
    if FieldByName('StateFlag').Value <>  'I' then
       FieldByName('StateFlag').Value := 'E' ;
  end;
end;

procedure TGE2103S0.CDSet_UseDept1AfterOpen(DataSet: TDataSet);
begin
  if CDSet_UseDept.RecordCount  <= 0 then
    exit;

 // 처음에 date 를 가져올때...
  if CDSet_UseDept.FieldByName('A_DTE').AsString <> '' then
    dtp_Dte.Date := StrToDate(CDSet_UseDept.FieldByName('A_DTE').AsString);

end;

procedure TGE2103S0.CDSet_UseDept1BeforeDelete(DataSet: TDataSet);
var
 dMONY, dID, dUSER_DATE : String;
 rv  : longint;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then Abort; // 마감일 채크

  if MessageDlg('물품코드 '+ ''''+dbgd_UseDept.Fields[0].Text+''''+' 의 구매요구를 취소하시겠습니까?', mtWarning,[mbYES, mbNO],0)= mrYes then
  begin
    with CDSet_UseDept do
    begin
      dBUY_CLS       := 'K';
      dDEPT_CD       := ed_Dept.Text;
      dYR            := ed_Yr.Text;
      dSEQ           := ed_Seq.Text;
      dLINE_NO       := FieldByName('B_LINE_NO').AsString;
      dStateFlag     := 'D';
      dMONY          := FieldByName('B_BUY_REQ_MONY').AsString;
      dID            := s_UserId;
      dUSER_DATE     := DateToStr(Date);


    end;
    rv := ge1_t_01_009(dBUY_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dMONY, dID, dUSER_DATE);
//    RpcCallNoError(Del, rv, 'ge1_t_01_009', RpcErrorMsg);

    if rv <= 0 then
    begin
      MessageDlg('삭제중 에러가 발생했습니다.!!', mtWarning, [mbOK],0);
      Abort;
    end
    else
    begin
      MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
    end;
  end else Abort;
end;

procedure TGE2103S0.CDSet_UseDept1BeforeInsert(DataSet: TDataSet);
begin
  if CDSet_UseDept.RecordCount <= 0 then  // null 이 들어가는 것 방지
     ed_Seq.Text := '' ;

  if ed_Seq.Text <> ''  then
  begin
    // Query 후 line 추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 1
    CDSet_UseDept.First;
    sBuyReqRsn := CDSet_UseDept.FieldByName('A_BUY_REQ_RSN').AsString ;
    sAdmDept   := CDSet_UseDept.FieldByName('A_ADM_DEPT').AsString ;
    sAssetCls  := Combx_AsstCls.Text;
    sAskDate   := CDSet_UseDept.FieldByName('A_DTE').AsString ;
  end
  else // Query 하지 않고 막바로 추가 버튼 클릭하여 SEQ 생성할때... 루틴 1'
  begin
    CDSet_UseDept.First;
    sBuyReqRsn := ed_BuyRsn.Lines.Text;
    sAdmDept   := Combx_AdmDept.Text;
    sAssetCls  := Combx_AsstCls.Text;
    sAskDate   := DateToStr(dtp_Dte.Date);
  end;

end;

procedure TGE2103S0.dbgd_UseDeptColExit(Sender: TObject);
var
 sAssetCls, sMtrCd, sSubCd, A_ASSET_CLS,A_MTR_CD,A_MTR_SUBCD : String;
begin
     // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
    if CDSet_UseDept.State = dsBrowse then
    begin
      if dbgd_UseDept.SelectedIndex = 9 then
      begin
        if not(CDSet_UseDept.EOF) then
        begin
          SendMessage(dbgd_UseDept.handle, WM_KEYDOWN, VK_HOME,1);
        end
        else Abort;
      end;
      exit;
    end;

    if dbgd_UseDept.SelectedIndex = 0 then
    begin
       if (dbgd_UseDept.Fields[0].text = '') then
       begin
          SendMessage(dbgd_UseDept.handle, WM_KEYDOWN, VK_TAB,1);
       end
       else begin
         sAssetCls := Combx_AsstCls.Text;
         sMtrCd    := CDSet_UseDept.FieldByName('B_MTR_CD').Asstring ;
         if dbgd_UseDept.Fields[1].text = '' then
            sSubCd    := '01'
         else
            sSubCd    := dbgd_UseDept.Fields[1].text;
         CDSet_UseDept.Edit;
         dbgd_UseDept.Fields[1].text := sSubCd;

         CDSet_Cloned.Clone(CDSet_UseDept);   // 새로운 DataSet을 생성, 커서를 가짐.

         if  CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD', VarArrayOf([sAssetCls,sMtrCd]),[]) then
         begin
           MessageDlg('물품코드가 이미 존재합니다.!!', mtWarning, [mbOK],0);
           CDSet_UseDept.Edit;
           CDSet_UseDept.Cancel;         // record를 삭제
           dbgd_UseDept.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
           exit;
         end;

           // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보여준다.
         if (dbgd_UseDept.Fields[0].text <> '')  then  // 물품코드필드 내용이 있는지 여부 체크..
         begin
            CDSet_MtrQry.Active := False;
            with CDSet_MtrQry.SQL do begin
            	Clear;
              ADD(' select 	ASSET_CLS,        ');
              ADD('		MTR_CD,           ');
              ADD('		MTR_SUBCD,        ');
              ADD('		MTR_NM_KOR,       ');
              ADD('		SZ,               ');
              ADD('		UNT,              ');
              ADD('		ACCT_CD           ');
              ADD('   from                           ');
              ADD('	 GEMTCDIT                 ');
              ADD('  Where                           ');
              ADD('        BUY_REQ_YN   = ''Y''        ');
              ADD('   And  ASSET_CLS = '''+combx_AsstCls.Text+'''  ');
              ADD('   And  MTR_CD    = '''+dbgd_UseDept.Fields[0].text+'''     ');
              ADD('   And  MTR_SUBCD = '''+sSubCd+'''  ');

            end;
            CDSet_MtrQry.Active := True;

          //  DBGrid의 한 컬럼에서 물품코드를 입력하면 다음 컬럼들에서 그 조회결과를 display 함.
            if CDSet_MtrQry.RecNo = 1 then
            begin
              CDSet_UseDept.Edit;
              with dbgd_UseDept.Columns do
              begin
                Items[2].Field.Value := CDSet_MtrQry.FieldByName('MTR_NM_KOR').AsString;
                Items[3].Field.Value := CDSet_MtrQry.FieldByName('SZ').AsString;
                Items[4].Field.Value := CDSet_MtrQry.FieldByName('UNT').AsString;
                Items[8].Field.Value := CDSet_MtrQry.FieldByName('ACCT_CD').AsString;   //2004-08-12                
              end;
              CDSet_UseDept.Post;
            end
            else
            begin
              MessageDlg('물품코드가 존재하지 않습니다. 물품코드를 확인후 입력하세요.!!', mtWarning, [mbOK],0);
              CDSet_UseDept.Cancel;         // record를 삭제
              dbgd_UseDept.SelectedIndex := 0;   // 커서의 위치를 맨앞으로 이동
              exit;
            end;
         end;
       end;
    end;
end;



procedure TGE2103S0.bbt_DeleteClick(Sender: TObject);
var
   ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ : string;
   LINE_NO : Variant;
   rv, i : integer;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then exit; // 마감일 채크

  with CDSet_UseDept do
  begin
    if RecordCount = 0 then exit;
    First;
    BUY_CLS       := 'K';
    DEPT_CD       := ed_Dept.Text;
    YR            := ed_Yr.Text;
    SEQ           := ed_Seq.Text;
  end;

   //삭제여부를 재확인한다.
   if MessageDlg('구매요구번호를 정말로 삭제하시겠습니까?', mtConfirmation, [mbYes,mbNo],0) = mrYes then
   begin
     rv := ge1_t_01_010(BUY_CLS, DEPT_CD, YR, SEQ );
//     RpcCallNoError(Upd, rv, 'ge1_t_01_010', RpcErrorMsg);

     if rv <= 0 then
       MessageDlg('삭제중 에러가 발생했습니다.!!', mtError, [mbOK],0)
     else
     begin
       MessageDlg('삭제가 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
       Bbt_SearchClick(Sender);
       ed_Seq.Text := '';
       ed_BuyRsn.Lines.Text := '';
     end;
   end;


end;

procedure TGE2103S0.bbt_InsertClick(Sender: TObject);
begin
  ed_Seq.Text := '';
  ed_BuyRsn.Lines.Text := '';
  Bbt_SearchClick(Sender);
  CDSet_UseDept.Insert;
end;

procedure TGE2103S0.bbt_SaveClick(Sender: TObject);
var
 ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ, MTR_CNT, ADM_DEPT, DTE,  BUY_REQ_RSN,
  ID, USER_DATE, I_SLP_CLS, I_DEPT_CD, I_YR,TOT_MONY  : string;
 LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT, REQ_QTY, REQ_DTE,ACCT_CD,StateFlag: Variant;
 rv, i : integer;
begin
  if EndDayCheck(EndDay(ed_Dept.Text,DateToStr(dtp_Dte.Date)), dtp_Dte.Date) then exit; // 마감일 채크

  if (Combx_AdmDept.Text = '') then
  begin
    MessageDlg('운영 부서를 입력하세요.!!', mtWarning, [mbOK],0);
    exit;
  end
  else
  begin
    with CDSet_UseDept do
    begin
      First;
      Edit;
      Post;

      ROW_CNT       := IntToStr(RecordCount) ;
      BUY_CLS       := 'K';
      DEPT_CD       := ed_Dept.Text;
      YR            := ed_Yr.Text;

      I_SLP_CLS     := 'K';
      I_DEPT_CD     := ed_Dept.Text;
      I_YR          := ed_Yr.Text;

      SEQ           := ed_Seq.Text;
      LINE_NO       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      ASSET_CLS     := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_CD        := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_SUBCD     := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_NM        := VarArrayCreate([0, RecordCount -1], VarOleStr);
      MTR_SZ        := VarArrayCreate([0, RecordCount -1], VarOleStr);
      UNT           := VarArrayCreate([0, RecordCount -1], VarOleStr);
      REQ_DTE       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      REQ_QTY       := VarArrayCreate([0, RecordCount -1], VarOleStr);
      ACCT_CD       := VarArrayCreate([0, RecordCount -1], VarOleStr);  //2004-08-12      
      StateFlag     := VarArrayCreate([0, RecordCount -1], VarOleStr);

      DTE           := DateToStr(dtp_Dte.Date);
      MTR_CNT       := IntToStr(RecordCount);
      TOT_MONY      := '';
      ADM_DEPT      := Combx_AdmDept.Text;
      BUY_REQ_RSN   := ed_BuyRsn.Lines.Text;
      ID            := s_UserId;
      USER_DATE     := DateToStr(Date);

      for i := 0 to RecordCount -1 do
      begin
        if Trim(ed_Seq.Text) <> '' then begin
        	if Trim(FieldByName('B_LINE_NO').AsString)='' then begin
            inc(iRecCount);
						LINE_NO[i]       := iRecCount;
          end else 	LINE_NO[i]	:= FieldByName('B_LINE_NO').AsString;
        end else begin
          if iRecCount > 0 then LINE_NO[i]       := iRecCount + i + 1
          else 				          LINE_NO[i]       := i+1;
        end;            
//        LINE_NO[i]       := FieldByName('B_LINE_NO').AsString;
        ASSET_CLS[i]     := Combx_AsstCls.Text;
        MTR_CD[i]        := FieldByName('B_MTR_CD').AsString;
        MTR_SUBCD[i]     := FieldByName('B_MTR_SUBCD').AsString;
        MTR_NM[i]        := FieldByName('B_MTR_NM').AsString;
        MTR_SZ[i]        := FieldByName('B_MTR_SZ').AsString;
        UNT[i]           := FieldByName('B_UNT').AsString;
        REQ_QTY[i]       := FieldByName('B_REQ_QTY').AsString;
        REQ_DTE[i]       := DTE;
        ACCT_CD[i]       := FieldByName('ACCT_CD').AsString;  //2004-08-12
        StateFlag[i]     := FieldByName('StateFlag').AsString;
        Next;
      end;

    end; // with cdset end...

    ShowWait(2);
    Application.ProcessMessages;

   // 기존 SEQ 수정, 삭제, 업데이트...
    if Trim(ed_Seq.Text) <> '' then
    begin
      rv := ge1_t_01_007(ROW_CNT, BUY_CLS, DEPT_CD, YR, SEQ,
                         LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT,
                         REQ_DTE, ACCT_CD, REQ_QTY, DTE, MTR_CNT, TOT_MONY, ADM_DEPT, BUY_REQ_RSN,
                         ID, USER_DATE, StateFlag);

      if rv <= 0 then
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
      else
      begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
				Bbt_SearchClick(SEnder);        
      end;
    end
    else  // 새로생성되는 SEQ....
    begin
      rv := ge1_t_01_008(ROW_CNT, BUY_CLS, DEPT_CD, YR,
                         LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM, MTR_SZ, UNT,
                         REQ_DTE,  ACCT_CD, REQ_QTY, DTE, TOT_MONY, MTR_CNT, ADM_DEPT, BUY_REQ_RSN,
                         ID, USER_DATE, StateFlag, I_SLP_CLS, I_DEPT_CD, I_YR  );

      if rv <= 0 then
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0)
      else
      begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
        ed_Seq.Text := inttostr(rv); // 새로운 Seq 부여
				Bbt_SearchClick(SEnder);        
      end;
    end;
    HideWait;
  end;


end;

procedure TGE2103S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
   //2004-09-16 기존 GE8201S0  -> GE8204S0로 물품조회 화면 수정
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;
    
   for i := 0 to (GE8204S0.slMarkItem.Count - 1) do begin    // 담아온 내용을 수행
      sSubCD := GE8204S0.slMarkItem.Strings[i];              // 자산구분을 가져온다.
      nPos   := Pos(':', sSubCD);
      sAsset := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubCD, 1, nPos);

      nPos   := Pos(':', sSubCD);               // 물품코드 7자리
      sCD    := Copy(sSubCD, 1, (nPos - 1));
      Delete(sSubcd, 1, nPos);
      // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.
      if Not(CDSet_UseDept.Active) then Bbt_SearchClick(Sender);
      with CDSet_UseDept do begin
         Insert;
         FieldByName('B_ASSET_CLS').AsString := sAsset;
         FieldByName('B_MTR_CD').AsString    := sCD;
         FieldByName('B_MTR_SUBCD').AsString := sSubCD;
         dbgd_UseDeptColExit(dbgd_UseDept);
         if (State = dsInsert) then Post;
      end;
   end;
end;

procedure TGE2103S0.CDSet_UseDept1NewRecord(DataSet: TDataSet);
begin
  with CDSet_UseDept do
  begin
    Edit;
    if Trim(ed_Seq.Text) <> '' then
    begin
          //추가버튼클릭시 공백이 생기는 부분을 채워넣는 루틴 2
      FieldByName('A_BUY_REQ_RSN').Value := sBuyReqRsn;
      FieldByName('A_ADM_DEPT').Value := sAdmDept ;
      FieldByName('B_ASSET_CLS').Value := Combx_AsstCls.Text;
      FieldByName('A_DTE').Value := sAskDate ;
    end
    else // SEQ를 신규로 생성하는 경우.
    begin
      Combx_AdmDept.Text := sAdmDept ;
      ed_BuyRsn.Lines.Text := sBuyReqRsn;
      FieldByName('B_ASSET_CLS').Value := Combx_AsstCls.Text;
      dtp_Dte.Date := StrToDate(sAskDate);
    end;
    FieldByName('StateFlag').Value := 'I' ; // insert 될때 Flag 을 삽입...
   end;

end;

procedure TGE2103S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  if Button = nbDelete then
  begin
    if CDSet_UseDept.RecordCount = 1 then
    begin
      Bbt_DeleteClick(Sender);
      Abort;
    end;
  end;

end;

procedure TGE2103S0.dbgd_UseDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_ESCAPE then CDSet_UseDept.Cancel;
  if key = VK_RETURN then SendMessage(dbgd_UseDept.handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TGE2103S0.ed_SeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Bbt_SearchClick(Sender);
end;

procedure TGE2103S0.CDSet_UseDept1BeforeCancel(DataSet: TDataSet);
begin
  if DataSet.State = dsInsert then  dec(iRecCount);
end;

procedure TGE2103S0.DS_UseDeptStateChange(Sender: TObject);
begin
  if CDSet_UseDept.State = dsInsert then
  begin
//    inc(iRecCount);
//    CDSet_UseDept.FieldByName('B_LINE_NO').Value := iRecCount;
  end;
end;

procedure TGE2103S0.ed_DeptChange(Sender: TObject);
begin
//  Combx_AdmDept.Text := ed_Dept.Text;
end;

procedure TGE2103S0.Combx_AdmDeptChange(Sender: TObject);
begin
  stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
end;

procedure TGE2103S0.FormShow(Sender: TObject);
begin
  ed_Dept.Text := GetDept(s_UserId);
  ed_Yr.Text := Copy(DateToStr(Date),1,4);
end;

procedure TGE2103S0.Combx_AdmDeptExit(Sender: TObject);
begin
        stx_AdmDept.Caption := GetDeptNm(Combx_AdmDept.Text);
end;

end.
