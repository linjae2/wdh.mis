//------------------------------------------------------------------------------
// 프로그램명 : 인턴응시자관리(GA7110S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7110T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBClient, Spin, Grids, DBGrids, NumEdit,
  Mask, ComCtrls, ADODB, Variants, Excels;

type
  TGA7110S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    SpinYr: TSpinEdit;
    bbt_find: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    DBGrid1: TDBGrid;
    DSrate: TDataSource;
    DBGrid2: TDBGrid;
    bbt_Cal: TBitBtn;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label3: TLabel;
    Label07: TLabel;
    Label16: TLabel;
    Label19: TLabel;
    Label18: TLabel;
    Label7: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    MaskEditNo: TMaskEdit;
    EditNm: TEdit;
    SpinYrGR: TSpinEdit;
    CBoxGun: TComboBox;
    EditADDR: TEdit;
    EditADDR2: TEdit;
    EditPP: TEdit;
    EditTel: TEdit;
    EditSchool: TEdit;
    NumEditNT_PTS: TNumEdit;
    NumEditREAL_PTS: TNumEdit;
    NumEditINTV_RSLT: TNumEdit;
    NumEditADDPTS: TNumEdit;
    bbt_input: TBitBtn;
    NumEditADDPTS2: TNumEdit;
    NumEditMED_CLG_RSLT: TNumEdit;
    MaskEditSSN: TMaskEdit;
    CDSet1: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1EXMNO: TStringField;
    CDSet1SSN: TStringField;
    CDSet1NM: TStringField;
    CDSet1SCHOOL: TStringField;
    CDSet1GRAD_YR: TStringField;
    CDSet1MIL_CLS: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1CONV_PTS: TFloatField;
    CDSet1T_PT: TFloatField;
    CDSet1ADDR2: TStringField;
    CDSet1NT_CONV: TFloatField;
    CDSet1ASSESS_RSLT: TStringField;
    CDSetrate: TADOQuery;
    CDSetrateYR: TStringField;
    CDSetrateFLAG: TStringField;
    CDSetrateRATE: TFloatField;
    CDSetrateNUM1: TFloatField;
    CDSetrateNUM2: TFloatField;
    CDSet1MED_CLG_RSLT: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1NT_PTS: TBCDField;
    CDSet1INTV_RSLT: TBCDField;
    CDSet1REAL_PTS: TBCDField;
    CDSet1ADDPTS2: TBCDField;
    CDSet1ADDPTS: TBCDField;
    CDSet1RKNG_GRP: TBCDField;
    CDSet1RKNG_TOTAL: TBCDField;
    Panel4: TPanel;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    bbt_clear: TBitBtn;
    bbt_save: TBitBtn;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    procedure Calc_Routine;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure CDSet1MED_CLG_RSLTChange(Sender: TField);
    procedure FormShow(Sender: TObject);
    procedure NumEditMED_CLG_RSLTClick(Sender: TObject);
    procedure bbt_CalClick(Sender: TObject);
    procedure NumEditNT_PTSClick(Sender: TObject);
    procedure NumEditREAL_PTSClick(Sender: TObject);
    procedure NumEditINTV_RSLTClick(Sender: TObject);
    procedure NumEditADDPTSClick(Sender: TObject);
    procedure NumEditADDPTS2Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure bbt_clearClick(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(m_YR : String);
    procedure CDDataSet_CDSetrate_Open_Procedure(m_YR,m_FLAG : String);
  public
    { Public declarations }
  end;

var
  GA7110S: TGA7110S;

implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7110S := nil;
   Action := caFree;
end;

procedure TGA7110S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA7110S.bbt_findClick(Sender: TObject);
begin
     CDDataSet_CDSet1_Open_Procedure(SpinYr.Text);
     
     bbt_input.Enabled  := True;
     bbt_delete.Enabled := True;
     bbt_print.Enabled  := True;
     bbt_save.Enabled  := True;

     if CDSet1.IsEmpty then
     begin
       //데이타가 없으면 message를 준다.
       ShowMessage('데이타가 없습니다.');
       //조회버튼만 남기고 Disable시킨다.
//       bbt_input.Enabled  := False;
       bbt_delete.Enabled := False;
       bbt_print.Enabled  := False;
       bbt_save.Enabled  := False;
     end;
end;

procedure TGA7110S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  case MessageDlg('정말로 삭제하시겠습니까?', mtConfirmation,
           [mbYes, mbNo], 0) of
    mrYes :
    begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAINAPPT');

      if iResult = 'OK' then
      begin
        CDSet1.Delete;
        ShowMessage('삭제되었습니다 !');
      end;
    end;
  end;
end;

procedure TGA7110S.bbt_inputClick(Sender: TObject);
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

   if ( EditTel.Text  = ''   ) then
   begin
     ShowMessage('전화번호를 입력하십시오.!');
     EditTel.SetFocus;
     exit;
   end;

  Try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
      Append;

      FieldByName('MED_CLG_RSLT').Value := NumEditMED_CLG_RSLT.Value;
      FieldByName('NT_PTS').Value       := NumEditNT_PTS.Value;
      FieldByName('INTV_RSLT').Value    := NumEditINTV_RSLT.Value;
      FieldByName('REAL_PTS').Value     := NumEditREAL_PTS.Value;
      FieldByName('ADDPTS').Value       := NumEditADDPTS.Value;
      FieldByName('ADDPTS2').Value      := NumEditADDPTS2.Value;
      FieldByName('YR').Value           := SpinYr.Text;
      FieldByName('EXMNO').Value        := MaskEditNo.Text;
      FieldByName('NM').Value           := EditNm.Text;
      FieldByName('SSN').Value          := MaskEditSSN.Text;
      FieldByName('SCHOOL').Value       := EditSchool.Text;
      FieldByName('GRAD_YR').Value      := SpinYrGR.Text;
      FieldByName('MIL_CLS').Value      := CBoxGun.Text;
      FieldByName('ADDR2').Value        := EditADDR2.Text;
      FieldByName('ADDR').Value         := EditADDR.Text;
      FieldByName('HPHONE_NO').Value    := EditTel.Text;
      FieldByName('PAGER_NO').Value     := EditPP.Text;

      Post;
    end;

    bbt_clearClick(Sender);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7110S.bbt_saveClick(Sender: TObject);
begin
   if CDset1.Locate('EXMNO',VarArrayOf([MaskEditNo.Text]),[]) then
   begin
	   ShowMessage('수정할 해당 수험번호가 없습니다!' +#13+
        				'해당수험번호를 추가하려면 추가버튼을 클릭하십시요');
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

   if ( EditTel.Text  = ''   ) then
   begin
     ShowMessage('전화번호를 입력하십시오.!');
     EditTel.SetFocus;
     exit;
   end;

  Try
    Screen.Cursor := crHourGlass;

    with CDSet1 do
    begin
       Edit;

       if Trim(NumEditMED_CLG_RSLT.Text) <> '' then
         FieldByName('MED_CLG_RSLT').Value := NumEditMED_CLG_RSLT.Value
       else
         FieldByName('MED_CLG_RSLT').Value := 0;

       if Trim(NumEditNT_PTS.Text) <> '' then
         FieldByName('NT_PTS').Value       := NumEditNT_PTS.Value
       else
         FieldByName('NT_PTS').Value       := 0;

       if Trim(NumEditINTV_RSLT.Text) <> '' then
         FieldByName('INTV_RSLT').Value    := NumEditINTV_RSLT.Value
       else
         FieldByName('INTV_RSLT').Value    := 0;

       if Trim(NumEditREAL_PTS.Text) <> '' then
         FieldByName('REAL_PTS').Value     := NumEditREAL_PTS.Value
       else
         FieldByName('REAL_PTS').Value     := 0;

       if Trim(NumEditADDPTS.Text) <> '' then
         FieldByName('ADDPTS').Value    := NumEditADDPTS.Value
       else
         FieldByName('ADDPTS').Value    := 0;

       if Trim(NumEditADDPTS2.Text) <> '' then
         FieldByName('ADDPTS2').Value   := NumEditADDPTS2.Value
       else
         FieldByName('ADDPTS2').Value   := 0;

       if CBoxGun.Text <> '' then
         FieldByName('MIL_CLS').Value   := CBoxGun.Text;

       FieldByName('YR').Value        := SpinYr.Text;
       FieldByName('EXMNO').Value     := MaskEditNo.Text;
       FieldByName('NM').Value        := EditNm.Text;
       FieldByName('SSN').Value       := MaskEditSSN.Text;
       FieldByName('SCHOOL').Value    := EditSchool.Text;
       FieldByName('GRAD_YR').Value   := SpinYrGR.Text;

       if Trim(EditADDR2.Text) <> '' then
         FieldByName('ADDR2').Value     := EditADDR2.Text;

       if Trim(EditADDR.Text) <> '' then
         FieldByName('ADDR').Value      := EditADDR.Text;

       if Trim(EditTel.Text) <> '' then
         FieldByName('HPHONE_NO').Value := EditTel.Text;

       if Trim(EditPP.Text) <> '' then
         FieldByName('PAGER_NO').Value  := EditPP.Text;

       Post;
       ShowMessage('수정하였습니다.');
    end;

    bbt_clearClick(Sender);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7110S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;  

  if CDSet1.FieldByName('MED_CLG_RSLT').AsString <> '' then
    NumEditMED_CLG_RSLT.Value   :=  CDSet1.FieldByName('MED_CLG_RSLT').AsFloat;
  if CDSet1.FieldByName('NT_PTS').AsString <> '' then
    NumEditNT_PTS.Value        :=  CDSet1.FieldByName('NT_PTS').AsFloat;
  if CDSet1.FieldByName('INTV_RSLT').AsString <> '' then
    NumEditINTV_RSLT.Value     :=  CDSet1.FieldByName('INTV_RSLT').AsFloat;
  if CDSet1.FieldByName('REAL_PTS').AsString <> '' then
    NumEditREAL_PTS.Value      :=  CDSet1.FieldByName('REAL_PTS').AsFloat;
  if CDSet1.FieldByName('ADDPTS').AsString <> '' then
    NumEditADDPTS.Value        :=  CDSet1.FieldByName('ADDPTS').AsFloat;
  if CDSet1.FieldByName('ADDPTS2').AsString <> '' then
    NumEditADDPTS2.Value       :=  CDSet1.FieldByName('ADDPTS2').AsFloat;
  if CDSet1.FieldByName('YR').AsString <> '' then
    SpinYr.Text               :=  CDSet1.FieldByName('YR').AsString;
  if CDSet1.FieldByName('EXMNO').AsString <> '' then
    MaskEditNo.Text           :=  CDSet1.FieldByName('EXMNO').AsString;
  if CDSet1.FieldByName('NM').AsString <> '' then
    EditNm.Text               :=  CDSet1.FieldByName('NM').AsString;
  if CDSet1.FieldByName('SSN').AsVariant <> '' then
    MaskEditSSN.Text          :=  CDSet1.FieldByName('SSN').AsVariant;
  if CDSet1.FieldByName('SCHOOL').AsString <> '' then
    EditSchool.Text           :=  CDSet1.FieldByName('SCHOOL').AsString;
  if CDSet1.FieldByName('GRAD_YR').AsString <> '' then
    SpinYrGR.Text             :=  CDSet1.FieldByName('GRAD_YR').AsString;
  if CDSet1.FieldByName('MIL_CLS').AsString <> '' then
    CBoxGun.Text              :=  CDSet1.FieldByName('MIL_CLS').AsString;
  if CDSet1.FieldByName('ADDR2').AsString <> '' then
    EditADDR2.Text            :=  CDSet1.FieldByName('ADDR2').AsString;
  if CDSet1.FieldByName('ADDR').AsString <> '' then
    EditADDR.Text             :=  CDSet1.FieldByName('ADDR').AsString;
  if CDSet1.FieldByName('HPHONE_NO').AsString <> '' then
    EditTel.Text              :=  CDSet1.FieldByName('HPHONE_NO').AsString;
  if CDSet1.FieldByName('PAGER_NO').AsString <> '' then
    EditPP.Text               :=  CDSet1.FieldByName('PAGER_NO').AsString;

end;

procedure TGA7110S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := True;
   SpinYr.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
   SpinYrGR.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;
   GADMCOS.CDSet_Sysdate.Active := False;   //조회가 오래 걸릴 수 있으므로 그 동안 cursor를 모래시계로 한다.
   CDDataSet_CDSetrate_Open_Procedure(SpinYr.Text,'');

   //조회버튼만 남기고 Disable시킨다.
   bbt_input.Enabled  := False;
   bbt_delete.Enabled := False;
   bbt_print.Enabled  := False;
   bbt_save.Enabled  := False;
end;

procedure TGA7110S.Calc_Routine;
var
  fNum1, fNum2 : Double;
begin
    //졸업년도에 따라 의대성적환산용 상수를 얻는다.
   if CDsetrate.Locate('YR', Trim(SpinYrGR.Text),[]) then
   begin
      fNum1 := CDsetrate.FieldByName('NUM1').AsFloat;
      fNum2 := CDsetrate.FieldByName('NUM2').AsFloat;
   end;

   with CDSet1 do
   begin
     Edit;

     // 환산점수 = (의대성적 - num1) / num2
     CDSet1.FieldByName('CONV_PTS').AsFloat := ( CDSet1.FieldByName('MED_CLG_RSLT').AsFloat - fNum1) / fNum2;
     // 국시환산 = 국시점수 / 4
     CDSet1.FieldByName('NT_CONV').AsFloat := CDSet1.FieldByName('NT_PTS').AsFloat / 4;
     // 총점 = 환산점수 + 국시환산+ 실기점수 + 공보의가점 + 공보의가점2  + 면접점수
     CDSet1.FieldByName('T_PT').AsFloat
         := CDSet1.FieldByName('CONV_PTS').AsFloat   //
          + CDSet1.FieldByName('NT_CONV').AsFloat
          //+ CDSet1.FieldByName('REAL_PTS').AsFloat
          //+ CDSet1.FieldByName('ADDPTS').AsFloat
          //+ CDSet1.FieldByName('ADDPTS2').AsFloat
          + CDSet1.FieldByName('INTV_RSLT').AsFloat;
          
     Post;
   end;
end;

procedure TGA7110S.CDSet1MED_CLG_RSLTChange(Sender: TField);
begin
//  Calc_Routine;
end;

procedure TGA7110S.bbt_CalClick(Sender: TObject);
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

procedure TGA7110S.NumEditMED_CLG_RSLTClick(Sender: TObject);
begin
   Trim(NumEditMED_CLG_RSLT.Text);
   NumEditMED_CLG_RSLT.SelectAll;
end;

procedure TGA7110S.NumEditNT_PTSClick(Sender: TObject);
begin
   Trim(NumEditNT_PTS.Text);
   NumEditNT_PTS.SelectAll;
end;

procedure TGA7110S.NumEditREAL_PTSClick(Sender: TObject);
begin
   Trim(NumEditREAL_PTS.Text);
   NumEditREAL_PTS.SelectAll;
end;

procedure TGA7110S.NumEditINTV_RSLTClick(Sender: TObject);
begin
   Trim(NumEditINTV_RSLT.Text);
   NumEditINTV_RSLT.SelectAll;
end;

procedure TGA7110S.NumEditADDPTSClick(Sender: TObject);
begin
   Trim(NumEditADDPTS.Text);
   NumEditADDPTS.SelectAll;
end;

procedure TGA7110S.NumEditADDPTS2Click(Sender: TObject);
begin
   Trim(NumEditADDPTS2.Text);
   NumEditADDPTS2.SelectAll;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAINAPPT7100					|
//	Description	: 인턴응시자테이블을 조회한다.				|
//	Relational Table: GAINAPPT						|
//------------------------------------------------------------------------------+
procedure TGA7110S.CDDataSet_CDSet1_Open_Procedure(m_YR : String);
begin
  Try
    Screen.Cursor := crHourGlass;
    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GAINAPPT ');
      if Trim(m_YR) <> '' then
      Sql.Add(' WHERE YR = ''' + m_YR + ''' ');
      Open;
    end;

  Finally
    Screen.Cursor := crDefault;
  End;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GARESART					|
//	Description	: 레지던트성적환산표테이블을 조회한다.			|
//	Relational Table: GARESART						|
//------------------------------------------------------------------------------+
procedure TGA7110S.CDDataSet_CDSetrate_Open_Procedure(m_YR,m_FLAG : String);
begin
  Try
    Screen.Cursor := crHourGlass;

    with CDSetrate do
    begin
      Sql.Clear;
      Sql.Add(' SELECT * FROM GARESART ');
      Sql.Add(' WHERE  YR = ''' + m_YR + ''' ');
      
      if Trim(m_FLAG) <> '' then
      Sql.Add('   AND  FLAG = ''' + m_FLAG + ''' ');

      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7110S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value  := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAINAPPT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAINAPPT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7110S.bbt_clearClick(Sender: TObject);
begin
   //값을 입력한 후, 입력사항을 빈란으로 만들어 사용자가 다음 레코드를
   //추가할 수 있도록 준비한다.
   NumEditMED_CLG_RSLT.Value := 0 ;
   NumEditNT_PTS.Value       := 0 ;
   NumEditINTV_RSLT.Value    := 0 ;
   NumEditREAL_PTS.Value     := 0 ;
   NumEditADDPTS.Value       := 0 ;
   NumEditADDPTS2.Value      := 0 ;
   MaskEditNo.Text           := '';
   EditNm.Text               := '';
   MaskEditSSN.Text          := '';
//   EditSchool.Text           := '';
   CBoxGun.ItemIndex         := -1;
   EditADDR2.Text            := '';
   EditADDR.Text             := '';
   EditTel.Text              := '';
   EditPP.Text               := '';
end;

procedure TGA7110S.btn_EXCELClick(Sender: TObject);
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


end.
