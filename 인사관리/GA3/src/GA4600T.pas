//------------------------------------------------------------------------------
// 프로그램명 : 위탁교육자관리(GA4600S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Mask, Grids, DBGrids, Buttons, ExtCtrls, DBGridEH,
  Db, DBClient, DBCtrls, NumEdit, Variants, ADODB, Excels;

type
  TGA4600S = class(TForm)
    DS_INSA: TDataSource;
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label2: TLabel;
    GroupBox2: TGroupBox;
    Label45: TLabel;
    Label46: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label5: TLabel;
    DateTimePicker12: TDateTimePicker;
    DateTimePicker13: TDateTimePicker;
    DBEd_TRUST_EDU_ORG: TDBEdit;
    DBEd_EDU_CRSE_NM: TDBEdit;
    DBEd_EDU_CLS: TDBEdit;
    DBCBx1: TDBCheckBox;
    DBEd_Gigan: TDBEdit;
    DBEd_SDTE: TDBEdit;
    DBEd_EDTE: TDBEdit;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    DBGridEH1: TDBGridEH;
    DBEd_EDU_COST: TDBEdit;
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
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1EDU_CRSE_NM: TStringField;
    CDSet1TRUST_EDU_ORG: TStringField;
    CDSet1EMP_INS_YN: TStringField;
    CDSet1EDU_CLS: TStringField;
    CDSet1Ca_Gigan: TIntegerField;
    CDSetChk: TADOQuery;
    CDSetChkEDU_SDTE: TStringField;
    CDSetChkEDU_EDTE: TStringField;
    CDSet1EDU_COST: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    Label7: TLabel;
    ed_NAME: TEdit;
    Label3: TLabel;
    ed_ID: TEdit;
    bbt_find: TBitBtn;
    ed_DEPT_NM: TStaticText;
    ed_JOBTYPE_NM: TStaticText;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure DateTimePicker12Change(Sender: TObject);
    procedure DBEd_EDTEChange(Sender: TObject);
    procedure DateTimePicker13Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1AfterPost(DataSet: TDataSet);
    procedure DBEd_EDU_CLSChange(Sender: TObject);
    procedure DBEd_TRUST_EDU_ORGChange(Sender: TObject);
    procedure DBEd_EDU_CRSE_NMChange(Sender: TObject);
    procedure CDSet1EDU_SDTEChange(Sender: TField);
    procedure CDSet1AfterScroll(DataSet: TDataSet);
    procedure DBCBx1Click(Sender: TObject);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_NAMEChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4600S: TGA4600S;
  sTemp_ID : String;
  sError : String;

implementation

uses
    GA1001T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA4600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4600S := nil;
   Action := caFree;
end;

procedure TGA4600S.bbt_closeClick(Sender: TObject);
begin
  GA4600S.Close;
end;

procedure TGA4600S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;

   DateTimePicker12.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   DateTimePicker13.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
end;

procedure TGA4600S.bbt_findClick(Sender: TObject);
var
  sDate, sString : String;
begin
  Try
    Screen.Cursor :=  crHourglass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GATREDUT					|
    //	Description	: 위탁교육사항테이블을 조회한다.			|
    //	Relational Table: GATREDUT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GATREDUT '
             + ' WHERE 1 = 1 ';
    if Trim(ed_ID.Text) <> '' then
      sString := sString + ' AND ID = ''' + Trim(ed_ID.Text) + ''' ';

    sDate := Copy(DateToStr2(DateTimePicker12.Date), 1, 4) + '%';
    sString := sString + ' AND EDU_SDTE LIKE ''' + sDate + '''';
    sString := sString + ' ORDER BY EDU_SDTE ';
    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4600S.bbt_inputClick(Sender: TObject);
begin
  if ed_ID.Text = '' then
  begin
    ShowMessage('대상자를 지정하십시오.!');
    ed_NAME.SetFocus;
    exit;
  end;

  if CDSet1.Active = True then
    CDSet1.Append ;
end;

procedure TGA4600S.bbt_deleteClick(Sender: TObject);
begin
   if CDSet1.Active then
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
         mrYes :
            CDSet1.Delete;
      end;
end;

procedure TGA4600S.bbt_saveClick(Sender: TObject);
begin
   // 변경된 레코드가 존재하면 저장되도록 설정.
   if (CDSet1.State in [dsEdit,dsInsert])  then
   begin
     CDSet1.Post;
     ShowMessage('저장되었습니다');
     exit;
   end;
end;

procedure TGA4600S.CDSet1AfterInsert(DataSet: TDataSet);
begin
   //추가작업시 초기값을 입력한다.
   CDSet1.FieldByName('ID').Value         := ed_ID.Text;
   CDSet1.FieldByName('EDU_SDTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDU_EDTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EMP_INS_YN').Value := 'N';
   CDSet1.FieldByName('EDU_COST').Value   := 0;
   CDSet1.FieldByName('EDIT_DTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDIT_ID').Value    := s_UserID;
end;

procedure TGA4600S.DateTimePicker12Change(Sender: TObject);
begin
   if Trim(DBGridEH1.Fields[0].Text) <> '' then
   begin
     CDSet1.Edit;
     DBGridEH1.Fields[0].Text := DateToStr2(DateTimePicker12.Date);
   end;
end;

procedure TGA4600S.DBEd_EDTEChange(Sender: TObject);
begin
   if Trim(DBEd_EDTE.Text) <> '' then
     DateTimePicker13.Date := StrToDate2(DBEd_EDTE.Text);
end;

procedure TGA4600S.DateTimePicker13Change(Sender: TObject);
begin
   //교육시작일보다 교육종료일이 큰지를 CHECK한다.
   if DateTimePicker13.Date < DateTimePicker12.Date then
   begin
      DateTimePicker13.Date := StrToDate2(CDSet1.FieldByName('EDU_EDTE').Value);
      DateTimePicker13.SetFocus;
      Exit;
   end;
   if Trim(DBGridEH1.Fields[1].Text) <> '' then
   begin
      CDSet1.Edit;
      DBGridEH1.Fields[1].Text := DateToStr2(DateTimePicker13.Date);
   end;
end;

procedure TGA4600S.CDSet1CalcFields(DataSet: TDataSet);
begin
   CDSet1.FieldByName('Ca_Gigan').Value :=
      CDSet1.FieldByName('EDU_EDTE').Value -
      CDSet1.FieldByName('EDU_SDTE').Value + 1;
end;

procedure TGA4600S.CDSet1AfterPost(DataSet: TDataSet);
begin
   //DateTimePicker12.Enabled := False;
   //DBGridEH1.Fields[0].ReadOnly := True;
   CDSetChk.Clone(CDSet1);
end;

procedure TGA4600S.DBEd_EDU_CLSChange(Sender: TObject);
begin
   // DBEdit의 내용을 DBGrid의 내용으로 옮기기.
   if CDSet1.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[7].Text := DBEd_EDU_CLS.Text;
end;

procedure TGA4600S.DBEd_TRUST_EDU_ORGChange(Sender: TObject);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[5].Text := DBEd_TRUST_EDU_ORG.Text;

end;

procedure TGA4600S.DBEd_EDU_CRSE_NMChange(Sender: TObject);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      DBGridEH1.Fields[3].Text := DBEd_EDU_CRSE_NM.Text;

end;

procedure TGA4600S.CDSet1EDU_SDTEChange(Sender: TField);
begin
{   if DBGridEH1.Fields[0].Text <> '' then
      DateTimePicker12.Date := StrToDate2(DBGridEH1.Fields[0].Text);
}
end;

procedure TGA4600S.CDSet1AfterScroll(DataSet: TDataSet);
begin
  if CDSet1.Active then
  begin
    if Trim(DBGridEH1.Fields[0].Text) <> '' then
      DateTimePicker12.Date := StrToDate2(DBGridEH1.Fields[0].Text);
    if Trim(DBGridEH1.Fields[1].Text) <> '' then
      DateTimePicker13.Date := StrToDate2(DBGridEH1.Fields[1].Text);
  end;
end;

procedure TGA4600S.DBCBx1Click(Sender: TObject);
begin
  if CDSet1.State in [dsEdit, dsInsert] then
    if DBCBx1.Checked then
      DBGridEH1.Fields[6].Text := DBCBx1.ValueChecked
    else
      DBGridEH1.Fields[6].Text := DBCBx1.ValueUnchecked;
end;

procedure TGA4600S.CDSet1AfterOpen(DataSet: TDataSet);
begin
   //교육시작일을 key값으로 데이터를 체크하기위해 데이터를 옮긴다.
   CDSetChk.Clone(CDSet1);

end;

procedure TGA4600S.CDSet1BeforePost(DataSet: TDataSet);
begin
   //교육과정명이 NULL값인지를 체크한다.
   if (CDSet1.FieldByName('EDU_CRSE_NM').Value = '') then
   begin
      ShowMessage('교육과정명을 입력해주세요!');
      Abort;
      Exit;
   end;
   if CDSet1.State = dsInsert then
   begin
      //추가할 교육과정의 교육시작일이 전에 존재했던 교육과정의 종료일
      //보다 큰지를 비교하고 작으면 Error처리한다.
      CDSetChk.First;
      while not CDSetChk.EOF do
      begin
         if (CDSetChk.FieldByName('EDU_SDTE').Value <=
               CDSet1.FieldByName('EDU_SDTE').Value) and
            (CDSetChk.FieldByName('EDU_EDTE').Value >=
               CDSet1.FieldByName('EDU_SDTE').Value) then
         begin
            ShowMessage('전교육이 아직끝나지 않았습니다.');
            Abort;
            Exit;
         end;
         CDSetChk.Next;
      end;
      if CDSet1.FieldByName('EDU_EDTE').Value <
            CDSet1.FieldByName('EDU_SDTE').Value then
      begin
         ShowMessage('교육종료일이 부적절합니다.');
         Abort;
         Exit;
      end;
   end;
end;

procedure TGA4600S.BitBtn1Click(Sender: TObject);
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
    Label6.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '위탁교육자' );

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

procedure TGA4600S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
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
        ed_DEPT_NM.Caption    := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
        ed_JOBTYPE_NM.Caption := GA1001S.CDSetnm.FieldByName('Lu_JOBTYPE_CD').AsString;
        GA1001S.Destroy;
        bbt_findClick(Sender);
        exit;
      end;

      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        ed_DEPT_NM.Caption    := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
        ed_JOBTYPE_NM.Caption := GA1001S.CDSetnm.FieldByName('Lu_JOBTYPE_CD').AsString;
        GA1001S.Destroy;
        bbt_findClick(Sender);
        exit;
      end;
      
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;



procedure TGA4600S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
  begin
    ed_ID.Clear;
    ed_DEPT_NM.Caption    := '';
    ed_JOBTYPE_NM.Caption := '';
  end;  
end;

procedure TGA4600S.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ( key = #13 ) then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
      //key := #0;
    end;
end;

end.
