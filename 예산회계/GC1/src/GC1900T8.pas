unit GC1900T8;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid,
  ComCtrls, Buttons, ExtCtrls, AdvObj;

type
  TGC1900S8 = class(TForm)
    PageControl1: TPageControl;
    ts_data1: TTabSheet;
    AdvColumnGrid1: TAdvColumnGrid;
    Panel2: TPanel;
    Panel3: TPanel;
    bbt_print1: TBitBtn;
    bbt_print2: TBitBtn;
    bbt_Excel: TBitBtn;
    CDSet1: TADOQuery;
    Panel1: TPanel;
    Label1: TLabel;
    Label7: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dtp_from_dte: TDateTimePicker;
    dtp_to_dte: TDateTimePicker;
    bbt_select: TBitBtn;
    bbtnDateSelector: TBitBtn;
    bbt_exit: TBitBtn;
    cb_acctcd1: TComboBox;
    cb_vendorcd1: TComboBox;
    edt_acctcd1: TEdit;
    edt_Vendorcd1: TEdit;
    TabSheet1: TTabSheet;
    edt_acctcd2: TEdit;
    cb_acctcd2: TComboBox;
    edt_Vendorcd2: TEdit;
    cb_vendorcd2: TComboBox;
    Label12: TLabel;
    Label13: TLabel;
    Panel4: TPanel;
    Panel5: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dtp_from_dte1: TDateTimePicker;
    dtp_to_dte1: TDateTimePicker;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    cb_acctcd3: TComboBox;
    cb_vendorcd3: TComboBox;
    edt_acctcd3: TEdit;
    edt_Vendorcd3: TEdit;
    edt_acctcd4: TEdit;
    cb_acctcd4: TComboBox;
    edt_Vendorcd4: TEdit;
    cb_vendorcd4: TComboBox;
    AdvColumnGrid2: TAdvColumnGrid;
    Label14: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Label15: TLabel;
    ed_sup_acct_nm: TEdit;
    Label16: TLabel;
    ed_acct_nm: TEdit;
    bbt_back: TSpeedButton;
    bbt_next: TSpeedButton;
    edt_Vendor: TEdit;
    Label17: TLabel;
    bbt_back_v: TSpeedButton;
    bbt_next_v: TSpeedButton;
    Label2: TLabel;
    Bevel3: TBevel;
    Bevel4: TBevel;
    Label18: TLabel;
    ed_sup_acct_nm1: TEdit;
    Label19: TLabel;
    ed_acct_nm1: TEdit;
    bbt_back1: TSpeedButton;
    bbt_next1: TSpeedButton;
    CDCursor_ACCTCD_1: TADOQuery;
    CDCursor_VENDORCD: TADOQuery;
    Memo1: TMemo;
    CDCursor_ACCTCD_2: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure bbt_exitClick(Sender: TObject);
    procedure bbt_selectClick(Sender: TObject);
    procedure cb_acctcd1Change(Sender: TObject);
    procedure edt_acctcd1Change(Sender: TObject);
    procedure bbtnDateSelectorClick(Sender: TObject);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure BitBtn1Click(Sender: TObject);
    procedure AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
      ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure bbt_back1Click(Sender: TObject);
    procedure bbt_next1Click(Sender: TObject);
    procedure CDCursor_ACCTCD_1AfterScroll(DataSet: TDataSet);
    procedure CDCursor_VENDORCDAfterScroll(DataSet: TDataSet);
    procedure bbt_backClick(Sender: TObject);
    procedure bbt_next_vClick(Sender: TObject);
    procedure AdvColumnGrid2GetCellColor(Sender: TObject; ARow,
      ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AdvColumnGrid2DblClick(Sender: TObject);
    procedure bbt_back_vClick(Sender: TObject);
    procedure bbt_nextClick(Sender: TObject);
    procedure CDCursor_ACCTCD_2AfterScroll(DataSet: TDataSet);
    procedure AdvColumnGrid2CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure AdvColumnGrid1DblClick(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
  private
    { Private declarations }
    procedure InotControl;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitCombo_ACD;
    procedure InitComob_VCD;

    procedure SetQry_ACD(aQry: TADOQuery);
    procedure SetQry_VCD(aQry: TADOQuery);

    procedure Disp_ACD(aQry: TAdoQuery; aCombo: TComboBox);
    procedure Disp_VCD(aQry: TAdoQuery; aCombo: TComboBox);

    procedure SetQry(aQry: TAdoQuery; Acctcd, fvendor, tvendor: String);
    procedure DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure SetQry_D(aQry: TAdoQuery; Acctcd, Vendorcd: String);
    procedure DispGrid_D(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure SetCombo(aCombo: TComboBox; aValue: String);
    function  GetCombo(aCombo: TComboBox): String;

    procedure InitMoveBtn_Acct(acct1, acct2: String; aQry: TAdoQuery);
    procedure InitMoveBtn_Vendor(Vendor1, Vendor2: String; aQry: TAdoQuery);

    procedure Data_Next(aQry: TAdoQuery);
    procedure Data_Prior(aQry: TAdoQuery);

  public
    { Public declarations }
  end;

var
  GC1900S8: TGC1900S8;

implementation

uses GCCMNDMT,
     GCCommon,
//     GC1900B8,

     mUtils,
     Math,
     myDialogs,
     MaskUtils, GC1100T;


{$R *.dfm}

procedure TGC1900S8.InotControl;
begin
// TabSheet1
   InitGrid(AdvColumnGrid1);
   dtp_from_dte.Date  := StrToDate(Copy(GetSysDate, 1, 10));
   dtp_to_dte.Date    := StrToDate(Copy(GetSysDate, 1, 10));
   edt_acctcd1.Text   := '';
   edt_acctcd2.Text   := '';
   edt_vendorcd1.Text := '';
   edt_vendorcd2.Text := '';


// TabSheet2
   InitGrid(AdvColumnGrid2);
   dtp_from_dte1.Date  := StrToDate(Copy(GetSysDate, 1, 10));
   dtp_to_dte1.Date    := StrToDate(Copy(GetSysDate, 1, 10));
   edt_acctcd3.Text    := '';
   edt_acctcd4.Text    := '';
   edt_vendorcd3.Text  := '';
   edt_vendorcd4.Text  := '';

   InitCombo_ACD;
   InitComob_VCD;
end;

procedure TGC1900S8.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGC1900S8.InitCombo_ACD;
begin
   SetQry_ACD(CdSet1);

   Disp_ACD(CDSet1, cb_acctcd1);
   Disp_ACD(CDSet1, cb_acctcd2);
   Disp_ACD(CDSet1, cb_acctcd3);
   Disp_ACD(CDSet1, cb_acctcd4);
end;

procedure TGC1900S8.InitComob_VCD;
begin
   SetQry_VCD(CdSet1);

   Disp_VCD(CDSet1, cb_vendorcd1);
   Disp_VCD(CDSet1, cb_vendorcd2);
   Disp_VCD(CDSet1, cb_vendorcd3);
   Disp_VCD(CDSet1, cb_vendorcd4);
end;

procedure TGC1900S8.SetQry_ACD(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT ACCT_CD, ACCT_NM                       ');
      Sql.Add('  FROM GCCACCTT                               ');
      Sql.Add(' WHERE ISNULL(RTRIM(VALID), ''Y'') <> ''N''   ');
      Sql.Add('  AND  TB_YN = ''Y''                          ');
      Sql.Add('  AND  IN_ACCT_YN = ''Y''                     ');
      Sql.Add(' ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN ');

      Open;
   end;
end;

procedure TGC1900S8.SetQry_VCD(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT VENDOR_CD,  ');
      Sql.Add('        VENDOR_NM   ');
      Sql.Add('   FROM GEVNDIFT    ');
      Sql.Add('  ORDER BY VENDOR_CD ');

      Open;
   end;
end;

procedure TGC1900S8.Disp_ACD(aQry: TAdoQuery; aCombo: TComboBox);
var
  sCodeNm: string;
  i: Integer;
begin
   aCombo.Clear;

   sCodeNm := StrPAD('전체계정', 50, ' ', 'R') + '00';

   aCombo.Items.Add(sCodeNm);

   with aQry do
   begin

      if RecordCount < 1 then
         exit;

      First;

      for i:=0 to RecordCount-1 do
      begin
         sCodeNm := StrPAD(FieldByName('ACCT_NM').Value, 50, ' ', 'R')
                    + FieldByName('ACCT_CD').Value;
         aCombo.Items.Add(sCodeNm);

         Next;
      end;

      aCombo.ItemIndex := 0;

   end;
end;

procedure TGC1900S8.Disp_VCD(aQry: TAdoQuery; aCombo: TComboBox);
var
  sCodeNm: string;
  i: Integer;
begin
   aCombo.Clear;

   sCodeNm := StrPAD('전체거래처', 50, ' ', 'R') + '00';

   aCombo.Items.Add(sCodeNm);

   with aQry do
   begin
      if RecordCount < 1 then
         exit;

      First;

      for i:=0 to RecordCount-1 do
      begin
         sCodeNm := StrPAD(FieldByName('VENDOR_NM').Value, 50, ' ', 'R')
                    + FieldByName('VENDOR_CD').Value;
         aCombo.Items.Add(sCodeNm);

         Next;
      end;

      aCombo.ItemIndex := 0;

   end;
end;

function RtnStr(Str: String): String;
begin
   Result := '';
   if Trim(Str) = '00' then
      Result := ''
   else
      Result := Trim(Str);
end;

procedure TGC1900S8.SetQry(aQry: TAdoQuery; Acctcd, fvendor, tvendor: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
{
      Sql.Add(' SELECT BBB.SUP_ACCT_CD,                                                                    ');
      Sql.Add('        BBB.SUP_ACCT_NM,                                                                    ');
      Sql.Add('        BBB.P_VENDOR_CD,                                                                    ');
      Sql.Add('        BBB.VENDOR_NM,                                                                      ');
      Sql.Add('        AAA.REMAINDER,                                                                      ');
      Sql.Add('        BBB.ACCT_CD,                                                                        ');
      Sql.Add('        BBB.ACCT_NM,                                                                        ');
      Sql.Add('        ISNULL(BBB.C_MONY,0)   C_MONY,                                                      ');
      Sql.Add('        ISNULL(BBB.D_MONY,0)   D_MONY,                                                      ');
      Sql.Add('        AAA.REMAINDER + BBB.REMAINDER  RREMAINDER                                           ');
      Sql.Add(' FROM                                                                                       ');
      Sql.Add(' (                                                                                          ');
      Sql.Add('  SELECT  D.P_VENDOR_CD                         P_VENDOR_CD,                                ');
      Sql.Add('          D.VENDOR_NM                           VENDOR_NM  ,                                ');
      Sql.Add('          B.ACCT_CD                             ACCT_CD    ,                                ');
      Sql.Add('          B.ACCT_NM                             ACCT_NM    ,                                ');
      Sql.Add('          isnull(sum((CASE when B.CD_YN =''D''                                              ');
      Sql.Add('                           then isnull(D.MD_SUM,0) - isnull(D.MC_SUM,0)                     ');
      Sql.Add('                           else isnull(D.MC_SUM,0) - isnull(D.MD_SUM,0)                     ');
      Sql.Add('                           end)) ,0) REMAINDER                                              ');
      Sql.Add('      FROM GCCACCTT B, GCCACCTT C,                                                          ');
      Sql.Add('           (SELECT D1.P_VENDOR_CD,                                                          ');
      Sql.Add('                   D2.VENDOR_NM,                                                            ');
      Sql.Add('                   D1.ACCT_CD,                                                              ');
      Sql.Add('                   SUM(D1.D_MONY) MD_SUM ,                                                  ');
      Sql.Add('                   SUM(D1.C_MONY) MC_SUM                                                    ');
      Sql.Add('              FROM GCPSLPFT D1, GEVNDIFTP D2                                                ');
      Sql.Add('             WHERE D1.FIS_DTE < :FIS_DTE                                                    ');
      Sql.Add('               AND D1.SLP_ACT_CD > ''6''                                                    ');
      Sql.Add('               AND D1.P_VENDOR_CD *= D2.VENDOR_CD                                           ');
      Sql.Add('               AND D1.P_VENDOR_CD BETWEEN isnull(rtrim(:P_VENDOR_CD1), D1.P_VENDOR_CD)      ');
      Sql.Add('                                      AND isnull(rtrim(:P_VENDOR_CD2), D1.P_VENDOR_CD)      ');
      Sql.Add('               AND D1.ACCT_CD     BETWEEN isnull(rtrim(:ACCT_CD1), D1.ACCT_CD)              ');
      Sql.Add('                                      AND isnull(rtrim(:ACCT_CD2), D1.ACCT_CD)              ');
      Sql.Add('           GROUP BY D1.P_VENDOR_CD, D2.VENDOR_NM, D1.ACCT_CD                                ');
      Sql.Add('           )   D                                                                            ');
      Sql.Add('   WHERE D.ACCT_CD    =* B.ACCT_CD                                                          ');
      Sql.Add('     AND B.IN_ACCT_YN = ''Y''                                                               ');
      Sql.Add('     AND C.ACCT_CD = B.SUP_ACCT_CD                                                          ');
      Sql.Add('  GROUP BY D.P_VENDOR_CD, D.VENDOR_NM, B.ACCT_CD, B.ACCT_NM, B.CD_YN                         ');
      Sql.Add(' ) AAA,                                                                                     ');
      Sql.Add(' (                                                                                          ');
      Sql.Add('   SELECT  C.ACCT_CD      SUP_ACCT_CD,                                                      ');
      Sql.Add('           C.ACCT_NM      SUP_ACCT_NM,                                                      ');
      Sql.Add('           A.P_VENDOR_CD  P_VENDOR_CD,                                                      ');
      Sql.Add('           E.VENDOR_NM    VENDOR_NM,                                                        ');
      Sql.Add('           B.ACCT_CD      ACCT_CD,                                                          ');
      Sql.Add('           B.ACCT_NM      ACCT_NM,                                                          ');
      Sql.Add('           SUM(isnull(A.D_MONY,0))                                     D_MONY,              ');
      Sql.Add('           SUM(isnull(A.C_MONY,0))                                     C_MONY,              ');
      Sql.Add('           SUM(isnull(( case when B.CD_YN =''D''                                            ');
      Sql.Add('                          then isnull(D_MONY,0) - isnull(C_MONY,0)                          ');
      Sql.Add('                          else isnull(C_MONY,0) - isnull(D_MONY,0)                          ');
      Sql.Add('                                   end), 0)) REMAINDER                                      ');
      Sql.Add('    FROM  GCPSLPFT A ,                                                                      ');
      Sql.Add('          GCCACCTT B,                                                                       ');
      Sql.Add('          GCCACCTT C,                                                                       ');
      Sql.Add('         (SELECT VENDOR_CD, VENDOR_NM                                                       ');
      Sql.Add('           FROM GEVNDIFTP)  E                                                               ');
      Sql.Add('   WHERE  A.FIS_DTE     BETWEEN :FIS_DTE1                                                   ');
      Sql.Add('                            AND :FIS_DTE2                                                   ');
      Sql.Add('     AND  A.ACCT_CD     BETWEEN isnull(rtrim(:ACCT_CD3)  , A.ACCT_CD)                       ');
      Sql.Add('                            AND isnull(rtrim(:ACCT_CD4)  , A.ACCT_CD)                       ');
      Sql.Add('     AND  A.P_VENDOR_CD BETWEEN isnull(rtrim(:P_VENDOR_CD3)  , A.P_VENDOR_CD)               ');
      Sql.Add('                            AND isnull(rtrim(:P_VENDOR_CD4)  , A.P_VENDOR_CD)               ');
      Sql.Add('     AND  A.SLP_ACT_CD > ''6''                                                              ');
      Sql.Add('     AND  B.ACCT_CD      =  A.ACCT_CD                                                       ');
      Sql.Add('     AND  C.ACCT_CD      =  B.SUP_ACCT_CD                                                   ');
      Sql.Add('     AND  E.VENDOR_CD    =* A.P_VENDOR_CD                                                   ');
      Sql.Add('     GROUP BY C.ACCT_CD, C.ACCT_NM, A.P_VENDOR_CD, E.VENDOR_NM, B.ACCT_CD, B.ACCT_NM        ');
      Sql.Add(' ) BBB                                                                                      ');
      Sql.Add(' WHERE AAA.P_VENDOR_CD   =* BBB.P_VENDOR_CD                                                 ');
      Sql.Add('   AND AAA.ACCT_CD       =* BBB.ACCT_CD                                                     ');
      Sql.Add(' ORDER BY BBB.P_VENDOR_CD, BBB.ACCT_CD                                                      ');
}

      Sql.Add(' SELECT BBB.SUP_ACCT_CD,                                                                    ');
      Sql.Add('        BBB.SUP_ACCT_NM,                                                                    ');
      Sql.Add('        BBB.P_VENDOR_CD,                                                                    ');
      Sql.Add('        BBB.VENDOR_NM,                                                                      ');
      Sql.Add('        AAA.REMAINDER,                                                                      ');
      Sql.Add('        BBB.ACCT_CD,                                                                        ');
      Sql.Add('        BBB.ACCT_NM,                                                                        ');
      Sql.Add('        ISNULL(BBB.C_MONY,0)   C_MONY,                                                      ');
      Sql.Add('        ISNULL(BBB.D_MONY,0)   D_MONY,                                                      ');
      Sql.Add('        AAA.REMAINDER + BBB.REMAINDER  RREMAINDER                                           ');
      Sql.Add(' FROM                                                                                       ');
      Sql.Add(' (                                                                                          ');
      Sql.Add('  SELECT  D.P_VENDOR_CD                         P_VENDOR_CD,                                ');
      Sql.Add('          D.VENDOR_NM                           VENDOR_NM  ,                                ');
      Sql.Add('          B.ACCT_CD                             ACCT_CD    ,                                ');
      Sql.Add('          B.ACCT_NM                             ACCT_NM    ,                                ');
      Sql.Add('          isnull(sum((CASE when B.CD_YN =''D''                                              ');
      Sql.Add('                           then isnull(D.MD_SUM,0) - isnull(D.MC_SUM,0)                     ');
      Sql.Add('                           else isnull(D.MC_SUM,0) - isnull(D.MD_SUM,0)                     ');
      Sql.Add('                           end)) ,0) REMAINDER                                              ');
      Sql.Add('      FROM GCCACCTT B, GCCACCTT C,                                                          ');
      Sql.Add('           (SELECT D2.VENDOR_CD AS P_VENDOR_CD,                                             ');
      Sql.Add('                   D2.VENDOR_NM,                                                            ');
      Sql.Add('                   D1.ACCT_CD,                                                              ');
      Sql.Add('                   SUM(D1.D_MONY) MD_SUM ,                                                  ');
      Sql.Add('                   SUM(D1.C_MONY) MC_SUM                                                    ');
      Sql.Add('              FROM GCSLIPFT D1, GEVNDIFT D2                                                 ');
      Sql.Add('             WHERE D1.FIS_DTE < :FIS_DTE                                                    ');
      Sql.Add('               AND D1.SLP_ACT_CD > ''6''                                                    ');
      Sql.Add('               AND D1.VENDOR = D2.BIZSNO                                                    ');
      Sql.Add('               AND D2.VENDOR_CD BETWEEN isnull(rtrim(:P_VENDOR_CD1), '''')                  ');
      Sql.Add('                                    AND isnull(rtrim(:P_VENDOR_CD2), '''')                  ');
      Sql.Add('               AND D1.ACCT_CD   BETWEEN isnull(rtrim(:ACCT_CD1), D1.ACCT_CD)                ');
      Sql.Add('                                    AND isnull(rtrim(:ACCT_CD2), D1.ACCT_CD)                ');
      Sql.Add('           GROUP BY D2.VENDOR_CD, D2.VENDOR_NM, D1.ACCT_CD                                  ');
      Sql.Add('           )   D                                                                            ');
      Sql.Add('   WHERE D.ACCT_CD    =* B.ACCT_CD                                                          ');
      Sql.Add('     AND B.IN_ACCT_YN = ''Y''                                                               ');
      Sql.Add('     AND C.ACCT_CD = B.SUP_ACCT_CD                                                          ');
      Sql.Add('  GROUP BY D.P_VENDOR_CD, D.VENDOR_NM, B.ACCT_CD, B.ACCT_NM, B.CD_YN                        ');
      Sql.Add(' ) AAA,                                                                                     ');
      Sql.Add(' (                                                                                          ');
      Sql.Add('   SELECT  C.ACCT_CD      SUP_ACCT_CD,                                                      ');
      Sql.Add('           C.ACCT_NM      SUP_ACCT_NM,                                                      ');
      Sql.Add('           E.VENDOR_CD    P_VENDOR_CD,                                                      ');
      Sql.Add('           E.VENDOR_NM    VENDOR_NM,                                                        ');
      Sql.Add('           B.ACCT_CD      ACCT_CD,                                                          ');
      Sql.Add('           B.ACCT_NM      ACCT_NM,                                                          ');
      Sql.Add('           SUM(isnull(A.D_MONY,0))                                     D_MONY,              ');
      Sql.Add('           SUM(isnull(A.C_MONY,0))                                     C_MONY,              ');
      Sql.Add('           SUM(isnull(( case when B.CD_YN =''D''                                            ');
      Sql.Add('                          then isnull(D_MONY,0) - isnull(C_MONY,0)                          ');
      Sql.Add('                          else isnull(C_MONY,0) - isnull(D_MONY,0)                          ');
      Sql.Add('                                   end), 0)) REMAINDER                                      ');
      Sql.Add('    FROM  GCSLIPFT A,                                                                       ');
      Sql.Add('          GCCACCTT B,                                                                       ');
      Sql.Add('          GCCACCTT C,                                                                       ');
      Sql.Add('         (SELECT VENDOR_CD, VENDOR_NM, BIZSNO                                               ');
      Sql.Add('           FROM GEVNDIFT)  E                                                                ');
      Sql.Add('   WHERE  A.FIS_DTE     BETWEEN :FIS_DTE1                                                   ');
      Sql.Add('                            AND :FIS_DTE2                                                   ');
      Sql.Add('     AND  A.ACCT_CD     BETWEEN isnull(rtrim(:ACCT_CD3)  , A.ACCT_CD)                       ');
      Sql.Add('                            AND isnull(rtrim(:ACCT_CD4)  , A.ACCT_CD)                       ');
      Sql.Add('     AND  E.VENDOR_CD   BETWEEN isnull(rtrim(:P_VENDOR_CD3), '''')                          ');
      Sql.Add('                            AND isnull(rtrim(:P_VENDOR_CD4), '''')                          ');
      Sql.Add('     AND  A.SLP_ACT_CD > ''6''                                                              ');
      Sql.Add('     AND  B.ACCT_CD      =  A.ACCT_CD                                                       ');
      Sql.Add('     AND  C.ACCT_CD      =  B.SUP_ACCT_CD                                                   ');
      Sql.Add('     AND  E.BIZSNO       =  A.VENDOR                                                        ');
      Sql.Add('     GROUP BY C.ACCT_CD, C.ACCT_NM, E.VENDOR_CD, E.VENDOR_NM, B.ACCT_CD, B.ACCT_NM          ');
      Sql.Add(' ) BBB                                                                                      ');
      Sql.Add(' WHERE AAA.P_VENDOR_CD   =* BBB.P_VENDOR_CD                                                 ');
      Sql.Add('   AND AAA.ACCT_CD       =* BBB.ACCT_CD                                                     ');
      Sql.Add(' ORDER BY BBB.P_VENDOR_CD, BBB.ACCT_CD                                                      ');


      Parameters.ParamByName('FIS_DTE').Value       := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
      Parameters.ParamByName('FIS_DTE1').Value      := FormatDateTime('YYYYMMDD', dtp_from_dte.Date);
      Parameters.ParamByName('FIS_DTE2').Value      := FormatDateTime('YYYYMMDD', dtp_to_dte.Date);
      Parameters.ParamByName('P_VENDOR_CD1').Value  := fvendor;
      Parameters.ParamByName('P_VENDOR_CD2').Value  := tvendor;
      Parameters.ParamByName('P_VENDOR_CD3').Value  := fvendor;
      Parameters.ParamByName('P_VENDOR_CD4').Value  := tvendor;
      Parameters.ParamByName('ACCT_CD1').Value      := Acctcd;
      Parameters.ParamByName('ACCT_CD2').Value      := Acctcd;
      Parameters.ParamByName('ACCT_CD3').Value      := Acctcd;
      Parameters.ParamByName('ACCT_CD4').Value      := Acctcd;

      Memo1.Lines.add(aQry.SQL.Text);
      Open;
   end;
end;

procedure TGC1900S8.DispGrid(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   with aQry do
   begin
      if RecordCount < 1 then
      begin
//         MessageDlgTimer('조회자료가 없습니다.');
         exit;
      end;

      First;

      aGrid.RowCount := RecordCount + 2;

      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[0,i+1] := Trim(FieldByName('P_VENDOR_CD').AsString);    // 코드
         aGrid.Cells[1,i+1] := Trim(FieldByName('VENDOR_NM').AsString);      // 거래처명
         aGrid.Cells[2,i+1] := Trim(FieldByName('ACCT_CD').AsString);        // 계정코드
         aGrid.Cells[3,i+1] := Trim(FieldByName('ACCT_NM').AsString);        // 계정명
         aGrid.Cells[4,i+1] := Trim(FieldByName('REMAINDER').AsString);      // 전월이월
         aGrid.Cells[5,i+1] := IntToStr(FieldByName('C_MONY').AsInteger);    // 증가
         aGrid.Cells[6,i+1] := IntToStr(FieldByName('D_MONY').AsInteger);     // 감소
         aGrid.Cells[7,i+1] := IntToStr(FieldByName('RREMAINDER').AsInteger); // 잔액

         Next;
      end;

      aGrid.MergeCells(0, aGrid.RowCount-1, 2, 1);
      aGrid.Cells[0, aGrid.RowCount-1] := '계';
      aGrid.Cells[4, aGrid.RowCount-1] := FloatToStr(aGrid.ColumnSum(4, 1, aGrid.RowCount-1));
      aGrid.Cells[5, aGrid.RowCount-1] := FloatToStr(aGrid.ColumnSum(5, 1, aGrid.RowCount-1));
      aGrid.Cells[6, aGrid.RowCount-1] := FloatToStr(aGrid.ColumnSum(6, 1, aGrid.RowCount-1));
      aGrid.Cells[7, aGrid.RowCount-1] := FloatToStr(aGrid.ColumnSum(7, 1, aGrid.RowCount-1));

   end;
end;

procedure TGC1900S8.SetQry_D(aQry: TAdoQuery; Acctcd, Vendorcd: String);
begin
{
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT D1.P_VENDOR_CD,                                                    ');
      Sql.Add('         D2.VENDOR_NM,                                                      ');
      Sql.Add('         CONVERT(VARCHAR,''00'')                FIS_DTE    ,                ');
      Sql.Add('         CONVERT(VARCHAR,''''  )                BS_PL      ,                ');
      Sql.Add('         D1.ACCT_CD,                                                        ');
      Sql.Add('         D3.ACCT_NM,                                                        ');
      Sql.Add('         D3.CD_YN                               CD_YN      ,                ');
      Sql.Add('         ''전월(일)이월''                       TITLE      ,                ');
      Sql.Add('         SUM(D1.D_MONY) D_MONY ,                                            ');
      Sql.Add('         SUM(D1.C_MONY) C_MONY ,                                            ');
      Sql.Add('         isnull(sum((CASE when D3.CD_YN =''D''                              ');
      Sql.Add('                          then isnull(D1.D_MONY,0) - isnull(D1.C_MONY,0)    ');
      Sql.Add('                          else isnull(D1.C_MONY,0) - isnull(D1.D_MONY,0)    ');
      Sql.Add('                          end)) ,0) REMAINDER,                              ');
      Sql.Add('         CONVERT(VARCHAR,'''')                    MGTNO,                    ');
      Sql.Add('         CONVERT(VARCHAR,''''  )                  SLPNO                     ');
      Sql.Add('    FROM GCPSLPFT  D1,                                                      ');
      Sql.Add('         GEVNDIFTP D2,                                                      ');
      Sql.Add('         GCCACCTT  D3                                                       ');
      Sql.Add('   WHERE D1.FIS_DTE < :FIS_DTE1                                             ');
      Sql.Add('     AND D1.SLP_ACT_CD > ''6''                                              ');
      Sql.Add('     AND D1.P_VENDOR_CD *= D2.VENDOR_CD                                     ');
      Sql.Add('     AND D1.ACCT_CD     = isnull(rtrim(:ACCT_CD), D1.ACCT_CD)               ');
      Sql.Add('     AND D1.P_VENDOR_CD = isnull(rtrim(:P_VENDOR_CD), D1.P_VENDOR_CD)       ');
      Sql.Add('     AND D1.ACCT_CD     = D3.ACCT_CD                                        ');
      Sql.Add(' GROUP BY D1.P_VENDOR_CD, D2.VENDOR_NM, D1.ACCT_CD, D3.ACCT_NM, D3.CD_YN    ');
      Sql.Add(' UNION ALL                                                                  ');
      Sql.Add(' SELECT  A.P_VENDOR_CD  P_VENDOR_CD,                                        ');
      Sql.Add('         E.VENDOR_NM    VENDOR_NM,                                          ');
      Sql.Add('         A.FIS_DTE      FIS_DTE,                                            ');
      Sql.Add('         ( case when B.PL_YN =''Y''                                         ');
      Sql.Add('                then ''PL''                                                 ');
      Sql.Add('                else (case when B.BS_YN = ''Y'' then ''BS'' else '''' end)  ');
      Sql.Add('           end )        BS_PL,                                              ');
      Sql.Add('         B.ACCT_CD      ACCT_CD,                                            ');
      Sql.Add('         B.ACCT_NM      ACCT_NM,                                            ');
      Sql.Add('         B.CD_YN        CD_YN,                                              ');
      Sql.Add('         A.TITLE,                                                           ');
      Sql.Add('         isnull(A.D_MONY,0)                                     D_MONY,     ');
      Sql.Add('         isnull(A.C_MONY,0)                                     C_MONY,     ');
      Sql.Add('         isnull(( case when B.CD_YN =''D''                                  ');
      Sql.Add('                        then isnull(A.D_MONY,0) - isnull(A.C_MONY,0)        ');
      Sql.Add('                        else isnull(A.C_MONY,0) - isnull(A.D_MONY,0)        ');
      Sql.Add('                                 end), 0)                       REMAINDER,  ');
      Sql.Add('         A.MGTNO                                                MGTNO,      ');
      Sql.Add('         (A.SLP_CD||''-''||D.BIL_NO)                            SLP_NO      ');
      Sql.Add('  FROM  GCPSLPFT A,                                                         ');
      Sql.Add('        GCCACCTT B,                                                         ');
      Sql.Add('        GCCACCTT C,                                                         ');
      Sql.Add('        GCSLIPFT D,                                                         ');
      Sql.Add('       (SELECT VENDOR_CD, VENDOR_NM                                         ');
      Sql.Add('         FROM GEVNDIFTP)  E                                                 ');
      Sql.Add(' WHERE  A.FIS_DTE     BETWEEN :FIS_DTE2                                     ');
      Sql.Add('                          AND :FIS_DTE3                                     ');
      Sql.Add('   AND  A.ACCT_CD     =  isnull(rtrim(:ACCT_CD1),     A.ACCT_CD)            ');
      Sql.Add('   AND  A.P_VENDOR_CD =  isnull(rtrim(:P_VENDOR_CD1), A.P_VENDOR_CD)        ');
      Sql.Add('   AND  A.SLP_ACT_CD > ''6''                                                ');
      Sql.Add('   AND  B.ACCT_CD      =  A.ACCT_CD                                         ');
      Sql.Add('   AND  C.ACCT_CD      =  B.SUP_ACCT_CD                                     ');
      Sql.Add('   AND  E.VENDOR_CD    =* A.P_VENDOR_CD                                     ');
      Sql.Add('   AND  A.FIS_DTE      = D.FIS_DTE                                          ');
      Sql.Add('   AND  A.SEQNO        = D.SEQNO                                            ');
      Sql.Add('   AND  A.SLP_CD       = D.SLP_CD                                           ');
      Sql.Add('   AND  A.ROWNO        = D.ROWNO                                            ');

      Sql.Add(' ORDER BY FIS_DTE, SLPNO                                                    ');
}

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT D2.VENDOR_CD AS P_VENDOR_CD,                                       ');
      Sql.Add('         D2.VENDOR_NM,                                                      ');
      Sql.Add('         CONVERT(VARCHAR,''00'')                FIS_DTE    ,                ');
      Sql.Add('         CONVERT(VARCHAR,''''  )                BS_PL      ,                ');
      Sql.Add('         D1.ACCT_CD,                                                        ');
      Sql.Add('         D3.ACCT_NM,                                                        ');
      Sql.Add('         D3.CD_YN                               CD_YN      ,                ');
      Sql.Add('         ''전월(일)이월''                       TITLE      ,                ');
      Sql.Add('         SUM(D1.D_MONY) D_MONY ,                                            ');
      Sql.Add('         SUM(D1.C_MONY) C_MONY ,                                            ');
      Sql.Add('         isnull(sum((CASE when D3.CD_YN =''D''                              ');
      Sql.Add('                          then isnull(D1.D_MONY,0) - isnull(D1.C_MONY,0)    ');
      Sql.Add('                          else isnull(D1.C_MONY,0) - isnull(D1.D_MONY,0)    ');
      Sql.Add('                          end)) ,0) REMAINDER,                              ');
      Sql.Add('         CONVERT(VARCHAR,'''')                    MGTNO,                    ');
      Sql.Add('         CONVERT(VARCHAR,''''  )                  SLPNO                     ');
      Sql.Add('    FROM GCSLIPFT  D1,                                                      ');
      Sql.Add('         GEVNDIFT  D2,                                                      ');
      Sql.Add('         GCCACCTT  D3                                                       ');
      Sql.Add('   WHERE D1.FIS_DTE < :FIS_DTE1                                             ');
      Sql.Add('     AND D1.SLP_ACT_CD > ''6''                                              ');
      Sql.Add('     AND D1.VENDOR     *= D2.BIZSNO                                         ');
      Sql.Add('     AND D1.ACCT_CD     = isnull(rtrim(:ACCT_CD), D1.ACCT_CD)               ');
      Sql.Add('     AND D1.VENDOR      IN (SELECT BIZSNO FROM GEVNDIFT WHERE VENDOR_CD = rtrim(:P_VENDOR_CD)) ');
//      Sql.Add('     AND D1.P_VENDOR_CD = isnull(rtrim(:P_VENDOR_CD), D1.P_VENDOR_CD)       ');
      Sql.Add('     AND D1.ACCT_CD     = D3.ACCT_CD                                        ');
//      Sql.Add('     AND D1.ACCT_CD     = ''21110''                                         ');
      Sql.Add(' GROUP BY D2.VENDOR_CD, D2.VENDOR_NM, D1.ACCT_CD, D3.ACCT_NM, D3.CD_YN      ');
      Sql.Add(' UNION ALL                                                                  ');
      Sql.Add(' SELECT  E.VENDOR_CD    P_VENDOR_CD,                                        ');
      Sql.Add('         E.VENDOR_NM    VENDOR_NM,                                          ');
      Sql.Add('         A.FIS_DTE      FIS_DTE,                                            ');
      Sql.Add('         ( case when B.PL_YN =''Y''                                         ');
      Sql.Add('                then ''PL''                                                 ');
      Sql.Add('                else (case when B.BS_YN = ''Y'' then ''BS'' else '''' end)  ');
      Sql.Add('           end )        BS_PL,                                              ');
      Sql.Add('         B.ACCT_CD      ACCT_CD,                                            ');
      Sql.Add('         B.ACCT_NM      ACCT_NM,                                            ');
      Sql.Add('         B.CD_YN        CD_YN,                                              ');
      Sql.Add('         A.TITLE,                                                           ');
      Sql.Add('         isnull(A.D_MONY,0)                                     D_MONY,     ');
      Sql.Add('         isnull(A.C_MONY,0)                                     C_MONY,     ');
      Sql.Add('         isnull(( case when B.CD_YN =''D''                                  ');
      Sql.Add('                        then isnull(A.D_MONY,0) - isnull(A.C_MONY,0)        ');
      Sql.Add('                        else isnull(A.C_MONY,0) - isnull(A.D_MONY,0)        ');
      Sql.Add('                                 end), 0)                       REMAINDER,  ');
      Sql.Add('         A.MGTNO                                                MGTNO,      ');
//      Sql.Add('         (A.SLP_CD||''-''||D.BIL_NO)                            SLP_NO      ');
      Sql.Add('         (A.SLP_CD||''-''||A.BIL_NO)                            SLP_NO      ');
      Sql.Add('  FROM  GCSLIPFT A,                                                         ');
      Sql.Add('        GCCACCTT B,                                                         ');
      Sql.Add('        GCCACCTT C,                                                         ');
//      Sql.Add('        GCSLIPFT D,                                                         ');
      Sql.Add('       (SELECT VENDOR_CD, VENDOR_NM, BIZSNO                                 ');
      Sql.Add('         FROM GEVNDIFT)  E                                                  ');
      Sql.Add(' WHERE  A.FIS_DTE     BETWEEN :FIS_DTE2                                     ');
      Sql.Add('                          AND :FIS_DTE3                                     ');
      Sql.Add('   AND  A.ACCT_CD     =  isnull(rtrim(:ACCT_CD1),     A.ACCT_CD)            ');
//      Sql.Add('   AND  A.P_VENDOR_CD =  isnull(rtrim(:P_VENDOR_CD1), A.P_VENDOR_CD)        ');
      Sql.Add('   AND  A.VENDOR      IN (SELECT BIZSNO FROM GEVNDIFT WHERE VENDOR_CD = rtrim(:P_VENDOR_CD1))      ');
      Sql.Add('   AND  A.SLP_ACT_CD > ''6''                                                ');
      Sql.Add('   AND  B.ACCT_CD      =  A.ACCT_CD                                         ');
      Sql.Add('   AND  C.ACCT_CD      =  B.SUP_ACCT_CD                                     ');
      Sql.Add('   AND  E.BIZSNO       =* A.VENDOR                                          ');
//      Sql.Add('   AND  A.FIS_DTE      = D.FIS_DTE                                          ');
//      Sql.Add('   AND  A.SEQNO        = D.SEQNO                                            ');
//      Sql.Add('   AND  A.SLP_CD       = D.SLP_CD                                           ');
//      Sql.Add('   AND  A.ROWNO        = D.ROWNO                                            ');
//      Sql.Add('   AND  B.ACCT_CD     = ''21110''                                           ');
      Sql.Add(' ORDER BY FIS_DTE, SLPNO                                                    ');

      Parameters.ParamByName('FIS_DTE1').Value     := FormatDateTime('YYYYMMDD', dtp_from_dte1.Date);
      Parameters.ParamByName('FIS_DTE2').Value     := FormatDateTime('YYYYMMDD', dtp_from_dte1.Date);
      Parameters.ParamByName('FIS_DTE3').Value     := FormatDateTime('YYYYMMDD', dtp_to_dte1.Date);
      Parameters.ParamByName('P_VENDOR_CD').Value  := Vendorcd;
      Parameters.ParamByName('P_VENDOR_CD1').Value := Vendorcd;
      Parameters.ParamByName('ACCT_CD').Value      := Acctcd;
      Parameters.ParamByName('ACCT_CD1').Value     := Acctcd;

      Memo1.Lines.add(aQry.SQL.Text);
      Open;
   end;

end;

procedure TGC1900S8.DispGrid_D(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i, aRow: Integer;

  sOldMM : String;
  fMDSum, fMCSum,
  fDSum, fCSum, fAmt: Double;
begin
   with aQry do
   begin
      if RecordCount < 1 then
      begin
//         MessageDlgTimer('조회자료가 없습니다.');
         exit;
      end;

      sOldMM := '';
      fMDSum := 0;
      fMCSum := 0;
      fDSum  := 0;
      fCSum  := 0;
      fAmt   := 0;
      aRow   := 1;

      First;

      aGrid.RowCount := RecordCount + 1;

      for i:=0 to RecordCount-1 do
      begin
         if (Copy(FieldByName('FIS_DTE').AsString, 1, 6) <> '00') then
         begin
            if (Copy(FieldByName('FIS_DTE').AsString, 1, 6) <> sOldMM) then
            begin
               (* 소계출력 *)
                if sOldMM <> '' then
                begin
                   aGrid.RowCount := aGrid.RowCount + 2;

                   aGrid.Cells[1,aRow] := FormatMaskText('####-##;0;', sOldMM) + '  월계';
                   aGrid.Cells[3,aRow] := FormatFloat('#,##0', fMDSum);
                   aGrid.Cells[4,aRow] := FormatFloat('#,##0', fMCSum);
                   aGrid.Cells[7,aRow] := 'TM';
                   Inc(aRow);

                   aGrid.Cells[1,aRow] := FormatMaskText('####-##;0;', sOldMM) + '  누계';
                   aGrid.Cells[3,aRow] := FormatFloat('#,##0', fDSum);
                   aGrid.Cells[4,aRow] := FormatFloat('#,##0', fCSum);
                   aGrid.Cells[5,aRow] := FormatFloat('#,##0', fAmt);
                   aGrid.Cells[7,aRow] := 'TTM';
                   Inc(aRow);

                   fMDSum := 0;
                   fMCSum := 0;

                   if Copy(FieldByName('FIS_DTE').AsString, 1, 4) <> Copy(sOldMM, 1, 4) then
                   begin
                      fDSum := 0;
                      fCsum := 0;

                      if (FieldByName('BS_PL').AsString = 'BS') and (FieldByName('CD_YN').AsString = 'C') then
                         fCsum := fAmt
                      else
                         if (FieldByName('BS_PL').AsString = 'BS') and (FieldByName('CD_YN').AsString = 'D') then
                         fDsum := fAmt
                      else
                         if (FieldByName('BS_PL').AsString = 'PL') then
                         fAmt := 0;
                   end;
                end;
                sOldMM := Copy(FieldByName('FIS_DTE').AsString, 1, 6);
            end;
         end;

         if FieldByName('FIS_DTE').AsString <> '00' then
         begin
            aGrid.Cells[0, aRow] := FormatMaskText('####-##-##;0;', FieldByName('FIS_DTE').AsString);
            fMDSum := fMDSum + FieldByName('D_MONY').AsFloat;
            fMCSum := fMCSum + FieldByName('C_MONY').AsFloat;
         end;

         (* Data Display *)
         aGrid.Cells[1, aRow] := FieldByName('TITLE').AsString;
         aGrid.Cells[2, aRow] := FieldByName('SLPNO').AsString;
         aGrid.Cells[3, aRow] := FormatFloat('#,##0', FieldByName('D_MONY').AsFloat);
         aGrid.Cells[4, aRow] := FormatFloat('#,##0', FieldByName('C_MONY').AsFloat);

         fAmt := fAmt + FieldByName('REMAINDER').AsFloat;
         aGrid.Cells[5, aRow] := FormatFloat('#,##0', fAmt);

         aGrid.Cells[6, aRow] := FieldByName('MGTNO').AsString;
         aGrid.Cells[7, aRow] := '';

         fDSum := fDsum + FieldByName('D_MONY').AsFloat;
         fCSum := fCSum + FieldByName('C_MONY').AsFloat;
         Next;

         Inc(aRow);
      end;

      (* 마지막 소계 출력 *)
      if sOldMM <> '' then
      begin
         aGrid.RowCount := aGrid.RowCount + 2;
         aGrid.Cells[1,aRow] := FormatMaskText('####-##;0;', sOldMM) + '  월계';
         aGrid.Cells[3,aRow] := FormatFloat('#,##0', fMDSum);
         aGrid.Cells[4,aRow] := FormatFloat('#,##0', fMCSum);
         aGrid.Cells[7,aRow] := 'TM';
         Inc(aRow);

         aGrid.Cells[1,aRow] := FormatMaskText('####-##;0;', sOldMM) + '  누계';
         aGrid.Cells[3,aRow] := FormatFloat('#,##0', fDSum);
         aGrid.Cells[4,aRow] := FormatFloat('#,##0', fCSum);
         aGrid.Cells[5,aRow] := FormatFloat('#,##0', fAmt);
         aGrid.Cells[7,aRow] := 'TTM';
      end;

   end;
end;

procedure TGC1900S8.SetCombo(aCombo: TComboBox; aValue: String);
var
  i: Integer;
begin
   aCombo.ItemIndex := -1;
   //계정과목 표시
   for i := 0 to aCombo.Items.Count - 1 do
   begin
      if Trim(Copy(aCombo.Items.Strings[i], 51, 10))  = Trim(aValue) then
      begin
         aCombo.ItemIndex := i;
         break;
      end;
   end;
end;

function TGC1900S8.GetCombo(aCombo: TComboBox): String;
begin
   Result := Trim(Copy(aCombo.Items.Strings[aCombo.ItemIndex],51,10));
end;

procedure TGC1900S8.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1900S8.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC1900S8.FormShow(Sender: TObject);
begin
   InotControl;
end;

procedure TGC1900S8.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1900S8.InitMoveBtn_Acct(acct1, acct2: String; aQry: TAdoQuery);
var
  bbt_acct_bk,
  bbt_acct_nt: TSpeedButton;
begin
   if PageControl1.ActivePageIndex = 0 then
   begin
      bbt_acct_bk := bbt_back1;
      bbt_acct_nt := bbt_next1;
   end
   else begin
      bbt_acct_bk := bbt_back;
      bbt_acct_nt := bbt_next;
   end;

   if aQry.Active then
      aQry.Close;

   bbt_acct_bk.Enabled := False;
   bbt_acct_nt.Enabled := False;
   aQry.DisableControls;

   aQry.Close;
   aQry.SQL.Clear;

   aQry.SQL.Add('SELECT a.ACCT_CD,                           ');
   aQry.SQL.Add('       a.ACCT_NM,                           ');
   aQry.SQL.Add('       b.ACCT_CD SUP_ACCT_CD,               ');
   aQry.SQL.Add('       b.ACCT_NM SUP_ACCT_NM                ');
   aQry.SQL.Add(' FROM GCCACCTT a, GCCACCTT b                ');
   aQry.SQL.Add('WHERE ISNULL(RTRIM(a.VALID), ''Y'') <> ''N''');
   aQry.SQL.Add('  AND ISNULL(RTRIM(b.VALID), ''Y'') <> ''N''');
   aQry.SQL.Add('  AND a.IN_ACCT_YN =  ''Y''                 ');
   aQry.SQL.Add('  AND b.ACCT_CD = a.SUP_ACCT_CD             ');

   if Trim(acct1) <> '' then
      aQry.SQL.Add(' AND a.ACCT_CD  >= ''' + acct1 + ''' ');

   if Trim(acct2) <> '' then
      aQry.SQL.Add(' AND a.ACCT_CD  <= ''' + acct2 + ''' ');

   aQry.SQL.Add('ORDER BY a.ACCT_CD                          ');

   aQry.Open;

   if not aQry.Eof then
   begin
      bbt_acct_bk.Enabled := True;
      bbt_acct_nt.Enabled := True;
      aQry.First;
   end;

   aQry.EnableControls;
end;

procedure TGC1900S8.InitMoveBtn_Vendor(Vendor1, Vendor2: String; aQry: TAdoQuery);
begin
   bbt_back_v.Enabled := False;
   bbt_next_v.Enabled := False;
   aQry.DisableControls;
   aQry.Filtered := False;

   if aQry.Active then
      aQry.Close;

   aQry.Close;
   aQry.SQL.Clear;
//   aQry.SQL.Add(' Select * from GEVNDIFTP     ');
   aQry.SQL.Add(' Select * from GEVNDIFT      ');
   aQry.SQL.Add(' where VENDOR_CD > ''00000'' ');

   if Trim(Vendor1) <> '' then
      aQry.SQL.Add( ' and VENDOR_CD  >= ''' + Vendor1 + ''' ');

   if Trim(Vendor2) <> '' then
      aQry.SQL.Add( ' and VENDOR_CD  <= ''' + Vendor2 + ''' ');

   aQry.SQL.Add(' ORDER BY VENDOR_CD      ');

   aQry.Open;


   if not aQry.Eof then
   begin
      bbt_back_v.Enabled := True;
      bbt_next_v.Enabled := True;
      aQry.First;
   end;

   aQry.EnableControls;
end;

procedure TGC1900S8.bbt_selectClick(Sender: TObject);
begin
   if (edt_acctcd1.Text = '') or (edt_acctcd2.Text = '') then
   begin
      MessageDlgTimer('계정코드를 입력해 주세요.');
      Exit;
   end;

   if (edt_Vendorcd1.Text = '') or (edt_Vendorcd2.Text = '') then
   begin
      MessageDlgTimer('거래처코드를 입력해 주세요.');
      Exit;
   end;

   InitGrid(AdvColumnGrid1);
   InitMoveBtn_Acct(Trim(RtnStr(GetCombo(cb_acctcd1))),
                    Trim(RtnStr(GetCombo(cb_acctcd2))),
                    CDCursor_ACCTCD_1);
end;

procedure TGC1900S8.cb_acctcd1Change(Sender: TObject);
var
  tmpStr:  String;
  tmpEdit: TControl;
begin
   if not (Sender is TComboBox) then
      exit;

   if not(TComboBox(Sender).Tag in [1,2]) then
      exit;

   if Trim(TComboBox(Sender).Hint) = '' then
      exit;

   tmpStr := Trim(Copy(TComboBox(Sender).Text, 51, 10));

   if TComboBox(Sender).Tag = 1 then
      tmpEdit := Panel1.FindChildControl(Trim(TComboBox(Sender).Hint))
   else
      tmpEdit := Panel5.FindChildControl(Trim(TComboBox(Sender).Hint));

   if tmpEdit = nil then
      exit;

   (tmpEdit as TEdit).Text := tmpStr;
end;

procedure TGC1900S8.edt_acctcd1Change(Sender: TObject);
var
   i: Integer;
   tmpCombo: TControl;
   tmpEdit: TEdit;
begin
   (*계정과목 From-To  Edit 수정시 각각의 콤보박스재설정에 대해 *)

   if not (Sender is TEdit) then
      exit;

   if Sender = edt_acctcd1 then
      edt_acctcd2.Text := edt_acctcd1.Text;

   if Sender = edt_acctcd3 then
      edt_acctcd4.Text := edt_acctcd3.Text;

   if Sender = edt_Vendorcd1 then
      edt_Vendorcd2.Text := edt_Vendorcd1.Text;

   if Sender = edt_Vendorcd3 then
      edt_Vendorcd4.Text := edt_Vendorcd3.Text;


   if (Sender as TEdit).Tag = 1 then
      tmpCombo := Panel1.FindChildControl(Trim((Sender as TEdit).Hint))
   else
      tmpCombo := Panel5.FindChildControl(Trim((Sender as TEdit).Hint));

   if tmpCombo = nil then
      exit;

   SetCombo((tmpCombo as TComboBox), Trim((Sender as TEdit).Text));
end;

procedure TGC1900S8.bbtnDateSelectorClick(Sender: TObject);
begin
   if not (Sender is TBitBtn) then exit;

   if (Sender as TBitBtn).Tag = 1 then
      getSearchDateRange(dtp_from_dte, dtp_to_dte)
   else
      getSearchDateRange(dtp_from_dte1, dtp_to_dte1);
end;

procedure TGC1900S8.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
end;

procedure TGC1900S8.BitBtn1Click(Sender: TObject);
begin
   if (edt_acctcd3.Text = '') or (edt_acctcd4.Text = '') then
   begin
      MessageDlgTimer('계정코드를 입력해 주세요.');
      Exit;
   end;

   if (edt_Vendorcd3.Text = '') or (edt_Vendorcd4.Text = '') then
   begin
      MessageDlgTimer('거래처코드를 입력해 주세요.');
      Exit;
   end;

   InitGrid(AdvColumnGrid1);
   InitMoveBtn_Acct(Trim(RtnStr(GetCombo(cb_acctcd3))),
                    Trim(RtnStr(GetCombo(cb_acctcd4))),
                    CDCursor_ACCTCD_2);

   InitMoveBtn_Vendor(Trim(RtnStr(GetCombo(cb_vendorcd3))),
                      Trim(RtnStr(GetCombo(cb_vendorcd4))),
                      CDCursor_VENDORCD);
end;

procedure TGC1900S8.AdvColumnGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if (AdvColumnGrid1.RowCount > 2) and (ARow = AdvColumnGrid1.RowCount-1) then
      ABrush.Color := $00BADADA
end;

procedure TGC1900S8.Data_Next(aQry: TAdoQuery);
begin
   if not aQry.EOF then
      aQry.Next;
end;

procedure TGC1900S8.Data_prior(aQry: TAdoQuery);
begin
   if not aQry.Bof then
      aQry.Prior;
end;

procedure TGC1900S8.bbt_back1Click(Sender: TObject);
begin
   Data_prior(CDCursor_ACCTCD_1);
end;

procedure TGC1900S8.bbt_next1Click(Sender: TObject);
begin
   Data_Next(CDCursor_ACCTCD_1);
end;

procedure TGC1900S8.CDCursor_ACCTCD_1AfterScroll(DataSet: TDataSet);
var
   VENDOR_CD: String;
begin
   ed_sup_acct_nm1.Text := DataSet.FieldByName('SUP_ACCT_CD').AsString + ' ' + DataSet.FieldByName('SUP_ACCT_NM').AsString;
   ed_acct_nm1.Text     := DataSet.FieldByName('ACCT_CD').AsString + ' ' + DataSet.FieldByName('ACCT_NM').AsString;

   InitGrid(AdvColumnGrid1);
   SetQry(CDSet1, DataSet.FieldByName('ACCT_CD').AsString,
          RtnStr(GetCombo(cb_vendorcd1)),
          RtnStr(GetCombo(cb_vendorcd1)));
   DispGrid(CDSet1, AdvColumnGrid1);

end;

procedure TGC1900S8.CDCursor_VENDORCDAfterScroll(DataSet: TDataSet);
var
  ACCT_CD: String;
begin
   edt_Vendor.Text := DataSet.FieldByName('VENDOR_CD').AsString + ' ' +
                      DataSet.FieldByName('VENDOR_NM').AsString;

   ACCT_CD := '';

   if PageControl1.ActivePageIndex = 0 then
   begin
      if CDCursor_ACCTCD_1.Active then
         ACCT_CD := Trim(CDCursor_ACCTCD_1.FieldByName('ACCT_CD').AsString);
   end
   else begin
      if CDCursor_ACCTCD_2.Active then
         ACCT_CD := Trim(CDCursor_ACCTCD_2.FieldByName('ACCT_CD').AsString);
   end;


   InitGrid(AdvColumnGrid2);
   SetQry_D(CDSet1, ACCT_CD, Trim(DataSet.FieldByName('VENDOR_CD').AsString));
   DispGrid_D(CDSet1, AdvColumnGrid2);

end;

procedure TGC1900S8.bbt_backClick(Sender: TObject);
begin
   Data_prior(CDCursor_ACCTCD_2);
end;

procedure TGC1900S8.bbt_next_vClick(Sender: TObject);
begin
   Data_next(CDCursor_VENDORCD);
end;

procedure TGC1900S8.AdvColumnGrid2GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   (* 컬럼들의 left, center, right 정렬하기 *)

   with AdvColumnGrid2 do
   begin
      if Trim(Cells[7, ARow]) = 'TM' then
      begin
         ABrush.color := $00DADADA;
         AFont.Color := clBlack;
      end
      else if Trim(Cells[7, ARow]) = 'TTM' then
      begin
         ABrush.color := $00BADADA;
         AFont.Color  := clBlack;
      end;

   end;
end;

procedure TGC1900S8.AdvColumnGrid2DblClick(Sender: TObject);
var
   i, li_Hospi: integer;
   ls_Hospi: string;
   ld_FisDate: TDateTime;
begin

   try
      if not TryStrToDateTime(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row], ld_FisDate) then
      begin
         MessageDlgTimer('회계일자가 정상적인 자료가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1100S), TGC1100S);

      with GC1100S do
      begin

         dtp1.Date := StrToDateTime(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]);
         dtp5.Date := StrToDateTime(AdvColumnGrid2.Cells[0, AdvColumnGrid2.Row]);

         Edit1.Clear;
         Edit3.Clear;

         DBLCBox06.KeyValue := Copy(AdvColumnGrid2.Cells[2, AdvColumnGrid2.Row], 1, 1);

         MEdit1.Text := Copy(AdvColumnGrid2.Cells[2, AdvColumnGrid2.Row], 3, 3);
         MEdit2.Text := Copy(AdvColumnGrid2.Cells[2, AdvColumnGrid2.Row], 3, 3);

         ls_Hospi := '1';

         BitBtnSel.Click;

         Panel1.Enabled := False;
         bbt_Print.Enabled := False;
         BTn_PrintAll.Enabled := False;

      end;

   except
      GC1100S.Close;
   end;
end;

procedure TGC1900S8.bbt_back_vClick(Sender: TObject);
begin
   Data_Prior(CDCursor_VENDORCD);
end;

procedure TGC1900S8.bbt_nextClick(Sender: TObject);
begin
   Data_Next(CDCursor_ACCTCD_2);
end;

procedure TGC1900S8.CDCursor_ACCTCD_2AfterScroll(DataSet: TDataSet);
var
  VENDOR_CD: String;
begin
      ed_sup_acct_nm.Text := DataSet.FieldByName('SUP_ACCT_CD').AsString + ' ' +
                             DataSet.FieldByName('SUP_ACCT_NM').AsString;
      ed_acct_nm.Text     := DataSet.FieldByName('ACCT_CD').AsString + ' ' +
                             DataSet.FieldByName('ACCT_NM').AsString;
//      edt_Vendor.Text     := CDCursor_VENDORCD.FieldByName('VENDOR_CD').AsString + ' ' +
//                             CDCursor_VENDORCD.FieldByName('VENDOR_NM').AsString;

      VENDOR_CD := '';

      if CDCursor_VENDORCD.Active then
         VENDOR_CD := Trim(CDCursor_VENDORCD.FieldByName('VENDOR_CD').AsString);

      InitGrid(AdvColumnGrid2);
      SetQry_D(CDSet1, Trim(DataSet.FieldByName('ACCT_CD').AsString), VENDOR_CD);
      DispGrid_D(CDSet1, AdvColumnGrid2);

end;

procedure TGC1900S8.AdvColumnGrid2CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
end;

procedure TGC1900S8.AdvColumnGrid1DblClick(Sender: TObject);
var
  ACCT_CD, VENDOR_CD: String;
begin
   if Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]) <> '' then
   begin
      dtp_from_dte1.Date := dtp_from_dte.Date;
      dtp_to_dte1.Date   := dtp_to_dte.Date;

      ACCT_CD   := Trim(CDCursor_ACCTCD_1.FieldByName('ACCT_CD').AsString);
      VENDOR_CD := Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]);

      edt_acctcd3.Text   := ACCT_CD;
      edt_acctcd3.Text   := ACCT_CD;
      edt_Vendorcd3.Text := VENDOR_CD;
      edt_Vendorcd4.Text := VENDOR_CD;

      InitMoveBtn_Acct(ACCT_CD, ACCT_CD, CDCursor_ACCTCD_2);
      InitMoveBtn_Vendor(VENDOR_CD, VENDOR_CD, CDCursor_VENDORCD);

      PageControl1.ActivePageIndex := 1;

   end;
end;

procedure TGC1900S8.bbt_ExcelClick(Sender: TObject);
begin
   if PageControl1.ActivePageIndex = 1 then
      GridToExcel(AdvColumnGrid2)
   else
      GridToExcel(AdvColumnGrid1);
end;

end.
