//------------------------------------------------------------------------------
// 프로그램명 : 교육신청서인쇄(GA4270S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4270T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, Spin, Mask, DBCtrls,
  Provider, EntProv, Db, DBClient, eprovider, endbclient, Variants, ADODB;

type
  TGA4270S = class(TForm)
    EP_edu: TEnteraProvider;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    DBLCBox037: TDBLookupComboBox;
    DBLCBox_edu: TDBLookupComboBox;
    bbt_find: TBitBtn;
    Label10: TLabel;
    SpinEd_Yr: TSpinEdit;
    Label4: TLabel;
    SpinEd_Chasu: TSpinEdit;
    EP037: TEnteraProvider;
    Panel5: TPanel;
    bbt_close: TBitBtn;
    EP1: TEnteraProvider;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    bbt_print: TBitBtn;
    DS037: TDataSource;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
    CDSet_edu: TADOQuery;
    CDSet_eduEDU_CRSE_CD: TStringField;
    CDSet_eduEDU_CRSE_NM: TStringField;
    CDSet_eduYN_YN: TStringField;
    CDSet_eduRE_YN: TStringField;
    DS_edu: TDataSource;
    CDSet1: TADOQuery;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1REQ_DTETM: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1EDU_APPR_YN: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Lu_EDU_CRSE: TStringField;
    Label3: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DS037DataChange(Sender: TObject; Field: TField);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_printClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4270S: TGA4270S;
  mark,sTemp_ID : String;
  sError,sError1 : String; //Error Check Bit

implementation

uses
    GADMCOT,
    GA4270B,
    mUtils
    ;

{$R *.DFM}

procedure TGA4270S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4270S := nil;
   Action := caFree;
end;

procedure TGA4270S.bbt_closeClick(Sender: TObject);
begin
  GA4270S.Close;
end;

procedure TGA4270S.FormShow(Sender: TObject);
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
      CDSet007.Active := False;  //교육과정코드
      CDSet007.Active := True;
      CDSet009.Active := False;
      CDSet009.Active := True;
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      CDSet_edu.Active := False;  //교육과정코드
      CDSet_edu.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      SpinEd_Yr.Text := CDSet_Sysdate.FieldByName('SYS_Y').AsString;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4270S.DS037DataChange(Sender: TObject; Field: TField);
var
  sString : String;
begin
   //교육과정 콤보박스에 리스트를 채운다.
   if DBLCBox037.KeyValue <> null then
   begin
     Try
       Screen.Cursor := crHourGlass;

      //-------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAEDCURT01					|
      //	Description	: 교육과정테이블을 교육구분코드를 이용하여 조회한다.	|
      //	Relational Table: GAEDCURT						|
      //   	MADE BY         : LEE CHANGHWAN
      //-------------------------------------------------------------------------
      CDSet_edu.Close;
      CDSet_edu.SQL.Clear;

      sString := ' SELECT '
                +'    EDU_CRSE_CD, '		//*교육과정코드*/
                +'    EDU_CRSE_NM, '		//*교육과정명*/
                +'    EDU_CLS_CD,	 '	  //*교육구분코드*//*교육내용*/
                +'    EDU_CTNT,    '
                +'    EDU_PTS,		 '    //*교육평점*/
                +'    PERSN_CON,	 '	  //*교육대상자*/
                +'    NEC_CLS,		 '    //*필수선택구분*/
                +'    REGDTE,		   '    //*등록일자*/
                +'    CHA_DTE,		 '    //*변경일자*/
                +'    YN_YN,		   '    //*부서장승인필요여부*//*재교육가능여부*/
                +'    RE_YN        '
                +' FROM GAEDCURT   '
                +' WHERE EDU_CLS_CD LIKE ''' + DBLCBox037.KeyValue + ''' ';

       CDSet_edu.SQL.Text := sString;
       CDSet_edu.Open;

     finally
       Screen.Cursor := crDefault;
     end;
   end;

end;

procedure TGA4270S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  //각조회조건이 선택되었는지를 검사한다.
  if DBLCBox_edu.Text = '' then
  begin
    ShowMessage('OCS:<안내> 교육과정을 선택하세요!');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDAPPTDEPT					|
    //	Description	: 교육응시자테이블에서 신청서를 조회한다.		|
    //	Relational Table: GAEDAPPT						|
    //--------------------------------------------------------------------------

    sString := ' SELECT '
              +'  	A.EDU_CRSE_CD  	EDU_CRSE_CD,  '
              +'  	A.EDU_YR		EDU_YR,           '
              +'    A.EDU_ORD_NUM  	EDU_ORD_NUM,  '
              +'  	A.ID           	ID,           '
              +'  	B.NM           	NM,           '
              +'  	B.DEPT_CD        DEPT_CD,     '
              +'  	B.COST_UNT_CD    COST_UNT_CD, '
              +'  	B.JOBTYPE_CD     JOBTYPE_CD,  '
              +'  	B.POSRK_CD	POSRK_CD,         '
              +'  	B.JOB_CD     	JOB_CD,         '
              +'  	B.INTEL		INTEL,              '
              +'  	A.REQ_DTETM	REQ_DTETM,        '
              +'  	A.APPR_ID      	APPR_ID,      '
              +'  	A.EDU_APPR_YN	EDU_APPR_YN,    '
              +'  	A.EDIT_ID	EDIT_ID             '
              +' FROM GAEDAPPT A, GAINSAMT B       '
              +' WHERE A.ID = B.ID  '
              +' AND	A.EDU_CRSE_CD	= ''' + DBLCBox_edu.KeyValue + ''' '
              +' AND	A.EDU_YR	= ''' + SpinEd_Yr.Text + ''' '
              +' AND	A.EDU_ORD_NUM	= ' + SpinEd_Chasu.Text + ' ';
//              +'AND B.DEPT_CD 	= ''' + s_UserDept + ''';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4270S.CDSet1CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA4270S.bbt_printClick(Sender: TObject);
begin
  if (CDSet1.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    GA4270R := TGA4270R.create(Application);

    GA4270R.QRlbl_dept.Caption := s_UserDeptNm+'장 (인)';
    GA4270R.QRLabelNM.Caption := s_UserNm;

    Screen.Cursor := crDefault ;//모래시계끝

    GA4270R.QuickRep1.Preview;
    GA4270R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

end.
