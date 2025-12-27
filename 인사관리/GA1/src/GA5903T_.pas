unit GA5903T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, AdvCombo, ColCombo, Spin, RzPanel, GradRoundBtn,
  Grids, BaseGrid, AdvGrid, AdvCGrid, RzTabs, ExtCtrls, NumEdit, ComCtrls,
  Buttons, DB, ADODB;

type
  TGA5903S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    RzPageControl1: TRzPageControl;
    TabSheet1: TRzTabSheet;
    Panel3: TPanel;
    Label2: TLabel;
    RzPanel1: TRzPanel;
    spYear1: TSpinEdit;
    Panel4: TPanel;
    Bevel1: TBevel;
    Label3: TLabel;
    Label4: TLabel;
    RzPanel2: TRzPanel;
    DTP1: TDateTimePicker;
    RzPanel3: TRzPanel;
    RzPanel4: TRzPanel;
    nedt_FDays: TNumEdit;
    nedt_HDays: TNumEdit;
    TabSheet3: TRzTabSheet;
    TabSheet2: TRzTabSheet;
    AdvColumnGrid2: TAdvColumnGrid;
    Panel6: TPanel;
    Label1: TLabel;
    RzPanel5: TRzPanel;
    spYear2: TSpinEdit;
    ccbDept2: TColumnComboBox;
    RzPanel6: TRzPanel;
    RzPanel7: TRzPanel;
    ccbJobType2: TColumnComboBox;
    RzPageControl2: TRzPageControl;
    TabSheet4: TRzTabSheet;
    TabSheet5: TRzTabSheet;
    Panel5: TPanel;
    Label7: TLabel;
    ccbDept10: TColumnComboBox;
    ccbJobType10: TColumnComboBox;
    RzPanel11: TRzPanel;
    ccbHolType10: TColumnComboBox;
    ccbRsnType10: TColumnComboBox;
    nedtPDay: TNumEdit;
    edt_Rem: TEdit;
    edtId: TEdit;
    AdvColumnGrid1: TAdvColumnGrid;
    Panel7: TPanel;
    Label9: TLabel;
    RzPanel14: TRzPanel;
    spYear3: TSpinEdit;
    ccbDept11: TColumnComboBox;
    RzPanel15: TRzPanel;
    RzPanel16: TRzPanel;
    ccbJobType11: TColumnComboBox;
    RzPanel17: TRzPanel;
    ccbHolType11: TColumnComboBox;
    RzPanel18: TRzPanel;
    ccbRsnType11: TColumnComboBox;
    RzPanel19: TRzPanel;
    edtID2: TEdit;
    AdvColumnGrid3: TAdvColumnGrid;
    BitBtn6: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn11: TBitBtn;
    BitBtn12: TBitBtn;
    BitBtn14: TBitBtn;
    Bevel3: TBevel;
    Label6: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    RzPanel12: TRzPanel;
    Bevel4: TBevel;
    Label12: TLabel;
    Label13: TLabel;
    Label5: TLabel;
    Bevel5: TBevel;
    BitBtn13: TBitBtn;
    BitBtn15: TBitBtn;
    chk_AllDel: TCheckBox;
    Bevel6: TBevel;
    BitBtn16: TBitBtn;
    BitBtn17: TBitBtn;
    BitBtn18: TBitBtn;
    AdoQry: TADOQuery;
    ADOQuery1: TADOQuery;
    Label14: TLabel;
    dtp_PDays: TDateTimePicker;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure GradRoundBtn6Click(Sender: TObject);
    procedure ccbHolType10Change(Sender: TObject);
    procedure ccbHolType11Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn16Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn15Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn14Click(Sender: TObject);
    procedure AdvColumnGrid3CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure AdvColumnGrid3CellsChanged(Sender: TObject; R: TRect);
    procedure BitBtn10Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure ccbRsnType10Change(Sender: TObject);
    procedure BitBtn11Click(Sender: TObject);
    procedure BitBtn13Click(Sender: TObject);
    procedure BitBtn12Click(Sender: TObject);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);

  private
    { Private declarations }
    procedure InitControl;
    procedure ClearControl(aPage: Integer; sPage: Integer=0);
    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure InitComboBox(aCombo: TColumnComboBox; aCode: String=''; DoSort: Boolean=True; IsHolType: Boolean=False);
    procedure InitComobBox_RSN(aCombo: TColumnComboBox; aQry: TAdoQuery; aCode: String);

    procedure GetCodeList(aQry: TADOQuery; aGubn: String; DoSort: Boolean=True; IsHolType: Boolean=False);
    procedure GetDeptList(aQry: TADOQuery);

    function  GetCode(aCombo: TColumnComboBox): String;

    function  GetMAX_YR: String;
    procedure SetQry_GAPSYHDAY(YR: String; aQry: TAdoQuery);
    procedure Disp_GAPSYHDAY(aQry: TAdoQuery);
    procedure Save_GAPSYHDAY(aQry: TAdoQuery; YR, CINDTE: String; FDays, HDays: Integer);
//    procedure Delete_GAPSYHDAY

    procedure SetQry_GAPSHOLDAY(aQry: TAdoQuery);
    procedure Disp_GAPSHOLDAY(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    procedure Save_GAPSHOLDAY(aQry: TAdoQuery; YR, ID, CLSCD, RSNCD, PDTE, REM: String; PYDY: Integer);
    procedure Insert_GAPSHOLDAY(aQry: TAdoQuery; iRow: Integer);
    procedure Delete_GAPSHOLDAY(aQry: TAdoQuery; YR, ID, CLSCD, RSNCD, PDTE: String);

    procedure SetSHoliday(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
    procedure DelSHoliday(aQry: TAdoQuery);

    procedure SelectDest(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    function  GetCdToNM(CD: String): String;
    function  GetRSNToNM(CD: String): String;

    procedure SetQry_S(aQry: TAdoQuery);
    procedure Disp_S(aQry: TAdoQuery; aGrid: TAdvColumnGrid);


//
  public
    { Public declarations }
  end;

var
  GA5903S: TGA5903S;

implementation

uses
    GADMCOT,
    DateUtils,
    mUtils,
    Math
    ;

{$R *.dfm}

procedure TGA5903S.InitControl;
var
  i: Integer;
begin
   spYear1.Text     := Copy(Get_SYS_DATE,1,4);
   for i:=0 to RzPageControl1.PageCount-1 do
   begin
      ClearControl(i);

      if i=1 then
         ClearControl(i,1);
   end;

   for i:=0 to RzPageControl2.PageCount-1 do
      RzPageControl2.Pages[i].TabVisible := False;

   RzPageControl2.ActivePageIndex := 1;
   RzPageControl1.ActivePageIndex := 1;
end;

procedure TGA5903S.ClearControl(aPage: Integer; sPage: Integer=0);
const
  cDTE = '-07-01';
  fDAY = 3;
  hDAY = 1;
begin
   case aPage of
      0: // ---- Page1 : Æ¯º°(ÇÏ°è)ÈŞ°¡ »êÁ¤±âÁØ
         begin
            DTP1.Date        := StrToDate(Copy(Get_SYS_DATE,1,4) + cDTE);
            nedt_FDays.Value := 0;
            nedt_HDays.Value := 0;
         end;
      1: // ---- Page2  : Æ÷»ó¹× Æ¯º°ÈŞ°¡ °ü¸®
         begin
            case sPage of
               0: //// ---- Page21 : Æ÷»ó¹× Æ¯º°ÈŞ°¡ Áö±Ş
                  begin
                     nedtPDay.Value := 0;//   Áö±ŞÀÏ¼ö
                     edt_Rem.Text   := '';

                     InitComboBox(ccbDept10);            // ¼Ò¼ÓºÎ¼­
                     InitComboBox(ccbJobType10, '005');  // Á÷Á¾
                     InitComboBox(ccbHolType10, '003', True, True);  // ±ÙÅÂ±¸ºĞ
                     InitComobBox_RSN(ccbRsnType10, AdoQry, GetCode(ccbHolType10));

                     edtId.Text     := '';
                     dtp_PDays.Date := StrToDate(Get_SYS_DATE);
                     InitGrid(AdvColumnGrid1);
                  end;
               1: //// ---- Page21 : Æ÷»ó¹× Æ¯º°ÈŞ°¡ Áö±Ş
                  begin
                     spYear3.Text := Copy(Get_SYS_DATE,1,4);
                     InitComboBox(ccbDept11);            // ¼Ò¼ÓºÎ¼­
                     InitComboBox(ccbJobType11, '005');  // Á÷Á¾
                     InitComboBox(ccbHolType11, '003', True, True);  // ±ÙÅÂ±¸ºĞ
                     InitComobBox_RSN(ccbRsnType11, AdoQry, GetCode(ccbHolType11));

                     edtID2.Text := '';
                     InitGrid(AdvColumnGrid3);
                  end;
               end;
         end;
      2: // ---- Page2  : Æ÷»ó¹× Æ¯º°ÈŞ°¡ °ü¸®
         begin
            spYear2.Text := Copy(Get_SYS_DATE,1,4);
            InitComboBox(ccbDept2);            //  ¼Ò¼ÓºÎ¼­
            InitComboBox(ccbJobType2, '005');  // Á÷Á¾
            InitGrid(AdvColumnGrid2);
         end
   end;

end;

procedure TGA5903S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.row := 0;
   aGrid.ClearNormalCells;
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.RowCount := 2;
end;

procedure TGA5903S.InitComobBox_RSN(aCombo: TColumnComboBox; aQry: TAdoQuery; aCode: String);
var
  i: Integer;
begin
   aCombo.Clear;
   aCombo.ComboItems.Clear;

   if Trim(aCode) = '' then
      exit;

   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT CLS_CD,	/*Y*/   '
                + '        RSN_CD,	/*Y*/   '
                + '        RSN_NM,          '
                + '        KYUNGJO_NM,      '
                + '        MONY             '
                + '  FROM GAVACCDT          '
                + ' WHERE CLS_CD = :CLS_CD  '
                + ' ORDER BY RSN_CD         ';

      Parameters.ParamByName('CLS_CD').Value := Trim(aCode);
      Open;

      if RecordCount < 1 then
         exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         with aCombo.ComboItems.Add do
         begin
            Strings.Add(FieldByName('RSN_NM').AsString);
            Strings.Add(FieldByName('RSN_CD').AsString);
         end;
         Next;
      end;
      aCombo.ItemIndex := -1;
   end;
end;

procedure TGA5903S.InitComboBox(aCombo: TColumnComboBox; aCode: String=''; DoSort: Boolean=True; IsHolType: Boolean=False);
var
  i: Integer;
begin
   aCombo.ComboItems.Clear;

   if Trim(aCode) <> '' then
      GetCodeList(AdoQry, aCode, DoSort, IsHolType)
   else
      GetDeptList(AdoQry);

   if AdoQry.RecordCount <= 0 then exit;

   if aCode <> '003' then
   begin
      with aCombo.ComboItems.Add do
      begin
         Strings.Add('ÀüÃ¼');
         Strings.Add('');
      end;
   end;

   AdoQry.First;
   for i:=0 to AdoQry.RecordCount-1 do
   begin
      with aCombo.ComboItems.Add do
      begin
         Strings.Add(AdoQry.FieldByName('CODNAME').AsString);
         Strings.Add(AdoQry.FieldByName('CCD').AsString);
      end;
      AdoQry.Next;
   end;
   aCombo.ItemIndex := -1;
end;

procedure  TGA5903S.GetCodeList(aQry: TADOQuery; aGubn: String; DoSort: Boolean=True; IsHolType: Boolean=False);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT CCD, CODNAME         '
                + '   FROM CCCODEST             '
                + '  WHERE CODEGUBN = :CODEGUBN '
                + '    AND YN = ''Y''           ';

      if IsHolType then
         SQL.Text := SQL.Text + 'AND  CCD IN (''20'',''21'')   ';


      if DoSort then
         SQL.Text := SQL.Text + '  ORDER BY SORT, CCD       ';


      Parameters.ParamByName('CODEGUBN').Value := aGubn;
      Open;
   end;
end;

procedure  TGA5903S.GetDeptList(aQry: TADOQuery);
begin
   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT DEPT_CD CCD, DEPT_NM CODNAME  '
                + '   FROM CCDEPART                      '
                + '  WHERE GA_YN IS NOT NULL             ';
      Open;
   end;
end;

function  TGA5903S.GetCode(aCombo: TColumnComboBox): String;
begin
   Result := '';
   if aCombo.ItemIndex = -1 then
      exit;
   Result := Trim(aCombo.ColumnItems[aCombo.ItemIndex, 1]);
end;

function  TGA5903S.GetMAX_YR: String;
begin
   Result := '';

   with AdoQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT MAX(YR) M_YR ');
      Sql.Add('   FROM GAPSYHDAY    ');

      Open;

      if RecordCount < 1 then
         exit;

      Result := Trim(FieldByName('M_YR').AsString);

   end;
end;

procedure TGA5903S.SetQry_GAPSYHDAY(YR: String; aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT C_IN_DTE,  ');
      Sql.Add('       PYDY_F,    ');
      Sql.Add('       PYDY_H     ');
      Sql.Add('  FROM GAPSYHDAY  ');
      Sql.Add(' WHERE YR = :YR   ');

      Parameters.ParamByName('YR').Value := YR;

      Open;

   end;
end;

procedure TGA5903S.Disp_GAPSYHDAY(aQry: TAdoQuery);
begin
   if aQry.RecordCount < 1 then
   begin
      MessageDlg(Format('ÇØ´ç³âµµ(%s)¿¡ ÀúÀåµÈ ¿©¸§ÈŞ°¡ »êÁ¤±âÁØ Á¤º¸°¡ ¾ø½À´Ï´Ù. ',[spYear1.Text]), mtInformation, [mbOk], 0);
      exit;
   end;

   DTP1.Date  := StrToDate2(Trim(aQry.FieldByName('C_IN_DTE').AsString));
   nedt_FDays.Value := aQry.FieldByName('PYDY_F').AsInteger;
   nedt_HDays.Value := aQry.FieldByName('PYDY_H').AsInteger;
end;

procedure TGA5903S.Save_GAPSYHDAY(aQry: TAdoQuery; YR, CINDTE: String; FDays, HDays: Integer);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' IF NOT EXISTS (                                          ');
      Sql.Add('    SELECT YR                                             ');
      Sql.Add('      FROM GAPSYHDAY                                      ');
      Sql.Add('     WHERE YR = ''' + YR + ''')                           ');
      Sql.Add(' BEGIN                                                    ');
      Sql.Add('    INSERT INTO GAPSYHDAY (YR,                            ');
      Sql.Add('                           C_IN_DTE,                      ');
      Sql.Add('                           PYDY_F,                        ');
      Sql.Add('                           PYDY_H,                        ');
      Sql.Add('                           EDIT_DTE,                      ');
      Sql.Add('                           EDIT_ID)                       ');
      Sql.Add('                   VALUES (''' + YR     + ''',            ');
      Sql.Add('                           ''' + CINDTE + ''',            ');
      Sql.Add('                           '   + IntToStr(FDays)  + ',    ');
      Sql.Add('                           '   + IntToStr(HDays)  + ',    ');
      Sql.Add('                           CONVERT(CHAR(8),GETDATE(),112),');
      Sql.Add('                           ''' + Trim(s_UserID)   + ''' ) ');
      Sql.Add('             RETURN                                       ');
      Sql.Add('          END                                             ');
      Sql.Add('          ELSE BEGIN                                      ');
      Sql.Add('             UPDATE GAPSYHDAY SET                         ');
      Sql.Add('                C_IN_DTE = ''' + CINDTE + ''',            ');
      Sql.Add('                PYDY_F   = '   + IntToStr(FDays)  + ',    ');
      Sql.Add('                PYDY_H   = '   + IntToStr(HDays)  + ',    ');
      Sql.Add('                EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112),');
      Sql.Add('                EDIT_ID  = ''' + Trim(s_UserID)   + '''   ');
      Sql.Add('             WHERE YR = '''    + YR     + '''             ');
      Sql.Add('             RETURN                                       ');
      Sql.Add('          END                                             ');

      ExecSQL;

   end;

end;

procedure TGA5903S.SetQry_GAPSHOLDAY(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                     ');
      Sql.Add('        A.YR,                                                     ');
      Sql.Add('        B.NM,                                                     ');
      Sql.Add('        A.PDTE,                                                    ');
      Sql.Add('        A.CLS_CD,                                                 ');
      Sql.Add('        A.RSN_CD,                                                 ');
      Sql.Add('        A.PYDY,                                                   ');
      Sql.Add('        A.REM,                                                    ');
      Sql.Add('        B.COST_UNT_CD,                                            ');
      Sql.Add('        B.JOBTYPE_CD,                                             ');
      Sql.Add('        E.CODNAME      CLS_NM,                                    ');
      Sql.Add('        C.DEPT_NM,                                                ');
      Sql.Add('        D.RSN_NM                                                  ');
      Sql.Add('   FROM GAPSHOLDAY A,                                             ');
      Sql.Add('        GAINSAMT   B,                                             ');
      Sql.Add('        CCDEPART   C,                                             ');
      Sql.Add('        GAVACCDT   D,                                             ');
      Sql.Add('        (SELECT CCD, CODNAME                                      ');
      Sql.Add('           FROM CCCODEST                                          ');
      Sql.Add('          WHERE CODEGUBN = ''003''                                ');
      Sql.Add('            AND CCD IN (''20'',''21'')) E                         ');
      Sql.Add('  WHERE A.ID = B.ID                                               ');
      Sql.Add('    AND B.COST_UNT_CD = C.DEPT_CD                                 ');
      Sql.Add('    AND A.CLS_CD      = D.CLS_CD                                  ');
      Sql.Add('    AND A.RSN_CD      = D.RSN_CD                                  ');
      Sql.Add('    AND A.CLS_CD      = E.CCD                                     ');
      Sql.Add('    AND A.YR          = ISNULL(RTRIM(:YR), A.YR)                  ');
      Sql.Add('    AND B.COST_UNT_CD = ISNULL(RTRIM(:COST_UNT_CD), B.COST_UNT_CD)');
      Sql.Add('    AND B.JOBTYPE_CD  = ISNULL(RTRIM(:JOBTYPE_CD),  B.JOBTYPE_CD) ');
      Sql.Add('    AND A.CLS_CD      = ISNULL(RTRIM(:CLS_CD),      A.CLS_CD)     ');
      Sql.Add('    AND A.RSN_CD      = ISNULL(RTRIM(:RSN_CD),      A.RSN_CD)     ');

      if Trim(edtID2.Text) <> '' then
      begin
         Sql.Add('    AND (A.ID = :ID  OR B.NM = :NM)                            ');
      end;

      Sql.Add('ORDER BY A.ID, A.CLS_CD, A.RSN_CD                                 ');

      Parameters.ParamByName('YR').Value          := spYear3.Text;
      Parameters.ParamByName('COST_UNT_CD').Value := GetCode(ccbDept11);
      Parameters.ParamByName('JOBTYPE_CD').Value  := GetCode(ccbJobType11);
      Parameters.ParamByName('CLS_CD').Value      := GetCode(ccbHolType11);
      Parameters.ParamByName('RSN_CD').Value      := GetCode(ccbRsnType11);

      if Trim(edtID2.Text) <> '' then
      begin
         Parameters.ParamByName('ID').Value  := Trim(edtID2.Text);
         Parameters.ParamByName('NM').Value  := Trim(edtID2.Text);
      end;

      Open;

   end;
end;

procedure TGA5903S.Disp_GAPSHOLDAY(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   with aQry do
   begin
      aGrid.RowCount := aQry.RecordCount + 1;
      First;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[1,i+1]  := Trim(FieldByName('ID').AsString);                // °³ÀÎ¹øÈ£
         aGrid.Cells[2,i+1]  := Trim(FieldByName('NM').AsString);                // ¼º¸í
         aGrid.Cells[3,i+1]  := Trim(FieldByName('CLS_NM').AsString);            // ±ÙÅÂ±¸ºĞ
         aGrid.Cells[4,i+1]  := Trim(FieldByName('RSN_NM').AsString);            // ±ÙÅÂ»çÀ¯
         aGrid.Cells[5,i+1]  := IntToStr(FieldByName('PYDY').AsInteger);         // Áö±ŞÀÏ¼ö
         aGrid.Cells[6,i+1]  := InsertBar(Trim(FieldByName('PDTE').AsString));   // Áö±ŞÀÏÀÚ
         aGrid.Cells[7,i+1]  := Trim(FieldByName('REM').AsString);               // ºñ°í
         aGrid.Cells[8,i+1]  := Trim(FieldByName('YR').AsString);                // YR
         aGrid.Cells[9,i+1]  := Trim(FieldByName('CLS_CD').AsString);            // CLS_CD
         aGrid.Cells[10,i+1] := Trim(FieldByName('RSN_CD').AsString);            // CLS_CD
         aGrid.Cells[11,i+1] := '';

         Next;
      end;
   end;
end;

procedure TGA5903S.Save_GAPSHOLDAY(aQry: TAdoQuery; YR, ID, CLSCD, RSNCD, PDTE, REM: String; PYDY: Integer);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('UPDATE GAPSHOLDAY SET     ');
      Sql.Add('   PYDY = :PYDY,          ');
      Sql.Add('   REM  = :REM            ');
      Sql.Add('WHERE YR      = :YR       ');
      Sql.Add('  AND ID      = :ID       ');
      Sql.Add('  AND CLS_CD  = :CLS_CD   ');
      Sql.Add('  AND RSN_CD  = :RSN_CD   ');
      Sql.Add('  AND PDTE    = :PDTE     ');


      Parameters.ParamByName('YR').Value       := Trim(YR);
      Parameters.ParamByName('ID').Value       := Trim(ID);
      Parameters.ParamByName('CLS_CD').Value   := Trim(CLSCD);
      Parameters.ParamByName('RSN_CD').Value   := Trim(RSNCD);
      Parameters.ParamByName('PDTE').Value     := Trim(PDTE);

      Parameters.ParamByName('REM').Value  := Trim(REM);
      Parameters.ParamByName('PYDY').Value := PYDY;

      ExecSQL;
   end;
end;

procedure TGA5903S.Insert_GAPSHOLDAY(aQry: TAdoQuery; iRow: Integer);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('INSERT INTO GAPSHOLDAY (ID, YR, PDTE, CLS_CD, RSN_CD, PYDY, REM, EDIT_DTE, EDIT_ID)                  ');
      Sql.Add('   VALUES (:ID, :YR, :PDTE, :CLS_CD, :RSN_CD, :PYDY, :REM, CONVERT(CHAR(8),GETDATE(),112), :EDIT_ID) ');

      Parameters.ParamByName('ID').Value      := Trim(AdvColumnGrid1.Cells[1,  iRow]);
      Parameters.ParamByName('YR').Value      := Trim(AdvColumnGrid1.Cells[8,  iRow]);
      Parameters.ParamByName('PDTE').Value    := DeleteBar(Trim(AdvColumnGrid1.Cells[6, iRow]));
      Parameters.ParamByName('CLS_CD').Value  := Trim(AdvColumnGrid1.Cells[9,  iRow]);
      Parameters.ParamByName('RSN_CD').Value  := Trim(AdvColumnGrid1.Cells[10, iRow]);
      Parameters.ParamByName('PYDY').Value    := StrToIntDef(Trim(AdvColumnGrid1.Cells[5, iRow]),0);
      Parameters.ParamByName('REM').Value     := Trim(AdvColumnGrid1.Cells[7,  iRow]);
      Parameters.ParamByName('EDIT_ID').Value := s_UserId;

      ExecSQL;
   end;
end;

procedure TGA5903S.Delete_GAPSHOLDAY(aQry: TAdoQuery; YR, ID, CLSCD, RSNCD, PDTE: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' DELETE FROM GAPSHOLDAY    ');
      Sql.Add('  WHERE YR     = :YR       ');
      Sql.Add('    AND ID     = :ID       ');
      Sql.Add('    AND CLS_CD = :CLSCD    ');
      Sql.Add('    AND RSN_CD = :RSNCD    ');
      Sql.Add('    AND PDTE   = :PDTE     ');

      Parameters.ParamByName('YR').Value    := Trim(YR);
      Parameters.ParamByName('ID').Value    := Trim(ID);
      Parameters.ParamByName('CLSCD').Value := Trim(CLSCD);
      Parameters.ParamByName('RSNCD').Value := Trim(RSNCD);
      Parameters.ParamByName('PDTE').Value  := Trim(PDTE);

      ExecSql;

   end;
end;

procedure TGA5903S.SetQry_S(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                                        ');
      Sql.Add('        C.NM,                                                                        ');
      Sql.Add('        C.IN_DTE,                                                                    ');
      Sql.Add('        D.DEPT_NM,                                                                   ');
      Sql.Add('        A.P_PYDY,                                                                    ');
      Sql.Add('        A.S_PYDY,                                                                    ');
      Sql.Add('        A.T_PYDY,                                                                    ');
      Sql.Add('        B.P_USE,                                                                     ');
      Sql.Add('        B.S_USE,                                                                     ');
      Sql.Add('        B.T_USE                                                                      ');
      Sql.Add(' FROM (                                                                              ');
      Sql.Add('   		SELECT ID,                                                                    ');
      Sql.Add('        		   SUM(CASE WHEN CLS_CD = ''20'' THEN PYDY ELSE 0 END) P_PYDY, -- Æ÷»ó    ');
      Sql.Add(' 	   	       SUM(CASE WHEN CLS_CD = ''21'' THEN PYDY ELSE 0 END) S_PYDY, -- Æ¯º°    ');
      Sql.Add(' 		         SUM(PYDY) T_PYDY                                                       ');
      Sql.Add(' 		    FROM GAPSHOLDAY                                                             ');
      Sql.Add(' 		   WHERE YR = :YR                                                               ');
      Sql.Add(' 		   GROUP BY ID                                                                  ');
      Sql.Add(' 	    ) A,                                                                          ');
      Sql.Add('      (                                                                              ');
      Sql.Add(' 		  SELECT ID,                                                                    ');
      Sql.Add(' 		         SUM(CASE WHEN CLS_CD = ''20'' THEN DTE_CNT ELSE 0 END) P_USE, -- Æ÷»ó  ');
      Sql.Add(' 		         SUM(CASE WHEN CLS_CD = ''21'' THEN DTE_CNT ELSE 0 END) S_USE, -- Æ¯º°  ');
      Sql.Add(' 		         SUM(DTE_CNT) T_USE                                                     ');
      Sql.Add('      	  FROM GAWRKSAT                                                               ');
      Sql.Add('      	 WHERE SUBSTRING(SDTE,1,4) = :YR1                                             ');
      Sql.Add('      	   AND CLS_CD IN (''20'', ''21'')                                             ');
      Sql.Add('      	   AND YN = ''Y''                                                             ');
      Sql.Add('       	GROUP BY ID                                                                 ');
      Sql.Add('       ) B,                                                                          ');
      Sql.Add('       GAINSAMT C,                                                                   ');
      Sql.Add('       CCDEPART D                                                                    ');
      Sql.Add(' WHERE A.ID = B.ID                                                                   ');
      Sql.Add('   AND A.ID = C.ID                                                                   ');
      Sql.Add('   AND C.COST_UNT_CD = D.DEPT_CD                                                     ');
      Sql.Add('   AND C.COST_UNT_CD = ISNULL(RTRIM(:COST_UNT_CD), C.COST_UNT_CD)                    ');
      Sql.Add('   AND C.JOBTYPE_CD  = ISNULL(RTRIM(:JOBTYPE_CD),  C.JOBTYPE_CD)                     ');

      Parameters.ParamByName('').va
























   end;
end;

procedure TGA5903S.Disp_S(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
begin
end;

function TGA5903S.GetCdToNM(CD: String): String;
begin
   Result := '';

   with ADOQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT CODNAME           ');
      Sql.Add('   FROM CCCODEST          ');
      Sql.Add('  WHERE CODEGUBN = ''003''');
      Sql.Add('    AND CCD = :CCD        ');

      Parameters.ParamByName('CCD').Value := Trim(CD);

      Open;

      if RecordCount < 1 then
         exit;

      Result := Trim(FieldByName('CODNAME').AsString);

   end;

end;

function TGA5903S.GetRSNToNM(CD: String): String;
begin
   Result := '';

   with ADOQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT RSN_NM                     ');
      Sql.Add('   FROM GAVACCDT                   ');
      Sql.Add('  WHERE CLS_CD IN(''20'',  ''21'') ');
      Sql.Add('    AND RSN_CD = :RSN_CD           ');

      Parameters.ParamByName('RSN_CD').Value := Trim(CD);

      Open;

      if RecordCount < 1 then
         exit;

      Result := Trim(FieldByName('RSN_NM').AsString);

   end;
end;

'rocedure TGA5903S.SetSHoliday(aQry: TAdoQuery; aGrid: TAdvColumnGrid); Ø    var Ù      i: Integer; Ú    begin Û       InitGrid(aGrid);  Ü      İ       with aQry do Ş       begina ß          Close;  à          Sql.Clear;dK á          Sql.Add(' SELECT A.ID,                                            ');K â          Sql.Add('        A.NM,                                            ');K ã          Sql.Add('        A.IN_DTE,                                        ');K ä          Sql.Add('        CONVERT(CHAR(4),GETDATE(),112) YR,               ');K å          Sql.Add('        CONVERT(CHAR(4),GETDATE(),112) || ''0101'' PDTE, ');K æ          Sql.Add('        ''21''     CLS_CD,                               ');K ç          Sql.Add('        ''2105''   RSN_CD,                               ');K è          Sql.Add('        CASE WHEN A.IN_DTE < C.C_IN_DTE                  ');K é          Sql.Add('             THEN C.PYDY_F                               ');K ê          Sql.Add('             ELSE C.PYDY_H END PYDY                      ');K ë          Sql.Add('   FROM GAINSAMT A,                                      ');K ì          Sql.Add('        GBSALBCT B,                                      ');K í          Sql.Add('        (SELECT C_IN_DTE,                                ');K î          Sql.Add('                PYDY_F,                                  ');K ï          Sql.Add('                PYDY_H                                   ');K ğ          Sql.Add('           FROM GAPSYHDAY                                ');K ñ          Sql.Add('          WHERE YR = CONVERT(CHAR(4),GETDATE(),112)) C   ');K ò          Sql.Add('  WHERE A.ID = B.ID                                      ');K ó          Sql.Add('    AND LEN(A.ID) = 7                                    ');K ô          Sql.Add('    AND B.JOBTYPE1_CD IN (''1'', ''6'')                  ');K õ          Sql.Add('    AND RTRIM(A.RET_DTE) IS  NULL                        ');  ö      ÷          Open;  ø       ù          if aGrid.RowCount < 1 thenE ú             exit;.  û     ( ü          aGrid.RowCount := RecordCount + 1;I  ı      ş          First;R" ÿ          for i:=0 to RecordCount-1 dot            beginB              aGrid.Cells[1, i+1]  := Trim(FieldByName('ID').AsString); B              aGrid.Cells[2, i+1]  := Trim(FieldByName('NM').AsString); _              aGrid.Cells[3, i+1]  := GetCdToNM(Trim(FieldByName('CLS_CD').AsString));   // ±ÙÅÂ±¸ºĞ_              aGrid.Cells[4, i+1]  := GetRSNToNM(Trim(FieldByName('RSN_CD').AsString));  // ±ÙÅÂ»çÀ¯I              aGrid.Cells[5, i+1]  := IntToStr(FieldByName('PYDY').asInteger);O              aGrid.Cells[6, i+1]  := InsertBar(Trim(FieldByName('PDTE').AsString));$              aGrid.Cells[7, i+1]  := ''; B              aGrid.Cells[8, i+1]  := Trim(FieldByName('YR').AsString);sF 	             aGrid.Cells[9, i+1]  := Trim(FieldByName('CLS_CD').AsString);rF 
             aGrid.Cells[10, i+1] := Trim(FieldByName('RSN_CD').AsString);r$              aGrid.Cells[11, i+1] := '';m                     Next;.
           end;e        end;     end;n       0     procedure TGA5903S.DelSHoliday(aQry: TAdoQuery);e     begin        with aQry do        begina           Close;            Sql.Clear;3L           Sql.Add(' DELETE FROM GAPSHOLDAY                                   ');iL           Sql.Add('  WHERE YR = CONVERT(CHAR(4),GETDATE(),112)               ');iL           Sql.Add('    AND CLS_CD = ''21''                                   ');iL           Sql.Add('    AND RSN_CD = ''2105''                                 ');iL           Sql.Add('    AND PDTE = CONVERT(CHAR(4),GETDATE(),112) || ''0101'' ');i                  ExecSQL;'        end;      end;n  !     F "    procedure TGA5903S.SelectDest(aQry: TAdoQuery; aGrid: TAdvColumnGrid);' #    var $      i: Integer; %    begin &       with aQry do '       begina  (      )          Close;  *          Sql.Clear;3S +          Sql.Add('  SELECT ID,                                                     ');S ,          Sql.Add('         NM,                                                     ');S -          Sql.Add('         CONVERT(CHAR(4),GETDATE(),112) YR                       ');S .          Sql.Add('    FROM GAINSAMT                                                ');S /          Sql.Add('   WHERE RTRIM(RET_DTE) IS  NULL                                 ');S 0          Sql.Add('     AND LEN(ID)     = 7                                         ');S 1          Sql.Add('     AND JOBTYPE_CD  = ISNULL(RTRIM(:JOBTYPE_CD),  JOBTYPE_CD)   ');S 2          Sql.Add('     AND COST_UNT_CD = ISNULL(RTRIM(:COST_UNT_CD), COST_UNT_CD)  ');  3     $ 4          if Trim(edtID.Text) <> '' then=S 5             Sql.Add('     AND (ID = :ID OR NM = :NM)                               ');  6     K 7          Parameters.ParamByName('JOBTYPE_CD').Value  := GetCode(ccbJobType10);H 8          Parameters.ParamByName('COST_UNT_CD').Value := GetCode(ccbDept10);0  9     $ :          if Trim(edtID.Text) <> '' thenN ;          begin@ <             Parameters.ParamByName('ID').Value := Trim(edtID.Text);D@ =             Parameters.ParamByName('NM').Value := Trim(edtID.Text);D
 >          end;a  ?      @          Open;  A      B          if RecordCount < 1 then C             exit;d  D      E          First;t" F          for i:=0 to RecordCount-1 doM G          begin> H             if Trim(aGrid.Cells[1,  aGrid.RowCount-1]) <> '' then)1 I                aGrid.RowCount := aGrid.RowCount + 1;  J     O K             aGrid.Cells[1,  aGrid.RowCount-1] := Trim(FieldByName('ID').AsString);O L             aGrid.Cells[2,  aGrid.RowCount-1] := Trim(FieldByName('NM').AsString);c M             aGrid.Cells[3,  aGrid.RowCount-1] := GetCdToNM(Trim(GetCode(ccbHolType10)));   // ±ÙÅÂ±¸ºĞc N             aGrid.Cells[4,  aGrid.RowCount-1] := GetRSNToNM(Trim(GetCode(ccbRsnType10)));  // ±ÙÅÂ»çÀ¯N O             aGrid.Cells[5,  aGrid.RowCount-1] := IntToStr(Trunc(nedtPDay.Value));p[ P             aGrid.Cells[6,  aGrid.RowCount-1] := FormatDateTime('YYYY-MM-DD', dtp_PDays.Date);1 Q             aGrid.Cells[7,  aGrid.RowCount-1] := '';O R             aGrid.Cells[8,  aGrid.RowCount-1] := Trim(FieldByName('YR').AsString);D S             aGrid.Cells[9,  aGrid.RowCount-1] := GetCode(ccbHolType10);.D T             aGrid.Cells[10, aGrid.RowCount-1] := GetCode(ccbRsnType10);.1 U             aGrid.Cells[11, aGrid.RowCount-1] := '';  V     . W             Next;                                '. X          end;                                    '. Y       end;                                       '. Z    end;                                          '  [     H \    procedure TGA5903S.FormClose(Sender: TObject; var Action: TCloseAction);t ]    begin ^       GA5903S := nil;. _       Action := caFree;o `    end;c  a     7 b    procedure TGA5903S.GradRoundBtn6Click(Sender: TObject); c    begin	 d       Close; e    end;l  f     7 g    procedure TGA5903S.ccbHolType10Change(Sender: TObject); h    beginA i       InitComobBox_RSN(ccbRsnType10, AdoQry, GetCode(ccbHolType10)); j    end;n  k     7 l    procedure TGA5903S.ccbHolType11Change(Sender: TObject); m    beginA n       InitComobBox_RSN(ccbRsnType11, AdoQry, GetCode(ccbHolType11)); o    end;n  p     - q    procedure TGA5903S.FormShow(Sender: TObject); r    begin s       InitControl; t    end;n  u     1 v    procedure TGA5903S.BitBtn6Click(Sender: TObject); w    begin	 x       Close; y    end;l  z                                                                                                                                                                                                                                                                                                                                                                              2 {    procedure TGA5903S.BitBtn16C
r: TObject);c |    begin' }       RzPageControl2.ActivePageIndex := 1;R ~    //   ClearControl(RzPageControl1.ActivePageIndex, RzPageControl2.ActivePageIndex);y        BitBtn4Click(nil); €    end;i       1 ‚    procedure TGA5903S.BitBtn8Click(Sender: TObject); ƒ    begin' „       RzPageControl2.ActivePageIndex := 0;P …       ClearControl(RzPageControl1.ActivePageIndex, RzPageControl2.ActivePageIndex);) †    end;l  ‡     1 ˆ    procedure TGA5903S.BitBtn4Click(Sender: TObject); ‰    begin Š       InitGrid(AdvcolumnGrid3);i ‹       SetQry_GAPSHOLDAY(AdoQry);+ Œ       Disp_GAPSHOLDAY(AdoQry, AdvcolumnGrid3);     end;i       2     procedure TGA5903S.BitBtn15Click(Sender: TObject);P     begin ‘       InitGrid(AdvColumnGrid1);l ’    end;n  “     1 ”    procedure TGA5903S.BitBtn5Click(Sender: TObject); •    begin0 –       ClearControl(RzPageControl1.ActivePageIndex);;  —     * ˜       SetQry_GAPSYHDAY(spYear1.Text, AdoQry);n ™       Disp_GAPSYHDAY(AdoQry);1 š    end;i  ›     1 œ    procedure TGA5903S.BitBtn3Click(Sender: TObject);     begin        tryu Ÿ          Save_GAPSYHDAY(AdoQry,i"                           spYear1.Text,n; ¡                         FormatDateTime('YYYYMMDD', DTP1.Date),- ¢                         Trunc(nedt_FDays.Value),. £                         Trunc(nedt_HDays.Value));,	 ¤       except ¥          on E : Exception do ¦          beginQ §             MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ ÀúÀåÇÒ ¼ö ¾ø½À´Ï´Ù.', mtError, [mbOk], 0); ¨             exit;g
 ©          end;x ª       end;M «       MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ ÀúÀåÇÏ¿´½À´Ï´Ù.', mtInformation, [mbOk], 0); ¬    end;e  ­     2 ®    procedure TGA5903S.BitBtn14Click(Sender: TObject);  ¯    begin- °       if GetMAX_YR < Copy(Get_SYS_DATE,1,4) then ±       begintn ²          if MessageDlg( Format('ÇØ´ç³âµµ(%s)¿¡ Æ¯º°(¿©¸§)ÈŞ°¡ »êÁ¤ ±âÁØÁ¤º¸°¡ µî·ÏµÇ¾î ÀÖÁö ¾Ê½À´Ï´Ù.' + #13#10 +T@ ³                                'µî·ÏÇÏ½ÅÈÄ ÀÛ¾÷ÇÏ¼¼¿ä. ' + #13#10 +±y ´                                'µî·ÏÇÏ½Ã°Ú½À´Ï±î?', [Copy(Get_SYS_DATE,1,4)]), mtConfirmation, [mbYes, mbNo], 0) = mrNo then µ             exit; * ¶          RzPageControl1.ActivePageIndex := 0;Ï* ·          RzPageControl2.ActivePageIndex := 1;Ï ¸       end;  ¹      º       if chk_AllDel.Checked then »          DelSHoliday(AdoQry);h' ¼       SetSHoliday(AdoQry, AdvColumnGrid1); ½       BitBtn12Click(nil);  ¾    end;i  ¿     C À    procedure TGA5903S.AdvColumnGrid3CanEditCell(Sender: TObject; ARow,' Á      ACol: Integer; var CanEdit: Boolean); Â    begin Ã       CanEdit := False; 7 Ä       if Copy(Get_SYS_DATE,1,4) <> Trim(spYear3.Text) then Å          exit;  Æ      Ç       if ACol in [5,7] then1 È          CanEdit := True;e É    end;   Ê     I Ë    procedure TGA5903S.AdvColumnGrid3CellsChanged(Sender: TObject; R: TRect); Ì    begin7 Í       AdvColumnGrid3.Cells[11, AdvColumnGrid3.Row] := 'Y'; Î    end;d  Ï     2 Ğ    procedure TGA5903S.BitBtn10Click(Sender: TObject);  Ñ    begin Ò       with AdvColumnGrid3 do Ó       beginA& Ô          if Trim(Cells[1, Row]) = '' thenr Õ          beginL Ö             MessageDlg('»èÁ¦ÇÒ µ¥ÀÌÅÍ°¡ ¾ø½À´Ï´Ù. ', mtInformation, [mbOk], 0);m ×             exit;g
 Ø          end;x  Ù     X Ú          if MessageDlg(Format('¼±ÅÃÇÏ½Å %s(%s) »ç¿øÀÇ ±ÙÅÂÁ¤º¸(%s-%s)¸¦ »èÁ¦ÇÏ½Ã°Ú½À´Ï±î?',o/ Û                               [Trim(Cells[2,Row]),/ Ü                                Trim(Cells[1,Row]),/ İ                                Trim(Cells[3,Row]),` Ş                                Trim(Cells[4,Row])]), mtConfirmation, [mbYes, mbNo], 0) = mrYes thene ß             try   à     9 á                Delete_GAPSHOLDAY(AdoQry, Trim(Cells[8,Row]),9 â                                          Trim(Cells[1,Row]),9 ã                                          Trim(Cells[9,Row]),: ä                                          Trim(Cells[10,Row]),mE å                                          DeleteBar(Trim(Cells[6,Row]))); æ             except ç                on E : Exception do è                beginW é                   MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ »èÁ¦ÇÒ ¼ö ¾ø½À´Ï´Ù.', mtError, [mbOk], 0); ê                   exit;g ë                end;x ì             end;S í             MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ »èÁ¦ÇÏ¿´½À´Ï´Ù.', mtInformation, [mbOk], 0); î             BitBtn4Click(nil); ï       end;  ğ      ñ    end;n  ò     1 ó    procedure TGA5903S.BitBtn9Click(Sender: TObject); ô    var õ      i: Integer; ö      rCnt: Integer;3 ÷    begin/ ø       if Trim(AdvColumnGrid3.Cells[1,1]) = '' then ù       beginiF ú          MessageDlg('ÀúÀåÇÒ ³»¿ªÀÌ ¾ø½À´Ï´Ù.', mtInformation, [mbOk], 0);, û          exit; ü       end;  ı      ş       rCnt := 0; ÿ       with AdvColumnGrid3 do         beginA           for i:=0 to RowCount-1 do           begin?              if AnsiCompareText(Trim(Cells[11, i+1]), 'Y') = 0 then              begins                 try;                    Save_GAPSHOLDAY(AdoQry, Trim(Cells[8, i+1]),;                                            Trim(Cells[1, i+1]),;                                            Trim(Cells[9, i+1]),; 	                                           Trim(Cells[10,i+1]),E 
                                           DeleteBar(Trim(Cells[6,i+1])),;                                            Trim(Cells[7, i+1]),J                                            StrToIntDef(Trim(Cells[5,i+1]),0));b                 except "                    on E : Exception do                     begin:                       Continue;                    end;                 end;n                 rCnt := rCnt + 1;              end;
           end;n        end;[        MessageDlg(Format('%d°ÇÀÇ µ¥ÀÌÅÍ°¡ ÀúÀåµÇ¾ú½À´Ï´Ù.', [rCnt]), mtInformation, [mbOk], 0);        if rCnt > 0 then           BitBtn4Click(nil);°     end;        7     procedure TGA5903S.ccbRsnType10Change(Sender: TObject);     begini        BitBtn14.Visible   := (Trim(GetCode(ccbHolType10)) = '21') and (Trim(GetCode(ccbRsnType10)) = '2105');i        chk_AllDel.Visible := (Trim(GetCode(ccbHolType10)) = '21') and (Trim(GetCode(ccbRsnType10)) = '2105');      end;h  !     2 "    procedure TGA5903S.BitBtn11Click(Sender: TObject);0 #    begin4 $       AdvColumnGrid1.RemoveRows(AdvColumnGrid1.Row, 1);) %    end;d  &     2 '    procedure TGA5903S.BitBtn13Click(Sender: TObject);) (    begin% )       if ccbHolType10.ItemIndex < 0 then *       beginbE +          MessageDlg('±ÙÅÂ±¸ºĞÀ» ¼±ÅÃÇÏ¼¼¿ä.', mtInformation, [mbOk], 0);: ,          if ccbHolType10.CanFocus then ccbHolType10.SetFocus;[ -          exit; .       end;  /     % 0       if ccbRsnType10.ItemIndex < 0 then 1       beginbE 2          MessageDlg('±ÙÅÂ»çÀ¯¸¦ ¼±ÅÃÇÏ¼¼¿ä.', mtInformation, [mbOk], 0);: 3          if ccbRsnType10.CanFocus then ccbRsnType10.SetFocus;[ 4          exit; 5       end;  6       7     & 8       SelectDest(AdoQry, AdvColumnGrid1);b 9    end;e  :     2 ;    procedure TGA5903S.BitBtn12Click(Sender: TObject);e <    var =      i: Integer; >      rCnt: Integer;3 ?    begin/ @       if Trim(AdvColumnGrid1.Cells[1,1]) = '' then A       begini                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   H             MessageDlg('ÀúÀåÇÒ µ¥ÀÌÅÍ°¡ ¾ø½À´Ï´Ù.', mtInformation, [mbOk], 0);G             exit;          end;                            rCnt := 0;          with AdvColumnGrid1 do          beginA             for i:=0 to RowCount-1 do             begin                try=,                   if Trim(Cells[1, i+1]) = '' then                       Continue; +                   Insert_GAPSHOLDAY(AdoQry, i+1);                except                   on E : Exception do                   begin                      Continue;t                   end;o                end;                rCnt := rCnt + 1;o                Cells[11, i+1] := 'Y';         
             end;e          end;[          MessageDlg(Format('%d°ÇÀÇ µ¥ÀÌÅÍ°¡ ÀúÀåµÇ¾ú½À´Ï´Ù.', [rCnt]), mtInformation, [mbOk], 0);     S  //   if rCnt > 0 then       //      BitBtn4Click(nil);                 end;          C       procedure TGA5903S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,'         ACol: Integer; var CanEdit: Boolean);       begin          CanEdit := False; I          if AnsiCompareText(Trim(AdvColumnGrid1.Cells[11, ARow]), 'Y') = 0 then             exit;                   if ACol in [5, 7] then             CanEdit := True;h       end;                 end. ÿ       ÿend.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        hò¦     
     Lò¦"   ÔóS     ¼\W Lò¦lª   Lò¦ê       O  O  l ô                                                                                                                                                                                                                       Ükªlª      ôS økª–  ìSà¹ª                              †Â@–Â@à¹ª    ,mª          
   ‚                  °nª      ÿÕ  ôÿ        ôÿÿÿ                                               ¤§ƒ                     èWà¹ª                                                                        „Xà¹ª                                                       ¤s©        
Õ          ÿÿÿÿ               .   p?z     lş mª ¤ª        `       ,   J      2   Software\Microsoft\Windows\CurrentVersion\Explorer  03T.H      `C@ ¤V³         naggy            1      `C@ Loª         noncommercial            0      `C@ „oª"         noncommercial_label &   Lò¦¤+9ÜĞ…Ü0Ó°M†´lÒ´lÒúº´¿   HYW Lò¦   ØVW Lò¦   VW Lò¦   XW Lò¦   ìfW Lò¦   ìfW Lò¦   œ]W Lò¦   „TW Lò¦   gW Lò¦j    °Y    Å @xZ©        °pªÍû                Ütª   Àsª°pª        Xk©        Ltª        (°Y Z   ˆ¨Y Àsª            ´uª    ñvª)   ğvªo3        
                qª    ’   |®”        v©    6©ÔŒÒ                    $©¼Â¨    ä‡¨        °ŒÒìu©            Èu©                        Dv©        lv©|¯” *   p?z     èwz $©X÷\©  ÿ`       &   ì@z     xz $©ü÷\©   $   z   \Lz    ç±    íç±                   Ó(                   ƒ  ƒ                                     "   ì@z     xz @¾ªü÷x¾ª      ìAz     (xz @¾ª¨À÷x¾ª6   `b| Ìrª    ÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ       ø†| ˆ%B   ÌMz     	§@    Ôe| ˜rª           FGz 0i©$©           *   p?z     lş 0< ¤ª        `          ¸ÏT…¨   ìAz             tM÷    2   p?z     èwz ¨i©X÷ài©  ÿ`       NDOW0   >   ä)W    Å @Øsª¼o‘ Lò¦    ¬Z©        @'W P'W ü'W œ(W    œ¥@   Å @àsªà¤@*   Ì£@tªhå“ÿÿÿÿ                       H£@               ĞvY °pªÀsª    púY Hpª   tª            ’   |®”                                                                                                                                     |¯” ’   |®”                                                                                                                                     |¯” 6   4´Y    Å @Àsª     uª    Hpª¨pªÀsª³Y n³Y    H£@                     GA5903S          TForm ªş  L{ª    ¼uª    „—ª                 †Â@–Â@        äÛƒ Üuª7  ‘   (  |  «                   Øxª      ÿ`F©  ôÿ        ôÿÿÿ                                               šƒ                                                                                                                                                                                 yªz         î	    4÷½	`    ™ª    à˜ªÿÿÿÿ                                                                                                  yªhyª                    Üuª         zª    ´yª            X€6        `              Z                                    Üuª                                                   Üuª                 ÿ  
                   *   p?z     lş ÜuªÀ’ª      ÿ`          ìAz             tM÷    N   4sƒ Üuª Ğ                   
         ÿ                         N   4sƒ Üuª                   
         ÿ                         :   8Oz     	§@    \×ƒ Üuª           FGz ìyª         ´Nz                    j   ¤£         pzª˜zª¸zª          Ì                     xe’ÿÿÿÿ                        Üuª    î	 *   p?z     èwz zªÀ’ª@zª  ÿ`       "   ì@z     xz zªü÷@zª      ìAz     (xz zªtM÷@zª"   ,Ú    Å @Üuª°$©|õ=Ù f  šƒ    ß  L{ª            D}ª      ¬    @|ª    ¸™ƒ ,z Îƒ ¼Ïƒ pz xôƒ èz ğz ¤» @w‚ ”Õƒ ì&z äÑƒ ø» ,Óƒ |û $,z ¤Ûƒ Ì+z ,„ |Ìƒ Tr‚ pw‚ ¼v‚ °ğ xl‚ „Øƒ xi‚ øï üï xÙƒ ğ!‚ dû tñ ğü lÛƒ 8Úƒ Pş äÛƒ t"‚ j‚ Àj‚ Üd‚ ¤j‚ XÆƒ ˆâƒ `>‚ œïƒ üòƒ ¸ñƒ ø>‚ ü>‚ 4ôƒ \=‚ äk‚ (ûƒ ~‚ (h‚ €„ Àƒ ¼Âƒ „ Ñƒ „Ñƒ `„ @Îƒ  „  öƒ „ hÛƒ TGA5903S                                                                                                                                                                                                                                                       D}ªTGA5903SL{ª ›ƒ ^ GA5903T                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
       Ì`6       rÓ       ìd6       °iÓ       €Ô       ,€ª       t¾       (¾       ”nÓ       ¾       ì¾       L¾       ÌşÓ         Column 0 XW†       üª        À=         Column 5 èçğxv©ìfó   ÙW†XÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿW†Xáşäãúäâøåàöãx²{Y'0N5ĞîÕW†XÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿW†Xäÿçvw5K85K82l5V‘_;Y@ĞîÕW†XÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿW†Xóùôñ÷òb–gj±ouÄ'd2‹ªÓòÕW†XÿÿÿRH>RH>RH>RH>RH>W†Xøûù÷úøÛÿÜDƒKV^½ÿ¾ãîäàëáW†XÿÿÿRH>Ñ¸¨Ñ¸¨Ñ¸¨Ñ¸¨W†XúıûùüúW†X•Ôœ<ƒD\åğæãîäW†XÿÿÿRH>ÿëÛÿúé£ˆsÿëÛW†Xçÿé}£k¨pf£kÛÿàGŠLW‚WÕşØW†XÿÿÿRH>ıíàÿúé£ˆsıíàW†Xÿşÿıüşşşşüüüöù÷vF.îõîìóìW†XÿÿÿRH>ÿòåÄ«›˜‡zÿòåW†XW†XW†XW†XW†XvF.vF.vF.W†XW†XÿÿÿRH>ÿÿ÷ÿşşÿşıÿııÿşşÿöâRH>ÿÿÿvF.û®‡û®‡û®‡vF.ÿÿÿÿÿÿRH>ÿÿ÷ÿşıÿüùRH>RH>RH>RH>vF.vF.vF.û®‡vF.vF.vF.ÿÿÿRH>ÿÿøİÏÃÿıöRH>óŞÏçÕÄRH>ÿÿÿÿÿÿû®‡û®‡vF.ÿÿÿÿÿÿÿÿÿRH>ÿÿùÿÿôÿıöRH>óŞÏRH>ÿÿÿÿÿÿÿÿÿû®‡û®‡vF.ÿÿÿÿÿÿÿÿÿRH>ÿÿ÷ÿÿ÷ÿşòRH>RH>ÿÿÿÿÿÿÿÿÿÿÿÿû®‡û®‡vF.ÿÿÿÿÿÿÿÿÿRH>RH>RH>RH>RH>ÿÿÿÿÿÿvF.vF.vF.vF.vF.ÿÿÿÿÿÿÿÿÿ      	TADOQueryAdoQry
ConnectionGADMCOS.ADOConn
Parameters LeftàTop¨   	TADOQuery	ADOQuery1
ConnectionGADMCOS.ADOConn
Parameters Left¸Top¨    
clHotLightFont.CharsetANSI_CHARSET
Font.ColorclWhiteFont.Heightô	Font.Name   t­¼¹´Ì
Font.StylefsBold 
ParentFontTabOrder  TRzPanelRzPanel7LeftÛ TopLWidthZHeightCaption   pÈŒÖD±Ä³Color
clHotLightFont.CharsetANSI_CHARSET
Font.ColorclWhiteFont.Heightô	Font.Name   t­¼¹´Ì
Font.StylefsBold 
ParentFontTabOrder  TColumnComboBoxccbJobType2Left7Top5Width‚ HeightColorclWindowVersion1.3.1.1Visible	Ctl3D	ColumnsColorclWindow
ColumnTypectTextWidth}	AlignmenttaLeftJustifyFont.CharsetDEFAULT_CHARSET
Font.ColorclWindowTextFont.Heightô	Font.Name   t­¼¹´Ì
Font.Style  ColorclWindow
ColumnTypectTextWidth 	AlignmenttaLeftJustifyFont.CharsetDEFAULT_CHARSET
Font.ColorclWindowTextFont.Heightô	Font.Name   t­¼¹´Ì
Font.Style   
ComboItems 
EditColumnÿ
EditHeight	DropWidth}
DropHeightÈ Enabled	Font.CharsetDEFAULT_CHARSET
Font.ColorclWindowTextFont.Heightô	Font.Name   t­¼¹´Ì
Font.Style 	GridLines		ItemIndexÿLookupColumn ParentCtl3D
ParentFont
SortColumn TabOrder  TBitBtnBitBtn17LefthTop
WidthPHeightCaption   pÈŒÖFont.CharsetHANGEUL_CHARSET
Font.ColorclWindowTextFont.Heightô	Font.Name   t­¼¹´Ì
Font.Style 
ParentFontTabOrder
Glyph.Data
:  6  BM6      6  (                   ƒ  ƒ             3   f   ™   Ì   ÿ    3  33  f3  ™3  Ì3  ÿ3   f  3f  ff  ™f  Ìf  ÿf   ™  3™  f™  ™™  Ì™  ÿ™   Ì  3Ì  fÌ  ™Ì  ÌÌ  ÿÌ   ÿ  3ÿ  fÿ  ™ÿ  Ìÿ  ÿÿ    3 3 3 f 3 ™ 3 Ì 3 ÿ 3  33 333 f33 ™33 Ì33 ÿ33  f3 3f3 ff3 ™f3 Ìf3 ÿf3  ™3 3™3 f™3 ™™3 Ì™3 ÿ™3  Ì3 3Ì3 fÌ3 ™Ì3 ÌÌ3 ÿÌ3  ÿ3 3ÿ3 fÿ3 ™ÿ3 Ìÿ3 ÿÿ3   f 3 f f f ™ f Ì f ÿ f  3f 33f f3f ™3f Ì3f ÿ3f  ff 3ff fff ™ff Ìff ÿff  ™f 3™f f™f ™™f Ì™f ÿ™f  Ìf 3Ìf fÌf ™Ìf ÌÌf ÿÌf  ÿf 3ÿf fÿf ™ÿf Ìÿf ÿÿf   ™ 3 ™ f ™ ™ ™ Ì ™ ÿ ™  3™ 33™ f3™ ™3™ Ì3™ ÿ3™  f™ 3f™ ff™ ™f™ Ìf™ ÿf™  ™™ 3™™ f™™ ™™™ Ì™™ ÿ™™  Ì™ 3Ì™ fÌ™ ™Ì™ ÌÌ™ ÿÌ™  ÿ™ 3ÿ™ fÿ™ ™ÿ™ Ìÿ™ ÿÿ™   Ì 3 Ì f Ì ™ Ì Ì Ì ÿ Ì  3Ì 33Ì f3Ì ™3Ì Ì3Ì ÿ3Ì  fÌ 3fÌ ffÌ ™fÌ ÌfÌ ÿfÌ  ™Ì 3™Ì f™Ì ™™Ì Ì™Ì ÿ™Ì  ÌÌ 3ÌÌ fÌÌ ™ÌÌ ÌÌÌ ÿÌÌ  ÿÌ 3ÿÌ fÿÌ ™ÿÌ ÌÿÌ ÿÿÌ   ÿ 3 ÿ f ÿ ™ ÿ Ì ÿ ÿ ÿ  3ÿ 33ÿ f3ÿ ™3ÿ Ì3ÿ ÿ3ÿ  fÿ 3fÿ ffÿ ™fÿ Ìfÿ ÿfÿ  ™ÿ 3™ÿ f™ÿ ™™ÿ Ì™ÿ ÿ™ÿ  Ìÿ 3Ìÿ fÌÿ ™Ìÿ ÌÌÿ ÿÌÿ  ÿÿ 3ÿÿ fÿÿ ™ÿÿ Ìÿÿ ÿÿÿ   €  €   €€ €   € € €€  ÀÀÀ €€€  LLL ²²² ååå È¬( àÌf òê¿ µ›$ Øéì ™3f Ğu£ ìÆÙ doq ™¨¬ âïñ                                                                     èèèèèèèèèèèèè‚	‚èèèèèèèèèèèèè¬¬è^^^^^^^^^^^‚			è¬è^×××××××××ß			‚èèèèèèèèèèß¬è^×ãããããßßß			‚èèè¬¬¬¬¬ßßß¬èè^××××ã]³³×ˆ	‚èèèèèèè¬ãã×ã¬èèè^×ãããæ³³³×Vèèèèè¬¬¬ãããã×Vèèèè^××××æ×æ³³Vèèèèèèèèã×ãããVèèèè^×ãããæ××æ³Vèèèèè¬¬¬ã××ããVèèèè^×××××æææ]ßèèèèèèèèèãããßèèèè^×ãããããã^èèèèè¬¬¬¬¬ãèèèè^××××××××××^èèèèèèèèèèèèèèèèèè^×ããããã×^^^^èèèèè¬¬¬¬¬èèèèè^×××××××^ã^èèèèèèèèèèèèãèèèèè^×××××××^^èèèèèèèèèèèèèèèèèèè^^^^^^^^^èèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèèè	NumGlyphs  TBitBtnBitBtn18Left¹Top
WidthPHeightCaption   ÑÅ@ÁÀ¼XÖFont.CharsetHANGEUL_CHARSET
Font.ColorclWindowTextFont.Heightô	Font.N­¼¹´Ì
Font.Style 
ParentFontTabOrder
Glyph.Data
:  6  BM6      6   (                  ØªØª`   TGA5903S    ğªğªH   GA5903S ªª4   ªª(           Ì#h6    	÷            spYear1    H£@˜jÒ      B  TĞÜuªLÌ'                          †Â@–Â@œ§©     *rdª        %  ë                œ½†      ÿÄ½†  ôÿ        ôÿÿÿ  %    ;                                 ¤§ƒ                                                                                                                                                                                ¤’ªz         j
^    4÷|	`    ôt¨    ¨r¨ÿÿÿÿ                                                                                                  ¼ô¨    ÿÿÿÿÿÿÿÿœ§©                                 ìAz             tM÷    B   t)   [
XfÓei    ôÿÿÿ   ±¼¸²Ã¼                          2  x{ Üuªè!(                          †Â@–Â@dª    ÔC‚  “ª          R   ë                ô!(      ÿü	©  ôÿ        ôÿÿÿ  )     %                                 ¤§ƒ                                                                                                                                                                                 
©                   4÷`     R©PG©Ì!(                                                                                                     $r¨                         0     H£@                     Panel1  .  x{ ÜuªL•ª                          †Â@–Â@Üuª    ÔC‚ X•ª           Z  ë                ¬—ª      ÿÔ—ª  ôÿ        ôÿÿÿ   Z     Z                                 ¤§ƒ                                                                                                                                                                                ø—ªz         p
    4÷°	`    0ª    ª                                                                                                    ˜ª                           H£@<2«[   _      H£@|!(      *   p?z     lş X•ªÀ’ª      ÿ`       &   © X•ª                ¬‚ X•ª   ìAz             tM÷    j   ¤£         |˜ª¤˜ªÄ˜ª          Ì                     0$ ÿÿÿÿ                        X•ª        *   p?z     èwz ˜ªÀ’ªL˜ª  ÿ`       "   ì@z     xz ˜ªğ€L˜ª      ìAz     (xz ˜ª´÷L˜ª   H£@ô˜ª         X•ªÄ  
         H£@™ª         X•ªœ  1 then
B   ÌMz     	§@    Ôe| d£ª           FGz pt©p™ª            j   T±z         èt© n©@n©          Ì     xÆz 0™ªTÆz 0™ª0J‘ÿÿÿÿ                        0™ª …       	   2004    &   © ´K©                ¬‚ ´K©j   ¤£         °	ÕtšªØ	Õ          Ì                     øÄ—ÿÿÿÿ                        ´K©        "   ì@z     xz šªü÷Dšª            Panel2  .  x{ Üuªœšª                          †Â@–Â@X•ª    ÔC‚ ¨šª           ë                Ôœª      ÿüœª  ôÿ        ôÿÿÿ        Z                                 ¤§ƒ                                                                                                                                                                                 ªz         ğ    4÷£	`    x¢ª    P¢ª                                                                                                 <ª                         *   p?z     lş ¨šªÀ’ª      ÿ`       &   © ¨šª                ¬‚ ¨šª   ìAz             tM÷    j   ¤£         ¤ªÌªìª          Ì                      “ÿÿÿÿ                        ¨šª        *   p?z     èwz <ªÀ’ªtª  ÿ`       "   ì@z     xz <ªü÷tª      ìAz     (xz <ª´÷tª   H£@ª         ¨šªœ§©ry: TADO   H£@Dª         ¨šªœ§©olean=Tr   H£@än	1   <            BitBtn6 6  ,Y| Üuªtª                          †Â@–Â@¨šª    ( €ª¾      Z       @                 (¡ª      ÿP¡ª  ôÿ        ôÿÿÿë                                         ¤§ƒ                                                                                                        Üuª                                                                   t¡ª°Ñw        Ş     4÷–	`                                                                                                                                  ¡ª´ ª       ÿÿÿÿ    6   `b| è ª  Ä   ÿÿÿÿÿÿÿÿÿÿÿÿìéØ       ø†| €ªB   ÌMz     	§@    Ôe| ´ ª          FGz p¥ª                *   p?z     lş €ª ¤ª      ÿ`       &   © €ª                ¬‚ €ª   ìAz             tM÷    ^   lEz         ì¡ª¢ª4¢ª          Ì                     Hï ÿÿÿÿ                        *   p?z     èwz ¡ª ¤ªÈ¡ª  ÿ`       "   ì@z     xz ¡ªü÷È¡ª      ìAz     (xz ¡ª´÷È¡ª   H£@d¢ª         €ªT  lt := Tr   H£@Œ¢ª         €ª,  mIndex, *   p?z     lş è%À’ª      ÿ`             ÀÏ     H£@è¢ª         à¹ªÜ   Widt\   *   p?z     lş à¹ª ¤ª        `       &   © à¹ª                ¬‚ à¹ª   ìAz             ø*ÿ    6   `b| 0™ª    ÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿÿ€€        l{| ´K©.   p?z     lş ´K© ¤ª        `       ,   :   ÏÄû!  ÿÿÿÿÿ       ÿÿÿÿŠ       :                     Column 4 vio       ¤ªB   À’ªS   F
LFÃ S    ôÿÿÿ  ±¼¸²Ã¼                             H£@0À=      ¨À÷   *   p?z     èwz @¾ªX÷x¾ª  ÿ`          	   ÀúÀå       H£@Tv…            ”±@p´š6  6  6     H£@£       z   \Lz    ş×        ş×          0        (                                                          z   \Lz                                         (                   s  s                             Ì¤ª             termtype  ÷         0      `C@ ¦ª         termtype_label        	   Unlimited ¬   `C@ @¦ª         trial ¬         0      `C@ x¦ª      
   register.X           14     `C@ ¬¦ª      
   register.Y           7 mm   `C@ à¦ª      
   register.Z           0      `C@ §ª   Ø6@ L­ä;¬            2000103 6   È­@            ¸z§                            ØA@ ”§ª   6   È­@            q                         0 A°?à  ÌÌÌ ÿÌÌ  ÿÌ 3ÿÌ fÿÌ ™ÿÌ ÌÿÌ ÿÿÌ   ÿ 3 ÿ f ÿ ™ ÿ Ì ÿ ÿ ÿ  3ÿ 33ÿ f3ÿ ™3ÿ Ì3ÿ ÿ3ÿ  fÿ 3fÿ ffÿ ™fÿ Ìfÿ ÿfÿ  ™ÿ 3™ÿ f™ÿ ™™ÿ Ì™ÿ ÿ™ÿ  Ìÿ 3Ìÿ fÌÿ ™Ìÿ ÌÌÿ ÿÌÿ  ÿÿ 3ÿÿ fÿÿ ™ÿÿ Ìÿÿ ÿÿÿ   €  €   €€ €   € € €€  ÀÀÀ €€€  LLL ²²² ååå È¬( àÌf òê¿ µ›$ Øéì ™3f Ğu£ ìÆÙ doq ™¨¬ âïñ                                                                     R + ''')    ,©ª,©ªˆ             ');
      Sql.Add(' BEGIN                                                    ');
      Sql.Add('    INSERT INTO GAPSYHDAY (YR,                            ');
      Sql.Add('                           C_IN_DTE,                      ');
      Sql.Add('                           PYDY_F,                        ');
      Sql.Add('                           PYDY_H,                        ');
      Sql.Add('                           EDIT_DTE,                      ');
      Sql.Add('                           EDIT_ID)                       ');
      Sql.Add('                   VALUES (''' + YR     + ''',            ');
      Sql.Add('                           ''' + CINDTE + ''',            ');
      Sql.Add('                           '   + IntToStr(FDays)  + ',    ');
      Sql.Add('                           '   + IntToStr(HDays)  + ',    ');
      Sql.Add('                           CONVERT(CHAR(8),GETDATE(),112),');
      Sql.Add('                           ''' + Trim(s_UserID)   + ''' ) ');
      Sql.Add('             RETURN                                       ');
      Sql.Add('          END                                             ');
      Sql.Add('          ELSE BEGIN                                      ');
      Sql.Add('             UPDATE GAPSYHDAY SET                         ');
      Sql.Add('                C_IN_DTE = ''' + CINDTE + ''',            ');
      Sql.Add('                PYDY_F   = '   + IntToStr(FDays)  + ',    ');
      Sql.Add('                PYDY_H   = '   + IntToStr(HDays)  + ',    ');
      Sql.Add('                EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112),');
      Sql.Add('                EDIT_ID  = ''' + Trim(s_UserID)   + '''   ');
      Sql.Add('             WHERE YR = '''    + YR     + '''             ');
      Sql.Add('             RETURN                                       ');
      Sql.Add('          END                                             ');

      ExecSQL;

   end;

end;

procedure TGA5903S.SetQry_GAPSHOLDAY(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                     ');
      Sql.Add('        A.YR,                                                     ');
      Sql.Add('        B.NM,                                                     ');
      Sql.Add('        A.PDTE,                                                    ');
      Sql.Add('        A.CLS_CD,                                                 ');
      Sql.Add('        A.RSN_CD,                                                 ');
      Sql.Add('        A.PYDY,                                                   ');
      Sql.Add('        A.REM,                                                    ');
      Sql.Add('        B.COST_UNT_CD,                                            ');
      Sql.Add('        B.JOBTYPE_CD,                                             ');
      Sql.Add('        E.CODNAME      CLS_NM,                                    ');
      Sql.Add('        C.DEPT_NM,                                                ');
      Sql.Add('        D.RSN_NM Ğ     d­”         ÄµªÄµªÈ   WIN32   ØµªØµª´        #©p”   CPU3$      d­”         ¶ª¶ª\   VER110   ¶ª ¶ªH        #©p”   VER1$      d­”          #©p”   VER1      d­” ¸µª     #©p”   VER1¨     d­”         œ¶ªœ¶ªH   VER145  °¶ª°¶ª4       Dl©¬…¨$   VER150  hv¨8Ğ«         d­”         `k©`k©   NATIVECO(     d­”         ·ª·ªˆ   ASSEMBLER    û¨ û¨p        #©p”   CPU3$      d­” l¶ª    h·ªh·ª<   WIN32   |·ª|·ª(       `k©`k©   MSWINDOWà  ;  LLÜuªDª    Ô¢ª                  †Â@–Â@ “ª    ¨·ª9  /   6      ˆ              Ü™ªÀù¨      ÿÌË'  ôÿ        ôÿÿÿ                                               ¤§ƒ                                                                                                                                                                                °U©                   4÷`    Lo©    u©                                                                                                                        Æ  *     à¹ª   .  °F¨·ª        HM©                  †Â@–Â@¨·ª    à¹ª              Ú                 ü¢ª      ÿ$£ª  ôÿ        ôÿÿÿ                                               ¤§ƒ                                                                                                                                                                                H£ª                   4÷ø`        ô	Õ    ÿÿÿÿ                                                                                                  ´K©mª´K©¨·ª ^¨·ªĞ^¨·ª6  ,Y| ÜuªU©                          †Â@–Â@ “ª    ( ¼ªˆ  -   Z       @             ü
Õèo©      ÿ¸¾ª  ôÿ        ôÿÿÿ                                               ¤§ƒ                                                                                                        Üuª                                                                   Ü¾ª                    4÷ë`                                                                                                                                  ø¾ªto©       ÿÿÿÿ    j   T±z         |¤ª\rª|rª          Ì     xÆz ¨o©TÆz ¨o©¸“ÿÿÿÿ                        ¨o© … ˆ   ØA@ ”ŠÔ   &   © ¼ª                ¬‚ ¼ª   ìAz             tM÷    ^   lEz         T¿ª|¿ªœ¿ª          Ì                     Oÿÿÿÿ                        *   p?z     èwz ø¾ªX÷0¿ª  ÿ`       "   ì@z     xz ø¾ªü÷0¿ª      ìAz     (xz ø¾ª¨À÷0¿ª         BitBtn3    &   © ¼%                ¬‚ ¼%      0   >2  ¬+ĞÜuªPÔ    ìN                  †Â@–Â@<K    (~Î Àª    Ú     5  Ã                 <òª      ÿdòª  ôÿ        ôÿÿÿ  5                                     ¤§ƒ                                                                                                                                                                                ˆòªz         ê	    4÷”`     ¾    x¾                                                                                                   ¤òª               Œ`6          @              ÿ    ?   
                                              ÿÿÿÿÿÿÿÿ       À                                                                       4?À"„Ô                   ÀÀÀ *                              
            ÿ                ÿÿÿÿ                              @»<d»<ˆ»<¬»<Ğ»<ô»<                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   Üuª                                                                                                                                  ÿ   ÿÿÿÿÿÿÿÿ         ¼<»<Ğ¼<                                                                                    (®    œ¯ ¹<´<·<    `·<@ı†$¹<T¹< 
 @ M \ y ^ r d                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  ¶Êê ÿÿÿ                  ÿ            ÿÿÿ       X6,[6                  ÿÿÿÿÿÿÿÿ Ä¹<          ¹<lº<Ôº<º<»<          * Ê#a‘         D¾                        ÿÿÿÿ                                                                    ÿÿÿÿ                                                                      ÿÿÿÿÿÿÿÿ                                        
                             ÿÿÿÿ                                                                      o                      ¸´                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    œÁ<ÌÁ<        ^6    ì¹<                                           ü¯    ³H³        ÜóªD÷ª¼¬ğ­                                                           €€€ ÿÿÿ           
                                                               ÿÿÿ àßã               ^6                                                             (Á<                                         Â<                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    ,Â<<^6        Hıª                                                    
      <Á<            ˆ^6                 ÿÿÿÿÿÿÿÿ   ¬½<                         º<            õœÉ@_6ô¾    T¾ ¾ÿÿÿÿ    Ü¾                                *   p?z     lş  Àª,pÓ      ÿ`       &   ©  Àª                ¬‚  Àª   ìAz             ø*ÿ    j   ¤£         óª4óªTóª    §     Ì                     0#’ÿÿÿÿ                         Àª        *   p?z     èwz ¤òª,º<Üòª  ÿ`       "   ì@z     xz ¤òªü÷Üòª      ìAz     (xz ¤òªø*ÿÜòª&   !… ˆ¾              øoÓ&   !… ô¾              Ø¾&   !… üf6           	       6  ,™É Àª                              †Â@–Â@ Àª    8ÆÜóª    1        ë                 öª      ÿ8öª  ôÿ        ôÿÿÿı     ı                                   ¤§ƒ                                                                                                                                                                                \öªz         ¸    4÷ı`                ÿÿÿÿ                                                                                                xöª                         Àªÿÿÿÿ*   p?z     lş Üóª,pÓ      ÿ`       &   © Üóª                ¬‚ Üóª   ìAz             tM÷    j   ¤£         àöª÷ª(÷ª          Ì                     @sÿÿÿÿ                        Üóª        *   p?z     èwz xöªX÷°öª  ÿ`       "   ì@z     xz xöªü÷°öª      ìAz     (xz xöª¨À÷°öª’  8’É Àª        4ıª                  †Â@–Â@ Àª    8ÆD÷ª    1        ë                  Ôùª    ÿÿÿ üùª  ôÿ        õÿÿÿı     ı                                   ¤§ƒ                                                                                                                                                                                 úªz         º    4÷¢`    ä	<8%­\‰…ÿÿÿÿ                                                                                                <úª                        ûªDÖCÄıª ÔèÜC8ª¬AÌ ÀªP@Ì ÀªX=Ì ÀªCÌ ÀªCÌ Àª  ÿŒ¯8Ô;¸­P­ôÓ;ŒÔ;t­­*   p?z     lş D÷ªX÷      ÿ`       &   © D÷ª                ¬‚ D÷ª   ìAz             ¨À÷    j   ¤£         ¤úªÌúªìúª          Ì                     (Ú“ÿÿÿÿ                        D÷ª        *   p?z     èwz <úªX÷túª  ÿ`       "   ì@z     xz <úªü÷túª      ìAz     (xz <úª¨À÷túª.  ¤ÉD÷ª                              †Â@–Â@D÷ª    8Æûª      n      ¨                 \ıª      ÿ„ıª  ôÿ                                                          ¤§ƒ                                                                                                                                                                                ¨ıªÔ³Ñw        ¼    4÷¯`                ÿÿÿÿ                                      






   H£@ÔßC         ì3É    `[‘0³*   p?z     lş ûªX÷      ÿ`       &   © ûª                ¬‚ ûª   ìAz             ø*ÿ    ö  ´ÑÇD÷ª                              †Â@–Â@D÷ª    d	ÈÄıªŒ      Z      ‚               üßCèÔ      ÿÔ  ôÿ    ŒÔ;                                                  ¤§ƒ                                                                                                     |òÎD÷ª                                                       4Ô        ¸ÿª          ÿÿÿÿ    ÿÿÿÇÇÊ ÿÿÿÒÓØ ÿÿÿÿÿÿÿÿÿÿÿÿxÔÔÀÔ0Ô                   €€€ ÿÿÿ                              J   ÌMz     	§@    HÈÄıª           FGz ô<                       >2  ¬+ĞÜuªĞ9    7«                  †Â@–Â@ˆÖ;    (~Î  «    ¥     j  Ã                 ¼3«      ÿä3«  ôÿ        ôÿÿÿ  j                                     ¤§ƒ                                                                                                                                                                                4«z         Ö    4÷ f    "    ğ "                                                                                                   $4«               ÿÓ          @              ÿ    ?   
                                    =         ÿÿÿÿÿÿÿÿ       À                                                                       àÙ;¤Ô4k†                   ÀÀÀ                               
            ÿ                ÿÿÿÿ                              ¨…(Ì…(ğ…(†(8†(\†(                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   Üuª                                                                                                   Üuª                          ÿ   ÿÿÿÿÿÿÿÿ         €†(„…(8‡(                                                                                    Øµ    L·¬ƒ(°½Ø½    ‚(h†ÔĞƒ( „( 
 @ M \ ^ K U À                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
















































  Œ(i…                  ÿÿÿÿÿÿÿÿ p„(          <„(À„((…(\…(p…(          * `!°…Ô         şÓ                        ÿÿÿÿ                                                                    ÿÿÿÿ                                                                      ÿÿÿÿÿÿÿÿ                                        
                             ÿÿÿÿ                                                                      o                      ì?«                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    à‹(Œ(        ¨k…    ˜„(                                           ¬·    Èºøº        \5«ì8«„´ µ                                                           €€€ ÿÿÿ           
                                                               ÿÿÿ àßã               ¼k…                                                             l‹(                                        DŒ(                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      






































































































procedure TGA5903S.BitBtn16Click(Sender: TObject);
begin
   RzPageControl2.ActivePageIndex := 1;
//   ClearControl(RzPageControl1.ActivePageIndex, RzPageControl2.ActivePageIndex);
   BitBtn4Click(nil);
end;

procedure TGA5903S.BitBtn8Click(Sender: TObject);
begin
   RzPageControl2.ActivePageIndex := 0;
   ClearControl(RzPageControl1.ActivePageIndex, RzPageControl2.ActivePageIndex);
end;

procedure TGA5903S.BitBtn4Click(Sender: TObject);
begin
   InitGrid(AdvcolumnGrid3);
   SetQry_GAPSHOLDAY(AdoQry);
   Disp_GAPSHOLDAY(AdoQry, AdvcolumnGrid3);
end;

procedure TGA5903S.BitBtn15Click(Sender: TObject);
begin
   InitGrid(AdvColumnGrid1);
end;

procedure TGA5903S.BitBtn5Click(Sender: TObject);
begin
   ClearControl(RzPageControl1.ActivePageIndex);

   SetQry_GAPSYHDAY(spYear1.Text, AdoQry);
   Disp_GAPSYHDAY(AdoQry);
end;

procedure TGA5903S.BitBtn3Click(Sender: TObject);
begin
   try
      Save_GAPSYHDAY(AdoQry,
                     spYear1.Text,
                     FormatDateTime('YYYYMMDD', DTP1.Date),
                     Trunc(nedt_FDays.Value),
                     Trunc(nedt_HDays.Value));
   except
      on E : Exception do
      begin
         MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ ÀúÀåÇÒ ¼ö ¾ø½À´Ï´Ù.', mtError, [mbOk], 0);
         exit;
      end;
   end;
   MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ ÀúÀåÇÏ¿´½À´Ï´Ù.', mtInformation, [mbOk], 0);
end;

procedure TGA5903S.BitBtn14Click(Sender: TObject);
begin
   if GetMAX_YR < Copy(Get_SYS_DATE,1,4) then
   begin
      if MessageDlg( Format('ÇØ´ç³âµµ(%s)¿¡ Æ¯º°(¿©¸§)ÈŞ°¡ »êÁ¤ ±âÁØÁ¤º¸°¡ µî·ÏµÇ¾î ÀÖÁö ¾Ê½À´Ï´Ù.' + #13#10 +
                            'µî·ÏÇÏ½ÅÈÄ ÀÛ¾÷ÇÏ¼¼¿ä. ' + #13#10 +
                            'µî·ÏÇÏ½Ã°Ú½À´Ï±î?', [Copy(Get_SYS_DATE,1,4)]), mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         exit;
      RzPageControl1.ActivePageIndex := 0;
      RzPageControl2.ActivePageIndex := 1;
   end;

   if chk_AllDel.Checked then
      DelSHoliday(AdoQry);
   SetSHoliday(AdoQry, AdvColumnGrid1);
   BitBtn12Click(nil);
end;

procedure TGA5903S.AdvColumnGrid3CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if Copy(Get_SYS_DATE,1,4) <> Trim(spYear3.Text) then
      exit;

   if ACol in [5,7] then
      CanEdit := True;
end;

procedure TGA5903S.AdvColumnGrid3CellsChanged(Sender: TObject; R: TRect);
begin
   AdvColumnGrid3.Cells[11, AdvColumnGrid3.Row] := 'Y';
end;

procedure TGA5903S.BitBtn10Click(Sender: TObject);
begin
   with AdvColumnGrid3 do
   begin
      if Trim(Cells[1, Row]) = '' then
      begin
         MessageDlg('»èÁ¦ÇÒ µ¥ÀÌÅÍ°¡ ¾ø½À´Ï´Ù. ', mtInformation, [mbOk], 0);
         exit;
      end;

      if MessageDlg(Format('¼±ÅÃÇÏ½Å %s(%s) »ç¿øÀÇ ±ÙÅÂÁ¤º¸(%s-%s)¸¦ »èÁ¦ÇÏ½Ã°Ú½À´Ï±î?',
                           [Trim(Cells[2,Row]),
                            Trim(Cells[1,Row]),
                            Trim(Cells[3,Row]),
                            Trim(Cells[4,Row])]), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
         try

            Delete_GAPSHOLDAY(AdoQry, Trim(Cells[8,Row]),
                                      Trim(Cells[1,Row]),
                                      Trim(Cells[9,Row]),
                                      Trim(Cells[10,Row]),
                                      DeleteBar(Trim(Cells[6,Row])));
         except
            on E : Exception do
            begin
               MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ »èÁ¦ÇÒ ¼ö ¾ø½À´Ï´Ù.', mtError, [mbOk], 0);
               exit;
            end;
         end;
         MessageDlg('¿äÃ»ÇÏ½Å µ¥ÀÌÅÍ¸¦ »èÁ¦ÇÏ¿´½À´Ï´Ù.', mtInformation, [mbOk], 0);
         BitBtn4Click(nil);
   end;

end;

procedure TGA5903S.BitBtn9Click(Sender: TObject);
var
  i: Integer;
  rCnt: Integer;
begin
   if Trim(AdvColumnGrid3.Cells[1,1]) = '' then
   begin
      MessageDlg('ÀúÀåÇÒ ³»¿ªÀÌ ¾ø½À´Ï´Ù.', mtInformation, [mbOk], 0);
      exit;
   end;

   rCnt := 0;
   with AdvColumnGrid3 do
   begin
      for i:=0 to RowCount-1 do
      begin
         if AnsiCompareText(Trim(Cells[11, i+1]), 'Y') = 0 then
         begin
            try
               Save_GAPSHOLDAY(AdoQry, Trim(Cells[8, i+1]),
                                       Trim(Cells[1, i+1]),
                                       Trim(Cells[9, i+1]),
                                       Trim(Cells[10,i+1]),
                                       DeleteBar(Trim(Cells[6,i+1])),
                                       Trim(Cells[7, i+1]),
                                       StrToIntDef(Trim(Cells[5,i+1]),0));
            except
               on E : Exception do
               begin
                  Continue;
               end;
            end;
            rCnt := rCnt + 1;
         end;
      end;
   end;
   MessageDlg(Format('%d°ÇÀÇ µ¥ÀÌÅÍ°¡ ÀúÀåµÇ¾ú½À´Ï´Ù.', [rCnt]), mtInformation, [mbOk], 0);
   if rCnt > 0 then
      BitBtn4Click(nil);
end;

procedure TGA5903S.ccbRsnType10Change(Sender: TObject);
begin
   BitBtn14.Visible   := (Trim(GetCode(ccbHolType10)) = '21') and (Trim(GetCode(ccbRsnType10)) = '2105');
   chk_AllDel.Visible := (Trim(GetCode(ccbHolType10)) = '21') and (Trim(GetCode(ccbRsnType10)) = '2105');
end;

procedure TGA5903S.BitBtn11Click(Sender: TObject);
begin
   AdvColumnGrid1.RemoveRows(AdvColumnGrid1.Row, 1);
end;

procedure TGA5903S.BitBtn13Click(Sender: TObject);
begin
   if ccbHolType10.ItemIndex < 0 then
   begin
      MessageDlg('±ÙÅÂ±¸ºĞÀ» ¼±ÅÃÇÏ¼¼¿ä.', mtInformation, [mbOk], 0);
      if ccbHolType10.CanFocus then ccbHolType10.SetFocus;
      exit;
   end;

   if ccbRsnType10.ItemIndex < 0 then
   begin
      MessageDlg('±ÙÅÂ»çÀ¯¸¦ ¼±ÅÃÇÏ¼¼¿ä.', mtInformation, [mbOk], 0);
      if ccbRsnType10.CanFocus then ccbRsnType10.SetFocus;
      exit;
   end;


   SelectDest(AdoQry, AdvColumnGrid1);
end;

procedure TGA5903S.BitBtn12Click(Sender: TObject);
var
  i: Integer;
  rCnt: Integer;
begin
   if Trim(AdvColumnGrid1.Cells[1,1]) = '' then
   begin
      MessageDlg('ÀúÀåÇÒ µ¥ÀÌÅÍ°¡ ¾ø½À´Ï´Ù.', mtInformation, [mbOk], 0);
      exit;
   end;


   rCnt := 0;
   with AdvColumnGrid1 do
   begin
      for i:=0 to RowCount-1 do
      begin
         try
            if Trim(Cells[1, i+1]) = '' then
               Continue;
            Insert_GAPSHOLDAY(AdoQry, i+1);
         except
            on E : Exception do
            begin
               Continue;
            end;
         end;
         rCnt := rCnt + 1;
         Cells[11, i+1] := 'Y';

      end;
   end;
   MessageDlg(Format('%d°ÇÀÇ µ¥ÀÌÅÍ°¡ ÀúÀåµÇ¾ú½À´Ï´Ù.', [rCnt]), mtInformation, [mbOk], 0);
//   if rCnt > 0 then
//      BitBtn4Click(nil);

end;

procedure TGA5903S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
   if AnsiCompareText(Trim(AdvColumnGrid1.Cells[11, ARow]), 'Y') = 0 then
      exit;

   if ACol in [5, 7] then
      CanEdit := True;
end;

end.
