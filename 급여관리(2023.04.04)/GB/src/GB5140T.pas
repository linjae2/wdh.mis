unit GB5140T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, Spin, RzPanel,
  Buttons, ExtCtrls, DB, ADODB;

type
  TGB5140S = class(TForm)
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
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
  private
    { Private declarations }
    function  GetSysDate: String;
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitHeader(aGrid: TAdvColumnGrid);
    procedure InitControl;
    procedure SetQuery(aQry: TAdoQuery; SSUBMIT_YM, ESUBMIT_YM: String);
    procedure DispQry(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    procedure GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String);
  public
    { Public declarations }
  end;

var
  GB5140S: TGB5140S;

implementation

uses
   GBDMT, mUtils, GB5140B;

{$R *.dfm}

procedure TGB5140S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row := 1;
   aGrid.RowCount := 2;
end;

procedure TGB5140S.InitHeader(aGrid: TAdvColumnGrid);
begin
   with aGrid do
   begin
      Cells[0,0] := '½Å°í³â¿ù';
      MergeCells(0,0,1,2);

      Cells[1,0] := '±Ù·Î¼Òµæ';
      MergeCells(1,0,2,1);
      Cells[1,1] := '¼Òµæ¼¼';
      Cells[2,1] := '³óÆ¯¼¼';

      Cells[3,0] := 'ÅðÁ÷¼Òµæ';
      Cells[3,1] := '¼Òµæ¼¼';

      Cells[4,0] := '»ç¾÷¼Òµæ';
      MergeCells(4,0,2,1);
      Cells[4,1] := '¼Òµæ¼¼';
      Cells[5,1] := '³óÆ¯¼¼';

      Cells[6,0] := '±âÅ¸¼Òµæ';
      Cells[6,1] := '¼Òµæ¼¼';

      Cells[7,0] := 'ÀÌÀÚ¼Òµæ';
      MergeCells(7,0,2,1);
      Cells[7,1] := '¼Òµæ¼¼';
      Cells[8,1] := '³óÆ¯¼¼';

      Cells[9,0] := '¹è´ç¼Òµæ';
      MergeCells(9,0,2,1);
      Cells[9,1] := '¼Òµæ¼¼';
      Cells[10,1] := '³óÆ¯¼¼';

   end;

end;

procedure TGB5140S.InitControl;
begin
//   InitHeader(AdvColumnGrid1);
   InitGrid(AdvColumnGrid1);

   sedt_S_Y.Text := Copy(GetSysDate,1,4);
   sedt_S_M.Text := Copy(GetSysDate,5,2);
end;

procedure TGB5140S.SetQuery(aQry: TAdoQuery; SSUBMIT_YM, ESUBMIT_YM: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear();
      Sql.Clear;
      Sql.Add(' SELECT SUBMIT_YM,                                      ');
      Sql.Add('        TAX_CD,                                         ');
      Sql.Add('        MAX(REVERT_YM)    REVERT_YM,                    ');
      Sql.Add('        SUM(PY_INCM_TAX)  PY_INCM_TAX,                  ');
      Sql.Add('        SUM(PY_SFM_TAX)   PY_SFM_TAX                    ');
      Sql.Add('   FROM GBDUCTTAXD                                      ');
      Sql.Add('  WHERE SUBMIT_YM BETWEEN :SSUBMIT_YM AND :ESUBMIT_YM   ');
      Sql.Add('    AND TAX_CD IN (''A10'',''A20'',''A30'',             ');
      Sql.Add('                   ''A40'',''A50'',''A60'')             ');
      Sql.Add(' GROUP BY SUBMIT_YM, TAX_CD                             ');
      Sql.Add(' ORDER BY SUBMIT_YM, TAX_CD                             ');

      Parameters.ParamByName('SSUBMIT_YM').Value  := SSUBMIT_YM;
      Parameters.ParamByName('ESUBMIT_YM').Value := ESUBMIT_YM;
      Open;
   end;
end;
{
procedure TGB5140S.DispQry(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
   function RtnValue(Value: Integer): String;
   begin
      Result := IntToStr(Value);

      if Value <= 0 then
         Result := '';
   end;

   procedure SetGridValue(aGrid: TAdvColumnGrid;col,row: Integer; Value: String);
   begin
      aGrid.Cells[col, row] := Value;
   end;
var
  i, row: Integer;
  FDate: String;
begin
   if aQry.RecordCount < 1 then exit;

   FDate := '';
   row   := 1;

   with aQry do
   begin
      First;
      for i:=0 to RecordCount-1 do
      begin
         if AnsiCompareText(Trim(FieldByName('SUBMIT_YM').AsString), Trim(FDate)) <> 0 then
         begin
            FDate := Trim(FieldByName('SUBMIT_YM').AsString);

            aGrid.RowCount := aGrid.RowCount + 1;

            Inc(row);

            aGrid.Cells[0, row] := Copy(Trim(FieldByName('SUBMIT_YM').AsString),1,4) + '-' +
                       Copy(Trim(FieldByName('SUBMIT_YM').AsString),5,2);

         end;

         if Trim(FieldByName('TAX_CD').AsString) = 'A10' then  // 1,2
         begin
            SetGridValue(aGrid,1, row,RtnValue(FieldByName('PY_INCM_TAX').AsInteger));
            SetGridValue(aGrid,2, row,RtnValue(FieldByName('PY_SFM_TAX').AsInteger));
         end
         else if Trim(FieldByName('TAX_CD').AsString) = 'A20' then  // 3
         begin
            SetGridValue(aGrid,3, row,RtnValue(FieldByName('PY_INCM_TAX').AsInteger));
         end
         else if Trim(FieldByName('TAX_CD').AsString) = 'A30' then  // 4,5
         begin
            SetGridValue(aGrid,4, row,RtnValue(FieldByName('PY_INCM_TAX').AsInteger));
            SetGridValue(aGrid,5, row,RtnValue(FieldByName('PY_SFM_TAX').AsInteger));
         end
         else if Trim(FieldByName('TAX_CD').AsString) = 'A40' then  // 6
         begin
            SetGridValue(aGrid,6, row,RtnValue(FieldByName('PY_INCM_TAX').AsInteger));
         end
         else if Trim(FieldByName('TAX_CD').AsString) = 'A50' then  // 7,8
         begin
            SetGridValue(aGrid,7, row,RtnValue(FieldByName('PY_INCM_TAX').AsInteger));
            SetGridValue(aGrid,8, row,RtnValue(FieldByName('PY_SFM_TAX').AsInteger));
         end
         else if Trim(FieldByName('TAX_CD').AsString) = 'A60' then  // 9,10
         begin
            SetGridValue(aGrid,9,  row,RtnValue(FieldByName('PY_INCM_TAX').AsInteger));
            SetGridValue(aGrid,10, row,RtnValue(FieldByName('PY_SFM_TAX').AsInteger));
         end;

         Next;
      end;
   end;
end;
}

procedure TGB5140S.DispQry(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
   function RtnValue(Value: Integer): String;
   begin
      Result := IntToStr(Value);

      if Value <= 0 then
         Result := '';
   end;

   procedure RtnCDToDesc(CD: String; var sCode, sTitle: String);
   begin
      if AnsiCompareText(CD, 'A10') = 0 then  // ±Ù·Î¼Òµæ
      begin
         sCode  := '14';
         sTitle := '°©Á¾±Ù·Î¼Òµæ¼¼';
      end
      else if AnsiCompareText(CD, 'A20') = 0 then  // ÅðÁ÷¼Òµæ
      begin
         sCode := '21';
         sTitle := 'ÅðÁ÷¼Òµæ¼¼';
      end
      else if AnsiCompareText(CD, 'A30') = 0 then  // »ç¾÷¼Òµæ
      begin
         sCode := '13';
         sTitle := '»ç¾÷¼Òµæ¼¼';
      end
      else if AnsiCompareText(CD, 'A40') = 0 then  // ±âÅ¸¼Òµæ
      begin
         sCode := '16';
         sTitle := '±âÅ¸¼Òµæ¼¼';
      end
      else if AnsiCompareText(CD, 'A50') = 0 then  // ÀÌÀÚ¼Òµæ
      begin
         sCode := '11';
         sTitle := 'ÀÌÀÚ¼Òµæ¼¼';
      end
      else if AnsiCompareText(CD, 'A60') = 0 then  // ¹è´ç¼Òµæ
      begin
         sCode := '12';
         sTitle := '¹è´ç¼Òµæ¼¼';
      end;

   end;

var
  i       : Integer;
  FDate   : String;
  sCode,
  sTitle  : String;
begin
   if aQry.RecordCount < 1 then exit;

   with aQry do
   begin
      aGrid.RowCount := aQry.RecordCount+1;

      First;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[0,i+1] := Trim(aQry.FieldByName('SUBMIT_YM').AsString);
         aGrid.Cells[1,i+1] := Trim(aQry.FieldByName('TAX_CD').AsString);

         RtnCDToDesc(Trim(aQry.FieldByName('TAX_CD').AsString), sCode, sTitle);
         aGrid.Cells[2,i+1] := sTitle;
         aGrid.Cells[3,i+1] := RtnValue(aQry.FieldByName('PY_INCM_TAX').AsInteger);
         aGrid.Cells[4,i+1] := RtnValue(aQry.FieldByName('PY_SFM_TAX').AsInteger);
         aGrid.Cells[5,i+1] := sCode;
         aGrid.Cells[6,i+1] := Trim(aQry.FieldByName('REVERT_YM').AsString);

         Next;
      end;
   end;
end;


function  TGB5140S.GetSysDate: String;
begin
   if GBDMS.CDSet_Sysdate.Active then
      GBDMS.CDSet_Sysdate.Close;
   GBDMS.CDSet_Sysdate.Open;
   Result := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
end;

procedure TGB5140S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB5140S := nil;
   Action := caFree;
end;

procedure TGB5140S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGB5140S.BitBtn5Click(Sender: TObject);
var
   FDate: String;
begin
   FDate := sedt_S_Y.Text + FormatFloat('00', sedt_S_M.Value);
   InitGrid(AdvColumnGrid1);
   SetQuery(ADOQuery1, FDate, FDate);
   DispQry(ADOQuery1, AdvColumnGrid1);
end;

procedure TGB5140S.BitBtn4Click(Sender: TObject);
var
  END_CLS: Boolean;
  sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String;
begin
   with AdvColumnGrid1 do
   begin
      if (Trim(Cells[0,1]) = '') then
      begin
         MessageDlg('Ãâ·Â´ë»óÀÌ Á¸ÀçÇÏÁö ¾Ê½À´Ï´Ù.', mtInformation, [mbOk], 0);
         exit;
      end;

      if StrToIntDef(Trim(Cells[3, Row]),0) + StrToIntDef(Trim(Cells[4, Row]),0) <= 0 then
      begin
         MessageDlg('³³ºÎÇÒ ' + Trim(Cells[2, Row]) + '°¡ ¾ø½À´Ï´Ù.', mtInformation, [mbOk],0);
         exit;
      end;

      try
         Screen.Cursor := crHourGlass;

         if not Assigned(GB5140R) then
            GB5140R :=  TGB5140R.Create(Application);

         GetBizInfo(sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID);

         GB5140R.Disp_ReceptInfo(Trim(Cells[0, Row]),                       // SUBMIT_DT
                                 Trim(Cells[6, Row]),                       // REVERT_DT
                                 Trim(Cells[2, Row]),                                  // TITLE
                                 Trim(Cells[5, Row]),                                  // CODE
                                 sBizNM,                                               // BIZNM
                                 Copy(sBizNo,1,3)+'-'+Copy(sBizNo,4,2)+'-'+Copy(sBizNo,6,5),   // BIZNO
                                 sAddr,                                                // BIZADDR
                                 Copy(DeleteBar(Trim(Cells[0, Row])),1,4));            // YEAR

         GB5140R.Disp_AMT(FormatFloat('#,##0', StrToIntDef(Trim(Cells[3, Row]),0)),
                          FormatFloat('#,##0', StrToIntDef(Trim(Cells[4, Row]),0)),
                          FormatFloat('#,##0', StrToIntDef(Trim(Cells[3, Row]),0)+
                                               StrToIntDef(Trim(Cells[4, Row]),0)));



         GB5140R.QuickRep1.Preview;


      finally
         Screen.Cursor := crDefault;
      end;
   end;

end;


procedure TGB5140S.GetBizInfo(var sBizNo, sBizNM, sPresi, sAddr, sPhone, sTaxID: String);
begin
   sBizNo := '';  sBizNM := '';  sPresi := '';  sAddr := '';  sPhone := '';  sTaxID := '';
   with AdoQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT BIZSNO,  ');
      Sql.Add('        BIZSNM,  ');
      Sql.Add('        PRESI,   ');
      Sql.Add('        ADDR,    ');
      Sql.Add('        PHONE1,  ');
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
   end;

end;


procedure TGB5140S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

end.
