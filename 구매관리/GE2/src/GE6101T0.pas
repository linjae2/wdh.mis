{==============================================================================
   화일이름 : GE6101T0.PAS
   작 성 일 :
   작 성 자 :  
   화일설명 : 구매/재고 생산관리 생산지시관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 생산내역 : 생산지시 -- 물품기본정보
          원료 : 생산지시 --- 사용부서재고물품
                           -- 물품기본정보
          품질관리 : 생산품질관리 -- 직원
 ==============================================================================}
unit GE6101T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, StdCtrls, Forms,
  Menus, Db,     DBCtrls, Grids, DBGrids, Numedit,
  Mask, ComCtrls, Buttons, ExtCtrls, Dialogs,     ADODB, Variants;

type
  TGE6101S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    bbtClose: TBitBtn;
    bbtSave: TBitBtn;
    bbtDelete: TBitBtn;
    Label8: TLabel;
    bbtMtrCd: TBitBtn;
    Label1: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dtpDate: TDateTimePicker;
    Label11: TLabel;
    Label13: TLabel;
    Label23: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label33: TLabel;
    dtpProd: TDateTimePicker;
    Label25: TLabel;
    bbtPrint: TBitBtn;
    bbtInsert: TBitBtn;
    pnProd: TPanel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    stxType: TStaticText;
    Label19: TLabel;
    pnItem: TPanel;
    Label5: TLabel;
    edtCD: TEdit;
    edtSubCD: TEdit;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    bbtCancel: TBitBtn;
    dsr1: TDataSource;
    dsr2: TDataSource;
    dsr3: TDataSource;
    dsr4: TDataSource;
    bbtProd: TBitBtn;
    stxAsset: TStaticText;
    sbtSearch: TSpeedButton;
    edtDept: TEdit;
    edtFrom: TEdit;
    edtTo: TEdit;
    dbgdProd: TDBGrid;
    Panel2: TPanel;
    Panel3: TPanel;
    Label14: TLabel;
    Label15: TLabel;
    DBNavigator1: TDBNavigator;
    lbxQty: TListBox;
    dbgdBom: TDBGrid;
    dbgdChec: TDBGrid;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Label2: TLabel;
    Label3: TLabel;
    PopupMenu1: TPopupMenu;
    BOM1: TMenuItem;
    N1: TMenuItem;
    edtPlan: TNumEdit;
    edtReal: TNumEdit;
    edtGar: TNumEdit;
    edtLoss: TNumEdit;
    N2: TMenuItem;
    N3: TMenuItem;
    edMtr: TEdit;
    Label4: TLabel;
    DBEdit6: TDBEdit;
    Label9: TLabel;
    spb1: TSpeedButton;
    pnFr_To: TPanel;
    bbtFr_To: TBitBtn;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label10: TLabel;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    edYear: TEdit;
    CDSet1: TADOQuery;
    CDSet4: TADOQuery;
    CDSet3: TADOQuery;
    CDSetItem: TADOQuery;
    CDSetTmp: TADOQuery;
    CDInsa: TADOQuery;
    CDS_Dup: TADOQuery;
    CDSet2: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtCloseClick(Sender: TObject);
    procedure bbtInsertClick(Sender: TObject);
    procedure dsr1DataChange(Sender: TObject; Field: TField);
    procedure bbtProdClick(Sender: TObject);
    procedure sbtSearchClick(Sender: TObject);
    procedure bbtSaveClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbtPrintClick(Sender: TObject);
    procedure BOM1Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure edtToExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgdBomKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dsr3DataChange(Sender: TObject; Field: TField);
    procedure edtPlanChange(Sender: TObject);
    procedure edtRealChange(Sender: TObject);
    procedure edtGarChange(Sender: TObject);
    procedure dbgdChecEditButtonClick(Sender: TObject);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure dbgdBomColExit(Sender: TObject);
    procedure dbgdChecColExit(Sender: TObject);
    procedure edtFromChange(Sender: TObject);
    procedure edtCDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtPlanKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure N3Click(Sender: TObject);
    procedure dtpDateChange(Sender: TObject);
    procedure edtCDChange(Sender: TObject);
    procedure spb1Click(Sender: TObject);
    procedure CDSet1AfterDelete(DataSet: TDataSet);
    procedure CDSet1AfterEdit(DataSet: TDataSet);
    procedure CDSet1AfterOpen(DataSet: TDataSet);
    procedure CDSet1BeforeClose(DataSet: TDataSet);
    procedure CDSet3AfterOpen(DataSet: TDataSet);
    procedure CDSet3BeforeClose(DataSet: TDataSet);
    procedure CDSet3BeforePost(DataSet: TDataSet);
    procedure CDSet4NewRecord(DataSet: TDataSet);
    procedure CDSet4AfterEdit(DataSet: TDataSet);
    procedure CDSet3AfterEdit(DataSet: TDataSet);
    procedure CDSet3NewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    cNo_Change : String;
    pMsgTitle  : PChar;
    fLoss, fQuan, fReal, fGar : Real;

    function GetInsaNM(sID : string) : string;
    procedure setQuery_CDSet3 ( aKbn : String);
    procedure setQuery_CDSet4 ( aKbn : String);
  public
    { Public declarations }
  end;

var
  GE6101S0: TGE6101S0;

implementation

uses
  DBT1, GE8204T0, ge2_t_13_c, GeFunc, DBT0, GEWait, GE6102T0, GE6306B0;  //, GE6103T0, GE6306B0;
{$R *.DFM}

procedure TGE6101S0.setQuery_CDSet4 ( aKbn : String);
begin
   with CDSet4 do
   begin
      if aKbn = 'EP4' then
      begin
         Tag := 4;
         //ge2_d_03.sql gep_sel_GEPDTQMT_01--EP4
         SQL.Clear;
         SQL.Text := ' select                                       ' 
                   + '         A.QUAL_CHEC_CD        QUAL_CHEC_CD,  '
                   + '         C.CHK_CTNT            CHK_CTNT,      '
                   + '         A.CHECER_ID           CHECER_ID,     '
                   + '         A.CHEC_YN             CHEC_YN,       '
                   + '         B.NM                  CHECER_NM,     '
                   + '         convert(varchar,'''') State_Flg      '
                   + ' from    GEPDTQMT A, GAINSAMT B, GEPDTQTT C   '
                   + ' where   B.ID             =* A.CHECER_ID      '
                   + '     and A.PROD_CLS       = :I_PROD_CLS       '
                   + '     and A.DEPT_CD        = :I_DEPT_CD        '
                   + '     and A.YR             = :I_YR             '
                   + '     and A.SEQ            = :I_SEQ            '
                   + '     and C.ASSET_CLS      = :I_ASSET_CLS      '
                   + '     and C.PROD_MTR_CD    = :I_MTR_CD         '
                   + '     and C.PROD_MTR_SUBCD = :I_MTR_SUBCD      '
                   + '     and C.QUAL_CHEC_CD   = A.QUAL_CHEC_CD    '
                   + ' order by QUAL_CHEC_CD                        ';                   
      end
      else
      begin
         Tag := 6;
         //gep_sel_GEPDTQTT_01--EP6
         SQL.clear;
         SQL.Text := ' select                                           '
                   + '         QUAL_CHEC_CD                QUAL_CHEC_CD,'
                   + '         CHK_CTNT                    CHK_CTNT,    '
                   + '         convert(varchar,''''  )     CHECER_ID,   '
                   + '         convert(varchar,''''  )     CHECER_NM,   '
                   + '         convert(varchar,''Y'' )     CHEC_YN,     '
                   + '         convert(varchar,''추가'')   State_Flg    '
                   + ' from    GEPDTQTT                                 '
                   + ' where   ASSET_CLS      = :I_ASSET_CLS            '
                   + '   and   PROD_MTR_CD    = :I_MTR_CD               '
                   + '   and   PROD_MTR_SUBCD = :I_MTR_SUBCD            '
                   + ' order by QUAL_CHEC_CD                            ';
      end;              
   
   end;
end;

procedure TGE6101S0.setQuery_CDSet3 ( aKbn : String);
begin
   with CDSet3 do
   begin
      if aKbn = 'EP3' then
      begin
         Tag := 3;
         //gep_sel_GEPDTODT_02--EP3
         SQL.Clear;
         SQL.Text := ' select  A.ASSET_CLS      ASSET_CLS,                                     '
                   + '         A.RAW_MTR_CD     MTR_CD,                                        '
                   + '         A.RAW_MTR_SUBCD  MTR_SUBCD,                                     '
                   + '         A.BASIC_USE      BASIC_USE,                                     '
                   + '         A.REAL_USE       REAL_USE,                                      '
                   + '         A.QUAN           QUAN,                                          '
                   + '         A.LOSS_STCK      LOSS_STCK,                                     '
                   + '         A.GAR_STCK       GAR_STCK,                                      '
                   + '         A.AVAR_PERS      AVAR_PERS,                                     '
                   + '         B.MTR_NM_KOR     MTR_NM_KOR,                                    '
                   + '         B.MTR_NM_KOR     F_MTR_NM_KOR,                                  '
                   + '         B.MTR_NM_ENG2    F_MTR_NM_ENG2,                                 '
                   + '         B.SZ             SZ,                                            '
                   + '         B.UNT            UNT,                                           '
                   + '         B.MGT_DEPT       MGT_DEPT,                                      '
                   + '         E.UNT            R_UNT,                                         '
                   + '         C.B_M_STCK_QTY   B_M_STCK_QTY,                                  '
                   + '         D.NM             PER_NM,                                        '
                   + '         convert(varchar,'''')   StateFlag                               '
                   + '  from   GEPDTODT A, GEMTCDIT B, GEUSDLDT C, GAINSAMT D, GEUSDSTT E      '
                   + '  where  B.ASSET_CLS      = A.ASSET_CLS                                  '
                   + '  and    B.MTR_CD         = A.RAW_MTR_CD                                 '
                   + '  and    B.MTR_SUBCD      = A.RAW_MTR_SUBCD                              '
                   + '  and    B.BUY_REQ_YN     = ''Y''                                        '
                   + '  and    E.USE_DEPT_CD    = A.DEPT_CD                                    '
                   + '  and    E.ASSET_CLS      = A.ASSET_CLS                                  '
                   + '  and    E.MTR_CD         = A.RAW_MTR_CD                                 '
                   + '  and    E.MTR_SUBCD      = A.RAW_MTR_SUBCD                              '
                   + '  and    C.USE_DEPT_CD    = A.DEPT_CD                                    '
//2005-01-15                   + '  and    C.MANA_DEPT_CD   = B.MGT_DEPT                                   '
                   + '  and    C.ASSET_CLS      = A.ASSET_CLS                                  '
                   + '  and    C.MTR_CD         = A.RAW_MTR_CD                                 '
                   + '  and    C.MTR_SUBCD      = A.RAW_MTR_SUBCD                              '
                   + '  and    C.DTE            = (Select max(EE.DTE)                          '
                   + '                             from   GEUSDLDT EE                          '
                   + '                             where  EE.USE_DEPT_CD    = A.DEPT_CD        '
//2005-01-15                   + '                             and    EE.MANA_DEPT_CD   = B.MGT_DEPT       '
                   + '                             and    EE.ASSET_CLS      = A.ASSET_CLS      '
                   + '                             and    EE.MTR_CD         = A.RAW_MTR_CD     '
                   + '                             and    EE.MTR_SUBCD      = A.RAW_MTR_SUBCD  '
                   + '                             and    EE.DTE           <= :I_DTE )         '
                   + '  and    D.ID             =* A.AVAR_PERS                                 '
                   + '  and    A.PROD_CLS       = :I_PROD_CLS                                  '
                   + '  and    A.DEPT_CD        = :I_DEPT_CD                                   '
                   + '  and    A.YR             = :I_YR                                        '
                   + '  and    A.SEQ            = :I_SEQ                                       ';
      end
      else 
      begin
         //gep_sel_GEPDTBST_03--EP5
         Tag := 5;
         SQL.Clear;
         SQL.Text := ' select /*+ RULE */                                                        '
                   + '        B.RAW_ASSET_CLS          ASSET_CLS,                                '
                   + '        B.RAW_MTR_CD             MTR_CD,                                   '
                   + '        B.RAW_MTR_SUBCD          MTR_SUBCD,                                '
                   + '        B.BASIC_USE              BASIC_USE,                                '
                   + '        C.MTR_NM_KOR             MTR_NM_KOR,                               '
                   + '        C.SZ                     SZ,                                       '
                   + '        C.MGT_DEPT               MGT_DEPT,                                 '
                   + '        D.UNT                    R_UNT,                                    '
                   + '        E.B_M_STCK_QTY           B_M_STCK_QTY,                             '
                   + '        F.MTR_NM_KOR             F_MTR_NM_KOR,                             '
                   + '        F.MTR_NM_ENG2            F_MTR_NM_ENG2,                            '
                   + '        convert(int,0)           QUAN,                                     '
                   + '        convert(int,0)           REAL_USE,                                 '
                   + '        convert(int,0)           LOSS_STCK,                                '
                   + '        convert(int,0)           GAR_STCK,                                 '
                   + '        convert(varchar,'''')      AVAR_PERS,                              '
                   + '        convert(varchar,'''')      PER_NM,                                 '
                   + '        convert(varchar,''추가'')  StateFlag                               '
                   + ' From   GEPDTBST B, GEMTCDIT C, GEUSDSTT D, GEUSDLDT E, GEMTCDIT F         '
                   + ' where  B.PROD_ASSET_CLS   = :I_ASSET_CLS                                  '
                   + ' and    B.PROD_CD          = :I_MTR_CD                                     '
                   + ' and    B.PROD_MTR_SUBCD   = :I_MTR_SUBCD                                  '
                   + ' and    C.ASSET_CLS        = B.PROD_ASSET_CLS                              '
                   + ' and    C.MTR_CD           = B.PROD_CD                                     '
                   + ' and    C.MTR_SUBCD        = B.PROD_MTR_SUBCD                              '
                   + ' and    F.ASSET_CLS        = B.RAW_ASSET_CLS                               '
                   + ' and    F.MTR_CD           = B.RAW_MTR_CD                                  '
                   + ' and    F.MTR_SUBCD        = B.RAW_MTR_SUBCD                               '
                   + ' and    D.USE_DEPT_CD      = :I_USE_DEPT_CD                                '
//2005-01-15                   + ' and    D.MANA_DEPT_CD     = C.MGT_DEPT                                    '
                   + ' and    D.ASSET_CLS        = B.PROD_ASSET_CLS                              '
                   + ' and    D.MTR_CD           = B.PROD_CD                                     '
                   + ' and    D.MTR_SUBCD        = B.PROD_MTR_SUBCD                              '
                   + ' and    E.USE_DEPT_CD      = D.USE_DEPT_CD                                 '
//2005-01-15                   + ' and    E.MANA_DEPT_CD     = F.MGT_DEPT                                    '
                   + ' and    E.ASSET_CLS        = B.RAW_ASSET_CLS                               '
                   + ' and    E.MTR_CD           = B.RAW_MTR_CD                                  '
                   + ' and    E.MTR_SUBCD        = B.RAW_MTR_SUBCD                               '
                   + ' and    E.DTE              = (Select max(EE.DTE)                           '
                   + '                              From   GEUSDLDT EE                           '
                   + '                              where  EE.USE_DEPT_CD    = D.USE_DEPT_CD     '
//2005-01-15                   + '                              and    EE.MANA_DEPT_CD   = F.MGT_DEPT        '
                   + '                              and    EE.ASSET_CLS      = B.RAW_ASSET_CLS   '
                   + '                              and    EE.MTR_CD         = B.RAW_MTR_CD      '
                   + '                              and    EE.MTR_SUBCD      = B.RAW_MTR_SUBCD   '
                   + '                              and    EE.DTE           <= :I_DTE )          ' ;
      end;              
   
   end;
end;


procedure TGE6101S0.FormCreate(Sender: TObject);
begin
   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '생산지시관리');

   edtDept.Text    := s_DeptCD;
  // dtpDate.MinDate := EndDay(edtDept.Text, FormatDateTime('YYYY-MM-DD', Date));
  // dtpProd.MinDate := dtpDate.MinDate;
   dtpDate.Date    := Date;
   dtpProd.Date    := Date;

   edYear.Text     := FormatDateTime('yyyy', Date);

   DTP_F.Date      := Date; // 생산기간별 조회
   DTP_T.Date      := Date;
end;

procedure TGE6101S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet1.Close;
   CDSet2.Close;
   CDSet3.Close;
   CDSet4.Close;

   StrDispose(pMsgTitle);
   Action := caFree;
   GE6101S0 := nil;
end;

procedure TGE6101S0.bbtCloseClick(Sender: TObject);
begin
   Close; 
end;

procedure TGE6101S0.bbtInsertClick(Sender: TObject);

   procedure BtnToggle(TF : Boolean);
   begin
      bbtInsert.Enabled := TF;
      pnProd.Visible    := TF;
      pnFr_To.Visible   := TF;
      spb1.Visible      := TF; // 생산지시번호 +- 생산지시기간별 조회
      pnItem.Visible    := not(TF);
      bbtCancel.Enabled := not(TF);
      bbtMtrCd.Enabled  := not(TF);
      dtpDate.Enabled   := not(TF);
      dtpProd.Enabled   := not(TF);
      bbtSave.Enabled   := False;
      if TF then
         begin // 조회
            edtFrom.SetFocus;
            dtpDate.Color       := clInfoBk;
            dtpProd.Color       := clInfoBk;
            DBMemo1.DataSource  := dsr1;
            DBMemo2.DataSource  := dsr1;
            setQuery_CDSet3('EP3');
            setQuery_CDSet4('EP4');
            CDSet1.EnableControls;
         end
      else
         begin // 추가
            CDSet1.DisableControls;
            edtCD.SetFocus;
            dtpDate.Color       := clWindow;
            dtpProd.Color       := clWindow;
            DBMemo1.DataSource  := dsr2;
            DBMemo2.DataSource  := dsr2;
            setQuery_CDSet3('EP5');
            setQuery_CDSet4('EP6');
         end;

      edtPlan.Text      := '0';
      edtReal.Text      := '0';
      edtLoss.Text      := '0';
      edtGar.Text       := '0';
   end;

var
   bOpen : Boolean;
begin
   CDSet2.Close;
   CDSet3.Close;
   CDSet4.Close;
   bOpen := (TBitBtn(Sender).Name = 'bbtCancel');
   BtnToggle(bOpen);
end;

procedure TGE6101S0.dsr1DataChange(Sender: TObject; Field: TField);
begin
   with CDSet1 do begin
      if (RecordCount <= 0) or (State in [dsEdit]) then Exit;

      bbtPrint.Enabled  := (RecordCount > 0);
      bbtDelete.Enabled := bbtPrint.Enabled;

      edMtr.Text      := FieldByName('PROD_ODR_CD').AsString;
      dtpDate.Date    := FieldByName('MAK_DTE').AsDateTime;
      dtpProd.Date    := FieldByName('PROD_DTE').AsDateTime;
      edtCD.Text      := FieldByName('PROD_ODR_CD').AsString;
      edtSubCD.Text   := FieldByName('PROD_ODR_SUBCD').AsString;
      // 19991208 김태훈
      cNo_Change      := 'Y';
      edtPlan.Text    := FieldByName('PLAN_STCK').AsString;
      cNo_Change      := '';

      edtReal.Text    := FieldByName('REAL_PROD').AsString;
      edtLoss.Text    := FieldByName('LOSS_STCK').AsString;
      edtGar.Text     := FieldByName('GAR_STCK').AsString;
      fLoss           := FieldByName('LOSS_STCK').AsFloat;
      fQuan           := FieldByName('PLAN_STCK').AsFloat;
      fReal           := FieldByName('REAL_PROD').AsFloat;
      fGar            := FieldByName('GAR_STCK').AsFloat;
//      sbtSearchClick(Sender);

      CDSet2.Close;
      with CDSet2 do
      begin
         //ge2_d_03.sql gep_sel_GEPDTBMT_02:
         SQL.Clear;
         SQL.Text := ' select                                        '
                   + '        A.PROD_MAKE_WAY         PROD_MAKE_WAY, '
                   + '        A.PROD_AVAR             PROD_AVAR,     '
                   + '        B.MTR_NM_KOR            MTR_NM_KOR,    '
                   + '        B.MTR_NM_ENG2           MTR_NM_ENG2,   '
                   + '        B.SZ                    SZ,            '
                   + '        B.MGT_DEPT              MGT_DEPT,      '
                   + '        C.UNT                   UNT,           '
                   + '        C.CONV_QTY              CONV_QTY,      '
                   + '        B.CASE_UNT              CASE_UNT       '
                   + '   from                                        '
                   + '        GEUSDSTT C, GEMTCDIT B, GEPDTBMT A     '
                   + '  where                                        '
                   + '        A.ASSET_CLS      = :I_ASSET_CLS        '
                   + '    and A.PROD_CD        = :I_MTR_CD           '
                   + '    and A.PROD_MTR_SUBCD = :I_MTR_SUBCD        '
                   + '    and B.ASSET_CLS      = A.ASSET_CLS         '
                   + '    and B.MTR_CD         = A.PROD_CD           '
                   + '    and B.MTR_SUBCD      = A.PROD_MTR_SUBCD    '
                   + '    and B.BUY_REQ_YN     = ''Y''               '
                   + '    and C.USE_DEPT_CD    = :I_USE_DEPT_CD      '
//2005-01-15                   + '    and C.MANA_DEPT_CD   = B.MGT_DEPT          '
                   + '    and C.ASSET_CLS      = A.ASSET_CLS         '
                   + '    and C.MTR_CD         = A.PROD_CD           '
                   + '    and C.MTR_SUBCD      = A.PROD_MTR_SUBCD    ';
         parameters.ParamByName('I_ASSET_CLS').Value   := CDSet1.FieldByName('ASSET_CLS').AsString;
         parameters.ParamByName('I_MTR_CD').Value      := CDSet1.FieldByName('PROD_ODR_CD').AsString;
         parameters.ParamByName('I_MTR_SUBCD').Value   := CDSet1.FieldByName('PROD_ODR_SUBCD').AsString;
         parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
      end;
      CDSet2.Open;


      SetQuery_CDSet3('EP3');
      with CDSet3 do
      begin
         Close;
         parameters.ParamByName('I_DTE').Value      := CDSet1.FieldByName('MAK_DTE').AsString;
         parameters.ParamByName('I_PROD_CLS').Value := CDSet1.FieldByName('PROD_CLS').AsString;
         parameters.ParamByName('I_DEPT_CD').Value  := CDSet1.FieldByName('DEPT_CD').AsString;
         parameters.ParamByName('I_YR').Value       := CDSet1.FieldByName('YR').AsString;
         parameters.ParamByName('I_SEQ').Value      := CDSet1.FieldByName('SEQ').AsInteger;
         Open;
      end;

      SetQuery_CDSet4('EP4');
      with CDSet4 do
      begin
         Close;
         parameters.ParamByName('I_PROD_CLS').Value  := stxType.Caption;
         parameters.ParamByName('I_DEPT_CD').Value   := edtDept.Text;
         parameters.ParamByName('I_YR').Value        := edYear.Text;
         parameters.ParamByName('I_SEQ').Value       := CDSet1.FieldByName('SEQ').AsInteger;
         parameters.ParamByName('I_ASSET_CLS').Value := CDSet1.FieldByName('ASSET_CLS').AsString;
         parameters.ParamByName('I_MTR_CD').Value    := CDSet1.FieldByName('PROD_ODR_CD').AsString;
         parameters.ParamByName('I_MTR_SUBCD').Value := CDSet1.FieldByName('PROD_ODR_SUBCD').AsString;
         Open;
      end;


   end; { with CDSet1 end }
end;

procedure TGE6101S0.bbtProdClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  with CDSet1 do
  begin
     CDSet1.Close;
     if spb1.Caption = '생산지시번호' then
     begin  // 생산지시 번호 별로 조회 시 사용한다.
        //ge2_d_03.sql gep_sel_GEPDTORT_07:  --EP_1//ge2_d_03.sql gep_sel_GEPDTORT_07:  --EP_1
        SQL.Clear;
        SQL.Text := ' select                                                                                   '
                  + '       A.PROD_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) PRODNUM,  '
                  + '       A.PROD_CLS                                        PROD_CLS,                        '
                  + '       A.DEPT_CD                                         DEPT_CD,                         '
                  + '       A.YR                                              YR,                              '
                  + '        A.SEQ                                            SEQ,                             '
                  + '       A.MAK_DTE                                         MAK_DTE,                         '
                  + '       A.ASSET_CLS                                       ASSET_CLS,                       '
                  + '       A.PROD_ODR_CD                                     PROD_ODR_CD,                     '
                  + '       A.PROD_ODR_SUBCD                                  PROD_ODR_SUBCD,                  '
                  + '       A.PROD_KND_CD                                     PROD_KND_CD,                     '
                  + '       A.PROD_MAKE_WAY                                   PROD_MAKE_WAY,                   '
                  + '       A.PROD_AVAR                                       PROD_AVAR,                       '
                  + '       A.PROD_DTE                                        PROD_DTE,                        '
                  + '       substring(A.RAW_OUT_NO, 11, 5)                    RAW_OUT_NO,                      '
                  + '       substring(A.PROD_IN_NO, 11, 5)                    PROD_IN_NO,                      '
                  + '       A.DMD_NO                                          DMD_NO,                          '
                  + '       A.PLAN_STCK                                       PLAN_STCK,                       '
                  + '       A.LOSS_STCK                                       LOSS_STCK,                       '
                  + '       A.GAR_STCK                                        GAR_STCK,                        '
                  + '       A.REAL_PROD                                       REAL_PROD,                       '
                  + '       A.WDST_IN_NO                                      A_WDST_IN_NO,                    '
                  + '       substring(A.WDST_IN_NO, 11, 5)                    WDST_SEQ,                        '
                  + '       B.MTR_NM_KOR                                      MTR_NM_KOR,                      '
                  + '       B.MGT_DEPT                                        MGT_DEPT                         '
                  + '  from GEPDTORT A, GEMTCDIT B                                                             '
                  + '  where B.ASSET_CLS  = A.ASSET_CLS                                                        '
                  + '    and B.MTR_CD     = A.PROD_ODR_CD                                                      '
                  + '    and B.MTR_SUBCD  = A.PROD_ODR_SUBCD                                                   '
                  + '    and B.BUY_REQ_YN = ''Y''                                                              '
                  + '    and A.PROD_CLS   = :I_PROD_CLS                                                        '
                  + '    and A.DEPT_CD    = :I_DEPT_CD                                                         '
                  + '    and A.YR         = :I_YR                                                              '
                  + '    and A.SEQ        between :I_SEQ_F and :I_SEQ_T                                        '
                  + 'Order By MAK_DTE, PRODNUM                                                                 ';



        parameters.ParamByName('I_PROD_CLS').Value := stxType.Caption;
        parameters.ParamByName('I_DEPT_CD').Value  := edtDept.Text;
        parameters.ParamByName('I_YR').Value       := edYear.Text;
        parameters.ParamByName('I_SEQ_F').Value    := StrToIntDef(edtFrom.Text,0);
        parameters.ParamByName('I_SEQ_T').Value    := StrToIntDef(edtTo.Text,0);
     end
     else begin // 생산지시 기간별 조회 시 사용한다.
       if DateToStr(DTP_F.Date) > DateToStr(DTP_T.Date) Then begin
         HideWait;
         ShowMessage('생산기간을 점검 후 작업 하세요!!');
         Exit;
       end;

       //ge2_d_03.sql gep_sel_GEPDTORT_08:--EP_FT
       SQL.clear;
       SQL.Text := ' select                                                                                    ' 
                 + '        A.PROD_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) PRODNUM,  '
                 + '        A.PROD_CLS                                        PROD_CLS,                        '
                 + '        A.DEPT_CD                                         DEPT_CD,                         '
                 + '        A.YR                                              YR,                              '
                 + '        A.SEQ                                             SEQ,                             '
                 + '        A.MAK_DTE                                         MAK_DTE,                         '
                 + '        A.ASSET_CLS                                       ASSET_CLS,                       '
                 + '        A.PROD_ODR_CD                                     PROD_ODR_CD,                     '
                 + '        A.PROD_ODR_SUBCD                                  PROD_ODR_SUBCD,                  '
                 + '        A.PROD_KND_CD                                     PROD_KND_CD,                     '
                 + '        A.PROD_MAKE_WAY                                   PROD_MAKE_WAY,                   '
                 + '        A.PROD_AVAR                                       PROD_AVAR,                       '
                 + '        A.PROD_DTE                                        PROD_DTE,                        '
                 + '        substring(A.RAW_OUT_NO, 11, 5)                    RAW_OUT_NO,                      '
                 + '        substring(A.PROD_IN_NO, 11, 5)                    PROD_IN_NO,                      '
                 + '        A.DMD_NO                                          DMD_NO,                          '
                 + '        A.PLAN_STCK                                       PLAN_STCK,                       '
                 + '        A.LOSS_STCK                                       LOSS_STCK,                       '
                 + '        A.GAR_STCK                                        GAR_STCK,                        '
                 + '        A.REAL_PROD                                       REAL_PROD,                       '
                 + '        A.WDST_IN_NO                                      A_WDST_IN_NO,                    '
                 + '        substring(A.WDST_IN_NO, 11, 5)                    WDST_SEQ,                        '
                 + '        B.MTR_NM_KOR                                      MTR_NM_KOR,                      '
                 + '        B.MGT_DEPT                                        MGT_DEPT                         '
                 + '   from GEPDTORT A, GEMTCDIT B                                                             '
                 + '   where B.ASSET_CLS  = A.ASSET_CLS                                                        '
                 + '     and B.MTR_CD     = A.PROD_ODR_CD                                                      '
                 + '     and B.MTR_SUBCD  = A.PROD_ODR_SUBCD                                                   '
                 + '     and B.BUY_REQ_YN = ''Y''                                                              '
                 + '     and A.MAK_DTE    between :DTP_F and :DTP_T                                            '
                 + 'Order By MAK_DTE, PRODNUM                                                                 ';                 

       parameters.ParamByName('DTP_F').Value    := FormatDateTime('YYYY-MM-DD',DTP_F.Date);
       parameters.ParamByName('DTP_T').Value    := FormatDateTime('YYYY-MM-DD',DTP_T.Date);
     end;
     Open;
  end;

  // 물품코드
  edMtr.Text     := CDSet1.FieldByName('PROD_ODR_CD').AsString;
  HideWait;
end;

procedure TGE6101S0.sbtSearchClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   CDSet2.Close;
   with CDSet2 do
   begin
      //ge2_d_03.sql gep_sel_GEPDTBMT_02:
      SQL.Clear;
      SQL.Text := ' select                                        '
                + '        A.PROD_MAKE_WAY         PROD_MAKE_WAY, '
                + '        A.PROD_AVAR             PROD_AVAR,     '
                + '        B.MTR_NM_KOR            MTR_NM_KOR,    '
                + '        B.MTR_NM_ENG2           MTR_NM_ENG2,   '
                + '        B.SZ                    SZ,            '
                + '        B.MGT_DEPT              MGT_DEPT,      '
                + '        C.UNT                   UNT,           '
                + '        C.CONV_QTY              CONV_QTY,      '
                + '        B.CASE_UNT              CASE_UNT       '
                + '   from                                        '
                + '        GEUSDSTT C, GEMTCDIT B, GEPDTBMT A     '
                + '  where                                        '
                + '        A.ASSET_CLS      = :I_ASSET_CLS        '
                + '    and A.PROD_CD        = :I_MTR_CD           '
                + '    and A.PROD_MTR_SUBCD = :I_MTR_SUBCD        '
                + '    and B.ASSET_CLS      = A.ASSET_CLS         '
                + '    and B.MTR_CD         = A.PROD_CD           '
                + '    and B.MTR_SUBCD      = A.PROD_MTR_SUBCD    '
                + '    and B.BUY_REQ_YN     = ''Y''               '
                + '    and C.USE_DEPT_CD    = :I_USE_DEPT_CD      '
//2005-01-15                + '    and C.MANA_DEPT_CD   = B.MGT_DEPT          '
                + '    and C.ASSET_CLS      = A.ASSET_CLS         '
                + '    and C.MTR_CD         = A.PROD_CD           '
                + '    and C.MTR_SUBCD      = A.PROD_MTR_SUBCD    ';

      parameters.ParamByName('I_ASSET_CLS').Value   := stxAsset.Caption;
      parameters.ParamByName('I_MTR_CD').Value      := edtCD.Text;
      parameters.ParamByName('I_MTR_SUBCD').Value   := edtSubCD.Text;
      parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
   end;
   CDSet2.Open;
   if CDSet2.FieldByName('MTR_NM_KOR').IsNull then begin
      HideWait;
      MessageBox(Self.Handle, '등록되지 않은 제제코드 입니다.', pMsgTitle, mb_IconInformation);
      Exit;
   end;

   SetQuery_CDSet3('EP5');
   with CDSet3 do
   begin
      Close;
      parameters.ParamByName('I_ASSET_CLS').Value   := stxAsset.Caption;
      parameters.ParamByName('I_MTR_CD').Value      := edtCD.Text;
      parameters.ParamByName('I_MTR_SUBCD').Value   := edtSubCD.Text;
      parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
      parameters.ParamByName('I_DTE').Value         := FormatDateTime('yyyy-mm-dd', dtpProd.Date);
      Open;
   end;



   SetQuery_CDSet4('EP6');
   with CDSet4 do
   begin
      Close;
      parameters.ParamByName('I_ASSET_CLS').Value := stxAsset.Caption;
      parameters.ParamByName('I_MTR_CD').Value    := edtCD.Text;
      parameters.ParamByName('I_MTR_SUBCD').Value := edtSubCD.Text;
      Open;
   end;

   // 생산지시량, 생산량
   edtPlan.Text := '0';
   edtReal.Text := '0';

   bbtSave.Enabled := True;
   HideWait;
end;

function GetQty(var sValue : string) : string;
var
   nPos : Integer;
begin
   Result := '0';
   nPos   := Pos(';', sValue);
   Result := Copy(sValue, 1, (nPos - 1));
   Delete(sValue, 1, nPos);
end;

procedure TGE6101S0.bbtSaveClick(Sender: TObject);
var
  rv, nTot, nBom, nKS: LongInt;
  WDST_SEQ, WDST_StateFlg, WDST_QTY, MAIN_SAVE, RAW_OUT, PROD_IN, sFrom,
  sTmp: String;
  LINE_NO, RAW_ASSET_CLS, RAW_MTR_CD, RAW_MTR_SUBCD, RAW_MGT_DEPT, AVAR_PERS,
  B_M_STCK, BASIC_USE, REAL_USE, QUAN, S_LOSS_STCK, S_GAR_STCK, BOM_SAVE,
  oldREAL_USE, oldQUAN, oldS_LOSS_STCK, oldS_GAR_STCK, QUAL_CHEC_CD,
  CHECER_ID, CHEC_YN, CHK_SAVE: Variant;

  procedure VariantCreate;
  begin
    nTot := CDSet3.RecordCount - 1;
    LINE_NO        := VarArrayCreate([0, nTot], varOleStr);
    RAW_ASSET_CLS  := VarArrayCreate([0, nTot], varOleStr);
    RAW_MTR_CD     := VarArrayCreate([0, nTot], varOleStr);
    RAW_MTR_SUBCD  := VarArrayCreate([0, nTot], varOleStr);
    RAW_MGT_DEPT   := VarArrayCreate([0, nTot], varOleStr);
    AVAR_PERS      := VarArrayCreate([0, nTot], varOleStr);
    B_M_STCK       := VarArrayCreate([0, nTot], varOleStr);
    BASIC_USE      := VarArrayCreate([0, nTot], varOleStr);
    REAL_USE       := VarArrayCreate([0, nTot], varOleStr);
    QUAN           := VarArrayCreate([0, nTot], varOleStr);
    S_LOSS_STCK    := VarArrayCreate([0, nTot], varOleStr);
    S_GAR_STCK     := VarArrayCreate([0, nTot], varOleStr);
    oldREAL_USE    := VarArrayCreate([0, nTot], varOleStr);
    oldQUAN        := VarArrayCreate([0, nTot], varOleStr);
    oldS_LOSS_STCK := VarArrayCreate([0, nTot], varOleStr);
    oldS_GAR_STCK  := VarArrayCreate([0, nTot], varOleStr);
    BOM_SAVE       := VarArrayCreate([0, nTot], varOleStr);

    nTot := CDSet4.RecordCount - 1;
    QUAL_CHEC_CD  := VarArrayCreate([0, nTot], varOleStr);
    CHECER_ID     := VarArrayCreate([0, nTot], varOleStr);
    CHEC_YN       := VarArrayCreate([0, nTot], varOleStr);
    CHK_SAVE      := VarArrayCreate([0, nTot], varOleStr);
  end;

begin
  if CDSet3.State in [dsInsert,dsEdit] then CDSet3.Post;
  if CDSet4.State in [dsInsert,dsEdit] then CDSet4.Post;


  if spb1.Visible = False then begin // 생산지시가 추가일 경우 중복 점검한다.
    CDS_Dup.Close;
    with CDS_Dup do
    begin
     //ge2_d_03.sql gep_sel_GEPDTORT_09
     SQL.Clear;
     SQL.Text := ' SELECT count(*) MTR_CNT              '
               + '   FROM   GEPDTORT                    '
               + '  WHERE  PROD_ODR_CD = :PROD_ODR_CD   '
               + '   AND    MAK_DTE     = :MAK_DTE      ';
      parameters.ParamByName('PROD_ODR_CD').Value := edtCD.Text;
      parameters.ParamByName('MAK_DTE').Value     := DateToStr(dtpDate.Date);
    end;
    CDS_Dup.Open;
    if CDS_Dup.FieldByName('MTR_CNT').AsInteger > 0 then begin
      ShowMessage('해당 생산지시일에 이미 자료가 있습니다');
      CDS_Dup.Close;
      Exit;
    end;
    CDS_Dup.Close
  end;

  if (edtPlan.Text = '0') or (edtReal.Text = '0') then begin
    ShowMessage('생산량이 0입니다, 확인 후 다시 하세요!!');
    Exit;
  end;

  ShowWait(2);
  Application.ProcessMessages;

  VariantCreate;
  if bbtInsert.Enabled then begin
    MAIN_SAVE := 'E';
    WDST_SEQ  := CDSet1.FieldByName('WDST_SEQ').AsString;
  end
  else begin
    MAIN_SAVE := 'I';
    WDST_SEQ  := '0';
  end;

  sFrom   := '0';
  RAW_OUT := '0';
  PROD_IN := '0';

  if (TBitBtn(Sender).Name = 'bbtDelete') then begin
    MAIN_SAVE := 'D';
    sFrom     := CDSet1.FieldByName('SEQ').AsString;
    RAW_OUT   := CDSet1.FieldByName('RAW_OUT_NO').AsString;
    PROD_IN   := CDSet1.FieldByName('PROD_IN_NO').AsString;
  end;

  if Boolean(Panel3.Tag) then begin
    sFrom     := CDSet1.FieldByName('SEQ').AsString;
    RAW_OUT   := CDSet1.FieldByName('RAW_OUT_NO').AsString;
    PROD_IN   := CDSet1.FieldByName('PROD_IN_NO').AsString;
  end;

  nTot := 0;
  nBom := 0;
  nKS  := 0;

  WDST_StateFlg := 'E'; // E일 때 증류수 작업을 PASS함.
  with CDSet3 do begin
    First;
    while not(EOF) do begin
      if (MAIN_SAVE = 'D') or (FieldByName('StateFlag').AsString <> '')
      then begin
        if CDSet3.FieldByName('MTR_CD').AsString = 'WDST' then begin
          WDST_QTY      := CDSet3.FieldByName('QUAN').AsString;
          WDST_StateFlg := MAIN_SAVE;
        end;

        LINE_NO[nTot]       := IntToStr(nTot);
        RAW_ASSET_CLS[nTot] := CDSet3.FieldByName('ASSET_CLS').AsString;
        RAW_MTR_CD[nTot]    := CDSet3.FieldByName('MTR_CD').AsString;
        RAW_MTR_SUBCD[nTot] := CDSet3.FieldByName('MTR_SUBCD').AsString;

        RAW_MGT_DEPT[nTot]  := CDSet3.FieldByName('MGT_DEPT').AsString;
        AVAR_PERS[nTot]     := CDSet3.FieldByName('AVAR_PERS').AsString;
        B_M_STCK[nTot]      := CDSet3.FieldByName('B_M_STCK_QTY').AsString;
        BASIC_USE[nTot]     := CDSet3.FieldByName('BASIC_USE').AsString;
        REAL_USE[nTot]      := CDSet3.FieldByName('QUAN').AsString;
        QUAN[nTot]          := CDSet3.FieldByName('QUAN').AsString;
        S_LOSS_STCK[nTot]   := CDSet3.FieldByName('LOSS_STCK').AsString;
        S_GAR_STCK[nTot]    := CDSet3.FieldByName('GAR_STCK').AsString;

        if (CDSet3.FieldByName('StateFlag').AsString = '추가') then
          BOM_SAVE[nTot]   := 'I'
        else if (CDSet3.FieldByName('StateFlag').AsString = '수정') then begin
          if bbtInsert.Enabled = False then BOM_SAVE[nTot]   := 'I'
                                       else BOM_SAVE[nTot]   := 'E';
        end
        else BOM_SAVE[nTot] := 'D';

        if (MAIN_SAVE = 'D') then BOM_SAVE[nTot] := 'D';

        sTmp := lbxQty.Items.Values[FieldByName('MTR_CD').AsString +
                                    FieldByName('MTR_SUBCD').AsString];
        oldREAL_USE[nTot]    := '0';
        oldQUAN[nTot]        := GetQty(sTmp);
        oldS_LOSS_STCK[nTot] := GetQty(sTmp);
        oldS_GAR_STCK[nTot]  := sTmp;

        Inc(nBom);
        Inc(nTot);
      end;
      Next;
    end;
  end; { with end }

  nTot := 0;
  with CDSet4 do begin
    First;
    while not(EOF) do begin
      if (MAIN_SAVE = 'D') or (FieldByName('State_Flg').AsString <> '')
      then begin
        QUAL_CHEC_CD[nTot]  := CDSet4.FieldByName('QUAL_CHEC_CD').AsString;
        CHECER_ID[nTot]     := CDSet4.FieldByName('CHECER_ID').AsString;
        CHEC_YN[nTot]       := CDSet4.FieldByName('CHEC_YN').AsString;

        if (CDSet4.FieldByName('State_Flg').AsString = '추가') then
          CHK_SAVE[nTot]   := 'I'
        else if (CDSet4.FieldByName('State_Flg').AsString = '수정') then
          CHK_SAVE[nTot]   := 'E'
        else CHK_SAVE[nTot] := 'D';
        if (MAIN_SAVE = 'D') then CHK_SAVE[nTot] := 'D';

        Inc(nKS);
        Inc(nTot);
      end;
      Next;
    end;
  end;

  rv := ge2_t_13_001(TRUE,
                     stxType.Caption, edtDept.Text, edYear.Text, sFrom,
                     FormatDateTime('yyyy-mm-dd', dtpDate.Date),
                     stxAsset.Caption, edtCD.Text, edtSubCD.Text,
                     CDSet2.FieldByName('MGT_DEPT').AsString, '1', DBMemo1.Text,
                     DBMemo2.Text, s_UserId,
                     FormatDateTime('yyyy-mm-dd', dtpProd.Date), RAW_OUT,
                     PROD_IN, StrToIntDef(edtPlan.Text,0), StrToIntDef(edtLoss.Text,0),
                     StrToIntDef(edtGar.Text,0), StrToIntDef(edtReal.Text,0),
                     fQuan, fLoss, fGar, fReal, s_UserId,
                     FormatDateTime('yyyy-mm-dd', Date), MAIN_SAVE, nBom,
                     CDSet3.RecordCount, //원료건수
                     LINE_NO, RAW_ASSET_CLS, RAW_MTR_CD, RAW_MTR_SUBCD,
                     RAW_MGT_DEPT, AVAR_PERS, B_M_STCK, BASIC_USE, REAL_USE,
                     QUAN, S_LOSS_STCK, S_GAR_STCK, oldREAL_USE, oldQUAN,
                     oldS_LOSS_STCK, oldS_GAR_STCK, BOM_SAVE, nKS, QUAL_CHEC_CD,
                     CHECER_ID, CHEC_YN, CHK_SAVE, WDST_SEQ, WDST_QTY,
                     WDST_StateFlg);
  HideWait;
  if (rv <= 0) then begin

      Exit;
  end;

  edtFrom.Text    := IntToStr(rv);

  bbtSave.Enabled := False;
  FlagClear(CDSet3, 'StateFlag');
  FlagClear(CDSet4, 'State_Flg');
  MessageBox(Self.Handle, '저장했습니다.', pMsgTitle, mb_IconInformation);

  if (MAIN_SAVE = 'D') then
     CDSet1.Delete
  else
  begin
     bbtInsertClick(bbtCancel);
     bbtProdClick(Sender);
  end;
  Panel3.Tag := 0;
end;

procedure TGE6101S0.bbtPrintClick(Sender: TObject);
begin
 
  GE6306R0 := TGE6306R0.Create(Self);

  GE6306R0.QuickRep1.PreviewModal;
  GE6306R0.Free;


end;

procedure TGE6101S0.BOM1Click(Sender: TObject);
begin
   GE6102S0 := ShowClientWindow(TGE6102S0, GE6102S0);
end;

procedure TGE6101S0.N1Click(Sender: TObject);
begin
//LCN   GE6103S0 := ShowClientWindow(TGE6103S0, GE6103S0);
end;

procedure TGE6101S0.edtToExit(Sender: TObject);
begin
   if IsDigit(TEdit(Sender).Text) then Exit;
   TEdit(Sender).Text := '0';
end;

procedure TGE6101S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then Exit;
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE6101S0.dbgdBomKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      vk_Return : begin
         PostMessage(TDBGrid(Sender).Handle, wm_KeyDown, vk_Tab, 0);
         Key := 0;
      end;
      vk_Down :
         if (TDBGrid(Sender).DataSource.DataSet.State = dsInsert) then Key := 0;
   end;
end;

procedure TGE6101S0.dsr3DataChange(Sender: TObject; Field: TField);
var
   bTF : Boolean;
begin
   if not(CDSet3.Active) then Exit;

   bTF := not((CDSet3.FieldByName('MTR_CD').AsString = '') or
              (CDSet3.FieldByName('StateFlag').AsString = '추가'));
   dbgdBom.Columns[0].ReadOnly := bTF;
   dbgdBom.Columns[1].ReadOnly := bTF;
end;

procedure TGE6101S0.edtPlanChange(Sender: TObject);
var
   nQuan : real;
   nfQuan : real;
begin
   if cNo_Change = 'Y' then Exit; // 19991208 김태훈 생산지시 번호 이동 시 (pass)

   edtLoss.Text := '0';
   edtGar.Text  := '0';
   edtReal.Text := edtPlan.Text;

// if (CDSet3.ProviderName = 'EP3') then Exit;

   with CDSet3 do begin
      if not(Active) then Exit;

      DisableControls;

      First;
      while not(EOF) do
      begin
         nQuan := FieldByName('BASIC_USE').AsFloat * StrToIntDef(edtPlan.Text,0);

         Edit;
         FieldByName('QUAN').AsFloat := nQuan;

         if (FieldByName('MTR_CD').AsString = 'WDST') then
             FieldByName('B_M_STCK_QTY').AsFloat := nQuan;

         FieldByName('StateFlag').AsString := '수정';

         Post;

         if (nQuan > FieldByName('B_M_STCK_QTY').AsFloat) and
            (FieldByName('MTR_CD').AsString <> 'WDST') then
             begin
                MessageBox(Self.Handle, '원료수량이 모자랍니다.', pMsgTitle, MB_ICONINFORMATION);
                bbtSave.Enabled := False;
             end;

         Next;
      end;
      EnableControls;
   end;
end;

procedure TGE6101S0.edtRealChange(Sender: TObject);
begin
   edtLoss.Text :=
      IntToStr(StrToIntDef(edtPlan.Text,0) - (StrToIntDef(edtReal.Text,0) + StrToIntDef(edtGar.Text,0)));
end;

procedure TGE6101S0.edtGarChange(Sender: TObject);
begin
   edtReal.Text :=
      IntToStr(StrToIntDef(edtPlan.Text,0) - (StrToIntDef(edtLoss.Text,0) + StrToIntDef(edtGar.Text,0)));
end;

procedure TGE6101S0.dbgdChecEditButtonClick(Sender: TObject);
begin
   with CDSet4 do begin
      if (Tag = 4) then Exit;

      Edit;
      if (FieldByName('CHEC_YN').AsString = '적합') then
         FieldByName('CHEC_YN').AsString := '부적합'
      else
         FieldByName('CHEC_YN').AsString := '적합';
      Post;
   end;
end;

procedure TGE6101S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet3 do begin
      if (State in [dsEdit, dsInsert]) then Exit;

      case Button of
         nbDelete :
            if (FieldByName('StateFlag').AsString <> '추가') then begin
               Edit;
               FieldByName('StateFlag').AsString := '삭제';
               Post;
               Abort;
            end;
         nbRefresh : begin
            if (FieldByName('StateFlag').AsString = '삭제') then begin
               Edit;
               FieldByName('StateFlag').AsString := '';
               Post;
            end;
            Abort;
         end;
      end; { case end }
   end;
end;

function TGE6101S0.GetInsaNM(sID : string) : string;
begin
   with CDInsa do
   begin
      SQL.Clear;
      SQL.Text := ' select 	NM              '
                + '   from	GAINSAMT         '
                + '  where	ID = :I_ID       ';

      parameters.ParamByName('I_ID').Value := sID;
      Open;
      Result := FieldByName('NM').AsString;
      Close;
   end;
end;

procedure TGE6101S0.dbgdBomColExit(Sender: TObject);
var sAsset, sCd, sSub : string;

   function GetItemInfo : Boolean;
   begin
      Result := False;
       with CDSetItem do begin
          //ge2_d_03.sql gem_sel_GEMTCDIT_12:
          SQL.Clear;
          SQL.Text:= ' select A.MTR_NM_KOR    MTR_NM_KOR,     '
                   + '        A.MTR_NM_ENG2   MTR_NM_ENG2,    '
                   + '        A.SZ            SZ,             '
                   + '        A.UNT           UNT,            '
                   + '        A.UNT           CASE_UNT,       '
                   + '        A.SELF_PROD_CD  SELF_PROD_CD,   '
                   + '        A.FRM_CLS   FRM_CLS             '
                   + '  from  GEUSDSTT B, GEMTCDIT A          '
                   + '  where A.ASSET_CLS    = :I_ASSET_CLS   '
                   + '    and A.MTR_CD       = :I_MTR_CD      '
                   + '    and A.MTR_SUBCD    = :I_MTR_SUBCD   '
                   + '    and A.BUY_REQ_YN   = ''Y''          '
                   + '    and B.USE_DEPT_CD  = :I_USE_DEPT_CD '
//2005-01-15                   + '    and B.MANA_DEPT_CD = A.MGT_DEPT     '
                   + '    and B.ASSET_CLS    = A.ASSET_CLS    '
                   + '    and B.MTR_CD       = A.MTR_CD       '
                   + '    and B.MTR_SUBCD    = A.MTR_SUBCD    ';


         parameters.ParamByName('I_ASSET_CLS').Value   := sAsset;
         parameters.ParamByName('I_MTR_CD').Value      := sCd;
         parameters.ParamByName('I_MTR_SUBCD').Value   := sSub;
         parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;

         Filter   := 'SELF_PROD_CD <> ''Y''';
         Filtered := True;

         Open;
         Result := (RecordCount <= 0);
         CDSet3.FieldByName('ASSET_CLS').AsString  := sAsset;
         CDSet3.FieldByName('MTR_NM_KOR').AsString := FieldByName('MTR_NM_KOR').AsString;
         CDSet3.FieldByName('B_SZ').AsString       := FieldByName('SZ').AsString;
         CDSet3.FieldByName('B_UNT').AsString      := FieldByName('UNT').AsString;
         CDSet3.FieldByName('A_BASIC_USE').AsFloat := 0;
         Close;

         Filtered := False;
      end;
   end;

begin
   if (CDSet3.State = dsBrowse) then Exit;

   CDSetTmp.Clone(CDSet3);
   case dbgdBom.SelectedIndex of
      0..1 : begin
                sAsset := '1';
                if (CDSet3.FieldByName('MTR_SUBCD').AsString = '') then
                    CDSet3.FieldByName('MTR_SUBCD').AsString := '01';

                sCd  := CDSet3.FieldByName('MTR_CD').AsString;
                sSub := CDSet3.FieldByName('MTR_SUBCD').AsString;

                if CDSetTmp.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD',
                                   VarArrayOf([sAsset, sCd, sSub]), []) then
                   begin
                      MessageBox(Self.Handle, '같은 자료가 있습니다.',
                                 pMsgTitle, mb_IconWarning);
                      Abort;
                   end;

//         if GetItemInfo then begin
//            MessageBox(Self.Handle, '물품기본정보가 없습니다.', pMsgTitle, mb_IconWarning);
//            Abort;
//         end;
          end;
      9 : begin
         CDSet3.FieldByName('PER_NM').AsString :=
            GetInsaNM(CDSet3.FieldByName('AVAR_PERS').AsString);
      end;
   end; { case end }
end;

procedure TGE6101S0.dbgdChecColExit(Sender: TObject);
begin
   case dbgdChec.SelectedIndex of
      2 : begin
            if Not(CDSet4.State in [dsInsert, dsEdit]) then
               CDSet4.Edit;
            CDSet4.FieldByName('CHECER_NM').AsString :=
               GetInsaNM(CDSet4.FieldByName('CHECER_ID').AsString);
          end;
   end;
end;

procedure TGE6101S0.edtFromChange(Sender: TObject);
begin
   edtTo.Text := IntToStr(StrToIntDef(edtFrom.Text,0) + 100);
end;

procedure TGE6101S0.edtCDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   edtSubCD.Text := '01';
end;

procedure TGE6101S0.edtPlanKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (CDSet1.Active) then CDSet1.Edit;
end;

procedure TGE6101S0.N3Click(Sender: TObject);
var
   sID, sNM : string;
begin
   if (TWinControl(ActiveControl).Name = 'dbgdBom') then
      with CDSet3 do begin
         sID := FieldByName('AVAR_PERS').AsString;
         sNM := FieldByName('PER_NM').AsString;

         First;
         while not(EOF) do begin
            if (FieldByName('AVAR_PERS').AsString = '') then begin
               Edit;
               FieldByName('AVAR_PERS').AsString := sID;
               FieldByName('PER_NM').AsString    := sNM;
               Post;
            end;
            Next;
         end;
      end
   else
      with CDSet4 do begin
         sID := FieldByName('CHECER_ID').AsString;
         sNM := FieldByName('CHECER_NM').AsString;

         First;
         while not(EOF) do begin
            if (FieldByName('CHECER_ID').AsString = '') then begin
               Edit;
               FieldByName('CHECER_ID').AsString := sID;
               FieldByName('CHECER_NM').AsString := sNM;
               Post;
            end;
            Next;
         end;
      end;
end;

procedure TGE6101S0.dtpDateChange(Sender: TObject);
begin // 생산지시일 >> 생산일 변경하게
   dtpProd.Date := dtpDate.Date;

   IF bbtCancel.Enabled = False then
      edYear.Text := FormatDateTime('yyyy', dtpProd.Date);
end;

procedure TGE6101S0.edtCDChange(Sender: TObject);
begin
   edMtr.Text := edtCD.Text;
end;

procedure TGE6101S0.spb1Click(Sender: TObject);
begin
  if spb1.Caption = '생산지시번호' then begin
    spb1.Caption    := '생산지시기간';
    pnProd.Visible  := False;
    pnFr_To.Visible := True;
  end
  else begin
    spb1.Caption    := '생산지시번호';
    pnFr_To.Visible := False;
    pnProd.Visible  := True;
  end;
end;

procedure TGE6101S0.CDSet1AfterDelete(DataSet: TDataSet);
begin
   if (CDSet1.RecordCount > 0) then Exit;

   CDSet2.Close;
   CDSet3.Close;
   CDSet4.Close;
   bbtDelete.Enabled := False;
end;

procedure TGE6101S0.CDSet1AfterEdit(DataSet: TDataSet);
begin
   bbtSave.Enabled := True;
   if bbtInsert.Enabled then Panel3.Tag := 1; // 조회한다음의 수정일때
end;

procedure TGE6101S0.CDSet1AfterOpen(DataSet: TDataSet);
begin
   bbtPrint.Enabled  := True;
   bbtDelete.Enabled := True;
end;

procedure TGE6101S0.CDSet1BeforeClose(DataSet: TDataSet);
begin
   bbtPrint.Enabled  := False;
   bbtDelete.Enabled := False;
   bbtSave.Enabled   := False;
end;

procedure TGE6101S0.CDSet3AfterOpen(DataSet: TDataSet);
begin
   with CDSet3 do begin
      DisableControls;
      While not(EOF) do begin
         lbxQty.Items.Add(FieldByName('MTR_CD').AsString +
                          FieldByName('MTR_SUBCD').AsString + '=' +
                          FieldByName('QUAN').AsString + ';' +
                          FieldByName('LOSS_STCK').AsString + ';' +
                          FieldByName('GAR_STCK').AsString);
         Next;
      end;
      EnableControls
   end;
end;

procedure TGE6101S0.CDSet3BeforeClose(DataSet: TDataSet);
begin
   lbxQty.Clear;
   bbtSave.Enabled := False;
end;

procedure TGE6101S0.CDSet3BeforePost(DataSet: TDataSet);
begin
   if (CDSet3.FieldByName('MTR_NM_KOR').AsString = '') then begin
      MessageBox(Self.Handle, '해당 물품정보가 없습니다.', pMsgTitle, MB_ICONINFORMATION);
      Abort;
   end;
end;

procedure TGE6101S0.CDSet4NewRecord(DataSet: TDataSet);
begin

   DataSet.FieldByName('State_Flg').AsString := '추가';
end;

procedure TGE6101S0.CDSet4AfterEdit(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if (FieldByName('State_Flg').AsString = '') then
         FieldByName('State_Flg').AsString := '수정';
   end;
   CDSet1AfterEdit(DataSet);            
end;

procedure TGE6101S0.CDSet3AfterEdit(DataSet: TDataSet);
begin
   if (DataSet.FieldByName('StateFlag').AsString = '') then
      DataSet.FieldByName('StateFlag').AsString := '수정';
   CDSet1AfterEdit(DataSet);
end;

procedure TGE6101S0.CDSet3NewRecord(DataSet: TDataSet);
begin
   DataSet.FieldByName('StateFlag').AsString  := '추가';
end;

end.
