//--------------------------------------------------------------------------------//
//  Form Id     : GE2303S0
//  Description : 납품지시 미 이행 현황 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 11
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2303T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, Spin, DBCtrls, Db,
      ADODB;

type
  TGE2303S0 = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Query: TBitBtn;
    GroupBox1: TGroupBox;
    CheckBox_Send: TCheckBox;
    CheckBox_Vendor: TCheckBox;
    StaticText1: TStaticText;
    Edit_Dept: TEdit;
    SpinEdit_Yr: TSpinEdit;
    Edit_Seq: TEdit;
    Edit_Vendor: TEdit;
    SpinEdit_Delay: TSpinEdit;
    DS_NoSend: TDataSource;
    DS_NoSendMtr: TDataSource;
    rg_DelayDate: TRadioGroup;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    Panel5: TPanel;
    Label1: TLabel;
    CDSet_NoSend: TADOQuery;
    CDSet_NoSendCONT_SEND_CD: TStringField;
    CDSet_NoSendDEPT_CD: TStringField;
    CDSet_NoSendYR: TStringField;
    CDSet_NoSendCONT_DTE: TStringField;
    CDSet_NoSendCONT_EDTE: TStringField;
    CDSet_NoSendVENDOR_CD: TStringField;
    CDSet_NoSendMTR_CNT: TIntegerField;
    CDSet_NoSendCONT_MONY: TFloatField;
    CDSet_NoSendCaSendNo: TStringField;
    CDSet_NoSendCaDelayDay: TIntegerField;
    CDSet_NoSendLuVendorNm: TStringField;
    CDSet_NoSendSEQ: TFloatField;
    CDSet_NoSendDelayDate: TFloatField;
    CDSet_NoSendMtr: TADOQuery;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSet_NoSend_backupCalcFields(DataSet: TDataSet);
    procedure DS_NoSendDataChange(Sender: TObject; Field: TField);
    procedure CheckBox_SendClick(Sender: TObject);
    procedure CheckBox_VendorClick(Sender: TObject);
    procedure rg_DelayDateClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE2303S0: TGE2303S0;

implementation

uses DBT1, GeFunc, DBT0, GEWait;

{$R *.DFM}

procedure TGE2303S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE2303S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GE2303S0 := nil;
  Action := caFree;
end;

procedure TGE2303S0.bbt_QueryClick(Sender: TObject);
var
  iDelayDay : Integer;
  sAnd, input : String;
begin
  with CDSet_NoSend do
  begin
    Active := False;
    Filtered := False;
    Filter := '';
    sAnd  := '';
    ShowWait(1);
    Application.ProcessMessages;
    with SQL do begin
    	Clear;
      ADD(' select                                                                                       ');
      ADD('        	CONT_SEND_CD,                                                              ');
      ADD('		DEPT_CD,                                                                   ');
      ADD('		YR,                                                                        ');
      ADD('		convert(float, SEQ) SEQ,                                                                       ');
      ADD('   convert(float, DATEDIFF(day, convert(date, CONT_DTE), convert(date, CONT_EDTE))) DelayDate, ');
      ADD('		CONT_DTE,                                                                  ');
      ADD('		CONT_EDTE,                                                                 ');
      ADD('		VENDOR_CD,                                                                 ');
      ADD('		MTR_CNT,                                                                   ');
      ADD('		CONT_MONY                                                                  ');
      ADD('  from                                                                                        ');
      ADD('	GECDCMNT                                                                           ');
      ADD(' where  CONT_SEND_CD = ''R''                                                                    ');
	    case rg_DelayDate.ItemIndex of
    	  0 : ADD(' and convert(integer, DATEDIFF(day, convert(date, CONT_DTE), convert(date, CONT_EDTE))) <= (convert(integer, ('''+IntToStr(SpinEdit_Delay.Value)+''')) * 1 ) ');
  	  end;
    end;
    Active := True;

    if not(CheckBox_Send.Checked) and not(CheckBox_Vendor.Checked) then
    begin
      Showmessage('조회조건을 선택하세요!!');
      HideWait;
      exit;
    end
    else if (CheckBox_Send.Checked) and not(CheckBox_Vendor.Checked) then  // 납품지시번호로 조회
    begin
      if Edit_Seq.Text = '' then
      begin
        Filter := 'DEPT_CD = ''' + Edit_Dept.Text + ''''
               + ' and  YR = ''' + SpinEdit_Yr.Text + '''';
      end
      else
      begin
        Filter := 'DEPT_CD = ''' + Edit_Dept.Text + ''''
               + ' and  YR = ''' + SpinEdit_Yr.Text + ''''
               + ' and  SEQ = ' + Edit_Seq.Text;
      end;
      sAnd  := ' and ';
    end
    else if (CheckBox_Vendor.Checked) and not(CheckBox_Send.Checked) then // 공급처코드로 조회
    begin
      Filter := 'VENDOR_CD = '''+ Edit_Vendor.Text + '''' ;
      sAnd  := ' and ';
    end;

    if (CheckBox_Send.Checked) and (CheckBox_Vendor.Checked) then // 납품지시번호& 공급처코드로 조회
    begin
      if Edit_Seq.Text = '' then
      begin
        Filter := 'DEPT_CD = ''' + Edit_Dept.Text + ''''
               + ' and  YR = ''' + SpinEdit_Yr.Text + ''''
               + ' and  VENDOR_CD = ''' + Edit_Vendor.Text + '''' ;
      end
      else
      begin
        Filter := 'DEPT_CD = ''' + Edit_Dept.Text +''''
               + ' and  YR = '''+ SpinEdit_Yr.Text + ''''
               + ' and  SEQ = ' + Edit_Seq.Text
               + ' and  VENDOR_CD = ''' + Edit_Vendor.Text + '''' ;
      end;
      sAnd  := ' and ';
    end;
    Filtered := True;
//    IndexFieldNames := 'SEQ';
    HideWait;
  end;
end;

procedure TGE2303S0.CDSet_NoSend_backupCalcFields(DataSet: TDataSet);
begin
With DataSet do
  begin
    //계약번호
    FieldByName('CaSendNo').Value := FieldByName('CONT_SEND_CD').AsString + '-'
                                 +  FieldByName('DEPT_CD').AsString + '-'
                                 +  FieldByName('YR').AsString + '-'
                                 +  FieldByName('SEQ').AsString;
  end;

end;

procedure TGE2303S0.DS_NoSendDataChange(Sender: TObject; Field: TField);
begin
    with  CDSet_NoSendMtr do
    begin
      Active := False;
      with SQL do begin
      	Clear;
        ADD(' select 	A.CONT_SEND_CD CONT_SEND_CD,           ');
        ADD('		A.DEPT_CD DEPT_CD,                          ');
        ADD('		A.YR YR,                                    ');
        ADD('		A.SEQ SEQ,                                  ');
        ADD('		A.ASSET_CLS,                                ');
        ADD('		A.MTR_CD         A_MTR_CD,                   ');
        ADD('		A.MTR_SUBCD      A_MTR_SUBCD,                ');
        ADD('		B.MTR_NM_KOR     B_MTR_NM_KOR,               ');
        ADD('		B.SZ             B_SZ,                       ');
        ADD('		B.UNT            B_UNT,                      ');
        ADD('		A.CONT_POINT_QTY A_CONT_POINT_QTY,				   ');
        ADD('		A.PUTIN_SUM_QTY  A_PUTIN_SUM_QTY,    				 ');
        ADD('		A.LST_PUTIN_DTE   A_LST_PUTIN_DTE            ');
        ADD('   from                                     		 ');
        ADD('	GECDDETT A, GEMTCDIT B              					 ');
        ADD('  Where A.ASSET_CLS = B.ASSET_CLS           		 ');
        ADD('   And  A.MTR_CD    = B.MTR_CD             		 ');
        ADD('   And  A.MTR_SUBCD = B.MTR_SUBCD           		 ');
        ADD('   And  B.BUY_REQ_YN   = ''Y''                	 ');
        ADD('   And  A.CONT_SEND_CD = '''+CDSet_NoSend.FieldByName('CONT_SEND_CD').AsString+'''    ');
        ADD('   And  A.DEPT_CD = '''+CDSet_NoSend.FieldByName('DEPT_CD').AsString+'''              ');
        ADD('   And  A.YR      = '''+CDSet_NoSend.FieldByName('YR').AsString+'''                   ');
        ADD('   And  A.SEQ     = convert(integer, '''+CDSet_NoSend.FieldByName('SEQ').AsString+''')           ');
//        ParamByName('I_CONT_SEND_CD').Value := CDSet_NoSend.FieldByName('CONT_SEND_CD').AsString;
//        ParamByName('I_DEPT_CD').Value      := CDSet_NoSend.FieldByName('DEPT_CD').AsString;
//        ParamByName('I_YR').Value           := CDSet_NoSend.FieldByName('YR').AsString;
//        ParamByName('I_SEQ').Value          := CDSet_NoSend.FieldByName('SEQ').AsString;
      end;
      Active := True;

    end;
end;

procedure TGE2303S0.CheckBox_SendClick(Sender: TObject);
begin
  Edit_Dept.SelectAll;
  Edit_Dept.SetFocus;
end;

procedure TGE2303S0.CheckBox_VendorClick(Sender: TObject);
begin
  Edit_Vendor.SelectAll;
  Edit_Vendor.SetFocus;

end;

procedure TGE2303S0.rg_DelayDateClick(Sender: TObject);
begin
  if (rg_DelayDate.ItemIndex = 0) then begin
    SpinEdit_Delay.SelectAll;
    SpinEdit_Delay.SetFocus;
  end;
end;

end.


