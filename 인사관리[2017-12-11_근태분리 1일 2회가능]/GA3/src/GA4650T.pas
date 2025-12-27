//------------------------------------------------------------------------------
// 프로그램명 : 위탁교육자현황(GA4650S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4650T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGridEH, ComCtrls, Mask, Buttons, ExtCtrls, DBCtrls,
  Db, DBClient, Variants, ADODB, Excels;

type
  TGA4650S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    Label2: TLabel;
    Label45: TLabel;
    Label1: TLabel;
    DBLCBox099: TDBLookupComboBox;
    DBLCBox009: TDBLookupComboBox;
    DateTimePicker12: TDateTimePicker;
    DateTimePicker13: TDateTimePicker;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    DBGridEH1: TDBGridEH;
    Cbb_Dept: TComboBox;
    Panel2: TPanel;
    CDSet1: TADOQuery;
    CDSet1Lu_JOB_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1EDU_CRSE_NM: TStringField;
    CDSet1EDU_COST: TFloatField;
    CDSet1TRUST_EDU_ORG: TStringField;
    CDSet1EMP_INS_YN: TStringField;
    CDSet1EDU_CLS: TStringField;
    CDSet1NM: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1Ca_Gigan: TStringField;
    CDSet1JOB_CD: TStringField;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure Cbb_DeptExit(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    st_DeptCd : TStringList;
  end;

var
  GA4650S: TGA4650S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA4650S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA4650S := nil;
   Action := caFree;
end;

procedure TGA4650S.bbt_closeClick(Sender: TObject);
begin
   GA4650S.Close;
end;

procedure TGA4650S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;
    with GADMCOS.CDSet099 do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    with GADMCOS do
    begin
      CDSet009.Active := False;
      CDSet009.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DateTimePicker12.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
      DateTimePicker13.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4650S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  //소속부서선택 콤보박스를 체크한다.
{  if DBLCBox099.Text = '' then
  begin
     ShowMessage('OCS:<안내>소속부서를 선택해주세요!');
     Exit;
  end;
}
  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GATREDUT01					|
    //	Description	: 위탁교육사항테이블을 조회한다.			|
    //	Relational Table: GATREDUT,GAINSAMT					|
    //---------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' Select '
              +'    A.ID ID,		                   '     //*개인번호*/
              +'    A.EDU_SDTE EDU_SDTE,		       '   //*교육시작일자*/
              +'    A.EDU_EDTE EDU_EDTE,			     '   //*교육종료일자*/
              +'    A.EDU_CRSE_NM EDU_CRSE_NM,    '
              +'    A.EDU_COST EDU_COST,			     '   //*교육비*/
              +'    A.TRUST_EDU_ORG TRUST_EDU_ORG,'		//*위탁교육기관*/
              +'    A.EMP_INS_YN EMP_INS_YN,		   '   //*고용보험해당여부*//*교육구분*/
              +'    A.EDU_CLS EDU_CLS,            '
              +'    B.NM NM,                      '
              +'    B.JOB_CD JOB_CD,              '
              +'    B.DEPT_CD DEPT_CD             '
              +' From GATREDUT A, GAINSAMT B '
              +' Where A.ID = B.ID ';
        if DBLCBox099.Text <> '' then
          sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';
        if DBLCBox009.Text <> '' then
          sString := sString + ' AND B.JOB_CD  = ''' + DBLCBox009.KeyValue + ''' ';

        sString := sString + ' AND A.EDU_SDTE BETWEEN ''' + DateToStr2(DateTimePicker12.Date) + ''' AND ''' + DateToStr2(DateTimePicker13.Date) + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.RecordCount < 1 then
       ShowMessage('선택된 자료가 없습니다!');

  finally
    Screen.Cursor := crDefault;
  end;        
end;

procedure TGA4650S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //교육기간을 계산한다.
   CDSet1.FieldByName('Ca_Gigan').Value :=
      CDSet1.FieldByName('EDU_EDTE').Value - CDSet1.FieldByName('EDU_SDTE').Value + 1;
end;

procedure TGA4650S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
    Cbb_Dept.ItemIndex := st_DeptCd.Indexof(DBLCBox099.KeyValue)
  else
    Cbb_Dept.ItemIndex := -1;

  Cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  Cbb_Dept.SetFocus;
end;

procedure TGA4650S.Cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;
    if Cbb_Dept.DroppedDown  then
    begin
      if Cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCd[cbb_Dept.ItemIndex];
      end;
      Cbb_Dept.DroppedDown := False;
    end
    else
    begin
      Cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA4650S.Cbb_DeptExit(Sender: TObject);
begin
  if Cbb_Dept.ItemIndex >= 0 then
    DBLCBox099.KeyValue := st_DeptCd[Cbb_Dept.ItemIndex];
  if Length(Trim(cbb_Dept.Text)) = 0 then
    DBLCBox099.KeyValue := '';

  Cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA4650S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
   DBLCBox099.KeyValue := '';
end;

procedure TGA4650S.BitBtn1Click(Sender: TObject);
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
      AdvExcel1.PutStrAt(iRow, 2, '위탁교육자' );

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

end.
