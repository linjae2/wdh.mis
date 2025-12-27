//------------------------------------------------------------------------------
// 프로그램명 : 채용면접실기위원관리(GA2100S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, Grids, DBGrids, Buttons, ExtCtrls, Mask, Db, DBCtrls, Variants, ADODB;

type
  TGA2100S = class(TForm)
    Panel3: TPanel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    SpinYr: TSpinEdit;
    SpinWorkAt: TSpinEdit;
    EditId1: TEdit;
    EditNm1: TEdit;
    EditId2: TEdit;
    EditNm2: TEdit;
    EditId3: TEdit;
    EditNm3: TEdit;
    EditId4: TEdit;
    EditNm4: TEdit;
    EditId5: TEdit;
    EditNm5: TEdit;
    EditId6: TEdit;
    EditNm6: TEdit;
    Label10: TLabel;
    DBLCBoxJob: TDBLookupComboBox;
    Label1: TLabel;
    DBLCBoxField: TDBLookupComboBox;
    Label11: TLabel;
    DBLCBoxPos: TDBLookupComboBox;
    DS1: TDataSource;
    DS2: TDataSource;
    DBGrid2: TDBGrid;
    Label7: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    EditSId1: TEdit;
    EditSNm1: TEdit;
    EditSId4: TEdit;
    EditSNm4: TEdit;
    EditSId2: TEdit;
    EditSNm2: TEdit;
    EditSId5: TEdit;
    EditSNm5: TEdit;
    EditSId3: TEdit;
    EditSNm3: TEdit;
    EditSId6: TEdit;
    EditSNm6: TEdit;
    bbt_find: TBitBtn;
    bbt_input1: TBitBtn;
    bbt_input2: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    CDSetNm: TADOQuery;
    CDSetNmID: TStringField;
    CDSetNmNM: TStringField;
    CDSet005: TADOQuery;
    CDSet005CCD: TStringField;
    CDSet005CODEGUBN: TStringField;
    CDSet005CODNAME: TStringField;
    CDSet005ETC: TStringField;
    CDSet005SORT: TBCDField;
    CDSet005YN: TStringField;
    DS005: TDataSource;
    CDSet1: TADOQuery;
    CDSet1ID_1: TStringField;
    CDSet1ID_2: TStringField;
    CDSet1ID_3: TStringField;
    CDSet1ID_4: TStringField;
    CDSet1ID_5: TStringField;
    CDSet1ID_6: TStringField;
    CDSet1NM_1: TStringField;
    CDSet1NM_2: TStringField;
    CDSet1NM_3: TStringField;
    CDSet1NM_4: TStringField;
    CDSet1NM_5: TStringField;
    CDSet1NM_6: TStringField;
    CDSet1LuJOB: TStringField;
    CDSet1LuPOS: TStringField;
    CDSet1LuFIELD: TStringField;
    CDSet2: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1FIELD_CD: TStringField;
    CDSet1FLAG: TStringField;
    CDSet2YR: TStringField;
    CDSet2EXP_WORKAT: TBCDField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2FIELD_CD: TStringField;
    CDSet2FLAG: TStringField;
    CDSet2ID_1: TStringField;
    CDSet2ID_2: TStringField;
    CDSet2ID_3: TStringField;
    CDSet2ID_4: TStringField;
    CDSet2ID_5: TStringField;
    CDSet2ID_6: TStringField;
    CDSet2NM_1: TStringField;
    CDSet2NM_2: TStringField;
    CDSet2NM_3: TStringField;
    CDSet2NM_4: TStringField;
    CDSet2NM_5: TStringField;
    CDSet2NM_6: TStringField;
    CDSet2LuJOB: TStringField;
    CDSet2LuPOS: TStringField;
    CDSet2LuFIELD: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    Panel2: TPanel;
    bbt_clear: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure EditNm1KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_deleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure SpinYrChange(Sender: TObject);
    procedure DBGrid1Enter(Sender: TObject);
    procedure DBGrid2Enter(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure DBLCBoxJobClick(Sender: TObject);
    procedure DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_input1Click(Sender: TObject);
    procedure bbt_input2Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
    procedure CDSet2BeforeDelete(DataSet: TDataSet);
    procedure bbt_clearClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA2100S: TGA2100S;

implementation

uses
    GA1001T,
    GA8661B,
    GADMCOT,
    PCLASS2
    ;

var
  SelectedGrid : Integer;

 {$R *.DFM}

procedure TGA2100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2100S := nil;
   Action := caFree;
end;

procedure TGA2100S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2100S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSet005.Active := False;    // 채용직종만 조회
    CDSet005.Active := True;

    with GADMCOS do
    begin
      CDSet001.Active := False;
      CDSet001.Active := True;
      CDSet006.Active := False;
      CDSet006.Active := True;
      CDSet025.Active := False;
      CDSet025.Active := True;
      CDSet026.Active := False;
      CDSet026.Active := True;
    end;

    //조회버튼만 남기고 Disable시킨다.
    bbt_input1.Enabled  := False;
    bbt_input2.Enabled  := False;
    bbt_delete.Enabled := False;
    bbt_print.Enabled  := False;
    //년도에 최초 Focus를 둔다.
    SpinYr.SetFocus;

    bbt_findClick(Sender);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAPINTRT					|
    //	Description	: 실기면접시험위원테이블을 조회한다.			|
    //	Relational Table: GAPINTRT, GAINSAMT					|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString :=' SELECT A.*,     '
             +'     B.NM NM_1,  '
             +'     C.NM NM_2,  '
             +'     D.NM NM_3,  '
             +'     E.NM NM_4,  '
             +'     F.NM NM_5,  '
             +'     G.NM NM_6   '
             +' FROM GAPINTRT A, GAINSAMT B, GAINSAMT C, GAINSAMT D, GAINSAMT E, GAINSAMT F, GAINSAMT G '
             +' WHERE A.YR = ''' + SpinYr.Text + ''' '
             +' AND	A.EXP_WORKAT = ' + SpinWorkAt.Text + ' '
             +' AND A.FLAG = ''0'' '             
             +' AND	A.ID_1 *= B.ID '
             +' AND	A.ID_2 *= C.ID '
             +' AND	A.ID_3 *= D.ID '
             +' AND	A.ID_4 *= E.ID '
             +' AND	A.ID_5 *= F.ID '
             +' AND	A.ID_6 *= G.ID';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString :=' SELECT A.*,     '
             +'     B.NM NM_1,  '
             +'     C.NM NM_2,  '
             +'     D.NM NM_3,  '
             +'     E.NM NM_4,  '
             +'     F.NM NM_5,  '
             +'     G.NM NM_6   '
             +' FROM GAPINTRT A, GAINSAMT B, GAINSAMT C, GAINSAMT D, GAINSAMT E, GAINSAMT F, GAINSAMT G '
             +' WHERE A.YR = ''' + SpinYr.Text + ''' '
             +' AND	A.EXP_WORKAT = ' + SpinWorkAt.Text + ' '
             +' AND A.FLAG = ''1'' '
             +' AND	A.ID_1 *= B.ID '
             +' AND	A.ID_2 *= C.ID '
             +' AND	A.ID_3 *= D.ID '
             +' AND	A.ID_4 *= E.ID '
             +' AND	A.ID_5 *= F.ID '
             +' AND	A.ID_6 *= G.ID';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    //나머지 버튼을 Enable시킨다.
    bbt_input1.Enabled  := True;
    bbt_input2.Enabled  := True;
    bbt_delete.Enabled := True;
    bbt_print.Enabled  := True;

    if ( CDSet1.IsEmpty ) and ( CDSet2.IsEmpty ) then
      ShowMessage('데아타가 없습니다.')
    else
      DBGrid1.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.bbt_inputClick(Sender: TObject);
begin
  //직종,직급이 선택되지 않았을 경우, message를 주고 빠져나온다.
  if ( DBLCBoxJob.Text = '' ) then
  begin
    ShowMessage('직종을  선택하십시오');
    DBLCBoxJob.SetFocus;
    Exit;
  end;

  if ( DBLCBoxPos.Text = '' ) then
  begin
    ShowMessage('직급을  선택하십시오');
    DBLCBoxPos.SetFocus;
    Exit;
  end;

  //위원이 한분도 선정되지 않았을 경우, message를 주고 빠져나온다.
  if ( EditId1.Text  = '' ) and
     ( EditId2.Text  = '' ) and
     ( EditId3.Text  = '' ) and
     ( EditId4.Text  = '' ) and
     ( EditId5.Text  = '' ) and
     ( EditId6.Text  = '' ) and
     ( EditSId1.Text = '' ) and
     ( EditSId2.Text = '' ) and
     ( EditSId3.Text = '' ) and
     ( EditSId4.Text = '' ) and
     ( EditSId5.Text = '' ) and
     ( EditSId6.Text = '' ) then
  begin
    ShowMessage('위원이 한분도 선정되지 않았습니다.');
    Exit;
  end;

  //개인번호를 입력했으나 직원이 존재하는지를 확인하지 않았을 경우,
  //확인(즉, 개인번호를 입력 후, Enter를 침) 후, '추가'하도록 한다.
  //그래야 잘못된 개인번호의 추가를 막을 수 있다.
  if ( ( EditId1.Text  <> '' ) and ( EditNm1.Text  = '' ) ) or
     ( ( EditId2.Text  <> '' ) and ( EditNm2.Text  = '' ) ) or
     ( ( EditId3.Text  <> '' ) and ( EditNm3.Text  = '' ) ) or
     ( ( EditId4.Text  <> '' ) and ( EditNm4.Text  = '' ) ) or
     ( ( EditId5.Text  <> '' ) and ( EditNm5.Text  = '' ) ) or
     ( ( EditId6.Text  <> '' ) and ( EditNm6.Text  = '' ) ) or
     ( ( EditSId1.Text <> '' ) and ( EditSNm1.Text = '' ) ) or
     ( ( EditSId2.Text <> '' ) and ( EditSNm2.Text = '' ) ) or
     ( ( EditSId3.Text <> '' ) and ( EditSNm3.Text = '' ) ) or
     ( ( EditSId4.Text <> '' ) and ( EditSNm4.Text = '' ) ) or
     ( ( EditSId5.Text <> '' ) and ( EditSNm5.Text = '' ) ) or
     ( ( EditSId6.Text <> '' ) and ( EditSNm6.Text = '' ) ) then
  begin
    ShowMessage('위원의 성명을 확인하세요');
    Exit;
  end;

//추가하려는 레코드의 Key값을 조사하여 이미 존재하는 것이면 수정할 것인지
//물어본다. 만약 Yes로 대답하면 기 존재하는 데이타를 지워버린다. (이후에
//새로운 값을 저장할 수 있도록)
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

     //동일 학교명이 존재하는지 첵크
    CDSet1.First;
    CDSet1.DisableControls;

    while not CDSet1.EOF do
    begin
       if CDSet1.Locate('LuJOB', DBLCBoxJob.Text, []) then
       begin
         if CDSet1.Locate('LuFIELD', DBLCBoxField.Text, []) then
         begin
           if CDSet1.Locate('LuPOS', DBLCBoxPos.Text, [])    then
           begin
             case MessageDlg('해당 직종, 분야, 직급에 이미 선정된 면접위원이 존재합니다.' + #13 + '수정하시겠습니까?',
                          mtconfirmation, [mbYes, mbNo], 0) of
               mrYes :
                  CDset1.Delete;
               mrNo  : Exit;
             end;
           end;
         end;
       end;

       CDSet1.Next;
    end;

    CDSet1.EnableControls;

    CDSet2.First;
    CDSet2.DisableControls;

    while not CDSet2.EOF do
    begin
       if CDSet2.Locate('LuJOB', DBLCBoxJob.Text, []) then
       begin
         if CDSet2.Locate('LuFIELD', DBLCBoxField.Text, []) then
         begin
           if CDSet2.Locate('LuPOS', DBLCBoxPos.Text, [])    then
           begin
             case MessageDlg('해당 직종, 분야, 직급에 이미 선정된 면접위원이 존재합니다.' + #13 + '수정하시겠습니까?',
                          mtconfirmation, [mbYes, mbNo], 0) of
               mrYes :
                  CDset1.Delete;
               mrNo  : Exit;
             end;
           end;
         end;
       end;

       CDSet2.Next;
    end;
    CDSet2.EnableControls;

    //면접위원이 적어도 한명 선정되어야 CDSet1에 추가한다.
    if ( EditId1.Text  <> '' ) or
       ( EditId2.Text  <> '' ) or
       ( EditId3.Text  <> '' ) or
       ( EditId4.Text  <> '' ) or
       ( EditId5.Text  <> '' ) or
       ( EditId6.Text  <> '' ) then
    begin
      With CDSet1 do begin
        Append;
        FieldByName('YR').Value         := SpinYr.Text;
        FieldByName('EXP_WORKAT').Value := SpinWorkAt.Text;
        FieldByName('JOBTYPE_CD').Value := DBLCBoxJob.KeyValue;
        FieldByName('POSRK_CD').Value   := DBLCBoxPos.KeyValue;
        if ( DBLCBoxField.KeyValue = null ) then
           FieldByName('FIELD_CD').Value   := 'xxxx'
        else
           FieldByName('FIELD_CD').Value   := DBLCBoxField.KeyValue;
        FieldByName('FLAG').Value       := '0';
        FieldByName('ID_1').Value       := EditId1.Text;
        FieldByName('ID_2').Value       := EditId2.Text;
        FieldByName('ID_3').Value       := EditId3.Text;
        FieldByName('ID_4').Value       := EditId4.Text;
        FieldByName('ID_5').Value       := EditId5.Text;
        FieldByName('ID_6').Value       := EditId6.Text;
        FieldByName('NM_1').Value       := EditNm1.Text;
        FieldByName('NM_2').Value       := EditNm2.Text;
        FieldByName('NM_3').Value       := EditNm3.Text;
        FieldByName('NM_4').Value       := EditNm4.Text;
        FieldByName('NM_5').Value       := EditNm5.Text;
        FieldByName('NM_6').Value       := EditNm6.Text;
        Post;
      end;

      //면접위원이 적어도 한명 선정된 상태에서
      //실기위원이 적어도 한명 선정되어야 CDSet2에 추가한다.
      if ( EditSId1.Text <> '' ) or
         ( EditSId2.Text <> '' ) or
         ( EditSId3.Text <> '' ) or
         ( EditSId4.Text <> '' ) or
         ( EditSId5.Text <> '' ) or
         ( EditSId6.Text <> '' ) then
        With CDSet2 do begin
          Append;
          FieldByName('YR').Value         := SpinYr.Text;
          FieldByName('EXP_WORKAT').Value := SpinWorkAt.Text;
          FieldByName('JOBTYPE_CD').Value := DBLCBoxJob.KeyValue;
          FieldByName('POSRK_CD').Value   := DBLCBoxPos.KeyValue;
          if ( DBLCBoxField.KeyValue = null ) then
             FieldByName('FIELD_CD').Value   := 'xxxx'
          else
             FieldByName('FIELD_CD').Value   := DBLCBoxField.KeyValue;
          FieldByName('FLAG').Value       := '1';
          FieldByName('ID_1').Value       := EditSId1.Text;
          FieldByName('ID_2').Value       := EditSId2.Text;
          FieldByName('ID_3').Value       := EditSId3.Text;
          FieldByName('ID_4').Value       := EditSId4.Text;
          FieldByName('ID_5').Value       := EditSId5.Text;
          FieldByName('ID_6').Value       := EditSId6.Text;
          FieldByName('NM_1').Value       := EditSNm1.Text;
          FieldByName('NM_2').Value       := EditSNm2.Text;
          FieldByName('NM_3').Value       := EditSNm3.Text;
          FieldByName('NM_4').Value       := EditSNm4.Text;
          FieldByName('NM_5').Value       := EditSNm5.Text;
          FieldByName('NM_6').Value       := EditSNm6.Text;
          Post;
        end;
    end;

    //값을 입력한 후, 입력사항을 빈란으로 만들어 사용자가 다음 레코드를
    //추가할 수 있도록 준비한다.

    //\\\직종, 분야, 직급은 그냥 놔두는 것이 사용자에게 편의를 줄 수도 있다?
    DBLCBoxJob.KeyValue   := null;
    DBLCBoxField.KeyValue := null;
    DBLCBoxPos.KeyValue   := null;
    EditId1.Text := '';
    EditId2.Text := '';
    EditId3.Text := '';
    EditId4.Text := '';
    EditId5.Text := '';
    EditId6.Text := '';
    EditNm1.Text := '';
    EditNm2.Text := '';
    EditNm3.Text := '';
    EditNm4.Text := '';
    EditNm5.Text := '';
    EditNm6.Text := '';
    EditSId1.Text := '';
    EditSId2.Text := '';
    EditSId3.Text := '';
    EditSId4.Text := '';
    EditSId5.Text := '';
    EditSId6.Text := '';
    EditSNm1.Text := '';
    EditSNm2.Text := '';
    EditSNm3.Text := '';
    EditSNm4.Text := '';
    EditSNm5.Text := '';
    EditSNm6.Text := '';

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.bbt_deleteClick(Sender: TObject);
begin
  if SelectedGrid = 1 then
  begin
    if CDSet1.IsEmpty then Exit;

    case MessageDlg('면접위원을 정말로 삭제하시겠습니까?', mtConfirmation,
             [mbYes, mbNo], 0) of
      mrYes :
      begin
        CDset1.Delete;
        ShowMessage('삭제되었습니다');
        exit;
      end;
    end;
  end
  else if SelectedGrid = 2 then
  begin
    if CDSet2.IsEmpty then Exit;

    case MessageDlg('실기위원을 정말로 삭제하시겠습니까?', mtConfirmation,
             [mbYes, mbNo], 0) of
      mrYes :
      begin
        CDset2.Delete;
        ShowMessage('삭제되었습니다');
        exit;
      end;
    end;
  end;
end;

procedure TGA2100S.EditNm1KeyPress(Sender: TObject; var Key: Char);
var
  sString, sParam : String;
begin
  if key = #13 then
  begin
    Try
      Screen.Cursor := crHourGlass ;//모래시계시작

      //------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAINSAMT02					|
      //	Description	: 필기시험감독대상자를 직원테이블에서 조회해온다.	|
      //	Relational Table: GAINSAMT						|
      //------------------------------------------------------------------------
      sParam := (Sender as TEdit).Text;

      if (Length(Trim(sParam)) = 0) then
      begin
        ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
        (Sender as TEdit).SetFocus;
        exit;
      end;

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
                +'WHERE NM LIKE ''' + Trim(sParam)+'%''';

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
        if (Sender as TEdit).Tag = 0 then
        begin
          EditId1.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm1.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 1 then
        begin
          EditId2.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm2.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 2 then
        begin
          EditId3.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm3.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 3 then
        begin
          EditId4.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm4.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 4 then
        begin
          EditId5.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm5.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 5 then
        begin
          EditId6.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm6.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 6 then
        begin
          EditSId1.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm1.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 7 then
        begin
          EditSId2.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm2.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 8 then
        begin
          EditSId3.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm3.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 9 then
        begin
          EditSId4.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm4.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 10 then
        begin
          EditSId5.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm5.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end
        else if (Sender as TEdit).Tag = 11 then
        begin
          EditSId6.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm6.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
        end;

        GA1001S.Free;
        Exit;
      end;
      
      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        if (Sender as TEdit).Tag = 0 then
        begin
          EditId1.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm1.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditNm2.SetFocus;
        end
        else if (Sender as TEdit).Tag = 1 then
        begin
          EditId2.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm2.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditNm3.SetFocus;
        end
        else if (Sender as TEdit).Tag = 2 then
        begin
          EditId3.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm3.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditNm4.SetFocus;
        end
        else if (Sender as TEdit).Tag = 3 then
        begin
          EditId4.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm4.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditNm5.SetFocus;
        end
        else if (Sender as TEdit).Tag = 4 then
        begin
          EditId5.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm5.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditNm6.SetFocus;
        end
        else if (Sender as TEdit).Tag = 5 then
        begin
          EditId6.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditNm6.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          bbt_input1.SetFocus;
        end
        else if (Sender as TEdit).Tag = 6 then
        begin
          EditSId1.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm1.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditSNm2.SetFocus;
        end
        else if (Sender as TEdit).Tag = 7 then
        begin
          EditSId2.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm2.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditSNm3.SetFocus;
        end
        else if (Sender as TEdit).Tag = 8 then
        begin
          EditSId3.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm3.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditSNm4.SetFocus;
        end
        else if (Sender as TEdit).Tag = 9 then
        begin
          EditSId4.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm4.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditSNm5.SetFocus;
        end
        else if (Sender as TEdit).Tag = 10 then
        begin
          EditSId5.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm5.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          EditSNm6.SetFocus;
        end
        else if (Sender as TEdit).Tag = 11 then
        begin
          EditSId6.Text := GA1001S.CDSetNm.FieldByName('ID').Value;
          EditSNm6.Text := GA1001S.CDSetNm.FieldByName('NM').Value;
          bbt_input2.SetFocus;
        end;

        GA1001S.Free;
      end;

      (Sender as TEdit).SetFocus;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA2100S.SpinYrChange(Sender: TObject);
begin
  //년도가 바뀌면 Grid를 빈란으로 초기화한다.
  CDSet1.Active := False;
  CDSet2.Active := False;
  //조회버튼만 남기고 Disable시킨다.
  bbt_input1.Enabled  := False;
  bbt_input2.Enabled  := False;
  bbt_delete.Enabled := False;
  bbt_print.Enabled  := False;

end;

procedure TGA2100S.DBGrid1Enter(Sender: TObject);
begin
  SelectedGrid := 1;
end;

procedure TGA2100S.DBGrid2Enter(Sender: TObject);
begin
  SelectedGrid := 2;
end;

procedure TGA2100S.bbt_printClick(Sender: TObject);
begin
  if ( CDSet1.IsEmpty ) and ( CDSet2.IsEmpty ) then Exit;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8661R := TGA8661R.create(Application);
    //화면에 있는 데이타를 미리보기에서 볼수 있도록
    //리포트의 타이틀에 들어갈 년도를 넘겨준다.
    GA8661R.QRLabelYr.Caption     := SpinYr.Text;
    GA8661R.QRLabelWorkAt.Caption := SpinWorkAt.Text;

    Screen.Cursor := crDefault;
    GA8661R.QuickRep1.preview;
    GA8661R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.DBLCBoxJobClick(Sender: TObject);
var
   sKeyValue : String;
begin
   if (DBLCBoxJob.KeyValue <> null) then
   begin
      //클라이언트 데이터셋을 초기화하기 위해 닫는다.
      GADMCOS.CDSet0507.Active := False;
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBoxJob.KeyValue;
      //직종에 대한직급만 선택한다.
      GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
      GADMCOS.CDSet0507.Filtered := True;
      GADMCOS.CDSet0507.Active := True;
   end;
end;

procedure TGA2100S.DBLCBoxFieldKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBoxField.KeyValue := '';
end;

procedure TGA2100S.bbt_input1Click(Sender: TObject);
begin
  //직종,직급이 선택되지 않았을 경우, message를 주고 빠져나온다.
  if ( DBLCBoxJob.Text = '' ) then
  begin
    ShowMessage('직종을  선택하십시오');
    DBLCBoxJob.SetFocus;
    Exit;
  end;

  if ( DBLCBoxPos.Text = '' ) then
  begin
    ShowMessage('직급을  선택하십시오');
    DBLCBoxPos.SetFocus;
    Exit;
  end;

  //위원이 한분도 선정되지 않았을 경우, message를 주고 빠져나온다.
  if ( EditId1.Text  = '' ) and
     ( EditId2.Text  = '' ) and
     ( EditId3.Text  = '' ) and
     ( EditId4.Text  = '' ) and
     ( EditId5.Text  = '' ) and
     ( EditId6.Text  = '' ) then
  begin
    ShowMessage('위원이 한분도 선정되지 않았습니다.');
    Exit;
  end;

  //개인번호를 입력했으나 직원이 존재하는지를 확인하지 않았을 경우,
  //확인(즉, 개인번호를 입력 후, Enter를 침) 후, '추가'하도록 한다.
  //그래야 잘못된 개인번호의 추가를 막을 수 있다.
  if ( ( EditId1.Text  <> '' ) and ( EditNm1.Text  = '' ) ) or
     ( ( EditId2.Text  <> '' ) and ( EditNm2.Text  = '' ) ) or
     ( ( EditId3.Text  <> '' ) and ( EditNm3.Text  = '' ) ) or
     ( ( EditId4.Text  <> '' ) and ( EditNm4.Text  = '' ) ) or
     ( ( EditId5.Text  <> '' ) and ( EditNm5.Text  = '' ) ) or
     ( ( EditId6.Text  <> '' ) and ( EditNm6.Text  = '' ) ) then
  begin
    ShowMessage('위원의 성명을 확인하세요');
    Exit;
  end;

//추가하려는 레코드의 Key값을 조사하여 이미 존재하는 것이면 수정할 것인지
//물어본다. 만약 Yes로 대답하면 기 존재하는 데이타를 지워버린다. (이후에
//새로운 값을 저장할 수 있도록)
  Try
    Screen.Cursor := crHourGlass ;

    CDSet1.First;
    CDSet1.DisableControls;

    while not CDSet1.EOF do
    begin
       if ( CDSet1.FieldByName('LuJOB').AsString = DBLCBoxJob.Text ) then
       begin
         if Length(CDSet1.FieldByName('LuFIELD').AsString) = 0 then
         begin
           if ( CDSet1.FieldByName('LuPOS').AsString = DBLCBoxPos.Text ) then
           begin
             case MessageDlg('해당 직종, 분야, 직급에 이미 선정된 면접위원이 존재합니다.' + #13 + '수정하시겠습니까?',
                          mtconfirmation, [mbYes, mbNo], 0) of
               mrYes :
                  CDset1.Delete;
               mrNo  : Exit;
             end;
           end;
         end
         else
         begin
           if ( CDSet1.FieldByName('LuPOS').AsString = DBLCBoxPos.Text ) then
           begin
             case MessageDlg('해당 직종, 분야, 직급에 이미 선정된 면접위원이 존재합니다.' + #13 + '수정하시겠습니까?',
                          mtconfirmation, [mbYes, mbNo], 0) of
               mrYes :
                  CDset1.Delete;
               mrNo  : Exit;
             end;
           end;
         end;
       end;

       CDSet1.Next;
    end;

    CDSet1.EnableControls;

    //면접위원이 적어도 한명 선정되어야 CDSet1에 추가한다.
    if ( EditId1.Text  <> '' ) or
       ( EditId2.Text  <> '' ) or
       ( EditId3.Text  <> '' ) or
       ( EditId4.Text  <> '' ) or
       ( EditId5.Text  <> '' ) or
       ( EditId6.Text  <> '' ) then
    begin
      With CDSet1 do begin
        Append;
        FieldByName('YR').Value         := SpinYr.Text;
        FieldByName('EXP_WORKAT').Value := SpinWorkAt.Text;
        FieldByName('JOBTYPE_CD').Value := DBLCBoxJob.KeyValue;
        FieldByName('POSRK_CD').Value   := DBLCBoxPos.KeyValue;
        if ( DBLCBoxField.KeyValue = null ) then
           FieldByName('FIELD_CD').Value   := 'xxxx'  //분야가 없을때
        else
           FieldByName('FIELD_CD').Value   := DBLCBoxField.KeyValue;
        FieldByName('FLAG').Value       := '0';    //면접위원
        FieldByName('ID_1').Value       := EditId1.Text;
        FieldByName('ID_2').Value       := EditId2.Text;
        FieldByName('ID_3').Value       := EditId3.Text;
        FieldByName('ID_4').Value       := EditId4.Text;
        FieldByName('ID_5').Value       := EditId5.Text;
        FieldByName('ID_6').Value       := EditId6.Text;
        FieldByName('NM_1').Value       := EditNm1.Text;
        FieldByName('NM_2').Value       := EditNm2.Text;
        FieldByName('NM_3').Value       := EditNm3.Text;
        FieldByName('NM_4').Value       := EditNm4.Text;
        FieldByName('NM_5').Value       := EditNm5.Text;
        FieldByName('NM_6').Value       := EditNm6.Text;
        Post;
      end;
    end;

    bbt_findClick(Sender);

  //값을 입력한 후, 입력사항을 빈란으로 만들어 사용자가 다음 레코드를
  //추가할 수 있도록 준비한다.
    EditId1.Text := '';
    EditId2.Text := '';
    EditId3.Text := '';
    EditId4.Text := '';
    EditId5.Text := '';
    EditId6.Text := '';
    EditNm1.Text := '';
    EditNm2.Text := '';
    EditNm3.Text := '';
    EditNm4.Text := '';
    EditNm5.Text := '';
    EditNm6.Text := '';

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.bbt_input2Click(Sender: TObject);
begin
  //직종,직급이 선택되지 않았을 경우, message를 주고 빠져나온다.
  if ( DBLCBoxJob.Text = '' ) then
  begin
    ShowMessage('직종을  선택하십시오');
    DBLCBoxJob.SetFocus;
    Exit;
  end;

  if ( DBLCBoxPos.Text = '' ) then
  begin
    ShowMessage('직급을  선택하십시오');
    DBLCBoxPos.SetFocus;
    Exit;
  end;

  //위원이 한분도 선정되지 않았을 경우, message를 주고 빠져나온다.
  if ( EditSId1.Text = '' ) and
     ( EditSId2.Text = '' ) and
     ( EditSId3.Text = '' ) and
     ( EditSId4.Text = '' ) and
     ( EditSId5.Text = '' ) and
     ( EditSId6.Text = '' ) then
  begin
    ShowMessage('위원이 한분도 선정되지 않았습니다.');
    Exit;
  end;

  //개인번호를 입력했으나 직원이 존재하는지를 확인하지 않았을 경우,
  //확인(즉, 개인번호를 입력 후, Enter를 침) 후, '추가'하도록 한다.
  //그래야 잘못된 개인번호의 추가를 막을 수 있다.
  if ( ( EditSId1.Text <> '' ) and ( EditSNm1.Text = '' ) ) or
     ( ( EditSId2.Text <> '' ) and ( EditSNm2.Text = '' ) ) or
     ( ( EditSId3.Text <> '' ) and ( EditSNm3.Text = '' ) ) or
     ( ( EditSId4.Text <> '' ) and ( EditSNm4.Text = '' ) ) or
     ( ( EditSId5.Text <> '' ) and ( EditSNm5.Text = '' ) ) or
     ( ( EditSId6.Text <> '' ) and ( EditSNm6.Text = '' ) ) then
  begin
    ShowMessage('위원의 성명을 확인하세요');
    Exit;
  end;

//추가하려는 레코드의 Key값을 조사하여 이미 존재하는 것이면 수정할 것인지
//물어본다. 만약 Yes로 대답하면 기 존재하는 데이타를 지워버린다. (이후에
//새로운 값을 저장할 수 있도록)
  Try
    Screen.Cursor := crHourGlass ;

    CDSet2.First;
    CDSet2.DisableControls;

    while not CDSet2.EOF do
    begin
       if ( CDSet2.FieldByName('LuJOB').AsString = DBLCBoxJob.Text ) then
       begin
         if Length(CDSet2.FieldByName('LuFIELD').AsString) = 0 then
         begin
           if ( CDSet2.FieldByName('LuPOS').AsString = DBLCBoxPos.Text ) then
           begin
             case MessageDlg('해당 직종, 분야, 직급에 이미 선정된 면접위원이 존재합니다.' + #13 + '수정하시겠습니까?',
                          mtconfirmation, [mbYes, mbNo], 0) of
               mrYes :
                  CDSet2.Delete;
               mrNo  : Exit;
             end;
           end;
         end
         else
         begin
           if ( CDSet2.FieldByName('LuPOS').AsString = DBLCBoxPos.Text ) then
           begin
             case MessageDlg('해당 직종, 분야, 직급에 이미 선정된 면접위원이 존재합니다.' + #13 + '수정하시겠습니까?',
                          mtconfirmation, [mbYes, mbNo], 0) of
               mrYes :
                  CDSet2.Delete;
               mrNo  : Exit;
             end;
           end;
         end;
       end;

       CDSet2.Next;
    end;

    CDSet2.EnableControls;

     //실기위원이 적어도 한명 선정되어야 CDSet2에 추가한다.
     if ( EditSId1.Text <> '' ) or ( EditSId2.Text <> '' ) or
        ( EditSId3.Text <> '' ) or ( EditSId4.Text <> '' ) or
        ( EditSId5.Text <> '' ) or ( EditSId6.Text <> '' ) then
        With CDSet2 do begin
          Append;
          FieldByName('YR').Value         := SpinYr.Text;
          FieldByName('EXP_WORKAT').Value := SpinWorkAt.Text;
          FieldByName('JOBTYPE_CD').Value := DBLCBoxJob.KeyValue;
          FieldByName('POSRK_CD').Value   := DBLCBoxPos.KeyValue;
          if ( DBLCBoxField.KeyValue = null ) then
             FieldByName('FIELD_CD').Value   := 'xxxx'  //분야가 없을때
          else
             FieldByName('FIELD_CD').Value   := DBLCBoxField.KeyValue;
          FieldByName('FLAG').Value       := '1';  //실기위원
          FieldByName('ID_1').Value       := EditSId1.Text;
          FieldByName('ID_2').Value       := EditSId2.Text;
          FieldByName('ID_3').Value       := EditSId3.Text;
          FieldByName('ID_4').Value       := EditSId4.Text;
          FieldByName('ID_5').Value       := EditSId5.Text;
          FieldByName('ID_6').Value       := EditSId6.Text;
          FieldByName('NM_1').Value       := EditSNm1.Text;
          FieldByName('NM_2').Value       := EditSNm2.Text;
          FieldByName('NM_3').Value       := EditSNm3.Text;
          FieldByName('NM_4').Value       := EditSNm4.Text;
          FieldByName('NM_5').Value       := EditSNm5.Text;
          FieldByName('NM_6').Value       := EditSNm6.Text;
          Post;
    end;

    //\\\직종, 분야, 직급은 그냥 놔두는 것이 사용자에게 편의를 줄 수도 있다?
    DBLCBoxJob.KeyValue   := null;
    DBLCBoxField.KeyValue := null;
    DBLCBoxPos.KeyValue   := null;
    EditSId1.Text := '';
    EditSId2.Text := '';
    EditSId3.Text := '';
    EditSId4.Text := '';
    EditSId5.Text := '';
    EditSId6.Text := '';
    EditSNm1.Text := '';
    EditSNm2.Text := '';
    EditSNm3.Text := '';
    EditSNm4.Text := '';
    EditSNm5.Text := '';
    EditSNm6.Text := '';

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
    if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAPINTRT')
    else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAPINTRT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.CDSet2BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet2.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet2.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet2.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet2,'GAPINTRT')
    else if CDSet2.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GAPINTRT');

    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAPINTRT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.CDSet2BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet2,'GAPINTRT');
    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA2100S.bbt_clearClick(Sender: TObject);
begin
  EditId1.Clear;
  EditNm1.Clear;
  EditId2.Clear;
  EditNm2.Clear;
  EditId3.Clear;
  EditNm3.Clear;
  EditId4.Clear;
  EditNm4.Clear;
  EditId5.Clear;
  EditNm5.Clear;
  EditId6.Clear;
  EditNm6.Clear;
  EditSId1.Clear;
  EditSNm1.Clear;
  EditSId2.Clear;
  EditSNm2.Clear;
  EditSId3.Clear;
  EditSNm3.Clear;
  EditSId4.Clear;
  EditSNm4.Clear;
  EditSId5.Clear;
  EditSNm5.Clear;
  EditSId6.Clear;
  EditSNm6.Clear;
end;

end.
