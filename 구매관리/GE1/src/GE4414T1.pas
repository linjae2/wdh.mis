unit GE4414T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, 
     ADODB;
type
  TGE4414S1 = class(TForm)
    Panel1: TPanel;
    Bbt_Search: TBitBtn;
    ed_Seq: TEdit;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel3: TPanel;
    DBGrid1: TDBGrid;
    Panel5: TPanel;
    Panel6: TPanel;
    DBGrid2: TDBGrid;
    Label5: TLabel;
    stx_dte: TStaticText;
    DS_1Detail: TDataSource;
    BitBtn1: TBitBtn;
    Label9: TLabel;
    sbt_SeqSearch: TSpeedButton;
    Label4: TLabel;
    Label6: TLabel;
    stx_cont_mony: TStaticText;
    Label7: TLabel;
    stx_user_date: TStaticText;
    Label10: TLabel;
    stx_mtr_cnt: TStaticText;
    Label11: TLabel;
    stx_vendornm: TStaticText;
    DS_CONNO: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dtp_DteF: TDateTimePicker;
    ed_Dept: TEdit;
    dtp_DteT: TDateTimePicker;
    stx_DeptNm: TStaticText;
    CDSet_CONNO: TADOQuery;
    CDSet_1Detail: TADOQuery;
    CDSet_CONNOCALNO: TStringField;
    CDSet_CONNOCONT_SEND_CD: TStringField;
    CDSet_CONNODEPT_CD: TStringField;
    CDSet_CONNOYR: TStringField;
    CDSet_CONNOSEQ: TStringField;
    procedure Bbt_SearchClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbt_SeqSearchClick(Sender: TObject);
    procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DS_CONNODataChange(Sender: TObject; Field: TField);
    procedure CDSet_CONNO_backupCalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure ed_DeptExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4414S1: TGE4414S1;

implementation

uses DBT1, GEWait, DBT9, GeFunc, DBT0;

{$R *.DFM}

procedure TGE4414S1.Bbt_SearchClick(Sender: TObject);
begin
  if ed_Dept.Text = '' then
  begin
    MessageDlg('관리부서를 입력하십시요!!', mtWarning, [mbOK],0);
    Exit;
  end;

  ShowWait(1);
  Application.ProcessMessages;

	with CDSet_CONNo do begin
  	Close;
  	with SQL do begin
    		Clear;
        Add(' select 	CONT_SEND_CD,			');
        Add('		DEPT_CD,       					');
        Add('		YR,            					');
        Add('		convert(char, SEQ) SEQ	');
        Add('   from							      ');
        Add('	GECDCMNT  						    ');
        Add('  where 							      ');
        Add('        DEPT_CD = '''+ed_Dept.Text+'''	   			');
//        Add('    And CONT_EDTE between '''+DateToStr(dtp_DteF.Date)+''' and '''+DateToStr(dtp_DteT.Date)+'''	');
        Add('    And CONT_DTE between '''+DateToStr(dtp_DteF.Date)+''' and '''+DateToStr(dtp_DteT.Date)+'''	');
    end;
    Open;
  end;
{
  with CDSet_CONNo do
  begin
    Active := False;
    with EP_CONNO.SelectRPC.params do
    begin
      ParamByName('DEPTCD').Value        := ed_Dept.Text;
      ParamByName('CONT_EDTE_F').Value   := DateToStr(dtp_DteF.Date);
      ParamByName('CONT_EDTE_T').value   := DateToStr(dtp_DteT.Date);
    end;
    Active := True;
    }
//    IndexFieldNames := 'SEQ';
   


  HideWait;
end;

procedure TGE4414S1.CDSet_CONNO_backupCalcFields(DataSet: TDataSet);
begin
    with DataSet do
    begin
      FieldByName('CALNO').Value := FieldByName('CONT_SEND_CD').AsString +'-'
                                 +  FieldByName('DEPT_CD').AsString +'-'
                                 +  FieldByName('YR').AsString +'-'
                                 +  FieldByName('SEQ').ASSTRING;
    end;
end;

procedure TGE4414S1.BitBtn1Click(Sender: TObject);
begin
  Close;
end;



procedure TGE4414S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GE4414S1 := nil;
end;

procedure TGE4414S1.sbt_SeqSearchClick(Sender: TObject);
begin
  if CDSet_CONNo.active = True then
     CDSet_CONNo.Locate('SEQ', TRIM(ed_Seq.TEXT), []);

end;

procedure TGE4414S1.ed_SeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);

  begin
  if Key = Vk_Return then sbt_SeqSearchClick(Sender);
end;

procedure TGE4414S1.DS_CONNODataChange(Sender: TObject; Field: TField);
var temp:String;
begin
	if CDSet_CONNO.RecordCount = 0 then exit;
  stx_dte.Caption    := '';
  stx_vendornm.Caption := '';
  stx_cont_mony.Caption          := '0';
  stx_mtr_cnt.caption     := '0';
  stx_user_date.caption   := '';

  temp := trim(CDSet_CONNo.FieldByName('SEQ').AsString);

  CDSet_1Detail.Close;
  CDSet_1Detail.Parameters.ParamByName('I_CONT_SEND_CD').Value := CDSet_CONNo.FieldByName('CONT_SEND_CD').AsString;
  CDSet_1Detail.Parameters.ParamByName('I_DEPT_CD').Value      := CDSet_CONNo.FieldByName('DEPT_CD').AsString;
  CDSet_1Detail.Parameters.ParamByName('I_YR').Value           := CDSet_CONNo.FieldByName('YR').AsString;
  CDSet_1Detail.Parameters.ParamByName('I_SEQ').Value          := strtoint(temp);
  CDSet_1Detail.Open;

  stx_dte.Caption         := CDSet_1Detail.FieldByName('CONT_EDTE').AsString;
  stx_vendornm.Caption    := CDSet_1Detail.FieldByName('VENDOR_NM').AsString;
  stx_cont_mony.Caption   := Formatfloat('#,##0' ,CDSet_1Detail.FieldByName('CONT_MONY').Asfloat);
  stx_mtr_cnt.Caption     := FormatFloat('#,##0',CDSet_1Detail.FieldByName('MTR_CNT').AsFloat);
  stx_user_date.Caption   := CDSet_1Detail.FieldByName('CONT_DTE').AsSTRING;
end;

procedure TGE4414S1.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      ed_Dept.text := sDeptCd;
   end
   else
   begin
      ed_Dept.text := s_DeptCD;
   end;
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
  dtp_DteF.Date := Date;
  dtp_DteT.Date := Date;
end;

procedure TGE4414S1.ed_DeptExit(Sender: TObject);
begin
  stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

end.
