{==============================================================================
   화일이름 : GE8204T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 출력관리 부서별 약품 사용현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
  사용테이블: 물품기본정보 --- 제조회사(+)
                               거래처정보(+)
                               계정과목
삭제:ge1_sel_CCDEPART_02
 ==============================================================================}
unit GE8204T1;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   Grids,
   DBGrids,
   StdCtrls,
   ExtCtrls,
   Mask,
   DBCtrls,
   Buttons,
   Dialogs,
   ADODB, BaseGrid, AdvGrid, AdvCGrid;

type
   TGE8204S1 = class(TForm)
      Panel1: TPanel;
      bbt_Exit: TBitBtn;
      Panel2: TPanel;
      bbt_Select: TBitBtn;
      GroupBox2: TGroupBox;
      Label10: TLabel;
      edtKor: TEdit;
      edtMtr: TEdit;
      DS1: TDataSource;
      dbgdData: TDBGrid;
      Label41: TLabel;
      Label42: TLabel;
      cboAcct: TComboBox;
      cboFrct: TComboBox;
      cboDeptNM: TComboBox;
      Label5: TLabel;
      edtEng: TEdit;
      spdKor: TSpeedButton;
      spdEng: TSpeedButton;
      bbtSelect: TBitBtn;
      Label1: TLabel;
      CDSet1: TADOQuery;
      Label2: TLabel;
      Memo1: TMemo;
      Label3: TLabel;
    acg_ReqList: TAdvColumnGrid;
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_SelectClick(Sender: TObject);
      procedure bbtSelectClick(Sender: TObject);
      procedure dbgdDataEnter(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure cboDeptNMKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgdDataTitleClick(Column: TColumn);
      procedure spdKorClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure dbgdDataCellClick(Column: TColumn);
      procedure dbgdDataExit(Sender: TObject);
      procedure dbgdDataDrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure cboDeptNMExit(Sender: TObject);
      procedure cboAcctExit(Sender: TObject);
      procedure cboAcctKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure cboAcctChange(Sender: TObject);
      procedure edtKorKeyPress(Sender: TObject; var Key: Char);
      procedure edtKorChange(Sender: TObject);
      procedure edtEngChange(Sender: TObject);
      procedure edtMtrChange(Sender: TObject);
      procedure edtEngKeyPress(Sender: TObject; var Key: Char);
      procedure edtMtrKeyPress(Sender: TObject; var Key: Char);
      procedure FormDestroy(Sender: TObject);
      procedure dbgdDataDblClick(Sender: TObject);
      procedure dbgdDataKeyPress(Sender: TObject; var Key: Char);
   private
      { Private declarations }
   public
      { Public declarations }
      slMarkItem: TStringList;
      hCallForm: THandle;
      Temp_Dept_NM, Temp_Dept_CD: string;
   end;

var
   GE8204S1: TGE8204S1;

implementation

uses
   DBT3,
   GeFunc,
   DBT1,
   DBT0,
   GEWait, GE8204T0; //Main5, GE1101T0

{$R *.DFM}

procedure TGE8204S1.FormCreate(Sender: TObject);
var
  idx: Integer;
begin
  InitMgtDepts();
  for idx := Low(MgtDepts) to High(MgtDepts) do begin
    cb_MgtDeptnm.AddItem(MgtDepts[idx].name, TObject(@MgtDepts[idx]));
  end;
   slMarkItem := TStringList.Create;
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
end;

procedure TGE8204S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   slMarkItem.Free;
   Action := caFree;

end;

procedure TGE8204S1.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8204S1.bbt_SelectClick(Sender: TObject);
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

procedure TGE8204S1.bbtSelectClick(Sender: TObject);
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
                        FieldByName('A_MTR_CD').AsString + ':' +
                        FieldByName('A_MTR_SUBCD').AsString);
                  end; { with end }
            end; { for end }
         end; { if (Count > 0) end }
   except
      MessageBox(Self.Handle, '더 이상 프로그램을 실행할 수 없습니다.',
         '오류', mb_IconError);
   end;

   if (hCallForm > 0) then
      BringWindowToTop(hCallForm);
   Close;
end;

procedure TGE8204S1.dbgdDataEnter(Sender: TObject);
begin
   if CDSet1.Active then
      bbtSelect.Enabled := (CDSet1.RecordCount > 0);
end;

procedure TGE8204S1.cboDeptNMKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Return) then
      cboDeptNMExit(Sender);
end;

procedure TGE8204S1.dbgdDataTitleClick(Column: TColumn);
begin
   // if CDSet1.Active then CDSet1.IndexFieldNames := Column.FieldName;
end;

procedure TGE8204S1.spdKorClick(Sender: TObject);
begin
   //   dbgdData.Columns[4].Visible := spdKor.Down;
   //   dbgdData.Columns[5].Visible := spdEng.Down;

   dbgdData.Columns[6].Visible := spdKor.Down;
   dbgdData.Columns[7].Visible := spdEng.Down;
end;

procedure TGE8204S1.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then
      Exit;
   if (Key = vk_Return) then
      SelectNext(ActiveControl, True, True);
end;

procedure TGE8204S1.dbgdDataCellClick(Column: TColumn);
begin
   Keybd_event(17, 0, 0, 0); { Ctrl(= 17) 키 설정 }
end;

procedure TGE8204S1.dbgdDataExit(Sender: TObject);
begin
   Keybd_event(17, 0, KEYEVENTF_KEYUP, 0); { Ctrl(= 17) 키 해제 }
end;

procedure TGE8204S1.dbgdDataDrawColumnCell(Sender: TObject;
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

procedure TGE8204S1.cboDeptNMExit(Sender: TObject);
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

procedure TGE8204S1.cboAcctExit(Sender: TObject);
var
   sAnd, sAssetCls: string;
begin
   {
     if cboAcct.Items.IndexOf(cboAcct.Text) < 0 then Exit;   //20

     sAnd := '';
     CDSet1.DisableControls;
     CDSet1.Filtered := False;
     CDSet1.Filter   := '';
     CDSet1.Filtered  := True;
     CDSet1.Filtered := False;
     if (Trim(cboAcct.Text) <> '') then
     begin
       CDSet1.Filter := 'A_ACCT_CD = '''
                      + TLabel(cboAcct.Items.Objects[cboAcct.Items.IndexOf(cboAcct.Text)]).Caption
                      + '''';
       sAnd := ' and ';
     end;

     if (Trim(cboFrct.Text) <> '') then
       CDSet1.Filter := CDSet1.Filter + sAnd + 'A_MTR_FRCT_CLS = ''' + cboFrct.Text
                      + '''';
     CDSet1.Filtered := True;
     CDSet1.EnableControls;
   }

end;

procedure TGE8204S1.cboAcctKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key <> VK_RETURN then
      exit;
   //   cboAcctExit(Sender);
   //   bbt_SelectClick(nil);
end;

procedure TGE8204S1.cboAcctChange(Sender: TObject);
begin
   edtMtr.Text := '';
   edtKor.Text := '';
   edtEng.Text := '';
   bbt_SelectClick(nil);
end;

procedure TGE8204S1.edtKorKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_SelectClick(Sender);
      Key := #0;
   end
end;

procedure TGE8204S1.edtKorChange(Sender: TObject);
begin
   cboAcct.Text := '';
   edtMtr.Text := '';
   edtEng.Text := '';
end;

procedure TGE8204S1.edtEngChange(Sender: TObject);
begin
   cboAcct.Text := '';
   edtMtr.Text := '';
   edtKor.Text := '';
end;

procedure TGE8204S1.edtMtrChange(Sender: TObject);
begin
   cboAcct.Text := '';
   edtKor.Text := '';
   edtEng.Text := '';
end;

procedure TGE8204S1.edtEngKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_SelectClick(Sender);
      Key := #0;
   end
end;

procedure TGE8204S1.edtMtrKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      bbt_SelectClick(Sender);
      Key := #0;
   end
end;

procedure TGE8204S1.FormDestroy(Sender: TObject);
begin
   GE8204S0 := nil;
end;

procedure TGE8204S1.dbgdDataDblClick(Sender: TObject);
begin
   bbtSelectClick(nil);
end;

procedure TGE8204S1.dbgdDataKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      bbtSelectClick(nil);
end;

end.

