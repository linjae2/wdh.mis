//--------------------------------------------------------------------------------//
//  Form Id     : GE4412S0
//  Description : 품의번호 조회
//  Remark      : 기간에 따라 조회
//
//  Table       : 품의서 공통(GECNSTCT),
//
//  DATE        : 1999, 6, 23
//  AUTHOR      : 김 태훈
//--------------------------------------------------------------------------------//
unit GE4412T0;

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
   DBCtrls,
   Mask,
   ADODB;

type
   TGE4412S0 = class(TForm)
      Panel1: TPanel;
      bbt_Exit: TBitBtn;
      bbt_Query: TBitBtn;
      gbx_QueryCondition: TGroupBox;
      Label1: TLabel;
      Label3: TLabel;
      Label2: TLabel;
      DTP_F: TDateTimePicker;
      DTP_T: TDateTimePicker;
      stx_DeptNm: TStaticText;
      dbgd1: TDBGrid;
      DS_Cnslt: TDataSource;
      CDS_Cnslt: TADOQuery;
      CDS_CnsltCalCnsltNo: TStringField;
      CDS_Cnsltcalidnm: TStringField;
      CDS_CnsltA_MTR_CNT: TIntegerField;
      CDS_CnsltA_TOT_MONY: TFloatField;
      CDS_CnsltA_CNSLT_CLS: TStringField;
      CDS_CnsltA_DEPT_CD: TStringField;
      CDS_CnsltA_YR: TStringField;
      CDS_CnsltA_SEQ: TIntegerField;
      CDS_CnsltA_OCC_WRK_DTE: TStringField;
      CDS_CnsltA_EXP_NM: TStringField;
      CDS_CnsltA_PURPOSE: TStringField;
      CDS_CnsltA_REM: TStringField;
      CDS_CnsltA_BUY_REQ_CLS: TStringField;
      CDS_CnsltA_CONT_WAY_CD: TStringField;
      CDS_CnsltA_NAT_CLS: TStringField;
      CDS_CnsltA_CONT_END_CLS: TStringField;
      CDS_CnsltA_CNSLT_REG_CLS: TStringField;
      CDS_CnsltA_CONT_MTR_CNT: TStringField;
      CDS_CnsltA_BUY_REQ_DEPT: TStringField;
      CDS_CnsltA_ID: TStringField;
      CDS_CnsltA_USER_DATE: TStringField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure CDS_Cnslt1CalcFields(DataSet: TDataSet);
      procedure dbgd1TitleClick(Column: TColumn);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4412S0: TGE4412S0;

implementation

uses GEFunc,
   DBT2,
   DBT0;

{$R *.DFM}

procedure TGE4412S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4412S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GE4412S0 := nil;
   Action := caFree;
end;

procedure TGE4412S0.FormShow(Sender: TObject);
begin
   DTP_F.Date := date;
   DTP_T.Date := date;
end;

procedure TGE4412S0.bbt_QueryClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   CDS_Cnslt.Active := False;
   with CDS_Cnslt.SQL do
      begin
         Clear;
         ADD(' select  A.CNSLT_CLS       A_CNSLT_CLS, 	                                 ');
         ADD('	 A.DEPT_CD            A_DEPT_CD,                                 ');
         ADD('	 A.YR                 A_YR,                                      ');
         ADD('	 A.SEQ                A_SEQ,                                     ');
         ADD('	 A.OCC_WRK_DTE        A_OCC_WRK_DTE,                             ');
         ADD('	 A.EXP_NM             A_EXP_NM,                                  ');
         ADD('	 A.PURPOSE            A_PURPOSE,                                 ');
         ADD('	 A.REM                A_REM,                                     ');
         ADD('	 A.BUY_REQ_CLS        A_BUY_REQ_CLS,                             ');
         ADD('	 A.CONT_WAY_CD        A_CONT_WAY_CD,                             ');
         ADD('	 A.NAT_CLS            A_NAT_CLS,                                 ');
         ADD('	 A.TOT_MONY           A_TOT_MONY,                                ');
         ADD('	 A.MTR_CNT            A_MTR_CNT,                                 ');
         ADD('	 A.CONT_END_CLS       A_CONT_END_CLS,                            ');
         ADD('	 A.CNSLT_REG_CLS      A_CNSLT_REG_CLS,                           ');
         ADD('  convert(char, A.CONT_MTR_CNT)       A_CONT_MTR_CNT,                            ');
         ADD('  A.BUY_REQ_DEPT	      A_BUY_REQ_DEPT,	                    ');
         ADD('	 A.ID                 A_ID,                                      ');
         ADD('	 A.USER_DATE          A_USER_DATE                                ');
         ADD('   from                                                          ');
         ADD('	GECNSTCT A                                               ');
         ADD('                                                                 ');
         ADD('  Where                                                          ');
         ADD('        A.OCC_WRK_DTE between :OW_DTE_F and :OW_DTE_T            ');
         CDS_Cnslt.Parameters.ParamByName('OW_DTE_F').value := FormatDateTime('YYYY-MM-DD', DTP_F.Date);
         CDS_Cnslt.Parameters.ParamByName('OW_DTE_T').value := FormatDateTime('YYYY-MM-DD', DTP_T.Date);
      end;
   CDS_Cnslt.Active := True;

   HideWait;

   if CDS_Cnslt.RecordCount < 1 then
      MessageDlg('해당되는 자료가 없습니다.', mtinformation, [mbYes], 0);
end;

procedure TGE4412S0.CDS_Cnslt1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
      begin
         FieldByName('CalCnsltNo').Value := FieldByName('A_CNSLT_CLS').AsString + '-'
            + FieldByName('A_DEPT_CD').AsString + '-'
            + FieldByName('A_YR').AsString + '-'
            + FieldByName('A_SEQ').AsString;

         FieldByName('CalIdNm').Value := FieldByName('A_ID').AsString;
      end;
end;

procedure TGE4412S0.dbgd1TitleClick(Column: TColumn);
begin
   //    CDS_Cnslt.IndexFieldNames := Column.FieldName;
end;

end.
