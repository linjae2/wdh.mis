// 프로그램명 : 일괄발령(GA3000S)
unit GA3000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, DBGridEH,
  Db, DBClient, DBCtrls, Variants, ADODB;

type
  TGA3000S = class(TForm)
    DBGrid1: TDBGrid;
    DSnm: TDataSource;
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    DTP1: TDateTimePicker;
    Label6: TLabel;                         
    DBLCBox010: TDBLookupComboBox;
    Label3: TLabel;
    ed_CTNT: TEdit;
    Label4: TLabel;
    Panel1: TPanel;
    CDSetnm: TADOQuery;
    CDSet1: TADOQuery;
    CDSet1Lu_CLS_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DUTY_CD: TStringField;
    CDSet1Lu_BLN_CD: TStringField;
    CDSet1Lu_WKAT_CD: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    GET_SEQ: TADOQuery;
    GET_SEQSEQ: TIntegerField;
    GroupBox2: TGroupBox;
    ed_NAME: TEdit;
    ed_ID: TEdit;
    bbt_input: TBitBtn;
    bbt_apoint: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_print: TBitBtn;
    btn_EXCEL: TBitBtn;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet1ID: TStringField;
    CDSet1SEQ: TIntegerField;
    CDSet1DTE: TStringField;
    CDSet1CLS_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DUTY_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1BLN_CD: TStringField;
    CDSet1WKAT_CD: TStringField;
    CDSet1CTNT: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    bbt_find: TBitBtn;
    cbx_YN: TCheckBox;
    DTP_to: TDateTimePicker;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label14: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    DBLCBox0507: TDBLookupComboBox;
    DBLCBox005: TDBLookupComboBox;
    dblcbx_DEPT_CD: TDBLookupComboBox;
    cbb_008: TComboBox;
    dblcbx_COST_UNT_CD: TDBLookupComboBox;
    DBLCBox008: TDBLookupComboBox;
    dblcbx_JOB_CD: TDBLookupComboBox;
    Edit1: TEdit;
    Memo1: TMemo;
    bbt_close: TBitBtn;
    Label13: TLabel;
    Label2: TLabel;
    CDSet1NM: TStringField;
    Label5: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_apointClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure bbt_inputClick(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure btn_EXCELClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure ed_NAMEChange(Sender: TObject);
    procedure bbt_FindClick(Sender: TObject);
    procedure DBLCBox0507Exit(Sender: TObject);
    procedure dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure DBLCBox005Exit(Sender: TObject);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;   Shift: TShiftState);
    procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dblcbx_JOB_CDKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox008Enter(Sender: TObject);
    procedure DBLCBox008KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure cbx_YNClick(Sender: TObject);
  private
    { Private declarations }
    Remove_Field : TField; {콤보박스의 내용을 지우기 위한 필드}
    function Input_Check : Boolean;
  public
    { Public declarations }
    st_DeptCd : TStringList;
    st_008Cd  : TStringList;
  end;

var
  GA3000S: TGA3000S;

implementation

uses
    GA1000T, GA3010T, GA8540B, GA1001T,
    GADMCOT, PCLASS2, mUtils ;

{$R *.DFM}

procedure TGA3000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3000S := nil;
   Action  := caFree;
end;

procedure TGA3000S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3000S.FormShow(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;
    st_DeptCd     := TStringList.Create;
    st_008Cd      := TStringList.Create;

    with GADMCOS do
    begin
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
      DTP1.Date   :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      DTP_to.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      CDSet_Sysdate.Active := False;
    end;

    with GADMCOS do
    begin
      // 직종
      CDSet005.Active := False;
      CDSet005.Active := True;
      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;
      // 직책
      CDSet008.Active := False;
      CDSet008.Active := True;
      // 직무
      CDSet009.Active := False;
      CDSet009.Active := True;
      // 발령
      CDSet010.Active := False;
      CDSet010.Active := True;
      // 부서
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;
      // 직종
      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;
    end;

    //소속부서콤보, 근무지콤보에 ADD 아이템한다.
    GADMCOS.CDSet_dept.Active := True;
    GADMCOS.CDSet_dept.First;
    With GADMCOS.CDSet_dept do
    begin
      While Not Eof do
      begin
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    //직책콤보에 ADD 아이템한다.
    GADMCOS.CDSet008.Active := True;
    GADMCOS.CDSet008.First;

    With GADMCOS.CDSet008 do
    begin
       While Not Eof do
       begin
          if (GADMCOS.CDSet008.FieldByName('YN').AsString = 'Y') then
          begin
            cbb_008.Items.Add(FieldByName('CODNAME').AsString);
            st_008Cd.Add(FieldByName('CCD').AsString);
          end;
          Next;
       end;
    end;



    //체크상태에 따라 종료일자  Enable
    if cbx_YN.State = cbchecked then
       DTP_to.Enabled := True
    else
       DTP_to.Enabled := False ;

    //---------------------------------------------------------------------------
    // Description	: 발령사항테이블을 조회한다.
    // Relational Table: GAAPOINT
    //---------------------------------------------------------------------------
    CDSet1.SQL.Clear;
    CDSet1.SQL.Add(' SELECT A.*, B.NM    ');
    CDSet1.SQL.Add('   FROM GAAPOINT A,  ');
    CDSet1.SQL.Add('        GAINSAMT B   ');
    CDSet1.SQL.Add('  WHERE A.ID = B.ID  ');
    CDSet1.SQL.Add('    AND A.ID = ''1'' ');

    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3000S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
  wQuery : TADOQuery;
  wRc    : Integer;
begin
   //발령자를 삭제한다
   if (CDSet1.RecordCount > 0 ) then
   BEGIN
      Try
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GADMCOS.ADOConn;
      wRc := begin_work(wQuery);
      sString :=  CDSet1.FieldByName('ID').AsString;
      CDSet1.Delete;
      with wQuery do
      begin
          wQuery.SQL.Clear;
          wQuery.SQL.Text := ' EXEC PRC_GAAPOINT '
                            +' ''' + sString + ''' ';
          wQuery.ExecSQL;
          wRc := commit_work(wQuery);
      end;
      Finally
        wQuery.Close;
        wQuery.Free;
      end;
   END;

   DBGrid1.SetFocus;
end;
                        
procedure TGA3000S.bbt_apointClick(Sender: TObject);
var
  wQuery : TADOQuery;
  wRc,nCount    : Integer;
  wMgtNo : String;
  sDate  : String;
begin
  if Not Input_Check then
    exit;

  if CDSet1.IsEmpty then
  begin
    ShowMessage('대상자를 입력한 후 사용하십시오.');
    ed_NAME.SetFocus;
    exit;
  end;

  case MessageDlg('현재 내역으로 일괄발령 처리하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
     mrNo :
       Exit;
  end;

  if CDSet1.State in [dsEdit, dsInsert] then CDSet1.Post;

  try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
      Try
        pl_Wait2.Visible := True;
        Label17.Caption  := '발령사항을 저장중입니다.';

        wQuery := TADOQuery.Create(Application);
        wQuery.Connection := GADMCOS.ADOConn;
        wRc := begin_work(wQuery);

        DisableControls;

        First;
        while Not EOF do
        begin
          GET_SEQ.SQL.Clear;
          GET_SEQ.SQL.Add(' SELECT ISNULL(MAX(SEQ),0) SEQ FROM GAAPOINT ');
          GET_SEQ.SQL.Add(' WHERE ID  = ' + '''' + Trim(FieldByName('ID').AsString) + ''' ');
          GET_SEQ.Sql.Add('   AND DTE = ' + '''' + Trim(DateToStr2(DTP1.Date)) + ''' ');
          GET_SEQ.Open;
          if GET_SEQ.Fields[0].AsInteger = 0 then
             nCount := 1
          else
             nCount := Fields[0].AsInteger + 1;

          With wQuery do
          begin
             SQL.Clear;
             SQL.Add(' INSERT INTO GAAPOINT ');
             SQL.Add('   (  ID, SEQ,DTE,EDTE,CLS_CD,JOBTYPE_CD,POSRK_CD,PYSTEP,BLN_CD, CTNT,JOB_CD,WKAT_CD,EDIT_DTE,EDIT_ID  )  ');
             SQL.Add('  VALUES          ');
             SQL.Add('   (  RTRIM('''+ Trim(CDSet1.FieldByName('ID').AsString) + ''') ');
             SQL.Add('    , ' + IntToStr(nCount) +  '');
             SQL.Add('    , RTRIM('''+ DateToStr2(DTP1.Date) + ''') ' );
             if cbx_YN.Checked then
               SQL.Add('    , RTRIM('''+ DateToStr2(DTP_to.Date) + ''') ' )
             else
               SQL.Add('    , NULL ' );
             if Trim(DBLCBox010.Text) <>  '' then
               SQL.Add('    , RTRIM('''+ DBLCBox010.KeyValue   + ''') ' )
             else
               SQL.Add('    , NULL ' );
             if Trim(DBLCBox005.Text) <> '' then
               SQL.Add('    , RTRIM('''+ DBLCBox005.KeyValue   + ' '') ' )
             else
               SQL.Add('    , RTRIM('''+ Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString) + ''') ' );
             if Trim(DBLCBox0507.Text) <> '' then
               SQL.Add('    , RTRIM('''+ DBLCBox0507.KeyValue   + ''') ' )
             else
               SQL.Add('    , RTRIM('''+ Trim(CDSet1.FieldByName('POSRK_CD').AsString) + ''') ' );
             if Trim(Edit1.Text) <> '' then
                SQL.Add('    , RTRIM('''+ Trim(Edit1.Text) + ''') ' )
             else
                SQL.Add('    , NULL ' );
             if Trim(dblcbx_DEPT_CD.Text) <> '' then
                SQL.Add('    , RTRIM('''+ dblcbx_DEPT_CD.KeyValue   + ''') ' )
             else
                SQL.Add('    , NULL ' );
             SQL.Add('    , RTRIM('''+ ed_CTNT.Text   + ''') ' );
             if Trim(DBLCBox008.Text) <> '' then
               SQL.Add('    , RTRIM('''+ DBLCBox008.KeyValue + ''') ' )
             else
               SQL.Add('    , RTRIM('''+ Trim(CDSet1.FieldByName('JOB_CD').AsString) + ' '') ' );

             if Trim(dblcbx_COST_UNT_CD.Text) <> '' then
               SQL.Add('    , RTRIM('''+ dblcbx_COST_UNT_CD.KeyValue + ''') ' )
             else
               SQL.Add('    , NULL ' );

             SQL.Add('    , CONVERT(VARCHAR(8), GETDATE(), 112) ');
             SQL.Add('    , RTRIM('''+ s_UserID + ''')) ');
             memo1.Text := Sql.Text;
             ExecSQL;

             SQL.Clear;
             SQL.Text := ' EXEC PRC_GAAPOINT '
                        +' ''' + CDSet1.FieldByName('ID').AsString + ''' ';
             ExecSQL;

             CDSet1.Next;
          end;
        end;

      except
        on E: Exception do begin
           wRc := rollback_work(wQuery );
           Screen.Cursor := crDefault;
           pl_Wait2.Visible := False;
           ShowMessage('저장 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
      end;
    end;

    wRc := commit_work(wQuery);
    wQuery.Destroy ;
    ShowMessage('일괄발령 처리하였습니다.');

  finally
    CDSet1.EnableControls ;
    CDSet1.First;
    pl_Wait2.Visible := False;
    Screen.Cursor    := crDefault;
  end;
end;

procedure TGA3000S.bbt_printClick(Sender: TObject);
begin
   Try
     if CDSet1.IsEmpty then
     begin
       MessageDlg('출력할 내용이 없습니다. !', mtInformation, [mbOk], 0);
       Exit;
     end;

     Screen.Cursor := crHourGlass ;

     GA8540R := TGA8540R.create(Application);
     Screen.Cursor := crDefault;
     GA8540R.QuickRep1.preview;
     GA8540R.Close;

   finally
     Screen.Cursor := crDefault ;
   end;
end;

procedure TGA3000S.DS1DataChange(Sender: TObject; Field: TField);
begin
   //버튼상태를  레코드상태에　따라 Enabled
   if ( CDSet1.IsEmpty )then
   begin
      bbt_delete.Enabled := False;
      bbt_print.Enabled  := False;
      bbt_apoint.Enabled := False;
   end
   else
   begin
      bbt_delete.Enabled := True;
      bbt_print.Enabled  := True;
      bbt_apoint.Enabled := True;
   end;
end;

procedure TGA3000S.bbt_inputClick(Sender: TObject);
begin
  if Not Input_Check then  exit;

  if Trim(ed_NAME.Text) = '' then
  begin
    ShowMessage('대상자를 입력한 후 Enter키를 누르십시오.!.');
    ed_NAME.SetFocus;
    exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    CDSetnm.SQL.Clear;
    CDSetnm.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''' + ed_ID.Text + ''' ';
    CDSetnm.Open;

    if ( CDSetnm.IsEmpty ) then
    begin
      ShowMessage('직원이 없습니다. 다시 조회후 사용하십시오.');
      Screen.Cursor := crDefault ;//모래시계끝
      Exit;
    end;

    if CDSet1.Locate('ID', ed_ID.Text, []) then
    begin
      ShowMessage('이미 추가된 발령사항이 있습니다.');
      ed_NAME.SetFocus;
      exit;
    end;

    CDSet1.Append;
    CDSet1.FieldByName('ID').AsString         := CDSetnm.FieldByName('ID').AsString;
    CDSet1.FieldByName('NM').AsString         := CDSetnm.FieldByName('NM').AsString;
    if Trim(dblcbx_DEPT_CD.Text) <> '' then
      CDSet1.FieldByName('BLN_CD').AsString   := dblcbx_DEPT_CD.KeyValue;
    if Trim(DBLCBox005.Text) <> '' then
      CDSet1.FieldByName('JOBTYPE_CD').AsString := DBLCBox005.KeyValue
    else
      CDSet1.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
    if Trim(DBLCBox0507.Text) <> '' then
      CDSet1.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
    if Trim(DBLCBox008.Text) <> '' then
      CDSet1.FieldByName('JOB_CD').AsString   := DBLCBox008.KeyValue
    else
      CDSet1.FieldByName('JOB_CD').AsString   := CDSetnm.FieldByName('JOB_CD').AsString;
    if Trim(Edit1.Text) <> '' then
      CDSet1.FieldByName('PYSTEP').AsString   := Edit1.Text
    else
      CDSet1.FieldByName('PYSTEP').AsString   := CDSetnm.FieldByName('PYSTEP').AsString;

    CDSet1.FieldByName('DTE').AsString        := DateToStr2(DTP1.Date);
    if Trim(DBLCBox010.Text) <> '' then
      CDSet1.FieldByName('CLS_CD').AsString   := Trim(DBLCBox010.KeyValue) ;  //발령구분
    if Trim(ed_CTNT.Text) <> '' then
      CDSet1.FieldByName('CTNT').AsString     := Trim(ed_CTNT.Text) ;         //발령내역

    CDSet1.Post;

    ed_NAME.Clear;
    ed_ID.Clear;
    ed_NAME.SetFocus;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3000S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
  if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
  begin
    if Not Input_Check then exit;

    Try
      Screen.Cursor := crHourGlass;

      GA1001S := TGA1001S.Create(Self);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;

      sString := ' SELECT '
                +'    ID,	        '    //*Y*/	/*개인번호*/
                +'    NM,		      '    //*성명*/
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +'FROM GAINSAMT   '
                +'WHERE (NM LIKE ''' + Trim(ed_NAME.Text)+'%'''
                +'   OR  ID LIKE ''' + Trim(ed_NAME.Text)+'%'')'
                +'  AND RTRIM(LTRIM(RET_DTE)) IS NULL ';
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
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
        Exit;
      end;
      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
      end;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

function TGA3000S.Input_Check : Boolean;
begin
   if (Trim(dblcbx_DEPT_CD.Text) = '') then
   begin
     ShowMessage('발령소속을 입력하십시오.');
     Result := False;
     Exit;
   end;

   if (Trim(DBLCBox010.Text) = '') then
   begin
     ShowMessage('발령구분을 입력하십시오.');
     Result := False;
     Exit;
   end;

   if (Trim(ed_CTNT.Text) = '') then
   begin
     ShowMessage('발령내역을 입력하십시오.');
     Result := False;
     Exit;
   end;

   Result := True;
end;


procedure TGA3000S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;

  CDSToExcel(CDSet1);

end; 

procedure TGA3000S.DBGrid1DblClick(Sender: TObject);
begin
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
end;

procedure TGA3000S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
    ed_ID.Text;
end;

procedure TGA3000S.bbt_FindClick(Sender: TObject);
var
  sString : String;
  i       : Integer;
begin
  if Not Input_Check then
    exit;
  
  Try
    Screen.Cursor := crHourGlass;

    CDSetnm.SQL.Clear;
    sString := ' SELECT ID, NM, JOBTYPE_CD, JOB_CD, PYSTEP FROM GAINSAMT '
              +' WHERE JOBTYPE_CD = ''16'' ';

    if DBLCBox0507.KeyValue  = 25 then   // 인턴일때
      sString := sString + ' AND POSRK_CD = ''25'' '
    else if DBLCBox0507.KeyValue = 24 then
      sString := sString + ' AND POSRK_CD = ''25'' '
    else if DBLCBox0507.KeyValue = 23 then
      sString := sString + ' AND POSRK_CD = ''24'' '
    else if DBLCBox0507.KeyValue = 22 then
      sString := sString + ' AND POSRK_CD = ''23'' ';

    sString := sString + ' ORDER BY ID';
    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;
    
    if Not CDSetnm.IsEmpty then
    begin
      while Not CDSetnm.Eof do
      begin
        CDSet1.Append;
        CDSet1.FieldByName('ID').AsString         := CDSetnm.FieldByName('ID').Value;
        CDSet1.FieldByName('NM').AsString         := CDSetnm.FieldByName('NM').Value;

        if Trim(dblcbx_DEPT_CD.Text) <> '' then
          CDSet1.FieldByName('BLN_CD').AsString   := Trim(dblcbx_DEPT_CD.KeyValue); 	//발령소속
        if Trim(CDSetnm.FieldByName('JOBTYPE_CD').AsString) <> '' then
          CDSet1.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').Value;
        if Trim(DBLCBox0507.Text) <> '' then
          CDSet1.FieldByName('POSRK_CD').AsString := Trim(DBLCBox0507.KeyValue);   //발령직급
        if Trim(CDSetnm.FieldByName('JOB_CD').AsString) <> '' then
          CDSet1.FieldByName('JOB_CD').AsString   := CDSetnm.FieldByName('JOB_CD').Value;
        if Trim(CDSetnm.FieldByName('PYSTEP').AsString) <> '' then
          CDSet1.FieldByName('PYSTEP').AsString   := CDSetnm.FieldByName('PYSTEP').Value;

        CDSet1.FieldByName('DTE').AsString        := DateToStr2(DTP1.Date);

        if Trim(DBLCBox010.Text) <> '' then
          CDSet1.FieldByName('CLS_CD').AsString   := Trim(DBLCBox010.KeyValue) ;  //발령구분
        if Trim(ed_CTNT.Text) <> '' then
          CDSet1.FieldByName('CTNT').AsString     := Trim(ed_CTNT.Text) ;         //발령내역

        CDSet1.Post;
        CDSetnm.Next;
      end;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA3000S.DBLCBox0507Exit(Sender: TObject);
begin
  if Trim(DBLCBox0507.Text) <> '' then
  begin
    if DBLCBox0507.KeyValue = '25' then  // 직급이 인턴일때
    begin
      DBLCBox0507.KeyValue := 'RTO';
      bbt_find.Visible := True;
    end
    else if DBLCBox0507.KeyValue = '24' then  // 레지던트 1년일때
    begin
      bbt_find.Visible := True;
    end
    else if DBLCBox0507.KeyValue = '23' then  // 레지던트 2년일때
    begin
      bbt_find.Visible := True;
    end
    else if DBLCBox0507.KeyValue = '22' then  // 레지던트 1년일때
    begin
      bbt_find.Visible := True;
    end
    else
      bbt_find.Visible := False;

    CDSet1.SQL.Clear;
    CDSet1.SQL.Add(' SELECT A.*, B.NM    ');
    CDSet1.SQL.Add('   FROM GAAPOINT A,  ');
    CDSet1.SQL.Add('        GAINSAMT B   ');
    CDSet1.SQL.Add('  WHERE A.ID = B.ID  ');
    CDSet1.SQL.Add('    AND A.ID = ''1'' ');

    CDSet1.Open;
  end;

end;

procedure TGA3000S.dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
  begin
     Remove_Field.Value := '';
  end;

end;

procedure TGA3000S.DBLCBox005Exit(Sender: TObject);
var
   sKeyValue : String;
begin
   if (DBLCBox005.Text <> '') then
   begin
     GADMCOS.CDSet0507.Active := False;
     sKeyValue := DBLCBox005.KeyValue;
     GADMCOS.CDSet0507.Filter   := 'JOBTYPE_CD = ''' + sKeyValue + '''';   // 직급
     GADMCOS.CDSet0507.Filtered := True;
     GADMCOS.CDSet0507.Active   := True;
   end;
end;

procedure TGA3000S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox005.KeyValue := '';
end;

procedure TGA3000S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox0507.KeyValue := '';
end;

procedure TGA3000S.dblcbx_JOB_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     dblcbx_JOB_CD.KeyValue := '';
end;

procedure TGA3000S.DBLCBox008Enter(Sender: TObject);
begin
  if (Trim(DBLCBox008.Text) <> '') then
    cbb_008.ItemIndex := st_008Cd.IndexOf(DBLCBox008.KeyValue)
  else
    cbb_008.ItemIndex := -1;

  cbb_008.Visible    := True;
  DBLCBox008.Visible := False;
  cbb_008.SetFocus;
end;

procedure TGA3000S.DBLCBox008KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox008.KeyValue := '';
end;

procedure TGA3000S.cbx_YNClick(Sender: TObject);
begin
  if cbx_YN.Checked = True then
    DTP_to.Enabled  := True
  else
    DTP_to.Enabled  := False;
end;

end.
