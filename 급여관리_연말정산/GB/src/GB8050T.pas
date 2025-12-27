unit GB8050T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin, Db,
  DBClient, ADODB, Excels ;

type
  TGB8050S = class(TForm)
    bbt_8050R: TBitBtn;
    Panel1: TPanel;
    bbt_Preview: TBitBtn;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    gbx_Condition1: TGroupBox;
    rg_Jobtype: TRadioGroup;
    sped_Year_f: TSpinEdit;
    Label15: TLabel;
    sped_Mon_f: TSpinEdit;
    Label2: TLabel;
    Label1: TLabel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    sped_Year_t: TSpinEdit;
    sped_Mon_t: TSpinEdit;
    Label6: TLabel;
    cbx_CostNm: TComboBox;
    DBGridEH1: TDBGridEH;
    DS1: TDataSource;
    bbt_Exit: TBitBtn;
    rg_Act_Cls: TRadioGroup;
    Svdlg_File: TSaveDialog;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1AOT_HOL_WK: TFloatField;
    CDSet1AHOLI_ALW: TFloatField;
    CDSet1AOT_OVR_TM: TFloatField;
    CDSet1AOT_ALW: TFloatField;
    CDSet1AOT_NGT_TM: TFloatField;
    CDSet1ANGT_ALW: TFloatField;
    CDSet1AOT_NORMAL: TFloatField;
    CDSet1ANNGT_ALW: TFloatField;
    CDSet1BOT_HOL_WK: TFloatField;
    CDSet1BHOLI_ALW: TFloatField;
    CDSet1BOT_OVR_TM: TFloatField;
    CDSet1BOT_ALW: TFloatField;
    CDSet1BOT_NGT_TM: TFloatField;
    CDSet1BNGT_ALW: TFloatField;
    CDSet1BOT_NORMAL: TFloatField;
    CDSet1BNNGT_ALW: TFloatField;
    Memo1: TMemo;
    CDSet1AOT_TM3: TBCDField;
    CDSet1ACOO_TRT_ALW: TBCDField;
    CDSet1BOT_TM3: TBCDField;
    CDSet1BCOO_TRT_ALW: TBCDField;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure cbx_CostNmExit(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    s_CostCd  : String;
    gJobtype  : String;
    Procedure CDDataSet_CDSet1_Open_Procedure(PY_DT_1,PY_DT_2,JOBTYPE1_CD,COST_UNT_CD : String);
  public
    { Public declarations }
  end;

var
  GB8050S: TGB8050S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB8050S.FormShow(Sender: TObject);
begin
  s_CostCd := '';

  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year_f.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  sped_Mon_f.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value);
  sped_Year_t.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  sped_Mon_t.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value);
  GBDMS.CDSet_Sysdate.Active := False;

  st_DeptCd := TStringList.Create;
  GBDMS.CDSet098.Active := True;
   With GBDMS.CDSet098 do
   begin
     First;
      While Not Eof do
      begin
         cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;

end;

procedure TGB8050S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB8050S := nil;
  Action := caFree;
end;

procedure TGB8050S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB8050S.Close;
end;

procedure TGB8050S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_CostNm.Text)) = 0 then
         Exit;

      if cbx_CostNm.DroppedDown then
      begin
         cbx_CostNm.DroppedDown := False;
         cbx_CostNmExit(Sender);
      end
      else
      begin
         cbx_CostNm.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TGB8050S.cbx_CostNmExit(Sender: TObject);
begin
   if (cbx_CostNm.ItemIndex >= 0) then
      s_CostCd := st_DeptCD[cbx_CostNm.ItemIndex]
   else
      s_CostCd := '';

//  사용하지 않는 부서체크시 코딩필요함.
//   if GADMCOS.CDSet098.FieldByName('USEYN').AsString <> 'Y' then
//     ShowMessage('현재 사용하지 않는 부서입니다! 확인하십시요');
end;

procedure TGB8050S.bbt_QueryClick(Sender: TObject);
var
  s_c1, s_c2 : String;
begin
     if sped_Mon_f.Value = 0 then
          s_c1 := sped_Year_f.Text
     else
          s_c1 := YmToYmm( sped_Year_f.Text, sped_Mon_f.Text );

     if sped_Mon_t.Value = 0 then
          s_c2 := sped_Year_t.Text
     else
          s_c2 := YmToYmm( sped_Year_t.Text, sped_Mon_t.Text );

     gJobtype := JobType1Check( rg_Jobtype.ItemIndex );

     CDDataSet_CDSet1_Open_Procedure(s_c1,s_c2,gJobtype,s_CostCd);

     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 자료가 없습니다');
          Exit;
     end;
end;

procedure TGB8050S.spbt_SaveFileClick(Sender: TObject);
begin

end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT8050                                |
#|      Description     : 월별급여 테이블을 조회한다. (GB8085B에서 필요함 )   |
#|      Relational Table: GBMOSALT                                            |
#+----------------------------------------------------------------------------+}
Procedure TGB8050S.CDDataSet_CDSet1_Open_Procedure(PY_DT_1,PY_DT_2,JOBTYPE1_CD,COST_UNT_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('SELECT    E.JOBTYPE_CD           JOBTYPE_CD ,    ');
               Sql.Add('          ISNULL(SUM( E.AOT_HOL_WK ),0)    AOT_HOL_WK ,    ');
               Sql.Add('          ISNULL(SUM( E.AHOLI_ALW  ),0)    AHOLI_ALW  ,    ');
               Sql.Add('          ISNULL(SUM( E.AOT_OVR_TM ),0)    AOT_OVR_TM ,    ');
               Sql.Add('          ISNULL(SUM( E.AOT_ALW    ),0)    AOT_ALW    ,    ');
               Sql.Add('          ISNULL(SUM( E.AOT_NGT_TM ),0)    AOT_NGT_TM ,    ');
               Sql.Add('          ISNULL(SUM( E.ANGT_ALW   ),0)    ANGT_ALW   ,    ');
               Sql.Add('          ISNULL(SUM( E.AOT_NORMAL ),0)    AOT_NORMAL ,    ');
               Sql.Add('          ISNULL(SUM( E.ANNGT_ALW  ),0)    ANNGT_ALW  ,    ');
               Sql.Add('          ISNULL(SUM( E.AOT_TM3    ),0)    AOT_TM3    ,    ');
               Sql.Add('          ISNULL(SUM( E.ACOO_TRT_ALW  ),0) ACOO_TRT_ALW  , ');
               Sql.Add('          ISNULL(SUM( E.BOT_HOL_WK ),0)    BOT_HOL_WK ,    ');
               Sql.Add('          ISNULL(SUM( E.BHOLI_ALW  ),0)    BHOLI_ALW  ,    ');
               Sql.Add('          ISNULL(SUM( E.BOT_OVR_TM ),0)    BOT_OVR_TM ,    ');
               Sql.Add('          ISNULL(SUM( E.BOT_ALW    ),0)    BOT_ALW    ,    ');
               Sql.Add('          ISNULL(SUM( E.BOT_NGT_TM ),0)    BOT_NGT_TM ,    ');
               Sql.Add('          ISNULL(SUM( E.BNGT_ALW   ),0)    BNGT_ALW   ,    ');
               Sql.Add('          ISNULL(SUM( E.BOT_NORMAL ),0)    BOT_NORMAL ,    ');
               Sql.Add('          ISNULL(SUM( E.BNNGT_ALW  ),0)    BNNGT_ALW  ,    ');
               Sql.Add('          ISNULL(SUM( E.BOT_TM3    ),0)    BOT_TM3    ,    ');
               Sql.Add('          ISNULL(SUM( E.BCOO_TRT_ALW  ),0) BCOO_TRT_ALW   ');
               Sql.Add('  FROM                                           ');
               Sql.Add('     ( SELECT A.JOBTYPE_CD              JOBTYPE_CD , ');
               Sql.Add('              SUM(A.OT_HOL_WK)          AOT_HOL_WK , ');
               Sql.Add('              SUM(A.HOLI_ALW)           AHOLI_ALW  , ');
               Sql.Add('              SUM(A.OT_OVR_TM)          AOT_OVR_TM , ');
               Sql.Add('              SUM(A.OT_ALW)             AOT_ALW    , ');
               Sql.Add('              SUM(A.OT_NGT_TM)          AOT_NGT_TM , ');
               Sql.Add('              SUM(A.NGT_ALW)            ANGT_ALW   , ');
               Sql.Add('              SUM(A.OT_NORMAL)          AOT_NORMAL , ');
               Sql.Add('              SUM(A.NNGT_ALW)           ANNGT_ALW  , ');
               Sql.Add('              SUM(A.OT_TM3)             AOT_TM3    , ');
               Sql.Add('              SUM(A.COO_TRT_ALW)        ACOO_TRT_ALW ,');
               Sql.Add('              0                         BOT_HOL_WK , ');
               Sql.Add('              0                         BHOLI_ALW  , ');
               Sql.Add('              0                         BOT_OVR_TM , ');
               Sql.Add('              0                         BOT_ALW    , ');
               Sql.Add('              0                         BOT_NGT_TM , ');
               Sql.Add('              0                         BNGT_ALW   , ');
               Sql.Add('              0                         BOT_NORMAL , ');
               Sql.Add('              0                         BNNGT_ALW  , ');
               Sql.Add('              0                         BOT_TM3    , ');
               Sql.Add('              0                         BCOO_TRT_ALW ');
               Sql.Add('         FROM GBMOSALT A                             ');
               Sql.Add('        WHERE A.PY_DT LIKE ' + '''' + Trim(PY_DT_1) + '%''       ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('          AND A.JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
               if Trim(COST_UNT_CD) <> '' then
               Sql.Add('          AND A.COST_UNT_CD = ' + '''' + Trim(COST_UNT_CD) + ''' ');
               Sql.Add('        GROUP BY A.JOBTYPE_CD                          ');
               Sql.Add('        UNION ALL                                      ');
               Sql.Add('        SELECT B.JOBTYPE_CD             JOBTYPE_CD ,   ');
               Sql.Add('              0                         AOT_HOL_WK ,   ');
               Sql.Add('              0                         AHOLI_ALW  ,   ');
               Sql.Add('              0                         AOT_OVR_TM ,   ');
               Sql.Add('              0                         AOT_ALW    ,   ');
               Sql.Add('              0                         AOT_NGT_TM ,   ');
               Sql.Add('              0                         ANGT_ALW   ,   ');
               Sql.Add('              0                         AOT_NORMAL ,   ');
               Sql.Add('              0                         ANNGT_ALW  ,   ');
               Sql.Add('              0                         AOT_TM3 ,      ');
               Sql.Add('              0                         ACOO_TRT_ALW  ,');
               Sql.Add('              SUM(B.OT_HOL_WK)          BOT_HOL_WK ,   ');
               Sql.Add('              SUM(B.HOLI_ALW)           BHOLI_ALW  ,   ');
               Sql.Add('              SUM(B.OT_OVR_TM)          BOT_OVR_TM ,   ');
               Sql.Add('              SUM(B.OT_ALW)             BOT_ALW    ,   ');
               Sql.Add('              SUM(B.OT_NGT_TM)          BOT_NGT_TM ,   ');
               Sql.Add('              SUM(B.NGT_ALW)            BNGT_ALW   ,   ');
               Sql.Add('              SUM(B.OT_NORMAL)          BOT_NORMAL ,   ');
               Sql.Add('              SUM(B.NNGT_ALW)           BNNGT_ALW  ,   ');
               Sql.Add('              SUM(B.OT_TM3)             BOT_TM3    ,   ');
               Sql.Add('              SUM(B.COO_TRT_ALW)        BCOO_TRT_ALW   ');
               Sql.Add('         FROM GBMOSALT B                               ');
               Sql.Add('        WHERE B.PY_DT LIKE ' + '''' + Trim(PY_DT_2) + '%''         ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('          AND B.JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
               if Trim(COST_UNT_CD) <> '' then
               Sql.Add('          AND B.COST_UNT_CD = ' + '''' + Trim(COST_UNT_CD) + ''' ');
               Sql.Add('        GROUP BY B.JOBTYPE_CD      ');
               Sql.Add('     ) E                           ');
               Sql.Add('GROUP BY E.JOBTYPE_CD              ');
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB8050S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB8050S.BitBtn1Click(Sender: TObject);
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
