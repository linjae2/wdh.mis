//------------------------------------------------------------------------------
// 프로그램명 : 민방위현황조회(GA9510S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9510T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, ComCtrls, Mask, Buttons, ExtCtrls, Spin, Db,
  DBClient, DBGrids, DBCtrls, Excels, Variants, ADODB;

type
  TGA9510S = class(TForm)
    DS1: TDataSource;
    SaveDialog1: TSaveDialog;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    AdvExcel1: TAdvExcel;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label59: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cbb_Dept: TComboBox;
    dblkcb_COST: TDBLookupComboBox;
    CBoxYear: TComboBox;
    DBLCBox036: TDBLookupComboBox;
    DTP2: TDateTimePicker;
    DTP3: TDateTimePicker;
    DBLCBoxLu_MIL_OJT_CD: TDBLookupComboBox;
    DTP1: TDateTimePicker;
    DTP4: TDateTimePicker;
    chk_1: TCheckBox;
    chk_2: TCheckBox;
    chk_3: TCheckBox;
    chk_4: TCheckBox;
    Panel4: TPanel;
    gbx_3401B: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq3: TPanel;
    cbx_Dept_cd: TCheckBox;
    cbx_Posrk_cd: TCheckBox;
    pn_Seq4: TPanel;
    pn_Seq2: TPanel;
    Panel5: TPanel;
    CDSet1: TADOQuery;
    CDSet1Lu_GAMILSET_MIN_UNIT_CD: TStringField;
    CDSet1Ca_ADDR: TStringField;
    CDSet1Ca_CHEM_YN: TStringField;
    CDSet1Lu_GAMILSET_MIL_OJT_CD: TStringField;
    CDSet1Lu_GAINSAMT_JOBTYPE_CD: TStringField;
    CDSet1Lu_GAINSAMT_POSRK_CD: TStringField;
    CDSet1Lu_GAINSAMT_ADDR_ZIP: TStringField;
    CDSet1YEAR: TIntegerField;
    CDSet1MIN_NEW_DTE: TStringField;
    CDSet1ID: TStringField;
    CDSet1MIN_UNIT_CD: TStringField;
    CDSet1MIL_OJT_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1MIN_IN_DTE: TStringField;
    CDSet1MIN_OUT_DTE: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1DTL_DEPT_NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1MIN_DUTY: TStringField;
    CDSet1MIN_CHEM_YN: TStringField;
    CDSet1APP_ADDR: TStringField;
    CDSet1DONG_CD: TStringField;
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    BitBtn1: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure cbb_DeptClick(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure dblkcb_COSTEnter(Sender: TObject);
    procedure DBLCBox036KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxLu_MIL_OJT_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dblkcb_COSTKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbx_Dept_cdClick(Sender: TObject);
  private
    st_DeptCd : TStringList;
    Index_String : String;  {출력순서를 받기위한 변수}
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9510S: TGA9510S;

implementation

uses GADMCOT, mUtils, GA8957B;

{$R *.DFM}

procedure TGA9510S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA9510S := nil;
   Action := caFree;
end;

procedure TGA9510S.bbt_closeClick(Sender: TObject);
begin
   GA9510S.Close;
   GA9510S.Free;
end;

procedure TGA9510S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    st_DeptCd := TStringList.Create;
    CBoxYear.ItemIndex := 0;

    With GADMCOS.CDSet099 do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    CBoxYear.ItemIndex := 0 ;

    with GADMCOS do
    begin
      CDSet036.Active := False;
      CDSet036.Active := True;
      CDSet014.Active := False;
      CDSet014.Active := True;
      CDSet005.Active := False;
      CDSet005.Active := True;
      CDSet007.Active := False;
      CDSet007.Active := True;
      CDSetZIP.Active := False;
      CDSetZIP.Active := True;

      if GADMCOS.CDSet_Sysdate.Active = False then
        GADMCOS.CDSet_Sysdate.Active := True;

      // 현 시스템의 일자를 가져온다.
      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP3.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP4.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9510S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAMILSET9510					|
    //	Description	: 민방위현황을 조회한다.				|
    //	Relational Table: GAMILSET						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT '
              +'    B.MIN_YR	    YEAR,        '
              +'    B.MIN_NEW_DTE	MIN_NEW_DTE, '
              +'    A.ID		    ID,            '
              +'    B.MIN_UNIT_CD	MIN_UNIT_CD, '
              +'    B.MIL_OJT_CD	MIL_OJT_CD,  '
              +'    A.NM		    NM,            '
              +'    A.SSN		    SSN,           '
              +'    B.MIN_IN_DTE	MIN_IN_DTE,  '
              +'    B.MIN_OUT_DTE	MIN_OUT_DTE, '
              +'    A.DEPT_CD	    DEPT_CD,     '
              +'    B.DTL_DEPT_NM	DTL_DEPT_NM, '
              +'    A.JOBTYPE_CD	JOBTYPE_CD,  '
              +'    A.POSRK_CD	    POSRK_CD,  '
              +'    A.ADDR_ZIP	    ADDR_ZIP,  '
              +'    A.ADDR		    ADDR,        '
              +'    A.INTEL		    INTEL,       '
              +'    A.HOUSE_TEL	    HOUSE_TEL, '
              +'    A.PAGER_NO	    PAGER_NO,  '
              +'    A.HPHONE_NO	    HPHONE_NO, '
              +'    B.MIN_DUTY	    MIN_DUTY,  '
              +'    B.MIN_CHEM_YN	MIN_CHEM_YN, '
              +'    B.ADDR		    APP_ADDR,    '
              +'    B.DONG_CD	    DONG_CD      '
              +' FROM GAINSAMT A, GAMILSET B   '
              +' WHERE A.ID = B.ID ';

         //편성제대명
         if DBLCBox036.Text <> '' then
           sString := sString + ' AND B.MIN_UNIT_CD = ''' + DBLCBox036.KeyValue + ''' ';
         //연차
         if CBoxYear.ItemIndex = 9 then
           sString := sString + ' AND B.MIN_YR = 9 '
         else if CBoxYear.ItemIndex <> 0 then
           sString := sString + ' AND B.MIN_YR = ' + IntToStr(CBoxYear.ItemIndex) + '';

         if DBLCBoxLu_MIL_OJT_CD.Text <> '' then
           sString := sString + ' AND B.MIL_OJT_CD = ''' + DBLCBoxLu_MIL_OJT_CD.KeyValue + ''' ';

         if dblkcb_COST.Text <> '' then
           sString := sString + ' AND A.DEPT_CD = ''' + dblkcb_COST.KeyValue + ''' ';

         if (chk_1.Checked) then
           sString := sString + ' AND B.MIN_IN_DTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ';

         if (chk_2.Checked) then
           sString := sString + ' AND B.MIN_OUT_DTE BETWEEN ''' + DateToStr2(DTP3.Date) + ''' AND ''' + DateToStr2(DTP4.Date) + ''' ';

         // 화생방요원
         if chk_3.Checked then
           sString := sString + ' AND B.MIN_CHEM_YN = ''Y'' ';

         // 지원자
         if chk_4.Checked then
           sString := sString + ' AND B.MIN_APP_YN = ''Y'' ';

         sString := sString + ' AND B.MIN_IN_DTE IS NOT NULL ';
         sString := sString + ' AND B.MIN_OUT_DTE IS NULL ';

         if Index_String <> '' then
           sString := sString + ' ORDER BY ' + Index_String;

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      pl_Wait2.Visible := False;
      ShowMessage('자료가 없습니다 !');
    end;
    
  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9510S.CDSet1CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('NO').AsInteger := DataSet.RecNo;
   CDSet1Ca_ADDR.Text := CDSet1Lu_GAINSAMT_ADDR_ZIP.Text
                       + ' ' + CDSet1ADDR.Text ;

  if DataSet.FieldByName('MIN_CHEM_YN').AsString = 'Y' then
    DataSet.FieldByName('Ca_CHEM_YN').AsString := '화생방'                       
end;

procedure TGA9510S.cbb_DeptClick(Sender: TObject);
begin
  if (cbb_Dept.ItemIndex >= 0) then
  begin
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
end;

procedure TGA9510S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex]
  else
    dblkcb_COST.KeyValue := '';
  cbb_Dept.Visible := False;
  dblkcb_COST.Visible := True;
end;

procedure TGA9510S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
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

procedure TGA9510S.dblkcb_COSTEnter(Sender: TObject);
begin
  if (dblkcb_COST.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblkcb_COST.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  dblkcb_COST.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA9510S.DBLCBox036KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    DBLCBox036.KeyValue := '';
end;

procedure TGA9510S.DBLCBoxLu_MIL_OJT_CDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
    DBLCBoxLu_MIL_OJT_CD.KeyValue := '';
end;

procedure TGA9510S.dblkcb_COSTKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    dblkcb_COST.KeyValue := '';
end;

procedure TGA9510S.bbt_PreviewClick(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('출력할 내용이 없습니다 !');
      Exit;
    end;

    GA8957R := TGA8957R.create(Application);

    if Length(DBLCBox036.Text) = 0 then
      GA8957R.QRLabel22.Caption := '전체'
    else
      GA8957R.QRLabel22.Caption := DBLCBox036.Text;

    GA8957R.QRLabel17.Caption := CBoxYear.Text;
    if Length(DBLCBoxLu_MIL_OJT_CD.Text) = 0 then
      GA8957R.QRLabel18.Caption := '전체'
    else
      GA8957R.QRLabel18.Caption := DBLCBoxLu_MIL_OJT_CD.Text;

    if Length(dblkcb_COST.Text) = 0 then
      GA8957R.QRLabel19.Caption := '전체'
    else
      GA8957R.QRLabel19.Caption := dblkcb_COST.Text;

    if chk_1.Checked then
      GA8957R.QRLabel20.Caption := FormatDateTime('yyyy-mm-dd',DTP1.Date)+'~'+
                                   FormatDateTime('yyyy-mm-dd',DTP2.Date)
    else
      GA8957R.QRLabel20.Caption := '전체';

    if chk_2.Checked then
      GA8957R.QRLabel21.Caption := FormatDateTime('yyyy-mm-dd',DTP3.Date)+'~'+
                                   FormatDateTime('yyyy-mm-dd',DTP4.Date)
    else
      GA8957R.QRLabel21.Caption := '전체';

    if chk_3.Checked then
      GA8957R.QRLabel12.Enabled := True
    else
      GA8957R.QRLabel12.Enabled := False;

    if chk_4.Checked then
      GA8957R.QRLabel9.Enabled := True
    else
      GA8957R.QRLabel9.Enabled := False;

    GA8957R.QRLabel_DTE.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value+'-'+
                                   GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value+'-'+
                                   GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault;
      GA8957R.QuickRep1.preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA8957R.QuickRep1.Print;

    GA8957R.Free;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9510S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('변환할 자료가 없습니다 !');
    Exit;
  end;

  AdvExcel1.Connect;

  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label6.Caption := '자료변환 중 입니다 !';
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
        if Fields[iCol].tag = 1 then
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
          if Fields[iCol].tag <> 1 then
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

procedure TGA9510S.cbx_Dept_cdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
  SeqCaption, SeqName : String;
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;

  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];

  Index_String := '';
  for i :=1 to 4 do
  begin
        if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
             Index_String := Index_String + arr_Pn[i ,2] + ','
        else
             Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

end.
