//------------------------------------------------------------------------------
// 프로그램명 : 일자별주차수입금관리(GA9460S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9460T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, StdCtrls, Grids, DBGrids, ComCtrls, Buttons, ExtCtrls, Spin,
  DBCtrls, ADODB;

type
  TGA9460S = class(TForm)
    Panel3: TPanel;
    bbt_find: TBitBtn;
    DTP1: TDateTimePicker;
    Label12: TLabel;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    se_Year: TSpinEdit;
    Label1: TLabel;
    se_Month: TSpinEdit;
    Label2: TLabel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    CDSet1: TADOQuery;
    CDSet1DTE: TStringField;
    CDSet1AMPM: TStringField;
    CDSet1TOTAL: TBCDField;
    CDSet1COM: TBCDField;
    CDSet1CASH: TBCDField;
    CDSet1OVERPAID: TBCDField;
    CDSet1CARCNT: TBCDField;
    CDSet1JANG: TBCDField;
    CDSet1JUNG: TBCDField;
    CDSet1SU: TBCDField;
    CDSet1COUPON: TBCDField;
    CDSet1C_NO: TStringField;
    CDSet1CARCNT2: TBCDField;
    CDSet1ETC_AMT: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1COM_J: TBCDField;
    CDSet1CASH_J: TBCDField;
    CDSet1OVERPAID_J: TBCDField;
    CDSet1C_NO2: TStringField;
    CDSet1C_NO3: TStringField;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    bbt_print2: TBitBtn;
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DTP1KeyPress(Sender: TObject; var Key: Char);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_inputClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure CDSet1COMChange(Sender: TField);
    procedure bbt_print2Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    nCnt : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9460S: TGA9460S;

implementation

uses
    GADMCOT,
    mUtils,
    GA9450B,
    GA9451B,
    GA9452T
    ;

{$R *.DFM}

procedure TGA9460S.bbt_saveClick(Sender: TObject);
begin
   With CDSet1 do
   begin
     Post;
     ShowMessage('저장되었습니다 !');
   end;
end;

procedure TGA9460S.bbt_deleteClick(Sender: TObject);
var
  nIndex,Cnt : Integer;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

{  nIndex := ltbx_CarRegNo.Items.IndexOf(CDSet1.FieldByName('CAR_REGNO').AsString);
  if nIndex >= 0 then
  begin
    Cnt := StrToInt(ltbx_Cnt.Items[nIndex]);
    Cnt := Cnt-CDSet1.FieldByName('CNT').AsInteger;

    ltbx_Cnt.Items[nIndex] := IntToStr(Cnt);
  end;
}
  With CDSet1 do
  begin
    Delete;
    ShowMessage('삭제되었습니다 !');
  end;
end;

procedure TGA9460S.bbt_findClick(Sender: TObject);
var
  sDate, sString : String;
  nIndex,Cnt : Integer;
begin
  with CDSet1 do
  begin
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
    begin
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                       [mbYes,mbNo,mbCancel], 0 ) of
          mrYes : bbt_saveClick(Sender);
          mrCancel : Exit;
        end;
    end;
  end;

  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCDT					|
    //	Description	: 일별주차권 수입테이블을 조회한다.			|
    //	Relational Table: GAVEHCDT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sDate := se_Year.Text;
    if (se_Month.Value < 10) then
      sDate := sDate+'0'+se_Month.Text
    else
      sDate := sDate+se_Month.Text;

    sString := ' SELECT * FROM GAVEHCDT '
              +' WHERE DTE LIKE ''' + sDate+'%'' '
              +' ORDER BY DTE, AMPM';
              
    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if (CDSet1.IsEmpty) and (Sender is TBitBtn) then
    begin
      ShowMessage('자료가 없습니다 !');
      Exit;
    end;

  finally
    CDSet1.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9460S.FormCreate(Sender: TObject);
var
  sDate : String;
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  se_Year.Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsInteger;
  se_Month.Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsInteger;

end;

procedure TGA9460S.DTP1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_findClick(Sender);
  end;
end;

procedure TGA9460S.DTP1CloseUp(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA9460S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   try
     if Key = #13 then
     begin
       Key := #0;
       with TDBGrid(Sender) do
       begin
         if SelectedIndex = (FieldCount -1) then
           SelectedIndex := 0
         else if SelectedIndex = 1 then
           SelectedIndex := 0
         else
           SelectedIndex := SelectedIndex + 1;

         if (SelectedIndex = 1) and (Columns[1].ReadOnly) then
         begin
           SelectedIndex := 0;
         end;
       end;
     end;
   finally
   end;
end;

procedure TGA9460S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하세요 !');
    Exit;
  end;

  CDSet1.Append;
  DBGrid1.SelectedIndex := 1;
  DBGrid1.SetFocus;
end;

procedure TGA9460S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
{  with CDSet1 do
  begin
    if (Modified) or ( changecount > 0 ) or ( State in [dsEdit, dsInsert] ) then
    begin
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                       [mbYes,mbNo,mbCancel], 0 ) of
          mrYes : bbt_saveClick(Sender);
          mrCancel : Exit;
        end;
    end;
  end;
}
  GA9460S := nil;
  Action := caFree;
end;

procedure TGA9460S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA9460S.bbt_PreviewClick(Sender: TObject);
begin

  if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9451R := TGA9451R.create(Application);

    GA9451R.QRLabelCur.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA9451R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA9451R.QuickRep1.Print;

    GA9451R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9460S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('DTE').Value := DateToStr2(DTP1.DateTime) ;
end;

procedure TGA9460S.CDSet1COMChange(Sender: TField);
begin
   with CDSet1 do
   begin
      Edit;
      //현금 = 전산액- 환불액
      FieldByName('CASH').AsFloat
         := FieldByName('COM').AsFloat
          + FieldByName('OVERPAID').AsFloat ;

      //수입금총액 = 현금 + 장기주차료 + 정기권 + 수작업 + 주차권수입 + 기타수입
      FieldByName('TOTAL').AsFloat
         := FieldByName('CASH').AsFloat   + FieldByName('JANG').AsFloat
          + FieldByName('JUNG').AsFloat   + FieldByName('SU').AsFloat
          + FieldByName('COUPON').AsFloat + FieldByName('ETC_AMT').AsFloat ;
   end;
end;

procedure TGA9460S.bbt_print2Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA9452S = nil then
   begin
    GA9452S := TGA9452S.create(Application); //화면을 활성화
    GA9452S.show
   end
   else
   begin
     GA9452S.WindowState := wsNormal;
     GA9452S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝

end;

procedure TGA9460S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;

        mrCancel : CanClose := False;
    end;

end;

procedure TGA9460S.CDSet1BeforePost(DataSet: TDataSet);
begin
  GADMCOS.CDSet_Sysdate.Active := True;
  CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
end;

end.
