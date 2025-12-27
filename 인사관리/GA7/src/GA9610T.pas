//------------------------------------------------------------------------------
// 프로그램명 : 동원인력자원조회(GA9610S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9610T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, DBClient,
  DBGrids, ComCtrls, Excels, ADODB;

type
  TGA9610S = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    combx_Sex: TComboBox;
    DBLCBox035: TDBLookupComboBox;
    DBLCBox017: TDBLookupComboBox;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    chk_1: TCheckBox;
    DTP1: TDateTimePicker;
    Label6: TLabel;
    DTP2: TDateTimePicker;
    DBNavigator1: TDBNavigator;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    AdvExcel1: TAdvExcel;
    CDSet1: TADOQuery;
    CDSet1NO: TIntegerField;
    CDSet1ID: TStringField;
    CDSet1Lu_MIL_OJT_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1DTL_DEPT_NM: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Ca_ADDR: TStringField;
    CDSet1Lu_APP_LIC_CD: TStringField;
    CDSet1APP_LIC_YR: TStringField;
    CDSet1Lu_APP_LIC_ORG: TStringField;
    CDSet1INTEL: TStringField;
    CDSet1HOUSE_TEL: TStringField;
    CDSet1MIL_OJT_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1Lu_ADDR_ZIP: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1APP_LIC_CD: TStringField;
    CDSet1APP_LIC_ORG: TStringField;
    CDSet1PAGER_NO: TStringField;
    CDSet1HPHONE_NO: TStringField;
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    BitBtn1: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9610S: TGA9610S;

implementation

uses GADMCOT, mUtils;

{$R *.DFM}

procedure TGA9610S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA9610S := nil;
   Action := caFree;
end;

procedure TGA9610S.bbt_closeClick(Sender: TObject);
begin
   GA9610S.Close;
   GA9610S.Free;
end;

procedure TGA9610S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    CDSet1.Active:= False;
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAMILSET9610					|
    //	Description	: 동원인력자원현황을 조회한다.				|
    //	Relational Table: GAMILSET, GAINSAMT					|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT  '
              +'    A.ID	        ID,          '
              +'    A.NM	        NM,          '
              +'    B.MIL_OJT_CD	MIL_OJT_CD,  '
              +'    A.SSN	        SSN,         '
              +'    A.DEPT_CD	    DEPT_CD,     '
              +'    B.DTL_DEPT_NM	DTL_DEPT_NM, '
              +'    A.JOBTYPE_CD	JOBTYPE_CD,  '
              +'    A.POSRK_CD	    POSRK_CD,  '
              +'    A.ADDR_ZIP	    ADDR_ZIP,  '
              +'    A.ADDR	        ADDR,      '
              +'    B.APP_LIC_CD	APP_LIC_CD,  '
              +'    B.APP_LIC_YR	APP_LIC_YR,  '
              +'    B.APP_LIC_ORG	APP_LIC_ORG, '
              +'    A.INTEL	        INTEL,     '
              +'    A.HOUSE_TEL	    HOUSE_TEL, '
              +'    A.PAGER_NO	    PAGER_NO,  '
              +'    A.HPHONE_NO	    HPHONE_NO  '
              +' FROM GAINSAMT A, GAMILSET B   '
              +' WHERE A.ID = B.ID ';
        if DBLCBox035.Text <> '' then
          sString := sString + ' AND B.APP_JOBTYPE_CD = ''' + DBLCBox035.KeyValue + ''' ';

        if combx_Sex.ItemIndex = 1 then
          sString := sString + ' AND SUBSTRING(A.SSN,7,1) = ''1'' '
        else if combx_Sex.ItemIndex = 2 then
          sString := sString + ' AND SUBSTRING(A.SSN,7,1) = ''2'' ';

        if DBLCBox017.Text <> '' then
          sString := sString + ' AND B.SRVCECLS_CD = ''' + DBLCBox017.KeyValue + ''' ';

        if chk_1.Checked then
          sString := sString + ' AND B.CALL_MAN_IDTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ';

        sString := sString + ' AND B.CALL_MAN_IDTE IS NOT NULL';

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

procedure TGA9610S.CDSet1CalcFields(DataSet: TDataSet);
begin
   DataSet.FieldByName('NO').AsInteger := DataSet.RecNo;
   CDSet1Ca_ADDR.Text :=
                       CDSet1Lu_ADDR_ZIP.Text
                       + ' ' + CDSet1ADDR.Text ;
end;

procedure TGA9610S.FormCreate(Sender: TObject);
begin
  combx_Sex.ItemIndex := 0;

  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  // 현 시스템의 일자를 가져온다.
  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA9610S.BitBtn1Click(Sender: TObject);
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

end.
