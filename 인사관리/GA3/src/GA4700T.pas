//------------------------------------------------------------------------------
// 프로그램명 : 원외교육자관리(GA4700S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4700T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, ComCtrls, Mask, Spin, Buttons, ExtCtrls,
  DBCtrls, Db, DBClient, Variants, ADODB, Excels;

type
  TGA4700S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    DBLCBox_Edu: TDBLookupComboBox;
    SpinEd_Yr: TSpinEdit;
    SpinEd_Chasu: TSpinEdit;
    bbt_find: TBitBtn;
    bbt_close: TBitBtn;
    GroupBox2: TGroupBox;
    Panel2: TPanel;
    CDSet1: TADOQuery;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1LICNO: TStringField;
    CDSet1ORGN_NM: TStringField;
    CDSet1TEL: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1RE_EDU_YN: TStringField;
    CDSetChk: TADOQuery;
    CDSetChkEDU_YR: TStringField;
    CDSetChkEDU_CRSE_CD: TStringField;
    CDSetChkEDU_ORD_NUM: TIntegerField;
    CDSetChkSSN: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    DBGridEH1: TDBGridEH;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure CDSet1AfterPost(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4700S: TGA4700S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA4700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4700S := nil;
   Action := caFree;
end;

procedure TGA4700S.bbt_closeClick(Sender: TObject);
begin
   GA4700S.Close;
end;

procedure TGA4700S.bbt_inputClick(Sender: TObject);
begin
   if CDSet1.Active then
   begin
     CDSet1.Append;
     DBGridEH1.SelectedIndex := 0;
     DBGridEH1.SetFocus;
   end;
end;

procedure TGA4700S.bbt_deleteClick(Sender: TObject);
begin
   if CDSet1.Active then
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
         mrYes :
            CDSet1.Delete;
      end;
end;

procedure TGA4700S.bbt_saveClick(Sender: TObject);
begin
   // 변경된 레코드가 존재하면 저장되도록 설정.
   if (CDSet1.State in [dsEdit,dsInsert])  then
   begin
     CDSet1.Post;
     ShowMessage('저장되었습니다.');
   end;
end;

procedure TGA4700S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if ( State in [dsEdit, dsInsert] ) then
         case MessageDlg('변경상항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
            mrYes   : Post;
            mrCancel: CanClose := False;
         end;
end;

procedure TGA4700S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin

   //교육과정선택 콤보박스를 체크한다.
   if Trim(DBLCBox_Edu.Text) = '' then
   begin
      ShowMessage('교육과정을 선택해주세요!');
      DBLCBox_Edu.SetFocus;
      Exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     //교육과정코드와 년도,차수를 이용하여 원외교육사항을 조회한다.
     //---------------------------------------------------------------------------
     //	RPC Name	: gaa_sel_GAOEDNRT01					 |
     //	Description	: 외부교육생테이블을 년도,교육과정,차수로 조회한다.	 |
     //	Relational Table: GAOEDNRT						 |
     //---------------------------------------------------------------------------

     sString := ' SELECT * FROM GAOEDNRT '
               +' WHERE EDU_YR	  = ''' + SpinEd_Yr.Text + ''' '
               +' AND EDU_CRSE_CD =''' + DBLCBox_Edu.KeyValue + ''' '
               +' AND EDU_ORD_NUM = ' + SpinEd_Chasu.Text + ' ';

     CDSet1.SQL.Text := sString;
     CDSet1.Open;

     if CDSet1.IsEmpty then
        ShowMessage('선택된 자료가 없습니다!');

   finally
     Screen.Cursor := crDefault;
   end;  
end;

procedure TGA4700S.CDSet1AfterOpen(DataSet: TDataSet);
begin
  CDSetChk.Clone(CDSet1);
end;

procedure TGA4700S.CDSet1AfterInsert(DataSet: TDataSet);
begin
   CDSet1.FieldByName('EDU_YR').Value      := SpinEd_Yr.Text;
   CDSet1.FieldByName('EDU_CRSE_CD').Value := DBLCBox_Edu.KeyValue;
   CDSet1.FieldByName('EDU_ORD_NUM').Value := SpinEd_Chasu.Text;
   CDSet1.FieldByName('EDIT_ID').Value := '11111';
   CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGA4700S.CDSet1AfterPost(DataSet: TDataSet);
begin
   CDSetChk.Clone(CDSet1);
   DBGridEH1.Columns[0].ReadOnly := True;
   DBGridEH1.Columns[1].ReadOnly := True;
end;

procedure TGA4700S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
   begin
      //이름과 주민번호의 Null 값을 check한다.
      if (CDSet1.FieldByName('NM').Value = '') or
         (CDSet1.FieldByName('NM').Value = null) then
      begin
         ShowMessage('이름을 입력해주세요!');
         CDSet1.FieldByName('NM').FocusControl;
         Abort;
      end;
      if (CDSet1.FieldByName('SSN').Value = '') or
         (CDSet1.FieldByName('SSN').Value = null) then
      begin
         ShowMessage('주민번호를 입력해주세요!');
         CDSet1.FieldByName('SSN').FocusControl;
         Abort;
      end;

      //주민번호를 Key값으로 체크한다.
      if CDSetChk.Locate('SSN', CDSet1.FieldByName('SSN').AsString, []) then
      begin
         ShowMessage('교육생이 이미존재합니다.');
         Abort;
      end;
   end;
end;


procedure TGA4700S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   DBGridEH1.Columns[0].ReadOnly := False;
   DBGridEH1.Columns[1].ReadOnly := False; 
end;

procedure TGA4700S.BitBtn1Click(Sender: TObject);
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
      AdvExcel1.PutStrAt(iRow, 2, '원외교육자' );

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


procedure TGA4700S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
  end;
end;

end.
