//------------------------------------------------------------------------------
// 프로그램명 : 일괄발령(GA3000S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA3001T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     StdCtrls, Mask, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, DBGridEH,
     Db, DBClient, DBCtrls, Variants, ADODB;

type
     TGA3001S = class(TForm)
          DBGrid1: TDBGrid;
          DSnm: TDataSource;
          DS1: TDataSource;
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
          Label5: TLabel;
          GroupBox2: TGroupBox;
          Label7: TLabel;
          ed_NAME: TEdit;
          ed_ID: TEdit;
          bbt_input: TBitBtn;
          bbt_apoint: TBitBtn;
          bbt_delete: TBitBtn;
          bbt_print: TBitBtn;
          btn_EXCEL: TBitBtn;
          bbt_close: TBitBtn;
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
          Memo1: TMemo;
          CDSet1L_NAME: TStringField;
          DTP1: TDateTimePicker;
          StatusBar1: TStatusBar;
          Label1: TLabel;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_closeClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure bbt_deleteClick(Sender: TObject);
          procedure bbt_apointClick(Sender: TObject);
          procedure bbt_printClick(Sender: TObject);
          procedure DS1DataChange(Sender: TObject; Field: TField);
          procedure bbt_inputClick(Sender: TObject);
          procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
          procedure btn_EXCELClick(Sender: TObject);
          procedure DBGrid1DblClick(Sender: TObject);
          procedure ed_NAMEChange(Sender: TObject);
          procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
     private
          { Private declarations }
          Remove_Field: TField; {콤보박스의 내용을 지우기 위한 필드}
          function Input_Check: Boolean;
          procedure InSamt_Retrun_Procedure(ID: string);
     public
          { Public declarations }
          st_DeptCd: TStringList;
          st_008Cd: TStringList;
     end;

var
     GA3001S: TGA3001S;

implementation

uses
     GA1000T, GA3010T, GA8540B, GA1001T,
     GADMCOT, PCLASS2, mUtils  ;

{$R *.DFM}

procedure TGA3001S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GA3001S := nil;
     Action  := caFree;
end;

procedure TGA3001S.bbt_closeClick(Sender: TObject);
begin
     Close;
end;

procedure TGA3001S.FormShow(Sender: TObject);
var
     sString: string;
begin
     try
          Screen.Cursor := crHourGlass;
          st_DeptCd     := TStringList.Create;
          st_008Cd      := TStringList.Create;

          with GADMCOS do
          begin
               CDSet_Sysdate.Active := False;
               CDSet_Sysdate.Active := True;
               DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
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
          with GADMCOS.CDSet_dept do
          begin
               while not Eof do
               begin
                    st_DeptCd.Add(FieldByName('CCD').AsString);
                    Next;
               end;
          end;

          //직책콤보에 ADD 아이템한다.
          GADMCOS.CDSet008.Active := True;
          GADMCOS.CDSet008.First;

          //---------------------------------------------------------------------------
          // Description	: 발령사항테이블을 조회한다.
          // Relational Table: GAAPOINT
          //---------------------------------------------------------------------------
          CDSet1.SQL.Clear;
          CDSet1.SQL.Text := ' SELECT *, '''' L_NAME FROM GAAPOINT WHERE ID = ''1'' ';

          CDSet1.Open;

     finally
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA3001S.bbt_deleteClick(Sender: TObject);
var
     sString: string;
     wQuery: TADOQuery;
     wRc: Integer;
begin
     //발령자를 삭제한다
     if (CDSet1.RecordCount > 0) then
     begin
          try
               wQuery := TADOQuery.Create(Application);
               wQuery.Connection := GADMCOS.ADOConn;
               wRc := begin_work(wQuery);
               sString := CDSet1.FieldByName('ID').AsString;
               CDSet1.Delete;
               with wQuery do
               begin
                    wQuery.SQL.Clear;
                    wQuery.SQL.Text := ' EXEC PRC_GAAPOINT '
                         + ' ''' + sString + ''' ';
                    wQuery.ExecSQL;
                    wRc := commit_work(wQuery);
               end;
          finally
               wQuery.Close;
               wQuery.Free;
          end;
     end;

     DBGrid1.SetFocus;
end;

procedure TGA3001S.bbt_apointClick(Sender: TObject);
var
     wQuery: TADOQuery;
     wRc, nCount: Integer;
     wMgtNo: string;
     sDate: string;
begin
     if not Input_Check then
          exit;

     if CDSet1.IsEmpty then
     begin
          ShowMessage('대상자를 입력한 후 사용하십시오.');
          ed_NAME.SetFocus;
          exit;
     end;

     case MessageDlg('현재 내역으로 일괄발령 처리하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
          mrNo:
               Exit;
     end;

     if CDSet1.State in [dsEdit, dsInsert] then CDSet1.Post;

     try
          Screen.Cursor := crHourGlass;

          with CDSet1 do
          begin
               try
                    pl_Wait2.Visible := True;
                    Label17.Caption := '발령사항을 저장중입니다.';

                    wQuery := TADOQuery.Create(Application);
                    wQuery.Connection := GADMCOS.ADOConn;
                    wRc := begin_work(wQuery);

                    DisableControls;

                    First;
                    while not EOF do
                    begin
                         GET_SEQ.SQL.Clear;
                         GET_SEQ.SQL.Add(' SELECT ISNULL(MAX(SEQ),0) SEQ FROM GAAPOINT ');
                         GET_SEQ.SQL.Add(' WHERE ID  = ' + '''' + Trim(FieldByName('ID').AsString) + ''' ');
                         GET_SEQ.Sql.Add('   AND DTE = ' + '''' + Trim(CDSet1.FieldByName('DTE').AsString) + ''' ');
                         GET_SEQ.Open;
                         if GET_SEQ.Fields[0].AsInteger = 0 then
                              nCount := 1
                         else
                              nCount := GET_SEQ.Fields[0].AsInteger + 1;

                         with wQuery do
                         begin
                              SQL.Clear;
                              SQL.Add(' INSERT INTO GAAPOINT ');
                              SQL.Add('   (  ID, SEQ,DTE,EDTE,CLS_CD,JOBTYPE_CD,POSRK_CD,PYSTEP,BLN_CD, CTNT,JOB_CD,WKAT_CD,EDIT_DTE,EDIT_ID  )  ');
                              SQL.Add('  VALUES          ');
                              SQL.Add('   (  RTRIM(''' + Trim(CDSet1.FieldByName('ID').AsString) + ''') ');
                              SQL.Add('    , ' + IntToStr(nCount) + '');
                              SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('DTE').AsString) + ''') ');
                              if Trim(CDSet1.FieldByName('EDTE').AsString) <> '' then
                              begin
                                   SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('EDTE').AsString) + ''') ');
                              end
                              else
                              begin
                                   SQL.Add('    , NULL ');
                              end;
                              if Trim(Trim(CDSet1.FieldByName('CLS_CD').AsString)) <> '' then
                              begin
                                   SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('CLS_CD').AsString) + ''') ');
                              end
                              else
                              begin
                                   SQL.Add('    , NULL ');
                              end;

                              SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('JOBTYPE_CD').AsString) + ' '') ');
                              SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('POSRK_CD').AsString) + ''') ');
                              SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('PYSTEP').AsString) + ''') ');
                              SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('BLN_CD').AsString) + ''') ');
                              if Trim(CDSet1.FieldByName('CTNT').AsString) <> '' then
                              begin
                                   SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('CTNT').AsString) + ''') ');
                              end
                              else
                              begin
                                   SQL.Add('    , NULL ');
                              end;
                              SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('JOB_CD').AsString) + ' '') ');

                              SQL.Add('    , RTRIM(''' + Trim(CDSet1.FieldByName('WKAT_CD').AsString) + ''') ');

                              SQL.Add('    , CONVERT(VARCHAR(8), GETDATE(), 112) ');
                              SQL.Add('    , RTRIM(''' + s_UserID + ''')) ');
                              memo1.Text := Sql.Text;
                              ExecSQL;

                              SQL.Clear;
                              SQL.Text := ' EXEC PRC_GAAPOINT '
                                   + ' ''' + CDSet1.FieldByName('ID').AsString + ''' ';
                              ExecSQL;

                              CDSet1.Next;
                         end;
                    end;

               except
                    on E: Exception do begin
                         wRc := rollback_work(wQuery);
                         Screen.Cursor := crDefault;
                         pl_Wait2.Visible := False;
                         ShowMessage('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
                         Exit;
                    end;
               end;
          end;

          wRc := commit_work(wQuery);
          wQuery.Destroy;
          ShowMessage('일괄발령 처리하였습니다.');

     finally
          CDSet1.EnableControls;
          CDSet1.First;
          pl_Wait2.Visible := False;
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA3001S.bbt_printClick(Sender: TObject);
begin
     try
          if CDSet1.IsEmpty then
          begin
               MessageDlg('출력할 내용이 없습니다. !', mtInformation, [mbOk], 0);
               Exit;
          end;

          Screen.Cursor := crHourGlass; //모래시계시작

          GA8540R := TGA8540R.create(Application);
          Screen.Cursor := crDefault;
          GA8540R.QuickRep1.preview;
          GA8540R.Close;

     finally
          Screen.Cursor := crDefault; //모래시계끝
     end;
end;

procedure TGA3001S.DS1DataChange(Sender: TObject; Field: TField);
begin
     if (CDSet1.IsEmpty) then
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

procedure TGA3001S.bbt_inputClick(Sender: TObject);
begin
     if not Input_Check then exit;

     if Trim(ed_NAME.Text) = '' then
     begin
          ShowMessage('대상자를 입력한 후 Enter키를 누르십시오.!.');
          ed_NAME.SetFocus;
          exit;
     end;

     try
          Screen.Cursor := crHourGlass;

          CDSetnm.SQL.Clear;
          CDSetnm.SQL.Text := 'SELECT * FROM GAINSAMT WHERE ID = ''' + ed_ID.Text + ''' ';
          CDSetnm.Open;

          if (CDSetnm.IsEmpty) then
          begin
               ShowMessage('직원이 없습니다. 다시 조회후 사용하십시오.');
               Screen.Cursor := crDefault; //모래시계끝
               Exit;
          end;

          if CDSet1.Locate('ID', ed_ID.Text, []) then
          begin
               ShowMessage('이미 추가된 발령사항이 있습니다.');
               ed_NAME.SetFocus;
               exit;
          end;

          CDSet1.Append;
          CDSet1.FieldByName('ID').AsString := CDSetnm.FieldByName('ID').AsString;
          //CDSet1.FieldByName('L_NAME').AsString := CDSetnm.FieldByName('NM').AsString;
          CDSet1.FieldByName('BLN_CD').AsString := CDSetnm.FieldByName('DEPT_CD').AsString;
          CDSet1.FieldByName('WKAT_CD').AsString := CDSetnm.FieldByName('COST_UNT_CD').AsString;
          CDSet1.FieldByName('JOBTYPE_CD').AsString := CDSetnm.FieldByName('JOBTYPE_CD').AsString;
          CDSet1.FieldByName('POSRK_CD').AsString := CDSetnm.FieldByName('POSRK_CD').AsString;
          CDSet1.FieldByName('JOB_CD').AsString := CDSetnm.FieldByName('JOB_CD').AsString;
          CDSet1.FieldByName('PYSTEP').AsString := CDSetnm.FieldByName('PYSTEP').AsString;
          CDSet1.FieldByName('DTE').AsString := DateToStr2(DTP1.Date);
          CDSet1.Post;

          ed_NAME.Clear;
          ed_ID.Clear;
          ed_NAME.SetFocus;

     finally
          Screen.Cursor := crDefault;
     end;
end;






procedure TGA3001S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
var
     sString: string;
begin
     if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
     begin
          if not Input_Check then exit;

          try
               Screen.Cursor := crHourGlass;

               GA1001S := TGA1001S.Create(Self);
               GA1001S.CDSetnm.Close;
               GA1001S.CDSetnm.SQL.Clear;

           sString := ' SELECT '
                    + '    ID,	        ' //*Y*/	/*개인번호*/
                    + '    NM,		      ' //*성명*/
                    + '    SSN,		      ' //*주민등록번호*/
                    + '    JOBTYPE_CD,	' //*현재직종코드*/
                    + '    POSRK_CD,	  ' //*현재직급코드*/
                    + '    DEPT_CD,     '
                    + '    RET_DTE      '
                    + 'FROM GAINSAMT    '
                    + 'WHERE (NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
                    + '   OR  ID LIKE ''' + Trim(ed_NAME.Text) + '%'')'
                    + '  AND RTRIM(LTRIM(RET_DTE)) IS NULL ';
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
                    ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
                    ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                    GA1001S.Free;
                    bbt_inputClick(Sender);
                    DBGrid1.SetFocus;
                    DBGrid1.SelectedIndex := 2;
                    Exit;
               end;
               //동명이인이 있을 경우 화면을 띄운다
               if GA1001S.ShowModal = mrOk then
               begin
                    ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
                    ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
                    GA1001S.Free;
                    bbt_inputClick(Sender);
                    DBGrid1.SetFocus;
                    DBGrid1.SelectedIndex := 2;
               end;

          finally
               Screen.Cursor := crDefault;
          end;
     end;
end;

function TGA3001S.Input_Check: Boolean;
begin
   Result := True;
end;


procedure TGA3001S.btn_EXCELClick(Sender: TObject);
var
     i: LongInt;
     iRow, iCol: integer;
     Cnt: Integer;
begin
     if CDSet1.IsEmpty then         exit;
     CDSToExcel(CDSet1);
end;

procedure TGA3001S.DBGrid1DblClick(Sender: TObject);
begin
     if CDSet1.IsEmpty then
          Exit;

     try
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

               GA1000S.CDSetnm.Active := False;
               GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
               GA1000S.bbt_findClick(Sender);
               GA1000S.Show;
          end;

     finally
          Screen.Cursor := crDefault;
     end;
end;

procedure TGA3001S.ed_NAMEChange(Sender: TObject);
begin
     if Length(Trim(ed_NAME.Text)) = 0 then
          ed_ID.Text;
end;

procedure TGA3001S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then
          SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA3001S.InSamt_Retrun_Procedure(ID: string);
var
     sString: string;
begin
     try
          Screen.Cursor := crHourGlass;

          GA1001S := TGA1001S.Create(Self);
          GA1001S.CDSetnm.Close;
          GA1001S.CDSetnm.SQL.Clear;

      sString := ' SELECT         '
               + '    ID,	        ' //*Y*/	/*개인번호*/
               + '    NM,		      ' //*성명*/
               + '    SSN,		    ' //*주민등록번호*/
               + '    JOBTYPE_CD,	' //*현재직종코드*/
               + '    POSRK_CD,	  ' //*현재직급코드*/
               + '    DEPT_CD,    '
               + '    RET_DTE     '
               + 'FROM GAINSAMT   '
               + 'WHERE (NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
               + '   OR  ID LIKE ''' + Trim(ed_NAME.Text) + '%'')'
               + '  AND RTRIM(LTRIM(RET_DTE)) IS NULL ';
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
               CDSet1.FieldByName('ID').AsString   := GA1001S.CDSetnm.FieldByName('ID').AsString;
               CDSet1.FieldByName('NAME').AsString := GA1001S.CDSetnm.FieldByName('NM').AsString;
               GA1001S.Free;
               DBGrid1.SetFocus;
               DBGrid1.SelectedIndex := 2;
               Exit;
          end;
          //동명이인이 있을 경우 화면을 띄운다
          if GA1001S.ShowModal = mrOk then
          begin
               CDSet1.FieldByName('ID').AsString   := GA1001S.CDSetnm.FieldByName('ID').AsString;
               CDSet1.FieldByName('NAME').AsString := GA1001S.CDSetnm.FieldByName('NM').AsString;
               GA1001S.Free;
               DBGrid1.SetFocus;
               DBGrid1.SelectedIndex := 2;
          end;

     finally
          Screen.Cursor := crDefault;
     end;
end;

end.

