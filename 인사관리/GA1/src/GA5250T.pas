// 프로그램명 : 근태현황조회(GA5250S)
unit GA5250T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Mask, Spin, Buttons, ExtCtrls, ComCtrls,
  DBCtrls, Db, DBClient, DBGrids, Variants, ADODB, AdvCombo,
  ColCombo,ComObj ;



type
  TGA5250S = class(TForm)
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label10: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DBNavigator1: TDBNavigator;
    CDSet1: TADOQuery;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1SDTE: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1CLS_CD: TStringField;
    CDSet1RSN_CD: TStringField;
    CDSet1REM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_CLS_CD: TStringField;
    CDSet1Lu_RSN_CD: TStringField;
    CDSet1YN: TStringField;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    CDSet1DTE_CNT: TBCDField;
    CDSet1ACPTNO: TStringField;
    ed_ID: TEdit;
    ed_NAME: TEdit;
    ed_DEPT_NM: TEdit;
    DBLCBox003: TDBLookupComboBox;
    Label4: TLabel;
    cb_deptcd: TColumnComboBox;
    CDSet4: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_NM: TStringField;
    pnl_C: TPanel;
    rg_1: TRadioGroup;
    RG2: TRadioGroup;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    BitBtn1: TBitBtn;
    GroupBox2: TGroupBox;
    aQuery: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ed_NAMEChange(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
                                    DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure DBLCBox003KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure FormCreate(Sender: TObject);

  private
    st_DeptCd : TStringList;
    { Private declarations }
  public

 //2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -S
    user_dept : String;     //사용자 부서
    user_dutycd : String;   //사용자 직책코드
 //2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -E

    { Public declarations }
    
  end;

var
  GA5250S: TGA5250S;

implementation

uses
    GA1000T, GA1001T, GA8892B, GADMCOT,  mUtils    ;

{$R *.DFM}


procedure TGA5250S.FormShow(Sender: TObject);
var
v_date,v_dutyyn : string ;
begin
  user_dept := '';
  user_dutycd := '';
  //----------------------------------------------------------------------
  // Description	: 공통부서테이블을 조회한다.(인사사용만)
  // Relational Table: cccodest
  //----------------------------------------------------------------------
  if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
  if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;
  With CDSet4 do
  begin
    Sql.Clear;
    Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
    Sql.Add('  WHERE GA_YN IS NOT NULL                 ');
    Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1        ');
    Open;

    cb_deptcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      with cb_deptcd.ComboItems.Add do
      begin
           Strings.Add(Fields[1].AsString);
           Strings.Add(Fields[0].AsString);
      end;
      Next;
    end;
  end;
  with GADMCOS do
  begin
    // 직종
    CDSet005.Active := False;
    CDSet005.Active := True;
    // 직급
    CDSet007.Active := False;
    CDSet007.Active := True;
    // 근태구분
    CDSet003.Active := False;
    CDSet003.Active := True;
    // 근태사유
    CDSet003r.Active := False;
    CDSet003r.Active := True;

    CDSet_Sysdate.Active := False;
    CDSet_Sysdate.Active := True;
    // 현 시스템의 일자를 가져온다.
    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value +'0101');
                 //StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value +'1231');
                  //StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    v_date    := CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  end;


  //2014.01.20 본인 및 부서장은 조회가능하도록 변경 -start
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;
    With AQuery Do Begin
    Close;
{//2015.04.20 이전소스-S
     SQL.Clear;
     SQl.Add('SELECT ID,DUTY_CD1, POS_DTE1,  POS_EDTE1, ''Y'' YN                          ');
     SQl.Add('FROM   GAINSAMT                                                             ');
     SQl.Add('where ID =''' + Trim(s_UserId) + '''                                        ');
     SQl.Add('AND   isnull(DUTY_CD1,'''') not in (''4100'','''')                          ');
     SQl.Add('AND   isNull(rTrim(RET_DTE), ''99999999'') >= '''+v_date+'''                ');
     SQl.Add('AND   isnull(POS_DTE1 ,''99999999'') <= '''+v_date+'''                      ');
     SQl.Add('AND   ((                                                                    ');
     SQl.Add('       (isnull(POS_EDTE1,''99999999'') >= '''+v_date+'''  )    and          ');
     SQl.Add('       (isnull(POS_DTE1 ,''99999999'')  < isnull(POS_EDTE1,''99999999''))   ');
     SQl.Add('       )                                                                    ');
     SQl.Add('      OR   (POS_EDTE1 ='''') )                                              ');
     Open;
    first;

      If AQuery.RecordCount > 0 Then
         v_dutyyn := AQuery.FieldByName('YN').Value
      Else
         v_dutyyn := 'N' ;
}//2015.04.20 이전소스-E

 //2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -S
//  user_dept := '';
//  user_dutycd := '';

     SQL.Clear;
     SQl.Add('SELECT ID,DUTY_CD1, POS_DTE1,  POS_EDTE1, ''Y'' YN, DEPT_CD                 ');
     SQl.Add('FROM   GAINSAMT                                                             ');
     SQl.Add('where ID =''' + Trim(s_UserId) + '''                                        ');
     SQl.Add('AND   isnull(DUTY_CD1,'''') not in (''4100'','''')                          ');
     SQl.Add('AND   isNull(rTrim(RET_DTE), ''99999999'') >= '''+v_date+'''                ');
     SQl.Add('AND   isnull(POS_DTE1 ,''99999999'') <= '''+v_date+'''                      ');
     SQl.Add('AND   ((                                                                    ');
     SQl.Add('       (isnull(POS_EDTE1,''99999999'') >= '''+v_date+'''  )    and          ');
     SQl.Add('       (isnull(POS_DTE1 ,''99999999'')  < isnull(POS_EDTE1,''99999999''))   ');
     SQl.Add('       )                                                                    ');
     SQl.Add('      OR   (POS_EDTE1 ='''') )                                              ');
     Open;
    first;

      If AQuery.RecordCount > 0 Then
      begin
           v_dutyyn    := AQuery.FieldByName('YN').Value;
           user_dept   := AQuery.FieldByName('DEPT_CD').Value;
           user_dutycd := AQuery.FieldByName('DUTY_CD1').Value;
      end
      Else
      begin
           v_dutyyn := 'N' ;
      end;

 //2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -E


    End;
      AQuery.Close;
      AQuery.Free;
  //2014.01.20 본인 및 부서장은 조회가능하도록 변경 -end

  If AnsiCompareText(Trim(Application.Title), '인사관리(부서용)') = 0 Then
   Begin
   if v_dutyyn ='Y' then
    begin
    cb_deptcd.Enabled   :=false;
    RG2.Enabled         :=false;
    rg_1.Enabled        :=false;
    rg_1.ItemIndex      := 1;
    cb_deptcd.ItemIndex :=cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept) ;
    cb_deptcd.Enabled   :=false ;
    ed_NAME.Text        :=s_Userid;
    ed_Name.Enabled     :=true ;
    end
   else
    begin
    cb_deptcd.Enabled   :=false;
    RG2.Enabled         :=false;
    rg_1.Enabled        :=false;
    rg_1.ItemIndex      := 1;
    cb_deptcd.ItemIndex :=cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept) ;
    cb_deptcd.Enabled   :=false ;
    ed_NAME.Text        :=s_Userid;
    ed_Name.Enabled     :=false ;
    end;
   End;

end;

procedure TGA5250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5250S := nil;
   Action := caFree;
end;

procedure TGA5250S.bbt_closeClick(Sender: TObject);
begin
   GA5250S.Close;
   GA5250S.Free;
end;

procedure TGA5250S.bbt_findClick(Sender: TObject);
var
  sString,m_CLS_CD : String;
begin
     try
         if (rg_1.ItemIndex = 1) then
         begin
              if (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) = NULL) then
              begin
                   MessageDlg('소속부서를 선택하세요 !', mtWarning, [mbOk], 0);
                   Exit;
              end;
         end;

         if not ((Trim(DBLCBox003.Text) = '%') or (Trim(DBLCBox003.Text) = '') or (Trim(DBLCBox003.Text) = '')) then
             m_CLS_CD := Trim(DBLCBox003.KeyValue)
         else
             m_CLS_CD :=  '';

         Screen.Cursor := crHourGlass ;
         CDSet1.Active:= False;

     //---------------------------------------------------------------------------
     // Description	: 근태현황을 조회한다.
     // Relational Table: GAWRKSAT, GAINSAMT
     //---------------------------------------------------------------------------
         sString := ' SELECT A.DEPT_CD DEPT_CD, A.JOBTYPE_CD JOBTYPE_CD, '
                   +'     A.POSRK_CD POSRK_CD, B.NM NM, A.ID ID, A.SDTE SDTE, '
                   +'     A.EDTE EDTE, A.CLS_CD CLS_CD, A.RSN_CD RSN_CD, '
                   +'     A.REM REM,  A.YN YN, A.DTE_CNT DTE_CNT, '
                   +'     A.ACPTNO ACPTNO, A.OCC_DTE OCC_DTE, '
                   +'     A.MONY MONY, A.BOKJI_YN BOKJI_YN  '
                   +' FROM GAWRKSAT A, GAINSAMT B, GBSALBCT C '
                   +' WHERE A.ID = B.ID '
                   +'   AND A.ID = C.ID '
                   +' AND A.SDTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ';

         //2015.04.20 이전소스-S
         if (rg_1.ItemIndex = 1) then
//2015.04.20 이전소스-S
//             sString := sString + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''' ';
//2015.04.20 이전소스-E
 //2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -S
         begin
              if (user_dept = '11AA') and (user_dutycd = '1000') then //(원장님) 11AA:진료부, 1000:원장
              begin
                   sString := sString + ''; //전직원 근태를 볼 수 있도록!!
              end
              else if (user_dept = '11AA') and (user_dutycd = '1200') then  //(진료부장) 11AA:진료부, 1200:진료부장
              begin
                   sString := sString + ' AND ((A.DEPT_CD = ''11AA'') OR (A.DEPT_CD = ''13AA'') OR (A.DEPT_CD = ''23AA'') OR (A.DEPT_CD = ''17AA'')) AND (B.DUTY_CD1 <> ''1000'') '; //진료부 직원 근태를 볼 수 있도록(원장님 제외)!!
              end
              else if (user_dept = '13AA') and (user_dutycd = '4200') then  //(치위생팀장) 13AA:치위생팀, 4200:치위생팀장
              begin
                   sString := sString + ' AND (A.DEPT_CD = ''13AA'')  '; //치위생팀 직원 근태를 볼 수 있도록(원장님 제외)!!
              end
              else if (user_dept = '23AA') and (user_dutycd = '3400') then  //(간호팀장) 23AA:간호팀, 3400:간호팀장
              begin
                   sString := sString + ' AND (A.DEPT_CD = ''23AA'')  '; //간호팀 직원 근태를 볼 수 있도록(원장님 제외)!!
              end
              else if (user_dept = '17AA') and (user_dutycd = '3300') then  //(보건팀장) 17AA:보건팀, 3300:보건팀장
              begin
                   sString := sString + ' AND (A.DEPT_CD = ''17AA'')  '; //보건팀 직원 근태를 볼 수 있도록(원장님 제외)!!
              end
              else if (user_dept = '22CO') and (user_dutycd = '1300') then  //(공공의료사업단장) 22CO:공공의료사업단, 1300:공공의료사업단장
              begin
                   sString := sString + ' AND ((A.DEPT_CD = ''22CO'') OR (A.DEPT_CD = ''22CE''))  '; //공공의료사업팀 직원 근태를 볼 수 있도록(원장님 제외)!!
              end
              else if (user_dept = '22CE') and (user_dutycd = '3500') then  //(공공의료사업팀장) 22CE:공공의료사업팀, 3100:공공의료사업팀장
              begin
                   sString := sString + ' AND ((A.DEPT_CD = ''22CO'') OR (A.DEPT_CD = ''22CE'')) AND (B.DUTY_CD1 <> ''1300'') '; //공공의료사업팀 직원 근태를 볼 수 있도록(원장님 제외)!!
              end
              else if (user_dept = '22BA') and (user_dutycd = '2100') then  //(총무과장) 22BA:총무팀, 2100:총무과장
              begin
                   sString := sString + ' AND ((A.DEPT_CD = ''22BA'') OR (A.DEPT_CD = ''22BB''))  '; //총무, 원무팀 직원 근태를 볼 수 있도록(원장님 제외)!!
              end
              else if (user_dept = '22BA') and (user_dutycd = '3100') then  //(총무팀장) 22BA:총무팀, 3100:총무팀장
              begin
                   sString := sString + ' AND (A.DEPT_CD = ''22BA'')  AND (B.DUTY_CD1 <> ''2100'')   '; //총무팀 직원 근태를 볼 수 있도록(총무과장님 제외)!!
              end
              else if (user_dept = '22BB') and (user_dutycd = '3200') then  //(원무팀장) 22BB:원무팀, 3200:원무팀장
              begin
                   sString := sString + ' AND (A.DEPT_CD = ''22BB'')   '; //원무팀 직원 근태를 볼 수 있도록
              end
              else   //일반직원 검색 시
              begin
                   sString := sString + ' AND A.DEPT_CD = ''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''' ';
              end;
         end;
 //2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -E
         if (Trim(ed_ID.Text) <> '') or (Trim(ed_NAME.Text) <> '') then
             sString := sString + ' AND (    (A.ID = ''' + Trim(ed_ID.Text) + ''') or  (B.NM = ''' + Trim(ed_ID.Text) + ''')   '
                                + '      or (A.ID = ''' + Trim(ed_NAME.Text) + ''') or  (B.NM = ''' + Trim(ed_NAME.Text) + ''') ) ' ;
         //2015.04.20 이전소스-E

//2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -S
// 1. 보건팀             COUST_UNT_CD : 17AA, DUTY_CD1 : 3300
// 2. 치위생팀           COUST_UNT_CD : 13AA, DUTY_CD1 : 4200
// 3. 공공의료사업단     COUST_UNT_CD : 22CO, DUTY_CD1 : 1300
//    공공의료사업팀     COUST_UNT_CD : 22CE, DUTY_CD1 : 3100
// 4. 간호팀             COUST_UNT_CD : 23AA, DUTY_CD1 : 3400
// 56, 총무과장          COUST_UNT_CD : 22BA, DUTY_CD1 : 2100
// 5. 원무팀             COUST_UNT_CD : 22BB, DUTY_CD1 : 3200
// 6. 총무팀             COUST_UNT_CD : 22BA, DUTY_CD1 : 3100
// 7. 진료부             COUST_UNT_CD : 11AA, DUTY_CD1 : 1000
//2015.04.20 팀장급 해당 부서원 근태현황 볼 수 있도록 -E

         if Trim(m_CLS_CD) <> '' then
             sString := sString + ' AND A.CLS_CD = ''' + m_CLS_CD + ''' ';

         if RG2.ItemIndex = 1 then
             sString := sString + ' AND A.JOBTYPE_CD in (''16'', ''17'')'
         else if RG2.ItemIndex = 2 then
             sString := sString + ' AND A.JOBTYPE_CD in (''31'',''35'',''37'',''41'') '
         else if RG2.ItemIndex = 3 then
             sString := sString + ' AND A.JOBTYPE_CD in ( ''32'',''34'',''39'') ';

         sString := sString + ' ORDER BY A.DEPT_CD,A.ID ';
         CDSet1.SQL.Text := sString;

         //CDSet1.SQL.SaveToFile('C:\G4_bbt_findClick.TXT');

         CDSet1.Active:= True;

         if CDSet1.IsEmpty then
         begin
              MessageDlg('자료가 없습니다.', mtWarning, [mbOk], 0);
         end;

         DBGrid1.SelectedRows.CurrentRowSelected := True;

         finally
            Screen.Cursor := crDefault ;
         end;
end;

procedure TGA5250S.bbt_printClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    MessageDlg('출력할 내용이 없습니다.', mtWarning, [mbOk], 0);
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8892R := TGA8892R.create(Application);

    with GA8892R do
    begin
      QRlbl_date_from.Caption := InsertBar(DateToStr2(DTP1.date));
      QRlbl_date_to.Caption   := InsertBar(DateToStr2(DTP2.date));
      QRLabelDate.Caption :=    GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                          +'-'+ GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                          +'-'+ GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault ;//모래시계끝
        QuickRep1.preview;
        Free;
      end
      else if (Sender as TBitBtn).Tag = 2 then
      begin
        QuickRep1.Print;
        Free;
      end;
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA5250S.BitBtn1Click(Sender: TObject);
 var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
    ACDS: TADOQuery;
begin
    oldExist := True;
    ACDS := GA5250S.CDSet1;


   //엑셀을 실행
    try
        XL := GetActiveOLEObject('Excel.Application'); //기존의 Excel instance 인터페이스를 받는다
    except
    end;
    if VarIsEmpty(XL) then //현재 Excel이 실행되어 있지 않을경우 생성
    begin
        try
            XL := CreateOLEObject('Excel.Application');

            oldExist := False;
        except
            MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
            Exit;
        end;
    end;

    try
        with ACDS do
        begin
            DisableControls;

            i := 1;
            ii := 1;
            while i <= FieldCount do
            begin
                if Hangul_Check_Return(Fields[i - 1].DisplayLabel) then
                    inc(ii)
                else if Fields[i - 1].Visible then
                    Fields[i - 1].Visible := False;

                inc(i);
            end;

         //타이틀 처리변수
            XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
            XArr := VarArrayCreate([1, ii], VarVariant);

            Application.ProcessMessages;

            XL.Visible := False;
            XL.WorkBooks.Add;
            i := 1;
            ii := 1;
            k := 1;

            while i <= FieldCount do
            begin
            // 그리드에 보이는 컬럼만 추출
                if Fields[i - 1].Visible then
                begin
                    XTitle[ii] := Fields[i - 1].DisplayLabel;
                    Inc(ii);
                end;
                Inc(i);
            end;


         //타이틀처리
            // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경
            try
              case trunc(ii / 26) of
                0: XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle;
                1: XL.Range['A1', 'A' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                2: XL.Range['A1', 'B' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                3: XL.Range['A1', 'C' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                4: XL.Range['A1', 'D' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;

            First;
            while not EOF do
            begin
                j := 1;
                jj := 1;
                while j <= FieldCount do
                begin
               // 그리드에 보이는 컬럼만 추출
                    try
                        if Fields[j - 1].Visible then begin
                      ////2008.07.07 날짜값 처리 2009-12-31이런식으로 하기 위해서
                      //// varIsNull은 null일때 처리하기 위해서 찾은 함수
                           if   ((jj = 8) or  (jj = 9))  then
                                    begin
                                   if not VarIsNull(Fields[j - 1].Value) then
                                         XArr[jj] := copy(Fields[j - 1].Value,1,4)+'-'+copy(Fields[j - 1].Value,5,2)  +'-'+copy(Fields[j - 1].Value,7,2)
                                    else
                                        XArr[jj] := Fields[j - 1].AsString;
                                    end
                       ////2008.07.07 날짜값 처리 2009-12-31이런식으로 하기 위해서

                           else if ((jj = 10) or  (jj = 11)) then
                                  XArr[jj] := '''' +Fields[j - 1].AsString

                           else
                                XArr[jj] := Fields[j - 1].AsString;

                            inc(jj);
                        end;
                    except
                  // 행단위 처리시 오류가 발생했을때의 예외사황처리로직...
                    end;
                    Inc(j);
                end;

          // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경
            try
              case trunc(ii / 26) of
                0: XL.Range['A' + IntToStr(k + 1), CHR(64 + ii) + IntToStr(k + 1)].Value := XArr;
                1: XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                2: XL.Range['A' + IntToStr(k + 1), 'B' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                3: XL.Range['A' + IntToStr(k + 1), 'C' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                4: XL.Range['A' + IntToStr(k + 1), 'D' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;


                Next;
                Inc(k);
            end;
        end;

    finally
        try
         //셀 크기 조정
            if (64 + ii) <= 89 then
                XL.Range['A1', CHR(64 + ii) + IntToStr(k)].Select
            else
                XL.Range['A1', CHR(64 + ii mod 25) + IntToStr(k)].Select;

            XL.Selection.Columns.AutoFit;
            XL.Range['A1', 'A1'].Select;
        except
        end;

        ACDS.EnableControls;
        ACDS.First;

        XL.Visible := True;
    end;
end;

procedure TGA5250S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) then
   begin
     if (Length(Trim(ed_NAME.Text)) = 0) then
     begin
       ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
       ed_NAME.SetFocus;
       exit;
     end;

     Try
       Screen.Cursor := crHourGlass;

       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT '
                 +'    ID,	        '    //*Y*/	/*개인번호*/
                 +'    NM,		      '    //*성명*/
                 +'    SSN,		      '    //*주민등록번호*/
                 +'    JOBTYPE_CD,	'    //*현재직종코드*/
                 +'    POSRK_CD,	  '    //*현재직급코드*/
                 +'    DEPT_CD,     '
                 +'    RET_DTE      '
                 +'FROM GAINSAMT    '
                 +'WHERE NM = ''' + Trim(ed_NAME.Text)+''' '
                 +'OR    ID = ''' + Trim(ed_NAME.Text)+''' ';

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
          ed_DEPT_NM.Text := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
          GA1001S.Free;
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
          ed_DEPT_NM.Text := GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString;
          GA1001S.Free;
       end;

       bbt_findClick(Sender);
       
     finally
       Screen.Cursor := crDefault;
     end;
     
   end;
end;

procedure TGA5250S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
  begin
    ed_ID.Clear;
    ed_DEPT_NM.Clear;
  end;
end;

procedure TGA5250S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (Sender as TDBGrid).DataSource.DataSet.FieldByName('YN').AsString = 'Y' then
  begin
    Case DataCol of
      0,1,2,3,4 :
            begin
              with (Sender as TDBGrid).Canvas do
              begin
                 Brush.Color := $0080FF00;
                 FillRect(Rect);
                 TextOut(Rect.Left,Rect.Top,Column.Field.Text);
              end;
            end;
    end;
  end;
end;

procedure TGA5250S.DBGrid1DblClick(Sender: TObject);
begin
// 2020.12.30 퇴근무렵 이 기능을 이용해서 최유진 위생사가 인사기록 삭제 하는일이 발생하여 막음... 
{
  if CDSet1.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
}
end;


procedure TGA5250S.DBLCBox003KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DBLCBox003.KeyValue := '';
  end;
end;

procedure TGA5250S.FormCreate(Sender: TObject);
begin
if AnsiCompareText(Trim(Application.Title), '인사관리(부서용)') = 0 then
   begin
   rg_1.ItemIndex      := 1 ;
   rg_1.Enabled        :=false ;
   cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept) ;
   cb_deptcd.Enabled   :=false ;
   ed_NAME.Text        :=s_Userid;
   ed_Name.Enabled     :=false ;
   end;
end;

end.
