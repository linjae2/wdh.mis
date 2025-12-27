{==============================================================================
   화일이름 : GE4635T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 출력관리 효능별 물품내역 현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4635T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   ShellAPI,   ADODB;

type
  TGE4635S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label13: TLabel;
    dtp_Dte: TDateTimePicker;
    rg_Effect: TRadioGroup;
    Label11: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    rg_Sort: TRadioGroup;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    BitBtn9: TBitBtn;
    Combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Label10: TLabel;
    rg_MtrNm: TRadioGroup;
    dtp_Dte1: TDateTimePicker;
    DBG_Effect: TDBGrid;
    DS_Effect: TDataSource;
    Bbt_Excel: TBitBtn;
    CDSet_Effect: TADOQuery;
    CDSet_EffectASSET_CLS: TStringField;
    CDSet_EffectMTR_CD: TStringField;
    CDSet_EffectMTR_SUBCD: TStringField;
    CDSet_EffectMTR_NM_KOR: TStringField;
    CDSet_EffectMTR_NM_ENG2: TStringField;
    CDSet_EffectSZ: TStringField;
    CDSet_EffectUNT: TStringField;
    CDSet_EffectACCT_CD: TStringField;
    CDSet_EffectPUBL_EFT: TStringField;
    CDSet_EffectCODNAME: TStringField;
    CDSet_EffectSNUH_EFT: TStringField;
    CDSet_EffectQTY: TFloatField;
    CDSet_EffectPRC: TFloatField;
    CDSet_EffectMONY: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Bbt_ExcelClick(Sender: TObject);
  private
      sAdd, sData : String;
      TempStringLst : Tstringlist;

      procedure AddTitle(DataSet : TADOQuery);
      procedure PutData(DataSet : TADOQuery);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4635S0: TGE4635S0;

implementation

uses GE4635B0, DBT1, GeFunc, GEWait, DBT0;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4635S0.AddTitle(DataSet : TADOQuery);
var
  i : Integer;
begin
  TempStringLst := TStringList.Create;
  with DataSet do
  begin
    sAdd := '';
    for i := 0 to (FieldCount -1) do
    begin
      sAdd := sAdd + (Fields[i].DisplayLabel) + #9 ;
    end;
    TempStringLst.Add(sAdd);
  end;
end;

procedure TGE4635S0.PutData(DataSet : TADOQuery);
var
  i, j : Integer;
begin
  with DataSet do
  begin
    First;
    for j := 0 to (RecordCount-1) do
    begin
      sData := '';
      for i := 0 to (FieldCount -1) do
      begin
        sData := sData + (Fields[i].AsString) + #9 ;
      end;
      TempStringLst.Add(SData);
      Next;
    end;
  end;

  try
    HideWait;
    TempStringLst.SaveToFile('보사부효능별 물품내역' + '.xls');
    MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK],0);
  except
    MessageDlg('저장중 에러가 발생했습니다.!!', mtError, [mbOK],0);
    Exit;
  end;
end;

procedure TGE4635S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet_Effect.Active := False;

   Action := caFree;
   GE4635S0 := nil;
end;

procedure TGE4635S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4635S0 := nil;
end;

procedure TGE4635S0.Bbt_PreviewClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4635R0 := TGE4635R0.Create(Application);
  with GE4635R0, CDSet_Effect do  begin
    Active := False;
    Filter := '';
    Filtered := False;
    with CDSet_Effect.SQL do
    begin
      ADD('SELECT                                                            ');
      ADD('           A.ASSET_CLS              ASSET_CLS                     ');	
      ADD('       ,   A.MTR_CD                 MTR_CD                        ');
      ADD('       ,   A.MTR_SUBCD              MTR_SUBCD                     ');
      ADD('       ,   A.MTR_NM_KOR             MTR_NM_KOR                    ');
      ADD('       ,   A.MTR_NM_ENG2            MTR_NM_ENG2                   ');
      ADD('       ,   A.SZ                     SZ                            ');
      ADD('       ,   A.UNT                    UNT                           ');
      ADD('       ,   A.ACCT_CD                ACCT_CD                       ');
      ADD('       ,   A.PUBL_EFT               PUBL_EFT                      ');
      ADD('       ,   B.CODNAME                CODNAME                       ');
      ADD('       ,   A.SNUH_EFT               SNUH_EFT                      ');
      ADD('       ,   isnull(C.QTY,0)          QTY                           ');
      ADD('       ,   A.LST_PRC                PRC                           ');
      ADD('       ,   isnull(C.QTY,0) * A.LST_PRC MONY                       ');
      ADD('FROM    GEMTCDIT  A                                               ');
      ADD('       ,CCCODEST  B                                               ');
      ADD('       ,(SELECT                                                   ');
      ADD('                 BB.ASSET_CLS             ASSET_CLS               ');
      ADD('                ,BB.MTR_CD                MTR_CD                  ');
      ADD('                ,BB.MTR_SUBCD             MTR_SUBCD               ');
      ADD('                ,sum(isnull(BB.QTY,0))       QTY                  ');
      ADD('                ,CC.PUBL_EFT              PUBL_EFT                ');	
      ADD('         FROM    GEMDPOCT  AA                                     ');
      ADD('                ,GEMDPODT  BB                                     ');
      ADD('                ,GEMTCDIT  CC                                     ');
      ADD('         WHERE   AA.DEPT_CD             = '''+combx_MgtDept.Text+'''              ');
      ADD('         AND     AA.TOUT_CLS            = BB.TOUT_CLS             ');
      ADD('         AND     AA.DEPT_CD             = BB.DEPT_CD              ');
      ADD('         AND     AA.YR                  = BB.YR                   ');
      ADD('         AND     AA.SEQ                 = BB.SEQ                  ');
      ADD('         AND     AA.TOUT_DTE      Between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+'''                ');
      ADD('                                      And '''+FormatDateTime('yyyy-mm-dd', dtp_Dte1.Date)+'''                ');
      ADD('         AND     BB.ASSET_CLS           = CC.ASSET_CLS            ');
      ADD('         AND     BB.MTR_CD              = CC.MTR_CD               ');
      ADD('         AND     BB.MTR_SUBCD           = CC.MTR_SUBCD            ');
      ADD('         AND     CC.PUBL_EFT       Is Not Null                    ');
      ADD('         GROUP   BY  BB.ASSET_CLS                                 ');
      ADD('                    ,BB.MTR_CD                                    ');
      ADD('                    ,BB.MTR_SUBCD                                 ');
      ADD('                    ,CC.PUBL_EFT                                  ');
      ADD('       ) C                                                        ');
      ADD('WHERE   B.CODEGUBN     = ''184''                                  ');
      ADD('AND     B.CCD          = A.PUBL_EFT                               ');
      ADD('AND     A.MGT_DEPT     = '''+combx_MgtDept.Text+'''               ');
      ADD('AND     A.ASSET_CLS    *= C.ASSET_CLS                             ');
      ADD('AND     A.MTR_CD       *= C.MTR_CD                                ');
      ADD('AND     A.MTR_SUBCD    *= C.MTR_SUBCD                             ');
      ADD('AND     A.MGT_CLS      <> ''Y''                                   ');
      ADD('UNION                                                             ');
      ADD('SELECT                                                            ');
      ADD('           A.ASSET_CLS              ASSET_CLS                     ');
      ADD('       ,   A.MTR_CD                 MTR_CD                        ');
      ADD('       ,   A.MTR_SUBCD              MTR_SUBCD                     ');
      ADD('       ,   A.MTR_NM_KOR             MTR_NM_KOR                    ');
      ADD('       ,   A.MTR_NM_ENG2            MTR_NM_ENG2                   ');
      ADD('       ,   A.SZ                     SZ                            ');
      ADD('       ,   A.UNT                    UNT                           ');
      ADD('       ,   A.ACCT_CD                ACCT_CD                       ');
      ADD('       ,   A.PUBL_EFT               PUBL_EFT                      ');
      ADD('       ,   B.CODNAME                CODNAME                       ');
      ADD('       ,   A.SNUH_EFT               SNUH_EFT                      ');
      ADD('       ,   isnull(C.QTY,0)          QTY                           ');
      ADD('       ,   A.LST_PRC                PRC                           ');
      ADD('       ,   isnull(C.QTY,0) * A.LST_PRC MONY                       ');	
      ADD('FROM    GEMTCDIT  A                                               ');
      ADD('       ,CCCODEST  B                                               ');
      ADD('       ,(SELECT                                                   ');
      ADD('                 BB.ASSET_CLS             ASSET_CLS               ');
      ADD('                ,BB.MTR_CD                MTR_CD                  ');
      ADD('                ,BB.MTR_SUBCD             MTR_SUBCD               ');
      ADD('                ,sum(isnull(BB.QTY,0))       QTY                  ');
      ADD('                ,CC.PUBL_EFT              PUBL_EFT                ');
      ADD('         FROM    GEMDPOCT  AA                                     ');
      ADD('                ,GEMDPODT  BB                                     ');
      ADD('                ,GEMTCDIT  CC                                     ');
      ADD('         WHERE   AA.DEPT_CD             = '''+combx_MgtDept.Text+'''              ');
      ADD('         AND     AA.TOUT_CLS            = BB.TOUT_CLS             ');
      ADD('         AND     AA.DEPT_CD             = BB.DEPT_CD              ');
      ADD('         AND     AA.YR                  = BB.YR                   ');
      ADD('         AND     AA.SEQ                 = BB.SEQ                  ');
      ADD('         AND     AA.TOUT_DTE      Between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+'''                ');
      ADD('                                      And '''+FormatDateTime('yyyy-mm-dd', dtp_Dte1.Date)+'''                ');
      ADD('         AND     BB.ASSET_CLS           = CC.ASSET_CLS            ');
      ADD('         AND     BB.MTR_CD              = CC.MTR_CD               ');
      ADD('         AND     BB.MTR_SUBCD           = CC.MTR_SUBCD            ');
      ADD('         AND     CC.PUBL_EFT       Is Not Null                    ');
      ADD('         GROUP   BY  BB.ASSET_CLS                                 ');
      ADD('                    ,BB.MTR_CD                                    ');
      ADD('                    ,BB.MTR_SUBCD                                 ');
      ADD('                    ,CC.PUBL_EFT                                  ');
      ADD('       ) C                                                        ');
      ADD('WHERE   B.CODEGUBN     = ''184''                                  ');
      ADD('AND     B.CCD          = A.PUBL_EFT                               ');
      ADD('AND     A.MGT_DEPT     = '''+combx_MgtDept.Text+'''               ');
      ADD('AND     A.ASSET_CLS    *= C.ASSET_CLS                             ');
      ADD('AND     A.MTR_CD       *= C.MTR_CD                                ');
      ADD('AND     A.MTR_SUBCD    *= C.MTR_SUBCD                             ');
      ADD('AND     A.MGT_CLS      = ''Y''                                    ');
      ADD('AND     C.QTY          > 0                                        ');
      case rg_Sort.ItemIndex of
        0 : ADD(' ORDER   BY MTR_CD    ');
        1 : ADD(' ORDER   BY MTR_NM_KOR		');
        2 : ADD(' ORDER   BY ACCT_CD, MTR_NM_ENG2		');
        3 : ADD(' ORDER   BY PUBL_EFT, MTR_CD		');
      end;

//      ParamByName('I_DEPT_CD').value := combx_MgtDept.Text;
//      ParamByName('I_DTE_F').value   := FormatDateTime('yyyy-mm-dd', dtp_Dte.Date);
//      ParamByName('I_DTE_T').value   := FormatDateTime('yyyy-mm-dd', dtp_Dte1.Date);
    end;
    Active := True;

    case rg_Effect.ItemIndex of
      0 : Filter := 'PUBL_EFT <> ''''';
      1 : Filter := 'SNUH_EFT <> ''''';
      2 : Filter := '';
    end;
    Filtered := True;



    case rg_MtrNm.ItemIndex of
      0 : QRDBText2.DataField := 'MTR_NM_KOR';
      1 : QRDBText2.DataField := 'MTR_NM_ENG2';
    end;
  end; { with end }

  HideWait;
  // 미리보기 버튼 클릭...
  if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4635R0.QuickRep1.PreviewModal
                                          else GE4635R0.QuickRep1.Print;

  GE4635R0.Close;
end;

procedure TGE4635S0.FormCreate(Sender: TObject);
begin
Bbt_Excel.Visible := false;
   dtp_Dte.Date  := Date;
   dtp_Dte1.Date := Date;

    // 관리부서 코드  from  관리부서별 계정과목
   with DM1.CDSet_OnlyMgtDept do begin
      if not(Active) then Open;

      First;
      while not EOF do begin
        Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
        Next;
      end;
   end;
//   Combx_MgtDept.Text := 'SVPHA';

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);
end;

procedure TGE4635S0.Combx_MgtDeptClick(Sender: TObject);
begin
  stx_MgtDeptNm.Caption := GetDeptNm(Combx_MgtDept.Text);
end;

procedure TGE4635S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Combx_MgtDeptClick(Sender);

end;

procedure TGE4635S0.Bbt_ExcelClick(Sender: TObject);
begin
    ShowWait(1);
    Application.ProcessMessages;
    TempStringLst := TStringList.Create;

    CDSet_Effect.Active := False;
    with CDSet_Effect.SQL do
    begin
      ADD(' SELECT                                                            ');
      ADD('           A.ASSET_CLS              ASSET_CLS                     ');
      ADD('       ,   A.MTR_CD                 MTR_CD                        ');
      ADD('       ,   A.MTR_SUBCD              MTR_SUBCD                     ');
      ADD('       ,   A.MTR_NM_KOR             MTR_NM_KOR                    ');
      ADD('       ,   A.MTR_NM_ENG2            MTR_NM_ENG2                   ');
      ADD('       ,   A.SZ                     SZ                            ');
      ADD('       ,   A.UNT                    UNT                           ');
      ADD('       ,   A.ACCT_CD                ACCT_CD                       ');
      ADD('       ,   A.PUBL_EFT               PUBL_EFT                      ');
      ADD('       ,   B.CODNAME                CODNAME                       ');
      ADD('       ,   A.SNUH_EFT               SNUH_EFT                      ');
      ADD('       ,   isnull(C.QTY,0)          QTY                           ');
      ADD('       ,   A.LST_PRC                PRC                           ');
      ADD('       ,   isnull(C.QTY,0) * A.LST_PRC MONY                       ');
      ADD(' FROM    GEMTCDIT  A                                               ');
      ADD('       ,CCCODEST  B                                               ');
      ADD('       ,(SELECT                                                   ');
      ADD('                 BB.ASSET_CLS             ASSET_CLS               ');
      ADD('                ,BB.MTR_CD                MTR_CD                  ');
      ADD('                ,BB.MTR_SUBCD             MTR_SUBCD               ');
      ADD('                ,sum(isnull(BB.QTY,0))       QTY                  ');
      ADD('                ,CC.PUBL_EFT              PUBL_EFT                ');
      ADD('         FROM    GEMDPOCT  AA                                     ');
      ADD('                ,GEMDPODT  BB                                     ');
      ADD('                ,GEMTCDIT  CC                                     ');
      ADD('         WHERE   AA.DEPT_CD             = '''+combx_MgtDept.Text+'''              ');
      ADD('         AND     AA.TOUT_CLS            = BB.TOUT_CLS             ');
      ADD('         AND     AA.DEPT_CD             = BB.DEPT_CD              ');
      ADD('         AND     AA.YR                  = BB.YR                   ');
      ADD('         AND     AA.SEQ                 = BB.SEQ                  ');
      ADD('         AND     AA.TOUT_DTE      Between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+'''                ');
      ADD('                                      And '''+FormatDateTime('yyyy-mm-dd', dtp_Dte1.Date)+'''                ');
      ADD('         AND     BB.ASSET_CLS           = CC.ASSET_CLS            ');
      ADD('         AND     BB.MTR_CD              = CC.MTR_CD               ');
      ADD('         AND     BB.MTR_SUBCD           = CC.MTR_SUBCD            ');
      ADD('         AND     CC.PUBL_EFT       Is Not Null                    ');
      ADD('         GROUP   BY  BB.ASSET_CLS                                 ');
      ADD('                    ,BB.MTR_CD                                    ');
      ADD('                    ,BB.MTR_SUBCD                                 ');
      ADD('                    ,CC.PUBL_EFT                                  ');
      ADD('       ) C                                                        ');
      ADD(' WHERE   B.CODEGUBN     = ''184''                                  ');
      ADD(' AND     B.CCD          = A.PUBL_EFT                               ');
      ADD(' AND     A.MGT_DEPT     = '''+combx_MgtDept.Text+'''               ');
      ADD(' AND     A.ASSET_CLS    *= C.ASSET_CLS                             ');
      ADD(' AND     A.MTR_CD       *= C.MTR_CD                                ');
      ADD(' AND     A.MTR_SUBCD    *= C.MTR_SUBCD                             ');
      ADD(' AND     A.MGT_CLS      <> ''Y''                                   ');
      ADD(' UNION                                                             ');
      ADD(' SELECT                                                            ');
      ADD('           A.ASSET_CLS              ASSET_CLS                     ');
      ADD('       ,   A.MTR_CD                 MTR_CD                        ');
      ADD('       ,   A.MTR_SUBCD              MTR_SUBCD                     ');
      ADD('       ,   A.MTR_NM_KOR             MTR_NM_KOR                    ');
      ADD('       ,   A.MTR_NM_ENG2            MTR_NM_ENG2                   ');
      ADD('       ,   A.SZ                     SZ                            ');
      ADD('       ,   A.UNT                    UNT                           ');
      ADD('       ,   A.ACCT_CD                ACCT_CD                       ');
      ADD('       ,   A.PUBL_EFT               PUBL_EFT                      ');
      ADD('       ,   B.CODNAME                CODNAME                       ');
      ADD('       ,   A.SNUH_EFT               SNUH_EFT                      ');
      ADD('       ,   isnull(C.QTY,0)          QTY                           ');
      ADD('       ,   A.LST_PRC                PRC                           ');
      ADD('       ,   isnull(C.QTY,0) * A.LST_PRC MONY                       ');	
      ADD(' FROM    GEMTCDIT  A                                               ');
      ADD('       ,CCCODEST  B                                               ');
      ADD('       ,(SELECT                                                   ');
      ADD('                 BB.ASSET_CLS             ASSET_CLS               ');
      ADD('                ,BB.MTR_CD                MTR_CD                  ');
      ADD('                ,BB.MTR_SUBCD             MTR_SUBCD               ');
      ADD('                ,sum(isnull(BB.QTY,0))       QTY                  ');
      ADD('                ,CC.PUBL_EFT              PUBL_EFT                ');
      ADD('         FROM    GEMDPOCT  AA                                     ');
      ADD('                ,GEMDPODT  BB                                     ');
      ADD('                ,GEMTCDIT  CC                                     ');
      ADD('         WHERE   AA.DEPT_CD             = '''+combx_MgtDept.Text+'''              ');
      ADD('         AND     AA.TOUT_CLS            = BB.TOUT_CLS             ');
      ADD('         AND     AA.DEPT_CD             = BB.DEPT_CD              ');
      ADD('         AND     AA.YR                  = BB.YR                   ');
      ADD('         AND     AA.SEQ                 = BB.SEQ                  ');
      ADD('         AND     AA.TOUT_DTE      Between '''+FormatDateTime('yyyy-mm-dd', dtp_Dte.Date)+'''                ');
      ADD('                                      And '''+FormatDateTime('yyyy-mm-dd', dtp_Dte1.Date)+'''                ');
      ADD('         AND     BB.ASSET_CLS           = CC.ASSET_CLS            ');
      ADD('         AND     BB.MTR_CD              = CC.MTR_CD               ');
      ADD('         AND     BB.MTR_SUBCD           = CC.MTR_SUBCD            ');
      ADD('         AND     CC.PUBL_EFT       Is Not Null                    ');
      ADD('         GROUP   BY  BB.ASSET_CLS                                 ');
      ADD('                    ,BB.MTR_CD                                    ');
      ADD('                    ,BB.MTR_SUBCD                                 ');
      ADD('                    ,CC.PUBL_EFT                                  ');
      ADD('       ) C                                                        ');
      ADD(' WHERE   B.CODEGUBN     = ''184''                                  ');
      ADD(' AND     B.CCD          = A.PUBL_EFT                               ');
      ADD(' AND     A.MGT_DEPT     = '''+combx_MgtDept.Text+'''               ');
      ADD(' AND     A.ASSET_CLS    *= C.ASSET_CLS                             ');
      ADD(' AND     A.MTR_CD       *= C.MTR_CD                                ');
      ADD(' AND     A.MTR_SUBCD    *= C.MTR_SUBCD                             ');
      ADD(' AND     A.MGT_CLS      = ''Y''                                    ');
      ADD(' AND     C.QTY          > 0                                        ');
      case rg_Sort.ItemIndex of
        0 : ADD(' ORDER   BY MTR_CD    ');
        1 : ADD(' ORDER   BY MTR_NM_KOR		');
        2 : ADD(' ORDER   BY ACCT_CD, MTR_NM_ENG2		');
        3 : ADD(' ORDER   BY PUBL_EFT, MTR_CD		');
      end;
    end;

    CDSet_Effect.Active := True;
    HideWait;

    AddTitle(CDSet_Effect);
    PutData(CDSet_Effect);
    if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'),PChar('보사부효능별 물품내역' + '.xls'), '','',SW_SHOW );
end;

end.
