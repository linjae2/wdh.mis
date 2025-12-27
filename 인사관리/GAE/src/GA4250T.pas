//------------------------------------------------------------------------------
// 프로그램명 : 교육신청(GA4250S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, Spin, Mask, DBCtrls,
  Provider, EntProv, Db, DBClient, eprovider, endbclient, Variants, ADODB;

type
  TGA4250S = class(TForm)
    DS_INSA: TDataSource;
    EP_INSA: TEnteraProvider;
    EP1: TEnteraProvider;
    DS1: TDataSource;
    DS037: TDataSource;
    EP_edu: TEnteraProvider;
    DS_edu: TDataSource;
    EP_SinChung: TEnteraProvider;
    EPChk_GAEDUSAT: TEnteraProvider;
    EPChk_GAEDCHAT: TEnteraProvider;
    EP_SANG: TEnteraProvider;
    EP_jungwon: TEnteraProvider;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DBLCBox037: TDBLookupComboBox;
    DBLCBox_edu: TDBLookupComboBox;
    bbt_find: TBitBtn;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label17: TLabel;
    Label8: TLabel;
    DBEd_NM: TDBEdit;
    DBEd_DEPT_CD: TDBEdit;
    DBEd_JOB: TDBEdit;
    DBEd_POSRK: TDBEdit;
    Ed_Emp_No: TEdit;
    Ed_APPR_ID: TEdit;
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
    EP_APPT: TEnteraProvider;
    DS_APPT: TDataSource;
    DBEdit1: TDBEdit;
    EP037: TEnteraProvider;
    BitBtn1: TBitBtn;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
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
    CDSet_edu: TADOQuery;
    CDSet_eduEDU_CRSE_CD: TStringField;
    CDSet_eduEDU_CRSE_NM: TStringField;
    CDSet_eduYN_YN: TStringField;
    CDSet_eduRE_YN: TStringField;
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
    CDSet_SANG: TADOQuery;
    CDSet_SANGLu_DEPT_CD: TStringField;
    CDSet_SANGLu_JOBTYPE_CD: TStringField;
    CDSet_SANGLu_POSRK_CD: TStringField;
    CDSet_SANGID: TStringField;
    CDSet_SANGNM: TStringField;
    CDSet_SANGJOBTYPE_CD: TStringField;
    CDSet_SANGPOSRK_CD: TStringField;
    CDSet_SANGDEPT_CD: TStringField;
    CDSet1: TADOQuery;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1EDU_PLACE: TStringField;
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1LECT_NM: TStringField;
    CDSet1Lu_EDU_CRSE_CD: TStringField;
    CDSet_jungwon: TADOQuery;
    CDSetChk_GAEDUSAT: TADOQuery;
    CDSetChk_GAEDCHAT: TADOQuery;
    CDSetChk: TADOQuery;
    CDSetChkEDU_CRSE_CD: TStringField;
    CDSetChkEDU_YR: TStringField;
    CDSetChkEDU_ORD_NUM: TIntegerField;
    CDSetChkEDU_PLACE: TStringField;
    CDSetChkEDU_SDTE: TStringField;
    CDSetChkEDU_EDTE: TStringField;
    CDSetChkLECT_NM: TStringField;
    CDSetChkLu_EDU_CRSE_CD: TStringField;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure Ed_Emp_NoKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure DS037DataChange(Sender: TObject; Field: TField);
    procedure bbt_findClick(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure CDSet_SinChungAfterInsert(DataSet: TDataSet);
    procedure DS_eduDataChange(Sender: TObject; Field: TField);
    procedure CDSet037AfterOpen(DataSet: TDataSet);
    procedure Ed_APPR_IDKeyPress(Sender: TObject; var Key: Char);
    procedure ChkBox1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4250S: TGA4250S;
  mark,sTemp_ID : String;
  sError,sError1 : String; //Error Check Bit
implementation

uses
    GADMCOT,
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
begin
  Try
    Screen.Cursor := crHourGlass;

    //교육구분명과 코드를 선택하여 가져온다.
    CDSet037.Active := False;
    CDSet037.Active := True;

    GADMCOS.CDSet_edu.Active := False;  //교육과정코드
    GADMCOS.CDSet_edu.Active := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4250S.Ed_Emp_NoKeyPress(Sender: TObject; var Key: Char);
begin
   //개인번호를 입력하고 Enter Key를 눌렀을 경우 개인신상명세를
   //화면에 나타내고 개인번호가 없으면 Error 메세지를 보낸다.
   if key = #13 then
      if Ed_Emp_No.Text <> '' then
      begin
         Screen.Cursor := crHourGlass;

         CDSet_INSA.Active := False;
         EP_INSA.SelectRPC.Params.ParamByName('iID').Value
           := Ed_Emp_No.Text;
         CDSet_INSA.Active := True;

         CDSet_APPT.Active := False;
         EP_APPT.SelectRPC.Params.ParamByName('iID').Value
            := Ed_Emp_No.Text;
         CDSet_APPT.Active := True;

         Screen.Cursor := crDefault;
         //개인번호 점검
         if CDSet_INSA.RecordCount <> 1 then
         //개인번호가 없거나 1 이상일 경우
         begin
            ShowMessage('OCS:<안내> 등록되지않은 개인번호입니다!');
            Ed_Emp_No.SetFocus;
            sError := 'X';
            Exit;
         end;

         if  s_UserDept <> (CDSet_INSA.FieldByName('DEPT_CD').AsString) then
         begin
            Ed_Emp_No.SetFocus;
            sError := 'X';
            CDSet_INSA.Active := False;
            ShowMessage('권한이 없습니다');
            Exit;
         end;
      end
      else
      begin
         ShowMessage('OCS:<안내> 개인번호를 입력하세요!');
         Ed_Emp_No.SetFocus;
         sError := 'X';
         Exit;
      end;

end;

procedure TGA4250S.DS037DataChange(Sender: TObject; Field: TField);
begin
   //교육과정 콤보박스에 리스트를 채운다.
   if DBLCBox037.KeyValue <> null then
   begin
      Screen.Cursor := crHourGlass;
      //교육과정명을 변경하기위해 데이터셋을 닫는다.
      CDSet_edu.Active := False;
      //선택된 교육구분코드를 인자로 넘겨준다.
      EP_edu.SelectRPC.Params.ParamByName('iEDU_CLS_CD').Value
        := DBLCBox037.KeyValue;
      //교육과정콤보박스를 채운다.
      CDSet_edu.Active := True;
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA4250S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   //교육을 신청하기전에 교육에 대한 내용을 조회한다.
   if  DBLCBox_edu.KeyValue = null then
   begin
      ShowMessage('OCS:<안내> 교육과정을 선택하십시요!');
      Exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAEDCHAT02					|
     //	Description	: 차수별 교육과정을 조회한다.				|
     //	Relational Table: GAEDCHAT						|
     //-------------------------------------------------------------------------
     CDSet1.Close;
     CDSet1.SQL.Clear;

     sString := ' SELECT           '
               +'    EDU_CRSE_CD,  '
               +'    EDU_YR,       '
               +'    EDU_ORD_NUM,  '
               +'    EDU_PLACE,		 '     //*교육장소*/
               +'    EDU_SDTE,		 '     //*교육시작일자*/
               +'    EDU_EDTE,		 '     //*교육종료일자*/
               +'    LECT_NM       '
               +' FROM GAEDCHAT    '
               +' WHERE EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' '
               +' AND EDU_YR = ''' + SpinEd_Yr.Text + ''' ';

       if ChkBox1.Checked then
       begin
         sString := sString + ' AND EDU_ORD_NUM BETWEEN ' + SpinEd_Chasu.Text + ' AND ' + SpinEd_Chasu.Text + ' ';
         Label4.Enabled := True;
         SpinEd_Chasu.Enabled := True;
       end
       else
       begin
          sString := sString + ' AND EDU_ORD_NUM BETWEEN ''1'' AND ''100'' ';
          Label4.Enabled := False;
          SpinEd_Chasu.Enabled := False;
       end;

     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     if CDSet1.IsEmpty then
     begin
        ShowMessage('OCS:<안내> 데이터가 없습니다!');
        Ed_Emp_No.ReadOnly := True;
        Ed_APPR_ID.ReadOnly := True;
        Exit;
     end
     else
     begin
        Ed_Emp_No.ReadOnly := False;
        Ed_APPR_ID.ReadOnly := False;
     end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4250S.BitBtn3Click(Sender: TObject);
var
   sDate: String;
   cKey : Char;
   sSex, sString : String;
begin
   //Ed_Emp_No.OnKeyPress를 발생시켜 사용자의 존재여부를 체크한다.
   cKey := #13;
   Ed_Emp_No.OnKeyPress(self,cKey);

   //사용자가 존재하지 않으면 바로 빠져나온다.
   if sError = 'X' then
   begin
      sError := '';
      Exit;
   end;

   //결재가 필요한 교육과정인지를 체크한다.
   if Ed_APPR_ID.Visible then
   begin
      //결재자를 선택했는지를 Check한다.
      if Ed_APPR_ID.Text = '' then
      begin
         ShowMessage('OCS:<안내>결재자를 선택해주세요!');
         Exit;
      end
      else
      begin
         //결재자의 개인번호를 조회한다.
         Ed_APPR_ID.OnKeyPress(self,ckey);
         if sError1 = 'X' then
         begin
            sError1 := '';
            Exit;
         end;
      end;
   end;

   //입력가능한 상태인지를 체크한다.
   if not CDSet1.Active then
      Exit;

   //교육과정이 선택되었는지를 check한다.
   if CDSet1.IsEmpty then
      Exit;

   Try
     Screen.Cursor := crHourGlass;

     //신청기간내의 교육과정인지를 check한다.
     GADMCOS.CDSet_Sysdate.Active := True;
     if GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value >= CDSet1.FieldByName('EDU_SDTE').Value then
     begin
       ShowMessage('OCS:<안내>신청기간이 지난 교육과정입니다!');
       Exit;
     end;

     //교육정원테이블을 조회하여 신청가능한 교육과정인지를 체크한다.
     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAEDCAPT01					|
     //	Description	: 교육정원테이블을 조회한다.				|
     //	Relational Table: GAEDCAPT						|
     //   	MADE BY         : LEE CHANGHWAN                                     
     //-------------------------------------------------------------------------
     CDSet_jungwon.Close;
     CDSet_jungwon.SQL.Clear;

     sString := ' SELECT '
               +'    EDU_CRSE_CD,	'   //*Y*/	/*교육과정코드*//*Y*/	/*교육년도*/
               +'    EDU_YR,      '
               +'    EDU_ORD_NUM,	'   //*Y*/	/*교육차수*/
               +'    JOBTYPE_CD,	'   //*Y*/	/*직종코드*/
               +'    SEX,	        '   //*Y*/	/*남녀구분*/
               +'    POSRK_CD,	  '   //*Y*/	/*직급코드*/
               +'    BLNDEPT,	    '   //*Y*/	/*소속부서*//*Y*/	/*직무코드*/
               +'    JOB_CD,      '
               +'    EDU_CAPA,    '
               +'    ATT_NUM      '
               +' FROM GAEDCAPT   '
               +' WHERE EDU_CRSE_CD = ''' + CDSet1.FieldByName('EDU_CRSE_CD').Value + ''' '
               +' AND EDU_YR = ''' + CDSet1.FieldByName('EDU_YR').Value + ''' '
               +' AND EDU_ORD_NUM = ''' + CDSet1.FieldByName('EDU_ORD_NUM').Value + ''' ';

     CDSet_jungwon.SQL.Text := sString;
     CDSet_jungwon.Open;
     
     if CDSet_jungwon.RecordCount > 0 then
     //교육정원테이블에 존재하면 신청자의 부서와 직종,직책,직급,남녀를
     //구분하여 교육과정을 신청할수 있는 조건을 갖추었는지를 비교한다.
     begin
        //먼저 직종코드를 비교한다.
//        CDSet_jungwon.IndexFieldNames := 'JOBTYPE_CD';
{        if ( CDSet_jungwon.FindKey([CDSet_INSA.FieldByName('JOBTYPE_CD').Value ])) OR
           ( CDSet_jungwon.FindKey(['0000'])) then
        begin
           //남녀구분을 비교한다.
           CDSet_jungwon.IndexFieldNames := 'SEX';
           sSex := Copy(CDSet_INSA.FieldByName('SSN').AsString,7,1 );
           if (CDSet_jungwon.FindKey([sSex])) or
              (CDSet_jungwon.FindKey(['3'])) then
           begin
              //직급코드를 비교한다.
              CDSet_jungwon.IndexFieldNames := 'POSRK_CD';
              if (CDSet_jungwon.FindKey([CDSet_INSA.FieldByName('POSRK_CD').Value ])) or
                 (CDSet_jungwon.FindKey(['0000'])) then
              begin
                 //소속부서를 비교한다.
                 CDSet_jungwon.IndexFieldNames := 'BLNDEPT';
                 if (CDSet_jungwon.FindKey([CDSet_INSA.FieldByName('DEPT_CD').Value ])) or
                    (CDSet_jungwon.FindKey(['00000'])) then
                 begin
                    //직무를 비교한다.
                    CDSet_jungwon.IndexFieldNames := 'JOB_CD';
                    if (CDSet_jungwon.FindKey([CDSet_INSA.FieldByName('JOB_CD').Value ])) or
                       (CDSet_jungwon.FindKey(['0000'])) then
                    begin
                       //위의 조건을 모두 만족하면 신청할 수있는 자격이 주어짐.
                    end
                    else begin
                       ShowMessage('OCS:<안내> 이 교육과정은 신청하실 수 없습니다.');
                       Exit;
                    end;
                 end
                 else begin
                    ShowMessage('OCS:<안내> 이 교육과정은 신청하실 수 없습니다.');
                    Exit;
                 end;
              end
              else begin
                 ShowMessage('OCS:<안내> 이 교육과정은 신청하실 수 없습니다.');
                 Exit;
              end;
           end
           else begin
              ShowMessage('OCS:<안내> 이 교육과정은 신청하실 수 없습니다.');
              Exit;
           end;
        end
        else begin
           ShowMessage('OCS:<안내> 이 교육과정은 신청하실 수 없습니다.');
           Exit;
        end;    }
     end;

     Screen.Cursor := crHourGlass;
     sString := '';
     //교육신청 insert RPC를 Open한다.
     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAEDAPPT01					|
     //	Description	: 교육 중복 응시를 Check한다.				|
     //	Relational Table: GAEDAPPT						|
     //-------------------------------------------------------------------------

     sString := ' SELECT '
               +'    EDU_CRSE_CD,	'     //*Y*/	/*교육과정코드*//*Y*/	/*교육년도*/
               +'    EDU_YR,      '
               +'    EDU_ORD_NUM,	'     //*Y*/	/*교육차수*/
               +'    ID,	        '     //*Y*/	/*개인번호*//*신청일시*/
               +'    REQ_DTETM,   '
               +'    WORDER,		  '     //*대기순위*//*교육승인여부*/
               +'    APPR_YN,	    '     //*부서장 결재여부*/
               +'    APPR_ID,	    '     //*부서장 개인번호*/
               +'    EDU_APPR_YN  '
               +' FROM GAEDAPPT    '
               +' WHERE ID = ''' + Ed_Emp_No.Text + ''' '
               +' AND EDU_CRSE_CD = ''' + CDSet1.FieldByName('EDU_CRSE_CD').Value + ''' '
               +' AND EDU_YR = ''' + CDSet1.FieldByName('EDU_YR').Value + ''' '
               +' AND EDU_ORD_NUM = ' + CDSet1.FieldByName('EDU_ORD_NUM').Value + ' ';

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
       ShowMessage('OCS:<안내> 이미 신청한 교육과정입니다.!');
       Screen.Cursor := crDefault;
       Exit;
     end;

     //새롭게 신청하는 과목이면 교육응시자 테이블에 저장한다.
     CDSet_SinChung.Append;

     EP_SinChung.InsertRPC.Params.ParamByName('EDIT_ID').Value := s_UserId;
     //수정자ID Insert

     ShowMessage('OCS:<안내> 신청이 완료되었습니다!');

     //-------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAEDAPPT					|
     //	Description	: 교육응시자테이블을 조회한다.				|
     //	Relational Table: GAEDAPPT						|
     //-------------------------------------------------------------------------
     CDSet_APPT.Close;
     CDSet_APPT.SQL.Clear;

     sString := ' SELECT          '
               +'    EDU_CRSE_CD,	'        //*Y*/	/*교육과정코드*//*Y*/	/*교육년도*/
               +'    EDU_YR,      '
               +'    EDU_ORD_NUM,	'        //*Y*/	/*교육차수*/
               +'    ID,	        '        //*Y*/	/*개인번호*//*신청일시*/
               +'    REQ_DTETM,   '
               +'    WORDER,		  '        //*대기순위*//*교육승인여부*/
               +'    APPR_YN,	    '        //*부서장 결재여부*/
               +'    APPR_ID,	    '        //*부서장 개인번호*/
               +'    EDU_APPR_YN  '
               +' FROM GAEDAPPT   '
               +' WHERE ID = ''' + Ed_Emp_No.Text + ''' ';

     CDSet_APPT.SQL.Text := sString;
     CDSet_APPT.Open;
     
   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA4250S.CDSet_SinChungAfterInsert(DataSet: TDataSet);
begin
   //교육응시자 테이블에 저장할 데이터를 setting한다.
   CDSet_SinChung.FieldByName('EDU_CRSE_CD').Value
      := CDSet1.FieldByName('EDU_CRSE_CD').Value;
   CDSet_SinChung.FieldByName('EDU_YR').Value
      := CDSet1.FieldByName('EDU_YR').Value;
   CDSet_SinChung.FieldByName('EDU_ORD_NUM').Value
      := CDSet1.FieldByName('EDU_ORD_NUM').Value;
   CDSet_SinChung.FieldByName('ID').Value
      := Ed_Emp_No.Text;
   CDSet_SinChung.FieldByName('REQ_DTETM').Value
      := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value; // 신청한 날짜를 입력한다.

   CDSet_SinChung.FieldByName('WORDER').Value
      := 0;  // 결정이 안된 사항이어서 무조건 0으로 Setting함
   if CDSet_edu.FieldByName('YN_YN').Value = 'Y' then
   begin
      CDSet_SinChung.FieldByName('APPR_YN').Value
         := 'N'; //신규신청이므로 무조건 결재가 안된상태로 Setting함.
      CDSet_SinChung.FieldByName('APPR_ID').Value
         := Ed_APPR_ID.Text;
   end
   else
   begin
      CDSet_SinChung.FieldByName('APPR_YN').Value
         := ''; // 결재가 필요없으므로 ''상태로 Setting함.
      CDSet_SinChung.FieldByName('APPR_ID').Value
         := Ed_Emp_No.Text; //결재자 대신 자신의 개인번호를 입력.
   end;

   CDSet_SinChung.FieldByName('EDU_APPR_YN').Value
      := 'N'; //최종결정 교육승인여부도 무조건 'N'로 Setting함.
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

procedure TGA4250S.CDSet037AfterOpen(DataSet: TDataSet);
begin
{   CDSet037.Append;
   CDSet037.FieldByName('CCD').Value := 'ZZZZ';
   CDSet037.FieldByName('CODNAME').Value := '전체';
   CDSet037.Post;
   DBLCBox037.KeyValue := 'ZZZZ'; }
end;

procedure TGA4250S.Ed_APPR_IDKeyPress(Sender: TObject; var Key: Char);
begin
   //개인번호를 입력하고 Enter Key를 눌렀을 경우 개인신상명세를
   //화면에 나타내고 개인번호가 없으면 Error 메세지를 보낸다.
   if key = #13 then
      if Ed_APPR_ID.Text <> '' then
      begin
         Screen.Cursor := crHourGlass;
         CDSet_SANG.Active := False;
         EP_SANG.SelectRPC.Params.ParamByName('iID').Value
           := Ed_APPR_ID.Text;
         CDSet_SANG.Active := True;
         Screen.Cursor := crDefault;
         //개인번호 점검
         if CDSet_SANG.RecordCount <> 1 then
         //개인번호가 없거나 1 이상일 경우
         begin
            ShowMessage('OCS:<안내> 등록되지않은 부서장 개인번호입니다!');
            Ed_APPR_ID.SetFocus;
            sError1 := 'X';
            Exit;
         end;
      end
      else begin
        ShowMessage('OCS:<안내> 개인번호를 입력하세요!');
        Ed_Emp_No.SetFocus;
        sError := 'X';
        Exit;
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
   if (CDSet_APPT.FieldByName('APPR_YN').Value = 'Y') Or
      (CDSet_APPT.FieldByName('EDU_APPR_YN').Value = 'Y') Then
   begin
      Showmessage('처리된 신청사항은 취소할 수 없습니다.');
      Exit;
   end;
   if CDSet_APPT.Active then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
         mrYes : begin
                    CDSet_APPT.Delete;
//                    CDSet_APPT.ApplyUpdates(0);
                 end ;
         mrNo  : exit;
      end;
   end;
end;

end.
