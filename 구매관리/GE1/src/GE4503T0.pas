//--------------------------------------------------------------------------------//
//  Form Id     : GE4503S0
//  Description : 재고 결산관리 물품재고현황출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  TABLE        : GEMGTACT
//  DATE        : 1999
//  AUTHOR      : 강 윤 덕
//  수정이력    : 수정일자 : 1999, 6, 21
//                수 정 자 : 박 선 미
//                수정내역 :
//--------------------------------------------------------------------------------//
unit GE4503T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   Qrctrls,   ShellAPI;

type
  TGE4503S0 = class(TForm)
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Label5: TLabel;
    Label6: TLabel;
    Panel7: TPanel;
    Label11: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DTP_F: TDateTimePicker;
    RadioGroup1: TRadioGroup;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    cbx_All: TCheckBox;
    combx_acct_f: TComboBox;
    combx_acct_t: TComboBox;
    edMTR_CD_F: TEdit;
    edMTR_CD_T: TEdit;
    RadioGroup2: TRadioGroup;
    Bbt_Excel2: TBitBtn;
    Memo1: TMemo;
    Bbt_Preview: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure combx_acct_fChange(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
   
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4503S0: TGE4503S0;

implementation

uses GE4503B0, DBT1, GEWait,GEFunc;

{$R *.DFM}



procedure TGE4503S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;

end;

procedure TGE4503S0.Bbt_PreviewClick(Sender: TObject);
var
    sXLS : String;
    lsOrderBy : String;
begin
  ShowWait(1);
  Application.ProcessMessages;
  lsOrderBy := '';
  if (combx_ACCT_F.Text <> '') and (combx_ACCT_T.Text = '') then
  begin
    combx_ACCT_T.TEXT := combx_ACCT_F.TEXT;
  end;

  if (edMTR_CD_F.Text <> '') and (edMTR_CD_T.Text = '' ) then
  begin
    edMTR_CD_T.Text := edMTR_CD_F.Text;
  end;

  GE4503R0 := TGE4503R0.Create(Application);
  with GE4503R0 do
  begin
     case GE4503S0.RadioGroup1.ItemIndex of
        0 : begin
              case RadioGroup2.ItemIndex of
                0 : lsOrderBy :=' order by isnull(P.MTR_NM_KOR,P.MTR_NM_ENG2)' ;
                1 : lsOrderBy :=' order by isnull(P.MTR_NM_ENG2,P.MTR_NM_KOR)' ;
              end;
            end;
        1 : lsOrderBy :=' order by MTR_CD' ;
        2 : lsOrderBy :=' order by POSI_CD' ;
        3 : lsOrderBy :=' order by MAKER_CD,isnull(P.MTR_NM_ENG2,P.MTR_NM_KOR)' ;
        4 : lsOrderBy :=' order by ACCT_CD,MTR_CD' ;
        5 : lsOrderBy :=' order by VENDOR_CD,ACCT_CD,MTR_CD' ;
        6 :
            begin
              lsOrderBy :=' order by ACCT_CD ' ;
              case RadioGroup2.ItemIndex of
                0 : lsOrderBy :=lsOrderBy + ' , isnull(P.MTR_NM_KOR,P.MTR_NM_ENG2)' ;
                1 : lsOrderBy :=lsOrderBy + ' , isnull(P.MTR_NM_ENG2,P.MTR_NM_KOR)' ;
              end;
            end;
     end;
     case RadioGroup2.ItemIndex of
       0 : QRDBText1.DataField := 'MTR_NM_ENG2' ;
       1 : QRDBText1.DataField := 'MTR_NM_KOR' ;
     end;

     GE4503R0.setQuery(cbx_All.Checked
                      ,combx_MgtDept.Text
                      ,stx_MgtDeptNm.Caption
                      ,FormatDateTime('YYYY-MM-DD',DTP_F.date)
                      ,combx_acct_f.Text
                      ,combx_acct_T.Text
                      ,edMTR_CD_F.Text
                      ,edMTR_CD_T.Text
                      ,lsOrderBy);
     Memo1.Text := GE4503R0.CDSet_Inventory.SQL.Text ;
                      
     case GE4503S0.RadioGroup1.ItemIndex of
        0..3: begin
                QRGroup1.Expression := '';
                QRGroup2.Expression := '';
                QRGroup1.Enabled    := False;
                QRGroup2.Enabled    := False;
                QRBand3.Enabled     := False;
                QRBand4.Enabled     := False;
              end;
        4, 6 :   begin    //계정과목+ 물품코드
                QRGroup1.Expression := 'CDSet_Inventory.ACCT_CD';
                QRGroup2.Expression := '';
                QRGroup1.Enabled    := True;
                QRGroup2.Enabled    := False;
                QRBand3.Enabled     := False;
                QRBand4.Enabled     := True;
              end;
        5 :   begin    // 공급처별 + 계정과목
                QRGroup1.Expression := 'CDSet_Inventory.ACCT_CD';
                QRGroup2.Expression := 'CDSet_Inventory.VENDOR_CD';
                QRGroup1.Enabled    := True;
                QRGroup2.Enabled    := True;
                QRBand3.Enabled     := True;
                QRBand4.Enabled     := True;
              end;
   end;
  end; { with end }

  if TBitBtn(Sender)  = Bbt_Excel2 then
  begin{ 엑셀저장버튼클릭시... }
//   CDSToExcel(GE4503R0.CDSet_Inventory);    // 원래 아래와 같이 되어있었을것 같은데..누가 다이렉트 호출로 처리해놓은걸 다시 주석으로 막음...
// 2020.04.21 피호출자가 호출자를 거부했습니다. 메시지 표출로 인한 수정..(세미샘 자리) Start...
     AddTitle(GE4503R0.CDSet_Inventory);

     sXLS := '물품재고현황 출력';

     PutData(GE4503R0.CDSet_Inventory, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
// 2020.04.21 피호출자가 호출자를 거부했습니다. 메시지 표출로 인한 수정..(세미샘 자리)  ...End

   end
  else if TBitBtn(Sender)  =  Bbt_Preview then     // 미리보기 버튼 클릭...
     GE4503R0.QuickRep1.PreviewModal
  else
     GE4503R0.QuickRep1.Print;

  GE4503R0.Close;
end;

procedure TGE4503S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;

   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;


     CDSet_ACCT_CD.Active := False;
     CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.text;
     CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14     
     CDSet_ACCT_CD.active := True;

     with CDSet_ACCT_CD do
     begin
       First;
       combx_acct_f.Clear;
       combx_acct_t.Clear;
       while not EOF do
       begin
          combx_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
          combx_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
          Next;
       end;
     end;
   end;
end;

procedure TGE4503S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;
end;

procedure TGE4503S0.FormShow(Sender: TObject);
begin
   if sDeptCd <> '' then
   begin
      combx_MgtDept.text := sDeptCd;
   end
   else
   begin
      combx_MgtDept.text := s_DeptCD;
   end;
   stx_MgtDeptNm.Caption := GetDeptNm(combx_MgtDept.Text);
  DTP_F.Date := date;
end;

procedure TGE4503S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_MgtDeptClick(Sender);
end;



procedure TGE4503S0.combx_acct_fChange(Sender: TObject);
begin
combx_acct_t.Text := combx_acct_f.Text; 
end;

procedure TGE4503S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

procedure TGE4503S0.FormDestroy(Sender: TObject);
begin
  GE4503S0 := nil;
end;

procedure TGE4503S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible then Memo1.Visible := False
    else Memo1.Visible := True;
  end;  
end;

end.
