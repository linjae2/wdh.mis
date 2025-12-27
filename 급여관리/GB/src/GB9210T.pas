unit GB9210T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
  ExtCtrls, Grids, DBGridEH, Db, DBClient, ADODB, Excels, RzPanel, RzRadGrp;

type
  TGB9210S = class(TForm)
    Panel1: TPanel;
    bbt_Query: TBitBtn;
    DBGridEH1: TDBGridEH;
    DS1: TDataSource;
    bbt_Exit: TBitBtn;
    Svdlg_File: TSaveDialog;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_Jobtype_Cd: TStringField;
    CDSet1Lu_Cost_Unt_Nm: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1COUNT: TIntegerField;
    CDSet1DEBT_MONY: TFloatField;
    CDSet1Ca_Jan: TFloatField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    Memo1: TMemo;
    CDSet1YESU_MN: TBCDField;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    RzPanel3: TRzPanel;
    rg_Sel_Cond: TRzRadioGroup;
    gbx_Personal: TRzGroupBox;
    Label2: TLabel;
    ed_Id: TEdit;
    Label3: TLabel;
    ed_Nm: TEdit;
    Label1: TLabel;
    med_Ssn: TMaskEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rg_Sel_Cond1Click(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure med_SsnKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB9210S: TGB9210S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB9210S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9210S := nil;
  Action := caFree;
end;

procedure TGB9210S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9210S.Close;
end;

procedure TGB9210S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB9210S.bbt_QueryClick(Sender: TObject);
begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 채무자 정보테이블과 급여기본정보테이블을 JOIN하여   |
//#|                        조회한다.     (GB9210T에서 필요함-건수와 합계금 )   |
//#|                              ★건수와 합계금을 구할 때 진행구분을 판단함★ |
//#|      진행구분이 'B'-본압류로 전이,'H'-해제,'U'-취하,'P'-포기,'M'-결정경정  |
//#|      Relational Table: GBDEBTMT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
     with CDSet1 do
     begin
          Try
               Memo1.Text := '';
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('  SELECT                                                              ');
               Sql.Add('          /*개인번호*/    A.ID                    ID,                 ');
               Sql.Add('          /*성명*/        B.NM                    NM,                 ');
               Sql.Add('          /*주민번호*/    B.SSN                   SSN,                ');
               Sql.Add('          /*소속*/        B.COST_UNT_CD           COST_UNT_CD,        ');
               Sql.Add('          /*직종*/        B.JOBTYPE_CD            JOBTYPE_CD,         ');
               Sql.Add('          /*퇴직일*/      B.RET_DT                RET_DT,             ');
               Sql.Add('                          A.ACOUNT                ACOUNT,             ');
               Sql.Add('                          A.DEBT_MONY             DEBT_MONY,          ');
               Sql.Add('                          SUM(C.YESU_MN)          YESU_MN             ');
               Sql.Add('  FROM ( SELECT ID    ID,                                             ');
               Sql.Add('                SUM( CASE  DEBT_CLS WHEN ''B'' THEN  -1              ');
               Sql.Add('                                    WHEN ''H'' THEN  -1              ');
               Sql.Add('                                    WHEN ''U'' THEN  -1              ');
               Sql.Add('                                    WHEN ''P'' THEN  -1              ');
               Sql.Add('                                    WHEN ''T'' THEN  -1              ');
               Sql.Add('                                    WHEN ''M'' THEN  0 ELSE 1 END )          ACOUNT, ');
               Sql.Add('                SUM( CASE  DEBT_CLS WHEN ''B'' THEN -1               ');
               Sql.Add('                                    WHEN ''H'' THEN -1               ');
               Sql.Add('                                    WHEN ''U'' THEN -1               ');
               Sql.Add('                                    WHEN ''P'' THEN -1               ');
               Sql.Add('                                    WHEN ''T'' THEN -1               ');
               Sql.Add('                                    WHEN ''M'' THEN  0 ELSE  1 END * DEBT_MONY  )    DEBT_MONY  ');
               Sql.Add('           FROM GBDEBTMT                                              ');
               Sql.Add('          GROUP BY ID                                                 ');
               Sql.Add('       ) A, GBSALBCT B,  GBDEBPYT C                                   ');
               Sql.Add('   WHERE  1 = 1                                                       ');
               if Trim(ed_Nm.Text) <> '' then
               Sql.Add('     AND  B.NM  LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', B.NM)||''%'' ');
               if Length(Trim(med_Ssn.Text)) > 7 then
               Sql.Add('     AND  B.SSN LIKE ISNULL(' + '''' + Trim(med_Ssn.Text) + ''', B.SSN)||''%''  ');
               if Trim(ed_Id.Text) <> '' then
               Sql.Add('     AND  B.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID)  ');
               Sql.Add('     AND  A.ID = B.ID  ');
               Sql.Add('     AND  A.ID *= C.ID  ');
               Sql.Add('  GROUP BY A.ID,B.NM,B.SSN,B.COST_UNT_CD,B.JOBTYPE_CD,B.RET_DT,A.ACOUNT,A.DEBT_MONY ');
               memo1.Text := sQL.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 자료가 없습니다');
     end;
end;

procedure TGB9210S.rg_Sel_Cond1Click(Sender: TObject);
begin
  if rg_Sel_Cond.ItemIndex = 0 then
  begin
    ed_Nm.Text  := '';
    med_Ssn.Text:= '';
    ed_Id.Text  := '';
    gbx_Personal.Visible := False;
    gbx_Personal.SendToBack;
  end
  else
  begin
    gbx_Personal.Visible := True;
    gbx_Personal.BringToFront;
  end;
end;

procedure TGB9210S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated 또는 Lookup된 column은 정렬이 안된다.}
  if not ( Column.Field.Calculated or Column.Field.Lookup ) then
  begin
    CDSet1.IndexName := Column.Field.FieldName;
    DBGridEH1.ShowHint := False;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB9210S.CDSet1CalcFields(DataSet: TDataSet);
begin
  //CDSet1Ca_Jan.Value := CDSet1DEBT_MONY.Value - CDSet1TOT_CREDIT.Value;

  with DataSet do
  begin
  if RecNo > 0 then
    FieldByName('Ca_Serial').Value := RecNo
  else
    FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB9210S.med_SsnKeyPress(Sender: TObject; var Key: Char);
begin
  {숫자 이외의 값을 입력받지 않도록 해야 한다.
   한글을 입력하고 다시 숫자입력하려면 App Down된다.}
// if ( Sender = med_Ssn ) and
//     ( not ( key in ['0'..'9',#8] ) ) then
 if ( not ( key in ['0'..'9',#8] ) ) then
 begin
   key := #0;
   med_Ssn.EditMask := '!9999-99-99;0;';
 end;
end;

procedure TGB9210S.FormShow(Sender: TObject);
begin
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB9210S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

procedure TGB9210S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB9210S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 0) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

         First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 0)  then
          begin
            Continue;
          end;

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

          Inc(Cnt);

        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

end.
