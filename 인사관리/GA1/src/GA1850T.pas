// 프로그램명 : 각종인사현황인쇄(GA1850S)
unit GA1850T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Spin, DBCtrls, Db, DBClient, Grids,
  DBGrids, Variants, ADODB;

type
  TGA1850S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    rg_1: TRadioGroup;
    gb_1: TGroupBox;
    DBLCBox0507: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox009: TDBLookupComboBox;
    DTP_indate1: TDateTimePicker;
    DTP_indate2: TDateTimePicker;
    DTP_retdate1: TDateTimePicker;
    DTP_retdate2: TDateTimePicker;
    cbx_indate: TCheckBox;
    cbx_retdate: TCheckBox;
    Label5: TLabel;
    Label6: TLabel;
    DBLCBox043: TDBLookupComboBox;
    Label7: TLabel;
    Label8: TLabel;
    DBLCBox045: TDBLookupComboBox;
    DTP21: TDateTimePicker;
    DTP22: TDateTimePicker;
    Label10: TLabel;
    Label11: TLabel;
    DBLCBox024: TDBLookupComboBox;
    Label12: TLabel;
    DS1: TDataSource;
    DS3: TDataSource;
    DS4: TDataSource;
    DS2: TDataSource;
    DBLCBox099: TDBLookupComboBox;
    cbb_Dept: TComboBox;
    gbx_3401B: TGroupBox;
    Label9: TLabel;
    Label13: TLabel;
    Label14: TLabel;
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
    Panel5: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    CDSet1: TADOQuery;
    CDSet1DEPT_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_HDC_CD: TStringField;
    CDSet1Lu_HDC_TYPE: TStringField;
    CDSet1HDC_CD: TStringField;
    CDSet1HDC_TYPE: TStringField;
    CDSet1A: TStringField;
    CDSet2: TADOQuery;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2SSN: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2IN_DTE: TStringField;
    CDSet2PPTIME_TO: TStringField;
    CDSet2ADDR: TStringField;
    CDSet2Lu_ADDR_ZIP: TStringField;
    CDSet2ADDR_ZIP: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2Ca_ADDRESS: TStringField;
    CDSet3: TADOQuery;
    CDSet3ID: TStringField;
    CDSet3DEPT_CD: TStringField;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3NM: TStringField;
    CDSet3SSN: TStringField;
    CDSet3BOHUN_NO: TStringField;
    CDSet3BOHUN_CD: TStringField;
    CDSet3BOHUN_ORG: TStringField;
    CDSet3IN_DTE: TStringField;
    CDSet3SCHOLAR_CLS_CD: TStringField;
    CDSet3Lu_Scholar_Cls_Cd: TStringField;
    CDSet3Lu_BOHUN_CD: TStringField;
    CDSet3Lu_JOBTYPE_CD: TStringField;
    CDSet3Lu_DEPT_CD: TStringField;
    CDSet3POSRK_CD: TStringField;
    CDSet4: TADOQuery;
    CDSet4Lu_JOBTYPE_CD: TStringField;
    CDSet4Lu_DEPT_CD: TStringField;
    CDSet4Lu_LIC_CD: TStringField;
    CDSet4DEPT_CD: TStringField;
    CDSet4JOBTYPE_CD: TStringField;
    CDSet4NM: TStringField;
    CDSet4LIC_CD: TStringField;
    CDSet4LIC_NO: TStringField;
    CDSet4LIC_ACQ_DTE: TStringField;
    CDSet4Lu_ORGN_CD: TStringField;
    CDSet4ORGN_CD: TStringField;
    CDSet4ID: TStringField;
    CDSet4POSRK_CD: TStringField;
    BitBtn1: TBitBtn;
    CheckBox1: TCheckBox;
    bbt_Preview: TBitBtn;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSet1tmpCalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox005Click(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox009KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox045KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox043KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox024KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure rg_1Click(Sender: TObject);
    procedure cbx_indateClick(Sender: TObject);
    procedure cbx_retdateClick(Sender: TObject);
    procedure Condition_Clear;
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DeptExit(Sender: TObject);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbx_Dept_cdClick(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    SeqCaption, SeqName, Index_String : String;  {출력순서를 받기위한 변수}
    procedure ExcelDown_Procedure(AQuery : TADOQuery);
  public
    st_DeptCd : TStringList;
    { Public declarations }
  end;

var
  GA1850S: TGA1850S;

implementation

uses
    GA8700B, GA8720B, GA8730B, GA8770B, GADMCOT, mUtils;

{$R *.DFM}


procedure TGA1850S.FormShow(Sender: TObject);
var
   Year, Month, Day, Month2: Word;
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;

    with GADMCOS do
    begin
      // 부서
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;
      // 직종
      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;
      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;
      // 장애대상자등급
      CDSet043.Active := False;
      CDSet043.Active := True;
      // 장애유형
      CDSet045.Active := False;
      CDSet045.Active := True;
      // 우편번호
      CDSetZIP.Active := False;
      CDSetZIP.Active := True;
      // 학력구분
      CDSet021.Active := False;
      CDSet021.Active := True;
      // 보훈대상자등급
      CDSet042.Active := False;
      CDSet042.Active := True;
      // 자격면허
      CDSet024.Active := False;
      CDSet024.Active := True;
      // 수여기관
      CDSet032.Active := False;
      CDSet032.Active := True;
    end;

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
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DTP_indate1.Date  := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_indate2.Date  := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_retdate1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_retdate2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      // 시간제계약종료일자
      // 현재날짜로 세팅
      DTP21.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

    // 6달이후로 세팅
    DecodeDate(DTP21.Date, Year, Month, Day);
    Month2 := Month + 6 ;

    if Month2 > 12 then
    begin
      Year   := Year + 1;
      Month2 := Month2 - 12
    end;

    DTP22.Date :=  EncodeDate(Year,Month2,Day);

    TRadioButton(rg_1.Controls[1]).Enabled := False;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1850S.bbt_closeClick(Sender: TObject);
begin
   GA1850S.Close;
   GA1850S.Free;
end;

procedure TGA1850S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA1850S := nil;
   Action := caFree;
end;

procedure TGA1850S.bbt_printClick(Sender: TObject);
var
   strGA8720R, strGA8730R, strGA8700R, strGA8770R : string;
   strGA8720R2, strGA8730R2, strGA8700R2, strGA8770R2 : string;
   sString : String;
begin
   if rg_1.ItemIndex = -1 then
   begin
     MessageDlg('출력물을 선택하십시오.', mtWarning, [mbOk], 0);
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     Case rg_1.ItemIndex of
     0 :  // 장애인고용명단
        begin
          GA8720R := TGA8720R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 장애대상자를 조회한다
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet1.Active := False;
          CDSet1.SQL.Clear;

          sString := ' SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, ID, NM, '
                    +'    SSN, HDC_CD, HDC_TYPE '
                    +' FROM GAINSAMT '
                    +' WHERE HDC_CD IS NOT NULL ';
          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 장애유형
          if (DBLCBox045.Text <> '') then
            sString := sString + ' AND HDC_TYPE = ''' + DBLCBox045.KeyValue + ''' ';
          // 장애등급
          if (DBLCBox043.Text <> '') then
            sString := sString + ' AND HDC_CD = ''' + DBLCBox043.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND RET_DTE IS NULL ';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet1.SQL.Text := sString;
          CDSet1.Active := True;

          if CDSet1.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;

          //조회조건을 찍는다.
          strGA8720R := '조회조건 =';
          if (DBLCBox099.Text <> '' ) then
             strGA8720R := strGA8720R + ' 소속부서:'+ DBLCBox099.Text ;
          if (DBLCBox005.Text <> '' ) then
             strGA8720R := strGA8720R + ' 직종:'    + DBLCBox005.Text ;
          if (DBLCBox0507.Text <> '' ) then
             strGA8720R := strGA8720R + ' 직급:'    + DBLCBox0507.Text ;
          if (DBLCBox009.Text <> '' ) then
             strGA8720R := strGA8720R + ' 직무:'    + DBLCBox009.Text ;
          if (DBLCBox043.Text <> '' ) then
             strGA8720R := strGA8720R + ' 장애등급:'+ DBLCBox043.Text ;
          if (DBLCBox045.Text <> '' ) then
             strGA8720R := strGA8720R + ' 장애유형:'+ DBLCBox045.Text ;

          if   (DBLCBox099.Text  = '' ) and (DBLCBox005.Text = '' )
           and (DBLCBox0507.Text = '' ) and (DBLCBox009.Text = '' )
           and (DBLCBox043.Text  = '' ) and (DBLCBox045.Text = '' ) then
             strGA8720R := strGA8720R + ' 전체';

          //조회조건2(입사일자, 퇴사일자)
          strGA8720R2 := '' ;
          if (cbx_indate.State = cbchecked ) then
          begin
            strGA8720R2 := '입사일자 : '     + DateToStr(DTP_indate1.Date) ;
            strGA8720R2 := strGA8720R2 +' ~ '+ DateToStr(DTP_indate2.Date) ;
          end;

          if (cbx_retdate.State = cbchecked ) then
          begin
            strGA8720R2 := strGA8720R2+'   퇴사일자 :  '+ DateToStr(DTP_retdate1.Date) ;
            strGA8720R2 := strGA8720R2 +' ~ '+ DateToStr(DTP_retdate2.Date) ;
          end;

          GA8720R.qrl_Condition.Caption  := strGA8720R ;
          GA8720R.qrl_Condition2.Caption := strGA8720R2 ;

          GA8720R.QRLabelDate.Caption :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').AsString;


          {출력순서를 레포트에 보여주는 부분}
          GA8720R.qrlb_Sequence.Caption :=  pn_Seq1.Caption+'  '
                                           +pn_Seq2.Caption+'  '
                                           +pn_Seq3.Caption+'  '
                                           +pn_Seq4.Caption;

          Screen.Cursor := crDefault ;
                                                
          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8720R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8720R.QuickRep1.Print;
          GA8720R.Close;
        end;
     1 :  // 시간제해약자명단
        begin
          GA8700R := TGA8700R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 시간제해약자명단을 조회한다.
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet2.Active := False;
          CDSet2.SQL.Clear;

          sString := ' SELECT ID, NM, SSN, DEPT_CD, IN_DTE, PPTIME_TO, '
                    +'    ADDR, ADDR_ZIP, JOBTYPE_CD, POSRK_CD '
                    +' FROM GAINSAMT '
                    +' WHERE PPTIME_TO BETWEEN ''' + DateToStr2(DTP21.Date) + ''' AND ''' + DateToStr2(DTP22.Date) + ''' ';

          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 장애유형
          if (DBLCBox045.Text <> '') then
            sString := sString + ' AND HDC_TYPE = ''' + DBLCBox045.KeyValue + ''' ';
          // 장애등급
          if (DBLCBox043.Text <> '') then
            sString := sString + ' AND HDC_CD = ''' + DBLCBox043.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND RET_DTE IS NULL ';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet2.SQL.Text := sString;
          CDSet2.Active:= True;

          if CDSet2.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;

          //조회조건을 찍는다.
          strGA8700R := '조회조건 = ';
          if (DBLCBox099.Text <> '' ) then
             strGA8700R := strGA8700R + ' 소속부서:'+ DBLCBox099.Text ;

          if (DBLCBox005.Text <> '' ) then
             strGA8700R := strGA8700R + ' 직종:'    + DBLCBox005.Text ;

          if (DBLCBox0507.Text <> '' ) then
             strGA8700R := strGA8700R + ' 직급:'    + DBLCBox0507.Text ;

          if (DBLCBox009.Text <> '' ) then
             strGA8700R := strGA8700R + ' 직무:'    + DBLCBox009.Text ;

          if  (DBLCBox099.Text  = '' ) and (DBLCBox005.Text = '' )
          and (DBLCBox0507.Text = '' ) and (DBLCBox009.Text = '' ) then
             strGA8700R := strGA8700R + ' 전체';

          if (cbx_indate.State = cbchecked ) then
          begin
             strGA8700R := strGA8700R + ' 입사일자 :'+ DateToStr(DTP_indate1.Date) ;
             strGA8700R := strGA8700R +' ~ '+ DateToStr(DTP_indate2.Date) ;
          end;

          GA8700R.QRLabelDate.Caption :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').AsString;

          GA8700R.qrl_Condition.Caption := strGA8700R ;

          //조회기간을 찍는다.
          GA8700R.QRLabelFrom.Caption := DateToStr(DTP21.Date);
          GA8700R.QRLabelTo.Caption   := DateToStr(DTP22.Date);

          {출력순서를 레포트에 보여주는 부분}
          GA8700R.qrlb_Sequence.Caption :=  pn_Seq1.Caption+'  '
                                           +pn_Seq2.Caption+'  '
                                           +pn_Seq3.Caption+'  '
                                           +pn_Seq4.Caption;

          Screen.Cursor := crDefault ;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8700R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8700R.QuickRep1.Print;
          GA8700R.Close;
        end;
     2 :  // 보훈대상자명단
        begin
          GA8730R := TGA8730R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 보훈대상자를 조회한다
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet3.Active := False;
          CDSet3.SQL.Clear;

          sString := ' SELECT A.ID ID, A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                    +'    A.POSRK_CD POSRK_CD, A.NM NM, A.SSN SSN, '
                    +'    A.BOHUN_NO BOHUN_NO, A.BOHUN_CD BOHUN_CD, '
                    +'    A.BOHUN_ORG BOHUN_ORG, A.IN_DTE IN_DTE, '
                    +'    B.SCHOLAR_CLS_CD SCHOLAR_CLS_CD '
                    +' FROM GAINSAMT A, GASCHOLT B '
                    +' WHERE A.BOHUN_CD IS NOT NULL '
                    +' AND A.ID = B.ID ';

          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND A.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND A.IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND A.RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND A.RET_DTE IS NULL ';

          sString := sString + ' AND B.SCHOLAR_SDTE = (SELECT MAX(SCHOLAR_SDTE) FROM GASCHOLT WHERE ID =A.ID ) ';

          sString := sString + ' UNION ';

          sString := sString + ' SELECT A.ID ID, A.DEPT_CD DEPT_CD, ';
          sString := sString + '    A.JOBTYPE_CD JOBTYPE_CD, A.POSRK_CD POSRK_CD, ';
          sString := sString + '    A.NM NM, A.SSN SSN, A.BOHUN_NO UN_NO, ';
          sString := sString + '    A.BOHUN_CD BOHUN_CD, A.BOHUN_ORG BOHUN_ORG, ';
          sString := sString + '    A.IN_DTE IN_DTE, NULL SCHOLAR_CLS_CD ';
          sString := sString + ' FROM GAINSAMT A, GASCHOLT B ';
          sString := sString + ' WHERE A.BOHUN_CD IS NOT NULL ';
          sString := sString + ' AND A.ID = B.ID ';
          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND A.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND A.IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND A.RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND A.RET_DTE IS NULL ';

          sString := sString + ' AND A.ID NOT IN (SELECT C.ID ';
          sString := sString + '                  FROM GAINSAMT C, GASCHOLT D ';
          sString := sString + '                  WHERE C.BOHUN_CD IS NOT NULL ';
          sString := sString + '                  AND C.ID = D.ID ';
          sString := sString + '                  AND D.SCHOLAR_SDTE = (SELECT MAX(SCHOLAR_SDTE) FROM GASCHOLT WHERE ID =C.ID ))';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet3.SQL.Text := sString;
          CDSet3.Active   := True;

          if CDSet3.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;

          //조회조건을 찍는다.
          strGA8730R := '조회조건 = ';
          if (DBLCBox099.Text <> '' ) then
             strGA8730R := strGA8730R + ' 소속부서:'+ DBLCBox099.Text ;

          if (DBLCBox005.Text <> '' ) then
             strGA8730R := strGA8730R + ' 직종:'    + DBLCBox005.Text ;

          if (DBLCBox0507.Text <> '' ) then
             strGA8730R := strGA8730R + ' 직급:'    + DBLCBox0507.Text ;

          if (DBLCBox009.Text <> '' ) then
             strGA8730R := strGA8730R + ' 직무:'    + DBLCBox009.Text ;

          if  (DBLCBox099.Text  = '' ) and (DBLCBox005.Text = '' )
          and (DBLCBox0507.Text = '' ) and (DBLCBox009.Text = '' ) then
             strGA8730R := strGA8730R + ' 전체';


          //조회조건2(입사일자, 퇴사일자)
          strGA8730R2 := '' ;
          if (cbx_indate.State = cbchecked ) then
          begin
             strGA8730R2 := '입사일자 : '     + DateToStr(DTP_indate1.Date) ;
             strGA8730R2 := strGA8730R2 +' ~ '+ DateToStr(DTP_indate2.Date) ;
          end;

          if (cbx_retdate.State = cbchecked ) then
          begin
             strGA8730R2 := strGA8730R2+'   퇴사일자 : '+ DateToStr(DTP_retdate1.Date) ;
             strGA8730R2 := strGA8730R2 +' ~ '+ DateToStr(DTP_retdate2.Date) ;
          end;

          GA8730R.QRLabelDate.Caption :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').AsString;

          GA8730R.qrl_Condition.Caption  := strGA8730R ;
          GA8730R.qrl_Condition2.Caption := strGA8730R2 ;

          {출력순서를 레포트에 보여주는 부분}
          GA8730R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                          +pn_Seq2.Caption+'  '
                                          +pn_Seq3.Caption+'  '
                                          +pn_Seq4.Caption;

          Screen.Cursor := crDefault ;
          
          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8730R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8730R.QuickRep1.Print;
          GA8730R.Close;
        end;
     3 :  // 자격및면허증보유현황
        begin
          GA8770R := TGA8770R.create(Application);
          //--------------------------------------------------------------------
          // Description	: 자격및면허보유현황을 조회한다
          // Relational Table: GAINSAMT, GAQULICT
          //--------------------------------------------------------------------
          CDSet4.Active := False;
          CDSet4.SQL.Clear;

          sString := ' SELECT A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                    +'    A.POSRK_CD POSRK_CD, A.NM NM, B.LIC_CD LIC_CD, '
                    +'    B.LIC_NO LIC_NO, B.LIC_ACQ_DTE LIC_ACQ_DTE, '
                    +'    B.ORGN_CD ORGN_CD, A.ID ID '
                    +' FROM GAINSAMT A, GAQULICT B '
                    +' WHERE A.ID = B.ID ';
          // 자격면허종류
          if (DBLCBox024.Text <> '') then
            sString := sString +' AND B.LIC_CD  = ''' + DBLCBox024.KeyValue + ''' ';
          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND RET_DTE IS NULL ';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet4.SQL.Text := sString;
          CDSet4.Active := True;

          if CDSet4.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;

          //조회조건을 찍는다.
          strGA8770R := '조회조건 = ';
          if (DBLCBox099.Text <> '' ) then
             strGA8770R := strGA8770R + ' 소속부서:'+ DBLCBox099.Text ;

          if (DBLCBox005.Text <> '' ) then
             strGA8770R := strGA8770R + ' 직종:'    + DBLCBox005.Text ;

          if (DBLCBox0507.Text <> '' ) then
             strGA8770R := strGA8770R + ' 직급:'    + DBLCBox0507.Text ;

          if (DBLCBox009.Text <> '' ) then
             strGA8770R := strGA8770R + ' 직무:'    + DBLCBox009.Text ;

          if (DBLCBox024.Text <> '') then
             strGA8770R := strGA8770R + ' 자격면허종류:'+ DBLCBox024.Text ;

          if    (DBLCBox099.Text  = '' ) and (DBLCBox005.Text = '' )
            and (DBLCBox0507.Text = '' ) and (DBLCBox009.Text = '' )
            and (DBLCBox024.Text  = '' ) then
             strGA8770R := strGA8770R + ' 전체';

          //조회조건2(입사일자, 퇴사일자)
          strGA8770R2 := '' ;
          if (cbx_indate.State = cbchecked ) then
          begin
             strGA8770R2 := '입사일자 : '     + DateToStr(DTP_indate1.Date) ;
             strGA8770R2 := strGA8770R2 +' ~ '+ DateToStr(DTP_indate2.Date) ;
          end;

          if (cbx_retdate.State = cbchecked ) then
          begin
             strGA8770R2 := strGA8770R2+'   퇴사일자 : '+ DateToStr(DTP_retdate1.Date) ;
             strGA8770R2 := strGA8770R2 +' ~ '+ DateToStr(DTP_retdate2.Date) ;
          end;

          GA8770R.QRLabelDate.Caption :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString
                                   + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').AsString;

          GA8770R.qrl_Condition.Caption  := strGA8770R ;
          GA8770R.qrl_Condition2.Caption := strGA8770R2 ;

          {출력순서를 레포트에 보여주는 부분}
          GA8770R.qrlb_Sequence.Caption :=  pn_Seq1.Caption+'  '
                                           +pn_Seq2.Caption+'  '
                                           +pn_Seq3.Caption+'  '
                                           +pn_Seq4.Caption;

          Screen.Cursor := crDefault ;

          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8770R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8770R.QuickRep1.Print;
          GA8770R.Close;
        end;
     end;

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA1850S.CDSet1tmpCalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('A').AsInteger := DataSet.RecNo;
end;

procedure TGA1850S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue : String;
begin
   if (DBLCBox005.KeyValue <> null) then
   begin
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter   := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active   := True;
   end;
end;

procedure TGA1850S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox099.KeyValue := '';
end;

procedure TGA1850S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox0507.KeyValue := '';
end;

procedure TGA1850S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005.KeyValue := '';
end;

procedure TGA1850S.DBLCBox009KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox009.KeyValue := '';
end;

procedure TGA1850S.DBLCBox045KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox045.KeyValue := '';
end;

procedure TGA1850S.DBLCBox043KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox043.KeyValue := '';
end;

procedure TGA1850S.DBLCBox024KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox024.KeyValue := '';
end;

procedure TGA1850S.Condition_Clear;
var
   Year, Month, Day, Month2: Word;
begin
   DBLCBOX099.KeyValue  := '';
   DBLCBOX005.KeyValue  := '';
   DBLCBOX0507.KeyValue := '';
   DBLCBOX009.KeyValue  := '';
   cbx_indate.Checked   := False;
   DTP_indate1.Date     := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP_indate2.Date     := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   cbx_retdate.Checked  := False;
   DTP_retdate1.Date    := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP_retdate2.Date    := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DBLCBOX045.KeyValue  := '';
   DBLCBOX043.KeyValue  := '';
   DTP21.Date           := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DecodeDate(DTP21.Date, Year, Month, Day);
   Month2 := Month + 6 ;
   if Month2 > 12 then
   begin
     Year   := Year + 1;
     Month2 := Month2 - 12
   end;
   
   DTP22.Date :=  EncodeDate(Year,Month2,Day);
   DBLCBox024.KeyValue := '';
end;

procedure TGA1850S.rg_1Click(Sender: TObject);
var
  iindex : integer;
begin
  label1.Enabled := True;
  label2.Enabled := True;
  label3.Enabled := True;
  label4.Enabled := True;

  if rg_1.ItemIndex <> iindex then Condition_Clear;
  case rg_1.ItemIndex of
  0 :  // 장애인고용명단
      begin
        iindex              := rg_1.ItemIndex;
        cbb_Dept.Enabled    := True;
        DBLCBOX099.Enabled  := True;
        DBLCBOX005.Enabled  := True;
        DBLCBOX0507.Enabled := True;
        DBLCBOX009.Enabled  := True;
        cbx_indate.Enabled  := True;
        cbx_retdate.Enabled := True;
        label7.Enabled      := True;
        DBLCBOX045.Enabled  := True;
        label8.Enabled      := True;
        DBLCBOX043.Enabled  := True;
        Label11.Enabled     := False;
        DTP21.Enabled       := False;
        DTP22.Enabled       := False;
        Label12.Enabled     := False;
        DBLCBox024.Enabled  := False;
      end;
  1 :  // 시간제해약자명단
      begin
        iindex              := rg_1.ItemIndex;
        cbb_Dept.Enabled    := True;
        DBLCBOX099.Enabled  := True;
        DBLCBOX005.Enabled  := True;
        DBLCBOX0507.Enabled := True;
        DBLCBOX009.Enabled  := True;
        cbx_indate.Enabled  := True;
        cbx_retdate. Enabled:= False;
        label7.Enabled      := False;
        DBLCBOX045.Enabled  := False;
        label8.Enabled      := False;
        DBLCBOX043.Enabled  := False;
        Label11.Enabled     := True;
        DTP21.Enabled       := True;
        DTP22.Enabled       := True;
        Label12.Enabled     := False;
        DBLCBox024.Enabled  := False;
      end;
  2 :  // 보훈대상자명단
      begin
        iindex              := rg_1.ItemIndex;
        cbb_Dept.Enabled    := True;
        DBLCBOX099.Enabled  := True;
        DBLCBOX005.Enabled  := True;
        DBLCBOX0507.Enabled := True;
        DBLCBOX009.Enabled  := True;
        cbx_indate.Enabled  := True;
        cbx_retdate. Enabled:= True;
        label7.Enabled      := False;
        DBLCBOX045.Enabled  := False;
        label8.Enabled      := False;
        DBLCBOX043.Enabled  := False;
        Label11.Enabled     := False;
        DTP21.Enabled       := False;
        DTP22.Enabled       := False;
        Label12.Enabled     := False;
        DBLCBox024.Enabled  := False;
      end;
  3 :  // 자격및면허증보유현황
      begin
        iindex              := rg_1.ItemIndex;
        cbb_Dept.Enabled    := True;
        DBLCBOX099.Enabled  := True;
        DBLCBOX005.Enabled  := True;
        DBLCBOX0507.Enabled := True;
        DBLCBOX009.Enabled  := True;
        cbx_indate.Enabled  := True;
        cbx_retdate. Enabled:= True;
        label7.Enabled      := False;
        DBLCBOX045.Enabled  := False;
        label8.Enabled      := False;
        DBLCBOX043.Enabled  := False;
        Label11.Enabled     := False;
        DTP21.Enabled       := False;
        DTP22.Enabled       := False;
        Label12.Enabled     := True;
        DBLCBox024.Enabled  := True;
      end;
  end;
end;

procedure TGA1850S.cbx_indateClick(Sender: TObject);
begin
  if  ( cbx_indate.State =  cbChecked ) then
  begin
    DTP_indate1.Enabled := True;
    DTP_indate2.Enabled := True;
  end
  else
  begin
    DTP_indate1.Enabled := False;
    DTP_indate2.Enabled := False;
  end;
end;

procedure TGA1850S.cbx_retdateClick(Sender: TObject);
begin
  if ( cbx_retdate.State = cbChecked ) then
  begin
    DTP_retdate1.Enabled := True;
    DTP_retdate2.Enabled := True;
  end
  else
  begin
    DTP_retdate1.Enabled := False;
    DTP_retdate2.Enabled := False;
  end;
end;

procedure TGA1850S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA1850S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible   := False;
  DBLCBox099.Visible := True;
end;

procedure TGA1850S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible   := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA1850S.cbx_Dept_cdClick(Sender: TObject);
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

procedure TGA1850S.CDSet2CalcFields(DataSet: TDataSet);
begin
   CDSet2Ca_ADDRESS.Value :=  CDSet2Lu_ADDR_ZIP.AsString +CDSet2ADDR.AsString
end;


procedure TGA1850S.ExcelDown_Procedure(AQuery : TADOQuery);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if AQuery.IsEmpty then  exit;
  CDSToExcel(AQuery);
end;


procedure TGA1850S.BitBtn1Click(Sender: TObject);
var
   strGA8720R, strGA8730R, strGA8700R, strGA8770R : string;
   strGA8720R2, strGA8730R2, strGA8700R2, strGA8770R2 : string;
   sString : String;
begin
   if rg_1.ItemIndex = -1 then
   begin
     MessageDlg('출력물을 선택하십시오.', mtWarning, [mbOk], 0);
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     Case rg_1.ItemIndex of
     0 :  // 장애인고용명단
        begin
          //--------------------------------------------------------------------
          // Description	: 장애대상자를 조회한다
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet1.Active := False;
          CDSet1.SQL.Clear;

          sString := ' SELECT DEPT_CD, JOBTYPE_CD, POSRK_CD, ID, NM, '
                    +'    SSN, HDC_CD, HDC_TYPE '
                    +' FROM GAINSAMT '
                    +' WHERE HDC_CD IS NOT NULL ';
          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 장애유형
          if (DBLCBox045.Text <> '') then
            sString := sString + ' AND HDC_TYPE = ''' + DBLCBox045.KeyValue + ''' ';
          // 장애등급
          if (DBLCBox043.Text <> '') then
            sString := sString + ' AND HDC_CD = ''' + DBLCBox043.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND RET_DTE IS NULL ';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet1.SQL.Text := sString;
          CDSet1.Active   := True;

          if CDSet1.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;
          ExcelDown_Procedure(CDSet1);
          Screen.Cursor := crDefault ;//모래시계끝
        end;
     1 :  // 시간제해약자명단
        begin
          //--------------------------------------------------------------------
          // Description	: 시간제해약자명단을 조회한다.
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet2.Active := False;
          CDSet2.SQL.Clear;

          sString := ' SELECT ID, NM, SSN, DEPT_CD, IN_DTE, PPTIME_TO, '
                    +'    ADDR, ADDR_ZIP, JOBTYPE_CD, POSRK_CD '
                    +' FROM GAINSAMT '
                    +' WHERE PPTIME_TO BETWEEN ''' + DateToStr2(DTP21.Date) + ''' AND ''' + DateToStr2(DTP22.Date) + ''' ';

          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 장애유형
          if (DBLCBox045.Text <> '') then
            sString := sString + ' AND HDC_TYPE = ''' + DBLCBox045.KeyValue + ''' ';
          // 장애등급
          if (DBLCBox043.Text <> '') then
            sString := sString + ' AND HDC_CD = ''' + DBLCBox043.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND RET_DTE IS NULL ';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet2.SQL.Text := sString;
          CDSet2.Active   := True;

          if CDSet2.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;
          ExcelDown_Procedure(CDSet2);
          Screen.Cursor := crDefault ;//모래시계끝
        end;
     2 :  // 보훈대상자명단
        begin
          //--------------------------------------------------------------------
          // Description	: 보훈대상자를 조회한다
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
          CDSet3.Active := False;
          CDSet3.SQL.Clear;

          sString := ' SELECT A.ID ID, A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                    +'    A.POSRK_CD POSRK_CD, A.NM NM, A.SSN SSN, '
                    +'    A.BOHUN_NO BOHUN_NO, A.BOHUN_CD BOHUN_CD, '
                    +'    A.BOHUN_ORG BOHUN_ORG, A.IN_DTE IN_DTE, '
                    +'    B.SCHOLAR_CLS_CD SCHOLAR_CLS_CD '
                    +' FROM GAINSAMT A, GASCHOLT B '
                    +' WHERE A.BOHUN_CD IS NOT NULL '
                    +' AND A.ID = B.ID ';

          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND A.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND A.IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND A.RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND A.RET_DTE IS NULL ';

          sString := sString + ' AND B.SCHOLAR_SDTE = (SELECT MAX(SCHOLAR_SDTE) FROM GASCHOLT WHERE ID =A.ID ) ';

          sString := sString + ' UNION ';

          sString := sString + ' SELECT A.ID ID, A.DEPT_CD DEPT_CD, ';
          sString := sString + '    A.JOBTYPE_CD JOBTYPE_CD, A.POSRK_CD POSRK_CD, ';
          sString := sString + '    A.NM NM, A.SSN SSN, A.BOHUN_NO UN_NO, ';
          sString := sString + '    A.BOHUN_CD BOHUN_CD, A.BOHUN_ORG BOHUN_ORG, ';
          sString := sString + '    A.IN_DTE IN_DTE, NULL SCHOLAR_CLS_CD ';
          sString := sString + ' FROM GAINSAMT A, GASCHOLT B ';
          sString := sString + ' WHERE A.BOHUN_CD IS NOT NULL ';
          sString := sString + ' AND A.ID = B.ID ';
          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND A.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND A.IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND A.RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND A.RET_DTE IS NULL ';

          sString := sString + ' AND A.ID NOT IN (SELECT C.ID ';
          sString := sString + '                  FROM GAINSAMT C, GASCHOLT D ';
          sString := sString + '                  WHERE C.BOHUN_CD IS NOT NULL ';
          sString := sString + '                  AND C.ID = D.ID ';
          sString := sString + '                  AND D.SCHOLAR_SDTE = (SELECT MAX(SCHOLAR_SDTE) FROM GASCHOLT WHERE ID =C.ID ))';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet3.SQL.Text := sString;
          CDSet3.Active   := True;

          if CDSet3.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;
          ExcelDown_Procedure(CDSet3);
          Screen.Cursor := crDefault ;//모래시계끝
        end;
     3 :  // 자격및면허증보유현황
        begin
          //--------------------------------------------------------------------
          // Description	: 자격및면허보유현황을 조회한다
          // Relational Table: GAINSAMT, GAQULICT
          //--------------------------------------------------------------------
          CDSet4.Active := False;
          CDSet4.SQL.Clear;

          sString := ' SELECT A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                    +'    A.POSRK_CD POSRK_CD, A.NM NM, B.LIC_CD LIC_CD, '
                    +'    B.LIC_NO LIC_NO, B.LIC_ACQ_DTE LIC_ACQ_DTE, '
                    +'    B.ORGN_CD ORGN_CD, A.ID ID '
                    +' FROM GAINSAMT A, GAQULICT B '
                    +' WHERE A.ID = B.ID ';
          // 자격면허종류
          if (DBLCBox024.Text <> '') then
            sString := sString +' AND B.LIC_CD  = ''' + DBLCBox024.KeyValue + ''' ';
          // 소속
          if (DBLCBox099.Text <> '') then
            sString := sString + ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직급
          if (DBLCBox0507.Text <> '') then
            sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
          if (DBLCBox005.Text <> '') then
            sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
          if (DBLCBox009.Text <> '') then
            sString := sString + ' AND JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
          if ( cbx_indate.State =  cbChecked ) then
            sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';
          // 퇴사일
          if ( cbx_retdate.State =  cbChecked ) then
            sString := sString + ' AND RET_DTE BETWEEN ''' + DateToStr2(DTP_retdate1.Date) + ''' AND ''' + DateToStr2(DTP_retdate2.Date) + ''' '
          else
            sString := sString + ' AND RET_DTE IS NULL ';

          if Index_String <> '' then
             sString := sString +' ORDER BY ' + Index_String;

          CDSet4.SQL.Text := sString;
          CDSet4.Active   := True;

          if CDSet4.IsEmpty then
          begin
            MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
            Exit;
          end;
          ExcelDown_Procedure(CDSet4);
          Screen.Cursor := crDefault ;//모래시계끝
        end;
     end;

   finally
     Screen.Cursor := crDefault;
   end;
end;

end.


