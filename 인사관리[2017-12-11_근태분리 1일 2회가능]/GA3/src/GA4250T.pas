//------------------------------------------------------------------------------
// 프로그램명 : 교육신청(GA4250S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, Spin, Mask, DBCtrls, Db, 
  Variants, ADODB, Excels, ComCtrls;

type
  TGA4250S = class(TForm)
    DS_INSA: TDataSource;
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DBLCBox037: TDBLookupComboBox;
    bbt_find: TBitBtn;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label17: TLabel;
    Label8: TLabel;
    DBEd_DEPT_CD: TDBEdit;
    DBEd_JOB: TDBEdit;
    DBEd_POSRK: TDBEdit;
    ed_ID: TEdit;
    ed_APPR_NAME: TEdit;
    BitBtn3: TBitBtn;
    bbt_close: TBitBtn;
    DBGrid1: TDBGrid;
    Label9: TLabel;
    DB_CHASU: TDBEdit;
    Label10: TLabel;
    SpinEd_Yr: TSpinEdit;
    ChkBox1: TCheckBox;
    Label4: TLabel;
    SpinEd_Chasu: TSpinEdit;
    DBGrid_APPT: TDBGrid;
    Label11: TLabel;
    DS_APPT: TDataSource;
    DBEdit1: TDBEdit;
    BitBtn1: TBitBtn;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
    CDSet037ETC: TStringField;
    CDSet037SORT: TBCDField;
    CDSet037YN: TStringField;
    DS037: TDataSource;
    CDSet_edu: TADOQuery;
    DS_edu: TDataSource;
    CDSet_INSA: TADOQuery;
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
    CDSet_SinChung: TADOQuery;
    CDSet_SinChungEDU_CRSE_CD: TStringField;
    CDSet_SinChungEDU_YR: TStringField;
    CDSet_SinChungEDU_ORD_NUM: TIntegerField;
    CDSet_SinChungID: TStringField;
    CDSet_SinChungREQ_DTETM: TStringField;
    CDSet_SinChungWORDER: TIntegerField;
    CDSet_SinChungAPPR_YN: TStringField;
    CDSet_SinChungAPPR_ID: TStringField;
    CDSet_SinChungEDU_APPR_YN: TStringField;
    CDSet_jungwon: TADOQuery;
    CDSet1: TADOQuery;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1EDU_PLACE: TStringField;
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1LECT_NM: TStringField;
    CDSet1Lu_EDU_CRSE_CD: TStringField;
    CDSetChk: TADOQuery;
    CDSetChkEDU_CRSE_CD: TStringField;
    CDSetChkEDU_YR: TStringField;
    CDSetChkEDU_ORD_NUM: TIntegerField;
    CDSetChkEDU_PLACE: TStringField;
    CDSetChkEDU_SDTE: TStringField;
    CDSetChkEDU_EDTE: TStringField;
    CDSetChkLECT_NM: TStringField;
    CDSetChkLu_EDU_CRSE_CD: TStringField;
    CDSetChk_GAEDUSAT: TADOQuery;
    CDSetChk_GAEDCHAT: TADOQuery;
    CDSet_APPT: TADOQuery;
    CDSet_APPTEDU_CRSE_CD: TStringField;
    CDSet_APPTEDU_YR: TStringField;
    CDSet_APPTEDU_ORD_NUM: TIntegerField;
    CDSet_APPTID: TStringField;
    CDSet_APPTREQ_DTETM: TStringField;
    CDSet_APPTWORDER: TIntegerField;
    CDSet_APPTAPPR_YN: TStringField;
    CDSet_APPTAPPR_ID: TStringField;
    CDSet_APPTEDU_APPR_YN: TStringField;
    CDSet_APPTLu_EDU_CRSE_CD: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label12: TLabel;
    Animate1: TAnimate;
    ed_APPR_ID: TEdit;
    DBLCBox_edu: TDBLookupComboBox;
    ed_NAME: TEdit;
    StatusBar1: TStatusBar;
    CDSet_SinChungEDIT_DTE: TStringField;
    CDSet_SinChungEDIT_ID: TStringField;
    CDSet_eduEDU_CRSE_CD: TStringField;
    CDSet_eduEDU_CRSE_NM: TStringField;
    CDSet_eduEDU_CLS_CD: TStringField;
    CDSet_eduEDU_CTNT: TStringField;
    CDSet_eduEDU_PTS: TBCDField;
    CDSet_eduPERSN_CON: TStringField;
    CDSet_eduNEC_CLS: TStringField;
    CDSet_eduREGDTE: TStringField;
    CDSet_eduCHA_DTE: TStringField;
    CDSet_eduYN_YN: TStringField;
    CDSet_eduRE_YN: TStringField;
    CDSet_eduEDIT_DTE: TStringField;
    CDSet_eduEDIT_ID: TStringField;
    CDSet_eduCLS_CD: TStringField;
    CDSet_eduGAR_DTE: TStringField;
    CDSet_eduYR: TStringField;
    CDSet_APPTEDIT_DTE: TStringField;
    CDSet_APPTEDIT_ID: TStringField;
    CDSet_APPTNM: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DS037DataChange(Sender: TObject; Field: TField);
    procedure bbt_findClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure DS_eduDataChange(Sender: TObject; Field: TField);
    procedure ChkBox1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_APPR_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid1CellClick(Column: TColumn);
  private
    { Private declarations }
    iResult : String;
    procedure CDSet_Appt_Open_Procedure(EDU_CRSE_CD,EDU_YR,EDU_ORD_NUM : String);
  public
    { Public declarations }
  end;

var
  GA4250S: TGA4250S;
  
implementation

uses
    GA1001T,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA4250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4250S := nil;
   Action := caFree;
end;

procedure TGA4250S.bbt_closeClick(Sender: TObject);
begin
  GA4250S.Close;
end;

procedure TGA4250S.FormShow(Sender: TObject);
var
  sString : String;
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

      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet099.Active := False;
      CDSet099.Active := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4250S.DS037DataChange(Sender: TObject; Field: TField);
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
       sString := ' SELECT *   '
                  +' FROM GAEDCURT    '
(*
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
*)
                 +' WHERE EDU_CLS_CD LIKE ''' + DBLCBox037.KeyValue + ''' ';

       CDSet_edu.SQL.Text := sString;
       CDSet_edu.Open;
    end;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4250S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  //교육을 신청하기전에 교육에 대한 내용을 조회한다.
  if  Trim(DBLCBox_edu.Text) = '' then
  begin
     ShowMessage('교육과정을 선택하십시요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDCHAT02					|
    //	Description	: 차수별 교육과정을 조회한다.				|
    //	Relational Table: GAEDCHAT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' Select           '
              +'    EDU_CRSE_CD,  '
              +'    EDU_YR,       '
              +'    EDU_ORD_NUM,  '
              +'    EDU_PLACE,		' //*교육장소*/
              +'    EDU_SDTE,		  ' //*교육시작일자*/
              +'    EDU_EDTE,		  ' //*교육종료일자*/
              +'    LECT_NM       '
              +' From GAEDCHAT  '
              +' WHERE EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' '
              +' AND EDU_YR = ''' + SpinEd_Yr.Text + ''' ';

    // 차수별로 조회할것인지 아니면 전체로 조회할 것인지를 정한다.
    if ChkBox1.Checked then
    begin
      //sString := sString + ' AND EDU_ORD_NUM BETWEEN ' + SpinEd_Chasu.Text + ' AND ' + SpinEd_Chasu.Text + ' ';
      sString := sString + ' AND EDU_ORD_NUM = ' + SpinEd_Chasu.Text ;
      Label4.Enabled := True;
      SpinEd_Chasu.Enabled := True;
    end
    else
    begin
      //sString := sString + ' AND EDU_ORD_NUM BETWEEN 1 AND 100 ';
      Label4.Enabled := False;
      SpinEd_Chasu.Enabled := False;
    end;

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('데이터가 없습니다!');
      ed_NAME.ReadOnly      := True;
      ed_APPR_NAME.ReadOnly := True;
      Exit;
    end
    else
    begin
      ed_NAME.ReadOnly       := False;
      ed_APPR_NAME.ReadOnly := False;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4250S.BitBtn3Click(Sender: TObject);
var
   sDate: String;
   cKey : Char;
   sSex : String;
   sString : String;
begin
  //결재가 필요한 교육과정인지를 체크한다.
  if ed_APPR_ID.Visible then
  begin
     if ed_APPR_ID.Text = '' then
     begin
       ShowMessage('결재자를 선택해주세요!');
       Exit;
     end
  end;

  //입력가능한 상태인지를 체크한다.
  if not CDSet1.Active then  Exit;

  //교육과정이 선택되었는지를 check한다.
  if CDSet1.IsEmpty then  Exit;

  //신청기간내의 교육과정인지를 check한다.
  if GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value > CDSet1.FieldByName('EDU_SDTE').Value then
  begin
     ShowMessage('신청기간이 지난 교육과정입니다!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDCAPT01					|
    //	Description	: 교육정원테이블을 조회한다.				|
    //	Relational Table: GAEDCAPT						|
    //---------------------------------------------------------------------------
    CDSet_jungwon.Close;
    CDSet_jungwon.SQL.Clear;
    sString := '  Select '
              +'     EDU_CRSE_CD,	'	 //*교육과정코드*/
              +'     EDU_CRSE_NM,	'	 //*교육과정명*/
              +'     EDU_CLS_CD,	'	 //*교육구분코드*//*교육내용*/
              +'     EDU_CTNT,    '
              +'     EDU_PTS,		  '  //*교육평점*/
              +'     PERSN_CON,		'  //*교육대상자*/
              +'     NEC_CLS,		  '  //*필수선택구분*/
              +'     REGDTE,		  '  //*등록일자*/
              +'     CHA_DTE,		  '  //*변경일자*/
              +'     YN_YN,		    '  //*부서장승인필요여부*//*재교육가능여부*/
              +'     RE_YN        '
              +' From GAEDCURT    '
              +' WHERE EDU_CLS_CD = ''' + CDSet1.FieldByName('EDU_CRSE_CD').Value + ''' ';

    CDSet_jungwon.SQL.Text := sString;
    CDSet_jungwon.Open;

    if CDSet_jungwon.RecordCount > 0 then
    //교육정원테이블에 존재하면 신청자의 부서와 직종,직책,직급,남녀를
    //구분하여 교육과정을 신청할수 있는 조건을 갖추었는지를 비교한다.
    begin
       //먼저 직종코드를 비교한다.
       if ( CDSet_jungwon.Locate('JOBTYPE_CD', CDSet_INSA.FieldByName('JOBTYPE_CD').Value,[])) OR
          ( CDSet_jungwon.Locate('JOBTYPE_CD', '0000', [])) then
       begin
          //남녀구분을 비교한다.
          sSex := Copy(CDSet_INSA.FieldByName('SSN').AsString,7,1 );
          if (CDSet_jungwon.Locate('SEX', sSex, [])) or
             (CDSet_jungwon.Locate('SEX', '3', [])) then
          begin
             //직급코드를 비교한다.
             if (CDSet_jungwon.Locate('POSRK_CD', CDSet_INSA.FieldByName('POSRK_CD').Value, [])) or
                (CDSet_jungwon.Locate('POSRK_CD', '0000', [])) then
             begin
                //소속부서를 비교한다.
                if (CDSet_jungwon.Locate('BLNDEPT', CDSet_INSA.FieldByName('DEPT_CD').Value, [])) or
                   (CDSet_jungwon.Locate('BLNDEPT', '00000', [])) then
                begin
                   //직무를 비교한다.
                   if (CDSet_jungwon.Locate('JOB_CD', CDSet_INSA.FieldByName('JOB_CD').Value, [])) or
                      (CDSet_jungwon.Locate('JOB_CD', '0000', [])) then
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

    sString := '';
    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDAPPT01					|
    //	Description	: 교육 중복 응시를 Check한다.				|
    //	Relational Table: GAEDAPPT						|
    //---------------------------------------------------------------------------
    CDSet_SinChung.Close;
    CDSet_SinChung.SQL.Clear;
(*
    sString := ' Select         '
              +'   EDU_CRSE_CD, '	      //*교육과정코드*//*Y*/	/*교육년도*/
              +'   EDU_YR,      '
              +'   EDU_ORD_NUM, '	      //*교육차수*/
              +'   ID,	        '       //*개인번호*//*신청일시*/
              +'   REQ_DTETM,   '
              +'   WORDER,		  '       //*대기순위*//*교육승인여부*/
              +'   APPR_YN,	    '       //*부서장 결재여부*/
              +'   APPR_ID,	    '       //*부서장 개인번호*/
              +'   EDU_APPR_YN  '
*)
    sString := ' SELECT *       '
              +' From GAEDAPPT  '
              +' Where ID = ''' + Trim(ed_ID.Text) + ''' '
              +' AND EDU_CRSE_CD = ''' + CDSet1.FieldByName('EDU_CRSE_CD').AsString + ''' '
              +' AND EDU_YR	    = ''' + CDSet1.FieldByName('EDU_YR').AsString + ''' '
              +' AND EDU_ORD_NUM = ' + CDSet1.FieldByName('EDU_ORD_NUM').AsString + ' ';

    CDSet_SinChung.SQL.Text := sString;
    CDSet_SinChung.Open;

    //재교육가능 교육가정인지를 체크한다.
 {   if CDSet_edu.FieldByName('RE_YN').Value = 'Y' then
    //재교육가능 교육과정일 경우.
    begin
       //재교육 가능이면 이미 이수한 교육인지를 교육사항 테이블에서
       //체크한다. 년도와 차수별도로 입력 가능,불가능을 설정한다.
       CDSetChk_GAEDUSAT.Active := False;
       EPChk_GAEDUSAT.SelectRPC.Params.ParamByName('iEDU_CRSE_CD').Value
          := CDSet1.FieldByName('EDU_CRSE_CD').Value;
       EPChk_GAEDUSAT.SelectRPC.Params.ParamByName('iID').Value
          := Ed_Emp_No.Text;
       CDSetChk_GAEDUSAT.Active := True;
       CDSetChk_GAEDUSAT.IndexFieldNames := 'EDU_ORD_NUM';
       //마지막레코드로 point이동.
       CDSetChk_GAEDUSAT.Last;
       //교육과정코드가 존재하면 다시 이수여부를 체크한다.
       if CDSetChk_GAEDUSAT.RecordCount > 0 then
       begin
          if CDSetChk_GAEDUSAT.FieldByName('COMP_YN').Value = 'Y' then
          //교육을 이수하였을 경우 Error메세지를 나타내고 종료한다.
          begin
             ShowMessage('OCS:<안내>이미 이수하신 교육과정입니다!');
             Screen.Cursor := crDefault;
             Exit;
          end
          else begin
          //교육응시자 테이블의 마지막 신청한 동일 교육과정에 대한
          //교육을 이수 못했을 경우 교육차수 테이블에서 교육과정에 대한
          //교육종료일을 가져와서 현재 신청일'금일'을 비교하여 교육종료일이
          //지났는지를 check하고 교육종료일이 지나지 않았을 경우에는
          //Error메세지를 나타내고 종료한다.
             CDSetChk_GAEDCHAT.Active := False;
             EPChk_GAEDCHAT.SelectRPC.Params.ParamByName('iEDU_CRSE_CD').Value
                := CDSetChk_GAEDUSAT.FieldByName('EDU_CRSE_CD').Value;
             EPChk_GAEDCHAT.SelectRPC.Params.ParamByName('iID').Value
                := Ed_Emp_No.Text;
             EPChk_GAEDCHAT.SelectRPC.Params.ParamByName('iEDU_YR').Value
                := CDSetChk_GAEDUSAT.FieldByName('EDU_YR').Value;
             CDSetChk_GAEDCHAT.Active := True;
             if CDSetChk_GAEDCHAT.RecordCount = 1 then
             //교육종료일을 비교한다.
             begin
                sDate := '';
                sDate := DateToStr2(Date);
                //교육종료일 보다 오늘이 작을 경우 Error메세지를 출력하고 종료.
                if CDSetChk_GAEDCHAT.FieldByName('EDU_EDTE').Value > sDate then
                begin
                   ShowMessage('OCS:<안내>이미 신청한 교육과정입니다!');
                   Screen.Cursor := crDefault;
                   Exit;
                end;
             end
             else begin
                ShowMessage('OCS<안내> 교육과정이 삭제되었거나 코드에' + #13
                          + '  문제가 발생했습니다 교육담당자에게 ' + #13
                          + '         연락해 주세요!');
                Screen.Cursor := crDefault;
                Exit;
             end;
          end;
       end;
    end
    else
    begin
    //재교육이 불가능한 교육과정인 경우.
       //신청한 교육과정이 중복되어 신청되었는지를 check한다.
       //신청한 교육과정이 존재하면 신청하지 않고 빠져나옴.
       if CDSet_SinChung.RecordCount > 0 then
       begin
          ShowMessage('OCS:<안내> 이미 신청한 교육과정입니다.!');
          Screen.Cursor := crDefault;
          Exit;
       end;
    End;   }

    //이미 신청한 과목인지를 체크한다.
    if CDSet_SinChung.RecordCount > 0 then
    begin
       ShowMessage('이미 신청한 교육과정입니다.!');
       Screen.Cursor := crDefault;
       Exit;
    end;

    //새롭게 신청하는 과목이면 교육응시자 테이블에 저장한다.
    CDSet_SinChung.Append;
    //교육응시자 테이블에 저장할 데이터를 setting한다.
    CDSet_SinChung.FieldByName('EDU_CRSE_CD').AsString := CDSet1.FieldByName('EDU_CRSE_CD').AsString;
    CDSet_SinChung.FieldByName('EDU_YR').AsString      := CDSet1.FieldByName('EDU_YR').AsString;
    CDSet_SinChung.FieldByName('EDU_ORD_NUM').AsInteger := CDSet1.FieldByName('EDU_ORD_NUM').AsInteger;
    CDSet_SinChung.FieldByName('ID').AsString          := Trim(ed_ID.Text);
    CDSet_SinChung.FieldByName('REQ_DTETM').AsString   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString; // 신청한 날짜를 입력한다.
    CDSet_SinChung.FieldByName('EDIT_DTE').AsString    := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString; // 신청한 날짜를 입력한다.
    CDSet_SinChung.FieldByName('EDIT_ID').AsString     := Trim(s_UserId);
    CDSet_SinChung.FieldByName('WORDER').AsInteger      := 0;  // 결정이 안된 사항이어서 무조건 0으로 Setting함

    if CDSet_edu.FieldByName('YN_YN').AsString = 'Y' then
    begin
       CDSet_SinChung.FieldByName('APPR_YN').AsString := 'N'; //신규신청이므로 무조건 결재가 안된상태로 Setting함.
       CDSet_SinChung.FieldByName('APPR_ID').AsString := Trim(Ed_APPR_ID.Text);
    end
    else
    begin
 //      CDSet_SinChung.FieldByName('APPR_YN').Value := ''; // 결재가 필요없으므로 ''상태로 Setting함.
       CDSet_SinChung.FieldByName('APPR_ID').AsString := Trim(ed_ID.Text); //결재자 대신 자신의 개인번호를 입력.
    end;

    CDSet_SinChung.FieldByName('EDU_APPR_YN').AsString := 'N'; //최종결정 교육승인여부도 무조건 'N'로 Setting함.
    CDSet_SinChung.Post;

    ShowMessage('신청이 완료되었습니다!');

    CDSet_Appt_Open_Procedure(CDSet1.FieldByName('EDU_CRSE_CD').AsString,CDSet1.FieldByName('EDU_YR').AsString,CDSet1.FieldByName('EDU_ORD_NUM').AsString);
(*
    sString := '';
    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDAPPT					|
    //	Description	: 교육응시자테이블을 조회한다.				|
    //	Relational Table: GAEDAPPT						|
    //---------------------------------------------------------------------------
    CDSet_APPT.Close;
    CDSet_APPT.SQL.Clear;
    sString := ' Select          '
              +'   	EDU_CRSE_CD, '	     //*교육과정코드*//*Y*/	/*교육년도*/
              +'   	EDU_YR,      '
              +'    EDU_ORD_NUM, '	     //*교육차수*/
              +'   	ID,	         '       //*개인번호*//*신청일시*/
              +'   	REQ_DTETM,   '
              +'    WORDER,		   '       //*대기순위*//*교육승인여부*/
              +'   	APPR_YN,	   '       //*부서장 결재여부*/
              +'   	APPR_ID,	   '       //*부서장 개인번호*/
              +'   	EDU_APPR_YN  '
              +' From GAEDAPPT    '
              +' Where ID = ''' + Trim(ed_ID.Text) + ''' ';

    CDSet_APPT.SQL.Text := sString;
    CDSet_APPT.Open;
*)
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4250S.CDSet_Appt_Open_Procedure(EDU_CRSE_CD,EDU_YR,EDU_ORD_NUM : String);
begin
    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDAPPT					|
    //	Description	: 교육응시자테이블을 조회한다.				|
    //	Relational Table: GAEDAPPT						|
    //---------------------------------------------------------------------------
    with CDSet_APPT do
    begin
      Close;
      SQL.Clear;
      Sql.Add(' SELECT A.*,B.NM FROM  GAEDAPPT A, GAINSAMT B  ');
      Sql.Add(' WHERE 1   =  1 ');
      IF Trim(EDU_CRSE_CD) <> '' THEN
      Sql.Add('   AND EDU_CRSE_CD = ' + '''' + Trim(EDU_CRSE_CD) + ''' ');
      IF Trim(EDU_YR) <> '' THEN
      Sql.Add('   AND EDU_YR = ' + '''' + Trim(EDU_YR) + ''' ');
      IF Trim(EDU_ORD_NUM) <> '' THEN
      Sql.Add('   AND EDU_ORD_NUM = ' + Trim(EDU_ORD_NUM) + ' ');
      Sql.Add('   AND A.ID = B.ID ');
      Open;
    end;
end;

procedure TGA4250S.DS_eduDataChange(Sender: TObject; Field: TField);
begin
   if CDSet_edu.FieldByName('YN_YN').Value = 'N' then
   begin
      Label8.Visible := False;
      Ed_APPR_ID.Visible := False;
   end
   else begin
      Label8.Visible := True;
      Ed_APPR_ID.Visible := True;
   end;
end;

procedure TGA4250S.ChkBox1Click(Sender: TObject);
begin
   if ChkBox1.Checked then
   begin
      Label4.Enabled := True;
      SpinEd_Chasu.Enabled := True;
   end
   else begin
      Label4.Enabled := False;
      SpinEd_Chasu.Enabled := False;
   end;
end;

procedure TGA4250S.BitBtn1Click(Sender: TObject);
begin
  if CDSet_APPT.IsEmpty then exit;
  
  if (CDSet_APPT.FieldByName('APPR_YN').Value = 'Y') Or
     (CDSet_APPT.FieldByName('EDU_APPR_YN').Value = 'Y') Then
  begin
     Showmessage('처리된 신청사항은 취소할 수 없습니다.');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    if CDSet_APPT.Active then
    begin
       case MessageDlg('삭제하시겠습니까?', mtConfirmation,
         [mbYes, mbNo], 0) of
          mrYes :
            begin
              iResult := FAllTableFieldDeleteQuery_I(CDSet_APPT,'GAEDAPPT ');
              if iResult = 'OK' then CDSet_APPT.Delete;
            end;
          mrNo  : exit;
       end;
    end;

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA4250S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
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

    with CDSet1 do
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
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;  

procedure TGA4250S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) then
   begin
(*
     if (Length(Trim(ed_NAME.Text)) = 0) then
     begin
       ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
       ed_NAME.SetFocus;
       exit;
     end;
*)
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
                 +'FROM GAINSAMT   ';
       if Trim(ed_NAME.Text) <> '' then
         sString := sString  +' WHERE NM = ''' + Trim(ed_NAME.Text)+'''';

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
         ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Close;
         GA1001S.Destroy;
       end
       //동명이인이 있을 경우 화면을 띄운다
       else if GA1001S.ShowModal = mrOk then
       begin
         ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Close;
         GA1001S.Destroy;
       end;

       if (Length(Trim(ed_ID.Text)) = 0) then
       begin
         ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
         ed_ID.SetFocus;
         exit;
       end;

       CDSet_INSA.Close;
       CDSet_INSA.SQL.Clear;
       sString := ' SELECT * FROM GAINSAMT '
                 +' WHERE ID = ''' + Trim(ed_ID.Text) + ''' ';
       CDSet_INSA.SQL.Text := sString;
       CDSet_INSA.Open;

(*
       sString := '';
       CDSet_APPT.Close;
       CDSet_APPT.SQL.Clear;
       sString := ' Select          '
                 +'   	EDU_CRSE_CD, '	     //*교육과정코드*//*Y*/	/*교육년도*/
                 +'   	EDU_YR,      '
                 +'     EDU_ORD_NUM, '	     //*교육차수*/
                 +'   	ID,	         '       //*개인번호*//*신청일시*/
                 +'   	REQ_DTETM,   '
                 +'     WORDER,		   '       //*대기순위*//*교육승인여부*/
                 +'   	APPR_YN,	   '       //*부서장 결재여부*/
                 +'   	APPR_ID,	   '       //*부서장 개인번호*/
                 +'   	EDU_APPR_YN  '
                 +' From GAEDAPPT    '
                 +' Where ID = ''' + Trim(ed_ID.Text) + ''' ';

       CDSet_APPT.SQL.Text := sString;
       CDSet_APPT.Open;

 {
       if  s_UserDept <> (CDSet_INSA.FieldByName('DEPT_CD').AsString) then
       begin
          Ed_Emp_No.SetFocus;
          sError := 'X';
          CDSet_INSA.Active := False;
          ShowMessage('권한이 없습니다');
          Exit;
       end;
 }
*)

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;


procedure TGA4250S.ed_APPR_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) then
   begin
(*
     if (Length(Trim(ed_APPR_NAME.Text)) = 0) then
     begin
       ShowMessage('결재자 성명을 입력후 Enter키를 누르십시오.!');
       ed_APPR_NAME.SetFocus;
       exit;
     end;
*)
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
                 +'FROM GAINSAMT   ';
       if Trim(ed_APPR_NAME.Text) <> '' then
         sString := sString  +' WHERE NM = ''' + Trim(ed_APPR_NAME.Text)+'''';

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
         ed_APPR_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_APPR_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Free;
         Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
         ed_APPR_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_APPR_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Free;
       end;

       if ed_APPR_ID.Text = '' then
       begin
         ShowMessage('결재자 성명을 입력후 Enter키를 누르십시오.!');
         ed_APPR_NAME.SetFocus;
         Exit;
       end;
(*
       CDSet_SANG.Close;
       CDSet_SANG.SQL.Clear;

       sString := ' SELECT * FROM GAINSAMT '
                 +' WHERE ID = ''' + Trim(ed_APPR_ID.Text) + ''' ';

       CDSet_SANG.SQL.Text := sString;
       CDSet_SANG.Open;
*)
     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;


procedure TGA4250S.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ( key = #13 ) then
    begin
      SelectNext(ActiveControl as TWinControl, True, True );
      //key := #0;
    end;
end;

procedure TGA4250S.DBGrid1CellClick(Column: TColumn);
begin
  CDSet_Appt_Open_Procedure(CDSet1.FieldByName('EDU_CRSE_CD').AsString,CDSet1.FieldByName('EDU_YR').AsString,CDSet1.FieldByName('EDU_ORD_NUM').AsString);
end;

end.
