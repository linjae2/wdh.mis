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
    GroupBox1: TGroupBox;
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
    procedure BitBtn17Click(Sender: TObject);
    procedure BitBtn18Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);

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

    function  GetNextSEQ(aID: String): String;
    function  GetCdToNM(CD: String): String;
    function  GetRSNToNM(CD: String): String;

    procedure  SetQry_Stat(aQry: TAdoQuery);
    procedure  DispGrid_Stat(aQry: TAdoQuery; aGrid: TAdvColumnGrid);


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
      0: // ---- Page1 : 특별(하계)휴가 산정기준
         begin
            DTP1.Date        := StrToDate(Copy(Get_SYS_DATE,1,4) + cDTE);
            nedt_FDays.Value := 0;
            nedt_HDays.Value := 0;
         end;
      1: // ---- Page2  : 포상및 특별휴가 관리
         begin
            case sPage of
               0: //// ---- Page21 : 포상및 특별휴가 지급
                  begin
                     nedtPDay.Value := 0;//   지급일수
                     edt_Rem.Text   := '';

                     InitComboBox(ccbDept10);            // 소속부서
                     InitComboBox(ccbJobType10, '005');  // 직종
                     InitComboBox(ccbHolType10, '003', True, True);  // 근태구분
                     InitComobBox_RSN(ccbRsnType10, AdoQry, GetCode(ccbHolType10));

                     edtId.Text     := '';
                     dtp_PDays.Date := StrToDate(Get_SYS_DATE);
                     InitGrid(AdvColumnGrid1);
                  end;
               1: //// ---- Page21 : 포상및 특별휴가 지급
                  begin
                     spYear3.Text := Copy(Get_SYS_DATE,1,4);
                     InitComboBox(ccbDept11);            // 소속부서
                     InitComboBox(ccbJobType11, '005');  // 직종
                     InitComboBox(ccbHolType11, '003', True, True);  // 근태구분
                     InitComobBox_RSN(ccbRsnType11, AdoQry, GetCode(ccbHolType11));

                     edtID2.Text := '';
                     InitGrid(AdvColumnGrid3);
                  end;
               end;
         end;
      2: // ---- Page2  : 포상및 특별휴가 관리
         begin
            spYear2.Text := Copy(Get_SYS_DATE,1,4);
            InitComboBox(ccbDept2);            //  소속부서
            InitComboBox(ccbJobType2, '005');  // 직종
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
         Strings.Add('전체');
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
      MessageDlg(Format('해당년도(%s)에 저장된 여름휴가 산정기준 정보가 없습니다. ',[spYear1.Text]), mtInformation, [mbOk], 0);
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
      Sql.Add('    RETURN                                                ');
      Sql.Add(' END                                                      ');
      Sql.Add(' ELSE BEGIN                                               ');
      Sql.Add('    UPDATE GAPSYHDAY SET                                  ');
      Sql.Add('       C_IN_DTE = ''' + CINDTE + ''',                     ');
      Sql.Add('       PYDY_F   = '   + IntToStr(FDays)  + ',             ');
      Sql.Add('       PYDY_H   = '   + IntToStr(HDays)  + ',             ');
      Sql.Add('       EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112),         ');
      Sql.Add('       EDIT_ID  = ''' + Trim(s_UserID)   + '''            ');
      Sql.Add('    WHERE YR = '''    + YR     + '''                      ');
      Sql.Add('    RETURN                                                ');
      Sql.Add(' END                                                      ');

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
      Sql.Add('    AND A.CLS_CD      *= D.CLS_CD                                  ');
      Sql.Add('    AND A.RSN_CD      *= D.RSN_CD                                  ');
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
         aGrid.Cells[1,i+1]  := Trim(FieldByName('ID').AsString);                // 개인번호
         aGrid.Cells[2,i+1]  := Trim(FieldByName('NM').AsString);                // 성명
         aGrid.Cells[3,i+1]  := Trim(FieldByName('CLS_NM').AsString);            // 근태구분
         aGrid.Cells[4,i+1]  := Trim(FieldByName('RSN_NM').AsString);            // 근태사유
         aGrid.Cells[5,i+1]  := IntToStr(FieldByName('PYDY').AsInteger);         // 지급일수
         aGrid.Cells[6,i+1]  := InsertBar(Trim(FieldByName('PDTE').AsString));   // 지급일자
         aGrid.Cells[7,i+1]  := Trim(FieldByName('REM').AsString);               // 비고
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

function  TGA5903S.GetNextSEQ(aID: String): String;
begin
   Result := '';
   with ADOQuery1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT CONVERT(VARCHAR(3), CONVERT(INT,ISNULL(RTRIM(MAX(SEQ)),''0''))+1) SEQ  ');
      Sql.Add('   FROM GAPSHOLDAY                                                             ');
      Sql.Add('  WHERE YR = CONVERT(CHAR(4),GETDATE(),112)                                    ');
      Sql.Add('    AND ID = :ID                                                               ');

      Parameters.ParamByName('ID').Value := Trim(aID);

      Open;

      if RecordCount < 1 then
         exit;

      Result := Trim(FieldByName('SEQ').AsString);

   end;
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

procedure TGA5903S.SetQry_Stat(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                                                     '); //개인번호
      Sql.Add('        C.NM,                                                                     '); //성명
      Sql.Add('        C.IN_DTE,                                                                 '); //입사일
      Sql.Add('        D.DEPT_NM,                                                                '); //근무부서
      Sql.Add('        A.P_PYDY,                                                                 '); //포상일수
      Sql.Add('        A.S_PYDY,                                                                 '); //특별일수
      Sql.Add('        A.T_PYDY,                                                                 '); //총지급일수
      Sql.Add('        B.P_USE,                                                                  '); //포상사용일수
      Sql.Add('        B.S_USE,                                                                  '); //특별사용일수
      Sql.Add('        B.T_USE                                                                   '); //총사용일수
      Sql.Add(' FROM (                                                                           ');
      Sql.Add(' 		SELECT ID,                                                                   ');
      Sql.Add('     		   SUM(CASE WHEN CLS_CD = ''20'' THEN PYDY ELSE 0 END) P_PYDY, -- 포상   ');
      Sql.Add(' 		       SUM(CASE WHEN CLS_CD = ''21'' THEN PYDY ELSE 0 END) S_PYDY, -- 특별   ');
      Sql.Add(' 		       SUM(PYDY) T_PYDY                                                      ');
      Sql.Add(' 		  FROM GAPSHOLDAY                                                            ');
      Sql.Add(' 		 WHERE YR = :YR                                                              ');
      Sql.Add(' 		GROUP BY ID                                                                  ');
      Sql.Add(' 	  ) A,                                                                         ');
      Sql.Add('      (                                                                           ');
      Sql.Add(' 		SELECT ID,                                                                   ');
      Sql.Add(' 		       SUM(CASE WHEN CLS_CD = ''20'' THEN DTE_CNT ELSE 0 END) P_USE, -- 포상 ');
      Sql.Add(' 		       SUM(CASE WHEN CLS_CD = ''21'' THEN DTE_CNT ELSE 0 END) S_USE, -- 특별 ');
      Sql.Add(' 		       SUM(DTE_CNT) T_USE                                                    ');
      Sql.Add(' 		  FROM GAWRKSAT                                                              ');
      Sql.Add(' 		 WHERE SUBSTRING(SDTE,1,4) = :YR1                                            ');
      Sql.Add(' 		   AND CLS_CD IN (''20'', ''21'')                                            ');
    //  Sql.Add(' 		   AND YN = ''Y''                                                            ');
      Sql.Add(' 		GROUP BY ID                                                                  ');
      Sql.Add(' 	  ) B,                                                                         ');
      Sql.Add(' 	  GAINSAMT C,                                                                  ');
      Sql.Add(' 	  CCDEPART D                                                                   ');
      Sql.Add(' WHERE A.ID *= B.ID                                                                ');
      Sql.Add('   AND A.ID = C.ID                                                                ');
      Sql.Add('   AND C.COST_UNT_CD *= D.DEPT_CD                                                  ');
      Sql.Add('   AND C.COST_UNT_CD = ISNULL(RTRIM(:COST_UNT_CD), C.COST_UNT_CD)                 ');
      Sql.Add('   AND C.JOBTYPE_CD  = ISNULL(RTRIM(:JOBTYPE_CD),  C.JOBTYPE_CD)                  ');

      Parameters.ParamByName('YR').Value          := spYear2.Text;
      Parameters.ParamByName('YR1').Value         := spYear2.Text;
      Parameters.ParamByName('COST_UNT_CD').Value := GetCode(ccbDept2);
      Parameters.ParamByName('JOBTYPE_CD').Value  := GetCode(ccbJobType2);

      Open;
   end;
end;

procedure TGA5903S.DispGrid_Stat(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   with aQry do
   begin
      aGrid.RowCount := RecordCount + 1;
      
      First;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[1,  i+1] := Trim(FieldByName('ID').AsString);
         aGrid.Cells[2,  i+1] := Trim(FieldByName('NM').AsString);
         aGrid.Cells[3,  i+1] := InsertBar(Trim(FieldByName('IN_DTE').AsString));
         aGrid.Cells[4,  i+1] := Trim(FieldByName('DEPT_NM').AsString);
         aGrid.Cells[5,  i+1] := IntToStr(FieldByName('S_PYDY').AsInteger);
         aGrid.Cells[6,  i+1] := IntToStr(FieldByName('S_USE').AsInteger);
         aGrid.Cells[7,  i+1] := IntToStr(FieldByName('P_PYDY').AsInteger);
         aGrid.Cells[8,  i+1] := IntToStr(FieldByName('P_USE').AsInteger);
         aGrid.Cells[9,  i+1] := IntToStr(FieldByName('T_PYDY').AsInteger);
         aGrid.Cells[10, i+1] := IntToStr(FieldByName('T_USE').AsInteger);

         Next;
      end;

   end;

end;

procedure TGA5903S.SetSHoliday(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   InitGrid(aGrid);

   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ID,                                            ');
      Sql.Add('        A.NM,                                            ');
      Sql.Add('        A.IN_DTE,                                        ');
      Sql.Add('        CONVERT(CHAR(4),GETDATE(),112) YR,               ');
      Sql.Add('        CONVERT(CHAR(4),GETDATE(),112) || ''0101'' PDTE, ');
      Sql.Add('        ''21''     CLS_CD,                               ');
      Sql.Add('        ''2105''   RSN_CD,                               ');
      Sql.Add('        CASE WHEN A.IN_DTE < C.C_IN_DTE                  ');
      Sql.Add('             THEN C.PYDY_F                               ');
      Sql.Add('             ELSE C.PYDY_H END PYDY                      ');
      Sql.Add('   FROM GAINSAMT A,                                      ');
      Sql.Add('        GBSALBCT B,                                      ');
      Sql.Add('        (SELECT C_IN_DTE,                                ');
      Sql.Add('                PYDY_F,                                  ');
      Sql.Add('                PYDY_H                                   ');
      Sql.Add('           FROM GAPSYHDAY                                ');
      Sql.Add('          WHERE YR = CONVERT(CHAR(4),GETDATE(),112)) C   ');
      Sql.Add('  WHERE A.ID = B.ID                                      ');
      Sql.Add('    AND LEN(A.ID) = 7                                    ');
      Sql.Add('    AND B.JOBTYPE1_CD IN (''1'', ''6'')                  ');
      Sql.Add('    AND RTRIM(A.RET_DTE) IS  NULL                        ');

      Open;

      if aGrid.RowCount < 1 then
         exit;

      aGrid.RowCount := RecordCount + 1;

      First;
      for i:=0 to RecordCount-1 do
      begin
         aGrid.Cells[1, i+1]  := Trim(FieldByName('ID').AsString);
         aGrid.Cells[2, i+1]  := Trim(FieldByName('NM').AsString);
         aGrid.Cells[3, i+1]  := GetCdToNM(Trim(FieldByName('CLS_CD').AsString));   // 근태구분
         aGrid.Cells[4, i+1]  := GetRSNToNM(Trim(FieldByName('RSN_CD').AsString));  // 근태사유
         aGrid.Cells[5, i+1]  := IntToStr(FieldByName('PYDY').asInteger);
         aGrid.Cells[6, i+1]  := InsertBar(Trim(FieldByName('PDTE').AsString));
         aGrid.Cells[7, i+1]  := '';
         aGrid.Cells[8, i+1]  := Trim(FieldByName('YR').AsString);
         aGrid.Cells[9, i+1]  := Trim(FieldByName('CLS_CD').AsString);
         aGrid.Cells[10, i+1] := Trim(FieldByName('RSN_CD').AsString);
         aGrid.Cells[11, i+1] := '';

         Next;
      end;
   end;
end;

procedure TGA5903S.DelSHoliday(aQry: TAdoQuery);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' DELETE FROM GAPSHOLDAY                                   ');
      Sql.Add('  WHERE YR = CONVERT(CHAR(4),GETDATE(),112)               ');
      Sql.Add('    AND CLS_CD = ''21''                                   ');
      Sql.Add('    AND RSN_CD = ''2105''                                 ');
      Sql.Add('    AND PDTE = CONVERT(CHAR(4),GETDATE(),112) || ''0101'' ');

      ExecSQL;
   end;
end;

procedure TGA5903S.SelectDest(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   with aQry do
   begin

      Close;
      Sql.Clear;
      Sql.Add('  SELECT ID,                                                     ');
      Sql.Add('         NM,                                                     ');
      Sql.Add('         CONVERT(CHAR(4),GETDATE(),112) YR                       ');
      Sql.Add('    FROM GAINSAMT                                                ');
      Sql.Add('   WHERE RTRIM(RET_DTE) IS  NULL                                 ');
      Sql.Add('     AND LEN(ID)     = 7                                         ');
      Sql.Add('     AND JOBTYPE_CD  = ISNULL(RTRIM(:JOBTYPE_CD),  JOBTYPE_CD)   ');
      Sql.Add('     AND COST_UNT_CD = ISNULL(RTRIM(:COST_UNT_CD), COST_UNT_CD)  ');

      if Trim(edtID.Text) <> '' then
         Sql.Add('     AND (ID = :ID OR NM = :NM)                               ');

      Parameters.ParamByName('JOBTYPE_CD').Value  := GetCode(ccbJobType10);
      Parameters.ParamByName('COST_UNT_CD').Value := GetCode(ccbDept10);

      if Trim(edtID.Text) <> '' then
      begin
         Parameters.ParamByName('ID').Value := Trim(edtID.Text);
         Parameters.ParamByName('NM').Value := Trim(edtID.Text);
      end;

      Open;

      if RecordCount < 1 then
         exit;

      First;
      for i:=0 to RecordCount-1 do
      begin
         if Trim(aGrid.Cells[1,  aGrid.RowCount-1]) <> '' then
            aGrid.RowCount := aGrid.RowCount + 1;

         aGrid.Cells[1,  aGrid.RowCount-1] := Trim(FieldByName('ID').AsString);
         aGrid.Cells[2,  aGrid.RowCount-1] := Trim(FieldByName('NM').AsString);
         aGrid.Cells[3,  aGrid.RowCount-1] := GetCdToNM(Trim(GetCode(ccbHolType10)));   // 근태구분
         aGrid.Cells[4,  aGrid.RowCount-1] := GetRSNToNM(Trim(GetCode(ccbRsnType10)));  // 근태사유
         aGrid.Cells[5,  aGrid.RowCount-1] := IntToStr(Trunc(nedtPDay.Value));
         aGrid.Cells[6,  aGrid.RowCount-1] := FormatDateTime('YYYY-MM-DD', dtp_PDays.Date);
         aGrid.Cells[7,  aGrid.RowCount-1] := '';
         aGrid.Cells[8,  aGrid.RowCount-1] := Trim(FieldByName('YR').AsString);
         aGrid.Cells[9,  aGrid.RowCount-1] := GetCode(ccbHolType10);
         aGrid.Cells[10, aGrid.RowCount-1] := GetCode(ccbRsnType10);
         aGrid.Cells[11, aGrid.RowCount-1] := '';

         Next;                                
      end;                                    
   end;                                       
end;                                          

procedure TGA5903S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5903S := nil;
   Action := caFree;
end;

procedure TGA5903S.GradRoundBtn6Click(Sender: TObject);
begin
   Close;
end;

procedure TGA5903S.ccbHolType10Change(Sender: TObject);
begin
   InitComobBox_RSN(ccbRsnType10, AdoQry, GetCode(ccbHolType10));
end;

procedure TGA5903S.ccbHolType11Change(Sender: TObject);
begin
   InitComobBox_RSN(ccbRsnType11, AdoQry, GetCode(ccbHolType11));
end;

procedure TGA5903S.FormShow(Sender: TObject);
begin
   InitControl;
end;

procedure TGA5903S.BitBtn6Click(Sender: TObject);
begin
   Close;
end;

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
         MessageDlg('요청하신 데이터를 저장할 수 없습니다.', mtError, [mbOk], 0);
         exit;
      end;
   end;
   MessageDlg('요청하신 데이터를 저장하였습니다.', mtInformation, [mbOk], 0);
end;

procedure TGA5903S.BitBtn14Click(Sender: TObject);
begin
   if GetMAX_YR < Copy(Get_SYS_DATE,1,4) then
   begin
      if MessageDlg( Format('해당년도(%s)에 특별(여름)휴가 산정 기준정보가 등록되어 있지 않습니다.' + #13#10 +
                            '등록하신후 작업하세요. ' + #13#10 +
                            '등록하시겠습니까?', [Copy(Get_SYS_DATE,1,4)]), mtConfirmation, [mbYes, mbNo], 0) = mrNo then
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
         MessageDlg('삭제할 데이터가 없습니다. ', mtInformation, [mbOk], 0);
         exit;
      end;

      if MessageDlg(Format('선택하신 %s(%s) 사원의 근태정보(%s-%s)를 삭제하시겠습니까?',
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
               MessageDlg('요청하신 데이터를 삭제할 수 없습니다.', mtError, [mbOk], 0);
               exit;
            end;
         end;
         MessageDlg('요청하신 데이터를 삭제하였습니다.', mtInformation, [mbOk], 0);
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
      MessageDlg('저장할 내역이 없습니다.', mtInformation, [mbOk], 0);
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
   MessageDlg(Format('%d건의 데이터가 저장되었습니다.', [rCnt]), mtInformation, [mbOk], 0);
   if rCnt > 0 then
      BitBtn4Click(nil);
end;

procedure TGA5903S.ccbRsnType10Change(Sender: TObject);
begin
   BitBtn14.Visible   := (Trim(GetCode(ccbHolType10)) = '21') and (Trim(GetCode(ccbRsnType10)) = '2101');
   chk_AllDel.Visible := (Trim(GetCode(ccbHolType10)) = '21') and (Trim(GetCode(ccbRsnType10)) = '2101');
end;

procedure TGA5903S.BitBtn11Click(Sender: TObject);
begin
   AdvColumnGrid1.RemoveRows(AdvColumnGrid1.Row, 1);
end;

procedure TGA5903S.BitBtn13Click(Sender: TObject);
begin
   if ccbHolType10.ItemIndex < 0 then
   begin
      MessageDlg('근태구분을 선택하세요.', mtInformation, [mbOk], 0);
      if ccbHolType10.CanFocus then ccbHolType10.SetFocus;
      exit;
   end;

   if ccbRsnType10.ItemIndex < 0 then
   begin
      MessageDlg('근태사유를 선택하세요.', mtInformation, [mbOk], 0);
      if ccbRsnType10.CanFocus then ccbRsnType10.SetFocus;
      exit;
   end;

   if nedtPDay.Value < 1 then
   begin
      MessageDlg('지급일수를 입력하세요.', mtInformation, [mbOk], 0);
      if nedtPDay.CanFocus then nedtPDay.SetFocus;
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
      MessageDlg('저장할 데이터가 없습니다.', mtInformation, [mbOk], 0);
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
   MessageDlg(Format('%d건의 데이터가 저장되었습니다.', [rCnt]), mtInformation, [mbOk], 0);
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

procedure TGA5903S.BitBtn17Click(Sender: TObject);
begin
   InitGrid(AdvcolumnGrid2);
   SetQry_Stat(AdoQry);
   DispGrid_Stat(AdoQry, AdvcolumnGrid2);
end;

procedure TGA5903S.BitBtn18Click(Sender: TObject);
begin
   if Trim(AdvColumnGrid2.Cells[1, 1]) = '' then
   begin
      MessageDlg('변환할 데이터가 없거나 데이터 형식이올바르지 않습니다. ', mtWarning, [mbOk], 0);
      exit;
   end;
   GridToExcel1(AdvColumnGrid2);
end;

procedure TGA5903S.BitBtn7Click(Sender: TObject);
begin
   if Trim(AdvColumnGrid3.Cells[1, 1]) = '' then
   begin
      MessageDlg('변환할 데이터가 없거나 데이터 형식이올바르지 않습니다. ', mtWarning, [mbOk], 0);
      exit;
   end;
   GridToExcel1(AdvColumnGrid3);
end;

end.

