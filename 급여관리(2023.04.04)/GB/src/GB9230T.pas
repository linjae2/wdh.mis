unit GB9230T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
  ExtCtrls, Grids, DBGridEH, Db, DBClient, DBGrids,DBSumLst, DBCtrls, Spin,
  ADODB, Excels, RzPanel, RzRadGrp;

type
  TGB9230S = class(TForm)
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    Svdlg_File: TSaveDialog;
    bbt_Exit: TBitBtn;
    gbx_Year: TGroupBox;
    Label5: TLabel;
    sped_Year: TSpinEdit;
    gbx_Nm: TGroupBox;
    ed_Nm: TEdit;
    gbx_Id: TGroupBox;
    ed_Id: TEdit;
    gbx_Date: TGroupBox;
    dtp_Fdt: TDateTimePicker;
    dtp_Tdt: TDateTimePicker;
    Label3: TLabel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1GONG_PART: TStringField;
    CDSet1GONG_DT: TStringField;
    CDSet1GONG_NO: TStringField;
    CDSet1GONG_MNSUM: TFloatField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    Memo1: TMemo;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    bbt_Preview: TBitBtn;
    RzPanel3: TRzPanel;
    rg_Find_Condition: TRzRadioGroup;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    RzPanel4: TRzPanel;
    RzPanel5: TRzPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure rg_Find_Condition1Click(Sender: TObject);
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
  GB9230S: TGB9230S;

implementation

uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB9230S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     dtp_Fdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
     dtp_Tdt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB9230S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9230S := nil;
  Action := caFree;
end;

procedure TGB9230S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9230S.Close;
end;

procedure TGB9230S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB9230S.rg_Find_Condition1Click(Sender: TObject);
begin
  case rg_Find_Condition.ItemIndex of
    0 : begin {개인번호}
          gbx_Id.Visible   := True ;
          gbx_Nm.Visible   := False;
          gbx_Year.Visible := False;
          gbx_Date.Visible := False;
          ed_Id.SetFocus;
          ed_Id.SelectAll;
        end;
    1 : begin {성명}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := True;
          gbx_Year.Visible := False;
          gbx_Date.Visible := False;
          ed_Nm.SetFocus;
          ed_Nm.SelectAll;
        end;
    2 : begin {년도별}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := False;
          gbx_Year.Visible := True;
          gbx_Date.Visible := False;
        end;
    3 : begin {기간별}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := False;
          gbx_Year.Visible := False;
          gbx_Date.Visible := True;
        end;
    4 : begin {전체선택}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := False;
          gbx_Year.Visible := False;
          gbx_Date.Visible := False;
        end;
  end;
end;

procedure TGB9230S.bbt_QueryClick(Sender: TObject);
begin
  if (rg_Find_Condition.ItemIndex = 0) and
     (Length(ed_Id.Text) < 7) then
  begin
    ShowMessage('개인번호를 정확히 입력하십시요!');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
    exit;
  end;

  if (rg_Find_Condition.ItemIndex = 1) and (Length(ed_NM.Text) = 0) then
  begin
    ShowMessage('성명을 입력하십시요!');
    ed_NM.SelectAll;
    ed_NM.SetFocus;
    exit;
  end;

     Try
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBDEBPYT9230                                |
//#|      Description     : 채무금액 지불내역테이블,채무자 정보테이블과         |
//#|                        급여기본정보테이블을 JOIN하여                       |
//#|                        조회한다.     (GB9230T에서 필요함)                  |
//#|      Relational Table: GBDEBPYT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with CDSet1 do
          begin
               Memo1.Text := '';
               Sql.Clear;
               sql.Add('  SELECT     /* Y */ /*개인번호*/   A.ID             ID,           ');
               sql.Add('             /*성명            */   B.NM             NM,           ');
               sql.Add('             /*주민번호        */   B.SSN            SSN,          ');
               sql.Add('             /*소속            */   B.COST_UNT_CD    COST_UNT_CD,  ');
               sql.Add('             /*직종구분        */   B.JOBTYPE_CD     JOBTYPE_CD,   ');
               sql.Add('             /*공탁처          */   A.GONG_PART      GONG_PART,    ');
               sql.Add('             /*공탁일          */   A.GONG_DT        GONG_DT,      ');
               sql.Add('             /*공탁번호        */   A.GONG_NO        GONG_NO,      ');
               sql.Add('             /*공탁액          */   A.GONG_MNSUM     GONG_MNSUM    ');
               sql.Add('    FROM  ( SELECT ID, GONG_DT, GONG_PART, GONG_NO, SUM(GONG_MN) GONG_MNSUM ');
               sql.Add('              FROM GBDEBPYT                                         ');
               sql.Add('             WHERE 1     =    1                     ');
               if rg_Find_Condition.ItemIndex = 0 then
                    sql.Add('               AND ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', ID) ')
               else if rg_Find_Condition.ItemIndex = 2 then
                    sql.Add('               AND SUBSTRING(GONG_DT,1,4) = ISNULL(:GONG_DT_IN, SUBSTRING(GONG_DT,1,4) ) ')
               else if rg_Find_Condition.ItemIndex = 3 then
               begin
                    sql.Add('               AND GONG_DT BETWEEN ISNULL(' + '''' + Trim(DateToStr2( dtp_Fdt.Date )) + ''', GONG_DT)    ');
                    sql.Add('                               AND ISNULL(' + '''' + Trim(DateToStr2( dtp_Tdt.Date )) + ''', GONG_DT)    ');
               end;
               sql.Add('             GROUP BY ID,GONG_DT,GONG_PART,GONG_NO                  ');
               sql.Add('           ) A, GBSALBCT B                                          ');
               sql.Add('   WHERE  B.ID  =  A.ID                                             ');
               if rg_Find_Condition.ItemIndex = 1 then
                    sql.Add('     AND  B.NM  LIKE  ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', B.NM)||''%'' ');
               Memo1.Text := Sql.Text;
               Open;
          end;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('해당 자료가 없습니다');
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB9230S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated 된 column은 정렬이 안된다.}
  if not Column.Field.Calculated then
  begin
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexName := Column.Field.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet1.IndexName := Column.Field.KeyFields;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB9230S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  MessageDlg('조회만 하실 수 있습니다.', mtInformation,[mbOK],0);
  Abort;
end;

procedure TGB9230S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

procedure TGB9230S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB9230S.BitBtn1Click(Sender: TObject);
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
