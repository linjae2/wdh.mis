//------------------------------------------------------------------------------
// 프로그램명 : 위원회관리(GA1700S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA1700T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Spin, Grids, DBGrids, Buttons, ExtCtrls, Mask,
  DBGridEH, DBCtrls, Db,  ADODB, AdvCombo, ColCombo;

type
  TGA1700S = class(TForm)
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    dbed_3: TDBEdit;
    dbed_4: TDBEdit;
    dbed_5: TDBEdit;
    dbed_6: TDBEdit;
    dbed_7: TDBEdit;
    dbed_8: TDBEdit;
    dbed_9: TDBEdit;
    dbed_10: TDBEdit;
    DBMemo1: TDBMemo;
    dbed_1: TDBEdit;
    Label2: TLabel;
    dbed_2: TDBEdit;
    Label3: TLabel;
    DS1: TDataSource;
    dbed_CAP: TDBEdit;
    dbed_MNGR: TDBEdit;
    Label6: TLabel;
    DSnm: TDataSource;
    DScom: TDataSource;
    GroupBox2: TGroupBox;
    Panel5: TPanel;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    bbt_save: TBitBtn;
    bbt_delete: TBitBtn;
    DTP1: TDateTimePicker;
    Label7: TLabel;
    DTP2: TDateTimePicker;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    bbt_Preview: TBitBtn;
    Label8: TLabel;
    dbed_MNGR2: TDBEdit;
    DS8760R: TDataSource;
    DBMemo2: TDBMemo;
    bbt_Preview2: TBitBtn;
    CDSetcom: TADOQuery;
    CDSetcomCOMM_CD: TStringField;
    CDSetcomCOMM_NM: TStringField;
    CDSetcomMOFCOMM_CAP: TStringField;
    CDSetcomMOFCOMM_1: TStringField;
    CDSetcomMOFCOMM_2: TStringField;
    CDSetcomMOFCOMM_3: TStringField;
    CDSetcomMOFCOMM_4: TStringField;
    CDSetcomMOFCOMM_5: TStringField;
    CDSetcomMOFCOMM_6: TStringField;
    CDSetcomMOFCOMM_7: TStringField;
    CDSetcomMOFCOMM_8: TStringField;
    CDSetcomMOFCOMM_9: TStringField;
    CDSetcomMOFCOMM_10: TStringField;
    CDSetcomOUTCOMM_1: TStringField;
    CDSetcomOUTCOMM_2: TStringField;
    CDSetcomMNGR: TStringField;
    CDSetcomMNGR2: TStringField;
    CDSetcomCOMMENTS: TStringField;
    CDSetcomLu_MOFCOMM_1: TStringField;
    CDSetcomLu_MOFCOMM_2: TStringField;
    CDSetcomLu_MOFCOMM_3: TStringField;
    CDSetcomLu_MOFCOMM_4: TStringField;
    CDSetcomLu_MOFCOMM_5: TStringField;
    CDSetcomLu_MOFCOMM_6: TStringField;
    CDSetcomLu_MOFCOMM_7: TStringField;
    CDSetcomLu_MOFCOMM_8: TStringField;
    CDSetcomLu_MOFCOMM_9: TStringField;
    CDSetcomLu_MOFCOMM_10: TStringField;
    CDSetcomLu_MOFCOMM_CAP: TStringField;
    CDSetcomLu_MNGR: TStringField;
    CDSetcomLu_MNGR2: TStringField;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1COMM_CD: TStringField;
    CDSet1COMM_TITL: TStringField;
    CDSet1TERM_SDTE: TStringField;
    CDSet1TERM_EDTE: TStringField;
    CDSet1REM: TStringField;
    CDSet1Lu_COMM_CD: TStringField;
    CDSetnm: TADOQuery;
    CDSet8760R: TADOQuery;
    CDSet8760RCOMM_CD: TStringField;
    CDSet8760RCOMM_NM: TStringField;
    CDSet8760RMOFCOMM_CAP: TStringField;
    CDSet8760RMOFCOMM_1: TStringField;
    CDSet8760RLu_MOFCOMM_1: TStringField;
    CDSet8760RLu_MOFCOMM_2: TStringField;
    CDSet8760RLu_MOFCOMM_3: TStringField;
    CDSet8760RLu_MOFCOMM_4: TStringField;
    CDSet8760RLu_MOFCOMM_5: TStringField;
    CDSet8760RLu_MOFCOMM_6: TStringField;
    CDSet8760RLu_MOFCOMM_7: TStringField;
    CDSet8760RLu_MOFCOMM_8: TStringField;
    CDSet8760RLu_MOFCOMM_9: TStringField;
    CDSet8760RLu_MOFCOMM_10: TStringField;
    CDSet8760RLu_MOFCOMM_CAP: TStringField;
    CDSet8760RLu_MNGR: TStringField;
    CDSet8760RLu_MNGR2: TStringField;
    CDSet8760RMOFCOMM_2: TStringField;
    CDSet8760RMOFCOMM_3: TStringField;
    CDSet8760RMOFCOMM_4: TStringField;
    CDSet8760RMOFCOMM_5: TStringField;
    CDSet8760RMOFCOMM_6: TStringField;
    CDSet8760RMOFCOMM_7: TStringField;
    CDSet8760RMOFCOMM_8: TStringField;
    CDSet8760RMOFCOMM_9: TStringField;
    CDSet8760RMOFCOMM_10: TStringField;
    CDSet8760ROUTCOMM_1: TStringField;
    CDSet8760ROUTCOMM_2: TStringField;
    CDSet8760RMNGR: TStringField;
    CDSet8760RMNGR2: TStringField;
    CDSet8760RCOMMENTS: TStringField;
    CDSet8760RID: TStringField;
    CDSet8760RNM: TStringField;
    CDSet8760RCOMM_TITL: TStringField;
    CDSet8760RTERM_SDTE: TStringField;
    CDSet8760RTERM_EDTE: TStringField;
    CDSet8760RREM: TStringField;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmGUBUN: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    ed_NAME: TEdit;
    Label9: TLabel;
    ed_ID: TEdit;
    bbt_NAME: TBitBtn;
    Label10: TLabel;
    bbn_EXCEL: TBitBtn;
    Memo1: TMemo;
    CDSet2: TADOQuery;
    DataSource1: TDataSource;
    cb_Remcd: TColumnComboBox;
    CDSet1DEPT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure DBLCBoxComClick(Sender: TObject);
    procedure CDSetcomAfterScroll(DataSet: TDataSet);
    procedure CDSet1IDChange(Sender: TField);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_Preview2Click(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_NAMEClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
    procedure bbn_EXCELClick(Sender: TObject);
    procedure cb_RemcdChange(Sender: TObject);
  private
    { Private declarations }
    procedure CDSet1_Open_Procedure(CD : String);
  public
    { Public declarations }
  end;

var
  GA1700S: TGA1700S;

implementation

uses
    GA8760B,
    GA8761B,
    GADMCOT,
    GA1001T,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA1700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1700S := nil;
   Action := caFree;
end;

procedure TGA1700S.bbt_closeClick(Sender: TObject);
begin
   GA1700S.Close;
end;

procedure TGA1700S.FormShow(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet008.Active := False;
      CDSet008.Active := True;

      CDSet099.Active := False;
      CDSet099.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet_dept.Active := False;
      CDSet_dept.Active := True;

    end;

    CDSetcom.Active := False;
    CDSetcom.Active := True;
    CDSetcom.First;

    With CDSet2 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT SUBSTRING(CODEGUBN,2,2)||CCD COMM_CD,CODNAME COMM_NM from CCCODEST  ');
      Sql.Add('  WHERE CODEGUBN = ''030''   ');
      Open;
      cb_Remcd.ComboItems.Clear;
      First;
      While Not Eof do
      begin
        with cb_Remcd.ComboItems.Add do
        begin
             Strings.Add(FieldByName('COMM_NM').AsString);
             Strings.Add(FieldByName('COMM_CD').AsString);
        end;
        Next;
      end;
    end;



    if not CDSetcom.IsEmpty then
    begin
      //Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) := CDSetcom.FieldByName('COMM_CD').Value;

      CDSet1.Close;
      CDSet1.SQL.Clear;

      sString := ' SELECT A.*, B.NM  NM,DEPT_CD,POSRK_CD FROM GACOMSAT A, GAINSAMT B '
                +' WHERE A.ID = B.ID '
                +' AND A.COMM_CD = ''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''' ';

      CDSet1.SQL.Text := sString;
      CDSet1.Open;
    end;
     GADMCOS.CDSet_Sysdate.Active := True;
     DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GADMCOS.CDSet_Sysdate.Active := False;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1700S.bbt_deleteClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet1.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
          CDSet1.Delete;
      end;
   end;
end;

procedure TGA1700S.bbt_saveClick(Sender: TObject);
begin
  Try
    Screen.Cursor := crSQLWait;

    if CDSet1.IsEmpty then exit;

    if CDSet1.State in [ dsEdit, dsInsert ] then
    begin
      CDSet1.Post;
      ShowMessage('저장되었습니다 !');
    end;  

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA1700S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crSQLWait;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GACOMSAT1700					|
    //	Description	: 위원회사항테이블을 조회한다.(위원회별)		|
    //	Relational Table: GACOMSAT 						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, B.NM  NM ,DEPT_CD,POSRK_CD FROM GACOMSAT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.COMM_CD = ''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA1700S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes :
          Post;

        mrCancel : CanClose := False;
    end;
end;

procedure TGA1700S.CDSet1NewRecord(DataSet: TDataSet);
begin
  CDSet1.FieldByName('COMM_CD').Value := Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) ;
end;

procedure TGA1700S.DBLCBoxComClick(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA1700S.CDSetcomAfterScroll(DataSet: TDataSet);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, B.NM  NM FROM GACOMSAT A, GAINSAMT B '
              +' WHERE A.ID = B.ID '
              +' AND A.COMM_CD = ''' + DataSet.FieldByName('COMM_CD').AsString + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1700S.CDSet1IDChange(Sender: TField);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSetnm.Close;
    CDSetnm.SQL.Clear;

    sString := ' SELECT '
              +'    ID,          '
              +'    NM,          '
              +'    JOBTYPE_CD,  '
              +'    POSRK_CD,    '
              +'    DEPT_CD,     '
              +'    COST_UNT_CD, '
              +'    IN_DTE,      '
              +'    RET_DTE,     '
              +'    GUBUN        '
              +' FROM GAINSAMV ';
       if CDSet1.FieldByName('ID').Value <> '' then
         sString := sString + ' WHERE ID = ''' + CDSet1.FieldByName('ID').Value + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    if ( CDSetnm.isEmpty ) then
    begin
      ShowMessage('직원이 없습니다.');
      Exit;
    end;

    CDSet1.FieldByName('NM').Value        := CDSetnm.FieldByName('NM').Value;
    CDSet1.FieldByName('COMM_TITL').Value := '위원';
    CDSet1.FieldByName('TERM_SDTE').Value := DateToStr2(DTP1.Date);
    CDSet1.FieldByName('TERM_EDTE').Value := DateToStr2(DTP2.Date);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1700S.bbt_inputClick(Sender: TObject);
begin
  CDSet1.Append;
end;

procedure TGA1700S.bbt_printClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8760R := TGA8760R.create(Application);
    GA8760R.QuickRep1.PreviewInitialState :=  wsMaximized;

    with CDSet8760R do
    begin
      Sql.Clear;
      Sql.Add( ' SELECT                          ');
      Sql.Add( '    B.COMM_CD       COMM_CD,     ');
      Sql.Add( '    B.COMM_NM       COMM_NM,     ');
      Sql.Add( '    B.MOFCOMM_CAP   MOFCOMM_CAP, ');
      Sql.Add( '    B.MOFCOMM_1     MOFCOMM_1,   ');
      Sql.Add( '    B.MOFCOMM_2     MOFCOMM_2,   ');
      Sql.Add( '    B.MOFCOMM_3     MOFCOMM_3,   ');
      Sql.Add( '    B.MOFCOMM_4     MOFCOMM_4,   ');
      Sql.Add( '    B.MOFCOMM_5     MOFCOMM_5,   ');
      Sql.Add( '    B.MOFCOMM_6     MOFCOMM_6,   ');
      Sql.Add( '    B.MOFCOMM_7     MOFCOMM_7,   ');
      Sql.Add( '    B.MOFCOMM_8     MOFCOMM_8,   ');
      Sql.Add( '    B.MOFCOMM_9     MOFCOMM_9,   ');
      Sql.Add( '    B.MOFCOMM_10    MOFCOMM_10,  ');
      Sql.Add( '    B.OUTCOMM_1     OUTCOMM_1,   ');
      Sql.Add( '    B.OUTCOMM_2     OUTCOMM_2,   ');
      Sql.Add( '    B.MNGR          MNGR,        ');
      Sql.Add( '    B.MNGR2         MNGR2,       ');
      Sql.Add( '    B.COMMENTS	    COMMENTS,    ');
      Sql.Add( '    A.ID	          ID,          ');
      Sql.Add( '    C.NM	          NM,          ');
      Sql.Add( '    A.COMM_TITL	    COMM_TITL,   ');
      Sql.Add( '    A.TERM_SDTE	    TERM_SDTE,   ');
      Sql.Add( '    A.TERM_EDTE	    TERM_EDTE,   ');
      Sql.Add( '    A.REM	          REM          ');
      Sql.Add( ' FROM GACOMSAT A, GACOMMIT B, GAINSAMV C ');
      Sql.Add( ' WHERE A.COMM_CD *= B.COMM_CD    '        );
      Sql.Add( ' AND A.ID = C.ID  '                       );
      Sql.Add( ' AND A.COMM_CD = ''' + Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) + ''' ');
      Sql.Add( ' ORDER BY COMM_NM, NM' );
      Memo1.Text :=  Sql.Text;
      Open;
    end;

    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA8760R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA8760R.QuickRep1.Print;

    GA8760R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1700S.bbt_Preview2Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8761R := TGA8761R.create(Application);
    GA8761R.QuickRep1.PreviewInitialState :=  wsMaximized;
    CDSet8760R.Active := False;
    CDSet8760R.Active := True;

    Screen.Cursor := crDefault ;//모래시계끝
    GA8761R.QuickRep1.Preview;
    GA8761R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA1700S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) and (Length(Trim(ed_NAME.Text)) > 0) then
   begin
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
                 +'WHERE NM LIKE ''' + Trim(ed_NAME.Text)+'%''';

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
          bbt_NAMEClick(Sender);
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
          bbt_NAMEClick(Sender);
       end;

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA1700S.bbt_NAMEClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSetnm.Close;
    CDSetnm.SQL.Clear;

    sString := ' SELECT '
              +'    ID,          '
              +'    NM,          '
              +'    JOBTYPE_CD,  '
              +'    POSRK_CD,    '
              +'    DEPT_CD,     '
              +'    COST_UNT_CD, '
              +'    IN_DTE,      '
              +'    RET_DTE,     '
              +'    GUBUN        '
              +' FROM GAINSAMV ';

       if ed_ID.Text <> '' then
         sString := sString + ' WHERE ID = ''' + ed_ID.Text + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    if ( CDSetnm.isEmpty ) then
    begin
      ShowMessage('해당개인번호를 가진 직원이 없습니다.');
      Exit;
    end;

    CDSet1.Append;
    CDSet1.FieldByName('ID').Value        := CDSetnm.FieldByName('ID').Value;
    CDSet1.FieldByName('NM').Value        := CDSetnm.FieldByName('NM').Value;
    CDSet1.FieldByName('DEPT_CD').Value   := CDSetnm.FieldByName('DEPT_CD').Value;
    CDSet1.FieldByName('POSRK_CD').Value  := CDSetnm.FieldByName('POSRK_CD').Value;
    CDSet1.FieldByName('COMM_CD').Value   := Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]);
    CDSet1.FieldByName('COMM_TITL').Value := '위원';
    CDSet1.FieldByName('TERM_SDTE').Value := DateToStr2(DTP1.Date);
    CDSet1.FieldByName('TERM_EDTE').Value := DateToStr2(DTP2.Date);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1700S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crSqlWait;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GACOMSAT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GACOMSAT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1700S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crSqlWait;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GACOMSAT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1700S.bbn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then  exit;

  CDSToExcel(CDSet1);
end;


procedure TGA1700S.CDSet1_Open_Procedure(CD : String);
begin
  with CDSetcom do
  begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GACOMMIT');
      Sql.Add('WHERE COMM_CD = ' + '''' + Trim(CD) + ''' ');
      Open;
  end;
end;


procedure TGA1700S.cb_RemcdChange(Sender: TObject);
begin
  if Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]) <> '' then
    CDSet1_Open_Procedure(Trim(cb_Remcd.ColumnItems[cb_Remcd.ItemIndex,1]));
end;

end.
