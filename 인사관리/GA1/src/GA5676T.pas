unit GA5676T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, NumEdit, ExtCtrls, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid,
  Buttons, ComCtrls, DB, ADODB, Gauges, ComObj, ShellAPI;

type
  TGA5676S = class(TForm)
    pnl_chkAll: TPanel;
    Panel3: TPanel;
    AdvCGrid: TAdvColumnGrid;
    Memo1: TMemo;
    pnlPerInfo: TPanel;
    Label5: TLabel;
    Shape1: TShape;
    nedt_late: TNumEdit;
    AdoQry: TADOQuery;
    Panel9: TPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    lblNm: TLabel;
    dtMonth: TDateTimePicker;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    edtName: TEdit;
    BitBtn1: TBitBtn;
    bb_OpenPage: TBitBtn;
    Panel5: TPanel;
    Panel6: TPanel;
    GroupBox2: TGroupBox;
    Panel7: TPanel;
    Label4: TLabel;
    chk_All: TCheckBox;
    BitBtn2: TBitBtn;
    Label7: TLabel;
    Label8: TLabel;
    dt_Apply: TDateTimePicker;
    Label9: TLabel;
    edtAllRemark: TEdit;
    Label3: TLabel;
    Shape3: TShape;
    nedt_e_early: TNumEdit;
    Label10: TLabel;
    Shape4: TShape;
    nedt_late_n: TNumEdit;
    Label6: TLabel;
    Shape2: TShape;
    nedt_T_n: TNumEdit;
    Label11: TLabel;
    nedt_C_Days: TNumEdit;
    Shape5: TShape;
    chk_n_regist: TCheckBox;
    Panel1: TPanel;
    GroupBox3: TGroupBox;
    Gauge1: TGauge;
    BitBtn3: TBitBtn;
    Label14: TLabel;
    Shape6: TShape;
    nedt_e_early_n: TNumEdit;
    r_s_late: TRadioButton;
    r_e_early: TRadioButton;
    BitBtn4: TBitBtn;
    BitBtn7: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn6Click(Sender: TObject);
    procedure bb_OpenPageClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AdvCGridCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure AdvCGridCellsChanged(Sender: TObject; R: TRect);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure chk_AllClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
  private
    { Private declarations }
    bSearchFlag: Boolean;

    procedure InitControl;

    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure SetQry_CommTime(aQry: TAdoQuery; aDestMM, aSearchStr: String);
    procedure Disp_CommTime(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure SetQry_GASPWRKTD(aQry: TAdoQuery; aDestMM, aSearchStr: String);
    procedure Disp_GASPWRKTD(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure UpdateQry(aQry: TAdoQuery; aGrid: TAdvColumnGrid; idx: Integer);

    procedure SaveData;
    procedure DispEdit(DispYN: Boolean);
    procedure Disp_Calc(aQry: TAdoQuery; aDestMM, aSearchStr: String);
    procedure Delete_MM(aQry: TAdoQuery; aDestMM, aSearchStr: String);
    function  Search_Gainsamt(aQry: TAdoQuery; aSearchStr: String): String;
    procedure GridToExcel_t(aGrid: TAdvColumnGrid);
  public
    { Public declarations }
  end;

var
  GA5676S: TGA5676S;

implementation

uses GADMCOT, mUtils, DateUtils, GA5676B;

{$R *.dfm}

procedure TGA5676S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5676S := nil;
   Action  := caFree;
end;

procedure TGA5676S.InitControl;
begin
   dtMonth.Date := IncMonth(StrToDate(Get_SYS_DATE),-1);
   edtName.Text := '';
   InitGrid(AdvCGrid);
   Gauge1.MinValue := 0;
   Gauge1.MaxValue := 0;
   Gauge1.Progress := 0;

{
   if AnsiCompareText(ExtractFileName(Application.ExeName), 'GA4.exe') = 0 then
   begin
      edtName.Text      := s_UserId;
      lblNM.Visible     := False;
      edtName.Visible   := False;
      Panel1.Visible    := False;
      GroupBox2.Visible := False;
      Panel2.Height     := 81;

      bb_OpenPage.Visible := False;

      AdvcGrid.Columns[0].Width := 0;
      AdvcGrid.Columns[1].Width := 0;
      AdvcGrid.Columns[6].Width := 0;
   end;
}

end;

procedure TGA5676S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1,aGrid.RowCount-1);
   aGrid.Row := 2;
end;

procedure TGA5676S.SetQry_CommTime(aQry: TAdoQuery; aDestMM, aSearchStr: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add( ' SELECT a.ID,                                                             ');
      Sql.Add( '        b.NM,                                                             ');
      Sql.Add( '        a.DTE,                                                            ');
      Sql.Add( '        a.OT_STM,                                                         ');
      Sql.Add( '        a.OT_ETM,                                                         ');
      Sql.Add( '        CASE WHEN RTRIM(c.holiday) IS NOT NULL THEN ''HO''                ');
      Sql.Add( '             WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 1 THEN ''SU'' ');
      Sql.Add( '             WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 7 THEN ''ST'' ');
      Sql.Add( '             WHEN RTRIM(d.CLS_CD) IS NOT NULL                 THEN ''SH'' ');
      Sql.Add( '             ELSE ''''    END  DateType,                                  ');
      Sql.Add( '        d.CLS_CD,                                                         ');
      Sql.Add( '        d.CLS_NM,                                                         ');
      Sql.Add( '        d.RSN_CD,                                                         ');
      Sql.Add( '        d.RSN_NM,                                                         ');
      Sql.Add( '        d.REM                                                             ');
      Sql.Add( '   FROM GASPWRKTJ a,                                                      ');
      Sql.Add( '        GAINSAMT  b,                                                      ');
      Sql.Add( '        jocs..coholymt c,                                                 ');
      Sql.Add( '        (                                                                 ');
      Sql.Add( '        SELECT b.ID,                                                      ');
      Sql.Add( '               b.DTE,                                                     ');
      Sql.Add( '               b.CLS_CD,                                                  ');
      Sql.Add( '               c.CODNAME CLS_NM,                                          ');
      Sql.Add( '               a.RSN_CD,                                                  ');
      Sql.Add( '               d.RSN_NM,                                                  ');
      Sql.Add( '               a.REM                                                      ');
      Sql.Add( '          FROM GAWRKSAT a,                                                ');
      Sql.Add( '               GAWRKSDT b,                                                ');
      Sql.Add( '               (SELECT CCD, CODNAME                                       ');
      Sql.Add( '                  FROM CCCODEST                                           ');
      Sql.Add( '                 WHERE CODEGUBN = ''003'') c,                             ');
      Sql.Add( '               GAVACCDT d                                                 ');
      Sql.Add( '         WHERE a.SDTE   = b.SDTE                                          ');
      Sql.Add( '           AND a.ID     = b.ID                                            ');
      Sql.Add( '           AND a.CLS_CD = b.CLS_CD                                        ');
      Sql.Add( '           AND a.CLS_CD = c.CCD                                           ');
      Sql.Add( '           AND a.CLS_CD = d.CLS_CD                                        ');
      Sql.Add( '           AND a.RSN_CD = d.RSN_CD                                        ');
      Sql.Add( '           AND SUBSTRING(b.DTE,1,6) = ''' + aDestMM + '''                 ');
      Sql.Add( '           AND LEN(a.ID) = 7 ) d                                          ');
      Sql.Add( '  WHERE a.ID = b.ID                                                       ');
      Sql.Add( '    AND a.DTE  *= CONVERT(VARCHAR(8), c.holiday, 112)                     ');
      Sql.Add( '    AND SUBSTRING(a.DTE,1,6) = ''' + aDestMM + '''                        ');
      Sql.Add( '    AND a.DTE  *= d.DTE                                                   ');
      Sql.Add( '    AND a.ID   *= d.ID                                                    ');

      if Trim(aSearchStr) <> '' then
      begin
         SQL.Add( '     AND (a.ID  LIKE :ID                     ' );
         SQL.Add( '          OR b.NM  LIKE :NM)                 ' );

         Parameters.ParamByName('ID').Value   := Trim(aSearchStr) + '%';
         Parameters.ParamByName('NM').Value   := Trim(aSearchStr) + '%';
      end;

      Sql.Add( ' ORDER BY a.ID, a.DTE                                                     ');

      Open;

   end;
end;

procedure TGA5676S.Disp_CommTime(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
const
  S_R_TIME     = '0830';
  E_R_TIME     = '1730';

  S_S_LATE_CD  = '06';
  S_E_EARLY_CD = '07';
var
  i: Integer;
  STime, ETime: String;
  b_s_late, b_e_early, b_n_late, b_n_early: Boolean;
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('조회할 자료가 없습니다. ', mtWarning, [mbOk], 0);
      exit;
   end;

   aGrid.RowCount := aQry.RecordCount + 1;
   with aQry do
   begin
      First;

      for i:=0 to RecordCount-1 do
      begin
         b_s_late      := False;
         b_e_early     := False;
         b_n_late      := False;
         b_n_early     := False;

         aGrid.Cells[0, i+1] := Trim(FieldByName('ID').AsString);
         aGrid.Cells[1, i+1] := Trim(FieldByName('NM').AsString);
         aGrid.Cells[2, i+1] := InsertBar(Trim(FieldByName('DTE').AsString));
         aGrid.Cells[3, i+1] := Trim(FieldByName('DateType').AsString);
         aGrid.Cells[4, i+1] := Trim(FieldByName('CLS_CD').AsString);
         aGrid.Cells[5, i+1] := Trim(FieldByName('CLS_NM').AsString)+ '-' +
                                Trim(FieldByName('RSN_NM').AsString);
         aGrid.Cells[6, i+1] := Trim(FieldByName('RSN_CD').AsString);
         aGrid.Cells[7, i+1] := Trim(FieldByName('RSN_NM').AsString);

         aGrid.Cells[8, i+1] := Trim(FieldByName('OT_STM').AsString);
         aGrid.Cells[9, i+1] := Trim(FieldByName('OT_ETM').AsString);

         aGrid.AddCheckBox(10, i+1, False, False);  // 지각
         aGrid.AddCheckBox(11, i+1, False, False);  // 지각카드미처리
         aGrid.AddCheckBox(12, i+1, False, False);  // 조퇴
         aGrid.AddCheckBox(13, i+1, False, False);  // 조퇴카드미처리

         STime := StringReplace(Trim(FieldByName('OT_STM').AsString), ':', '', [rfReplaceAll]);
         ETime := StringReplace(Trim(FieldByName('OT_ETM').AsString), ':', '', [rfReplaceAll]);

         if ( Trim(FieldByName('DateType').AsString) = '') OR             // '' 이거나 지각, 조퇴 항목일 경우
            ((Trim(FieldByName('DateType').AsString) = 'SH') and
              ((Trim(FieldByName('CLS_CD').AsString) = S_S_LATE_CD) OR
               (Trim(FieldByName('CLS_CD').AsString) = S_E_EARLY_CD))) then
         begin
            b_n_late     := (Trim(STime) = '-');
            b_n_early    := (Trim(ETime) = '-');

            b_s_late     := ((Trim(STime) <> '-') and (Trim(STime) > S_R_TIME)) OR
                            (Trim(FieldByName('CLS_CD').AsString) = S_S_LATE_CD);
            b_e_early    := ((Trim(ETime) <> '-') and (Trim(ETime) < E_R_TIME)) OR
                            (Trim(FieldByName('CLS_CD').AsString) = S_E_EARLY_CD);
         end;

         aGrid.SetCheckBoxState(10, i+1, b_s_late);
         aGrid.SetCheckBoxState(11, i+1, b_n_late);
         aGrid.SetCheckBoxState(12, i+1, b_e_early);
         aGrid.SetCheckBoxState(13, i+1, b_n_early);

         aGrid.Cells[14, i+1] := '';  // 비고
         aGrid.Cells[15, i+1] := 'I'; // 수정여부

         if Trim(aGrid.Cells[3, i+1]) = '' then
            aGrid.FontColors[2, i+1] := clBlack
         else if AnsiCompareText(Trim(aGrid.Cells[3, i+1]), 'ST') = 0 then
            aGrid.FontColors[2, i+1] := clBlue
         else if AnsiCompareText(Trim(aGrid.Cells[3, i+1]), 'SH') = 0 then
            aGrid.FontColors[2, i+1] := $0000E874
         else
            aGrid.FontColors[2, i+1] := clRed;

         Next;
      end;
   end;
end;

procedure TGA5676S.SetQry_GASPWRKTD(aQry: TAdoQuery; aDestMM, aSearchStr: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add( ' SELECT a.ID,                                                             ');
      Sql.Add( '        b.NM,                                                             ');
      Sql.Add( '        a.DTE,                                                            ');
      Sql.Add( '        a.OT_STM,                                                         ');
      Sql.Add( '        a.OT_ETM,                                                         ');
      Sql.Add( '        CASE WHEN RTRIM(c.holiday) IS NOT NULL THEN ''HO''                ');
      Sql.Add( '             WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 1 THEN ''SU'' ');
      Sql.Add( '             WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 7 THEN ''ST'' ');
      Sql.Add( '             WHEN RTRIM(d.CLS_CD) IS NOT NULL                 THEN ''SH'' ');
      Sql.Add( '             ELSE ''''    END  DateType,                                  ');
      Sql.Add( '        a.S_LATE_YN,                                                      ');
      Sql.Add( '        a.N_LATE_YN,                                                      ');
      Sql.Add( '        a.E_EARLY_YN,                                                     ');
      Sql.Add( '        a.N_EARLY_YN,                                                     ');
      Sql.Add( '        d.CLS_CD,                                                         ');
      Sql.Add( '        d.CLS_NM,                                                         ');
      Sql.Add( '        d.RSN_CD,                                                         ');
      Sql.Add( '        d.RSN_NM,                                                         ');
      Sql.Add( '        a.REMARK,                                                         ');
      Sql.Add( '        a.END_CLS                                                         ');
      Sql.Add( '   FROM GASPWRKTD a,                                                      ');
      Sql.Add( '        GAINSAMT  b,                                                      ');
      Sql.Add( '        jocs..coholymt c,                                                 ');
      Sql.Add( '        (                                                                 ');
      Sql.Add( '        SELECT b.ID,                                                      ');
      Sql.Add( '               b.DTE,                                                     ');
      Sql.Add( '               b.CLS_CD,                                                  ');
      Sql.Add( '               c.CODNAME CLS_NM,                                          ');
      Sql.Add( '               a.RSN_CD,                                                  ');
      Sql.Add( '               d.RSN_NM,                                                  ');
      Sql.Add( '               a.REM                                                      ');
      Sql.Add( '          FROM GAWRKSAT a,                                                ');
      Sql.Add( '               GAWRKSDT b,                                                ');
      Sql.Add( '               (SELECT CCD, CODNAME                                       ');
      Sql.Add( '                  FROM CCCODEST                                           ');
      Sql.Add( '                 WHERE CODEGUBN = ''003'') c,                             ');
      Sql.Add( '               GAVACCDT d                                                 ');
      Sql.Add( '         WHERE a.SDTE   = b.SDTE                                          ');
      Sql.Add( '           AND a.ID     = b.ID                                            ');
      Sql.Add( '           AND a.CLS_CD = b.CLS_CD                                        ');
      Sql.Add( '           AND a.CLS_CD = c.CCD                                           ');
      Sql.Add( '           AND a.CLS_CD = d.CLS_CD                                        ');
      Sql.Add( '           AND a.RSN_CD = d.RSN_CD                                        ');
      Sql.Add( '           AND SUBSTRING(b.DTE,1,6) = ''' + aDestMM + '''                 ');
      Sql.Add( '           AND LEN(a.ID) = 7 ) d                                          ');
      Sql.Add( '  WHERE a.ID = b.ID                                                       ');
      Sql.Add( '    AND a.DTE  *= CONVERT(VARCHAR(8), c.holiday, 112)                     ');
      Sql.Add( '    AND SUBSTRING(a.DTE,1,6) = ''' + aDestMM + '''                        ');
      Sql.Add( '    AND a.DTE  *= d.DTE                                                   ');
      Sql.Add( '    AND a.ID   *= d.ID                                                    ');

      if Trim(aSearchStr) <> '' then
      begin
         SQL.Add( '     AND (a.ID  LIKE :ID                     ' );
         SQL.Add( '          OR b.NM  LIKE :NM)                 ' );

         Parameters.ParamByName('ID').Value   := Trim(aSearchStr) + '%';
         Parameters.ParamByName('NM').Value   := Trim(aSearchStr) + '%';
      end;

      Sql.Add( ' ORDER BY a.ID, a.DTE                                                     ');

      Open;

   end;

end;

procedure TGA5676S.Disp_GASPWRKTD(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
  STime, ETime: String;
begin                                                                    
   if aQry.RecordCount < 1 then
   begin
      MessageDlg('조회할 자료가 없습니다. ', mtWarning, [mbOk], 0);
      exit;
   end;

   aGrid.RowCount := aQry.RecordCount + 1;
   with aQry do
   begin
      First;

      for i:=0 to RecordCount-1 do
      begin

         aGrid.Cells[0, i+1] := Trim(FieldByName('ID').AsString);
         aGrid.Cells[1, i+1] := Trim(FieldByName('NM').AsString);
         aGrid.Cells[2, i+1] := InsertBar(Trim(FieldByName('DTE').AsString));
         aGrid.Cells[3, i+1] := Trim(FieldByName('DateType').AsString);
         aGrid.Cells[4, i+1] := Trim(FieldByName('CLS_CD').AsString);
         aGrid.Cells[5, i+1] := Trim(FieldByName('CLS_NM').AsString)+ '-' +
                                Trim(FieldByName('RSN_NM').AsString);
         aGrid.Cells[6, i+1] := Trim(FieldByName('RSN_CD').AsString);
         aGrid.Cells[7, i+1] := Trim(FieldByName('RSN_NM').AsString);

         aGrid.Cells[8, i+1] := Trim(FieldByName('OT_STM').AsString);
         aGrid.Cells[9, i+1] := Trim(FieldByName('OT_ETM').AsString);

         aGrid.AddCheckBox(10, i+1, False, False);  // 지각
         aGrid.AddCheckBox(11, i+1, False, False);  // 자각카드미지참
         aGrid.AddCheckBox(12, i+1, False, False);  // 조퇴
         aGrid.AddCheckBox(13, i+1, False, False);  // 조퇴카드미지참

         STime := StringReplace(Trim(FieldByName('OT_STM').AsString), ':', '', [rfReplaceAll]);
         ETime := StringReplace(Trim(FieldByName('OT_ETM').AsString), ':', '', [rfReplaceAll]);


         aGrid.SetCheckBoxState(10, i+1, (Trim(FieldByName('S_LATE_YN').AsString)  = 'Y'));
         aGrid.SetCheckBoxState(11, i+1, (Trim(FieldByName('N_LATE_YN').AsString)  = 'Y'));
         aGrid.SetCheckBoxState(12, i+1, (Trim(FieldByName('E_EARLY_YN').AsString) = 'Y'));
         aGrid.SetCheckBoxState(13, i+1, (Trim(FieldByName('N_EARLY_YN').AsString) = 'Y'));

         aGrid.Cells[14, i+1] := Trim(FieldByName('REMARK').AsString);
         aGrid.Cells[15, i+1] := ''; // 수정여부
         aGrid.Cells[16, i+1] := Trim(FieldByName('END_CLS').AsString); // 수정여부

         if Trim(aGrid.Cells[3, i+1]) = '' then
            aGrid.FontColors[2, i+1] := clBlack
         else if AnsiCompareText(Trim(aGrid.Cells[3, i+1]), 'ST') = 0 then
            aGrid.FontColors[2, i+1] := clBlue
         else if AnsiCompareText(Trim(aGrid.Cells[3, i+1]), 'SH') = 0 then
            aGrid.FontColors[2, i+1] := $0000E874
         else
            aGrid.FontColors[2, i+1] := clRed;

         Next;
      end;
   end;
end;
{
procedure TGA5676S.InsertQry(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' INSERT INTO GASPWRKTD (ID,                                    ');
      Sql.Add('                        DTE,                                   ');
      Sql.Add('                        CLS_CD,                                ');
      Sql.Add('                        RSN_CD,                                ');
      Sql.Add('                        OT_STM,                                ');
      Sql.Add('                        OT_ETM,                                ');
      Sql.Add('                        S_LATE_YN,                             ');
      Sql.Add('                        E_EARLY_YN,                            ');
      Sql.Add('                        REGIST_YN,                             ');
      Sql.Add('                        REMARK,                                ');
      Sql.Add('                        END_CLS,                               ');
      Sql.Add('                        EDIT_DTE,                              ');
      Sql.Add('                        EDIT_ID)                               ');
      Sql.Add('               VALUES ( :ID,                                   ');
      Sql.Add('                        :DTE,                                  ');
      Sql.Add('                        :CLS_CD,                               ');
      Sql.Add('                        :RSN_CD,                               ');
      Sql.Add('                        :OT_STM,                               ');
      Sql.Add('                        :OT_ETM,                               ');
      Sql.Add('                        :S_LATE_YN,                            ');
      Sql.Add('                        :E_EARLY_YN,                           ');
      Sql.Add('                        :REGIST_YN,                            ');
      Sql.Add('                        :REMARK,                               ');
      Sql.Add('                        :END_CLS,                              ');
      Sql.Add('                         CONVERT(VARCHAR(10), GETDATE(), 112), ');
      Sql.Add('                        :EDIT_ID)                              ');
   end;
end;
}
procedure TGA5676S.UpdateQry(aQry: TAdoQuery; aGrid: TAdvColumnGrid; idx: Integer);
   function RtnBoolToStr(bValue: Boolean): String;
   begin
      if bValue then
         Result := 'Y'
      else
         Result := 'N';
   end;

var
  b_s_late, b_e_early, b_n_late, b_n_early: Boolean;
begin
   aGrid.GetCheckBoxState(10, idx+1, b_s_late );
   aGrid.GetCheckBoxState(11, idx+1, b_n_late);
   aGrid.GetCheckBoxState(12, idx+1, b_e_early );
   aGrid.GetCheckBoxState(13, idx+1, b_n_early );

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' IF NOT EXISTS (                                                                                           ');
      Sql.Add(' 	SELECT ID                                                                                               ');
      Sql.Add(' 	  FROM GASPWRKTD                                                                                        ');
      Sql.Add(' 	 WHERE ID  = ''' + Trim(AdvCGrid.Cells[0, idx+1]) + '''                                                 ');
      Sql.Add(' 	   AND DTE = ''' + StringReplace(Trim(AdvCGrid.Cells[2, idx+1]), '-', '', [rfReplaceAll])  + ''')       ');
      Sql.Add(' BEGIN                                                                                                     ');
      Sql.Add('   INSERT INTO GASPWRKTD (ID,                                                                              ');
      Sql.Add('                         DTE,                                                                              ');
      Sql.Add('                         CLS_CD,                                                                           ');
      Sql.Add('                         RSN_CD,                                                                           ');
      Sql.Add('                         OT_STM,                                                                           ');
      Sql.Add('                         OT_ETM,                                                                           ');
      Sql.Add('                         S_LATE_YN,                                                                        ');
      Sql.Add('                         N_LATE_YN,                                                                        ');
      Sql.Add('                         E_EARLY_YN,                                                                       ');
      Sql.Add('                         N_EARLY_YN,                                                                        ');
//      Sql.Add('                         REGIST_YN,                                                                        ');
      Sql.Add('                         REMARK,                                                                           ');
      Sql.Add('                         END_CLS,                                                                          ');
      Sql.Add('                         EDIT_DTE,                                                                         ');
      Sql.Add('                         EDIT_ID)                                                                          ');
      Sql.Add('                VALUES ( ''' + Trim(AdvCGrid.Cells[0, idx+1]) + ''',                                       ');
      Sql.Add('                         ''' + StringReplace(Trim(AdvCGrid.Cells[2, idx+1]),'-', '', [rfReplaceAll]) + ''',');
      Sql.Add('                         ''' + Trim(AdvCGrid.Cells[4, idx+1]) + ''',                                       ');
      Sql.Add('                         ''' + Trim(AdvCGrid.Cells[6, idx+1]) + ''',                                       ');
      Sql.Add('                         ''' + Trim(AdvCGrid.Cells[8, idx+1]) + ''',                                       ');
      Sql.Add('                         ''' + Trim(AdvCGrid.Cells[9, idx+1]) + ''',                                       ');
      Sql.Add('                         ''' + RtnBoolToStr(b_s_late)         + ''',                                       ');
      Sql.Add('                         ''' + RtnBoolToStr(b_n_late)         + ''',                                       ');
      Sql.Add('                         ''' + RtnBoolToStr(b_e_early)        + ''',                                       ');
      Sql.Add('                         ''' + RtnBoolToStr(b_n_early)        + ''',                                       ');
      Sql.Add('                         ''' + Trim(AdvCGrid.Cells[14, idx+1])+ ''',                                       ');
      Sql.Add('                         ''N'',                                                                            ');
      Sql.Add('                          CONVERT(VARCHAR(10), GETDATE(), 112),                                            ');
      Sql.Add('                         ''' + s_UserId + ''')                                                             ');
      Sql.Add('    RETURN                                                                                                 ');
      Sql.Add(' END                                                                                                       ');
      Sql.Add(' ELSE BEGIN                                                                                                ');
      Sql.Add('   UPDATE GASPWRKTD SET                                                                                    ');
      Sql.Add('       S_LATE_YN  = ''' + RtnBoolToStr(b_s_late)          + ''',                                           ');
      Sql.Add('       N_LATE_YN  = ''' + RtnBoolToStr(b_n_late)          + ''',                                           ');
      Sql.Add('       E_EARLY_YN = ''' + RtnBoolToStr(b_e_early)         + ''',                                           ');
      Sql.Add('       N_EARLY_YN  = ''' + RtnBoolToStr(b_n_early)         + ''',                                           ');
      Sql.Add('       REMARK     = ''' + Trim(AdvCGrid.Cells[14, idx+1]) + ''',                                           ');
      Sql.Add('       EDIT_DTE   = CONVERT(VARCHAR(10), GETDATE(), 112),                                                  ');
      Sql.Add('       EDIT_ID    = ''' + s_UserId + '''                                                                   ');
      Sql.Add('    WHERE ID    = ''' + Trim(AdvCGrid.Cells[0, idx+1])  + '''                                              ');
      Sql.Add('      AND DTE   = ''' + StringReplace(Trim(AdvCGrid.Cells[2, idx+1]), '-', '', [rfReplaceAll]) + '''       ');
      Sql.Add('    RETURN                                                                                                 ');
      Sql.Add(' END                                                                                                       ');
      Memo1.Lines.Text := aQry.Sql.Text;

      ExecSql;
   end;
end;


procedure TGA5676S.SaveData;
var
  i: Integer;
  iSavedData: Integer;
begin
   iSavedData := 0;
   Gauge1.Progress := 0;
   Gauge1.MaxValue := AdvCGrid.RowCount;
   Gauge1.Progress := 0;
   for i:=0 to AdvCGrid.RowCount-1 do
   begin
      if (Trim(AdvCGrid.Cells[15, i+1]) <> '') then
      begin
         UpdateQry(AdoQry, AdvCGrid, i);
         Inc(iSavedData);
      end;
      Gauge1.Progress := i+1;
   end;
   if iSavedData <= 0 then
      MessageDlg('변경된 데이터가 없습니다.', mtInformation, [mbOk], 0)
   else begin
      MessageDlg(Format('%d건의 데이터가 변경되었습니다.', [iSavedData]), mtInformation, [mbOk], 0);
      BitBtn5Click(nil);
   end;
end;

procedure TGA5676S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGA5676S.bb_OpenPageClick(Sender: TObject);
begin
   bSearchFlag := False;
   InitGrid(AdvCGrid);

   SetQry_CommTime(AdoQry, FormatDateTime('YYYYMM', dtMonth.Date), Trim(edtName.Text));
   Disp_CommTime(AdoQry, AdvCGrid);
end;

procedure TGA5676S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5676S.AdvCGridCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if (Trim(AdvCGrid.Cells[3, ARow]) = '')   OR
      (Trim(AdvCGrid.Cells[3, ARow]) = 'SH') then
      CanEdit := (ACol in [10,11,12,13,14]);
end;

procedure TGA5676S.AdvCGridCellsChanged(Sender: TObject; R: TRect);
var
  b_late, b_early, b_nregit: Boolean;
begin
  AdvCGrid.GetCheckBoxState(10, AdvCGrid.Row, b_late);
  AdvCGrid.GetCheckBoxState(11, AdvCGrid.Row, b_early);

   if Trim(AdvCGrid.Cells[15, AdvCGrid.Row]) = '' then
      AdvCGrid.Cells[15, AdvCGrid.Row] := 'U';
end;

procedure TGA5676S.BitBtn2Click(Sender: TObject);
begin
   SaveData;
end;

procedure TGA5676S.Disp_Calc(aQry: TAdoQuery; aDestMM, aSearchStr: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                                                                      ');
      Sql.Add('       SUM(CASE WHEN RTRIM(a.S_LATE_YN)  = ''Y'' THEN 1 ELSE 0 END) S_LATE,  ');
      Sql.Add('       SUM(CASE WHEN RTRIM(a.N_LATE_YN)  = ''Y'' THEN 1 ELSE 0 END) N_LATE,  ');
      Sql.Add('       SUM(CASE WHEN RTRIM(a.E_EARLY_YN) = ''Y'' THEN 1 ELSE 0 END) E_EARLY, ');
      Sql.Add('       SUM(CASE WHEN RTRIM(a.N_EARLY_YN) = ''Y'' THEN 1 ELSE 0 END) N_EARLY  ');
      Sql.Add('  FROM GASPWRKTD a,                                                          ');
      Sql.Add('       GAINSAMT  b                                                           ');
      Sql.Add(' WHERE SUBSTRING(a.DTE,1,6) = ''' + aDestMM + '''                            ');
      Sql.Add('   AND a.ID = b.ID                                                           ');

      if Trim(aSearchStr) <> '' then
      begin
         SQL.Add( '     AND (a.ID  LIKE :ID                     ' );
         SQL.Add( '          OR b.NM  LIKE :NM)                 ' );

         Parameters.ParamByName('ID').Value   := Trim(aSearchStr) + '%';
         Parameters.ParamByName('NM').Value   := Trim(aSearchStr) + '%';
      end;

      Sql.Add('GROUP BY SUBSTRING(a.DTE,1,6)                    ' );

      Open;

      nedt_late.Value       := 0;
      nedt_late_n.Value     := 0;
      nedt_e_early.Value    := 0;
      nedt_e_early_n.Value  := 0;
      nedt_T_n.Value        := 0;
      nedt_C_Days.Value     := 0;

      if RecordCount < 1 then
         exit;

      nedt_late.Value       := FieldByName('S_LATE').AsInteger;
      nedt_late_n.Value     := FieldByName('N_LATE').AsInteger;
      nedt_e_early.Value    := FieldByName('E_EARLY').AsInteger;
      nedt_e_early_n.Value  := FieldByName('N_EARLY').AsInteger;
      nedt_T_n.Value        := FieldByName('S_LATE').AsInteger  +
                               FieldByName('N_LATE').AsInteger  +
                               FieldByName('E_EARLY').AsInteger +
                               FieldByName('N_EARLY').AsInteger;

      nedt_C_Days.Value     := Trunc(nedt_T_n.Value / 3);

   end;

end;

procedure TGA5676S.Delete_MM(aQry: TAdoQuery; aDestMM, aSearchStr: String);
var
  tmpID: String;
begin
   if Trim(aSearchStr) <> '' then
   begin
      tmpID := Search_Gainsamt(aQry, aSearchStr);

      if Trim(tmpID) = '' then
      begin
         MessageDlg(Trim(aSearchStr) + ' 사원정보가 존재하지 않습니다. ', mtWarning, [mbOk], 0);
         exit;
      end;
   end;

   try
      with aQry do
      begin
         Close;
         Sql.Add(' DELETE FROM GASPWRKTD WHERE SUBSTRING(DTE,1,6) = ''' + aDestMM + '''');

         if Trim(aSearchStr) <> '' then
            Sql.Add( '   ADD ID = ''' + Trim(tmpID) + '''' );

         ExecSQL;
      end;
   except
      on E : Exception do
      begin
         MessageDlg('데이터 삭제하는데 오류가 발생했습니다.', mtError, [mbOk], 0);
         exit;
      end;
   end;
   MessageDlg('요청하신 데이터가 삭제되었습니다.', mtInformation, [mbOk], 0);
   BitBtn5Click(nil);
end;

function  TGA5676S.Search_Gainsamt(aQry: TAdoQuery; aSearchStr: String): String;
begin
   Result := '';

   if Trim(aSearchStr) = '' then exit;
   with aQry do
   begin
      Close;
      Sql.Add('SELECT ID FROM GAINSAMT ');

      if Trim(aSearchStr) <> '' then
      begin
         SQL.Add( '     WHERE (a.ID  LIKE :ID                   ' );
         SQL.Add( '          OR b.NM  LIKE :NM)                 ' );

         Parameters.ParamByName('ID').Value   := Trim(aSearchStr) + '%';
         Parameters.ParamByName('NM').Value   := Trim(aSearchStr) + '%';
      end;
   end;
end;


procedure TGA5676S.DispEdit(DispYN: Boolean);
begin
   pnl_chkAll.Visible := DispYN;
   if DispYN then
   begin
      dt_Apply.Date     := StrToDate(FormatDateTime('YYYY-MM-01', dtMonth.Date));
      dt_Apply.MaxDate  := EndOfTheMonth(StrToDate(FormatDateTime('YYYY-MM-01', dtMonth.Date)));
      dt_Apply.MinDate  := StrToDate(FormatDateTime('YYYY-MM-01', dtMonth.Date));
      edtAllRemark.Text := '';
   end;
end;

procedure TGA5676S.BitBtn5Click(Sender: TObject);
begin
   bSearchFlag := True;

   InitGrid(AdvCGrid);

   SetQry_GASPWRKTD(AdoQry, FormatDateTime('YYYYMM', dtMonth.Date), Trim(edtName.Text));
   Disp_GASPWRKTD(AdoQry, AdvCGrid);
   Disp_Calc(AdoQry, FormatDateTime('YYYYMM', dtMonth.Date), Trim(edtName.Text));
   Gauge1.Progress := 0;
end;

procedure TGA5676S.chk_AllClick(Sender: TObject);
begin
   DispEdit(chk_All.Checked);
end;

procedure TGA5676S.Button1Click(Sender: TObject);
var
  i: Integer;
  b_late, b_late_n, b_early, b_early_n, b_Edit: Boolean;
  aRemark: String;
begin
   for i:=0 to AdvCGrid.RowCount-1 do
   begin
      if Trim(AdvCGrid.Cells[16, i+1]) = 'Y' then
         Continue;

      if FormatDateTime('YYYYMMDD', dt_Apply.Date) = DeleteBar(Trim(AdvCGrid.Cells[2,i+1])) then
      begin

         b_Edit := False;

         AdvCGrid.GetCheckBoxState(10, i+1, b_late);
         AdvCGrid.GetCheckBoxState(11, i+1, b_late_n);

         AdvCGrid.GetCheckBoxState(12, i+1, b_early);
         AdvCGrid.GetCheckBoxState(13, i+1, b_early_n);

         aRemark := Trim(AdvCGrid.Cells[14, i+1]);

         if (r_s_late.Checked) and (b_late) then
         begin
            AdvCGrid.SetCheckBoxState(10, i+1, False);
            b_Edit := True;
         end;

         if (r_s_late.Checked) and (b_late_n) and (chk_n_regist.Checked) then
         begin
            AdvCGrid.SetCheckBoxState(11, i+1, False);
            b_Edit := True;
         end;

         if (r_e_early.Checked) and (b_early) then
         begin
            AdvCGrid.SetCheckBoxState(12, i+1, False);
            b_Edit := True;
         end;

         if (r_e_early.Checked) and (b_early_n) and (chk_n_regist.Checked) then
         begin
            AdvCGrid.SetCheckBoxState(13, i+1, False);
            b_Edit := True;
         end;

         if b_Edit then
         begin
           if Trim(aRemark) <> '' then
              aRemark := Trim(aRemark) + ', ';
           AdvCGrid.Cells[14, i+1] := aRemark + Trim(edtAllRemark.Text);

           if Trim(AdvCGrid.Cells[15, i+1]) = '' then
              AdvCGrid.Cells[15, i+1] := 'U';
         end;
      end;
   end;
end;

procedure TGA5676S.BitBtn3Click(Sender: TObject);
var
  aStr: String;
begin
   aStr := '해당월(' + FormatDateTime('YYYYMM', dtMonth.Date) + ')';

   if Trim(edtName.Text) = '' then
      aStr := aStr + '해당 사원의 ';

   aStr := aStr + ' 데이터를 삭제하시겠습니까? ';

   if MessageDlg(aStr, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      Delete_MM(AdoQry, FormatDateTime('YYYYMM', dtMonth.Date), Trim(edtName.Text));
end;

procedure TGA5676S.BitBtn1Click(Sender: TObject);
begin
   if (AdvCGrid.RowCount < 2) or (Trim(AdvCGrid.Cells[0, 1]) = '' ) then
   begin
      MessageDlg('변환할 대상이 없습니다. 조회 후 이용하세요', mtWarning, [mbOK], 0);
      exit;
   end;

   if not bSearchFlag then
   begin
      MessageDlg('변경된 내역을 저장 후 작업하세요.', mtWarning, [mbOK], 0);
      exit;
   end;

   GridToExcel1(AdvCGrid);
end;

procedure TGA5676S.GridToExcel_t(aGrid: TAdvColumnGrid);
var
  i, j,
  icol, irow,
  span, rowcnt : Integer;
  XL: Variant;
  jobtype1: String;
  oldExist: Boolean;
  stMerge : Integer;
  gbrow:    Integer;
  btmp:     Boolean;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;

   if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         XL := CreateOLEObject('Excel.Applicatichon');
         oldExist := False;
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;
   try
      with aGrid do
      begin
         Application.ProcessMessages;
         XL.Visible := False;
         XL.WorkBooks.Add;          // 무조건 생성 시키는 걸로 변경...

         Application.ProcessMessages;

         XL.Visible := False;
         XL.Range['A1', 'A1'].Value     := FormatDateTime('YYYY년 MM월 근태현황', dtMonth.Date);
         XL.Range['A1', 'A1'].Font.Size := 14;
         XL.Range['A1', 'A1'].Font.Bold := True;

         icol := 0;

         // title
         for i:=0 to aGrid.ColCount-1 do
         begin
            if aGrid.Columns[i].Width = 0 then
               Continue
            else begin
               XL.Range[RATC(icol+1)+'3', RATC(icol+1)+'3'] := Trim(aGrid.Cells[i, 0]);

               Inc(icol);
            end;
         end;

         XL.Range['A2', RATC(icol)+IntToStr(aGrid.RowCount+4)].Font.Size := 8;
         XL.Range['A2', RATC(icol)+'3'].Font.Bold := True;
         XL.Range['A2', RATC(icol)+'3'].HorizontalAlignment := $00000003;

/// 내용
         jobtype1 := '';
         irow  := 2;
         gbrow := 0;

         for i:=2 to aGrid.RowCount do
         begin

            // 데이터 입력
            icol := 0;
            for j:=0 to aGrid.ColCount-1 do
            begin
               if aGrid.Columns[j].Width = 0 then
                  Continue
               else
                  Inc(icol);

               if (j in [10..13]) then
               begin
                  aGrid.GetCheckBoxState(j,i,btmp);
                  XL.Range[RATC(icol)+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Value := IntToStr(Ord(btmp));
               end
               else begin
                  if j = 2 then
                  begin
                     if Trim(aGrid.Cells[3, i]) = 'ST' then
                        XL.Range[RATC(icol)+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Interior.Color := $00FFDAD0//aGrid.FontColors[j,i];
                     else if (Trim(aGrid.Cells[3, i]) = 'SU') or (Trim(aGrid.Cells[3, i]) = 'HO') then
                        XL.Range[RATC(icol)+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Interior.Color := $008080FF//aGrid.FontColors[j,i];
                     else if Trim(aGrid.Cells[3, i]) = 'SH' then
                        XL.Range[RATC(icol)+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Interior.Color := $00A4FFD1;//aGrid.FontColors[j,i];
                  end;

                  XL.Range[RATC(icol)+IntToStr(irow+2), RATC(icol)+IntToStr(irow+2)].Value := Trim(aGrid.Cells[j,i]);
               end;
            end;
            Inc(irow);
         end;
      end;
   finally
      XL.Visible := True;
   end;
end;

procedure TGA5676S.BitBtn7Click(Sender: TObject);
begin
   if (AdvCGrid.RowCount < 2) or (Trim(AdvCGrid.Cells[0, 1]) = '' ) then
   begin
      MessageDlg('출력할 대상이 없습니다. 조회 후 이용하세요', mtWarning, [mbOK], 0);
      exit;
   end;

   if not bSearchFlag then
   begin
      MessageDlg('변경된 내역을 저장 후 작업하세요.', mtWarning, [mbOK], 0);
      exit;
   end;
   


   Try
     Screen.Cursor := crHourGlass;

     GA5676R := TGA5676R.create(Application);

     SetQry_GASPWRKTD(GA5676R.AdoQry, FormatDateTime('YYYYMM', dtMonth.Date), Trim(edtName.Text));

     Screen.Cursor := crDefault;
     GA5676R.QuickRep1.Preview;
     GA5676R.Free;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

end.


