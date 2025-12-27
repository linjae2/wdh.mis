//------------------------------------------------------------------------------
// 프로그램명 : 당직자관리( 의사직)(GA9200S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA9200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Spin, Buttons, ComCtrls, Menus, Db, DBClient, Variants,
  Grids, QRCTRLS, CheckLst, Mask, DBCtrls, ADODB, BaseGrid, AdvGrid,
  AdvCombo, ColCombo;

type
  TGA9200S = class(TForm)
    Panel3: TPanel;
    Panel4: TPanel;
    Bevel3: TBevel;
    Bevel1: TBevel;
    Label10: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    spbn_Dang: TSpeedButton;
    spbn_Il: TSpeedButton;
    Label3: TLabel;
    spbn_Hae: TSpeedButton;
    se_Year: TSpinEdit;
    se_Month: TSpinEdit;
    Panel5: TPanel;
    ListBox29: TListBox;
    ListBox30: TListBox;
    ListBox31: TListBox;
    ListBox32: TListBox;
    ListBox33: TListBox;
    ListBox34: TListBox;
    ListBox35: TListBox;
    Panel6: TPanel;
    ListBox22: TListBox;
    ListBox23: TListBox;
    ListBox24: TListBox;
    ListBox25: TListBox;
    ListBox26: TListBox;
    ListBox27: TListBox;
    ListBox28: TListBox;
    Panel7: TPanel;
    ListBox15: TListBox;
    ListBox16: TListBox;
    ListBox17: TListBox;
    ListBox18: TListBox;
    ListBox19: TListBox;
    ListBox20: TListBox;
    ListBox21: TListBox;
    Panel8: TPanel;
    ListBox8: TListBox;
    ListBox9: TListBox;
    ListBox10: TListBox;
    ListBox11: TListBox;
    ListBox12: TListBox;
    ListBox13: TListBox;
    ListBox14: TListBox;
    Panel9: TPanel;
    ListBox2: TListBox;
    ListBox3: TListBox;
    ListBox4: TListBox;
    ListBox5: TListBox;
    ListBox6: TListBox;
    ListBox7: TListBox;
    Panel11: TPanel;
    ListBox36: TListBox;
    ListBox37: TListBox;
    ListBox38: TListBox;
    ListBox39: TListBox;
    ListBox40: TListBox;
    ListBox41: TListBox;
    ListBox42: TListBox;
    Panel10: TPanel;
    ListBox1: TListBox;
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_find: TBitBtn;
    DS1: TDataSource;
    pm_Delete: TPopupMenu;
    mi_ListDel: TMenuItem;
    DS2: TDataSource;
    Panel13: TPanel;
    Label5: TLabel;
    Bevel4: TBevel;
    Label7: TLabel;
    Bevel5: TBevel;
    Bevel6: TBevel;
    Bevel7: TBevel;
    Bevel8: TBevel;
    Bevel9: TBevel;
    Bevel10: TBevel;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    sg_List: TStringGrid;
    bbt_Preview: TBitBtn;
    lbx_Count: TListBox;
    N2: TMenuItem;
    N3: TMenuItem;
    Label14: TLabel;
    pm_1: TPopupMenu;
    N1: TMenuItem;
    Bevel11: TBevel;
    mi_ListAllDel: TMenuItem;
    pl_Wait: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DSnm: TDataSource;
    N4: TMenuItem;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSet2: TADOQuery;
    CDSet2ONWTCH_DTE: TStringField;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2ONWTCH_CD: TStringField;
    CDSet2HOLI_YN: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet2ONWTCH_PLC: TStringField;
    CDSet2ONWTCH_FLAG: TStringField;
    Memo1: TMemo;
    Panel2: TPanel;
    Panel12: TPanel;
    Bevel2: TBevel;
    Label4: TLabel;
    cb_deptcd: TColumnComboBox;
    lb_List: TAdvStringGrid;
    CDSet2JOB_GB: TStringField;
    CDSet2SEQ: TIntegerField;
    ADOQuery1: TADOQuery;
    procedure ListBox1DrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure ListBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure se_MonthKeyPress(Sender: TObject; var Key: Char);
    procedure se_YearKeyPress(Sender: TObject; var Key: Char);
    procedure se_YearExit(Sender: TObject);
    procedure se_MonthExit(Sender: TObject);
    procedure se_YearChange(Sender: TObject);
    procedure se_MonthChange(Sender: TObject);
    procedure cb_deptcdClick(Sender: TObject);
    procedure ListBox1Exit(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_saveClick(Sender: TObject);
    procedure mi_ListDelClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ListBox1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure bbt_printClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure pm_DeletePopup(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure pm_1Popup(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure mi_ListAllDelClick(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cb_deptcdKeyPress(Sender: TObject; var Key: Char);
    procedure lb_ListCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure lb_ListCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure lb_ListClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure lb_ListDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure cb_deptcdChange(Sender: TObject);
  private
    { Private declarations }
    arr_List : array[1..42] of TListBox;
    gb_nYear,gb_nMonth : Integer;
    st_PartCd : TStringList;
    gb_sPart,iResult : String;
    nListBox,nIndex : Integer;

    function dateYear(D: TDateTime): Integer;
    function dateMonth(D: TDateTime): Integer;
    function dateDay(D: TDateTime): Integer;
    function dateBeginOfYear(D: TDateTime): TDateTime;
    function dateEndOfYear(D: TDateTime): TDateTime;
    function dateBeginOfMonth(D: TDateTime): TDateTime;
    function dateEndOfMonth(D: TDateTime): TDateTime;
    function dateWeekOfYear(D: TDateTime): Integer;
    function dateDayOfYear(D: TDateTime): Integer;
    function dateDayOfWeek(D: TDateTime): Integer;
    function dateLeapYear(D: TDateTime): Boolean;
    function dateBeginOfQuarter(D: TDateTime): TDateTime;
    function dateEndOfQuarter(D: TDateTime): TDateTime;
    function dateBeginOfWeek(D: TDateTime;Weekday: Integer): TDateTime;
    function dateDaysInMonth(D: TDateTime): Integer;
    procedure CDDateSet_CDSetnm_Open_Procedure(m_ID : String);
    procedure CDDateSet_CDSet1_Open_Procedure(m_DEPT_CD : String);
    procedure CDDateSet_CDSet2_Open_Procedure(m_IONWTCH_PLC,m_ONWTCH_DTE : String);

    procedure pg_Clear;
    procedure pr_QueryData;
    procedure StringGrideSetting;
    Function  StringGridCheckingCount : Integer;
    Function  Pay_List_Checking(ID,PAYMON : String) : Boolean;
    procedure P_GBONWATT_U01( ID,
                              YR_MON,
                              DEPT_CD,
                              INPUT,   //근무여부
                              HOLI ,   //휴일
                              SSAT   :  String); //토요
    procedure P_GBONWATT_I01( ID,
                              YR_MON,
                              DEPT_CD,
                              INPUT,   //근무여부
                              HOLI ,   //휴일
                              SSAT   :  String); //토요


  public
    { Public declarations }
    gb_nCount,SelectRowIndex : Integer;
  end;

var
  GA9200S: TGA9200S;

implementation

uses
    GADMCOT,
    mUtils,
    GA9200B,
    PCLASS2
    ;

{$R *.DFM}


procedure TGA9200S.bbt_closeClick(Sender: TObject);
begin
  GA9200S.Close;
  GA9200S.Free;
end;

procedure TGA9200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA9200S := nil;
  Action := caFree;
end;

procedure TGA9200S.FormShow(Sender: TObject);
begin
  if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
  if GADMCOS.CDSet_dept.Active = False then GADMCOS.CDSet_dept.Active := True;
  if GADMCOS.CDSet005.Active = False then GADMCOS.CDSet005.Active := True;
  if GADMCOS.CDSet007.Active = False then GADMCOS.CDSet005.Active := True;
end;

procedure TGA9200S.ListBox1DrawItem(Control: TWinControl; Index: Integer;
  Rect: TRect; State: TOwnerDrawState);
var
 sInput : String;
begin
  with Control as TListBox,Canvas do
  begin
    sInput := Copy((Control as TListBox).Items[Index],27,1);

    if sInput = '0' then
      Font.Color := clBlue
    else if sInput = '1' then
      Font.Color := clRed
    else
      Font.Color := clBlack;

    //if Copy((Control as TListBox).Items[Index],29,1) = '1' then
    //  Font.Color := clGreen;
      
    FillRect(Rect);
    InflateRect(Rect,0,0);
    FillRect(Rect);
    TextRect(Rect,Rect.Left, Rect.Top,(Control as TListBox).Items[Index])
  end;
end;

procedure TGA9200S.ListBox1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  Cnt,Dang_Cnt,Suk_Cnt,i,j,ssCnt,nRow : Integer;
  sDate,sHoli,sInput,sID,sName : String;
  KeyValue : Variant;
  sFlag,sInputId,sInputCd,sSatDt : String;
  Chk : Boolean;
begin
  sName := (Sender as TListBox).Name;
  Cnt := StrToInt(Copy(sName,8,Length(sName)));


  if Button = mbLeft then
  begin
    ssCnt := StringGridCheckingCount;

(*
    if ssCnt + arr_List[Cnt].Items.Count > 5 then
    begin
      ShowMessage('당직인원은 4명을 넘을 수 없습니다 !');
      Exit;
    end;
*)
    // 년월일을 구한다.
    sDate := se_Year.Text;

    if Length(se_Month.Text) = 1 then
      sDate := sDate + '0' + se_Month.Text
    else
      sDate := sDate + se_Month.Text;

    // 일자를 구한다.
    if Length(Trim(arr_List[Cnt].Items[0])) = 1 then
      sDate := sDate + '0' + Trim(arr_List[Cnt].Items[0])
    else
      sDate := sDate + Trim(arr_List[Cnt].Items[0]);

    // 숙직
    if spbn_Dang.Down then
      sInput := '0'
    // 일직
    else if spbn_Il.Down then
      sInput := '1';

    // 일자의 리스트박스에 입력된것을 클릭하면
    if (arr_List[Cnt].ItemIndex > 0) and
       (Length(arr_List[Cnt].Items[arr_List[Cnt].ItemIndex]) > 0) then
    begin
      sInputId := Trim(Copy(arr_List[Cnt].Items[arr_List[Cnt].ItemIndex],1,5));
      sInputCd := s_UserDept;

      KeyValue := VarArrayOf([sDate,sInputId,sInputCd]);
      if CDSet2.Locate('ONWTCH_DTE;ID;ONWTCH_PLC',KeyValue,[loCaseInsensitive]) then
      begin
        nListBox := Cnt;
        nIndex := arr_List[Cnt].ItemIndex;
        mi_ListDel.Enabled := True;
        mi_ListAllDel.Enabled := True;
      end
      else
      begin
        nListBox := -1;
        nIndex := -1;
        mi_ListDel.Enabled := False;
        mi_ListAllDel.Enabled := False;
      end;
      Exit;
    end;

    // 입력종류를 선택하지 않으면
    if (spbn_Dang.Down = False) and (spbn_Il.Down = False) then
    begin
      ShowMessage('입력종류를 선택하세요 !');
      Exit;
    end;

    // 부서의 개인번호를 선택하지 않으면
    if ssCnt = 0 then
    begin
      ShowMessage('해당부서의 개인번호를 선택하세요 !');
      Exit;
    end;

    // 평일/휴일을 선택하지 않으면

    if arr_List[Cnt].Items.Count > 1 then
    begin
        if Copy(arr_List[Cnt].Items[1],28,1) = '0' then
        begin
            sHoli := '0';
        end
        else if Copy(arr_List[Cnt].Items[1],28,1) = '1' then
        begin
            sHoli := '1';
        end;

        // 평일이고 일직일때
        if (sHoli = '0') and (sInput = '1') and  not (Cnt in [1,8,15,22,29,36]) then
        begin
            ShowMessage('일직인원은 평일에 입력이 않됩니다 !');
            Exit;
        end;
    end
    else
    begin

        // 평일이고 일직일때
        if (sHoli = '0') and (sInput = '1') and  not (Cnt in [1,8,15,22,29,36]) then
        begin
            ShowMessage('일직인원은 평일에 입력이 않됩니다 !');
            Exit;
        end;
    end;

    Try
        begin_work(ADOQuery1);
        For nRow := 1 to  lb_List.RowCount - 1 do
        begin
          if lb_List.Cells[5,nRow] = 'Y' then
          begin
              sID := Trim(lb_List.Cells[2,nRow]);
              sName := Trim(lb_List.Cells[3,nRow]);
              sFlag := '';
              sFlag := Trim(lb_List.Cells[6,nRow]);

              for i := 1 to arr_List[Cnt].Items.Count - 1 do
              begin
                  if sID = Copy(arr_List[Cnt].Items[i],1,5) then
                  begin
                    ShowMessage('이미 입력한 개인번호입니다 !');
                    Exit;
                    Break;
                  end;

                  // 숙직이면
                  if Copy(arr_List[Cnt].Items[i],27,1) = '0' then
                    Inc(Dang_Cnt)
                  // 일직이면
                  else if Copy(arr_List[Cnt].Items[i],27,1) = '1' then
                    Inc(Suk_Cnt);
              end;
              if sFlag = '1' then
                  arr_List[Cnt].Items.Add(Format('%-6s',[sID]) + Format('%-20s',[sName]) + sInput + sHoli + '1')
              else
                  arr_List[Cnt].Items.Add(Format('%-6s',[sID]) + Format('%-20s',[sName]) + sInput + sHoli + '0');

              With CDSet2 do
              begin
                Append;
                FieldByName('ONWTCH_CD').AsString := sInput;
                FieldByName('ID').AsString := sID;
                FieldByName('ONWTCH_DTE').AsString := sDate;
                FieldByName('ONWTCH_PLC').AsString := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1];
                FieldByName('HOLI_YN').AsString := sHoli;
                if sFlag = '1' then
                    FieldByName('ONWTCH_FLAG').AsString := '1'     ///응급실...
                else
                    FieldByName('ONWTCH_FLAG').AsString := '0';
                Post;
              end;
(*
              ////급여하고 연동해야하는디.....
              sSatDt := '';
              if (Cnt in [7,14,21,28,35,42]) then   //토요일
              sSatDt := '1';
              if Pay_List_Checking(sID,Copy(sDate,1,6)) = True then ////급여 당직내역에 존재한다면...
                  P_GBONWATT_U01(   sID,
                                    Copy(sDate,1,6),
                                    cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1],
                                    sInput,   //근무여부
                                    sHoli ,   //휴일
                                    sSatDt ) //토요
              else
                  P_GBONWATT_I01(   sID,
                                    Copy(sDate,1,6),
                                    cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1],
                                    sInput,   //근무여부
                                    sHoli ,   //휴일
                                    sSatDt ); //토요
*)                                    

          end;
        end;
        Commit_work(ADOQuery1);
    Except
           on E: Exception  do
           begin
            rollback_work(ADOQuery1);
            ShowMessage('저장 실패하였습니다.');
            exit;
           end;
     end;



    if sHoli = '1' then
      arr_List[Cnt].Color := $00DDDDFF;

  end
  else if Button = mbRight then
  begin
    if arr_List[Cnt].Items.Count <= 1 then
    begin
      arr_List[Cnt].PopupMenu := Nil;
      Exit;
    end;

    if arr_List[Cnt].ItemIndex < 1 then
      Exit;

    arr_List[Cnt].PopupMenu := pm_Delete;
  end;
end;



procedure TGA9200S.P_GBONWATT_U01( ID,
                                   YR_MON,
                                   DEPT_CD,
                                   INPUT,   //근무여부
                                   HOLI ,   //휴일
                                   SSAT   :  String); //토요
begin
  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add('UPDATE GBONWATT SET ');
      if Trim(HOLI) <> '0' then
        Sql.Add('ONWATCH1       = ONWATCH1 + ' + INPUT + ', ')
      else
        Sql.Add('ONWATCH2       = ONWATCH2 + ' + INPUT + ', ');
      Sql.Add('EDIT_DT        = CONVERT(CHAR(8),GETDATE(),112), ');
      Sql.Add('EDIT_ID        =  ' + '''' + Trim(s_UserID) + ''' ');
      if Trim(SSAT) <> '' then
      Sql.Add('ONWATCH3       = ONWATCH3 + ' + INPUT + ' ');
      Sql.Add('WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('  AND YR_MON = ' + '''' + Trim(YR_MON) + ''' ');
      ExecSql;
  end;
end;





procedure TGA9200S.P_GBONWATT_I01( ID,
                                   YR_MON,
                                   DEPT_CD,
                                   INPUT,   //근무여부
                                   HOLI ,   //휴일
                                   SSAT   :  String); //토요
begin
  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add('INSERT INTO GBONWATT  ');
(*
ID,
YR_MON,
INPUT_DEPT,
ONWATCH1,
ONWATCH2 ,
EDIT_DT,
EDIT_ID,
JOBTYPE1_CD,
JOBTYPE_CD,
POSRK_CD,
PYSTEP,
COST_UNT_CD,
DEPT_SEQ,
ONWATCH3
*)
      if Trim(HOLI) <> '0' then
        Sql.Add('ONWATCH1       = ONWATCH1 + ' + INPUT + ', ')
      else
        Sql.Add('ONWATCH2       = ONWATCH2 + ' + INPUT + ', ');
      Sql.Add('EDIT_DT        = CONVERT(CHAR(8),GETDATE(),112), ');
      Sql.Add('EDIT_ID        =  ' + '''' + Trim(s_UserID) + ''' ');
      if Trim(SSAT) <> '' then
      Sql.Add('ONWATCH3       = ONWATCH3 + ' + INPUT + ' ');
      Sql.Add('WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('  AND YR_MON = ' + '''' + Trim(YR_MON) + ''' ');
      ExecSql;
  end;
end;



Function TGA9200S.Pay_List_Checking(ID,PAYMON : String) : Boolean;
var
  iResult : Boolean;
begin
  iResult := False;
  with ADOQuery1 do
  begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GBONWATT');
      Sql.Add('WHERE YR_MON = ' + '''' + Trim(PAYMON) + ''' ');
      Sql.Add('  AND  ID    = ' + '''' + Trim(ID) + ''' ');
      Open;
      if RecordCount > 0 then
        iResult := True;
  end;
  result := iResult;
end;



procedure TGA9200S.FormCreate(Sender: TObject);
var
  nDate,dt_Start : TDate;
  Cnt, i, nStartDay, nLastDay : Integer;
  TheObject: TControl;
begin
  GADMCOS.CDSet099.First;
  With GADMCOS.CDSet099 do
  begin
    cb_deptcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      with cb_deptcd.ComboItems.Add do
      begin
           Strings.Add(FieldByName('CODNAME').AsString);
           Strings.Add(FieldByName('CCD').AsString);
      end;
      Next;
    end;
  end;
  cb_deptcd.Text := cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,0];

  Cnt := 1;
  arr_List[1] :=  ListBox1;
  arr_List[2] :=  ListBox2;
  arr_List[3] :=  ListBox3;
  arr_List[4] :=  ListBox4;
  arr_List[5] :=  ListBox5;
  arr_List[6] :=  ListBox6;
  arr_List[7] :=  ListBox7;
  arr_List[8] :=  ListBox8;
  arr_List[9] :=  ListBox9;
  arr_List[10] :=  ListBox10;
  arr_List[11] :=  ListBox11;
  arr_List[12] :=  ListBox12;
  arr_List[13] :=  ListBox13;
  arr_List[14] :=  ListBox14;
  arr_List[15] :=  ListBox15;
  arr_List[16] :=  ListBox16;
  arr_List[17] :=  ListBox17;
  arr_List[18] :=  ListBox18;
  arr_List[19] :=  ListBox19;
  arr_List[20] :=  ListBox20;
  arr_List[21] :=  ListBox21;
  arr_List[22] :=  ListBox22;
  arr_List[23] :=  ListBox23;
  arr_List[24] :=  ListBox24;
  arr_List[25] :=  ListBox25;
  arr_List[26] :=  ListBox26;
  arr_List[27] :=  ListBox27;
  arr_List[28] :=  ListBox28;
  arr_List[29] :=  ListBox29;
  arr_List[30] :=  ListBox30;
  arr_List[31] :=  ListBox31;
  arr_List[32] :=  ListBox32;
  arr_List[33] :=  ListBox33;
  arr_List[34] :=  ListBox34;
  arr_List[35] :=  ListBox35;
  arr_List[36] :=  ListBox36;
  arr_List[37] :=  ListBox37;
  arr_List[38] :=  ListBox38;
  arr_List[39] :=  ListBox39;
  arr_List[40] :=  ListBox40;
  arr_List[41] :=  ListBox41;
  arr_List[42] :=  ListBox42;
  {
  for i := ComponentCount - 1 downto 0 do
  //for i := 0 to ComponentCount - 1 do
  begin
    if (Components[i] is TListBox) then
    begin
      arr_List[Cnt] :=  (Components[i] as TListBox);
      Inc(Cnt);
    end;
  end;
  }
  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  // 현 시스템의 일자를 가져온다.
  nDate := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  // Spin Button에 년도와월을 Setting힌다.

  gb_nYear := StrToInt(Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4));
  gb_nMonth := StrToInt(Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2));

  se_Year.Value := gb_nYear;
  se_Month.Value := gb_nMonth;

  // 월의 시작일자
  dt_Start := dateBeginOfMonth(nDate);

  // 요일 번호
  nStartDay := dateDayOfWeek(dt_Start);

  // 월의 마지막 일
  nLastDay := dateDaysInMonth(nDate);

  for i := 1 to nStartDay do
  begin
    arr_List[i].Color := clBtnFace;
    arr_List[i].Items.Clear;
    arr_List[i].Enabled := False;
  end;

  nStartDay := nStartDay + 1;
  nLastDay := nLastDay + nStartDay;

  for i := nLastDay to 42 do
  begin
    arr_List[i].Items.Clear;
    arr_List[i].Color := clBtnFace;
    arr_List[i].Enabled := False;
  end;

  Cnt := 1;
  for i := nStartDay to nLastDay-1 do
  begin
    arr_List[i].Enabled := True;
    arr_List[i].Items.Clear;

    if (i in [1,8,15,22,29,36]) then
      arr_List[i].Color := $00DDDDFF
    else if (i in [7,14,21,28,35,42]) then
      arr_List[i].Color := $00FFB5B5
    else
      arr_List[i].Color := clWhite;

    arr_List[i].Items.Add(IntToStr(Cnt));
    Inc(Cnt);
  end;
(*
  try
    pl_Wait.Visible := True;
    sysDelay(1);

    CDDateSet_CDSetnm_Open_Procedure('');

    gb_sPart := s_UserDept;
    With CDSet1 do
    begin
      lb_List.Clear;
      pg_Clear;

      CDDateSet_CDSet1_Open_Procedure(Trim(s_UserDept));

      While not eof do
      begin
       lb_List.Items.Add(Format('%-8s',[FieldByName('ID').AsString])+
                                 Format('%-12s',[FieldByName('NM').AsString])+
                                 Format('%-95s',[FieldByName('Lu_POSRK_CD').AsString]));
        Next;
      end;
    end;

  finally
    pl_Wait.Visible := False;
    GADMCOS.CDSet_Sysdate.Active := False;
  end;
*)  
end;

procedure TGA9200S.pg_Clear;
var
  nDate,dt_Start : TDate;
  Cnt, i, nStartDay, nLastDay : Integer;
  TheObject: TControl;
begin
  if se_Year.Value = 0 then
     Exit;

  if se_Month.Value = 0 then
     Exit;

  with CDSet2 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;
        mrCancel : Exit;
    end;

  // 일자를 가져온다.
  nDate := StrToDate(IntToStr(se_Year.Value)+'-'+IntToStr(se_Month.Value)+'-'+'01');

  // 월의 시작일자
  dt_Start := dateBeginOfMonth(nDate);

  // 요일 번호
  nStartDay := dateDayOfWeek(dt_Start);

  // 월의 마지막 일
  nLastDay := dateDaysInMonth(nDate);

  for i := 1 to nStartDay do
  begin
    arr_List[i].Items.Clear;
    arr_List[i].Color := clBtnFace;
    arr_List[i].Enabled := False;
  end;

  nStartDay := nStartDay+1;
  nLastDay := nLastDay+nStartDay;

  for i := nLastDay to 42 do
  begin
    arr_List[i].Items.Clear;
    arr_List[i].Color := clBtnFace;
    arr_List[i].Enabled := False;
  end;

  Cnt := 1;
  for i := nStartDay to nLastDay-1 do
  begin
    arr_List[i].Enabled := True;
    arr_List[i].Items.Clear;

    if (i in [1,8,15,22,29,36]) then
      arr_List[i].Color := $00DDDDFF
    else if (i in [7,14,21,28,35,42]) then
      arr_List[i].Color := $00FFB5B5
    else
      arr_List[i].Color := clWhite;

    arr_List[i].Items.Add(IntToStr(Cnt));
    Inc(Cnt);
  end;

  pr_QueryData;
end;

// 날짜의 년도만 발취
function TGA9200S.dateYear(D: TDateTime): Integer;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 Result := Year;
end;

// 날짜의 월만 발취
function TGA9200S.dateMonth(D: TDateTime): Integer;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 Result := Month;
end;

// 날짜의 일만 발취
function TGA9200S.dateDay(D: TDateTime): Integer;
var
 Year,Month,Day : Word;
begin
 DecodeDate (D,Year,Month,Day);
 Result := Day;
end;

// 년의 시작일자
function TGA9200S.dateBeginOfYear(D: TDateTime): TDateTime;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 Result := EncodeDate(Year, 1, 1);
end;

// 년의 마지막일자
function TGA9200S.dateEndOfYear(D: TDateTime): TDateTime;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 Result := EncodeDate(Year, 12, 31);
end;

// 월의 시작일자
function TGA9200S.dateBeginOfMonth(D: TDateTime): TDateTime;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 Result := EncodeDate(Year, Month, 1);
end;

// 월의 마지막일자
function TGA9200S.dateEndOfMonth(D: TDateTime): TDateTime;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 if Month = 12 then
 begin
   Inc(Year);
   Month := 1;
 end
 else
   Inc(Month);

 {월의 다음월의 시작일에서 1을 뺀다}
 Result := EncodeDate(Year, Month, 1) - 1;
end;

// 년을 기준으로 몇번째 주인지
function TGA9200S.dateWeekOfYear(D: TDateTime): Integer;
const
 t1: array[1..7] of ShortInt = ( -1,  0,  1,  2,  3, -3, -2);
 t2: array[1..7] of ShortInt = ( -4,  2,  1,  0, -1, -2, -3);
var
 doy1, doy2: Integer;
 NewYear: TDateTime;
begin
 NewYear := dateBeginOfYear(D);
 doy1 := dateDayofYear(D) + t1[DayOfWeek(NewYear)];
 doy2 := dateDayofYear(D) + t2[DayOfWeek(D)];
 if doy1 <= 0 then
   Result := dateWeekOfYear(NewYear-1)
 else if (doy2 >= dateDayofYear(dateEndOfYear(NewYear))) then
   Result:= 1
 else
   Result:=(doy1-1) div 7+1;
end;

// 년을 기준으로 몇번째 일인지
function TGA9200S.dateDayOfYear(D: TDateTime): Integer;
begin
 Result := Trunc(D-dateBeginOfYear(D)) + 1;
end;

// 요일 번호
function TGA9200S.dateDayOfWeek(D: TDateTime): Integer;
begin
 Result := Pred(DayOfWeek(D));
end;

// 윤년인지 검사
function TGA9200S.dateLeapYear(D: TDateTime): Boolean;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 Result := (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0));
end;

// 주어진 일자가 포함된 분기의 시작일
function TGA9200S.dateBeginOfQuarter(D: TDateTime): TDateTime;
var
 Year, Month, Day: Word;
begin
 DecodeDate(D, Year, Month, Day);
 Result := EncodeDate(Year, (((Month-1) div 3) * 3)+1, 1);
end;

// 주어진 일자가 포함된 분기의 마지막일
function TGA9200S.dateEndOfQuarter(D: TDateTime): TDateTime;
begin
 Result := dateBeginOfQuarter(dateBeginOfQuarter(D)+(3*31)) - 1;
end;

// 주의 시작일
function TGA9200S.dateBeginOfWeek(D: TDateTime; Weekday: Integer): TDateTime;
begin
 Result := D;
 while DayOfWeek(Result) <> Weekday do
   Result := Result - 1;
end;

// 월의 마지막 일
function TGA9200S.dateDaysInMonth(D: TDateTime): Integer;
const
 DaysPerMonth: array[1..12] of Byte= (31,28,31,30,31,30,31,31,30,31,30,31);
var
 Month: Integer;
begin
 Month := dateMonth(D);
 Result := DaysPerMonth[Month];
 if (Month=2) and dateLeapYear(D) then
   Inc(Result);
end;

procedure TGA9200S.bbt_findClick(Sender: TObject);
begin
  if Length(Trim(cb_deptcd.Text)) = 0 then
  begin
    ShowMessage('부서를 선택하세요 !');
    Exit;
  end;

  pg_Clear;
  StringGrideSetting;
end;

procedure TGA9200S.se_MonthKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    gb_nMonth := se_Month.Value;
    pg_Clear;
  end;
end;

procedure TGA9200S.se_YearKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    gb_nYear := se_Year.Value;
    pg_Clear;
  end;
end;

procedure TGA9200S.se_YearExit(Sender: TObject);
begin
  if gb_nYear <> se_Year.Value then
  begin
    gb_nYear := se_Year.Value;
    pg_Clear;
  end;
end;

procedure TGA9200S.se_MonthExit(Sender: TObject);
begin
  if gb_nMonth <> se_Month.Value then
  begin
    gb_nMonth := se_Month.Value;
    pg_Clear;
  end;
end;

procedure TGA9200S.se_YearChange(Sender: TObject);
begin
  if gb_nYear <> se_Year.Value then
  begin
    gb_nYear := se_Year.Value;
    pg_Clear;
  end;
end;

procedure TGA9200S.se_MonthChange(Sender: TObject);
begin
  if gb_nMonth <> se_Month.Value then
  begin
    gb_nMonth := se_Month.Value;
    pg_Clear;
  end;
end;

procedure TGA9200S.cb_deptcdClick(Sender: TObject);
begin
{    try
      if cb_deptcd.ItemIndex < 0 then
      begin
        gb_sPart := '';
        lb_List.Clear;
        pg_Clear;
      end;

      pl_Wait.Visible := True;
      sysDelay(1);

      gb_sPart := cb_deptcd.Text;
      With CDSet1 do
      begin
        lb_List.Clear;
        pg_Clear;

        Active := False;
        EP1.SelectRPC.Params.ParamByName('iDEPT_CD').Value := st_PartCd.Strings[cb_deptcd.ItemIndex];
        Active := True;

        While not eof do
        begin
          lb_List.Items.Add(Format('%-15s',[FieldByName('ID').AsString])+FieldByName('NM').AsString);
          Next;
        end;
      end;

    finally
      pl_Wait.Visible := False;
    end;
}
end;

procedure TGA9200S.ListBox1Exit(Sender: TObject);
var
  Cnt : Integer;
  sName : String;
begin
  sName := (Sender as TListBox).Name;
  Cnt := StrToInt(Copy(sName,8,Length(sName)));

  if arr_List[Cnt].ItemIndex >= 0 then
    arr_List[Cnt].ItemIndex := -1;
end;

procedure TGA9200S.pr_QueryData;
var
  nDay : Integer;
  nDate,dt_Start : TDate;
  Cnt, i, nStartDay : Integer;
  TheObject: TControl;
  sDate,sInput : String;
begin
  if se_Year.Value = 0 then
     Exit;

  if se_Month.Value = 0 then
     Exit;

  if Length(Trim(cb_deptcd.Text)) = 0 then
     Exit;

  // 일자를 가져온다.
  nDate := StrToDate(IntToStr(se_Year.Value)+'-'+IntToStr(se_Month.Value)+'-'+'01');

  // 월의 시작일자
  dt_Start := dateBeginOfMonth(nDate);

  // 요일 번호
  nStartDay := dateDayOfWeek(dt_Start);

  sDate := se_Year.Text;

  if Length(se_Month.Text) = 1 then
    sDate := sDate+'0'+se_Month.Text
  else
    sDate := sDate+se_Month.Text;

  if Length(Trim(cb_deptcd.Text)) = 0 then
    Exit;

  With CDSet2 do
  begin
  
    s_UserDept :=   cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1];
    CDDateSet_CDSet2_Open_Procedure(Trim(s_UserDept),Trim(sDate));

    While Not Eof do
    begin
      nDay := StrToInt(Copy(FieldByName('ONWTCH_DTE').AsString,7,2))+nStartDay;

      // 숙직
      if FieldByName('ONWTCH_CD').AsString = '0' then
        sInput := '0'
      // 일직
      else if FieldByName('ONWTCH_CD').AsString = '1' then
        sInput := '1';

      arr_List[nDay].Items.Add(Format('%-6s',[FieldByName('ID').AsString])+
                               Format('%-20s',[FieldByName('NM').AsString])+sInput+
                               FieldByName('HOLI_YN').AsString+FieldByName('ONWTCH_FLAG').AsString);

      if FieldByName('HOLI_YN').AsString = '1' then
        arr_List[nDay].Color := $00DDDDFF;

      Next;
    end;
  end;
end;


procedure TGA9200S.bbt_saveClick(Sender: TObject);
begin
  if CDSet2.State in [dsInsert, dsEdit] then
  begin
    CDSet2.Post;
    Showmessage('저장되었습니다.');
  end;
end;

procedure TGA9200S.mi_ListDelClick(Sender: TObject);
begin
  if CDSet2.IsEmpty then
  begin
    ShowMessage('입력된 내용이 없습니다 !');
    Exit;
  end;

  if (nListBox = -1) or (nIndex = -1) then
    Exit;

  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
     try

       CDSet2.Delete;
       arr_List[nListBox].Items.Delete(nIndex);

       if arr_List[nListBox].Items.Count = 1 then
       begin
         arr_List[nListBox].Color := clWhite;
       end;

      ShowMessage('삭제되었습니다 !');
    except
    end;
  end;
end;

procedure TGA9200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet2 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;
        mrCancel : CanClose := False;
    end;
    if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
    if GADMCOS.CDSet_dept.Active = True then GADMCOS.CDSet_dept.Active := False;
    if GADMCOS.CDSet005.Active = True then GADMCOS.CDSet005.Active := False;
    if GADMCOS.CDSet007.Active = True then GADMCOS.CDSet005.Active := False;
end;

procedure TGA9200S.ListBox1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  Cnt : Integer;
  sName : String;
begin
  sName := (Sender as TListBox).Name;
  Cnt := StrToInt(Copy(sName,8,Length(sName)));

{  if (arr_List[Cnt].Enabled) and (arr_List[Cnt].Items.Count > 1) then
  begin
    rg_Holi.Enabled := False;
  end
  else
  begin
    rg_Holi.Enabled := True;
  end;
  }
end;

procedure TGA9200S.bbt_printClick(Sender: TObject);
var
  cmp_Date,nDate,dt_Start : TDate;
  nCnt2,Cnt, i, j,nStartDay, nLastDay,nLastDay1 : Integer;
  TheObject: TControl;
  arr_Suk,arr_Day : array[0..1,0..1] of String;
  sDay,sInput,sInputId,sInputNm,sHoli : String;
  Cnt1,Cnt2,SukCnt,DayCnt : Integer;
  arrCnt : array[0..20] of Integer;
  MyComponent : TComponent;
begin
  if se_Year.Value = 0 then
     Exit;

  if se_Month.Value = 0 then
     Exit;

  Try
    Screen.Cursor := crDefault;

    for i := 0 to 20 do
    begin
      arrCnt[i] := 0;
    end;

    for i := 0 to sg_List.RowCount - 1 do
    begin
      sg_List.Rows[i].Clear;
    end;
    sg_List.RowCount := 1;

    // 일자를 가져온다.
    nDate := StrToDate(IntToStr(se_Year.Value)+'-'+IntToStr(se_Month.Value)+'-'+'01');

    // 월의 시작일자
    dt_Start := dateBeginOfMonth(nDate);

    // 요일 번호
    nStartDay := dateDayOfWeek(dt_Start);

    // 월의 마지막 일
    nLastDay := dateDaysInMonth(nDate);
    nLastDay1 := dateDaysInMonth(nDate);

    if nLastDay / 2 = 0 then
      gb_nCount := Trunc(nLastDay/2)
    else
      gb_nCount := Trunc(nLastDay/2)+1;

    nStartDay := nStartDay+1;
    nLastDay := nLastDay+nStartDay;

    Cnt := 1;
    Cnt1 := 0;
    Cnt2 := 0;
    nCnt2 := 2;
    SukCnt := -1;
    DayCnt := -1;
    With sg_List do
    begin
      for i := nStartDay to nLastDay do
      begin
        sHoli := '';
        if arr_List[i].Items.Count > 1 then
        begin
          if Copy(arr_List[i].Items[1],28,1) = '0' then
            sHoli := ''
          else if Copy(arr_List[i].Items[1],28,1) = '1' then
            sHoli := '휴일'
          else
            sHoli := '';
        end;

        for j := 1 to arr_List[i].Items.Count-1 do
        begin

          sInputId := Trim(Copy(arr_List[i].Items[j],1,5));
          sInputNm := Trim(Copy(arr_List[i].Items[j],7,16));

          if lbx_Count.Items.Count < 22 then
          begin
            if lbx_Count.Items.IndexOf(sInputNm) >= 0 then
            begin
              arrCnt[lbx_Count.Items.IndexOf(sInputNm)] := arrCnt[lbx_Count.Items.IndexOf(sInputNm)]+1;
            end
            else
            begin
              lbx_Count.Items.Add(sInputNm);
              arrCnt[lbx_Count.Items.IndexOf(sInputNm)] := arrCnt[lbx_Count.Items.IndexOf(sInputNm)]+1;
            end;
          end;

          if Copy(arr_List[i].Items[j],27,1) = '0' then
          begin
            Inc(SukCnt);
            Inc(Cnt1);
            //arr_Suk[SukCnt,0] := sInputNm;
            //arr_Suk[SukCnt,1] := sInputID;
            sInput := '숙직';
          end
          else
          begin
            Inc(DayCnt);
            Inc(Cnt2);
            //arr_Day[DayCnt,0] := sInputNm;
            //arr_Day[DayCnt,1] := sInputID;
            sInput := '일직';
          end;
        end;
        // 요일 번호
        nStartDay := dateDayOfWeek(dt_Start);

        case nStartDay of
          0 : sDay := '일';
          1 : sDay := '월';
          2 : sDay := '화';
          3 : sDay := '수';
          4 : sDay := '목';
          5 : sDay := '금';
          6 : sDay := '토';
        end;

        nCnt2 := 2;
        Cells[0,Cnt-1] := IntToStr(Cnt);
        Cells[1,Cnt-1] := sDay;

        if nStartDay = 0 then
          sHoli := '휴일';

        Cells[12,Cnt-1] := sHoli;

        for j := 1 to arr_List[i].Items.Count-1 do
        begin
          sInputId := Trim(Copy(arr_List[i].Items[j],1,5));
          sInputNm := Trim(Copy(arr_List[i].Items[j],7,16));

          Cells[nCnt2,Cnt-1] := sInputID;
          Cells[nCnt2+1,Cnt-1] := sInputNm;

          nCnt2 := nCnt2+2;
          if Copy(arr_List[i].Items[j],29,1) = '1' then
          begin
            Cells[10,Cnt-1] := sInputID;
            Cells[11,Cnt-1] := sInputNm;
          end;
        end;
        
        dt_Start := dt_Start+1;
        SukCnt := -1;
        DayCnt := -1;
        sg_List.RowCount := sg_List.RowCount + 1;
        Inc(Cnt);
        if nLastDay1 < Cnt then
          Break;
      end;

      if Cnt = 1 then
      begin
        ShowMessage('인쇄할 내용이 없습니다 !');
        Exit;
      end;

      GA9200R := TGA9200R.Create(Self);

      if lbx_Count.Items.Count < 22 then
      begin
        for i := 0 to lbx_Count.Items.Count-1 do
        begin
          MyComponent := GA9200R.FindComponent('QRLbl_'+IntToStr(i+1));
          TQRLabel(MyComponent).Caption := lbx_Count.Items[i];
          MyComponent := GA9200R.FindComponent('QRLbl_Cnt'+IntToStr(i+1));
          TQRLabel(MyComponent).Caption := IntToStr(arrCnt[i]);
        end;

        for i := lbx_Count.Items.Count+1 to 21 do
        begin
          MyComponent := GA9200R.FindComponent('QRLbl_'+IntToStr(i));
          TQRLabel(MyComponent).Caption := '';
          MyComponent := GA9200R.FindComponent('QRLbl_Cnt'+IntToStr(i));
          TQRLabel(MyComponent).Caption := '';
        end;
      end;

      GA9200R.QRLbl_SUK.Caption := IntToStr(Cnt1);
      GA9200R.QRLbl_IL.Caption := IntToStr(Cnt2);

      GADMCOS.CDSet_Sysdate.Active := True;
      GA9200R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                         + '년 ' +   GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                         + '월 ' +   GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value
                         + '일';

      if (Sender as TBitBtn).Tag = 1 then
      begin
        GA9200R.QuickRep1.Preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
      begin
        GA9200R.QuickRep1.Print;
      end;

      GA9200R.Free;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA9200S.BitBtn1Click(Sender: TObject);
var
  i : Integer;
begin
   for i := 0 to lb_List.RowCount - 1 do
   begin
     lb_List.Cells[5,i] := 'N';
   end;
end;

procedure TGA9200S.pm_DeletePopup(Sender: TObject);
begin
  if (nListBox = -1) or (nIndex = -1) then
    Exit;

  if Copy(arr_List[nListBox].Items[nIndex],29,1) = '0' then
    N3.Checked := False
  else
    N3.Checked := True;
end;

procedure TGA9200S.N3Click(Sender: TObject);
var
  sString : String;
begin
  if N3.Checked = False then
  begin
    N3.Checked := True;
    sString := Copy(arr_List[nListBox].Items[nIndex],1,28) + '1';
    arr_List[nListBox].Items[nIndex] := sString;
    CDSet2.Edit;
    CDSet2.FieldByName('ONWTCH_FLAG').AsString := '1';
  end
  else
  begin
    N3.Checked := False;
    sString := Copy(arr_List[nListBox].Items[nIndex],1,28) + '0';
    arr_List[nListBox].Items[nIndex] := sString;

    CDSet2.Edit;
    CDSet2.FieldByName('ONWTCH_FLAG').AsString := '0';
  end;
end;

procedure TGA9200S.pm_1Popup(Sender: TObject);
begin
  if lb_List.RowCount = 0 then
    Exit;

  if Trim(lb_List.Cells[6,SelectRowIndex]) = '1' then
    N1.Checked := True
  else
    N1.Checked := False;
end;

procedure TGA9200S.N1Click(Sender: TObject);
var
  sString : String;
  i : Integer;
  Chk : Boolean;
begin
  if lb_List.RowCount = 0 then
    Exit;

  for i := 0 to lb_List.RowCount - 1 do
  begin
    lb_List.Cells[6,i] := '';
  end;

  if N1.Checked = False then
  begin
      lb_List.Cells[6,i] := '1';
      N1.Checked := True;
  end
  else
  begin
      lb_List.Cells[6,i] := '';
      N1.Checked := False;
  end;
end;

procedure TGA9200S.mi_ListAllDelClick(Sender: TObject);
var
  KeyValue : Variant;
  sDate,sDay,sInputId,sInputCd : String;
  i : Integer;
begin
  if CDSet2.IsEmpty then
  begin
    ShowMessage('입력된 내용이 없습니다 !');
    Exit;
  end;

  if (nListBox = -1) or (nIndex = -1) then
    Exit;

  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    try
      // 년월일을 구한다.
      sDate := se_Year.Text;

      if Length(se_Month.Text) = 1 then
        sDate := sDate + '0' + se_Month.Text
      else
        sDate := sDate + se_Month.Text;

      // 일자를 구한다.
      sDay := Trim(arr_List[nListBox].Items[0]);
      if Length(Trim(arr_List[nListBox].Items[0])) = 1 then
        sDate := sDate + '0' + Trim(arr_List[nListBox].Items[0])
      else
        sDate := sDate + Trim(arr_List[nListBox].Items[0]);

      for i := 1 to arr_List[nListBox].Items.Count-1 do
      begin
        sInputId := Trim(Copy(arr_List[nListBox].Items[i],1,5));
        sInputCd := s_UserDept;;

        KeyValue := VarArrayOf([sDate,sInputId,sInputCd]);
        if CDSet2.Locate('ONWTCH_DTE;ID;ONWTCH_PLC',KeyValue,[loCaseInsensitive]) then
        begin
          iResult := FAllTableFieldDeleteQuery_I(CDSet2,'GADANGPT');
          if iResult = 'OK' then CDSet2.Delete;
        end
      end;

      arr_List[nListBox].Items.Clear;
      arr_List[nListBox].Items.Add(sDay);
      arr_List[nListBox].Color := clWhite;

      if iResult = 'OK' then ShowMessage('삭제되었습니다 !');
    except
    end;
  end;
end;

procedure TGA9200S.N4Click(Sender: TObject);
begin
  if SelectRowIndex < 0 then
    Exit;

  if MessageDlg('현인원을 삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  lb_List.RemoveSelectedRows;
end;


procedure TGA9200S.CDDateSet_CDSetnm_Open_Procedure(m_ID : String);
begin
//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAINSAMTPWD					|
//	Description	: 직원테이블을 조회한다.(비밀번호)			|
//	Relational Table: GAINSAMT						|
//------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    With CDSetnm  do
    begin
      memo1.Text := '';
      Sql.Clear;
      Sql.Add('  SELECT  ID,  NM, JOBTYPE_CD,   POSRK_CD,  DEPT_CD,  ');
      Sql.Add('  	    PWD, INSA_CLS, RET_DTE  FROM GAINSAMT           ');
      Sql.Add('  WHERE   1   =  1                                        ');
      if Trim(m_ID) <> '' then
      Sql.Add('    AND   (ID = ' + '''' + m_ID + ''')                    ');
      /// 우선 막아놓는다 .. 테스트하기 위함...
      //Sql.Add('    AND   (RET_DTE IS NOT NULL)                           ');
      //Sql.Add('     OR   (PWD IS NOT NULL)                               ');
      Sql.Add('  ORDER BY INSA_CLS                                       ');
      memo1.Text := Sql.Text;
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA9200S.CDDateSet_CDSet1_Open_Procedure(m_DEPT_CD : String);
begin
//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAINSAMT9200					|
//	Description	: 직원테이블을 조회한다.(의사직)			|
//	Relational Table: GAINSAMT						|
//------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
      Sql.Clear;
      memo1.Text := '';
      Sql.Add('  SELECT   ID, NM, POSRK_CD FROM GAINSAMT    ');
      Sql.Add('  WHERE  1   =   1  ');
      if Trim(m_DEPT_CD) <> '' then
      Sql.Add('  AND  DEPT_CD = ' + '''' + m_DEPT_CD + '''   ');
      Sql.Add('  AND (RET_DTE IS NULL )                     ');
      Sql.Add('  AND (JOBTYPE_CD IN (''15'',''16'',''92'',''95'',''96'')) ');
      memo1.Text := Sql.Text;
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA9200S.CDDateSet_CDSet2_Open_Procedure(m_IONWTCH_PLC,m_ONWTCH_DTE : String);
begin
//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GADANGPT9200					|
//	Description	: 당직테이블을 조회한다.(의사직)			|
//	Relational Table: GADANGPT 						|
//------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    with CDSet2 do
    begin
      memo1.Text := '';
      Sql.Clear;
      Sql.Add('   SELECT      A.*, B.NM NM   ');
(*
      Sql.Add('   SELECT      A.ONWTCH_DTE ONWTCH_DTE,   ');
      Sql.Add('             	A.ID ID,                   ');
      Sql.Add('             	B.NM NM,                   ');
      Sql.Add('             	A.ONWTCH_PLC ONWTCH_PLC,   ');
      Sql.Add('             	A.ONWTCH_CD ONWTCH_CD,     ');
      Sql.Add('             	A.HOLI_YN HOLI_YN,         ');
      Sql.Add('             	A.ONWTCH_FLAG ONWTCH_FLAG, ');
      Sql.Add('             	A.EDIT_DTE EDIT_DTE,       ');
      Sql.Add('             	A.EDIT_ID EDIT_ID          ');
*)
      Sql.Add('   FROM GADANGPT A, GAINSAMT B             ');
      Sql.Add('   WHERE  	1  =     1  ');
      if Trim(m_IONWTCH_PLC) <> '' then
      Sql.Add('     AND	A.ONWTCH_PLC = ' + '''' + m_IONWTCH_PLC + ''' ');
      if Trim(m_ONWTCH_DTE) <> '' then
      Sql.Add('     AND	SUBSTRING(A.ONWTCH_DTE,1,6) = ' + '''' + m_ONWTCH_DTE + ''' ');
      Sql.Add('     AND 	A.ID = B.ID             ');
      Sql.Add('   ORDER BY ONWTCH_DTE             ');
      memo1.Text := Sql.Text;
      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA9200S.CDSet2BeforePost(DataSet: TDataSet);
begin
  try
    Screen.Cursor := crSqlWait;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet2.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet2.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet2.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet2,'GADANGPT')
    else if CDSet2.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GADANGPT');

    memo1.Text := iResult;
    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA9200S.ed_IDKeyPress(Sender: TObject; var Key: Char);
var
  i : Integer;
  Chk : Boolean;
begin
(*
  if Length(Trim(ed_ID.Text)) = 0 then
     Exit;

  if Key <> #13 then
    Exit;

  try
    Screen.Cursor := crSqlWait;
    CDDateSet_CDSetnm_Open_Procedure(Trim(ed_ID.Text));
    if CDSetnm.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('인사정보에 등록되지 않은 사원입니다 !');

      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
      Exit;
    end;

    if Length(CDSetnm.FieldByName('RET_DTE').AsString) > 0 then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('퇴직처리된 사원입니다 !');

      dbed_ID.SelectAll;
      dbed_ID.SetFocus;
      Exit;
    end;

    Chk := False;
    for i := 0 to lb_List.Items.Count-1 do
    begin
      if trim(Copy(lb_List.Items[i],1,5)) = ed_ID.Text then
      begin
        Screen.Cursor := crDefault;
        lb_List.ItemIndex := i;
        ShowMessage('이미 입력된 사원입니다 !');
        Break;
        Chk := True;
      end;
    end;

    if not Chk then
    begin
      lb_List.Items.Add(Format('%-8s',[CDSetnm.FieldByName('ID').AsString])+
                                 Format('%-12s',[CDSetnm.FieldByName('NM').AsString])+
                                 Format('%-95s',[CDSetnm.FieldByName('Lu_POSRK_CD').AsString]));
      lb_List.ItemIndex := lb_List.Items.Count - 1;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
*)  
end;

procedure TGA9200S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;



procedure TGA9200S.StringGrideSetting;
var
  nCol,nRow : Integer;
  sString : String;
begin
  lb_List.Clear;

  lb_List.ColCount := 7;
  lb_List.RowCount := 2;
  with  lb_List do
  begin
(*
    For nRow := 0 to RowCount - 1 do
    begin
      For nCol := 0 to ColCount - 1 do
      begin
        Cells[nCol,nRow] := '';
      end;
      AutoSizeGridColumnSync(AdvStringGrid1,nRow);
    end;
*)    
    Cells[1,0] := '';
    Cells[2,0] := '사 번';
    Cells[3,0] := '성 명';
    Cells[4,0] := '직 급';
  end;
  try
    pl_Wait.Visible := True;
    sysDelay(1);

    gb_sPart := s_UserDept;
    s_UserDept :=   cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1];

    CDDateSet_CDSet1_Open_Procedure(s_UserDept);

    With CDSet1 do
    begin
      nRow := 0;
      While not eof do
      begin
         with lb_List do
         begin
              //lb_List.Cells[0,II + 1] := IntToStr(II + 1);
              lb_List.Cells[2,nRow + 1] := FieldByName('ID').AsString;
              lb_List.Cells[3,nRow + 1] := FieldByName('NM').AsString;
              lb_List.Cells[4,nRow + 1] := FieldByName('Lu_POSRK_CD').AsString;
              lb_List.Cells[5,nRow + 1] := 'N';
              lb_List.Cells[6,nRow + 1] := '';
              AddCheckBox(1,nRow + 1,True,True);
         end;
        INC(nRow);
        lb_List.RowCount := nRow + 1;
        Next;
      end;
    end;
    For nRow := 0 to lb_List.ColCount - 1 do
    begin
      AutoSizeGridColumnSync(lb_List,nRow);
    end;
    lb_List.ColWidths[5] := 0;
    lb_List.ColWidths[6] := 0;
  finally
    pl_Wait.Visible := False;
  end;

end;



procedure TGA9200S.cb_deptcdKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    bbt_findClick(NIL);
  end;
end;


Function TGA9200S.StringGridCheckingCount : Integer;
var
  nRow,nResult : Integer;
begin
  nResult := 0;
  For nRow := 1 to  lb_List.RowCount - 1 do
  begin
    if lb_List.Cells[5,nRow] = 'Y' then
      INC(nResult);
  end;
  Result := nResult;
end;

procedure TGA9200S.lb_ListCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then
     begin
        if State = True Then
           lb_List.Cells[5,ARow] := 'Y'
        else
           lb_List.Cells[5,ARow] := 'N';
     end;
end;

procedure TGA9200S.lb_ListCanEditCell(Sender: TObject; ARow, ACol: Integer;
  var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and (ACol = 1) Then
        CanEdit := True;
end;

procedure TGA9200S.lb_ListClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  SelectRowIndex := 0;
  if (ARow > 0) or (ACol > 0) then
    SelectRowIndex := ARow;
end;

procedure TGA9200S.lb_ListDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
 sInput : String;
begin
(*
  with lb_List,Canvas do
  begin
    sInput := Trim(lb_List.Cells[6,ARow]);

    if sInput = '1' then
      Font.Color := clGreen
    else
      Font.Color := clBlack;

    FillRect(Rect);
    InflateRect(Rect,0,0);
    FillRect(Rect);
    TextRect(Rect,Rect.Left, Rect.Top,lb_List.SelectedText);
  end;
*)
end;

procedure TGA9200S.cb_deptcdChange(Sender: TObject);
begin
      bbt_findClick(NIL);
end;

end.
