//--------------------------------------------------------------------------------//
//  Form Id     : GE3510S0
//  Description : 구매 출력관리 업체별 계약명세 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 3
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE3510T0;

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
   Spin,
   QRCTRLS,
   ADODB;

type
   TGE3510S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      BitBtn2: TBitBtn;
      Bbt_Preview: TBitBtn;
      Label11: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      Label1: TLabel;
      RadioGroup1: TRadioGroup;
      Panel_Vendor: TPanel;
      spb3: TSpeedButton;
      edVendor_cd: TEdit;
      spbVend1: TSpeedButton;
      edVendor_nm: TEdit;
      Label3: TLabel;
      CDS_Vend: TADOQuery;
      Bbt_Excel: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure RadioGroup1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtExitClick(Sender: TObject);
      procedure spb3Click(Sender: TObject);
      procedure spbVend1Click(Sender: TObject);
      procedure edVendor_cdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormActivate(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3510S0: TGE3510S0;

implementation

uses GE3510B0,
   DBT1,
   GE8207T0,
   DBT0,
   GEFunc;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3510S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDS_Vend.Active := False;

   Action := caFree;

end;

procedure TGE3510S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3510S0.Bbt_PreviewClick(Sender: TObject);
begin
   GE3510R0 := TGE3510R0.Create(Application);

   if (GE3510R0.CDSet_Vdr_All.RecordCount > 0) then
      begin
         if TBitBtn(Sender) = Bbt_Excel then
            begin
               QryToExcel(GE3510R0.CDSet_Vdr_All, 1, '');
            end
         else
            if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
            GE3510R0.QuickRep1.Preview
         else                                     // 출력 버튼 클릭...
            GE3510R0.QuickRep1.Print;
      end
   else
      MessageBox(Self.Handle, '해당 자료가 없습니다.', '확인', MB_ICONINFORMATION);

   GE3510R0.Free;
end;

procedure TGE3510S0.RadioGroup1Click(Sender: TObject);
begin
   case RadioGroup1.ItemIndex of
      0:
         begin                                    // 전체
            Panel_Vendor.Visible := False;
            edVendor_cd.Text := '';
         end;
      1:
         begin                                    // 업체 별
            Panel_Vendor.Visible := True;
         end;
   end;
end;

procedure TGE3510S0.FormCreate(Sender: TObject);
begin
   Panel_Vendor.Visible := False;
   DTP_F.Date := Date;
   DTP_T.Date := Date;
end;

procedure TGE3510S0.spb3Click(Sender: TObject);
begin
   Application.CreateForm(TGE8207S0, GE8207S0);
   //  GE8207S0.ShowModal;
   GE8207S0.hCallForm := Self.Handle;

   edVendor_cd.Text := GE8207S0.sVenCd;
   edVendor_nm.Text := GE8207S0.sVenNm;

   //GE8207S0.Free;
end;

procedure TGE3510S0.spbVend1Click(Sender: TObject);
begin
   // 거래처코드 조회
   with CDS_Vend do
      begin
         Active := False;
         SQL.clear;
         SQL.Text := ' select   VENDOR_CD,         '
            + '          VENDOR_NM,         '
            + '          REG_DEPT_CD,       '
            + '          REG_USR,           '
            + '          REGDTE,            '
            + '          VALID,             '
            + '          BIZSNO,            '
            + '          PRESI,             '
            + '          ADDR,              '
            + '          ZIPCODE,           '
            + '          PHONE1,            '
            + '          PHONE2,            '
            + '          FAX1,              '
            + '          FAX2,              '
            + '          BIZ_CLS,           '
            + '          BIZ_TYPE,          '
            + '          EMAIL,             '
            + '          VENDOR_CLS_CD,     '
            + '          CHK1_YN,           '
            + '          CHK2_YN,           '
            + '          ACCNO,             '
            + '          BNK_CD,            '
            + '          SVG_OWNR,          '
            + '          OLD_VENDOR_CD      '
            + '  from    GEVNDIFT           '
            + '  where   VENDOR_CD = :I_VENDOR_CD       ';

         Parameters.ParamByName('I_VENDOR_CD').Value := edVendor_cd.Text;

         Active := True;

         if RecordCount <> 0 then
            begin
               edVendor_nm.Text := FieldByName('VENDOR_NM').AsString;
            end
         else
            begin
               ShowMessage('입력 하신 거래처코드에 자료가 존재하지 않습니다!!');
               edVendor_cd.SetFocus;
            end;
      end;                                        // cds_vend end
end;

procedure TGE3510S0.edVendor_cdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbVend1Click(Sender);
end;

procedure TGE3510S0.FormActivate(Sender: TObject);
begin
   if (GE8207S0 = nil) or (Self.Handle <> GE8207S0.hCallForm) then
      Exit;
   edVendor_cd.Text := GE8207S0.sVenCd;
   edVendor_nm.Text := GE8207S0.sVenNm;
end;

procedure TGE3510S0.FormDestroy(Sender: TObject);
begin
   GE3510S0 := nil;
end;

end.
