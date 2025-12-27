unit GA3010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Mask, Buttons, Db, OleCtrls, ADODB;


type
  TGA3010S = class(TForm)
    GroupBox1: TGroupBox;
    Label85: TLabel;
    dbed_ID: TDBEdit;
    Label81: TLabel;
    dbed_NM: TDBEdit;
    Label17: TLabel;
    DBLCBox010: TDBLookupComboBox;
    Label19: TLabel;
    cbx_YN: TCheckBox;
    Label10: TLabel;
    Label11: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Label2: TLabel;
    Label12: TLabel;
    dbed_PYSTEP: TDBEdit;
    Label1: TLabel;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox0507: TDBLookupComboBox;
    dblcbx_JOB_CD: TDBLookupComboBox;
    cbb_Dept: TComboBox;
    cbb_Dept2: TComboBox;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    DBLCBox008: TDBLookupComboBox;
    dblcbx_DEPT_CD: TDBLookupComboBox;
    dblcbx_COST_UNT_CD: TDBLookupComboBox;
    Label3: TLabel;
    DTP_from: TDateTimePicker;
    DTP_to: TDateTimePicker;
    cbb_008: TComboBox;
    ADOQueryExecsql: TADOQuery;
    Memo1: TMemo;
    ed_CTNT: TDBEdit;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_YNClick(Sender: TObject);
    procedure dblcbx_DEPT_CDEnter(Sender: TObject);
    procedure dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_COST_UNT_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure DBLCBox005Click(Sender: TObject);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_JOB_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_saveClick(Sender: TObject);
    procedure DBLCBox008KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox010CloseUp(Sender: TObject);
    procedure DTP_fromExit(Sender: TObject);
    procedure cbb_008Exit(Sender: TObject);
    procedure cbb_008KeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox008Enter(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBLCBox0507Exit(Sender: TObject);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    st_008Cd  : TStringList;
    Remove_Field : TField; {콤보박스의 내용을 지우기 위한 필드}
    sState,sA_ID,sA_DTE,sA_CLS_CD,sA_JOBTYPE_CD,sA_POSRK_CD,sA_DUTY_CD :String;
    sA_PYSTEP,sA_BLN_CD,sA_WKAT_CD,sA_CTNT,sA_EDTE,sA_JOB_CD,sA_EDIT_ID :String;
    sA_SEQ : integer;
    sJOBTYPE_CD,sPOSRK_CD,sPYSTEP,sDUTY_CD1,sPOS_DTE1,sPOS_EDTE1: String;
    sDUTY_CD2,sPOS_DTE2,sPOS_EDTE2,sDUTY_CD3,sPOS_DTE3,sPOS_EDTE3: String;
    sDUTY_CD4,sPOS_DTE4,sPOS_EDTE4,sDUTY_CD5,sPOS_DTE5,sPOS_EDTE5: String;
    sJOB_CD,sBRANCH_CD,sCOST_UNT_CD,sENTR_CLS_CD,sPYSTEP_DTE: String;
    sDEPT_CD,sEDIT_ID,sID: String;
    Function PGAAPOINTData_Update_Procedure : String;
    Function PGAAPOINTData_Insert_Procedure : String;
    Function FMaxSeqResurn(sId : String) : Integer;
  public
    { Public declarations }
  end;

var
  GA3010S: TGA3010S;

  sDUTY_CD1 : string ;
  sDUTY_CD2 : string ;
  sDUTY_CD3 : string ;
  sDUTY_CD4 : string ;
  sDUTY_CD5 : string ;

  sDUTY_CDCurr : string ;

  sCheck : string ;

implementation

uses GA1000T, GADMCOT, mUtils;

{$R *.DFM}

procedure TGA3010S.bbt_closeClick(Sender: TObject);
begin
   // 개인번호가 4자리 이상이고 변경 되었을 때 다시 조회한다.
   if ( Length(Trim(GA1000S.dbed_ID.Text)) > 3 ) and
      ( sCheck = 'Check' )                       then
   begin
   (*
      //GA1000S.bbt_findClick(Sender);
      //다시조회한다
      Screen.Cursor := crHourGlass ;//모래시계시작
      //파라미터의 대입
      //GA1000S.EPnm.SelectRPC.Params.ParamByName('iID').Value := dbed_ID.Text;
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GA1000S.CDSetnm.Active:= False;
      //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
      GA1000S.CDSetnm.Active:= True;

      //GA1000S.EP11.SelectRPC.Params.ParamByName('iID').Value := dbed_ID.Text;
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GA1000S.CDSet11.Active:= False;
      //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
      GA1000S.CDSet11.Active:= True;
      Screen.Cursor := crDefault ;//모래시계끝
*)      
   end
   else
   begin
      //GA1000S.CDSet11.UndoLastChange(True) ;
   end;

   ModalResult := mrOk;
end;

procedure TGA3010S.FormShow(Sender: TObject);
var
   i : integer ;
begin
   //날짜초기화
   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;
   DTP_from.Date :=  StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   DTP_to.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   if GADMCOS.CDSet005.Active = False then GADMCOS.CDSet005.Active := True; 

   if (GA1000S.sFlag = 'insert') then      //입력할때
   begin
          GA3010S.Caption := 'GA3010S_발령';
          GA1000S.CDSet11.Append;
          GA1000S.CDSet11.FieldByName('ID').AsString := Trim(dbed_ID.Text);
          GA1000S.CDSet11.FieldByName('SEQ').AsInteger := FMaxSeqResurn(Trim(dbed_ID.Text));
          GA1000S.CDSet11.FieldByName('DTE').AsString := DateToStr2(DTP_from.Date);
          GA1000S.CDSet11.FieldByName('EDTE').AsString := DateToStr2(DTP_To.Date);
          DBLCBox010.SetFocus;
   end
   else if (GA1000S.sFlag = 'update') then //수정할때
   begin
      GA3010S.Caption := 'GA3010S_발령사항수정';
      ed_CTNT.Text := GA1000S.CDSet11.FieldByName('CTNT').AsString;
      DTP_from.Date := StrToDate2(GA1000S.CDSet11.FieldByName('DTE').AsString);
      DTP_To.Date   := StrToDate2(GA1000S.CDSet11.FieldByName('EDTE').AsString);
      DBLCBox010.Enabled := False;
      DBLCBox010.Color :=  clSilver;
      DTP_from.Enabled := False;
      DTP_from.Color :=  clSilver;
      GA1000S.CDSet11.Edit;
   end;

   //발령사항에서 직책을 저장한다.
   sDUTY_CDCurr :=  GA1000S.CDSet11.FieldByName('DUTY_CD').AsString;

   sCheck := '';

   if (DBLCBox010.Enabled = True ) then
      DBLCBox010.SetFocus ;

   Screen.Cursor := crsqlwait;

   st_DeptCd := TStringList.Create;
   st_008Cd := TStringList.Create;

   //소속부서콤보, 근무지콤보에 ADD 아이템한다.
   GADMCOS.CDSet_dept.Active := True;
   GADMCOS.CDSet_dept.First;
   With GADMCOS.CDSet_dept do
   begin
      While Not Eof do
      begin
         cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
         cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

   //직책콤보에 ADD 아이템한다.
   GADMCOS.CDSet008.Active := True;
   GADMCOS.CDSet008.First;
   With GADMCOS.CDSet008 do
   begin
      While Not Eof do
      begin
         if (GADMCOS.CDSet008.FieldByName('YN').AsString = 'Y') then
         begin
               cbb_008.Items.Add(FieldByName('CODNAME').AsString);
               st_008Cd.Add(FieldByName('CCD').AsString);
         end;
         Next;
      end;
   end;

   Screen.Cursor := crdefault;

   //발령직급을 직종에 따라 Filter
   if (GA1000S.CDSet11.RecordCount > 0) then
   begin
      DBLCBox005Click(Sender);
      if  (GA1000S.sFlag = 'update' ) then
         begin
            //발령일자 세팅
            DTP_from.Date := StrToDate2(GA1000S.CDSet11.FieldByName('DTE').AsString) ;
            DTP_to.Date := Date ;
            //발령종료일자 세팅
            if (GA1000S.CDSet11.FieldByName('EDTE').AsString <> '' ) then
            begin
               DTP_to.Date := StrToDate2(GA1000S.CDSet11.FieldByName('EDTE').AsString) ;
               cbx_YN.State := cbchecked ;
            end
            else
               cbx_YN.State := cbUnchecked ;
         end;
   end;

   //체크상태에 따라 종료일자  Enable
   if cbx_YN.State = cbchecked then
      DTP_to.Enabled := True
   else
      DTP_to.Enabled := False ;

end;

procedure TGA3010S.cbx_YNClick(Sender: TObject);
begin
//체크박스의 상테에 따라 종료일자를  Enabled 시킨다.
   if (cbx_YN.State = cbUnchecked) then
      DTP_to.Enabled := False
   else
      DTP_to.Enabled := True ;
end;

procedure TGA3010S.dblcbx_DEPT_CDEnter(Sender: TObject);
begin
   Remove_Field := (Sender as TDBLookupCombobox).Field;

   if ((Sender as TDBLookupCombobox).ReadOnly = False) and
     ((Sender as TDBLookupCombobox).Name = 'dblcbx_DEPT_CD') then
   begin
      if (dblcbx_DEPT_CD.KeyValue <> '') then
      //if (Length(dblcbx_DEPT_CD.KeyValue) > 0) or (dblcbx_DEPT_CD.KeyValue <> 'null') then
      begin
         cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblcbx_DEPT_CD.KeyValue);
      end
      else
         cbb_Dept.ItemIndex := -1;
         cbb_Dept.Visible := True;
         (Sender as TDBLookupCombobox).Visible := False;
         cbb_Dept.SetFocus;
      end
   else if ((Sender as TDBLookupCombobox).ReadOnly = False) and
     ((Sender as TDBLookupCombobox).Name = 'dblcbx_COST_UNT_CD') then
   begin
      if (dblcbx_COST_UNT_CD.KeyValue <> '') then
      //if (Length(dblcbx_DEPT.KeyValue) > 0) or (dblcbx_DEPT.KeyValue <> 'null') then
      begin
         cbb_Dept2.ItemIndex := st_DeptCd.IndexOf(dblcbx_COST_UNT_CD.KeyValue);
      end
      else
         cbb_Dept2.ItemIndex := -1;
         cbb_Dept2.Visible := True;
         (Sender as TDBLookupCombobox).Visible := False;
         cbb_Dept2.SetFocus;
   end;
end;

procedure TGA3010S.dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
  begin
    GA1000S.CDSet11.Edit;
     Remove_Field.Value := '';
  end;
end;

procedure TGA3010S.dblcbx_COST_UNT_CDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = vk_delete then
  begin
    GA1000S.CDSet11.Edit;
    Remove_Field.Value := '';
  end;
end;

procedure TGA3010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA3010S.FormCreate(Sender: TObject);
begin
   Top := 240;
   Left := 50;
end;

procedure TGA3010S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue : String;
begin
   if (DBLCBox005.KeyValue <> '') then
   begin
          //클라이언트 데이터셋을 초기화하기 위해 닫는다.
          GADMCOS.CDSet0507.Active := False;
          //직종콤보에서 직종코드를 얻어온다.
          sKeyValue := DBLCBox005.KeyValue;
          //직종에 대한직급만 선택한다.
          GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = ''' + sKeyValue + '''';   // 직급
          GADMCOS.CDSet0507.Filtered := True;
          GADMCOS.CDSet0507.Active := True;
          GA1000S.CDSet11.Edit;
          if (DBLCBox005.KeyValue >= 0) then
          begin
               GA1000S.CDSet11.FieldByName('JOBTYPE_CD').AsString := DBLCBox005.KeyValue;
          end
          else
               GA1000S.CDSet11.FieldByName('JOBTYPE_CD').AsString := '';
   end;
end;

procedure TGA3010S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005.KeyValue := '';
end;

procedure TGA3010S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox0507.KeyValue := '';
end;

procedure TGA3010S.dblcbx_JOB_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   dblcbx_JOB_CD.KeyValue := '';
end;

procedure TGA3010S.cbb_DeptExit(Sender: TObject);
begin
   GA1000S.CDSet11.Edit;
   if (cbb_Dept.ItemIndex >= 0) then
   begin
      GA1000S.CDSet11.FieldByName('BLN_CD').AsString := st_DeptCD[cbb_Dept.ItemIndex];
   end
   else
      GA1000S.CDSet11.FieldByName('BLN_CD').AsString := '';

   cbb_Dept.Visible := False;
   dblcbx_DEPT_CD.Visible := True;

   GADMCOS.CDSet_dept.Locate('CCD',st_DeptCd[cbb_Dept.ItemIndex],[loCaseInsensitive]);

   if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
     ShowMessage('현재 사용하지 않는 부서입니다! 확인하십시요');
end;

procedure TGA3010S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
var
   S : array[0..255] of Char;
   sText : String;
begin
   if Key = #13 then
   begin
      if Length(Trim(cbb_Dept.Text)) = 0 then
         Exit;
      if cbb_Dept.DroppedDown then
         cbb_Dept.DroppedDown := False
      else
      begin
         sText := cbb_Dept.Text;
         StrPCopy(S, sText);
         // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
         // index를 리턴한다
         cbb_Dept.DroppedDown := True;
         //SendMessage(cbb_Dept.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
         //cbb_Dept.ItemIndex := cbb_Dept.Perform(LB_SELECTSTRING, 0, LongInt(@S));
         Key := #0;
      end;
   end;
end;

procedure TGA3010S.cbb_Dept2Exit(Sender: TObject);
begin
   GA1000S.CDSet11.Edit;
   if (cbb_Dept2.ItemIndex >= 0) then
   begin
      GA1000S.CDSet11.FieldByName('WKAT_CD').AsString := st_DeptCD[cbb_Dept2.ItemIndex];
   end
   else
      GA1000S.CDSet11.FieldByName('WKAT_CD').AsString := '';

   cbb_Dept2.Visible := False;
   dblcbx_COST_UNT_CD.Visible := True;

   GADMCOS.CDSet_dept.Locate('CCD',st_DeptCd[cbb_Dept2.ItemIndex],[loCaseInsensitive]);

   if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
     ShowMessage('현재 사용하지 않는 부서입니다! 확인하십시요');

end;

procedure TGA3010S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
var
   S : array[0..255] of Char;
   sText : String;
begin
   if Key = #13 then
   begin
      if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;
      if cbb_Dept2.DroppedDown then
         cbb_Dept2.DroppedDown := False
      else
      begin
         sText := cbb_Dept2.Text;
         StrPCopy(S, sText);
         // LB_SELECTSTRING message는 S(Edit1.Text)에 가장 근접한 list item의
         // index를 리턴한다
         cbb_Dept2.DroppedDown := True;
         //SendMessage(cbb_Dept2.Handle, CB_SHOWDROPDOWN, Integer(True), 0);
         //cbb_Dept2.ItemIndex := cbb_Dept2.Perform(LB_SELECTSTRING, 0, LongInt(@S));
         Key := #0;
      end;
   end;
end;

procedure TGA3010S.bbt_saveClick(Sender: TObject);
var
   rc : longint;
   oerrmsg : String;
   iid : string ;
   rv     : Integer;
   sDUTY_CD6: String;
   sPOS_DTE6: String;
   sPOS_EDTE6: String;
   i,j,k : integer;
   chk_up : string;
   tmp_Date : TDate;
   sMax_Date : String;
   Chk : Boolean;
   label NoPYSTEM;
begin
   if (DBLCBox010.KeyValue = '' ) then
   begin
      ShowMessage('발령구분을 입력하세요');
      Exit;
   end;

   sMax_Date := GA1000S.max_Date;
   try
     if not ((DBLCBox010.KeyValue = 37) or (DBLCBox010.KeyValue = 38) or
        (DBLCBox010.KeyValue = 81) or (DBLCBox010.KeyValue = 82) or
        (DBLCBox010.KeyValue = 83) or (DBLCBox010.KeyValue = 84) or
        (DBLCBox010.KeyValue = 85) or (DBLCBox010.KeyValue = 86) or
        (DBLCBox010.KeyValue = 87) or (DBLCBox010.KeyValue = 88) or
        (DBLCBox010.KeyValue = 89) or (DBLCBox010.KeyValue = 34)) then
      begin
        sMax_Date := '';
      end;

     if Length(sMax_Date) > 0 then
       tmp_Date := StrToDate2(sMax_Date)
     else
      begin
        sMax_Date := '';
        goto NoPYSTEM;
      end;

     Case DBLCBox010.KeyValue of
       37 : begin
              tmp_Date := IncMonth(tmp_Date,18); //19
            end;
       38 : begin
              tmp_Date := IncMonth(tmp_Date,18); //19
            end;
       81 : begin
              tmp_Date := IncMonth(tmp_Date,25);
            end;
       82 : begin
              tmp_Date := IncMonth(tmp_Date,25);
            end;
       83 : begin
              tmp_Date := IncMonth(tmp_Date,25);
            end;
       84 : begin
              tmp_Date := IncMonth(tmp_Date,31);
            end;
       85 : begin
              tmp_Date := IncMonth(tmp_Date,31);
            end;
       86 : begin
              tmp_Date := IncMonth(tmp_Date,31);
            end;
       87 : begin
              tmp_Date := IncMonth(tmp_Date,31);
            end;
       88 : begin
              tmp_Date := IncMonth(tmp_Date,31);
            end;
       89 : begin
              tmp_Date := IncMonth(tmp_Date,31);
            end;
       34 : begin
              tmp_Date := IncMonth(tmp_Date,16);
            end;
     end;

     sMax_Date := FormatDateTime('yyyymm',tmp_Date);

NoPYSTEM:

   finally
     GA1000S.CDSet11.EnableControls;
   end;

//발령사힝을 assign
   sA_ID :=  GA1000S.CDSetnm.FieldByName('ID').Value;
   //발령일자를 받아온다.
   sA_DTE := DateToStr2(DTP_from.Date);
   //발령구분을 받아온다.
   if (DBLCBox010.KeyValue = '') then
      sA_CLS_CD := ''
   else
      sA_CLS_CD := DBLCBox010.KeyValue;
   //발령직종을 받아온다.
   if (DBLCBox005.KeyValue = '') then
      sA_JOBTYPE_CD := ''
   else
      sA_JOBTYPE_CD := DBLCBox005.KeyValue;
   //발령직급을 받아온다.
   if (DBLCBox0507.KeyValue = '') then
      sA_POSRK_CD := ''
   else
      sA_POSRK_CD := DBLCBox0507.KeyValue;
   //발령직책을 받아온다.
   if (DBLCBox008.KeyValue = '') then
      sA_DUTY_CD := ''
   else
      sA_DUTY_CD := DBLCBox008.KeyValue;
   //발령호봉을 받아온다.
   sA_PYSTEP := dbed_PYSTEP.Text;
   //발령소속을 받아온다.
   if (dblcbx_DEPT_CD.KeyValue = '') then
      sA_BLN_CD := ''
   else
      sA_BLN_CD := dblcbx_DEPT_CD.KeyValue;
   //발령근무지를 받아온다.
   if (dblcbx_COST_UNT_CD.KeyValue = '') then
      sA_WKAT_CD := ''
   else
      sA_WKAT_CD := dblcbx_COST_UNT_CD.KeyValue;
   //발령내역을 받아온다.
   sA_CTNT := ed_CTNT.Text;
   //발령종료일자를 받아온다.
   if (cbx_YN.State = cbchecked) then
      sA_EDTE := DateToStr2(DTP_to.Date)
   else
      sA_EDTE := '';
   //발령직무를 받아온다.
   if (dblcbx_JOB_CD.KeyValue = '') then
      sA_JOB_CD := ''
   else
      sA_JOB_CD := dblcbx_JOB_CD.KeyValue;

   //수정자@
   sA_EDIT_ID := sUserID;

//직원마스터 갱신
////직원테이블을 갱신한다.
   //발령구분
   sENTR_CLS_CD :=  DBLCBox010.KeyValue;
   //개인번호
   sID :=  GA1000S.CDSetnm.FieldByName('ID').Value;
   //직종
   if (DBLCBox005.KeyValue = '') then
      sJOBTYPE_CD := ''
   else
      sJOBTYPE_CD :=  DBLCBox005.KeyValue;
   //직급
   if (DBLCBox0507.KeyValue = '') then
      sPOSRK_CD := ''
   else
      sPOSRK_CD :=  DBLCBox0507.KeyValue;
   //호봉
   sPYSTEP :=  dbed_PYSTEP.Text;
   //직무
   if (dblcbx_JOB_CD.KeyValue = '') then
      sJOB_CD := ''
   else
      sJOB_CD :=  dblcbx_JOB_CD.KeyValue;
   //소속부서
   if (dblcbx_DEPT_CD.KeyValue = '') then
      sDEPT_CD := ''
   else
      sDEPT_CD :=  dblcbx_DEPT_CD.KeyValue;
   //근무지
   if (dblcbx_COST_UNT_CD.KeyValue = '') then
      sCOST_UNT_CD := ''
   else
      sCOST_UNT_CD :=  dblcbx_COST_UNT_CD.KeyValue;

   Chk := False;
   ////호봉승급기준월
   if (length(sMax_Date)<> 0) and (sMax_Date <> GA1000S.CDSetnm.FieldByName('PYSTEP_DTE').Value) then
   begin
     Case MessageDlg('호봉승급기준월을 '+Copy(sMax_Date,1,4)+'-'+Copy(sMax_Date,5,2)+
       '으로 변경하시겠습니까 ?',mtConfirmation,[mbYes,mbNo,mbCancel],0) of
       mrYes :
             begin
               Chk := True;
               sPYSTEP_DTE := sMax_Date;
             end;
       mrNo : sPYSTEP_DTE := GA1000S.CDSetnm.FieldByName('PYSTEP_DTE').Value ;
       mrCancel : Exit;
     end;
   end
   else
     sPYSTEP_DTE := Trim(GA1000S.CDSetnm.FieldByName('PYSTEP_DTE').AsString) ;

   //부문소속
   sBRANCH_CD :=  Trim(GA1000S.CDSetnm.FieldByName('BRANCH_CD').AsString);
   //직책
   sDUTY_CD1  :=  Trim(GA1000S.CDSetnm.FieldByName('DUTY_CD1').AsString);
   sPOS_DTE1  :=  Trim(GA1000S.CDSetnm.FieldByName('POS_DTE1').AsString);
   sPOS_EDTE1 :=  Trim(GA1000S.CDSetnm.FieldByName('POS_EDTE1').AsString);
   sDUTY_CD2  :=  Trim(GA1000S.CDSetnm.FieldByName('DUTY_CD2').AsString);
   sPOS_DTE2  :=  Trim(GA1000S.CDSetnm.FieldByName('POS_DTE2').AsString);
   sPOS_EDTE2 :=  Trim(GA1000S.CDSetnm.FieldByName('POS_EDTE2').AsString);
   sDUTY_CD3  :=  Trim(GA1000S.CDSetnm.FieldByName('DUTY_CD3').AsString);
   sPOS_DTE3  :=  Trim(GA1000S.CDSetnm.FieldByName('POS_DTE3').AsString);
   sPOS_EDTE3 :=  Trim(GA1000S.CDSetnm.FieldByName('POS_EDTE3').AsString);
   sDUTY_CD4  :=  Trim(GA1000S.CDSetnm.FieldByName('DUTY_CD4').AsString);
   sPOS_DTE4  :=  Trim(GA1000S.CDSetnm.FieldByName('POS_DTE4').AsString);
   sPOS_EDTE4 :=  Trim(GA1000S.CDSetnm.FieldByName('POS_EDTE4').AsString);
   sDUTY_CD5  :=  Trim(GA1000S.CDSetnm.FieldByName('DUTY_CD5').AsString);
   sPOS_DTE5  :=  Trim(GA1000S.CDSetnm.FieldByName('POS_DTE5').AsString);
   sPOS_EDTE5 :=  Trim(GA1000S.CDSetnm.FieldByName('POS_EDTE5').AsString);

   if (DBLCBox008.KeyValue = '') then
      sDUTY_CD6 := ''
   else
      sDUTY_CD6  :=  DBLCBox008.KeyValue;

   sA_DUTY_CD :=  sDUTY_CD6;

   sPOS_DTE6  :=  DateToStr2(DTP_from.Date);
   if (cbx_YN.State = cbchecked) then
      sPOS_EDTE6 := DateToStr2(DTP_to.Date)
   else   sPOS_EDTE6 := '';

   //수정자@
   sEDIT_ID := sUserID ;

   Try
        Screen.Cursor := crHourGlass ;//모래시계시작

        //발령사항수정일때
        if (GA1000S.sFlag = 'update') then //수정할때
        begin
           //발령시퀀스를 받아온다.
           sState := 'update';  //발령사항에 갱신한다.
        end;

        //발령사항입력일때
        if (GA1000S.sFlag = 'insert') then //입력할때
        begin
           sState := 'insert';  //발령사항에 입력한다.
        end;
        GA1000S.CDSet11.FieldByName('ID').AsString := Trim(sA_ID);
        GA1000S.CDSet11.Post;
{
        /// GAAPOINT 테이블 Insert,Update
        if sState = 'insert' then
           oerrmsg := PGAAPOINTData_Insert_Procedure
        else if sState = 'update' then
           oerrmsg := PGAAPOINTData_Insert_Procedure;

        //// GAINSAMT 테이블 Update는 미루자(.. 서버 소스에 주석처리 되어있음,,아닌데..바꿔야하는데..);
}
   finally
        Screen.Cursor := crDefault ;//모래시계끝
        oerrmsg := 'Faile';
   end;


   if oerrmsg = 'Faile' then
     ShowMessage( '오류가 발생되어 작업이 취소되었습니다 ! ')
   else
   begin
     showmessage( '발령이 완료되었습니다.');

     if Length(sMax_Date) > 0 then
     begin
       GA1000S.CDSetnm.Edit;
       GA1000S.CDSetnm.FieldByName('PYSTEP_DTE').AsString := sPYSTEP_DTE;
       GA1000S.CDSetnm.Post;
     end;
   end;
   //발령을 실행한 경우 다시조회 하기 위해
   sCheck := 'Check';

   //발령이 완료 되었으면 화면을 닫는다.
   //bbt_closeClick(Sender);

end;


Function TGA3010S.FMaxSeqResurn(sId : String) : Integer;
begin
     with ADOQueryExecsql do
     begin
          Sql.Clear;
          Sql.Add(' SELECT MAX(SEQ) FROM GAAPOINT ');
          Sql.Add(' WHERE ID = :ID ');
          Parameters.ParamByName('ID').Value           := sId;
          Open;
          if RecordCount > 0 then
             Result := fields[0].AsInteger + 1
          else
             Result := 1;
     end;
end;

Function TGA3010S.PGAAPOINTData_Update_Procedure : String;
var  iResult : String;
begin
     iResult := 'OK';
     with ADOQueryExecsql do
     begin
          Try
               memo1.Text := '';
               Sql.Clear;
               Sql.Add(' UPDATE GAAPOINT                        ');
               Sql.Add(' SET                                    ');
               Sql.Add(' 	DTE	      = RTRIM(:DTE),         ');
               Sql.Add(' 	CLS_CD	 = RTRIM(:CLS_CD),      ');
               Sql.Add(' 	JOBTYPE_CD = RTRIM(:JOBTYPE_CD),  ');
               Sql.Add(' 	POSRK_CD	 = RTRIM(:POSRK_CD),    ');
               Sql.Add(' 	DUTY_CD	 = RTRIM(:DUTY_CD),     ');
               Sql.Add(' 	PYSTEP	 = RTRIM(:PYSTEP),      ');
               Sql.Add(' 	BLN_CD	 = RTRIM(:BLN_CD),      ');
               Sql.Add(' 	WKAT_CD	 = RTRIM(:WKAT_CD),     ');
               Sql.Add(' 	CTNT	      = RTRIM(:CTNT),        ');
               Sql.Add(' 	EDTE	=     = RTRIM(:EDTE),        ');
               Sql.Add(' 	JOB_CD	 = RTRIM(:JOB_CD),      ');
               Sql.Add(' 	EDIT_DTE	 = CONVERT(CHAR(8),GETDATE(),112), ');
               Sql.Add(' 	EDIT_ID	 = RTRIM(:EDIT_ID)      ');
               Sql.Add(' WHERE  ID	  = RTRIM(:ID)               ');
               Sql.Add('   AND  SEQ  = RTRIM(:SEQ)              ');
               Parameters.ParamByName('ID').Value           := sA_ID;
               Parameters.ParamByName('SEQ').Value          := sA_SEQ;
               Parameters.ParamByName('DTE').Value          := sA_DTE;
               Parameters.ParamByName('CLS_CD').Value       := sA_CLS_CD;
               Parameters.ParamByName('JOBTYPE_CD').Value   := sA_JOBTYPE_CD;
               Parameters.ParamByName('POSRK_CD').Value     := sA_POSRK_CD;
               Parameters.ParamByName('DUTY_CD').Value      := sA_DUTY_CD;
               Parameters.ParamByName('PYSTEP').Value       := sA_PYSTEP;
               Parameters.ParamByName('BLN_CD').Value       := sA_BLN_CD;
               Parameters.ParamByName('WKAT_CD').Value      := sA_WKAT_CD;
               Parameters.ParamByName('CTNT').Value         := sA_CTNT;
               Parameters.ParamByName('EDTE').Value         := sA_EDTE;
               Parameters.ParamByName('JOB_CD').Value       := sA_JOB_CD;
               Parameters.ParamByName('EDIT_ID').Value      := sA_EDIT_ID;
               memo1.Text := Sql.Text;
               ExecSql;
          Except
           on E: Exception  do begin
                    Result := 'Faile';
                    Close; 
           end;
          end;
     end;
end;


Function TGA3010S.PGAAPOINTData_Insert_Procedure : String;
var  iResult : String;
begin
     iResult := 'OK';
     with ADOQueryExecsql do
     begin
          Try
               memo1.Text := '';
               Sql.Clear;
               Sql.Add(' INSERT INTO GAAPOINT                       ');
               Sql.Add('  ( ID, DTE, CLS_CD, JOBTYPE_CD, POSRK_CD,  ');
	   		Sql.Add('    DUTY_CD, PYSTEP, BLN_CD, WKAT_CD, CTNT, ');
	   		Sql.Add('    EDTE, JOB_CD, EDIT_DTE, EDIT_ID, SEQ )  ');
               Sql.Add('  VALUES ( RTRIM(:ID),RTRIM(:DTE), RTRIM(:CLS_CD), RTRIM(:JOBTYPE_CD),        ');
               Sql.Add(' 	     RTRIM(:POSRK_CD), RTRIM(:DUTY_CD), RTRIM(:PYSTEP), RTRIM(:BLN_CD), ');
               Sql.Add(' 	     RTRIM(:WKAT_CD), RTRIM(:CTNT), RTRIM(:EDTE), RTRIM(:JOB_CD),       ');
               Sql.Add(' 	     CONVERT(CHAR(8),GETDATE(),112), RTRIM(:EDIT_ID),RTRIM(:SEQ) )      ');
               Parameters.ParamByName('ID').Value           := sA_ID;
               Parameters.ParamByName('SEQ').Value          := sA_SEQ;
               Parameters.ParamByName('DTE').Value          := sA_DTE;
               Parameters.ParamByName('CLS_CD').Value       := sA_CLS_CD;
               Parameters.ParamByName('JOBTYPE_CD').Value   := sA_JOBTYPE_CD;
               Parameters.ParamByName('POSRK_CD').Value     := sA_POSRK_CD;
               Parameters.ParamByName('DUTY_CD').Value      := sA_DUTY_CD;
               Parameters.ParamByName('PYSTEP').Value       := sA_PYSTEP;
               Parameters.ParamByName('BLN_CD').Value       := sA_BLN_CD;
               Parameters.ParamByName('WKAT_CD').Value      := sA_WKAT_CD;
               Parameters.ParamByName('CTNT').Value         := sA_CTNT;
               Parameters.ParamByName('EDTE').Value         := sA_EDTE;
               Parameters.ParamByName('JOB_CD').Value       := sA_JOB_CD;
               Parameters.ParamByName('EDIT_ID').Value      := sA_EDIT_ID;
               memo1.Text := Sql.Text;
               ExecSql;
          Except
           on E: Exception  do begin
                    Result := 'Faile';
                    Close; 
           end;
          end;
     end;
end;

procedure TGA3010S.DBLCBox008KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox008.KeyValue := '';
end;

procedure TGA3010S.DBLCBox010CloseUp(Sender: TObject);
begin
  Case DBLCBox010.KeyValue of
    37 : begin
           DTP_to.Date := DTP_from.Date;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    38 : begin
           DTP_to.Date := DTP_from.Date;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    81 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,1)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    82 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,2)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    83 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,3)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    84 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,4)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    85 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,5)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    86 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,6)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    87 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,1)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    88 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,2)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    89 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,3)-1;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
    34 : begin
           DTP_to.Date := DTP_from.Date;
           if not cbx_YN.Checked then
             cbx_YN.Checked := True;
         end;
  end;
end;

procedure TGA3010S.DTP_fromExit(Sender: TObject);
begin
  Case DBLCBox010.KeyValue of
    37 : begin
           DTP_to.Date := DTP_from.Date;
         end;
    38 : begin
           DTP_to.Date := DTP_from.Date;
         end;
    81 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,1)-1;
         end;
    82 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,2)-1;
         end;
    83 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,3)-1;
         end;
    84 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,4)-1;
         end;
    85 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,5)-1;
         end;
    86 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,6)-1;
         end;
    87 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,1)-1;
         end;
    88 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,2)-1;
         end;
    89 : begin
           DTP_to.Date := IncMonth(DTP_from.Date,3)-1;
         end;
    34 : begin
           DTP_to.Date := DTP_from.Date;
         end;
  end;

end;

procedure TGA3010S.cbb_008Exit(Sender: TObject);
begin
  if cbb_008.ItemIndex >= 0 then
  begin
    DBLCBox008.KeyValue := st_008CD[cbb_008.ItemIndex];
  end;

  if Length(Trim(cbb_008.Text)) = 0 then
  begin
    DBLCBox008.KeyValue := '';
  end;

  cbb_008.Visible := False;
  DBLCBox008.Visible := True;
end;

procedure TGA3010S.cbb_008KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_008.Text)) = 0 then
      Exit;

    if cbb_008.DroppedDown then
    begin
      if cbb_008.ItemIndex >= 0 then
      begin
        DBLCBox008.KeyValue := st_008CD[cbb_008.ItemIndex];

      end;
      cbb_008.DroppedDown := False;
    end
    else
    begin
      cbb_008.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA3010S.DBLCBox008Enter(Sender: TObject);
begin
  if (DBLCBox008.KeyValue <> '') then
  begin
    cbb_008.ItemIndex := st_008Cd.IndexOf(DBLCBox008.KeyValue);
  end
  else
    cbb_008.ItemIndex := -1;

  cbb_008.Visible := True;
  DBLCBox008.Visible := False;
  cbb_008.SetFocus;
end;

procedure TGA3010S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GADMCOS.CDSet005.Active = True then GADMCOS.CDSet005.Active := False;
     if GADMCOS.CDSet0507.Active = True then GADMCOS.CDSet0507.Active := False;
end;

procedure TGA3010S.DBLCBox0507Exit(Sender: TObject);
begin
          GA1000S.CDSet11.Edit;
          if (DBLCBox0507.KeyValue >= 0) then
          begin
               GA1000S.CDSet11.FieldByName('POSRK_CD').AsString := DBLCBox0507.KeyValue;
          end
          else
               GA1000S.CDSet11.FieldByName('POSRK_CD').AsString := '';
end;

end.
