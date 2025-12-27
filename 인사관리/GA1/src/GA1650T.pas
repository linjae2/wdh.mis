//------------------------------------------------------------------------------
// 프로그램명 : 원내친인척사항관리(GA1650S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA1650T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, Grids, DBGridEH, DBGrids, Db,
  DBClient, DBCtrls, ADODB;

type
  TGA1650S = class(TForm)
    DS1: TDataSource;
    DSnm: TDataSource;
    Panel2: TPanel;
    GroupBox2: TGroupBox;
    Panel4: TPanel;
    Label7: TLabel;
    Panel3: TPanel;
    dbgd_Family3: TDBGrid;
    ed_NAME: TEdit;
    DS2: TDataSource;
    Panel6: TPanel;
    Panel5: TPanel;
    dbgd_Family2: TDBGrid;
    dbgd_Family: TDBGrid;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    bbt_find: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    DS3: TDataSource;
    rg_1: TRadioGroup;
    bbt_print: TBitBtn;
    DSnm2: TDataSource;
    Label4: TLabel;
    dbed_Jobtype: TDBEdit;
    Label5: TLabel;
    dbed_Lu_DEPT_CD: TDBEdit;
    Label11: TLabel;
    bbt_Preview: TBitBtn;
    CDSet1: TADOQuery;
    ADOQuery1ID: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1REM: TStringField;
    CDSet1ID2: TStringField;
    CDSet1NM2: TStringField;
    CDSet1REM2: TStringField;
    CDSet1Lu_FAMILY_CD: TStringField;
    CDSet1Lu_DEPT_CD2: TStringField;
    CDSet1Lu_JOBTYPE_CD2: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1FAMILY_CD: TStringField;
    CDSetnm2: TADOQuery;
    CDSetnm2ID2: TStringField;
    CDSetnm2NM2: TStringField;
    CDSetnm2Lu_JOBTYPE_CD: TStringField;
    CDSetnm2Lu_DEPT_CD: TStringField;
    CDSetnm2JOBTYPE_CD: TStringField;
    CDSetnm2DEPT_CD: TStringField;
    CDSetnm: TADOQuery;
    CDSetnmID2: TStringField;
    CDSetnmNM2: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmSSN: TStringField;
    CDSet2: TADOQuery;
    CDSet2ID2: TStringField;
    CDSet2NM2: TStringField;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_FAMLY_CD: TStringField;
    CDSet2FAMLY_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet3: TADOQuery;
    CDSet3ID2: TStringField;
    CDSet3NM2: TStringField;
    CDSet3Lu_DEPT_CD: TStringField;
    CDSet3Lu_JOBTYPE_CD: TStringField;
    CDSet3REM: TStringField;
    CDSet3ID22: TStringField;
    CDSet3NM22: TStringField;
    CDSet3DEPT_CD2: TStringField;
    CDSet3JOBTYPE_CD2: TStringField;
    CDSet3REM2: TStringField;
    CDSet3Lu_FAMILY_CD: TStringField;
    CDSet3Lu_DEPT_CD2: TStringField;
    CDSet3Lu_JOBTYPE_CD2: TStringField;
    CDSet3DEPT_CD: TStringField;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3FAMILY_CD: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1EDIT_DTE: TStringField;
    ed_ID: TEdit;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgd_Family2KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure rg_1Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
    procedure bbt_inputClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure ed_NAMEChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1650S: TGA1650S;

implementation

uses
    GADMCOT,
    GA8120B,
    GA1001T,
    PCLASS2 
    ;

{$R *.DFM}

procedure TGA1650S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1650S := nil;
   Action := caFree;
end;

procedure TGA1650S.bbt_closeClick(Sender: TObject);
begin
   GA1650S.Close;
   GA1650S.Free;
end;

procedure TGA1650S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  if (rg_1.ItemIndex = 0) and (Length(Trim(ed_ID.Text)) = 0) then
  begin
    ShowMessage('대상자를 조회하십시오. !');
    ed_ID.SetFocus;
    Exit;
  end;

  try
    Screen.Cursor := crSqlWait;

    CDSetnm.Close;
    CDSetnm.SQL.Clear;

    sString := ' SELECT * FROM GAINSAMT '
              +' WHERE ID = ''' + Trim(ed_ID.Text) + ''' ';

    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    if rg_1.ItemIndex = 0 then
    begin
      if CDSetnm.IsEmpty then
      begin
        ShowMessage('인사정보에 등록되지 않은 개인번호입니다 !');
        ed_ID.SelectAll;
        ed_ID.SetFocus;
        Exit;
      end;
    end;
    
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAFAML2T					|
    //	Description	: 직원친인척테이블을 조회한다.				|
    //	Relational Table: GAFAML2T						|
    //--------------------------------------------------------------------------
    sString := '';
    CDSet1.Close;
    CDSet1.SQL.Clear;

    CDSet1.SQL.Add(' SELECT A.*,B.NM NM2,B.DEPT_CD,B.JOBTYPE_CD FROM GAFAML2T A,GAINSAMT B,GAINSAMT C    ');
    CDSet1.SQL.Add(' WHERE 1 = 1 ');
    if Trim(ed_id.Text) <> '' then
    CDSet1.SQL.Add(' AND A.ID  = ''' + Trim(ed_id.Text)  + ''' ');
    CDSet1.SQL.Add(' AND A.ID2 *= B.ID  ');
    CDSet1.SQL.Add(' AND A.ID2 *= C.ID ');
    CDSet1.Open;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAFAMLYT1600					|
    //	Description	: 원내가족사항을 주민번호로 조회한다.			|
    //	Relational Table: GAFAMLYT, GAINSAMT					|
    //--------------------------------------------------------------------------
    sString := '';
    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString := ' SELECT                    '
              +'   B.ID 		    ID,        '
              +'   A.NM 		    NM,        '
              +'   B.FAMILY_CD 	FAMLY_CD,  '
              +'   A.DEPT_CD 	  DEPT_CD,   '
              +'   A.JOBTYPE_CD JOBTYPE_CD '
              +' FROM GAINSAMT A, GAFAML2T B '
              +' WHERE  (B.ID = A.ID ) ';
    if Trim(ed_id.Text) <> '' then
      sString := sString + ' and (B.ID2 = ''' + Trim(ed_id.Text) + ''' )';
              //+' FROM GAINSAMT A, GAFAMLYT B '
              //+' WHERE B.SSN = ''' + CDSetnm.FieldByName('SSN').AsString + ''' '
              //+' AND A.ID = B.ID';

    CDSet2.SQL.Text := sString;
    Memo1.Text := sString;
    CDSet2.Open;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAFAML2T2					|
    //	Description	: 직원친인척테이블을 조회한다.(본인+대상자)		|
    //	Relational Table: GAFAML2T						|
    //--------------------------------------------------------------------------
    sString := '';
    CDSet3.Close;
    CDSet3.SQL.Clear;

    sString := ' SELECT                       '
              +'    C.ID	        ID,         '
              +'    A.DEPT_CD	    DEPT_CD,    '
              +'    A.JOBTYPE_CD	JOBTYPE_CD, '
              +'    A.NM		      NM,         '
              +'    C.REM	        REM,        '
              +'    C.ID2	        ID2,        '
              +'    B.DEPT_CD	    DEPT_CD2,   '
              +'    B.JOBTYPE_CD	JOBTYPE_CD2,'
              +'    B.NM		      NM2,        '
              +'    C.REM2	      REM2,       '
              +'    C.FAMILY_CD	  FAMILY_CD   '
              +' FROM GAINSAMT A, GAINSAMT B, '
              +' (                            '
              +'   SELECT *                   '
              +'   FROM GAFAML2T ';
    if rg_1.ItemIndex = 0 then
      sString := sString +' WHERE ID = ''' + Trim(ed_ID.Text) + ''' OR ID2 = ''' + Trim(ed_ID.Text) + ''' ';

    sString := sString +' ) C ';
    sString := sString +' WHERE A.ID = C.ID ';
    sString := sString +' AND B.ID = C.ID2';

    CDSet3.SQL.Text := sString;
    CDSet3.Open;

  finally
    Screen.Cursor := crDefault;
    ed_ID.SelectAll;
    ed_ID.SetFocus;
  end;
end;

procedure TGA1650S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  try
    Screen.Cursor := crSQLWait;

    if CDSet1.State in [ dsEdit, dsInsert ] then
    begin
      CDSet1.Post;
      ShowMessage('저장되었습니다 !');
    end;
    
  finally
    Screen.Cursor := crArrow;
  end;
end;

procedure TGA1650S.bbt_deleteClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
     ShowMessage('삭제할 내용이 없습니다 !');
     Exit;
   end;

   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet1.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
           CDSet1.Delete;
      end;
   end;
end;

procedure TGA1650S.FormShow(Sender: TObject);
begin
//클라이언트 데이터셋을 활성화한다.
   ed_NAME.SetFocus ;
end;

procedure TGA1650S.bbt_printClick(Sender: TObject);
begin
   if CDSet3.IsEmpty then
   begin
     ShowMessage('출력할 내용이 없습니다 !');
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;
     GA8120R := TGA8120R.create(Application);
     GA8120R.QuickRep1.PreviewInitialState := wsMaximized;
     GA8120R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
     GADMCOS.CDSet_Sysdate.Active := False;

     if (Sender as TBitBtn).Tag = 1 then
     begin
       Screen.Cursor := crDefault ;//모래시계끝
       GA8120R.QuickRep1.Preview;
       GA8120R.Free;
     end
     else if (Sender as TBitBtn).Tag = 2 then
     begin
       GA8120R.QuickRep1.Print;
       GA8120R.Free;
     end;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA1650S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) then
   begin
     if (Length(Trim(ed_NAME.Text)) = 0) then
     begin
       ShowMessage('대상자를 입력하십시오.!');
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
          bbt_findClick(Sender);
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
          ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
          bbt_findClick(Sender);
       end;

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA1650S.dbgd_Family2KeyPress(Sender: TObject; var Key: Char);
var
  sString : String;
begin
   if Key = #13 then
   begin
     Try
       Screen.Cursor := crHourGlass;

       //대상자2
       if (dbgd_Family2.SelectedIndex = 0) and (Length(dbgd_Family2.Fields[0].AsString) > 0) then
       begin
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
                   +'WHERE NM LIKE ''' + Trim(dbgd_Family2.Fields[0].AsString)+'%'''
                   +'   OR ID LIKE ''' + Trim(dbgd_Family2.Fields[0].AsString)+'%''';
       end
       else if (dbgd_Family2.SelectedIndex = 1) and (Length(dbgd_Family2.Fields[1].AsString) > 1) then
       begin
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
                   +'WHERE NM LIKE ''' + Trim(dbgd_Family2.Fields[1].AsString)+'%''';
       end
       else
       begin
          SendMessage(dbgd_Family2.Handle,WM_KEYDOWN,VK_TAB,0);
          exit;
       end;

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
          CDSet1.FieldByName('ID2').Value  := GA1001S.CDSetnm.FieldByName('ID').AsString;
          CDSet1.FieldByName('NM2').Value := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
//          bbt_findClick(Sender);
          Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
          CDSet1.FieldByName('ID2').Value := GA1001S.CDSetnm.FieldByName('ID').AsString;
          CDSet1.FieldByName('NM2').Value := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
//          bbt_findClick(Sender);
       end;

       CDSetnm2.Close;
       CDSetnm2.SQL.Clear;

       sString := ' SELECT * FROM GAINSAMT '
                 +' WHERE ID = ''' + CDSet1.FieldByName('ID2').Value + ''' ';

       CDSetnm2.SQL.Text := sString;
       CDSetnm2.Open;

       CDSet1.FieldByName('NM2').Value         := CDSetnm2.FieldByName('NM').Value;
       CDSet1.FieldByName('DEPT_CD2').Value    := CDSetnm2.FieldByName('DEPT_CD').Value;
       CDSet1.FieldByName('JOBTYPE_CD2').Value := CDSetnm2.FieldByName('JOBTYPE_CD').Value;

       dbgd_Family2.SelectedIndex := 4;
       dbgd_Family2.SetFocus;

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA1650S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  if (CDSetnm.Active = False) or (CDSetnm.IsEmpty) then
  begin
    ShowMessage('개인번호를 조회하세요 !');
    CDSet1.Cancel;
    Exit;
  end;
end;

procedure TGA1650S.rg_1Click(Sender: TObject);
var
  sString : String;
begin
  if (rg_1.ItemIndex = 0) and (Length(Trim(ed_ID.Text)) = 0) then
  begin
    ShowMessage('대상자를 조회하십시오. !');
    Exit;
  end;

  try
    Screen.Cursor := crSqlWait;

    CDSet3.Close;
    CDSet3.SQL.Clear;

    sString := ' SELECT                       '
              +'    C.ID	        ID,         '
              +'    A.DEPT_CD	    DEPT_CD,    '
              +'    A.JOBTYPE_CD	JOBTYPE_CD, '
              +'    A.NM		      NM,         '
              +'    C.REM	        REM,        '
              +'    C.ID2	        ID2,        '
              +'    B.DEPT_CD	    DEPT_CD2,   '
              +'    B.JOBTYPE_CD	JOBTYPE_CD2,'
              +'    B.NM		      NM2,        '
              +'    C.REM2	      REM2,       '
              +'    C.FAMILY_CD	  FAMILY_CD   '
              +' FROM GAINSAMT A, GAINSAMT B, '
              +' (                            '
              +'   SELECT *                   '
              +'   FROM GAFAML2T ';
    if rg_1.ItemIndex = 0 then
      sString := sString +' WHERE ID = ''' + Trim(ed_ID.Text) + ''' OR ID2 = ''' + Trim(ed_ID.Text) + ''' ';

    sString := sString +' ) C ';
    sString := sString +' WHERE A.ID = C.ID ';
    sString := sString +' AND B.ID = C.ID2';

    CDSet3.SQL.Text := sString;
    CDSet3.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1650S.CDSet1BeforePost(DataSet: TDataSet);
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
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAFAML2T')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAFAML2T');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1650S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crSqlWait;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAFAML2T');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1650S.bbt_inputClick(Sender: TObject);
begin
  if CDSetnm.IsEmpty then
  begin
    ShowMessage('대상자를 조회 하십시오. !');
    CDSet1.Cancel;
    Exit;
  end;
  
  CDSet1.Append;
  dbgd_Family2.SetFocus;
  dbgd_Family2.SelectedIndex := 0;
end;


procedure TGA1650S.CDSet1NewRecord(DataSet: TDataSet);
begin
  //CDSet1.FieldByName('ID').AsString      := CDSetnm.FieldByName('ID').AsString;
  //CDSet1.FieldByName('NM').Value         := CDSetnm.FieldByName('NM').Value;
  //CDSet1.FieldByName('DEPT_CD').Value    := CDSetnm.FieldByName('DEPT_CD').Value;
  //CDSet1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value;
end;

procedure TGA1650S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
    ed_ID.Clear;
end;

end.


