//------------------------------------------------------------------------------
// 프로그램명 : 교육이수자현황(GA4450S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4450T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, Grids, DBGrids, ExtCtrls, Spin, DBGridEH, Db, DBClient,
  DBCtrls, ComCtrls, Variants, Excels, ADODB;

type
  TGA4450S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    DBLCBox037: TDBLookupComboBox;
    DBLCBox_edu: TDBLookupComboBox;
    SpinEdYear: TSpinEdit;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    Label21: TLabel;
    Label19: TLabel;
    Label3: TLabel;
    Label18: TLabel;
    DBLCBox007: TDBLookupComboBox;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox009: TDBLookupComboBox;
    DBLCBox099: TDBLookupComboBox;
    Combx_Sex: TComboBox;
    DBGridEH1: TDBGridEH;
    cbb_Dept: TComboBox;
    Label4: TLabel;
    cbb_Dept2: TComboBox;
    DBLCBox0992: TDBLookupComboBox;
    SaveDialog1: TSaveDialog;
    pl_Wait2: TPanel;
    Label5: TLabel;
    Animate1: TAnimate;
    RG_1: TRadioGroup;
    Panel5: TPanel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    CDSet_edu: TADOQuery;
    CDSet_eduEDU_CRSE_CD: TStringField;
    CDSet_eduEDU_CRSE_NM: TStringField;
    DS_edu: TDataSource;
    CDSet037: TADOQuery;
    CDSet037CCD: TStringField;
    CDSet037CODEGUBN: TStringField;
    CDSet037CODNAME: TStringField;
    CDSet037ETC: TStringField;
    CDSet037SORT: TBCDField;
    CDSet037YN: TStringField;
    DS037: TDataSource;
    AdvExcel1: TAdvExcel;
    CDSet1: TADOQuery;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_COST_UNT_CD: TStringField;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Ca_Sex: TStringField;
    CDSet1ID: TStringField;
    CDSet1Ca_Birth: TStringField;
    CDSet1NM: TStringField;
    CDSet1COMP_YN: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1Ca_NO: TIntegerField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DS037DataChange(Sender: TObject; Field: TField);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBLCBox009KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox007KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_Dept2Exit(Sender: TObject);
    procedure cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox0992Enter(Sender: TObject);
    procedure DBLCBox0992KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure RG_1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Remove_Field : TField; {콤보박스의 내용을 지우기 위한 필드}
    st_DeptCd : TStringList;
    st_DeptCd2 : TStringList;
  end;

var
  GA4450S: TGA4450S;

implementation

uses
    GADMCOT,
    mUtils

    ;

{$R *.DFM}

procedure TGA4450S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_Deptcd.Destroy;
   GA4450S := nil;
   Action := caFree;
end;

procedure TGA4450S.bbt_closeClick(Sender: TObject);
begin
   GA4450S.Close;
end;

procedure TGA4450S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;
    st_DeptCd2 := TStringList.Create;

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

    With GADMCOS.CDSet_Dept do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept2.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd2.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    CDSet037.Active := False;
    CDSet037.Active := True;

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet009.Active := False;
      CDSet009.Active := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4450S.DS037DataChange(Sender: TObject; Field: TField);
var
  sString : String;
begin
  Try
    Screen.Cursor :=  crHourglass;

    if DBLCBox037.Text <> '' then
    begin
       //교육과정명을 변경하기위해 데이터셋을 닫는다.
       CDSet_edu.Close;
       CDSet_edu.SQL.Clear;
       sString := ' SELECT '
                 +'     EDU_CRSE_CD, '	   //*교육과정코드*/
                 +'     EDU_CRSE_NM, '	   //*교육과정명*/
                 +'     EDU_CLS_CD,	 '	   //*교육구분코드*//*교육내용*/
                 +'     EDU_CTNT,    '
                 +'     EDU_PTS,		 '    //*교육평점*/
                 +'     PERSN_CON,	 '	   //*교육대상자*/
                 +'     NEC_CLS,		 '    //*필수선택구분*/
                 +'     REGDTE,		   '    //*등록일자*/
                 +'     CHA_DTE,		 '    //*변경일자*/
                 +'     YN_YN,		   '    //*부서장승인필요여부*//*재교육가능여부*/
                 +'     RE_YN        '
                 +' FROM GAEDCURT    '
                 +' WHERE EDU_CLS_CD LIKE ''' + DBLCBox037.KeyValue + ''' ';

       CDSet_edu.SQL.Text := sString;
       CDSet_edu.Open;
    end;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4450S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
{   //각조회조건이 선택되었는지를 검사한다.
   if DBLCBox_edu.Text = '' then
   begin
     ShowMessage('교육과정을 선택하세요!');
     Exit;
   end;
{
   if (DBLCBox005.KeyValue = null ) and
      (DBLCBox007.KeyValue = null ) and
      (DBLCBox099.KeyValue = null ) and
      (DBLCBox009.KeyValue = null ) then
   begin
     ShowMessage('OCS:<안내> 소속구분 조회조건을 선택하세요!');
     Exit;
   end;
}
  Try
    Screen.Cursor := crHourGlass;

    CDSet1.Close;
    CDSet1.SQL.Clear;

    if RG_1.ItemIndex = 0 then
    begin
      //---------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAEDUSAT04					|
      //	Description	: 부서,직종,직급의 교육 미/이수여부를 조회한다.		|
      //	Relational Table: GAEDUSAT,GAINSAMT, GAEDCHAT				|
      //---------------------------------------------------------------------------
      sString := ' Select '
                +'    C.EDU_SDTE	   EDU_SDTE,   '
                +'    C.EDU_EDTE	   EDU_EDTE,   '
                +'    A.ID       	   ID,         '
                +'    A.NM	   	     NM,         '
                +'    A.JOBTYPE_CD   JOBTYPE_CD, '
                +'    A.POSRK_CD 	   POSRK_CD,   '
                +'    A.DEPT_CD  	   DEPT_CD,    '
                +'    A.COST_UNT_CD   COST_UNT_CD,'
                +'    A.SSN	   	     SSN,        '
                +'    A.JOB_CD   	   JOB_CD,     '
                +'    B.EDU_ORD_NUM	 EDU_ORD_NUM,'
                +'    B.COMP_YN  	   COMP_YN     '
                +' From GAEDUSAT B, GAINSAMT A, GAEDCHAT C '
                +' WHERE A.ID = B.ID  '
                +' and  C.EDU_CRSE_CD  =* B.EDU_CRSE_CD '
                +' and	C.EDU_YR 	      =* B.EDU_YR      '
                +' and	C.EDU_ORD_NUM   =* B.EDU_ORD_NUM '
                +' and	B.EDU_YR        = ''' + SpinEdYear.Text + ''' ';
          if DBLCBox_edu.Text <> '' then
            sString := sString + ' and	B.EDU_CRSE_CD   = ''' + DBLCBox_edu.KeyValue + ''' ';

          sString := sString + ' and	A.ID IN ( SELECT ID FROM GAINSAMT ';
          sString := sString + ' WHERE 1= 1 ';

          if DBLCBox005.Text <> '' then
            sString := sString + ' and JOBTYPE_CD  = ''' + DBLCBox005.KeyValue + ''' ';
          if DBLCBox007.Text <> '' then
            sString := sString + ' and	POSRK_CD   = ''' + DBLCBox007.KeyValue + ''' ';
          if DBLCBox0992.Text <> '' then
            sString := sString + ' and	COST_UNT_CD= ''' + DBLCBox0992.KeyValue + ''' ';
          if DBLCBox099.Text <> '' then
            sString := sString + ' and	DEPT_CD    = ''' + DBLCBox099.KeyValue + ''' ';
          if DBLCBox0992.Text <> '' then
            sString := sString + ' and	JOB_CD     = ''' + DBLCBox009.KeyValue + ''' ';
          if Combx_Sex.Text = '남' then
            sString := sString + ' and SUBSTRING(SSN,7,1)= ''1'' '
          else if Combx_Sex.Text = '여' then
            sString := sString + ' and SUBSTRING(SSN,7,1)= ''2'' ';

          sString := sString + ' and	RET_DTE is null ) ';
          sString := sString + ' and	A.RET_DTE is null' ;

    end
    else
    begin
      //--------------------------------------------------------------------------
      //	RPC Name	: gaa_sel_GAEDUSAT042					|
      //	Description	: 당시부서,직종,직급의 교육 이수자를 조회한다.		|
      //	Relational Table: GAEDUSAT,GAINSAMT,GAEDCHAT				|
      //--------------------------------------------------------------------------
      sString := ' Select '
                +'    C.EDU_SDTE	   EDU_SDTE,   '
                +'    C.EDU_EDTE	   EDU_EDTE,   '
                +'    A.ID       	   ID,         '
                +'    A.NM	   	     NM,         '
                +'    A.JOBTYPE_CD 	 JOBTYPE_CD, '
                +'    A.POSRK_CD 	   POSRK_CD,   '
                +'    A.DEPT_CD  	   DEPT_CD,    '
                +'    A.COST_UNT_CD  COST_UNT_CD,'
                +'    A.SSN	   	     SSN,        '
                +'    A.JOB_CD   	   JOB_CD,     '
                +'    B.EDU_ORD_NUM	 EDU_ORD_NUM,'
                +'    B.COMP_YN  	   COMP_YN     '
                +' From GAEDUSAT B, GAINSAMT A, GAEDCHAT C '
                +' WHERE C.EDU_CRSE_CD = B.EDU_CRSE_CD '
                +' and	C.EDU_YR 	     = B.EDU_YR      '
                +' and	C.EDU_ORD_NUM  = B.EDU_ORD_NUM  ';
          if DBLCBox_edu.Text <> '' then
            sString := sString + ' and	B.EDU_CRSE_CD   = ''' + DBLCBox_edu.KeyValue + ''' ';

          sString := sString + ' and B.EDU_YR       = ''' + SpinEdYear.Text + ''' ';
          sString := sString + ' and A.ID = B.ID ';

          if DBLCBox005.Text <> '' then
            sString := sString + ' and A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ';
          if DBLCBox007.Text <> '' then
            sString := sString + ' and A.POSRK_CD   = ''' + DBLCBox007.KeyValue + ''' ';
          if DBLCBox099.Text <> '' then
            sString := sString + ' and A.DEPT_CD    = ''' + DBLCBox099.KeyValue + ''' ';
          if Combx_Sex.Text = '남' then
            sString := sString + ' and SUBSTRING(A.SSN,7,1)= ''1'' '
          else if Combx_Sex.Text = '여' then
            sString := sString + ' and SUBSTRING(A.SSN,7,1)= ''2'' ';
    end;

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;  
end;

procedure TGA4450S.CDSet1CalcFields(DataSet: TDataSet);
var
   sSex, sBirth: String;
begin
   DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
   //남녀구분과 생일을 표시한다.
   if CDSet1.FieldByName('SSN').Value <> ''  then
   begin
      sSex := Copy(CDSet1.FieldByName('SSN').Value,7,1);
      if sSex = '1' then
         CDSet1.FieldByName('Ca_Sex').Value := '남'
      else
         CDSet1.FieldByName('Ca_Sex').Value := '여';

      sBirth := Copy(CDSet1.FieldByName('SSN').Value,1,6);
      CDSet1.FieldByName('Ca_Birth').Value := sBirth;
   end;                                                 
end;

procedure TGA4450S.DBLCBox009KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox009.KeyValue := '';
end;

procedure TGA4450S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox005.KeyValue := '';
end;

procedure TGA4450S.DBLCBox007KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox007.KeyValue := '';
end;

procedure TGA4450S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox099.KeyValue := '';
end;

procedure TGA4450S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA4450S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;
    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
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

procedure TGA4450S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA4450S.cbb_Dept2Exit(Sender: TObject);
begin
  if cbb_Dept2.ItemIndex >= 0 then
  begin
    DBLCBox0992.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];
  end;

  if Length(Trim(cbb_Dept2.Text)) = 0 then
  begin
    DBLCBox0992.KeyValue := '';
  end;

  cbb_Dept2.Visible := False;
  DBLCBox0992.Visible := True;
end;

procedure TGA4450S.cbb_Dept2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;
    if cbb_Dept2.DroppedDown then
    begin
      if cbb_Dept2.ItemIndex >= 0 then
      begin
        DBLCBox0992.KeyValue := st_DeptCD2[cbb_Dept2.ItemIndex];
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

procedure TGA4450S.DBLCBox0992Enter(Sender: TObject);
begin
  if (DBLCBox0992.KeyValue <> null) then
  begin
    cbb_Dept2.ItemIndex := st_DeptCd2.IndexOf(DBLCBox0992.KeyValue);
  end
  else
    cbb_Dept2.ItemIndex := -1;

  cbb_Dept2.Visible := True;
  DBLCBox0992.Visible := False;
  cbb_Dept2.SetFocus;
end;

procedure TGA4450S.DBLCBox0992KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox0992.KeyValue := '';
end;

procedure TGA4450S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty  then
  begin
    ShowMessage('변환할 자료가 없습니다.');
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

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '교육구분: '+DBLCBox037.Text+' 교육과정명: '+
                                  DBLCBox_edu.Text+' 교육년도: '+SpinEdYear.Text );

      iRow := 2;

      //해더를 쓴다.
      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;

      //내용을 쓴다.
      iRow := 3;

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

procedure TGA4450S.RG_1Click(Sender: TObject);
begin
   if RG_1.ItemIndex = 0 then
   begin
      CDSet1.Active := False;
      DBLCBox009.Enabled  := True;
      DBLCBox0992.Enabled := True;
      DBLCBox009.Color  := clWindow;
      DBLCBox0992.Color := clWindow;
   end
   else
   begin
      CDSet1.Active := False;
      DBLCBox009.Enabled  := False;
      DBLCBox0992.Enabled := False;
      DBLCBox009.Color  := clMenu;
      DBLCBox0992.Color := clMenu;
   end;
end;

end.
