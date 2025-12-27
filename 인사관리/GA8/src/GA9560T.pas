//------------------------------------------------------------------------------
// 프로그램명 : 예비군현황조회(GA9560S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9560T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, Buttons, ExtCtrls, Grids, DBGridEH, Spin, Db, DBClient,
  DBGrids, DBCtrls, ComCtrls, Variants, ADODB, Excels;

type
  TGA9560S = class(TForm)
    DS1: TDataSource;
    SaveDialog1: TSaveDialog;
    DBNavigator1: TDBNavigator;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label26: TLabel;
    Label59: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label2: TLabel;
    Label32: TLabel;
    cbb_Dept: TComboBox;
    dblkcb_COST: TDBLookupComboBox;
    CBoxYear: TComboBox;
    DTP2: TDateTimePicker;
    DTP3: TDateTimePicker;
    DTP1: TDateTimePicker;
    DTP4: TDateTimePicker;
    chk_1: TCheckBox;
    chk_2: TCheckBox;
    DBLCBoxLu_VET_CLS: TDBLookupComboBox;
    DBLCBoxLu_MIL_CLS_CD: TDBLookupComboBox;
    Panel4: TPanel;
    Panel5: TPanel;
    gbx_3401B: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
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
    DBGrid1: TDBGrid;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    CDSet1: TADOQuery;
    CDSet1NO: TIntegerField;
    CDSet1Lu_GAMILSET_MIL_OJT_CD: TStringField;
    CDSet1Lu_GAINSAMT_JOBTYPE_CD: TStringField;
    CDSet1Lu_GAINSAMT_POSRK_CD: TStringField;
    CDSet1Lu_GAMILSET_RK_CD: TStringField;
    CDSet1Lu_GAMILSET_MIL_CLS_CD: TStringField;
    CDSet1Lu_GAMILSET_SRVCECLS_CD: TStringField;
    CDSet1Ca_ADDR: TStringField;
    CDSet1Lu_GAINSAMT_ADDR_ZIP: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    CDSet1YEAR: TIntegerField;
    CDSet1ID_1: TStringField;
    CDSet1MILSERVE_SDTE: TStringField;
    CDSet1MILSERVE_EDTE: TStringField;
    CDSet1MIL_CLS_CD: TStringField;
    CDSet1MIL_OJT_CD: TStringField;
    CDSet1RK_CD: TStringField;
    CDSet1MIL_NO: TStringField;
    CDSet1MILDIS_CLS_CD: TStringField;
    CDSet1MIL_NO_CD: TStringField;
    CDSet1EXEMP_GRD: TStringField;
    CDSet1EXEMP_DTE: TStringField;
    CDSet1VET_CLS: TStringField;
    CDSet1CALL_UNT_NM: TStringField;
    CDSet1MIL_DIS_UNT: TStringField;
    CDSet1MIL_DIS_ORD: TStringField;
    CDSet1MIL_DIS_DUTY: TStringField;
    CDSet1MIN_JOB_CD: TStringField;
    CDSet1MIN_UNIT_CD: TStringField;
    CDSet1MIN_APP_YN: TStringField;
    CDSet1MIN_CHEM_YN: TStringField;
    CDSet1DTL_DEPT_NM: TStringField;
    CDSet1DONG_CD: TStringField;
    CDSet1APP_JOBTYPE_CD: TStringField;
    CDSet1APP_LIC_CD: TStringField;
    CDSet1APP_LIC_ORG: TStringField;
    CDSet1APP_LIC_YR: TStringField;
    CDSet1VET_IN_DTE: TStringField;
    CDSet1VET_OUT_DTE: TStringField;
    CDSet1MIN_NEW_DTE: TStringField;
    CDSet1MIN_IN_DTE: TStringField;
    CDSet1MIN_OUT_DTE: TStringField;
    CDSet1CALL_MAN_IDTE: TStringField;
    CDSet1CALL_MAN_ODTE: TStringField;
    CDSet1TEL: TStringField;
    CDSet1APP_LIC_NO: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1FLAG: TStringField;
    CDSet1APP_CLS: TStringField;
    CDSet1MIN_YR: TIntegerField;
    CDSet1ADDR_1: TStringField;
    CDSet1MIN_DUTY: TStringField;
    CDSet1MIL_OJT_NM: TStringField;
    CDSet1SRVCECLS_CD: TStringField;
    AdvExcel1: TAdvExcel;
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    BitBtn1: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_findClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dblkcb_COSTEnter(Sender: TObject);
    procedure dblkcb_COSTKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_DeptClick(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBLCBoxLu_VET_CLSKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBoxLu_MIL_CLS_CDKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CBoxYearKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbx_Dept_cdClick(Sender: TObject);
  private
    st_DeptCd : TStringList;
    Index_String : String;  {출력순서를 받기위한 변수}
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9560S: TGA9560S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA9560S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA9560S := nil;
   Action := caFree;
end;

procedure TGA9560S.bbt_closeClick(Sender: TObject);
begin
   GA9560S.Close;
   GA9560S.Free;
end;

procedure TGA9560S.CDSet1CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('NO').AsInteger := DataSet.RecNo;
   CDSet1Ca_ADDR.Text :=
                       CDSet1Lu_GAINSAMT_ADDR_ZIP.Text
                       + ' ' + CDSet1ADDR.Text ;
end;

procedure TGA9560S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;
    pl_Wait2.Visible := True;

    SysDelay(1);

    //#+------------------------------------------------------------------------------+
    //#|	RPC Name	: gaa_sel_GAMILSET9560					|
    //#|	Description	: 예비군현황을 조회한다.				|
    //#|	Relational Table: GAMILSET						|
    //#+------------------------------------------------------------------------------+
    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := ' SELECT '
              +'    A.ID, '
              +'    A.NM,          '
              +'    A.SSN,         '
              +'    A.DEPT_CD,       '
              +'    A.JOBTYPE_CD,    '
              +'    A.POSRK_CD,      '
              +'    A.ADDR_ZIP,      '
              +'    A.ADDR,          '
              +'    A.INTEL,         '
              +'    A.HOUSE_TEL,     '
              +'    A.PAGER_NO,      '
              +'    A.HPHONE_NO,     '
              +'    ISNULL(DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE())), 0)+1 YEAR, '
              +'    B.* '
              +' FROM GAINSAMT A, GAMILSET B '
              +' WHERE A.ID = B.ID           '
              +' AND B.VET_OUT_DTE IS NULL   ';

         if DBLCBoxLu_VET_CLS.Text <> '' then
           sString := sString +' AND B.VET_CLS = ''' + DBLCBoxLu_VET_CLS.KeyValue + ''' ';
         if DBLCBoxLu_MIL_CLS_CD.Text <> '' then
           sString := sString +' AND B.MIL_CLS_CD = ''' + DBLCBoxLu_MIL_CLS_CD.KeyValue + ''' ';
         if dblkcb_COST.Text <> '' then
           sString := sString +' AND A.DEPT_CD = ''' + dblkcb_COST.KeyValue + ''' ';
         // 전입일자
         if chk_1.Checked then
           sString := sString +' AND VET_IN_DTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ';
         // 전출일자
         if chk_2.Checked then
           sString := sString +' AND VET_OUT_DTE BETWEEN ''' + DateToStr2(DTP3.Date) + ''' AND ''' + DateToStr2(DTP4.Date) + ''' ';

        //연차
         case  CBoxYear.ItemIndex of
         0:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''0'' AND ''40'' ';
          end;
         1:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''0'' AND ''0'' ';
          end;
         2:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''1'' AND ''1'' ';
          end;
         3:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''2'' AND ''2'' ';
          end;
         4:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''3'' AND ''3'' ';
          end;
         5:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''4'' AND ''4'' ';
          end;
         6:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''5'' AND ''5'' ';
          end;
         7:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''6'' AND ''6'' ';
          end;
         8:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''7'' AND ''7'' ';
          end;
         9:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''8'' AND ''8'' ';
          end;
         10:
          begin
            sString := sString + ' AND CONVERT(VARCHAR, DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(DATETIME,  GETDATE()))) ';
            sString := sString + ' BETWEEN ''9'' AND ''40'' ';
          end;
         end;

         if Index_String <> '' then
           sString := sString + ' ORDER BY ' + Index_String;

    CDSet1.SQL.Text := sString;
    CDSet1.Active:= True;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('자료가 없습니다 !');
    end;
    
  finally
    Screen.Cursor := crDefault;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9560S.FormShow(Sender: TObject);
begin
   with GADMCOS do
   begin
     CDSet014.Active := True;
     CDSet005.Active := True;
     CDSet007.Active := True;
     CDSet013.Active := True;
     CDSet015.Active := True;
     CDSet017.Active := True;
     CDSetZIP.Active := True;
     CDSet099.Active := True;
   end;

   //초기화
   CBoxYear.ItemIndex := 0 ;
end;

procedure TGA9560S.dblkcb_COSTEnter(Sender: TObject);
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

procedure TGA9560S.dblkcb_COSTKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    dblkcb_COST.KeyValue := '';
end;

procedure TGA9560S.cbb_DeptClick(Sender: TObject);
begin
  if (cbb_Dept.ItemIndex >= 0) then
  begin
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
end;

procedure TGA9560S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end
  else
    dblkcb_COST.KeyValue := '';
  cbb_Dept.Visible := False;
  dblkcb_COST.Visible := True;
end;

procedure TGA9560S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA9560S.FormCreate(Sender: TObject);
begin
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
end;

procedure TGA9560S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('자료가 없습니다 !');
    exit;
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
    Label6.Caption := '자료변환 중 입니다...';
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
    Label6.Caption := '자료조회 중 입니다...';
    Screen.Cursor := crDefault;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
  end;
end;

procedure TGA9560S.DBLCBoxLu_VET_CLSKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    DBLCBoxLu_VET_CLS.KeyValue := '';
end;

procedure TGA9560S.DBLCBoxLu_MIL_CLS_CDKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
    DBLCBoxLu_MIL_CLS_CD.KeyValue := '';
end;

procedure TGA9560S.CBoxYearKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    CBoxYear.ItemIndex := -1;
end;

procedure TGA9560S.cbx_Dept_cdClick(Sender: TObject);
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
