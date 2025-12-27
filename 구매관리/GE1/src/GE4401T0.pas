//--------------------------------------------------------------------------------//
//  Form Id     : GE4401S0
//  Description : 물품별 납품지시 이행 현황 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 26
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4401T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, DBCtrls, Db,
     ADODB;

type
  TGE4401S0 = class(TForm)
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    bbt_Exit: TBitBtn;
    bbt_Query: TBitBtn;
    Edit_MtrCd: TEdit;
    Edit_Subcd: TEdit;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    DS_CONT: TDataSource;
    CDSet_CON: TADOQuery;
    CDSet_CONA_CONT_EDTE: TStringField;
    CDSet_CONA_CNSLT_NO: TStringField;
    CDSet_CONA_DEPT_CD: TStringField;
    CDSet_CONA_VENDOR_CD: TStringField;
    CDSet_CONA_PUTIN_NO: TStringField;
    CDSet_CONE_QTY: TFloatField;
    CDSet_CONB_CONT_POINT_QTY: TFloatField;
    CDSet_CONC_ASSET_CLS: TStringField;
    CDSet_CONC_MTR_CD: TStringField;
    CDSet_CONC_MTR_SUBCD: TStringField;
    CDSet_CONC_SZ: TStringField;
    CDSet_CONC_UNT: TStringField;
    CDSet_CONC_MTR_NM_KOR: TStringField;
    CDSet_CONLuDeptNm: TStringField;
    CDSet_CONLuVendorNm: TStringField;
    CDSet_CONCaPutInNo: TStringField;
    CDSet_CONCONT_SEND_NO: TStringField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure sbt_MulpumClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet_CON_backupCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4401S0: TGE4401S0;

implementation

uses DBT1, GeFunc, DBT0, GEWait;

{$R *.DFM}

procedure TGE4401S0.bbt_ExitClick(Sender: TObject);
begin
  GE4401S0.Close;
end;

procedure TGE4401S0.sbt_MulpumClick(Sender: TObject);
begin
//FormMulpumShow;
end;

procedure TGE4401S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GE4401S0 := nil;
  Action := caFree;
end;

procedure TGE4401S0.bbt_QueryClick(Sender: TObject);
begin
  if ((Edit_MtrCd.Text = '') or (Edit_Subcd.Text = '')) then
  begin
    MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK],0);
    exit;
  end;
  ShowWait(1);
  Application.ProcessMessages;
  with CDSet_CON do
  begin
    Active := False;
    with SQL do begin
    	Clear;
      ADD('    select                                                                                                             ');
      ADD(' 	A.CONT_EDTE			A_CONT_EDTE,                                                                                        ');
      ADD('		A.CNSLT_NO			A_CNSLT_NO,                                                                                         ');
      ADD('		A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_SEND_NO,                  ');
      ADD('		A.DEPT_CD                 A_DEPT_CD,                                                                                ');
      ADD('		A.VENDOR_CD               A_VENDOR_CD,                                                                              ');
      ADD('		A.PUTIN_NO                A_PUTIN_NO,                                                                               ');
      ADD('		E.QTY                     E_QTY,                                                                                    ');
      ADD('		B.CONT_POINT_QTY          B_CONT_POINT_QTY,                                                                         ');
      ADD('		C.ASSET_CLS               C_ASSET_CLS,                                                                              ');
      ADD('		C.MTR_CD                  C_MTR_CD,                                                                                 ');
      ADD('		C.MTR_SUBCD               C_MTR_SUBCD,                                                                              ');
      ADD('		C.SZ                      C_SZ,                                                                                     ');
      ADD('		C.UNT                     C_UNT,                                                                                    ');
      ADD('		C.MTR_NM_KOR              C_MTR_NM_KOR                                                                              ');
      ADD('   from                                                                                                                ');
      ADD('	GECDCMNT A, GECDDETT B, GEMTCDIT C, GEMDPICT D, GEMDPIDT E                                                  ');
      ADD(' Where  A.CONT_SEND_CD = B.CONT_SEND_CD                                                                                ');
      ADD('  And   A.DEPT_CD      = B.DEPT_CD                                                                                     ');
      ADD('  And   A.YR           = B.YR                                                                                          ');
      ADD('  And   A.SEQ          = B.SEQ                                                                                         ');
      ADD('  And   B.ASSET_CLS    = C.ASSET_CLS                                                                                   ');
      ADD('  And   B.MTR_CD       = C.MTR_CD                                                                                      ');
      ADD('  And   B.MTR_SUBCD    = C.MTR_SUBCD                                                                                   ');
      ADD('  And   D.PUTIN_CLS    = SUBSTRING(A.PUTIN_NO,1,1)                                                                     ');
      ADD('  And   D.DEPT_CD      = Str_replace(rtrim(SUBSTRING(A.PUTIN_NO,2,5)), ''-'','''')                                     ');
      ADD('  And   D.YR           = SUBSTRING(A.PUTIN_NO,7,4)                                                                        ');
      ADD('  And   D.SEQ      = convert(integer, (replicate(''0'', 5-char_length(SUBSTRING(A.PUTIN_NO,11,5)))+ltrim(SUBSTRING(A.PUTIN_NO,11,5))))   ');
      ADD('  And   D.PUTIN_CLS    = E.PUTIN_CLS                                                                                   ');
      ADD('  And   D.DEPT_CD      = E.DEPT_CD                                                                                     ');
      ADD('  And   D.YR           = E.YR                                                                                          ');
      ADD('  And   D.SEQ          = E.SEQ                                                                                         ');
      ADD('  And   B.ASSET_CLS    = E.ASSET_CLS                                                                                   ');
      ADD('  And   B.MTR_CD       = E.MTR_CD                                                                                      ');
      ADD('  And   B.MTR_SUBCD    = E.MTR_SUBCD                                                                                   ');
      ADD('  And   C.BUY_REQ_YN   = ''Y''                                                                                         ');
      ADD('  And   B.ASSET_CLS    = ''1''                                              ');
      ADD('  And   B.MTR_CD       = '''+Trim(Edit_MtrCd.Text)+'''                                                 ');
      ADD('  And   B.MTR_SUBCD    = '''+Trim(Edit_Subcd.Text)+'''                                              ');
      ADD('  And   A.CONT_EDTE between '''+FormatDateTime('YYYY-MM-DD', DTP_F.Date)+''' and '''+FormatDateTime('YYYY-MM-DD', DTP_T.Date)+'''                          ');

{      ParamByName('I_ASSET_CLS').value := '1';
      ParamByName('I_MTR_CD').value    := Edit_MtrCd.Text;
      ParamByName('I_MTR_SUBCD').value := Edit_Subcd.Text;
      ParamByName('CONT_EDTE_F').value := ForDateTime('YYYY-MM-DD', DTP_F.Date);
      ParamByName('CONT_EDTE_T').value := ForDateTime('YYYY-MM-DD', DTP_T.Date);}
    end;
    
    Active := True;
//    IndexFieldNames := 'A_CONT_EDTE';
    if (RecordCount < 1) then
    begin
      MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK],0);
      Edit_MtrCd.SelectAll;
      Edit_MtrCd.SetFocus;
      HideWait;
      exit;
    end;
  end;
  HideWait;
end;

procedure TGE4401S0.FormShow(Sender: TObject);
begin
     DTP_F.Date := date;
     DTP_T.Date := date;
end;

procedure TGE4401S0.CDSet_CON_backupCalcFields(DataSet: TDataSet);
begin
  with DataSet do begin
    FieldByName('CaPutInNo').Value := FieldByName('A_PUTIN_NO').AsString[1] + '-'
                                   +  DeleteBar(Copy(FieldByName('A_PUTIN_NO').AsString,2,5)) + '-'
                                   +  Copy(FieldByName('A_PUTIN_NO').AsString,7,4) + '-'
                                   +  Copy(FieldByName('A_PUTIN_NO').AsString,11,5);
  end;
end;

end.
