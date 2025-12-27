//------------------------------------------------------------------------------
// 프로그램명 : 교육신청자관리(GA4300S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Spin, ComCtrls, Mask,
  DBGridEH, Db, DBClient, DBCtrls, NumEdit, Excels, ADODB;

type
  TGA4300S = class(TForm)
    DS_INSA: TDataSource;
    DS1: TDataSource;
    DSTotal: TDataSource;
    DSJungwon: TDataSource;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBLCBox037: TDBLookupComboBox;
    DBLCBox_edu: TDBLookupComboBox;
    SpinEdYear: TSpinEdit;
    SpinEdChasu: TSpinEdit;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    DBGridEH2: TDBGridEH;
    GroupBox2: TGroupBox;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    DBGridEH1: TDBGridEH;
    Panel5: TPanel;
    Panel1: TPanel;
    SaveDialog1: TSaveDialog;
    BitBtn1: TBitBtn;
    pl_Wait2: TPanel;
    Label5: TLabel;
    Animate1: TAnimate;
    AdvExcel1: TAdvExcel;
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
    DS_edu: TDataSource;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1Ca_Sex: TStringField;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1REQ_DTETM: TStringField;
    CDSet1WORDER: TIntegerField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1EDU_APPR_YN: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSetChk: TADOQuery;
    CDSetChkID: TStringField;
    CDSetChkEDU_APPR_YN: TStringField;
    CDSet_Server: TADOQuery;
    CDSet_INSA: TADOQuery;
    CDSet_INSALu_DEPT_CD: TStringField;
    CDSet_INSALu_JOBTYPE_CD: TStringField;
    CDSet_INSALu_POSRK_CD: TStringField;
    CDSet_INSALu_JOB_CD: TStringField;
    CDSet_INSAID: TStringField;
    CDSet_INSANM: TStringField;
    CDSet_INSASSN: TStringField;
    CDSet_INSAJOBTYPE_CD: TStringField;
    CDSet_INSAPOSRK_CD: TStringField;
    CDSet_INSAJOB_CD: TStringField;
    CDSet_INSADEPT_CD: TStringField;
    CDSet_INSAINTEL: TStringField;
    CDSetJungwon: TADOQuery;
    CDSetJungwonLu_DEPT_CD: TStringField;
    CDSetJungwonLu_JOBTYPE_CD: TStringField;
    CDSetJungwonLu_POSRK_CD: TStringField;
    CDSetJungwonLu_JOB_CD: TStringField;
    CDSetJungwonCa_Sex: TStringField;
    CDSetTotal: TADOQuery;
    CDSetTotalEDU_CRSE_CD: TStringField;
    CDSetTotalEDU_YR: TStringField;
    CDSetTotalEDU_ORD_NUM: TIntegerField;
    CDSetTotalEDU_PLACE: TStringField;
    CDSetTotalEDU_SDTE: TStringField;
    CDSetTotalEDU_EDTE: TStringField;
    CDSetTotalT_EDU_CAPA: TIntegerField;
    Label8: TLabel;
    DBEd_T_EDU_CAPA: TDBEdit;
    NEd_Yes: TNumEdit;
    Label12: TLabel;
    Label6: TLabel;
    ed_NAME: TEdit;
    Label9: TLabel;
    ed_ID: TEdit;
    Label10: TLabel;
    ed_DEPT_NM: TStaticText;
    Label7: TLabel;
    ed_JOBTYPE_NM: TStaticText;
    Label14: TLabel;
    ed_POSRK_NM: TStaticText;
    CDSetJungwonEDU_CRSE_CD: TStringField;
    CDSetJungwonEDU_YR: TStringField;
    CDSetJungwonEDU_ORD_NUM: TIntegerField;
    CDSetJungwonJOBTYPE_CD: TStringField;
    CDSetJungwonSEX: TStringField;
    CDSetJungwonPOSRK_CD: TStringField;
    CDSetJungwonBLNDEPT: TStringField;
    CDSetJungwonJOB_CD: TStringField;
    CDSetJungwonEDU_CAPA: TIntegerField;
    CDSetJungwonATT_NUM: TIntegerField;
    CDSetJungwonEDIT_DTE: TStringField;
    CDSetJungwonEDIT_ID: TStringField;
    CDSetJungwonAPPT_FROM: TStringField;
    CDSetJungwonAPPT_TO: TStringField;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DS037DataChange(Sender: TObject; Field: TField);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_deleteClick(Sender: TObject);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1AfterPost(DataSet: TDataSet);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure CDSet1EDU_APPR_YNChange(Sender: TField);
    procedure CDSetJungwonAfterScroll(DataSet: TDataSet);
    procedure CDSetJungwonCalcFields(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBGridEH2DblClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_NAMEChange(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4300S: TGA4300S;
  sTemp_ID: String;
  sCheck: String;
  sKey: String;

implementation

uses
    GA1001T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA4300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4300S := nil;
   Action := caFree;
end;

procedure TGA4300S.bbt_closeClick(Sender: TObject);
begin
   GA4300S.Close;
end;

procedure TGA4300S.FormShow(Sender: TObject);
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

      CDSet099.Active := False;
      CDSet099.Active := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4300S.DS037DataChange(Sender: TObject; Field: TField);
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

procedure TGA4300S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  //각조회조건이 선택되었는지를 검사한다.
{  if DBLCBox_edu.Text = '' then
  begin
    ShowMessage('교육과정을 선택하세요!');
    Exit;
  end;
}
  Try
    Screen.Cursor := crHourGlass;

    //교육 총인원조회한다.
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDCHAT03					|
    //	Description	: 교육응시를 위해 교육차수테이블을 조회한다.		|
    //	Relational Table: GAEDCHAT						|
    //--------------------------------------------------------------------------
    CDSetTotal.Close;
    CDSetTotal.SQL.Clear;

    sString := ' SELECT          '
              +'    EDU_CRSE_CD, '	   //*교육과정코드*//*Y*/	/*교육년도*/
              +'    EDU_YR,      '
              +'    EDU_ORD_NUM, '
              +'    EDU_PLACE,	 '	   //*교육장소*/
              +'    EDU_SDTE,		 '    //*교육시작일자*/
              +'    EDU_EDTE,		 '    //*교육종료일자*/
              +'    T_EDU_CAPA   '
              +' FROM GAEDCHAT   '
              +' WHERE EDU_YR    = ''' + SpinEdYear.Text + ''' '
              +' AND EDU_ORD_NUM = ' + SpinEdChasu.Text + ' ';

    if DBLCBox_edu.Text <> '' then
      sString := sString +' AND EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' ';

    CDSetTotal.SQL.Text := sString;
    CDSetTotal.Open;

    if CDSetTotal.IsEmpty then
    begin
      ShowMessage('조건에 맞는 데이터가 없습니다.');
      Exit;
    end;

    //교육정원테이블에 레코드가 존재하는지 여부를 검색한다.
//    if (SpinEdYear.Text <> '') and (DBLCBox_edu.Text <> '') then
//    begin
      //교육정원조회
      //--------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAEDCAPT03					|
      //	Description	: 각항목별 교육정원을 조회한다.				|
      //	Relational Table: GAEDCAPT						|
      //--------------------------------------------------------------------------
      sString := '';
      CDSetJungwon.Close;
      CDSetJungwon.SQL.Clear;

      sString := 'SELECT * FROM GAEDCAPT '
               +' WHERE EDU_YR      = ''' + SpinEdYear.Text + ''' '
               +' AND EDU_ORD_NUM = ' + SpinEdChasu.Text + ' ';

      if DBLCBox_edu.Text <> '' then
        sString := sString +' AND EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' ';

      CDSetJungwon.SQL.Text := sString;
      CDSetJungwon.Open;

      //교육정원테이블에 레코드 존재하지않으면
      if CDSetJungwon.IsEmpty then
      begin
        //----------------------------------------------------------------------
        //	RPC Name	: gaa_sel_GAEDAPPT03					|
        //	Description	: 교육신청자관리 화면에서 교육별 인원조회.		|
        //	Relational Table: GAEDAPPT,GAINSAMT					|
        //----------------------------------------------------------------------
        sString := '';
        CDSet1.Close;
        CDSet1.SQL.Clear;

        sString := ' SELECT A.*, '
                  +'    B.NM            NM,          '
                  +'    B.SSN           SSN,         '
                  +'    B.JOBTYPE_CD    JOBTYPE_CD,  '
                  +'    B.POSRK_CD      POSRK_CD,    '
                  +'    B.JOB_CD        JOB_CD,      '
                  +'    B.DEPT_CD       DEPT_CD,     '
                  +'    B.INTEL         INTEL        '
                  +'  FROM GAEDAPPT A, GAINSAMT B    '
                  +'  WHERE A.ID = B.ID              '
                  +'  AND A.EDU_YR	= ''' + SpinEdYear.Text + ''' '
                  +'  AND A.EDU_ORD_NUM  = ' + SpinEdChasu.Text + ' '
                  +'  AND A.APPR_YN	= ''Y'' ';

        if DBLCBox_edu.Text <> '' then
          sString := sString +' AND EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' ';

        sString := sString +' AND A.ID IN ';
        sString := sString +' (SELECT ID FROM GAINSAMT WHERE 1 = 1 )';

        CDSet1.SQL.Text := sString;
        CDSet1.Open;
      end;
//    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4300S.bbt_inputClick(Sender: TObject);
var
  sSex, sString : String;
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

  CDSet_INSA.Close;
  CDSet_INSA.SQL.Clear;

  sString := ' SELECT * FROM GAINSAMT '
            +' WHERE ID = ''' + Trim(ed_ID.Text) + ''' ';

  CDSet_INSA.SQL.Text := sString;
  CDSet_INSA.Open;

  if Not (CDSet_INSA.IsEmpty) then
  begin
    //신청기간내의 교육과정인지를 check한다.
    if GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value > CDSetTotal.FieldByName('EDU_SDTE').Value then
    begin
       ShowMessage('신청기간이 지난 교육과정입니다!');
       Exit;
    end;
    //교육정원테이블을 조회하여 신청가능한 교육과정인지를 체크한다.
    //교육정원테이블에 존재하면 신청자의 부서와 직종,직책,직급,남녀를
    //구분하여 교육과정을 신청할수 있는 조건을 가추었는지를 비교한다.
    if CDSetJungwon.RecordCount > 0 then
    begin
       //먼저 직종코드를 비교한다.
       if (CDSetJungwon.FieldByName('JOBTYPE_CD').Value =
                           CDSet_INSA.FieldByName('JOBTYPE_CD').Value) OR
          ( CDSetJungwon.FieldByName('JOBTYPE_CD').Value = '0000') then
       begin
          //남녀구분을 비교한다.
          sSex := Copy(CDSet_INSA.FieldByName('SSN').AsString,7,1 );
          if (CDSetJungwon.FieldByName('SEX').Value = sSex) or
             (CDSetJungwon.FieldByName('SEX').Value = '3') then
          begin
             //직급코드를 비교한다.
             if (CDSetJungwon.FieldByName('POSRK_CD').Value = CDSet_INSA.FieldByName('POSRK_CD').Value ) or
                (CDSetJungwon.FieldByName('POSRK_CD').Value = '0000') then
             begin
                //소속부서를 비교한다.
                if (CDSetJungwon.FieldByName('BLNDEPT').Value = CDSet_INSA.FieldByName('DEPT_CD').Value ) or
                   (CDSetJungwon.FieldByName('BLNDEPT').Value = '00000') then
                begin
                   //직무를 비교한다.
                   if (CDSetJungwon.FieldByName('JOB_CD').Value = CDSet_INSA.FieldByName('JOB_CD').Value ) or
                      (CDSetJungwon.FieldByName('JOB_CD').Value = '0000') then
                   begin
                      //위의 조건을 모두 만족하면 신청할 수있는 자격이 주어짐.
                   end
                   else begin
                      ShowMessage('이 교육과정은 신청하실 수 없습니다.');
                      Exit;
                   end;
                end
                else begin
                   ShowMessage('이 교육과정은 신청하실 수 없습니다.');
                   Exit;
                end;
             end
             else begin
                ShowMessage('이 교육과정은 신청하실 수 없습니다.');
                Exit;
             end;
          end
          else begin
             ShowMessage('이 교육과정은 신청하실 수 없습니다.');
             Exit;
          end;
       end
       else begin
          ShowMessage('이 교육과정은 신청하실 수 없습니다.');
          Exit;
       end;
    end;
 end;

 Try
   Screen.Cursor := crHourGlass;

   //------------------------------------------------------------------------
   //	RPC Name	: gaa_sel_GAEDAPPT05					|
   //	Description	: 교육 중복 응시를 Check한다.				|
   //	Relational Table: GAEDAPPT						|
   //------------------------------------------------------------------------
   //결재중인 교육신청건인지를 체크한다.
   CDSet_Server.Close;
   CDSet_Server.SQL.Clear;

   sString := ' SELECT          '
             +'    EDU_CRSE_CD, '	   //*교육과정코드*//*Y*/	/*교육년도*/
             +'    EDU_YR,      '
             +'    EDU_ORD_NUM, '	   //*교육차수*/
             +'    ID,	         '    //*개인번호*//*신청일시*/
             +'    REQ_DTETM,   '
             +'    WORDER,		   '    //*대기순위*//*교육승인여부*/
             +'    APPR_YN,	   '    //*부서장 결재여부*/
             +'    APPR_ID,	   '    //*부서장 개인번호*/
             +'    EDU_APPR_YN  '
             +' FROM GAEDAPPT   '
             +' WHERE ID = ''' + Trim(ed_ID.Text) + ''' '
             +' AND EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' '
             +' AND EDU_YR	     = ''' + SpinEdYear.Text + ''' '
             +' AND EDU_ORD_NUM = ' + SpinEdChasu.Text + ' '
             +' AND APPR_YN	= ''N'' ';

   CDSet_Server.SQL.Text := sString;
   CDSet_Server.Open;

   if CDSet_Server.RecordCount > 0 then
   begin
     ShowMessage('부서장 결재중입니다.' );
     Exit;
   end;

   sKey := 'X';

   CDSet1.Append;
   CDSet1.FieldByName('SSN').AsString         := CDSet_INSA.FieldByName('SSN').AsString;
   CDSet1.FieldByName('ID').AsString          := ed_ID.Text;
   CDSet1.FieldByName('EDU_CRSE_CD').AsString := DBLCBox_edu.KeyValue;
   CDSet1.FieldByName('EDU_YR').AsString      := SpinEdYear.Text;
   CDSet1.FieldByName('EDU_ORD_NUM').AsString := SpinEdChasu.Text;
   CDSet1.FieldByName('REQ_DTETM').AsString   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
   //조회한 레코드 수에 + 1을 더한다.
   CDSet1.FieldByName('WORDER').Value      :=  CDSet1.RecordCount + 1;
   CDSet1.FieldByName('APPR_YN').AsString     := 'Y';
   //'APPR_ID'에 System 담당자의 ID를 입력한다.
   //지금은 임의로 '00050'을 입력한다 ---> 수정요함.
   //   CDSet1.FieldByName('APPR_ID').Value := '00050';
   //System관리자가 입력하므로 교육신청시 Default로 교육승인을 입력함.
//   CDSet1.FieldByName('EDU_APPR_YN').Value := '';
   //인사마스타 테이블에서 선택해온 데이터를 대입한다.

   CDSet1.FieldByName('JOBTYPE_CD').AsString := CDSet_INSA.FieldByName('JOBTYPE_CD').AsString;
   showmessage(CDSet1.FieldByName('JOBTYPE_CD').AsString);
   CDSet1.FieldByName('POSRK_CD').AsString   := CDSet_INSA.FieldByName('POSRK_CD').AsString;
   showmessage(CDSet1.FieldByName('POSRK_CD').AsString);
   CDSet1.FieldByName('JOB_CD').AsString     := CDSet_INSA.FieldByName('JOB_CD').AsString;
   showmessage(CDSet1.FieldByName('JOB_CD').AsString);
   CDSet1.FieldByName('DEPT_CD').AsString    := CDSet_INSA.FieldByName('DEPT_CD').AsString;
   showmessage(CDSet1.FieldByName('DEPT_CD').AsString);

   CDSet1.FieldByName('INTEL').AsString      := CDSet_INSA.FieldByName('INTEL').AsString;
   showmessage(CDSet1.FieldByName('INTEL').AsString);
   CDSet1.FieldByName('NM').AsString         := CDSet_INSA.FieldByName('NM').AsString;

   GADMCOS.CDSet_Sysdate.Active := True;
   CDSet1.FieldByName('EDIT_DTE').AsString := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
   CDSet1.FieldByName('EDIT_ID').AsString := s_UserId;
   GADMCOS.CDSet_Sysdate.Active := False;

 finally
   Screen.Cursor := crDefault;
 end;
end;

procedure TGA4300S.bbt_saveClick(Sender: TObject);
var
  i : integer;
begin
  // 변경된 레코드가 존재하면 저장되도록 설정.
  if (CDSet1.State in [dsEdit,dsInsert])  then
  begin
    Try
      Screen.Cursor := crSQLWait;

      CDSet1.First;
      i := 0;
      while not CDSet1.EOF do
      begin
         inc(i);
         CDSet1.Edit;
         CDSet1.FieldByName('WORDER').Value := i;
         CDSet1.Post;
         CDSet1.Next;
      end;

      ShowMessage('저장되었습니다');

    finally
      Screen.Cursor := crArrow;
    end;
  end;
end;

procedure TGA4300S.CDSet1CalcFields(DataSet: TDataSet);
var
   sSex: String;
begin
(*
   if CDSet1.FieldByName('SSN').Value <> '' then
   begin
      sSex := Copy(CDSet1.FieldByName('SSN').AsString,7,1);
      if sSex = '1' then
         CDSet1.FieldByName('Ca_Sex').AsString := '남'
      else
         CDSet1.FieldByName('Ca_Sex').AsString := '여';
   end;
*)   
end;

procedure TGA4300S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  if CDSet1.Active then
  begin
     case MessageDlg('삭제하시겠습니까?', mtConfirmation,
       [mbYes, mbNo], 0) of
        mrYes :
        begin
          CDSet1.Delete;
          CDSetChk.Clone(CDSet1);
        end ;
        mrNo  : exit;
     end;
  end;
end;

procedure TGA4300S.CDSet1AfterOpen(DataSet: TDataSet);
var
   iSu : integer;
begin
   CDSetChk.Clone(CDSet1);
   CDSetChk.Active := True;

   iSu := 0;
   CDSetChk.First;
   while not CDSetChk.EOF do
   begin
      if CDSetChk.FieldByName('EDU_APPR_YN').Value = 'Y' then
         Inc(iSu);
      CDSetChk.Next;
   end;
   NEd_Yes.Value := iSu;
end;

procedure TGA4300S.CDSet1AfterPost(DataSet: TDataSet);
var
  iSu: integer;
begin
   if CDSet1.UpdateStatus = usInserted then
   begin
      //레코드를 추가할경우 ID를 체크한다.
      if CDSetChk.Locate('ID',CDSet1.FieldByName('ID').AsString, []) then
      begin
         ShowMessage('교육생이 이미존재합니다.');
         CDSet1.Delete;
         Exit;
      end;
   end;
   
   CDSetChk.Clone(CDSet1);

   //승인자 수를 알기위해 Loop를 돌린다.
   iSu := 0;
   CDSetChk.First;
   while not CDSetChk.EOF do
   begin
      if CDSetChk.FieldByName('EDU_APPR_YN').Value = 'Y' then
         Inc(iSu);
      CDSetChk.Next;
   end;
   NEd_Yes.Value := iSu;

end;

procedure TGA4300S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  if sKey <> 'X' then //Append모드가 아니면
    Abort             //Abort
  else                //Append모드이면
    sKey := '';
end;

procedure TGA4300S.CDSet1EDU_APPR_YNChange(Sender: TField);
begin
  if CDSet1.State = dsEdit then
     CDSet1.Post;
end;

procedure TGA4300S.CDSetJungwonAfterScroll(DataSet: TDataSet);
var
  sString : String;
begin
   if CDSetJungwon.Active then
   begin
     Try
       Screen.Cursor := crHourGlass;

       CDSet1.Close;
       CDSet1.SQL.Clear;

       sString := ' SELECT A.*, '
                 +'    B.NM            NM,          '
                 +'    B.SSN           SSN,         '
                 +'    B.JOBTYPE_CD    JOBTYPE_CD,  '
                 +'    B.POSRK_CD      POSRK_CD,    '
                 +'    B.JOB_CD        JOB_CD,      '
                 +'    B.DEPT_CD       DEPT_CD,     '
                 +'    B.INTEL         INTEL        '
                 +'  FROM GAEDAPPT A, GAINSAMT B    '
                 +'  WHERE A.ID = B.ID              '
                 +'  AND A.EDU_YR	= ''' + CDSetJungwon.FieldByName('EDU_YR').Value + ''' '
                 +'  AND A.EDU_ORD_NUM  = ' + IntToStr(CDSetJungwon.FieldByName('EDU_ORD_NUM').Value) + ' '
                 +'  AND A.APPR_YN	= ''Y'' ';

       if CDSetJungwon.FieldByName('EDU_CRSE_CD').AsString <> '' then
         sString := sString + ' AND A.EDU_CRSE_CD = ''' + CDSetJungwon.FieldByName('EDU_CRSE_CD').Value + ''' ';

       sString := sString + ' AND A.ID IN ';
       sString := sString + ' (SELECT ID FROM GAINSAMT WHERE 1 = 1 ';

       if CDSetJungwon.FieldByName('BLNDEPT').AsString <> '' then
       begin
         if CDSetJungwon.FieldByName('BLNDEPT').Value <> 'xxxxx' then
           sString := sString + ' AND DEPT_CD = ''' + CDSetJungwon.FieldByName('BLNDEPT').Value + ''' ';
       end;

       if CDSetJungwon.FieldByName('JOBTYPE_CD').AsString <> '' then
       begin
         if CDSetJungwon.FieldByName('JOBTYPE_CD').Value <> 'xxxx' then
           sString := sString + ' AND JOBTYPE_CD = ''' + CDSetJungwon.FieldByName('JOBTYPE_CD').Value + ''' ';
       end;

       if CDSetJungwon.FieldByName('POSRK_CD').AsString <> '' then
       begin
         if CDSetJungwon.FieldByName('POSRK_CD').Value <> 'xxxx' then
           sString := sString + ' AND POSRK_CD = ''' + CDSetJungwon.FieldByName('POSRK_CD').Value + ''' ';
       end;

       if CDSetJungwon.FieldByName('JOB_CD').AsString <> '' then
       begin
         if CDSetJungwon.FieldByName('JOB_CD').Value <> 'xx' then
           sString := sString + ' AND JOB_CD = ''' + CDSetJungwon.FieldByName('JOB_CD').Value + ''' ';
       end;

       if CDSetJungwon.FieldByName('SEX').AsString <> '' then
       begin
         if CDSetJungwon.FieldByName('SEX').AsString <> '3' then
           sString := sString + ' AND SEX_CLS = ''' + CDSetJungwon.FieldByName('SEX').Value + ''') '
         else
           sString := sString + ' )';
       end;

       CDSet1.SQL.Text := sString;
       CDSet1.Open;

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA4300S.CDSetJungwonCalcFields(DataSet: TDataSet);
var
   sSex: String;
begin
  sSex := CDSetJungwon.FieldByName('SEX').Value;

  if sSex = '1' then
     CDSetJungwon.FieldByName('Ca_Sex').Value := '남'
  else if sSex = '2' then
     CDSetJungwon.FieldByName('Ca_Sex').Value := '여'
  else if sSex = '3' then
     CDSetJungwon.FieldByName('Ca_Sex').Value := '전체';

end;

procedure TGA4300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if ( State in [dsEdit, dsInsert] ) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
            mrYes   : Post;
            mrCancel: CanClose := False;
         end;
end;

procedure TGA4300S.DBGridEH2DblClick(Sender: TObject);
var
  sString : String;
begin
  if CDSetJungwon.IsEmpty then exit;

  Try
    Screen.Cursor := crHourGlass;

    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, '
              +'    B.NM            NM,          '
              +'    B.SSN           SSN,         '
              +'    B.JOBTYPE_CD    JOBTYPE_CD,  '
              +'    B.POSRK_CD      POSRK_CD,    '
              +'    B.JOB_CD        JOB_CD,      '
              +'    B.DEPT_CD       DEPT_CD,     '
              +'    B.INTEL         INTEL        '
              +'  FROM GAEDAPPT A, GAINSAMT B    '
              +'  WHERE A.ID = B.ID              '
              +'  AND A.EDU_YR	= ''' + SpinEdYear.Text + ''' '
              +'  AND A.EDU_ORD_NUM  = ' + SpinEdChasu.Text + ' '
              +'  AND A.APPR_YN	= ''Y'' ';

    if DBLCBox_edu.Text <> '' then
      sString := sString + ' AND A.EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' ';

    sString := sString + ' AND A.ID IN ';
    sString := sString + ' (SELECT ID FROM GAINSAMT  WHERE 1 = 1 ';

    if CDSetJungwon.FieldByName('BLNDEPT').AsString <> '' then
    begin
      if CDSetJungwon.FieldByName('BLNDEPT').Value <> 'xxxxx' then
        sString := sString + ' AND DEPT_CD = ''' + CDSetJungwon.FieldByName('BLNDEPT').Value + ''' ';
    end;

    if CDSetJungwon.FieldByName('JOBTYPE_CD').AsString <> '' then
    begin
      if CDSetJungwon.FieldByName('JOBTYPE_CD').Value <> 'xxxx' then
        sString := sString + ' AND JOBTYPE_CD = ''' + CDSetJungwon.FieldByName('JOBTYPE_CD').Value + ''' ';
    end;

    if CDSetJungwon.FieldByName('POSRK_CD').AsString <> '' then
    begin
      if CDSetJungwon.FieldByName('POSRK_CD').Value <> 'xxxx' then
        sString := sString + ' AND POSRK_CD = ''' + CDSetJungwon.FieldByName('POSRK_CD').Value + ''' ';
    end;

    if CDSetJungwon.FieldByName('JOB_CD').AsString <> '' then
    begin
      if CDSetJungwon.FieldByName('JOB_CD').Value <> 'xx' then
        sString := sString + ' AND JOB_CD = ''' + CDSetJungwon.FieldByName('JOB_CD').Value + ''' ';
    end;

    if CDSetJungwon.FieldByName('SEX').AsString <> '' then
    begin
      if CDSetJungwon.FieldByName('SEX').AsString <> '3' then
        sString := sString + ' AND SEX_CLS = ''' + CDSetJungwon.FieldByName('SEX').Value + ''') '
      else
        sString := sString + ' )';
    end;

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4300S.BitBtn1Click(Sender: TObject);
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
    Label5.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '교육구분: '+DBLCBox037.Text
                                 +' 교육과정명: '+ DBLCBox_edu.Text
                                 +' 교육년도: '+SpinEdYear.Text
                                 +' 교육차수: '+SpinEdChasu.Text );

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

procedure TGA4300S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
  begin
    ed_ID.Clear;
    ed_DEPT_NM.Caption    := '';
    ed_JOBTYPE_NM.Caption := '';
    ed_POSRK_NM.Caption := '';
  end;
end;

procedure TGA4300S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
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

procedure TGA4300S.CDSet1BeforePost(DataSet: TDataSet);
begin
  GADMCOS.CDSet_Sysdate.Active := True;
  CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
  GADMCOS.CDSet_Sysdate.Active := False;
end;

end.
