unit GE5404T0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, ExtCtrls, ComCtrls, ShellAPI;

type
  TGE5404S0 = class(TForm)
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    Panel2: TPanel;
    Bbt_Excel: TBitBtn;
    Label7: TLabel;
    rdoKbn: TRadioGroup;
    Label4: TLabel;
    rdoSelect: TRadioGroup;
    edEM_DEPT_CD: TEdit;
    stxEM_DEPT_CD: TStaticText;
    Label5: TLabel;
    dtpDate: TDateTimePicker;
    Label8: TLabel;
    Label1: TLabel;
    rgDRUG_CLS: TRadioGroup;
    pnMtr: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    edtItemF: TEdit;
    edtItemT: TEdit;
    pnWard: TPanel;
    Label6: TLabel;
    cboWARD_CD: TComboBox;
    stxWARD_CD: TStaticText;
    Memo1: TMemo;
    procedure btnPreviewClick(Sender: TObject);
    procedure edEM_DEPT_CDChange(Sender: TObject);
    procedure edEM_DEPT_CDExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cboWARD_CDExit(Sender: TObject);
  private
    { Private declarations }
    procedure GetGeemdept;
  public
    { Public declarations }
  end;

var
  GE5404S0: TGE5404S0;

implementation

uses GE5404B0, GeFunc, GegValue, DBT0, DBT1;

{$R *.dfm}

procedure TGE5404S0.GetGeemdept;
begin
   cboWARD_CD.Items.Clear;

   with DM0.CDGee do begin
      parameters.ParamByName('I_EM_DEPT_CD').Value := edEM_DEPT_CD.Text;
      Open;
      while not(EOF) do begin
         cboWARD_CD.Items.Add(FieldByName('WARD_CD').AsString);
         Next;
      end;
      Close;
   end;
end;

procedure TGE5404S0.btnPreviewClick(Sender: TObject);
var
  sXLS : STring;
begin
  try
     try
        ShowWait(1);
        Application.ProcessMessages;

        GE5404R0 := TGE5404R0.Create(Application);
        GE5404R0.QuickRep1.PreviewInitialState := wsmaximized;

        with GE5404R0 do
        begin
          qrlblDTE.Caption := FormatDateTime('YYYY-MM-DD',dtpDate.Date);
          with CDSet1 do
          begin
             Close;
             SQL.Clear;
             SQL.Add(  ' select A.WARD_CD          WARD_CD                                                      '  );
             SQL.Add(  '     , D.DEPT_NM           DEPT_NM                                                      '  );
             SQL.Add(  '      ,A.MTR_CD            MTR_CD                                                       '  );
             SQL.Add(  '      ,C.MTR_NM_KOR        MTR_NM_KOR                                                   '  );
             SQL.Add(  '      ,C.SZ                SZ                                                           '  );
             SQL.Add(  '      ,B.UNT               UNT                                                          '  );
             SQL.Add(  '      ,A.B_M_STCK_QTY      STCK_QTY                                                     '  );
             SQL.Add(  '      ,(C.LST_PRC / isnull(B.CONV_QTY,1) )  LST_PRC                                     '  );
             SQL.Add(  '      ,A.B_M_STCK_QTY * (C.LST_PRC / isnull(B.CONV_QTY,1) )  STCK_MONY                  '  );
             SQL.Add(  '  from GEEMMLDT  A            /*비상약품일통계*/                                        '  );
             SQL.Add(  '      ,GEUSDSTT  B                                                                      '  );
             SQL.Add(  '      ,GEMTCDIT  C                                                                      '  );
             SQL.Add(  '      ,CCDEPART D                                                                       '  );
             SQL.Add(  ' where A.USE_DEPT_CD = ''' + edEM_DEPT_CD.Text + '''                                    '  );      (*관리부서*)
             SQL.Add(  '   and A.WARD_CD     like isnull(rtrim(''' + cboWARD_CD.Text + '''), A.WARD_CD)         '  );      (*사용부서(병동)*)
             SQL.Add(  '   and D.DEPT_CD      = A.WARD_CD                                                       '  );
             SQL.Add(  '   and A.DTE = (select max(DTE)                                                         '  );
             SQL.Add(  '                from GEEMMLDT B                                                         '  );
             SQL.Add(  '               where B.USE_DEPT_CD = A.USE_DEPT_CD                                      '  );
             SQL.Add(  '                 and B.WARD_CD     = A.WARD_CD                                          '  );
             SQL.Add(  '                 and B.ASSET_CLS   = A.ASSET_CLS                                        '  );
             SQL.Add(  '                 and B.MTR_CD      = A.MTR_CD                                           '  );
             SQL.Add(  '                 and B.MTR_SUBCD   = A.MTR_SUBCD                                        '  );
             SQL.Add(  '                 and B.DTE        <= ''' + FormatDateTime('YYYY-MM-DD', dtpDate.Date) + ''') ' ); 
             SQL.Add(  '   and B.USE_DEPT_CD  = A.WARD_CD                                                       '  );
//2005-01-15            + '   and B.MANA_DEPT_CD = ''' + gsPHM + '''                                               '
             SQL.Add(  '   and B.ASSET_CLS   = A.ASSET_CLS                                                      '  );
             SQL.Add(  '   and B.MTR_CD      = A.MTR_CD                                                         '  );
             SQL.Add(  '   and B.MTR_SUBCD   = A.MTR_SUBCD                                                      '  );
             SQL.Add(  '   and C.ASSET_CLS   = A.ASSET_CLS                                                      '  );
             SQL.Add(  '   and C.MTR_CD      = A.MTR_CD                                                         '  );
             SQL.Add(  '   and C.MTR_SUBCD   = A.MTR_SUBCD                                                      '  );
             SQL.Add(  '   and A.B_M_STCK_QTY <> 0                                                              '  );

             if rgDRUG_CLS.ItemIndex > 0 then
                SQL.Add( '   and C.DRUG_CLS = '''+ IntToStr(rgDRUG_CLS.ItemIndex) + '''' );

             if rdoSelect.ItemIndex = 0 then
                SQL.Add('  order by A.WARD_CD, A.MTR_CD ')
             else
                SQL.Add('  order by A.WARD_CD, C.MTR_NM_KOR ');
             Memo1.Text := Sql.Text;
             SqlWriter(CDSet1);
             Open;

             HideWait;

             if RecordCount < 1 then
               MessageDlg('자료가 없습니다.',mtInformation, [mbOk],0);

             if (RecordCount > 0) then
             begin
               if Sender = btnPreview then
                  QuickRep1.PreviewModal
               else if Sender = btnPrint then
                  QuickRep1.Print
               else if Sender = Bbt_Excel then
               begin
                  AddTitle(CDSet1);

                  sXLS := '병동비품현황';

                  PutData(CDSet1, sXLS);
                  if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                      ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
               end;

             end;
          end;
        end;

      except
      end;
   finally
      HideWait;
   end;
end;

procedure TGE5404S0.edEM_DEPT_CDChange(Sender: TObject);
begin
   stxEM_DEPT_CD.Caption := GetDeptNM(edEM_DEPT_CD.Text);

end;

procedure TGE5404S0.edEM_DEPT_CDExit(Sender: TObject);
begin
   GetGeemdept;
end;

procedure TGE5404S0.FormCreate(Sender: TObject);
begin
   edEM_DEPT_CD.Text := gsPHM;
   dtpDate.Date := Date;
end;

procedure TGE5404S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5404S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
//// 2008-10-02 (+) 종료후 재실행시 에러
   GE5404S0 := nil;
//////////////
end;

procedure TGE5404S0.cboWARD_CDExit(Sender: TObject);
begin
   stxWARD_CD.Caption := GetDeptNM(cboWARD_CD.Text);
end;

end.
