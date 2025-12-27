//------------------------------------------------------------------------------
// 프로그램명 : 교육성적관리(GA4350S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4350T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Spin, Mask, DBGridEH,
  DBCtrls, Db, DBClient, Variants, ADODB, Excels, ComCtrls;

type
  TGA4350S = class(TForm)
    DS_GAEDUSAT: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBLCBox037: TDBLookupComboBox;
    DBLCBox_edu: TDBLookupComboBox;
    SpinEd_Yr: TSpinEdit;
    SpinEd_Chasu: TSpinEdit;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    GroupBox2: TGroupBox;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    DBGridEH1: TDBGridEH;
    bbt_input: TBitBtn;
    bbt_register: TBitBtn;
    Label10: TLabel;
    Label14: TLabel;
    Label5: TLabel;
    DS_INSA: TDataSource;
    DS1: TDataSource;
    Panel5: TPanel;
    Panel1: TPanel;
    gbx_3401B: TGroupBox;
    Label6: TLabel;
    Label13: TLabel;
    Label7: TLabel;
    Label15: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq3: TPanel;
    cbx_Dept_cd: TCheckBox;
    cbx_Posrk_cd: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq2: TPanel;
    Panel4: TPanel;
    SaveDialog1: TSaveDialog;
    BitBtn2: TBitBtn;
    CDSet_edu: TADOQuery;
    CDSet_eduEDU_CRSE_CD: TStringField;
    CDSet_eduEDU_CRSE_NM: TStringField;
    DS_edu: TDataSource;
    CDSet1: TADOQuery;
    CDSetChk: TADOQuery;
    CDSet_GAEDUSAT: TADOQuery;
    CDSet_Chk: TADOQuery;
    CDSet_INSA: TADOQuery;
    CDSet_GAEDUSATCa_NO: TIntegerField;
    CDSet_GAEDUSATLu_JOBTYPE_CD: TStringField;
    CDSet_GAEDUSATLu_POSRK_CD: TStringField;
    CDSet_GAEDUSATEDU_CRSE_CD: TStringField;
    CDSet_GAEDUSATEDU_YR: TStringField;
    CDSet_GAEDUSATEDU_ORD_NUM: TIntegerField;
    CDSet_GAEDUSATID: TStringField;
    CDSet_GAEDUSATATT_PTS: TFloatField;
    CDSet_GAEDUSATATT: TFloatField;
    CDSet_GAEDUSATTEST_PTS: TFloatField;
    CDSet_GAEDUSATCOMP_YN: TStringField;
    CDSet_GAEDUSATEDU_PTS: TFloatField;
    CDSet_GAEDUSATJOBTYPE_CD: TStringField;
    CDSet_GAEDUSATPOSRK_CD: TStringField;
    CDSet_GAEDUSATDEPT_CD: TStringField;
    CDSet_GAEDUSATLu_DEPT_CD: TStringField;
    CDSet_GAEDUSATNM: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1ID: TStringField;
    CDSet1REQ_DTETM: TStringField;
    CDSet1WORDER: TIntegerField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1EDU_APPR_YN: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1Ca_Sex: TStringField;
    CDSetChkID: TStringField;
    CDSetChkEDU_APPR_YN: TStringField;
    CDSet_ChkLu_JOBTYPE_CD: TStringField;
    CDSet_ChkLu_POSRK_CD: TStringField;
    CDSet_ChkEDU_CRSE_CD: TStringField;
    CDSet_ChkEDU_YR: TStringField;
    CDSet_ChkEDU_ORD_NUM: TIntegerField;
    CDSet_ChkID: TStringField;
    CDSet_ChkATT_PTS: TFloatField;
    CDSet_ChkATT: TFloatField;
    CDSet_ChkTEST_PTS: TFloatField;
    CDSet_ChkCOMP_YN: TStringField;
    CDSet_ChkEDU_PTS: TFloatField;
    CDSet_ChkJOBTYPE_CD: TStringField;
    CDSet_ChkPOSRK_CD: TStringField;
    CDSet_ChkDEPT_CD: TStringField;
    CDSet_ChkNM: TStringField;
    CDSet_INSALu_DEPT_CD: TStringField;
    CDSet_INSALu_JOBTYPE_CD: TStringField;
    CDSet_INSALu_POSRK_CD: TStringField;
    CDSet_INSAID: TStringField;
    CDSet_INSANM: TStringField;
    CDSet_INSAJOBTYPE_CD: TStringField;
    CDSet_INSAPOSRK_CD: TStringField;
    CDSet_INSADEPT_CD: TStringField;
    CDSet_INSASSN: TStringField;
    CDSet_INSAJOB_CD: TStringField;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
    CDSet037ETC: TStringField;
    CDSet037SORT: TBCDField;
    CDSet037YN: TStringField;
    DS037: TDataSource;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    Label8: TLabel;
    ed_NAME: TEdit;
    Label9: TLabel;
    ed_ID: TEdit;
    ed_DEPT_NM: TStaticText;
    ed_POSRK_NM: TStaticText;
    ed_JOBTYPE_NM: TStaticText;
    CDSet_GAEDUSATEDIT_DTE: TStringField;
    CDSet_GAEDUSATEDIT_ID: TStringField;
    CDSet_GAEDUSATCONFER: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure DS037DataChange(Sender: TObject; Field: TField);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_registerClick(Sender: TObject);
    procedure CDSet_GAEDUSATBeforePost(DataSet: TDataSet);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure CDSet_GAEDUSATCalcFields(DataSet: TDataSet);
    procedure btn_EXCELClick(Sender: TObject);
    procedure ed_NAMEChange(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SeqCaption, SeqName, Index_String : String;  {출력순서를 받기위한 변수}
  public
    { Public declarations }
  end;

var
  GA4350S: TGA4350S;
  sCheck: String;
  sTemp_ID: String;
  sKey: String;
  bInput:integer;

implementation

uses
    GA1001T,
    GADMCOT,
    PCLASS2,
    mUtils
    ;


{$R *.DFM}

procedure TGA4350S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4350S := nil;
   Action := caFree;
end;

procedure TGA4350S.bbt_closeClick(Sender: TObject);
begin
   GA4350S.Close;
end;

procedure TGA4350S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    //교육구분명과 코드를 선택하여 가져온다.
    CDSet037.Active := False;
    CDSet037.Active := True;

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet009.Active := False;
      CDSet009.Active := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA4350S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  with CDSet_GAEDUSAT do
    if ( State in [dsEdit, dsInsert] ) then
       case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
          mrYes : Post;

          mrCancel : Exit;
        end;


  Try
    Screen.Cursor :=  crHourglass;

    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDUSAT01					|
    //	Description	: 교육사항테이블을 조회한다.				|
    //	Relational Table: GAEDUSAT						|
    //---------------------------------------------------------------------------
    // 교육사항에 대한 데이터를 교육과정코드와 년도,차수를 이용하여 조회한다.
    CDSet_GAEDUSAT.Close;
    CDSet_GAEDUSAT.SQL.Clear;

    sString := ' Select A.*, B.NM NM '
              +' From GAEDUSAT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.EDU_YR	    = ''' + SpinEd_Yr.Text + ''' '
              +' AND A.EDU_ORD_NUM = ' + SpinEd_Chasu.Text + ' ';

    if DBLCBox_edu.Text <> '' then
      sString := sString + ' AND A.EDU_CRSE_CD LIKE  ''' + DBLCBox_edu.KeyValue + ''' ';

    if Index_String <> '' then
      sString := sString +' ORDER BY ' + Index_String;

    CDSet_GAEDUSAT.SQL.Text := sString;
    CDSet_GAEDUSAT.Open;

    if CDSet_GAEDUSAT.IsEmpty then
    begin
      ShowMessage('조회결과가 없습니다');
      Exit;
    end;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4350S.bbt_deleteClick(Sender: TObject);
begin
   if (CDSet_GAEDUSAT.Active) and (CDSet_GAEDUSAT.RecordCount > 0) then
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
         mrYes :
         begin
            CDSet_GAEDUSAT.Delete;
            CDSet_Chk.Clone(CDSet_GAEDUSAT);
         end;
      end;
end;

procedure TGA4350S.bbt_saveClick(Sender: TObject);
begin
   if ( CDSet_GAEDUSAT.State in [dsEdit, dsInsert] ) then
   begin
     CDSet_GAEDUSAT.Post;
     ShowMessage('저장되었습니다');
     exit;
   end;
end;

procedure TGA4350S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet_GAEDUSAT do
      if ( State in [dsEdit, dsInsert] ) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
            mrYes   : Post;
            mrCancel: CanClose := False;
         end;
end;

procedure TGA4350S.DS037DataChange(Sender: TObject; Field: TField);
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

procedure TGA4350S.bbt_inputClick(Sender: TObject);
var
  sString : String;
begin
  if ed_ID.Text = '' then
  begin
    ShowMessage('대상자를 지정하십시오.!');
    ed_NAME.SetFocus;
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

  if CDSet_GAEDUSAT.Locate('ID', ed_ID.Text, []) then
  begin
    Showmessage('교육생이 이미 존재 합니다.');
    ed_NAME.SetFocus;
    Exit;
  end;

  CDSet_INSA.Close;
  CDSet_INSA.SQL.Clear;
  sString := ' SELECT * FROM GAINSAMT '
            +' WHERE ID = ''' + ed_ID.Text + ''' ';
  CDSet_INSA.SQL.Text := sString;
  CDSet_INSA.Open;

  if CDSet_INSA.IsEmpty then
    exit;

  CDSet_GAEDUSAT.Append;

  CDSet_GAEDUSAT.FieldByName('EDU_CRSE_CD').Value := DBLCBox_edu.KeyValue;
  CDSet_GAEDUSAT.FieldByName('EDU_YR').Value      := SpinEd_Yr.Text;
  CDSet_GAEDUSAT.FieldByName('EDU_ORD_NUM').Value := SpinEd_Chasu.Value;
  CDSet_GAEDUSAT.FieldByName('ID').Value          := ed_ID.Text;

  CDSet_GAEDUSAT.FieldByName('NM').Value          := CDSet_INSA.FieldByName('NM').Value;
  CDSet_GAEDUSAT.FieldByName('JOBTYPE_CD').Value  := CDSet_INSA.FieldByName('JOBTYPE_CD').Value;
  CDSet_GAEDUSAT.FieldByName('POSRK_CD').Value    := CDSet_INSA.FieldByName('POSRK_CD').Value;
  CDSet_GAEDUSAT.FieldByName('DEPT_CD').Value     := CDSet_INSA.FieldByName('DEPT_CD').Value;

  ed_NAME.Clear;
end;

procedure TGA4350S.bbt_registerClick(Sender: TObject);
var
  sString : String;
begin
  bInput := 1;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    //----------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDAPPT06					|
    //	Description	: 교육 성적관리 화면에서 교육승인된  인원조회		|
    //	Relational Table: GAEDAPPT,GAINSAMT					|
    //----------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' Select A.*, '
              +'    B.NM            NM,         '
              +'    B.SSN           SSN,        '
              +'    B.JOBTYPE_CD    JOBTYPE_CD, '
              +'    B.POSRK_CD      POSRK_CD,   '
              +'    B.JOB_CD        JOB_CD,     '
              +'    B.DEPT_CD       DEPT_CD,    '
              +'    B.INTEL         INTEL       '
              +' From GAEDAPPT A, GAINSAMT B    '
              +' Where A.ID      = B.ID '
              +' AND A.EDU_YR	= ''' + SpinEd_Yr.Text + ''' '
              +' AND A.EDU_ORD_NUM  = ' + SpinEd_Chasu.Text + ' '
              +' AND A.APPR_YN	= ''Y'' '
              +' AND A.EDU_APPR_YN  = ''Y'' ';
    if DBLCBox_edu.Text <> '' then
      sString := sString + ' AND A.EDU_CRSE_CD 	= ''' + DBLCBox_edu.KeyValue + ''' ';

    sString := sString + ' AND A.ID IN ';
    sString := sString + ' ( SELECT ID FROM GAINSAMT ';
    sString := sString + ' WHERE 1 =1 )';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet_GAEDUSAT.State = dsInActive then
      CDSet_GAEDUSAT.Open;

    CDset_Chk.Close;
    CDset_Chk.SQL.Clear;
    sString := '';
    sString := ' Select A.*, B.NM NM '
              +' From GAEDUSAT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.EDU_YR	    = ''' + SpinEd_Yr.Text + ''' '
              +' AND A.EDU_ORD_NUM = ' + SpinEd_Chasu.Text + ' ';

    if DBLCBox_edu.Text <> '' then
      sString := sString + ' AND A.EDU_CRSE_CD LIKE  ''' + DBLCBox_edu.KeyValue + ''' ';

    if Index_String <> '' then
      sString := sString +' ORDER BY ' + Index_String;

    CDset_Chk.SQL.Text := sString;
    CDset_Chk.Open;
{
    if CDset_Chk.Active = False then
      CDset_Chk.Active := True;
}
    CDSet1.First;
    While Not CDSet1.EOF Do
    begin
      CDSet_GAEDUSAT.Append;

      CDSet_GAEDUSAT.FieldByName('EDU_CRSE_CD').Value := CDSet1.FieldByName('EDU_CRSE_CD').Value;
      CDSet_GAEDUSAT.FieldByName('EDU_YR').Value      := CDSet1.FieldByName('EDU_YR').Value;
      CDSet_GAEDUSAT.FieldByName('EDU_ORD_NUM').Value := CDSet1.FieldByName('EDU_ORD_NUM').Value;
      CDSet_GAEDUSAT.FieldByName('ID').Value          := CDSet1.FieldByName('ID').Value;

      sString := '';
      CDSet_INSA.Close;
      CDSet_INSA.SQL.Clear;
      sString := ' SELECT * FROM GAINSAMT '
                +' WHERE ID = ''' + CDSet_GAEDUSAT.FieldByName('ID').Value + ''' ';
      CDSet_INSA.SQL.Text := sString;
      CDSet_INSA.Open;

      CDSet_GAEDUSAT.FieldByName('NM').Value         := CDSet_INSA.FieldByName('NM').Value;
      CDSet_GAEDUSAT.FieldByName('JOBTYPE_CD').Value := CDSet_INSA.FieldByName('JOBTYPE_CD').Value;
      CDSet_GAEDUSAT.FieldByName('POSRK_CD').Value   := CDSet_INSA.FieldByName('POSRK_CD').Value;
      CDSet_GAEDUSAT.FieldByName('DEPT_CD').Value    := CDSet_Insa.FieldByName('DEPT_CD').Value;

      CDSet1.Next;

      if CDSet_GAEDUSAT.UpdateStatus = usInserted then
      begin
         //레코드를 추가할경우 ID를 체크한다.
         if CDset_Chk.Locate('ID', CDSet_GAEDUSAT.FieldByName('ID').AsString, []) then
         begin
           CDSet_GAEDUSAT.Delete;
         //  Exit;
         end;
      end;

      CDSet_Chk.Clone(CDSet_GAEDUSAT);
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4350S.CDSet_GAEDUSATBeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet_GAEDUSAT.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet_GAEDUSAT.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet_GAEDUSAT.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet_GAEDUSAT,'GAEDUSAT')
    else if CDSet_GAEDUSAT.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet_GAEDUSAT,'GAEDUSAT');

    CDSet_Chk.Clone(CDSet_GAEDUSAT);

    if iResult <> 'OK' then CDSet_GAEDUSAT.Cancel;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4350S.cbx_Dept_cdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;

  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];

  Index_String := '';
  for i :=1 to 4 do
  begin
        if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
             Index_String := Index_String + arr_Pn[i ,2] + ','
        else
             Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGA4350S.BitBtn2Click(Sender: TObject);
begin
  With CDSet_GAEDUSAT do
  begin
    if IsEmpty then
    begin
      ShowMessage('이수 확인할 대상이 없습니다 !');
      Exit;
    end;

    First;
    DisableControls;
    
    while not eof do
    begin
      Edit;
      FieldByName('COMP_YN').AsString := 'Y';
      Next;
    end;

    EnableControls;
  end;

end;

procedure TGA4350S.CDSet_GAEDUSATCalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA4350S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet_GAEDUSAT.IsEmpty then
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
    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet_GAEDUSAT do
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

          if (Fields[iCol].tag = 2) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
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
    CDSet_GAEDUSAT.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;



procedure TGA4350S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
  begin
    ed_ID.Clear;
    ed_DEPT_NM.Caption    := '';
    ed_JOBTYPE_NM.Caption := '';
    ed_POSRK_NM.Caption := '';
  end;
end;

procedure TGA4350S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
  if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
  begin
    Try
      Screen.Cursor := crHourGlass;

      GA1001S := TGA1001S.Create(Self);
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
        GA1001S.Free;
        Exit;
      end;

      //동명이인이 없을경우 조회한다
      if ( GA1001S.CDSetnm.RecordCount = 1 ) then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        ed_DEPT_NM.Caption    := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
        ed_JOBTYPE_NM.Caption := GA1001S.CDSetnm.FieldByName('Lu_JOBTYPE_CD').AsString;
        ed_POSRK_NM.Caption   := GA1001S.CDSetnm.FieldByName('Lu_POSRK_CD').AsString;
        GA1001S.Free;
      end;

      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        ed_DEPT_NM.Caption    := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
        ed_JOBTYPE_NM.Caption := GA1001S.CDSetnm.FieldByName('Lu_JOBTYPE_CD').AsString;
        ed_POSRK_NM.Caption   := GA1001S.CDSetnm.FieldByName('Lu_POSRK_CD').AsString;
        GA1001S.Free;
      end;

//      bbt_findClick(Sender);
      
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;



end.
