//------------------------------------------------------------------------------
// 프로그램명 : 부서별근태입력및경조비신청(GA5201S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA5201T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, Spin, DBCtrls, Db, DBClient,
  Grids, DBGrids, NumEdit, checklst, Calendar, Variants, ADODB;

type
  TGA5201S = class(TForm)
    DSnm: TDataSource;
    DS3: TDataSource;
    Panel3: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_input: TBitBtn;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label85: TLabel;
    Bevel1: TBevel;
    dbed_ID: TDBEdit;
    pl_Input: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label19: TLabel;
    Label9: TLabel;
    Label13: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    Label8: TLabel;
    dblcbx_003: TDBLookupComboBox;
    dblcbx_003r: TDBLookupComboBox;
    DBEdit1: TDBEdit;
    CListBox1: TCheckListBox;
    bbt_inserDate: TBitBtn;
    DBEdit5: TDBEdit;
    DBEdit4: TDBEdit;
    dbed_EDTE: TDBEdit;
    dbed_SDTE: TDBEdit;
    Panel4: TPanel;
    Label10: TLabel;
    Label21: TLabel;
    Label12: TLabel;
    dbeb_NM: TDBEdit;
    dbed_INTEL: TDBEdit;
    dbed_DEPT: TDBEdit;
    DS1: TDataSource;
    bbt_Clear: TBitBtn;
    chk1: TCheckBox;
    DTP2: TDateTimePicker;
    DTP3: TDateTimePicker;
    DTP6: TDateTimePicker;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmINTEL: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1SDTE: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1CLS_CD: TStringField;
    CDSet1RSN_CD: TStringField;
    CDSet1REM: TStringField;
    CDSet1OCC_DTE: TStringField;
    CDSet1MONY: TFloatField;
    CDSet1BOKJI_YN: TStringField;
    CDSet1Lu_CLS_CD: TStringField;
    CDSet1Lu_RSN_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet3: TADOQuery;
    CDSet3DTE: TStringField;
    CDSet3CLS_CD: TStringField;
    CDSet3CODNAME: TStringField;
    CDSet3ID: TStringField;
    CDSet3SDTE: TStringField;
    CDSet3EDIT_ID: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1DTE_CNT: TBCDField;
    CDSet3EDIT_DTE: TStringField;
    Memo1: TMemo;
    CDSet1ACPTNO: TStringField;
    CDSet1A_YN: TStringField;
    CDSet1A_ID: TStringField;
    CDSet1B_YN: TStringField;
    CDSet1B_ID: TStringField;
    CDSet1YN: TStringField;
    CDSet1WORD_YN: TStringField;
    CDSet1TRIP_PURPOSE: TStringField;
    CDSet1TRIP_PLACE: TStringField;
    CDSet1TRIP_CAR: TStringField;
    CDSet1TRIP_COST: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_inserDateClick(Sender: TObject);
    procedure CListBox1ClickCheck(Sender: TObject);
    procedure dblcbx_003rClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_deleteClick(Sender: TObject);
    procedure dbed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure dbed_SDTEExit(Sender: TObject);
    procedure dbed_EDTEExit(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure CListBox1DrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure CDSet1SDTEChange(Sender: TField);
    procedure CDSet1EDTEChange(Sender: TField);
    procedure bbt_ClearClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure dbed_SDTEEnter(Sender: TObject);
    procedure dbed_EDTEEnter(Sender: TObject);
    procedure DTP2Enter(Sender: TObject);
    procedure DTP3Enter(Sender: TObject);
    procedure DTP6Enter(Sender: TObject);
    procedure DTP2Change(Sender: TObject);
    procedure DTP3Change(Sender: TObject);
    procedure DTP6Change(Sender: TObject);
    procedure dbed_IDChange(Sender: TObject);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet3BeforePost(DataSet: TDataSet);
    procedure dblcbx_003CloseUp(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    gb_ID : String;
    gb_SDTE,gb_EDTE,iResult : String;
  public
    { Public declarations }
    NewChk : Boolean;
    m_DEPT_CD,m_SDTE,m_EDTE,m_ID,m_CLS_CD : String;
    procedure CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD,m_SDTE,m_EDTE,m_ID,m_CLS_CD : String);
    procedure CDDataSet_CDSet3_Open_Procedure1(m_ID,m_CLS_CD,m_SDTE : String);
    procedure CDDataSet_CDSet3_Open_Procedure2(m_ID,m_CLS_CD,m_SDTE,m_EDTE : String);
    procedure CDDataSet_CDSetnm_Open_Procedure(m_ID : String);
  end;

var
  GA5201S: TGA5201S;

implementation

uses
    GADMCOT,
    GA5102T,
    GA5200T,
    mUtils,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA5201S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGA5201S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA5201S.FormShow(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  if GADMCOS.CDSet003r.Active = False then GADMCOS.CDSet003r.Active := true;
  if GADMCOS.CDSet003.Active = False then GADMCOS.CDSet003.Active := true;
  if GADMCOS.CDSet007.Active = False then GADMCOS.CDSet007.Active := true;
  if GADMCOS.CDSet005.Active = False then GADMCOS.CDSet005.Active := true;
  if GADMCOS.CDSet_dept.Active = False then GADMCOS.CDSet_dept.Active := true;

  CDSetnm.Parameters.ParamByName('ID').Value := '';
  CDSetnm.Active := True;

  dbed_ID.SetFocus ;
end;

procedure TGA5201S.bbt_findClick(Sender: TObject);
var
  sID,sDate : String;
begin
  if (Length(Trim(dbed_ID.Text)) = 0) then
  begin
    ShowMessage('개인번호를 입력하세요 !');
    dbed_ID.SetFocus;
    Exit;
  end;

  try
    Screen.Cursor := crSqlWait;

    sID := dbed_ID.Text;

    CListBox1.Clear;

    if NewChk  then
      CDDataSet_CDSetnm_Open_Procedure(Trim(sID));

    if CDSetnm.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      pl_Input.Enabled := False;
      ShowMessage('인사정보에 등록되지 않은 사원입니다 !');
      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
      Exit;
    end;

{
    if Length(CDSetnm.FieldByName('RET_DTE').AsString) > 0 then
    begin
      Screen.Cursor := crDefault;
      pl_Input.Enabled := False;
      ShowMessage('퇴직처리된 사원입니다 !');
      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
      Exit;
    end;
}
    pl_Input.Enabled := True;
    
    if NewChk then
      CDDataSet_CDSet1_Open_Procedure('','','',Trim(sID),'');

  finally
    Screen.Cursor := crDefault;
    dbed_ID.SelectAll;
    dbed_ID.SetFocus;
  end;
end;

procedure TGA5201S.bbt_saveClick(Sender: TObject);
var
   del_Cnt,nIndex,i,j,iCount : integer ;
   sString,sDate : String;
   dSDate,dEDate : TDate;
   chk : Boolean;
begin
   //입력항목체크
   if (dbed_ID.Text = '') or (dbeb_NM.Text = '') then
   begin
      ShowMessage('직원을 선택하십시요.');
      dbed_ID.SelectAll;
      dbed_ID.SetFocus;

      Exit;
   end;
   if (dblcbx_003.KeyValue = null) then
   begin
      ShowMessage('근태구분을 선택하십시요.');
      dblcbx_003.SetFocus;
      Exit;
   end;
   if (dblcbx_003r.KeyValue = null) then
   begin
      ShowMessage('근태사유을 선택하십시요.');
      dblcbx_003r.SetFocus;
      Exit;
   end;

  dSDate := 0;
  dEDate := 0;

  try
    if Trim(dbed_SDTE.Text) <> '' then
    begin
      dSDate := StrToDate2(dbed_SDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_SDTE.SetFocus;
    Exit;
  end;

  try
    if Trim(dbed_EDTE.Text) <> '' then
    begin
      dEDate := StrToDate2(dbed_EDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_EDTE.SetFocus;
    Exit;
  end;

  if (dSDate = 0) or (dEDate = 0) then
  begin
    ShowMessage('기간이 입력되지 않았습니다 !');
    dbed_SDTE.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    if dSDate > dEDate then
    begin
      CDSet1.FieldByName('SDTE').AsString := DateToStr2(dEDate);
      CDSet1.FieldByName('EDTE').AsString := DateToStr2(dSDate);
    end;

    //체크된 날짜의 수를 구한다.
    iCount := 0 ;
    for i := 0 to CListBox1.Items.Count-1 do
    begin
       if (CListBox1.State[i] = cbChecked) then
       begin
            iCount := iCount + 1
       end;
    end;

    //날짜가 0 일경우
    if (iCount = 0 ) then
    begin
        ShowMessage('근태일자를 선택하십시요.');
        Exit;
    end;

    if not NewChk then
    begin
      With CDSet3 do
      begin
          chk := False;
          if not IsEmpty then chk := True;
          First;
          While not eof do
          begin
            iResult := FAllTableFieldDeleteQuery_I(CDSet3,'GAWRKSDT');
            if iResult = 'OK' then Delete;
          end;
      end;
    end;

    sString := '';
    j := Trunc(dEDate - dSDate);
    for i := 0 to CListBox1.Items.Count - 1 do
    begin
       if (CListBox1.State[i] = cbChecked) then
       begin
          sDate := Copy(CListBox1.Items[i],1,4)+
                   Copy(CListBox1.Items[i],6,2)+
                   Copy(CListBox1.Items[i],9,2);
          if i = 0 then
               sString :=  sString +  sDate + '''' + ','
          else if i <> CListBox1.Items.Count - 1 then
               sString :=  sString + '''' + sDate + '''' + ','
          else
               sString :=  sString + '''' + sDate  ;
       end;
    end;

    //sString := Copy(sString,2,Length(sString) - 2);
                                                    
    CDDataSet_CDSet3_Open_Procedure1(Trim(dbed_ID.Text),Trim(dblcbx_003.KeyValue),Trim(sString));

    if not CDSet3.IsEmpty then
    begin
      GA5102S := TGA5102S.Create(Self);
      GA5102S.DBGrid1.DataSource := GA5201S.DS3;

      Screen.Cursor := crDefault;
      GA5102S.ShowModal;

      With CDSet3 do
      begin
          del_Cnt := 0;
          While not eof do
          begin
               if nIndex >= 0 then
               begin
                    CListBox1.State[nIndex] := cbUnChecked;
                    Inc(del_Cnt);
               end;
               Next;
          end;
      end;
      GA5102S.Free;

      if NewChk then
      begin
        CDSet1.Edit;
        CDSet1.FieldByName('DTE_CNT').AsInteger := CDSet1.FieldByName('DTE_CNT').AsInteger - del_Cnt;
        Exit;
      end;
    end;

    With CDSet1 do
    begin
          if del_Cnt > 0 then
          begin
               Edit;
               FieldByName('DTE_CNT').AsInteger := FieldByName('DTE_CNT').AsInteger - del_Cnt;
          end;

          //LEE 추가
          if chk1.State = cbchecked then
          begin
               Edit;
               FieldByName('YN').AsString := 'Y';
          end;
          CDSet1.Post;
    end;

    With CDSet3 do
    begin
          //근태사항일별 입력 (체크된 날짜만 근태사항 일별테이블에 입력한다)
          for i := 0 to CListBox1.Items.Count-1 do
          begin
               if (CListBox1.State[i] = cbChecked) then
               begin
                    Append;
                    //개인번호를 받아온다.
                    FieldByName('ID').AsString :=  Trim(dbed_ID.Text);
                    //시작일자를 받아온다.
                    FieldByName('SDTE').AsString := DateToStr2(dSDate);
                    //근태일자를 받아온다.
                    FieldByName('DTE').AsString
                         := DateToStr2(StrToDate(CListBox1.Items.Strings[i]));
                    //근태구분을 받아온다.
                    FieldByName('CLS_CD').AsString := Trim(dblcbx_003.KeyValue);
                    FieldByName('EDIT_ID').AsString := s_UserID;
                    Post;
               end;
          end;
    end;
    CDDataSet_CDSet3_Open_Procedure1(Trim(dbed_ID.Text),Trim(dblcbx_003.KeyValue),Trim(CDSet1.FieldByName('SDTE').AsString));

    GA5200S.chk_Modify := True;
    ShowMessage('저장되었습니다 !');
    
    NewChk := False;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5201S.bbt_inserDateClick(Sender: TObject);
var
   i : integer ;
var
  dSDate,dEDate : TDate;
begin
  dSDate := 0;
  dEDate := 0;

  try
    if Trim(dbed_SDTE.Text) <> '' then
    begin
      dSDate := StrToDate2(dbed_SDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_SDTE.SetFocus;
    Exit;
  end;

  try
    if Trim(dbed_EDTE.Text) <> '' then
    begin
      dEDate := StrToDate2(dbed_EDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_EDTE.SetFocus;
    Exit;
  end;

  if (dSDate = 0) or (dEDate = 0) then
  begin
    ShowMessage('기간을 입력하세요 !');
    Exit;
  end;

  //날짜첵크
  if Trunc(dEDate - dSDate) + 1 < 0 then
  begin
     ShowMessage('시작일자가 종료일자보다 클수 없습니다.' );
     Exit;
  end;

  //체크리스트박스를 클리어한다.
  CListBox1.Items.Clear;
  //두날짜사이의 일수를 얻는다.
  ShowMessage(IntToStr(Trunc(dEDate - dSDate + 1))+' 일 입니다' );
  //두날짜사이의 날짜를 보여준다.
  //시작일자부터 종료일자 까지 Items 을 Add
  for i := 0 to Trunc(dEDate - dSDate) do
  begin
     CListBox1.Items.Add(DateToStr(dSDate + i));
     CListBox1.Checked[i] := True ;
  end;

  CDSet1.Edit;
  CDSet1.FieldByName('DTE_CNT').AsInteger := i;
end;

procedure TGA5201S.CListBox1ClickCheck(Sender: TObject);
var
   i, iCount : integer ;
begin
   //체크된 날짜의 수를 구한다.
   iCount := 0 ;
   for i := 0 to CListBox1.Items.Count-1 do
   begin
      if (CListBox1.State[i] = cbChecked) then
      begin
           iCount := iCount +1
      end;
   end;
   //날짜가 0 일경우
   if (iCount = 0 ) then
   begin
       ShowMessage('근태일자를 선택하십시요.');
   end;

   //체크된 날짜의 수를 구하여 보여준다.
   //두날짜사이의 일수를 얻는다.
   CDSet1.Edit;
   CDSet1.FieldByName('DTE_CNT').AsInteger := iCount;
end;

procedure TGA5201S.dblcbx_003rClick(Sender: TObject);
begin
  if CDSet1.FieldByName('CLS_CD').AsString = '02' then
  begin
//    ShowMessage('청가기간은 '+GADMCOS.CDSet003r.FieldByName('KYUNGJO_NM').AsString+'이고 '+#13+
//                '경조비는 '+InsertComma(GADMCOS.CDSet003r.FieldByName('MONY').AsString)+'입니다 !'); 
  end;

{  if (Length(dblcbx_003.Text)=0) or (dblcbx_003.KeyValue = null) then
  begin
    ShowMessage('근태구분을 선택하세요 !');
    Exit;
  end;
}
end;

procedure TGA5201S.CDSet1NewRecord(DataSet: TDataSet);
begin
     DataSet.FieldByName('ID').AsString := dbed_ID.Text;
     DataSet.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
     DataSet.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
     DataSet.FieldByName('DEPT_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
     DataSet.FieldByName('COST_UNT_CD').AsString := CDSetnm.FieldByName('COST_UNT_CD').AsString;
     DataSet.FieldByName('EDIT_ID').Value := s_UserID;
     NewChk := True;
end;

procedure TGA5201S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
{
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : bbt_saveClick(Sender);
        mrCancel : CanClose := False;
    end;}
  if GADMCOS.CDSet003r.Active = true then GADMCOS.CDSet003r.Active := False;
  if GADMCOS.CDSet003.Active = true then GADMCOS.CDSet003.Active := False;
  if GADMCOS.CDSet007.Active = true then GADMCOS.CDSet007.Active := False;
  if GADMCOS.CDSet005.Active = true then GADMCOS.CDSet005.Active := False;
  if GADMCOS.CDSet_dept.Active = true then GADMCOS.CDSet_dept.Active := False;
end;

procedure TGA5201S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
begin
     if CDSet1.IsEmpty then
     begin
       ShowMessage('삭제할 내용이 없습니다 !');
       Exit;
     end;


     if CDSet1.FieldByName('YN').AsString = 'Y' then
     begin
       ShowMessage('결재된 근태는 삭제가 않됩니다 !');
       Exit;
     end;

     if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
          Exit;

     With CDSet3 do
     begin
       First;
       While not eof do
       begin
            iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAWRKSDT');
            if iResult = 'OK' then Delete;
       end;
     end;

     With CDSet1 do
     begin
       iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAWRKSAT');
       if iResult = 'OK' then Delete;
     end;

     ShowMessage('삭제되었습니다 !');
     GA5200S.chk_Modify := True;
end;

procedure TGA5201S.dbed_IDKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_findClick(Sender);
  end;
end;

procedure TGA5201S.dbed_SDTEExit(Sender: TObject);
var
  dSDate,dEDate,dDate : TDate;
begin
  dSDate := 0;
  dEDate := 0;

  try
    if Trim(dbed_SDTE.Text) <> '' then
    begin
      dSDate := StrToDate2(dbed_SDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_SDTE.SetFocus;
    Exit;
  end;

  try
    if Trim(dbed_EDTE.Text) <> '' then
    begin
      dEDate := StrToDate2(dbed_EDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_EDTE.SetFocus;
    Exit;
  end;

  //if (dSDate = 0) or (dEDate = 0) then
  if (dSDate = 0) then
    Exit;
{
  dDate := StrToDate(Copy(me_YYMM.Data,1,4)+'-'+Copy(me_YYMM.Data,5,2)+'-01');
  nDay := kcMonthDays(StrToInt(Copy(me_YYMM.Data,5,2)),StrToInt(Copy(me_YYMM.Data,1,4)));
  dEDate1 := StrToDate(me_YYMM.Text+'-'+IntToStr(nDay));

  if (dSDate < dDate) or (dSDate > dEDate1) then
  begin
    ShowMessage('근태시작일자가 조회년월을 벗어났습니다 !');
    //CDSet1.FieldByName('SDTE').AsString := '';
    dbed_SDTE.SelectAll;
    dbed_SDTE.SetFocus;
    Exit;
  end;
}
  if dSDate > dEDate then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('EDTE').AsString := DateToStr(dSDate);
    CDSet1.FieldByName('DTE_CNT').AsInteger := 1;
    CListBox1.Clear;
  end
  else
  begin
    if gb_SDTE <> dbed_SDTE.Text then
      bbt_inserDateClick(Sender);
  end;
end;

procedure TGA5201S.dbed_EDTEExit(Sender: TObject);
var
  dSDate,dEDate : TDate;
begin
  dSDate := 0;
  dEDate := 0;

  try
    if Trim(dbed_SDTE.Text) <> '' then
    begin
      dSDate := StrToDate2(dbed_SDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_SDTE.SetFocus;
    Exit;
  end;

  try
    if Trim(dbed_EDTE.Text) <> '' then
    begin
      dEDate := StrToDate2(dbed_EDTE.Text);
    end;
  except
    ShowMessage('입력형식이 틀립니다 !');
    dbed_EDTE.SetFocus;
    Exit;
  end;

  //if (dSDate = 0) or (dEDate = 0) then
  if (dEDate = 0) then
    Exit;
 {
  dDate := StrToDate(Copy(me_YYMM.Data,1,4)+'-'+Copy(me_YYMM.Data,5,2)+'-01');
  nDay := kcMonthDays(StrToInt(Copy(me_YYMM.Data,5,2)),StrToInt(Copy(me_YYMM.Data,1,4)));
  dEDate1 := StrToDate(me_YYMM.Text+'-'+IntToStr(nDay));

  if (dEDate < dDate) or (dEDate > dEDate1) then
  begin
    ShowMessage('근태종료일자가 조회년월을 벗어났습니다 !');
    //CDSet1.FieldByName('SDTE').AsString := '';
    dbed_EDTE.SelectAll;
    dbed_EDTE.SetFocus;
    Exit;
  end;
}
  if dSDate > dEDate then
  begin
    CDSet1.Edit;
    CDSet1.FieldByName('SDTE').AsString := DateToStr(dEDate);
    CDSet1.FieldByName('DTE_CNT').AsInteger := 1;
    CListBox1.Clear;
  end
  else
  begin
    if gb_EDTE <> dbed_EDTE.Text then
      bbt_inserDateClick(Sender);
  end;
end;

procedure TGA5201S.bbt_inputClick(Sender: TObject);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes : bbt_saveClick(Sender);
    end;

  if Length(Trim(dbed_ID.Text)) = 0 then
  begin
    ShowMessage('개인번호를 입력하세요 !');
    Exit;
  end;
  
  CDDataSet_CDSetnm_Open_Procedure(Trim(dbed_ID.Text));
  CDDataSet_CDSet1_Open_Procedure('','','',Trim('I'),'');
  GA5200S.chk_Modify := True;
  CListBox1.Clear;
  CDSet1.Append;
  dblcbx_003.SetFocus;
end;

procedure TGA5201S.CDSet1AfterScroll(DataSet: TDataSet);
var
  i,j,nIndex : Integer;
  sString : String;
  dSDate,dEDate : TDate;
begin
  With CDSet1 do
  begin
    if FieldByName('YN').AsString = 'Y' then
    begin
      //lee
      pl_Input.Enabled := true;
      bbt_delete.Enabled := true;
    end
    else
    begin
      pl_Input.Enabled := True;
      bbt_delete.Enabled := True;
    end;

    try
      Screen.Cursor := crSqlWait;
      try
        CListBox1.Clear;
        if Length(FieldByName('SDTE').AsString) = 8 then
          dSDate := StrToDate(FieldByName('SDTE').AsString);
        if Length(FieldByName('EDTE').AsString) = 8 then
          dEDate := StrToDate(FieldByName('EDTE').AsString);
      except
        Exit;
      end;


      CDDataSet_CDSet3_Open_Procedure1(Trim(dbed_ID.Text),
                                      Trim(CDSet1.FieldByName('CLS_CD').AsString),
                                      Trim(CDSet1.FieldByName('SDTE').AsString));
      While not eof do
      begin
//          nIndex := CListBox1.Items.Indexof(InsertBar(FieldByName('DTE').Value));
          if nIndex >= 0 then
          begin
            CListBox1.State[nIndex] := cbChecked;
          end;
          Next;
      end;
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA5201S.CListBox1DrawItem(Control: TWinControl; Index: Integer;
  Rect: TRect; State: TOwnerDrawState);
var
  sDate : String;
  dDate : TDate;
begin
  with CListBox1.Canvas do
  begin
    FillRect(Rect);
    sDate := CListBox1.Items[Index];

    dDate := StrToDate(sDate);
{    if dateDayOfWeek(dDate) = 0 then
      Font.Color := clRed
    else if dateDayOfWeek(dDate) = 6 then
      Font.Color := clBlue
    else
      Font.Color := $007DBEFF;
}      
    TextRect(Rect,Rect.Left, Rect.Top,CListBox1.Items[Index])
  end;
end;

procedure TGA5201S.CDSet1SDTEChange(Sender: TField);
begin
  CDSet1.FieldByName('DTE_CNT').AsString := '';
  CListBox1.Clear;
end;

procedure TGA5201S.CDSet1EDTEChange(Sender: TField);
begin
  CDSet1.FieldByName('DTE_CNT').AsString := '';
  CListBox1.Clear;
end;

procedure TGA5201S.bbt_ClearClick(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;
    CListBox1.Clear;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5201S.DS1DataChange(Sender: TObject; Field: TField);
begin
{  if CDSet1.FieldByName('YN').AsString = 'Y' then
    chk1.Checked := True
  else
    chk1.Checked := False;
}      
end;

procedure TGA5201S.dbed_SDTEEnter(Sender: TObject);
begin
  gb_SDTE := CDSet1.FieldByName('SDTE').AsString;
end;

procedure TGA5201S.dbed_EDTEEnter(Sender: TObject);
begin
  gb_EDTE := CDSet1.FieldByName('EDTE').AsString;
end;

procedure TGA5201S.DTP2Enter(Sender: TObject);
begin
  if Length(CDSet1.FieldByName('OCC_DTE').AsString) = 8 then
    DTP2.Date := StrToDate(CDSet1.FieldByName('OCC_DTE').Value)
  else
    DTP2.Date := StrToDate(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA5201S.DTP3Enter(Sender: TObject);
begin
  if Length(CDSet1.FieldByName('SDTE').AsString) = 8 then
    DTP3.Date := StrToDate2(CDSet1.FieldByName('SDTE').Value)
  else
    DTP3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA5201S.DTP6Enter(Sender: TObject);
begin
  if Length(CDSet1.FieldByName('EDTE').AsString) = 8 then
    DTP6.Date := StrToDate2(CDSet1.FieldByName('EDTE').Value)
  else
    DTP6.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA5201S.DTP2Change(Sender: TObject);
begin
  With CDSet1 do
  begin
    Edit;
    FieldByName('OCC_DTE').AsString := DateToStr2(DTP2.Date);
  end;
end;

procedure TGA5201S.DTP3Change(Sender: TObject);
begin
  With CDSet1 do
  begin
    Edit;
    FieldByName('SDTE').AsString := DateToStr2(DTP3.Date);
  end;
end;

procedure TGA5201S.DTP6Change(Sender: TObject);
begin
  With CDSet1 do
  begin
    Edit;
    FieldByName('EDTE').AsString := DateToStr2(DTP6.Date);
  end;
end;

procedure TGA5201S.dbed_IDChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA5201S.CDSet1AfterOpen(DataSet: TDataSet);
begin
  if CDSet1.FieldByName('YN').AsString = 'Y' then
    chk1.Checked := True
  else
    chk1.Checked := False;
end;




//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSAT5200					|
//#|	Description	: 근태현황을 조회한다.					|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GAWRKSAT, GAINSAMT					|
//#+------------------------------------------------------------------------------+
procedure TGA5201S.CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD,m_SDTE,m_EDTE,m_ID,m_CLS_CD : String);
begin
     Try
          Screen.Cursor := crSqlWait;
          with CDSet1 do
          begin
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT  GAWRKSAT.* , GAINSAMT.NM	NM   ');
               Sql.Add('  FROM GAWRKSAT, GAINSAMT                ');
               Sql.Add('  WHERE ( GAWRKSAT.ID = GAINSAMT.ID )    ');
               if Trim(m_DEPT_CD) <> '' then
               Sql.Add('  AND ( ISNULL(GAWRKSAT.DEPT_CD,''MIL'') = ISNULL(' + '''' + m_DEPT_CD + ''', ISNULL(GAWRKSAT.DEPT_CD,''NIL'')) ) ');
               if (Trim(m_SDTE) <> '') and  (Trim(m_EDTE) <> '') then
               Sql.Add('  AND ( GAWRKSAT.SDTE BETWEEN ' + '''' + m_SDTE + ''' AND ' + '''' + m_EDTE + ''' ) ');
               if Trim(m_ID) <> '' then
               Sql.Add('  AND ( GAWRKSAT.ID  = ISNULL(' + '''' + m_ID + ''', GAWRKSAT.ID) )        ');
               if Trim(m_CLS_CD) <> '' then
               Sql.Add('   AND  (GAWRKSAT.YN = ' + '''' + m_CLS_CD + ''')');
               //Sql.Add('  AND ( GAWRKSAT.YN = ''Y'' ) ');
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          Screen.Cursor := crDefault;
     End;
end;


//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSDT5100					|
//#|	Description	: 근태사항일별테이블을 조회한다.			|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GAWRKSDT						|
//#+------------------------------------------------------------------------------+
procedure TGA5201S.CDDataSet_CDSet3_Open_Procedure1(m_ID,m_CLS_CD,m_SDTE : String);
begin
     Try
          Screen.Cursor := crSqlWait;
          with CDSet3 do
          begin
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT    A.* , ');
(*
		     Sql.Add('      A.ID		ID,               ');
		     Sql.Add('      A.SDTE	SDTE,             ');
		     Sql.Add('      A.DTE	DTE,              ');
		     Sql.Add('      A.CLS_CD	CLS_CD,           ');
		     Sql.Add('      A.EDIT_ID	EDIT_ID,          ');
*)
		     Sql.Add('      B.CODNAME	CODNAME           ');
               Sql.Add('  FROM GAWRKSDT A, CCCODEST B     ');
               Sql.Add('  WHERE  1   =   1  ');
               if Trim(m_ID) <> '' then
               Sql.Add('   AND  (A.ID = '+ '''' + m_ID + ''' )');
               Sql.Add('   AND  (B.CODEGUBN = ''003'')');
               if Trim(m_CLS_CD) <> '' then
               Sql.Add('   AND  (A.CLS_CD = ' + '''' + m_CLS_CD + ''')');
               Sql.Add('   AND  (A.CLS_CD *= B.CCD) ');
               if (Trim(m_SDTE) <> '')  then
               Sql.Add('   AND  (A.SDTE IN (' + '''' + m_SDTE + ''' ))');
               //memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          Screen.Cursor := crDefault;
     End;
end;



//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSDT5100					|
//#|	Description	: 근태사항일별테이블을 조회한다.			|
//#|	AUTHOR		: 야정호					        |
//#|	Relational Table: GAWRKSDT						|
//#+------------------------------------------------------------------------------+
procedure TGA5201S.CDDataSet_CDSet3_Open_Procedure2(m_ID,m_CLS_CD,m_SDTE,m_EDTE : String);
begin
     Try
          Screen.Cursor := crSqlWait;
          with CDSet3 do
          begin
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT    A.* , ');
(*
		     Sql.Add('      A.ID		ID,               ');
		     Sql.Add('      A.SDTE	SDTE,             ');
		     Sql.Add('      A.DTE	DTE,              ');
		     Sql.Add('      A.CLS_CD	CLS_CD,           ');
		     Sql.Add('      A.EDIT_ID	EDIT_ID,          ');
*)
		     Sql.Add('      B.CODNAME	CODNAME           ');
               Sql.Add('  FROM GAWRKSDT A, CCCODEST B     ');
               Sql.Add('  WHERE  1   =   1  ');
               if Trim(m_ID) <> '' then
               Sql.Add('   AND  (A.ID = '+ '''' + m_ID + ''' )');
               Sql.Add('   AND  (B.CODEGUBN = ''003'')');
               if Trim(m_CLS_CD) <> '' then
               Sql.Add('   AND  (A.CLS_CD = ' + '''' + m_CLS_CD + ''')');
               Sql.Add('   AND  (A.CLS_CD *= B.CCD) ');
               if (Trim(m_SDTE) <> '') and (Trim(m_EDTE) <> '') then
               Sql.Add('  AND ( A.SDTE BETWEEN ' + '''' + m_SDTE + ''' AND ' + '''' + m_EDTE + ''' ) ');
               //Sql.Add('   AND  (A.SDTE IN (' + '''' + m_SDTE + ''' ))');
               //memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          Screen.Cursor := crDefault;
     End;
end;

procedure TGA5201S.CDDataSet_CDSetnm_Open_Procedure(m_ID : String);
begin
     Try
          Screen.Cursor := crSqlWait;
          with CDSetnm do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  * FROM GAINSAMT ');
               Sql.Add('  WHERE  1   =   1  ');
               if Trim(m_ID) <> '' then
               Sql.Add('   AND  (ID = '+ '''' + m_ID + ''' )');
               Open;
          end;
     Finally
          Screen.Cursor := crDefault;
     End;
end;

procedure TGA5201S.CDSet1BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

     //CDSet1.FieldByName('YR').Value := SpinEditYY.Text;
     GADMCOS.CDSet_Sysdate.Active := False;
     if CDSet1.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAWRKSAT')
     else if CDSet1.State in [DsEdit] then
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAWRKSAT');
     if iResult <> 'OK' then CDSet1.Cancel;
end;

procedure TGA5201S.CDSet3BeforePost(DataSet: TDataSet);
begin
     GADMCOS.CDSet_Sysdate.Active := True;
     CDSet3.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet3.FieldByName('EDIT_ID').Value := s_UserId;
     //CDSet1.FieldByName('YR').Value := SpinEditYY.Text;

     GADMCOS.CDSet_Sysdate.Active := False;
     if CDSet3.State in [DsInsert] then
       iResult := FAllTableFieldInsertQuery_I(CDSet3,'GAWRKSDT')
     else if CDSet3.State in [DsEdit] then
       iResult := FAllTableFieldUpdateQuery_I(CDSet3,'GAWRKSDT');
       
     if iResult <> 'OK' then CDSet3.Cancel;
end;

procedure TGA5201S.dblcbx_003CloseUp(Sender: TObject);
var
   sKeyValue : String;
begin
     if GADMCOS.CDSet003.Active = False then GADMCOS.CDSet003.Active := True; 
   //근태구분콤보에서 직종코드를 얻어온다.
   if  Trim(dblcbx_003.Text) = '' then
     sKeyValue := ''
   else
     sKeyValue := Trim(dblcbx_003.KeyValue);

   //근태구분에 대한 근태사유만 선택한다.
   GADMCOS.CDSet003r.Filter := 'CLS_CD = ''' + sKeyValue + '''';   // 직급
   GADMCOS.CDSet003r.Filtered := True;

   if  Trim(dblcbx_003.KeyValue) = '02' then
   begin
     DBEdit1.Enabled := True;
     DTP2.Enabled := True;
     //dblcbx_003r.KeyValue := '0302';
     CDSet1.Edit;
     CDSet1.FieldByName('RSN_CD').AsString := '0302';
   end
   else
   begin
     CDSet1.Edit;
     CDSet1.FieldByName('OCC_DTE').AsString := '';

     DBEdit1.Enabled := True;
     DTP2.Enabled := False;

     if  Trim(dblcbx_003.KeyValue) = '03' then
     begin
       CDSet1.Edit;
       CDSet1.FieldByName('RSN_CD').AsString := '0302';
     end
     else if  Trim(dblcbx_003.KeyValue) = '08' then
     begin
       //dblcbx_003r.KeyValue := '0802';
       CDSet1.Edit;
       CDSet1.FieldByName('RSN_CD').AsString := '0802';
     end;
   end;
end;

procedure TGA5201S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.

