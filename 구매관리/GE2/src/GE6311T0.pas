//--------------------------------------------------------------------------------//
//  Form Id     : GE6311S0
//  Description : 제제 출력관리 년 원료약품 내역서 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 4
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE6311T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, dialogs,
  StdCtrls, ExtCtrls, Grids, DBGrids, DBCtrls, Spin, Db, 
     Buttons, ComCtrls, variants,    
  ADODB;

type
  TGE6311S0 = class(TForm)
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    DS1: TDataSource;
    DS2: TDataSource;
    Panel2: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    btnSearch: TBitBtn;
    DBGrid2: TDBGrid;
    Splitter1: TSplitter;
    Panel3: TPanel;
    DBGrid1: TDBGrid;
    Panel4: TPanel;
    Label23: TLabel;
    stxQty: TStaticText;
    dtpDate: TDateTimePicker;
    Label5: TLabel;
    spdGo: TSpeedButton;
    edtCode: TEdit;
    edtSub: TEdit;
    DBGrid3: TDBGrid;
    dtpDateTo: TDateTimePicker;
    Label2: TLabel;
    CD1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet2NowDte: TStringField;
    CDSet2NowYYYYMM: TStringField;
    CDSet2InQty: TFloatField;
    CDSet2OutQty: TFloatField;
    CDSet2StckQty: TFloatField;
    CDSet2Quan: TFloatField;
    CDSet2ProdSum: TFloatField;
    CDSet2RealSum: TFloatField;
    CDSet2BackSum: TFloatField;
    CDSet3: TADOQuery;
    CDSet3NowDte: TStringField;
    CDSet3InQty: TFloatField;
    CDSet3OutQty: TFloatField;
    CDSet3StckQty: TFloatField;
    CDSet3Quan: TFloatField;
    CDSet3ProdSum: TFloatField;
    CDSet3RealSum: TFloatField;
    CDSet3BackSum: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSearchClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure spdGoClick(Sender: TObject);
    procedure edtCodeChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure CDSet1BeforeClose(DataSet: TDataSet);
    procedure btnPreviewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sRawFlg : string;
  end;

var
  GE6311S0: TGE6311S0;

implementation

uses
   GE6311B0, DBT0, GEWait, GEFunc, GE6312B0, DBT1, GEgValue;

{$R *.DFM}

procedure TGE6311S0.FormCreate(Sender: TObject);
begin
   dtpDate.Date   := Date;
   dtpDateTo.Date := Date;
end;

procedure TGE6311S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CD1.Close;

   Action   := caFree;
   GE6311S0 := nil;
end;

procedure TGE6311S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6311S0.btnSearchClick(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   with CD1 do begin
      Close;
      with SQL do begin
        Clear;
        ADD('select distinct                              ');
        ADD('	  A.ASSET_CLS        A_ASSET_CLS,                     ');
        ADD('	  A.PROD_CD          A_PROD_CD,                       ');
        ADD('	  A.PROD_MTR_SUBCD   A_PROD_MTR_SUBCD,                ');
        ADD('	  B.MTR_NM_KOR       B_MTR_NM_KOR,                    ');
        ADD('	  B.MGT_DEPT         B_MGT_DEPT,                      ');
        ADD('	  B.FRM_CLS          B_FRM_CLS,                       ');
        ADD('	  B.SZ               B_SZ,                            ');
        ADD('	  B.UNT              B_UNT                            ');
        ADD('from                                         ');
        ADD('	GEPDTSTT A, GEMTCDIT B               ');
        ADD('where                                        ');
        ADD('	A.PROD_RAW_FLG   = '''+sRawFlg+'''     ');	
        ADD('  and	A.PROD_DTE between '''+FormatDateTime('yyyy-mm-01', dtpDate.Date)+''' and '''+FormatDateTime('yyyy-mm-31', dtpDateTo.Date)+'''  ');
        ADD('  and   A.PROD_CD        like '''+edtCode.Text+''' + ''%''        ');
        ADD('  and   A.PROD_MTR_SUBCD like '''+edtSub.Text+''' + ''%''        ');
        ADD('  and	B.ASSET_CLS      = A.ASSET_CLS       ');
        ADD('  and	B.MTR_CD         = A.PROD_CD         ');
        ADD('  and	B.MTR_SUBCD      = A.PROD_MTR_SUBCD  ');
  {      ParamByName('PROD_RAW_FLG').Value := sRawFlg;
        ParamByName('DTE_F').Value        := FormatDateTime('yyyy-mm-01', dtpDate.Date);
        ParamByName('DTE_T').Value        := FormatDateTime('yyyy-mm-31', dtpDateTo.Date);
        ParamByName('MTR_CD').Value       := edtCode.Text + '%';
        ParamByName('MTR_SUBCD').Value    := edtSub.Text + '%';}
        end;
      Open;
      btnPrint.Enabled   := (RecordCount > 0);
      btnPreview.Enabled := btnPrint.Enabled;
   end;

   HideWait(Self);
end;

procedure TGE6311S0.spdGoClick(Sender: TObject);
begin
   if (edtSub.Text = '') then edtSub.Text := '01';

   if CD1.Active then
      CD1.Locate('A_PROD_CD;A_PROD_MTR_SUBCD', VarArrayOf([edtCode.Text, edtSub.Text]), []);
end;

procedure TGE6311S0.edtCodeChange(Sender: TObject);
begin
   edtSub.Text := '01';
end;

procedure TGE6311S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE6311S0.DS1DataChange(Sender: TObject; Field: TField);
var
   fStck : Real;
begin
  if sRawFlg = '1' then begin
  	DS2.DataSet := CDSet3;
    with CD1 do
      fStck := GetB_M_Stck(s_DeptCD, FieldByName('B_MGT_DEPT').AsString,
                           FieldByName('A_ASSET_CLS').AsString,
                           FieldByName('A_PROD_CD').AsString,
                           FieldByName('A_PROD_MTR_SUBCD').AsString,
                           FormatDateTime('yyyy-mm-00', dtpDate.Date));
    stxQty.Caption := FloatToStr(fStck);

    CDSet3.Close;
    with CDSet3.SQL do begin
    	Clear;
      ADD('select                                                          ');
      ADD('	 A.DTE					NowDte, ');
      ADD('	 isnull(A.PUTIN_SUM_QTY, 0)		InQty,  ');
      ADD('	 (A.TOUT_SUM_QTY - isnull(B.QUAN, 0))	OutQty, ');
      ADD('	 isnull(A.B_M_STCK_QTY, 0)			StckQty,');
      ADD('	 isnull(B.QUAN, 0)				Quan,   ');
      ADD('	 isnull(B.PROD_SUM, 0)			ProdSum,');
      ADD('	 isnull(B.REAL_PROD, 0)			RealSum,');
      ADD('	 isnull(B.BACK_STCK, 0)			BackSum ');
      ADD('from                                                  ');
      ADD('	GEUSDLDT A, GEPDTSTT B, GEPDTSTT C                               ');
      ADD('where                                                 ');
      ADD('				A.USE_DEPT_CD    = :USE_DEPT_CD                ');
      ADD('  and  A.DTE between :DTE_F and :DTE_T                ');
      ADD('  and	A.ASSET_CLS      = :ASSET_CLS                  ');
      ADD('  and	A.MTR_CD         = :MTR_CD                     ');
      ADD('  and	A.MTR_SUBCD      = :MTR_SUBCD                  ');
      ADD('  and	C.PROD_RAW_FLG   = :RAW_FLG                    ');
      ADD('  and	B.PROD_RAW_FLG   =* C.PROD_RAW_FLG                    ');
      ADD('  and	B.PROD_DTE       =* A.DTE                             ');
      ADD('  and	B.ASSET_CLS      =* A.ASSET_CLS                       ');
      ADD('  and	B.PROD_CD        =* A.MTR_CD                          ');
      ADD('  and	B.PROD_MTR_SUBCD =* A.MTR_SUBCD                       ');
      CDSet3.Parameters.ParamByName('RAW_FLG').Value     := '1';
      CDSet3.Parameters.ParamByName('ASSET_CLS').Value   := CD1.FieldByName('A_ASSET_CLS').AsString;
      CDSet3.Parameters.ParamByName('MTR_CD').Value      := CD1.FieldByName('A_PROD_CD').AsString;
      CDSet3.Parameters.ParamByName('MTR_SUBCD').Value   := CD1.FieldByName('A_PROD_MTR_SUBCD').AsString;
      CDSet3.Parameters.ParamByName('DTE_F').Value       := FormatDateTime('yyyy-mm-01', dtpdate.Date);
      CDSet3.Parameters.ParamByName('DTE_T').Value       := FormatDateTime('yyyy-mm-31', dtpdateTo.Date);
      CDSet3.Parameters.ParamByName('USE_DEPT_CD').Value := 'DGS'; //gsPHMAM;
    end;
    CDSet3.open;
  end else begin
   with CD1 do
      fStck := GetB_M_Stck(uInfo.s_DeptCd,
                           FieldByName('B_MGT_DEPT').AsString,
                           FieldByName('A_ASSET_CLS').AsString,
                           FieldByName('A_PROD_CD').AsString,
                           FieldByName('A_PROD_MTR_SUBCD').AsString,
                           FormatDateTime('yyyy-mm-00', dtpDate.Date));
   stxQty.Caption := FloatToStr(fStck);

   with CDSet2 do begin
      Close;
      with SQL do begin
      	Clear;
        ADD('select                                                           ');
        ADD('	A.DTE					NowDte,          ');
        ADD('	substring(A.DTE,1,7)			NowYYYYMM,       ');
        ADD('	isnull(A.PUTIN_SUM_QTY, 0)		InQty,                   ');
        ADD('	(isnull(A.TOUT_SUM_QTY, 0) - isnull(B.QUAN, 0))	OutQty,  ');
        ADD('	isnull(A.B_M_STCK_QTY, 0)			StckQty,         ');
        ADD('	isnull(B.QUAN, 0)				Quan,            ');
        ADD('	isnull(B.PROD_SUM, 0)			ProdSum,         ');
        ADD('	isnull(B.REAL_PROD, 0)			RealSum,         ');
        ADD('	isnull(B.BACK_STCK, 0)			BackSum          ');
        ADD('from                                                             ');
        ADD('	GEUSDLDT A, GEPDTSTT B, GEPDTSTT C                              ');
        ADD('where                                                            ');
        ADD('				A.USE_DEPT_CD    = :USE_DEPT_CD                 ');
        ADD('  and	A.DTE            between :DTE_F and '''+FormatDateTime('yyyy-mm-31', dtpDateTo.Date)+'''		 ');
        ADD('  and	A.ASSET_CLS      = :ASSET_CLS                   ');
        ADD('  and	A.MTR_CD         = :MTR_CD                      ');
        ADD('  and	A.MTR_SUBCD      = :MTR_SUBCD                   ');
        ADD('  and	C.PROD_RAW_FLG   = :RAW_FLG                     ');
        ADD('  and	B.PROD_RAW_FLG   =* C.PROD_RAW_FLG                     ');
        ADD('  and	B.PROD_DTE       =* A.DTE                              ');
        ADD('  and	B.ASSET_CLS      =* A.ASSET_CLS                        ');
        ADD('  and	B.PROD_CD        =* A.MTR_CD                           ');
        ADD('  and	B.PROD_MTR_SUBCD =* A.MTR_SUBCD                        ');
      end;
      Parameters.ParamByName('USE_DEPT_CD').Value := 'DGS';//}uInfo.s_DeptCd;
      Parameters.ParamByName('DTE_F').Value       := FormatDateTime('yyyy-mm-01', dtpDate.Date);
//      Parameters.ParamByName('DTE_T').Value       := FormatDateTime('yyyy-mm-31', dtpDateTo.Date);
      Parameters.ParamByName('ASSET_CLS').Value   := CD1.FieldByName('A_ASSET_CLS').AsString;
      Parameters.ParamByName('MTR_CD').Value      := CD1.FieldByName('A_PROD_CD').AsString;
      Parameters.ParamByName('MTR_SUBCD').Value   := CD1.FieldByName('A_PROD_MTR_SUBCD').AsString;
      Parameters.ParamByName('RAW_FLG').Value     := '2';
      Open;
    with CDSet2 do begin
//      Open;
      while not(EOF) do begin
        fStck := fStck + FieldByName('InQty').AsFloat
               - FieldByName('Quan').AsFloat - FieldByName('OutQty').AsFloat;
        Edit;
        FieldByName('StckQty').AsFloat := fStck;
        Post;
        Next;
      end;
    end;
   end; //CDSet2 end;
  end;// else end
end;

procedure TGE6311S0.CDSet1BeforeClose(DataSet: TDataSet);
begin
   btnPrint.Enabled   := False;
   btnPreview.Enabled := False;
end;

procedure TGE6311S0.btnPreviewClick(Sender: TObject);
var
  fStck: Real;
  sMTR_CD: String;
begin
  if (sRawFlg = '1') then begin
    //제재수불대장
//    ShowWait(1);
//    Application.ProcessMessages;
    GE6312R0 := TGE6312R0.Create(Self);
{    with GE6312R0, GE6312R0.EP1.SelectRPC.Params  do begin
      CDSet1.Close;
      ParamByName('RAW_FLG').Value        := sRawFlg;
      ParamByName('I_MTR_CD').Value       := Trim(edtCode.Text);
      ParamByName('I_MTR_SUBCD').Value    := edtSub.Text;
      ParamByName('DTE_F').Value          := FormatDateTime('yyyy-mm-01', dtpDate.Date);
      ParamByName('DTE_T').Value          := FormatDateTime('yyyy-mm-31', dtpDateTo.Date);
      ParamByName('USE_DEPT_CD').Value    := s_DeptCD;
      CDSet1.Open;
    end;
    HideWait;
    }
    
    GE6312R0.QRLabel4.Caption := '출력기간 : '
                               + FormatDateTime('yyyy-mm', dtpDate.Date)
                               + ' ~ '
                               + FormatDateTime('yyyy-mm', dtpDateTo.Date);
    if (TBitBtn(Sender).Name = 'btnPreview') then GE6312R0.QuickRep1.PreviewModal
                                             else GE6312R0.QuickRep1.Print;
    GE6312R0.Free;
  end
  else begin
    //원료수불현황
//    ShowWait(1);
//    Application.ProcessMessages;
    GE6311R0 := TGE6311R0.Create(Self);
  {
    with GE6311R0, CDS_1 do begin
      Close;
      Parameters.ParamByName('ASSET_CLS').Value := '1';
      Parameters.ParamByName('MTR_CD').Value    := Trim(edtCode.Text);
      Parameters.ParamByName('MTR_SUBCD').Value := edtSub.Text;
      Parameters.ParamByName('DTE_F').Value     := FormatDateTime('yyyy-mm-01', dtpdate.Date);
      Parameters.ParamByName('DTE_T').Value     := FormatDateTime('yyyy-mm-31', dtpdateTo.Date);
      Parameters.ParamByName('USE_DEPT').Value  := s_DeptCD;
      Open;
    //showmessage(inttostr(GE6311R0.CDSet1.recordcount));
      sMTR_CD := '';
      while not(EOF) do begin
        if sMTR_CD <> FieldByName('MTR_CD1').AsString Then begin
          sMTR_CD :=  FieldByName('MTR_CD1').AsString;
          fStck := 0;
          fStck := GetB_M_Stck(s_DeptCD,
                               FieldByName('MGT_DEPT').AsString,
                               '1',
                               FieldByName('MTR_CD1').AsString,
                               '01',
                               FormatDateTime('yyyy-mm-00', dtpDate.Date));
        end;
        fStck := fStck + FieldByName('InQty').AsFloat
               - FieldByName('Quan').AsFloat - FieldByName('OutQty').AsFloat;
        Edit;
        FieldByName('StckQty').AsFloat := fStck;
        Post;
        Next;
      end;
    end;
    }
{
    with GE6311R0, EP1.SelectRPC.Params, CDSet1 do begin
      Close;
      ParamByName('PROD_RAW_FLG').Value := sRawFlg;
      ParamByName('MTR_CD').Value       := edtCode.Text;
      ParamByName('MTR_SUBCD').Value    := edtSub.Text;
      ParamByName('DTE_F').Value        := FormatDateTime('yyyy-mm-01', dtpDate.Date);
      ParamByName('DTE_T').Value        := FormatDateTime('yyyy-mm-31', dtpDateTo.Date);
      ParamByName('USE_DEPT').Value     := s_DeptCD;
      Open;
    end;
}
    GE6311R0.QRLabel4.Caption := '출력기간 : '
                               + FormatDateTime('yyyy-mm', dtpDate.Date)
                               + ' ~ '
                               + FormatDateTime('yyyy-mm', dtpDateTo.Date);
    HideWait;
    if (TBitBtn(Sender).Name = 'btnPreview') then GE6311R0.QuickRep1.PreviewModal
                                              else GE6311R0.QuickRep1.Print;
    GE6311R0.Free;
  end;
end;

end.
