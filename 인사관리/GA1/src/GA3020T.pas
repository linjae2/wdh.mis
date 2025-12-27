//------------------------------------------------------------------------------
// 프로그램명 : 호봉정기승급관리(GA3020S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA3020T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, DBGrids, Db, DBClient,
  ComCtrls, QrExport, DBCtrls, Variants, ADODB;

type
  TGA3020S = class(TForm)
    DBGrid1: TDBGrid;
    DSsrch: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    combx_MM: TComboBox;
    DTP1: TDateTimePicker;
    Label2: TLabel;
    ed_CTNT: TEdit;
    Label3: TLabel;
    DScnt: TDataSource;
    Pnl_Progress: TPanel;
    PBar1: TProgressBar;
    stic_Text: TStaticText;
    Panel3: TPanel;
    SaveDialog1: TSaveDialog;
    dblcbx_DEPT_CD: TDBLookupComboBox;
    cbb_Dept: TComboBox;
    DBLCBox005: TDBLookupComboBox;
    Label16: TLabel;
    Label10: TLabel;
    CDSetsrchCa_NO: TIntegerField;
    CDSetsrchNM: TStringField;
    CDSetsrchLu_DEPT_CD: TStringField;
    CDSetsrchLu_JOBTYPE_CD: TStringField;
    CDSetsrchLu_POSRK_CD: TStringField;
    CDSetsrchLu_JOB_CD: TStringField;
    CDSetcnt: TADOQuery;
    CDSetcntLu_JOBTYPE_CD: TStringField;
    CDSetcntJOBTYPE_CD: TStringField;
    CDSetcntCNT: TIntegerField;
    CDSetsrch: TADOQuery;
    CDSetsrchPYSTEP: TStringField;
    CDSetsrchCa_PYSTEP: TStringField;
    CDSetsrchJOBTYPE_CD: TStringField;
    CDSetsrchPOSRK_CD: TStringField;
    CDSetsrchJOB_CD: TStringField;
    CDSetsrchDEPT_CD: TStringField;
    CDSetsrchPYSTEP_DTE: TStringField;
    CDSetsrchIN_DTE: TStringField;
    CDSetsrchID: TStringField;
    GET_SEQ: TADOQuery;
    GET_SEQSEQ: TIntegerField;
    CDSetsrchCOST_UNT_CD: TStringField;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    bbt_process: TBitBtn;
    bbt_confirm: TBitBtn;
    bbt_EXCEL: TBitBtn;
    cbx_Dept_cd: TCheckBox;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    cbx_Posrk_cd: TCheckBox;
    pn_Seq1: TPanel;
    Label13: TLabel;
    pn_Seq2: TPanel;
    Label14: TLabel;
    pn_Seq3: TPanel;
    Label15: TLabel;
    pn_Seq4: TPanel;
    Label9: TLabel;
    GroupBox2: TGroupBox;
    bbt_find: TBitBtn;
    bbt_delete: TBitBtn;
    Memo1: TMemo;

    procedure bbt_printClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSetsrchCalcFields(DataSet: TDataSet);
    procedure bbt_processClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_confirmClick(Sender: TObject);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure BitBtnExcel1Click(Sender: TObject);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblcbx_DEPT_CDEnter(Sender: TObject);
    procedure dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_EXCELClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SeqCaption, SeqName, Index_String : String;  {출력순서를 받기위한 변수}
    Function FMaxSeqResurn(sId,sDte : String) : Integer;
  public
    { Public declarations }
    st_DeptCd : TStringList;
  end;

var
  GA3020S: TGA3020S;

implementation

uses
    GA1000T,
    GADMCOT,
    GA3021T,
    GA8300B,
    mUtils
    ;

{$R *.DFM}


procedure TGA3020S.FormShow(Sender: TObject);
var
  sDate : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;

    //----------------------------------------------------------------------
    // Description	: 공통부서테이블을 조회한다.(인사사용만)
    // Relational Table: CCDEPART
    //----------------------------------------------------------------------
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

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;
      CDSet007.Active := False;
      CDSet007.Active := True;
      CDSet009.Active := False;
      CDSet009.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
      sDate :=  CDSet_Sysdate.FieldByName('SYS_Y').AsString
              + CDSet_Sysdate.FieldByName('SYS_M').AsString + '01';
    end;

    DTP1.Date := StrToDate2(sDate);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3020S.bbt_printClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8300R := TGA8300R.create(Application);
    {출력순서를 레포트에 보여주는 부분}
    GA8300R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                               +pn_Seq2.Caption+'  '
                               +pn_Seq3.Caption+'  '
                               +pn_Seq4.Caption;

    Screen.Cursor := crDefault ;//모래시계끝

    GA8300R.QuickRep1.preview;
    GA8300R.Close;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA3020S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   if (combx_MM.Text = '') then
   begin
     MessageDlg('호봉승급기준월을 입력하세요.', mtWarning, [mbOk], 0);
     Exit;
   end;

   //확인버튼
   bbt_confirm.Enabled := False ;
   bbt_print.Enabled   := False ;
   bbt_process.Enabled := False ;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

  //호봉승급대상자조회
     sString := '';
     CDSetsrch.Active:= False;
     CDSetsrch.SQL.Clear;
     CDSetsrch.SQL.Add( ' SELECT  ID, NM, DEPT_CD, LTRIM(RTRIM(PYSTEP)) PYSTEP,                  ');
     CDSetsrch.SQL.Add( '     JOBTYPE_CD, POSRK_CD, JOB_CD,                                      ');
     CDSetsrch.SQL.Add( '     COST_UNT_CD, IN_DTE, PYSTEP_DTE                                    ');
     CDSetsrch.SQL.Add( ' FROM GAINSAMT                                                          ');
     CDSetsrch.SQL.Add( ' WHERE SUBSTRING(PYSTEP_DTE,5,2) = ''' + Copy(combx_MM.Text, 1,2) + ''' ');
     CDSetsrch.SQL.Add( ' AND PYSTEP_DTE <= ''' + Copy(DateToStr2(DTP1.Date),1,6) + '''          ');
     CDSetsrch.SQL.Add( ' AND RTRIM(DEPT_CD) IS NOT NULL                                         ');
      if Trim(dblcbx_DEPT_CD.Text) <> '' then
         CDSetsrch.SQL.Add( ' AND DEPT_CD =  ''' + dblcbx_DEPT_CD.KeyValue + '''                 ');

      if Trim(DBLCBox005.Text) <> '' then
         CDSetsrch.SQL.Add( ' AND JOBTYPE_CD =  ''' + DBLCBox005.KeyValue + '''                  ');
     CDSetsrch.SQL.Add( ' AND (RET_DTE IS NULL OR ( IN_DTE < ''' + DateToStr2(DTP1.Date) + ''' AND  RET_DTE > ''' + DateToStr2(DTP1.Date) + ''') )' );
     CDSetsrch.SQL.Add( ' AND LTRIM(RTRIM(JOBTYPE_CD)) IN (''13'',''17'',''23'',                 ');
     CDSetsrch.SQL.Add( ' ''31'',''32'',''33'',''34'',''35'',''36'',''37'',                      ');
     CDSetsrch.SQL.Add( ' ''38'',''40'',''43'',''44'',''45'',''47'',''48'',''49'',''71'',        ');
     CDSetsrch.SQL.Add( ' ''50'',''51'',''52'',''54'',''55'',                                    ');
     CDSetsrch.SQL.Add( ' ''72'',''73'',''74'',''75'',''76'',''77'',''80'',                      ');
     CDSetsrch.SQL.Add( ' ''81'',''99'' )                                                        ');
     CDSetsrch.SQL.Add( ' AND LTRIM(RTRIM(ENTR_CLS_CD)) NOT IN (                                 ');
     CDSetsrch.SQL.Add( ' ''28'',''29'',''30'',''31'',''32'',''33'',''34'',                      ');
     CDSetsrch.SQL.Add( ' ''35'',''38'',''39'',''40'',''41'',''42'',''44'',                      ');
     CDSetsrch.SQL.Add( ' ''45'',''48'',''61'',''62'')                                           ');

      if Index_String <> '' then
        CDSetsrch.SQL.Add( ' ORDER BY ' + Index_String + '                                       ');

     //CDSetsrch.SQL.Text :=  sString;
     Memo1.Text := CDSetsrch.SQL.Text;
     CDSetsrch.Active:= True;

     //직종별 호봉승급대상자 인원수 조회
     sString := '';
     CDSetcnt.Active:= False;
     CDSetcnt.SQL.Clear;
     sString := ' SELECT  JOBTYPE_CD, COUNT(JOBTYPE_CD) CNT                                       '
               +' FROM GAINSAMT                                                                   '
               +' WHERE SUBSTRING(PYSTEP_DTE,5,2) = ''' + Copy(combx_MM.Text, 1,2) + '''          '
               +' AND PYSTEP_DTE <= ''' + Copy(DateToStr2(DTP1.Date),1,6) + '''                   '
               +' AND RET_DTE IS NULL OR ( IN_DTE < ''' + DateToStr2(DTP1.Date) + ''' AND  RET_DTE > ''' + DateToStr2(DTP1.Date) + ''' )'
               +' AND LTRIM(RTRIM(JOBTYPE_CD))  IN (''13'',''17'',''23'',                         '
               +' ''31'',''32'',''33'',''34'',''35'',''36'',''37'',                               '
               +' ''38'',''40'',''43'',''44'',''45'',''47'',''48'',''49'',''71'',                 '
               +' ''50'',''51'',''52'',''54'',''55'',                                             '
               +' ''72'',''73'',''74'',''75'',''76'',''77'',''80'',                               '
               +' ''81'',''99'')                                                                  '
               +' AND LTRIM(RTRIM(ENTR_CLS_CD)) NOT IN (                                          '
               +' ''28'',''29'',''30'',''31'',''32'',''33'',''34'',                               '
               +' ''35'',''38'',''39'',''40'',''41'',''42'',''44'',                               '
               +' ''45'',''48'',''61'',''62'')                                                    ';

     if Trim(dblcbx_DEPT_CD.Text) <> '' then
        sString := sString + ' AND DEPT_CD =  ''' + dblcbx_DEPT_CD.KeyValue + ''' ';

     if Trim(DBLCBox005.Text) <> '' then
        sString := sString + ' AND JOBTYPE_CD =  ''' + DBLCBox005.KeyValue + ''' ';

     sString := sString + ' GROUP BY JOBTYPE_CD';

 

     CDSetcnt.SQL.Text := sString;
     CDSetcnt.Active:= True;

     //확인버튼
     bbt_confirm.Enabled := True ;
     bbt_print.Enabled   := True ;
     bbt_process.Enabled := True ;
     bbt_delete.Enabled  := True ;
     bbt_EXCEL.Enabled   := True ;
     
     //호봉이 한지리로 들어 갔을 때 앞에 0을 붙인다.
     if ( Length(CDSetsrch.FieldByName('PYSTEP').AsString) = 1 ) then
     begin
        CDSetsrch.FieldByName('PYSTEP').AsString :=
              '0'+IntToStr(CDSetsrch.FieldByName('PYSTEP').AsInteger) ;
     end;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;

end;

procedure TGA3020S.bbt_closeClick(Sender: TObject);
begin
   GA3020S.Close;
   GA3020S.Free;
end;

procedure TGA3020S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3020S := nil;
   Action := caFree;
end;

procedure TGA3020S.CDSetsrchCalcFields(DataSet: TDataSet);
begin
   //그리드에 번호를 매긴다
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);

   //호봉이 한지리로 들어 갔을 때 앞에 0을 붙인다.
   if ( Length(CDSetsrch.FieldByName('PYSTEP').AsString) = 1 ) then
   begin
      CDSetsrch.FieldByName('PYSTEP').AsString :=
            '0'+IntToStr(CDSetsrch.FieldByName('PYSTEP').AsInteger) ;
   end;
 //승급호봉
/////1)2008.08.25 시스템개선 요청서 반영 총무과-3424호   -START
///1급~3급
 IF (CDSetsrch.FieldByName('POSRK_CD').AsString = '31' ) or
    (CDSetsrch.FieldByName('POSRK_CD').AsString = '32' ) or
    (CDSetsrch.FieldByName('POSRK_CD').AsString = '33' ) THEN
    BEGIN
     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'A2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'A3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'A4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'A5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'A6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A6' ) then
     DataSet.FieldByName('Ca_PYSTEP').AsString := 'A7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'A8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'A9';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'A9' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B1';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B6' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'B8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'B9';
    END
 ///4급
  ELSE IF ( CDSetsrch.FieldByName('POSRK_CD').AsString = '34' )  THEN
   BEGIN
     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C6' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'C9';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'C9' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D1';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D6' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'D8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'D9';
   END
 ////원무직
  ELSE IF (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '51' ) or
          (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '52' ) or
          (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '55' ) THEN
    BEGIN
     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'G2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'G3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'G4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'G5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'G6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G6' ) then
     DataSet.FieldByName('Ca_PYSTEP').AsString := 'G7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'G8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'G9';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'G9' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H1';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H6' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'H8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'H9';

    END
////그외 사무직 5급6급
  ELSE
   BEGIN
     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'E2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'E3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'E4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'E5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'E6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E6' ) then
     DataSet.FieldByName('Ca_PYSTEP').AsString := 'E7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'E8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'E9';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'E9' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F1';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F1' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F2';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F2' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F3';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F3' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F4';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F4' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F5';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F5' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F6';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F6' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F7';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F7' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F8';

     if ( CDSetsrch.FieldByName('PYSTEP').AsString = 'F8' ) then
       DataSet.FieldByName('Ca_PYSTEP').AsString := 'F9';

  END ;


/////1)2008.08.25 시스템개선 요청서 반영 총무과-3424호  -END

   //직종이 임상교수,전담의사, 연구전강, 촉탁의사직일때 호봉이 증가
   if (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '23' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '13' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '17' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '45' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '80' ) then
   begin
      if ( CDSetsrch.FieldByName('PYSTEP').AsString > '00' ) and
         ( CDSetsrch.FieldByName('PYSTEP').AsString <= '08' ) then
        DataSet.FieldByName('Ca_PYSTEP').AsString :=
            '0'+IntToStr(DataSet.FieldByName('PYSTEP').AsInteger + 1) ;

      if ( CDSetsrch.FieldByName('PYSTEP').AsString > '08' ) and
         ( CDSetsrch.FieldByName('PYSTEP').AsString <= '98' ) then
        DataSet.FieldByName('Ca_PYSTEP').AsString :=
            IntToStr(DataSet.FieldByName('PYSTEP').AsInteger + 1) ;
   end;

   //일반직일때 호봉이 감소
   if (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '31' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '32' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '33' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '34' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '35' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '36' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '37' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '38' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '40' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '43' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '44' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '45' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '46' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '47' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '48' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '49' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '50' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '51' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '52' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '54' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '55' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '71' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '72' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '73' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '74' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '75' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '76' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '77' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '81' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '99' ) then
   begin

      if ( CDSetsrch.FieldByName('PYSTEP').AsString > '00' ) and    //수정함
         ( CDSetsrch.FieldByName('PYSTEP').AsString <= '10' ) then
        DataSet.FieldByName('Ca_PYSTEP').AsString :=
            '0'+IntToStr(DataSet.FieldByName('PYSTEP').AsInteger - 1) ;

      if ( CDSetsrch.FieldByName('PYSTEP').AsString > '10' ) and
         ( CDSetsrch.FieldByName('PYSTEP').AsString <= '98' ) then
        DataSet.FieldByName('Ca_PYSTEP').AsString :=
            IntToStr(DataSet.FieldByName('PYSTEP').AsInteger - 1) ;
   end;

   //한계호봉일때 (직종,직급첵크)   -사무직
   if (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '31' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '32' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '33' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '34' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '35' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '36' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '37' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '38' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '72' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '73' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '74' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '75' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '76' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '77' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '71' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '48' ) or  //촉탁약무직
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '54' ) or  //연구직
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '47' ) then
   begin
      if (CDSetsrch.FieldByName('POSRK_CD').AsString = '31' ) or
         (CDSetsrch.FieldByName('POSRK_CD').AsString = '32' ) or
         (CDSetsrch.FieldByName('POSRK_CD').AsString = '33' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '01' ) then //00
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'A1';         //01

//// 2)2008.08.25 시스템개선 요청서 반영 총무과-3424호   -START
      if (CDSetsrch.FieldByName('POSRK_CD').AsString = '34' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '06' ) then //05
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'C1';         //06


{ 2008.08.25 사용본
      if (CDSetsrch.FieldByName('POSRK_CD').AsString = '35' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '14' ) then //13
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'A1';         //14

      if (CDSetsrch.FieldByName('POSRK_CD').AsString = '36' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '16' ) then //15
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'A1';         //16
 2008.08.25 사용본}
       if (CDSetsrch.FieldByName('POSRK_CD').AsString = '35' ) or
          (CDSetsrch.FieldByName('POSRK_CD').AsString = '36' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '10' ) then //15
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';         //16
//// 2)2008.08.25 시스템개선 요청서 반영 총무과-3424호   -END
   end;

//// 3)2008.08.25 시스템개선 요청서 반영 총무과-3424호   -START
   //한계호봉일때 (직종,직무체크)  -원무직
{2008.08.25
   if (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '40' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '43' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '48' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '81' ) or
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '99' ) then
2008.08.25}
   if (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '51' ) or  //원무직
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '52' ) or  //간호원무직
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '55' ) or  //촉탁원무직
      (CDSetsrch.FieldByName('JOBTYPE_CD').AsString = '99' ) then
   begin
    //  if (CDSetsrch.FieldByName('JOB_CD').AsString = '' ) then
{///2008.08.25
       //  if ( CDSetsrch.FieldByName('PYSTEP').AsString = '01' ) then //00
       //    DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';         //01
2008.08.25}
////3)2008.08.25 시스템개선 요청서 반영 총무과-3424호   -END
      if ( CDSetsrch.FieldByName('PYSTEP').AsString = '08' ) then  //12
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'G1';          //13

      if (CDSetsrch.FieldByName('JOB_CD').AsString = '11' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '13' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '14' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '15' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '17' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '18' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '38' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '59' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '16' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '01' ) then  //00
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';          //01

      if (CDSetsrch.FieldByName('JOB_CD').AsString = '19' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '21' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '04' ) then  //03
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';          //04

      if (CDSetsrch.FieldByName('JOB_CD').AsString = '32' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '33' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '35' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '47' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '10' ) then  //09
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';          //10

      if (CDSetsrch.FieldByName('JOB_CD').AsString = '22' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '23' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '10' ) then  //11
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';          //12

      if (CDSetsrch.FieldByName('JOB_CD').AsString = '24' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '42' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '10' ) then  //12
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';          //13

      if (CDSetsrch.FieldByName('JOB_CD').AsString = '12' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '25' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '26' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '27' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '28' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '29' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '31' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '37' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '39' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '41' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '43' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '44' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '45' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '46' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '50' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '60' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '61' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '69' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '71' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '72' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '75' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '81' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '82' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '83' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '85' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '86' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '87' ) or
         (CDSetsrch.FieldByName('JOB_CD').AsString = '99' ) then
         if ( CDSetsrch.FieldByName('PYSTEP').AsString = '10' ) then  //15
           DataSet.FieldByName('Ca_PYSTEP').AsString :=  'E1';          //16

   end;

end;


Function TGA3020S.FMaxSeqResurn(sId,sDte : String) : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;

    with GET_SEQ do
    begin
      Sql.Clear;
      Sql.Add(' SELECT MAX(SEQ) SEQ FROM GAAPOINT ');
      Sql.Add(' WHERE ID = ' + '''' + Trim(sId) + ''' ');
      Sql.Add('   AND DTE = ' + '''' + Trim(sDte) + ''' ');
      Open;
        if RecordCount > 0 then
        begin
          Result := fields[0].AsInteger  + 1;
        end
        else
          Result := 1;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA3020S.bbt_processClick(Sender: TObject);
var
  wQuery : TADOQuery;
  wRc    : Integer;
  nNum : Integer;
begin
  if (ed_CTNT.Text = '') then
  begin
     MessageDlg('발령내역을 입력하세요.', mtWarning, [mbOk], 0);
     ed_CTNT.SetFocus;
     Exit;
  end;

   case MessageDlg('호봉승급처리하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
      mrNo : Exit;
   end;

  try
    Pnl_Progress.Visible := True;
    PBar1.Position := 0;
    PBar1.Max := CDSetsrch.RecordCount;

    sysDelay(1);

    //서버로 보내기전에 클라이언트에서 저장한다.
    if CDSetsrch.State in [dsEdit, dsInsert] then CDSetsrch.Post;

    with CDSetsrch do
    begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GADMCOS.ADOConn;
      wRc := begin_work(wQuery);

      First;
      while Not EOF do
      begin
        nNum := FMaxSeqResurn(CDSetsrch.FieldByName('ID').AsString,DateToStr2(DTP1.Date));

        wQuery.SQL.Clear;
        wQuery.SQL.Text := ' insert into GAAPOINT '
                         + '  (  ID          '
                         + '  ,  SEQ         '
                         + '  ,  DTE         '
                         + '  ,  CLS_CD      '
                         + '  ,  JOBTYPE_CD  '
                         + '  ,  POSRK_CD    '
                         + '  ,  PYSTEP      '
                         + '  ,  BLN_CD      '
                         + '  ,  WKAT_CD     '
                         + '  ,  CTNT        '
                         + '  ,  JOB_CD      '
                         + '  ,  EDIT_DTE    '
                         + '  ,  EDIT_ID  )  '
                         + ' VALUES          '
                         + '  (  rtrim('''+ FieldByName('ID').AsString + ''') '
                         + '   , '        + IntToStr(nNUM) +  ''
                         //+ '   , '        + GET_SEQ.FieldByName('SEQ').AsString +  ''
                         + '   , rtrim('''+ DateToStr2(DTP1.Date) + ''') '
                         + '   , ''16'' '                                     //정기승급
                         + '   , rtrim('''+ FieldByName('JOBTYPE_CD').AsString + ''') '
                         + '   , rtrim('''+ FieldByName('POSRK_CD').AsString + ''') '
                         + '   , rtrim('''+ FieldByName('Ca_PYSTEP').AsString + ''') '
                         + '   , rtrim('''+ FieldByName('DEPT_CD').AsString + ''') '
                         + '   , rtrim('''+ FieldByName('COST_UNT_CD').AsString + ''') '
                         + '   , rtrim('''+ ed_CTNT.Text   + ''') '
                         + '   , rtrim('''+ FieldByName('JOB_CD').AsString + ''') '
                         + '   , CONVERT(VARCHAR(8), GETDATE(), 112) '
                         + '   , rtrim('''+ sUserID + ''')) ';


        wQuery.ExecSQL;

        wQuery.SQL.Clear;
        wQuery.SQL.Text := ' EXEC PRC_GAAPOINT '
                          +' ''' + FieldByName('ID').AsString + ''' ';
        wQuery.ExecSQL;
        Next;
      end;
    end;

  except
    on E: Exception do begin
       wRc := rollback_work(wQuery );
       Pnl_Progress.Visible := False;
       Screen.Cursor := crDefault;
       ShowMessage('저장 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
       Exit;
    end;
  end;

  wRc := commit_work(wQuery);
  wQuery.Destroy ;

  CDSetsrch.EnableControls ;
  CDSetsrch.First;
  Pnl_Progress.Visible := False;
  Screen.Cursor := crDefault;
  ShowMessage('저장이 완료되었습니다.');
end;

procedure TGA3020S.bbt_confirmClick(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    GA3021S := TGA3021S.create(nil);

    Screen.Cursor := crDefault;
    if GA3021S.showModal = mrOk then
    begin

    end;

  finally
    GA3021S.Free;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3020S.cbx_Dept_cdClick(Sender: TObject);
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

procedure TGA3020S.BitBtnExcel1Click(Sender: TObject);
var
  sFileName : String;
begin
  try
    if CDSetsrch.IsEmpty then
    begin
      MessageDlg('변환할 내용이 없습니다 !', mtWarning, [mbOk], 0);
      Exit;
    end;

    if SaveDialog1.Execute then   { Display Save dialog box}
    begin
      CDSetsrch.DisableControls;
      pl_Wait2.Visible := True;
      Label6.Caption := '자료변환 중 입니다 !';
      sysDelay(1);

      sFileName := SaveDialog1.FileName;
    end;
  finally
    CDSetsrch.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA3020S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005.KeyValue := '';
end;

procedure TGA3020S.dblcbx_DEPT_CDEnter(Sender: TObject);
begin
  if (dblcbx_DEPT_CD.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblcbx_DEPT_CD.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  dblcbx_DEPT_CD.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA3020S.dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   dblcbx_DEPT_CD.KeyValue := '';
end;

procedure TGA3020S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    dblcbx_DEPT_CD.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  dblcbx_DEPT_CD.Visible := True;
end;

procedure TGA3020S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];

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

procedure TGA3020S.bbt_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSetsrch.IsEmpty then   exit;

  CDSToExcel(CDSetsrch);
end;


procedure TGA3020S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSetsrch.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSetsrch.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSetsrch.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3020S.bbt_deleteClick(Sender: TObject);
begin
  if CDSetsrch.IsEmpty then
    exit;

  CDSetsrch.Delete;
end;

procedure TGA3020S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_F12 then
  begin
    if memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
