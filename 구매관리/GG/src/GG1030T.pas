unit GG1030T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, Calendar, Menus, DBGrids, Db,
  DBClient, Provider, EntProv, DBCtrls, ComCtrls, ADODB, eprovider;

type
  TGG1030S0 = class(TForm)
    Panel1: TPanel;
    lb_SeekChar: TLabel;
    ed_SeekChar: TEdit;
    bbt_Exit: TBitBtn;
    bbt_Query: TBitBtn;
    DBGrid1: TDBGrid;
    rg_Seek: TRadioGroup;
    Label1: TLabel;
    DS_LIST: TDataSource;
    SpeedButton1: TSpeedButton;
    ed_req_dept: TEdit;
    DBLuCbo: TDBLookupComboBox;
    CDSET_LIST: TADOQuery;
    CDSET_LISTMGTNO: TStringField;
    CDSET_LISTACQ_DTE: TStringField;
    CDSET_LISTMODEL_NM: TStringField;
    CDSET_LISTSZ: TStringField;
    CDSET_LISTACCT_CD: TStringField;
    CDSET_LISTASSET_OPER_DEPT: TStringField;
    CDSET_LISTPOS_CD: TStringField;
    CDSET_LISTACQ_PRC: TBCDField;
    CDSET_LISTASSET_FRCT_CD: TStringField;
    CDSET_LISTASSET_ACQ_CD: TStringField;
    CDSET_LISTMAKER_CD: TStringField;
    CDSET_LISTMAKER_NM: TStringField;
    CDSET_LISTSERIAL_NO: TStringField;
    CDSET_LISTVENDOR_CD: TStringField;
    CDSET_LISTVENDOR_NM: TStringField;
    CDSET_LISTSET_END_DTE: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure rg_SeekClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure DBLuCboClick(Sender: TObject);
    procedure ed_req_deptKeyPress(Sender: TObject; var Key: Char);
    procedure ed_req_deptExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1030S0: TGG1030S0;

implementation
uses GGDMT, GEWait;
{$R *.DFM}

procedure TGG1030S0.bbt_ExitClick(Sender: TObject);
begin
  GG1030S0.Close;
end;

procedure TGG1030S0.N1Click(Sender: TObject);
begin
  GG1030S0.Close;
end;

procedure TGG1030S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1030S0 := nil;
  Action := caFree;
end;

procedure TGG1030S0.rg_SeekClick(Sender: TObject);
begin
  if ( rg_Seek.ItemIndex = 0 ) or ( rg_Seek.ItemIndex = 2 ) then begin
    lb_SeekChar.Visible := False;
    ed_SeekChar.Visible := False;
  end else
  begin
    lb_SeekChar.Visible := True;
    ed_SeekChar.Visible := True;
    ed_SeekChar.SetFocus;
  end;
end;

procedure TGG1030S0.bbt_QueryClick(Sender: TObject);
begin
  if ed_req_dept.Text = '' then begin
    MessageDlg('사용부서를 입력하세요.!!', mtInformation, [mbOK],0);
    exit;
  end;
  ShowWait(1);
  Application.ProcessMessages;

  with CDSet_list do begin
     Active := False;
     SQL.Clear;
     Sql.Add('  Select A.MGTNO                MGTNO   ,                   ');
     Sql.Add('         B.ACQ_DTE              ACQ_DTE ,                   ');
     Sql.Add('         B.MODEL_NM             MODEL_NM,                   ');
     Sql.Add('         B.SZ                   SZ      ,                   ');
     Sql.Add('         A.ACCT_CD              ACCT_CD ,                   ');
     Sql.Add('         A.ASSET_OPER_DEPT  		ASSET_OPER_DEPT ,					  ');
     Sql.Add('         A.POS_CD   						POS_CD ,									  ');
     Sql.Add('         A.ACQ_PRC 						  ACQ_PRC , 									');
     Sql.Add('         A.ASSET_FRCT_CD  			ASSET_FRCT_CD , 						');
     Sql.Add('         B.ASSET_ACQ_CD   			ASSET_ACQ_CD , 							');
     Sql.Add('         B.MAKER_CD             MAKER_CD ,                  ');
     Sql.Add('         C.MAKER_NM             MAKER_NM ,                  ');
     Sql.Add('         B.SERIAL_NO            SERIAL_NO ,                 ');
     Sql.Add('         B.VENDOR_CD            VENDOR_CD ,                 ');
     Sql.Add('         D.VENDOR_NM            VENDOR_NM ,                 ');
     Sql.Add('         E.SET_END_DTE					SET_END_DTE 								');
     Sql.Add('   from GCFXASTT A, GCFXASDT B, GEMANCOT C, GEVNDIFT D, GGABASET E ');
     Sql.Add('   Where A.MGTNO       = B.MGTNO 								         		');
     Sql.Add('     And B.SEQNO       = 1 																	');
     Sql.Add('     And A.MGTNO       = E.EQUIP_MGTNO											');
     Sql.Add('     And B.MAKER_CD   *= C.MAKER_CD												  ');
     Sql.Add('     And B.VENDOR_CD  *= D.VENDOR_CD 												');
     Sql.Add('     And B.SEQNO    = (select min(SEQNO) from GCFXASDT where MGTNO = B.MGTNO) ');
     Sql.Add('     And A.ASSET_OPER_DEPT = :I_ASSET_OPER_DEPT						 ');
     Sql.Add('     And A.ACCT_CD IN (select ACCT_CD from GGEQDPTT where MGTDEPT = :I_MGTDEPT )');
     Parameters.ParamByName('I_ASSET_OPER_DEPT').value := ed_req_dept.Text;
     Parameters.ParamByName('I_MGTDEPT').value := s_DeptCd;
     Active := True;

     if RecordCount < 1 then begin
        HideWait;
        MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;
  end;
  HideWait;
end;

procedure TGG1030S0.FormCreate(Sender: TObject);
begin

  //with GGDMS, CDSet_USE do
  //begin
  //  if not(Active) then Open;
  //end;
end;

procedure TGG1030S0.SpeedButton1Click(Sender: TObject);
begin
   if CDSet_list.active = true then
    CDSET_list.Locate('MGTNO', Trim(ed_SeekChar.Text), []);
end;

procedure TGG1030S0.DBLuCboClick(Sender: TObject);
begin
  ed_req_dept.Text := DBLuCbo.KeyValue;
end;

procedure TGG1030S0.ed_req_deptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if TEdit(Sender) = ed_req_dept then
    begin
      DBLUCbo.KeyValue := ed_req_dept.Text;
    end;
    //PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
  end;
end;

procedure TGG1030S0.ed_req_deptExit(Sender: TObject);
begin
    if TEdit(Sender) = ed_req_dept then
    begin
      DBLUCbo.KeyValue := ed_req_dept.Text;
    end;
    //PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);

end;

end.
