(*   프로그램명 : GB1000S-급여HISTORY관리
     서버명     :
     개발일자   :
     개발자명   :
*)
unit GB1000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids{, DBGridEH},
  DBCtrls, Db,  ADODB, BaseGrid, AdvGrid, AdvObj;

type
  TGB1000S = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Insert: TBitBtn;
    DS1: TDataSource;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    gbx_Sv_Dt: TGroupBox;
    Label1: TLabel;
    dtp_Fdt: TDateTimePicker;
    dtp_Tdt: TDateTimePicker;
    rg_Qry_Cond: TRadioGroup;
    gbx_Ctnt: TGroupBox;
    ed_Ctnt: TEdit;
    CDSet1: TADOQuery;
    CDSet1MAK_DT: TStringField;
    CDSet1SEQ: TIntegerField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1MAK_PERS: TStringField;
    CDSet1MAK_CTNT: TStringField;
    Panel3: TPanel;
    Panel4: TPanel;
    sg_Grid: TAdvStringGrid;
    Comm_Edit: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure rg_Qry_CondClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ed_CtntKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure sg_GridSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
  private
    { Private declarations }
    iResult : String;
  public
    { Public declarations }
  end;

var
  GB1000S: TGB1000S;

implementation

uses GBDMT,mUtils, GASPLHT, PCLASS2;

{$R *.DFM}

procedure TGB1000S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
     dtp_Fdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
     dtp_Tdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
end;

procedure TGB1000S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    CDSet1.Post;
                end;
        mrCancel : CanClose := False;
    end;
    GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB1000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1000S := nil;
  Action := caFree;
end;

procedure TGB1000S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1000S.Close;
end;

procedure TGB1000S.rg_Qry_CondClick(Sender: TObject);
begin
  if rg_Qry_Cond.ItemIndex = 1 then
    gbx_Sv_Dt.Visible := True
  else
    gbx_Sv_Dt.Visible := False;
end;

procedure TGB1000S.ed_CtntKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB1000S.bbt_QueryClick(Sender: TObject);
var fdate,tdate:String;
    m_MAK_DT_F,m_MAK_DT_L,m_MAK_CTNT : Variant;
    nRow : Integer;
begin

  AutoClearGrid2(sg_Grid);
   
  if dtp_Fdt.Date > dtp_Tdt.Date then
  begin
    MessageDlg('종료일이 시작일보다 작습니다.',mtInformation,[mbOK],0);
    dtp_Fdt.Date := dtp_Tdt.Date;
    dtp_Fdt.SetFocus;
    Exit;
  end;

  if rg_Qry_Cond.ItemIndex = 0 then {전체조회를 선택하면}
  begin
    m_MAK_DT_F := '';
    m_MAK_DT_L := '';
    if Trim(ed_Ctnt.Text) <> '' then
    m_MAK_CTNT := Trim(ed_Ctnt.Text);
  end
  else
  begin
    m_MAK_DT_F := DateToStr2(dtp_Fdt.Date);
    m_MAK_DT_L := DateToStr2(dtp_Tdt.Date);
    if Trim(ed_Ctnt.Text) <> '' then
    m_MAK_CTNT := Trim(ed_Ctnt.Text);
  end;

  with CDSet1 do
  begin
     Try
          Sql.Clear;
          Sql.Add(' SELECT   MAK_DT,   SEQ, MAK_CTNT  ,MAK_PERS, ');
          Sql.Add(' EDIT_DT , EDIT_ID   FROM  GBHSTRYT  ');
          Sql.Add(' WHERE  1  = 1 ');
          if Trim(ed_Ctnt.Text) <> '' then
               Sql.Add(' AND  MAK_CTNT  LIKE ' + '''%' + Trim(ed_Ctnt.Text) + '%'' ');
          if rg_Qry_Cond.ItemIndex = 1 then
          begin
               Sql.Add('   AND  MAK_DT >=:MAK_DT_F ');
               Sql.Add('   AND  MAK_DT <=:MAK_DT_L ');
               Parameters.ParamByName('MAK_DT_F').Value   :=  m_MAK_DT_F;
               Parameters.ParamByName('MAK_DT_L').Value   :=  m_MAK_DT_L;
          end;
          open;
          if CDSet1.RecordCount < 1 then
            ShowMessage('해당 자료가 없습니다')
          else
          begin
            bbt_Delete.Enabled := True;
            bbt_Save.Enabled := True;
            nRow := 1;
            First;
            While Not Eof do
            begin
              with sg_Grid do
              begin
                Cells[1,nRow] := InsertBar(FieldByName('MAK_DT').AsString);
                Cells[2,nRow] := InsertBar(FieldByName('EDIT_DT').AsString);
                Cells[3,nRow] := FieldByName('EDIT_ID').AsString;
                Cells[4,nRow] := FieldByName('MAK_CTNT').AsString;
                ColWidths[4] := 0;
              end;
              Inc(nRow);
              sg_Grid.RowCount := nRow;
              Next;
            end;
          end;
     finally
     end;
  end;
end;

procedure TGB1000S.bbt_InsertClick(Sender: TObject);
begin

  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;
  sg_Grid.RowCount :=  MaxRow_Return(sg_Grid) + 1;
  sg_Grid.AddRow;
  sg_Grid.SelectRange(1,sg_Grid.ColCount - 1,sg_Grid.RowCount - 1,sg_Grid.RowCount - 1);
  Comm_Edit.Text := '';
end;

procedure TGB1000S.CDSet1BeforePost(DataSet: TDataSet);
begin
{
  if ( CDSet1SEQ.IsNull = True ) then
  begin
    ShowMessage('순번을 입력하십시요');
    DBGridEH1.SelectedField := CDSet1SEQ;
    Exit;
  end;
  GBDMS.CDSet_Sysdate.Active := True;
  CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
  GBDMS.CDSet_Sysdate.Active := False;
  CDSet1EDIT_ID.Value := s_UserId; //추후 수정요망
  if CDSet1.State in [dsInsert] then
       iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBHSTRYT')
  else if CDSet1.State in [dsEdit] then
       iResult := FAllTableFieldUpDateQuery_I(CDSet1,'GBHSTRYT');
  if iResult <> 'OK' then  CDSet1.Cancel;
}
end;

procedure TGB1000S.sg_GridSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin
  Comm_Edit.Lines.Text :=  sg_Grid.Cells[4,ARow];
end;

end.
