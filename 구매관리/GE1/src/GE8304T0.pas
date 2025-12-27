{==============================================================================
   화일이름 : GE8304T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 공통 코드관리 제조회사 대장 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE8304T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   ADODB;

type
   TGE8304S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      BitBtn9: TBitBtn;
      BitBtn2: TBitBtn;
      Bbt_Preview: TBitBtn;
      RG2: TRadioGroup;
      Label2: TLabel;
      Label3: TLabel;
      RG1: TRadioGroup;
      pn_MgtDept: TPanel;
      Label13: TLabel;
      Combx_MgtDept: TComboBox;
      stx_MgtDeptNm: TStaticText;
      CDSet_Maker: TADOQuery;
      CDSet_MakerMAKER_CD: TStringField;
      CDSet_MakerMAKER_NM: TStringField;
      CDSet_MakerNAT_YN: TStringField;
      CDSet_MakerMGT_DEPT_CD: TStringField;
      CDSet_MakerCalNatNm: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure Combx_MgtDeptClick(Sender: TObject);
      procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure RG1Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8304S0: TGE8304S0;

implementation

uses GE8304B0,
   DBT2,
   DBT1;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE8304S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_OnlyMgtDept.Close;
   CDSet_Maker.Close;
   Action := caFree;
   GE8304S0 := nil;
end;

procedure TGE8304S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE8304S0.Bbt_PreviewClick(Sender: TObject);
begin
   GE8304R0 := TGE8304R0.Create(Application);

   with CDSet_Maker do
      begin
         Active := False;
         Active := True;
         Filtered := False;
         Filter := '';
         Close;
         Sql.Clear;
         sql.add(' SELECT A.MAKER_CD,A.MAKER_NM,A.NAT_YN,A.BIZNO,');
         sql.add('        A.PRESI,A.ZIPCODE,A.ADDR,A.EMAIL,A.PHONE1,');
         sql.add('        A.PHONE2,A.FAX1,A.FAX2,A.BIZ_CLS,A.BIZ_TYPE,');
         sql.add('        A.ID,A.USER_DATE,B.MGT_DEPT_CD');
         sql.add(' FROM GEMANCOT A, GEMDMKRT B ');
         sql.add(' Where A.MAKER_CD *= B.MAKER_CD');
         if RG1.ItemIndex = 1 then
            sql.add(' and B.MGT_DEPT_CD = ''' + Combx_MgtDept.Text + '''');
         if RG2.ItemIndex = 0 then
            sql.add(' ORDER BY MAKER_CD ')
         else
            sql.add(' ORDER BY MAKER_NM ');
         open;
         if RecordCount < 1 then
            begin
               ShowMessage('출력할 자료가 없습니다.');
               exit;
            end;
      end;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then   // 미리보기 버튼 클릭...
      GE8304R0.QuickRep1.PreviewModal
   else
      GE8304R0.QuickRep1.Print;

   GE8304R0.Close;

end;

procedure TGE8304S0.Combx_MgtDeptClick(Sender: TObject);
begin
   if Combx_MgtDept.Text = '' then
      exit;
   with DM1 do
      begin
         CDSet_Eqal.Active := False;
         CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
         CDSet_Eqal.Active := True;
         stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
      end;
end;

procedure TGE8304S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE8304S0.FormCreate(Sender: TObject);
begin
   // 관리부서 코드  from  관리부서별 계정과목
   with DM1.CDSet_OnlyMgtDept do
      begin
         if not (Active) then
            Open;
         First;
         while not EOF do
            begin
               Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
               Next;
            end;
      end;
end;

procedure TGE8304S0.RG1Click(Sender: TObject);
begin
   case RG1.ItemIndex of
      0: pn_MgtDept.Visible := False;
      1: pn_MgtDept.Visible := True;
   end;
end;

end.
