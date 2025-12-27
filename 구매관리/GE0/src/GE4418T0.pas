//--------------------------------------------------------------------------------//
//  Form Id     : GE4412S0
//  Description : 품의번호 조회
//  Remark      : 기간에 따라 조회
//
//  Table       : 품의서 공통(GECNSTCT),
//                인사(GAINSAMT)
//
//  DATE        : 1999, 6, 23
//  AUTHOR      : 김 태훈
//--------------------------------------------------------------------------------//
unit GE4418T0;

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
   TGE4418S0 = class(TForm)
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
      DS_Bid: TDataSource;
      CDS_Bid: TADOQuery;
      CDS_BidCalBidNo: TStringField;
      CDS_Bidcalidnm: TStringField;
      CDS_BidA_BID_CLS: TStringField;
      CDS_BidA_DEPT_CD: TStringField;
      CDS_BidA_YR: TStringField;
      CDS_BidA_SEQ: TIntegerField;
      CDS_BidA_NAT_CLS: TStringField;
      CDS_BidA_WRK_DTE: TStringField;
      CDS_BidA_INS_PER: TStringField;
      CDS_BidA_TOT_MONY: TFloatField;
      CDS_BidA_PROC_END_CD: TStringField;
      CDS_BidA_PROC_END_DTE: TStringField;
      CDS_BidA_CNSLT_NO: TStringField;
      CDS_BidA_BUD_AGRE_NO: TStringField;
      CDS_BidA_BUD_AGRE_MONY: TFloatField;
      CDS_BidA_REM: TStringField;
      CDS_BidA_ID: TStringField;
      CDS_BidA_USER_DATE: TStringField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure CDS_Bid_1CalcFields(DataSet: TDataSet);
      procedure dbgd1TitleClick(Column: TColumn);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE4418S0: TGE4418S0;

implementation

uses GEFunc,
   DBT2,
   DBT0;

{$R *.DFM}

procedure TGE4418S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4418S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GE4418S0 := nil;
   Action := caFree;
end;

procedure TGE4418S0.FormShow(Sender: TObject);
begin
   DTP_F.Date := date;
   DTP_T.Date := date;
end;

procedure TGE4418S0.bbt_QueryClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   CDS_Bid.Active := False;
   with CDS_Bid.SQL do
      begin
         Clear;
         ADD('  select A.BID_CLS 	           A_BID_CLS, 	                              		');
         ADD('         A.DEPT_CD              A_DEPT_CD,                                     ');
         ADD('         A.YR                   A_YR,                                          ');
         ADD('         A.SEQ                  A_SEQ,                                         ');
         ADD('         A.NAT_CLS              A_NAT_CLS,                                     ');
         ADD('         A.WRK_DTE              A_WRK_DTE,                                     ');
         ADD('         convert(char, A.INS_PER)              A_INS_PER,                                     ');
         ADD('         A.TOT_MONY             A_TOT_MONY,                                    ');
         ADD('         A.PROC_END_CD          A_PROC_END_CD,                                 ');
         ADD('         A.PROC_END_DTE         A_PROC_END_DTE,                                ');
         ADD('         A.CNSLT_NO             A_CNSLT_NO,                                    ');
         ADD('         A.BUD_AGRE_NO          A_BUD_AGRE_NO,                                 ');
         ADD('         A.BUD_AGRE_MONY        A_BUD_AGRE_MONY,                               ');
         ADD('         A.REM                  A_REM,                                         ');
         ADD('         A.ID                   A_ID,                                          ');
         ADD('         A.USER_DATE            A_USER_DATE                                    ');
         ADD('  from   GEBIDDCT A                                                  				  ');
         ADD('  Where  A.WRK_DTE between ''' + DateToStr(DTP_F.Date) + ''' and ''' + DateToStr(DTP_T.Date) + '''	     ');
      end;
   CDS_Bid.Active := True;

   HideWait;

   if CDS_Bid.RecordCount < 1 then
      MessageDlg('해당되는 자료가 없습니다.', mtinformation, [mbYes], 0);
end;

procedure TGE4418S0.CDS_Bid_1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
      begin
         FieldByName('CalBidNo').Value := FieldByName('A_BID_CLS').AsString + '-'
            + FieldByName('A_DEPT_CD').AsString + '-'
            + FieldByName('A_YR').AsString + '-'
            + FieldByName('A_SEQ').AsString;

         FieldByName('CalIdNm').Value := FieldByName('A_ID').AsString;
      end;
end;

procedure TGE4418S0.dbgd1TitleClick(Column: TColumn);
begin
   //    CDS_BID.IndexFieldNames := Column.FieldName;
end;

end.
