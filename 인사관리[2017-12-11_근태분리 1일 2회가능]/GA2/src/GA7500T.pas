//------------------------------------------------------------------------------
// 프로그램명 : 전공의수료대장관리(GA7500S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA7500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Spin, Mask, DBGrids, Db,Variants,
  DBClient, DBCtrls, ComCtrls, ADODB, Excels;

type
  TGA7500S = class(TForm)
    DS1: TDataSource;
    RG1: TRadioGroup;
    SpEd_yr: TSpinEdit;
    SpEd_certi_no: TSpinEdit;
    Ed_id1: TEdit;
    Ed_nm: TEdit;
    MEd_ssn: TMaskEdit;
    SpEd_certi_no2: TSpinEdit;
    Panel3: TPanel;
    CBx_sbjt: TComboBox;
    DBGrid1: TDBGrid;
    DBLCBox050: TDBLookupComboBox;
    Panel5: TPanel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Lu_TRA_SBJT: TStringField;
    CDSetChk: TADOQuery;
    CDSetnm: TADOQuery;
    CDSetChkCERTI_NO: TStringField;
    CDSetChkTRA_SBJT: TStringField;
    CDSetChkTRA_CNT: TStringField;
    CDSetChkTRA_FIELD: TStringField;
    CDSetChkREGIT_NO: TStringField;
    CDSetChkID: TStringField;
    CDSetChkNM: TStringField;
    CDSetChkSSN: TStringField;
    CDSetChkDOCT_NO: TStringField;
    CDSetChkPRO_NO: TStringField;
    CDSetChkGIV_DTE: TStringField;
    CDSetChkTRA_SDTE: TStringField;
    CDSetChkTRA_EDTE: TStringField;
    CDSetChkEDIT_DTE: TStringField;
    CDSetChkEDIT_ID: TStringField;
    Panel1: TPanel;
    bbt_find: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    Label5: TLabel;
    ed_NAME: TEdit;
    ed_ID: TEdit;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    Panel2: TPanel;
    CDSet1CERTI_NO: TStringField;
    CDSet1TRA_SBJT: TStringField;
    CDSet1TRA_FIELD: TStringField;
    CDSet1REGIT_NO: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1DOCT_NO: TStringField;
    CDSet1PRO_NO: TStringField;
    CDSet1GIV_DTE: TStringField;
    CDSet1TRA_SDTE: TStringField;
    CDSet1TRA_EDTE: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1TRA_CNT: TStringField;
    ed_DOCT_NO: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure Ed_id1Enter(Sender: TObject);
    procedure Ed_nmEnter(Sender: TObject);
    procedure MEd_ssnEnter(Sender: TObject);
    procedure SpEd_yrEnter(Sender: TObject);
    procedure SpEd_certi_noEnter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1AfterPost(DataSet: TDataSet);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure DBGrid1ColEnter(Sender: TObject);
    procedure CDSet1BeforeEdit(DataSet: TDataSet);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSetChkAfterOpen(DataSet: TDataSet);
    procedure SpEd_certi_no2Exit(Sender: TObject);
    procedure SpEd_certi_noExit(Sender: TObject);
    procedure CBx_sbjtEnter(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure DBLCBox050KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox050Enter(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure Ed_id1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_NAMEChange(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn_EXCELClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    st_LicenCd : TStringList;

  public
    { Public declarations }
  end;

var
  GA7500S: TGA7500S;

implementation

uses
    GA1000T,
    GA1001T,
    GA7501T,
    GA7500B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7500S := nil;
   Action := caFree;
end;

procedure TGA7500S.bbt_closeClick(Sender: TObject);
begin
   GA7500S.Close;
//   GA7500S.Free;
end;

procedure TGA7500S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet050.Active := False;
    GADMCOS.CDSet050.Active := True;

    Ed_id1.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7500S.Ed_id1Enter(Sender: TObject);
begin
   RG1.ItemIndex := 0;
end;

procedure TGA7500S.Ed_nmEnter(Sender: TObject);
begin
   RG1.ItemIndex := 1;
end;

procedure TGA7500S.MEd_ssnEnter(Sender: TObject);
begin
   RG1.ItemIndex := 2;
end;

procedure TGA7500S.SpEd_yrEnter(Sender: TObject);
begin
   RG1.ItemIndex := 3;
end;

procedure TGA7500S.SpEd_certi_noEnter(Sender: TObject);
begin
   RG1.ItemIndex := 4;
end;

procedure TGA7500S.bbt_findClick(Sender: TObject);
var
  sString : String;
  sSSN,sID,sNM,sCERTI_NO_FROM,sCERTI_NO_TO,sTRA_SBJT,sYR : String;
begin
     sSSN := '';
     sID := '';
     sNM := '';
     sCERTI_NO_FROM := '0';
     sCERTI_NO_TO := '99999999';
     sTRA_SBJT := '';
     sYR := '';

   case RG1.ItemIndex of
    //개인번호별
    0: begin
(*         if Trim(Ed_id1.Text) = '' then
         begin
            ShowMessage('개인번호를 입력하세요');
            Ed_id1.SetFocus;
            Screen.Cursor := crDefault;
            Exit;
         end;
*)         sID := Trim(Ed_id1.Text);
       end;
    //성명별
    1: begin
(*         if Trim(Ed_nm.Text) = '' then
         begin
            ShowMessage('성명을 입력하세요');
            Ed_nm.SetFocus;
            Screen.Cursor := crDefault;
            Exit;
         end;
*)         sNM  := Trim(Ed_nm.Text) + '%';
       end;
    //주민번호별
    2: begin
(*         if Trim(MEd_ssn.Text) = '' then
         begin
            ShowMessage('주민등록번호를 입력하세요');
            MEd_ssn.SetFocus;
            Screen.Cursor := crDefault;
            Exit;
         end;
*)         sSSN := Trim(MEd_ssn.Text)+ '%';
       end;
    //조회년도별
    3: sYR := IntToStr(SpEd_yr.Value);
    //증서번호별
    4: begin
         sCERTI_NO_FROM  := SpEd_certi_no.Text;
         sCERTI_NO_TO    := SpEd_certi_no2.Text;
       end;
    //수련과목별
    5: sTRA_SBJT         := DBLCBox050.KeyValue;
   end;

   //---------------------------------------------------------------------------
   //	RPC Name	: gaa_sel_GAFINSHT01					|
   //	Description	: 수료대장테이블을 조회한다.				|
   //	Relational Table: GAFINSHT						|
   //---------------------------------------------------------------------------
   Try
     Screen.Cursor := crHourGlass;

     With CDSet1 do
     begin
       Sql.Clear;
       sString := ' SELECT * FROM GAFINSHT  '
                 +' WHERE  1   =   1        ';
                 
       if Trim(sCERTI_NO_FROM) <> '' then
         sString := sString + ' AND CERTI_NO >= ''' + sCERTI_NO_FROM + ''' ';
       if Trim(sCERTI_NO_TO) <> '' then
         sString := sString + ' AND CERTI_NO <= ''' + sCERTI_NO_TO + ''' ';
       if Trim(sID) <> '' then
         sString := sString + ' AND ID = ''' + sID + ''' ';
       if Trim(sSSN) <> '' then
         sString := sString + ' AND SSN LIKE ''' + sSSN + ''' ';
       if Trim(sYR) <> '' then
         sString := sString + ' AND SUBSTRING(GIV_DTE,1,4) = ''' + sYR + ''' ';
       if Trim(sTRA_SBJT) <> '' then
         sString := sString + ' AND TRA_SBJT = ''' + sTRA_SBJT + ''' ';
       if Trim(sNM) <> '' then
         sString := sString + ' AND NM	LIKE ''' + sNM + ''' ';

       sString := sString + ' ORDER BY CONVERT(INTEGER, CERTI_NO)';
       Sql.Text := sString;
       Open;
     end;

   if ( CDSet1.IsEmpty ) then
   begin
     ShowMessage('조회결과가 없습니다.');
     Screen.Cursor := crDefault;
     Exit;
   end;

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA7500S.bbt_saveClick(Sender: TObject);
begin
  if (CDSet1.State in [dsInsert, dsEdit]) then
  begin
    CDSet1.Post;
    ShowMessage('저장하였습니다. !');
  end;

end;

procedure TGA7500S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하십시요 !');
    Exit;
  end;

  if Trim(ed_ID.Text) = '' then
  begin
    ShowMessage('성명을 입력한 후 Enter 키를 누르십시오. !');
    ed_NAME.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    if ed_ID.Text <> '' then
    begin
      with CDSetnm do
      begin
        Sql.Clear;
        Sql.Add(' SELECT ID,NM,SSN FROM GAINSAMT ');
        Sql.Add(' WHERE ID = :ID');
        Parameters.ParamByName('ID').Value := ed_ID.Text;
        Open;

        if RecordCount > 0 then
        begin
          CDSet1.Append;
          CDSet1.FieldByName('ID').Value  := CDSetnm.FieldByName('ID').AsString;
          CDSet1.FieldByName('NM').Value  := CDSetnm.FieldByName('NM').AsString;
          CDSet1.FieldByName('SSN').Value := CDSetnm.FieldByName('SSN').AsString;
          ed_NAME.Clear;
          DBGrid1.SelectedIndex := 0 ;
          DBGrid1.SetFocus;
        end
      end;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7500S.bbt_deleteClick(Sender: TObject);
begin
  if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
  begin
    case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
      mrYes :
      begin
        iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAFINSHT');
        if iResult = 'OK' then CDset1.Delete;
      end;
    end;
  end;
end;

procedure TGA7500S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
    begin
      if Trim(CDSet1.FieldByName('CERTI_NO').AsString) = '' then
      begin
        ShowMessage('증서번호를 입력하세요.');
        CDSet1.FieldByName('CERTI_NO').FocusControl;
        abort;
        Exit;
      end;
      
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAFINSHT');
    end
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAFINSHT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7500S.CDSet1AfterPost(DataSet: TDataSet);
begin
   DBGrid1.Fields[0].ReadOnly := True;
end;

procedure TGA7500S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   DBGrid1.Fields[0].ReadOnly := False;
   CDSet1.FieldByName('CERTI_NO').FocusControl;
end;

procedure TGA7500S.DBGrid1ColEnter(Sender: TObject);
begin
   if DBGrid1.SelectedField.Index in [5,6] then
   begin
     if Trim(CDSet1.FieldByName('ID').AsString) = '' then
       Exit;
     if Length(CDSet1.FieldByName('ID').Value) = 5 then
     begin
        CDSet1.FieldByName('DOCT_NO').FocusControl;
     end;
   end;
end;

procedure TGA7500S.CDSet1BeforeEdit(DataSet: TDataSet);
begin
  try
   if CDSet1.State  <> dsInsert then
     DBGrid1.Fields[0].ReadOnly := True
   else
   begin
     DBGrid1.Fields[0].ReadOnly := False;
   end;
  Except
    Abort;
    ShowMessage('증서번호를 변경할 수 없습니다.');
  end;

end;

procedure TGA7500S.CDSet1AfterInsert(DataSet: TDataSet);
begin
   //추가작업시 초기값을 입력한다.
   CDSet1.FieldByName('EDIT_ID').Value := sUserID; // 수정자의 ID
   CDSet1.FieldByName('CERTI_NO').FocusControl;
end;

procedure TGA7500S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if ( State in [dsInsert, dsEdit]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
            mrYes   : Post;
            mrCancel: CanClose := False;
         end;

   if GADMCOS.CDSet050.Active = True then GADMCOS.CDSet050.Active := False;
end;

procedure TGA7500S.CDSet1AfterOpen(DataSet: TDataSet);
begin
   DBGrid1.Fields[0].ReadOnly := True;
end;

procedure TGA7500S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   CDSet1.FieldByName('EDIT_ID').Value :=  sUserID; // 수정자의 ID
end;

procedure TGA7500S.bbt_printClick(Sender: TObject);
begin
   if (CDSet1.Active = False) or (CDSet1.RecordCount < 1) then
   begin
      ShowMessage('조회를 먼저 하십시요.');
      Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     GA7500R := TGA7500R.create(Application);
     GA7500R.QuickRep1.PreviewInitialState := wsMaximized;
     
     Screen.Cursor := crDefault ;//모래시계끝
     GA7500R.QuickRep1.preview;
     GA7500R.Close;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA7500S.CDSetChkAfterOpen(DataSet: TDataSet);
Var
  sSUBJECT : string;
begin
  sSUBJECT := '';

  CDSetChk.First;
  while Not CDSetChk.EOF do
  begin
     if CDSetChk.FieldByName('TRA_SBJT').AsString <> sSUBJECT then
     begin
       sSUBJECT := CDSetChk.FieldByName('TRA_SBJT').AsString;
       CBx_sbjt.Items.Add(sSUBJECT);
     end;
     CDSetChk.Next;
  end;

  CBx_sbjt.ItemIndex := 0;
  CDSetChk.First;
end;

procedure TGA7500S.SpEd_certi_no2Exit(Sender: TObject);
begin
  if SpEd_certi_no.Value > SpEd_certi_no2.Value then
    SpEd_certi_no2.Value := SpEd_certi_no.Value;

end;

procedure TGA7500S.SpEd_certi_noExit(Sender: TObject);
begin
  if SpEd_certi_no.Value > SpEd_certi_no2.Value then
     SpEd_certi_no2.Value := SpEd_certi_no.Value;
end;

procedure TGA7500S.CBx_sbjtEnter(Sender: TObject);
begin
   RG1.ItemIndex := 5;
end;

procedure TGA7500S.CDSet1NewRecord(DataSet: TDataSet);
begin
   DBGrid1.SelectedIndex := 0 ;
end;

procedure TGA7500S.DBLCBox050KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox050.KeyValue := '';
end;

procedure TGA7500S.DBLCBox050Enter(Sender: TObject);
begin
   RG1.ItemIndex := 5;
end;

procedure TGA7500S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGA7500S.Ed_id1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = vK_Return) then
    bbt_findClick(Sender);
end;

procedure TGA7500S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
    ed_ID.Clear;
end;

procedure TGA7500S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if (Key = VK_Return) then
   begin
     if (Length(Trim(ed_NAME.Text)) = 0) then
     begin
       ShowMessage('성명을 입력한 후 Enter 키를 누르십시오.');
       ed_NAME.SetFocus;
       exit;
     end;

     Try
       Screen.Cursor  := crHourGlass;

       //----------------------------------------------------------------------
       // Description	: 직원뷰를 조회한다
       // Relational Table: GAINSAMV
       //----------------------------------------------------------------------
       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT ID, NM, SSN, JOBTYPE_CD, POSRK_CD, DEPT_CD, RET_DTE '
                 +' FROM GAINSABT '
                 +' WHERE NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
                 +' AND JOBTYPE_CD = ''16'' '
                 +' AND POSRK_CD IN (''22'', ''23'', ''24'', ''25'') '
                 +' UNION '
                 +' SELECT ID, NM, SSN, JOBTYPE_CD, POSRK_CD, DEPT_CD, RET_DTE '
                 +' FROM GAINSAMT '
                 +' WHERE NM LIKE ''' + Trim(ed_NAME.Text) + '%'''
                 +' AND JOBTYPE_CD = ''16'' '
                 +' AND POSRK_CD IN (''22'', ''23'', ''24'', ''25'')';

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
         bbt_inputClick(Sender);
         Exit;
       end;
       //동명이인이 있을 경우 화면을 띄운다
       if GA1001S.ShowModal = mrOk then
       begin
         ed_ID.Text   := GA1001S.CDSetnm.FieldByName('ID').AsString;
         ed_NAME.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
         GA1001S.Free;
         bbt_inputClick(Sender);
         Exit;
       end;

     finally
       Screen.Cursor  := crDefault;
     end;
   end;
end;

procedure TGA7500S.btn_EXCELClick(Sender: TObject);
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
          if (Fields[iCol].tag <> 0) and (Fields[iCol].tag <> 0) then
          begin
            Continue;
          end;
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 0) and (Fields[iCol].tag <> 0) then
          begin
            Continue;
          end;

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

          Inc(Cnt);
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

procedure TGA7500S.Button1Click(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  if DBGrid1.Fields[4].AsString = '' then
    ShowMessage('개인번호를 확인하십시오. !');

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화
      GA1000S.ed_ID.Text   := CDSet1.FieldByName('ID').AsString;
      GA1000S.dbed_NM.Text := CDSet1.FieldByName('NM').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text   := CDSet1.FieldByName('ID').AsString;
      GA1000S.dbed_NM.Text := CDSet1.FieldByName('NM').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7500S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  if CDSet1.FieldByName('ID').AsString = '' then
  begin
    ShowMessage('개인번호를 확인하십시오. !');
    exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    GA7501S := TGA7501S.Create(Self);

    GA7501S.CDSet1.SQL.Clear;
    GA7501S.lbl_ID.Caption       := CDSet1.FieldByName('ID').AsString;
    GA7501S.lbl_NAME.Caption     := CDSet1.FieldByName('NM').AsString;
    GA7501S.lbl_REGIT_NO.Caption := CDSet1.FieldByName('REGIT_NO').AsString;
    GA7501S.CDSetnm.SQL.Text := 'SELECT *  FROM GAINSAMT WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' ';
    GA7501S.CDSetnm.Open;
    GA7501S.CDSet1.SQL.Text  := 'SELECT *  FROM GAQULICT WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' ';
    GA7501S.CDSet1.Open;

    GA7501S.ShowModal;

    GA7501S.Free;

  finally
    Screen.Cursor := crDefault;
  end;

end;

end.
