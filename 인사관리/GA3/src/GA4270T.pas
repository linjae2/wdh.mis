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
  StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, Spin, Mask, DBCtrls, Db, DBClient,
  Variants, ADODB, ComCtrls, Excels;

type
  TGA4270S = class(TForm)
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
    Panel5: TPanel;
    bbt_close: TBitBtn;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    bbt_print: TBitBtn;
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
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DS037DataChange(Sender: TObject; Field: TField);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_printClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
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

     CDSet007.Active := False;
     CDSet007.Active := True;

     CDSet009.Active := False;
     CDSet009.Active := True;

     CDSet099.Active := False;
     CDSet099.Active := True;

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

procedure TGA4270S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   //각조회조건이 선택되었는지를 검사한다.
   if DBLCBox_edu.Text = '' then
   begin
     ShowMessage('교육과정을 선택하세요!');
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     //---------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAEDAPPTDEPT					|
     //	Description	: 교육응시자테이블에서 신청서를 조회한다.		|
     //	Relational Table: GAEDAPPT						|
     //---------------------------------------------------------------------------
     CDSet1.Close;
     CDSet1.SQL.Clear;

     sString := ' SELECT A.*, '
               +'     B.NM           	NM,          '
               +'     B.DEPT_CD       DEPT_CD,     '
               +'     B.COST_UNT_CD   COST_UNT_CD, '
               +'     B.JOBTYPE_CD    JOBTYPE_CD,  '
               +'     B.POSRK_CD	    POSRK_CD,    '
               +'     B.JOB_CD     	  JOB_CD,      '
               +'     B.INTEL		      INTEL        '
               +' From GAEDAPPT A, GAINSAMT B '
               +' Where A.ID = B.ID '
               +' and	A.EDU_CRSE_CD = ''' + DBLCBox_edu.KeyValue + ''' '
               +' and	A.EDU_YR	= ''' + SpinEd_Yr.Text + ''' '
               +' and	A.EDU_ORD_NUM = ' + SpinEd_Chasu.Text + ' ';
//               +' and B.DEPT_CD 	= ''' + s_UserDept + ''' ';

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
  if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
  begin
     ShowMessage(' 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    GA4270R := TGA4270R.create(Application);
    GA4270R.QuickRep1.PreviewInitialState := wsMaximized;

    GA4270R.QRlbl_dept.Caption := s_UserDeptNm+'장 (인)';
    GA4270R.QRLabelNM.Caption  := s_UserNm;

    Screen.Cursor := crDefault ;//모래시계끝

    GA4270R.QuickRep1.Preview;
    GA4270R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4270S.btn_EXCELClick(Sender: TObject);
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
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;


end.
