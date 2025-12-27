//------------------------------------------------------------------------------
// 프로그램명 : 인턴배치관리(GA7400S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA7400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, Grids, DBGridEH, Buttons, ExtCtrls, AxCtrls, OleCtrls,
  vcf1, Db, DBClient, DBGrids, ComCtrls, ADODB, Excels, DBCtrls;

type
  TGA7400S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    SpinEditYY: TSpinEdit;
    bbt_search: TBitBtn;
    DBGrid1: TDBGrid;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    Panel5: TPanel;
    bbt_save: TBitBtn;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Lu_DEPT_CD01: TStringField;
    CDSet1Lu_DEPT_CD02: TStringField;
    CDSet1Lu_DEPT_CD03: TStringField;
    CDSet1Lu_DEPT_CD04: TStringField;
    CDSet1Lu_DEPT_CD05: TStringField;
    CDSet1Lu_DEPT_CD06: TStringField;
    CDSet1Lu_DEPT_CD07: TStringField;
    CDSet1Lu_DEPT_CD08: TStringField;
    CDSet1Lu_DEPT_CD09: TStringField;
    CDSet1Lu_DEPT_CD10: TStringField;
    CDSet1Lu_DEPT_CD11: TStringField;
    CDSet1Lu_DEPT_CD12: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    CDSet1ID: TStringField;
    CDSet1YR: TStringField;
    CDSet1DEPT_CD03: TStringField;
    CDSet1DEPT_CD04: TStringField;
    CDSet1DEPT_CD05: TStringField;
    CDSet1DEPT_CD06: TStringField;
    CDSet1DEPT_CD07: TStringField;
    CDSet1DEPT_CD08: TStringField;
    CDSet1DEPT_CD09: TStringField;
    CDSet1DEPT_CD10: TStringField;
    CDSet1DEPT_CD11: TStringField;
    CDSet1DEPT_CD12: TStringField;
    CDSet1DEPT_CD01: TStringField;
    CDSet1DEPT_CD02: TStringField;
    CDSet1R3: TBCDField;
    CDSet1R4: TBCDField;
    CDSet1R5: TBCDField;
    CDSet1R6: TBCDField;
    CDSet1R7: TBCDField;
    CDSet1R8: TBCDField;
    CDSet1R9: TBCDField;
    CDSet1R10: TBCDField;
    CDSet1R11: TBCDField;
    CDSet1R12: TBCDField;
    CDSet1R1: TBCDField;
    CDSet1R2: TBCDField;
    CDSet1RKNG: TBCDField;
    CDSet1T_PT: TBCDField;
    CDSet1AVR: TBCDField;
    CDSet1GRD: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1DEPT_GUBN: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    bbt_Find: TBitBtn;
    Label1: TLabel;
    DBLCBox049: TDBLookupComboBox;
    SpinEditMM: TSpinEdit;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure btn_EXCELClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure bbt_FindClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    iResult,Sql_String : String;
  public
    { Public declarations }
  end;

var
  GA7400S: TGA7400S;

implementation

uses
    GA1000T,
    GA1001T,
    GA7410T,
    GA7130B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7400S := nil;
   Action := caFree;
end;

procedure TGA7400S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7400S.FormShow(Sender: TObject);
begin
  with GADMCOS do
  begin
    CDSet049.Active  := False;
    CDSet049.Active  := True;
    CDSet_Sysdate.Active := False;
    CDSet_Sysdate.Active := True;
    
    SpinEditYY.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_Y').Value);
    SpinEditMM.Value := StrToInt(CDSet_Sysdate.FieldByName('SYS_M').Value);
  end;
end;

procedure TGA7400S.bbt_searchClick(Sender: TObject);
var
  sString : String;
  wQuery  : TADOQuery;
  wRc     : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;
    // 인턴 수료시작일은 입사일자를 기준으로
    // 수료종료일은 퇴직일자로
    if ( Length(SpinEditMM.Text) = 1 ) and ( SpinEditMM.Value < 10 )then
      SpinEditMM.Text := '0' + SpinEditMM.Text;

    Sql_String := '';
    CDSet1.SQL.Clear;
    sString := ' SELECT A.*, B.NM, B.SSN FROM  GAINRTPT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND B.JOBTYPE_CD = ''16'' '
              +' AND B.POSRK_CD   = ''25'' '
              +' AND IN_DTE LIKE ''' + SpinEditYY.Text + '%'' ';
    //if Trim(DBLCBox049.Text) <> '' then
    //  sString :=  sString + ' AND B.DEPT_CD = ''' + Trim(DBLCBox049.KeyValue) + ''' ';
    sString :=  sString + ' ORDER BY A.ID  ';
    CDSet1.SQL.Text := sString;
    s_SqlString  := sString;
    memo1.Text := '';
    memo1.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      if MessageDlg(SpinEditYY.Text + '년 인턴배치 테이블에 인사기본정보가 ' + #13#13 +
                                      '등록되지 않았습니다. 등록하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrYes then
      begin
        Try
          wQuery := TADOQuery.Create(Application);
          wQuery.Connection := GADMCOS.ADOConn;
          wRc := begin_work(wQuery);
          sString := '';
          wQuery.SQL.Clear;
          sString := ' INSERT INTO GAINRTPT( ID, YR, EDIT_DTE, EDIT_ID ) '
                            +' SELECT ID, SUBSTRING(IN_DTE, 1, 6), CONVERT(VARCHAR(8), GETDATE(), 112), ''' + s_UserId + ''' '
                            +' FROM GAINSAMT '
                            +' WHERE JOBTYPE_CD = ''16'' '
                            +' AND POSRK_CD = ''25'' '
                            +' AND IN_DTE LIKE ''' + SpinEditYY.Text + '%'' ';
          //if Trim(DBLCBox049.Text) <> '' then
          //  sString := sString + ' AND DEPT_CD = ''' + Trim(DBLCBox049.KeyValue) + ''' ';
          wQuery.SQL.Text := sString;
          memo1.Text := '';
          memo1.Text := sString;
          wQuery.ExecSQL;
          wRc := commit_work(wQuery);
          wQuery.Destroy;

          //bbt_searchClick(Sender);

        except
          on E: Exception do begin
             wRc := rollback_work(wQuery );
             Screen.Cursor := crDefault;
             ShowMessage('저장 중 오류가 발생했습니다.' +#13#10+ '[' + E.Message + ']');
             Exit;
          end;
        end;
      end;
    end
    else
    begin
      CDSet1.SQL.Clear;

      sString := ' SELECT A.*, B.NM, B.SSN FROM  GAINRTPT A, GAINSAMT B '
                +' WHERE A.ID = B.ID '
                +' AND B.JOBTYPE_CD = ''16'' '
                +' AND B.POSRK_CD   = ''25'' '
                +' AND A.YR LIKE ''' + SpinEditYY.Text + '%'' ';
      sString :=  sString + ' ORDER BY A.ID  ';

      //if (Trim(SpinEditMM.Text) <> '') And (Trim(DBLCBox049.Text) <> '') then
      //  sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox049.KeyValue + ''' ';
      //if (Trim(SpinEditMM.Text) <> '') And (Trim(DBLCBox049.Text) <> '') then
      //  sString := sString + ' AND A.DEPT_CD' + SpinEditMM.Text + ' = ''' + DBLCBox049.KeyValue + ''' ';

      CDSet1.SQL.Text := sString;
      memo1.Text := '';
      memo1.Text := sString;
      CDSet1.Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7400S.bbt_saveClick(Sender: TObject);
begin
// 변경된 레코드가 존재하면 저장되도록 설정.
  if ( CDSet1.State in [dsEdit, dsInsert] ) then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다.');
  end;
end;

procedure TGA7400S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;
        mrCancel : CanClose := False;
    end;

end;

procedure TGA7400S.bbt_printClick(Sender: TObject);
var
  strYY : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('출력할 내용이 없습니다 !');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    strYY := IntToStr(StrToInt(Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value,2,4)) + 1);
    if Length(strYY) = 1 then
      strYY := '0' + strYY;

    GA7130R := TGA7130R.create(Application);
    GA7130R.QuickRep1.PreviewInitialState := wsMaximized;

    Screen.Cursor := crDefault ;//모래시계끝
    GA7130R.Qlbl_1.Caption := strYY + '. 1월';
    GA7130R.Qlbl_2.Caption := strYY + '. 2월';
    GA7130R.QuickRep1.Preview;
    GA7130R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7400S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value  := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAINRTPT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAINRTPT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7400S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA7400S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1)  then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount - 1 do
        begin
          if (Fields[iCol].tag = 1)  then
          begin
            if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
              AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
            else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
              AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
            else
              AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

            Inc(Cnt);
          end;
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7400S.DBGrid1DblClick(Sender: TObject);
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
      GA1000S.Free;
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화
      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7400S.bbt_FindClick(Sender: TObject);
var
  Month,FieldString1,FieldString2 : String;
begin
  if CDSet1.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA7410S = nil then
    begin
      GA7410S := TGA7410S.create(Application); 

      GA7410S.lbl_DEPT.Caption  := '';
      GA7410S.lbl_MASTER.Caption:= '';
      GA7410S.lbl_ID.Caption    := CDSet1.FieldByName('ID').AsString;
      GA7410S.lbl_NM.Caption    := CDSet1.FieldByName('NM').AsString;

      Month := InttoStr(DBGrid1.SelectedIndex);
      if Length(Month) = 1 then
        Month := '0' + Month;
      FieldString1 := 'Lu_DEPT_CD' + Month;
      FieldString2 := 'DEPT_CD' + Month;
      GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.' + Trim(Month);
      GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName(FieldString1).AsString ;
      GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName(FieldString2).AsString ;


(*
      if DBGrid1.SelectedIndex = 3 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.03';
        //GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD03').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD03').AsString ;
      end
      else if DBGrid1.SelectedIndex = 4 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.04';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD04').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD04').AsString ;
      end
      else if DBGrid1.SelectedIndex = 5 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.05';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD05').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD05').AsString ;
      end
      else if DBGrid1.SelectedIndex = 6 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.06';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD06').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD06').AsString ;
      end
      else if DBGrid1.SelectedIndex = 7 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.07';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD07').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD07').AsString ;
      end
      else if DBGrid1.SelectedIndex = 8 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.08';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD08').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD08').AsString ;
      end
      else if DBGrid1.SelectedIndex = 9 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.09';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD09').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD09').AsString ;
      end
      else if DBGrid1.SelectedIndex = 10 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.10';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD10').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD10').AsString ;
      end
      else if DBGrid1.SelectedIndex = 11 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.11';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD11').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD11').AsString ;
      end
      else if DBGrid1.SelectedIndex = 12 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.12';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD12').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD12').AsString ;
      end
      else if DBGrid1.SelectedIndex = 13 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.01';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD01').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD01').AsString ;
      end
      else if DBGrid1.SelectedIndex = 14 then
      begin
        GA7410S.lbl_YYMM.Caption  := CDSet1.FieldByName('YR').AsString + '.02';
        GA7410S.lbl_DEPT.Caption  := CDSet1.FieldByName('Lu_DEPT_CD02').AsString ;
        GA7410S.lbl_DEPT_CD.Caption := CDSet1.FieldByName('DEPT_CD02').AsString ;
      end;
*)

      GA7410S.bbt_searchClick(Sender);
      GA7410S.show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;



procedure TGA7400S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

end.
