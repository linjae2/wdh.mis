//--------------------------------------------------------------------------------//
//  Form Id     : GE2302S0
//  Description : 계약현황 조회
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 8
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE2302T0;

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
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   Db,
   ADODB,
   DBCtrls;

type
   TGE2302S0 = class(TForm)
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      Panel3: TPanel;
      Panel4: TPanel;
      DBGrid1: TDBGrid;
      DBGrid2: TDBGrid;
      Panel1: TPanel;
      DS_Conted: TDataSource;
      DS_ContOn: TDataSource;
      CDSet_Conted: TADOQuery;
      CDSet_ContOn: TADOQuery;
      CDSet_ContedA_CONT_DTE: TStringField;
      CDSet_ContedA_CONT_SEND_CD: TStringField;
      CDSet_ContedA_DEPT_CD: TStringField;
      CDSet_ContedA_YR: TStringField;
      CDSet_ContedA_SEQ: TIntegerField;
      CDSet_ContedC_ASSET_CLS: TStringField;
      CDSet_ContedC_MTR_CD: TStringField;
      CDSet_ContedC_MTR_SUBCD: TStringField;
      CDSet_ContedC_MTR_NM_KOR: TStringField;
      CDSet_ContedC_SZ: TStringField;
      CDSet_ContedC_UNT: TStringField;
      CDSet_ContedB_CONT_POINT_QTY: TBCDField;
      CDSet_ContedB_PRC: TBCDField;
      CDSet_ContedB_MONY: TBCDField;
      CDSet_ContOnA_CONT_SEND_CD: TStringField;
      CDSet_ContOnA_DEPT_CD: TStringField;
      CDSet_ContOnA_YR: TStringField;
      CDSet_ContOnA_SEQ: TIntegerField;
      CDSet_ContOnA_CONT_DTE: TStringField;
      CDSet_ContOnA_CONT_EDTE: TStringField;
      CDSet_ContOnD_VENDOR_NM: TStringField;
      CDSet_ContOnA_PUTIN_NO: TStringField;
      CDSet_ContOnC_PUTIN_DTE: TStringField;
      CDSet_ContOnA_EXP_NM: TStringField;
      CDSet_ContOnB_CONT_POINT_QTY: TBCDField;
      CDSet_ContOnE_QTY: TBCDField;
      Label2: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      Edit_Asset: TEdit;
      Edit_MtrCd: TEdit;
      Edit_SubCd: TEdit;
      rg_Contract: TRadioGroup;
      rg_Sort: TRadioGroup;
      bbt_Query: TBitBtn;
      bbt_Exit: TBitBtn;
      Label3: TLabel;
      Label1: TLabel;
      Memo1: TMemo;
      CDSet_ContedCaConNo: TStringField;
      CDSet_ContOnCaConNo: TStringField;
      CDSet_ContedCaMtrCd: TStringField;
      combx_acct_f: TComboBox;
      combx_acct_t: TComboBox;
      procedure bbt_ExitClick(Sender: TObject);
      procedure sbt_MulpumClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure PageControl1Change(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure PageControl1Exit(Sender: TObject);
      procedure Edit_AssetKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure Edit_MtrCdKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_QueryClick(Sender: TObject);
      procedure CDSet_ContedCalcFields(DataSet: TDataSet);
      procedure CDSet_ContOnCalcFields(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE2302S0: TGE2302S0;

implementation

uses DBT1,
   DBT0;

{$R *.DFM}

procedure TGE2302S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE2302S0.FormShow(Sender: TObject);
begin
   PageControl1.ActivePage := TabSheet1;
   DTP_F.Date := date;
   DTP_T.Date := date;
   with DM1 do
      begin
         CDSet_ACCT_CD.Active := False;
         CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := '%';
         CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value := '%'; //2005-02-14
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

procedure TGE2302S0.sbt_MulpumClick(Sender: TObject);
begin
   //FormMulpumShow;
end;

procedure TGE2302S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GE2302S0 := nil;
   Action := caFree;
end;

procedure TGE2302S0.PageControl1Change(Sender: TObject);
begin
   if (CDSet_Conted.Active) and
      (CDSet_Conted.RecordCount > 0) then
      begin
         {계약현황Grid를 선택하지 않고 TabSheet를 넘기지 못하게}
         if PageControl1.Focused <> False then
            begin
               ShowMessage('계약번호를 선택후 Page를 옮기시오');
            end;
      end;

   {계약체결현황 조회시만 계약구분과 정렬 RadioGroupBox가 보임}
   if PageControl1.ActivePage = TabSheet1 then
      begin
         rg_Contract.Visible := True;
         rg_Sort.Visible := True;
      end
   else
      begin
         rg_Contract.Visible := False;
         rg_Sort.Visible := False;
      end;
end;

procedure TGE2302S0.PageControl1Exit(Sender: TObject);
begin
   //PageControl1.ActivePage := TabSheet1;
   PageControl1Change(Sender);
end;

procedure TGE2302S0.Edit_AssetKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Length(Edit_Asset.Text) = Edit_Asset.MaxLength) then
      Edit_MtrCd.SetFocus;
   Edit_MtrCd.SelectAll;
end;

procedure TGE2302S0.Edit_MtrCdKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Length(Edit_MtrCd.Text) = Edit_MtrCd.MaxLength) then
      Edit_SubCd.SetFocus;
   Edit_SubCd.SelectAll;
end;

procedure TGE2302S0.bbt_QueryClick(Sender: TObject);
var
   Cont_cls: string;
begin
   //if  (Edit_Asset.Text <> '') and (Edit_MtrCd.Text <> '') and (Edit_SubCd.Text <> '') then
   //begin
   if PageControl1.ActivePage = TabSheet1 then    // 계약체결현황
      begin
         case rg_Contract.ItemIndex of
            0: Cont_cls := '1';                   // 일반계약
            1: Cont_cls := '2';                   // 단가계약
         end;
         with CDSet_Conted do
            begin
               Close;
               SQL.Clear;
               (*계약체결조회*)
               //ge1_d_01.sql gec_sel_GECDCMNT02:
               SQL.Add(' select  A.CONT_DTE           A_CONT_DTE                     ');
               SQL.Add('       , A.CONT_SEND_CD       A_CONT_SEND_CD                 ');
               SQL.Add('       , A.DEPT_CD            A_DEPT_CD                      ');
               SQL.Add('       , A.YR                 A_YR                           ');
               SQL.Add('       , A.SEQ                A_SEQ                          ');
               SQL.Add('       , C.ASSET_CLS          C_ASSET_CLS                    ');
               SQL.Add('       , C.MTR_CD             C_MTR_CD                       ');
               SQL.Add('       , C.MTR_SUBCD          C_MTR_SUBCD                    ');
               SQL.Add('       , C.MTR_NM_KOR         C_MTR_NM_KOR                   ');
               SQL.Add('       , C.SZ                 C_SZ                           ');
               SQL.Add('       , C.UNT                C_UNT                          ');
               SQL.Add('       , B.CONT_POINT_QTY     B_CONT_POINT_QTY               ');
               SQL.Add('       , B.PRC                B_PRC                          ');
               SQL.Add('       , B.MONY               B_MONY                         ');
               SQL.Add('   from                                                      ');
               SQL.Add('        GECDCMNT A, GECDDETT B, GEMTCDIT C                   ');
               SQL.Add(' Where  A.CONT_SEND_CD = B.CONT_SEND_CD                      ');
               SQL.Add('  And   A.DEPT_CD      = B.DEPT_CD                           ');
               SQL.Add('  And   A.YR           = B.YR                                ');
               SQL.Add('  And   A.SEQ          = B.SEQ                               ');
               SQL.Add('  And   B.ASSET_CLS    = C.ASSET_CLS                         ');
               SQL.Add('  And   B.MTR_CD       = C.MTR_CD                            ');
               SQL.Add('  And   B.MTR_SUBCD    = C.MTR_SUBCD                         ');
               SQL.Add('  And   C.BUY_REQ_YN   = ''Y''                               ');
               SQL.Add('  AND   C.ACCT_CD   BETWEEN isnull(rtrim(''' + Trim(combx_acct_f.Text) + '''),C.ACCT_CD)  ');
               SQL.Add('                        AND isnull(rtrim(''' + Trim(combx_acct_t.Text) + '''),C.ACCT_CD)  ');

               if Trim(Cont_cls) <> '' then
                  SQL.Add('  And   A.CONT_CLS     = ''' + Trim(Cont_cls) + '''          ');
               if Trim(Edit_Asset.Text) <> '' then
                  SQL.Add('  And   B.ASSET_CLS    = ''' + Trim(Edit_Asset.Text) + '''   ');
               if Trim(Edit_MtrCd.Text) <> '' then
                  SQL.Add('  And   B.MTR_CD       = ''' + Trim(Edit_MtrCd.Text) + '''   ');
               if Trim(Edit_SubCd.Text) <> '' then
                  SQL.Add('  And   B.MTR_SUBCD    = ''' + Trim(Edit_SubCd.Text) + '''   ');
               SQL.Add('  And   A.CONT_DTE between ''' + FormatDateTime('YYYY-MM-DD', DTP_F.Date) + '''  and ''' + FormatDateTime('YYYY-MM-DD', DTP_T.Date) + '''  ');
               // 출력순서 정하기 order by
               case rg_Sort.ItemIndex of
                  0: SQL.Add(' Order by A_CONT_DTE');
                  1: SQL.Add(' Order by C_MTR_CD');
               end;
               //Parameters.ParamByName('I_CONT_CLS').value := Cont_cls;
               //Parameters.ParamByName('I_ASSET_CLS').value   := Edit_Asset.Text;
               //Parameters.ParamByName('I_MTR_CD').value      := Edit_MtrCd.Text;
               //Parameters.ParamByName('I_MTR_SUBCD').value   := Edit_SubCd.Text;
               //Parameters.ParamByName('CONT_DTE_F').value    := FormatDateTime('YYYY-MM-DD',DTP_F.Date);
               //Parameters.ParamByName('CONT_DTE_T').value    := FormatDateTime('YYYY-MM-DD',DTP_T.Date);
               Memo1.Text := Sql.Text;
               Open;

               if IsEmpty then
                  begin
                     MessageDlg('자료가 없습니다', mtInformation, [mbOK], 0);
                     Exit;
                  end;
            end;
      end
   else                                           //  계약이행현황
      begin
         with CDSet_ContOn do
            begin
               (*계약이행현황조회*)
               //ge1_d_01.sql gec_sel_GECDCMNT03
               Close;
               SQL.Clear;
               SQL.Add('  select   A.CONT_SEND_CD       A_CONT_SEND_CD                       ');
               SQL.Add('        ,  A.DEPT_CD            A_DEPT_CD                            ');
               SQL.Add('        ,  A.YR                 A_YR                                 ');
               SQL.Add('        ,  A.SEQ                A_SEQ                                ');
               SQL.Add('        ,  A.CONT_DTE           A_CONT_DTE                           ');
               SQL.Add('        ,  A.CONT_EDTE          A_CONT_EDTE                          ');
               SQL.Add('        ,  D.VENDOR_NM          D_VENDOR_NM                          ');
               SQL.Add('        ,  A.PUTIN_NO           A_PUTIN_NO                           ');
               SQL.Add('        ,  C.PUTIN_DTE          C_PUTIN_DTE                          ');
               SQL.Add('        ,  A.EXP_NM             A_EXP_NM                             ');
               SQL.Add('        ,  B.CONT_POINT_QTY     B_CONT_POINT_QTY                     ');
               SQL.Add('        ,  E.QTY                E_QTY                                ');
               SQL.Add('    from                                                             ');
               SQL.Add('         GECDCMNT A, GECDDETT B, GEMDPICT C, GEVNDIFT D, GEMDPIDT E  ');
               SQL.Add('  Where  A.CONT_SEND_CD = B.CONT_SEND_CD                             ');
               SQL.Add('   And   A.DEPT_CD      = B.DEPT_CD                                  ');
               SQL.Add('   And   A.YR           = B.YR                                       ');
               SQL.Add('   And   A.SEQ          = B.SEQ                                      ');
               SQL.Add('   And   C.PUTIN_CLS    = E.PUTIN_CLS                                ');
               SQL.Add('   and   C.DEPT_CD      = E.DEPT_CD                                  ');
               SQL.Add('   AND   C.SEQ          = E.SEQ                                      ');
               SQL.Add('   AND   B.ASSET_CLS    = E.ASSET_CLS                                ');
               SQL.Add('   AND   B.MTR_CD       = E.MTR_CD                                   ');
               SQL.Add('   AND   B.MTR_SUBCD    = E.MTR_SUBCD                                ');
               SQL.Add('   And   SUBSTRING(A.PUTIN_NO,1,1) = C.PUTIN_CLS                     ');
               SQL.Add('   And   RTRIM(STR_REPLACE(SUBSTRING(A.PUTIN_NO,2,5),''-'','''')) = C.DEPT_CD ');
               SQL.Add('   And   SUBSTRING(A.PUTIN_NO,7,4)                = C.YR             ');
               SQL.Add('   And   CONVERT(INT, SUBSTRING(A.PUTIN_NO,11,5)) = C.SEQ            ');
               SQL.Add('   And   A.VENDOR_CD    = D.VENDOR_CD                                ');

               SQL.Add('   AND   B.ACCT_CD   BETWEEN isnull(rtrim(''' + Trim(combx_acct_f.Text) + '''),B.ACCT_CD)  ');
               SQL.Add('                         AND isnull(rtrim(''' + Trim(combx_acct_t.Text) + '''),B.ACCT_CD)  ');

               if Trim(Edit_Asset.Text) <> '' then
                  SQL.Add('  And   B.ASSET_CLS    = ''' + Trim(Edit_Asset.Text) + '''   ');
               if Trim(Edit_MtrCd.Text) <> '' then
                  SQL.Add('  And   B.MTR_CD       = ''' + Trim(Edit_MtrCd.Text) + '''   ');
               if Trim(Edit_SubCd.Text) <> '' then
                  SQL.Add('  And   B.MTR_SUBCD    = ''' + Trim(Edit_SubCd.Text) + '''   ');
               SQL.Add('  And   A.CONT_DTE between ''' + FormatDateTime('YYYY-MM-DD', DTP_F.Date) + '''  and ''' + FormatDateTime('YYYY-MM-DD', DTP_T.Date) + '''  ');
               Memo1.Text := Sql.Text;
               Open;

               if IsEmpty then
                  begin
                     MessageDlg('자료가 없습니다', mtInformation, [mbOK], 0);
                     Exit;
                  end;
            end;
      end;
   //end else
   //begin
   // Showmessage('물품코드를 넣으세요!!');
   //Exit;
   //end;
end;

procedure TGE2302S0.CDSet_ContedCalcFields(DataSet: TDataSet);
begin
   with DataSet do
      begin
         // 물품코드
         FieldByName('CaMtrCd').Value := FieldByName('C_ASSET_CLS').AsString
            + FieldByName('C_MTR_CD').AsString
            + FieldByName('C_MTR_SUBCD').AsString;

         //계약번호
         FieldByName('CaConNo').Value := FieldByName('A_CONT_SEND_CD').AsString + '-'
            + FieldByName('A_DEPT_CD').AsString + '-'
            + FieldByName('A_YR').AsString + '-'
            + FieldByName('A_SEQ').AsString;

      end;

end;

procedure TGE2302S0.CDSet_ContOnCalcFields(DataSet: TDataSet);
begin
   with DataSet do
      begin
         //계약번호
         FieldByName('CaConNo').Value := FieldByName('A_CONT_SEND_CD').AsString + '-'
            + FieldByName('A_DEPT_CD').AsString + '-'
            + FieldByName('A_YR').AsString + '-'
            + FieldByName('A_SEQ').AsString;
      end;
end;

procedure TGE2302S0.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if DM1.CDSet_ACCT_CD.Active = True then
      DM1.CDSet_ACCT_CD.Active := False;
end;

end.

