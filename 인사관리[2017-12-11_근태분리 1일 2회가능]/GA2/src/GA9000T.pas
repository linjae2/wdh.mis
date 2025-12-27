//------------------------------------------------------------------------------
// 프로그램명 : 상근비직원관리(GA9000S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient,  StdCtrls, Buttons, ExtCtrls, DBCtrls,  Mask, endbclient,
  ADODB, Variants, ComCtrls;

type
  TGA9000S = class(TForm)
    DSnm: TDataSource;
    pn_1: TGroupBox;
    Label10: TLabel;
    Label16: TLabel;
    Label19: TLabel;
    Label27: TLabel;
    Label44: TLabel;
    Label81: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    Label85: TLabel;
    Label86: TLabel;
    lb_brth: TLabel;
    dblcbx_DEPT: TDBLookupComboBox;
    dblcbx_COST_UNT_CD: TDBLookupComboBox;
    cbb_Dept: TComboBox;
    cbb_Dept2: TComboBox;
    CheckBox4: TCheckBox;
    dbed_HANMUN_NM: TDBEdit;
    dbed_ENG_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_IN_DTE: TDBEdit;
    dbed_RET_DTE: TDBEdit;
    dbed_BRTH: TDBEdit;
    dblcbx_JobType: TDBLookupComboBox;
    pn_2: TGroupBox;
    Label8: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label55: TLabel;
    dbed_ADDR2: TDBEdit;
    dbed_EMAIL_ADDR: TDBEdit;
    dbed_REGIT_NO: TDBEdit;
    dbed_TEL1: TDBEdit;
    dbed_TEL3: TDBEdit;
    dbed_TEL4: TDBEdit;
    dbed_TEL2: TDBEdit;
    dbed_ADDR: TDBEdit;
    dbed_ADDR_ZIP: TDBEdit;
    dbed_ADDRZIP: TDBEdit;
    ed_dong: TEdit;
    bbt_zip: TBitBtn;
    DSphoto: TDataSource;
    Label3: TLabel;
    dbed_LICNO: TDBEdit;
    Label4: TLabel;
    dbed_ACCNO: TDBEdit;
    CDSet099: TClientDataSet;
    Panel1: TPanel;
    bbt_input: TBitBtn;
    bbt_find: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_close: TBitBtn;
    dbed_ID: TDBEdit;
    Panel2: TPanel;
    PHOTO: TDBImage;
    ed_ID: TEdit;
    GroupBox1: TGroupBox;
    dbed_SOMEA: TDBEdit;
    dbed_GAUN: TDBEdit;
    dbed_GIJANG: TDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    Label9: TLabel;
    dbed_COMP_NM: TDBEdit;
    Label5: TLabel;
    dbed_JOBTYPE_ENM: TDBEdit;
    CheckBox1: TCheckBox;
    Label11: TLabel;
    dbed_ADM_DTE: TDBEdit;
    Label12: TLabel;
    dblcbx_posrk: TDBLookupComboBox;
    DS007Z: TDataSource;
    Label13: TLabel;
    dbed_SUBJECT: TDBEdit;
    bbt_delete: TBitBtn;
    CDSetnm: TADOQuery;
    ADOQuery1ID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmENG_NM: TStringField;
    CDSetnmHANMUN_NM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmBRTH: TStringField;
    CDSetnmBRTH_CLS: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmLu_COST_UNT_CD: TStringField;
    CDSetnmADDR: TStringField;
    CDSetnmADDR_ZIP: TStringField;
    CDSetnmLu_ADDR_ZIP: TStringField;
    CDSetnmHOUSE_TEL: TStringField;
    CDSetnmINTEL: TStringField;
    CDSetnmPAGER_NO: TStringField;
    CDSetnmHPHONE_NO: TStringField;
    CDSetnmADDR2: TStringField;
    CDSetnmLICNO: TStringField;
    CDSetnmREGIT_NO: TStringField;
    CDSetnmEMAIL_ADDR: TStringField;
    CDSetnmCOMP_NM: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSet007Z: TADOQuery;
    CDSet007ZCCD: TStringField;
    CDSet007ZCODEGUBN: TStringField;
    CDSet007ZCODNAME: TStringField;
    CDSet007ZETC: TStringField;
    CDSet007ZSORT: TIntegerField;
    CDSet007ZYN: TStringField;
    CDSetphoto: TADOQuery;
    CDSetphotoID2: TStringField;
    CDSetphotoPHOTO: TBlobField;
    CDSetphotoEDIT_DTE: TStringField;
    CDSetphotoEDIT_ID: TStringField;
    CDSetnm2: TADOQuery;
    CDSetnm2ID2: TStringField;
    CDSetnmCARD: TStringField;
    CDSetnmGIJANG: TStringField;
    CDSetnmGAUN: TStringField;
    CDSetnmSOMEA: TStringField;
    CDSetnmSINGUM: TStringField;
    CDSetnmJOBTYPE_ENM: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmSUBJECT: TStringField;
    CDSetnmADM_DTE: TStringField;
    CDSetnmEDIT_DTE: TStringField;
    CDSetnmEDIT_ID: TStringField;
    dbed_NM: TDBEdit;
    StatusBar1: TStatusBar;
    CDSetnmACCNO: TStringField;
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure dblcbx_DEPTEnter(Sender: TObject);
    procedure dblcbx_DEPTKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_zipClick(Sender: TObject);
    procedure ed_dongKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DSnmDataChange(Sender: TObject; Field: TField);
    procedure dblcbx_JobTypeEnter(Sender: TObject);
    procedure dblcbx_JobTypeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSetnmNewRecord(DataSet: TDataSet);
    procedure dbed_SSNExit(Sender: TObject);
    procedure dbed_NMKeyPress(Sender: TObject; var Key: Char);
    procedure dblcbx_posrkKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_posrkEnter(Sender: TObject);
    procedure dbed_IN_DTEExit(Sender: TObject);
    procedure dbed_RET_DTEExit(Sender: TObject);
    procedure dbed_ADM_DTEExit(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure CDSetnmBeforePost(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    st_DeptCd, st_DeptCd2 : TStringList;
    Function qry_find(sID : String) : Integer;
    { Private declarations }
  public
    Remove_Field : TField; {콤보박스의 내용을 지우기 위한 필드}
    { Public declarations }
  end;

var
  GA9000S: TGA9000S;

implementation

uses
    GA1001T, GA9810T, GADMCOT, mUtils, PCLASS1;

{$R *.DFM}

procedure TGA9000S.FormShow(Sender: TObject);
begin
   Screen.Cursor := crsqlwait;
   if GADMCOS.LU_INSAMBT_VIEW.Active = False then GADMCOS.LU_INSAMBT_VIEW.Active := True;
   if GADMCOS.CDSet005Z.Active = False then GADMCOS.CDSet005Z.Active := True;
   if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
   if CDSet007Z.Active = False then CDSet007Z.Active := True;
   st_DeptCd  := TStringList.Create;
   st_DeptCd2 := TStringList.Create;

   //---------------------------------------------------------------------------
	 // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCCODEST
   //---------------------------------------------------------------------------
   GADMCOS.CDSet099.Active := True;
   GADMCOS.CDSet099.First;
   With GADMCOS.CDSet099 do
   begin
      While Not Eof do
      begin
         cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;
   GADMCOS.CDSet099.Active := False;

   GADMCOS.CDSet_dept.Active := True;
   GADMCOS.CDSet_dept.First;
   With GADMCOS.CDSet_dept do
   begin
      While Not Eof do
      begin
         cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd2.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;
   GADMCOS.CDSet_dept.Active := False;
   lb_brth.Caption :='';

   Screen.Cursor := crdefault;
   ed_ID.SetFocus;
end;

procedure TGA9000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  st_DeptCd.Destroy;
  st_DeptCd2.Destroy;

  GA9000S := nil;
  Action := caFree;
end;

procedure TGA9000S.bbt_inputClick(Sender: TObject);
begin
  if (CDSetnm.Modified) or ( CDSetnm.State in [dsEdit, dsInsert] ) then
  begin
    MessageDlg('변경된 내용이 있습니다 ! 변경된 내용을 먼저 저장하세요...', mtWarning, [mbOk], 0);
    bbt_save.SetFocus;
    Exit;
  end;
  CDSetnm.Append;
  dbed_NM.SetFocus;
end;

procedure TGA9000S.bbt_findClick(Sender: TObject);
var  iResult : Integer;
begin
     if Length(Trim(ed_ID.Text)) = 0  then
     begin
        MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
        dbed_ID.SetFocus;
        Exit;
     end;
     iResult := qry_find(Trim(ed_ID.Text));
end;

procedure TGA9000S.bbt_saveClick(Sender: TObject);
begin
     if Length(Trim(ed_ID.Text)) = 0 then
     begin
          MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
          ed_ID.SetFocus;
          Exit;
     end;

     lb_brth.Caption := '';

     if CDSetnm.State in [DsInsert,DsEdit] then
     begin
          //양력음력구분
          if CheckBox4.State = cbChecked then
               CDSetnm.FieldByName('BRTH_CLS').AsString := '음'
          else
               CDSetnm.FieldByName('BRTH_CLS').AsString := '양';

          //신분증발급여부
          if CheckBox1.State = cbChecked then
               CDSetnm.FieldByName('CARD').AsString := 'Y'
          else
               CDSetnm.FieldByName('CARD').AsString := 'N';
     end;
     Try
          Screen.Cursor := crSqlWait;
          if CDSetnm.State in [DsInsert,DsEdit] then
               CDSetnm.Post;

     finally
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA9000S.bbt_closeClick(Sender: TObject);
begin
   GA9000S.Close;
end;

procedure TGA9000S.cbb_DeptExit(Sender: TObject);
begin
   CDSetnm.Edit;
   if (cbb_Dept.ItemIndex >= 0) then
   begin
      CDSetnm.FieldByName('DEPT_CD').AsString := st_DeptCD[cbb_Dept.ItemIndex];
   end
   else
      CDSetnm.FieldByName('DEPT_CD').AsString := '';
   cbb_Dept.Visible := False;
   dblcbx_DEPT.Visible := True;
end;

procedure TGA9000S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA9000S.dblcbx_DEPTEnter(Sender: TObject);
begin
   Remove_Field := (Sender as TDBLookupCombobox).Field;

   if ((Sender as TDBLookupCombobox).ReadOnly = False) and
     ((Sender as TDBLookupCombobox).Name = 'dblcbx_DEPT') then
   begin
      if (dblcbx_DEPT.KeyValue <> null) then
      //if (Length(dblcbx_DEPT.KeyValue) > 0) or (dblcbx_DEPT.KeyValue <> 'null') then
      begin
         cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblcbx_DEPT.KeyValue);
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
      if (dblcbx_COST_UNT_CD.KeyValue <> null) then
      //if (Length(dblcbx_DEPT.KeyValue) > 0) or (dblcbx_DEPT.KeyValue <> 'null') then
      begin
         cbb_Dept2.ItemIndex := st_DeptCd2.IndexOf(dblcbx_COST_UNT_CD.KeyValue);
      end
      else
      cbb_Dept2.ItemIndex := -1;
      cbb_Dept2.Visible := True;
      (Sender as TDBLookupCombobox).Visible := False;
      cbb_Dept2.SetFocus;
   end;

end;

procedure TGA9000S.dblcbx_DEPTKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
  begin
    CDSetnm.Edit;
    Remove_Field.Value := '';
  end;
end;

procedure TGA9000S.cbb_Dept2Exit(Sender: TObject);
begin
  CDSetnm.Edit;
  if (cbb_Dept2.ItemIndex >= 0) then
  begin
    CDSetnm.FieldByName('COST_UNT_CD').AsString := st_DeptCD2[cbb_Dept2.ItemIndex];
  end
  else
    CDSetnm.FieldByName('COST_UNT_CD').AsString := '';

  cbb_Dept2.Visible := False;
  dblcbx_COST_UNT_CD.Visible := True;

  if GADMCOS.CDSet_dept.FieldByName('YN').AsString <> 'Y' then
    MessageDlg('현재 사용하지 않는 부서입니다! 확인하십시요', mtWarning, [mbOk], 0);

end;

procedure TGA9000S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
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

procedure TGA9000S.ed_IDKeyPress(Sender: TObject; var Key: Char);
var  iResult : integer;
begin
   if Key = #13 then
   begin
      if Length(Trim(ed_ID.Text)) = 0 then
      begin
         MessageDlg('개인번호를 입력하세요 !', mtWarning, [mbOk], 0);
         Exit;
      end;
      iResult := qry_find(Trim(ed_ID.Text));
      if iResult < 0 then
      begin
          if MessageDlg('존재하지않는 사원입니다. 추가하시겠습니까?',
               mtConfirmation,[mbYes,mbNo],0) = mrYes then
          begin
               bbt_inputClick(NIL);
               CDSetnm.FieldByName('ID').AsString := Trim(ed_ID.Text);
          end;
      end;
   end;
end;

procedure TGA9000S.bbt_zipClick(Sender: TObject);
var
  sString : String;
begin
   if ( ed_dong.Text = '' ) then
   begin
     MessageDlg('해당 동을 입력하세요 !', mtWarning, [mbOk], 0);
     ed_dong.SetFocus;
     exit;
   end;
   
   Try
     Screen.Cursor := crHourGlass;

     GA9810S := TGA9810S.create(nil);

     GA9810S.CDSetzip.Close;
     GA9810S.CDSetzip.SQL.Clear;

     sString := ' SELECT ZIPCODE, ZIPNM FROM GAZIPNOT '
               +' WHERE ZIPNM LIKE ''%' + Trim(ed_dong.Text) + '%'' '
               +' ORDER BY ZIPNM';

     GA9810S.CDSetzip.SQL.Text := sString;
     GA9810S.CDSetzip.Open;

     Screen.Cursor := crDefault;

     if GA9810S.showModal = mrOk then
     begin
       CDSetnm.Edit;
       CDSetnm.FieldByName('ADDR_ZIP').Value :=  GA9810S.CDSetzip.FieldByName('ZIPCODE').Value ;
     end;

   finally
     GA9810S.Free;
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA9000S.ed_dongKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_zipClick(Sender);

end;

procedure TGA9000S.DSnmDataChange(Sender: TObject; Field: TField);
var
   sBirth : string;
begin

   if (CDSetnm.FieldByName('BRTH_CLS').AsString  = '음' ) and
      (CheckBox4.State = cbChecked )                    then
   begin
      sBirth :=  '1999' + copy(CDSetnm.FieldByName('BRTH').AsString,5,4);
      sBirth :=  Copy(Lunar2Solar(sBirth,0),5,4);
      Insert('월 ', sBirth, 3);
      Insert('일', sBirth,8);
      lb_brth.Caption := sBirth;
   end;
end;

procedure TGA9000S.dblcbx_JobTypeEnter(Sender: TObject);
begin
  Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TGA9000S.dblcbx_JobTypeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = vk_delete) and (dblcbx_JobType.ReadOnly = False) then
  begin
    CDSetnm.Edit;
    Remove_Field.Value := '';
  end;
end;

procedure TGA9000S.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (key = vk_F12)  then
     begin
          bbt_saveClick(Sender);
     end;
end;

Function TGA9000S.qry_find(sID : String) : integer;
begin
     Try
          ed_dong.Clear;
          with CDSetnm do
          begin
               Sql.Clear;
               Sql.Add(' SELECT * FROM GAINSABT ');
               Sql.Add(' WHERE ID = :ID_IN ' );
               Parameters.ParamByName('ID_IN').Value := sID;
               Open;
          end;

          if (CDSetnm.IsEmpty)  then
          begin
               Result := -1;
          end
          else
          begin
               //양력음력 조회시
               if CDSetnm.FieldByName('BRTH_CLS').AsString  = '양' then
               begin
                    lb_brth.Caption := '';
               end;

               if CDSetnm.FieldByName('BRTH_CLS').AsString  = '' then
               begin
                    lb_brth.Caption := '';
               end;

               if CDSetnm.FieldByName('BRTH_CLS').AsString  = '음' then
                    CheckBox4.Checked := True
               else
                    CheckBox4.Checked := False;

               //신분증발급여부
               if CDSetnm.FieldByName('CARD').AsString  = 'Y' then
                    CheckBox1.Checked := True
               else
                    CheckBox1.Checked := False;

               // 파라미터의 대입 (사진정보}
               with CDSetphoto do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT ID,PHOTO,EDIT_DTE,EDIT_ID FROM GAPHOTOT ');
                    Sql.Add(' WHERE   ID = :ID_IN ');
                    CDSetphoto.Parameters.ParamByName('ID_IN').Value := sID;
                    Open;
               end;
               Result := 1;
          end;
     finally
          Screen.Cursor := crDefault ;//모래시계끝
     end;
end;


procedure TGA9000S.CDSetnmNewRecord(DataSet: TDataSet);
begin
  dblcbx_JobType.ReadOnly := False;
  dblcbx_DEPT.ReadOnly := False;
  dblcbx_COST_UNT_CD.ReadOnly := False;

  dbed_RET_DTE.ReadOnly := False;
  //dbed_IN_DTE.ReadOnly := False;

  dblcbx_JobType.Color := clWindow;
  dblcbx_DEPT.Color := clWindow;
  dblcbx_COST_UNT_CD.Color := clWindow;

  dbed_RET_DTE.Color := clWindow;
  //dbed_IN_DTE.Color := clWindow;

  dblcbx_JobType.TabStop := True;
  dblcbx_DEPT.TabStop := True;
  dblcbx_COST_UNT_CD.TabStop := True;

  dbed_RET_DTE.TabStop := True;
end;

procedure TGA9000S.dbed_SSNExit(Sender: TObject);
begin
   //주민등록번호의 유효성을 체크한다.
   SSNcheck(dbed_SSN.Text);
end;

procedure TGA9000S.dbed_NMKeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #13) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
      GA1001S := TGA1001S.Create(Self);

      with GA1001S do
      begin
        //----------------------------------------------------------------------
	      // Description	: 직원뷰를 조회한다
        // Relational Table: GAINSAMV
        //----------------------------------------------------------------------
        EPnmv.Active:= False;
        EPnmv.Parameters.ParamByName('iNMB').Value := Trim(dbed_NM.Text)+'%';
        DSnm.DataSet := EPnmv;
        EPnmv.Active:= True;

        if EPnmv.IsEmpty then
        begin
          MessageDlg('동일명이 없습니다 !', mtWarning, [mbOk], 0);
          Free;
          Exit;
        end;

        //동명이인이 없을경우 조회한다
        if ( EPnmv.RecordCount = 1 ) then
        begin
           ed_ID.Text := GA1001S.EPnmv.FieldByName('ID').AsString;
           bbt_findClick(Sender);
           GA1001S.Free;
           Exit;
        end;

        //동명이인이 있을 경우 화면을 띄운다
        if ShowModal = mrOk then
        begin
           if dbed_ID.Visible then
           begin
             dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
           end
           else
           begin
             ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
           end;

           Free;
           bbt_findClick(Sender);
        end;
      end;
   end;

end;

procedure TGA9000S.dblcbx_posrkKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
  begin
    CDSetnm.Edit;
    Remove_Field.Value := '';
  end;
end;

procedure TGA9000S.dblcbx_posrkEnter(Sender: TObject);
begin
  Remove_Field := (Sender as TDBLookupCombobox).Field;
end;

procedure TGA9000S.dbed_IN_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(dbed_IN_DTE.Text);
end;

procedure TGA9000S.dbed_RET_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(dbed_RET_DTE.Text);
end;

procedure TGA9000S.dbed_ADM_DTEExit(Sender: TObject);
begin
   //날짜의 유효성을 체크한다.
   DATEcheck(dbed_ADM_DTE.Text);
end;

procedure TGA9000S.bbt_deleteClick(Sender: TObject);
var iResult : string;
begin
   if CDSetnm.RecordCount > 0 then
   begin
      case MessageDlg('상근비직원정보를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
               iResult := FAllTableFieldDeleteQuery_I(CDSetnm,'GAINSABT');
               if iResult <> 'OK' then CDSetnm.Delete;
        end;
      end;
   end;

end;

procedure TGA9000S.CDSetnmBeforePost(DataSet: TDataSet);
var  iResult : String;
begin
     if CDSetnm.State in [DSEdit] then
          iResult := FAllTableFieldUpdateQuery_I(CDSetnm,'GAINSABT')
     else if CDSetnm.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSetnm,'GAINSABT');
     if iResult <> 'OK' then CDSetnm.Cancel;
end;

procedure TGA9000S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GADMCOS.LU_INSAMBT_VIEW.Active = True then GADMCOS.LU_INSAMBT_VIEW.Active := False;
     if GADMCOS.CDSet005Z.Active = True then GADMCOS.CDSet005Z.Active := False;
     if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
     if GADMCOS.CDSet007Z.Active = True then GADMCOS.CDSet007Z.Active := False;
end;

end.
