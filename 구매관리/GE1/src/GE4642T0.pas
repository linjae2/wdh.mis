unit GE4642T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db,  ShellAPI;

type
  TGE4642S0 = class(TForm)
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    Label2: TLabel;
    combx_MgtDept: TComboBox;
    DTP_F: TDateTimePicker;
    StaticText1: TStaticText;
    RadioGroup1: TRadioGroup;
    Panel3: TPanel;
    Label3: TLabel;
    Label6: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn9Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4642S0: TGE4642S0;

implementation

uses GeFunc, GE4642B0, GEWait;

{$R *.DFM}


procedure TGE4642S0.RadioGroup1Click(Sender: TObject);
begin
  //2002.11.09 kds
 { if RadioGroup1.ItemIndex = 0 THEN
    begin
    Edit1.Text := '6010001';
    Edit2.Text := '6139999';
    end
  else
    begin
    Edit1.Text := '6140001';
    Edit2.Text := '6999999';
    end;
  }
end;


procedure TGE4642S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := Date;
  Width := 526;
end;


procedure TGE4642S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE4642S0 := nil;
end;

procedure TGE4642S0.BitBtn9Click(Sender: TObject);
begin
  Close;
end;

procedure TGE4642S0.Bbt_PreviewClick(Sender: TObject);
var
  i, j : Integer;
  s : String;
  TempStringLst : Tstringlist;
begin
  s := '';
  TempStringLst := TStringList.Create;
  TempStringLst.Add('자산구분' + #9 + '물품코드' + #9 + '부코드' + #9 + '수가코드' + #9 +
                    '단가계약여부' + #9 + '한글명' + #9 + '영문명' + #9 +
                    '규격' + #9 + '물품분류' + #9 + '단가' + #9 + '전년사용량' + #9 +
                    '1월 수량' + #9 + '1월 금액' + #9 + '2월 수량' + #9 + '2월 금액' + #9 +
                    '3월 수량' + #9 + '3월 금액' + #9 + '4월 수량' + #9 + '4월 금액' + #9 +
                    '5월 수량' + #9 + '5월 금액' + #9 + '6월 수량' + #9 + '6월 금액' + #9 +
                    '7월 수량' + #9 + '7월 금액' + #9 + '8월 수량' + #9 + '8월 금액' + #9 +
                    '9월 수량' + #9 + '9월 금액' + #9 + '10월 수량' + #9 +'10월 금액' + #9 +
                    '11월 수량' + #9 + '11월 금액' + #9 + '12월 수량' + #9 + '12월 금액' + #9 +
                    '총불출량' + #9 + '총금액');

  ShowWait(1);
  Application.ProcessMessages;

  if (Edit1.Text <> '') and (Edit2.Text = '' ) then Edit2.Text := Edit1.Text;

  GE4642R0 := TGE4642R0.Create(Application);
  with GE4642R0 do begin
    CDSet_4642.Active := False;
    with CDSet_4642.SQL do begin
    	Clear;
      ADD('select                                                                                                                                     ');
      ADD('     C.ASSET_CLS                 C_ASSET_CLS,                                                                                                            ');
      ADD('     C.MTR_CD                    C_MTR_CD,                                                                                                               ');
      ADD('     C.MTR_SUBCD                 C_MTR_SUBCD,                                                                                                            ');
      ADD('     C.FEECD                     C_FEECD,                                                                                                                ');
      ADD('     C.MTR_NM_KOR                C_MTR_NM_KOR,                                                                                                           ');
      ADD('     C.MTR_NM_ENG2               C_MTR_NM_ENG2,                                                                                                          ');
      ADD('     C.MTR_FRCT_CLS              C_MTR_FRCT_CLS,                                                                                                         ');
      ADD('     C.LST_PRC                   C_LST_PRC,                                                                                                              ');
      ADD('     C.SZ                        C_SZ,                                                                                                                   ');
      ADD('     PRC_CONT_YN = (case when C.PRC_CONT_YN=''Y'' then ''단가계약'' else '''' end),                                                              ');
      ADD('     isnull(SUM(case when SUBSTRING(B.TOUT_DTE, 6, 2)=''01'' then A.TOUT_MONY else null end), 0) A1,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''02'' then A.TOUT_MONY else null end), 0) A2,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''03'' then A.TOUT_MONY else null end), 0) A3,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''04'' then A.TOUT_MONY else null end), 0) A4,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''05'' then A.TOUT_MONY else null end), 0) A5,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''06'' then A.TOUT_MONY else null end), 0) A6,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''07'' then A.TOUT_MONY else null end), 0) A7,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''08'' then A.TOUT_MONY else null end), 0) A8,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''09'' then A.TOUT_MONY else null end), 0) A9,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''10'' then A.TOUT_MONY else null end), 0) A10,                                        ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''11'' then A.TOUT_MONY else null end), 0) A11,                                        ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''12'' then A.TOUT_MONY else null end), 0) A12,                                        ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''01'' then A.QTY else null end), 0)       B1,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''02'' then A.QTY else null end), 0)       B2,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''03'' then A.QTY else null end), 0)       B3,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''04'' then A.QTY else null end), 0)       B4,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''05'' then A.QTY else null end), 0)       B5,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''06'' then A.QTY else null end), 0)       B6,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''07'' then A.QTY else null end), 0)       B7,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''08'' then A.QTY else null end), 0)       B8,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''09'' then A.QTY else null end), 0)       B9,                                         ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''10'' then A.QTY else null end), 0)       B10,                                        ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''11'' then A.QTY else null end), 0)       B11,                                        ');
      ADD('     isnull(SUM(case when substring(B.TOUT_DTE, 6, 2)=''12'' then A.QTY else null end), 0)       B12,                                        ');
      ADD('     isnull(E.AVGQTY, 0)                                                    AVGQTY                                                         ');
      ADD('from                                                                                                                                       ');
      ADD('  GEMDPODT A,                                                                                                                              ');
      ADD('  GEMDPOCT B,                                                                                                                              ');
      ADD('  GEMTCDIT C,                                                                                                                              ');
      ADD('  (select                                                                                                                                  ');
      ADD('        AA.ASSET_CLS ASSET_CLS,                                                                                                            ');
      ADD('        AA.MTR_CD    MTR_CD,                                                                                                               ');
      ADD('        AA.MTR_SUBCD MTR_SUBCD,                                                                                                            ');
      ADD('        SUM(isnull(AA.QTY, 0))  AVGQTY                                                                                                     ');
      ADD('   from GEMDPODT AA, GEMDPOCT BB                                                                                                           ');
      ADD('   Where AA.TOUT_CLS = BB.TOUT_CLS                                                                                                         ');
      ADD('     And  AA.DEPT_CD = BB.DEPT_CD                                                                                                          ');
      ADD('     And  AA.YR      = BB.YR                                                                                                               ');
      ADD('     And  AA.SEQ     = BB.SEQ                                                                                                              ');
      ADD('     AND  AA.DEPT_CD = '''+Trim(combx_MgtDept.Text)+'''                                                                                                          ');
      ADD('     And  BB.TOUT_DTE BETWEEN '''+IntToStr(StrToInt(Copy(DateToStr(DTP_F.Date),1, 4))-1)+'''||''-01-01'' AND '''+IntToStr(StrToInt(Copy(DateToStr(DTP_F.Date),1, 4))-1)+'''||''-12-31''                                                            ');
      ADD('   GROUP BY  AA.ASSET_CLS, AA.MTR_CD, AA.MTR_SUBCD                                                                                         ');
      ADD('  ) E                                                                                                                                      ');
      ADD(' Where A.TOUT_CLS   = B.TOUT_CLS                                                                                                           ');
      ADD('  And A.DEPT_CD     = B.DEPT_CD                                                                                                             ');
      ADD('  And A.YR          = B.YR                                                                                                                  ');
      ADD('  And A.SEQ         = B.SEQ                                                                                                                 ');
      ADD('  And A.ASSET_CLS   = C.ASSET_CLS                                                                                                           ');
      ADD('  And A.MTR_CD      = C.MTR_CD                                                                                                              ');
      ADD('  And A.MTR_SUBCD   = C.MTR_SUBCD                                                                                                           ');
      ADD('  And A.ASSET_CLS  *= E.ASSET_CLS                                                                                                          ');
      ADD('  And A.MTR_CD     *= E.MTR_CD                                                                                                             ');
      ADD('  And A.MTR_SUBCD  *= E.MTR_SUBCD                                                                                                          ');
      ADD('  And C.BUY_REQ_YN  = ''Y''                                                                                                                   ');
      ADD('  AND A.DEPT_CD     = ''SVDR''                                                                                                                ');
      ADD('  And B.TOUT_DTE  BETWEEN '''+Copy(DateToStr(DTP_F.Date),1,4)+'''||''-01-01'' AND '''+Copy(DateToStr(DTP_F.Date),1,4)+'''||''-12-31''                                                                 ');
			if (Trim(Edit1.Text) <> '') and (Trim(Edit2.text) <> '') then
	      ADD('  And C.MTR_CD    BETWEEN isnull('''+Edit1.Text+''', C.MTR_CD) AND isnull('''+Edit2.Text+''', C.MTR_CD)                                                      ');
      ADD(' GROUP BY C.ASSET_CLS, C.MTR_CD, C.MTR_SUBCD, C.FEECD, C.MTR_NM_KOR, C.MTR_NM_ENG2, C.MTR_FRCT_CLS, C.LST_PRC, C.SZ, C.PRC_CONT_YN, E.AVGQTY ');
      ADD(' ORDER BY C.MTR_CD     ');
//    ParamByName('I_DEPT_CD').value       := combx_MgtDept.Text;
//    PamByName('TOUT_BEFORE').value     := IntToStr(StrToInt(Copy(DateToStr(DTP_F.Date),1, 4))-1);
//    ParamByName('TOUT_NOW').value        := Copy(DateToStr(DTP_F.Date),1,4);
//    ParamByName('MTR_CD_F').value        := Edit1.Text;
//    ParamByName('MTR_CD_T').value        := Edit2.Text;
    end;
    CDSet_4642.Active := True;
//    CDSet_4642.IndexFieldNames := 'C_MTR_CD';

    CDSet_4642.First;
    for j := 0 to (CDSet_4642.RecordCount - 1) do begin
      s := '';
      for i := 0 to (CDSet_4642.FieldCount - 1) do
        s := s + (CDSet_4642.Fields[i].AsString) + #9 ;
      TempStringLst.Add(S);
      CDSet_4642.Next;
    end;
    TempStringLst.SaveToFile('품목별불출현황' + '.xls');
    HideWait;
    MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK],0);
    TempStringLst.Free;
    if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'),PChar('품목별불출현황' + '.xls'), '','',SW_SHOW );
  end;

{  if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4642R0.QuickRep1.PreviewModal
  else
     GE4642R0.QuickRep1.Print;
}
  GE4642R0.Close;
end;

end.
