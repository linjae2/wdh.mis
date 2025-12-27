unit GE4410T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, 
     ADODB, variants;
type
  TGE4410S1 = class(TForm)
    Panel1: TPanel;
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
    Label9: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    stx_acpt_no: TStaticText;
    Label7: TLabel;
    stx_user_date: TStaticText;
    Label10: TLabel;
    stx_mtr_cnt: TStaticText;
    Label11: TLabel;
    stx_id: TStaticText;
    DS_CONNO: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    stx_DeptNm: TStaticText;
    Label12: TLabel;
    sbt_SeqSearch: TSpeedButton;
    ed_Dept: TEdit;
    dtp_DteF: TDateTimePicker;
    dtp_DteT: TDateTimePicker;
    ed_YR: TEdit;
    ed_Seq: TEdit;
    Bbt_Search: TBitBtn;
    BitBtn1: TBitBtn;
    CDSet_CONNO: TADOQuery;
    CDSet_CONNOBUY_CLS: TStringField;
    CDSet_CONNODEPT_CD: TStringField;
    CDSet_CONNOYR: TStringField;
    CDSet_CONNOSEQ: TFloatField;
    CDSet_CONNOCALNO: TStringField;
    CDSet_1Detail: TADOQuery;
    CDSet_1DetailBUY_CLS: TStringField;
    CDSet_1DetailDEPT_CD: TStringField;
    CDSet_1DetailYR: TStringField;
    CDSet_1DetailSEQ: TFloatField;
    CDSet_1DetailASSET_CLS: TStringField;
    CDSet_1DetailMTR_CD: TStringField;
    CDSet_1DetailMTR_SUBCD: TStringField;
    CDSet_1DetailAUTH_QTY: TFloatField;
    CDSet_1DetailMTR_NM_KOR: TStringField;
    CDSet_1DetailMTR_NM_ENG2: TStringField;
    CDSet_1DetailSZ: TStringField;
    CDSet_1DetailUNT: TStringField;
    CDSet_1DetailDTE: TStringField;
    CDSet_1DetailID: TStringField;
    CDSet_1DetailUSER_DATE: TStringField;
    CDSet_1DetailACPTNO: TStringField;
    CDSet_1DetailMTR_CNT: TIntegerField;
    procedure Bbt_SearchClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbt_SeqSearchClick(Sender: TObject);
    procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DS_CONNODataChange(Sender: TObject; Field: TField);
    procedure CDSet_CONNO_1CalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure ed_DeptExit(Sender: TObject);
  private
    { Private eclarations }
  public
    { Public declarations }
  end;

var
  GE4410S1: TGE4410S1;

implementation

uses DBT1, GeFunc, DBT9, DBT0, GEWait;

{$R *.DFM}

procedure TGE4410S1.Bbt_SearchClick(Sender: TObject);
begin
  if ed_Dept.Text = '' then
  begin
    MessageDlg('관리부서를 입력하십시요!!', mtWarning, [mbOK],0);
    Exit;
  end;

  ShowWait(1);
  Application.ProcessMessages;

  with CDSet_CONNo do
  begin
    Active := False;
    with SQL do
    begin
    	Clear;
      ADD('SELECT                            ');
      ADD('        	BUY_CLS           ');
      ADD('       ,	DEPT_CD           ');
      ADD('       ,	YR                ');
      ADD('       ,	convert(float, SEQ)  SEQ               ');
      ADD('FROM    GEBRCMST                  ');
      ADD('WHERE   DEPT_CD       = '''+ed_Dept.Text+''' ');
      ADD('AND     DTE     Between '''+FormatDateTime('yyyy-mm-dd', dtp_DteF.Date)+'''  ');
      ADD('                    And '''+FormatDateTime('yyyy-mm-dd', dtp_DteT.Date)+'''  ');
      ADD(' order by SEQ   ');
//      ParamByName('I_DEPT_CD').Value      := ed_Dept.Text;
//      ParamByName('I_DTE_F').Value        := DateToStr(dtp_DteF.Date);
//      ParamByName('I_DTE_T').value        := DateToStr(dtp_DteT.Date);
    end;
    Active := True;
//    IndexFieldNames := 'SEQ';
  end;

  HideWait;
end;

procedure TGE4410S1.CDSet_CONNO_1CalcFields(DataSet: TDataSet);
begin
    with DataSet do
    begin
      FieldByName('CALNO').Value := FieldByName('BUY_CLS').AsString +'-'
                                +  FieldByName('DEPT_CD').AsString +'-'
                                +  FieldByName('YR').AsString +'-'
                                +  FieldByName('SEQ').ASSTRING;
    end;
end;

procedure TGE4410S1.BitBtn1Click(Sender: TObject);
begin
  Close;
end;



procedure TGE4410S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GE4410S1 := nil;
end;

procedure TGE4410S1.sbt_SeqSearchClick(Sender: TObject);
begin
  if CDSet_CONNo.active = True then
     CDSet_CONNo.Locate('YR;SEQ', VarArrayOf([ed_YR.Text, ed_Seq.Text]), []);

end;

procedure TGE4410S1.ed_SeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then sbt_SeqSearchClick(Sender);
end;

procedure TGE4410S1.DS_CONNODataChange(Sender: TObject; Field: TField);
begin
  stx_dte.Caption    := '';
  stx_acpt_no.Caption := '';
  stx_id.Caption          := '';
  stx_mtr_cnt.caption     := '0';
  stx_user_date.caption   := '';


  with CDSet_1Detail do  // 일반
  begin
    Active := False;
    with SQL do
    begin
    	Clear;
      ADD('SELECT                                      ');
      ADD('        	 B.BUY_CLS     BUY_CLS      ');
      ADD('       ,	 B.DEPT_CD     DEPT_CD      ');
      ADD('       ,	 B.YR          YR           ');
      ADD('       ,	 convert(float, B.SEQ)         SEQ          ');
      ADD('       ,  B.ASSET_CLS   ASSET_CLS          ');
      ADD('       ,  B.MTR_CD      MTR_CD             ');
      ADD('       ,  B.MTR_SUBCD   MTR_SUBCD          ');
      ADD('       ,  B.AUTH_QTY    AUTH_QTY     ');
      ADD('       ,  C.MTR_NM_KOR  MTR_NM_KOR         ');
      ADD('       ,	 C.MTR_NM_ENG2 MTR_NM_ENG2  ');
      ADD('       ,  C.SZ          SZ                 ');
      ADD('       ,  C.UNT         UNT                ');
      ADD('       ,	 A.DTE         DTE          ');
      ADD('       ,	 A.ID          ID           ');
      ADD('       ,	 A.USER_DATE   USER_DATE    ');
      ADD('       ,	 A.ACPTNO      ACPTNO       ');
      ADD('       ,	 A.MTR_CNT     MTR_CNT      ');
      ADD('FROM 	GEBRCMST A                          ');
      ADD('       ,GEBRDEST B                          ');
      ADD('       ,GEMTCDIT C                          ');
      ADD('WHERE   A.BUY_CLS      = B.BUY_CLS          ');
      ADD('AND     A.DEPT_CD      = B.DEPT_CD          ');
      ADD('AND     A.YR           = B.YR               ');
      ADD('AND     A.SEQ          = B.SEQ              ');
      ADD('AND     B.ASSET_CLS    = C.ASSET_CLS        ');
      ADD('AND     B.MTR_CD       = C.MTR_CD           ');
      ADD('AND     B.MTR_SUBCD    = C.MTR_SUBCD        ');
      ADD('And     C.BUY_REQ_YN   = ''Y''                ');
      ADD('AND     A.BUY_CLS      = '''+CDSet_CONNo.FieldByName('BUY_CLS').AsString+'''         ');
      ADD('AND     A.DEPT_CD      = '''+CDSet_CONNo.FieldByName('DEPT_CD').AsString+'''         ');
      ADD('AND     A.YR           = '''+CDSet_CONNo.FieldByName('YR').AsString+'''              ');
      ADD('AND     A.SEQ          = convert(float, '''+CDSet_CONNo.FieldByName('SEQ').AsString+''')      ');
//      ParamByName('I_BUY_CLS').Value      := CDSet_CONNo.FieldByName('BUY_CLS').AsString;
//      ParamByName('I_DEPT_CD').Value      := CDSet_CONNo.FieldByName('DEPT_CD').AsString;
//      ParamByName('I_YR').Value           := CDSet_CONNo.FieldByName('YR').AsString;
//      ParamByName('I_SEQ').Value          := CDSet_CONNo.FieldByName('SEQ').AsString;
    end;
    Active := True;

    stx_dte.Caption         := FieldByName('DTE').AsString;
    stx_acpt_no.Caption     := FieldByName('ACPTNO').AsString;
    stx_id.Caption          := FieldByName('ID').AsString;
    stx_mtr_cnt.Caption     := FormatFloat('#,##0',FieldByName('MTR_CNT').AsFloat);
    stx_user_date.Caption   := FieldByName('USER_DATE').AsSTRING;

  end;
END;
procedure TGE4410S1.FormShow(Sender: TObject);
begin
  dtp_DteF.Date := Date;
  dtp_DteT.Date := Date;
   if sDeptCd <> '' then
   begin
      ed_Dept.text := sDeptCd;
   end
   else
   begin
      ed_Dept.text := s_DeptCD;
   end;
   stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
  ed_YR.Text    := FormatDateTime('YYYY', Date);  
end;

procedure TGE4410S1.ed_DeptExit(Sender: TObject);
begin
  stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

end.
