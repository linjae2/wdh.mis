unit GC9000T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   DBCtrls,
   Buttons,
   ComCtrls,
   Db,
   DBClient,
   Mask,
   variants,
   ADODB;

type
   TGC9000S = class(TForm)
      Panel1: TPanel;
      pnl_Data: TPanel;
      Panel3: TPanel;
      Label1: TLabel;
      Label3: TLabel;
      Edit1: TEdit;
      Edit2: TEdit;
      BitBtnUndo: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      BitBtnSel: TBitBtn;
      DS1: TDataSource;
      BB_Print: TBitBtn;
      CDSetReport: TADOQuery;
      CDSet1: TADOQuery;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_BLN: TIntegerField;
      CDSet1ACCT_NM: TStringField;
      CDSet1VALID: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1UPDT_DTE: TStringField;
      CDSet1UPDTPS: TStringField;
      CDSet1OLD_CD: TStringField;
      CDSet1CD_YN: TStringField;
      CDSet1LEVL: TIntegerField;
      CDSet1D_MONY_CD: TStringField;
      CDSet1C_MONY_CD: TStringField;
      CDSet1BIL_CD: TStringField;
      CDSet1SUP_ACCT_CD: TStringField;
      CDSet1IN_ACCT_YN: TStringField;
      CDSet1BS_YN: TStringField;
      CDSet1PL_YN: TStringField;
      CDSet1CFLOW_YN: TStringField;
      CDSet1TB_YN: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1BUD_AGRE_YN: TStringField;
      CDSet1VENDOR_YN: TStringField;
      CDSet1BNK_YN: TStringField;
      CDSet1ACCNO_YN: TStringField;
      CDSet1MGTNO_YN: TStringField;
      CDSet1EXC_RAT_YN: TStringField;
      CDSet1NOFX_ACCT_YN: TStringField;
      CDSet1SDTE_YN: TStringField;
      CDSet1EDTE_YN: TStringField;
      CDSet1MGTITEM1_NM: TStringField;
      CDSet1MGTITEM2_NM: TStringField;
      CDSet1MGTITEM3_NM: TStringField;
      CDSet1D_ACCT_CD: TStringField;
      CDSet1C_ACCT_CD: TStringField;
      CDSet1DPRC_YN: TStringField;
      CDSet1BUD_CALC: TStringField;
      CDSet1MSTER_CD: TStringField;
      CDSet1PASS_YN: TStringField;
      CDSet1LEASE_YN: TStringField;
      CDSet1RENT_YN: TStringField;
      CDSet1BUD_YN: TStringField;
      CDSet1BUD_ACCT_CD: TStringField;
      CDSet9: TADOQuery;
      CDSet1LuC_ACCT_CD: TStringField;
      CDSet1LuD_ACCT_CD: TStringField;
      ADOStoredProc1: TADOStoredProc;
      CDSet1LuLEVEL: TStringField;
      CDSet1ACCT1: TStringField;
      CDSet1ACCT2: TStringField;
      CDSet1ACCT3: TStringField;
      CDSet1ACCT4: TStringField;
      CDSet1ACCT5: TStringField;
      CDSet1LuMSTER_CD: TStringField;
      CDSet1FLAG: TStringField;
      pl_acc1: TPanel;
      Label10: TLabel;
      Label4: TLabel;
      Label23: TLabel;
      Label24: TLabel;
      Label13: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      DBEdit2: TDBEdit;
      DBEdit3: TDBEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      DBLookupComboBox2: TDBLookupComboBox;
      DBCheckBox1: TDBCheckBox;
      DBCheckBox8: TDBCheckBox;
      DBCheckBox14: TDBCheckBox;
      DBCheckBox2: TDBCheckBox;
      DBCheckBox3: TDBCheckBox;
      DBCheckBox4: TDBCheckBox;
      DBCheckBox5: TDBCheckBox;
      DBC_CdYn: TDBComboBox;
      DBEdit1: TDBEdit;
      pl_bud: TPanel;
      Label12: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      DBLCBox03: TDBLookupComboBox;
      DBLookupComboBox3: TDBLookupComboBox;
      DBCheckBox7: TDBCheckBox;
      pl_acc2: TPanel;
      Label2: TLabel;
      Label11: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      Label18: TLabel;
      Label8: TLabel;
      Panel4: TPanel;
      DBText1: TDBText;
      Panel5: TPanel;
      DBText2: TDBText;
      DBCheckBox9: TDBCheckBox;
      DBCheckBox10: TDBCheckBox;
      DBCheckBox11: TDBCheckBox;
      DBCheckBox12: TDBCheckBox;
      DBCheckBox13: TDBCheckBox;
      DBCheckBox15: TDBCheckBox;
      DBCheckBox16: TDBCheckBox;
      DBLCBox22: TDBLookupComboBox;
      DBLCBox221: TDBLookupComboBox;
      DBLCBox222: TDBLookupComboBox;
      DBEdit4: TDBEdit;
      DBEdit5: TDBEdit;
      DBCheckBox17: TDBCheckBox;
      DBCheckBox18: TDBCheckBox;
      DBCheckBox19: TDBCheckBox;
      DBEdit7: TDBEdit;
      Panel2: TPanel;
      DBText3: TDBText;
      Splitter1: TSplitter;
      DBCheckBox6: TDBCheckBox;
      CDSet1ACCMODIFY: TStringField;
      Panel6: TPanel;
      TreeView1: TTreeView;
    Label7: TLabel;
    DBCheckBox20: TDBCheckBox;
      procedure FormCreate(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure TreeView1Click(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
      procedure Edit1KeyPress(Sender: TObject; var Key: Char);
      procedure TreeView1Changing(Sender: TObject; Node: TTreeNode;
         var AllowChange: Boolean);
      procedure DBEdit2Exit(Sender: TObject);
      procedure DBEdit1Exit(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure DBCheckBox1Click(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtnUndoClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure BB_PrintClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DBLCBox22KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
   private
      procedure SelectAcctCd;                     // 계정코드 조회
      procedure MakeNewACCT(DataSet: TADOQuery);  // 계정코드 추가생성
      function SaveGCCACCTT: Integer;
   public
      { Public declarations }
   end;

type
   // 트리구조생성
   PAcctNode = ^TAcctNode;
   TAcctNode = record
      ACCT_CD: string;
      NEW_CD: string;
      LEVL: Integer;
   end;

var
   GC9000S: TGC9000S;
   fFlag: Boolean = False;                        // 입력수정여부

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC9000T1;

{$R *.DFM}

// 화면생성시

procedure TGC9000S.FormCreate(Sender: TObject);
var
   wExeName: string;
begin
   // 예산프로그램에서 호출되었을때 예산관련항목만 사용하도록 설정한다.
   if SameText(Self.Owner.Name, 'GC5000S') then
   begin
      pl_acc1.Enabled := not SameText(Self.Owner.Name, 'GC5000S');
      pl_acc2.Enabled := not SameText(Self.Owner.Name, 'GC5000S');
      pl_bud.Enabled := SameText(Self.Owner.Name, 'GC5000S');

      DetailEnabledChange(Self, pl_acc1, False);
      DetailEnabledChange(Self, pl_acc2, False);

      //기획경영팀인 경우만 예산관련항목 수정할수 있도록...
      DetailEnabledChange(Self, pl_bud, (s_Dept_CD = '22CA'));

   end;

   // 사용부서로 로긴할경우는 조회기능만 가능
   wExeName := Copy(Application.ExeName, Length(Application.ExeName) - 6, 3);

   if wExeName = 'GC2' then
   begin
      BitBtnNew.Visible := False;
      BitBtnDel.Visible := False;
      BitBtnUndo.Visible := False;
      BitBtnSav.Visible := False;
      pnl_Data.Enabled := False;
      TreeView1.ReadOnly := True;
   end
   else
   begin
      BitBtnNew.Visible := True;
      BitBtnDel.Visible := True;
      BitBtnUndo.Visible := True;
      BitBtnSav.Visible := True;
      pnl_Data.Enabled := True;
      TreeView1.ReadOnly := False;
   end;

   // 공통코드오픈
   with GCCmnDMS do
   begin
      //예산편성구분코드
      CDSet03.Close;
      CDSet03.Open;
      //예산배정방법코드
      CDSet20.Close;
      CDSet20.Open;
      //관리항목코드
      CDSet22.Close;
      CDSet22.Open;
      //자금코드
      CDSet23.Close;
      CDSet23.Open;
   end;

   try
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      SelectAcctCd;

   finally
      Screen.Cursor := crDefault;
   end;

   // 원무과이고 관리자일경우에만 게정추가,수정,삭제가 가능함
   if (s_DEPT_CD <> gsAC) { and (s_USERID <> gsAdmin)} then
   begin
      //TreeView1.ReadOnly := True;
  //    BitBtnNew.Visible := False;
  //    BitBtnUndo.Visible := False;
  //    BitBtnDel.Visible := False;
  //    BitBtnSav.Visible := False;
   end;
end;

// 계정코드조회

procedure TGC9000S.SelectAcctCd;
var
   AcctNodePtr: PAcctNode;
begin
   TreeView1.Tag := 0;

   // Tree에 있는 자료를 모두 Clear
   if TreeView1.Items.Count > 0 then
      TreeView1.Items.Clear;

   // 계정코드를 조회한다.
   CDSet1.Close;
   CDSet1.Open;

   if CDSet1.RecordCount = 0 then
   begin
      MessageDlg('계정코드 자료가 존재하지 않습니다. 의료정보실에 문의하십시요.',
         mtInformation, [mbOK], 0);
      Exit;
   end;

   // ClientDataSet Copy
   CDSet9.Clone(CDSet1);

   CDSet1.DisableControls;
   CDSet1.First;
   with TreeView1 do begin
      //새로운 노드를 생성
      New(AcctNodePtr);
      AcctNodePtr^.ACCT_CD := CDSet1.FieldByName('ACCT_CD').Value;
      AcctNodePtr^.LEVL    := CDSet1.FieldByName('LEVL'   ).Value;

      //노드를 붙이고 선택된 노드를 변경
      Selected := Items.AddObject(nil
          , CDSet1.FieldByName('ACCT_CD').Value + ' '
          + CDSet1.FieldByName('ACCT_NM').Value, AcctNodePtr);

      //다음번 레코드로 이동
      CDSet1.Next;

      //트리뷰를 구성한다.
      while not CDSet1.EOF do begin
         //새로운 노드를 생성
         New(AcctNodePtr);
         AcctNodePtr^.ACCT_CD := CDSet1.FieldByName('ACCT_CD').Value;
         AcctNodePtr^.LEVL    := CDSet1.FieldByName('LEVL'   ).Value;

         //노드를 붙이고 선택된 노드를 변경
         if PAcctNode(Selected.Data)^.LEVL < CDSet1.FieldByName('LEVL').Value then
         begin
            //MessageDlgTimer(CDSet1.FieldByName('ACCT_CD').AsString + ':' + CDSet1.FieldByName('ACCT_NM').AsString+':111');
            // 하위레벨에 노드추가
            Selected := Items.AddChildObject(Selected, CDSet1.FieldByName('ACCT_CD').Value + ' ' +
               CDSet1.FieldByName('ACCT_NM').Value, AcctNodePtr)
         end
         else begin
            //MessageDlgTimer(CDSet1.FieldByName('ACCT_CD').AsString + ':' + CDSet1.FieldByName('ACCT_NM').AsString+':222');
            //같은 레벨과 상위노드의 처리.
            while not (PAcctNode(Selected.Data)^.LEVL = CDSet1.FieldByName('LEVL').Value) do
            begin
               Selected := Selected.Parent;
               Selected.Expanded := False;
            end;
            Selected := Items.AddObject(Selected, CDSet1.FieldByName('ACCT_CD').Value + ' ' +
               CDSet1.FieldByName('ACCT_NM').Value, AcctNodePtr)
         end;
         CDSet1.Next;
      end;

      // 트리완성후 트리구조를 닫는다. (최초계정단계만 보이도록 하는 루틴)
      while not (TreeView1.Selected.Level = 0) do
      begin
         Selected          := Selected.Parent;
         Selected.Expanded := False;
      end;

      // 제일위의 노드를 선택되게 한다.
      TreeView1.Selected := TreeView1.TopItem;
      CDSet1.First;

      // 최초트리 구성을 완료한 후 Tag를 변경한다.
      Tag := 1;
   end;
   CDSet1.EnableControls;

   // 소트가 가능한지 테스트해보자.
   TreeView1.AlphaSort;
end;

// 조회

procedure TGC9000S.BitBtnSelClick(Sender: TObject);
var
   i: Integer;
   fAcctCD: Double;
   AllowChange: Boolean;
begin
   {
      조회를 실시할 경우 CDSet1의 커서가 바뀐다.
      따라서, 커서의 위치를 바꾸기전에 CDSet1의 상태를 체크한다.
      CDSet1의 상태를 체크하는 함수는 TreeView1Changing이다.
   }

   if not tryStrToFloat(Edit1.Text, fAcctCD) then
   begin
      if CDSet1.Locate('ACCT_NM', VarArrayOf([Edit1.Text])[0], []) then
      begin
         Edit1.Text := CDSet1.FieldByName('ACCT_CD').AsString;
      end
      else
      begin
         MessageDlgTimer('해당 계정명칭이 존재하지 않습니다.');
         Edit1.SetFocus;
         Edit1.SelectAll;
      end;
   end;

   try
      ShowWait(901);
      Application.ProcessMessages;

      TreeView1Changing(Sender, TreeView1.Selected, AllowChange);

      if AllowChange then
      begin
         with CDSet1 do
         begin
            // 계정코드를 입력한 후 조회시
            if Edit1.Text <> '' then
            begin
               //CDSet에서 Locate메소드를 이용하여 해당 레코드로 자리를 이동한다.
               if not Locate('ACCT_CD', VarArrayOf([Edit1.Text])[0], []) then
               begin
                  MessageDlgTimer('계정코드가 존재하지 않습니다.');
                  Edit1.SetFocus;
                  Edit1.SelectAll;
               end
               else
               begin
                  //레코드가 존재하면 트리에서 해당 노드를 선택노드로 바꾼다.
                  for i := 0 to TreeView1.Items.Count - 1 do
                  begin
                     if PAcctNode(TreeView1.Items[i].Data)^.ACCT_CD = FieldByName('ACCT_CD').Value then
                     begin
                        TreeView1.SetFocus;
                        TreeView1.Selected := TreeView1.Items[i];
                        Exit;
                     end;
                  end;                            // for
               end
            end
               // 계정코드없이 조회할 때
            else
            begin
               TreeView1.Selected := TreeView1.TopItem;
               TreeView1.SetFocus;
            end;                                  // else
         end;                                     // with
      end;                                        // if

   finally
      HideWait;
   end;
end;

// 저장

procedure TGC9000S.BitBtnSavClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (not CDSet1.Modified) then
      Exit;

   if CDSet1.State in [dsEdit, dsInsert] then begin
      // 예산배정방법코드가 들어올 경우 예산계정에 넣어준다.
      if CDSet1.FieldByName('BUD_CD').AsString <> '' then
         CDSet1.FieldByName('BUD_YN').AsString := 'Y'
      else
         CDSet1.FieldByName('BUD_YN').AsString := '';

      CDSet1.Post;
   end;

   try
      ShowWait(003);
      Application.ProcessMessages;

      if SaveGCCACCTT < 1 then
         Exit;

      MessageDlgTimer('저장이 완료되었습니다.');

   finally
      HideWait;
   end;

end;

function TGC9000S.SaveGCCACCTT: Integer;
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   Result := 0;

   try

      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      with CDSet1 do
      begin
         if FieldByName('FLAG').AsString = 'I' then
         begin
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' INSERT INTO GCCACCTT                                            '
               + ' SELECT                                                          '
               + ' rtrim(''' + CDSet1.FieldByName('ACCT_CD').AsString + '''), '
               + '         ' + IntToStr(CDSet1.FieldByName('ACCT_BLN').AsInteger) + ','
               + ' rtrim(''' + CDSet1.FieldByName('ACCT1').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('ACCT2').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('ACCT3').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('ACCT4').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('ACCT5').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('ACCT_NM').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('VALID').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('REGDTE').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('REG_USR').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('UPDT_DTE').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('UPDTPS').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('OLD_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('CD_YN').AsString + '''), '
               + '         ' + IntToStr(CDSet1.FieldByName('LEVL').AsInteger) + ', '
               + ' rtrim(''' + CDSet1.FieldByName('D_MONY_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('C_MONY_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BIL_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('SUP_ACCT_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('IN_ACCT_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BS_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('PL_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('CFLOW_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('TB_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BUD_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BUD_AGRE_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('VENDOR_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BNK_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('ACCNO_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('MGTNO_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('EXC_RAT_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('NOFX_ACCT_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('SDTE_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('EDTE_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('MGTITEM1_NM').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('MGTITEM2_NM').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('MGTITEM3_NM').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('D_ACCT_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('C_ACCT_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('DPRC_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BUD_CALC').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('MSTER_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('PASS_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('LEASE_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('RENT_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BUD_YN').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('BUD_ACCT_CD').AsString + '''), '
               + ' rtrim(''' + CDSet1.FieldByName('ACCMODIFY').AsString + ''') ';
            wQuery.ExecSQL;
         end
         else
            if FieldByName('FLAG').AsString = 'U' then
         begin
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' UPDATE GCCACCTT '
               + '    SET ACCT_BLN       = ' + IntToStr(CDSet1.FieldByName('ACCT_BLN').AsInteger)
               + '      , ACCT1          = rtrim(''' + CDSet1.FieldByName('ACCT1').AsString + ''') '
               + '      , ACCT2          = rtrim(''' + CDSet1.FieldByName('ACCT2').AsString + ''') '
               + '      , ACCT3          = rtrim(''' + CDSet1.FieldByName('ACCT3').AsString + ''') '
               + '      , ACCT4          = rtrim(''' + CDSet1.FieldByName('ACCT4').AsString + ''') '
               + '      , ACCT5          = rtrim(''' + CDSet1.FieldByName('ACCT5').AsString + ''') '
               + '      , ACCT_NM        = rtrim(''' + CDSet1.FieldByName('ACCT_NM').AsString + ''') '
               + '      , VALID          = rtrim(''' + CDSet1.FieldByName('VALID').AsString + ''') '
               + '      , REGDTE         = rtrim(''' + CDSet1.FieldByName('REGDTE').AsString + ''') '
               + '      , REG_USR        = rtrim(''' + CDSet1.FieldByName('REG_USR').AsString + ''') '
               + '      , UPDT_DTE       = rtrim(''' + CDSet1.FieldByName('UPDT_DTE').AsString + ''') '
               + '      , UPDTPS         = rtrim(''' + CDSet1.FieldByName('UPDTPS').AsString + ''') '
               + '      , OLD_CD         = rtrim(''' + CDSet1.FieldByName('OLD_CD').AsString + ''') '
               + '      , CD_YN          = rtrim(''' + CDSet1.FieldByName('CD_YN').AsString + ''') '
               + '      , LEVL           = ' + IntToStr(CDSet1.FieldByName('LEVL').AsInteger)
               + '      , D_MONY_CD      = rtrim(''' + CDSet1.FieldByName('D_MONY_CD').AsString + ''') '
               + '      , C_MONY_CD      = rtrim(''' + CDSet1.FieldByName('C_MONY_CD').AsString + ''') '
               + '      , BIL_CD         = rtrim(''' + CDSet1.FieldByName('BIL_CD').AsString + ''') '
               + '      , SUP_ACCT_CD    = rtrim(''' + CDSet1.FieldByName('SUP_ACCT_CD').AsString + ''') '
               + '      , IN_ACCT_YN     = rtrim(''' + CDSet1.FieldByName('IN_ACCT_YN').AsString + ''') '
               + '      , BS_YN          = rtrim(''' + CDSet1.FieldByName('BS_YN').AsString + ''') '
               + '      , PL_YN          = rtrim(''' + CDSet1.FieldByName('PL_YN').AsString + ''') '
               + '      , CFLOW_YN       = rtrim(''' + CDSet1.FieldByName('CFLOW_YN').AsString + ''') '
               + '      , TB_YN          = rtrim(''' + CDSet1.FieldByName('TB_YN').AsString + ''') '
               + '      , BUD_CD         = rtrim(''' + CDSet1.FieldByName('BUD_CD').AsString + ''') '
               + '      , BUD_AGRE_YN    = rtrim(''' + CDSet1.FieldByName('BUD_AGRE_YN').AsString + ''') '
               + '      , VENDOR_YN      = rtrim(''' + CDSet1.FieldByName('VENDOR_YN').AsString + ''') '
               + '      , BNK_YN         = rtrim(''' + CDSet1.FieldByName('BNK_YN').AsString + ''') '
               + '      , ACCNO_YN       = rtrim(''' + CDSet1.FieldByName('ACCNO_YN').AsString + ''') '
               + '      , MGTNO_YN       = rtrim(''' + CDSet1.FieldByName('MGTNO_YN').AsString + ''') '
               + '      , EXC_RAT_YN     = rtrim(''' + CDSet1.FieldByName('EXC_RAT_YN').AsString + ''') '
               + '      , NOFX_ACCT_YN   = rtrim(''' + CDSet1.FieldByName('NOFX_ACCT_YN').AsString + ''') '
               + '      , SDTE_YN        = rtrim(''' + CDSet1.FieldByName('SDTE_YN').AsString + ''') '
               + '      , EDTE_YN        = rtrim(''' + CDSet1.FieldByName('EDTE_YN').AsString + ''') '
               + '      , MGTITEM1_NM    = rtrim(''' + CDSet1.FieldByName('MGTITEM1_NM').AsString + ''') '
               + '      , MGTITEM2_NM    = rtrim(''' + CDSet1.FieldByName('MGTITEM2_NM').AsString + ''') '
               + '      , MGTITEM3_NM    = rtrim(''' + CDSet1.FieldByName('MGTITEM3_NM').AsString + ''') '
               + '      , D_ACCT_CD      = rtrim(''' + CDSet1.FieldByName('D_ACCT_CD').AsString + ''') '
               + '      , C_ACCT_CD      = rtrim(''' + CDSet1.FieldByName('C_ACCT_CD').AsString + ''') '
               + '      , DPRC_YN        = rtrim(''' + CDSet1.FieldByName('DPRC_YN').AsString + ''') '
               + '      , BUD_CALC       = rtrim(''' + CDSet1.FieldByName('BUD_CALC').AsString + ''') '
               + '      , MSTER_CD       = rtrim(''' + CDSet1.FieldByName('MSTER_CD').AsString + ''') '
               + '      , PASS_YN        = rtrim(''' + CDSet1.FieldByName('PASS_YN').AsString + ''') '
               + '      , LEASE_YN       = rtrim(''' + CDSet1.FieldByName('LEASE_YN').AsString + ''') '
               + '      , RENT_YN        = rtrim(''' + CDSet1.FieldByName('RENT_YN').AsString + ''') '
               + '      , BUD_YN         = rtrim(''' + CDSet1.FieldByName('BUD_YN').AsString + ''') '
               + '      , BUD_ACCT_CD    = rtrim(''' + CDSet1.FieldByName('BUD_ACCT_CD').AsString + ''') '
               + '      , ACCMODIFY      = rtrim(''' + CDSet1.FieldByName('ACCMODIFY').AsString + ''') '
               + '  WHERE ACCT_CD        = rtrim(''' + CDSet1.FieldByName('ACCT_CD').AsString + ''') ';
            wQuery.ExecSQL;
         end;
      end;

      // 계정추가시 GCCACCTT_CON작업(04.04.07)-JJY
      if CDSet1.FieldByName('FLAG').AsString = 'I' then
      begin
         ADOStoredProc1.Close;
         ADOStoredProc1.ProcedureName := 'SP_GCCACCTT';
         ADOStoredProc1.ExecProc;
         ADOStoredProc1.Close;
      end;

      // 예산배정방법코드가 들어올 경우 예산계정에 넣어준다.
      if CDSet1.FieldByName('BUD_CD').AsString <> '' then
      begin
         with wQuery do
         begin
            Close;
            Sql.Clear;
            SQL.Text := 'SELECT * FROM GCBGACCT WHERE ACCT_CD = ''' + CDSet1.FieldByName('ACCT_CD').AsString + ''' ';
            Open;

            if RecordCount > 0 then
            begin
               Sql.Clear;
               SQL.Text := 'UPDATE GCBGACCT '
                  + '   SET BUD_ACCT_CD = ''' + CDSet1.FieldByName('BUD_CD').AsString + ''' '
                  + ' WHERE ACCT_CD     = ''' + CDSet1.FieldByName('ACCT_CD').AsString + ''' ';
               ExecSql;
            end
            else
            begin
               Sql.Clear;
               SQL.Text := 'INSERT INTO GCBGACCT     '
                  + ' ( ACCT_CD, BUD_ACCT_CD) '
                  + ' VALUES                  '
                  + ' ( ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''  '
                  + ' , ''' + CDSet1.FieldByName('BUD_CD').AsString + ''') ';
               ExecSql;
            end;
            Close;
         end;
      end;

   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   Result := 1;
end;

// 트리에서 특정노드를 클릭시

procedure TGC9000S.TreeView1Click(Sender: TObject);
var
   AllowChange: Boolean;
begin
   TreeView1Changing(Sender, TreeView1.Selected, AllowChange);
   if AllowChange then
   begin
      //노드를 선택시 해당 위치로 커서 이동
      CDSet1.Locate('ACCT_CD', VarArrayOf([PAcctNode(TreeView1.Selected.Data)^.ACCT_CD])[0], []);
   end;
end;

// 추가

procedure TGC9000S.BitBtnNewClick(Sender: TObject);
var
   AcctNodePtr: PAcctNode;
begin
   if not CDSet1.Active then
      Exit;

   {새로운 계정을 추가하는 루틴이다.
   새로운 계정을 추가하기 위해서는 트리의 갱신과, CDSet의 갱신이 모두 필요하다.
   먼저 트리에 노드를 추가하고, CDSet에 필요한 정보를 덧붙인다.}

   // 1.TreeNode의 추가.
   if TreeView1.Selected.Level = 0 then
   begin
      MessageDlgTimer('계정분류에는 추가하실 수 없습니다.');
      Exit;
   end;

   // 트리에 노드 추가
   New(AcctNodePtr);
   AcctNodePtr^.ACCT_CD := '';                    //계정코드
   AcctNodePtr^.NEW_CD := '';                     //신코드

   //버튼을 누르고 난 후 다시 트리로 포커스를 이동한다.
   SetFocus;

   with TreeView1 do
   begin
      // 최하위레벨이 5레벨이므로 5레벨보다 큰 레벨은 하위레벨을 추가할 수 있다.
      if Selected.Level < 5 then
      begin
         case MessageDlg('하위 계정을 추가하시겠습니까?' + Chr(13) +
            '(Yes):하위레벨에 추가, (No):같은레벨에 추가',
            mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
            //하위 레벨로 추가
            mrYes:
               begin
                  if Selected.Count = 0 then
                  begin
                     MessageDlgTimer('현 계정은 더이상 입력계정이 아닙니다.');
                     CDSet1.Edit;
                     CDSet1.FieldByName('IN_ACCT_YN').Value := 'N';
                     CDset1.Post;
                  end;
                  AcctNodePtr^.LEVL := PAcctNode(Selected.Data)^.LEVL + 1;
                  Selected := Items.AddChildObject(Selected, '하위레벨', AcctNodePtr);
               end;

            //같은 레벨로 추가
            mrNo:
               begin
                  AcctNodePtr^.LEVL := PAcctNode(Selected.Data)^.LEVL;
                  Selected := Items.AddObject(Selected, '같은레벨', AcctNodePtr);
               end;

            //추가 취소 및 메모리 해제
            mrCancel:
               begin
                  FreeMem(AcctNodePtr);
                  Exit;
               end;
         end
      end
         // 최하위레벨이 5레벨이면 동일레벨만 추가가능.
      else
      begin
         case MessageDlg('계정을 추가하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
            //같은 레벨로 추가
            mrYes:
               begin
                  AcctNodePtr^.LEVL := PAcctNode(Selected.Data)^.LEVL;
                  Selected := Items.AddObject(Selected, '하위레벨', AcctNodePtr);
               end;
            //추가 취소 및 메모리 해제
            mrNo:
               begin
                  FreeMem(AcctNodePtr);
                  Exit;
               end;
         end;
      end;
   end;

   // 데이타셋 데이타생성
   MakeNewACCT(CDSet1);
   DBEdit2.SetFocus;
end;

//노드를 선택시 해당 위치로 커서 이동

procedure TGC9000S.TreeView1Change(Sender: TObject; Node: TTreeNode);
begin
   if TreeView1.Tag > 0 then
      CDSet1.Locate('ACCT_CD', VarArrayOf([PAcctNode(TreeView1.Selected.Data)^.ACCT_CD])[0], []);
end;

// 신계정코드를 치면 조회로 간다.

procedure TGC9000S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      BitBtnSelClick(nil);
end;

// 트리의 노드값이 변경될 때

procedure TGC9000S.TreeView1Changing(Sender: TObject; Node: TTreeNode;
   var AllowChange: Boolean);
begin
   AllowChange := True;

   //편집상태이면 Post를 할 것인지 확인.
   if (CDSet1.State in [dsEdit, dsInsert]) then
   begin
      {
      편집시 계정코드는 손을 대지 못하게 한다.
      계정코드가 입력되지 않았을 경우,
      1.입력을 취소.
      2.재입력 실시. 트리의 포커스를 움직이면 안된다.
      }
      //계정코드와 게정과목이 모두 Null이 아니어야 한다.
      if (DBEdit1.Text <> '') and (DBEdit2.Text <> '') then
      begin
         case MessageDlg('작업내역을 반영하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
            mrYes: CDSet1.Post;
            mrNo: CDSet1.Cancel;
            // 새로운 노드로 이동을 막는다.
            mrCancel: AllowChange := False;
         end
      end
      else
      begin
         MessageDlgTimer('계정이름과 코드를 입력하십시요.');
         // 새로운 노드로 이동을 막는다.
         AllowChange := False;
         DBEdit2.SetFocus;
      end;
   end;
end;

// 새로운 트리 생성

procedure TGC9000S.MakeNewACCT(DataSet: TADOQuery);
begin
   //상위게정의 값을 복사하기 위해 데이터셋의 커서을 복사한다.
   CDSet9.Clone(DataSet);

   //상위계정으로 이동.
   if TreeView1.Selected.Level > 0 then
      CDSet9.Locate('ACCT_CD', VarArrayOf([PAcctNode(TreeView1.Selected.Parent.Data)^.ACCT_CD])[0], [])
   else begin
      MessageDlgTimer('최상위계정에는 입력할 수 없습니다.');
      TreeView1.Items.Delete(TreeView1.Selected);
   end;

   //상위계정의 자료구조를 복사한다.
   with DataSet do begin
      fFlag := True;
      Append;
      // 저장방법 수정 (2004-09-08)
      FieldByName('FLAG').AsString := 'I';
      //상위계정을 세팅.
      FieldByName('ACCT_BLN').Value := CDSet9.FieldByName('ACCT_BLN').Value;
      FieldByName('SUP_ACCT_CD').Value := CDSet9.FieldByName('ACCT_CD').Value;
      //레벨세팅. 레벨 := 상위레벨 + 1;
      FieldByName('LEVL').Value := CDSet9.FieldByName('LEVL').AsInteger + 1;
      //입력게정,미정산계정여부, 하위계정이 없으므로 입력계정으로 세팅.
      FieldByName('IN_ACCT_YN').Value := 'Y';
      FieldByName('NOFX_ACCT_YN').Value := 'N';
      //대차대조표,손익계산서,현금흐름표,시산표여부에 관한 정보는 상위계정과 같게 세팅
      FieldByName('BS_YN').Value := CDSet9.FieldByName('BS_YN').Value;
      FieldByName('PL_YN').Value := CDSet9.FieldByName('PL_YN').Value;
      FieldByName('CFLOW_YN').Value := CDSet9.FieldByName('CFLOW_YN').Value;
      FieldByName('TB_YN').Value := CDSet9.FieldByName('TB_YN').Value;
      // 입력자
      FieldByName('REG_USR').Value := gUserID;
      FieldByName('ACCMODIFY').Value := 'N';
   end;
end;

//계정명칭을 입력하고 EditBox에서 벗어날때.

procedure TGC9000S.DBEdit2Exit(Sender: TObject);
begin
   {
   if (CDSet1.State = dsInsert) then
   begin
      if CDSet9.Locate('ACCT_NM', VarArrayOf([DBEdit2.Text])[0], []) then
      begin
         MessageDlgTimer('같은 계정명칭이 존재합니다.');
         CDSet1.FieldByName('ACCT_NM').Value := '';
         DBEdit2.SetFocus;
         Exit;
      end;
   end;
   }

   // 트리의 노드에 계정코드와 계정명을 뿌린다.
   if CDSet1.State in [dsEdit, dsInsert] then begin
      if (DBEdit1.Text <> '') and (DBEdit2.Text <> '') then
         TreeView1.Selected.Text := DBEdit1.Text + ' ' + DBEdit2.Text;
   end;
end;

//계정코드를 입력하고 EditBox에서 벗어날 때.

procedure TGC9000S.DBEdit1Exit(Sender: TObject);
begin
   if (CDSet1.State = dsInsert) then
   begin
      if CDSet9.Locate('ACCT_CD', VarArrayOf([DBEdit1.Text])[0], []) then
      begin
         MessageDlgTimer('같은 계정코드가 존재합니다.');
         CDSet1.FieldByName('ACCT_CD').Value := '';
         DBEdit1.SetFocus;
         Exit;
      end;
   end;

   // 트리의 계정코드 저장
   if CDSet1.State in [dsEdit, dsInsert] then
   begin
      PAcctNode(TreeView1.Selected.Data)^.ACCT_CD := DBEdit1.Text;

      if (DBEdit1.Text <> '') and (DBEdit2.Text <> '') then
         TreeView1.Selected.Text := DBEdit1.Text + ' ' + DBEdit2.Text;
   end;
end;

// 닫기

procedure TGC9000S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 입력계정여부 클릭시

procedure TGC9000S.DBCheckBox1Click(Sender: TObject);
begin
     // TreeView Click시 내용을 제대로 안가져와서 수정함 (2004-09-07)
     if CDSet1.State = dsBrowse then
        Exit;

     if TreeView1.Tag > 0 then begin
        if CDSet1.FieldByName('ACCT_CD').AsString <> Copy(TreeView1.Selected.Text, 1, Pos(' ', TreeView1.Selected.Text) - 1) then
           Exit;

        if (TreeView1.Selected.Count > 0) then begin
           if DBCheckBox1.Checked then begin
              MessageDlgTimer('하위계정이 존재합니다.');
              DBCheckBox1.Checked := False;
           end;
        end
        else
            DBCheckBox1.Checked := True;
     end;
end;

// 취소
procedure TGC9000S.BitBtnUndoClick(Sender: TObject);
begin
   if CDSet1.Modified then
   begin
      if MessageDlg('변경사항을 취소하시겠습니까 ?', mtInformation,
         [mbOK, mbCancel], 0) = mrOK then
      begin
         CDSet1.Cancel;

         // 입력된 노드가 있을때는 삭제해준다. (04.04.08)
         if fFlag then
         begin
            TreeView1.Items.Delete(TreeView1.Selected);
            fFlag := False;
         end;

         if TreeView1.Tag > 0 then
            CDSet1.Locate('ACCT_CD', VarArrayOf([PAcctNode(TreeView1.Selected.Data)^.ACCT_CD])[0], []);
      end
      else
   end
   else
      MessageDlg('변경사항이 없습니다.', mtInformation, [mbOK], 0);
end;

// 삭제

procedure TGC9000S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if TreeView1.Selected.HasChildren then
   begin
      MessageDlgTimer('하위계정이 존재합니다. 하위계정을 먼저 삭제하십시요.');
      Exit;
   end;

   if MessageDlg('선택하신 계정코드를 삭제하시겠습니까 ?', mtInformation, [mbOK, mbCancel], 0) = mrCancel then
      Exit;

   try
      ShowWait(008);
      Application.ProcessMessages;

      // 기존자료 삭제시
      if CDSet1.FieldByName('FLAG').AsString <> 'I' then
      begin
         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         wQuery.SQL.Clear;
         wQuery.SQL.Text := 'DELETE FROM GCCACCTT where ACCT_CD = rtrim(''' + CDSet1.FieldByName('ACCT_CD').AsString + ''')';
         wQuery.ExecSQL;

         // 예산계정코드도 같이 삭제해준다.. 04.06.16
         wQuery.SQL.Clear;
         wQuery.SQL.Text := 'DELETE FROM GCBGACCT WHERE ACCT_CD = rtrim(''' + CDSet1.FieldByName('ACCT_CD').AsString + ''') ';
         wQuery.ExecSQL;

         // 계정삭제시 GCCACCTT_CON작업(04.04.07)-JJY
         ADOStoredProc1.Close;
         ADOStoredProc1.ProcedureName := 'SP_GCCACCTT';
         ADOStoredProc1.ExecProc;
         ADOStoredProc1.Close;

         wRc := commit_work(wQuery);
         wQuery.Destroy;
      end;

   except
      on E: Exception do
      begin
         HideWait;
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   HideWait;

   CDSet1.Delete;
   TreeView1.Items.Delete(TreeView1.Selected);
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 화면닫기

procedure TGC9000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   // 공통코드오픈
   with GCCmnDMS do
   begin
      //예산편성구분코드
      CDSet03.Close;
      //예산배정방법코드
      CDSet20.Close;
      //관리항목코드
      CDSet22.Close;
      //자금코드
      CDSet23.Close;
   end;
   Action := caFree;
   GC9000S := nil;
end;

// Back Key Down

procedure TGC9000S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      //    TDBLookupComboBox(Sender).KeyValue := '';
      if CDSet1.State = dsBrowse then
         CDSet1.Edit;
      CDSet1.FieldByName(TDBLookUpComboBox(Sender).DataField).AsString := '';
   end;
end;

// 화면닫기시 쿼리저장.

procedure TGC9000S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if s_DEPT_CD <> gsAC then
      exit;
   // 사용부서일 경우 체크안함.
   if Copy(Application.ExeName, Length(Application.ExeName) - 6, 3) = 'GC2' then
      Exit;

   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes: BitBtnSavClick(nil);
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 출력

procedure TGC9000S.BB_PrintClick(Sender: TObject);
begin
   try
      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         Exit;

      ShowWait(005);
      Application.ProcessMessages;
      GC9000S1 := TGC9000S1.Create(Application);
      CDSetReport.Active := False;
      CDSetReport.Active := True;
      GC9000S1.QuickRep1.Preview;

   finally
      HideWait();
      GC9000S1 := nil;
      GC9000S1.Free;
   end;
end;

// 저장하기 전 처리

procedure TGC9000S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then begin
      CDSet1.FieldByName('REGDTE').AsString := gSysDate;
      CDSet1.FieldByName('REG_USR').AsString := gUserID;
   end
   else begin
      CDSet1.FieldByName('UPDTPS').AsString := gUserID;
      CDSet1.FieldByName('UPDT_DTE').AsString := gSysDate;
   end;

   if CDSet1.FieldByName('ACCT_CD').AsString = EmptyStr then begin
      MessageDlg('계정코드를 입력하십시오.', mtInformation, [mbOK], 0);
      DBEdit1.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('ACCT_NM').AsString = EmptyStr then begin
      MessageDlg('계정명칭을 입력하십시오.', mtInformation, [mbOK], 0);
      DBEdit2.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('CD_YN').AsString = EmptyStr then begin
      MessageDlg('차대구분을 입력하십시오.', mtInformation, [mbOK], 0);
      DBC_CdYn.SetFocus;
      Abort;
   end;
end;

procedure TGC9000S.DBLCBox22KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab)
   else
      if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if CDSet1.State = dsBrowse then
         CDSet1.Edit;
      CDSet1.FieldByName(TDBLookupComboBox(Sender).DataField).AsString := '';
   end;
end;

procedure TGC9000S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByname('FLAG').AsString := 'U';
end;

end.
