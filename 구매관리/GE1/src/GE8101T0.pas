{==============================================================================
   화일이름 : GE8101T0.PAS
   작 성 일 : 1998년 10월21일
   작 성 자 : 김 태훈
   화일설명 : 구매/재고 공통관리 전표번호 관리
              수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE8101T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls, Grids, DBGrids, Buttons, Mask, Spin, Db,
      DBCtrls,     ADODB;

type
  TGE8101S0 = class(TForm)
    Panel1: TPanel;
    BBExit: TBitBtn;
    Panel2: TPanel;
    dbgd_SlipNo: TDBGrid;
    DS_SlipNo: TDataSource;
    Panel3: TPanel;
    bbt_MtrQry: TBitBtn;
    combx_SlipCls: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    combx_Dept: TComboBox;
    sbt_Dept: TSpeedButton;
    Label3: TLabel;
    sed_Yr: TSpinEdit;
    CDSet_SlipNo: TADOQuery;
    CDSet_SlipNoSLP_CLS: TStringField;
    CDSet_SlipNoDEPT_CD: TStringField;
    CDSet_SlipNoYR: TStringField;
    CDSet_SlipNoLuDeptNm: TStringField;
    CDSet_SlipNoSEQ: TIntegerField;
    CDSet_SlipNo_backup: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    procedure BBExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure sbt_DeptClick(Sender: TObject);
    procedure combx_SlipClsChange(Sender: TObject);
    procedure combx_DeptClick(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_MtrQryClick(Sender: TObject);
    procedure dbgd_SlipNoTitleClick(Column: TColumn);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE8101S0: TGE8101S0;

implementation

uses DBT0, GE8206T0, DBT1,GEFunc;

{$R *.DFM}

procedure TGE8101S0.BBExitClick(Sender: TObject);
begin
    DM1.CDSet_Dept.Active := False;
    Close;
end;

procedure TGE8101S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GE8101S0 := nil;
  GE8206S0 := nil;
end;

procedure TGE8101S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_Dept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_Dept.Items.Add(FieldbyName('DEPT_CD').AsString);
      Next;
    end;
  end;

end;

procedure TGE8101S0.sbt_DeptClick(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0,GE8206S0);
  GE8206S0.hCallForm := Self.Handle;
  GE8206S0.Visible := False;
  GE8206S0.ShowModal;
  combx_Dept.Text    := sDeptCd;
  GE8206S0.Visible := True;
  GE8206S0.Free;
  combx_SlipClsChange(combx_SlipCls);

end;

procedure TGE8101S0.combx_SlipClsChange(Sender: TObject);
var
   sAnd : String;
begin
   CDSet_SlipNo.Filtered := False;
   sAnd := '';
   CDSet_SlipNo.Filter := '';

   if (combx_SlipCls.Text <> '') then
   begin
      if (combx_SlipCls.Text = 'ALL') then
        CDSet_SlipNo.Filter := ''
      else
      begin
        CDSet_SlipNo.Filter := 'SLP_CLS = '''+ combx_SlipCls.Text+ '''';
        sAnd := ' and ';
      end;
   end;

   if (combx_Dept.Text <> '') then
   begin
      CDSet_SlipNo.Filter := CDSet_SlipNo.Filter + sAnd + 'DEPT_CD = ''' + combx_Dept.Text+ '''';
      sAnd := ' and ';
   end;

   if (sed_Yr.Text <> '') then
   begin
      CDSet_SlipNo.Filter := CDSet_SlipNo.Filter + sAnd + 'YR = ''' + sed_Yr.Text+ '''';
   end;

   CDSet_SlipNo.Filtered := True;


end;

procedure TGE8101S0.combx_DeptClick(Sender: TObject);
begin
  if combx_Dept.Text = '' then exit;

  with DM1 do
  begin
    CDSet_Eqal.Close;
    CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_Dept.Text;
    CDSet_Eqal.Open;
  end;

end;

procedure TGE8101S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_DeptClick(Sender);

end;

procedure TGE8101S0.bbt_MtrQryClick(Sender: TObject);
begin
  CDSet_SlipNo.Close;
  CDSet_SlipNo.Open;
//  showmessage(inttostr(CDSet_SlipNo.RecordCount));
end;

procedure TGE8101S0.dbgd_SlipNoTitleClick(Column: TColumn);
begin
//  if Column.FieldName = 'SLP_CLS' then
//     CDSet_SlipNo.IndexFieldNames := Column.FieldName;

end;

end.
