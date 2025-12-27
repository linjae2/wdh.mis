unit GE5605T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TGE5605S0 = class(TForm)
    Bevel1: TBevel;
    Label4: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    dtpDateF: TDateTimePicker;
    edtDept: TEdit;
    stxDeptNM: TStaticText;
    cboAcct: TComboBox;
    Memo1: TMemo;
    stxAcct: TStaticText;
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure edtDeptExit(Sender: TObject);
    procedure edtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cboAcctChange(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5605S0: TGE5605S0;

implementation

uses DBT1,DBT0,GEFunc,GE5605B0,GegValue, DBT3;

{$R *.DFM}

procedure TGE5605S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE5605S0 := nil;

end;

procedure TGE5605S0.FormCreate(Sender: TObject);
begin
   dtpDateF.Date := Date;
   edtDept.Text  := s_DeptCD;
   stxDeptNM.Caption := s_DeptNM;
end;

procedure TGE5605S0.edtDeptExit(Sender: TObject);
begin
   stxDeptNM.Caption := GetDeptNm(edtDept.Text);
   Memo1.Lines.Clear;
   with DM3.CDAcctNM do begin
      Parameters.ParamByName('I_MGT_DEPT_CD').Value := gsPHM;
      Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
      Open;
      cboAcct.Clear;
      while not(EOF) do begin
         cboAcct.Items.Add(FieldByName('ACCT_CD').AsString);
         Memo1.Lines.Add(FieldByName('ACCT_NM').AsString);
         Next;
      end;
      Close;
   end;

end;

procedure TGE5605S0.edtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then stxDeptNM.Caption := GetDeptNm(edtDept.Text);

end;

procedure TGE5605S0.cboAcctChange(Sender: TObject);
begin
   if (cboAcct.Text <> '') then begin
      stxAcct.Caption := Memo1.Lines.Strings[cboAcct.Items.IndexOf(cboAcct.Text)];
   end else begin
      stxAcct.Caption := '';
   end;

end;

procedure TGE5605S0.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGE5605S0.btnPreviewClick(Sender: TObject);
begin
   Application.ProcessMessages;

   GE5605R0 := TGE5605R0.Create(Application);
   with GE5605R0 do begin
      with CDSet_MtrQry do
      begin
         SQL.Clear;
         SQL.Add( ' Select A.ASSET_CLS,        ');
         SQL.Add(            '	      A.MTR_CD,           ');
         SQL.Add(            '        A.MTR_SUBCD,        ');
         SQL.Add(            '        B.MTR_NM_ENG2,      ');
         SQL.Add(            '        B.MTR_NM_KOR,       ');
         SQL.Add(            '        B.SZ,               ');
         SQL.Add(            '        B.UNT,              ');
         SQL.Add(            '        B.ACCT_CD ,         ');
         SQL.Add(            '        ROUND(SUM(Isnull(C.TOUT_SUM_QTY,0))/  ');
         SQL.Add(            '                           count(distinct substring(C.DTE,1,7) ),0) MON_QTY  ');
         SQL.Add(            ' from	GEUSDSTT A, GEMTCDIT B, GEUSDLDT C  ');
         SQL.Add(            ' WHERE A.USE_DEPT_CD  = :I_USE_DEPT_CD    ');
         SQL.Add(            '   AND A.ASSET_CLS    = B.ASSET_CLS       ');
         SQL.Add(            '   AND A.MTR_CD       = B.MTR_CD          ');
         SQL.Add(            '   AND A.MTR_SUBCD    = B.MTR_SUBCD       ');
         SQL.Add(            '   AND B.MGT_DEPT     = '''+gsPHM+'''           ');
         if Trim(cboAcct.Text) <> '' then
         SQL.Add(            '   AND B.ACCT_CD      = Isnull(:I_ACCT_CD,B.ACCT_CD)  ');
         SQL.Add(            '   AND A.USE_DEPT_CD  = C.USE_DEPT_CD     ');
         SQL.Add(            '   AND A.ASSET_CLS    = C.ASSET_CLS       ');
         SQL.Add(            '   AND A.MTR_CD       = C.MTR_CD          ');
         SQL.Add(            '   AND A.MTR_SUBCD    = C.MTR_SUBCD       ');
         SQL.Add(            '   AND C.DTE = :DTE_F    ');
         SQL.Add(            ' GROUP BY A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, B.MTR_NM_ENG2, B.MTR_NM_KOR, B.SZ, B.ACCT_CD, B.UNT  ');
         SQL.Add(            ' Order By B.ACCT_CD,A.MTR_CD               ');
         Parameters.ParamByName('I_USE_DEPT_CD').Value  := edtDept.Text;
         if Trim(cboAcct.Text) <> '' then
         Parameters.ParamByName('I_ACCT_CD').Value      := cboAcct.Text;
         Parameters.ParamByName('DTE_F').Value    := DateToStr(IncMonth(dtpDateF.Date, -2));
         //Parameters.ParamByName('DTE_T').Value    := DateToStr(dtpDateF.Date);
      end;
      CDSet_MtrQry.Open;

      QRLb9.Caption  := stxDeptNM.Caption;
      QRLb10.Caption := FormatDateTime('YYYY-MM-DD', dtpDateF.Date);
      if cboAcct.Text = '' then QRLabel11.Caption := '전 체'
                           else QRLabel11.Caption := cboAcct.Text + ' '+ stxAcct.Caption;

      if (CDSet_MtrQry.RecordCount > 0) then begin
         if (TBitBtn(Sender).Name = 'btnPreview') then QuickRep1.PreviewModal
                                                  else QuickRep1.Print;
      end else
         MessageBox(Self.Handle, '해당 자료가 없습니다.', '월평균 사용량', mb_IconInformation);
   end;

   GE5605R0.Close;

end;

end.
