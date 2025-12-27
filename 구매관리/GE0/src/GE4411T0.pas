//--------------------------------------------------------------------------------//
//  Form Id     : GE4411S0
//  Description : 품의번호 조회
//  Remark      : 기간에 따라 조회
//
//  Table       : 품의서 공통(GECNSTCT),
//                인사(GAINSAMT)
//
//  DATE        : 1999, 6, 23
//  AUTHOR      : 김 태훈
//--------------------------------------------------------------------------------//
unit GE4411T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, 
     DBCtrls, Mask,     ADODB ;

type
  TGE4411S0 = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Query: TBitBtn;
    gbx_QueryCondition: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    dbgd1: TDBGrid;
    DS_ACPT: TDataSource;
    combx_Dept: TComboBox;
    spb1: TSpeedButton;
    stx_DeptNm: TStaticText;
    CDS_ACPT: TADOQuery;
    CDS_ACPTA_BUY_CLS: TStringField;
    CDS_ACPTA_DEPT_CD: TStringField;
    CDS_ACPTA_YR: TStringField;
    CDS_ACPTA_SEQ: TIntegerField;
    CDS_ACPTA_DTE: TStringField;
    CDS_ACPTA_TOT_MONY: TBCDField;
    CDS_ACPTA_MTR_CNT: TIntegerField;
    CDS_ACPTA_BUY_REQ_RSN: TStringField;
    CDS_ACPTA_REG_CD: TStringField;
    CDS_ACPTA_BUY_REQ_CLS: TStringField;
    CDS_ACPTA_ACPTNO: TStringField;
    CDS_ACPTA_ACPT_DTE: TStringField;
    CDS_ACPTA_CNSLT_END_CLS: TStringField;
    CDS_ACPTA_PROC_END_CD: TStringField;
    CDS_ACPTA_ID: TStringField;
    CDS_ACPTA_USER_DATE: TStringField;
    CDS_ACPTCalBuyNo: TStringField;
    CDS_ACPTcalidnm: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure dbgd1TitleClick(Column: TColumn);
    procedure combx_DeptClick(Sender: TObject);
    procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spb1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ADOQuery1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4411S0: TGE4411S0;

implementation

uses GEFunc, GE8206T0,GEWait, DBT0, DBT2;

{$R *.DFM}

procedure TGE4411S0.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE4411S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM2.CDSet3.Close;
  DM2.CDS_Dept.Close;

  GE4411S0 := nil;
  Action := caFree;
end;

procedure TGE4411S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4411S0.bbt_QueryClick(Sender: TObject);
begin
    ShowWait(1);
    Application.ProcessMessages;

    CDS_ACPT.Active := False;
    with CDS_ACPT do
    begin
       //ge0_d_01.sql geb_sel_GEBRCMST_12:
       SQL.Clear;
       SQL.Text := '  select A.BUY_CLS        A_BUY_CLS, 	                       '
                 + '         A.DEPT_CD        A_DEPT_CD,                              '
                 + '         A.YR             A_YR,                                   '
                 + '         A.SEQ            A_SEQ,                                  '
                 + '         A.DTE            A_DTE,                                  '
                 + '         A.TOT_MONY       A_TOT_MONY,                             '
                 + '         A.MTR_CNT        A_MTR_CNT,                              '
                 + '         A.BUY_REQ_RSN    A_BUY_REQ_RSN,                          '
                 + '         A.REG_CD         A_REG_CD,                               '
                 + '         A.BUY_REQ_CLS    A_BUY_REQ_CLS,                          '
                 + '         A.ACPTNO         A_ACPTNO,                               '
                 + '         A.ACPT_DTE       A_ACPT_DTE,                             '
                 + '         A.CNSLT_END_CLS  A_CNSLT_END_CLS,                        '
                 + '         A.PROC_END_CD    A_PROC_END_CD,                          '
                 + '         A.ID             A_ID,                                   '
                 + '         A.USER_DATE      A_USER_DATE                             '
                 + '  from                                                            '
                 + '       GEBRCMST A                                                 '
                 + ' Where A.DEPT_CD  = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)        '
                 + '   And A.ACPT_DTE between :ACPT_DTE_F                             '
                 + '                      and :ACPT_DTE_T                             '
                 + ' order by ACPTNO, ACPT_DTE                                        ';

      Parameters.ParamByName('I_DEPT_CD').value  := combx_Dept.Text;
      Parameters.ParamByName('ACPT_DTE_F').value := DateToStr(DTP_F.Date);
      Parameters.ParamByName('ACPT_DTE_T').value := DateToStr(DTP_T.Date);
    end;
    CDS_ACPT.Active := True;

    HideWait;

    if CDS_ACPT.RecordCount < 1 then
       MessageDlg('해당되는 자료가 없습니다.',mtinformation,[mbYes],0);
end;

procedure TGE4411S0.dbgd1TitleClick(Column: TColumn);
begin
//    CDS_ACPT.IndexFieldNames := 'A_SEQ';
end;

procedure TGE4411S0.combx_DeptClick(Sender: TObject);
begin
  if combx_Dept.Text = '' then exit;

  with DM2 do
  begin
    CDSet3.Active := False;
    CDSet3.Parameters.ParamByName('DEPTCD').value := combx_Dept.Text;
    CDSet3.Active := True;

    stx_DeptNm.Caption := CDSet3.FieldByName('DEPT_NM').AsString;
  end;

end;

procedure TGE4411S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_DeptClick(Sender);
end;

procedure TGE4411S0.spb1Click(Sender: TObject);
begin
  Application.CreateForm(TGE8206S0, GE8206S0);
  GE8206S0.ShowModal;
  combx_Dept.Text    := sDeptCd;
  stx_DeptNm.Caption := sDeptNm;
  GE8206S0.Free;

end;

procedure TGE4411S0.FormCreate(Sender: TObject);
begin
  with DM2.CDS_Dept do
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

procedure TGE4411S0.ADOQuery1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldByName('CalBuyNo').Value := FieldByName('A_BUY_CLS').AsString + '-'
                                   + FieldByName('A_DEPT_CD').AsString + '-'
                                   + FieldByName('A_YR').AsString + '-'
                                   + FieldByName('A_SEQ').AsString;

    FieldByName('CalIdNm').Value  := FieldByName('A_ID').AsString;
  end;
end;

end.
 