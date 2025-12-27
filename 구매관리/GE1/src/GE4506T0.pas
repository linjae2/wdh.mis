{==============================================================================
   화일이름 : GE4506T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 물품변동 집계대장 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 재고가 없는 기간 중 수불이 없어도 인쇄 함.
 ==============================================================================}
unit GE4506T0;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
   Buttons, Mask, ShellAPI, ADODB;

type
   TGE4506S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      BitBtn9: TBitBtn;
      bbtPrint: TBitBtn;
      bbtPreview: TBitBtn;
      Label13: TLabel;
      rg1: TRadioGroup;
      combx_MgtDept: TComboBox;
      stx_MgtDeptNm: TStaticText;
      Label3: TLabel;
      rdoName: TRadioGroup;
      Label9: TLabel;
      cbALL: TCheckBox;
      Label2: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      RG_as: TRadioGroup;
      gbx1: TGroupBox;
      Label6: TLabel;
      Label7: TLabel;
      ed_mtr1: TEdit;
      ed_mtr2: TEdit;
      Panel2: TPanel;
      ed_Acct_F: TEdit;
      ed_Acct_T: TEdit;
      Label1: TLabel;
      Label8: TLabel;
      Bbt_Excel2: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtPreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure combx_MgtDeptClick(Sender: TObject);
      procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure RG_asClick(Sender: TObject);
      procedure ed_Acct_FChange(Sender: TObject);
      procedure ed_mtr1Change(Sender: TObject);
      procedure BitBtn9Click(Sender: TObject);
   private
      sAdd, sData: string;
      TempStringLst: Tstringlist;
      { Private declarations }
   public
      St_Dept_cd: string;
      { Public declarations }
   end;

var
   GE4506S0: TGE4506S0;

implementation

uses GE4506B0, DBT0, GEFunc, DBT9, DBT1, GEWait;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE4506S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4506S0 := nil;
end;

procedure TGE4506S0.bbtPreviewClick(Sender: TObject);
var
   lsORDER_BY, sXLS: string;
begin
   lsORDER_BY := '';
   sXLS := '';

   GE4506R0 := TGE4506R0.Create(Application);
   GE4506R0.QuickRep1.PreviewInitialState := wsMaximized;

   with GE4506R0 do
   begin

      case rg1.ItemIndex of
         0: lsORDER_BY := '  order by ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD ';
         1:
            begin
               case rdoName.ItemIndex of
                  0: lsORDER_BY := '  order by ACCT_CD, MTR_NM_KOR    ';
                  1: lsORDER_BY := '  order by ACCT_CD, MTR_NM_ENG2   ';
               end;
            end;
      end;

      GE4506R0.setQuery(cbALL.Checked
         , combx_MgtDept.Text
         , stx_MgtDeptNm.Caption
         , FormatDateTime('YYYY-MM-DD', DTP1.Date)
         , FormatDateTime('YYYY-MM-DD', DTP2.Date)
         , ed_Acct_F.Text
         , ed_Acct_T.Text
         , ed_mtr1.Text
         , ed_mtr2.Text
         , lsORDER_BY);

      if CDSet_MtrQry.RecordCount < 1 then
      begin
         MessageDlg('자료가 없습니다.!!', mtInformation, [mbOK], 0);
         exit;
      end;
      case rdoName.ItemIndex of
         0: QRDBT3.DataField := 'MTR_NM_KOR';
         1: QRDBT3.DataField := 'MTR_NM_ENG2';
      end;

      case RG_as.ItemIndex of
         0:
            begin
               QRGroup1.Enabled := False;
               QRGroup1.Expression := '';
               QRBand1.Enabled := False;
            end;
         1..2:
            begin
               QRGroup1.Enabled := True;
               QRBand1.Enabled := True;
               QRGroup1.Expression := 'CDSet_MtrQry.ACCT_CD';
            end;
      end;
   end;

   if TBitBtn(Sender) = Bbt_Excel2 then
   begin { 엑셀저장버튼클릭시... }
      AddTitle(GE4506R0.CDSet_MtrQry);

      sXLS := '물품변동 집계대장 출력';

      PutData(GE4506R0.CDSet_MtrQry, sXLS);
      if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW);
   end
   else if (TBitBtn(Sender) = bbtPreview) then //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
      GE4506R0.QuickRep1.PreviewModal
   else
      GE4506R0.QuickRep1.Print;

   GE4506R0.Close;

end;

procedure TGE4506S0.FormCreate(Sender: TObject);
begin
   DTP1.Date := Date;
   DTP2.Date := Date;
   with DM9.CDSet_onlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         combx_MgtDept.Items.Add(DM9.CDSet_onlyMgtDept.FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
         Next;
      end;
   end;

   OutputDebugString('1');

   if sDeptCd <> '' then
      combx_MgtDept.text := sDeptCd
   else
      combx_MgtDept.text := s_DeptCD;
   stx_MgtDeptNm.Caption := GetDeptNm(combx_MgtDept.Text);
end;

procedure TGE4506S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then
      exit;

   with DM9 do
   begin
      CDSet_Eqal.Active := False;
      CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
      CDSet_Eqal.Active := True;
      stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;
end;

procedure TGE4506S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = VK_RETURN then
      combx_MgtDeptClick(Sender);
end;

procedure TGE4506S0.RG_asClick(Sender: TObject);
begin
   gbx1.Visible := (RG_as.ItemIndex = 1);
   ed_mtr1.Text := '';
   ed_mtr2.Text := '';
   Panel2.Visible := (RG_as.ItemIndex = 2);
   ed_Acct_F.Text := '';
   ed_Acct_T.Text := '';

end;

procedure TGE4506S0.ed_Acct_FChange(Sender: TObject);
begin
   ed_Acct_T.Text := ed_Acct_F.Text;
end;

procedure TGE4506S0.ed_mtr1Change(Sender: TObject);
begin
   ed_mtr2.Text := ed_mtr1.Text;
end;

procedure TGE4506S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

end.

