//------------------------------------------------------------------------------
// 프로그램명 : 해외연수사항관리(GA4500S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Spin, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls,
  DBGridEH, DBCtrls, Db, DBClient, ADODB, Excels;

type
  TGA4500S = class(TForm)
    DS_INSA: TDataSource;
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    DBEd_DEPT_CD: TDBEdit;
    DBEd_JOB_TYPE: TDBEdit;
    DBEd_POSRK: TDBEdit;
    DBEd_JOB_CD: TDBEdit;
    DBEd_IN_DTE: TDBEdit;
    DBEd_POSRK_DTE: TDBEdit;
    ed_NAME: TEdit;
    GroupBox2: TGroupBox;
    Label45: TLabel;
    Label46: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label5: TLabel;
    DateTimePicker12: TDateTimePicker;
    DateTimePicker13: TDateTimePicker;
    DBLCBox038: TDBLookupComboBox;
    DBLCBox039: TDBLookupComboBox;
    DBEd_CONTRY_DTE: TDBEdit;
    DBEd_RLATN_FIELD: TDBEdit;
    DBEd_STUDY_CNTS: TDBEdit;
    DBEd_HOST_ORG: TDBEdit;
    DBEd_Gigan: TDBEdit;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    DBGridEH1: TDBGridEH;
    Panel1: TPanel;
    Panel2: TPanel;
    CDSet_INSA: TADOQuery;
    CDSet_INSALu_DEPT_CD: TStringField;
    CDSet_INSALu_JOBTYPE_CD: TStringField;
    CDSet_INSALu_POSRK_CD: TStringField;
    CDSet_INSAID: TStringField;
    CDSet_INSANM: TStringField;
    CDSet_INSAJOBTYPE_CD: TStringField;
    CDSet_INSAPOSRK_CD: TStringField;
    CDSet_INSADEPT_CD: TStringField;
    CDSet_INSAJOB_CD: TStringField;
    CDSet_INSAIN_DTE: TStringField;
    CDSet_INSAPOSRK_DTE: TStringField;
    CDSet_INSALu_JOB_CD: TStringField;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1STUDY_SDTE: TStringField;
    CDSet1STUDY_EDTE: TStringField;
    CDSet1CONTRY_DET: TStringField;
    CDSet1STUDY_CD: TStringField;
    CDSet1COST_CD: TStringField;
    CDSet1HOST_ORG: TStringField;
    CDSet1RLATN_FIELD: TStringField;
    CDSet1STUDY_CNTS: TStringField;
    CDSet1Lu_STUDY_CD: TStringField;
    CDSet1Lu_COST_CD: TStringField;
    CDSet1Ca_Gigan: TIntegerField;
    CDSet1EDIT_ID: TStringField;
    CDSetChk: TADOQuery;
    CDSetChkSTUDY_SDTE: TStringField;
    CDSetChkSTUDY_EDTE: TStringField;
    CDSet1EDIT_DTE: TStringField;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    ed_ID: TEdit;
    bbt_find: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1AfterPost(DataSet: TDataSet);
    procedure DateTimePicker13Change(Sender: TObject);
    procedure DateTimePicker12Change(Sender: TObject);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBEd_HOST_ORGExit(Sender: TObject);
    procedure DBEd_RLATN_FIELDExit(Sender: TObject);
    procedure DBEd_CONTRY_DTEExit(Sender: TObject);
    procedure DBEd_STUDY_CNTSExit(Sender: TObject);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4500S: TGA4500S;
  nDuration:integer;

implementation

uses
    GA1001T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA4500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4500S := nil;
   Action := caFree;
end;

procedure TGA4500S.bbt_closeClick(Sender: TObject);
begin
   GA4500S.Close;
end;

procedure TGA4500S.FormShow(Sender: TObject);
begin

   with GADMCOS do
   begin
     CDSet005.Active := False;
     CDSet005.Active := True;

     CDSet007.Active := False;
     CDSet007.Active := True;

     CDSet038.Active := False;
     CDSet038.Active := True;

     CDSet039.Active := False;
     CDSet039.Active := True;

     CDSet099.Active := False;
     CDSet099.Active := True;

     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;
   end;


   DateTimePicker12.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   DateTimePicker13.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   ed_NAME.SetFocus;
end;

procedure TGA4500S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   //개인번호입력이 없을 경우 Error처리
   if  ed_ID.Text = '' then
   begin
     ShowMessage('성명을 입력후 Enter 키를 누르십시오.!');
     ed_NAME.SetFocus;
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAABEDUT					|
     //	Description	: 해외연수사항테이블을 조회한다.			|
     //	Relational Table: GAABEDUT						|
     //-------------------------------------------------------------------------
     CDSet1.Close;
     CDSet1.SQL.Clear;

     sString := ' Select * From GAABEDUT '
               +' Where ID = ''' + Trim(ed_ID.Text) + ''' ';

     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     nDuration := Trunc(DateTimePicker13.Date - DateTimePicker12.Date + 1);
     DBEd_Gigan.Text := IntToStr(nDuration);

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA4500S.bbt_deleteClick(Sender: TObject);
begin
   if CDSet1.Active then
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,[mbYes, mbNo], 0) of
         mrYes :
           CDSet1.Delete;
      end;
end;

procedure TGA4500S.bbt_saveClick(Sender: TObject);
begin
   // 변경된 레코드가 존재하면 저장되도록 설정.
   if (CDSet1.State in [dsEdit,dsInsert])  then
   begin
     CDSet1.Post;
     ShowMessage('저장되었습니다');
     exit;
   end;
end;

procedure TGA4500S.bbt_inputClick(Sender: TObject);
begin
   // CDSet1의 상태가 Active인 상태에서만 추가가 가능하도록 설정.
   if CDSet1.Active = True then
     CDSet1.Append;
end;

procedure TGA4500S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //기간을 구함.
   if CDSet1.RecordCount <> 0 then
   begin
     CDSet1.FieldByName('Ca_Gigan').Value :=
        CDSet1.FieldByName('STUDY_EDTE').Value -
        CDSet1.FieldByName('STUDY_SDTE').Value + 1;
   end;
end;

procedure TGA4500S.CDSet1AfterPost(DataSet: TDataSet);
begin
   //Key값 Check함.
   CDSetChk.Clone( CDSet1);
   //Key값을 수정못하도록 함.
   //DateTimePicker12.Enabled := False;
   //DBGridEH1.Fields[0].ReadOnly := True;
end;

procedure TGA4500S.DateTimePicker13Change(Sender: TObject);
begin
   //교육종료일보다 교육시작일이 큰지를 CHECK한다.
   if DateTimePicker13.Date < DateTimePicker12.Date then
   begin
      DateTimePicker13.Date := StrToDate2(CDSet1.FieldByName('STUDY_EDTE').Value);
      DateTimePicker13.SetFocus;
      Exit;
   end;

   if DBGridEH1.Fields[1].Text <> '' then
   begin
      CDSet1.Edit;
      DBGridEH1.Fields[1].Text := DateToStr2(DateTimePicker13.Date);
   end;

   nDuration := Trunc(DateTimePicker13.Date - DateTimePicker12.Date + 1);
   DBEd_Gigan.Text := IntToStr(nDuration);
end;

procedure TGA4500S.DateTimePicker12Change(Sender: TObject);
begin
   if DBGridEH1.Fields[0].Text <> '' then
   begin
      CDSet1.Edit;
      DBGridEH1.Fields[0].Text := DateToStr2(DateTimePicker12.Date);
   end;
   
   nDuration := Trunc(DateTimePicker13.Date - DateTimePicker12.Date + 1);
   DBEd_Gigan.Text := IntToStr(nDuration);
end;

procedure TGA4500S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   if CDSet1.Active then
   begin
      if DBGridEH1.Fields[0].Text <> '' then
         DateTimePicker12.Date := StrToDate2(DBGridEH1.Fields[0].Text);
      if DBGridEH1.Fields[1].Text <> '' then
         DateTimePicker13.Date := StrToDate2(DBGridEH1.Fields[1].Text);
   end;
end;

procedure TGA4500S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
   begin
      //추가할 교육과정의 교육시작일이 전에 존재했던 교육과정의 종료일
      //보다 큰지를 비교하고 작으면 Error처리한다.
      CDSetChk.First;
      while not CDSetChk.EOF do
      begin
         if (CDSet1.FieldByName('STUDY_SDTE').Value >= CDSetChk.FieldByName('STUDY_SDTE').Value) and
            (CDSet1.FieldByName('STUDY_SDTE').Value <= CDSetChk.FieldByName('STUDY_EDTE').Value) then
         begin
            ShowMessage('전교육이 아직끝나지 않았습니다.');
            Abort;
            Exit;
         end;
         CDSetChk.Next;
      end;

      if CDSet1.FieldByName('STUDY_EDTE').Value <
            CDSet1.FieldByName('STUDY_SDTE').Value then
      begin
         ShowMessage('연수종료일이 부적절합니다.');
         Abort;
         Exit;
      end;
   end;
end;

procedure TGA4500S.DBEd_HOST_ORGExit(Sender: TObject);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[5].Text := DBEd_HOST_ORG.Text;

end;

procedure TGA4500S.DBEd_RLATN_FIELDExit(Sender: TObject);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[6].Text := DBEd_RLATN_FIELD.Text;
end;

procedure TGA4500S.DBEd_CONTRY_DTEExit(Sender: TObject);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[2].Text := DBEd_CONTRY_DTE.Text;
end;

procedure TGA4500S.DBEd_STUDY_CNTSExit(Sender: TObject);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[7].Text := DBEd_STUDY_CNTS.Text;
end;

procedure TGA4500S.CDSet1AfterOpen(DataSet: TDataSet);
begin
  if CDSet1.Active then
    CDSetChk.Clone(CDSet1);
end;

procedure TGA4500S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;

        mrCancel : CanClose := False;
    end;
end;

procedure TGA4500S.CDSet1NewRecord(DataSet: TDataSet);
begin
  //추가작업시 초기값을 입력한다.
   CDSet1.FieldByName('ID').Value := Trim(ed_ID.Text);
   CDSet1.FieldByName('STUDY_SDTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('STUDY_EDTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDIT_ID').Value    := s_UserID;
   CDSet1.FieldByName('EDIT_DTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGA4500S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty  then
  begin
    ShowMessage('변환할 자료가 없습니다.');
    Exit;
  end;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '해외연수사항' + '[ 개인번호 : ' + ed_ID.Text + ' 성명 : ' + ed_NAME.Text + ' ]');

      iRow := 2;

      //해더를 쓴다.
      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;

      //내용을 쓴다.
      iRow := 3;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
            
          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;

end;



procedure TGA4500S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
  if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
  begin
    Try
      Screen.Cursor := crHourGlass;

      GA1001S := TGA1001S.Create(Application);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;

      sString := ' SELECT '
                +'    ID,	        '    //*Y*/	/*개인번호*/
                +'    NM,		      '    //*성명*/
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +'FROM GAINSAMT   '
                +'WHERE NM LIKE ''' + Trim(ed_NAME.Text)+'%''';

      GA1001S.CDSetnm.SQL.Text := sString;
      GA1001S.CDSetnm.Open;

      if GA1001S.CDSetnm.IsEmpty then
      begin
        ShowMessage('동일명이 없습니다 !');
        GA1001S.Destroy;
        Exit;
      end;

      //동명이인이 없을경우 조회한다
      if ( GA1001S.CDSetnm.RecordCount = 1 ) then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Destroy;
      end;

      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Destroy;
      end;

      CDSet_INSA.Close;
      CDSet_INSA.SQL.Clear;

      sString := ' SELECT * FROM GAINSAMT '
                +' WHERE ID = ''' + Trim(ed_ID.Text) + ''' ';

      CDSet_INSA.SQL.Text := sString;
      CDSet_INSA.Open;

      if CDSet_INSA.IsEmpty then
        exit;

      bbt_findClick(Sender);  

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;



procedure TGA4500S.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ( key = #13 ) then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
      //key := #0;
    end;
end;

end.
