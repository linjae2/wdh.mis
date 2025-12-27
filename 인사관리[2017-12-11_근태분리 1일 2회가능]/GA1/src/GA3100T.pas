// 프로그램명 : 발령현황인쇄(GA3100S)
unit GA3100T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Spin, ExtCtrls, Buttons, DBCtrls, ComCtrls, Db, DBClient,
   Grids, DBGrids, Variants, ADODB;

type
   TGA3100S = class(TForm)
      Panel2: TPanel;
      bbt_close: TBitBtn;
      rg_1: TRadioGroup;
      grpbx_1: TGroupBox;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      DBLCBox099: TDBLookupComboBox;
      DBLCBox005: TDBLookupComboBox;
      DBLCBox0507: TDBLookupComboBox;
      DBLCBox009: TDBLookupComboBox;
      DTP_indate1: TDateTimePicker;
      DTP_indate2: TDateTimePicker;
      cbx_indate: TCheckBox;
      Label6: TLabel;
      Label7: TLabel;
      DTP_2From: TDateTimePicker;
      DTP_2To: TDateTimePicker;
      DBLCBox: TDBLookupComboBox;
      DS8750R: TDataSource;
      DS8740R: TDataSource;
      cbx_date: TCheckBox;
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
      cbx_YN: TCheckBox;
      Panel1: TPanel;
      Panel5: TPanel;
      Panel3: TPanel;
      DS8810R: TDataSource;
      grpbx_2: TGroupBox;
      Label8: TLabel;
      Label10: TLabel;
      Label16: TLabel;
      Label18: TLabel;
      cbb_DEPT1: TComboBox;
      DBLCBox099_1: TDBLookupComboBox;
      DBLCBox005_1: TDBLookupComboBox;
      DTP_1From: TDateTimePicker;
      DTP_1To: TDateTimePicker;
      chk1: TCheckBox;
      DTP_4From: TDateTimePicker;
      DTP_4To: TDateTimePicker;
      chk3: TCheckBox;
      Label11: TLabel;
      DTP_3From: TDateTimePicker;
      DTP_3To: TDateTimePicker;
      chk2: TCheckBox;
      DS8710R: TDataSource;
      grpbx_3: TGroupBox;
      Label17: TLabel;
      Label19: TLabel;
      DBLCBox005_2: TDBLookupComboBox;
      DBLCBox0507_2: TDBLookupComboBox;
      Label12: TLabel;
      cbb_DEPT2: TComboBox;
      DBLCBox099_2: TDBLookupComboBox;
      DS8510R: TDataSource;
      bbt_print: TBitBtn;
      DS8350R: TDataSource;
      Panel4: TPanel;
      CDSet8810R: TADOQuery;
      CDSet8810RDTE: TStringField;
      CDSet8810RBLN_CD: TStringField;
      CDSet8810RJOBTYPE_CD: TStringField;
      CDSet8810RPOSRK_CD: TStringField;
      CDSet8810RM_NM: TStringField;
      CDSet8810RID: TStringField;
      CDSet8810RCLS_CD: TStringField;
      CDSet8810RCTNT: TStringField;
      CDSet8810RLu_BLN_CD: TStringField;
      CDSet8810RLu_JOBTYPE_CD: TStringField;
      CDSet8810RLu_POSRK_CD: TStringField;
      CDSet8810RLu_CLS_CD: TStringField;
      CDSet8710R: TADOQuery;
      CDSet8710Rid: TStringField;
      CDSet8710Rnm: TStringField;
      CDSet8710RJOBTYPE_CD: TStringField;
      CDSet8710RDEPT_CD: TStringField;
      CDSet8710RDUTY_CD: TStringField;
      CDSet8710RPOS_DTE: TStringField;
      CDSet8710RPOS_EDTE: TStringField;
      CDSet8710RPOS_SDTE: TStringField;
      CDSet8710RCODNAME: TStringField;
      CDSet8740R: TADOQuery;
      CDSet8740RID: TStringField;
      CDSet8740RGIV_DTE: TStringField;
      CDSet8740RTHN_DEPT_CD: TStringField;
      CDSet8740RTHN_JOBTYPE_CD: TStringField;
      CDSet8740RNM: TStringField;
      CDSet8740RAWARD_CD: TStringField;
      CDSet8740RGIV_ORGN_CD: TStringField;
      CDSet8740RLu_AWARD_CD: TStringField;
      CDSet8740RLu_THN_DEPT_CD: TStringField;
      CDSet8740RLu_THN_JOBTYPE_CD: TStringField;
      CDSet8740RREM: TStringField;
      CDSet8740RTHN_POSRK_CD: TStringField;
      CDSet8740RLu_GIV_ORGN_CD: TStringField;
      CDSet8740RLu_THN_POSRK_CD: TStringField;
      CDSet8740RJOBTYPE_CD: TStringField;
      CDSet8740RPOSRK_CD: TStringField;
      CDSet8740RDEPT_CD: TStringField;
      CDSet8750R: TADOQuery;
      CDSet8750RID: TStringField;
      CDSet8750RNM: TStringField;
      CDSet8750RDEPT_CD: TStringField;
      CDSet8750RJOBTYPE_CD: TStringField;
      CDSet8750RPOSRK_CD: TStringField;
      CDSet8750RDTE: TStringField;
      CDSet8750RLu_CD: TStringField;
      CDSet8750RCD: TStringField;
      CDSet8750RLu_DEPT_CD: TStringField;
      CDSet8750RLu_JOBTYPE_CD: TStringField;
      CDSet8750RLu_POSRK_CD: TStringField;
      CDSet8750RPYSTEP_DTE: TStringField;
      CDSet8510R: TADOQuery;
      CDSet8350R: TADOQuery;
      CDSet8350RLu_DEPT_CD: TStringField;
      CDSet8350RLu_JOBTYPE_CD: TStringField;
      CDSet8350RLu_POSRK_CD: TStringField;
      CDSet8350RCa_Point: TFloatField;
      CDSet8350RCa_Total: TFloatField;
      CDSet8350RID: TStringField;
      CDSet8350RNM: TStringField;
      CDSet8350RIN_DTE: TStringField;
      CDSet8350RSSN: TStringField;
      CDSet8350RJOBTYPE_CD: TStringField;
      CDSet8350RPOSRK_CD: TStringField;
      CDSet8350RPOSRK_DTE: TStringField;
      CDSet8350RDEPT_CD: TStringField;
      CDSet8350RSDTE: TStringField;
      CDSet8350REDTE: TStringField;
      CDSet8350RTERM: TIntegerField;
      CDSet8350RRATE: TBCDField;
      CDSet8350RRATE2: TBCDField;
      DS8500R: TDataSource;
      CDSet8510RID: TStringField;
      CDSet8510RNM: TStringField;
      CDSet8510RDUTY_CD1: TStringField;
      CDSet8510RBRTH: TStringField;
      CDSet8510RPOSRK_DTE: TStringField;
      CDSet8510RPOS_SDTE1: TStringField;
      CDSet8510RPOS_DTE1: TStringField;
      CDSet8510RDEPT_NM: TStringField;
      CDSet8510RDTE: TStringField;
      CDSet8510RSCHOLAR_CLS_CD: TStringField;
      CDSet8510RCa_DUTY_CD: TStringField;
      CDSet8510RLu_SCHOLAR_CLS_CD: TStringField;
      CDSet8510RCa_POSRK: TStringField;
      CDSet8510RSUBJECT_CD: TStringField;
      CDSet8510RLu_SUBJECT_CD: TStringField;
      CDSet8510RBLN_CD: TStringField;
      CDSet8510RLu_BLN_CD: TStringField;
      CDSet8510RPOSRK_CD: TStringField;
      CDSet8510RIN_DTE: TStringField;
      Memo1: TMemo;
      BitBtn1: TBitBtn;
      bbt_Preview: TBitBtn;
      CDSet8500R: TADOQuery;
      CDSet8500RM_ID: TStringField;
      CDSet8500RM_NM: TStringField;
      CDSet8500RM_JOBTYPE_CD: TStringField;
      CDSet8500RLu_M_JOBTYPE_CD: TStringField;
      CDSet8500RM_POSRK_CD: TStringField;
      CDSet8500RLu_M_POSRK_CD: TStringField;
      CDSet8500RM_PYSTEP: TStringField;
      CDSet8500RM_DEPT_CD: TStringField;
      CDSet8500RLu_M_DEPT_CD: TStringField;
      CDSet8500RM_IN_DTE: TStringField;
      CDSet8500RM_POSRK_DTE: TStringField;
      CDSet8500RM_BLN_DTE: TStringField;
      CDSet8500RID: TStringField;
      CDSet8500RDTE: TStringField;
      CDSet8500RCLS_CD: TStringField;
      CDSet8500RLu_CLS_CD: TStringField;
      CDSet8500RJOBTYPE_CD: TStringField;
      CDSet8500RLu_JOBTYPE_CD: TStringField;
      CDSet8500RPOSRK_CD: TStringField;
      CDSet8500RLu_POSRK_CD: TStringField;
      CDSet8500RDUTY_CD: TStringField;
      CDSet8500RPYSTEP: TStringField;
      CDSet8500RLu_DUTY_CD: TStringField;
      CDSet8500RBLN_CD: TStringField;
      CDSet8500RWKAT_CD: TStringField;
      CDSet8500RCTNT: TStringField;
      CDSet8500RLu_BLN_CD: TStringField;
      CDSet8500RLu_WKAT_CD: TStringField;
      CDSet8500REDTE: TStringField;
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_printClick(Sender: TObject);
      procedure DBLCBox005Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;Shift: TShiftState);
      procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word;Shift: TShiftState);
      procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure DBLCBox009KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure DBLCBoxKeyDown(Sender: TObject; var Key: Word;Shift: TShiftState);
      procedure rg_1Click(Sender: TObject);
      procedure DBLCBox099Enter(Sender: TObject);
      procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
      procedure cbb_DeptExit(Sender: TObject);
      procedure cbx_Dept_cdClick(Sender: TObject);
      procedure Codition_Clear;
      procedure Field_Disable;
      procedure Field_Enable;
      procedure DBLCBox099_1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure DBLCBox099_1Enter(Sender: TObject);
      procedure DBLCBox005_1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure cbb_DEPT1Exit(Sender: TObject);
      procedure cbb_DEPT1KeyPress(Sender: TObject; var Key: Char);
      procedure DBLCBox099_2Enter(Sender: TObject);
      procedure DBLCBox099_2KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure cbb_DEPT2Exit(Sender: TObject);
      procedure cbb_DEPT2KeyPress(Sender: TObject; var Key: Char);
      procedure DBLCBox005_2Click(Sender: TObject);
      procedure DBLCBox005_2Exit(Sender: TObject);
      procedure DBLCBox005_2KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure DBLCBox0507_2KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure CDSet8510RCalcFields(DataSet: TDataSet);
      procedure CDSet8350RCalcFields(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure BitBtn1Click(Sender: TObject);
   private
    { Private declarations }
      SeqCaption, SeqName, Index_String: string; {출력순서를 받기위한 변수}
      procedure ExcelDown_Procedure(AQuery: TADOQuery);
   public
    { Public declarations }
      st_DeptCd: TStringList;
   end;

var
   GA3100S: TGA3100S;

implementation

uses
   GA8350B, GA8710B, GA8740B, GA8750B, GA8500B,
   GA8510B, GA8810B, GADMCOT, mUtils ;

{$R *.DFM}


procedure TGA3100S.FormShow(Sender: TObject);
begin
   grpbx_2.Visible := False;
   grpbx_3.Visible := False;

   st_DeptCd := TStringList.Create;

   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   with GADMCOS.CDSet099 do
   begin
      First;
      while not Eof do
      begin
         cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
         cbb_Dept1.Items.Add(FieldByName('CODNAME').AsString);
         cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

   with GADMCOS do
   begin
     // 학교
      CDSet001.Active := False;
      CDSet001.Active := True;
     // 직종
      CDSet005.Active := False;
      CDSet005.Active := True;
     // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;
     // 발령구분
      CDSet010.Active := False;
      CDSet010.Active := True;
     // 전공학과
      CDSet023.Active := False;
      CDSet023.Active := True;
     // 수여기관
      CDSet032.Active := False;
      CDSet032.Active := True;
     // 징계명
      CDSet033.Active := False;
      CDSet033.Active := True;
     // 소속부서
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DTP_indate1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_indate2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_1From.Date   := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_1To.Date     := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_2From.Date   := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_2To.Date     := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_3From.Date   := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_3To.Date     := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_4From.Date   := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP_4To.Date     := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   end;
end;

procedure TGA3100S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA3100S := nil;
   Action  := caFree;
end;

procedure TGA3100S.bbt_printClick(Sender: TObject);
var
   strGA8810R, strGA8710R, strGA8740R, strGA8750R, strGA8500R : string;
   strGA8810R2,strGA8710R2,strGA8740R2,strGA8750R2,strGA8500R2: string;
   sString, S: string;
begin
   if (DateToStr2(DTP_2From.Date) = '') and (DateToStr2(DTP_2To.Date) = '') then
   begin
      MessageDlg('발령기간을 입력해야 합니다 !', mtWarning, [mbOk], 0);
      cbx_date.SetFocus;
      exit;
   end;

   if rg_1.ItemIndex = -1 then
   begin
      MessageDlg('출력물을 선택하십시오 !', mtWarning, [mbOk], 0);
      exit;
   end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      sString := '';

      case rg_1.ItemIndex of
         0: //월 인사발령사항
            begin
               GA8810R := TGA8810R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 발령현황을 조회한다.
          // Relational Table: GAAPOINT, GAINSAMT
          //--------------------------------------------------------------------
               CDSet8810R.Active := False;
               CDSet8810R.SQL.Clear;
               sString := ' SELECT A.DTE DTE, A.BLN_CD BLN_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                  + '     A.POSRK_CD POSRK_CD, B.NM NM, A.ID ID, B.DEPT_CD DEPT_CD, '
                  + '     A.CLS_CD CLS_CD, A.CTNT CTNT '
                  + ' FROM  GAAPOINT A, GAINSAMT B '
                  + ' WHERE B.ID = A.ID ';

          // 발령일
               if cbx_date.Checked then
                  sString := sString + ' AND A.DTE  BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND  ''' + DateToStr2(DTP_2To.Date) + ''' ';
          // 발령구분코드
               if (DBLCBox.Text <> '') then
                  sString := sString + ' AND A.CLS_CD = ''' + DBLCBox.KeyValue + ''' ';
          // 소속
               if (DBLCBox099.Text <> '') then
                  sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직급
               if (DBLCBox0507.Text <> '') then
                  sString := sString + ' AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
               if (DBLCBox005.Text <> '') then
                  sString := sString + ' AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
               if (DBLCBox009.Text <> '') then
                  sString := sString + ' AND B.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
               if cbx_indate.Checked then
                  sString := sString + ' AND B.IN_DTE BETWEEN ''' + DateToStr2(DTP_Indate1.Date) + ''' AND ''' + DateToStr2(DTP_Indate2.Date) + ''' ';
          //정기승급제외
               if (cbx_YN.State = cbChecked) then
                  sString := sString + ' AND A.CLS_CD <> ''16'' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ID,DTE DESC,SEQ,' + Index_String
               else
                  sString := sString + ' ORDER BY ID,DTE DESC,SEQ';

               CDSet8810R.SQL.Text := sString;
               Memo1.Text := CDSet8810R.SQL.Text;
               CDSet8810R.Active := True;

               if CDSet8810R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;

          //조회조건을 찍는다.
               strGA8810R := '조회조건 =';
               if (DBLCBox099.Text <> '') then
                  strGA8810R := strGA8810R + ' 소속부서:' + DBLCBox099.Text;
               if (DBLCBox005.Text <> '') then
                  strGA8810R := strGA8810R + ' 직종:' + DBLCBox005.Text;
               if (DBLCBox0507.Text <> '') then
                  strGA8810R := strGA8810R + ' 직급:' + DBLCBox0507.Text;
               if (DBLCBox009.Text <> '') then
                  strGA8810R := strGA8810R + ' 직무:' + DBLCBox009.Text;
               if (DBLCBox.Text <> '') then
                  strGA8810R := strGA8810R + ' 발령구분:' + DBLCBox.Text;

               if (DBLCBox099.Text = '') and (DBLCBox005.Text = '')
                  and (DBLCBox0507.Text = '') and (DBLCBox009.Text = '')
                  and (DBLCBox.Text = '') then
                  strGA8810R := strGA8810R + ' 전체';

          //조회조건2(입사일자, 발령일자)
               strGA8810R2 := '';

               if (cbx_indate.State = cbchecked) then
               begin
                  strGA8810R2 := '입사일자 : ' + DateToStr2(DTP_indate1.Date);
                  strGA8810R2 := strGA8810R2 + ' ~ ' + DateToStr2(DTP_indate2.Date) + '   ';
               end;

               if (cbx_date.State = cbChecked) then
               begin
                  strGA8810R2 := strGA8810R2 + '발령일자 : ' + DateToStr2(DTP_2From.Date);
                  strGA8810R2 := strGA8810R2 + ' ~ ' + DateToStr2(DTP_2To.Date);
               end;

               GA8810R.QRLYear.Caption := Copy(DatetoStr2(DTP_2From.Date), 1, 4);
               S := Copy(DateToStr2(DTP_2From.Date), 5, 2);
          { Convert zeros to spaces }
               while Pos('0', S) > 0 do S[Pos('0', S)] := ' ';
               GA8810R.QRLMonth.Caption := S;

               GA8810R.qrl_Condition.Caption := strGA8810R;
               GA8810R.qrl_Condition2.Caption := strGA8810R2;

               GA8810R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                      + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                      + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

           {출력순서를 레포트에 보여주는 부분}
               GA8810R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
                                              + pn_Seq2.Caption + '  '
                                              + pn_Seq3.Caption + '  '
                                              + pn_Seq4.Caption;

               Screen.Cursor := crDefault;
               if (Sender as TBitBtn).Tag = 1 then
               begin
                  Screen.Cursor := crDefault;
                  GA8810R.QuickRep1.preview;
               end
               else if (Sender as TBitBtn).Tag = 2 then
                  GA8810R.QuickRep1.Print;

               GA8810R.Close;
            end;
         1: //임기관리현황
            begin
               GA8710R := TGA8710R.create(Application);

               if DBLCBox099_1.Text = '' then
                  GA8710R.QRLabel11.Caption := '전체'
               else
                  GA8710R.QRLabel11.Caption := DBLCBox099_1.Text;

               if DBLCBox005_1.Text = '' then
                  GA8710R.QRLabel13.Caption := '전체'
               else
                  GA8710R.QRLabel13.Caption := DBLCBox005_1.Text;

               GA8710R.QRLabelDate.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value, 1, 4)
                                      + '.' + Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value, 5, 2)
                                      + ' 현재';

          //--------------------------------------------------------------------
          // Description	: 상근비직원테이블을 조회한다.
          // Relational Table: GAINSABT
          //--------------------------------------------------------------------
               CDSet8710R.Active := False;
               CDSet8710R.SQL.Clear;

          sString :=' SELECT ID, NM, JOBTYPE_CD, DEPT_CD, DUTY_CD, POSRK_CD, '
                  + '     POS_DTE, POS_EDTE, POS_SDTE, CODNAME FROM '
                  + ' ( SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD1  DUTY_CD, '
                  + '       POS_DTE1  POS_DTE, POS_EDTE1  POS_EDTE, POS_SDTE1 POS_SDTE '
                  + '   FROM GAINSAMT WHERE DUTY_CD1 IS NOT NULL '
                  + '   UNION '
                  + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD,  POSRK_CD, DUTY_CD2  DUTY_CD, '
                  + '       POS_DTE2  POS_DTE, POS_EDTE2  POS_EDTE, POS_SDTE2 POS_SDTE '
                  + '   FROM GAINSAMT WHERE DUTY_CD2 IS NOT NULL '
                  + '   UNION '
                  + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD3  DUTY_CD, '
                  + '       POS_DTE3  POS_DTE, POS_EDTE3  POS_EDTE, POS_SDTE3 POS_SDTE '
                  + '   FROM GAINSAMT WHERE DUTY_CD3 IS NOT NULL '
                  + '   UNION '
                  + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD4  DUTY_CD, '
                  + '       POS_DTE4  POS_DTE, POS_EDTE4  POS_EDTE, POS_SDTE4 POS_SDTE '
                  + '   FROM GAINSAMT WHERE DUTY_CD4 IS NOT NULL '
                  + '   UNION '
                  + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD5  DUTY_CD, '
                  + '       POS_DTE5  POS_DTE, POS_EDTE5  POS_EDTE, POS_SDTE5 POS_SDTE '
                  + '   FROM GAINSAMT WHERE DUTY_CD5 IS NOT NULL '
                  + ' ) A, (SELECT CCD, CODEGUBN, CODNAME, YN FROM CCCODEST WHERE CODEGUBN = ''008'' ) B '
                  + ' WHERE A.DUTY_CD = B.CCD ';

          // 최초임용일
               if (chk1.State = cbChecked) then
                  sString := sString + ' AND A.POS_SDTE BETWEEN ''' + DateToStr2(DTP_1From.Date) + ''' AND ''' + DateToStr2(DTP_1To.Date) + ''' ';
          // 임용일
               if (chk2.State = cbChecked) then
                  sString := sString + ' AND A.POS_DTE BETWEEN ''' + DateToStr2(DTP_3From.Date) + ''' AND ''' + DateToStr2(DTP_3To.Date) + ''' ';
          // 발령일
               if (chk3.State = cbChecked) then
                  sString := sString + ' AND A.POS_EDTE BETWEEN ''' + DateToStr2(DTP_4From.Date) + ''' AND ''' + DateToStr2(DTP_4To.Date) + ''' ';
          // 소속
               if (DBLCBox099_1.Text <> '') then
                  sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099_1.KeyValue + ''' ';
          // 직종
               if (DBLCBox005_1.Text <> '') then
                  sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005_1.KeyValue + ''' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;


               CDSet8710R.SQL.Text := sString;
               Memo1.Text := CDSet8710r.SQL.Text;
               CDSet8710R.Active := True;

               Screen.Cursor := crDefault;
               if CDSet8710R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;

               if (Sender as TBitBtn).Tag = 1 then
               begin
                  Screen.Cursor := crDefault;
                  GA8710R.QuickRep1.preview;
               end
               else if (Sender as TBitBtn).Tag = 2 then
                  GA8710R.QuickRep1.Print;
               GA8710R.Close;
            end;
         2: //상훈관리대장
            begin
               GA8740R := TGA8740R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 상훈현황을 조회한다.
          // Relational Table: GAAWARDT, GAINSAMT
          //--------------------------------------------------------------------
               CDSet8740R.Active := False;
               sString := ' SELECT B.ID ID, B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, '
                        + '     B.DEPT_CD DEPT_CD, A.GIV_DTE GIV_DTE, A.THN_DEPT_CD THN_DEPT_CD, '
                        + '     A.THN_JOBTYPE_CD THN_JOBTYPE_CD, A.THN_POSRK_CD THN_POSRK_CD, '
                        + '     B.NM NM, A.AWARD_CD AWARD_CD, A.GIV_ORGN_CD GIV_ORGN_CD, A.REM REM '
                        + ' FROM GAAWARDT A, GAINSAMT B '
                        + ' WHERE A.ID = B.ID ';

          // 수여일자
               if (cbx_date.State = cbChecked) then
                  sString := sString + ' AND GIV_DTE BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND ''' + DateToStr2(DTP_2To.Date) + ''' ';

          // 상훈코드
               if (DBLCBox.Text <> '') then
                  sString := sString + ' AND A.AWARD_CD = ''' + DBLCBox.KeyValue + ''' ';
          // 소속
               if (DBLCBox099.Text <> '') then
                  sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직급
               if (DBLCBox0507.Text <> '') then
                  sString := sString + ' AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
               if (DBLCBox005.Text <> '') then
                  sString := sString + ' AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
               if (DBLCBox009.Text <> '') then
                  sString := sString + ' AND B.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
               if (cbx_indate.State = cbChecked) then
                  sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;

               CDSet8740R.SQL.Text := sString;
               Memo1.Text := CDSet8740R.SQL.Text;
               CDSet8740R.Active := True;

               if CDSet8740R.RecordCount < 1 then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;

               strGA8740R := '조회조건 =';
               if (DBLCBox099.Text <> '') then
                  strGA8740R := strGA8740R + ' 소속부서:' + DBLCBox099.Text;
               if (DBLCBox005.Text <> '') then
                  strGA8740R := strGA8740R + ' 직종:'    + DBLCBox005.Text;
               if (DBLCBox0507.Text <> '') then
                  strGA8740R := strGA8740R + ' 직급:'    + DBLCBox0507.Text;
               if (DBLCBox009.Text <> '') then
                  strGA8740R := strGA8740R + ' 직무:'    + DBLCBox009.Text;
               if (DBLCBox.Text <> '') then
                  strGA8740R := strGA8740R + ' 수여구분:'+ DBLCBox.Text;

               if (DBLCBox099.Text = '')  and (DBLCBox005.Text = '')  and
                  (DBLCBox0507.Text = '') and (DBLCBox009.Text = '')  and
                  (DBLCBox.Text = '')     then
                  strGA8740R := strGA8740R + ' 전체';

          //조회조건2(입사일자, 수여일자)
               strGA8740R2 := '';
               if (cbx_indate.State = cbchecked) then
               begin
                  strGA8740R2 := '입사일자 : '       + DateToStr(DTP_indate1.Date);
                  strGA8740R2 := strGA8740R2 + ' ~ ' + DateToStr(DTP_indate2.Date) + '   ';
               end;

               if (cbx_date.State = cbChecked) then
               begin
                  strGA8740R2 := strGA8740R2 + '수여일자 : ' + DateToStr(DTP_2From.Date);
                  strGA8740R2 := strGA8740R2 + ' ~ ' + DateToStr(DTP_2To.Date);
               end;

               GA8740R.qrl_Condition.Caption := strGA8740R;
               GA8740R.qrl_Condition2.Caption := strGA8740R2;

               GA8740R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                 + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                 + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

          {출력순서를 레포트에 보여주는 부분}
               GA8740R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
                                              + pn_Seq2.Caption + '  '
                                              + pn_Seq3.Caption + '  '
                                              + pn_Seq4.Caption;

               Screen.Cursor := crDefault;
               if (Sender as TBitBtn).Tag = 1 then
               begin
                  Screen.Cursor := crDefault;
                  GA8740R.QuickRep1.preview;
               end
               else if (Sender as TBitBtn).Tag = 2 then
                  GA8740R.QuickRep1.Print;
               GA8740R.Close;
            end;
         3: //징계현황
            begin
               GA8750R := TGA8750R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 징계현황을 조회한다.
          // Relational Table: GAPUNSHT, GAINSAMT
          //--------------------------------------------------------------------
               CDSet8750R.Active := False;
               CDSet8750R.SQL.Clear;

               sString := ' SELECT A.ID ID, A.NM NM, A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                        + '     A.POSRK_CD POSRK_CD, B.DTE DTE, B.CD CD, A.PYSTEP_DTE PYSTEP_DTE '
                        + ' FROM GAINSAMT A, GAPUNSHT B '
                        + ' WHERE A.ID = B.ID ';
          // 징계일
               if (cbx_date.State = cbChecked) then
                  sString := sString + ' AND B.DTE BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND ''' + DateToStr2(DTP_2To.Date) + ''' ';
          // 징계코드
               if (DBLCBox.Text <> '') then
                  sString := sString + ' AND B.CD = ''' + DBLCBox.KeyValue + ''' ';
          // 소속
               if (DBLCBox099.Text <> '') then
                  sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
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
               if (cbx_indate.State = cbChecked) then
                  sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;

               CDSet8750R.SQL.Text := sString;
               Memo1.Text := CDSet8750R.SQL.Text;
               CDSet8750R.Active := True;

          //해당자료가 없을시 메시지
               if CDSet8750R.RecordCount < 1 then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;

          //조회조건을 찍는다.
               strGA8750R := '조회조건 =';
               if (DBLCBox099.Text <> '') then
                  strGA8750R := strGA8750R + ' 소속부서:' + DBLCBox099.Text;
               if (DBLCBox005.Text <> '') then
                  strGA8750R := strGA8750R + ' 직종:' + DBLCBox005.Text;
               if (DBLCBox0507.Text <> '') then
                  strGA8750R := strGA8750R + ' 직급:' + DBLCBox0507.Text;
               if (DBLCBox009.Text <> '') then
                  strGA8750R := strGA8750R + ' 직무:' + DBLCBox009.Text;
               if (DBLCBox.Text <> '') then
                  strGA8750R := strGA8750R + ' 징계구분:' + DBLCBox.Text;

               if (DBLCBox099.Text = '') and (DBLCBox005.Text = '')
                  and (DBLCBox0507.Text = '') and (DBLCBox009.Text = '')
                  and (DBLCBox.Text = '') then
                  strGA8750R := strGA8750R + ' 전체';

          //조회조건2(입사일자, 징계일자)
               strGA8750R2 := '';
               if (cbx_indate.State = cbchecked) then
               begin
                  strGA8750R2 := '입사일자 : '       + DateToStr(DTP_indate1.Date);
                  strGA8750R2 := strGA8750R2 + ' ~ ' + DateToStr(DTP_indate2.Date) + '   ';
               end;

               if (cbx_date.State = cbChecked) then
               begin
                  strGA8750R2 := strGA8750R2 + '징계일자 : ' + DateToStr(DTP_2From.Date);
                  strGA8750R2 := strGA8750R2 + ' ~ ' + DateToStr(DTP_2To.Date);
               end;

               GA8750R.qrl_Condition.Caption := strGA8750R;
               GA8750R.qrl_Condition2.Caption := strGA8750R2;

               GA8750R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                      + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                      + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

           {출력순서를 레포트에 보여주는 부분}
               GA8750R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
                                              + pn_Seq2.Caption + '  '
                                              + pn_Seq3.Caption + '  '
                                              + pn_Seq4.Caption;

               Screen.Cursor := crDefault;
               if (Sender as TBitBtn).Tag = 1 then
               begin
                  Screen.Cursor := crDefault;
                  GA8750R.QuickRep1.preview;
               end
               else if (Sender as TBitBtn).Tag = 2 then
                  GA8750R.QuickRep1.Print;
               GA8750R.Close;
            end;
         4: //개인별 발령사항 명세서
            begin
               GA8500R := TGA8500R.create(Application);

               if (DBLCBox099.KeyValue  = '') and
                  (DBLCBox005.KeyValue  = '') and
                  (DBLCBox0507.KeyValue = '') and
                  (DBLCBox009.KeyValue  = '') then
               begin
                  MessageDlg('소속, 직종, 직급, 직무중 하나를 조건으로 선택 하십시오.', mtWarning, [mbOk], 0);
                  Exit;
               end;

          //--------------------------------------------------------------------
          // Description	: 개인별 발령사항 명세서를 조회한다
          // Relational Table: GAINSAMT,GAAPOINT
          //--------------------------------------------------------------------
               CDSet8500R.Close;
               CDSet8500R.SQL.Clear;

               CDSet8500R.SQL.ADD(' SELECT ');
               CDSet8500R.SQL.ADD('    B.ID             M_ID,         ');
               CDSet8500R.SQL.ADD('    B.NM             M_NM,         ');
               CDSet8500R.SQL.ADD('    B.JOBTYPE_CD     M_JOBTYPE_CD, ');
               CDSet8500R.SQL.ADD('    B.POSRK_CD       M_POSRK_CD,   ');
               CDSet8500R.SQL.ADD('    B.PYSTEP         M_PYSTEP,     ');
               CDSet8500R.SQL.ADD('    B.DEPT_CD        M_DEPT_CD,    ');
               CDSet8500R.SQL.ADD('    B.IN_DTE         M_IN_DTE,     ');
               CDSet8500R.SQL.ADD('    B.POSRK_DTE      M_POSRK_DTE,  ');
               CDSet8500R.SQL.ADD('    B.BLN_DTE        M_BLN_DTE,    ');
               CDSet8500R.SQL.ADD('    B.NM             NM,           ');
               CDSet8500R.SQL.ADD('    B.DEPT_CD        DEPT_CD,      ');
               CDSet8500R.SQL.ADD('    A.ID             ID,           ');
               CDSet8500R.SQL.ADD('    A.DTE            DTE,          ');
               CDSet8500R.SQL.ADD('    A.CLS_CD         CLS_CD,       ');
               CDSet8500R.SQL.ADD('    A.JOBTYPE_CD     JOBTYPE_CD,   ');
               CDSet8500R.SQL.ADD('    A.POSRK_CD       POSRK_CD,     ');
               CDSet8500R.SQL.ADD('    isNull(A.DUTY_CD, '''')        DUTY_CD,      ');
               CDSet8500R.SQL.ADD('    A.PYSTEP         PYSTEP,       ');
               CDSet8500R.SQL.ADD('    A.BLN_CD         BLN_CD,       ');
               CDSet8500R.SQL.ADD('    isNull(A.WKAT_CD, '''')        WKAT_CD,      ');
               CDSet8500R.SQL.ADD('    substring(A.CTNT,1,20)           CTNT ,         ');
               CDSet8500R.SQL.ADD('  ( CASE A.EDTE WHEN  NULL THEN ''''  ELSE (substring(A.EDTE,1,4) +''-''+substring(A.EDTE,5,2) +''-''+substring(A.EDTE,7,2))   END  )    EDTE     ');
               CDSet8500R.SQL.ADD(' FROM  GAAPOINT A, GAINSAMT B  ');
               CDSet8500R.SQL.ADD(' WHERE B.ID = A.ID ');

               if (cbx_date.State = cbChecked) then
                  CDSet8500R.SQL.ADD(' AND A.DTE  BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND ''' + DateToStr2(DTP_2To.Date) + ''' ');
               if (DBLCBox.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND A.CLS_CD = ''' + DBLCBox.KeyValue + ''' ');
               if (DBLCBox005.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
               if (DBLCBox0507.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');
               if (DBLCBox099.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
               if (DBLCBox009.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ');
               if (cbx_indate.State = cbChecked) then
                  CDSet8500R.SQL.ADD(' AND B.IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ');
               if (cbx_YN.State = cbChecked) then
                  CDSet8500R.SQL.ADD(' AND CLS_CD <> ''16'' ');

               if Index_String <> '' then
                  CDSet8500R.SQL.ADD('  ORDER BY ID,DTE DESC,' + Index_String)
               else
                  CDSet8500R.SQL.ADD('  ORDER BY ID,DTE DESC ');

               Memo1.Text := CDSet8500R.SQL.Text;
          //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.

               CDSet8500R.Open;
               CDSet8500R.Active := True;

          //해당자료가 없을시 메시지
               if CDSet8500R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;

          //조회조건을 찍는다.
               strGA8500R := '조회조건 =';
               if (DBLCBox099.Text <> '') then
                  strGA8500R := strGA8500R + ' 소속부서:' + DBLCBox099.Text;
               if (DBLCBox005.Text <> '') then
                  strGA8500R := strGA8500R + ' 직종:' + DBLCBox005.Text;
               if (DBLCBox0507.Text <> '') then
                  strGA8500R := strGA8500R + ' 직급:' + DBLCBox0507.Text;
               if (DBLCBox009.Text <> '') then
                  strGA8500R := strGA8500R + ' 직무:' + DBLCBox009.Text;
               if (DBLCBox.Text <> '') then
                  strGA8500R := strGA8500R + ' 발령구분:' + DBLCBox.Text;

               if (DBLCBox099.Text = '') and (DBLCBox005.Text = '')
                  and (DBLCBox0507.Text = '') and (DBLCBox009.Text = '')
                  and (DBLCBox.Text = '') then
                  strGA8500R := strGA8500R + ' 전체';

          //조회조건2(입사일자)
               strGA8500R2 := '';
               if (cbx_indate.State = cbchecked) then
               begin
                  strGA8500R2 := '입사일자 : '       + DateToStr(DTP_indate1.Date);
                  strGA8500R2 := strGA8500R2 + ' ~ ' + DateToStr(DTP_indate2.Date) + '   ';
               end;

               if (cbx_date.State = cbChecked) then
               begin
                  strGA8500R2 := strGA8500R2 + '발령일자 :  ' + DateToStr(DTP_2From.Date);
                  strGA8500R2 := strGA8500R2 + ' ~ ' + DateToStr(DTP_2To.Date);
               end;

               GA8500R.qrl_Condition.Caption  := strGA8500R;
               GA8500R.qrl_Condition2.Caption := strGA8500R2;

               GA8500R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                      + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                      + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;


          {출력순서를 레포트에 보여주는 부분}
               GA8500R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
                                              + pn_Seq2.Caption + '  '
                                              + pn_Seq3.Caption + '  '
                                              + pn_Seq4.Caption;

               Screen.Cursor := crDefault;
               if (Sender as TBitBtn).Tag = 1 then
               begin
                  Screen.Cursor := crDefault;
                  GA8500R.QuickRep1.preview;
               end
               else if (Sender as TBitBtn).Tag = 2 then
                  GA8500R.QuickRep1.Print;
               GA8500R.Close;
            end;

         5: //보직자관리현황
            begin
               GA8510R := TGA8510R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 보직자관리대장을 조회한다.
          // Relational Table: GAAPOINT
          //--------------------------------------------------------------------
               CDSet8510R.Close;
               CDSet8510R.SQL.Clear;

               CDSet8510R.SQL.Add('  SELECT A.ID ID, A.BLN_CD BLN_CD, B.NM NM, B.POSRK_CD POSRK_CD,                             ');
               CDSet8510R.SQL.Add('       B.DUTY_CD1 DUTY_CD1, B.BRTH BRTH, B.IN_DTE IN_DTE,                                    ');
               CDSet8510R.SQL.Add('       B.POSRK_DTE POSRK_DTE, isnull(B.POS_SDTE1,'''') POS_SDTE1,                                         ');
               CDSet8510R.SQL.Add('       B.POS_DTE1 POS_DTE1, D.DEPT_NM DEPT_NM, A.DTE DTE,                                    ');
               CDSet8510R.SQL.Add('       isnull(E.SCHOLAR_CLS_CD,'''') SCHOLAR_CLS_CD, isnull(E.SUBJECT_CD,'''') SUBJECT_CD                              ');
               CDSet8510R.SQL.Add('   FROM                                                                                      ');
               CDSet8510R.SQL.Add('   (                                                                                         ');
               CDSet8510R.SQL.Add('     SELECT A.ID,A.DUTY_CD,A.BLN_CD BLN_CD, MIN(B.DTE) DTE                                   ');
               CDSet8510R.SQL.Add('     FROM                                                                                    ');
               CDSet8510R.SQL.Add('     ( SELECT DISTINCT ID,isNull(DUTY_CD, '''')DUTY_CD ,BLN_CD FROM GAAPOINT) A, GAAPOINT B  ');
               CDSet8510R.SQL.Add('      WHERE A.ID = B.ID                                                                      ');
               CDSet8510R.SQL.Add('      AND A.DUTY_CD = B.DUTY_CD                                                              ');
               CDSet8510R.SQL.Add('      AND A.BLN_CD = B.BLN_CD                                                                ');
               CDSet8510R.SQL.Add('      GROUP BY A.ID,A.DUTY_CD,A.BLN_CD                                                       ');
               CDSet8510R.SQL.Add('   ) A, GAINSAMT B, CCDEPART D,                                                              ');
               CDSet8510R.SQL.Add('   ( SELECT B.ID ID,B.SCHOOL_NM_CD SCHOLAR_CLS_CD, B.SUBJECT_CD SUBJECT_CD                   ');
               CDSet8510R.SQL.Add('        FROM                                                                                 ');
               CDSet8510R.SQL.Add('        ( SELECT ID, MAX(SCHOLAR_EDTE) SCHOLAR_EDTE                                          ');
               CDSet8510R.SQL.Add('          FROM GASCHOLT                                                                      ');
               CDSet8510R.SQL.Add('          GROUP BY ID                                                                        ');
               CDSet8510R.SQL.Add('        ) A, GASCHOLT B                                                                      ');
               CDSet8510R.SQL.Add('        WHERE A.ID = B.ID                                                                    ');
               CDSet8510R.SQL.Add('        AND   A.SCHOLAR_EDTE = B.SCHOLAR_EDTE                                                ');
               CDSet8510R.SQL.Add('   ) E                                                                                       ');
               CDSet8510R.SQL.Add('   WHERE A.ID = B.ID                                                                         ');
               CDSet8510R.SQL.Add('   AND A.ID   = E.ID                                                                         ');
               CDSet8510R.SQL.Add('   AND A.BLN_CD  = D.DEPT_CD                                                                 ');
               CDSet8510R.SQL.Add('   AND A.DUTY_CD <> B.DUTY_CD1                                                               ');
          // 직종
               if (DBLCBox005.Text <> '') then
                  CDSet8510R.SQL.Add('  AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          // 직급
               if (DBLCBox0507.Text <> '') then
                  CDSet8510R.SQL.Add('  AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');
          // 소속
               if (DBLCBox099.Text <> '') then
                  CDSet8510R.SQL.Add('  AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');

               CDSet8510R.SQL.Add('   AND B.RET_DTE IS NULL ');
               CDSet8510R.SQL.Add('   ORDER BY A.ID, A.DTE DESC');

               Memo1.Text := CDSet8510R.SQL.Text;
               CDSet8510R.Open;

               if CDSet8510R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;

               if DBLCBox099_2.Text = '' then
                  GA8510R.QRLabel13.Caption := '전체'
               else
                  GA8510R.QRLabel13.Caption := DBLCBox099_1.Text;

               if DBLCBox005_2.Text = '' then
                  GA8510R.QRLabel17.Caption := '전체'
               else
                  GA8510R.QRLabel17.Caption := DBLCBox005_2.Text;

               if DBLCBox0507_2.Text = '' then
                  GA8510R.QRLabel19.Caption := '전체'
               else
                  GA8510R.QRLabel19.Caption := DBLCBox0507_2.Text;

               GA8510R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                      + '.' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                      + '.' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value
                                      + ' 현재';

               Screen.Cursor := crDefault;

               if (Sender as TBitBtn).Tag = 1 then
               begin
                  Screen.Cursor := crDefault;
                  GA8510R.QuickRep1.preview;
               end
               else if (Sender as TBitBtn).Tag = 2 then
                  GA8510R.QuickRep1.Print;
               GA8510R.Close;
            end;
         6: //개인별 경력평정 명세서
            begin
               GA8350R := TGA8350R.create(Application);

          //--------------------------------------------------------------------
          // Description	: 개인별 경력평정 명세서를 조회한다.
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
               CDSet8350R.Active := False;
               CDSet8350R.SQL.Clear;

               sString := ' SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, '
                        + '     POSRK_DTE, DEPT_CD, SDTE, EDTE, TERM, RATE, RATE2 '
                        + ' FROM '
                        + '( '
                               //* 8년 이상일떼  4~8년전 재직기간 */
                        + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, '
                        + '      ''19900701'' SDTE, ''19940630'' EDTE, '
                        + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                        + '      100 RATE, 0.125 RATE2 '
                        + '   FROM GAINSAMT '
                        + '   WHERE IN_DTE < ''19900701'' '
                        + '   AND RET_DTE IS NULL '
                        + '   UNION '
                         //* 8년 이상일떼  0~4년전 재직기간 */
                        + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, '
                        + '      ''19940701'' SDTE, ''19980630'' EDTE, '
                        + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19980630''),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                        + '      100 RATE, 0.5 RATE2 '
                        + '   FROM GAINSAMT '
                        + '   WHERE IN_DTE < ''19900701'' '
                        + '   AND RET_DTE IS NULL '
                        + '   UNION '
                         //* 4-8 : 4년 부터 8년 까지 시작기간이 경력기간 중 일때 */
                        + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                        + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                        + '      GAWOIWKT.CRR_SDTE SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                        + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                        + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                        + '   FROM GAINSAMT, GAWOIWKT '
                        + '   WHERE GAINSAMT.IN_DTE >= ''19900701'' AND GAINSAMT.IN_DTE < ''19940701'' '
                        + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                        + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' '
                        + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                        + '   AND GAINSAMT.RET_DTE IS NULL '
                        + '   UNION '
                         //* 4-8 : 4년 부터 8년 까지 시작기간이 경력기간 전 일때*/
                        + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                        + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                        + '      ''19900701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                        + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                        + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                        + '   FROM GAINSAMT, GAWOIWKT '
                        + '   WHERE GAINSAMT.IN_DTE >= ''19900701'' AND GAINSAMT.IN_DTE < ''19940701'' '
                        + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                        + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                        + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                        + '   AND GAINSAMT.RET_DTE IS NULL '
                        + '   UNION '
                         //*  4-8 : 재직기간일때 4년전*/
                        + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                        + '      SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, '
                        + '      ''19940701'' SDTE, ''19980630'' EDTE, '
                        + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19980630''),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                        + '      100 RATE, 0.5 RATE2 '
                        + '   FROM GAINSAMT '
                        + '   WHERE IN_DTE >= ''19900701'' AND IN_DTE < ''19940701'' '
                        + '   AND GAINSAMT.RET_DTE IS NULL '
                        + '   UNION '
                         //*  4-8 : 재직기간일때 4년~ 8년 */
                        + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, IN_DTE SDTE, '
                        + '      ''19940630'' EDTE, '
                        + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, IN_DTE))+1) TERM, '
                        + '      100 RATE, 0.125 RATE2 '
                        + '   FROM GAINSAMT '
                        + '   WHERE IN_DTE >= ''19900701'' AND IN_DTE < ''19940701'' '
                        + '   AND RET_DTE IS NULL '
                        + '   UNION '
                       //* 4년 이하 1번 */
                       + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                       + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                       + '      GAWOIWKT.CRR_SDTE SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                       + '      GAWOIWKT.CONV_RAT RATE, 0.5 RATE2 '
                       + '   FROM GAINSAMT, GAWOIWKT '
                       + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_SDTE >= ''19940701'' AND GAWOIWKT.CRR_SDTE < ''19980701'' '
                       + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + '   UNION '
                         //* 4년 이하 2번 1*/
                       + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                       + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                       + '      GAWOIWKT.CRR_SDTE SDTE, ''19940630'' EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                       + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                       + '   FROM GAINSAMT, GAWOIWKT '
                       + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' AND GAWOIWKT.CRR_SDTE < ''19940701'' '
                       + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + '   UNION '
                         //* 4년 이하 2번 2*/
                       + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                       + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                       + '      ''19940701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                       + '      GAWOIWKT.CONV_RAT RATE, 0.5 RATE2 '
                       + '   FROM GAINSAMT, GAWOIWKT '
                       + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' AND GAWOIWKT.CRR_SDTE < ''19940701'' '
                       + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + '   UNION '
                         //* 4년 이하 3번 1*/
                       + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                       + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                       + '      ''19900701'' SDTE, ''19940630'' EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                       + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                       + '   FROM GAINSAMT, GAWOIWKT '
                       + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                       + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + '   UNION '
                         //* 4년 이하 3번 2*/
                       + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                       + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                       + '      ''19940701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                       + '      GAWOIWKT.CONV_RAT RATE, 0.5 RATE2 '
                       + '   FROM GAINSAMT, GAWOIWKT '
                       + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                       + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + '   UNION '
                         //* 4년 이하 4번 */
                       + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                       + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                       + '      GAWOIWKT.CRR_SDTE SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                       + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                       + '   FROM GAINSAMT, GAWOIWKT '
                       + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                       + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' AND GAWOIWKT.CRR_SDTE < ''19940701'' '
                       + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + '   UNION '
                         //* 4년 이하 5번 */
                       + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                       + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                       + '      ''19900701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                       + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                       + '   FROM GAINSAMT, GAWOIWKT '
                       + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                       + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                       + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                       + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + '   UNION '
                         //* 4년 이하 재직기간일때 */
                       + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, IN_DTE SDTE, '
                       + '      ''19980630'' EDTE, '
                       + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19980630''),CONVERT(DATETIME, IN_DTE))+1) TERM, '
                       + '      100 RATE, 0.5 RATE2 '
                       + '   FROM GAINSAMT '
                       + '   WHERE IN_DTE >= ''19940701'' AND IN_DTE < ''19980701'' '
                       + '   AND GAINSAMT.RET_DTE IS NULL '
                       + ') A '
                       + ' WHERE JOBTYPE_CD IN(''31'', ''32'', ''33'', ''34'', ''35'', ''36'', ''37'', ''38'', ''40'', ''41'', ''43'') '
                       + ' AND    (POSRK_CD =''36'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=24 ) '
                       + '     OR (POSRK_CD =''35'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=24 ) '
                       + '     OR (POSRK_CD =''34'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=36 ) '
                       + '     OR (POSRK_CD =''33'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=48 ) '
                       + '     OR (POSRK_CD =''32'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=36 ) '
                       + '     OR (POSRK_CD =''49'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=18 ) '
                       + '     OR (POSRK_CD =''48'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=24 ) '
                       + '     OR (POSRK_CD =''47'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=30 ) '
                       + '     OR (POSRK_CD =''46'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=36 ) ';

             // 소속
                  if (DBLCBox099_2.Text <> '') then
                     sString := sString + ' AND DEPT_CD = ''' + DBLCBox099_2.KeyValue + ''' ';
             // 직종
                  if (DBLCBox005_2.Text <> '') then
                     sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005_2.KeyValue + ''' ';
             // 직급
                  if (DBLCBox0507_2.Text <> '') then
                     sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507_2.KeyValue + ''' ';

                  if Index_String <> '' then
                     sString := sString + ' ORDER BY ' + Index_String;

                  CDSet8350R.SQL.Text := sString;
                  Memo1.Text := CDSet8350R.SQL.Text;
                  CDSet8350R.Active := True;

                  Screen.Cursor := crDefault; //모래시계끝
                  if CDSet8510R.IsEmpty then
                  begin
                     MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                     Exit;
                  end;

                  if DBLCBox099_2.Text = '' then
                     GA8350R.QRLblSosok.Caption := '전체'
                  else
                     GA8350R.QRLblSosok.Caption := DBLCBox099_2.Text;

                  if DBLCBox005_2.Text = '' then
                     GA8350R.QRLblJikjong.Caption := '전체'
                  else
                     GA8350R.QRLblJikjong.Caption := DBLCBox005_2.Text;

                  if DBLCBox0507_2.Text = '' then
                     GA8350R.QRLblJikgub.Caption := '전체'
                  else
                     GA8350R.QRLblJikgub.Caption := DBLCBox0507_2.Text;

                  GA8350R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                         + '.' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                         + '.' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value
                                         + ' 현재';

             {출력순서를 레포트에 보여주는 부분}
                  GA8350R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
                                                 + pn_Seq2.Caption + '  '
                                                 + pn_Seq3.Caption + '  '
                                                 + pn_Seq4.Caption;

                  if (Sender as TBitBtn).Tag = 1 then
                  begin
                     Screen.Cursor := crDefault;
                     GA8350R.QuickRep1.preview;
                  end
                  else if (Sender as TBitBtn).Tag = 2 then
                     GA8350R.QuickRep1.Print;
                  GA8350R.Close;
               end;
      end;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA3100S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue: string;
begin
   if (DBLCBox005.KeyValue <> null) then
   begin
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter   := 'JOBTYPE_CD = ''' + sKeyValue + ''''; // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active   := True;
   end;
end;

procedure TGA3100S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox099.KeyValue := '';
end;

procedure TGA3100S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox0507.KeyValue := '';
end;

procedure TGA3100S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox005.KeyValue := '';
end;

procedure TGA3100S.DBLCBox009KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox009.KeyValue := '';
end;

procedure TGA3100S.DBLCBoxKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox.KeyValue := '';
end;


procedure TGA3100S.Codition_Clear;
begin
   DBLCBOX099.KeyValue    := '';
   DBLCBOX005.KeyValue    := '';
   DBLCBOX0507.KeyValue   := '';
   DBLCBOX009.KeyValue    := '';
   cbx_indate.Checked     := False;
   DTP_indate1.Date       := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP_indate2.Date       := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DBLCBox.KeyValue       := '';
   cbx_YN.Checked         := False;
   cbx_date.Checked       := False;
   DTP_2From.Date         := StrToDate2(GADMCOS.CDSet_SysDate.FieldByName('SYS_DATE').Value);
   DTP_2To.Date           := StrToDate2(GADMCOS.CDSet_SysDate.FieldByName('SYS_DATE').Value);
   cbx_Dept_cd.Checked    := False;
   cbx_Jobtype_Cd.Checked := False;
   cbx_Nm.Checked         := False;
   cbx_Id.Checked         := False;
   cbx_Posrk_cd.Checked   := False;
   pn_Seq1.Caption        := '';
   pn_Seq1.Hint           := '';
   pn_Seq2.Caption        := '';
   pn_Seq2.Hint           := '';
   pn_Seq3.Caption        := '';
   pn_Seq3.Hint           := '';
   pn_Seq4.Caption        := '';
   pn_Seq4.Hint           := ''
end;

procedure TGA3100S.Field_Disable;
begin
   Label1.Enabled         := False;
   DBLCBox099.Enabled     := False;
   Label2.Enabled         := False;
   DBLCBox005.Enabled     := False;
   Label3.Enabled         := False;
   DBLCBox0507.Enabled    := False;
   Label4.Enabled         := False;
   DBLCBox009.Enabled     := False;
   cbx_indate.Enabled     := False;
   DTP_indate1.Enabled    := False;
   Label5.Enabled         := False;
   DTP_indate2.Enabled    := False;
   Label6.Enabled         := False;
   DBLCBox.Enabled        := False;
   cbx_date.Enabled       := False;
   DTP_2From.Enabled      := False;
   Label7.Enabled         := False;
   DTP_2To.Enabled        := False;
   cbx_Dept_cd.Enabled    := False;
   cbx_Jobtype_Cd.Enabled := False;
   cbx_Nm.Enabled         := False;
   cbx_Id.Enabled         := False;
   cbx_Posrk_cd.Enabled   := False;
   pn_Seq1.Enabled        := False;
   pn_Seq2.Enabled        := False;
   pn_Seq3.Enabled        := False;
   pn_Seq4.Enabled        := False;
   label13.Enabled        := False;
   label14.Enabled        := False;
   label15.Enabled        := False;
   label9.Enabled         := False;
end;

procedure TGA3100S.Field_Enable;
begin
   Label1.Enabled         := True;
   DBLCBox099.Enabled     := True;
   Label2.Enabled         := True;
   DBLCBox005.Enabled     := True;
   Label3.Enabled         := True;
   DBLCBox0507.Enabled    := True;
   Label4.Enabled         := True;
   DBLCBox009.Enabled     := True;
   cbx_indate.Enabled     := True;
   DTP_indate1.Enabled    := True;
   Label5.Enabled         := True;
   DTP_indate2.Enabled    := True;
   Label6.Enabled         := True;
   DBLCBox.Enabled        := True;
   cbx_date.Enabled       := True;
   DTP_2From.Enabled      := True;
   Label7.Enabled         := True;
   DTP_2To.Enabled        := True;
   cbx_Dept_cd.Enabled    := True;
   cbx_Jobtype_Cd.Enabled := True;
   cbx_Nm.Enabled         := True;
   cbx_Id.Enabled         := True;
   cbx_Posrk_cd.Enabled   := True;
   pn_Seq1.Enabled        := True;
   pn_Seq2.Enabled        := True;
   pn_Seq3.Enabled        := True;
   pn_Seq4.Enabled        := True;
   label13.Enabled        := True;
   label14.Enabled        := True;
   label15.Enabled        := True;
   label9.Enabled         := True;
end;

procedure TGA3100S.rg_1Click(Sender: TObject);
var
   iindex: integer;
begin
   grpbx_1.Visible := False;
   grpbx_2.Visible := False;
   grpbx_3.Visible := False;

   if rg_1.ItemIndex <> iindex then Codition_Clear;
   case rg_1.ItemIndex of
      0: begin
            grpbx_1.Visible    := True;
            iindex             := rg_1.ItemIndex;
            label6.caption     := '발령구분';
            cbx_YN.Enabled     := True;
            cbx_date.caption   := '발령일';
            DBLCBox.ListSource := GADMCOS.DS010;
            cbx_Dept_cd.Hint   := 'BLN_CD';
            cbx_Jobtype_Cd.Hint:= 'JOBTYPE_CD';
            cbx_Nm.Hint        := 'NM';
            cbx_Id.Hint        := 'ID';
            cbx_Posrk_cd.Hint  := 'POSRK_CD';
            Field_Enable;
         end;
      1: begin
            grpbx_2.Visible := True;
            iindex          := rg_1.ItemIndex;
            Label6.caption  := '임기구분';
            cbx_YN.Enabled  := False;
            cbx_date.caption:= '임기일';
            DBLCBox.KeyValue:= '';
            Field_Disable;
         end;
      2: begin
            grpbx_1.Visible    := True;
            iindex             := rg_1.ItemIndex;
            label6.caption     := '상훈구분';
            cbx_YN.Enabled     := False;
            cbx_date.caption   := '수여일';
            DBLCBox.ListSource := GADMCOS.DS044;
            cbx_Dept_cd.Hint   := 'DEPT_CD';
            cbx_Jobtype_Cd.Hint:= 'JOBTYPE_CD';
            cbx_Nm.Hint        := 'NM';
            cbx_Id.Hint        := 'ID';
            cbx_Posrk_cd.Hint  := 'POSRK_CD';
            Field_Enable;
         end;
      3: begin
            grpbx_1.Visible    := True;
            iindex             := rg_1.ItemIndex;
            label6.caption     := '징계구분';
            cbx_YN.Enabled     := False;
            cbx_date.caption   := '징계일';
            DBLCBox.ListSource := GADMCOS.DS033;
            cbx_Dept_cd.Hint   := 'DEPT_CD';
            cbx_Jobtype_Cd.Hint:= 'JOBTYPE_CD';
            cbx_Nm.Hint        := 'NM';
            cbx_Id.Hint        := 'ID';
            cbx_Posrk_cd.Hint  := 'POSRK_CD';
            Field_Enable;
         end;
      4: begin
            grpbx_1.Visible    := True;
            iindex             := rg_1.ItemIndex;
            label6.caption     := '발령구분';
            cbx_YN.Enabled     := True;
            cbx_date.caption   := '발령일';
            DBLCBox.ListSource := GADMCOS.DS010;
            cbx_Dept_cd.Hint   := 'M_DEPT_CD';
            cbx_Jobtype_Cd.Hint:= 'M_JOBTYPE_CD';
            cbx_Nm.Hint        := 'M_NM';
            cbx_Id.Hint        := 'M_ID';
            cbx_Posrk_cd.Hint  := 'M_POSRK_CD';
            Field_Enable;
         end;
      5: begin
            grpbx_3.Visible := True;
         end;
      6: begin
            grpbx_3.Visible := True;
         end;
   end;
end;

procedure TGA3100S.DBLCBox099Enter(Sender: TObject);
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

procedure TGA3100S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA3100S.cbb_DeptExit(Sender: TObject);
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

procedure TGA3100S.cbx_Dept_cdClick(Sender: TObject);
var
   i, j: Shortint;
   arr_Pn: array[1..4, 1..2] of string; {출력순서를 저장하는 배열}
begin
   SeqCaption := (Sender as TCheckBox).Caption;
   SeqName    := (Sender as TCheckBox).Hint;

   arr_Pn[1, 1] := pn_Seq1.Caption;
   arr_Pn[1, 2] := pn_Seq1.Hint;
   arr_Pn[2, 1] := pn_Seq2.Caption;
   arr_Pn[2, 2] := pn_Seq2.Hint;
   arr_Pn[3, 1] := pn_Seq3.Caption;
   arr_Pn[3, 2] := pn_Seq3.Hint;
   arr_Pn[4, 1] := pn_Seq4.Caption;
   arr_Pn[4, 2] := pn_Seq4.Hint;

   if ((Sender as TCheckBox).Checked) then
   begin
    {선택된 출력순서를 배열에 저장}
      for i := 1 to 4 do
         if arr_Pn[i, 1] = '' then
         begin
            arr_Pn[i, 1] := SeqCaption;
            arr_Pn[i, 2] := SeqName;

            break;
         end;

      if i = 5 then
         (Sender as TCheckBox).Checked := False;
   end
   else
   begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
      for i := 1 to 4 do
         if arr_Pn[i, 1] = SeqCaption then
         begin
            for j := i to 3 do
            begin
               arr_Pn[j, 1] := arr_Pn[j + 1, 1];
               arr_Pn[j, 2] := arr_Pn[j + 1, 2];
            end;

            arr_Pn[4, 1] := '';
            arr_Pn[4, 2] := '';

            break;
         end;
   end;

   pn_Seq1.Caption := arr_Pn[1, 1];
   pn_Seq1.Hint    := arr_Pn[1, 2];
   pn_Seq2.Caption := arr_Pn[2, 1];
   pn_Seq2.Hint    := arr_Pn[2, 2];
   pn_Seq3.Caption := arr_Pn[3, 1];
   pn_Seq3.Hint    := arr_Pn[3, 2];
   pn_Seq4.Caption := arr_Pn[4, 1];
   pn_Seq4.Hint    := arr_Pn[4, 2];

   Index_String := '';
   for i := 1 to 4 do
   begin
      if (i < 4) and (arr_Pn[i + 1, 2] <> '') then
         Index_String := Index_String + arr_Pn[i, 2] + ','
      else
         Index_String := Index_String + arr_Pn[i, 2];
   end;
end;

procedure TGA3100S.DBLCBox099_1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox099_1.KeyValue := '';
end;

procedure TGA3100S.DBLCBox099_1Enter(Sender: TObject);
begin
   if (DBLCBox099_1.KeyValue <> null) then
   begin
      cbb_Dept1.ItemIndex := st_DeptCd.IndexOf(DBLCBox099_1.KeyValue);
   end
   else
      cbb_Dept1.ItemIndex := -1;

   cbb_Dept1.Visible := True;
   DBLCBox099_1.Visible := False;
end;

procedure TGA3100S.DBLCBox005_1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox005_1.KeyValue := '';
end;

procedure TGA3100S.cbb_DEPT1Exit(Sender: TObject);
begin
   if cbb_Dept1.ItemIndex >= 0 then
   begin
      DBLCBox099_1.KeyValue := st_DeptCD[cbb_Dept1.ItemIndex];
   end;

   if Length(Trim(cbb_Dept1.Text)) = 0 then
   begin
      DBLCBox099_1.KeyValue := '';
   end;

   cbb_Dept1.Visible    := False;
   DBLCBox099_1.Visible := True;
end;

procedure TGA3100S.cbb_DEPT1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbb_Dept1.Text)) = 0 then
         Exit;

      if cbb_Dept1.DroppedDown then
      begin
         if cbb_Dept1.ItemIndex >= 0 then
         begin
            DBLCBox099_1.KeyValue := st_DeptCD[cbb_Dept1.ItemIndex];

         end;
         cbb_Dept.DroppedDown := False;
      end
      else
      begin
         cbb_Dept1.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TGA3100S.DBLCBox099_2Enter(Sender: TObject);
begin
   if (DBLCBox099_2.KeyValue <> null) then
   begin
      cbb_Dept2.ItemIndex := st_DeptCd.IndexOf(DBLCBox099_2.KeyValue);
   end
   else
      cbb_Dept2.ItemIndex := -1;

   cbb_Dept2.Visible    := True;
   DBLCBox099_2.Visible := False;
   cbb_Dept2.SetFocus;
end;

procedure TGA3100S.DBLCBox099_2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox099_2.KeyValue := '';
end;

procedure TGA3100S.cbb_DEPT2Exit(Sender: TObject);
begin
   if cbb_Dept2.ItemIndex >= 0 then
   begin
      DBLCBox099_2.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];
   end;

   if Length(Trim(cbb_Dept2.Text)) = 0 then
   begin
      DBLCBox099_2.KeyValue := '';
   end;

   cbb_Dept2.Visible    := False;
   DBLCBox099_2.Visible := True;
end;

procedure TGA3100S.cbb_DEPT2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbb_Dept2.Text)) = 0 then
         Exit;

      if cbb_Dept2.DroppedDown then
      begin
         if cbb_Dept2.ItemIndex >= 0 then
         begin
            DBLCBox099_2.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];

         end;
         cbb_Dept2.DroppedDown := False;
      end
      else
      begin
         cbb_Dept2.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TGA3100S.DBLCBox005_2Click(Sender: TObject);
var
   sKeyValue: string;
begin
   if (DBLCBox005_2.KeyValue <> null) then
   begin
      Screen.Cursor := crSqlWait;
       GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005_2.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter   := 'JOBTYPE_CD = ''' + sKeyValue + ''''; // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active   := True;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA3100S.DBLCBox005_2Exit(Sender: TObject);
var
   sKeyValue: string;
begin
   if (DBLCBox005_2.KeyValue <> null) then
   begin
      Screen.Cursor := crSqlWait;
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005_2.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter   := 'JOBTYPE_CD = ''' + sKeyValue + ''''; // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active   := True;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA3100S.DBLCBox005_2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox005_2.KeyValue := '';
end;

procedure TGA3100S.DBLCBox0507_2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      DBLCBox0507.KeyValue := '';
end;

procedure TGA3100S.CDSet8510RCalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('Ca_POSRK').AsString := DataSet.FieldByName('Lu_BLN_CD').AsString + ' ' +
                                               DataSet.FieldByName('CODNAME').AsString + '(' +
                                               InsertBar(DataSet.FieldByName('DTE').AsString) + ')';
end;

procedure TGA3100S.CDSet8350RCalcFields(DataSet: TDataSet);
begin
   //평정점 = 비율 * 비율2 * 월수 / 100
   CDSet8350RCa_Point.Value := CDSet8350RRATE.Value * CDSet8350RRATE2.Value
      * CDSet8350RTERM.AsInteger / 100;
end;

procedure TGA3100S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_F12 then
   begin
      if Memo1.Visible = False then Memo1.Visible := True
      else Memo1.Visible := False;
   end;
end;

procedure TGA3100S.BitBtn1Click(Sender: TObject);
var
   strGA8810R, strGA8710R, strGA8740R, strGA8750R, strGA8500R: string;
   strGA8810R2, strGA8710R2, strGA8740R2, strGA8750R2, strGA8500R2: string;
   sString, S: string;
begin
   if (DateToStr2(DTP_2From.Date) = '') and (DateToStr2(DTP_2To.Date) = '') then
   begin
      MessageDlg('발령기간을 입력해야 합니다 !', mtWarning, [mbOk], 0);
      cbx_date.SetFocus;
      exit;
   end;

   if rg_1.ItemIndex = -1 then
   begin
      MessageDlg('출력물을 선택하십시오 !', mtWarning, [mbOk], 0);
      exit;
   end;

   try
      Screen.Cursor := crHourGlass; //모래시계시작

      sString := '';

      case rg_1.ItemIndex of
         0: //월 인사발령사항
            begin
          //--------------------------------------------------------------------
          // Description	: 발령현황을 조회한다.
          // Relational Table: GAAPOINT, GAINSAMT
          //--------------------------------------------------------------------
               CDSet8810R.Active := False;
               CDSet8810R.SQL.Clear;
               sString := ' SELECT A.DTE DTE, A.BLN_CD BLN_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                        + '     A.POSRK_CD POSRK_CD, B.NM NM, A.ID ID, B.DEPT_CD DEPT_CD, '
                        + '     A.CLS_CD CLS_CD, A.CTNT CTNT '
                        + ' FROM  GAAPOINT A, GAINSAMT B '
                        + ' WHERE B.ID = A.ID ';

          // 발령일
               if cbx_date.Checked then
                  sString := sString + ' AND A.DTE  BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND  ''' + DateToStr2(DTP_2To.Date) + ''' ';
          // 발령구분코드
               if (DBLCBox.Text <> '') then
                  sString := sString + ' AND A.CLS_CD = ''' + DBLCBox.KeyValue + ''' ';
          // 소속
               if (DBLCBox099.Text <> '') then
                  sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직급
               if (DBLCBox0507.Text <> '') then
                  sString := sString + ' AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
               if (DBLCBox005.Text <> '') then
                  sString := sString + ' AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
               if (DBLCBox009.Text <> '') then
                  sString := sString + ' AND B.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
               if cbx_indate.Checked then
                  sString := sString + ' AND B.IN_DTE BETWEEN ''' + DateToStr2(DTP_Indate1.Date) + ''' AND ''' + DateToStr2(DTP_Indate2.Date) + ''' ';
          //정기승급제외
               if (cbx_YN.State = cbChecked) then
                  sString := sString + ' AND A.CLS_CD <> ''16'' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;

               CDSet8810R.SQL.Text := sString;
               Memo1.Text := CDSet8810R.SQL.Text;
               CDSet8810R.Active := True;

               if CDSet8810R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;
               ExcelDown_Procedure(CDSet8810R);
            end;
         1: //임기관리현황
            begin
          //--------------------------------------------------------------------
          // Description	: 상근비직원테이블을 조회한다.
          // Relational Table: GAINSABT
          //--------------------------------------------------------------------
               CDSet8710R.Active := False;
               CDSet8710R.SQL.Clear;

               sString :=   ' SELECT ID, NM, JOBTYPE_CD, DEPT_CD, DUTY_CD, POSRK_CD, '
                          + '     POS_DTE, POS_EDTE, POS_SDTE, CODNAME FROM '
                          + ' ( SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD1  DUTY_CD, '
                          + '       POS_DTE1  POS_DTE, POS_EDTE1  POS_EDTE, POS_SDTE1 POS_SDTE '
                          + '   FROM GAINSAMT WHERE DUTY_CD1 IS NOT NULL '
                          + '   UNION '
                          + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD,  POSRK_CD, DUTY_CD2  DUTY_CD, '
                          + '       POS_DTE2  POS_DTE, POS_EDTE2  POS_EDTE, POS_SDTE2 POS_SDTE '
                          + '   FROM GAINSAMT WHERE DUTY_CD2 IS NOT NULL '
                          + '   UNION '
                          + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD3  DUTY_CD, '
                          + '       POS_DTE3  POS_DTE, POS_EDTE3  POS_EDTE, POS_SDTE3 POS_SDTE '
                          + '   FROM GAINSAMT WHERE DUTY_CD3 IS NOT NULL '
                          + '   UNION '
                          + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD4  DUTY_CD, '
                          + '       POS_DTE4  POS_DTE, POS_EDTE4  POS_EDTE, POS_SDTE4 POS_SDTE '
                          + '   FROM GAINSAMT WHERE DUTY_CD4 IS NOT NULL '
                          + '   UNION '
                          + '   SELECT ID, NM, JOBTYPE_CD, DEPT_CD, POSRK_CD, DUTY_CD5  DUTY_CD, '
                          + '       POS_DTE5  POS_DTE, POS_EDTE5  POS_EDTE, POS_SDTE5 POS_SDTE '
                          + '   FROM GAINSAMT WHERE DUTY_CD5 IS NOT NULL '
                          + ' ) A, (SELECT CCD, CODEGUBN, CODNAME, YN FROM CCCODEST WHERE CODEGUBN = ''008'' ) B '
                          + ' WHERE A.DUTY_CD = B.CCD ';

          // 최초임용일
               if (chk1.State = cbChecked) then
                  sString := sString + ' AND A.POS_SDTE BETWEEN ''' + DateToStr2(DTP_1From.Date) + ''' AND ''' + DateToStr2(DTP_1To.Date) + ''' ';
          // 임용일
               if (chk2.State = cbChecked) then
                  sString := sString + ' AND A.POS_DTE BETWEEN ''' + DateToStr2(DTP_3From.Date) + ''' AND ''' + DateToStr2(DTP_3To.Date) + ''' ';
          // 발령일
               if (chk3.State = cbChecked) then
                  sString := sString + ' AND A.POS_EDTE BETWEEN ''' + DateToStr2(DTP_4From.Date) + ''' AND ''' + DateToStr2(DTP_4To.Date) + ''' ';
          // 소속
               if (DBLCBox099_1.Text <> '') then
                  sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099_1.KeyValue + ''' ';
          // 직종
               if (DBLCBox005_1.Text <> '') then
                  sString := sString + ' AND A.JOBTYPE_CD = ''' + DBLCBox005_1.KeyValue + ''' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;


               CDSet8710R.SQL.Text := sString;
               Memo1.Text := CDSet8710r.SQL.Text;
               CDSet8710R.Active := True;

               Screen.Cursor := crDefault;
               if CDSet8710R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;
               ExcelDown_Procedure(CDSet8710R);
            end;
         2: //상훈관리대장
            begin
          //--------------------------------------------------------------------
          // Description	: 상훈현황을 조회한다.
          // Relational Table: GAAWARDT, GAINSAMT
          //--------------------------------------------------------------------
               CDSet8740R.Active := False;
               sString :=   ' SELECT B.ID ID, B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, '
                          + '     B.DEPT_CD DEPT_CD, A.GIV_DTE GIV_DTE, A.THN_DEPT_CD THN_DEPT_CD, '
                          + '     A.THN_JOBTYPE_CD THN_JOBTYPE_CD, A.THN_POSRK_CD THN_POSRK_CD, '
                          + '     B.NM NM, A.AWARD_CD AWARD_CD, A.GIV_ORGN_CD GIV_ORGN_CD, A.REM REM '
                          + ' FROM GAAWARDT A, GAINSAMT B '
                          + ' WHERE A.ID = B.ID ';

          // 수여일자
               if (cbx_date.State = cbChecked) then
                  sString := sString + ' AND GIV_DTE BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND ''' + DateToStr2(DTP_2To.Date) + ''' ';

          // 상훈코드
               if (DBLCBox.Text <> '') then
                  sString := sString + ' AND A.AWARD_CD = ''' + DBLCBox.KeyValue + ''' ';
          // 소속
               if (DBLCBox099.Text <> '') then
                  sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
          // 직급
               if (DBLCBox0507.Text <> '') then
                  sString := sString + ' AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ';
          // 직종
               if (DBLCBox005.Text <> '') then
                  sString := sString + ' AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          // 직무
               if (DBLCBox009.Text <> '') then
                  sString := sString + ' AND B.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ';
          // 입사일
               if (cbx_indate.State = cbChecked) then
                  sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;

               CDSet8740R.SQL.Text := sString;
               Memo1.Text := CDSet8740R.SQL.Text;
               CDSet8740R.Active := True;

          //해당자료가 없을시 메시지
               if CDSet8740R.RecordCount < 1 then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;
               ExcelDown_Procedure(CDSet8740R);
            end;
         3: //징계현황
            begin
          //--------------------------------------------------------------------
          // Description	: 징계현황을 조회한다.
          // Relational Table: GAPUNSHT, GAINSAMT
          //--------------------------------------------------------------------
               CDSet8750R.Active := False;
               CDSet8750R.SQL.Clear;

               sString :=   ' SELECT A.ID ID, A.NM NM, A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                          + '     A.POSRK_CD POSRK_CD, B.DTE DTE, B.CD CD, A.PYSTEP_DTE PYSTEP_DTE '
                          + ' FROM GAINSAMT A, GAPUNSHT B '
                          + ' WHERE A.ID = B.ID ';
          // 징계일
               if (cbx_date.State = cbChecked) then
                  sString := sString + ' AND B.DTE BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND ''' + DateToStr2(DTP_2To.Date) + ''' ';
          // 징계코드
               if (DBLCBox.Text <> '') then
                  sString := sString + ' AND B.CD = ''' + DBLCBox.KeyValue + ''' ';
          // 소속
               if (DBLCBox099.Text <> '') then
                  sString := sString + ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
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
               if (cbx_indate.State = cbChecked) then
                  sString := sString + ' AND IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;

               CDSet8750R.SQL.Text := sString;
               Memo1.Text := CDSet8750R.SQL.Text;
               CDSet8750R.Active := True;

          //해당자료가 없을시 메시지
               if CDSet8750R.RecordCount < 1 then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;
               ExcelDown_Procedure(CDSet8750R);
            end;
         4: //개인별 발령사항 명세서
            begin
               if (DBLCBox099.KeyValue  = '') and
                  (DBLCBox005.KeyValue  = '') and
                  (DBLCBox0507.KeyValue = '') and
                  (DBLCBox009.KeyValue  = '') then
               begin
                  MessageDlg('소속, 직종, 직급, 직무중 하나를 조건으로 선택 하십시오.', mtWarning, [mbOk], 0);
                  Exit;
               end;

          //--------------------------------------------------------------------
          // Description	: 개인별 발령사항 명세서를 조회한다
          // Relational Table: GAINSAMT,GAAPOINT
          //--------------------------------------------------------------------
               CDSet8500R.Close;
               CDSet8500R.SQL.Clear;
               CDSet8500R.SQL.ADD(' SELECT ');
               CDSet8500R.SQL.ADD('    B.ID             M_ID,         ');
               CDSet8500R.SQL.ADD('    B.NM             M_NM,         ');
               CDSet8500R.SQL.ADD('    B.JOBTYPE_CD     M_JOBTYPE_CD, ');
               CDSet8500R.SQL.ADD('    B.POSRK_CD       M_POSRK_CD,   ');
               CDSet8500R.SQL.ADD('    B.PYSTEP         M_PYSTEP,     ');
               CDSet8500R.SQL.ADD('    B.DEPT_CD        M_DEPT_CD,    ');
               CDSet8500R.SQL.ADD('    B.IN_DTE         M_IN_DTE,     ');
               CDSet8500R.SQL.ADD('    B.POSRK_DTE      M_POSRK_DTE,  ');
               CDSet8500R.SQL.ADD('    B.BLN_DTE        M_BLN_DTE,    ');
               CDSet8500R.SQL.ADD('    B.NM             NM,           ');
               CDSet8500R.SQL.ADD('    B.DEPT_CD        DEPT_CD,      ');
               CDSet8500R.SQL.ADD('    A.ID             ID,           ');
               CDSet8500R.SQL.ADD('   (substring(A.DTE,1,4) +''-''+substring(A.DTE,5,2) +''-''+substring(A.DTE,7,2))  DTE,');
               CDSet8500R.SQL.ADD('    A.CLS_CD         CLS_CD,       ');
               CDSet8500R.SQL.ADD('    A.JOBTYPE_CD     JOBTYPE_CD,   ');
               CDSet8500R.SQL.ADD('    A.POSRK_CD       POSRK_CD,     ');
               CDSet8500R.SQL.ADD('    isNull(A.DUTY_CD, '''')        DUTY_CD,      ');
               CDSet8500R.SQL.ADD('    A.PYSTEP         PYSTEP,       ');
               CDSet8500R.SQL.ADD('    A.BLN_CD         BLN_CD,       ');
               CDSet8500R.SQL.ADD('    isNull(A.WKAT_CD, '''')        WKAT_CD,      ');
               CDSet8500R.SQL.ADD('    ltrim(rtrim (A.CTNT))           CTNT ,           ');
               CDSet8500R.SQL.ADD('  ( CASE A.EDTE WHEN  NULL THEN ''''  ELSE (substring(A.EDTE,1,4) +''-''+substring(A.EDTE,5,2) +''-''+substring(A.EDTE,7,2))   END  )    EDTE     ');
               CDSet8500R.SQL.ADD(' FROM  GAAPOINT A, GAINSAMT B  ');
               CDSet8500R.SQL.ADD(' WHERE B.ID = A.ID ');

               if (cbx_date.State = cbChecked) then
                  CDSet8500R.SQL.ADD(' AND A.DTE  BETWEEN ''' + DateToStr2(DTP_2From.Date) + ''' AND ''' + DateToStr2(DTP_2To.Date) + ''' ');
               if (DBLCBox.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND A.CLS_CD = ''' + DBLCBox.KeyValue + ''' ');
               if (DBLCBox005.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
               if (DBLCBox0507.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');
               if (DBLCBox099.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
               if (DBLCBox009.Text <> '') then
                  CDSet8500R.SQL.ADD(' AND B.JOB_CD = ''' + DBLCBox009.KeyValue + ''' ');
               if (cbx_indate.State = cbChecked) then
                  CDSet8500R.SQL.ADD(' AND B.IN_DTE BETWEEN ''' + DateToStr2(DTP_indate1.Date) + ''' AND ''' + DateToStr2(DTP_indate2.Date) + ''' ');
               if (cbx_YN.State = cbChecked) then
                  CDSet8500R.SQL.ADD(' AND CLS_CD <> ''16'' ');

               if Index_String <> '' then
                  CDSet8500R.SQL.ADD('  ORDER BY ID,DTE DESC,' + Index_String)
               else
                  CDSet8500R.SQL.ADD('  ORDER BY ID,DTE DESC ');

               Memo1.Text := CDSet8500R.SQL.Text;
               CDSet8500R.Active := True;

               if CDSet8500R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;
               ExcelDown_Procedure(CDSet8500R);
            end;
         5: //보직자관리현황
            begin
          //--------------------------------------------------------------------
          // Description	: 보직자관리대장을 조회한다.
          // Relational Table: GAAPOINT
          //--------------------------------------------------------------------
               CDSet8510R.Close;
               CDSet8510R.SQL.Clear;

               CDSet8510R.SQL.Add('  SELECT A.ID ID, A.BLN_CD BLN_CD, B.NM NM, B.POSRK_CD POSRK_CD,                             ');
               CDSet8510R.SQL.Add('       B.DUTY_CD1 DUTY_CD1, B.BRTH BRTH, B.IN_DTE IN_DTE,                                    ');
               CDSet8510R.SQL.Add('       B.POSRK_DTE POSRK_DTE, isnull(B.POS_SDTE1,'''') POS_SDTE1,                                         ');
               CDSet8510R.SQL.Add('       B.POS_DTE1 POS_DTE1, D.DEPT_NM DEPT_NM, A.DTE DTE,                                    ');
               CDSet8510R.SQL.Add('       isnull(E.SCHOLAR_CLS_CD,'''') SCHOLAR_CLS_CD, isnull(E.SUBJECT_CD,'''') SUBJECT_CD                              ');
               CDSet8510R.SQL.Add('   FROM                                                                                      ');
               CDSet8510R.SQL.Add('   (                                                                                         ');
               CDSet8510R.SQL.Add('     SELECT A.ID,A.DUTY_CD,A.BLN_CD BLN_CD, MIN(B.DTE) DTE                                   ');
               CDSet8510R.SQL.Add('     FROM                                                                                    ');
               CDSet8510R.SQL.Add('     ( SELECT DISTINCT ID,isNull(DUTY_CD, '''')DUTY_CD ,BLN_CD FROM GAAPOINT) A, GAAPOINT B  ');
               CDSet8510R.SQL.Add('      WHERE A.ID = B.ID                                                                      ');
               CDSet8510R.SQL.Add('      AND A.DUTY_CD = B.DUTY_CD                                                              ');
               CDSet8510R.SQL.Add('      AND A.BLN_CD = B.BLN_CD                                                                ');
               CDSet8510R.SQL.Add('      GROUP BY A.ID,A.DUTY_CD,A.BLN_CD                                                       ');
               CDSet8510R.SQL.Add('   ) A, GAINSAMT B, CCDEPART D,                                                              ');
               CDSet8510R.SQL.Add('   ( SELECT B.ID ID,B.SCHOOL_NM_CD SCHOLAR_CLS_CD, B.SUBJECT_CD SUBJECT_CD                   ');
               CDSet8510R.SQL.Add('        FROM                                                                                 ');
               CDSet8510R.SQL.Add('        ( SELECT ID, MAX(SCHOLAR_EDTE) SCHOLAR_EDTE                                          ');
               CDSet8510R.SQL.Add('          FROM GASCHOLT                                                                      ');
               CDSet8510R.SQL.Add('          GROUP BY ID                                                                        ');
               CDSet8510R.SQL.Add('        ) A, GASCHOLT B                                                                      ');
               CDSet8510R.SQL.Add('        WHERE A.ID = B.ID                                                                    ');
               CDSet8510R.SQL.Add('        AND   A.SCHOLAR_EDTE = B.SCHOLAR_EDTE                                                ');
               CDSet8510R.SQL.Add('   ) E                                                                                       ');
               CDSet8510R.SQL.Add('   WHERE A.ID = B.ID                                                                         ');
               CDSet8510R.SQL.Add('   AND A.ID   = E.ID                                                                         ');
               CDSet8510R.SQL.Add('   AND A.BLN_CD  = D.DEPT_CD                                                                 ');
               CDSet8510R.SQL.Add('   AND A.DUTY_CD <> B.DUTY_CD1                                                               ');

          // 직종
               if (DBLCBox005.Text <> '') then
                  CDSet8510R.SQL.Add('  AND B.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          // 직급
               if (DBLCBox0507.Text <> '') then
                  CDSet8510R.SQL.Add('  AND B.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');
          // 소속
               if (DBLCBox099.Text <> '') then
                  CDSet8510R.SQL.Add('  AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');

               CDSet8510R.SQL.Add('   AND B.RET_DTE IS NULL ');
               CDSet8510R.SQL.Add('   ORDER BY A.ID, A.DTE DESC');

               Memo1.Text := CDSet8510R.SQL.Text;
               CDSet8510R.Open;

         if CDSet8510R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;
               ExcelDown_Procedure(CDSet8510R);
            end;
         6: //개인별 경력평정 명세서
            begin
          //--------------------------------------------------------------------
          // Description	: 개인별 경력평정 명세서를 조회한다.
          // Relational Table: GAINSAMT
          //--------------------------------------------------------------------
               CDSet8350R.Active := False;
               CDSet8350R.SQL.Clear;

         sString := ' SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, '
                  + '     POSRK_DTE, DEPT_CD, SDTE, EDTE, TERM, RATE, RATE2 '
                  + ' FROM '
                  + '( '
                         //* 8년 이상일떼  4~8년전 재직기간 */
                  + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, '
                  + '      ''19900701'' SDTE, ''19940630'' EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                  + '      100 RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT '
                  + '   WHERE IN_DTE < ''19900701'' '
                  + '   AND RET_DTE IS NULL '
                  + '   UNION '
                         //* 8년 이상일떼  0~4년전 재직기간 */
                  + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, '
                  + '      ''19940701'' SDTE, ''19980630'' EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19980630''),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                  + '      100 RATE, 0.5 RATE2 '
                  + '   FROM GAINSAMT '
                  + '   WHERE IN_DTE < ''19900701'' '
                  + '   AND RET_DTE IS NULL '
                  + '   UNION '
                         //* 4-8 : 4년 부터 8년 까지 시작기간이 경력기간 중 일때 */
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      GAWOIWKT.CRR_SDTE SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19900701'' AND GAINSAMT.IN_DTE < ''19940701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                  + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4-8 : 4년 부터 8년 까지 시작기간이 경력기간 전 일때*/
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      ''19900701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19900701'' AND GAINSAMT.IN_DTE < ''19940701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                  + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //*  4-8 : 재직기간일때 4년전*/
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, '
                  + '      ''19940701'' SDTE, ''19980630'' EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19980630''),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                  + '      100 RATE, 0.5 RATE2 '
                  + '   FROM GAINSAMT '
                  + '   WHERE IN_DTE >= ''19900701'' AND IN_DTE < ''19940701'' '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //*  4-8 : 재직기간일때 4년~ 8년 */
                  + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, IN_DTE SDTE, '
                  + '      ''19940630'' EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, IN_DTE))+1) TERM, '
                  + '      100 RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT '
                  + '   WHERE IN_DTE >= ''19900701'' AND IN_DTE < ''19940701'' '
                  + '   AND RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 1번 */
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      GAWOIWKT.CRR_SDTE SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.5 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_SDTE >= ''19940701'' AND GAWOIWKT.CRR_SDTE < ''19980701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 2번 1*/
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      GAWOIWKT.CRR_SDTE SDTE, ''19940630'' EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' AND GAWOIWKT.CRR_SDTE < ''19940701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 2번 2*/
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      ''19940701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.5 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' AND GAWOIWKT.CRR_SDTE < ''19940701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 3번 1*/
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      ''19900701'' SDTE, ''19940630'' EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19940630''),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 3번 2*/
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      ''19940701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19940701''))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.5 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19940701'' AND GAWOIWKT.CRR_EDTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 4번 */
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      GAWOIWKT.CRR_SDTE SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, GAWOIWKT.CRR_SDTE))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                  + '   AND GAWOIWKT.CRR_SDTE >= ''19900701'' AND GAWOIWKT.CRR_SDTE < ''19940701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 5번 */
                  + '   SELECT GAINSAMT.ID ID, GAINSAMT.NM NM, GAINSAMT.IN_DTE IN_DTE, '
                  + '      GAINSAMT.SSN, GAINSAMT.JOBTYPE_CD, GAINSAMT.POSRK_CD, GAINSAMT.POSRK_DTE, GAINSAMT.DEPT_CD, '
                  + '      ''19900701'' SDTE, GAWOIWKT.CRR_EDTE EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, GAWOIWKT.CRR_EDTE),CONVERT(DATETIME, ''19900701''))+1) TERM, '
                  + '      GAWOIWKT.CONV_RAT RATE, 0.125 RATE2 '
                  + '   FROM GAINSAMT, GAWOIWKT '
                  + '   WHERE GAINSAMT.IN_DTE >= ''19940701'' AND GAINSAMT.IN_DTE < ''19980701'' '
                  + '   AND GAWOIWKT.CRR_EDTE >= ''19900701'' AND GAWOIWKT.CRR_EDTE < ''19940701'' '
                  + '   AND GAWOIWKT.CRR_SDTE < ''19900701'' '
                  + '   AND GAINSAMT.ID = GAWOIWKT.ID '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + '   UNION '
                         //* 4년 이하 재직기간일때 */
                  + '   SELECT ID, NM, IN_DTE, SSN, JOBTYPE_CD, POSRK_CD, POSRK_DTE, DEPT_CD, IN_DTE SDTE, '
                  + '      ''19980630'' EDTE, '
                  + '      CONVERT(INTEGER, DATEDIFF(DY, CONVERT(DATETIME, ''19980630''),CONVERT(DATETIME, IN_DTE))+1) TERM, '
                  + '      100 RATE, 0.5 RATE2 '
                  + '   FROM GAINSAMT '
                  + '   WHERE IN_DTE >= ''19940701'' AND IN_DTE < ''19980701'' '
                  + '   AND GAINSAMT.RET_DTE IS NULL '
                  + ') A '
                  + ' WHERE JOBTYPE_CD IN(''31'', ''32'', ''33'', ''34'', ''35'', ''36'', ''37'', ''38'', ''40'', ''41'', ''43'') '
                  + ' AND    (POSRK_CD =''36'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=24 ) '
                  + '     OR (POSRK_CD =''35'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=24 ) '
                  + '     OR (POSRK_CD =''34'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=36 ) '
                  + '     OR (POSRK_CD =''33'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=48 ) '
                  + '     OR (POSRK_CD =''32'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=36 ) '
                  + '     OR (POSRK_CD =''49'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=18 ) '
                  + '     OR (POSRK_CD =''48'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=24 ) '
                  + '     OR (POSRK_CD =''47'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=30 ) '
                  + '     OR (POSRK_CD =''46'' AND CONVERT(INTEGER, DATEDIFF(DY,CONVERT(DATETIME, ''19980630'') ,CONVERT(DATETIME,POSRK_DTE))) >=36 ) ';

          // 소속
               if (DBLCBox099_2.Text <> '') then
                  sString := sString + ' AND DEPT_CD = ''' + DBLCBox099_2.KeyValue + ''' ';
          // 직종
               if (DBLCBox005_2.Text <> '') then
                  sString := sString + ' AND JOBTYPE_CD = ''' + DBLCBox005_2.KeyValue + ''' ';
          // 직급
               if (DBLCBox0507_2.Text <> '') then
                  sString := sString + ' AND POSRK_CD = ''' + DBLCBox0507_2.KeyValue + ''' ';

               if Index_String <> '' then
                  sString := sString + ' ORDER BY ' + Index_String;

               CDSet8350R.SQL.Text := sString;
               Memo1.Text := CDSet8350R.SQL.Text;
               CDSet8350R.Active := True;

               Screen.Cursor := crDefault;
               if CDSet8510R.IsEmpty then
               begin
                  MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
                  Exit;
               end;
               ExcelDown_Procedure(CDSet8350R);
            end;
      end;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA3100S.ExcelDown_Procedure(AQuery: TADOQuery);
begin
   if AQuery.IsEmpty then
      exit;
     CDSToExcel(AQuery);
end;

end.

