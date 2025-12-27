{==============================================================================
   화일이름 : GE4504T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 물품수불현황출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 출력 순서는 전일 재고를 찾은 후 입고 다음에 불출로..
          전일재고는 월계의 이월재고수량(월계), 이월재고금액(월계)
           01/00 ~ 해당 전월 32까지 더하고
          바로 전일 까지는 01 ~ 21이라면 각 일의 수량(A + C - B + C + D + T)
          에 이동평균단가 곱하기 함.
          마지막이 재고가 0일 때는 금액도 0으로 SET 해야 함.

 ==============================================================================}
unit GE4504T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   ShellAPI;

type
  TGE4504S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    bbtPrint: TBitBtn;
    Label13: TLabel;
    Label11: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    RG_as: TRadioGroup;
    gbx1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    ed_dept: TEdit;
    stc_dept: TStaticText;
    RG_koeg: TRadioGroup;
    Label5: TLabel;
    Cbo_acct1: TComboBox;
    Cbo_acct2: TComboBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    CK_Yes: TCheckBox;
    ed_mtr1: TEdit;
    ed_mtr2: TEdit;
    Bbt_Excel2: TBitBtn;
    Memo1: TMemo;
    bbt_Preview: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure RG_asClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ed_deptExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure Cbo_acct1Change(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure ed_deptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4504S0: TGE4504S0;

implementation

uses GE4504B0,  DBT0, DBT1, GEWait, GEFunc;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4504S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4504S0 := nil;
end;

procedure TGE4504S0.bbt_PreviewClick(Sender: TObject);
var
   sXLS :STring;
begin



   GE4504R0 := TGE4504R0.Create(Application);


   //계정과목의 변수를 선택
   if Cbo_acct2.Text = '' then Cbo_acct2.Text :=Cbo_acct1.Text ;

   //물품코드의 변수를 선택
   if RG_as.ItemIndex <> 0 then
   begin
      if ed_mtr2.Text = '' then ed_mtr2.Text := ed_mtr1.Text;
   end;

   if  (DTP1.Date) > (DTP2.Date) then
   begin
      MessageDlg('날짜가 부정확합니다.',mtWarning,[mbOK],0);
      abort;
   end;

   with GE4504R0 do
   begin
      GE4504R0.setQuery(Not(CK_Yes.Checked)
                       ,ed_Dept.Text
                       ,stc_dept.Caption
                       ,FormatDateTime('YYYY-MM-DD',DTP1.Date)
                       ,FormatDateTime('YYYY-MM-DD',DTP2.Date)
                       ,Cbo_acct1.Text
                       ,Cbo_acct2.Text
                       ,ed_mtr1.Text
                       ,ed_mtr2.Text);

{$IFDEF DEBUG}
    Memo1.Visible := true;
    Memo1.Lines.Text := CDSet_Mtrio.SQL.Text;
{$ENDIF}

            //한글 영문 조회
      if RG_koeg.ItemIndex = 0 then
         QRDBT3.DataField := 'MTR_NM_KOR'
      else
         QRDBT3.DataField := 'MTR_NM_ENG2';

      if CDSet_Mtrio.Eof then
      begin
       MessageDlg('자료가 존재하지 않습니다.',mtWarning,[mbOK],0);
       Exit;
      end; 
   end;

   if TBitBtn(Sender).Name = 'Bbt_Excel2' then
   begin{ 엑셀저장버튼클릭시... }
     AddTitle(GE4504R0.CDSet_Mtrio);

     sXLS := '물품수불현황 출력';

     PutData(GE4504R0.CDSet_Mtrio, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
   end   
   else if (TBitBtn(Sender).Name = 'bbt_Preview') then
       GE4504R0.QuickRep1.PreviewModal
   else
       GE4504R0.QuickRep1.Print;


   GE4504R0.Free;
end;

procedure TGE4504S0.RG_asClick(Sender: TObject);
begin
   if RG_as.ItemIndex = 1 then
      gbx1.Visible := True
   else
      gbx1.Visible := False;
end;

procedure TGE4504S0.FormCreate(Sender: TObject);
begin
   DTP1.Date          := Date;
   DTP2.Date          := Date;

   gbx1.Visible := False;
end;

procedure TGE4504S0.ed_deptExit(Sender: TObject);
begin
   //관리부서에 대한 부서명을 stc_dept에 출력
   ed_dept.Text := Uppercase(ed_dept.Text);

   with DM1 do
   begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := ed_dept.Text;
      CDSet_Eqal.Active := True;
      stc_dept.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;


   //계정과목코드를 콤보에 입력
      CDSet_acct_cd.Active := False;
      CDSet_acct_cd.Parameters.ParamByName('I_MGT_DEPT_CD').Value := ed_dept.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14      
      CDSet_acct_cd.Active := True;
      Cbo_acct1.Items.Clear;
      Cbo_acct2.Items.Clear;

      while not CDSet_acct_cd.Eof do
      begin
         Cbo_acct1.Items.Add(CDSet_acct_cd.FieldByName('ACCT_CD').AsString);
         Cbo_acct2.Items.Add(CDSet_acct_cd.FieldByName('ACCT_CD').AsString);
         CDSet_acct_cd.Next;
      end;
   end;



end;

procedure TGE4504S0.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    PostMessage(ActiveControl.Handle,WM_KEYDOWN,VK_TAB,0);
end;

procedure TGE4504S0.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      ed_dept.text := sDeptCd;
   end
   else
   begin
      ed_dept.text := s_DeptCD;
   end;
   stc_dept.Caption := GetDeptNm(ed_Dept.Text);
   ed_dept.SetFocus;
end;

procedure TGE4504S0.Cbo_acct1Change(Sender: TObject);
begin
cbo_acct2.Text := cbo_acct1.Text;
end;

procedure TGE4504S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4504S0.ed_deptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if KEY <> VK_RETURN then Exit;
   ed_DeptExit(Sender);
end;

end.
