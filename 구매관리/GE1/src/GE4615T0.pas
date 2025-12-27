//--------------------------------------------------------------------------------//
//  Form Id     : GE4615S0
//  Description : 재고 결산관리 미단가 계약 물품 명세
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 6
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4615T0;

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
   TGE4615S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      Label11: TLabel;
      Label8: TLabel;
      DTP: TDateTimePicker;
      BitBtn2: TBitBtn;
      Bbt_Preview: TBitBtn;
      BitBtn9: TBitBtn;
      Label2: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      DS_NonPrc: TDataSource;
      Combx_MgtDept: TComboBox;
      stx_MgtDeptNm: TStaticText;
      combx_AcctCd: TComboBox;
      combx_AcctCd_T: TComboBox;
      Label10: TLabel;
      rg_MtrNm: TRadioGroup;
      Combx_MgtDeptnm: TComboBox;
      CDSet_NonPrc: TADOQuery;
      CDSet_NonPrcA_ASSET_CLS: TStringField;
      CDSet_NonPrcA_MTR_CD: TStringField;
      CDSet_NonPrcA_MTR_SUBCD: TStringField;
      CDSet_NonPrcA_MTR_NM_KOR: TStringField;
      CDSet_NonPrcA_MTR_NM_ENG2: TStringField;
      CDSet_NonPrcA_SZ: TStringField;
      CDSet_NonPrcA_UNT: TStringField;
      CDSet_NonPrcA_LST_PRC: TBCDField;
      CDSet_NonPrcA_LAST_CONT_EDTE: TStringField;
      CDSet_NonPrcA_VENDOR_CD: TStringField;
      CDSet_NonPrcA_MGT_DEPT: TStringField;
      CDSet_NonPrcA_MAKER_CD: TStringField;
      CDSet_NonPrcmaker1: TStringField;
      CDSet_NonPrcmaker2: TStringField;
      CDSet_NonPrcmaker3: TStringField;
      CDSet_NonPrcmaker4: TStringField;
      CDSet_NonPrcmaker5: TStringField;
      CDSet_NonPrcCaMtrCd: TStringField;
      CDSet_NonPrc1: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField6: TStringField;
      StringField7: TStringField;
      StringField8: TStringField;
      BCDField1: TBCDField;
      StringField9: TStringField;
      StringField10: TStringField;
      StringField11: TStringField;
      StringField12: TStringField;
      DS_NonPrc1: TDataSource;
      CDSet_NonPrc1B_VENDOR_NM: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure Combx_MgtDeptClick(Sender: TObject);
      procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure Combx_MgtDeptnmClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure combx_AcctCdChange(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4615S0: TGE4615S0;

implementation

uses GE4615B0,
   GE4615B1,
   DBT1,
   GeFunc,
   DBT0;

{$R *.DFM}

procedure TGE4615S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4615S0 := nil;
end;

procedure TGE4615S0.BitBtn1Click(Sender: TObject);
begin
   close;
end;

// 2006-04-18 검수범위 원무과 미단가물품명세서 추가 생성 (김준열)

procedure TGE4615S0.Bbt_PreviewClick(Sender: TObject);
begin
   if Combx_MgtDept.Text = '14AA' then
   begin
      with CDSet_NonPrc do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' select  A.ASSET_CLS           A_ASSET_CLS                                        '
            + '       , A.MTR_CD              A_MTR_CD                                           '
            + '       , A.MTR_SUBCD           A_MTR_SUBCD                                        '
            + '       , A.MTR_NM_KOR          A_MTR_NM_KOR                                       '
            + '       , A.MTR_NM_ENG2         A_MTR_NM_ENG2                                      '
            + '       , A.SZ                  A_SZ                                               '
            + '       , A.UNT                 A_UNT                                              '
            + '       , A.LST_PRC             A_LST_PRC                                          '
            + '       , A.LAST_CONT_EDTE      A_LAST_CONT_EDTE                                   '
            + '       , A.VENDOR_CD           A_VENDOR_CD                                        '
            + '       , A.MGT_DEPT            A_MGT_DEPT                                         '
            + '       , A.MAKER_CD            A_MAKER_CD                                         '
            + '       , Max((case when B.CHO_RANK =1 then B.MAKER_CD else '''' end)) maker1      '
            + '       , Max((case when B.CHO_RANK =2 then B.MAKER_CD else '''' end)) maker2      '
            + '       , Max((case when B.CHO_RANK =3 then B.MAKER_CD else '''' end)) maker3      '
            + '       , Max((case when B.CHO_RANK =4 then B.MAKER_CD else '''' end)) maker4      '
            + '       , Max((case when B.CHO_RANK =5 then B.MAKER_CD else '''' end)) maker5      '
            + '    from GEMTCDIT A, GEDRGCPT B                                                   '
            + '   Where A.ASSET_CLS    = B.ASSET_CLS                                             '
            + '    And  A.MTR_CD       = B.MTR_CD                                                '
            + '    And  A.MTR_SUBCD    = B.MTR_SUBCD                                             '
            + '    And  A.BUY_REQ_YN   = ''Y''                                                   '
            + '    And  A.PRC_CONT_YN  = ''N''                                                   '
            + '    And  A.MGT_DEPT     = :I_MGT_DEPT                                             '
            + '    And  A.LAST_CONT_EDTE <= :I_LAST_CONT_EDTE                                    '
            + '    And  A.ACCT_CD between  isnull(rtrim( :ACCT_CD_F ) , A.ACCT_CD)               '
            + '                       and  isnull(rtrim( :ACCT_CD_T ) , A.ACCT_CD)               '
            + ' Group by A.ASSET_CLS, A.MTR_CD,A.MTR_SUBCD,A.MTR_NM_KOR, A.SZ, A.UNT, A.LST_PRC, '
            + '          A.LAST_CONT_EDTE,A.VENDOR_CD, A.MGT_DEPT, A.MAKER_CD,A.MTR_NM_ENG2      ';

         case rg_MtrNm.ItemIndex of
            0: SQL.Add(' Order by A_MTR_NM_KOR');
            1: SQL.Add(' Order by A_MTR_NM_ENG2');
         end;

         parameters.ParamByName('I_MGT_DEPT').value := Combx_MgtDept.Text;
         parameters.ParamByName('I_LAST_CONT_EDTE').value := DateToStr(DTP.Date);
         parameters.ParamByName('ACCT_CD_F').value := combx_AcctCd.Text;
         parameters.ParamByName('ACCT_CD_T').value := combx_AcctCd_T.Text;
         Open;

         if RecordCount = 0 then
         begin
            Showmessage('조회자료가 없습니다.');
            Exit;
         end;
      end;
      GE4615R0 := TGE4615R0.Create(Application);
      if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
         GE4615R0.QuickRep1.PreviewModal
      else
         GE4615R0.QuickRep1.Print;

      GE4615R0.Close;
   end
   else
   begin
      with CDSet_NonPrc1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' select  A.ASSET_CLS           A_ASSET_CLS                                            '
            + '       , A.MTR_CD              A_MTR_CD                                                      '
            + '       , A.MTR_SUBCD           A_MTR_SUBCD                                                   '
            + '       , A.MTR_NM_KOR          A_MTR_NM_KOR                                                  '
            + '       , A.MTR_NM_ENG2         A_MTR_NM_ENG2                                                 '
            + '       , A.SZ                  A_SZ                                                          '
            + '       , A.UNT                 A_UNT                                                         '
            + '       , A.LST_PRC             A_LST_PRC                                                     '
            + '       , A.LAST_CONT_EDTE      A_LAST_CONT_EDTE                                              '
            + '       , A.VENDOR_CD           A_VENDOR_CD                                                   '
            + '       , A.MGT_DEPT            A_MGT_DEPT                                                    '
            + '       , A.MAKER_CD            A_MAKER_CD                                                    '
            + '       , B.VENDOR_NM           B_VENDOR_NM                                                   '
            + '    from GEMTCDIT A, GEVNDIFT B                                                              '
            + '   Where A.VENDOR_CD    = B.VENDOR_CD                                                        '
            + '    And  A.BUY_REQ_YN   = ''Y''                                                              '
            + '    And  A.PRC_CONT_YN  = ''N''                                                              '
            + '    And  A.MGT_DEPT     = :I_MGT_DEPT                                                        '
            + '    And  A.LAST_CONT_EDTE <= :I_LAST_CONT_EDTE                                               '
            + '    And  A.ACCT_CD between  isnull(rtrim( :ACCT_CD_F ) , A.ACCT_CD)                          '
            + '                       and  isnull(rtrim( :ACCT_CD_T ) , A.ACCT_CD)                          '
            + ' Group by A.ASSET_CLS, A.MTR_CD,A.MTR_SUBCD,A.MTR_NM_KOR, A.SZ, A.UNT, A.LST_PRC,            '
            + '          A.LAST_CONT_EDTE, A.VENDOR_CD, A.MGT_DEPT, A.MAKER_CD, A.MTR_NM_ENG2, B.VENDOR_NM  ';

         case rg_MtrNm.ItemIndex of
            0: SQL.Add(' Order by A_MTR_NM_KOR');
            1: SQL.Add(' Order by A_MTR_NM_ENG2');
         end;

         parameters.ParamByName('I_MGT_DEPT').value := Combx_MgtDept.Text;
         parameters.ParamByName('I_LAST_CONT_EDTE').value := DateToStr(DTP.Date);
         parameters.ParamByName('ACCT_CD_F').value := combx_AcctCd.Text;
         parameters.ParamByName('ACCT_CD_T').value := combx_AcctCd_T.Text;
         Open;

         if RecordCount = 0 then
         begin
            Showmessage('조회자료가 없습니다.');
            Exit;
         end;
      end;
      GE4615R1 := TGE4615R1.Create(Application);
      if TBitBtn(Sender).Name = 'Bbt_Preview' then // 미리보기 버튼 클릭...
         GE4615R1.QuickRep1.PreviewModal
      else
         GE4615R1.QuickRep1.Print;

      GE4615R1.Close;
   end;

end;

procedure TGE4615S0.Combx_MgtDeptClick(Sender: TObject);
begin

   stx_MgtDeptNm.Caption := GetDeptNm(Combx_MgtDept.Text);
   combx_AcctCd.Items.Clear;
   combx_AcctCd_T.Items.Clear;

   // 관리부서에 따른 계정과목을 조회한다.
   with DM1, CDSet_ACCT_CD do
   begin
      Active := False;
      parameters.ParamByName('I_MGT_DEPT_CD').value := Combx_MgtDept.Text;
      Parameters.ParamByName('I_ASSET_CLS').value := ''; //2005-02-14
      Active := True;
      if RecordCount <= 0 then
         exit;
      First;
      while not EOF do
      begin
         combx_AcctCd.Items.Add(FieldByName('ACCT_CD').AsString);
         combx_AcctCd_T.Items.Add(FieldByName('ACCT_CD').AsString);
         Next;
      end;
   end;

end;

procedure TGE4615S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Combx_MgtDeptClick(Sender);
end;

procedure TGE4615S0.FormCreate(Sender: TObject);
begin
   DTP.Date := Date;
   // 관리부서 코드  from  관리부서별 계정과목
 // with DM1.CDSet_OnlyMgtDept do
   with DM1.CDSet_OnlyMgtDept do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
         combx_MgtDeptnm.Items.Add(FieldbyName('DEPT_NM').AsString); // 관리부서코드
         Next;
      end;
   end;

   combx_MgtDept.Text := s_DeptCD;
   combx_MgtDeptClick(sender);
end;

procedure TGE4615S0.Combx_MgtDeptnmClick(Sender: TObject);
begin
   Combx_MgtDept.itemindex := Combx_MgtDeptnm.itemindex;
   stx_MgtDeptNm.caption := Combx_MgtDeptnm.Text;
   Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE4615S0.FormShow(Sender: TObject);
begin
   Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE4615S0.combx_AcctCdChange(Sender: TObject);
begin
   combx_AcctCd_T.Text := combx_AcctCd.Text;
end;

end.

