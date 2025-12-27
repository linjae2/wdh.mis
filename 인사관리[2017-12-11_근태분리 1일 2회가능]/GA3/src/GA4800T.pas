//------------------------------------------------------------------------------
// 프로그램명 : 보수교육이수자관리(GA4800S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4800T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Spin, Buttons, ExtCtrls, DBCtrls, Db,
  DBClient, Variants, ADODB, Excels, ComCtrls;

type
  TGA4800S = class(TForm)
    DS1: TDataSource;
    DS2: TDataSource;
    GroupBox3: TGroupBox;
    Label2: TLabel;
    DBLCBox_Edu: TDBLookupComboBox;
    Label4: TLabel;
    Label3: TLabel;
    SpinEd_Chasu: TSpinEdit;
    SpinEd_Yr: TSpinEdit;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_close: TBitBtn;
    RG1: TRadioGroup;
    GroupBox1: TGroupBox;
    DBGridEH2: TDBGridEH;
    GroupBox2: TGroupBox;
    DBGridEH3: TDBGridEH;
    Panel2: TPanel;
    Panel1: TPanel;
    Panel3: TPanel;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1ID: TStringField;
    CDSet1COMP_YN: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet2EDU_YR: TStringField;
    CDSet2EDU_CRSE_CD: TStringField;
    CDSet2EDU_ORD_NUM: TIntegerField;
    CDSet2SSN: TStringField;
    CDSet2LICNO: TStringField;
    CDSet2NM: TStringField;
    CDSet2ORGN_NM: TStringField;
    CDSet2RE_EDU_YN: TStringField;
    CDSet1ATT_PTS: TBCDField;
    CDSet1ATT: TBCDField;
    CDSet1TEST_PTS: TBCDField;
    CDSet1EDU_PTS: TBCDField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1CONFER: TBCDField;
    CDSet2TEL: TStringField;
    CDSet2ADDR: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    bbn_EXCEL1: TBitBtn;
    bbn_EXCEL2: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label5: TLabel;
    Animate1: TAnimate;
    Panel4: TPanel;
    Label1: TLabel;
    Animate2: TAnimate;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure CDSet2BeforeInsert(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure bbn_EXCEL1Click(Sender: TObject);
    procedure bbn_EXCEL2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4800S: TGA4800S;
  sCOMP_YN : String;
  
implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA4800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4800S := nil;
   Action := caFree;
end;

procedure TGA4800S.bbt_closeClick(Sender: TObject);
begin
   GA4800S.Close;
end;

procedure TGA4800S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   //교육과정선택 콤보박스를 체크한다.
   if DBLCBox_Edu.Text = '' then
   begin
      ShowMessage('교육과정을 선택해주세요!');
      DBLCBox_Edu.SetFocus;
      Exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     //---------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAEDUSAT03					|
     //	Description	: 교육과정의 이수여부를 조회한다.			|
     //	Relational Table: GAEDUSAT,GAINSAMT					|
     //---------------------------------------------------------------------------
     //교육과정코드와 년도,차수를 이용하여 원내교육사항을 조회한다.
     CDSet1.Close;
     CDSet1.SQL.Clear;

     sString := ' Select A.*,   '
               +'    B.NM NM,   '
               +'    B.SSN SSN  '
               +' From GAEDUSAT A, GAINSAMT B '
               +' WHERE A.ID = B.ID '
               +' AND A.EDU_CRSE_CD = ''' + DBLCBox_Edu.KeyValue + ''' '
               +' AND A.EDU_YR      = ''' + SpinEd_Yr.Text + ''' '
               +' AND A.EDU_ORD_NUM = ' + SpinEd_Chasu.Text + ' ';
         if RG1.ItemIndex = 1 then
           sString := sString +' AND A.COMP_YN  = ''Y'' '
         else if RG1.ItemIndex = 2 then
           sString := sString +' AND A.COMP_YN  = ''N'' ';

     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     //---------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAOEDNRT02					|
     //	Description	: 외부교육생교육과정 이수여부를 조회한다.		|
     //	Relational Table: GAOEDNRT						|
     //---------------------------------------------------------------------------
     //교육과정코드와 년도,차수를 이용하여 원외교육사항을 조회한다.
     sString := '';
     CDSet2.Close;
     CDSet2.SQL.Clear;

     sString := ' Select * From GAOEDNRT  '
               +' WHERE EDU_YR      = ''' + SpinEd_Yr.Text + ''' '
               +' AND EDU_CRSE_CD = ''' + DBLCBox_Edu.KeyValue + ''' '
               +' AND EDU_ORD_NUM = ' + SpinEd_Chasu.Text + ' ';
         if RG1.ItemIndex = 1 then
           sString := sString +' AND RE_EDU_YN  = ''Y'' '
         else if RG1.ItemIndex = 2 then
           sString := sString +' AND RE_EDU_YN  = ''N'' ';

     CDSet2.SQL.Text := sString;
     CDSet2.Open;

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA4800S.bbt_saveClick(Sender: TObject);
begin
   if (CDSet1.Active) and (CDSet2.Active) then
   begin
      if CDSet1.State in [dsEdit,dsInsert]  then
         CDSet1.Post;

      if CDSet2.State in [dsEdit,dsInsert]  then
         CDSet2.Post;
   end;
end;

procedure TGA4800S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGA4800S.CDSet2BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGA4800S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAEDUSAT')
    else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAEDUSAT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4800S.CDSet2BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet2.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet2.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet2.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet2,'GAOEDNRT')
    else if CDSet2.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GAOEDNRT');
    if iResult <> 'OK' then CDSet2.Cancel;

  finally
    Screen.Cursor :=  crDefault;
  end;
end;

procedure TGA4800S.bbn_EXCEL1Click(Sender: TObject);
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
    Label5.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '원내 보수교육이수자');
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

procedure TGA4800S.bbn_EXCEL2Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet2.IsEmpty  then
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
    Label1.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet2 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      //제목을 넣는다.
      AdvExcel1.PutStrAt(iRow, 2, '원외 보수교육이수자');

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
    CDSet2.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;

end;

end.
