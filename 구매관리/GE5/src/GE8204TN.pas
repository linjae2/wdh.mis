unit GE8204TN;

interface

uses
   Windows , Messages, SysUtils, Classes, Graphics,
   Controls, Forms   , Db      , Grids  , DBGrids ,
   StdCtrls, ExtCtrls, Mask    , DBCtrls, Buttons ,
   Dialogs , ADODB   ,CheckDBGrid;

type
  TGE8204SN = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    bbt_Exit: TBitBtn;
    bbtSelect: TBitBtn;
    Panel2: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    GroupBox2: TGroupBox;
    Label10: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label5: TLabel;
    spdKor: TSpeedButton;
    spdEng: TSpeedButton;
    edtKor: TEdit;
    edtMtr: TEdit;
    cboAcct: TComboBox;
    cboFrct: TComboBox;
    cboDeptNM: TComboBox;
    edtEng: TEdit;
    bbt_Select: TBitBtn;
    dbgdData: TDBGrid;
    Memo1: TMemo;
    DS1: TDataSource;
    CDSet1: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_SelectClick(Sender: TObject);
    procedure dbgdDataDblClick(Sender: TObject);
    procedure dbgdDataDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dbgdDataEnter(Sender: TObject);
    procedure dbgdDataExit(Sender: TObject);
    procedure dbgdDataKeyPress(Sender: TObject; var Key: Char);
    procedure cboDeptNMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cboAcctChange(Sender: TObject);
    procedure cboAcctKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtMtrChange(Sender: TObject);
    procedure edtMtrKeyPress(Sender: TObject; var Key: Char);
    procedure edtKorChange(Sender: TObject);
    procedure edtKorKeyPress(Sender: TObject; var Key: Char);
    procedure edtEngChange(Sender: TObject);
    procedure edtEngKeyPress(Sender: TObject; var Key: Char);
    procedure bbtSelectClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cboDeptNMExit(Sender: TObject);
    procedure dbgdDataCellClick(Column: TColumn);

  private
    { Private declarations }
  public
    { Public declarations }
      slMarkItem: TStringList;
      hCallForm: THandle;
      Temp_Dept_NM, Temp_Dept_CD: string;
  end;

var
  GE8204SN: TGE8204SN;

implementation

uses
   DBT3,
   GeFunc,
   DBT1,
   DBT0,
   GEWait, GE1101T1; //Main5, GE1101T0

{$R *.dfm}


procedure TGE8204SN.FormCreate(Sender: TObject);
var
   liInx: Integer;
begin
  if (slMarkItem = Nil) then slMarkItem := TStringList.Create;
  slMarkItem.Clear();
  liInx := 0;

   with DM3.CDTact do
   begin
      Close;
      Open;
      cboDeptNM.Items.Clear;
      liInx := 0;
      while not (EOF) do
      begin
         if (Pos('GE3.EXE', UpperCase(Application.ExeName)) > 0) then
         begin
            //사용부서 구매요구관리에서는 재고자산 보이지 않게
            if FieldByName('ASSET_CLS').AsString = '1' then
            begin
               Next;
               Continue;
            end;
         end
         else if ((Pos('GE2.EXE', UpperCase(Application.ExeName)) > 0) or
            (Pos('GE5.EXE', UpperCase(Application.ExeName)) > 0)) then
         begin
            //사용부서  재고관리에서는 재고자산가 아니면 보이지 않게
            if FieldByName('ASSET_CLS').AsString <> '1' then
            begin
               Next;
               Continue;
            end;
         end;

         if cboDeptNm.Items.IndexOf(FieldByName('DEPT_NM').AsString) > -1 then
         begin
            Next;
            Continue;
         end;

         liInx := cboDeptNM.Items.AddObject(FieldByName('DEPT_NM').AsString, TLabel.Create(cboDeptNM));
         TLabel(cboDeptNM.Items.Objects[liInx]).Caption := FieldByName('MGT_DEPT_CD').AsString;
         if Temp_Dept_CD = FieldByName('MGT_DEPT_CD').AsString then
            Temp_Dept_NM := FieldByName('DEPT_NM').AsString;

         Next;
      end;
   end;

   cboDeptNM.ItemIndex := cboDeptNM.Items.IndexOf(Temp_Dept_NM);
   if cboDeptNM.ItemIndex > -1 then
      cboDeptNMExit(Sender)
   else
      cboDeptNM.ItemIndex := 0;

   dbgdData.Columns[7].Visible := False;

  GE1101S1.CDSet0_8.SQL.Clear;
end;

procedure TGE8204SN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   slMarkItem.Free;
   Action := caFree;
end;

procedure TGE8204SN.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE8204SN.bbt_SelectClick(Sender: TObject);
var
   sAssetCls: string;
   i: Integer;
   lsMGT_DEPT: string;
begin
   if (cboDeptNM.Text = '') then
   begin
      MessageBox(Self.Handle, '관리부서를 선택하세요.', '물품기본정보 조회',
         mb_IconInformation);
      Exit;
   end;

   lsMGT_DEPT := TLabel(cboDeptNM.Items.Objects[cboDeptNM.Items.IndexOf(cboDeptNM.Text)]).Caption;
   ShowWait(1, Self);
   Application.ProcessMessages;
   sAssetCls := '';
   { 2004-09-10
    if cboDeptNM.Text = '임상의학행정과' then sAssetCls := '4'
                                         else sAssetCls := '1';
  }

   with CDSet1 do
   begin
      Close;
      Sql.BeginUpdate;
      SQL.Clear;

      SQL.ADD('SELECT                                                                                                ');
      SQL.ADD('          G.ACCT_NM           G_ACCT_NM,                                                              ');
      SQL.ADD('          A.ASSET_CLS         A_ASSET_CLS,                                                            ');
      SQL.ADD('          A.MTR_CD            A_MTR_CD,                                                               ');
      SQL.ADD('          A.MTR_SUBCD         A_MTR_SUBCD,                                                            ');
      SQL.ADD('          A.ACCT_CD           A_ACCT_CD,                                                              ');
      SQL.ADD('          A.MTR_FRCT_CLS      A_MTR_FRCT_CLS,                                                         ');
      SQL.ADD('          A.FRM_CLS           A_FRM_CLS,                                                              ');
      SQL.ADD('          isnull(rtrim(A.MTR_NM_KOR),A.MTR_NM_ENG2)     A_MTR_NM_KOR,                                 ');
      SQL.ADD('          A.MTR_NM_ENG2       A_MTR_NM_ENG2,                                                          ');
      SQL.ADD('          A.MTR_NM_ENG1       A_MTR_NM_ENG1,                                                          ');
      SQL.ADD('          A.MGT_DEPT          A_MGT_DEPT,                                                             ');
      SQL.ADD('          A.MAKER_CD          A_MAKER_CD,                                                             ');
      SQL.ADD('          A.VENDOR_CD         A_VENDOR_CD,                                                            ');
      SQL.ADD('          A.SZ                A_SZ,                                                                   ');
      SQL.ADD('          A.UNT               A_UNT,                                                                  ');
      SQL.ADD('          A.CASE_UNT          A_CASE_UNT,                                                             ');
      SQL.ADD('          A.CONV_QTY          A_CONV_QTY,                                                             ');
      SQL.ADD('          A.AFTER_MTR_YN      A_AFTER_MTR_YN,                                                         ');
      SQL.ADD('          PRC_CONT_YN = (case A.PRC_CONT_YN when ''Y'' then ''예'' end),                              ');
      SQL.ADD('          A.LST_PRC           A_LST_PRC,                                                              ');
      SQL.ADD('          ISNULL(A.PREORDER_YN, ''N'')     A_PREORDER_YN                                              ');
      SQL.ADD('         , ISNULL(A.DEL_YN, ''N'')     A_DEL_YN                                                       ');
      SQL.ADD('FROM    GEMTCDIT A, GCCACCTT G                                                                        ');
      SQL.ADD('WHERE   G.ACCT_CD           =    A.ACCT_CD                                                            ');
      if Trim(sAssetCls) <> '' then
         SQL.ADD('AND     A.ASSET_CLS         =    isnull(rtrim(''' + sAssetCls +
            '''), A.ASSET_CLS )                       ');
      SQL.ADD('AND     A.MGT_DEPT          =    ''' + lsMGT_DEPT +
         '''                                                 ');
      SQL.ADD('AND     A.MTR_CD            Like ''%'' + RTRIM(''' + edtMtr.Text +
         ''') + ''%''                           ');
      SQL.ADD('AND     A.BUY_REQ_YN        =    ''Y''                                                                ');
      SQL.ADD('AND     ISNULL(A.DEL_YN, ''N'') <> ''Y''                                                              ');

      if (Pos('GE3.EXE', UpperCase(Application.ExeName)) > 0) then
      begin
        if lsMGT_DEPT <> '21CA' then
         SQL.ADD('AND     A.ASSET_CLS     <> ''1'' ');
        //else
        // SQL.ADD('AND     A.ASSET_CLS     = ''1'' ');
      end
      else
      begin
         if ((Pos('GE2.EXE', UpperCase(Application.ExeName)) > 0) or
            (Pos('GE5.EXE', UpperCase(Application.ExeName)) > 0)) then
         begin
            //사용부서  재고관리에서는 재고자산가 아니면 보이지 않게
            SQL.ADD('AND     A.ASSET_CLS     = ''1''');
            //의공실에서 유형자산도 구매요구할 수 있도록 하기위하여..유형자산 포함...
            //ADD('AND     A.ASSET_CLS   IN (''1'',''2'')  ');
         end;
      end;

      if (Trim(cboAcct.Text) <> '') then
      begin
         SQL.ADD('AND A.ACCT_CD = ''' + TLabel(cboAcct.Items.Objects[cboAcct.Items.IndexOf(cboAcct.Text)]).Caption +
            '''  ');
      end;

      if (Trim(cboFrct.Text) <> '') then
      begin
         SQL.ADD('AND A.MTR_FRCT_CLS = ''' + cboFrct.Text +
            '''                                                       ');
      end;

      if (Trim(edtEng.Text) <> '') and (Trim(edtKor.Text) = '') then
      begin
         SQL.ADD('AND    lower(A.MTR_NM_ENG2) Like ''%'' + lower(rtrim(''' + Trim(edtEng.Text) +
            ''')) + ''%''           ');
         SQL.ADD(' order by A.MTR_NM_ENG2 ');
      end
      else if (Trim(edtKor.Text) <> '') then
      begin
         SQL.ADD('AND    lower(A.MTR_NM_KOR) Like ''%'' + lower(rtrim(''' + Trim(edtKor.Text) +
            ''')) + ''%''            ');
         SQL.ADD(' order by A.MTR_NM_KOR ');
      end
      else
      begin
         SQL.ADD(' order by lower(isnull(rtrim(A.MTR_NM_KOR),A.MTR_NM_ENG2)) ');
      end;
      Sql.EndUpdate;
      Memo1.Lines.Text := SQL.Text;
      CDSet1.Open;
   end;

   HideWait(Self);
end;

procedure TGE8204SN.dbgdDataDblClick(Sender: TObject);
begin
 bbtSelectClick(nil);
end;

procedure TGE8204SN.dbgdDataDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
var
   FieldValue: string;
   FieldValue1: string;
begin

   Fieldvalue := CDSet1.FieldByName('A_AFTER_MTR_YN').AsString;

   if (FieldValue = 'Y') then
   begin
      //(Sender as TDbGrid).canvas.brush.Color := clLime;
      (Sender as TDbGrid).canvas.Font.Color := clRed;
      (Sender as TDbGrid).canvas.FillRect(Rect);
      (Sender as TDbGrid).defaultDrawColumnCell(rect, datacol, column, state);
   end;

   FieldValue1 := CDSet1.FieldByName('A_PREORDER_YN').AsString;
   if FieldValue1 = 'Y' then
   begin
      dbgdData.Canvas.Brush.Color := clSkyBlue;
      //     dbgdData.Canvas.Font.Color := clHighlight;
      //     dbgdData.Canvas.Font.Style := [fsBold];
      //     dbgdData.Canvas.FillRect(Rect);
      dbgdData.Canvas.TextRect(Rect, Rect.Left + 3, Rect.Top + 3, Column.Field.Text);

   end;

end;
procedure TGE8204SN.dbgdDataEnter(Sender: TObject);
begin
   if CDSet1.Active then
      bbtSelect.Enabled := (CDSet1.RecordCount > 0);

end;

procedure TGE8204SN.dbgdDataExit(Sender: TObject);
begin
  Keybd_event(17, 0, KEYEVENTF_KEYUP, 0); { Ctrl(= 17) 키 해제 }
end;

procedure TGE8204SN.dbgdDataKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      bbtSelectClick(nil);

end;


procedure TGE8204SN.cboDeptNMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if (Key = vk_Return) then
      cboDeptNMExit(Sender);
end;

procedure TGE8204SN.cboAcctChange(Sender: TObject);
begin
   edtMtr.Text := '';
   edtKor.Text := '';
   edtEng.Text := '';
   bbt_SelectClick(nil);

end;

procedure TGE8204SN.cboAcctKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Key <> VK_RETURN then
      exit;
end;

procedure TGE8204SN.edtMtrChange(Sender: TObject);
begin
   cboAcct.Text:= '';
   edtKor.Text := '';
   edtEng.Text := '';

end;

procedure TGE8204SN.edtMtrKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_SelectClick(Sender);
      Key := #0;
   end
end;


procedure TGE8204SN.edtKorChange(Sender: TObject);
begin
   cboAcct.Text:= '';
   edtMtr.Text := '';
   edtEng.Text := '';

end;

procedure TGE8204SN.edtKorKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_SelectClick(Sender);
      Key := #0;
   end  ;
end;

procedure TGE8204SN.edtEngChange(Sender: TObject);
begin
   cboAcct.Text:= '';
   edtMtr.Text := '';
   edtKor.Text := '';
end;

procedure TGE8204SN.edtEngKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_SelectClick(Sender);
      Key := #0;
   end
end;

procedure TGE8204SN.bbtSelectClick(Sender: TObject);
var
  wIndex: word;
begin
  try
    with dbgdData.SelectedRows do
      if (Count > 0) then
      begin
        for wIndex := 0 to (Count - 1) do
        begin
          if (IndexOf(Items[wIndex]) > -1) then
            with dbgdData.DataSource.Dataset do
            begin
              Bookmark := Items[wIndex];
              slMarkItem.Add(FieldByName('A_ASSET_CLS').AsString + ':' +
                             FieldByName('A_MTR_CD').AsString    + ':' +
                             FieldByName('A_MTR_SUBCD').AsString);
             If  wIndex =0 then
             Begin
             GE1101S1.CDSet0_8.SQL.ADD('select ' + '''' +CDSet1.FieldByName('A_ASSET_CLS').AsString + '''' + ' ASSET_CLS   ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_MTR_CD').AsString          + '''' + ' MTR_CD      ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_MTR_SUBCD').AsString       + '''' + ' MTR_SUBCD   ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_MTR_NM_KOR').AsString      + '''' + ' MTR_NM_KOR  ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_SZ').AsString              + '''' + ' SZ          ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_UNT').AsString             + '''' + ' UNT         ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_DEL_YN').AsString          + '''' + ' DEL_YN      ');
             End
             else  // if wIndex <  (Count - 1) then
             Begin
             GE1101S1.CDSet0_8.SQL.ADD('union  select ' + '''' +CDSet1.FieldByName('A_ASSET_CLS').AsString  + '''' + ' ASSET_CLS  ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_MTR_CD').AsString                  + '''' + ' MTR_CD     ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_MTR_SUBCD').AsString               + '''' + ' MTR_SUBCD  ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_MTR_NM_KOR').AsString              + '''' + ' MTR_NM_KOR ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_SZ').AsString                      + '''' + ' SZ         ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_UNT').AsString                     + '''' + ' UNT        ');
             GE1101S1.CDSet0_8.SQL.ADD(',' + '''' +CDSet1.FieldByName('A_DEL_YN').AsString                  + '''' + ' DEL_YN     ');
             End
              end; { with end }
            end; { for end }
         end; { if (Count > 0) end }
       Memo1.Lines.Text := GE1101S1.CDSet0_8.SQL.Text;

   GE1101S1.BitBtn1Click(sender);
   except
      MessageBox(Self.Handle, '더 이상 프로그램을 실행할 수 없습니다.', '오류', mb_IconError);
   end;

 //2018.06.05 박지혜팀장님요청 -선택해도 화면이 닫히지않으면 좋겠다
 GE1101S1.CDSet0_8.SQL.Clear;
 //기존사용본
 // if (hCallForm > 0) then BringWindowToTop(hCallForm);
 // Close;
end;


procedure TGE8204SN.FormDestroy(Sender: TObject);
begin
 GE8204SN := nil;
end;

procedure TGE8204SN.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then
      Exit;
   if (Key = vk_Return) then
      SelectNext(ActiveControl, True, True);
end;

procedure TGE8204SN.dbgdDataCellClick(Column: TColumn);
begin
   Keybd_event(17, 0, 0, 0); { Ctrl(= 17) 키 설정 }
end;


procedure TGE8204SN.cboDeptNMExit(Sender: TObject);
var
   liInx: Integer;
begin
   // 관리부서에 따른 물품분류을 조회한다.
   with DM1, CDSet_FrctCls do
   begin
      cboFrct.Items.Clear;
      Active := False;
      CDSet_FrctCls.Parameters.ParamByName('I_MGT_DEPT').value :=
         TLabel(cboDeptNM.Items.Objects[cboDeptNM.Items.IndexOf(cboDeptNM.Text)]).Caption;
      Active := True;
      if RecordCount > 0 then
      begin
         First;
         while not EOF do
         begin
            cboFrct.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
            Next;
         end;
      end;
   end;

   //관리부서별 계정과목 조회
   with DM3, CDAcctNM do
   begin
      CDAcctNM.Close;
      CDAcctNM.Parameters.ParamByName('I_MGT_DEPT_CD').Value :=
         TLabel(cboDeptNM.Items.Objects[cboDeptNM.Items.IndexOf(cboDeptNM.Text)]).Caption;
      CDAcctNM.Parameters.ParamByName('I_ASSET_CLS').Value := '';
      CDAcctNM.Open;
      cboAcct.Clear;
      liInx := 0;
      while not (EOF) do
      begin
         liInx := cboAcct.Items.AddObject(FieldByName('ACCT_NM').AsString, TLabel.Create(cboDeptNM));
         TLabel(cboAcct.Items.Objects[liInx]).Caption := FieldByName('ACCT_CD').AsString;

         Next;
      end;
   end;
end;
end.
