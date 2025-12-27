unit GE2405T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   DB,
   ADODB,
   StdCtrls,
   Buttons,
   ExtCtrls,
   ComCtrls,
   ShellAPI;

type
   TGE2405S0 = class(TForm)
      Panel7: TPanel;
      Label8: TLabel;
      Label2: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Combx_MgtDept: TComboBox;
      combx_AcctCd: TComboBox;
      combx_AcctCd_T: TComboBox;
      Combx_MgtDeptnm: TComboBox;
      stx_MgtDeptNm: TStaticText;
      Panel1: TPanel;
      BitBtn2: TBitBtn;
      Bbt_Preview: TBitBtn;
      BitBtn9: TBitBtn;
      DS_NonPrc: TDataSource;
      CDSet_NonPrc: TADOQuery;
      CDSet_NonPrcA_MTR_CD: TStringField;
      CDSet_NonPrcA_MTR_SUBCD: TStringField;
      CDSet_NonPrcA_MTR_NM_KOR: TStringField;
      CDSet_NonPrcA_MTR_NM_ENG2: TStringField;
      CDSet_NonPrcA_SZ: TStringField;
      CDSet_NonPrcA_UNT: TStringField;
      CDSet_NonPrcA_LST_PRC: TBCDField;
      CDSet_NonPrcA_VENDOR_CD: TStringField;
      CDSet_NonPrcA_MGT_DEPT: TStringField;
      CDSet_NonPrc1: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField6: TStringField;
      StringField7: TStringField;
      StringField8: TStringField;
      BCDField1: TBCDField;
      StringField9: TStringField;
      StringField10: TStringField;
      StringField11: TStringField;
      StringField12: TStringField;
      CDSet_NonPrc1B_VENDOR_NM: TStringField;
      DS_NonPrc1: TDataSource;
      CDSet_NonPrcA_ACCT_CD: TStringField;
      CDSet_NonPrc1A_CCT_CD: TStringField;
    CDSet_NonPrcB_VENDOR_NM: TStringField;
    Label11: TLabel;
    DTP: TDateTimePicker;
    Bbt_Excel2: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure Combx_MgtDeptClick(Sender: TObject);
      procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure Combx_MgtDeptnmClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure combx_AcctCdChange(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE2405S0: TGE2405S0;

implementation

uses GE2405B0,
   DBT1,
   GeFunc,
   DBT0;

{$R *.dfm}

procedure TGE2405S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE2405S0 := nil;
end;

procedure TGE2405S0.BitBtn1Click(Sender: TObject);
begin
   close;
end;

procedure TGE2405S0.Bbt_PreviewClick(Sender: TObject);
var
   sXLS: string;
begin
   with CDSet_NonPrc do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT       A.MTR_CD            A_MTR_CD                         '
         + '       ,A.MTR_SUBCD         A_MTR_SUBCD                                  '
         + '       ,A.ACCT_CD           A_ACCT_CD                                    '
         + '       ,A.MGT_DEPT          A_MGT_DEPT                                   '
         + '       ,isnull(rtrim(A.MTR_NM_KOR),A.MTR_NM_ENG2)     A_MTR_NM_KOR       '
         + '       ,A.MTR_NM_ENG2       A_MTR_NM_ENG2                                '
         + '       ,A.SZ                A_SZ                                         ' // 규격
         + '       ,A.UNT               A_UNT                                        ' // 단위
         + '       ,A.LST_PRC           A_LST_PRC                                    ' // 최종단가
         + '       ,A.VENDOR_CD         A_VENDOR_CD                                  ' // 공급처코드
         + '       ,B.VENDOR_NM         B_VENDOR_NM                                  ' // 공급처명
         + 'FROM    GEMTCDIT A, GEVNDIFT B                                           '
         + 'Where A.VENDOR_CD    = B.VENDOR_CD                                       '
         + ' And  A.BUY_REQ_YN   = ''Y''                                           ' // 구매여부
         + ' And  A.PRC_CONT_YN  = ''Y''                                           ' // 단가계약여부
         + ' And  A.DEL_YN <> ''Y''                                                '
         + ' And  A.MGT_DEPT = :I_MGT_DEPT                                           '
         + ' And  A.ACCT_CD between  isnull(rtrim( :ACCT_CD_F ) , A.ACCT_CD)         '
         + '                       and  isnull(rtrim( :ACCT_CD_T ) , A.ACCT_CD)      ';

      parameters.ParamByName('I_MGT_DEPT').value := Combx_MgtDept.Text;
      parameters.ParamByName('ACCT_CD_F').value := combx_AcctCd.Text;
      parameters.ParamByName('ACCT_CD_T').value := combx_AcctCd_T.Text;
      Open;

      if RecordCount = 0 then
      begin
         Showmessage('조회자료가 없습니다.');
         Exit;
      end;
   end;

   GE2405R0 := TGE2405R0.Create(Application);

   HideWait;

   if TBitBtn(Sender) = Bbt_Excel2 then
   begin{ 엑셀저장버튼클릭시... }
       AddTitle(CDSet_NonPrc);
       sXLS := '품목별단가계약정보출력';
       PutData(CDSet_NonPrc, sXLS);

       if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
           ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
   end
   else if TBitBtn(Sender).Name = 'Bbt_Preview' then   // 미리보기 버튼 클릭...
      GE2405R0.QuickRep1.PreviewModal
   else
      GE2405R0.QuickRep1.Print;

   GE2405R0.Close;
end;

procedure TGE2405S0.Combx_MgtDeptClick(Sender: TObject);
begin
   stx_MgtDeptNm.Caption := GetDeptNm(Combx_MgtDept.Text);
   combx_AcctCd.Items.Clear;
   combx_AcctCd_T.Items.Clear;

   // 관리부서에 따른 계정과목을 조회한다.
   with DM1, CDSet_ACCT_CD do
   begin
      Active := False;
      parameters.ParamByName('I_MGT_DEPT_CD').value := Combx_MgtDept.Text;
      Parameters.ParamByName('I_ASSET_CLS').value := ''; //2005-02-14
      Active := True;
      if RecordCount <= 0 then
         exit;
      First;
      while not EOF do
      begin
         combx_AcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
         combx_AcctCd_T.Items.Add(FieldByName('ACCT_CD').AsString);
         Next;
      end;
   end;

end;

procedure TGE2405S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Combx_MgtDeptClick(Sender);
end;

procedure TGE2405S0.FormCreate(Sender: TObject);
begin
   DTP.Date := Date;
   // 관리부서 코드  from  관리부서별 계정과목
 // with DM1.CDSet_OnlyMgtDept do
   with DM1.CDSet_OnlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
         combx_MgtDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString); // 관리부서코드
         Next;
      end;
   end;

   combx_MgtDept.Text := s_DeptCD;
   combx_MgtDeptClick(sender);
end;

procedure TGE2405S0.Combx_MgtDeptnmClick(Sender: TObject);
begin
   Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
   stx_MgtDeptNm.caption := Combx_MgtDeptnm.Text;
   Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE2405S0.FormShow(Sender: TObject);
begin
   Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE2405S0.combx_AcctCdChange(Sender: TObject);
begin
   combx_AcctCd_T.Text := combx_AcctCd.Text;
end;

procedure TGE2405S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

end.

