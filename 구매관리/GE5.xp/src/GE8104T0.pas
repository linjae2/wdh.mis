{==============================================================================
   화일이름 : GE8104T0.PAS
   작 성 일 : 1999년 04월 01일
   작 성 자 : 김 태훈
   화일설명 : 구매/재고 공통관리 사용부서 물품코드 관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   REM : 추가  - 일통계(전월32 OR 현년 01/00), 재고물품
         수정  - 재고물품
         삭제  - 일통계(전부)
 ==============================================================================}
unit GE8104T0;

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
   Buttons,
   DBCtrls,
   Mask,
   ExtCtrls,
   Spin,
   ADODB,
   variants,
   Dialogs;

type
   TGE8104S0 = class(TForm)
      DS1: TDataSource;
      Panel7: TPanel;
      Label1: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label2: TLabel;
      Label15: TLabel;
      Label17: TLabel;
      Label40: TLabel;
      Label25: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      Label9: TLabel;
      Label20: TLabel;
      Label22: TLabel;
      gb1_basic: TGroupBox;
      Label23: TLabel;
      Label24: TLabel;
      Panel12: TPanel;
      btnExit: TBitBtn;
      btnEdit: TBitBtn;
      btnDelete: TBitBtn;
      Panel1: TPanel;
      Label30: TLabel;
      Label36: TLabel;
      bbtFind: TBitBtn;
      Splitter1: TSplitter;
      edtDept: TEdit;
      stxDeptNM: TStaticText;
      edtMtr: TEdit;
      edtSub: TEdit;
      cboAcct: TComboBox;
      Bevel1: TBevel;
      Bevel2: TBevel;
      Bevel3: TBevel;
      btnInsert: TBitBtn;
      spnYear: TSpinEdit;
      Memo1: TMemo;
      edtAcct: TEdit;
      edtAcctNM: TEdit;
      edtKor: TEdit;
      edtEng2: TEdit;
      edtEng1: TEdit;
      edtSz: TEdit;
      edtUnt: TEdit;
      edtSome: TEdit;
      edtProt: TEdit;
      edtDmd: TEdit;
      edtPosi: TEdit;
      edtConvUnt: TEdit;
      edtConvQty: TEdit;
      edtBasic: TEdit;
      bbtMtr_find: TBitBtn;
      edtFrm: TEdit;
      lstUnt: TListBox;
      Label3: TLabel;
      Label6: TLabel;
      Edit_FC: TEdit;
      Label12: TLabel;
      Label16: TLabel;
      edLST_PRC: TEdit;
      edVENDOR_CD: TEdit;
      CDS_posrk: TADOQuery;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      DBGrid1: TDBGrid;
      bbtFind_MtrCD: TBitBtn;
      bbt_Find_FC: TBitBtn;
      bbtGo_Mtr: TBitBtn;
      bbtGo_FC: TBitBtn;
      cboDeptNm: TComboBox;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtFindClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure edtDeptExit(Sender: TObject);
      procedure edtSomeExit(Sender: TObject);
      procedure btnInsertClick(Sender: TObject);
      procedure bbtMtr_findClick(Sender: TObject);
      procedure btnExitClick(Sender: TObject);
      procedure edtUntExit(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure DBGrid1Enter(Sender: TObject);
      procedure edtMtrExit(Sender: TObject);
      procedure CDSet1AfterOpen(DataSet: TDataSet);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure bbtFind_MtrCDClick(Sender: TObject);
      procedure bbtGo_MtrClick(Sender: TObject);
      procedure bbtGo_FCClick(Sender: TObject);
      procedure bbt_Find_FCClick(Sender: TObject);
      procedure cboDeptNmChange(Sender: TObject);
      procedure cboAcctChange(Sender: TObject);
   private
      { Private declarations }
      pMsgTitle: PChar;
      //    procedure SetDataTable(sUpdate: String);
      function ItemCheck: Boolean;
      procedure clearText;

   public
      { Public declarations }
   end;

const
   csAssetCls: string = '1';

var
   GE8104S0: TGE8104S0;

implementation

uses
   DBT0,
   DBT3,
   GeFunc,
   ge2_t_02_c,
   GE8204T0,
   DBT1,
   GEgValue,
   GEWait;

{$R *.DFM}

procedure TGE8104S0.clearText;
begin
   edtBasic.Text := '0';
   gb1_basic.visible := False;                    //2005-01-10
   btnInsert.Enabled := False;
   btnEdit.Enabled := False;
   btnDelete.Enabled := False;

   with CDSet1 do
      begin
         edtAcct.Text := '';
         edtAcctNM.Text := '';
         edtKor.Text := '';
         edtEng1.Text := '';
         edtEng2.Text := '';
         edtSz.Text := '';
         edtUnt.Text := '';
         edtSome.Text := '';
         edtDmd.Text := '';
         edtProt.Text := '';
         edtPosi.Text := '';
         edtConvUnt.Text := '';
         edtConvQty.Text := '';
         edtFrm.Text := '';
         Edit_FC.Text := '';
         edVENDOR_CD.Text := '';
         edLST_PRC.Text := '';
      end;

end;
//------------------------------ GE8104T0 ------------------------------------

procedure TGE8104S0.FormCreate(Sender: TObject);
var
   pos: integer;
   liInx: Integer;
begin
   liInx := 0;
   ShowWait(1);
   Application.ProcessMessages;

   edtDept.Text := s_DeptCD;                      // 사용부서
   stxDeptNM.Caption := GetDeptNm(edtDept.Text);

   spnYear.Text := FormatDateTime('YYYY', Date);
   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '물품코드 관리');

   DM1.CDSet_onlyMgtDept.Close;
   DM1.CDSet_onlyMgtDept.Open;

   cboDeptNm.Items.Clear;
   with DM1.CDSet_onlyMgtDept do
      begin
         Close;
         Open;
         while not (EOF) do
            begin
               liInx := cboDeptNM.Items.AddObject(FieldByName('DEPT_NM').AsString, TLabel.Create(cboDeptNM));
               TLabel(cboDeptNM.Items.Objects[liInx]).Caption := FieldByName('MGT_DEPT_CD').AsString;

               Next;
            end;
         Close;
      end;

   with DM0, CDS152 do
      begin
         CDS152.Parameters.ParamByName('I_CODEGUBN').Value := '152'; // 단위
         Close;
         Open;
         while not (EOF) do
            begin
               lstUnt.Items.Add(FieldByName('CCD').AsString);
               Next;
            end;
         Close;
      end;

   edtDeptExit(sender);
   HideWait;
end;

procedure TGE8104S0.FormActivate(Sender: TObject);
var
   i, nPos: Integer;
   sSubCD, sAsset, sCD: string;
begin
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
      Exit;

   // 관린부서가 틀린 자료가 등록될 수 있음.
   for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
      begin                                       // 담아온 내용을 수행
         sSubCD := GE8204S0.slMarkItem.Strings[i]; // 자산구분을 가져온다
         nPos := Pos(':', sSubCD);
         sAsset := Copy(sSubCD, 1, (nPos - 1));
         Delete(sSubCD, 1, nPos);

         nPos := Pos(':', sSubCD);                // 물품코드 7자리
         sCD := Copy(sSubCD, 1, (nPos - 1));
         Delete(sSubcd, 1, nPos);
         // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

         edtMtr.Text := sCD;
         edtSub.Text := sSubcd;
         bbtFind_MtrCDClick(bbtFind_MtrCD);

         btnInsertClick(btnInsert);               // 사용부서 물품등록

         MessageBox(Self.Handle, '변경사항을 저장했습니다.', pMsgTitle, mb_IconInformation);
      end;
end;

procedure TGE8104S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   StrDispose(pMsgTitle);
   CDSet1.Close;
   Action := caFree;
   GE8104S0 := nil;
end;

procedure TGE8104S0.btnExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8104S0.bbtFindClick(Sender: TObject);
begin
   if cboDeptNM.Items.IndexOf(cboDeptNM.Text) < 0 then
      begin
         showmessage('자산부서를 선택하세요');
         cboDeptNm.SetFocus;
         exit;
      end;

   ShowWait(1);
   Application.ProcessMessages;

   with CDSet1 do
      begin
         Close;
         CDSet1.Filter := '';
         with SQL do
            begin
               Clear;
               ADD('SELECT   						                                ');
               ADD('            A.ASSET_CLS         ASSET_CLS           ');
               ADD('        ,   A.MTR_CD            MTR_CD              ');
               ADD('        ,   A.MTR_SUBCD         MTR_SUBCD           ');
               ADD('        ,A.MTR_CD||''-''||A.MTR_SUBCD   GMTR_CD     ');
               ADD('        ,   A.ACCT_CD           ACCT_CD             ');
               ADD('        ,   A.MTR_NM_KOR        MTR_NM_KOR          ');
               ADD('        ,   A.MTR_NM_ENG2       MTR_NM_ENG2         ');
               ADD('        ,   A.MTR_NM_ENG1       MTR_NM_ENG1         ');
               ADD('        ,   A.SZ                SZ                  ');
               ADD('        ,   A.FRM_CLS           FRM_CLS             ');
               ADD('        ,   A.FEECD             FEECD               ');
               ADD('        ,   B.ACCT_NM           ACCT_NM             ');
               ADD('        ,   C.UNT	              UNT           			');
               ADD('        ,   C.CONV_UNT          CONV_UNT            ');
               ADD('        ,  isnull(C.CONV_QTY ,0)  CONV_QTY          ');
               ADD('        ,  isnull(C.SOME_STCK,0)  SOME_STCK         ');
               ADD('        ,  isnull(C.PROT_STCK,0)  PROT_STCK         ');
               ADD('        ,  isnull(C.DMD_1, 0)     DMD_1             ');
               ADD('        ,   C.POSI_CD           POSI_CD             ');
               ADD('        ,   D.CODNAME	      CODNAME                 ');
               ADD('        ,   A.VENDOR_CD||'' ''||E.VENDOR_NM VENDOR_CD ');
               ADD('        , isnull(A.LST_PRC,0)    LST_PRC       			');
               ADD('FROM     GEMTCDIT A                                 ');
               ADD('        ,GEUSDSTT C                                 ');
               ADD('        ,GCCACCTT B                                 ');
               ADD('        , (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''158''  ) D        ');
               ADD('        ,GEVNDIFT E                                 ');
               ADD('WHERE    C.ASSET_CLS     = A.ASSET_CLS              ');
               //       ADD('AND      C.MANA_DEPT_CD  = A.MGT_DEPT               '); 2005-01-15
               ADD('AND      C.MTR_CD        = A.MTR_CD                 ');
               ADD('AND      C.MTR_SUBCD     = A.MTR_SUBCD              ');
               ADD('AND      D.CCD           =* A.FRM_CLS               ');
               ADD('AND      B.ACCT_CD       = A.ACCT_CD                ');
               ADD('AND      C.USE_DEPT_CD   = ''' + edtDept.Text + '''     ');
               ADD('AND      A.MGT_DEPT      = ''' + TLabel(cboDeptNM.Items.Objects[cboDeptNM.Items.IndexOf(cboDeptNM.Text)]).Caption + '''     ');
               ADD('AND      E.VENDOR_CD  =* A.VENDOR_CD              	');
               //         MEMO1.Text := SQL.Text;
            end;
         Open;
      end;
   HideWait;
end;

procedure TGE8104S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then
      Exit;
   if (Key = vk_Return) then
      SelectNext(ActiveControl, True, True);
end;

procedure TGE8104S0.edtDeptExit(Sender: TObject);
begin
   if Trim(edtDept.Text) = '' then
      Exit;
   stxDeptNM.Caption := GetDeptNm(edtDept.Text);
   if (stxDeptNM.Caption = '') then
      begin
         MessageBox(Self.Handle, '틀린 부서코드입니다.', pMsgTitle, mb_IconInformation);
         edtDept.SetFocus;
      end;
   if edtDept.Text = gsPHM then
      StrPCopy(pMsgTitle, '약제부서 물품코드 관리')
   else
      StrPCopy(pMsgTitle, '사용부서 물품코드 관리');
end;

procedure TGE8104S0.edtSomeExit(Sender: TObject);
begin

end;

{
procedure TGE8104S0.SetDataTable(sUpdate : String);
begin
  with CDSet1 do
    if (sUpdate = 'D') then Delete
    else if (sUpdate = 'I') then begin
      Insert;
      FieldByName('ASSET_CLS').AsString   := csAssetCls;
      FieldByName('MTR_CD').AsString      := edtMtr.Text;
      FieldByName('MTR_SUBCD').AsString   := edtSub.Text;
      FieldByName('ACCT_CD').AsString     := edtAcct.Text;
      FieldByName('ACCT_NM').AsString     := edtAcctNM.Text;
      FieldByName('MTR_NM_KOR').AsString  := edtKor.Text;
      FieldByName('MTR_NM_ENG1').AsString := edtEng1.Text;
      FieldByName('MTR_NM_ENG2').AsString := edtEng2.Text;
      FieldByName('SZ').AsString          := edtSz.Text;
      FieldByName('UNT').AsString         := edtUnt.Text;
      FieldByName('SOME_STCK').AsFloat    := StrToFloat(edtSome.Text);
      FieldByName('DMD_1').AsFloat        := StrToFloat(edtDmd.Text);
      FieldByName('PROT_STCK').AsFloat    := StrToFloat(edtProt.Text);
      FieldByName('POSI_CD').AsString     := edtPosi.Text;
      FieldByName('CONV_UNT').AsString    := edtConvUnt.Text;
      FieldByName('CONV_QTY').AsFloat     := StrToFloat(edtConvQty.Text);
      FieldByName('CODNAME').AsString     := edtFrm.Text;
      Post;
    end
    else begin
      Edit;
      FieldByName('UNT').AsString      := edtUnt.Text;
      FieldByName('SOME_STCK').AsFloat := StrToFloat(edtSome.Text);
      FieldByName('DMD_1').AsFloat     := StrToFloat(edtDmd.Text);
      FieldByName('PROT_STCK').AsFloat := StrToFloat(edtProt.Text);
      FieldByName('POSI_CD').AsString  := edtPosi.Text;
      FieldByName('CONV_UNT').AsString := edtConvUnt.Text;
      FieldByName('CONV_QTY').AsFloat  := StrToFloat(edtConvQty.Text);
      FieldByName('CODNAME').AsString  := edtFrm.Text;
      Post;
    end;
end;
}

function TGE8104S0.ItemCheck: Boolean;
begin
   Result := True;

   if (edtMtr.Text = '') or (edtSub.Text = '') then
      begin
         MessageBox(Self.Handle, '공란은 코드로 사용할수 없습니다.', pMsgTitle,
            mb_IconInformation);
         edtMtr.SetFocus;
         Exit;
      end;

   if CDSet1.Locate('ASSET_CLS;MTR_CD;MTR_SUBCD',
      VarArrayOf([csAssetCls, edtMtr.Text, edtSub.Text]), []) then
      begin
         MessageBox(Self.Handle, '이미 등록된 물품코드입니다.', pMsgTitle,
            mb_IconWarning);
         Exit;
      end;

   Result := False;
end;

procedure TGE8104S0.btnInsertClick(Sender: TObject);
var
   rv: LongInt;
   sUpDateMode, sDate: string;

begin

   if cboDeptNM.Items.IndexOf(cboDeptNM.Text) < 0 then
      begin
         showmessage('자산부서를 선택하세요');
         cboDeptNm.SetFocus;
         exit;
      end;

   sUpdateMode := TBitBtn(Sender).Hint;
   if (sUpdateMode = 'I') then
      if ItemCheck then
         Exit;
   { // jsr 나중에 조건 풀어야함
     if (Trim(edtUnt.Text) = '') or (edtConvQty.Text = '') or (edtConvQty.Text <= '0')
     then begin
       MessageBox(Self.Handle,
                  '사용부서재고단위 또는 사용환산량에' + #13 + #13 +
                  '문제가 있어 등록할 수 없습니다.' + #13 + #13 +
                  '관리부서에 문의하세요.', pMsgTitle, mb_IconInformation);
       Exit;
     end;
    }
   ShowWait(2);
   Application.ProcessMessages;

   if gb1_basic.Visible then
      sDate := spnYear.Text + '-01-00'
   else
      sDate := spnYear.Text;

   rv := ge2_t_02_023(edtDept.Text
      , TLabel(cboDeptNM.Items.Objects[cboDeptNM.Items.IndexOf(cboDeptNM.Text)]).Caption // 관리부서
      , csAssetCls
      , edtMtr.Text
      , edtSub.Text
      , edtUnt.Text                               //2004-08-17  사용부서재고단위 edtConvUnt.Text
      , edtConvUnt.Text                           //2004-08-17 사용부서환산단위 edtUnt.Text
      , StrToFloat(edtConvQty.Text)
      , StrToFloat(edtBasic.Text)
      , StrToFloat(edtProt.Text)
      , StrToFloat(edtSome.Text)
      , StrToFloat(edtDmd.Text)
      , edtPosi.Text
      , sUpdateMode
      , sDate
      );

   HideWait;
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
      MessageBox(Self.Handle, '변경사항을 저장했습니다.', pMsgTitle, mb_IconInformation);

   btnInsert.Enabled := False;
   btnEdit.Enabled := True;

   bbtFind.Click;

end;

procedure TGE8104S0.bbtMtr_findClick(Sender: TObject);
begin

   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
   GE8204S0.cboDeptNM.Text := cboDeptNM.Text;

   ////   GE8204S0.FormCreate(Sender);
     //2004-08-26 GE8204S0.bbt_SelectClick(Sender);
end;

procedure TGE8104S0.edtUntExit(Sender: TObject);
begin
   if (edtUnt.Text = '') then
      Exit;

   if (lstUnt.Items.IndexOf(edtUnt.Text) >= 0) then
      Exit;

   MessageBox(Self.Handle, '사용하지 않는 단위입니다.', pMsgTitle, mb_IconInformation);
   edtUnt.Text := '';
   edtUnt.SetFocus
end;

procedure TGE8104S0.CDSet1AfterScroll(DataSet: TDataSet);
begin
   clearText;                                     //2005-01-10

   with CDSet1 do
      begin
         edtMtr.Text := FieldByName('MTR_CD').AsString;
         edtSub.Text := FieldByName('MTR_SUBCD').AsString;
         edtAcct.Text := FieldByName('ACCT_CD').AsString;
         edtAcctNM.Text := FieldByName('ACCT_NM').AsString;
         edtKor.Text := FieldByName('MTR_NM_KOR').AsString;
         edtEng1.Text := FieldByName('MTR_NM_ENG1').AsString;
         edtEng2.Text := FieldByName('MTR_NM_ENG2').AsString;
         edtSz.Text := FieldByName('SZ').AsString;
         edtUnt.Text := FieldByName('UNT').AsString; //2004-08-17 FieldByName('CONV_UNT').AsString;
         edtSome.Text := FieldByName('SOME_STCK').AsString;
         edtDmd.Text := FieldByName('DMD_1').AsString;
         edtProt.Text := FieldByName('PROT_STCK').AsString;
         edtPosi.Text := FieldByName('POSI_CD').AsString;
         edtConvUnt.Text := FieldByName('CONV_UNT').AsString; //2004-08-17 FieldByName('UNT').AsString;
         edtConvQty.Text := FieldByName('CONV_QTY').AsString;
         edtFrm.Text := FieldByName('CODNAME').AsString;
         Edit_FC.Text := FieldByName('FEECD').AsString;
         // 단가계약 사항.
         edVENDOR_CD.Text := FieldByName('VENDOR_CD').AsString;
         edLST_PRC.Text := FormatFloat('#,##0', FieldByName('LST_PRC').AsFloat);
      end;

   btnEdit.Enabled := true;
   btnDelete.Enabled := true;
end;

procedure TGE8104S0.DBGrid1Enter(Sender: TObject);
begin

   //2005-01-10
   if not CDSet1.Active then
      Exit;
   if CDSet1.FieldByName('MTR_CD').AssTring = edtMtr.Text then
      Exit;

   CDSet1AfterScroll(nil);
end;

procedure TGE8104S0.edtMtrExit(Sender: TObject);
begin
   //2005-01-10
   if not CDSet1.Active then
      Exit;
   if CDSet1.FieldByName('MTR_CD').AssTring = edtMtr.Text then
      Exit;
   clearText;
end;

procedure TGE8104S0.CDSet1AfterOpen(DataSet: TDataSet);
begin
   bbtFind_MtrCD.Enabled := True;
   bbtGo_Mtr.Enabled := True;
   bbtMtr_Find.Enabled := True;
   btnEdit.Enabled := (CDSet1.Fields[0].AsString <> '');
   btnDelete.Enabled := btnEdit.Enabled;

   bbt_Find_FC.Enabled := True;
   bbtGo_FC.Enabled := True;
end;

procedure TGE8104S0.CDSet1AfterClose(DataSet: TDataSet);
begin
   clearText;
end;

procedure TGE8104S0.bbtFind_MtrCDClick(Sender: TObject);

begin

   gb1_basic.visible := False;                    //2005-01-10
   if CDSet1.Locate('MTR_CD;MTR_SUBCD',
      VarArrayOf([edtMtr.Text, edtSub.Text]), []) then
      Exit;

   with CDSet2 do
      begin
         with SQL do
            begin
               Clear;
               ADD('SELECT                                                 ');
               ADD('           A.ASSET_CLS                                 ');
               ADD('       ,   A.MTR_CD                                    ');
               ADD('       ,   A.MTR_SUBCD                                 ');
               ADD('       ,   A.MTR_NM_KOR                                ');
               ADD('       ,   A.MTR_NM_ENG2                               ');
               ADD('       ,   A.MTR_NM_ENG1                               ');
               ADD('       ,   A.SZ                                        ');
               ADD('       ,   A.UNT                                       ');
               ADD('       ,   A.ACCT_CD                                   ');
               ADD('       ,   A.FRM_CLS                                   ');
               ADD('       ,   A.CASE_UNT                                  ');
               ADD('       ,   A.FEECD                                     ');
               ADD('       ,   A.VENDOR_CD||'' ''||E.VENDOR_NM VENDOR_CD   ');
               ADD('       ,   isnull(A.LST_PRC,0)              LST_PRC    ');
               ADD('       ,   B.ACCT_NM                                   ');
               ADD('       ,   C.CODNAME                                   ');
               ADD('       ,   D.USE_UNT                                   ');
               ADD('       ,   D.USE_CONV_QTY                              ');
               ADD('FROM    GEMTCDIT A                                     ');
               ADD('       ,GCCACCTT B                                     ');
               ADD('        , (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''158''  ) C        ');
               ADD('       ,GEMDPSRT D                                     ');
               ADD('       ,GEVNDIFT E                                     ');
               ADD('WHERE   B.ACCT_CD    =* A.ACCT_CD                      ');
               ADD('AND     C.CCD        =* A.FRM_CLS                      ');
               ADD('AND     A.ASSET_CLS     = ''' + csAssetCls + '''           ');
               ADD('AND     A.MTR_CD        = ''' + edtMtr.Text + '''          ');
               ADD('AND     A.MTR_SUBCD     = ''' + edtSub.Text + '''          ');
               ADD('AND     A.MGT_DEPT      = ''' + TLabel(cboDeptNM.Items.Objects[cboDeptNM.Items.IndexOf(cboDeptNM.Text)]).Caption + '''         ');
               ADD('AND     A.BUY_REQ_YN    = ''Y''                        ');
               ADD('AND     A.ASSET_CLS     = D.ASSET_CLS                  ');
               ADD('AND     A.MTR_CD        = D.MTR_CD                     ');
               ADD('AND     A.MTR_SUBCD     = D.MTR_SUBCD                  ');
               ADD('AND     E.VENDOR_CD  =* A.VENDOR_CD                    ');
            end;
         Open;

         clearText;                               //2005-01-10
         if (RecordCount > 0) then
            begin
               edtAcct.Text := FieldByName('ACCT_CD').AsString;
               edtAcctNM.Text := FieldByName('ACCT_NM').AsString;
               edtKor.Text := FieldByName('MTR_NM_KOR').AsString;
               edtEng1.Text := FieldByName('MTR_NM_ENG1').AsString;
               edtEng2.Text := FieldByName('MTR_NM_ENG2').AsString;
               edtSz.Text := FieldByName('SZ').AsString;
               edtUnt.Text := FieldByName('USE_UNT').AsString; //사용부서재고단위=관리부서의 사용부서 환산단위
               edtSome.Text := '0';
               edtDmd.Text := '0';
               edtProt.Text := '0';
               edtPosi.Text := '';
               edtConvUnt.Text := FieldByName('UNT').AsString; //사용부서환산단위=관리부서 단위
               edtConvQty.Text := FieldByName('USE_CONV_QTY').AsString;
               edtFrm.Text := FieldByName('CODNAME').AsString;

               Edit_FC.Text := FieldByName('FEECD').AsString;

               // 단가계약 사항
               edVENDOR_CD.Text := FieldByName('VENDOR_CD').AsString;
               edLST_PRC.Text := FormatFloat('#,##0', FieldByName('LST_PRC').AsFloat);

               edtBasic.Text := '0';
               //2005-02-14        gb1_basic.visible := True;    //2005-01-10
               btnInsert.Enabled := True;
               btnEdit.Enabled := False;
            end
         else
            MessageBox(Self.Handle, '자산물품에 등록되지 않은 물품입니다.',
               pMsgTitle, mb_IconInformation);

         Close;
      end;
end;

procedure TGE8104S0.bbtGo_MtrClick(Sender: TObject);
begin
   if CDSet1.Locate('MTR_CD;MTR_SUBCD',
      VarArrayOf([edtMtr.Text, edtSub.Text]), []) then
      Exit;

   MessageBox(Self.Handle, '해당물품이 등록되어 있지 않습니다.', pMsgTitle,
      mb_IconInformation);
end;

procedure TGE8104S0.bbtGo_FCClick(Sender: TObject);
begin
   if CDSet1.Locate('FEECD', Edit_FC.Text, []) then
      Exit;
   MessageBox(Self.Handle, '해당물품이 등록되어 있지 않습니다.', pMsgTitle, mb_IconInformation);
end;

procedure TGE8104S0.bbt_Find_FCClick(Sender: TObject);
begin

   gb1_basic.visible := False;                    //2005-01-10
   if CDSet1.Locate('FEECD', Edit_FC.Text, []) then
      Exit;

   with CDSet2 do
      begin
         Close;
         with SQL do
            begin
               Clear;
               ADD('select                                             ');
               ADD('   A.ASSET_CLS,                                    ');
               ADD('   A.MTR_CD,                                       ');
               ADD('   A.MTR_SUBCD,                                    ');
               ADD('   A.MTR_NM_KOR,                                   ');
               ADD('   A.MTR_NM_ENG2,                                  ');
               ADD('   A.MTR_NM_ENG1,                                  ');
               ADD('   A.SZ,                                           ');
               ADD('   A.UNT,                                          ');
               ADD('   A.ACCT_CD,                                      ');
               ADD('   A.FRM_CLS,                                      ');
               ADD('   A.CASE_UNT,                                     ');
               ADD('   A.FEECD,                                        ');
               ADD('   B.ACCT_NM,                                      ');
               ADD('   C.CODNAME,                                      ');
               ADD('   D.USE_UNT,                                      ');
               ADD('   D.USE_CONV_QTY                                  ');
               ADD('from GEMTCDIT A, GCCACCTT B, GEMDPSRT D				');
               ADD('        , (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''158''  ) C        ');
               ADD('where B.ACCT_CD  =* A.ACCT_CD                    ');
               ADD('  and C.CCD      =* A.FRM_CLS                    ');
               ADD('  and A.FEECD       = ''' + Edit_FC.text + '''                     ');
               ADD('  and A.BUY_REQ_YN  = ''Y''                         ');
               ADD('  And A.ASSET_CLS   = D.ASSET_CLS                  ');
               ADD('  and A.MTR_CD      = D.MTR_CD                     ');
               ADD('  and A.MTR_SUBCD   = D.MTR_SUBCD                  ');
            end;                                  // SQL end
         Open;
         clearText;                               //2005-01-10
         if (RecordCount > 0) then
            begin
               edtMtr.Text := FieldByName('MTR_CD').AsString;
               edtSub.Text := FieldByName('MTR_SUBCD').AsString;
               edtAcct.Text := FieldByName('ACCT_CD').AsString;
               edtAcctNM.Text := FieldByName('ACCT_NM').AsString;
               edtKor.Text := FieldByName('MTR_NM_KOR').AsString;
               edtEng1.Text := FieldByName('MTR_NM_ENG1').AsString;
               edtEng2.Text := FieldByName('MTR_NM_ENG2').AsString;
               edtSz.Text := FieldByName('SZ').AsString;
               edtUnt.Text := FieldByName('USE_UNT').AsString;
               edtSome.Text := '0';
               edtDmd.Text := '0';
               edtProt.Text := '0';
               edtPosi.Text := '';
               edtConvUnt.Text := FieldByName('UNT').AsString;
               edtConvQty.Text := FieldByName('USE_CONV_QTY').AsString;
               edtFrm.Text := FieldByName('CODNAME').AsString;
               edtBasic.Text := '0';
               //2005-02-14      gb1_basic.visible := True;    //2005-01-10
               btnInsert.Enabled := True;
               btnEdit.Enabled := False;

            end
         else
            MessageBox(Self.Handle, '수가코드가 존재하지 않습니다.',
               pMsgTitle, mb_IconInformation);

         Close;
      end;
end;

procedure TGE8104S0.cboDeptNmChange(Sender: TObject);
var
   liInx: Integer;
begin
   Memo1.Lines.Clear;
   cboAcct.Clear;
   if cboDeptNM.Items.IndexOf(cboDeptNM.Text) < 0 then
      Exit;

   liInx := 0;
   with DM3, CDAcctNM do
      begin
         Parameters.ParamByName('I_MGT_DEPT_CD').Value := TLabel(cboDeptNM.Items.Objects[cboDeptNM.Items.IndexOf(cboDeptNM.Text)]).Caption; // 계정과목
         Parameters.ParamByName('I_ASSET_CLS').Value := '1'; // 자산구분
         Open;

         while not (EOF) do
            begin
               liInx := cboAcct.Items.AddObject(FieldByName('ACCT_NM').AsString, TLabel.Create(cboDeptNM));
               TLabel(cboAcct.Items.Objects[liInx]).Caption := FieldByName('ACCT_CD').AsString;
               Next;

            end;
         Close;
      end;
end;

procedure TGE8104S0.cboAcctChange(Sender: TObject);
begin
   if (cboAcct.Text <> '') then
      begin
         CDSet1.Filter := 'ACCT_CD = ''' + TLabel(cboAcct.Items.Objects[cboAcct.Items.IndexOf(cboAcct.Text)]).Caption + '''';
         CDSet1.Filtered := True;
      end
   else
      begin
         CDSet1.Filter := '';
         CDSet1.Filtered := False;
      end;
end;

end.
