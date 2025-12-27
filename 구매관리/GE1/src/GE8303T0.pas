{==============================================================================
   화일이름 : GE8303T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 공통 코드관리 공급처 대장 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE8303T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   DBCtrls,
   StdCtrls,
   ExtCtrls,
   Buttons;

type
   TGE8303S0 = class(TForm)
      Panel1: TPanel;
      btnClose: TBitBtn;
      btnPrint: TBitBtn;
      btnPreview: TBitBtn;
      Label2: TLabel;
      Label3: TLabel;
      rdoSort: TRadioGroup;
      rdoType: TRadioGroup;
      Panel2: TPanel;
      Label13: TLabel;
      dblupDept: TDBLookupComboBox;
      Bbt_Excel: TBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure btnPreviewClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure rdoTypeClick(Sender: TObject);
      procedure dblupDeptClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8303S0: TGE8303S0;

implementation

uses
   GE8303B0,
   DBT1,
   GEFunc;

{$R *.DFM}

procedure TGE8303S0.FormActivate(Sender: TObject);
begin
   with DM1.CDSet_onlyMgtDept do
      if not (Active) then
         Open;
end;

procedure TGE8303S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE8303S0 := nil;
end;

procedure TGE8303S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE8303S0.btnPreviewClick(Sender: TObject);
begin
   GE8303R0 := TGE8303R0.Create(Application);
   with GE8303R0 do
      begin
         CDSet1.Close;
         if (rdoType.ItemIndex = 1) then
            begin
               CDSet1.SQL.Clear;
               CDSet1.SQL.Text := ' select                                       '
                  + '        A.VENDOR_CD             VENDOR_CD   , '
                  + '        A.VENDOR_NM             VENDOR_NM   , '
                  + '        A.BIZSNO                BIZSNO      , '
                  + '        A.PRESI                 PRESI       , '
                  + '        A.ZIPCODE               ZIPCODE     , '
                  + '        A.ADDR                  ADDR        , '
                  + '        A.PHONE1                PHONE1      , '
                  + '        A.PHONE2                PHONE2      , '
                  + '        A.FAX1                  FAX1        , '
                  + '        A.FAX2                  FAX2        , '
                  + '        A.BIZ_CLS               BIZ_CLS     , '
                  + '        A.BIZ_TYPE              BIZ_TYPE      '
                  + ' from                                         '
                  + '        GEVNDIFT A, GEMDVNDT B                '
                  + ' where                                        '
                  + '         A.VENDOR_CD        = B.VENDOR_CD     '
                  + '     and A.VENDOR_CD      like :VENDOR_CD     '
                  + '     and A.VENDOR_NM      like :VENDOR_NM     '
                  + '     and B.MANA_DEPT_CD   like :MANA_DEPT_CD  '
                  + '     and (A.VALID <> ''N'' OR A.VALID IS NULL)';

            end
         else
            begin
               CDSet1.SQL.Clear;
               CDSet1.SQL.Text := ' select                                       '
                  + '        A.VENDOR_CD             VENDOR_CD   , '
                  + '        A.VENDOR_NM             VENDOR_NM   , '
                  + '        A.BIZSNO                BIZSNO      , '
                  + '        A.PRESI                 PRESI       , '
                  + '        A.ZIPCODE               ZIPCODE     , '
                  + '        A.ADDR                  ADDR        , '
                  + '        A.PHONE1                PHONE1      , '
                  + '        A.PHONE2                PHONE2      , '
                  + '        A.FAX1                  FAX1        , '
                  + '        A.FAX2                  FAX2        , '
                  + '        A.BIZ_CLS               BIZ_CLS     , '
                  + '        A.BIZ_TYPE              BIZ_TYPE      '
                  + ' from                                         '
                  + '        GEVNDIFT A                            '
                  + ' where   A.VENDOR_CD      like :VENDOR_CD     '
                  + '     and A.VENDOR_NM      like :VENDOR_NM     '
                  + '     and (A.VALID <> ''N'' OR A.VALID IS NULL)';

               if (rdoSort.ItemIndex = 0) then
                  begin
                     CDSet1.SQL.Add(' order by A.VENDOR_CD');
                  end
               else
                  begin
                     CDSet1.SQL.Add(' order by A.VENDOR_NM');
                  end;

            end;

         CDSet1.Close;
         CDSet1.Parameters.ParamByName('VENDOR_CD').Value := '%';
         CDSet1.Parameters.ParamByName('VENDOR_NM').Value := '%';
         if (rdoType.ItemIndex = 1) then
            begin
               if dblupDept.Hint = '' then
                  dblupDept.Hint := '%';
               CDSet1.Parameters.ParamByName('MANA_DEPT_CD').Value := dblupDept.Hint;
            end;

         CDSet1.Open;
         if (CDSet1.RecordCount > 0) then
            begin
               if TBitBtn(Sender) = Bbt_Excel then
                  begin
                     QryToExcel(CDSet1, 1, '');
                  end
               else
                  if (TBitBtn(Sender).Name = 'btnPreview') then
                  qrPrint.PreviewModal
               else
                  qrPrint.Print;
            end
         else
            MessageBox(Self.Handle, '출력할 자료가 없습니다.', '확인', MB_ICONINFORMATION);
         CDSet1.Close;

      end;
end;

procedure TGE8303S0.rdoTypeClick(Sender: TObject);
begin
   Panel2.Visible := (rdoType.ItemIndex = 1);
end;

procedure TGE8303S0.dblupDeptClick(Sender: TObject);
begin
   with TDBLookupComboBox(Sender) do
      Hint := ListSource.DataSet.FieldByName(KeyField).AsString;
end;

procedure TGE8303S0.FormCreate(Sender: TObject);
begin
   with DM1.CDSet_onlyMgtDept do
      begin
         Close;
         Open;
      end;
end;

end.
