unit mPayList;

interface
uses
  Windows,SysUtils,Dialogs,Controls,Mask,StdCtrls,ExtCtrls,DBCtrls,DBClient,Forms,
  ADODB,RzRadGrp;


type
  PPaymentItem = ^TPaymentItem;
  TPaymentItem = Class(TObject)
    pay_date: TDateTime;
    pay_cd, job_type: String;
  end;



  function fnDateChk(n_Option:ShortInt;mskYM:TMaskEdit;cbxList:TComboBox;
                     CDSet_List:TADOQuery):String;

  function fnGetDate_n(cbxList:TComboBox):String;

  procedure prDateUpDn(n_updn:ShortInt;mskYM:TMaskEdit;cbxList:TComboBox;
                       rg_Jobtype1:TRadioGroup;dblcbx_Pycd:TDBLookupComboBox;
                       dblcbx_Hospi_Cls:TDBLookupComboBox);

  procedure prDateUpDn_n(n_updn:ShortInt;mskYM:TMaskEdit;cbxList:TComboBox;
                         rg_Jobtype1:TRzRadioGroup;dblcbx_Pycd:TDBLookupComboBox;
                         dblcbx_Hospi_Cls:TDBLookupComboBox);


  procedure prPayList(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                      cbxList:TComboBox;rg_Jobtype1:TRadioGroup;CDSet_List2:TADOQuery);

  procedure prPayList_n(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                      cbxList:TComboBox;rg_Jobtype1:TRzRadioGroup;CDSet_List2:TADOQuery);

  procedure prSasoList(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                        cbxList:TComboBox;rg_Jobtype1:TRadioGroup;CDSet_List2:TADOQuery);

  procedure prSasoList_n(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                        cbxList:TComboBox;rg_Jobtype1:TRzRadioGroup;CDSet_List2:TADOQuery);
  procedure prChaList(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                        cbxList:TComboBox;rg_Jobtype1:TRadioGroup;CDSet_List2:TADOQuery);

  procedure prChaList_n(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                        cbxList:TComboBox;rg_Jobtype1:TRzRadioGroup;CDSet_List2:TADOQuery);

  procedure ComboBoxClear(cbxList:TComboBox);
implementation
uses DB, GBDMT, mUtils;


procedure ComboBoxClear(cbxList:TComboBox);
var
  idx: Integer;
  pay: TPaymentItem;
begin
  cbxList.DroppedDown := False;
  for idx := cbxList.Items.Count - 1 downto 0 do begin
    //Dispose(Pointer(cbxList.Items.Objects[idx]));
    pay := TPaymentItem(cbxList.Items.Objects[idx]);
    cbxList.Items.Objects[idx] := Nil;
    if (pay <> Nil) then pay.Free();
  end;
  cbxList.Clear;
end;

function ConvertDateTime(str: String): TDateTime;
var
  AYear, AMonth, ADay, AHour, AMinute, ASecond, AMilliSecond: Word;
begin
  AYear   := StrToIntDef(Copy(str, 1, 4), 0);
  AMonth  := StrToIntDef(Copy(str, 5, 2), 0);
  ADay    := StrToIntDef(Copy(str, 7, 2), 0);
  Result  := EncodeDate(AYear, AMonth, ADay);
end;

function fnGetDate_n(cbxList:TComboBox):String;
var
  i: Integer;
begin
   Result := '';
   if cbxList.ItemIndex   < 0 then exit;
   if cbxList.Items.Count < 1 then exit;

   Result := DeleteBar(Trim(Copy(Trim(cbxList.Items.Strings[cbxList.ItemIndex]),1,10)));
end;

function fnDateChk(n_Option:ShortInt;mskYM:TMaskEdit;cbxList:TComboBox;
                   CDSet_List:TADOQuery):String;
var
  sDate:String;
begin
  {0 : 꼭 목록상자에서 급여일자를 선택해야 함}
  if n_Option = 0 Then
  begin
    if cbxList.Text = '' then
    begin
      ShowMessage('급여일자를 선택해 주십시요!');
      Result := '';
      mskYM.SetFocus;
      mskYM.SelectAll;
      exit;
    end
    else
    begin
      {목록상자에서 선택 했을경우}
      Result := CDSet_List.FieldByName('PY_DT').Value;
      exit;
    end;
  end;

  {0외 : 목록상자에서 선택 또는 MaskEdit에 일자 입력 가능}
  if cbxList.Text <> '' then
  begin
    {목록상자에서 선택 했을경우}
    Result := CDSet_List.FieldByName('PY_DT').Value
  end
  else
  begin
    {목록상자에서 선택하지 않았을경우}
    sDate := Trim(mskYM.Text);
    case n_Option of
      {1 : 년 또는 년월 입력가능}
      1 : begin
            if (Length(sDate) < 4) or (Length(sDate) = 5) or (Pos(' ',sDate) > 0) then
            begin
              ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
              Result := '';
              mskYM.SetFocus;
              mskYM.SelectAll;
              exit;
            end;
          end;
      {2 : 년월만 입력가능}
      2 : begin
            if (Length(sDate) < 6) or (Pos(' ',sDate) > 0) then
            begin
              Result := '';
              ShowMessage('년월로 정확히 입력하여 주십시요!');
              mskYM.SetFocus;
              mskYM.SelectAll;
              exit;
            end;
          end;
    end;

    Result := sDate;
  end;
end;

procedure prDateUpDn(n_updn:ShortInt;mskYM:TMaskEdit;cbxList:TComboBox;
                     rg_Jobtype1:TRadioGroup;dblcbx_Pycd:TDBLookupComboBox;
                     dblcbx_Hospi_Cls:TDBLookupComboBox);
var
   n_ym:integer;
begin
     {년,월 변경시 자료 초기화}
     mskYM.Tag := 0;
     
     //cbxList.DroppedDown := False;
     //cbxList.Clear;
     ComboBoxClear(cbxList);

     if rg_Jobtype1 <> nil then
        rg_Jobtype1.ItemIndex := 0;

     dblcbx_Pycd.KeyValue := '';
     dblcbx_Hospi_Cls.KeyValue := '';

     {년도 부분에 커서가 있으면 년도 조정}
     if ((mskYM.SelStart >= 0) and (mskYM.SelStart <= 4) and (mskYM.SelLength <= 6)) then begin
        mskYM.SelStart := 0;
        mskYM.SelLength := 4;
        
        if Pos('_',mskYM.SelText) > 0 then begin
           n_ym := StrToInt(Copy(s_SysDate,1,4));
        end

        else
            n_ym := StrToInt(mskYM.SelText) + n_updn;

        if n_ym <= 1900 Then
           mskYM.SelText := '1900'
        else if n_ym >= 3000 Then
             mskYM.SelText := '3000'
        else begin
             mskYm.SelText := IntToStr(n_ym);
        end;
     end;


     {월 부분에 커서가 있으면 월 조정}
     if ((mskYM.SelStart >= 5) and (mskYM.SelStart <= 7)) or (mskYM.SelLength = 7) then begin
        mskYM.SelStart := 5;
        mskYM.SelLength := 2;

        if mskYM.SelText = '__' then begin
           if n_updn = 1 then
              n_ym := 1
           else
               n_ym := 12;
        end

        else if Copy(mskYM.SelText,1,1) = '_' then
             n_ym := StrToInt(Copy(mskYM.SelText,2,1)) + n_updn

        else if Copy(mskYM.SelText,2,1) = '_' then
             n_ym := StrToInt(Copy(mskYM.SelText,1,1)) + n_updn

        else
            n_ym := StrToInt(mskYM.SelText) + n_updn;

        if (n_ym >= 1) and (n_ym <= 12) Then
           mskYm.SelText := FormatFloat('00',n_ym)
        else
            mskYM.SelText := '__';
     end;
end;

procedure prDateUpDn_n(n_updn:ShortInt;mskYM:TMaskEdit;cbxList:TComboBox;
                       rg_Jobtype1:TRzRadioGroup;dblcbx_Pycd:TDBLookupComboBox;
                       dblcbx_Hospi_Cls:TDBLookupComboBox);
var
  n_ym:integer;
begin
  {년,월 변경시 자료 초기화}
  mskYM.Tag := 0;
  //cbxList.DroppedDown := False;
  //cbxList.Clear;
  ComboBoxClear(cbxList);
  if rg_Jobtype1 <> nil then
    rg_Jobtype1.ItemIndex := 0;
  dblcbx_Pycd.KeyValue := '';
//  dblcbx_Hospi_Cls.KeyValue := '';

  {년도 부분에 커서가 있으면 년도 조정}
  if ((mskYM.SelStart >= 0) and (mskYM.SelStart <= 4) and (mskYM.SelLength <= 6)) Then
  begin
    mskYM.SelStart := 0;
    mskYM.SelLength := 4;
    if Pos('_',mskYM.SelText) > 0 Then
    begin

      n_ym := StrToInt(Copy(s_SysDate,1,4));
      
    end
    else
      n_ym := StrToInt(mskYM.SelText) + n_updn;

    if n_ym <= 1900 Then
       mskYM.SelText := '1900'
    else if n_ym >= 3000 Then
       mskYM.SelText := '3000'
    else
    begin
      mskYm.SelText := IntToStr(n_ym);
    end;
  end;

  {월 부분에 커서가 있으면 월 조정}
  if ((mskYM.SelStart >= 5) and (mskYM.SelStart <= 7)) or (mskYM.SelLength = 7) Then
  begin
    mskYM.SelStart := 5;
    mskYM.SelLength := 2;
    if mskYM.SelText = '__' Then
    begin
      if n_updn = 1 then
        n_ym := 1
      else
        n_ym := 12;
    end
    else if Copy(mskYM.SelText,1,1) = '_' Then
      n_ym := StrToInt(Copy(mskYM.SelText,2,1)) + n_updn
    else if Copy(mskYM.SelText,2,1) = '_' Then
      n_ym := StrToInt(Copy(mskYM.SelText,1,1)) + n_updn
    else
      n_ym := StrToInt(mskYM.SelText) + n_updn;

    if (n_ym >= 1) and (n_ym <= 12) Then
      mskYm.SelText := FormatFloat('00',n_ym)
    else
      mskYM.SelText := '__';
  end;
end;


procedure prPayList(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                    cbxList:TComboBox;rg_Jobtype1:TRadioGroup;CDSet_List2:TADOQuery);
var
   s_mskYM, s_Date, s_Job:string;
begin
     {입력 일자 검사}
     s_mskYM := Trim(mskYM.Text);
     if (Length(s_mskYM) < 4) or (Length(s_mskYM) = 5) or (Pos(' ',s_mskYM) > 0) then begin
        ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
        mskYM.SelectAll;
        exit;
     end;


     {이미 조회했던 년(월)인지 검사}
     if (mskYM.Hint <> mskYM.Text) or (mskYM.Tag = 0) then begin
        mskYM.Hint := mskYM.Text;
        mskYM.Tag := 1;

        Screen.Cursor := crSQLWait;

        {해당 지급내역 가져오기}
        GBDMS.CDSet_Py_Kind.Active := True;
        GBDMS.CDSet101.Active := True;

        with GBDMS.CDSet_List do begin
             GBDMS.CDSet_List.Parameters.ParamByName('PY_DT').Value :=  s_mskYM;
             Open;
        end;

        case n_Option of
             1 : begin
                      GBDMS.CDSet_List.Filtered := False;
                      GBDMS.CDSet_List.Filter := '';
                      GBDMS.CDSet_List.Filter := 'JOBTYPE1_CD <> ''4''';
                      GBDMS.CDSet_List.Filtered := True;
                 end;
             else
                 GBDMS.CDSet_List.Filtered := False;
        end;

        {CDSet_List -> CDSet_List2}
        CDSet_List2.Active := False;
        CDSet_List2.Clone(GBDMS.CDSet_List);
        CDSet_List2.Active := True;

        ComboBoxClear(cbxList);
        //cbxList.DroppedDown := False;
        //cbxList.Clear;
        
        Screen.Cursor := crDefault;
        
        if GBDMS.CDSet_List.RecordCount < 1 then begin
           ShowMessage('급여지급 내역이 없습니다.');
           GBDMS.CDSet_List.Active := False;
           CDSet_List2.Active := False;
           mskYM.SelectAll;
           exit;
        end;
        
        while GBDMS.CDSet_List.Eof = False do begin
              with GBDMS.CDSet_List do begin
                   s_Date := FieldByName('PY_DT').Value;
                   s_Date := InsertBar(s_Date);
        
                   if rg_Jobtype1 = nil then begin
                      case StrToInt(FieldByName('JOBTYPE1_CD').Value) of
                           1 : s_Job := '일반직';
                           6 : s_Job := '특수치료직';
                           4 : s_Job := '단시간(마취과)';
                           5 : s_Job := '단시간';
                           7 : s_Job := '희망근로';
                      end;
                   end
        
                   else
                       s_Job := rg_Jobtype1.Items[JobType1_Idx_Check(FieldByName('JOBTYPE1_CD').Value)];
        
                   {목록 상자에 급여지급내역 추가}
                   cbxList.Items.Add(Format('%10s %6s %8s',[s_Date, s_Job, FieldByName('Lu_PY_CD').Value]));
        
                   Next;
              end;
        end;
     end;
     
     GBDMS.CDSet_List.Close;

     {Enter key를 이용했으면 급여지급내역 combo box를 dropdown 및 갱신시켜 준다}
     if n_Enter = 1 then begin
        cbxList.DroppedDown := False;
        cbxList.DroppedDown := True;
     end;
end;

function JobType1_Idx_Check(nIndex: Integer): Integer;
begin
    Result := 0;
    case nIndex of
        1: Result := 0;        // 일반직
        6: Result := 1;        // 특수치료직
        4: Result := 2;        // 단시간(마취과)
        5: Result := 3;        // 단시간
        7: Result := 4;        // 희망근로
        // 2007-10-29 단시간 처우개선 : 단시간II 5번 항목으로 추가..
    end;
end;

procedure prPayList_n(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                    cbxList:TComboBox;rg_Jobtype1:TRzRadioGroup;CDSet_List2:TADOQuery);
var
  idx: Integer;
  pay: TPaymentItem;
  s_mskYM, s_Date, s_Job:string;
  field: TField;
begin
  {입력 일자 검사}
  s_mskYM := Trim(mskYM.Text);
  if (Length(s_mskYM) < 4) or (Length(s_mskYM) = 5) or (Pos(' ',s_mskYM) > 0) then
  begin
    ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
    mskYM.SelectAll;
    exit;
  end;

  {이미 조회했던 년(월)인지 검사}
  if (mskYM.Hint <> mskYM.Text + IntToStr(rg_Jobtype1.ItemIndex)) or (mskYM.Tag = 0) then
  begin
    mskYM.Hint := mskYM.Text + IntToStr(rg_Jobtype1.ItemIndex);
    mskYM.Tag := 1;

    Screen.Cursor := crSQLWait;

    {해당 지급내역 가져오기}
    GBDMS.CDSet_Py_Kind.Active := True;
    GBDMS.CDSet101.Active := True;
    with GBDMS.CDSet_List do begin
      GBDMS.CDSet_List.Parameters.ParamByName('PY_DT').Value :=  s_mskYM;
      Open;
    end;

    case n_Option of
      1 : begin
               GBDMS.CDSet_List.Filtered := False;
               GBDMS.CDSet_List.Filter := '';
               GBDMS.CDSet_List.Filter := 'JOBTYPE1_CD <> ''4''';
               GBDMS.CDSet_List.Filtered := True;
          end;
      else
          GBDMS.CDSet_List.Filtered := False;
    end;

    {CDSet_List -> CDSet_List2}
    CDSet_List2.Active := False;
    CDSet_List2.Clone(GBDMS.CDSet_List);
    CDSet_List2.Active := True;

    //cbxList.DroppedDown := False;
    //cbxList.Clear;
    ComboBoxClear(cbxList);
    Screen.Cursor := crDefault;

    if GBDMS.CDSet_List.RecordCount < 1 then
    begin
       ShowMessage('급여지급 내역이 없습니다.');
       GBDMS.CDSet_List.Active := False;
       CDSet_List2.Active := False;
       mskYM.SelectAll;
       exit;
    end;

    GBDMS.CDSet_List.First;
    while GBDMS.CDSet_List.Eof = False do begin
      with GBDMS.CDSet_List do
      begin
        s_Date := FieldByName('PY_DT').Value;
        s_Date := InsertBar(s_Date);
        if rg_Jobtype1 = nil then
        begin
          case StrToInt(FieldByName('JOBTYPE1_CD').Value) of
            1 : s_Job := '일반직';
            2 : s_Job := '특수치료사';
            3 : s_Job := '단시간I(마취과)';
            4 : s_Job := '단시간Ⅱ';
            5 : s_Job := '희망근로';
          end;
        end
        else
          s_Job := rg_Jobtype1.Items[JobType1_Idx_Check(StrToInt(FieldByName('JOBTYPE1_CD').Value))];

        {목록 상자에 급여지급내역 추가}
        //if rg_Jobtype1.ItemIndex = JobType1_Idx_Check(StrToInt(FieldByName('JOBTYPE1_CD').Value)) then begin
           pay := TPaymentItem.Create;
           pay.pay_date := ConvertDateTime(GBDMS.CDSet_List.FieldByName('PY_DT').Value);
           pay.pay_cd   := GBDMS.CDSet_List.FieldByName('PY_CD'             ).AsString;
           pay.job_type   := GBDMS.CDSet_List.FieldByName('JOBTYPE1_CD'       ).AsString;
           cbxList.Items.AddObject(Format('%10s %6s %8s ',[s_Date,
                                                     s_Job,
                                                     FieldByName('Lu_PY_CD').Value]), TObject(pay));
        //end;

        GBDMS.CDSet_List.Next;
      end;
    end;
  end;
  GBDMS.CDSet_List.Close;

  {Enter key를 이용했으면 급여지급내역 combo box를 dropdown 및 갱신시켜 준다}
  if n_Enter = 1 then
  begin
     cbxList.DroppedDown := False;
     cbxList.DroppedDown := True;
  end;
end;

procedure prSasoList(n_Enter: ShortInt;
                     n_Job1: ShortInt;
                     n_Option: ShortInt;
                     mskYM: TMaskEdit;
                    cbxList: TComboBox;
                    rg_Jobtype1: TRadioGroup;
                    CDSet_List2: TADOQuery);
var
   s_mskYM, s_Date, s_Job:string;
begin
     {입력 일자 검사}
     s_mskYM := Trim(mskYM.Text);

     if (Length(s_mskYM) < 4) or (Length(s_mskYM) = 5) or (Pos(' ',s_mskYM) > 0) then begin
        ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
        mskYM.SelectAll;
        exit;
     end;

     {이미 조회했던 년(월)인지 검사}
     if (mskYM.Hint <> mskYM.Text) or (mskYM.Tag = 0) then begin
        mskYM.Hint := mskYM.Text;
        mskYM.Tag := 1;

        Screen.Cursor := crSQLWait;

    {해당 지급내역 가져오기}
    with GBDMS.CDSet_SasoList do
    begin
          GBDMS.CDSet_SasoList.Parameters.ParamByName('PY_DT').Value :=  s_mskYM;
          Open;
    end;


    case n_Option of
      1 : begin
            GBDMS.CDSet_SasoList.Filter := 'JOBTYPE1_CD <> ''4''';
            GBDMS.CDSet_SasoList.Filtered := True;
          end;
      else
          GBDMS.CDSet_SasoList.Filtered := False;
    end;

    {CDSet_List -> CDSet_List2}
    CDSet_List2.Active := False;
    CDSet_List2.Clone(GBDMS.CDSet_SasoList);
    CDSet_List2.Active := True;

    //cbxList.DroppedDown := False;
    //cbxList.Clear;
    ComboBoxClear(cbxList);

    Screen.Cursor := crDefault;

    if GBDMS.CDSet_SasoList.RecordCount < 1 then
    begin
       ShowMessage('급여지급 내역이 없습니다.');
       GBDMS.CDSet_SasoList.Active := False;
       mskYM.SelectAll;
       exit;
    end;

    while GBDMS.CDSet_SasoList.Eof = False do
    begin
      with GBDMS.CDSet_SasoList do
      begin
        s_Date := FieldByName('PY_DT').Value;
        s_Date := InsertBar(s_Date);
        if rg_Jobtype1 = nil then
        begin
          case StrToInt(FieldByName('JOBTYPE1_CD').Value) of
            1 : s_Job := '일반직';
            2 : s_Job := '전공의';
            3 : s_Job := '교수직';
            4 : s_Job := '단시간Ⅰ';
            5 : s_Job := '단시간Ⅱ';
          end;
        end
        else
          s_Job := rg_Jobtype1.Items[StrToInt(FieldByName('JOBTYPE1_CD').Value)-n_Job1];
        {목록 상자에 급여지급내역 추가}
        cbxList.Items.Add(Format('%10s %6s %8s %s',[s_Date,
                                                    s_Job,
                                                    FieldByName('Lu_PY_CD').Value,
                                                    FieldByName('Lu_HOSPI_CLS').Value]));
        Next;
      end;
    end;
  end;

  {Enter key를 이용했으면 급여지급내역 combo box를 dropdown 및 갱신시켜 준다}
  if n_Enter = 1 then
  begin
     cbxList.DroppedDown := False;
     cbxList.DroppedDown := True;
  end;
end;

procedure prSasoList_n(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                        cbxList:TComboBox;rg_Jobtype1:TRzRadioGroup;CDSet_List2:TADOQuery);
var
  s_mskYM, s_Date, s_Job:string;
begin
  {입력 일자 검사}
  s_mskYM := Trim(mskYM.Text);
  if (Length(s_mskYM) < 4) or (Length(s_mskYM) = 5) or (Pos(' ',s_mskYM) > 0) then
  begin
    ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
    mskYM.SelectAll;
    exit;
  end;

  {이미 조회했던 년(월)인지 검사}
  if (mskYM.Hint <> mskYM.Text) or (mskYM.Tag = 0) then
  begin
    mskYM.Hint := mskYM.Text;
    mskYM.Tag := 1;

    Screen.Cursor := crSQLWait;

    {해당 지급내역 가져오기}
    with GBDMS.CDSet_SasoList do
    begin
          GBDMS.CDSet_SasoList.Parameters.ParamByName('PY_DT').Value :=  s_mskYM;
          Open;
    end;


    case n_Option of
      1 : begin
            GBDMS.CDSet_SasoList.Filter := 'JOBTYPE1_CD <> ''4''';
            GBDMS.CDSet_SasoList.Filtered := True;
          end;
      else
          GBDMS.CDSet_SasoList.Filtered := False;
    end;

    {CDSet_List -> CDSet_List2}
    CDSet_List2.Active := False;
    CDSet_List2.Clone(GBDMS.CDSet_SasoList);
    CDSet_List2.Active := True;

    //cbxList.DroppedDown := False;
    //cbxList.Clear;
    ComboBoxClear(cbxList);

    Screen.Cursor := crDefault;

    if GBDMS.CDSet_SasoList.RecordCount < 1 then
    begin
       ShowMessage('급여지급 내역이 없습니다.');
       GBDMS.CDSet_SasoList.Active := False;
       mskYM.SelectAll;
       exit;
    end;

    while GBDMS.CDSet_SasoList.Eof = False do
    begin
      with GBDMS.CDSet_SasoList do
      begin
        s_Date := FieldByName('PY_DT').Value;
        s_Date := InsertBar(s_Date);
        if rg_Jobtype1 = nil then
        begin
          case StrToInt(FieldByName('JOBTYPE1_CD').Value) of
            1 : s_Job := '일반직';
            2 : s_Job := '전공의';
            3 : s_Job := '교수직';
            4 : s_Job := '단시간Ⅰ';
            5 : s_Job := '단시간Ⅱ';
          end;
        end
        else
          s_Job := rg_Jobtype1.Items[StrToInt(FieldByName('JOBTYPE1_CD').Value)-n_Job1];
        {목록 상자에 급여지급내역 추가}
        cbxList.Items.Add(Format('%10s %6s %8s %s',[s_Date,
                                                    s_Job,
                                                    FieldByName('Lu_PY_CD').Value,
                                                    FieldByName('Lu_HOSPI_CLS').Value]));
        Next;
      end;
    end;
  end;

  {Enter key를 이용했으면 급여지급내역 combo box를 dropdown 및 갱신시켜 준다}
  if n_Enter = 1 then
  begin
     cbxList.DroppedDown := False;
     cbxList.DroppedDown := True;
  end;
end;


procedure prChaList(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                    cbxList:TComboBox;rg_Jobtype1:TRadioGroup;CDSet_List2:TADOQuery);
var
  s_mskYM, s_Date, s_Job:string;
begin
  {입력 일자 검사}
  s_mskYM := Trim(mskYM.Text);
  if (Length(s_mskYM) < 4) or (Length(s_mskYM) = 5) or (Pos(' ',s_mskYM) > 0) then
  begin
    ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
    mskYM.SelectAll;
    exit;
  end;

  {이미 조회했던 년(월)인지 검사}
  if (mskYM.Hint <> mskYM.Text) or (mskYM.Tag = 0) then
  begin
    mskYM.Hint := mskYM.Text;
    mskYM.Tag := 1;

    Screen.Cursor := crSQLWait;

    {해당 지급내역 가져오기}
    with GBDMS.CDSet_ChaList do
    begin
          GBDMS.CDSet_ChaList.Parameters.ParamByName('PY_DT').Value :=  s_mskYM;
          Open;
    end;


    case n_Option of
      1 : begin
            GBDMS.CDSet_ChaList.Filter := 'JOBTYPE1_CD <> ''4''';
            GBDMS.CDSet_ChaList.Filtered := True;
          end;
      else
          GBDMS.CDSet_ChaList.Filtered := False;
    end;

    {CDSet_List -> CDSet_List2}
    CDSet_List2.Active := False;
    CDSet_List2.Clone(GBDMS.CDSet_ChaList);
    CDSet_List2.Active := True;

    //cbxList.DroppedDown := False;
    //cbxList.Clear;
    ComboBoxClear(cbxList);

    Screen.Cursor := crDefault;

    if GBDMS.CDSet_SasoList.RecordCount < 1 then
    begin
       ShowMessage('급여지급 내역이 없습니다.');
       GBDMS.CDSet_SasoList.Active := False;
       mskYM.SelectAll;
       exit;
    end;

    while GBDMS.CDSet_ChaList.Eof = False do
    begin
      with GBDMS.CDSet_ChaList do
      begin
        s_Date := FieldByName('PY_DT').Value;
        s_Date := InsertBar(s_Date);
        if rg_Jobtype1 = nil then
        begin
          case StrToInt(FieldByName('JOBTYPE1_CD').Value) of
            1 : s_Job := '일반직';
            2 : s_Job := '전공의';
            3 : s_Job := '교수직';
            4 : s_Job := '단시간';
            5 : s_Job := '단시간Ⅱ';
          end;
        end
        else
          s_Job := rg_Jobtype1.Items[StrToInt(FieldByName('JOBTYPE1_CD').Value)-n_Job1];
        {목록 상자에 급여지급내역 추가}
        cbxList.Items.Add(Format('%10s %6s %8s %s',[s_Date,
                                                    s_Job,
                                                    FieldByName('Lu_PY_CD').Value,
                                                    FieldByName('Lu_HOSPI_CLS').Value]));
        Next;
      end;
    end;
  end;

  {Enter key를 이용했으면 급여지급내역 combo box를 dropdown 및 갱신시켜 준다}
  if n_Enter = 1 then
  begin
     cbxList.DroppedDown := False;
     cbxList.DroppedDown := True;
  end;
end;

procedure prChaList_n(n_Enter:ShortInt;n_Job1:ShortInt;n_Option:ShortInt;mskYM:TMaskEdit;
                    cbxList:TComboBox;rg_Jobtype1:TRzRadioGroup;CDSet_List2:TADOQuery);
var
  s_mskYM, s_Date, s_Job:string;
begin
  {입력 일자 검사}
  s_mskYM := Trim(mskYM.Text);
  if (Length(s_mskYM) < 4) or (Length(s_mskYM) = 5) or (Pos(' ',s_mskYM) > 0) then
  begin
    ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
    mskYM.SelectAll;
    exit;
  end;

  {이미 조회했던 년(월)인지 검사}
  if (mskYM.Hint <> mskYM.Text) or (mskYM.Tag = 0) then
  begin
    mskYM.Hint := mskYM.Text;
    mskYM.Tag := 1;

    Screen.Cursor := crSQLWait;

    {해당 지급내역 가져오기}
    with GBDMS.CDSet_ChaList do
    begin
          GBDMS.CDSet_ChaList.Parameters.ParamByName('PY_DT').Value :=  s_mskYM;
          Open;
    end;


    case n_Option of
      1 : begin
            GBDMS.CDSet_ChaList.Filter := 'JOBTYPE1_CD <> ''4''';
            GBDMS.CDSet_ChaList.Filtered := True;
          end;
      else
          GBDMS.CDSet_ChaList.Filtered := False;
    end;

    {CDSet_List -> CDSet_List2}
    CDSet_List2.Active := False;
    CDSet_List2.Clone(GBDMS.CDSet_ChaList);
    CDSet_List2.Active := True;

    //cbxList.DroppedDown := False;
    //cbxList.Clear;
    ComboBoxClear(cbxList);

    Screen.Cursor := crDefault;

    if GBDMS.CDSet_SasoList.RecordCount < 1 then
    begin
       ShowMessage('급여지급 내역이 없습니다.');
       GBDMS.CDSet_SasoList.Active := False;
       mskYM.SelectAll;
       exit;
    end;

    while GBDMS.CDSet_ChaList.Eof = False do
    begin
      with GBDMS.CDSet_ChaList do
      begin
        s_Date := FieldByName('PY_DT').Value;
        s_Date := InsertBar(s_Date);
        if rg_Jobtype1 = nil then
        begin
          case StrToInt(FieldByName('JOBTYPE1_CD').Value) of
            1 : s_Job := '일반직';
            2 : s_Job := '전공의';
            3 : s_Job := '교수직';
            4 : s_Job := '단시간';
            5 : s_Job := '단시간Ⅱ';
          end;
        end
        else
          s_Job := rg_Jobtype1.Items[StrToInt(FieldByName('JOBTYPE1_CD').Value)-n_Job1];
        {목록 상자에 급여지급내역 추가}
        cbxList.Items.Add(Format('%10s %6s %8s %s',[s_Date,
                                                    s_Job,
                                                    FieldByName('Lu_PY_CD').Value,
                                                    FieldByName('Lu_HOSPI_CLS').Value]));
        Next;
      end;
    end;
  end;

  {Enter key를 이용했으면 급여지급내역 combo box를 dropdown 및 갱신시켜 준다}
  if n_Enter = 1 then
  begin
     cbxList.DroppedDown := False;
     cbxList.DroppedDown := True;
  end;
end;
end.
