unit GC2101T;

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
   TGC2101S = class(TForm)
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
    Label1: TLabel;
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
   GC2101S: TGC2101S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   gca_p_21;

{$R *.DFM}

procedure TGC2101S.BitBtnENDClick(Sender: TObject);
begin
   Close;
end;

procedure TGC2101S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC2101S := nil;
end;

procedure TGC2101S.FormShow(Sender: TObject);
var
   sCodeNm: string;
   iIndex: Integer;
begin
   //사업장 구분 콤보박스 정보 설정
   iIndex := 0;
   combx_hospi.Items.Clear;
   combx_hospi.Items.Append('연결(전체)');
   with GCCmnDMS do
   begin
      if not CDSet18.Active then
         CDSet18.Open;
      CDSet18.DisableControls;
      CDSet18.First;
      while not (CDSet18.Eof) do                  //사업장 콤보박스에 정보
      begin
         sCodeNm := StrPAD(CDSet18.FieldByName('CODNAME').Value, 50, ' ', 'R')
            + CDSet18.FieldByName('CCD').Value;

         combx_hospi.Items.Append(sCodeNm);
         if (CDSet18.FieldByName('CCD').Value = gUserHospi) then
            iIndex := combx_hospi.Items.IndexOf(sCodeNm);
         CDSet18.Next;
      end;
      CDSet18.EnableControls;
   end;

   //  med_yr.Text := Copy(gSysDate,1,4);
   UpDown_Yr.Max := StrToInt(Copy(gSysDate, 1, 4));
   UpDown_Yr.Min := StrToInt(Copy(gSysDate, 1, 4)) - 1;
   UpDown_Yr.Position := StrToInt(Copy(gSysDate, 1, 4));

   combx_hospi.ItemIndex := iIndex;               //사업장 기본 -로그온 사용자 사업장
end;

procedure TGC2101S.bbt_yrClick(Sender: TObject);
var
   sKbn, sOerrMsg: string;
   rc: LongInt;
   ADOQuery1: TADOQuery;
begin
   if Sender = bbt_yr then
   begin
      if IDYES <> MessageBox(Self.Handle, '연말결산 작업을 실행하시겠습니까?', '연말결산작업 확인', MB_ICONWARNING + MB_YESNO + MB_DEFBUTTON2) then
      begin
         Exit;
      end;
   end;

   ShowWait(4);                                   //결산자료를 설정하고 있습니다.'
   Application.ProcessMessages;

   (* 월 가결산 및 년결산 *)
   if Sender = bbt_mm then
   begin
      sKbn := 'MM';
      ADOQuery1 := TADOQuery.Create(Self);
      ADOQuery1.Connection := GCCmnDMS.ADOConnection1;

      with ADOQuery1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT ACCT_CD      ACCT_CD     '
            + '   FROM GCMDSUMT                 '
            + '  WHERE FIS_YR =  ''' + IntToStr(StrToIntDef(med_yr.Text, 0) + 1) + ''''
            + '    AND HOSPI   LIKE  isnull( rtrim ( ''' + Trim(Copy(combx_hospi.Text, 51, 10)) + '''), ''%'' ) '
            + '    AND FIS_MONTH = ''00''       ';
         Open;

         if RecordCount > 0 then
         begin
            MessageDlg('당해년도 결산이 완료되었습니다.' + chr(13) +
               '자료를 생성할 수 없습니다.', mtConfirmation, [mbOK], 0);
//////// 2007.06.20 (+)
            HideWait;
///////////////////////////
            Abort;
         end;
      end;
      ADOQuery1.Free;
   end
   else
   begin
      sKbn := 'YR';
      {
            if med_yr.Text <> Copy(gSysDate,1,4) then
            begin
              MessageDlg('결산은 당해년도만 가능합니다.', mtConfirmation, [mbOK],0);
              HideWait;
              Abort;
            end;
      }
   end;

   (*서버위치 : gca_p_21_c.pas *)
   rc := gca_p_saveGCMDSUMT(med_yr.Text,
      Trim(Copy(combx_hospi.Text, 51, 10)),
      sKbn, Gauge, lbl_Msg);

   HideWait;                                      (*작업처리표시창 Free*)

   if rc <= 0 then
      MessageDlg('결산데이터 생성시 오류발생되었습니다.' + chr(13) +
         sOerrMsg + '오류번호 :' + intToStr(rc), mtWarning, [mbOK], 0)
   else
      MessageDlg('작업이 성공적으로 처리되었습니다.', mtInformation, [mbOK], 0);

end;

end.
