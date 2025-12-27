unit GB5150T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, Spin, RzPanel,
  Buttons, ExtCtrls, DB, ADODB;

type
  TGB5150S = class(TForm)
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    RzPanel1: TRzPanel;
    sedt_S_Y: TSpinEdit;
    sedt_S_M: TSpinEdit;
    Button1: TButton;
    Panel3: TPanel;
    BitBtn4: TBitBtn;
    Panel1: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    ADOQuery1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
  private
    { Private declarations }
    function  GetSysDate: String;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitLeft(aGrid: TAdvColumnGrid);
    procedure InitControl;
    procedure SetQuery(aQry: TAdoQuery; SUBMIT_YM: String);
    procedure DispQry(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);
    function CDToRIdx(TAX_CD: String): Integer;
    function RtnValue(Value: String): String;

  public
    { Public declarations }
  end;

var
  GB5150S: TGB5150S;

implementation

uses
   GBDMT, mUtils, GB5150B;

{$R *.dfm}


procedure TGB5150S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(2, aGrid.RowCount-aGrid.FixedRows);
   aGrid.Row := 2;
   aGrid.RowCount := 14;
end;

procedure TGB5150S.InitLeft(aGrid: TAdvColumnGrid);
begin
   with aGrid do
   begin
      cells[1,1]  := 'A50'; //'4)이자소득';
      cells[1,2]  := 'A60'; //'5)배당소득';
      cells[1,3]  := 'A30'; //'6)사업소득';
      cells[1,4]  := 'A10'; //'7)갑종근로소득';
      cells[1,5]  := 'A47'; //'8)연금소득';
      cells[1,6]  := 'A40'; //'9)기타소득';
      cells[1,7]  := 'A20'; //'10)갑종퇴직소득';
      cells[1,8]  := ''; //'11)외국인에게받은소득';
      cells[1,9]  := 'A80'; //'12)법인세법2제98조';
      cells[1,10] := ''; //'13)농업소득세';
      cells[1,11] := 'A70'; //'14)소득세법제119조';
      cells[1,12] := 'A90'; //'15)가감세액(조정액)';
      cells[1,13] := 'A99'; //'16)계';

      cells[2,1]  := ' 4) 이자소득';
      cells[2,2]  := ' 5) 배당소득';
      cells[2,3]  := ' 6) 사업소득';
      cells[2,4]  := ' 7) 갑종근로소득';
      cells[2,5]  := ' 8) 연금소득';
      cells[2,6]  := ' 9) 기타소득';
      cells[2,7]  := '10) 갑종퇴직소득';
      cells[2,8]  := '11) 외국인에게받은소득';
      cells[2,9]  := '12) 법인세법2제98조';
      cells[2,10] := '13) 농업소득세';
      cells[2,11] := '14) 소득세법제119조';
      cells[2,12] := '15) 가감세액(조정액)';
      cells[2,13] := '16) 계';

   end;

end;

procedure TGB5150S.InitControl;
begin
   InitGrid(AdvColumnGrid1);
   InitLeft(AdvColumnGrid1);

   sedt_S_Y.Text := Copy(GetSysDate,1,4);
   sedt_S_M.Text := Copy(GetSysDate,5,2);
end;

procedure TGB5150S.SetQuery(aQry: TAdoQuery; SUBMIT_YM: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear();
      Sql.Add(' SELECT SUBMIT_YM,                                                           ');
      Sql.Add('        MAX(PAY_YM)                            PAY_YM,                       ');
      Sql.Add('        TAX_CD,                                                              ');
      Sql.Add('        CONVERT(NUMERIC(16),SUM(PY_INCM_NM))                    PY_INCM_NM,  ');
      Sql.Add('        CONVERT(NUMERIC(16),SUM(PY_INCM_TAX))                   PY_INCM_TAX, ');
      Sql.Add('        SUM(PY_RES_TAX) PY_JTAX      ');
      Sql.Add('   FROM GBDUCTTAXD                                                           ');
      Sql.Add('  WHERE SUBMIT_YM = :SUBMIT_YM                                               ');
      Sql.Add('    AND TAX_CD IN (''A50'',''A60'',''A30'',                                  ');
      Sql.Add('                   ''A10'',''A47'',''A40'',                                  ');
      Sql.Add('                   ''A20'',''A80'',''A70'',                                  ');
      Sql.Add('                   ''A90'',''A99'')                                          ');
      Sql.Add(' GROUP BY SUBMIT_YM, TAX_CD                                                  ');
      Sql.Add(' ORDER BY SUBMIT_YM, TAX_CD                                                  ');

      Parameters.ParamByName('SUBMIT_YM').Value := SUBMIT_YM;

      Open;
   end;
end;

function TGB5150S.CDToRIdx(TAX_CD: String): Integer;
var
  i: Integer;
begin
   with AdvColumnGrid1 do
   begin
      for i:=1 to RowCount-1 do
      begin
         if AnsiCompareText(Trim(Cells[1,i]), Trim(TAX_CD)) = 0 then
         begin
            Result := i;
            exit;
         end;
      end;
   end;
end;

function TGB5150S.RtnValue(Value: String): String;
begin
   Result := Value;

   if Trim(Value) = '0' then
      Result := '';
end;

procedure TGB5150S.DispQry(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  row, i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   with aQry do
   begin
      First;
      for i:=0 to RecordCount-1 do
      begin
         row := CDToRIdx(Trim(FieldByName('TAX_CD').AsString));

         if row <= 0 then Continue;

         aGrid.Cells[0,row] := Trim(FieldByName('SUBMIT_YM').AsString);        // 신고년월
//         aGrid.Cells[1,row] := Trim(FieldByName('TAX_CD').AsString);         // 코드
//         aGrid.Cells[2,row] := Trim(FieldByName('').AsString);               // 소득구분
         aGrid.Cells[3,row] := RtnValue(IntToStr(FieldByName('PY_INCM_NM').AsInteger));  // 인원
         aGrid.Cells[4,row] := RtnValue(IntToStr(FieldByName('PY_INCM_TAX').AsInteger)); // 과세표준
         aGrid.Cells[5,row] := RtnValue(IntToStr(FieldByName('PY_JTAX').AsInteger));     // 주민세액
         aGrid.Cells[6,row] := Trim(FieldByName('PAY_YM').AsString);        // 귀속년월

         if (FieldByName('PY_INCM_NM').AsInteger +
             FieldByName('PY_INCM_TAX').AsInteger +
             FieldByName('PY_JTAX').AsInteger       ) > 0 then
            aGrid.Cells[7,row] := 'P';

         Next;
      end;
   end;
end;

function  TGB5150S.GetSysDate: String;
begin
   if GBDMS.CDSet_Sysdate.Active then
      GBDMS.CDSet_Sysdate.Close;
   GBDMS.CDSet_Sysdate.Open;
   Result := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGB5150S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5150S := nil;
   Action := caFree;
end;

procedure TGB5150S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB5150S.BitBtn5Click(Sender: TObject);
var
   FDate: String;
begin
   FDate := sedt_S_Y.Text + FormatFloat('00', sedt_S_M.Value);
   InitGrid(AdvColumnGrid1);
   InitLeft(AdvColumnGrid1);

   SetQuery(ADOQuery1, FDate);
   DispQry(ADOQuery1, AdvColumnGrid1);
end;

procedure TGB5150S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGB5150S.BitBtn4Click(Sender: TObject);
var
  i: Integer;
  TAX_CD: String;
  sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String;
  IsWrite: Boolean;
begin
   with AdvColumnGrid1 do
   begin
      if (Trim(Cells[0,1]) = '') then
      begin
         MessageDlg('출력대상이 존재하지 않습니다.', mtInformation, [mbOk], 0);
         exit;
      end;

      try
         Screen.Cursor := crHourGlass;

         if not Assigned(GB5150R) then
            GB5150R :=  TGB5150R.Create(Application);

         GetBizInfo(sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN);
         GB5150R.ClearQrControl;

         GB5150R.SetBizInfo(sBizNM, sAddr, sPresi, sPSSN, sBizNo, sPhone);
         GB5150R.SetPayDate(Trim(Cells[6,row]));
         GB5150R.SetDate(Trim(Cells[0,row]));

         IsWrite := False;

         for i:=0 to RowCount-1 do
         begin
            if AnsiCompareText(Trim(Cells[7,i+1]), 'P') = 0 then
            begin
               TAX_CD := Trim(Cells[1,i+1]);
               GB5150R.SetTaxValue(TAX_CD+'_INCM_NM',  FormatFloat('#,##0', StrToIntDef(Trim(Cells[3,i+1]),0)));
               GB5150R.SetTaxValue(TAX_CD+'_INCM_TAX', FormatFloat('#,##0', StrToIntDef(Trim(Cells[4,i+1]),0)));
               GB5150R.SetTaxValue(TAX_CD+'_JTAX',     FormatFloat('#,##0', StrToIntDef(Trim(Cells[5,i+1]),0)));

               if not IsWrite then
                  IsWrite := True;
            end;
         end;

         if IsWrite then
            GB5150R.SetStrAmt(StrToIntDef(Trim(Cells[5,RowCount-1]),0));

         GB5150R.QuickRep1.Preview;


      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGB5150S.GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID, sPSSN: String);
begin
   sBizNo := '';  sBizNM := '';  sPresi := '';  sAddr := '';  sPhone := '';  sTaxID := ''; sPSSN := '';
   with AdoQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT BIZSNO,  ');
      Sql.Add('        BIZSNM,  ');
      Sql.Add('        PRESI,   ');
      Sql.Add('        ADDR,    ');
      Sql.Add('        PHONE1,  ');
      Sql.Add('        PSSN,    ');
      Sql.Add('        TAXID    ');
      Sql.Add('   FROM CCSNUDHT ');

      Open;

      if RecordCount < 1 then exit;

      sBizNo := Trim(FieldByName('BIZSNO').AsString);
      sBizNM := Trim(FieldByName('BIZSNM').AsString);
      sPresi := Trim(FieldByName('PRESI').AsString);
      sAddr  := Trim(FieldByName('ADDR').AsString);
      sPhone := Trim(FieldByName('PHONE1').AsString);
      sTaxID := Trim(FieldByName('TAXID').AsString);
      sPSSN  := Trim(FieldByName('PSSN').AsString);
   end;

end;


end.
