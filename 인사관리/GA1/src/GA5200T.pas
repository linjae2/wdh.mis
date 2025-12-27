// 프로그램명 : 근태사항관리(GA5200S)
unit GA5200T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, StdCtrls, Mask, Spin, Grids, DBGrids, Buttons, ExtCtrls,
   DBGridEH, DBCtrls, Db, DBClient, Variants, ADODB, AdvCombo,
   ColCombo,ComObj;

type
   TGA5200S = class(TForm)
      DSnm: TDataSource;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      Panel2: TPanel;
      GroupBox1: TGroupBox;
      Label2: TLabel;
      Label1: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      ed_ID: TEdit;
      Panel4: TPanel;
      RG1: TRadioGroup;
      Label5: TLabel;
      DS3: TDataSource;
      rg_1: TRadioGroup;
      SaveDialog1: TSaveDialog;
      pl_Wait2: TPanel;
      Label6: TLabel;
      Animate1: TAnimate;
      DBNavigator1: TDBNavigator;
      StatusBar1: TStatusBar;
      CDSet1: TADOQuery;
      CDSet1Lu_DEPT_CD: TStringField;
      CDSet1Lu_JOBTYPE_CD: TStringField;
      CDSet1Lu_POSRK_CD: TStringField;
      CDSet1NM: TStringField;
      CDSet1ID: TStringField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1Lu_CLS_CD: TStringField;
      CDSet1Lu_RSN_CD: TStringField;
      CDSet1YN: TStringField;
      CDSet1RSN_CD: TStringField;
      CDSet1REM: TStringField;
      CDSet1CLS_CD: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1Ca_RecNo: TIntegerField;
      CDSet1EDIT_ID: TStringField;
      CDSet3: TADOQuery;
      CDSet3DTE: TStringField;
      CDSet3CLS_CD: TStringField;
      CDSet3CODNAME: TStringField;
      CDSet3ID: TStringField;
      CDSet3SDTE: TStringField;
      CDSetnm: TADOQuery;
      CDSetnmLu_DEPT_CD: TStringField;
      CDSetnmLu_JOBTYPE_CD: TStringField;
      CDSetnmLu_POSRK_CD: TStringField;
      CDSetnmID: TStringField;
      CDSetnmNM: TStringField;
      CDSetnmJOBTYPE_CD: TStringField;
      CDSetnmPOSRK_CD: TStringField;
      CDSetnmDEPT_CD: TStringField;
      CDSet1OCC_DTE: TStringField;
      CDSet1MONY: TBCDField;
      CDSet1BOKJI_YN: TStringField;
      CDSet1EDIT_DTE: TStringField;
      CDSet1DTE_CNT: TBCDField;
      CDSet1CNT: TIntegerField;
      CDSet1ACPTNO: TStringField;
      Label7: TLabel;
      BitBtn2: TBitBtn;
      bbt_input: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_save: TBitBtn;
      DBLCBox003: TDBLookupComboBox;
      cb_deptcd: TColumnComboBox;
      CDSet4: TADOQuery;
      CDSet3DEPT_CD: TStringField;
      CDSet3DEPT_NM: TStringField;
      RG2: TRadioGroup;
      Panel8: TPanel;
      Panel11: TPanel;
      ADOQuery1: TADOQuery;
      BitBtn3: TBitBtn;
      Memo1: TMemo;
      bbt_close: TBitBtn;
      bbt_find: TBitBtn;
      Label9: TLabel;
      BitBtn1: TBitBtn;
      GroupBox2: TGroupBox;
      GroupBox3: TGroupBox;
      GroupBox4: TGroupBox;
      GroupBox5: TGroupBox;
    BitBtn4: TBitBtn;
    CDSet1SEQ: TIntegerField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_findClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure DBGrid1CellClick(Column: TColumn);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure bbt_inputClick(Sender: TObject);
      procedure DBLCBox003KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure BitBtn1Click(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure DBLCBox003Click(Sender: TObject);
      procedure DTP1Change(Sender: TObject);
      procedure DTP2Change(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure BitBtn2Click(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet3BeforeDelete(DataSet: TDataSet);
      procedure CDSet1BeforeDelete(DataSet: TDataSet);
      procedure ed_IDKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
                                      DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
   private
      { Private declarations }
      st_DeptCd: TStringList;
      gb_SDTE, gb_EDTE, iResult: string;
      procedure CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD: string);
      procedure CDDataSet_CDSet3_Open_Procedure(m_ID, m_CLS_CD, m_SDTE: string);
      procedure CDDataSet_CDSetnm_Open_Procedure(m_ID: string);
   public
      chk_Modify: Boolean;
      { Public declarations }
   end;

var
   GA5200S: TGA5200S;

implementation

uses
   GA5201T, GA1001T, GADMCOT, PCLASS2, mUtils    ;

{$R *.DFM}

procedure TGA5200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5200S := nil;
   Action  := caFree;
end;

procedure TGA5200S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA5200S.FormShow(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  with CDSet4 do
  begin
     Sql.Clear;
     Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
     Sql.Add('  WHERE GA_YN IS NOT NULL ');
     Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
     Open;
  
     cb_deptcd.ComboItems.Clear;
     First;
     while not Eof do
     begin
        with cb_deptcd.ComboItems.Add do
        begin
           Strings.Add(Fields[1].AsString);
           Strings.Add(Fields[0].AsString);
        end;
        Next;
     end;
  end;
  
  // 현 시스템의 일자를 가져온다.
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);




   if GADMCOS.CDSet099.Active = false then
     GADMCOS.CDSet099.Active := true;


   //클라이언트 데이터셋을 활성화한다.
   if GADMCOS.CDSet003r.Active  = False then
      GADMCOS.CDSet003r.Active := true;
   if GADMCOS.CDSet003.Active   = False then
      GADMCOS.CDSet003.Active  := true;
   if GADMCOS.CDSet007.Active   = False then
      GADMCOS.CDSet007.Active  := true;
   if GADMCOS.CDSet005.Active   = False then
      GADMCOS.CDSet005.Active  := true;
   if GADMCOS.CDSet_dept.Active = False then
      GADMCOS.CDSet_dept.Active:= true;

   CDSetnm.Active := True;

   cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1, s_UserDept)
end;

procedure TGA5200S.bbt_findClick(Sender: TObject);
var
   m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD: string;
begin
   try
      with CDSet1 do
         if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
               [mbYes, mbNo], 0) of
               mrYes:
                  begin
                     with CDSet1 do
                     begin
                        Post;
                     end;
                     ShowMessage('저장 되었습니다 !');
                     Exit;
                  end;
            end;

      if (rg_1.ItemIndex = 1) then
      begin
         if (Trim(cb_deptcd.Text) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) = '') then
         begin
            ShowMessage('소속부서를 선택하세요 !');
            Exit;
         end;
      end;

      m_DEPT_CD := '';
      m_SDTE    := '';
      m_EDTE    := '';
      m_ID      := '';
      m_CLS_CD  := '';
      pl_Wait2.Visible := True;
      Application.ProcessMessages;

      m_SDTE := DateToStr2(DTP1.Date);
      m_EDTE := DateToStr2(DTP2.Date);

      // 조회조건 소속부서
      if (rg_1.ItemIndex = 0) then
         m_DEPT_CD := ''
      else
         m_DEPT_CD := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
      //개인별조회
      if (Trim(ed_ID.Text) = '') then
         m_ID := ''
      else
         m_ID := Trim(ed_ID.Text);

      //근태구분전체일경우
      if not ((Trim(DBLCBox003.Text) = '%') or (Trim(DBLCBox003.Text) = '') or (Trim(DBLCBox003.Text) = '')) then
         m_CLS_CD := Trim(DBLCBox003.KeyValue)
      else
         m_CLS_CD := '';

      CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD);

      if (CDSet1.IsEmpty) then
      begin
         pl_Wait2.Visible := False;
         ShowMessage('자료가 없습니다.');
         Exit;
      end;

     

      DBGrid1.SelectedRows.CurrentRowSelected := True;
      DBGrid1.SetFocus;



   finally
      pl_Wait2.Visible := False;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5200S.bbt_deleteClick(Sender: TObject);
var
   sString: string;
begin
   if CDSet1.IsEmpty then
      Exit;

   if MessageDlg('삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   try
      Screen.Cursor := crHourGlass;

      CDDataSet_CDSet3_Open_Procedure(Trim(CDSet1.FieldByName('ID').AsString),
                                      Trim(CDSet1.FieldByName('CLS_CD').AsString),
                                      Trim(CDSet1.FieldByName('SDTE').AsString));
      if not CDSet3.IsEmpty then
      begin
         while not CDSet3.Eof do
            CDSet3.Delete;
      end;

      CDSet1.Delete;

      ShowMessage('삭제되었습니다 !');

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5200S.bbt_saveClick(Sender: TObject);
begin
   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      CDSet1.Post;
      ShowMessage('저장되었습니다 !');
   end;
end;

procedure TGA5200S.DBGrid1CellClick(Column: TColumn);
begin
 CDSet1.Edit; //2019.10.23
   if (UpperCase(Column.FieldName) = 'YN') then
      DBGrid1.ReadOnly := False
   else
      DBGrid1.ReadOnly := True;
end;

procedure TGA5200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: bbt_saveClick(Sender);
            mrCancel: CanClose := False;
         end;

   if GADMCOS.CDSet003r.Active   = true then
      GADMCOS.CDSet003r.Active  := False;
   if GADMCOS.CDSet003.Active   = true then
      GADMCOS.CDSet003.Active  := False;
   if GADMCOS.CDSet007.Active   = true then
      GADMCOS.CDSet007.Active  := False;
   if GADMCOS.CDSet005.Active   = true then
      GADMCOS.CDSet005.Active  := False;
   if GADMCOS.CDSet_dept.Active = true then
      GADMCOS.CDSet_dept.Active:= False;
end;

procedure TGA5200S.bbt_inputClick(Sender: TObject);
begin
   if CDSet1.Active = False then
   begin
      ShowMessage('조회작업을 먼저 하십시오 !');
      Exit;
   end;

   try
      if CDSet1.State in [dsEdit, dsInsert] then
      begin
         case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes:
               begin
                  CDSet1.Post;
                  ShowMessage('저장 되었습니다 !');
                  Exit;
               end;
         end;
      end;

      if (rg_1.ItemIndex = 1) then
      begin
         if (Trim(cb_deptcd.Text) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) = '') then
         begin
            ShowMessage('소속부서를 선택하세요 !');
            Exit;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

   chk_Modify := False;
   GA5201S := TGA5201S.Create(Self);

   GA5201S.ShowModal;
   GA5201S.Free;

   if chk_Modify then
      bbt_findClick(Sender);
end;

procedure TGA5200S.DBLCBox003KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_DELETE then
   begin
      DBLCBox003.KeyValue := '';
   end;
end;

procedure TGA5200S.CDSet1CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('Ca_RecNo').AsInteger := DataSet.RecNo;
end;

procedure TGA5200S.BitBtn1Click(Sender: TObject);
 var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
    ACDS: TADOQuery;
begin
    oldExist := True;
    ACDS := GA5200S.CDSet1;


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

                           else if ((jj = 14) or  (jj = 15))  then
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

procedure TGA5200S.DBGrid1DblClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
      exit;

   exit;

   try
      Screen.Cursor := crHourGlass;

      if CDSet1.State in [dsEdit, dsInsert] then
      begin
         case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo], 0) of
            mrYes:
               begin
                  CDSet1.Post;
                  ShowMessage('저장 되었습니다 !');
                  Exit;
               end;
         end;
      end;

      if (rg_1.ItemIndex = 1) then
      begin
         if (Trim(cb_deptcd.Text) = '') or (Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]) = '') then
         begin
            ShowMessage('소속부서를 선택하세요 !');
            Exit;
         end;
      end;

      chk_Modify := False;
      GA5201S := TGA5201S.Create(Self);
      GA5201S.NewChk := False;

      GA5201S.CDDataSet_CDSetnm_Open_Procedure(Trim(CDSet1.FieldByName('ID').AsString));

      GA5201S.CDDataSet_CDSet1_Open_Procedure('',
                                              Trim(CDSet1.FieldByName('SDTE').AsString),
                                              Trim(CDSet1.FieldByName('EDTE').AsString),
                                              Trim(CDSet1.FieldByName('ID').AsString),
                                              Trim(CDSet1.FieldByName('YN').AsString));

      GA5201S.CDDataSet_CDSet3_Open_Procedure2(Trim(CDSet1.FieldByName('ID').AsString),
                                              Trim(CDSet1.FieldByName('CLS_CD').AsString),
                                              Trim(CDSet1.FieldByName('SDTE').AsString),
                                              Trim(CDSet1.FieldByName('EDTE').AsString));

      GA5201S.ShowModal;
      GA5201S.Free;

   finally
      Screen.Cursor := crDefault;
   end;

   if chk_Modify then
      bbt_findClick(Sender);
end;

procedure TGA5200S.DBLCBox003Click(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5200S.DTP1Change(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5200S.DTP2Change(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Active := False;
end;

procedure TGA5200S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   DataSet.FieldByName('EDIT_ID').AsString := s_UserID;
   ;
end;

procedure TGA5200S.BitBtn2Click(Sender: TObject);
var
   m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD: string;
   i: integer;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_DEPT_CD := '';
   m_SDTE    := '';
   m_EDTE    := '';
   m_ID      := '';
   m_CLS_CD  := '';

   m_SDTE := DateToStr2(DTP1.Date);
   m_EDTE := DateToStr2(DTP2.Date);

   // 조회조건 소속부서
   if (rg_1.ItemIndex = 0) then
      m_DEPT_CD := ''
   else
      m_DEPT_CD := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
   //개인별조회
   if (Trim(ed_ID.Text) = '') then
      m_ID := ''
   else
      m_ID := Trim(ed_ID.Text);

   //근태구분전체일경우
   if not ((Trim(DBLCBox003.Text) = '%') or (Trim(DBLCBox003.Text) = '') or (Trim(DBLCBox003.Text) = '')) then
      m_CLS_CD := Trim(DBLCBox003.KeyValue)
   else
      m_CLS_CD := '';

   try
      if CDSet1.Active = False then
         Exit;

      Screen.Cursor := crHourGlass;

      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            with ADOQuery1 do
            begin
               Sql.Clear;
               Sql.Add(' SELECT ID FROM GBSALBCT ');
               Sql.Add(' WHERE ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ');

               if RG2.ItemIndex = 1 then
                  Sql.Add(' AND JOBTYPE_CD IN (''16'', ''17'', ''20'', ''21'', ''22'',''23'') ' )
               else if RG2.ItemIndex = 2 then
                  Sql.Add(' AND JOBTYPE_CD IN (''31'',''37'',''35'') ')
               else if RG2.ItemIndex = 3 then
                  Sql.Add(' AND JOBTYPE_CD IN (''32'',''33'',''34'',''36'',''39'',''43'') ');

              Open;
               if Trim(Fields[0].AsString) <> '' then
               begin
                  Sql.Clear;
                  Sql.Add(' UPDATE GAWRKSAT SET ');
                  Sql.Add('  YN = ''Y''   ,  ');
                  Sql.Add('  EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112), ');
                  Sql.Add('  EDIT_ID  = ' + QuotedStr(s_UserID) + ' ');
                  Sql.Add(' WHERE 1 = 1 ');
                  Sql.Add(' AND SDTE = ' + QuotedStr(CDSet1.FieldByName('SDTE').AsString) + ' ');
                  Sql.Add(' AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ');
                  Sql.Add(' AND CLS_CD = ' + QuotedStr(CDSet1.FieldByName('CLS_CD').AsString) + ' ');
                  ExecSql;
               end;
            end;
            Next;
         end;
      end;
      bbt_findClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;
end;

//#+------------------------------------------------------------------------------+
//#|	RPC Name	: gaa_sel_GAWRKSAT5200					|
//#|	Description	: 근태현황을 조회한다.					|
//#|	Relational Table: GAWRKSAT, GAINSAMT					|
//#+------------------------------------------------------------------------------+

procedure TGA5200S.CDDataSet_CDSet1_Open_Procedure(m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD: string);
var
   sString: string;
begin
   try
      Screen.Cursor := crSqlWait;

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         sString := ' SELECT A.*, '
            + '        B.NM	NM, '
            + '        ISNULL(C.CNT,0)	CNT '
            + ' FROM GAWRKSAT A, GAINSAMT B,GBSALBCT D, '
            + ' (SELECT ID,CLS_CD,SDTE, COUNT(ID) CNT FROM GAWRKSDT GROUP BY ID,CLS_CD,SDTE ) C '
            + ' WHERE A.ID = B.ID '
            + ' AND A.ID  *= C.ID '
            + ' AND A.ID   = D.ID '
            + ' AND A.CLS_CD *= C.CLS_CD '
            + ' AND A.SDTE   *= C.SDTE ';

         if Trim(m_DEPT_CD) <> '' then
            sString := sString + ' AND A.DEPT_CD = ''' + m_DEPT_CD + ''' ';
         if (Trim(m_SDTE) <> '') and (Trim(m_EDTE) <> '') then
            sString := sString + ' AND A.SDTE BETWEEN ''' + m_SDTE + ''' AND ''' + m_EDTE + ''' ';
         if Trim(m_ID) <> '' then
            sString := sString + ' AND A.ID = ''' + m_ID + ''' ';
         if Trim(m_CLS_CD) <> '' then
            sString := sString + ' AND A.CLS_CD = ''' + m_CLS_CD + ''' ';

         //결재구분별조회
         if RG1.ItemIndex = 1 then
            sString := sString + ' AND (ISNULL(RTRIM(YN),''N'') = ''N'' OR YN IS NULL)'
         else if RG1.ItemIndex = 2 then
            sString := sString + ' AND ISNULL(RTRIM(YN),''N'') = ''Y'' ';

         if RG2.ItemIndex = 1 then
            sString := sString + ' AND A.JOBTYPE_CD IN (''16'', ''17'') '
         else if RG2.ItemIndex = 2 then
            sString := sString + ' AND A.JOBTYPE_CD IN (''31'',''35'',''37'',''41'') '
         else if RG2.ItemIndex = 3 then
            sString := sString + ' AND A.JOBTYPE_CD IN ( ''32'',''34'',''39'') ';

         sString := sString + ' ORDER BY A.DEPT_CD,A.SDTE,A.ID';

         Sql.Text := sString;
         Memo1.Text := Sql.Text;
         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAWRKSDT5100					|
//	Description	: 근태사항일별테이블을 조회한다.			|
//	Relational Table: GAWRKSDT						|
//------------------------------------------------------------------------------+

procedure TGA5200S.CDDataSet_CDSet3_Open_Procedure(m_ID, m_CLS_CD, m_SDTE: string);
var
   sString: string;
begin
   try
      Screen.Cursor := crSqlWait;

      with CDSet3 do
      begin
         Sql.Clear;
         sString := ' SELECT  A.*, '
                  + '     B.CODNAME	CODNAME      '
                  + '  FROM GAWRKSDT A, CCCODEST B '
                  + '  WHERE A.ID = ''' + m_ID + ''' '
                  + '  AND B.CODEGUBN = ''003'' ';
         if Trim(m_CLS_CD) <> '' then
            sString := sString + ' AND  A.CLS_CD = ''' + m_CLS_CD + ''' ';

         sString := sString + ' AND A.CLS_CD *= B.CCD ';

         if Trim(m_SDTE) <> '' then
            sString := sString + ' AND A.SDTE = ''' + m_SDTE + ''' ';

         SQL.Text := sString;
         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5200S.CDDataSet_CDSetnm_Open_Procedure(m_ID: string);
begin
   try
      Screen.Cursor := crSqlWait;

      with CDSetnm do
      begin
         Sql.Clear;
         Sql.Add('  SELECT  * FROM GAINSAMT ');
         Sql.Add('  WHERE  1   =   1  ');
         if Trim(m_ID) <> '' then
            Sql.Add('   AND  (ID = ' + '''' + m_ID + ''' )');
         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5200S.CDSet1BeforePost(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crHourGlass;

      GADMCOS.CDSet_Sysdate.Active := True;
      CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
      CDSet1.FieldByName('EDIT_ID').Value  := s_UserId;

      GADMCOS.CDSet_Sysdate.Active := False;
      if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GAWRKSAT')
      else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GAWRKSAT');

      if iResult <> 'OK' then
         CDSet1.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5200S.CDSet3BeforeDelete(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crHourGlass;

      iResult := FAllTableFieldDeleteQuery_I(CDSet3, 'GAWRKSDT');
      if iResult <> 'OK' then
         CDSet3.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5200S.CDSet1BeforeDelete(DataSet: TDataSet);
begin
   try
      Screen.Cursor := crHourGlass;

      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GAWRKSAT');
      if iResult <> 'OK' then
         CDSet1.Cancel;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA5200S.ed_IDKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
var
   sString: string;
begin
   if (Key = VK_Return) then
   begin
      if (Length(Trim(ed_ID.Text)) = 0) then
      begin
         ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
         ed_ID.SetFocus;
         exit;
      end;

      try
         Screen.Cursor := crHourGlass;

         GA1001S := TGA1001S.Create(Self);
         GA1001S.CDSetnm.Close;
         GA1001S.CDSetnm.SQL.Clear;

         sString := ' SELECT '
                 + '    ID,	        ' //*Y*/	/*개인번호*/
                 + '    NM,		      ' //*성명*/
                 + '    SSN,		    ' //*주민등록번호*/
                 + '    JOBTYPE_CD,	' //*현재직종코드*/
                 + '    POSRK_CD,	  ' //*현재직급코드*/
                 + '    DEPT_CD,    '
                 + '    RET_DTE     '
                 + 'FROM GAINSAMT   '
                 + 'WHERE NM LIKE ''' + Trim(ed_ID.Text) + '%''';

         GA1001S.CDSetnm.SQL.Text := sString;
         GA1001S.CDSetnm.Open;

         if GA1001S.CDSetnm.IsEmpty then
         begin
            ShowMessage('동일명이 없습니다 !');
            GA1001S.Free;
            Exit;
         end;

         //동명이인이 없을경우 조회한다
         if (GA1001S.CDSetnm.RecordCount = 1) then
         begin
            ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            GA1001S.Free;
            Exit;
         end;
         //동명이인이 있을 경우 화면을 띄운다
         if GA1001S.ShowModal = mrOk then
         begin
            ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
            GA1001S.Free;
         end;

         bbt_findClick(Sender);

      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGA5200S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if (Sender as TDBGrid).DataSource.DataSet.FieldByName('YN').AsString = 'Y' then
   begin
      case DataCol of
         0, 1, 2, 3, 4:
            begin
               with (Sender as TDBGrid).Canvas do
               begin
                  Brush.Color := $0080FF00;
                  FillRect(Rect);
                  TextOut(Rect.Left, Rect.Top, Column.Field.Text);
               end;
            end;
      end;
   end;
end;

procedure TGA5200S.BitBtn3Click(Sender: TObject);
var
   m_DEPT_CD, m_SDTE, m_EDTE, m_ID, m_CLS_CD: string;
   i : Integer;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_DEPT_CD := '';
   m_SDTE := '';
   m_EDTE := '';
   m_ID := '';
   m_CLS_CD := '';

   m_SDTE := DateToStr2(DTP1.Date);
   m_EDTE := DateToStr2(DTP2.Date);

   // 조회조건 소속부서
   if (rg_1.ItemIndex = 0) then
      m_DEPT_CD := ''
   else
      m_DEPT_CD := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
   //개인별조회
   if (Trim(ed_ID.Text) = '') then
      m_ID := ''
   else
      m_ID := Trim(ed_ID.Text);

   //근태구분전체일경우
   if not ((Trim(DBLCBox003.Text) = '%') or (Trim(DBLCBox003.Text) = '') or (Trim(DBLCBox003.Text) = '')) then
      m_CLS_CD := Trim(DBLCBox003.KeyValue)
   else
      m_CLS_CD := '';

   try
      Screen.Cursor := crHourGlass;
      if CDSet1.Active = False then
         Exit;

      Screen.Cursor := crHourGlass;

      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            with ADOQuery1 do
            begin
               Sql.Clear;
               Sql.Add(' SELECT ID FROM GBSALBCT ');
               Sql.Add(' WHERE ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ');

               if RG2.ItemIndex = 1 then
                  Sql.Add(' AND JOBTYPE_CD IN (''16'', ''17'', ''20'', ''21'', ''22'',''23'') ' )
               else if RG2.ItemIndex = 2 then
                  Sql.Add(' AND JOBTYPE_CD IN (''31'',''37'',''35'') ')
               else if RG2.ItemIndex = 3 then
                  Sql.Add(' AND JOBTYPE_CD IN (''32'',''33'',''34'',''36'',''39'',''43'') ');


                Open;
               if Trim(Fields[0].AsString) <> '' then
               begin
                  Sql.Clear;
                  Sql.Add(' UPDATE GAWRKSAT SET ');
                  Sql.Add('  YN = ''N'', ');
                  Sql.Add('  EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112), ');
                  Sql.Add('  EDIT_ID  = ' + QuotedStr(s_UserID) + ' ');
                  Sql.Add(' WHERE 1 = 1 ');
                  Sql.Add(' AND SDTE = ' + QuotedStr(CDSet1.FieldByName('SDTE').AsString) + ' ');
                  Sql.Add(' AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' ');
                  Sql.Add(' AND CLS_CD = ' + QuotedStr(CDSet1.FieldByName('CLS_CD').AsString) + ' ');
                  ExecSql;
               end;
            end;
            Next;
         end;
      end;
      bbt_findClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA5200S.BitBtn4Click(Sender: TObject);
begin
        with CDSet1 do
         if (State in [dsEdit, dsInsert]) then
            case MessageDlg('변경된 내용이 있습니다. 저장하시겠습니까?', mtConfirmation,
               [mbYes, mbNo], 0) of
               mrYes:
                  begin
                     with CDSet1 do
                     begin
                        Post;
                     end;
                     ShowMessage('저장 되었습니다 !');
                     Exit;
                  end;
            end;
end;

end.

