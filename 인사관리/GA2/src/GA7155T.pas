//------------------------------------------------------------------------------
// 프로그램명 : 레지던트응시자관리(GA7155S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7155T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBClient, Grids,DBGrids, Spin, Mask,
  DBCtrls, NumEdit, ComCtrls, ADODB, Variants, Excels;

type
  TGA7155S = class(TForm)
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    SpinYr: TSpinEdit;
    bbt_find: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    DSrate: TDataSource;
    DBGrid2: TDBGrid;
    bbt_Cal: TBitBtn;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1MED_CLG_RSLT: TFloatField;
    CDSet1INTERN_RSLT: TFloatField;
    CDSet1REAL_PTS: TFloatField;
    CDSet1INTV_RSLT: TFloatField;
    CDSet1EXM_PTS: TFloatField;
    CDSet1DOC_ADDPTS: TFloatField;
    CDSet1SUBTPTS: TFloatField;
    CDSet1YR: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1GRAD_YR: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1EXMNO: TStringField;
    CDSet1SDEPT_CLS: TStringField;
    CDSet1SCHOOL: TStringField;
    CDSet1MIL_CLS: TStringField;
    CDSet1INTERN_HOSPI: TStringField;
    CDSet1APPLY2: TStringField;
    CDSet1Lu_APPLY2: TStringField;
    CDSet1Lu_SDEPT_CLS: TStringField;
    CDSet1T_PT: TFloatField;
    CDSet1CONV_PTS: TFloatField;
    CDSet1SDEPT_RKNG: TIntegerField;
    CDSet1TOTAL_RKNG: TIntegerField;
    CDSet1ASSESS_RSLT: TStringField;
    CDSet1INTERN_CONV_PTS: TFloatField;
    CDSetrate: TADOQuery;
    CDSetrateYR: TStringField;
    CDSetrateFLAG: TStringField;
    CDSetrateRATE: TBCDField;
    CDSetrateNUM1: TBCDField;
    CDSetrateNUM2: TBCDField;
    Panel1: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    cbb_Dept2: TComboBox;
    dblcbx_DEPT_CD2: TDBLookupComboBox;
    cbb_Dept: TComboBox;
    dblcbx_DEPT_CD: TDBLookupComboBox;
    MaskEditNo: TMaskEdit;
    EditNm: TEdit;
    EditSchool: TEdit;
    EditTel: TEdit;
    EditPP: TEdit;
    EditADDR: TEdit;
    EditADDR2: TEdit;
    NumEditINTERN_RSLT: TNumEdit;
    SpinYrGR: TSpinEdit;
    EditHosp: TEdit;
    CBoxGun: TComboBox;
    MaskEditSSN: TMaskEdit;
    NumEditREAL_PTS: TNumEdit;
    NumEditINTV_RSLT: TNumEdit;
    NumEditEXM_PTS: TNumEdit;
    NumEditDOC_ADDPTS: TNumEdit;
    bbt_input: TBitBtn;
    NumEditSUBTPTS: TNumEdit;
    NumEditMED_CLG_RSLT: TNumEdit;
    bbt_save: TBitBtn;
    Panel4: TPanel;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    bbt_clear: TBitBtn;
    pl_Wait2: TPanel;
    Label22: TLabel;
    Animate1: TAnimate;
    procedure Calc_Routine;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure dblcbx_DEPT_CDEnter(Sender: TObject);
    procedure dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_closeClick(Sender: TObject);
    procedure dblcbx_DEPT_CD2Enter(Sender: TObject);
    procedure dblcbx_DEPT_CD2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet11MED_CLG_RSLTChange(Sender: TField);
    procedure bbt_CalClick(Sender: TObject);
    procedure NumEditMED_CLG_RSLTClick(Sender: TObject);
    procedure NumEditINTERN_RSLTClick(Sender: TObject);
    procedure NumEditREAL_PTSClick(Sender: TObject);
    procedure NumEditINTV_RSLTClick(Sender: TObject);
    procedure NumEditEXM_PTSClick(Sender: TObject);
    procedure NumEditDOC_ADDPTSClick(Sender: TObject);
    procedure NumEditSUBTPTSClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
  private
    st_DeptCd : TStringList;
    { Private declarations }
    rc : integer;
  public
    { Public declarations }
  end;

var
  GA7155S: TGA7155S;

implementation

uses
    GADMCOT,
    mUtils,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA7155S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7155S := nil;
   Action := caFree;
end;

procedure TGA7155S.FormShow(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GARESART					|
    //	Description	: 레지던트성적환산표테이블을 조회한다.			|
    //	Relational Table: GARESART						|
    //---------------------------------------------------------------------------
    CDSetrate.Close;
    CDSetrate.SQL.Clear;

    sString := ' SELECT '
              +'    YR, '
              +'  FLAG, '
              +'  ISNULL(RATE, 0)	RATE, '
              +'  ISNULL(NUM1, 0)	NUM1, '
              +'  ISNULL(NUM2, 0)	NUM2 '
              +' FROM GARESART ';
 //             +'WHERE YR = NVL($IYR[CHAR], YR)
 //             +'AND   FLAG = NVL($IFLAG[CHAR], FLAG)

    CDSetrate.SQL.Text := sString;
    CDSetrate.Open;

    st_DeptCd := TStringList.Create;

    cbb_Dept.Visible := False;
    dblcbx_DEPT_CD.Visible := True;

    cbb_Dept2.Visible := False;
    dblcbx_DEPT_CD2.Visible := True;

    //소속부서콤보, 근무지콤보에 ADD 아이템한다.
    GADMCOS.CDSet099.Active := True;
    GADMCOS.CDSet099.First;
    With GADMCOS.CDSet099 do
    begin
       While Not Eof do
       begin
          cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
          cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
          st_DeptCd.Add(FieldByName('CCD').AsString);
          Next;
       end;
    end;

    //조회버튼만 남기고 Disable시킨다.
    bbt_input.Enabled  := False;
    bbt_delete.Enabled := False;
    bbt_print.Enabled  := False;
    bbt_save.Enabled  := False;

    //년도에 최초 Focus를 둔다.
    SpinYr.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;  
end;

procedure TGA7155S.dblcbx_DEPT_CDEnter(Sender: TObject);
begin
  if (Trim(dblcbx_DEPT_CD.Text) <> '') then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblcbx_DEPT_CD.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  dblcbx_DEPT_CD.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA7155S.dblcbx_DEPT_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   dblcbx_DEPT_CD.KeyValue := '';
end;

procedure TGA7155S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    dblcbx_DEPT_CD.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  dblcbx_DEPT_CD.Visible := True;
end;

procedure TGA7155S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        dblcbx_DEPT_CD.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];

      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA7155S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7155S.dblcbx_DEPT_CD2Enter(Sender: TObject);
begin
  if (Trim(dblcbx_DEPT_CD2.Text) <> '') then
  begin
    cbb_Dept2.ItemIndex := st_DeptCd.IndexOf(dblcbx_DEPT_CD2.KeyValue);
  end
  else
    cbb_Dept2.ItemIndex := -1;

  cbb_Dept2.Visible := True;
  dblcbx_DEPT_CD2.Visible := False;
  cbb_Dept2.SetFocus;
end;

procedure TGA7155S.dblcbx_DEPT_CD2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   dblcbx_DEPT_CD2.KeyValue := '';
end;

procedure TGA7155S.cbb_Dept2Exit(Sender: TObject);
begin
  if cbb_Dept2.ItemIndex >= 0 then
  begin
    dblcbx_DEPT_CD2.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];
  end;

  if Length(Trim(cbb_Dept2.Text)) = 0 then
  begin
    dblcbx_DEPT_CD2.KeyValue := '';
  end;

  cbb_Dept2.Visible := False;
  dblcbx_DEPT_CD2.Visible := True;
end;

procedure TGA7155S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;

    if cbb_Dept2.DroppedDown then
    begin
      if cbb_Dept2.ItemIndex >= 0 then
      begin
        dblcbx_DEPT_CD2.KeyValue := st_DeptCD[cbb_Dept2.ItemIndex];

      end;
      cbb_Dept2.DroppedDown := False;
    end
    else
    begin
      cbb_Dept2.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA7155S.bbt_inputClick(Sender: TObject);
begin
   if CDset1.Locate('EXMNO', MaskEditNo.Text, []) then
   begin
	   ShowMessage('이미 해당수험번호가 있습니다! '+ #13 +
       				'해당 수혐번호를 수정하시려면 수정버튼을 클릭하세요.');
     Exit;
   end;
   
   //추가할 레코드의 항목들이 모두 입력되었는지를 조사한다.
   //만약 빈 항목이 있으면 message를 주고 빠져나온다.
   if ( MaskEditNo.Text  = ''   ) then
   begin
     ShowMessage('수험번호를 입력하십시오.!');
     MaskEditNo.SetFocus;
     exit;
   end;

   if ( EditNm.Text  = ''   ) then
   begin
     ShowMessage('성명을 입력하십시오.!');
     EditNm.SetFocus;
     exit;
   end;

   if ( MaskEditSSN.Text  = ''   ) then
   begin
     ShowMessage('주민등록번호를 입력하십시오.!');
     MaskEditSSN.SetFocus;
     exit;
   end;

   if ( SpinYrGR.Text  = ''   ) then
   begin
     ShowMessage('졸업년도를 입력하십시오.!');
     SpinYrGR.SetFocus;
     exit;
   end;

   if ( EditSchool.Text  = ''   ) then
   begin
     ShowMessage('출신학교를 입력하십시오.!');
     EditSchool.SetFocus;
     exit;
   end;

  Try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
       Append;

       FieldByName('GRAD_YR').Value   := SpinYrGR.Value ;
       FieldByName('ADDR2').Value     := EditADDR2.Text ;
       FieldByName('ADDR').Value      := EditADDR.Text ;
       FieldByName('HPHONE_NO').Value := EditTel.Text ;
       FieldByName('PAGER_NO').Value  := EditPP.Text ;
       FieldByName('YR').Value        := SpinYr.Value ;
       FieldByName('EXMNO').Value     := MaskEditNo.Text ;
       FieldByName('SDEPT_CLS').Value := dblcbx_DEPT_CD.KeyValue ;
       FieldByName('NM').Value        := EditNm.Text ;
       FieldByName('SSN').Value       := MaskEditSSN.Text ;
       FieldByName('SCHOOL').Value    := EditSchool.Text ;
       FieldByName('MED_CLG_RSLT').Value := NumEditMED_CLG_RSLT.Value ;
       FieldByName('INTERN_RSLT').Value  := NumEditINTERN_RSLT.Value ;
       FieldByName('SUBTPTS').Value      := NumEditSUBTPTS.Value ;
       FieldByName('EXM_PTS').Value      := NumEditEXM_PTS.Value ;
       FieldByName('DOC_ADDPTS').Value   := NumEditDOC_ADDPTS.Value ;
       FieldByName('INTV_RSLT').Value    := NumEditINTV_RSLT.Value ;
       FieldByName('REAL_PTS').Value     := NumEditREAL_PTS.Value ;
       FieldByName('MIL_CLS').Value      := CBoxGun.Text ;
       FieldByName('INTERN_HOSPI').Value := EditHosp.Text ;
       FieldByName('APPLY2').Value       := dblcbx_DEPT_CD2.KeyValue ;

       Post;
    end;

    bbt_clearClick(Sender);

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA7155S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GARESAPT7150					|
    //	Description	: 레지던트응시자테이블을 조회한다.			|
    //	Relational Table: GARESAPT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GARESAPT '
              +' WHERE YR = ''' + IntToStr(SpinYr.Value) + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    //나머지 버튼을 Enable시킨다.
    bbt_input.Enabled  := True;
    bbt_delete.Enabled := True;
    bbt_print.Enabled  := True;
    bbt_save.Enabled  := True;

    if CDSet1.RecordCount = 0 then
    begin
      //데이타가 없으면 message를 준다.
      ShowMessage('데이타가 없습니다.');
      //조회버튼만 남기고 Disable시킨다.
//      bbt_input.Enabled  := False;
      bbt_delete.Enabled := False;
      bbt_print.Enabled  := False;
      bbt_save.Enabled  := False;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7155S.bbt_deleteClick(Sender: TObject);
var
  iResult : String;
begin
  //만약 CDSet에 레코드가 없으면 Message없이 그냥 빠져 나간다.
  if CDSet1.IsEmpty then Exit;

  //삭제 전 확인하는 MessgeBox를 보여준다.
  case MessageDlg('정말로 삭제하시겠습니까?', mtConfirmation,
           [mbYes, mbNo], 0) of
    mrYes :
    begin
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GARESAPT');
      if iResult = 'OK' then CDset1.Delete;
    end
  end;
end;

procedure TGA7155S.DBGrid1DblClick(Sender: TObject);
begin
   with CDSet1 do
   begin
      if FieldByName('GRAD_YR').AsString <> '' then
        SpinYrGR.Text   :=      FieldByName('GRAD_YR').AsString;
      if FieldByName('ADDR2').AsString <> '' then
        EditADDR2.Text  :=      FieldByName('ADDR2').AsString;
      if FieldByName('ADDR').AsString <> '' then
        EditADDR.Text   :=      FieldByName('ADDR').AsString;
      if FieldByName('HPHONE_NO').AsString <> '' then
        EditTel.Text    :=      FieldByName('HPHONE_NO').AsString;
      if FieldByName('PAGER_NO').AsString <> '' then
        EditPP.Text     :=      FieldByName('PAGER_NO').AsString;
      if FieldByName('YR').AsString <> '' then
        SpinYr.Text     :=      FieldByName('YR').AsString;
      if FieldByName('EXMNO').AsString <> '' then
        MaskEditNo.Text :=      FieldByName('EXMNO').AsString;
      if FieldByName('SDEPT_CLS').AsString <> '' then
        dblcbx_DEPT_CD.KeyValue   := FieldByName('SDEPT_CLS').Value;
      if FieldByName('NM').AsString <> '' then
        EditNm.Text     :=      FieldByName('NM').AsString;
      if FieldByName('SSN').AsString <> '' then
        MaskEditSSN.Text:=      FieldByName('SSN').AsString;
      if FieldByName('SCHOOL').AsString <> '' then
        EditSchool.Text :=      FieldByName('SCHOOL').AsString;
      if FieldByName('MED_CLG_RSLT').AsString <> '' then
        NumEditMED_CLG_RSLT.Value :=   FieldByName('MED_CLG_RSLT').AsFloat;
      if FieldByName('INTERN_RSLT').AsString <> '' then
        NumEditINTERN_RSLT.Value  :=   FieldByName('INTERN_RSLT').AsFloat;
      if FieldByName('SUBTPTS').AsString <> '' then
        NumEditSUBTPTS.Value      :=   FieldByName('SUBTPTS').AsFloat;
      if FieldByName('EXM_PTS').AsString <> '' then
        NumEditEXM_PTS.Value      :=   FieldByName('EXM_PTS').AsFloat;
      if FieldByName('DOC_ADDPTS').AsString <> '' then
        NumEditDOC_ADDPTS.Value   :=   FieldByName('DOC_ADDPTS').AsFloat;
      if FieldByName('INTV_RSLT').AsString <> '' then
        NumEditINTV_RSLT.Value    :=   FieldByName('INTV_RSLT').AsFloat;
      if FieldByName('REAL_PTS').AsString <> '' then
        NumEditREAL_PTS.Value     :=   FieldByName('REAL_PTS').AsFloat;

      CBoxGun.Text :=   FieldByName('MIL_CLS').Value;

      if FieldByName('INTERN_HOSPI').AsString <> '' then
        EditHosp.Text             :=   FieldByName('INTERN_HOSPI').AsString;
      if FieldByName('APPLY2').AsString <> '' then
        dblcbx_DEPT_CD2.KeyValue  :=   FieldByName('APPLY2').AsString;
   end;
end;

procedure TGA7155S.bbt_saveClick(Sender: TObject);
begin
   if CDset1.Locate('EXMNO',VarArrayOf([MaskEditNo.Text]),[]) then
   begin
	   ShowMessage('수정할 해당 수험번호가 없습니다!' +#13+
        				'해당수험번호를 추가하려면 추가버튼을 클릭하십시요');
      Exit;
   end;

   //추가할 레코드의 항목들이 모두 입력되었는지를 조사한다.
   //만약 빈 항목이 있으면 message를 주고 빠져나온다.
   if ( MaskEditNo.Text  = ''   ) or
      ( EditNm.Text      = ''   ) or
      ( MaskEditSSN.Text = ''   ) then
   begin
     ShowMessage('입력사항을 빠짐없이 입력하십시요');
     Exit;
   end;

  Try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
       Edit;
       //추가된 라인에 들어갈 값들을 입력한다.
       FieldByName('GRAD_YR').Value   := SpinYrGR.Value ;
       FieldByName('ADDR2').Value     := EditADDR2.Text ;
       FieldByName('ADDR').Value      := EditADDR.Text ;
       FieldByName('HPHONE_NO').Value := EditTel.Text ;
       FieldByName('PAGER_NO').Value  := EditPP.Text ;
       FieldByName('YR').Value        := SpinYr.Value ;
       FieldByName('EXMNO').Value     := MaskEditNo.Text ;
       FieldByName('SDEPT_CLS').Value := dblcbx_DEPT_CD.KeyValue ;
       FieldByName('NM').Value        := EditNm.Text ;
       FieldByName('SSN').Value       := MaskEditSSN.Text ;
       FieldByName('SCHOOL').Value    := EditSchool.Text ;
       FieldByName('MED_CLG_RSLT').Value := NumEditMED_CLG_RSLT.Value ;
       FieldByName('INTERN_RSLT').Value  := NumEditINTERN_RSLT.Value ;
       FieldByName('SUBTPTS').Value      := NumEditSUBTPTS.Value ;
       FieldByName('EXM_PTS').Value      := NumEditEXM_PTS.Value ;
       FieldByName('DOC_ADDPTS').Value   := NumEditDOC_ADDPTS.Value ;
       FieldByName('INTV_RSLT').Value    := NumEditINTV_RSLT.Value ;
       FieldByName('REAL_PTS').Value     := NumEditREAL_PTS.Value ;
       FieldByName('MIL_CLS').Value      := CBoxGun.Text ;
       FieldByName('INTERN_HOSPI').Value := EditHosp.Text ;
       FieldByName('APPLY2').Value       := dblcbx_DEPT_CD2.KeyValue ;

       Post;
    end;

    bbt_clearClick(Sender);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7155S.Calc_Routine;
var
  fRate, fNum1, fNum2 : Double;
begin
    //졸업년도에 따라 의대성적환산용 상수를 얻는다.
   if CDsetrate.Locate('YR', SpinYrGR.Text,[]) then
   begin
      fNum1 := CDsetrate.FieldByName('NUM1').AsFloat;
      fNum2 := CDsetrate.FieldByName('NUM2').AsFloat;
      fRate := CDsetrate.FieldByName('RATE').AsFloat;
   end;

   with CDSet1 do
   begin
     Edit;
     //인턴성적환산점수
     FieldByName('INTERN_CONV_PTS').AsFloat
          :=  FieldByName('INTERN_RSLT').AsFloat * fRate;
     //총점 = 의대성적환산점수 + 인턴성적환산점수 + 필기점수 + 실기점수 + 면접점수
     //
     FieldByName('T_PT').AsFloat
         := ( FieldByName('MED_CLG_RSLT').AsFloat - fNum1) / fNum2
          + FieldByName('INTERN_CONV_PTS').AsFloat
          + FieldByName('EXM_PTS').AsFloat
          //+ FieldByName('REAL_PTS').AsFloat
          + FieldByName('INTV_RSLT').AsFloat ;
   end;
end;


procedure TGA7155S.CDSet11MED_CLG_RSLTChange(Sender: TField);
begin
//  Calc_Routine;
end;

procedure TGA7155S.bbt_CalClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('환산할 내용이 없습니다 !');
    Exit;
  end;

   CDSet1.First;
   While Not CDSet1.EOF Do
   begin
     Calc_Routine;
     CDSet1.Next;
   end;
end;

procedure TGA7155S.NumEditMED_CLG_RSLTClick(Sender: TObject);
begin
   Trim(NumEditMED_CLG_RSLT.Text);
   NumEditMED_CLG_RSLT.SelectAll;
end;

procedure TGA7155S.NumEditINTERN_RSLTClick(Sender: TObject);
begin
   Trim(NumEditINTERN_RSLT.Text);
   NumEditINTERN_RSLT.SelectAll;
end;

procedure TGA7155S.NumEditREAL_PTSClick(Sender: TObject);
begin
   Trim(NumEditREAL_PTS.Text);
   NumEditREAL_PTS.SelectAll;
end;

procedure TGA7155S.NumEditINTV_RSLTClick(Sender: TObject);
begin
   Trim(NumEditINTV_RSLT.Text);
   NumEditINTV_RSLT.SelectAll;
end;

procedure TGA7155S.NumEditEXM_PTSClick(Sender: TObject);
begin
   Trim(NumEditEXM_PTS.Text);
   NumEditEXM_PTS.SelectAll;
end;

procedure TGA7155S.NumEditDOC_ADDPTSClick(Sender: TObject);
begin
   Trim(NumEditDOC_ADDPTS.Text);
   NumEditDOC_ADDPTS.SelectAll;
end;

procedure TGA7155S.NumEditSUBTPTSClick(Sender: TObject);
begin
   Trim(NumEditSUBTPTS.Text);
   NumEditSUBTPTS.SelectAll;
end;

procedure TGA7155S.btn_EXCELClick(Sender: TObject);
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
    Label22.Caption := '자료변환 중 입니다 !';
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
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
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
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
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

procedure TGA7155S.bbt_clearClick(Sender: TObject);
begin
   //값을 입력한 후, 입력사항을 빈란으로 만들어 사용자가 다음 레코드를
   //추가할 수 있도록 준비한다.
   EditADDR2.Text     := '';
   EditADDR.Text      := '' ;
   EditTel.Text       := '';
   EditPP.Text        := '';
   MaskEditNo.Text    := '';
   EditNm.Text        := '';
   MaskEditSSN.Text   := '' ;
//   EditSchool.Text    := '';
   NumEditMED_CLG_RSLT.Value := 0;
   NumEditINTERN_RSLT.Value  := 0;
   NumEditSUBTPTS.Value      := 0;
   NumEditEXM_PTS.Value      := 0;
   NumEditDOC_ADDPTS.Value   := 0;
   NumEditINTV_RSLT.Value    := 0;
   NumEditREAL_PTS.Value     := 0;
   CBoxGun.ItemIndex         := -1;
   EditHosp.Text             := '';
   dblcbx_DEPT_CD2.KeyValue  := '';

   //추가한후 저장한다

end;

end.
