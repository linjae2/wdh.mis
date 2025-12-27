{==============================================================================
   화일이름 : GE4610T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 출력관리 물품별 수령부서 명세
   수정이력 : 수정일자 : 1999.7.22
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}
unit GE9104T1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ADODB;

type
  TGE9104S1 = class(TForm)
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    DTP_F: TDateTimePicker;
    Label2: TLabel;
    RadioGroup1: TRadioGroup;
    DTP_T: TDateTimePicker;
    Label4: TLabel;
    ed_MgtDept: TEdit;
    ADOQuery1: TADOQuery;
    DataSource1: TDataSource;
    ADOQuery1A_DMD_CLS: TStringField;
    ADOQuery1A_DEPT_CD: TStringField;
    ADOQuery1A_YR: TStringField;
    ADOQuery1A_RECE_DEPT_CD: TStringField;
    ADOQuery1A_DMD_DTE: TStringField;
    ADOQuery1A_MTR_CNT: TIntegerField;
    ADOQuery1A_TOUT_END_CD: TStringField;
    ADOQuery1B_ASSET_CLS: TStringField;
    ADOQuery1B_MTR_CD: TStringField;
    ADOQuery1B_MTR_SUBCD: TStringField;
    ADOQuery1C_MTR_NM_KOR: TStringField;
    ADOQuery1SelectCd: TStringField;
    ADOQuery1CaMtrCd: TStringField;
    ADOQuery1LuReceDeptNm: TStringField;
    ADOQuery1C_SZ: TStringField;
    ADOQuery1C_UNT: TStringField;
    ADOQuery1CaReqNo: TStringField;
    ADOQuery1LuReqDeptNm: TStringField;
    ADOQuery1A_SEQ: TIntegerField;
    ADOQuery1cnt: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure ADOQuery1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
     count : Integer;
     dept : String;
    { Public declarations }
  end;

var
  GE9104S1: TGE9104S1;

implementation

uses GEFunc, DBT9, DBT1, GEWait, DBT0, GE9104B2, DBT2;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE9104S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE9104S1 := nil;
end;


procedure TGE9104S1.Bbt_PreviewClick(Sender: TObject);
begin
	count  := 0;
  ShowWait(1);
  Application.ProcessMessages;

  GE9104R2 := TGE9104R2.Create(Self);  

  ADOQuery1.Active := False;
  with ADOQuery1.SQL do begin
     	Clear;
      ADD('select distinct                                             ');
      ADD('    convert(integer, ''0'') cnt,                                    ');      
      ADD('    A.DMD_CLS A_DMD_CLS,                                    ');
      ADD('    A.DEPT_CD A_DEPT_CD,                                    ');
      ADD('    A.YR A_YR,                                              ');
      ADD('     A.SEQ A_SEQ,                                           ');
      ADD('    A.RECE_DEPT_CD A_RECE_DEPT_CD,                            ');
      ADD('    A.DMD_DTE A_DMD_DTE,                                    ');
      ADD('    A.MTR_CNT A_MTR_CNT,                                      ');
      ADD('    A.TOUT_END_CD A_TOUT_END_CD,                            ');
      ADD('    B.ASSET_CLS B_ASSET_CLS,                                ');
      ADD('    B.MTR_CD B_MTR_CD,                                      ');
      ADD('    B.MTR_SUBCD B_MTR_SUBCD,                                ');
      ADD('    C.MTR_NM_KOR C_MTR_NM_KOR,                              ');
      ADD('    C.SZ C_SZ,                                              ');
      ADD('    C.UNT C_UNT,                                            ');
      ADD('  '' '' SelectCd                                              ');
      ADD('from    GEREQCMT A, GEREQDET B, GEMTCDIT C                  ');
      ADD('Where A.DMD_CLS  = B.DMD_CLS                                ');
      ADD('  And  A.DEPT_CD = B.DEPT_CD                                ');	
      ADD('  And  A.YR      = B.YR                                     ');
      ADD('  And  A.SEQ     = B.SEQ                                    ');
      ADD('  And  B.ASSET_CLS = C.ASSET_CLS                            ');
      ADD('  And  B.MTR_CD    = C.MTR_CD                               ');
      ADD('  And  B.MTR_SUBCD = C.MTR_SUBCD                            ');
      ADD('  And  A.TOUT_END_CD IS NULL                                ');
      ADD('  And  A.CASE_FLG  IS NULL                                  ');
      ADD('  And  C.BUY_REQ_YN   = ''Y''                                 ');
      ADD('  And  B.LINE_NO = (Select Min(BB.LINE_NO)                  ');
      ADD('                       From  GEREQDET BB                    ');
      ADD('                    Where B.DMD_CLS = BB.DMD_CLS            ');
      ADD('                            And B.DEPT_CD = BB.DEPT_CD      ');
      ADD('                       And B.YR      = BB.YR                ');
      ADD('                           And B.SEQ     = BB.SEQ)          ');
      ADD(' And  A.RECE_DEPT_CD = :I_RECE_DEPT_CD                      ');
      ADD('  and  A.DMD_DTE between :from and :to       ');
      ADD('  and A.PREORDER_YN = :pre                                 ');
      ADD('Order BY A_DEPT_CD,A_SEQ                                    ');
  end;
	ADOQuery1.Parameters.ParamByName('I_RECE_DEPT_CD').Value := Trim(ed_MgtDept.Text);
	ADOQuery1.Parameters.ParamByName('from').Value := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
	ADOQuery1.Parameters.ParamByName('to').Value := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
  if RadioGroup1.ItemIndex = 0 then
	  ADOQuery1.Parameters.ParamByName('pre').Value := 'Y'
  else
		ADOQuery1.Parameters.ParamByName('pre').Value := 'N';     
  ADOQuery1.Active := True;
  HideWait;
  
  if ADOQuery1.RecordCount < 3 then count := count -2
  else count := count- (ADOQuery1.RecordCount-1);

  if ADOQuery1.RecordCount >0 then begin
    GE9104R2.date1.Caption := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
    GE9104R2.date2.Caption := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
    if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
       GE9104R2.QuickRep1.PreviewModal
    else
       GE9104R2.QuickRep1.Print;
  end else
  	showmessage('자료가 없습니다. ');
    

    GE9104R2.Close;
end;

procedure TGE9104S1.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
  

end;

procedure TGE9104S1.BitBtn9Click(Sender: TObject);
begin
	Close;
end;

procedure TGE9104S1.ADOQuery1CalcFields(DataSet: TDataSet);
begin

	count := count + 1;
  With DataSet do
  begin
    FieldByName('cnt').Value := count;
    // 청구번호
    FieldByName('CaReqNo').Value := FieldByName('A_DMD_CLS').AsString
                                 +'-'+  FieldByName('A_DEPT_CD').AsString
                                 +'-'+  FieldByName('A_YR').AsString
                                 +'-'+  FieldByName('A_SEQ').AsString;
//		showmessage(FieldByName('CaReqNo').AssTring);
//		showmessage(INtToStr(count));
  end;

end;

end.
