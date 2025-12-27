// 프로그램명 : 인사공통코드관리(GA0900S)
unit GA0900T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Grids, DBGrids, Db, StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls,
   ADODB,ComObj,Variants, AppEvnts;

type
   TGA0900S = class(TForm)
      DS1: TDataSource;
      GroupBox1: TGroupBox;
      GroupBox2: TGroupBox;
      DBGrid1: TDBGrid;
      DBGrid2: TDBGrid;
      DBEditCCD: TDBEdit;
      DBEditCODNAME: TDBEdit;
      bbt_close: TBitBtn;
      bbt_input: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_save: TBitBtn;
      bbt_Preview: TBitBtn;
      bbt_print: TBitBtn;
      DSga1code: TDataSource;
      Panel5: TPanel;
      Panel1: TPanel;
      CDSetga1code: TADOQuery;
      CDSetga1codeCODEGUBN: TStringField;
      CDSetga1codeCODNAME: TStringField;
      CDSet1: TADOQuery;
      CDSet1CODEGUBN: TStringField;
      CDSet1CCD: TStringField;
      CDSet1CODNAME: TStringField;
      CDSet1ETC: TStringField;
      CDSet1SORT: TBCDField;
      CDSet1YN: TStringField;
      CDSet1CODNM2: TStringField;
      ADOQuery1: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      BCDField1: TBCDField;
      StringField5: TStringField;
      StringField6: TStringField;
      BitBtn1: TBitBtn;
      ed_NAME: TEdit;
      Label1: TLabel;
      ApplicationEvents1: TApplicationEvents;
      Panel2: TPanel;
      Panel3: TPanel;
      GroupBox3: TGroupBox;
      GroupBox4: TGroupBox;
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure bbt_printClick(Sender: TObject);
      procedure DSga1codeDataChange(Sender: TObject; Field: TField);
      procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DBGrid2ColExit(Sender: TObject);

     procedure BitBtn1Click(Sender: TObject);
     procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
     procedure ed_NAMEEnter(Sender: TObject);
     procedure ApplicationEvents1Message(var Msg: tagMSG;   var Handled: Boolean);

   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GA0900S: TGA0900S;

implementation

uses
   GADMCOT,GA0900B,   PCLASS2,   mUtils ;

{$R *.DFM}

procedure TGA0900S.FormShow(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      //---------------------------------------------------------------------------
      // Description	: 공통코드구분테이블을 조회한다.(인사계용)
      // Relational Table: CCCODELT
      //---------------------------------------------------------------------------
      with CDSetga1code do
      begin
         SQL.Clear;
         SQL.Text := ' SELECT CODEGUBN, CODNAME, MIN(CLASS) CLASS, MIN(JOBID) JOBID '
                   + ' FROM CCCODELT '
                   + ' WHERE CODEGUBN IN (''003'',''005'',''006'', '
                   + '''007'',''008'',''009'',''010'',''012'',''013'',''014'', '
                   + '''015'',''016'',''017'',''018'',''019'',''021'',''022'', '
                   + '''023'',''024'',''025'',''026'',''027'',''028'',''029'', '
                   + '''030'',''031'',''032'',''033'',''040'',''041'',''042'', '
                   + '''915'', '  // 캡스데이터 변경 사유
                   + '''043'',''044'',''045'',''049'',''054'',''055'',''101'',''047'') '
                   + 'GROUP BY CODEGUBN, CODNAME';

         Open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0900S := nil;
   Action  := caFree;
end;

procedure TGA0900S.bbt_closeClick(Sender: TObject);
begin
   GA0900S.Close;
end;

procedure TGA0900S.bbt_saveClick(Sender: TObject);
var
   sString: string;
begin
   try
      Screen.Cursor := crSQLWait;

      //---------------------------------------------------------------------------
      // Description	: 공통코드테이블에 입력 한다.
      // Relational Table: CCCODEST
      //---------------------------------------------------------------------------
      try
         if (CDSet1.State in [dsEdit, dsInsert]) then
         begin
            if Trim(CDSet1.FieldByName('CCD').AsString) = '' then
            begin
               Exit;
            end;

            CDSet1.Post;
            sString := '코드명 : ' + CDSet1.FieldByName('CODNAME').AsString;
            MessageDlg(sString + '를(을) 저장하였습니다.', mtInformation, [mbOk], 0);
         end;

      except on E: Exception do
         begin
            raise;
            MessageBox(Self.Handle, pchar(E.Message), '확인', MB_ICONINFORMATION + MB_OK);
            screen.Cursor := crDefault;
            Exit;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0900S.bbt_deleteClick(Sender: TObject);
var
   sString: string;
begin
   //---------------------------------------------------------------------------
  // Description	: 공통코드테이블에 삭제한다.
   // Relational Table: CCCODEST
   //---------------------------------------------------------------------------
   try
      if not CDSet1.IsEmpty then
      begin
         sString := '코드명 : ' + CDSet1.FieldByName('CODNAME').AsString;
         case MessageDlg(sString + ' 코드를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
            mrYes:
               begin
                  sString := InputBox('삭제 확인', '삭제 비밀번호 입력', '');
                  if sString = 'insa' then
                  begin
                     CDSet1.Delete;
                     ShowMessage('삭제하였습니다.');
                  end
                  else
                     ShowMessage('비밀번호를 다시 입력하십시오.');
               end;
         end;
      end;

   except on E: Exception do
      begin
         raise;
         MessageBox(Self.Handle, pchar(E.Message), '확인', MB_ICONINFORMATION + MB_OK);
         screen.Cursor := crDefault;
         Exit;
      end;
   end;
end;

procedure TGA0900S.bbt_inputClick(Sender: TObject);
begin
   CDSet1.Append;

   DBGrid2.SetFocus;
end;

procedure TGA0900S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
   rc: Integer;
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes:
               Post;
            mrCancel:
               CanClose := False;
         end;
end;

procedure TGA0900S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
      MessageDlg('출력할 내용이 없습니다. !', mtInformation, [mbOk], 0);
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass;

      GA0900R := TGA0900R.create(Application);

      GADMCOS.CDSet_Sysdate.Active := False;
      GADMCOS.CDSet_Sysdate.Active := True;
      GA0900R.QuickRep1.PreviewInitialState := wsMaximized;

      with GA0900R do
      begin
         QRLabelSubject.Caption := CDSetga1code.FieldByName('CODNAME').AsString;
         QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
                        + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString
                        + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').AsString;

         if (Sender as TBitBtn).Tag = 1 then
         begin
            Screen.Cursor := crDefault;
            QuickRep1.Preview;
            Free;
         end
         else if (Sender as TBitBtn).Tag = 2 then
         begin
            QuickRep1.Print;
            Free;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0900S.DSga1codeDataChange(Sender: TObject; Field: TField);
begin
   //---------------------------------------------------------------------------
   // Description	: 공통코드테이블을 조회한다.(전부)
   // Relational Table: CCCODEST
   //---------------------------------------------------------------------------
   try
      Screen.Cursor := crHourGlass;

      with CDSet1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT * FROM CCCODEST '
                   + ' WHERE CODEGUBN = ''' + CDSetga1code.FieldValues['CODEGUBN'] + ''' '
                   + ' ORDER BY CCD, SORT, CODNAME';
         open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0900S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGrid2.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA0900S.CDSet1BeforePost(DataSet: TDataSet);
begin
   CDSet1.FieldByName('CODEGUBN').AsString := CDSetga1code.FieldValues['CODEGUBN'];
   if Trim(CDSet1.FieldByName('CCD').AsString) = '' then
   begin
      CDSet1.Cancel;
   end;

end;

procedure TGA0900S.DBGrid2ColExit(Sender: TObject);
begin
   if CDSet1.State in [DsEdit, DsInsert] then
   begin
      if DBGrid2.SelectedIndex = 0 then
      begin
         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add('SELECT * FROM CCCODEST');
            Sql.Add('WHERE CODEGUBN = ' + QuotedStr(CDSetga1code.Fields[0].AsString) + ' ');
            Sql.Add('  AND CCD = ' + QuotedStr(DBGrid2.Fields[0].AsString) + ' ');
            Open;
            if RecordCount > 0 then
            begin
               ShowMessage('중복된 코드입니다. ');
               CDSet1.Cancel;
               Exit;
            end;
         end;
      end;
   end;
end;

procedure TGA0900S.BitBtn1Click(Sender: TObject);
var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
    ACDS: TADOQuery;
begin
    oldExist := True;
    ACDS := GA0900S.CDSet1;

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
                          if jj= 1 then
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

procedure TGA0900S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_Return) then
    begin
     Try
       Screen.Cursor := crHourGlass;
       with CDSet1 do
        begin
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT * FROM CCCODEST                                            '
                   + ' WHERE CODEGUBN = ''' + CDSetga1code.FieldValues['CODEGUBN'] + ''' '
                   + '   AND  ( (CCD LIKE ''' + Trim(ed_NAME.Text)+'%'')                 '
                   + '           OR (CODNAME LIKE ''%' + Trim(ed_NAME.Text)+'%''))        '
                   + ' ORDER BY CCD, SORT, CODNAME                                       ';

         open;
        end;
     finally
       Screen.Cursor := crDefault;
    end;
  ed_NAME.Text :='';
end;

end;

procedure TGA0900S.ed_NAMEEnter(Sender: TObject);
begin
    TEdit(Sender).Text := '';
end;

procedure TGA0900S.ApplicationEvents1Message(var Msg: tagMSG;
  var Handled: Boolean);
var
  i: SmallInt;
begin
  if Msg.message = WM_MOUSEWHEEL then
  begin
    Msg.message := WM_KEYDOWN;
    Msg.lParam := 0;
    i := HiWord(Msg.wParam) ;
    if i > 0 then
       Msg.wParam := VK_UP
    else
       Msg.wParam := VK_DOWN;

    Handled := False;
  end;
end;
end.

