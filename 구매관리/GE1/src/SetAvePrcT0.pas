unit SetAvePrcT0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ExtCtrls, StdCtrls, Buttons, Db,  
    ComCtrls,     ADODB;

type
  TSetAvePrc = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Label13: TLabel;
    Combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Bbt_Search: TBitBtn;
    DS_MtrCd: TDataSource;
    DS_AvePrc: TDataSource;
    Panel3: TPanel;
    Panel4: TPanel;
    DBGrid1: TDBGrid;
    Panel5: TPanel;
    DBGrid2: TDBGrid;
    ed_MtrCd: TEdit;
    Label2: TLabel;
    dtp_Dte: TDateTimePicker;
    Label1: TLabel;
    sbt_Go: TSpeedButton;
    bbt_Save: TBitBtn;
    BitBtn1: TBitBtn;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    CDSet_MtrCd: TADOQuery;
    CDSet_AvePrc: TADOQuery;
    procedure DBGrid2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_SearchClick(Sender: TObject);
    procedure DS_MtrCdDataChange(Sender: TObject; Field: TField);
    procedure sbt_GoClick(Sender: TObject);
    procedure ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_SaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid2ColExit(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SetAvePrc: TSetAvePrc;

implementation

uses DBT1, GeFunc, ge1_t_09_c, DBT0, GEWait;

{$R *.DFM}

procedure TSetAvePrc.DBGrid2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then SendMessage(DBGrid2.handle, WM_KEYDOWN, VK_TAB,0);
end;

procedure TSetAvePrc.Combx_MgtDeptClick(Sender: TObject);
begin
  if Combx_MgtDept.Text = '' then exit;
  with DM1 do
  begin
    CDSet_Eqal.Active := False;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
    CDSet_Eqal.Active := True;
    stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
  end;

end;

procedure TSetAvePrc.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TSetAvePrc.FormCreate(Sender: TObject);
begin
   // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      Next;
    end;
  end;
  dtp_Dte.Date := Date;

end;

procedure TSetAvePrc.Bbt_SearchClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;
   with CDSet_MtrCd do
   begin
     Close;
     SQL.Clear;
     SQL.Text := ' select Distinct                  '
               + '        A.ASSET_CLS  ASSET_CLS,   '
               + '        A.MTR_CD     MTR_CD,      '
               + '        A.MTR_SUBCD  MTR_SUBCD    '
               + '   from                           '
               + '        GEMAVPRT A, GEMTCDIT B    '
               + '  where A.ASSET_CLS = B.ASSET_CLS '
               + '   and  A.MTR_CD    = B.MTR_CD    '
               + '   and  A.MTR_SUBCD = B.MTR_SUBCD '
               + '   and  B.MGT_DEPT  = :DEPT_CD    ';
     Parameters.ParamByName('DEPT_CD').value := Combx_MgtDept.Text;
     Open;
   end;
   HideWait;
end;

procedure TSetAvePrc.DS_MtrCdDataChange(Sender: TObject; Field: TField);
begin
  with CDSet_AvePrc do
  begin
    Close;
    SQL.Clear;
    SQL.Text := ' select  A.ASSET_CLS    ASSET_CLS,                      '
              + '        A.MTR_CD        MTR_CD,                         '
              + '        A.MTR_SUBCD     MTR_SUBCD,                      '
              + '        A.OCC_DTE       OCC_DTE,                        '
              + '        A.PRC_CLS       PRC_CLS,                        '
              + '        A.T_STCK        T_STCK,                         '
              + '        A.T_STCK_MONY   T_STCK_MONY,                    '
              + '        A.AVE_PRC       AVE_PRC                         '
              + '  from GEMAVPRT A                                       '
              + ' where A.ASSET_CLS = :I_ASSET_CLS                       '
              + '  and  A.MTR_CD    = :I_MTR_CD                          '
              + '  and  A.MTR_SUBCD = :I_MTR_SUBCD                       '
              + '  and  A.OCC_DTE   = (Select Max(AA.OCC_DTE)            '
              + '                        From GEMAVPRT AA                '
              + '                       Where AA.ASSET_CLS = A.ASSET_CLS '
              + '                         and AA.MTR_CD    = A.MTR_CD    '
              + '                         and AA.MTR_SUBCD = A.MTR_SUBCD '
              + '                         and AA.OCC_DTE  <= :I_DTE)     ';
    Parameters.ParamByName('I_ASSET_CLS').value := CDSet_MtrCd.FieldByName('ASSET_CLS').AsString;
    Parameters.ParamByName('I_MTR_CD').value    := CDSet_MtrCd.FieldByName('MTR_CD').AsString;
    Parameters.ParamByName('I_MTR_SUBCD').value := CDSet_MtrCd.FieldByName('MTR_SUBCD').AsString;
    Parameters.ParamByName('I_DTE').value       := FormatDateTime('YYYY-MM-DD', dtp_Dte.Date);
    ed_MtrCd.Text := CDSet_MtrCd.FieldByName('MTR_CD').AsString;
    Open;

  end;
end;

procedure TSetAvePrc.sbt_GoClick(Sender: TObject);
begin
    if not(CDSet_MtrCd.Active) then
    begin
      MessageDlg('조회버튼을 먼저 누른후 작업하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;
    if ed_MtrCd.Text = '' then
    begin
      MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;
    if not(CDSet_MtrCd.Locate('MTR_CD',ed_MtrCd.Text,[loPartialKey])) then
     ShowMessage(ed_MtrCd.Text + ' 이란 약품코드가 존재하지 않습니다.');

end;

procedure TSetAvePrc.ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then sbt_GoClick(Sender);
end;

procedure TSetAvePrc.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TSetAvePrc.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SetAvePrc := nil;
  Action := Cafree;
end;

procedure TSetAvePrc.bbt_SaveClick(Sender: TObject);
var  rv : LongInt;
begin
   ShowWait(2);
   Application.ProcessMessages;

   with CDSet_AvePrc do
   begin
     if State in [dsEdit, dsInsert] then Post;

     rv := ge1_t_09_004(FieldByName('ASSET_CLS').AsString,
                       FieldByName('MTR_CD').AsString,
                       FieldByName('MTR_SUBCD').AsString,
                       FieldByName('OCC_DTE').AsString,
                       FieldByName('T_STCK').AsString,
                       FieldByName('T_STCK_MONY').AsString,
                       FieldByName('AVE_PRC').AsString);
     HideWait;
     if rv <= 0 then
     begin
        MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
        exit;
     end
     else
     begin
        MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
     end;
   end;
end;

procedure TSetAvePrc.FormShow(Sender: TObject);
begin
  Height := 663;
  Width  := 604;
end;

procedure TSetAvePrc.DBGrid2ColExit(Sender: TObject);
begin
  case DBGrid2.SelectedIndex of
    3   :  // 요구수량 * 추정단가 = 금액
           if (DBGrid2.Fields[2].text <> '') and (DBGrid2.Fields[3].AsFloat > 0) then
           begin
             if  Not(CDSet_AvePrc.state in [dsInsert, dsEdit]) then CDSet_AvePrc.Edit;
             DBGrid2.Columns.Items[4].Field.AsFloat := round(DBGrid2.Fields[2].AsFloat
                                                       * DBGrid2.Fields[3].AsFloat);
//             CDSet_AvePrc.Post;
             SendMessage(DBGrid2.handle, WM_KEYDOWN, VK_DOWN,1);
             SendMessage(DBGrid2.handle, WM_KEYDOWN, VK_HOME,1);
            end
            else begin
               MessageDlg(''''+'0'+''''+' 이 아닌 단가를 입력하세요.!!', mtWarning, [mbOK],0);
               SendMessage(DBGrid2.handle, WM_KEYDOWN, VK_Right,1);
               PostMessage(DBGrid2.Handle,WM_KeyDown, Vk_Left,0);
            end;
  end;
end;

procedure TSetAvePrc.SpeedButton1Click(Sender: TObject);
begin
   if not(CDSet_MtrCd.BOF) then
      CDSet_MtrCd.Prior
   else MessageDlg('자료가 없습니다.!!', mtWarning, [mbOK],0);
end;

procedure TSetAvePrc.SpeedButton2Click(Sender: TObject);
begin
   if not(CDSet_MtrCd.EOF) then
      CDSet_MtrCd.Next
   else MessageDlg('자료가 없습니다.!!', mtWarning, [mbOK],0);

end;

end.
