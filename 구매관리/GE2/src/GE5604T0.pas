{==============================================================================
   화일이름 : GE5604T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 사용부서 약제(출력)관리 사용부서 통계장부 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고     : 사용량 : 불출구분 = 퇴원,정규,마감1,2,3,당직
              파손   : 반납사유 = 파손,폐기,손실
 ==============================================================================}
unit GE5604T0;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Mask,
   StdCtrls, ExtCtrls, Buttons, ComCtrls, Dialogs;

type
   TGE5604S0 = class(TForm)
      Panel1: TPanel;
      btnClose: TBitBtn;
      btnPrint: TBitBtn;
      btnPreview: TBitBtn;
      Panel2: TPanel;
      Label13: TLabel;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      stxDept: TStaticText;
      rdoType: TRadioGroup;
      rdoSelect: TRadioGroup;
      Panel3: TPanel;
      Label5: TLabel;
      Label6: TLabel;
      edtItemF: TEdit;
      edtItemT: TEdit;
      edtDept: TEdit;
      rdo_koeg: TRadioGroup;
      rdo_drug: TRadioGroup;
      dtpFrom: TDateTimePicker;
      dtpTo: TDateTimePicker;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure btnPreviewClick(Sender: TObject);
      procedure btnCloseClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure edtDeptExit(Sender: TObject);
      procedure rdo_drugClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure edtItemFChange(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE5604S0: TGE5604S0;

implementation

uses
   DBT1, GE5604B0, GEFunc, GEWait, GEgValue;

{$R *.DFM}

procedure TGE5604S0.FormCreate(Sender: TObject);
begin
   edtDept.Text := s_DeptCD;
   stxDept.Caption := GetDeptNM(edtDept.Text);
   dtpFrom.Date := StrToDate(FormatDateTime('yyyy-mm-01', Date));
   dtpTo.Date := LastDay(Date);
end;

procedure TGE5604S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE5604S0 := nil;
end;

procedure TGE5604S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5604S0.btnPreviewClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   GE5604R0 := TGE5604R0.Create(Application);

   with GE5604R0 do
   begin
      QRLabel4.Caption := '부    서 : ' + stxDept.Caption;
      QRLabel13.Caption := '기    간 : '
         + FormatDateTime('yyyy-mm-01', dtpFrom.Date) + ' ~ '
         + FormatDateTime('yyyy-mm-dd', LastDay(dtpTo.Date));
      QRLabel3.Caption := '약품구분 : ' + rdoType.Items[rdoType.ItemIndex];

      with CDSet1 do
      begin
         //GE2_D_03.SQL GEU_SEL_GEUSDICT_15
         SQL.Clear;
         Sql.BeginUpdate;
         SQL.ADD(' SELECT  /*+ RULE */                                                    ');
         SQL.ADD('        A.DTE                                            PUTIN_DTE,     ');
         SQL.ADD('        A.MTR_CD                                         MTR_CD,        ');
         SQL.ADD('        A.IN_QTY                                         QTY,           ');
         SQL.ADD('        isnull(A.BACK_QTY,0) + isnull(A.BACK_O_QTY,0)    BACKQTY,       ');
         SQL.ADD('        A.USE_QTY                                        USEQTY,        ');
         SQL.ADD('        A.SNG_QTY                                        CLSQTY,        ');
         //SQL.ADD(  '        A.DMG_QTY                                        CLSQTY,        '
         SQL.ADD('        A.CURR_QTY                                       B_M_STCK_QTY,  ');
         SQL.ADD('        C.UNT                                            UNT,           ');
         SQL.ADD('        C.CONV_UNT                                       CONV_UNT,      ');
         SQL.ADD('        C.CONV_QTY                                       CONV_QTY,      ');
         SQL.ADD('        B.SZ                                             SZ,            ');
         SQL.ADD('        B.MTR_NM_KOR                                     MTR_NM_KOR,    ');
         SQL.ADD('        B.MTR_NM_ENG2                                    MTR_NM_ENG2,   ');
         SQL.ADD('        D.BEFORE_QTY                                     BEFORE_QTY     ');
         SQL.ADD('   FROM GEUSSTDT A, GEMTCDIT B, GEUSDSTT C, GEUSSTDT D                  ');
//         SQL.ADD('        D.B_M_STCK_QTY                                   BEFORE_QTY     ');
//         SQL.ADD('   FROM GEUSSTDT A, GEMTCDIT B, GEUSDSTT C, GEUSDLDT D                  ');
//         2007-01-04 김승희 선생님 요청 이월재고수량이 상이하다...GEUSDLDT 에서 이월재고수량을 가져오던 것을
//        통계약품 실사 테이블에서 가져오는것으로 수정
         SQL.ADD('   WHERE 1 = 1                                                          ');
         SQL.ADD('     AND A.USE_DEPT_CD  = :DEPTCD_P                                     ');
         SQL.ADD('     AND D.USE_DEPT_CD  = C.USE_DEPT_CD                                 ');
         SQL.ADD('     AND A.DTE        BETWEEN :PUTINDTE_P1 AND :PUTINDTE_P2             ');
         SQL.ADD('     AND A.USE_DEPT_CD  = C.USE_DEPT_CD                                 ');
         SQL.ADD('     AND A.ASSET_CLS    = C.ASSET_CLS                                   ');
         SQL.ADD('     AND A.MTR_CD       = C.MTR_CD                                      ');
         SQL.ADD('     AND A.MTR_SUBCD    = C.MTR_SUBCD                                   ');
         SQL.ADD('     AND B.ASSET_CLS    = C.ASSET_CLS                                   ');
         SQL.ADD('     AND B.MTR_CD       = C.MTR_CD                                      ');
         SQL.ADD('     AND B.MTR_SUBCD    = C.MTR_SUBCD                                   ');
         SQL.ADD('     AND D.USE_DEPT_CD  = C.USE_DEPT_CD                                 ');
         SQL.ADD('     AND D.ASSET_CLS    = C.ASSET_CLS                                   ');
         SQL.ADD('     AND D.MTR_CD       = C.MTR_CD                                      ');
         SQL.ADD('     AND D.MTR_SUBCD    = C.MTR_SUBCD                                   ');
         SQL.ADD('     AND D.DTE          = (SELECT MAX(DD.DTE)                           ');
         SQL.ADD('                             FROM GEUSDLDT DD                           ');
         SQL.ADD('                            WHERE 1 = 1                                 ');
         SQL.ADD('                           AND DD.USE_DEPT_CD  = D.USE_DEPT_CD       ');
         SQL.ADD('                              AND DD.ASSET_CLS    = D.ASSET_CLS         ');
         SQL.ADD('                              AND DD.MTR_CD       = D.MTR_CD            ');
         SQL.ADD('                              AND DD.MTR_SUBCD    = D.MTR_SUBCD         ');
         SQL.ADD('                              AND DD.DTE          <= :PUTINDTE_P11)      ');
         SQL.ADD('     AND B.MTR_CD BETWEEN isnull(rtrim( :MTRCD_P1  ) , A.MTR_CD      )  ');
         SQL.ADD('                      AND isnull(rtrim( :MTRCD_P2  ) , A.MTR_CD      )  ');
         SQL.ADD('     AND B.DRUG_CLS     = isnull(rtrim( :DRUG_P    ) , B.DRUG_CLS    )  ');
         SQL.ADD('     AND B.DRUG_MGT_CLS = isnull(rtrim( :DRUGMGT_P ) , B.DRUG_MGT_CLS)  ');
         SQL.ADD('   ORDER BY MTR_CD , PUTIN_DTE                                          ');
         Sql.EndUpdate;
         case rdoType.ItemIndex of //약품구분 선택
            0..2: parameters.ParamByName('DRUG_P').Value := IntToStr(rdoType.ItemIndex + 1);
            3: parameters.ParamByName('DRUG_P').Value := '';
         end;

         case rdoSelect.ItemIndex of //약품관리구분 선택
            0..2: parameters.ParamByName('DRUGMGT_P').Value := IntToStr(rdoSelect.ItemIndex + 1);
            3: parameters.ParamByName('DRUGMGT_P').Value := '';
         end;

         case rdo_koeg.ItemIndex of //한글영문 선택
            0: QRDBText1.DataField := 'MTR_NM_KOR';
            1: QRDBText1.DataField := 'MTR_NM_ENG2';
         end;

         //약품코드 선택
         parameters.ParamByName('MTRCD_P1').Value := edtItemF.Text;
         parameters.ParamByName('MTRCD_P2').Value := edtItemT.Text;
         parameters.ParamByName('DEPTCD_P').Value := edtDept.Text;
         parameters.ParamByName('PUTINDTE_P1').Value
            := FormatDateTime('yyyy-mm-01', dtpFrom.Date);
         parameters.ParamByName('PUTINDTE_P2').Value
            := FormatDateTime('yyyy-mm-dd', LastDay(dtpTo.Date));
         parameters.ParamByName('PUTINDTE_P11').Value
            := FormatDateTime('yyyy-mm-01', dtpFrom.Date);
         //2005-01-15      Parameters.ParamByName('MANA_DEPT_P').Value    := gsPHM;
         CDSet1.Open;
         CDSet1.Filtered := False;
         CDSet1.Filter := 'QTY <> 0 or BACKQTY <> 0 or USEQTY <> 0 or CLSQTY <> 0';
         CDSet1.Filtered := True;
      end;

      HideWait;

      if CDSet1.RecordCount < 1 then
         MessageDlg('자료가 없습니다.', mtInformation, [mbOk], 0);

      if (CDSet1.RecordCount > 0) then
      begin
         if (TBitBtn(Sender).Name = 'btnPreview') then
            QuickRep1.PreviewModal
         else
            QuickRep1.Print;
      end;
      CDSet1.Close;

      Close;
   end; {with GE5604R0 end }
end;

procedure TGE5604S0.edtDeptExit(Sender: TObject);
begin
   stxDept.Caption := GetDeptNM(edtDept.Text);
end;

procedure TGE5604S0.rdo_drugClick(Sender: TObject);
begin
   Panel3.Visible := (rdo_drug.ItemIndex = 1);
   edtItemF.Text := '';
   edtItemT.Text := '';
end;

procedure TGE5604S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Return) then
      SelectNext(ActiveControl, True, True);
end;

procedure TGE5604S0.edtItemFChange(Sender: TObject);
begin
   edtItemT.Text := edtItemF.Text;
end;

end.

