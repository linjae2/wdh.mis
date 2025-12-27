{==============================================================================
   화일이름 : GE4623T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 결산관리 년도별 월별 신규물품 명세 물품
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4623T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, DBCtrls, Db, 
  Grids, DBGrids;

type
  TGE4623S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    dtpFrom: TDateTimePicker;
    Label1: TLabel;
    dtpTo: TDateTimePicker;
    Label2: TLabel;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    btnClose: TBitBtn;
    Label3: TLabel;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4623S0: TGE4623S0;

implementation

uses
   DBT3, GE4623B0, DBT1, GeFunc, GEgValue, GEWait;

{$R *.DFM}

procedure TGE4623S0.FormCreate(Sender: TObject);
begin
   dtpFrom.Date := Date;
   dtpTo.Date   := Date;

  with DM1.CDSet_onlymgtdept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;
//  combx_MgtDept.Text := gsPHM;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);

end;

procedure TGE4623S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE4623S0 := nil;
end;

procedure TGE4623S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4623S0.btnPreviewClick(Sender: TObject);
begin
   ShowWait(7);
   Application.ProcessMessages;

   GE4623R0 := TGE4623R0.Create(Application);
   with GE4623R0 do begin
      with CDSet1.SQL do begin
      	Clear;
        ADD('select  /*+rule*/                                      ');
        ADD('   distinct                                            ');
        ADD('	  A.ASSET_CLS       A_ASSET_CLS,                      ');
        ADD('	  A.MTR_CD          A_MTR_CD,                         ');
        ADD('	  A.MTR_SUBCD       A_MTR_SUBCD,                      ');
        ADD('	  substring(A.FST_PUTIN_DTE,1,7) MONTH,               ');
        ADD('	  A.FST_PUTIN_DTE   A_FST_PUTIN_DTE,                  ');
        ADD('	  A.FST_TOUT_DTE    A_FST_TOUT_DTE,                   ');
        ADD('	  B.MTR_NM_KOR      B_MTR_NM_KOR,                     ');
        ADD('	  B.SZ              B_SZ,                             ');
        ADD('	  B.UNT             B_UNT,                            ');
        ADD('	  B.REQ_PERS_NO     B_REQ_PERS_NO,                    ');
        ADD('	  B.FRM_CLS         B_FRM_CLS,                        ');
        ADD('	  isnull(B.LST_PRC, 0)         B_LST_PRC,             ');
        ADD('	  C.VENDOR_NM       C_VENDOR_NM,                      ');
        ADD('	  C.MAKER_NM        C_MAKER_NM                        ');
        ADD('from                                                   ');
        ADD('	GEMDPSRT A, GEMTCDIT B,                               ');
        ADD('	(select E.ASSET_CLS,                                  ');
        ADD('	        E.MTR_CD,                                     ');
        ADD('	        E.MTR_SUBCD,                                  ');
        ADD('	        max(isnull(F.VENDOR_NM, '''')) VENDOR_NM,     ');
        ADD('		      max(isnull(G.MAKER_NM, '''')) MAKER_NM        ');
        ADD('	   from GEMDPICT D, GEMDPIDT E, GEVNDIFT F, GEMANCOT G    ');
        ADD('	  where E.PUTIN_CLS = D.PUTIN_CLS                     ');
        ADD('	    and E.DEPT_CD   = D.DEPT_CD                       ');
        ADD('    	and E.YR        = D.YR                            ');
        ADD('	    and E.SEQ       = D.SEQ                           ');
        ADD('	    and F.VENDOR_CD =* D.VENDOR_CD                    ');
        ADD('	    and G.MAKER_CD  =* E.MAKER_CD                     ');
        ADD('	    and D.PUTIN_DTE between '''+Copy(DateToStr(dtpFrom.Date),1,8)+'''||''01'' and '''+Copy(DateToStr(dtpTo.Date),1,8)+'''||''31''     ');
        ADD('	  group by E.ASSET_CLS,E.MTR_CD,E.MTR_SUBCD) C        ');
        ADD('where                                                  ');
        ADD('	    B.ASSET_CLS = A.ASSET_CLS                         ');
        ADD('	and B.MTR_CD    = A.MTR_CD                            ');
        ADD('	and B.MTR_SUBCD = A.MTR_SUBCD                         ');
        ADD('	and B.BUY_REQ_YN = ''Y''                              ');
        ADD('	and A.ASSET_CLS = C.ASSET_CLS                         ');
        ADD('	and A.MTR_CD    = C.MTR_CD                            ');
        ADD('	and A.MTR_SUBCD = C.MTR_SUBCD                         ');
        ADD('	and A.FST_PUTIN_DTE between '''+Copy(DateToStr(dtpFrom.Date),1,8)+'''||''01'' and '''+Copy(DateToStr(dtpTo.Date),1,8)+'''||''31''     ');
        ADD('	and B.MGT_DEPT  = '''+combx_MgtDept.Text+'''          ');
        ADD('	order by substring(A.FST_PUTIN_DTE,1,7), A.MTR_CD     ');
//        ParamByName('I_DTE_F').Value    := Copy(DateToStr(dtpFrom.Date),1,8)+'01';
//        ParamByName('I_DTE_T').Value    := Copy(DateToStr(dtpTo.Date),1,8)+'31';
//        ParamByName('I_MGT_DEPT').Value := combx_MgtDept.Text;//CDSet2.FieldByName('B_DEPT_CD').AsString;
      end;

      CDSet1.Open;
      HideWait;
      if (CDSet1.RecordCount > 0) then begin
         QRLabel4.Caption := '부    서 : ' + stx_MgtDeptNm.Caption ;//CDSet2.FieldByName('B_DEPT_NM').AsString;
         QRLabel3.Caption := '기    간 : ' + Copy(DateToStr(dtpFrom.Date),1,7) +
                             ' ~ ' + Copy(DateToStr(dtpTo.Date),1,7);
         if (TBitBtn(Sender).Name = 'btnPreview') then GE4623R0.QuickRep1.PreviewModal
                                                  else GE4623R0.QuickRep1.Print;
      end else
         MessageBox(Self.Handle, '해당 자료가 없습니다.', '확인', MB_ICONINFORMATION);

      CDSet1.Close;
   end; { with end }
   GE4623R0.Close;
end;

procedure TGE4623S0.combx_MgtDeptClick(Sender: TObject);
begin
   if combx_MgtDept.Text = '' then exit;

   with DM1 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

end;

procedure TGE4623S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then combx_MgtDeptClick(Sender);
end;

end.

