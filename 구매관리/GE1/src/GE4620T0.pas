{==========================================================================
   화일이름 : GE4620T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 장비별 재고현황 및 소모실적
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4620T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,  Provider;

type
  TGE4620S0 = class(TForm)
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    bbtPrint: TBitBtn;
    bbtPreview: TBitBtn;
    Panel7: TPanel;
    Label13: TLabel;
    St_Mgt_nm: TStaticText;
    rg1: TRadioGroup;
    Label3: TLabel;
    gbx1: TGroupBox;
    Label2: TLabel;
    Label6: TLabel;
    ed1: TEdit;
    ed2: TEdit;
    dtp_Dte: TDateTimePicker;
    Label1: TLabel;
    ed_MgtDept: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbtPreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure gbx1Click(Sender: TObject);
    procedure rg1Click(Sender: TObject);
    procedure ed_MgtDeptChange(Sender: TObject);
  private
    { Private declarations }
  public
   St_Dept_cd : String;
    { Public declarations }
  end;

var
  GE4620S0: TGE4620S0;

implementation

uses GE4620B0, DBT1, GeFunc, DBT3, DBT2;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4620S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4620S0 := nil;
end;

procedure TGE4620S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4620S0 := nil;
end;

procedure TGE4620S0.bbtPreviewClick(Sender: TObject);
begin
   if Trim(ed_MgtDept.Text) = '' then
   begin
     MessageDlg('관리부서를 입력하십시요.!!', mtWarning, [mbOK],0);
     exit;
   end;
   
   GE4620R0 := TGE4620R0.Create(Application);

   with GE4620R0 do
   begin
      CDSet_4620.Active := False;
      CDSet_4620.Filter := '';
      CDSet_4620.Filtered := False;

      with CDSet_4620.SQL do begin
      	Clear;
        ADD(' select 	A.ASSET_CLS     A_ASSET_CLS,                           ');
        ADD('	      	A.MTR_CD        A_MTR_CD,                              ');
        ADD('	      	A.MTR_SUBCD     A_MTR_SUBCD,                           ');
        ADD('	        A.MTR_NM_KOR    A_MTR_NM_KOR,                                ');
        ADD('	        A.SZ            A_SZ,                                        ');
        ADD('	        A.UNT           A_UNT,                                       ');
        ADD('	        A.ACCT_CD       A_ACCT_CD,                                   ');
        ADD('         A.POSI_CD       A_POSI_CD,                                   ');
        ADD('         A.EQUIP_MGTNO   A_EQUIP_MGTNO,                               ');
        ADD('         B.T_STCK        B_T_STCK,                             ');
        ADD('         B.T_STCK_MONY   B_T_STCK_MONY                         ');
        ADD('   from                                                  ');
        ADD('	GEMTCDIT A, GEMAVPRT B                           ');
        ADD('  where                                                  ');
        ADD('        A.ASSET_CLS    = B.ASSET_CLS                     ');
        ADD('    and A.MTR_CD       = B.MTR_CD                        ');
        ADD('    and A.MTR_SUBCD    = B.MTR_SUBCD                     ');
        ADD('    and A.BUY_REQ_YN   = ''Y''                             ');
        ADD('    and A.EQUIP_MGTNO is not null                        ');
        ADD('    and A.MGT_DEPT     = '''+ed_MgtDept.Text+'''                     ');
        ADD('    and B.OCC_DTE      = (Select Max(OCC_DTE)            ');
        ADD('                           from GEMAVPRT                 ');
        ADD('                           Where OCC_DTE <= '''+FormatDateTime('yyyy-mm-dd',dtp_Dte.Date)+'''   ');
        ADD('                           AND ASSET_CLS = A.ASSET_CLS   ');
        ADD('                           AND MTR_CD    = A.MTR_CD      ');
        ADD('                           AND MTR_SUBCD = A.MTR_SUBCD)  ');
//        ParamByName('I_MGT_DEPT').value := ed_MgtDept.Text;
//        ParamByName('I_OCC_DTE').value  := FormatDateTime('yyyy-mm-dd',dtp_Dte.Date);
      end;
      CDSet_4620.Active := True;
      case rg1.ItemIndex of
        0 : CDSet_4620.Filter := 'A_EQUIP_MGTNO >= '''+ ed1.Text + ''' and  A_EQUIP_MGTNO <= '''+ ed2.Text + ''''; // 장비별
        1 : CDSet_4620.Filter := ''; // 전체
      end;
      CDSet_4620.Filtered := True;
      if CDSet_4620.Recordcount < 1 then
      begin
        MessageDlg('출력할 자료가 없습니다.!!', mtInformation, [mbOK],0);
        exit;
      end;
      QRLb9.Caption  := St_Mgt_nm.Caption;     // 불출부서
      QRLb10.Caption := DateToStr(Date);  // 기간 from

      if (TBitBtn(Sender).Name = 'bbtPreview') then  //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
        QuickRep1.PreviewModal
      else
        QuickRep1.Print;
   end;
   GE4620R0.Free;
end;

procedure TGE4620S0.FormCreate(Sender: TObject);
begin
   St_Dept_cd         := s_DeptCD;
   dtp_Dte.Date  := Date;
   // 자산관리부서
   DM2.CDSet03.Active := False;
   DM2.CDSet03.Active := True;

end;

procedure TGE4620S0.gbx1Click(Sender: TObject);
begin
   case rg1.ItemIndex of
    0 : begin // 장비별
          gbx1.Visible := True;
        end;
    1 : begin // 전체
          gbx1.Visible := False;
        end;
   end;

end;

procedure TGE4620S0.rg1Click(Sender: TObject);
begin
  gbx1.Visible := (rg1.ItemIndex = 0);
end;

procedure TGE4620S0.ed_MgtDeptChange(Sender: TObject);
begin
   DM2.CDSet3.Active := False;
   with DM2.CDSet3.Parameters do
      begin
        ParamByName('DEPTCD').value := ed_MgtDept.Text;
      end; { with end }
   DM2.CDSet3.Active := True;

   // 발신부서 명을 가져온다.
   St_Mgt_nm.Caption := DM2.CDSet3.FieldByName('DEPT_NM').AsString;

end;

end.
