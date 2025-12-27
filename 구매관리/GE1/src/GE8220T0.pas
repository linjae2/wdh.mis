unit GE8220T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, Buttons, StdCtrls, DBCtrls, Mask, Db, 
         ADODB;

type
  TGE8220S0 = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Panel2: TPanel;
    Panel3: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label23: TLabel;
    Label22: TLabel;
    Label21: TLabel;
    Label18: TLabel;
    Label1: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label25: TLabel;
    Label31: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label9: TLabel;
    Label28: TLabel;
    ed_Dept: TEdit;
    stx_DeptNm: TStaticText;
    Label41: TLabel;
    combx_AcctCd: TComboBox;
    bbt_MtrQry: TBitBtn;
    sbt_Go: TSpeedButton;
    Label11: TLabel;
    Label40: TLabel;
    Label14: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label24: TLabel;
    Label26: TLabel;
    label_BuyReqYN: TLabel;
    Label5: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label27: TLabel;
    Label30: TLabel;
    Label33: TLabel;
    Label29: TLabel;
    Label32: TLabel;
    Label34: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit19: TDBEdit;
    DBEdit20: TDBEdit;
    DBEdit21: TDBEdit;
    DBEdit22: TDBEdit;
    DBEdit23: TDBEdit;
    DBEdit24: TDBEdit;
    DBEdit25: TDBEdit;
    DBEdit26: TDBEdit;
    DBEdit27: TDBEdit;
    DBEdit28: TDBEdit;
    DBEdit29: TDBEdit;
    DBEdit30: TDBEdit;
    DBEdit31: TDBEdit;
    DBEdit32: TDBEdit;
    DBEdit33: TDBEdit;
    DBEdit34: TDBEdit;
    BitBtn9: TBitBtn;
    DS_MtrQry: TDataSource;
    DS_MtrDetail: TDataSource;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit35: TDBEdit;
    DBEdit36: TDBEdit;
    DBEdit37: TDBEdit;
    DBEdit38: TDBEdit;
    CDSet_MtrQry: TADOQuery;
    CDSet_MtrDetail: TADOQuery;
    procedure ed_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure bbt_MtrQryClick(Sender: TObject);
    procedure combx_AcctCdChange(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DS_MtrQryDataChange(Sender: TObject; Field: TField);
    procedure sbt_GoClick(Sender: TObject);
    procedure ed_DeptExit(Sender: TObject);
  private
    { Private declarations }
     procedure SetQry(aQry: TADOQuery; aDept, aACCTCD: String);
  public
    { Public declarations }
  end;

var
  GE8220S0: TGE8220S0;

implementation

uses DBT1, GeFunc, GEWait, DBT0;

{$R *.DFM}

procedure TGE8220S0.ed_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
    combx_AcctCd.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      CDSet_ACCT_CD.Close;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := ed_Dept.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14            
      CDSet_ACCT_CD.Open;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        combx_AcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;
  end;
end;

procedure TGE8220S0.FormShow(Sender: TObject);
begin
  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
  ed_Dept.Text := GetDept(s_UserId);
  Width := 900;
  Height := 603;
end;

procedure TGE8220S0.bbt_MtrQryClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

///// 2007-11-26 (*)
{   CDSet_MtrQry.Close;
   CDSet_MtrQry.Parameters.ParamByName('I_MGT_DEPT').Value := ed_Dept.Text;
   CDSet_MtrQry.Open;
//   CDSet_MtrQry.IndexFieldNames := 'ACCT_CD;MTR_CD';
}
   SetQry(CDSet_MtrQry, ed_Dept.Text, combx_AcctCd.Text);
/////////////////
   HideWait;

end;

procedure TGE8220S0.combx_AcctCdChange(Sender: TObject);
begin
//// 2007-11-26 (*)
{
  CDSet_MtrQry.Filter := 'ACCT_CD = '''+ combx_AcctCd.Text+ '''';
  CDSet_MtrQry.Filtered := True;
}
   SetQry(CDSet_MtrQry, ed_Dept.Text, combx_AcctCd.Text);
/////////
end;

procedure TGE8220S0.BitBtn9Click(Sender: TObject);
begin
  Close;
end;

procedure TGE8220S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GE8220S0 := nil;
  Action := Cafree;
end;

procedure TGE8220S0.DS_MtrQryDataChange(Sender: TObject; Field: TField);
begin
   CDSet_MtrDetail.Close;
	 CDSet_MtrDetail.Parameters.ParamByName('I_ASSET_CLS').Value := CDSet_MtrQry.FieldByName('ASSET_CLS').AsString;
   CDSet_MtrDetail.Parameters.ParamByName('I_MTR_CD').Value := CDSet_MtrQry.FieldByName('MTR_CD').AsString;
	 CDSet_MtrDetail.Parameters.ParamByName('I_MTR_SUBCD').Value := CDSet_MtrQry.FieldByName('MTR_SUBCD').AsString;
   CDSet_MtrDetail.Open;
//  showmessage(inttostr( CDSet_MtrDetail.RecordCount));
end;

procedure TGE8220S0.sbt_GoClick(Sender: TObject);
var
  sMtrCd: String;
begin
    if not(CDSet_MtrQry.Active) then
    begin
      MessageDlg('조회버튼을 먼저 누른후 작업하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;
    if DBEdit2.Field.AsString = '' then
    begin
      MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
      exit;
    end;

///// 2007-11-26 (*)
//    if CDSet_MtrDetail.State in [dsEdit, dsInsert] then CDSet_MtrDetail.Post;
//    if not(CDSet_MtrQry.Locate('MTR_CD',DBEdit2.Field.AsString,[loPartialKey])) then
//     ShowMessage(DBEdit2.Field.AsString + ' 이란 물품코드가 존재하지 않습니다.');

   if CDSet_MtrDetail.State in [dsEdit, dsInsert] then
      sMtrCd := Trim(DBEdit2.Text)
   else
      sMtrCd := Trim(DBEdit2.Field.AsString);

    if not(CDSet_MtrQry.Locate('MTR_CD', sMtrCd, [loPartialKey])) then
      ShowMessage(sMtrCd + ' 이란 물품코드가 존재하지 않습니다.');

///////////////////

end;

procedure TGE8220S0.ed_DeptExit(Sender: TObject);
begin
    stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
    combx_AcctCd.Items.Clear;

    // 관리부서에 따른 계정과목을 조회한다.
    with DM1, CDSet_ACCT_CD do
    begin
      CDSet_ACCT_CD.Close;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := ed_Dept.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14            
      CDSet_ACCT_CD.Open;
      if RecordCount <= 0 then exit;
      First;
      while not EOF do
      begin
        combx_AcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
        Next;
      end;
    end;
end;

procedure TGE8220S0.SetQry(aQry: TADOQuery; aDept, aACCTCD: String);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT distinct ASSET_CLS,    '
                + '            	  MTR_CD,       '
                + '            	  MTR_SUBCD,    '
                + '  		        ACCT_CD       '
                + '  FROM GEMTRCLT               '
                + ' WHERE MGT_DEPT = :I_MGT_DEPT ';

      if Trim(aACCTCD) <> '' then
      begin
         SQL.Add(' and ACCT_CD = :I_ACCT_CD');
         Parameters.ParamByName('I_ACCT_CD').Value := Trim(aACCTCD);
      end;
      Parameters.ParamByName('I_MGT_DEPT').Value := Trim(aDept);
      Open;
   end;
end;


end.
