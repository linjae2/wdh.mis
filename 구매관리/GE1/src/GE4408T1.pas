unit GE4408T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, 
   ADODB ;

type
  TGE4408S1 = class(TForm)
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
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    stx_SubDocNo: TStaticText;
    stx_toutDte: TStaticText;
    stx_rece_dept: TStaticText;
    stx_MtrCnt: TStaticText;
    DS_InNoQry: TDataSource;
    DS_InDetail: TDataSource;
    BitBtn1: TBitBtn;
    Label9: TLabel;
    sbt_SeqSearch: TSpeedButton;
    Label7: TLabel;
    stx_id: TStaticText;
    Label10: TLabel;
    stx_userdate: TStaticText;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dtp_DteF: TDateTimePicker;
    ed_Dept: TEdit;
    dtp_DteT: TDateTimePicker;
    stx_DeptNm: TStaticText;
    CDSet_InNoQry: TADOQuery;
    CDSet_InDetail: TADOQuery;
    CDSet_InNoQryCaInNo: TStringField;
    CDSet_InNoQryTOUT_CLS: TStringField;
    CDSet_InNoQryDEPT_CD: TStringField;
    CDSet_InNoQryYR: TStringField;
    CDSet_InNoQrySEQ: TStringField;
    procedure Bbt_SearchClick(Sender: TObject);
    procedure DS_InNoQryDataChange(Sender: TObject; Field: TField);
    procedure CDSet_InNoQry_backupCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbt_SeqSearchClick(Sender: TObject);
    procedure ed_SeqKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure ed_DeptExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4408S1: TGE4408S1;

implementation

uses DBT1, GE4405T1, DBT9, GEWait, GeFunc, DBT0;

{$R *.DFM}

procedure TGE4408S1.Bbt_SearchClick(Sender: TObject);
begin
  if ed_Dept.Text = '' then
  begin
    MessageDlg('관리부서를 입력하십시요!!', mtWarning, [mbOK],0);
    Exit;
  end;

  ShowWait(1);
  Application.ProcessMessages;
	with CDSet_InNoQry do begin
  	Close;
  	with SQL do begin
    		Clear;
        Add(' select 	TOUT_CLS,					');
        Add('		DEPT_CD,       					');
        Add('		YR,            					');
        Add('		convert(char, SEQ) SEQ				');
        Add('   from							');
        Add('	GEMDPOCT  						');
        Add('  where 							');
        Add('        DEPT_CD = '''+ed_Dept.Text+'''	   			');
        Add('    and TOUT_CLS = ''D'' 				');
        Add('    And TOUT_DTE between '''+DateToStr(dtp_DteF.Date)+''' and '''+DateToStr(dtp_DteT.Date)+'''	');
    end;
    Open;
  end;

//    IndexFieldNames := 'SEQ';
  HideWait;
end;

procedure TGE4408S1.DS_InNoQryDataChange(Sender: TObject; Field: TField);
var temp:String;
begin
	if CDSet_InNoQry.RecordCount = 0 then exit;
  
  stx_SubDocNo.Caption := '';
  stx_toutDte.Caption := '';
  stx_rece_dept.Caption   := '';
  stx_MtrCnt.Caption   := '';
  stx_id.caption := '';
  stx_userdate.caption := '';

  temp := trim(CDSet_InNoQry.FieldByName('SEQ').AsString);
    
	CDSet_InDetail.Close;
  CDSet_InDetail.Parameters.ParamByName('I_TOUT_CLS').Value := CDSet_InNoQry.FieldByName('TOUT_CLS').AsString;
  CDSet_InDetail.Parameters.ParamByName('I_DEPT_CD').Value   := CDSet_InNoQry.FieldByName('DEPT_CD').AsString;
  CDSet_InDetail.Parameters.ParamByName('I_YR').Value        := CDSet_InNoQry.FieldByName('YR').AsString;
  CDSet_InDetail.Parameters.ParamByName('I_SEQ').Value       := strtoint(temp);
	CDSet_InDetail.Open;

  stx_SubDocNo.Caption := CDSet_InDetail.FieldByName('SUB_DOC_NO').AsString;
  stx_toutDte.Caption := CDSet_InDetail.FieldByName('TOUT_DTE').AsString;
  stx_rece_dept.Caption   := CDSet_InDetail.FieldByName('RECE_DEPT_CD').AsString;
  stx_MtrCnt.Caption   := CDSet_InDetail.FieldByName('MTR_CNT').AsString;
  stx_id.caption :=  CDSet_InDetail.FieldByName('ID').AsString;
  stx_userdate.caption :=  CDSet_InDetail.FieldByName('USER_DATE').AsString;

end;

procedure TGE4408S1.CDSet_InNoQry_backupCalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldByName('CaInNo').Value := FieldByName('TOUT_CLS').AsString +'-'
                                +  FieldByName('DEPT_CD').AsString +'-'
                                +  FieldByName('YR').AsString +'-'
                                +  FieldByName('SEQ').AsString;
  end;
end;

procedure TGE4408S1.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

procedure TGE4408S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
  GE4408S1 := nil;
end;

procedure TGE4408S1.sbt_SeqSearchClick(Sender: TObject);
begin
  if CDSet_InNoQry.active = True then
     CDSet_InNoQry.Locate('SEQ', TRIM(ed_Seq.TEXT), []);

end;

procedure TGE4408S1.ed_SeqKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then sbt_SeqSearchClick(Sender);
end;

procedure TGE4408S1.FormShow(Sender: TObject);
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

procedure TGE4408S1.ed_DeptExit(Sender: TObject);
begin
  stx_DeptNm.Caption := GetDeptNm(ed_Dept.Text);
end;

end.
