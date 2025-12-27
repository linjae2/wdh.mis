{==============================================================================
   화일이름 : GE6307T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 출력관리 제제카드 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE6307T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Buttons,
  Db,     Grids, DBGrids, Mask, DBCtrls, StdCtrls,
  ComCtrls, ExtCtrls, Dialogs, variants,     ADODB;

type
  TGE6307S0 = class(TForm)
    Panel1: TPanel;
    bbtClose: TBitBtn;
    bbtPrint: TBitBtn;
    bbtPreview: TBitBtn;
    Panel2: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    dtpFrom: TDateTimePicker;
    dtpTo: TDateTimePicker;
    DBGrid2: TDBGrid;
    dsr2: TDataSource;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    edtCode: TEdit;
    edtSub: TEdit;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    dsr1: TDataSource;
    spdGo: TSpeedButton;
    BitBtn3: TBitBtn;
    Panel3: TPanel;
    DBGrid1: TDBGrid;
    Panel4: TPanel;
    Label23: TLabel;
    stxQty: TStaticText;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet2AA_Num1: TStringField;
    CDSet2AA_Num: TStringField;
    CDSet2AA_Dte: TStringField;
    CDSet2AA_PlanStck: TFloatField;
    CDSet2AA_LossStck: TFloatField;
    CDSet2AA_GarStck: TFloatField;
    CDSet2AA_BackStck: TFloatField;
    CDSet2AA_RealProd: TFloatField;
    CDSet2AA_Dept: TStringField;
    CDSet2AA_OutQty: TFloatField;
    CDSet2BB_DEPT_NM: TStringField;
    CDSet2StckQty: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtPreviewClick(Sender: TObject);
    procedure bbtCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtCodeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dsr1DataChange(Sender: TObject; Field: TField);
    procedure CDSet11BeforeClose(DataSet: TDataSet);
    procedure spdGoClick(Sender: TObject);
    procedure CDSet11AfterOpen(DataSet: TDataSet);
    procedure BitBtn3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE6307S0: TGE6307S0;

implementation

uses DBT3, GE6307B0, GEFunc, GEWait, DBT0, DBT1;

{$R *.DFM}

procedure TGE6307S0.FormCreate(Sender: TObject);
begin
   dtpFrom.Date := Date;
   dtpTo.Date   := Date;
end;

procedure TGE6307S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet1.Close;

   Action := caFree;
   GE6307S0 := nil;
end;

procedure TGE6307S0.bbtCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6307S0.bbtPreviewClick(Sender: TObject);
begin
   GE6307R0 := TGE6307R0.Create(Self);

   GE6307R0.QRLabel4.Caption := '출력기간 : '
                              + FormatDateTime('yyyy-mm-dd', dtpFrom.Date) + ' ~ '
                              + FormatDateTime('yyyy-mm-dd', dtpTo.Date);

   if (TBitBtn(Sender).Name = 'bbtPreview') then GE6307R0.QuickRep1.PreviewModal
                                            else GE6307R0.QuickRep1.Print;

   GE6307R0.Free;
end;

procedure TGE6307S0.edtCodeKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Return) then spdGoClick(Sender);
end;

procedure TGE6307S0.spdGoClick(Sender: TObject);
begin
   if (edtSub.Text = '') then edtSub.Text := '01';

   if CDSet1.Active then
      CDSet1.Locate('A_MTR_CD;A_MTR_SUBCD', VarArrayOf([edtCode.Text, edtSub.Text]), []);
end;

procedure TGE6307S0.dsr1DataChange(Sender: TObject; Field: TField);
var
   fStck : Real;
begin
   with CDSet1 do
      fStck := GetB_M_Stck({'PHMAM',//}uInfo.s_DeptCd,
                           FieldByName('A_MGT_DEPT').AsString,
                           FieldByName('A_ASSET_CLS').AsString,
                           FieldByName('A_MTR_CD').AsString,
                           FieldByName('A_MTR_SUBCD').AsString,
                           FormatDateTime('yyyy-mm-dd', (dtpFrom.Date - 1)));
   stxQty.Caption := FloatToStr(fStck);

   with CDSet2 do
   begin
      Close;
      with SQL do begin
      	Clear;
        ADD('select     AA.NUM1              AA_NUM1,                                                         ');
        ADD('	   				AA.NUM               AA_NUM,                                                          ');
        ADD('	 				  AA.Dte               AA_Dte,                                                          ');
        ADD('          	AA.PlanStck          AA_PlanStck,                                               ');
        ADD('          	AA.LossStck          AA_LossStck,                                               ');
        ADD('          	AA.GarStck           AA_GarStck,                                                ');
        ADD('          	AA.BackStck          AA_BackStck,                                               ');
        ADD('          	AA.RealProd          AA_RealProd,                                               ');
        ADD('          	AA.Dept              AA_Dept,                                                         ');
        ADD('          	AA.OutQty            AA_OutQty,                                                 ');
        ADD('          	BB.DEPT_NM           BB_DEPT_NM,                                                      ');
        ADD('	          convert(float, 0)	StckQty                                                      ');
        ADD('from                                                                                 ');
        ADD('	(select ''1''||PROD_CLS||''-''||DEPT_CD|| ''-'' || YR || ''-'' || convert(char, SEQ) NUM1,          ');
        ADD('		PROD_CLS || ''-'' || DEPT_CD || ''-'' || YR || ''-'' || convert(char, SEQ) NUM,           ');
        ADD('		PROD_DTE 		Dte,                                         ');
        ADD('		isnull(PLAN_STCK, 0)	PlanStck,                                    ');
        ADD('		isnull(LOSS_STCK, 0)	LossStck,                                    ');
        ADD('		isnull(GAR_STCK, 0)	GarStck,                                     ');
        ADD('		isnull(BACK_STCK, 0)	BackStck,                                    ');
        ADD('		isnull(REAL_PROD, 0)	RealProd,                                    ');
        ADD('		''''			Dept,                                        ');
        ADD('		0			OutQty                                       ');	
        ADD('	 from GEPDTORT                                                               ');
        ADD('	 where                                                                       ');
        ADD('		PROD_DTE between '''+FormatDateTime('yyyy-mm-dd', dtpFrom.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtpTo.Date)+'''                                   ');
        ADD('	    and ASSET_CLS      = '''+CDSet1.FieldByName('A_ASSET_CLS').AsString+'''                                          ');
        ADD('	    and PROD_ODR_CD    = '''+CDSet1.FieldByName('A_MTR_CD').AsString+'''                                             ');
        ADD('	    and PROD_ODR_SUBCD = '''+CDSet1.FieldByName('A_MTR_SUBCD').AsString+'''                                          ');
        ADD('                                                                                     ');
        ADD('	 union all                                                                   ');
        ADD('                                                                                     ');
        ADD('	 select ''2''||C.TOUT_CLS||''-''||C.DEPT_CD|| ''-'' || C.YR || ''-'' || convert(char, C.SEQ) Num1,  ');
        ADD('		C.TOUT_CLS || ''-'' || C.DEPT_CD || ''-'' || C.YR || ''-'' || convert(char, C.SEQ) Num,   ');
        ADD('		C.TOUT_DTE 	Dte,                                                 ');
        ADD('		0		PlanStck,                                            ');
        ADD('		0		LossStck,                                            ');
        ADD('		0		GarStck,                                             ');
        ADD('		0		BackStck,                                            ');
        ADD('		0		RealProd,                                            ');
        ADD('		C.RECE_DEPT_CD	Dept,                                                ');
        ADD('		isnull(D.QTY, 0)	OutQty                                       ');
        ADD('	 from                                                                        ');
        ADD('		GEUSDOCT C, GEUSDODT D                                               ');	
        ADD('	 where                                                                       ');
        ADD('		D.DEPT_CD   = '''+s_DeptCd+'''                                               ');
        ADD('	    and D.ASSET_CLS = '''+CDSet1.FieldByName('A_ASSET_CLS').AsString+'''                                             ');
        ADD('	    and D.MTR_CD    = '''+CDSet1.FieldByName('A_MTR_CD').AsString+'''                                                ');
        ADD('	    and D.MTR_SUBCD = '''+CDSet1.FieldByName('A_MTR_SUBCD').AsString+'''                                             ');
        ADD('	    and C.TOUT_DTE between '''+FormatDateTime('yyyy-mm-dd', dtpFrom.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtpTo.Date)+'''                                 ');
        ADD('	    and C.TOUT_CLS  = D.TOUT_CLS                                             ');
        ADD('	    and C.DEPT_CD   = D.DEPT_CD                                              ');
        ADD('	    and C.YR        = D.YR                                                   ');
        ADD('	    and C.SEQ       = D.SEQ                                                  ');
        ADD('	) AA, CCDEPART BB                                                            ');
        ADD('where                                                                                ');
        ADD('	BB.DEPT_CD =* AA.Dept                                                      ');
        ADD(' order by AA_Dte, AA_NUM1        ');
      end;
//    ParamByName('PROD_KND_CD').Value  := '1'; // 제제
{      ParamByName('ASSET_CLS').Value    := CDSet1.FieldByName('A_ASSET_CLS').AsString;
      ParamByName('MTR_CD').Value       := CDSet1.FieldByName('A_MTR_CD').AsString;
      ParamByName('MTR_SUBCD').Value    := CDSet1.FieldByName('A_MTR_SUBCD').AsString;
      ParamByName('DTE_F').Value        := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
      ParamByName('DTE_T').Value        := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
      }
//      ParamByName('DEPT_CD').Value      := {'PHMAM';//}uInfo.s_DeptCd; // 제제계
      Open;
//      IndexFieldNames := 'AA_Dte;AA_Num1';

      while not(EOF) do begin
         fStck := fStck + FieldByName('AA_RealProd').AsFloat -
                  FieldByName('AA_OutQty').AsFloat;

         Edit;
         FieldByName('StckQty').AsFloat := fStck;
         Post;

         Next;
      end;
      First;
   end;
end;

procedure TGE6307S0.CDSet11BeforeClose(DataSet: TDataSet);
begin
   CDSet2.Close;
   bbtPrint.Enabled   := False;
   bbtPreview.Enabled := False;
end;

procedure TGE6307S0.CDSet11AfterOpen(DataSet: TDataSet);
begin
   bbtPrint.Enabled   := (CDSet1.RecordCount > 0);
   bbtPreview.Enabled := bbtPrint.Enabled;
end;

procedure TGE6307S0.BitBtn3Click(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   CDSet1.Close;
   with CDSet1.SQL do begin
			Clear;
      ADD('select distinct                               ');
      ADD('	  A.ASSET_CLS       A_ASSET_CLS,                   ');
      ADD('	  A.MTR_CD          A_MTR_CD,                      ');
      ADD('	  A.MTR_SUBCD       A_MTR_SUBCD,                   ');
      ADD('	  A.MGT_DEPT        A_MGT_DEPT,                    ');
      ADD('		A.MTR_NM_KOR      A_MTR_NM_KOR,            ');
      ADD('		A.SZ              A_SZ,                    ');
      ADD('		B.UNT             B_UNT                    ');
      ADD('from                                          ');
      ADD('        GEMTCDIT A, GEUSDSTT B, GEPDTORT C    ');
      ADD('where                                         ');
      ADD('	C.ASSET_CLS      = ''1''         ');
      ADD('    and C.PROD_ODR_CD    like '''+edtCode.Text+''' + ''%''         ');
      ADD('    and C.PROD_ODR_SUBCD like '''+edtSub.Text+''' + ''%''      ');
      ADD('    and C.PROD_DTE between '''+FormatDateTime('yyyy-mm-dd', dtpFrom.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtpTo.Date)+'''  ');
      ADD('    and A.SELF_PROD_CD   = ''Y''      ');
      ADD('    and A.BUY_REQ_YN     = ''Y''                ');
      ADD('    and A.ASSET_CLS      = C.ASSET_CLS        ');
      ADD('    and A.MTR_CD         = C.PROD_ODR_CD      ');
      ADD('    and A.MTR_SUBCD      = C.PROD_ODR_SUBCD   ');
      ADD('    and B.USE_DEPT_CD    = '''+s_DeptCd+'''       ');
      ADD('    and B.ASSET_CLS      = C.ASSET_CLS        ');
      ADD('    and B.MTR_CD         = C.PROD_ODR_CD      ');
      ADD('    and B.MTR_SUBCD      = C.PROD_ODR_SUBCD   ');
//      ParamByName('ASSET_CLS').Value    := '1';
//      ParamByName('MTR_CD').Value       := edtCode.Text + '%';
//      ParamByName('MTR_SUBCD').Value    := edtSub.Text + '%';
//      ParamByName('SELF_PROD_CD').Value := 'Y';
//      ParamByName('USE_DEPT_CD').Value  := {'PHMAM';//}uInfo.s_DeptCd;
//      ParamByName('DTE_F').Value        := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
//      ParamByName('DTE_T').Value        := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
   end;
   CDSet1.Open;

   HideWait(Self);

   if CDSet1.RecordCount < 1 then
      begin
         Showmessage('자료가 없습니다, 확인 후 다시 하세요!!');
      end;
end;

end.

