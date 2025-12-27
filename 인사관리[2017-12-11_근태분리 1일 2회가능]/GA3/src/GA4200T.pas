//------------------------------------------------------------------------------
// 프로그램명 : 교육과정관리(GA4200S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Spin, ComCtrls, DBGridEH,
  Db, DBClient, DBCtrls, Mask, NumEdit, Variants, ADODB, Excels;

type
  TGA4200S = class(TForm)
    DS_GAEDCHAT: TDataSource;
    DS_GAEDCAPT: TDataSource;
    DS_edu: TDataSource;
    GroupBox4: TGroupBox;
    Label15: TLabel;
    Label14: TLabel;
    Label7: TLabel;
    Label6: TLabel;
    Label13: TLabel;
    Label12: TLabel;
    Label50: TLabel;
    Label11: TLabel;
    Label10: TLabel;
    Label5: TLabel;
    Label16: TLabel;
    Label9: TLabel;
    Label8: TLabel;
    Label4: TLabel;
    DBGridEH1: TDBGridEH;
    DateTimePicker2: TDateTimePicker;
    DateTimePicker3: TDateTimePicker;
    SpinEdit5: TSpinEdit;
    SpinEdit3: TSpinEdit;
    SpinEdit4: TSpinEdit;
    DBEd_LECT_NM: TDBEdit;
    DBEd_PLACE: TDBEdit;
    DBEd_BUD: TDBEdit;
    DBEd_MONY_REAL: TDBEdit;
    DBEd_DID: TDBEdit;
    DBEd_INS_AMT: TDBEdit;
    SpinEd_Chasu: TSpinEdit;
    NumEdit1: TNumEdit;
    GroupBox1: TGroupBox;
    DBGridEH2: TDBGridEH;
    GroupBox2: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label20: TLabel;
    Label23: TLabel;
    Combx_Sex: TComboBox;
    SpinEd_capa: TSpinEdit;
    DBLCBox007: TDBLookupComboBox;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox099: TDBLookupComboBox;
    DBLCBox009: TDBLookupComboBox;
    SpinEd_att: TSpinEdit;
    bbt_new: TBitBtn;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    bbt_del: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_clear: TBitBtn;
    cbb_Dept: TComboBox;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    SpinEd_Yr: TSpinEdit;
    DBLCBox037: TDBLookupComboBox;
    DBLCBox_edu: TDBLookupComboBox;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    Panel5: TPanel;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
    CDSet037ETC: TStringField;
    CDSet037SORT: TBCDField;
    CDSet037YN: TStringField;
    DS037: TDataSource;
    CDSet_edu: TADOQuery;
    CDSet_eduEDU_CRSE_CD: TStringField;
    CDSet_eduEDU_CRSE_NM: TStringField;
    CDSet_GAEDCHAT: TADOQuery;
    CDSet_GAEDCHATEDU_YR: TStringField;
    CDSet_GAEDCHATLu_EDU_CLS_CD: TStringField;
    CDSet_GAEDCHATCa_JANAK: TIntegerField;
    CDSet_GAEDCHATLu_EDU_CRSE_CD: TStringField;
    CDSet_Chk1: TADOQuery;
    CDSet_GAEDCAPT: TADOQuery;
    CDSet_GAEDCAPTEDU_CRSE_CD: TStringField;
    CDSet_GAEDCAPTEDU_YR: TStringField;
    CDSet_GAEDCAPTEDU_ORD_NUM: TIntegerField;
    CDSet_GAEDCAPTJOBTYPE_CD: TStringField;
    CDSet_GAEDCAPTSEX: TStringField;
    CDSet_GAEDCAPTPOSRK_CD: TStringField;
    CDSet_GAEDCAPTBLNDEPT: TStringField;
    CDSet_GAEDCAPTJOB_CD: TStringField;
    CDSet_GAEDCAPTEDU_CAPA: TIntegerField;
    CDSet_GAEDCAPTATT_NUM: TIntegerField;
    CDSet_GAEDCAPTLu_DEPT_CD: TStringField;
    CDSet_GAEDCAPTLu_JOBTYPE_CD: TStringField;
    CDSet_GAEDCAPTLu_POSRK_CD: TStringField;
    CDSet_GAEDCAPTLu_JOB_CD: TStringField;
    CDSet_GAEDCAPTCcSEX: TStringField;
    CDSet_Chk2: TADOQuery;
    CDSet_Chk2EDU_CRSE_CD: TStringField;
    CDSet_Chk2EDU_YR: TStringField;
    CDSet_Chk2EDU_ORD_NUM: TIntegerField;
    CDSet_Chk2JOBTYPE_CD: TStringField;
    CDSet_Chk2SEX: TStringField;
    CDSet_Chk2POSRK_CD: TStringField;
    CDSet_Chk2BLNDEPT: TStringField;
    CDSet_Chk2JOB_CD: TStringField;
    CDSet_Chk2EDU_CAPA: TIntegerField;
    CDSet_Chk2ATT_NUM: TIntegerField;
    CDSet_Chk1EDU_CLS_CD: TStringField;
    CDSet_Chk1EDU_CRSE_CD: TStringField;
    CDSet_Chk1EDU_YR: TStringField;
    CDSet_Chk1EDU_ORD_NUM: TIntegerField;
    CDSet_Chk1T_EDU_CAPA: TIntegerField;
    CDSet_Chk1T_ATT_NUM: TIntegerField;
    CDSet_Chk1EDU_PLACE: TStringField;
    CDSet_Chk1EDU_SDTE: TStringField;
    CDSet_Chk1EDU_EDTE: TStringField;
    CDSet_Chk1LECT_NM: TStringField;
    CDSet_Chk1EDU_DID: TStringField;
    CDSet_Chk1BUD: TFloatField;
    CDSet_Chk1MONY_REAL: TFloatField;
    CDSet_Chk1EMP_INS_AMT: TFloatField;
    CDSet_Chk1Ca_JANAK: TIntegerField;
    CDSet_Chk1Lu_EDU_CLS_CD: TStringField;
    CDSet_Chk1Lu_EDU_CRSE_CD: TStringField;
    CDSet_Chk1EDU_TIM: TBCDField;
    CDSet_Chk1EDIT_DTE: TStringField;
    CDSet_Chk1EDIT_ID: TStringField;
    pl_Wait2: TPanel;
    Label24: TLabel;
    Animate1: TAnimate;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    CDSet_GAEDCHATEDU_CRSE_CD: TStringField;
    CDSet_GAEDCHATEDU_ORD_NUM: TIntegerField;
    CDSet_GAEDCHATT_EDU_CAPA: TIntegerField;
    CDSet_GAEDCHATT_ATT_NUM: TIntegerField;
    CDSet_GAEDCHATEDU_PLACE: TStringField;
    CDSet_GAEDCHATEDU_SDTE: TStringField;
    CDSet_GAEDCHATEDU_EDTE: TStringField;
    CDSet_GAEDCHATLECT_NM: TStringField;
    CDSet_GAEDCHATEDU_DID: TStringField;
    CDSet_GAEDCHATBUD: TBCDField;
    CDSet_GAEDCHATMONY_REAL: TBCDField;
    CDSet_GAEDCHATEMP_INS_AMT: TBCDField;
    CDSet_GAEDCHATEDU_TIM: TBCDField;
    CDSet_GAEDCHATEDIT_DTE: TStringField;
    CDSet_GAEDCHATEDIT_ID: TStringField;
    CDSet_GAEDCHATEDU_CLS_CD: TStringField;
    CDSet_GAEDCAPTEDIT_DTE: TStringField;
    CDSet_GAEDCAPTEDIT_ID: TStringField;
    CDSet_GAEDCAPTAPPT_FROM: TStringField;
    CDSet_GAEDCAPTAPPT_TO: TStringField;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_newClick(Sender: TObject);
    procedure CDSet_GAEDCHATAfterScroll(DataSet: TDataSet);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_delClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DateTimePicker2Change(Sender: TObject);
    procedure DateTimePicker3Change(Sender: TObject);
    procedure SpinEdit5Exit(Sender: TObject);
    procedure CDSet_GAEDCAPTAfterOpen(DataSet: TDataSet);
    procedure SpinEdit3Exit(Sender: TObject);
    procedure SpinEdit4Exit(Sender: TObject);
    procedure CDSet_GAEDCHATAfterOpen(DataSet: TDataSet);
    procedure CDSet_GAEDCHATBeforePost(DataSet: TDataSet);
    procedure DBEd_BUDChange(Sender: TObject);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox007KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox009KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_clearClick(Sender: TObject);
    procedure CDSet_GAEDCAPTCalcFields(DataSet: TDataSet);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DeptExit(Sender: TObject);
    procedure CDSet_GAEDCHATBeforeDelete(DataSet: TDataSet);
    procedure DBLCBox037Click(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure CDSet_GAEDCAPTBeforePost(DataSet: TDataSet);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet_GAEDCHATAfterEdit(DataSet: TDataSet);
    procedure DS_GAEDCHATStateChange(Sender: TObject);
    procedure DS_GAEDCHATDataChange(Sender: TObject; Field: TField);
    procedure SpinEd_ChasuChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    st_DeptCd : TStringList;
    { Public declarations }
  end;

var
  GA4200S: TGA4200S;
  sError : String;

implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils 
    ;

{$R *.DFM}

procedure TGA4200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_Deptcd.Destroy;
   GA4200S := nil;
   Action := caFree;
end;

procedure TGA4200S.bbt_closeClick(Sender: TObject);
begin
  GA4200S.Close;
end;

procedure TGA4200S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

      //교육구분명과 코드를 선택하여 가져온다.
    CDSet037.Active := False;
    CDSet037.Active := True;

    with GADMCOS do
    begin
      CDSet_edu.Active := False;  //교육과정코드
      CDSet_edu.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet009.Active := False;
      CDSet009.Active := True;
    end;

    st_DeptCd := TStringList.Create;
    With GADMCOS.CDSet099 do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;
   DateTimePicker2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   DateTimePicker3.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);

    Combx_Sex.ItemIndex := 0; //default는 남
    DBLCBox037.SetFocus;
    
  finally
    Screen.Cursor := crDefault;
  end;  
end;

procedure TGA4200S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  if  DBLCBox037.Text = '' then
  begin
     ShowMessage('교육구분을 선택하십시요!');
     DBLCBox037.SetFocus;
     Exit;
  end;

  if  DBLCBox_edu.Text = '' then
  begin
     ShowMessage('교육과정을 선택하십시요!');
     DBLCBox_edu.SetFocus;
     Exit;
  end;

  Try
    Screen.Cursor :=  crHourglass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDCHAT01					|
    //	Description	: 교육차수테이블을 교육과정테이블과 조인하여 조회.	|
    //	Relational Table: GAEDCHAT,GAEDCURT 					|
    //--------------------------------------------------------------------------
    CDSet_GAEDCHAT.Close;
    CDSet_GAEDCHAT.SQL.Clear;
    sString := ' SELECT A.*, B.EDU_CLS_CD EDU_CLS_CD '
              +' FROM GAEDCHAT A, GAEDCURT B         '
              +' WHERE A.EDU_CRSE_CD = B.EDU_CRSE_CD ';

    if  DBLCBox_edu.Text <> '' then
      sString := sString + ' AND B.EDU_CLS_CD  = ''' + DBLCBox037.KeyValue + ''' ';
    if  DBLCBox_edu.Text <> '' then
      sString := sString + ' AND B.EDU_CRSE_CD  = ''' + DBLCBox_edu.KeyValue + ''' ';

    sString := sString + ' AND A.EDU_YR = ''' + SpinEd_Yr.Text + ''' ';

    CDSet_GAEDCHAT.SQL.Text := sString;
    CDSet_GAEDCHAT.Open;

    if CDSet_GAEDCHAT.Active then
       CDSet_Chk1.Clone(CDSet_GAEDCHAT);

    if CDSet_GAEDCHAT.RecordCount = 0 then
    begin
      SpinEd_Chasu.Value := 0;
      GADMCOS.CDSet_Sysdate.Active := True;
      DateTimePicker2.Date :=  StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      DateTimePicker3.Date :=  StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      SpinEdit5.Value := 0;
      SpinEdit3.Value := 0;
    end;

    DateTimePicker2.Enabled := True;
    DateTimePicker3.Enabled := True;
    SpinEdit5.Enabled := True;
    SpinEdit3.Enabled := True;
    SpinEdit4.Enabled := True;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet_GAEDCHAT do
      if ( State in [dsEdit, dsInsert] ) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
            mrYes   : Post;
            mrCancel: CanClose := False;
         end;
end;

procedure TGA4200S.bbt_newClick(Sender: TObject);
var
  KeyValue : Variant;
  sGubun : String;
  Sum_capa: integer;
begin
  if  DBLCBox005.Text = '' then
  begin
    ShowMessage('직종을 선택하십시요!');
    DBLCBox005.SetFocus;
    Exit;
  end;

  if  Combx_Sex.Text = '' then
  begin
    ShowMessage('남녀구분을 선택하십시요!');
    Combx_Sex.SetFocus;
    Exit;
  end;

  if  DBLCBox099.Text = '' then
  begin
    ShowMessage('소속부서를 선택하십시요!');
    DBLCBox099.SetFocus;
    Exit;
  end;

  Sum_capa := 0;

  if CDSet_GAEDCHAT.Modified then
  begin
     ShowMessage('교육과정의 변경사항을 저장하신후 작업해 주세요!');
     Exit;
  end
  else
  begin
    Try
      Screen.Cursor := crHourGlass;

      CDSet_GAEDCAPT.First;
      While Not(CDSet_GAEDCAPT.EOF) Do begin
        Sum_capa := Sum_capa + CDSet_GAEDCAPT.FieldByName('EDU_CAPA').Asinteger;
        CDSet_GAEDCAPT.Next;
      end;

      Sum_capa := Sum_capa + SpinEd_capa.Value;

      if Sum_capa > CDSet_GAEDCHAT.FieldByName('T_EDU_CAPA').AsInteger then
      begin
        MessageDlg('교육정원의 합은 총교육정원 보다 많을수 없습니다.',mtInformation,[mbOk], 0);
        SpinEd_capa.SetFocus;
        exit;
      end;

      KeyValue := VarArrayOf([CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').Value, CDSet_GAEDCHAT.FieldByName('EDU_YR').Value,
                             CDSet_GAEDCHAT.FieldByName('EDU_ORD_NUM').Value, DBLCBox005.KeyValue, sGubun,
                             DBLCBox007.KeyValue, DBLCBox099.KeyValue, DBLCBox009.KeyValue]);

      if CDSet_Chk2.Locate('EDU_CRSE_CD;EDU_YR;EDU_ORD_NUM;JOBTYPE_CD;SEX;POSRK_CD;BLNDEPT;JOB_CD', KeyValue, []) then
      begin
        ShowMessage('이미 데이터가 존재합니다.');
        exit;
      end;

      CDSet_GAEDCAPT.Append;

      //콤보박스의 내용을 이용하여 코드화한다.
      if Combx_Sex.Text = '남' then
        sGubun := '1'
      else if Combx_Sex.Text = '여' then
        sGubun := '2'
      else
        sGubun := '3';

    // 새로운 레코드를 생성한다.
      CDSet_GAEDCAPT.FieldByName('EDU_CRSE_CD').Value := CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').Value;
      CDSet_GAEDCAPT.FieldByName('EDU_YR').Value      := CDSet_GAEDCHAT.FieldByName('EDU_YR').Value;
      CDSet_GAEDCAPT.FieldByName('EDU_ORD_NUM').Value := CDSet_GAEDCHAT.FieldByName('EDU_ORD_NUM').Value;
      CDSet_GAEDCAPT.FieldByName('JOBTYPE_CD').Value  := DBLCBox005.KeyValue;
      CDSet_GAEDCAPT.FieldByName('SEX').Value         := sGubun;

      if DBLCBox007.Text <> '' then
        CDSet_GAEDCAPT.FieldByName('POSRK_CD').Value := DBLCBox007.KeyValue;
      if DBLCBox099.Text <> '' then
        CDSet_GAEDCAPT.FieldByName('BLNDEPT').Value  := DBLCBox099.KeyValue;
      if DBLCBox009.Text <> '' then
        CDSet_GAEDCAPT.FieldByName('JOB_CD').Value   := DBLCBox009.KeyValue;

      CDSet_GAEDCAPT.FieldByName('EDU_CAPA').Value   := StrToInt(SpinEd_capa.Text);
      CDSet_GAEDCAPT.FieldByName('ATT_NUM').Value    := StrToInt(SpinEd_att.Text);

      CDSet_GAEDCAPT.Post;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA4200S.CDSet_GAEDCHATAfterScroll(DataSet: TDataSet);
var
  sString : String;
begin
  Try
    Screen.Cursor :=  crHourglass;

    if DBGridEH1.Fields[3].Text <> '' then
       SpinEd_Chasu.Text := DBGridEH1.Fields[3].Text;
    if DBGridEH1.Fields[6].Text <> '' then
       SpinEdit3.Text := DBGridEH1.Fields[6].Text;
    if DBGridEH1.Fields[7].Text <> '' then
       SpinEdit4.Text := DBGridEH1.Fields[7].Text;
    if DBGridEH1.Fields[10].Text <> '' then
       SpinEdit5.Text := DBGridEH1.Fields[10].Text;
    if DBGridEH1.Fields[4].Text <> '' then
       DateTimePicker2.Date := StrToDate2(DBGridEH1.Fields[4].Text);
    if DBGridEH1.Fields[5].Text <> '' then
       DateTimePicker3.Date := StrToDate2(DBGridEH1.Fields[5].Text);

    if CDSet_GAEDCHAT.Active then
    begin
      //-------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAEDCAPT01					|
      //	Description	: 교육정원테이블을 조회한다.				|
      //	Relational Table: GAEDCAPT						|
      //-------------------------------------------------------------------------
       CDSet_GAEDCAPT.Close;
       CDSet_GAEDCAPT.SQL.Clear;

       sString := ' SELECT * FROM GAEDCAPT ';
       
       if CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').AsString <> '' then
         sString := sString + ' WHERE EDU_CRSE_CD = ''' + CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').AsString + ''' '
       else
       begin
         if DBLCBox_edu.Text <> '' then
           sString := sString + ' WHERE EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' '
         else

       end;

       if CDSet_GAEDCHAT.FieldByName('EDU_YR').AsString <> '' then
         sString := sString + ' AND EDU_YR = ''' + CDSet_GAEDCHAT.FieldByName('EDU_YR').AsString + ''' '
       else
         sString := sString + ' AND EDU_YR = ''' + SpinEd_Yr.Text + ''' ';

       if CDSet_GAEDCHAT.FieldByName('EDU_YR').AsString <> '' then
         sString := sString + 'AND EDU_ORD_NUM = ' + CDSet_GAEDCHAT.FieldByName('EDU_ORD_NUM').AsString + ' ';

       CDSet_GAEDCAPT.SQL.Text := sString;
       CDSet_GAEDCAPT.Open;

       if CDSet_GAEDCAPT.Active then
          CDSet_Chk2.Clone(CDSet_GAEDCAPT);
    end;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4200S.bbt_saveClick(Sender: TObject);
begin
   if CDSet_GAEDCHAT.IsEmpty then exit;

   if ( CDSet_GAEDCHAT.State in [dsEdit,dsInsert] )  then
   begin
     CDSet_GAEDCHAT.Post;
     ShowMessage('저장하였습니다.');
   end;
end;

procedure TGA4200S.bbt_deleteClick(Sender: TObject);
begin
  if (CDSet_GAEDCHAT.IsEmpty) then exit;

  Try
    Screen.Cursor :=  crHourglass;

    if CDSet_GAEDCHAT.RecordCount > 0 then

       if CDSet_GAEDCAPT.RecordCount > 0 then
       //교육정원테이블에 레코드가 존재하면 Error를 표시하고 빠져나옴.
       begin
          ShowMessage('교육정원 테이블에 레코드가 존재합니다.' + #13
                    + '교육과정을 삭제하시려면 교육정원의 레코드를' + #13
                    + '삭제하신후 삭제하시기 바랍니다.' );
          Exit;
       end
       else
       begin
         case MessageDlg('삭제하시겠습니까?', mtConfirmation,
                [mbYes, mbNo], 0) of
              mrYes :
              begin
                CDSet_GAEDCHAT.Delete;
                CDSet_Chk1.Clone(CDSet_GAEDCHAT)
              end
         end;
       end;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4200S.bbt_inputClick(Sender: TObject);
begin
  if Not CDSet_GAEDCHAT.Active then
  begin
    ShowMessage('조회를 먼저 하십시오. !');
    exit;
  end;

  if  DBLCBox037.Text = '' then
  begin
    ShowMessage('교육구분을 선택하십시요!');
    DBLCBox037.SetFocus;
    Exit;
  end;

  if  DBLCBox_edu.Text = '' then
  begin
    ShowMessage('교육과정을 선택하십시요!');
    DBLCBox_edu.SetFocus;
    Exit;
  end;


  //추가작업시 초기값을 입력한다.
  CDSet_GAEDCHAT.Append;
  CDSet_GAEDCHAT.FieldByName('EDU_CLS_CD').Value  := DBLCBox037.KeyValue;
  CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').Value := DBLCBox_edu.KeyValue;
  CDSet_GAEDCHAT.FieldByName('EDU_YR').Value      := SpinEd_Yr.Text;
  //SpinEd_Chasu
  CDSet_GAEDCHAT.FieldByName('EDU_ORD_NUM').Value := SpinEd_Chasu.Value;
  //CDSet_GAEDCHAT.FieldByName('EDU_ORD_NUM').Value := CDSet_GAEDCHAT.RecordCount + 1 ;
  CDSet_GAEDCHAT.FieldByName('T_EDU_CAPA').Value  := IntToStr(0);
  CDSet_GAEDCHAT.FieldByName('T_ATT_NUM').Value   := IntToStr(0);
  CDSet_GAEDCHAT.FieldByName('EDU_TIM').Value     := IntToStr(0);
  CDSet_GAEDCHAT.FieldByName('EDU_SDTE').Value    := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet_GAEDCHAT.FieldByName('EDU_EDTE').Value    := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

end;

procedure TGA4200S.bbt_delClick(Sender: TObject);
begin
   // 선택된 Record가 1이상 존재할 경우에만 삭제하도록 설정.
   if (CDSet_GAEDCHAT.RecordCount > 0) and
      (CDSet_GAEDCAPT.RecordCount > 0) then
   begin
      CDSet_GAEDCAPT.Delete;
      CDSet_Chk2.Clone(CDSet_GAEDCAPT);            
      ShowMessage('삭제되었습니다.');
   end;
end;

procedure TGA4200S.DateTimePicker2Change(Sender: TObject);
begin
      CDSet_GAEDCHAT.Edit;
      DBGridEH1.Fields[4].Text :=
         DateToStr2(DateTimePicker2.Date);
end;

procedure TGA4200S.DateTimePicker3Change(Sender: TObject);
begin
   if DateTimePicker3.Date < DateTimePicker2.Date then
   begin
      DateTimePicker3.Date := StrToDate2(CDSet_GAEDCHAT.FieldByName('EDU_EDTE').AsString);
      DateTimePicker3.SetFocus;
      Exit;
   end;
      CDSet_GAEDCHAT.Edit;
      DBGridEH1.Fields[5].Text :=
         DateToStr2(DateTimePicker3.Date);
end;

procedure TGA4200S.SpinEdit5Exit(Sender: TObject);
begin
  if CDSet_GAEDCHAT.Active then
  begin
    CDSet_GAEDCHAT.Edit;
    DBGridEH1.Fields[10].Text := SpinEdit5.Text;
  end;
end;

procedure TGA4200S.CDSet_GAEDCAPTAfterOpen(DataSet: TDataSet);
begin
   CDSet_Chk2.Active := False;
   CDSet_Chk2.Clone(CDSet_GAEDCAPT);
   CDSet_Chk2.Active := True;
end;

procedure TGA4200S.SpinEdit3Exit(Sender: TObject);
begin
  if CDSet_GAEDCHAT.Active then
   begin
      CDSet_GAEDCHAT.Edit;
      DBGridEH1.Fields[6].Text := SpinEdit3.Text;
   end;

end;

procedure TGA4200S.SpinEdit4Exit(Sender: TObject);
begin
  if CDSet_GAEDCHAT.Active then
   begin
      CDSet_GAEDCHAT.Edit;
      DBGridEH1.Fields[7].Text := SpinEdit4.Text;
   end;
end;

procedure TGA4200S.CDSet_GAEDCHATAfterOpen(DataSet: TDataSet);
begin
   CDSet_Chk1.Active := False;
   CDSet_Chk1.Clone(CDSet_GAEDCHAT);
   CDSet_Chk1.Active := True;
    if CDSet_GAEDCHAT.RecordCount > 0 then
    begin
      bbt_delete.Enabled := True;
      bbt_save.Enabled := True;
    end
    else
    begin
      bbt_delete.Enabled := False;
      bbt_save.Enabled := False;
    end;
end;

procedure TGA4200S.CDSet_GAEDCHATBeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
   if CDSet_GAEDCHAT.State = dsInsert then
   begin
      if CDSet_Chk1.Locate('EDU_CRSE_CD;EDU_YR;EDU_ORD_NUM', VarArrayOf(
                           [CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').Value,
                           CDSet_GAEDCHAT.FieldByName('EDU_YR').Value,
                           CDSet_GAEDCHAT.FieldByName('EDU_ORD_NUM').Value]), []) then
      begin
         ShowMessage('교육과정이 이미 존재합니다.');
         sError := 'X';
      end
      else begin
         sError := '';
      end;

      //추가할 교육과정의 교육시작일이 이전에 존재했던 교육과정의 종료일
      //보다 큰지를 비교하고 작으면 Error처리한다.
      CDSet_Chk1.First;
      While Not CDSet_Chk1.EOF do
      begin
        if (CDSet_GAEDCHAT.FieldByName('EDU_SDTE').Value >= CDSet_Chk1.FieldByName('EDU_SDTE').Value) and
         (CDSet_GAEDCHAT.FieldByName('EDU_SDTE').Value <= CDSet_Chk1.FieldByName('EDU_EDTE').Value) then
        begin
          Showmessage('다른차수와 교육기간이 겹칩니다.');
          DateTimePicker2.Setfocus;
          Abort;
          Exit;
        end;
        CDSet_Chk1.Next;
      end;
      if CDSet_GAEDCHAT.FieldByName('EDU_SDTE').Value > CDSet_GAEDCHAT.FieldByName('EDU_EDTE').Value then
      begin
        Showmessage('교육종료일이 부적절합니다.');
        DateTimePicker3.Setfocus;
        Abort;
        Exit;
      end;
   end;

  try
    Screen.Cursor := crHourGlass;
    
    CDSet_GAEDCHAT.FieldByName('EDU_CLS_CD').Value  := DBLCBox037.KeyValue;
    CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').Value := DBLCBox_edu.KeyValue;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet_GAEDCHAT.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet_GAEDCHAT.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet_GAEDCHAT.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet_GAEDCHAT,'GAEDCHAT')
    else if CDSet_GAEDCHAT.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet_GAEDCHAT,'GAEDCHAT');

    if iResult <> 'OK' then CDSet_GAEDCHAT.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4200S.DBEd_BUDChange(Sender: TObject);
Var
   sBud , sMony_Real: String;
begin
   if DBEd_BUD.text = '' then
      sBud := '0'
   else
      sBud := DBEd_BUD.text;
   if DBEd_MONY_REAL.text = '' then
      sMony_Real := '0'
   else
      sMony_Real := DBEd_MONY_REAL.text;

   While Pos(',',sBud) > 0  do
      Delete(sBud,Pos(',',sBud),1);
   While Pos(',',sMony_Real) > 0  do
      Delete(sMony_Real,Pos(',',sMony_Real),1);

   NumEdit1.Value := StrToFloat(sBud)
                     - StrToFloat(sMony_Real);
end;

procedure TGA4200S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox005.KeyValue := '';
end;

procedure TGA4200S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox099.KeyValue := '';
end;

procedure TGA4200S.DBLCBox007KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox007.KeyValue := '';
end;

procedure TGA4200S.DBLCBox009KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox009.KeyValue := '';
end;

procedure TGA4200S.bbt_clearClick(Sender: TObject);
begin
  DBLCBox005.KeyValue := '';
  Combx_Sex.ItemIndex := 0; //default는 남
  DBLCBox099.KeyValue := '';
  DBLCBox007.KeyValue := '';
  DBLCBox009.KeyValue := '';
  SpinEd_capa.Value := 0;
end;

procedure TGA4200S.CDSet_GAEDCAPTCalcFields(DataSet: TDataSet);
begin
  if CDSet_GAEDCAPT.FieldByName('SEX').AsString = '1' then
    CDSet_GAEDCAPT.FieldByName('CcSEX').AsString := '남'
  else if CDSet_GAEDCAPT.FieldByName('SEX').AsString = '2' then
    CDSet_GAEDCAPT.FieldByName('CcSEX').AsString := '여'
  else if CDSet_GAEDCAPT.FieldByName('SEX').AsString = '3' then
    CDSet_GAEDCAPT.FieldByName('CcSEX').AsString := '전체';
end;

procedure TGA4200S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA4200S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;
    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA4200S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA4200S.CDSet_GAEDCHATBeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet_GAEDCHAT,'GAEDCHAT');

    if iResult <> 'OK' then CDSet_GAEDCHAT.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4200S.DBLCBox037Click(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor :=  crHourglass;

    if DBLCBox037.Text <> '' then
    begin
       //교육과정명을 변경하기위해 데이터셋을 닫는다.
       CDSet_edu.Close;
       CDSet_edu.SQL.Clear;
       sString := ' SELECT '
                 +'     EDU_CRSE_CD, '	   //*교육과정코드*/
                 +'     EDU_CRSE_NM, '	   //*교육과정명*/
                 +'     EDU_CLS_CD,	 '	   //*교육구분코드*//*교육내용*/
                 +'     EDU_CTNT,    '
                 +'     EDU_PTS,		 '    //*교육평점*/
                 +'     PERSN_CON,	 '	   //*교육대상자*/
                 +'     NEC_CLS,		 '    //*필수선택구분*/
                 +'     REGDTE,		   '    //*등록일자*/
                 +'     CHA_DTE,		 '    //*변경일자*/
                 +'     YN_YN,		   '    //*부서장승인필요여부*//*재교육가능여부*/
                 +'     RE_YN        '
                 +' FROM GAEDCURT    '
                 +' WHERE EDU_CLS_CD LIKE ''' + DBLCBox037.KeyValue + ''' ';

       CDSet_edu.SQL.Text := sString;
       CDSet_edu.Open;
    end;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4200S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet_GAEDCHAT.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label24.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet_GAEDCHAT do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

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
    CDSet_GAEDCHAT.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4200S.CDSet_GAEDCAPTBeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet_GAEDCAPT.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet_GAEDCAPT.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;
{
    if CDSet_GAEDCAPT.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet_GAEDCAPT,'GAEDCAPT')
    else if CDSet_GAEDCAPT.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet_GAEDCAPT,'GAEDCAPT');

    if iResult <> 'OK' then CDSet_GAEDCAPT.Cancel;
}
  finally
    Screen.Cursor :=  crDefault;
  end;
end;



procedure TGA4200S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
  end;
end;

procedure TGA4200S.CDSet_GAEDCHATAfterEdit(DataSet: TDataSet);
begin
  CDSet_GAEDCHAT.FieldByName('EDU_CLS_CD').Value  := DBLCBox037.KeyValue;
  CDSet_GAEDCHAT.FieldByName('EDU_CRSE_CD').Value := DBLCBox_edu.KeyValue;
end;

procedure TGA4200S.DS_GAEDCHATStateChange(Sender: TObject);
begin
  if CDSet_GAEDCHAT.State in [DsEdit,DsInsert] then
    bbt_save.Enabled := True
  else
    bbt_save.Enabled := False;
end;

procedure TGA4200S.DS_GAEDCHATDataChange(Sender: TObject; Field: TField);
begin
  if CDSet_GAEDCHAT.State in [DsEdit,DsInsert] then
    bbt_save.Enabled := True
  else
    bbt_save.Enabled := False;
end;

procedure TGA4200S.SpinEd_ChasuChange(Sender: TObject);
begin
  if CDSet_GAEDCHAT.State in [DsEdit,DsInsert] then
  begin
      CDSet_GAEDCHAT.Edit;
      DBGridEH1.Fields[3].Text := SpinEd_Chasu.Text;
  end;
end;

procedure TGA4200S.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ( key = #13 ) then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
      //key := #0;
    end;
end;

end.
