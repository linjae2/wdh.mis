//------------------------------------------------------------------------------
// 프로그램명 : 교육승인(부서장)(GA4260S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4260T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, Spin, Grids, DBGrids, Buttons, ExtCtrls, DBGridEH, Db,
  DBClient, ADODB, Excels, ComCtrls;

type
  TGA4260S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    Panel1: TPanel;
    DBGridEH1: TDBGridEH;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_delete: TBitBtn;
    DS1: TDataSource;
    Edit1: TEdit;
    Label1: TLabel;
    CDSet1: TADOQuery;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1Lu_EDU_CRSE_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1REQ_DTETM: TStringField;
    CDSet1WORDER: TIntegerField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1EDU_APPR_YN: TStringField;
    CDSet1EDU_PLACE: TStringField;
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1LECT_NM: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBGridEH1CellClick(Column: TColumnEH);
    procedure FormShow(Sender: TObject);
    procedure btn_EXCELClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4260S: TGA4260S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA4260S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4260S := nil;
   Action := caFree;
end;

procedure TGA4260S.bbt_closeClick(Sender: TObject);
begin
   GA4260S.Close;
end;

procedure TGA4260S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
   //조회버튼을 누르면 Login ID를 이용하여 자기에게 교육승인을
   //요청한 부하직원을 조회한다.
   // Gloval 변수를 대입해야함.

   //---------------------------------------------------------------------------
   //	RPC Name	: gaa_sel_GAEDAPPT02					|
   //	Description	: 부서장의 교육응시자 테이블 조회.			|
   //	Relational Table: GAEDAPPT,GAEDCHAT					|
   //---------------------------------------------------------------------------
  Try
    Screen.Cursor := crHourGlass;

    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := ' Select  '
              +'    A.*, C.NM NM,          '
              +'    B.EDU_PLACE EDU_PLACE, '		//*교육장소*/
              +'    B.EDU_SDTE EDU_SDTE,	 '	  //*교육시작일*/
              +'    B.EDU_EDTE EDU_EDTE,	 '	  //*교육종료일*/
              +'    B.LECT_NM  LECT_NM     '
              +' From GAEDAPPT A, GAEDCHAT B, GAINSAMT C '
              +' Where 1 = 1 '
              +' AND A.ID           = C.ID          '
              +' AND A.EDU_CRSE_CD  = B.EDU_CRSE_CD '
              +' AND A.EDU_YR	     = B.EDU_YR      '
              +' AND A.EDU_ORD_NUM  = B.EDU_ORD_NUM';
    if Trim(edit1.text) <> '' then
    sString :=  sString  +'  and A.APPR_ID = ''' + Trim(edit1.text) + ''' ';
    CDSet1.SQL.Text := sString;
    Memo1.Text := '';
    Memo1.Text := SString;
    CDSet1.Open;
  finally
    Screen.Cursor := crDefault;
  end;      
end;

procedure TGA4260S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  if CDSet1.Active then
     case MessageDlg('삭제하시겠습니까?', mtConfirmation,
       [mbYes, mbNo], 0) of
        mrYes :
          CDSet1.Delete;
     end;
end;

procedure TGA4260S.bbt_saveClick(Sender: TObject);
begin
   // 변경된 레코드가 존재하면 저장되도록 설정.
   if (CDSet1.State in [dsEdit,dsInsert])  then
   begin
     CDSet1.Post;
     ShowMessage('저장되었습니다');
     exit;
   end;
end;

procedure TGA4260S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGA4260S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if ( State in [dsEdit, dsInsert] ) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                         [mbYes,mbNo,mbCancel], 0) of
            mrYes   : Post;
            mrCancel: CanClose := False;
         end;

end;

procedure TGA4260S.DBGridEH1CellClick(Column: TColumnEH);
begin
//   ShowMessage(IntToStr(Column.Index));
{   if Column.Index = 8 then
     if CDSet1.FieldByName('APPR_YN').Value = 'N' then
     begin
        CDSet1.Edit;
        CDSet1.FieldByName('APPR_YN').Value := 'Y';
     end
     else
     begin
        CDSet1.Edit;
        CDSet1.FieldByName('APPR_YN').Value := 'N';
     end;      }
end;

procedure TGA4260S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_edu.Active := False;  //교육과정코드
   GADMCOS.CDSet_edu.Active := True;
end;

procedure TGA4260S.btn_EXCELClick(Sender: TObject);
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


procedure TGA4260S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible then
      Memo1.Visible := False
    else
      Memo1.Visible := True;
  end;
end;

end.
