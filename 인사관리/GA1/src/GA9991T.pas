unit GA9991T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, Buttons, AdvCombo, ColCombo, DBCtrls,
  ComCtrls, ExtCtrls, Grids, DBGrids, ComObj, CheckDBGrid,
  Excel2000, Clipbrd, AdvObj, BaseGrid, AdvGrid, ActiveX;

type
  TGA9991S = class(TForm)
    DBGrid1: TDBGrid;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    DBNavigator1: TDBNavigator;
    pnl_C: TPanel;
    rg_1: TRadioGroup;
    RG2: TRadioGroup;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label10: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    ed_ID: TEdit;
    ed_NAME: TEdit;
    ed_DEPT_NM: TEdit;
    DBLCBox003: TDBLookupComboBox;
    cb_deptcd: TColumnComboBox;
    GroupBox2: TGroupBox;
    BitBtn1: TBitBtn;
    bbt_print: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    DS1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_CLS_CD: TStringField;
    CDSet1Lu_RSN_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1ID: TStringField;
    CDSet1SDTE: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1CLS_CD: TStringField;
    CDSet1RSN_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1YN: TStringField;
    CDSet1DTE_CNT: TBCDField;
    CDSet1ACPTNO: TStringField;
    CDSet1REM: TStringField;
    CDSet4: TADOQuery;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_NM: TStringField;
    aQuery: TADOQuery;
    Button1: TButton;
    stgd_Data: TAdvStringGrid;
    BitBtn2: TBitBtn;
    Button2: TButton;
    ADOQuery1: TADOQuery;
    procedure bbt_findClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure Button1Click(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
    procedure AnyMessage(var Msg: TMsg; var Handled: Boolean);    
  public
    { Public declarations }
    user_dept : String;     //사용자 부서
    user_dutycd : String;   //사용자 직책코드

  end;

var
  GA9991S: TGA9991S;

implementation

uses
    GA1000T, GA1001T, GA8892B, GADMCOT,  mUtils, GA9992B;

{$R *.dfm}

procedure TGA9991S.bbt_findClick(Sender: TObject);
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

procedure TGA9991S.FormCreate(Sender: TObject);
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

procedure TGA9991S.FormShow(Sender: TObject);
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

procedure TGA9991S.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
var
   BR : TRect;
   cvas : TCanvas;
   flag : boolean;
begin
   if (Column.Index = 5) then begin
     BR.Top := Rect.Top+1;
     BR.Left := Rect.Left+1;
     BR.Bottom := Rect.Bottom-1;
     BR.Right := Rect.Right -1;
     cvas := (Sender as TDBGrid).Canvas;
     flag := CDSet1.FieldByName('ID').AsBoolean;
     cvas.Brush.Color := $00E2E6AE;
     cvas.FillRect(Rect);
     if flag then DrawFrameControl(cvas.Handle, BR, DFC_BUTTON,DFCS_BUTTONCHECK or DFCS_FLAT or DFCS_CHECKED)
     else   DrawFrameControl(cvas.Handle, BR, DFC_BUTTON,DFCS_BUTTONCHECK or DFCS_FLAT);
   end;
end;

procedure TGA9991S.Button1Click(Sender: TObject);
var
  sum: double;
  I: integer;
begin
  if DBGrid1.SelectedRows.Count > 0 then
  begin
    sum := 0;
    with DBGrid1.DataSource.DataSet do
    begin
      DisableControls;
      try
        for I := 0 to DBGrid1.SelectedRows.Count-1 do
        begin
          GotoBookmark(pointer(DBGrid1.SelectedRows.Items[I]));  // i 번째 선택된 레코드로 이동
          sum:= sum + CDSet1.FieldByName('DTE_CNT').AsFloat;
        end;
      finally
        EnableControls;
      end;
    end;
    ShowMessage('근태일수 = ' + FloatToStr(sum));
  end;
end;

procedure TGA9991S.AnyMessage(var Msg: TMsg; var Handled: Boolean);
 var 
 i: SmallInt; 
 begin 
  if Msg.message = WM_MOUSEWHEEL then 
  begin 
     Msg.message := WM_KEYDOWN; 
     Msg.lParam := 0; 
     i := HiWord(Msg.wParam); 
     if i > 0 then 
        Msg.wParam := VK_UP 
     else 
        Msg.wParam := VK_DOWN; 
     Handled := False; 
  end; 
 end;

procedure TGA9991S.bbt_printClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    MessageDlg('출력할 내용이 없습니다.', mtWarning, [mbOk], 0);
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9992R := TGA9992R.create(Application);

    with GA9992R do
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


{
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
}

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9991S.bbt_PreviewClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    MessageDlg('출력할 내용이 없습니다.', mtWarning, [mbOk], 0);
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9992R := TGA9992R.create(Application);

    with GA9992R do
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

procedure TGA9991S.BitBtn1Click(Sender: TObject);
var
   BookmarksValues : TBookmark;
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
   i_col, i_row: integer;
   outfile: TextFile;
   s_writeln, s_FileName, sfisDate: string;
   I : Integer;

const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin

   if not CDSet1.Active then
   begin
      MessageDlg('조회 후 저장할 수 있습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   try

      stgd_Data.ColCount := DBGrid1.Columns.Count + 1;
      stgd_Data.RowCount := DBGrid1.FieldCount;  //.RowCount;

     stgd_Data.Cells[ 0 ,0] := '부서명';
     stgd_Data.Cells[ 1 ,0] := '직종';
     stgd_Data.Cells[ 2 ,0] := '직급';
     stgd_Data.Cells[ 3 ,0] := '성명';
     stgd_Data.Cells[ 4 ,0] := '개인번호';
     stgd_Data.Cells[ 5 ,0] := '근태시작일';
     stgd_Data.Cells[ 6 ,0] := '근태종료일';
     stgd_Data.Cells[ 7 ,0] := '근태구분';
     stgd_Data.Cells[ 8 ,0] := '근태사유';
     stgd_Data.Cells[ 9 ,0] := '적요';


     I :=1;

     if DBGrid1.SelectedRows.Count > 0 then
     begin
        With DBGrid1.DataSource.DataSet do
        begin
            DisableControls;
            try
                for I := 1 to DBGrid1.SelectedRows.Count - 1 do
                begin
                    GotoBookmark(pointer(DBGrid1.SelectedRows.Items[I]));  // i 번째 선택된 레코드로 이동
                    stgd_Data.Cells[0, I] := CDSet1.FieldByName('Lu_DEPT_CD').AsString;
                    stgd_Data.Cells[1, I] := CDSet1.FieldByName('Lu_JOBTYPE_CD').AsString;
                    stgd_Data.Cells[2, I] := CDSet1.FieldByName('Lu_POSRK_CD').AsString;
                    stgd_Data.Cells[3, I] := CDSet1.FieldByName('NM').AsString;
                    stgd_Data.Cells[4, I] := CDSet1.FieldByName('ID').AsString;
                    stgd_Data.Cells[5, I] := CDSet1.FieldByName('SDTE').AsString;
                    stgd_Data.Cells[6, I] := CDSet1.FieldByName('EDTE').AsString;
                    stgd_Data.Cells[7, I] := CDSet1.FieldByName('Lu_CLS_CD').AsString;
                    stgd_Data.Cells[8, I] := CDSet1.FieldByName('Lu_RSN_CD').AsString;
                    stgd_Data.Cells[9, I] := CDSet1.FieldByName('REM').AsString;
                end;
            finally
              EnableControls;
            end;
        end;
     end;


     sGrid := stgd_Data;

     if Trim(sGrid.Cells[0, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];


        xlsheet.Name := '근태조회'   ;

        xl.Visible := True;
        xlsheet.Cells[1, 1]:= '';

        for jj := 1 to sGrid.ColCount-1 do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;

        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount - 1 do
                xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii];
        end;


        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
        xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
        xlsheet.Cells.Font.Name :='굴림체';      //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;
     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
     end;   finally

   end;
end;

procedure TGA9991S.BitBtn2Click(Sender: TObject);
var
  Excel: OleVariant;
  WorkBook: OleVariant;
  WorkSheet: OleVariant;

  i, k : integer;

begin
  Excel := CreateOleObject('Excel.Application');
  Excel.Visible := True;

  Excel.WorkBooks.Add;
  WorkBook := Excel.ActiveWorkBook;

  Workbook.sheets.add;

  try
     WorkSheet := WorkBook.WorkSheets[1];

     WorkSheet.Cells[1, 1].Value := '부서명';
     WorkSheet.Cells[1, 2].Value := '직종';
     WorkSheet.Cells[1, 3].Value := '직급';
     WorkSheet.Cells[1, 4].Value := '성명';
     WorkSheet.Cells[1, 5].Value := '개인번호';
     WorkSheet.Cells[1, 6].Value := '근태시작일';
     WorkSheet.Cells[1, 7].Value := '근태종료일';
     WorkSheet.Cells[1, 8].Value := '근태구분';
     WorkSheet.Cells[1, 9].Value := '근태사유';
     WorkSheet.Cells[1, 10].Value := '적요';

     k := 2;

     if DBGrid1.SelectedRows.Count > 0 then
     begin
        With DBGrid1.DataSource.DataSet do
        begin
            DisableControls;
            try
                for I := 0 to DBGrid1.SelectedRows.Count - 1 do
                begin
                    GotoBookmark(pointer(DBGrid1.SelectedRows.Items[I]));  // i 번째 선택된 레코드로 이동
                    WorkSheet.Cells[k, 1].Value := CDSet1.FieldByName('Lu_DEPT_CD').AsString;
                    WorkSheet.Cells[k, 2].Value := CDSet1.FieldByName('Lu_JOBTYPE_CD').AsString;
                    WorkSheet.Cells[k, 3].Value := CDSet1.FieldByName('Lu_POSRK_CD').AsString;
                    WorkSheet.Cells[k, 4].Value := CDSet1.FieldByName('NM').AsString;
                    WorkSheet.Cells[k, 5].Value := CDSet1.FieldByName('ID').AsString;
                    WorkSheet.Cells[k, 6].Value := CDSet1.FieldByName('SDTE').AsString;
                    WorkSheet.Cells[k, 7].Value := CDSet1.FieldByName('EDTE').AsString;
                    WorkSheet.Cells[k, 8].Value := CDSet1.FieldByName('Lu_CLS_CD').AsString;
                    WorkSheet.Cells[k, 9].Value := CDSet1.FieldByName('Lu_RSN_CD').AsString;
                    WorkSheet.Cells[k, 10].Value := CDSet1.FieldByName('REM').AsString;
                    inc(k);
                end;
            finally
              EnableControls;
            end;
        end;
     end;

    WorkBook.SaveAs(Filename:='c:\근태조회.xls');

  finally
//    WorkBook.close;
//    WorkBook:=unAssigned;
//    WorkSheet:=unAssigned;
//    Excel.Quit;
//    Excel:=unAssigned;
  end ;

end;

procedure TGA9991S.Button2Click(Sender: TObject);
var
  I : Integer;
begin

   ADOQuery1 := TADOQuery.Create(Application);
   ADOQuery1.Connection := GADMCOS.ADOConn;

   if DBGrid1.SelectedRows.Count > 0 then
   begin
      With DBGrid1.DataSource.DataSet do
      begin
          DisableControls;
          try
              for I := 0 to DBGrid1.SelectedRows.Count - 1 do
              begin
                  GotoBookmark(pointer(DBGrid1.SelectedRows.Items[I]));  // i 번째 선택된 레코드로 이동
                  With ADOQuery1 Do
                  Begin
                      Close;
                      Sql.Clear;
                      Sql.ADD('UPDATE GAWRKSAT SET YN = ''N'''    );
                      Sql.ADD('WHERE ID = ''' + Trim(CDSet1.FieldByName('ID').AsString) + '''     ');
                      Sql.ADD('  AND SDTE = ''' + Trim(CDSet1.FieldByName('SDTE').AsString) + '''     ');
                      ExecSql;
                  End;
              end;
          finally
            EnableControls;
          end;
      end;
   end;

   ADOQuery1.Close;
   ADOQuery1.Free;

   bbt_find.Click;
end;

end.
