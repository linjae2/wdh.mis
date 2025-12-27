{==============================================================================
   화일이름 : GE6313T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 출력관리 부서별 약품 사용현황 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
  사용테이블: 물품기본정보 --- 제조회사(+)
                               거래처정보(+)
                               자산관리부재고원장
삭제:ge1_sel_CCDEPART_02
 ==============================================================================}
unit GE8201T0;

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
   ComCtrls,
   Buttons,
   Dialogs,
   ADODB;

type
   TGE8201S0 = class(TForm)
      Panel1: TPanel;
      pc_Mulpum: TPageControl;
      TabSheet1: TTabSheet;
      Label1: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label13: TLabel;
      TabSheet2: TTabSheet;
      Label14: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label21: TLabel;
      Label22: TLabel;
      Label24: TLabel;
      Label25: TLabel;
      Label26: TLabel;
      Label27: TLabel;
      Label28: TLabel;
      Label29: TLabel;
      Label31: TLabel;
      Label32: TLabel;
      Label33: TLabel;
      Label34: TLabel;
      Label35: TLabel;
      Label36: TLabel;
      Label37: TLabel;
      Label38: TLabel;
      Label39: TLabel;
      Label40: TLabel;
      Label41: TLabel;
      Panel2: TPanel;
      bbt_Exit: TBitBtn;
      DBGrid1: TDBGrid;
      bbt_Query: TBitBtn;
      DBEdit1: TDBEdit;
      DBEdit2: TDBEdit;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit6: TDBEdit;
      DBEdit7: TDBEdit;
      DBEdit8: TDBEdit;
      DBEdit9: TDBEdit;
      DBEdit10: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit14: TDBEdit;
      DBEdit15: TDBEdit;
      DBEdit16: TDBEdit;
      DBEdit17: TDBEdit;
      DBEdit18: TDBEdit;
      DBEdit19: TDBEdit;
      DBEdit20: TDBEdit;
      DBEdit22: TDBEdit;
      DBEdit23: TDBEdit;
      DBEdit24: TDBEdit;
      DBEdit26: TDBEdit;
      DBEdit27: TDBEdit;
      DBEdit28: TDBEdit;
      DBEdit31: TDBEdit;
      DBEdit32: TDBEdit;
      DBEdit33: TDBEdit;
      DBEdit34: TDBEdit;
      DBEdit35: TDBEdit;
      DBEdit36: TDBEdit;
      DBEdit37: TDBEdit;
      DBEdit40: TDBEdit;
      DBEdit41: TDBEdit;
      DS1: TDataSource;
      DS2: TDataSource;
      Edit1: TEdit;
      Edit2: TEdit;
      Edit3: TEdit;
      Edit4: TEdit;
      DS3: TDataSource;
      Label43: TLabel;
      Shape1: TShape;
      Label2: TLabel;
      Panel3: TPanel;
      DBRadioGroup1: TDBRadioGroup;
      Panel4: TPanel;
      DBRadioGroup2: TDBRadioGroup;
      Label5: TLabel;
      Label42: TLabel;
      cboAcct: TComboBox;
      cboFrct: TComboBox;
      edtOut: TEdit;
      stxOut: TStaticText;
      Label23: TLabel;
      edtKor: TEdit;
      edtMtr: TEdit;
      edtEng: TEdit;
      Bevel1: TBevel;
      Splitter1: TSplitter;
      Memo1: TMemo;
      spdKor: TSpeedButton;
      spdEng: TSpeedButton;
      bbtSelect: TBitBtn;
      DBText1: TDBText;
      Label30: TLabel;
      Combx_AsstCls: TComboBox;
      Label44: TLabel;
      Label45: TLabel;
      CDSet1: TADOQuery;
      CDSet1A_ASSET_CLS: TStringField;
      CDSet1A_MTR_CD: TStringField;
      CDSet1A_MTR_SUBCD: TStringField;
      CDSet1A_MGT_DEPT: TStringField;
      CDSet1A_ACCT_CD: TStringField;
      CDSet1A_MTR_FRCT_CLS: TStringField;
      CDSet1A_EDI_NO: TStringField;
      CDSet1A_INS_CLS: TStringField;
      CDSet1A_FEECD: TStringField;
      CDSet1A_SUGA_DTE: TStringField;
      CDSet1A_FRM_CLS: TStringField;
      CDSet1A_DRUG_CLS: TStringField;
      CDSet1A_VENDOR_CD: TStringField;
      CDSet1A_MAKER_CD: TStringField;
      CDSet1A_MTR_NM_KOR: TStringField;
      CDSet1A_MTR_NM_ENG2: TStringField;
      CDSet1A_MTR_NM_ENG1: TStringField;
      CDSet1A_SZ: TStringField;
      CDSet1A_UNT: TStringField;
      CDSet1A_CASE_UNT: TStringField;
      CDSet1A_CONV_QTY: TBCDField;
      CDSet1A_LST_PRC: TBCDField;
      CDSet1A_PRC_CONT_YN: TStringField;
      CDSet1A_INP_LIST_CD: TStringField;
      CDSet1A_SELF_PROD_CD: TStringField;
      CDSet1A_PUBL_EFT: TStringField;
      CDSet1A_SNUH_EFT: TStringField;
      CDSet1A_USE_DEPT_STCK_FLG: TStringField;
      CDSet1A_MGT_CLS: TStringField;
      CDSet1B_MAKER_NM: TStringField;
      CDSet1C_VENDOR_NM: TStringField;
      CDSet1D_MON_AVR_USE: TBCDField;
      CDSet1D_PROT_STCK: TBCDField;
      CDSet1D_SOME_STCK: TBCDField;
      CDSet1USE_UNT: TStringField;
      CDSet1USE_CONV_QTY: TBCDField;
      CDSet1AFTER_MTR_YN: TStringField;
      CDSet1CaAssetNm: TStringField;
      CDSet2: TADOQuery;
      CDSet3: TADOQuery;
      CDSet1lupInsNm: TStringField;
      CDSet1lupMgtNm: TStringField;
      CDSet1lupFrmNm: TStringField;
      CDSet1lupDrugNm: TStringField;
      CDSet1lupSnuhNm: TStringField;
      CDSet1lupPublNm: TStringField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSet33AfterOpen(DataSet: TDataSet);
      procedure bbt_QueryClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure cboAcctClick(Sender: TObject);
      procedure cboAcctKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure spdKorClick(Sender: TObject);
      procedure bbtSelectClick(Sender: TObject);
      procedure edtOutChange(Sender: TObject);
      procedure edtOutExit(Sender: TObject);
      procedure edtMtrEnter(Sender: TObject);
      procedure edtKorEnter(Sender: TObject);
      procedure edtEngEnter(Sender: TObject);
      procedure edtMtrKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure Combx_AsstClsExit(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
      slMarkItem: TStringList;
      hCallForm: THandle;
   end;

var
   GE8201S0: TGE8201S0;

implementation

uses
   DBT1,
   DBT0,
   GEFunc,
   GEgValue,
   MAIN,
   DBT3;

{$R *.DFM}

procedure TGE8201S0.FormCreate(Sender: TObject);
begin
   edtOut.Text := GetDept(s_UserId);
   stxOut.Caption := GetDeptNm(edtOut.Text);
   edtOutExit(sender);                            //2004-09-07
   slMarkItem := TStringList.Create;
   DBGrid1.Columns[5].Visible := False;
end;

procedure TGE8201S0.FormActivate(Sender: TObject);
begin
   slMarkItem.Clear;

   with DM0 do
      begin
         with CDS158 do
            if not (Active) then
               begin
                  Parameters.ParamByName('I_CODEGUBN').Value := '158';
                  Open;
               end;
         with CDS160 do
            if not (Active) then
               begin
                  Parameters.ParamByName('I_CODEGUBN').Value := '160';
                  Open;
               end;
         with CDS165 do
            if not (Active) then
               begin
                  Parameters.ParamByName('I_CODEGUBN').Value := '165';
                  Open;
               end;
         with CDS172 do
            if not (Active) then
               begin
                  Parameters.ParamByName('I_CODEGUBN').Value := '172';
                  Open;
               end;
         with CDS173 do
            if not (Active) then
               begin
                  Parameters.ParamByName('I_CODEGUBN').Value := '173';
                  Open;
               end;
         with CDS179 do
            if not (Active) then
               begin
                  Parameters.ParamByName('I_CODEGUBN').Value := '179';
                  Open;
               end;
      end;
end;

procedure TGE8201S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8201S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   with DM0 do
      begin
         CDS158.Close;
         CDS160.Close;
         CDS165.Close;
         CDS172.Close;
         CDS173.Close;
         CDS179.Close;
      end;

   slMarkItem.Free;
   Action := caFree;
   GE8201S0 := nil;
end;

procedure TGE8201S0.CDSet33AfterOpen(DataSet: TDataSet);
begin
   Edit1.Clear;
   Edit2.Clear;
   Edit3.Clear;
   Edit4.Clear;
   with CDSet3 do
      begin
         if (RecordCount <= 0) then
            Exit;
         Edit1.Text := FieldByName('B_MAKER_NM').AsString;
         Next;
         Edit2.Text := FieldByName('B_MAKER_NM').AsString;
         Next;
         Edit3.Text := FieldByName('B_MAKER_NM').AsString;
         Next;
         Edit4.Text := FieldByName('B_MAKER_NM').AsString;
      end;
end;

procedure TGE8201S0.bbt_QueryClick(Sender: TObject);
var
   sAssetCls: string;

begin
   ShowWait(1);
   Application.ProcessMessages;

   if Combx_AsstCls.Text = '재고자산' then
      sAssetCls := '1'
   else
      if Combx_AsstCls.Text = '고정자산' then
      sAssetCls := '2'
   else
      if Combx_AsstCls.Text = '부외자산' then
      sAssetCls := '3'
   else
      if Combx_AsstCls.Text = '직접비용' then
      sAssetCls := '4';

   CDSet1.Active := False;
   Screen.Cursor := crHourGlass;
   CDSet1.SQL.Clear;
   CDSet1.SQL.Text := ' SELECT A.ASSET_CLS                 A_ASSET_CLS          ,'
      + '        A.MTR_CD                    A_MTR_CD             ,'
      + '        A.MTR_SUBCD                 A_MTR_SUBCD          ,'
      + '        A.MGT_DEPT                  A_MGT_DEPT           ,'
      + '        A.ACCT_CD                   A_ACCT_CD            ,'
      + '        A.MTR_FRCT_CLS              A_MTR_FRCT_CLS       ,'
      + '        A.EDI_NO                    A_EDI_NO             ,'
      + '        A.INS_CLS                   A_INS_CLS            ,'
      + '        A.FEECD                     A_FEECD              ,'
      + '        A.SUGA_DTE                  A_SUGA_DTE           ,'
      + '        A.FRM_CLS                   A_FRM_CLS            ,'
      + '        A.DRUG_CLS                  A_DRUG_CLS           ,'
      + '        A.VENDOR_CD                 A_VENDOR_CD          ,'
      + '        A.MAKER_CD                  A_MAKER_CD           ,'
      + '        A.MTR_NM_KOR                A_MTR_NM_KOR         ,'
      + '        A.MTR_NM_ENG2               A_MTR_NM_ENG2        ,'
      + '        A.MTR_NM_ENG1               A_MTR_NM_ENG1        ,'
      + '        A.SZ                        A_SZ                 ,'
      + '        A.UNT                       A_UNT                ,'
      + '        A.CASE_UNT                  A_CASE_UNT           ,'
      + '        isnull(A.CONV_QTY, 0)       A_CONV_QTY           ,'
      + '        isnull(A.LST_PRC , 0)       A_LST_PRC            ,'
      + '        A.PRC_CONT_YN               A_PRC_CONT_YN        ,'
      + '        A.INP_LIST_CD               A_INP_LIST_CD        ,'
      + '        A.SELF_PROD_CD              A_SELF_PROD_CD       ,'
      + '        A.PUBL_EFT                  A_PUBL_EFT           ,'
      + '        A.SNUH_EFT                  A_SNUH_EFT           ,'
      + '        A.USE_DEPT_STCK_FLG         A_USE_DEPT_STCK_FLG  ,'
      + '        A.MGT_CLS                   A_MGT_CLS            ,'
      + '        B.MAKER_NM                  B_MAKER_NM           ,'
      + '        C.VENDOR_NM                 C_VENDOR_NM          ,'
      + '        isnull(D.MON_AVR_USE, 0)    D_MON_AVR_USE        ,'
      + '        isnull(D.PROT_STCK  , 0)    D_PROT_STCK          ,'
      + '        isnull(D.SOME_STCK  , 0)    D_SOME_STCK          ,'
      + '        D.USE_UNT                   USE_UNT              ,'
      + '        isnull(D.USE_CONV_QTY,1)    USE_CONV_QTY         ,'
      + '        A.AFTER_MTR_YN              AFTER_MTR_YN          '
      + ' FROM    GEMTCDIT A                                       '
      + '        ,GEMANCOT B                                       '
      + '        ,GEVNDIFT C                                       '
      + '        ,GEMDPSRT D                                       '
      + ' WHERE   B.MAKER_CD           =* A.MAKER_CD               '
      + ' AND     C.VENDOR_CD          =* A.VENDOR_CD              '
      + ' AND     D.ASSET_CLS          =  A.ASSET_CLS              '
      + ' AND     D.MTR_CD             =  A.MTR_CD                 '
      + ' AND     D.MTR_SUBCD          =  A.MTR_SUBCD              '
      + ' AND     A.BUY_REQ_YN         =  ''Y''                    '
      + ' AND     A.MGT_DEPT           =  :I_MGT_DEPT              '
      + ' AND     A.ASSET_CLS          =  :I_ASSET_CLS             '
      + ' AND     A.MTR_CD             like :I_MTR_CD              '
      + ' AND     lower(A.MTR_NM_KOR)  like ''%'' + lower(rtrim(''' + LowerCase(Trim(edtKor.Text)) + ''')) + ''%''          ';
   if Trim(edtEng.Text) <> '' then
      CDSet1.SQL.Text := CDSet1.SQL.Text
         + ' AND     lower(A.MTR_NM_ENG2) like lower(rtrim(''' + lowerCase(edtEng.Text) + ''')) || ''%''         ';

   if Trim(edtKor.Text) <> '' then
      CDSet1.SQL.Add(' order by A.MTR_NM_KOR, A.MTR_CD')
   else
      if Trim(edtEng.Text) <> '' then
      CDSet1.SQL.Add(' order by A.MTR_NM_ENG2, A.MTR_CD')
   else
      CDSet1.SQL.Add(' order by A.ASSET_CLS, A.MTR_CD');

   with CDSet1.Parameters do
      begin
         ParamByName('I_MGT_DEPT').Value := edtOut.Text;
         ParamByName('I_ASSET_CLS').Value := sAssetCls;
         if Trim(edtMtr.Text) = '' then
            ParamByName('I_MTR_CD').Value := '%'
         else
            ParamByName('I_MTR_CD').Value := Trim(edtMtr.Text);
      end;

   CDSet1.Active := True;
   HideWait();
   Screen.Cursor := crDefault;
end;

procedure TGE8201S0.cboAcctClick(Sender: TObject);
var
   sAnd: string;
begin
   sAnd := '';
   CDSet1.DisableControls;
   CDSet1.Filtered := False;
   CDSet1.Filter := '';
   CDSet1.Filtered := True;
   CDSet1.Filtered := False;
   if (cboAcct.Text <> '') then
      begin
         CDSet1.Filter := 'A_ACCT_CD = ''' + TLabel(cboACCT.Items.Objects[cboAcct.Items.IndexOf(cboAcct.Text)]).Caption + '''';
         //2004-09-07 Memo1.Lines.Strings[cboAcct.Items.IndexOf(cboAcct.Text)] + '''';
         sAnd := ' and ';
      end;
   if (cboFrct.Text <> '') then
      CDSet1.Filter := CDSet1.Filter + sAnd + 'A_MTR_FRCT_CLS = ''' + cboFrct.Text + '''';

   CDSet1.Filtered := True;
   CDSet1.EnableControls;
end;

procedure TGE8201S0.cboAcctKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Return) then
      cboAcctClick(Sender);
end;

procedure TGE8201S0.DBGrid1TitleClick(Column: TColumn);
begin
   if CDSet1.Active then
      CDSet1.IndexName := Column.FieldName;
end;

procedure TGE8201S0.spdKorClick(Sender: TObject);
begin
   DBGrid1.Columns[4].Visible := spdKor.Down;
   DBGrid1.Columns[5].Visible := spdEng.Down;
end;

procedure TGE8201S0.bbtSelectClick(Sender: TObject);
var
   wIndex: word;
begin
   try
      with DBGrid1.SelectedRows do
         if (Count > 0) then
            begin
               for wIndex := 0 to (Count - 1) do
                  begin
                     if (IndexOf(Items[wIndex]) > -1) then
                        with DBGrid1.DataSource.Dataset do
                           begin
                              Bookmark := Items[wIndex];
                              slMarkItem.Add(FieldByName('A_ASSET_CLS').AsString + ':' +
                                 FieldByName('A_MTR_CD').AsString + ':' +
                                 FieldByName('A_MTR_SUBCD').AsString);
                           end;                   { with end }
                  end;                            { for end }
            end;                                  { if (Count > 0) end }
   except
      MessageBox(Self.Handle, '더 이상 프로그램을 실행할 수 없습니다.',
         '오류', mb_IconError);
      slMarkItem.Clear;
   end;

   if (hCallForm > 0) then
      BringWindowToTop(hCallForm);
   Close;
end;

procedure TGE8201S0.edtOutChange(Sender: TObject);
begin
   stxOut.Caption := GetDeptNm(edtOut.Text);

end;

procedure TGE8201S0.edtOutExit(Sender: TObject);
var
   sAssetCls: string;
   liInx: Integer;
begin
   liInx := 0;
   if Combx_AsstCls.Text = '재고자산' then
      sAssetCls := '1'
   else
      if Combx_AsstCls.Text = '고정자산' then
      sAssetCls := '2'
   else
      if Combx_AsstCls.Text = '부외자산' then
      sAssetCls := '3'
   else
      if Combx_AsstCls.Text = '직접비용' then
      sAssetCls := '4';
   cboFrct.Items.Clear;

   with DM3, CDAcctNM do
      begin
         Close;
         Parameters.ParamByName('I_MGT_DEPT_CD').Value := edtOut.Text;
         Parameters.ParamByName('I_ASSET_CLS').Value := sAssetCls;
         Open;
         cboAcct.Clear;

         while not (EOF) do
            begin
               //2005-01-13
               liInx := cboACCT.Items.AddObject(FieldByName('ACCT_NM').AsString, TLabel.Create(cboACCT)); //2004-09-07
               TLabel(cboACCT.Items.Objects[liInx]).Caption := FieldByName('ACCT_CD').AsString;

               Next;
            end;
         Close;
      end;

   // 관리부서에 따른 물품분류을 조회한다.
   with DM1, CDSet_FrctCls do
      begin
         Active := False;
         Parameters.ParamByName('I_MGT_DEPT').value := edtOut.Text;
         Active := True;
         if RecordCount <= 0 then
            exit;
         First;
         while not EOF do
            begin
               cboFrct.Items.Add(FieldByName('MTR_FRCT_CLS').AsString);
               Next;
            end;
      end;

end;

procedure TGE8201S0.edtMtrEnter(Sender: TObject);
begin
   edtKor.Text := '';
   edtEng.Text := '';
end;

procedure TGE8201S0.edtKorEnter(Sender: TObject);
begin
   edtMtr.Text := '';
   edtEng.Text := '';
end;

procedure TGE8201S0.edtEngEnter(Sender: TObject);
begin
   edtMtr.Text := '';
   edtKor.Text := '';
end;

procedure TGE8201S0.edtMtrKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGE8201S0.CDSet1CalcFields(DataSet: TDataSet);
begin
   with DataSet do
      begin
         if FieldByName('A_ASSET_CLS').AsString = '1' then
            FieldByName('CaAssetNm').Value := '재고자산'
         else
            if FieldByName('A_ASSET_CLS').AsString = '2' then
            FieldByName('CaAssetNm').Value := '고정자산'
         else
            if FieldByName('A_ASSET_CLS').AsString = '3' then
            FieldByName('CaAssetNm').Value := '부외자산'
         else
            if FieldByName('A_ASSET_CLS').AsString = '4' then
            FieldByName('CaAssetNm').Value := '직접비용';
      end;
end;

procedure TGE8201S0.Combx_AsstClsExit(Sender: TObject);
begin
   edtOutExit(Sender);
end;

procedure TGE8201S0.CDSet1AfterOpen(DataSet: TDataSet);
begin
   cboAcctClick(nil);                             //계정과목,,물품분류별 filtering
end;

procedure TGE8201S0.CDSet1AfterScroll(DataSet: TDataSet);
begin
   if (CDSet1.RecordCount <= 0) then
      Exit;
   (*종전단가*)
   with CDSet2 do
      begin
         Active := False;
         Filter := 'ASSET_CLS = ''' + CDSet1.FieldByName('A_ASSET_CLS').AsString +
            ''' and MTR_CD = ''' + CDSet1.FieldByName('A_MTR_CD').AsString +
            ''' and MTR_SUBCD = ''' + CDSet1.FieldByName('A_MTR_SUBCD').AsString +
            '''';
         Filtered := True;
         Active := True;
         Last;
      end;

   CDSet3.Active := False;
   if CDSet1.FieldByName('A_MGT_DEPT').AsString <> gsPHM then
      Exit;                                       //약품일경우만 선정회사 조회
   (*선정회사*)
   with CDSet3.Parameters do
      begin
         ParamByName('I_ASSET_CLS').Value := CDSet1.FieldByName('A_ASSET_CLS').AsString;
         ParamByName('I_MTR_CD').Value := CDSet1.FieldByName('A_MTR_CD').AsString;
         ParamByName('I_MTR_SUBCD').Value := CDSet1.FieldByName('A_MTR_SUBCD').AsString;
      end;
   CDSet3.Filter := 'A_MAKER_CD <> ''' + CDSet1.FieldByName('A_MAKER_CD').AsString + '''';
   CDSet3.Active := True;
end;

end.
