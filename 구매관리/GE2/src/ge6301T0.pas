{==============================================================================
   화일이름 : GE6301T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 재료수불 원장 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE6301T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Grids, DBGrids, Mask, DBCtrls, StdCtrls,
  ComCtrls, Buttons, ExtCtrls, variants,     ADODB, Dialogs;

type
  TGE6301S0 = class(TForm)
    Panel1: TPanel;
    bbtClose: TBitBtn;
    bbtPrint: TBitBtn;
    bbtPreview: TBitBtn;
    dsr2: TDataSource;
    Panel2: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    dtpFrom: TDateTimePicker;
    dtpTo: TDateTimePicker;
    DBGrid2: TDBGrid;
    dsr1: TDataSource;
    Label2: TLabel;
    edtCD: TEdit;
    edtSub: TEdit;
    spdGo: TSpeedButton;
    Splitter1: TSplitter;
    Bbt_Srch: TBitBtn;
    Panel3: TPanel;
    Panel4: TPanel;
    DBGrid1: TDBGrid;
    Label23: TLabel;
    stxQty: TStaticText;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet2AA_NO: TStringField;
    CDSet2AA_Dte: TStringField;
    CDSet2AA_Quan: TFloatField;
    CDSet2AA_LossSum: TFloatField;
    CDSet2AA_GarStck: TFloatField;
    CDSet2AA_ProdAsset: TStringField;
    CDSet2AA_ProdCd: TStringField;
    CDSet2AA_ProdSub: TStringField;
    CDSet2AA_RealProd: TFloatField;
    CDSet2AA_InQty: TFloatField;
    CDSet2OutQty: TFloatField;
    CDSet2AA_StckQty: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtPreviewClick(Sender: TObject);
    procedure bbtCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtCDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spdGoClick(Sender: TObject);
    procedure dsr1DataChange(Sender: TObject; Field: TField);
    procedure CDSet11AfterOpen(DataSet: TDataSet);
    procedure Bbt_SrchClick(Sender: TObject);
    procedure CDSet11BeforeClose(DataSet: TDataSet);
    procedure edtCDChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE6301S0: TGE6301S0;

implementation

uses
   DBT3, GE6301B0, GEFunc, GEWait, DBT0, DBT1;

{$R *.DFM}

procedure TGE6301S0.FormCreate(Sender: TObject);
begin
   dtpFrom.Date := Date;
   dtpTo.Date   := Date;
end;

procedure TGE6301S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE6301S0 := nil;
end;

procedure TGE6301S0.bbtCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6301S0.bbtPreviewClick(Sender: TObject);
begin
   GE6301R0 := TGE6301R0.Create(Self);
   GE6301R0.QRLabel4.Caption := '출력기간 : ' + FormatDateTime('yyyy-mm-dd', dtpFrom.Date) +
                                ' ~ ' + FormatDateTime('yyyy-mm-dd', dtpTo.Date);
   if (TBitBtn(Sender).Name = 'bbtPreview') then GE6301R0.QuickRep1.PreviewModal
                                            else GE6301R0.QuickRep1.Print;
   GE6301R0.Free;
end;

procedure TGE6301S0.edtCDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = vk_Return) then spdGoClick(Sender);
end;

procedure TGE6301S0.spdGoClick(Sender: TObject);
begin
   if (edtSub.Text = '') then edtSub.Text := '01';

   if  CDSet1.Active = False then Exit;

   CDSet1.Locate('A_RAW_MTR_CD;A_RAW_MTR_SUBCD',
                 VarArrayOf([edtCD.Text, edtSub.Text]), []);
end;

procedure TGE6301S0.dsr1DataChange(Sender: TObject; Field: TField);
var
   fStck : Real;
begin
   with CDSet1 do 
      fStck := GetB_M_Stck({'PHMAM',//}uInfo.s_DeptCd,
                           FieldByName('B_MGT_DEPT').AsString,
                           FieldByName('A_ASSET_CLS').AsString,
                           FieldByName('A_PROD_CD').AsString,
                           FieldByName('A_PROD_MTR_SUBCD').AsString,
                           FormatDateTime('yyyy-mm-00', dtpFrom.Date));
   stxQty.Caption := FloatToStr(fStck);

   CDSet2.Close;
   with CDSet2.sql do begin
   		Clear;
      ADD('select     AA.NO   AA_NO,                                                       ');
      ADD('	 AA.Dte      AA_Dte,                                                      ');
      ADD('	 isnull(AA.Quan, 0)    AA_Quan,                         ');
      ADD('	 isnull(AA.LossSum, 0) AA_LossSum,                      ');
      ADD('	 isnull(AA.GarStck, 0) AA_GarStck,                      ');
      ADD('	   AA.ProdAsset      AA_ProdAsset,                                          ');
      ADD('	   AA.ProdCd         AA_ProdCd,                                             ');
      ADD('	   AA.ProdSub        AA_ProdSub,                                            ');
      ADD('	 isnull(AA.RealProd, 0) AA_RealProd,                    ');
      ADD('	 convert(float, isnull(AA.InQty, 0))    AA_InQty,                       ');
      ADD('	 convert(float, isnull(AA.OutQty, 0))   OutQty,                         ');
      ADD('	 convert(float, isnull(AA.StckQty, 0))  AA_StckQty                      ');
      ADD('from                                                                    ');
      ADD('	(                                                               ');
      ADD('         SELECT ''3''              NO,                                  ');
      ADD('                B.PROD_DTE	   			Dte,                                 ');
      ADD('                A.QUAN             Quan,                                ');
      ADD('                A.LOSS_STCK        LossSum,                             ');
      ADD('                A.GAR_STCK         GarStck,                             ');
      ADD('                B.ASSET_CLS        ProdAsset,                           ');
      ADD('                B.PROD_ODR_CD      ProdCd,                              ');
      ADD('                B.PROD_ODR_SUBCD   ProdSub,                             ');
      ADD('     	        B.PLAN_STCK	   RealProd,                            ');
      ADD('	        			0		   InQty,                               ');
      ADD('     	        0		   OutQty,                              ');
      ADD('	        			0	 	   StckQty                              ');
      ADD('         FROM   GEPDTODT A, GEPDTORT B                                  ');
      ADD('         WHERE  A.ASSET_CLS     = :ASSET_CLS                            ');	
      ADD('         AND    A.RAW_MTR_CD    = :MTR_CD                               ');
      ADD('         AND    A.RAW_MTR_SUBCD = :MTR_SUBCD                            ');
      ADD('         AND    A.PROD_CLS      = B.PROD_CLS                            ');
      ADD('         AND    A.DEPT_CD       = B.DEPT_CD                             ');
      ADD('         AND    A.YR            = B.YR                                  ');
      ADD('         AND    A.SEQ           = B.SEQ                                 ');
      ADD('         AND    B.PROD_DTE BETWEEN :DTE_F and :DTE_T                    ');
      ADD('                                                                        ');
      ADD('	 union all                                                      ');
      ADD('                                                                        ');
      ADD('	 select ''1''             NO,                                     ');
      ADD('		A.PUTIN_DTE	Dte,                                    ');
      ADD('		0		Quan,                                   ');
      ADD('		0		LossSum,                                ');
      ADD('		0		GarStck,                                ');
      ADD('		''''		ProdAsset,                              ');
      ADD('		''''		ProdCd,                                 ');
      ADD('		''''		ProdSub,                                ');
      ADD('		0		RealProd,                               ');
      ADD('		B.QTY		InQty,                                  ');
      ADD('		0		OutQty,                                 ');	
      ADD('		0		StckQty                                 ');
      ADD('	 from                                                           ');
      ADD('		GEUSDICT A, GEUSDIDT B                                  ');
      ADD('	 where                                                          ');
      ADD('		A.PUTIN_DTE BETWEEN '''+FormatDateTime('yyyy-mm-dd', dtpFrom.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtpTo.Date)+'''                   ');
      ADD('	    and A.DEPT_CD   = '''+s_DeptCd+'''                                 ');
      ADD('	    and B.PUTIN_CLS = A.PUTIN_CLS                               ');
      ADD('	    and B.DEPT_CD   = A.DEPT_CD                                 ');
      ADD('	    and B.YR        = A.YR                                      ');
      ADD('	    and B.SEQ       = A.SEQ                                     ');
      ADD('	    and B.ASSET_CLS = '''+CDSet1.FieldByName('A_ASSET_CLS').AsString+'''                                ');
      ADD('	    and B.MTR_CD    = '''+CDSet1.FieldByName('A_PROD_CD').AsString+'''                                   ');
      ADD('	    and B.MTR_SUBCD = '''+CDSet1.FieldByName('A_PROD_MTR_SUBCD').AsString+'''                                ');
      ADD('                                                                        ');
      ADD('	 union all                                                      ');
      ADD('                                                                        ');
      ADD('         select ''2''             NO,                                     ');
      ADD('	        A.TOUT_DTE      Dte,                                    ');
      ADD('   	        0	        Quan,                                   ');
      ADD('	        0 	        LossSum,                                ');
      ADD('	        0		GarStck,                                ');
      ADD('	        ''''		ProdAsset,                              ');
      ADD('	        ''''		ProdCd,                                 ');
      ADD('	        ''''	        ProdSub,                                ');
      ADD('	        0	        RealProd,                               ');
      ADD('	        0	        InQty,                                  ');
      ADD('	        B.QTY		OutQty,                                 ');
      ADD('	        0		StckQty                                 ');
      ADD('         FROM   GEUSDOCT A, GEUSDODT B, GEMTCDIT C                      ');
      ADD('         WHERE  A.TOUT_CLS      = B.TOUT_CLS                            ');
      ADD('         AND    A.DEPT_CD       = B.DEPT_CD                             ');
      ADD('         AND    A.YR            = B.YR                                  ');
      ADD('         AND    A.SEQ           = B.SEQ                                 ');
      ADD('         AND    B.ASSET_CLS     = C.ASSET_CLS                           ');
      ADD('         AND    B.MTR_CD        = C.MTR_CD                              ');
      ADD('         AND    B.MTR_SUBCD     = C.MTR_SUBCD                           ');
      ADD('         AND    (C.SELF_PROD_CD is null or C.SELF_PROD_CD <> ''Y'')       ');
      ADD('         AND    A.DEPT_CD       = ''SVPHC''                               ');
      ADD('         AND    A.TOUT_CLS_CD   <> ''Z''                                  ');
      ADD('         AND    A.TOUT_DTE      BETWEEN '''+FormatDateTime('yyyy-mm-dd', dtpFrom.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtpTo.Date)+'''               ');
      ADD('         AND    B.ASSET_CLS     = '''+CDSet1.FieldByName('A_ASSET_CLS').AsString+'''                            ');
      ADD('	 		    and B.MTR_CD    = '''+CDSet1.FieldByName('A_PROD_CD').AsString+'''                                   ');
      ADD('	   		  and B.MTR_SUBCD = '''+CDSet1.FieldByName('A_PROD_MTR_SUBCD').AsString+'''                                ');
      ADD('	) AA                                                            ');
      ADD('ORDER BY AA.Dte, AA.NO                                                  ');
      CDSet2.Parameters.ParamByName('ASSET_CLS').Value := CDSet1.FieldByName('A_ASSET_CLS').AsString;
      CDSet2.Parameters.ParamByName('MTR_CD').Value    := CDSet1.FieldByName('A_PROD_CD').AsString;
      CDSet2.Parameters.ParamByName('MTR_SUBCD').Value := CDSet1.FieldByName('A_PROD_MTR_SUBCD').AsString;
      CDSet2.Parameters.ParamByName('DTE_F').Value     := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
      CDSet2.Parameters.ParamByName('DTE_T').Value     := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
//      CDSet2.Parameters.ParamByName('USE_DEPT').Value  := {'PHMAM';//}s_DeptCd;
//      showmessage(s_DeptCd);

   end;
	if Trim(s_DeptCd) = '' then exit;
   with CDSet2 do begin
      Open;
      while not(EOF) do begin
         fStck := fStck + FieldByName('AA_InQty').AsFloat -
                          FieldByName('AA_Quan').AsFloat -
                          FieldByName('OutQty').AsFloat;

         Edit;
         FieldByName('AA_StckQty').AsFloat := fStck;
         Post;
         Next;
      end;
   end;
end;

procedure TGE6301S0.CDSet11AfterOpen(DataSet: TDataSet);
begin
   bbtPrint.Enabled   := (CDSet1.RecordCount > 0);
   bbtPreview.Enabled := bbtPrint.Enabled;
end;

procedure TGE6301S0.Bbt_SrchClick(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   with CDSet1 do begin
      Close;
      with SQL do begin
      	Clear;
        ADD('select distinct                                   ');
        ADD('	   B.ASSET_CLS   A_ASSET_CLS,                    ');
        ADD('	   B.MTR_CD      A_PROD_CD,                      ');
        ADD('	   B.MTR_SUBCD   A_PROD_MTR_SUBCD,               ');
        ADD('	   B.MTR_NM_KOR  B_MTR_NM_KOR,                   ');
        ADD('	   B.MGT_DEPT    B_MGT_DEPT,                     ');
        ADD('	   B.SZ          B_SZ,                           ');
        ADD('	   C.UNT         C_UNT                           ');
        ADD('from                                                     ');
        ADD('       GEUSDLDT A, GEMTCDIT B, GEUSDSTT C                ');
        ADD('where                                                    ');
        ADD('        B.ASSET_CLS      = C.ASSET_CLS                   ');
        ADD('    and B.MTR_CD         = C.MTR_CD                      ');
        ADD('    and B.MTR_SUBCD      = C.MTR_SUBCD                   ');
        ADD('    and C.USE_DEPT_CD    = '''+uInfo.s_DeptCd+'''        ');
        ADD('    and B.ASSET_CLS      like ''1''                      ');
        ADD('    and B.MTR_CD         like '''+edtCD.Text+''' + ''%''        ');
        ADD('    and B.MTR_SUBCD      like '''+edtSub.Text+''' + ''%''       ');
        ADD('    and (B.SELF_PROD_CD <> ''Y'' or B.SELF_PROD_CD is null)     ');
        ADD('    and A.USE_DEPT_CD    = C.USE_DEPT_CD                 ');
//2005-01-15        ADD('    and A.MANA_DEPT_CD   = C.MANA_DEPT_CD                ');
        ADD('    and A.ASSET_CLS      = C.ASSET_CLS                   ');
        ADD('    and A.MTR_CD         = C.MTR_CD                      ');
        ADD('    and A.MTR_SUBCD      = C.MTR_SUBCD                   ');
        ADD('    and A.DTE            between '''+FormatDateTime('yyyy-mm-dd', dtpFrom.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', dtpTo.Date)+'''       ');
      end;
//			ParamByName('RAW_FLG').Value     := '2'; //원료
//      Parameters.ParamByName('ASSET_CLS').Value   := '1';
//      Parameters.ParamByName('USE_DEPT_CD').Value := {'PHMAM';//}uInfo.s_DeptCd;
{      CDSet1.Parameters.ParamByName('PROD_CD').Value     := edtCD.Text + '%';
      Parameters.ParamByName('SUBCD').Value       := edtSub.Text + '%';
      Parameters.ParamByName('DTE_F').Value       := FormatDateTime('yyyy-mm-dd', dtpFrom.Date);
      Parameters.ParamByName('DTE_T').Value       := FormatDateTime('yyyy-mm-dd', dtpTo.Date);
 }
      Open;
   end;

   HideWait(Self);
end;

procedure TGE6301S0.CDSet11BeforeClose(DataSet: TDataSet);
begin
   CDSet2.Close;
end;

procedure TGE6301S0.edtCDChange(Sender: TObject);
begin
   edtSub.Text := '01';
end;

end.

