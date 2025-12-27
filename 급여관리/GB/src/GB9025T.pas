unit GB9025T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, GradRoundBtn, ImgList, RzPanel,
  Spin, RzTabs, ExtCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, AdvCombo,
  ColCombo, DB, ADODB, Excels;

type
  TGB9025S = class(TForm)
    Panel1: TPanel;
    RzPageControl1: TRzPageControl;
    TabSheet1: TRzTabSheet;
    TabSheet2: TRzTabSheet;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Label1: TLabel;
    sped_Year1: TSpinEdit;
    RzPanel1: TRzPanel;
    Label2: TLabel;
    ImageList1: TImageList;
    bbt_Act: TGradRoundBtn;
    lbx_Error: TListBox;
    Panel3: TPanel;
    RzPanel2: TRzPanel;
    dtp_NorestDt: TDateTimePicker;
    ccbDeptCd: TColumnComboBox;
    RzPanel3: TRzPanel;
    RzPanel4: TRzPanel;
    edtID: TEdit;
    bbt_Query: TGradRoundBtn;
    bbt_Exit: TGradRoundBtn;
    GradRoundBtn1: TGradRoundBtn;
    Bevel1: TBevel;
    GradRoundBtn7: TGradRoundBtn;
    GradRoundBtn4: TGradRoundBtn;
    GradRoundBtn5: TGradRoundBtn;
    Panel5: TPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    RzPanel5: TRzPanel;
    GradRoundBtn2: TGradRoundBtn;
    GradRoundBtn3: TGradRoundBtn;
    AdoQry: TADOQuery;
    Memo1: TMemo;
    Label13: TLabel;
    st_CMVAC_OCCR: TStaticText;
    Label9: TLabel;
    st_YMVAC_OCCR: TStaticText;
    Label20: TLabel;
    st_YRVAC_PYDY: TStaticText;
    Label15: TLabel;
    st_YMVAC_USE: TStaticText;
    st_YMVAC_PYDY: TStaticText;
    Label19: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure GradRoundBtn1Click(Sender: TObject);
    procedure GradRoundBtn7Click(Sender: TObject);
    procedure AdvColumnGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure GradRoundBtn5Click(Sender: TObject);
    procedure GradRoundBtn4Click(Sender: TObject);
    procedure AdvColumnGrid1EditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
    procedure GradRoundBtn2Click(Sender: TObject);
    procedure GradRoundBtn3Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitcbDept(accbDeptCD: TColumnComboBox; aQry: TAdoQuery);

    procedure InitGrid(aGrid: TAdvColumnGrid);
    procedure SetQry(aQry: TAdoQuery);
    procedure DispList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);

    procedure DeleteData(ID, Year: String);

    procedure SaveData(ID: String;
                       CBOAC_OCCR,
                       A_YRV_OCCR,
                       YRVAC_OCCR,
                       YRVAC_USE,
                       YRVAC_PYDY: Integer;
                       YR: String);

    function IsExist(ID: String): Boolean;
    function IsExistInList(ID: String): Boolean;
    function IsValidID(ID: String; aQry: TAdoQuery): Boolean;

    procedure DispSum;
  public
    { Public declarations }
  end;

var
  GB9025S: TGB9025S;

implementation

uses GBDMT, mUtils, GASPLHT, P9010_N, GB9020B, PCLASS2;

{$R *.dfm}

procedure TGB9025S.SetQry(aQry: TAdoQuery);
var
   s_Year: string;
   s_PyDt: string;
   s_job1: string;
   s_job2: string;
begin

   {연월차 지급일자가 일반/포상으로 나뉘므로}
   s_PyDt := DateToStr2(dtp_NorestDt.Date);
   {작업대상년도는 전년도이므로 }
//   s_Year := IntToStr(StrToInt(copy(s_PyDt, 1, 4)) - 1);
   s_Year := IntToStr(StrToInt(copy(s_PyDt, 1, 4)));


   s_job1 := '1';
   s_job2 := '1';
   (*
   /*#+----------------------------------------------------------------------------+*/
   /*#|      RPC Name        : gba_sel_GBNOREST9020                                |
   /*#|      Description     : 연월차테이블을 조회한다.( GB9020T에서 조회함 )      |
   /*#|      Relational Table: GBNOREST                                            |
   /*#+----------------------------------------------------------------------------+*/
     *)
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 이관작업 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      with aQry do
      begin
         Sql.Clear;
         Sql.Add(' SELECT  A.*  ,                                             ');
         Sql.Add('    /*성명            */     B.NM            NM         ,   ');
         Sql.Add('    /*주민번호        */     B.SSN           SSN        ,   ');
//         Sql.Add('    /*직종            */     B.JOBTYPE_CD    JOBTYPE_CD ,   ');
         Sql.Add('    /*직종            */     D.CODNAME       JOBTYPE_CD ,   ');
         Sql.Add('    /*직급            */     B.POSRK_CD      POSRK_CD   ,   ');
         Sql.Add('    /*소속부서        */     B.COST_UNT_CD   COST_UNT_CD,   ');
         Sql.Add('    /* 1월급여총액    */     C.PY_T_SUM      PY_T_SUM   ,   ');
         Sql.Add('    /* 1월연월차수당  */     C.NOREST_ALW    NOREST_ALW ,   ');
         Sql.Add('    /* 1월실지급액    */     C.NETINCOM      NETINCOM       ');
         Sql.Add('   FROM GBNOREST A,                                         ');
         Sql.Add('        GBSALBCT B,                                         ');
         Sql.Add('        GBMOSALT C,                                         ');
         Sql.Add('        (SELECT CCD,                                        ');
         Sql.Add('                CODNAME                                     ');
         Sql.Add('           FROM CCCODEST                                    ');
         Sql.Add('          WHERE CODEGUBN = ''005'') D                       ');
         Sql.Add('   WHERE 1 = 1                                              ');
         if ccbDeptCD.ItemIndex > 0 then
            Sql.Add('      AND B.COST_UNT_CD = ISNULL(' + '''' + Trim(ccbDeptCd.ColumnItems[ccbDeptCd.ItemIndex, 1]) + ''', B.COST_UNT_CD ) ');

         if Trim(edtID.Text) <> '' then
            Sql.Add('      AND (B.ID LIKE  ''%'+ Trim(edtID.Text) + '%'' OR B.NM LIKE  ''%'+ Trim(edtID.Text) +'%'') ');


         Sql.Add('      AND B.JOBTYPE1_CD IN (' + '''' + Trim(s_job1) + ''',' + '''' + Trim(s_job2) + ''')');
         Sql.Add('      AND A.YR         = ' + '''' + Trim(s_Year) + '''     ');
         Sql.Add('      AND A.ID         = B.ID                              ');
         Sql.Add('      AND A.ID        *= C.ID                              ');
         Sql.Add('      AND C.PY_DT      = ' + '''' + Trim(s_PyDt) + '''     ');
         Sql.Add('      AND B.JOBTYPE_CD = D.CCD                             ');

         Sql.Add('      AND LEN(A.ID)  = 7 '                                );

         Sql.Add(' ORDER BY A.ID ');     
         memo1.Text := Sql.Text;
         open;
      end;

   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9025S.InitGrid(aGrid: TAdvColumnGrid);
begin
   aGrid.ClearRows(1, aGrid.RowCount-1);
   aGrid.Row      := 1;
   aGrid.RowCount := 2;
end;

procedure TGB9025S.DispList(aQry: TAdoQuery; aGrid: TAdvColumnGrid);
var
  i: Integer;
begin
   if aQry.RecordCount < 1 then exit;

   aGrid.RowCount := aQry.RecordCount+1;
   with aQry do
   begin
      First;
      for i:=0 to aQry.RecordCount-1 do
      begin                                                           
         aGrid.Cells[0, i+1] := FieldByName('ID').AsString;           
         aGrid.Cells[1, i+1] := FieldByName('NM').AsString;
         aGrid.Cells[2, i+1] := Copy(FieldByName('SSN').AsString,1,6) + '-' + Copy(FieldByName('SSN').AsString,7,7);
//         aGrid.Cells[3, i+1] := IntToStr(FieldByName('CBOAC_OCCR').AsInteger); // 보존일수
         aGrid.Cells[3, i+1] := IntToStr(FieldByName('CMVAC_OCCR').AsInteger); // 보존일수
//         aGrid.Cells[4, i+1] := IntToStr(FieldByName('A_YRV_OCCR').AsInteger); // 누진일수
         aGrid.Cells[4, i+1] := IntToStr(FieldByName('CRVAC_OCCR').AsInteger); // 누진일수
         aGrid.Cells[5, i+1] := IntToStr(FieldByName('YRVAC_OCCR').AsInteger); // 연차일수
         aGrid.Cells[6, i+1] := IntToStr(FieldByName('YRVAC_USE').AsInteger);  // 사용일수
         aGrid.Cells[7, i+1] := IntToStr(FieldByName('YRVAC_PYDY').AsInteger); // 지급일수
         aGrid.Cells[8, i+1] := IntToStr(FieldByName('PY_T_SUM').AsInteger);   // 급여총액
         aGrid.Cells[9, i+1] := IntToStr(FieldByName('NOREST_ALW').AsInteger); // 연월차수당
         aGrid.Cells[10,i+1] := IntToStr(FieldByName('NETINCOM').AsInteger);   // 실지급액
         aGrid.Cells[11,i+1] := IntToStr(FieldByName('YR').AsInteger);         // 실지급액
         aGrid.Cells[12,i+1] := '';
         
         Next;
      end;
   end;
end;

procedure TGB9025S.InitcbDept(accbDeptCD: TColumnComboBox; aQry: TAdoQuery);
begin
   //----------------------------------------------------------------------
   // Description	: 공통부서테이블을 조회한다.(인사사용만)
   // Relational Table: CCDEPART
   //----------------------------------------------------------------------
   with aQry do
   begin
      Sql.Clear;
      Sql.Add('  SELECT DEPT_CD, DEPT_NM           ');
      Sql.Add('    FROM CCDEPART                   ');
      Sql.Add('   WHERE GA_YN IS NOT NULL          ');
      Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1  ');
      Open;

      accbDeptCD.ComboItems.Clear;
      First;

      with accbDeptCD.ComboItems.Add do
      begin
         Strings.Add('전체부서');
         Strings.Add('00');
      end;

      while not Eof do
      begin
         with accbDeptCD.ComboItems.Add do
         begin
            Strings.Add(FieldByName('DEPT_NM').AsString);
            Strings.Add(FieldByName('DEPT_CD').AsString);
         end;
         Next;
      end;
   end;
   accbDeptCD.ItemIndex := 0;
end;

procedure TGB9025S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9025S := nil;
   Action := caFree
end;

procedure TGB9025S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year1.Value  := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   dtp_NorestDt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
   GBDMS.CDSet_Sysdate.Active := False;

   InitcbDept(ccbDeptCd, AdoQry);
   InitGrid(AdvColumnGrid1);
   edtID.Text := '';
   RzPageControl1.ActivePageIndex := 0;
end;

procedure TGB9025S.bbt_ActClick(Sender: TObject);
var
   rc: longint;
   oerrmsg : string;
   oerrorid: Variant;
   iact_yy, iid_wk: string;
   slText: TStringList;
begin

   iact_yy := sped_Year1.Text; //이관작업의 작업년도임.
   iid_wk  := s_UserId; //작업자 개인번호
   (*
   #+----------------------------------------------------------------------------+
   #|      RPC Name        : gba_sel_GBNOREST_cnt                                |
   #|      Description     : 연월차테이블의 기존등록된 인원수를 조회한다.        |
   #|                        ( GB9020T에서 필요함 )                              |
   #|      Relational Table: GBNOREST                                            |
   #+----------------------------------------------------------------------------+
   *)
   with AdoQry do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  /*연월차테이블의 인원수 */ COUNT(ID)  CCOUNT ');
      Sql.Add(' FROM  GBNOREST ');
      Sql.Add(' WHERE  YR  = ' + '''' + Trim(iact_yy) + '''   ');
      Open;
   end;

   if (AdoQry.RecordCount > 0) and (AdoQry.FieldByName('CCOUNT').AsInteger > 0) then
   begin
      if MessageDlg(iact_yy + '년도의 해당자료가 ' + IntToStr(AdoQry.FieldByName('CCOUNT').AsInteger) + '건 있습니다.' + #13 +
         '이관작업을 실시하시겠습니까?', mtWarning, [mbYes, mbNo], 0) = mrNo then
         Exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 이관작업 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      with AdoQry do
      begin
         Sql.Clear;
         Sql.Add(' DELETE FROM  GBNOREST ');
         Sql.Add(' WHERE  YR  = ' + '''' + Trim(iact_yy) + '''   ');
         ExecSql;
      end;

      oerrorid := VarArrayCreate([0, 0], VarOleStr);
      // call rpc
      (*
      /*****************************************************************************
      |    1. SYSTEM 명      : 급여관리                                            |
      |    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
      |    3. PROGRAM    명  : 인사연월차 자료 이관작업                            |
      |    4. PROGRAM    ID  :                                                     |
      |    5. 작   성    일  :                         작 성 자 :                  |
      |    6. 1 차 수 정 일  :                         수 정 자 :                  |
      |    7. 환         경  :                                                     |
      |    8. Make File      :                                                     |
      /*****************************************************************************
      *)
      lbx_Error.Clear;
      P9020_CALC01_PROCEDURE(iact_yy,
                             iid_wk,
                             lbx_Error,
                             memo1);
      ShowMessage('자료이관을 완료 하였습니다');
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9025S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGB9025S.GradRoundBtn1Click(Sender: TObject);
begin
   if (Trim(edtID.Text) <> '') and (Length(edtID.Text) < 4)then
   begin
      ShowMessage('개인번호/성명을 정확히 입력하십시요!');
      if edtID.CanFocus then
      begin
         edtID.SelectAll;
         edtID.SetFocus;
      end;
      exit;
   end;

   InitGrid(AdvColumnGrid1);
   SetQry(AdoQry);
   DispList(AdoQry, AdvColumnGrid1);
   DispSum;
end;

procedure TGB9025S.GradRoundBtn7Click(Sender: TObject);
var
  nRow: Integer;
begin
   if Length(Trim(edtID.Text)) < 7  then
   begin
      MessageDlg('추가하실 사원의 개인번호를 입력하신 후 "추가"버튼을 누르세요', mtInformation, [mbOK], 0);
      exit;
   end;

   if IsExist(Trim(edtID.Text)) or
      IsExistInList(Trim(edtID.Text)) then
   begin
      MessageDlg('입력하신 ' + Trim(edtID.Text) + '의 연월차 정보가 이미 저장되었습니다.', mtInformation, [mbOk], 0);
      exit;
   end;

   if not IsValidID(Trim(edtID.Text), AdoQry) then
   begin
      MessageDlg('입력하신 ' + Trim(edtID.Text) + '의 사원정보가 존재하지 않습니다.', mtInformation, [mbOk], 0);
      exit;
   end;

   if not((AdvColumnGrid1.RowCount = 2) and (Trim(AdvColumnGrid1.Cells[0, AdvColumnGrid1.Row]) = '')) then
      AdvColumnGrid1.RowCount := AdvColumnGrid1.RowCount + 1;
   nRow := AdvColumnGrid1.RowCount-1;
   AdvColumnGrid1.Cells[12, nRow] := 'I';
   AdvColumnGrid1.Cells[11, nRow] := Copy(DateToStr2(dtp_NorestDt.Date),1,4);
   AdvcolumnGrid1.Cells[0,  nRow] := AdoQry.FieldByName('ID').AsString;
   AdvcolumnGrid1.Cells[1,  nRow] := AdoQry.FieldByName('NM').AsString;
   AdvcolumnGrid1.Cells[2,  nRow] := Copy(AdoQry.FieldByName('SSN').AsString,1,6) + '-' + Copy(AdoQry.FieldByName('SSN').AsString,7,7);

   AdvColumnGrid1.Row := nRow;
   AdvColumnGrid1.Col := 3;
end;

procedure TGB9025S.AdvColumnGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(AdvColumnGrid1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB9025S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;

   if (ARow > 0) then
   begin
      case ACol of
         3, 4, 5, 6: CanEdit := True;
      end;
   end;
end;

procedure TGB9025S.GradRoundBtn5Click(Sender: TObject);
var
  nRow: Integer;
begin
   nRow := AdvColumnGrid1.Row;

   if Trim(AdvColumnGrid1.Cells[1, nRow]) = '' then exit;
   if MessageDlg(Format('%s(%s)사원의 정보를 삭제하시겠습니까?', [AdvColumnGrid1.Cells[1, nRow],
                                                                  AdvColumnGrid1.Cells[0, nRow]]),
                 mtInformation, [mbYes, mbNo], 0) = mrNo then exit;
   if Trim(AdvColumnGrid1.Cells[12, nRow]) <> 'I' then
      DeleteData(Trim(AdvColumnGrid1.Cells[0, nRow]), Trim(AdvColumnGrid1.Cells[11, nRow]))
   else
      AdvColumnGrid1.RemoveRows(nRow, 1);

   GradRoundBtn1Click(nil);
end;

procedure TGB9025S.DeleteData(ID, Year: String);
begin
   with AdoQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('DELETE FROM GBNOREST      ');
      Sql.Add(' WHERE ID = :ID           ');
      Sql.Add('   AND YR = :YEAR         ');

      Parameters.ParamByName('ID').Value   := ID;
      Parameters.ParamByName('YEAR').Value := Year;

      ExecSQL;

   end;
end;

procedure TGB9025S.SaveData(ID: String;
                            CBOAC_OCCR,
                            A_YRV_OCCR,
                            YRVAC_OCCR,
                            YRVAC_USE,
                            YRVAC_PYDY: Integer;
                            YR: String);
begin
   with AdoQry do
   begin
      Close;
      Sql.Clear;

      Sql.Add('   IF NOT EXISTS (                                                  ');
      Sql.Add('      SELECT ID                                                     ');
      Sql.Add('        FROM GBNOREST                                               ');
      Sql.Add('       WHERE ID      = ''' + ID          + '''                      ');
      Sql.Add('         AND YR      = ''' + YR          + ''')                     ');
      Sql.Add('   BEGIN                                                            ');
      Sql.Add('                                                                    ');
      Sql.Add('       INSERT INTO GBNOREST (ID,                                    ');
      Sql.Add('                             YR,                                    ');
//      Sql.Add('                             CBOAC_OCCR,                            ');
//      Sql.Add('                             A_YRV_OCCR,                            ');
      Sql.Add('                             CMVAC_OCCR,                            ');
      Sql.Add('                             CRVAC_OCCR,                            ');
      Sql.Add('                             YRVAC_OCCR,                            ');
      Sql.Add('                             YRVAC_USE,                             ');
      Sql.Add('                             YRVAC_PYDY,                            ');
      Sql.Add('                             EDIT_DT,                               ');
      Sql.Add('                             EDIT_ID       )                        ');
      Sql.Add('                     VALUES  (  '''  + ID       + ''',              ');
      Sql.Add('                                '''  + YR       + ''',              ');
      Sql.Add('                                '    + IntToStr(CBOAC_OCCR) + ',    ');
      Sql.Add('                                '    + IntToStr(A_YRV_OCCR) + ',    ');
      Sql.Add('                                '    + IntToStr(YRVAC_OCCR) + ',    ');
      Sql.Add('                                '    + IntToStr(YRVAC_USE)  + ',    ');
      Sql.Add('                                '    + IntToStr(YRVAC_PYDY) + ',    ');
      Sql.Add('                              CONVERT(CHAR(8),GETDATE(),112),       ');
      Sql.Add('                                '''  + s_UserId             + ''')  ');
      Sql.Add('                                                                    ');
      Sql.Add('      RETURN                                                        ');
      Sql.Add('   END                                                              ');
      Sql.Add('   ELSE BEGIN                                                       ');
      Sql.Add('       UPDATE GBNOREST SET                                          ');
//      Sql.Add('          CBOAC_OCCR = '    + IntToStr(CBOAC_OCCR) + ',             ');
//      Sql.Add('          A_YRV_OCCR = '    + IntToStr(A_YRV_OCCR) + ',             ');
      Sql.Add('          CMVAC_OCCR = '    + IntToStr(CBOAC_OCCR) + ',             ');
      Sql.Add('          CRVAC_OCCR = '    + IntToStr(A_YRV_OCCR) + ',             ');
      Sql.Add('          YRVAC_OCCR = '    + IntToStr(YRVAC_OCCR) + ',             ');
      Sql.Add('          YRVAC_USE  = '    + IntToStr(YRVAC_USE)  + ',             ');
      Sql.Add('          YRVAC_PYDY = '    + IntToStr(YRVAC_PYDY) + ',             ');
      Sql.Add('          EDIT_DT    = CONVERT(CHAR(8),GETDATE(),112),              ');
      Sql.Add('          EDIT_ID    = '''  + s_UserId             + '''            ');
      Sql.Add('       WHERE ID = '''  + ID       + '''                             ');
      Sql.Add('         AND YR = '''  + YR       + '''                             ');
      Sql.Add('                                                                    ');
      Sql.Add('      RETURN                                                        ');
      Sql.Add('   END                                                              ');

      ExecSQL;
   end;

end;

function TGB9025S.IsExist(ID: String): Boolean;
begin
   Result := False;

   with AdoQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT ID FROM GBNOREST WHERE ID = :ID');
      Parameters.ParamByName('ID').Value := ID;

      Open;

      if RecordCount < 1 then exit;
      Result := True;

   end;
end;

function TGB9025S.IsExistInList(ID: String): Boolean;
var
  i: Integer;
begin
   Result := False;
   for i:=0 to AdvColumnGrid1.RowCount-1 do
   begin
      if AnsiCompareText(Trim(AdvColumnGrid1.Cells[0, i+1]), ID) = 0 then
      begin
         Result := True;
         exit;
      end;
   end;
end;

function TGB9025S.IsValidID(ID: String; aQry: TAdoQuery): Boolean;
begin
   Result := False;

   with aQry do
   begin
      Close;
      SQL.Clear;
      SQL.Add(' SELECT ID,                         ');
      SQL.Add('        NM,                         ');
      SQL.Add('        SSN                         ');
      SQL.Add('   FROM GBSALBCT                    ');
      SQL.Add('  WHERE ID = :ID                    ');
      SQL.Add('    AND RTRIM(RET_DT) IS NULL       ');
      SQL.Add('    AND JOBTYPE1_CD IN (''1'',''6'')');

      Parameters.ParamByName('ID').Value := ID;

      Open;

      if aQry.RecordCount < 1 then exit;
      Result := True;

   end;
end;

procedure TGB9025S.DispSum;
var
   s_Year: string;
   s_PyDt: string;
   s_job1: string;
   s_job2: string;
begin
   s_PyDt := DateToStr2(dtp_NorestDt.Date);
   s_Year := IntToStr(StrToInt(copy(s_PyDt, 1, 4)));
   s_job1 := '1';
   s_job2 := '1';
   (*
   /*#+----------------------------------------------------------------------------+*/
   /*#|      RPC Name        : gba_sel_GBNOREST9020                                |
   /*#|      Description     : 연월차테이블을 조회한다.( GB9020T에서 조회함 )      |
   /*#|      Relational Table: GBNOREST                                            |
   /*#+----------------------------------------------------------------------------+*/
     *)
   try
      with AdoQry do
      begin
         Sql.Clear;
         Sql.Add(' SELECT                                                    ');
//         Sql.Add('    /*보존일수        */   SUM(CBOAC_OCCR)   CBOAC_OCCR,   ');
//         Sql.Add('    /*누진일수        */   SUM(A_YRV_OCCR)   A_YRV_OCCR,   ');
         Sql.Add('    /*보존일수        */   SUM(CMVAC_OCCR)   CMVAC_OCCR,   ');
         Sql.Add('    /*누진일수        */   SUM(CRVAC_OCCR)   CRVAC_OCCR,   ');
         Sql.Add('    /*연차일수        */   SUM(YRVAC_OCCR)   YRVAC_OCCR,   ');
         Sql.Add('    /*사용일수        */   SUM(YRVAC_USE)    YRVAC_USE,    ');
         Sql.Add('    /*지급일수        */   SUM(YRVAC_PYDY)   YRVAC_PYDY    ');
         Sql.Add('   FROM GBNOREST A, GBSALBCT B, GBMOSALT C                  ');
         Sql.Add('   WHERE 1 = 1                                              ');
         if ccbDeptCD.ItemIndex > 0 then
            Sql.Add('      AND B.COST_UNT_CD = ISNULL(' + '''' + Trim(ccbDeptCd.ColumnItems[ccbDeptCd.ItemIndex, 1]) + ''', B.COST_UNT_CD ) ');

         if Trim(edtID.Text) <> '' then
            Sql.Add('      AND (B.ID LIKE  ''%'+ Trim(edtID.Text) + '%'' OR B.NM LIKE  ''%'+ Trim(edtID.Text) +'%'') ');


         Sql.Add('      AND B.JOBTYPE1_CD IN (' + '''' + Trim(s_job1) + ''',' + '''' + Trim(s_job2) + ''')');
         Sql.Add('      AND A.YR       = ' + '''' + Trim(s_Year) + '''     ');
         Sql.Add('      AND A.ID       = B.ID                              ');
         Sql.Add('      AND A.ID       *= C.ID                             ');
         Sql.Add('      AND C.PY_DT    = ' + '''' + Trim(s_PyDt) + '''     ');
         Sql.Add('      AND LEN(A.ID)  = 7 '                                );
         memo1.Text := Sql.Text;
         open;

         if RecordCount < 1 then
         begin
            st_CMVAC_OCCR.Caption := '0';
            st_YMVAC_OCCR.Caption := '0';
            st_YRVAC_PYDY.Caption := '0';
            st_YMVAC_USE.Caption  := '0';
            st_YMVAC_PYDY.Caption := '0';
         end
         else begin
//            st_CMVAC_OCCR.Caption := FormatFloat('#,##0', FieldByName('CBOAC_OCCR').asInteger);
//            st_YMVAC_OCCR.Caption := FormatFloat('#,##0', FieldByName('A_YRV_OCCR').asInteger);
            st_CMVAC_OCCR.Caption := FormatFloat('#,##0', FieldByName('CMVAC_OCCR').asInteger);
            st_YMVAC_OCCR.Caption := FormatFloat('#,##0', FieldByName('CRVAC_OCCR').asInteger);
            st_YRVAC_PYDY.Caption := FormatFloat('#,##0', FieldByName('YRVAC_OCCR').asInteger);
            st_YMVAC_USE.Caption  := FormatFloat('#,##0', FieldByName('YRVAC_USE').asInteger);
            st_YMVAC_PYDY.Caption := FormatFloat('#,##0', FieldByName('YRVAC_PYDY').asInteger);
         end;

      end;

   finally
   end;
end;

procedure TGB9025S.GradRoundBtn4Click(Sender: TObject);
var
  i, iSavedCnt: Integer;
begin
   iSavedCnt := 0;
   for i:=0 to AdvColumnGrid1.RowCount-1 do
   begin
      if Trim(AdvColumnGrid1.Cells[12, i+1]) = '' then
         Continue;

      SaveData(Trim(AdvColumnGrid1.Cells[0, i+1]), // ID
               StrToIntDef(Trim(AdvColumnGrid1.Cells[3, i+1]),0), // 보존일수
               StrToIntDef(Trim(AdvColumnGrid1.Cells[4, i+1]),0), // 누진일수
               StrToIntDef(Trim(AdvColumnGrid1.Cells[5, i+1]),0), // 연차일수
               StrToIntDef(Trim(AdvColumnGrid1.Cells[6, i+1]),0), // 사용일수
               StrToIntDef(Trim(AdvColumnGrid1.Cells[7, i+1]),0), // 지급일수
               Trim(AdvColumnGrid1.Cells[11, i+1]));               //

      Inc(iSavedCnt);
   end;
   MessageDlg(Format('%d 건의 데이타가 변경되었습니다.', [iSavedCnt]), mtInformation, [mbOk], 0);
   GradRoundBtn1Click(nil);
end;

procedure TGB9025S.AdvColumnGrid1EditCellDone(Sender: TObject; ACol,
  ARow: Integer);
begin
   AdvColumnGrid1.Cells[7, ARow] := IntToStr( StrToIntDef(Trim(AdvColumnGrid1.Cells[3, ARow]),0) + // 보존일수
                                              StrToIntDef(Trim(AdvColumnGrid1.Cells[4, ARow]),0) + // 누진일수
                                              StrToIntDef(Trim(AdvColumnGrid1.Cells[5, ARow]),0) - // 연차일수
                                              StrToIntDef(Trim(AdvColumnGrid1.Cells[6, ARow]),0)); // 사용일수
end;

procedure TGB9025S.AdvColumnGrid1CellsChanged(Sender: TObject; R: TRect);
begin
   if Trim(AdvColumnGrid1.Cells[12, AdvColumnGrid1.Row]) = '' then
      AdvColumnGrid1.Cells[12, AdvColumnGrid1.Row] := 'U';
end;

procedure TGB9025S.GradRoundBtn2Click(Sender: TObject);
var
   s_Year: string;
   gJobtype: string;
begin
   if (AdvColumnGrid1.RowCount < 3 ) or (Trim(AdvColumnGrid1.Cells[0, 1]) = '') then
//   if not CDSet1.Active then
   begin
      ShowMessage('먼저 조회한 후 출력하십시요..');
      Exit;
   end;

   try
      GB9020R := TGB9020R.Create(Application); {은행구좌 있는 사람들用}
      GB9020R.QuickRep1.PreviewInitialState := wsMaximized;

   //   GB9020R.CDSet_Report.Clone(CDSet1);

      {출력순서를 지정함}
      //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
      //                         +pn_Seq3.Hint;

      {system-date를 가져와서 레포트에 찍는 루틴}

      GBDMS.CDSet_Sysdate.Active := True;
      GB9020R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      GBDMS.CDSet_Sysdate.Active := False;
      s_Year := copy(DateToStr2(dtp_NorestDt.Date), 1, 4);
      GB9020R.qrlb_YYYY.Caption := s_Year + ' 년 ';
      SetQry(GB9020R.CDSet_Report);

      {출력순서를 레포트에 보여주는 부분}
   //   GB9020R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
   //      + pn_Seq2.Caption + '  '
   //      + pn_Seq3.Caption;

   //   if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
   //   begin
   //      GB9020R.QuickRep1.Preview;
   //   end
   //   else
   //      GB9020R.QuickRep1.Print;
      GB9020R.QuickRep1.Preview;
   finally
      GB9020R.Close;
   end;
end;

procedure TGB9025S.GradRoundBtn3Click(Sender: TObject);
begin

   if (AdvColumnGrid1.RowCount <= 1) or (Trim(AdvColumnGrid1.Cells[0,1]) = '') then
   begin
      MessageDlg('변환할 데이터가 없습니다.', mtInformation, [mbOK], 0);
      exit;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 변환 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      GridToExcel(AdvColumnGrid1);
    Finally
       GASPLHS.Hide;
       GASPLHS.Free;
    end;

end;

end.

