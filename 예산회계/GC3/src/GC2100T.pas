unit GC2100T;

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
   myDialogs,
   StdCtrls,
   Buttons,
   Mask,
   ExtCtrls,
   ADODB,
   Gauges,
   ComCtrls;

type
   TGC2100S = class(TForm)
      Panel1: TPanel;
      combx_hospi: TComboBox;
      Label5: TLabel;
      Label3: TLabel;
      med_yr: TMaskEdit;
      bbt_mm: TBitBtn;
      BitBtnEND: TBitBtn;
      bbt_yr: TBitBtn;
      Panel2: TPanel;
      Gauge: TGauge;
      Panel3: TPanel;
      lbl_Msg: TLabel;
      UpDown_Yr: TUpDown;
      procedure BitBtnENDClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_yrClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC2100S: TGC2100S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   gca_p_20;

{$R *.DFM}

procedure TGC2100S.BitBtnENDClick(Sender: TObject);
begin
     Close;
end;

procedure TGC2100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
     GC2100S := nil;
end;

procedure TGC2100S.FormShow(Sender: TObject);
var
   sCodeNm: string;
   iIndex: Integer;
begin
     //사업장 구분 콤보박스 정보 설정
     iIndex := 0;
     combx_hospi.Items.Clear;
     combx_hospi.Items.Append('연결(전체)');

     with GCCmnDMS do begin
          if not CDSet18.Active then
             CDSet18.Open;
          CDSet18.DisableControls;
          CDSet18.First;

          //사업장 콤보박스에 정보
          while not (CDSet18.Eof) do begin
                sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R') + CDSet18.FieldByName('CCD').Value;
                combx_hospi.Items.Append(sCodeNm);
                if (CDSet18.FieldByName('CCD').Value = gUserHospi) then
                   iIndex := combx_hospi.Items.IndexOf(sCodeNm);
                CDSet18.Next;
          end;

          CDSet18.EnableControls;
     end;

     UpDown_Yr.Max := StrToInt(Copy(gSysDate, 1, 4));
     UpDown_Yr.Min := StrToInt(Copy(gSysDate, 1, 4)) - 2;
     UpDown_Yr.Position := StrToInt(Copy(gSysDate, 1, 4));

     combx_hospi.ItemIndex := iIndex;               
end;

procedure TGC2100S.bbt_yrClick(Sender: TObject);
var
   sKbn, sOerrMsg: string;
   rc: LongInt;
   ADOQuery1: TADOQuery;
begin
     if Sender = bbt_yr then begin
        if IDYES <> MessageBox(Self.Handle, '연말결산 작업을 실행하시겠습니까?', '연말결산작업 확인', MB_ICONWARNING + MB_YESNO + MB_DEFBUTTON2) then begin
           Exit;
        end;
     end;

     ShowWait(4);                                   //결산자료를 설정하고 있습니다.'
     Application.ProcessMessages;

     (* 월 가결산 및 년결산 *)
     if Sender = bbt_mm then begin
        sKbn := 'MM';
        ADOQuery1 := TADOQuery.Create(Self);
        ADOQuery1.Connection := GCCmnDMS.ADOConnection1;

        with ADOQuery1 do begin
             Close;
             SQL.Clear;
             SQL.Text := ' SELECT ACCT_CD      ACCT_CD     '
                       + '   FROM GCSSSMNT                 '
                       + '  WHERE FIS_YR =  ''' + IntToStr(StrToIntDef(med_yr.Text, 0) + 1) + ''''
                       + '    AND HOSPI   LIKE  isnull( rtrim ( ''' + Trim(Copy(combx_hospi.Text, 51, 10)) + '''), ''%'' ) '
                       + '    AND FIS_MONTH = ''00''       ';
             Open;

             if RecordCount > 0 then begin
                MessageDlg('당해년도 결산이 완료되었습니다.' + #13 + '자료를 생성할 수 없습니다.', mtConfirmation, [mbOK], 0);
                Abort;
             end;
        end;

        ADOQuery1.Free;
     end

     else begin
          sKbn := 'YR';
     end;

     (*서버위치 : gca_p_20_c.pas (gca_p_23.pc) *)
     rc := gca_p_savegcsssmnt(med_yr.Text, Trim(Copy(combx_hospi.Text, 51, 10)), sKbn, Gauge, lbl_Msg);
     HideWait;

     if rc <= 0 then
        MessageDlg('결산데이터 생성시 오류발생되었습니다.' + #13 + sOerrMsg + '오류번호 :' + intToStr(rc), mtWarning, [mbOK], 0)
     else
         MessageDlg('작업이 성공적으로 처리되었습니다.', mtInformation, [mbOK], 0);
end;

end.
