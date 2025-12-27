{==============================================================================
   화일이름 : GE5702T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 비상약품관리 비상약품 사용관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE5702T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   DBCtrls,
   StdCtrls,
   Buttons,
   ComCtrls,
   Grids,
   DBGrids,
   ExtCtrls,
   Db,
   Spin,
   ADODB,
   Variants,
   Dialogs;

type
   TGE5702S0 = class(TForm)
      Panel7: TPanel;
      Label1: TLabel;
      Panel1: TPanel;
      Label8: TLabel;
      Label9: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      stxType: TStaticText;
      dtpDate: TDateTimePicker;
      stxMgt: TStaticText;
      Label5: TLabel;
      Label6: TLabel;
      cboUser: TComboBox;
      stxUser: TStaticText;
      btnClose: TBitBtn;
      btnSave: TBitBtn;
      btn8204: TBitBtn;
      btnDelete: TBitBtn;
      edtSeq: TEdit;
      edtMgt: TEdit;
      stxDept: TStaticText;
      Label13: TLabel;
      DBGrid1: TDBGrid;
      DBNavigator1: TDBNavigator;
      stxCnt: TStaticText;
      stxMony: TStaticText;
      btnFind: TBitBtn;
      Bevel1: TBevel;
      ds1: TDataSource;
      spnYear: TSpinEdit;
      lstQty: TListBox;
      CDSet1: TADOQuery;
      CDSet3: TADOQuery;
      CDSet2: TADOQuery;
      CDSet_Cloned: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure btnCloseClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure cboUserChange(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure btn8204Click(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure edtMgtChange(Sender: TObject);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure btnFindClick(Sender: TObject);
      procedure edtMgtExit(Sender: TObject);
      procedure DBGrid1Enter(Sender: TObject);
      procedure edtSeqExit(Sender: TObject);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ds1StateChange(Sender: TObject);
      procedure DBNavigator1BeforeAction(Sender: TObject;
         Button: TNavigateBtn);
      procedure btnSaveClick(Sender: TObject);
      procedure ADOQuery1AfterOpen(DataSet: TDataSet);
      procedure ADOQuery1BeforeClose(DataSet: TDataSet);
      procedure ADOQuery1BeforeInsert(DataSet: TDataSet);
      procedure ADOQuery1BeforePost(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
   private
      { Private declarations }
      pMsgTitle: PChar;
      nLineNo, nItemCnt: Integer;
      cCurrMony: Currency;
      procedure GetGeemdept;
      procedure InitDataSet;
   public
      { Public declarations }
   end;

var
   GE5702S0: TGE5702S0;

implementation

uses
   DBT0,
   DBT3,
   GEFunc,
   GE8204T0,
   GEWait,
   ge2_t_07_c,
   DBT1;

{$R *.DFM}

procedure TGE5702S0.GetGeemdept;
begin
   cboUser.Items.Clear;

   with DM0.CDGee do
      begin
         parameters.ParamByName('I_EM_DEPT_CD').Value := edtMgt.Text;
         Open;
         First;
         while not (EOF) do
            begin
               cboUser.Items.Add(FieldByName('WARD_CD').AsString);
               Next;
            end;
         Close;
      end;
end;

procedure TGE5702S0.FormCreate(Sender: TObject);
begin
   ShowWait(4);
   Application.ProcessMessages;

   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '비품반납관리');

   nItemCnt := 0;
   edtMgt.Text := s_DeptCd;
   stxDept.Caption := s_DeptCd;
   stxMgt.Caption := s_DeptNm;

   dtpDate.Date := Date;
   spnYear.Text := FormatDateTime('yyyy', Date);
   GetGeemdept;

   HideWait;
end;

procedure TGE5702S0.FormActivate(Sender: TObject);
var
   i, nPos: Integer;
   sSubCD, sAsset, sCD: string;
begin
   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
      Exit;

   GE8204S0.hCallForm := 0;
   for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
      begin                                       // 담아온 내용을 수행
         sSubCD := GE8204S0.slMarkItem.Strings[i]; // 자산구분을 가져온다.
         nPos := Pos(':', sSubCD);
         sAsset := Copy(sSubCD, 1, (nPos - 1));
         Delete(sSubCD, 1, nPos);

         nPos := Pos(':', sSubCD);                // 물품코드 7자리
         sCD := Copy(sSubCD, 1, (nPos - 1));
         Delete(sSubcd, 1, nPos);
         // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

         with CDSet1 do
            begin
               Insert;
               FieldByName('B_ASSET_CLS').AsString := sAsset;
               FieldByName('B_MTR_CD').AsString := sCD;
               FieldByName('B_MTR_SUBCD').AsString := sSubCD;
               DBGrid1ColExit(DBGrid1);
               if (State = dsInsert) then
                  Post;
            end;
      end;
end;

procedure TGE5702S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   StrDispose(pMsgTitle);
   Action := caFree;
   GE5702S0 := nil;
end;

procedure TGE5702S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE5702S0.cboUserChange(Sender: TObject);
begin
   stxUser.Caption := GetDeptNM(cboUser.Text);
   if (stxMgt.Caption = '') then
      begin
         MessageBox(Self.Handle, '병동코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         cboUser.Text := '';
      end;
end;

procedure TGE5702S0.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) then
      Exit;
   if (Key = vk_Return) then
      SelectNext(ActiveControl, True, True);
end;

procedure TGE5702S0.btn8204Click(Sender: TObject);
begin
   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5702S0.edtMgtChange(Sender: TObject);
begin
   stxMgt.Caption := GetDeptNM(edtMgt.Text);
   stxDept.Caption := edtMgt.Text;
end;

procedure TGE5702S0.DBGrid1ColExit(Sender: TObject);
var
   sAssetCls, sMtrCd, sSubCd: string;

   function CheckItemCode: Boolean;
   begin
      with CDSet2 do
         begin                                    // 물품기본정보
            CLose;
            SQL.Clear;
            SQL.Text := ' SELECT  A.MGT_DEPT                   MgtDept      , '
               + '         A.MTR_NM_KOR                 MtrKor       , '
               + '         A.SZ                         Sz           , '
               + '         A.USE_DEPT_STCK_FLG          UseFlg       , '
               + '         A.SELF_PROD_CD               SelfProd     , '
               + '         A.UNT                        Unt          , '
               + '         (case A.FEECD when null then ''N''          '
               + '                       else ''Y''                    '
               + '           end)                       FEECD_YN     , '
               + '         A.PRC_CONT_YN                PRC_CONT_YN  , '
               + '         convert(varchar,'''')        ConvUnt      , '
               + '         convert(int,0)               StckQty      , '
               + '         A.AFTER_MTR_YN               AFTER_MTR_YN   '
               + ' FROM    GEMTCDIT A                                  '
               + ' WHERE   A.ASSET_CLS    = :I_ASSET_CLS               '
               + ' AND     A.MTR_CD       = :I_MTR_CD                  '
               + ' AND     A.MTR_SUBCD    = :I_MTR_SUBCD               '
               + ' AND     A.BUY_REQ_YN   = ''Y''                      '
               + '-- AND     A.MGT_CLS      = ''N''                      ';

            parameters.ParamByName('I_ASSET_CLS').Value := sAssetCls;
            parameters.ParamByName('I_MTR_CD').Value := sMtrCd;
            parameters.ParamByName('I_MTR_SUBCD').Value := sSubCd;
            Open;

            Result := (RecordCount <= 0);
            if Result then
               begin
                  MessageBox(Self.Handle, '등록되지 않은 물품입니다.', pMsgTitle, mb_IconWarning);
                  Close;
                  Exit;
               end;

            CDSet1.FieldByName('C_MTR_NM_KOR').AsString := FieldByName('MtrKor').AsString;
            CDSet1.FieldByName('C_SZ').AsString := FieldByName('Sz').AsString;
            CDSet1.FieldByName('C_UNT').AsString := FieldByName('Unt').AsString;
            Close;
         end;

      with CDSet3 do
         begin
            Close;
            SQL.Clear;
            SQL.Text := ' SELECT   isnull(A.B_M_STCK_QTY,0)  StckQty                   '
               + '        , isnull(B.AVE_PRC, 0)      AvePrc                    '
               + ' FROM    GEEMMLDT A                                           '
               + '        ,GEMAVPRT B                                           '
               + ' WHERE   B.ASSET_CLS   =  A.ASSET_CLS                         '
               + ' AND     B.MTR_CD      =  A.MTR_CD                            '
               + ' AND     B.MTR_SUBCD   =  A.MTR_SUBCD                         '
               + ' AND     B.OCC_DTE     = (SELECT  Max(BB.OCC_DTE)             '
               + '                          FROM    GEMAVPRT BB                 '
               + '                          WHERE   BB.ASSET_CLS  = A.ASSET_CLS '
               + '                          AND     BB.MTR_CD     = A.MTR_CD    '
               + '                          AND     BB.MTR_SUBCD  = A.MTR_SUBCD '
               + '                          AND     BB.OCC_DTE   <= :I_DTE      '
               + '                         )                                    '
               + ' AND     A.USE_DEPT_CD = :I_USE_DEPT_CD                       '
               + ' AND     A.WARD_CD     = :I_WARD_CD                           '
               + ' AND     A.ASSET_CLS   = :I_ASSET_CLS                         '
               + ' AND     A.MTR_CD      = :I_MTR_CD                            '
               + ' AND     A.MTR_SUBCD   = :I_MTR_SUBCD                         ';
            parameters.ParamByName('I_DTE').Value := FormatDateTime('yyyy-mm-dd', dtpDate.Date);
            parameters.ParamByName('I_USE_DEPT_CD').Value := stxDept.Caption;
            parameters.ParamByName('I_WARD_CD').Value := cboUser.Text;
            parameters.ParamByName('I_ASSET_CLS').Value := sAssetCls;
            parameters.ParamByName('I_MTR_CD').Value := sMtrCd;
            parameters.ParamByName('I_MTR_SUBCD').Value := sSubCd;
            Open;

            Result := (RecordCount <= 0);
            if Result then
               begin
                  MessageBox(Self.Handle, '물품을 등록하고 사용하세요.', pMsgTitle, mb_IconInformation);
                  Close;
                  Exit;
               end;

            CDSet1.FieldByName('CurrQty').AsFloat := FieldByName('StckQty').AsFloat;
            CDSet1.FieldByName('D_AVE_PRC').AsFloat := FieldByName('AvePrc').AsFloat;
            Close;
         end;

   end;                                           { function end }

begin
   if (CDSet1.State = dsBrowse) then
      Exit;

   case DBGrid1.SelectedIndex of
      0..1:
         begin
            if (CDSet1.FieldByName('B_MTR_CD').AsString = '') then
               begin
                  MessageBox(Self.Handle, '물품코드를 입력하세요.', pMsgTitle, mb_IconInformation);
                  Abort;
                  Exit;
               end;

            CDSet1.FieldByName('B_ASSET_CLS').AsString := '1';
            if CDSet1.FieldByName('B_MTR_SUBCD').IsNull then
               CDSet1.FieldByName('B_MTR_SUBCD').AsString := '01';

            sAssetCls := CDSet1.FieldByName('B_ASSET_CLS').AsString;
            sMtrCd := CDSet1.FieldByName('B_MTR_CD').AsString;
            sSubCd := CDSet1.FieldByName('B_MTR_SUBCD').AsString;

            if (CDSet1.State = dsInsert) then
               begin
                  CDSet_Cloned.Clone(CDSet1);
                  if CDSet_Cloned.Locate('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
                     VarArrayOf([sAssetCls, sMtrCd, sSubCd]), []) then
                     begin
                        MessageBox(Self.Handle, '중복되는 물품코드가 있습니다.', pMsgTitle,
                           mb_IconWarning);
                        Abort;
                        Exit;
                     end;
               end;

            if CheckItemCode then
               begin
                  Abort;
                  Exit;
               end;

            CDSet1.FieldByName('B_QTY').AsFloat := 0;
            CDSet1.FieldByName('CurrMony').AsFloat := 0;
            DBGrid1.SelectedIndex := 6;           // 반납수량 위치로
         end;                                     { 0..1 end }
   end;                                           // case end
end;

procedure TGE5702S0.btnFindClick(Sender: TObject);
begin
   cCurrMony := 0;
   nItemCnt := 0;
   with CDSet1 do
      begin
         Close;
         (*비품반납관리*)
         SQL.Clear;
         SQL.Text := ' select                                                '
            + '        A.TOUT_CLS              A_TOUT_CLS      ,      '
            + '        A.DEPT_CD               A_DEPT_CD       ,      '
            + '        A.YR                    A_YR            ,      '
            + '        A.SEQ                   A_SEQ           ,      '
            + '        A.RECE_DEPT_CD          A_RECE_DEPT_CD  ,      '
            + '        A.TOUT_DTE              A_TOUT_DTE      ,      '
            + '        A.MTR_CNT               A_MTR_CNT       ,      '
            + '        B.ASSET_CLS             B_ASSET_CLS     ,      '
            + '        B.MTR_CD                B_MTR_CD        ,      '
            + '        B.MTR_SUBCD             B_MTR_SUBCD     ,      '
            + '        B.LINE_NO               B_LINE_NO       ,      '
            + '        B.QTY                   B_QTY           ,      '
            + '        C.MTR_NM_KOR            C_MTR_NM_KOR    ,      '
            + '        C.SZ                    C_SZ            ,      '
            + '        C.UNT                   C_UNT           ,      '
            + '        D.AVE_PRC               D_AVE_PRC       ,      '
            + '        convert(int, 0)         CurrQty         ,      '
            + '        D.AVE_PRC * B.QTY       CurrMony        ,      '
            + '        convert(varchar,'''')   StateFlg               '
            + '  from  GEEMMOCT A, GEEMMODT B, GEMTCDIT C, GEMAVPRT D '
            + ' where  D.ASSET_CLS = B.ASSET_CLS                      '
            + '   and  D.MTR_CD    = B.MTR_CD                         '
            + '   and  D.MTR_SUBCD = B.MTR_SUBCD                      '
            + '   and  D.OCC_DTE   =                                  '
            + '        (select max(DD.OCC_DTE)                        '
            + '           from GEMAVPRT DD                            '
            + '          where DD.ASSET_CLS = B.ASSET_CLS             '
            + '            and DD.MTR_CD    = B.MTR_CD                '
            + '            and DD.MTR_SUBCD = B.MTR_SUBCD             '
            + '            and DD.OCC_DTE  <= :DTE                    '
            + '        )                                              '
            + '   and   C.ASSET_CLS = B.ASSET_CLS                     '
            + '   and   C.MTR_CD    = B.MTR_CD                        '
            + '   and   C.MTR_SUBCD = B.MTR_SUBCD                     '
            + '   and   C.BUY_REQ_YN = ''Y''                          '
            + '   and   B.TOUT_CLS  = A.TOUT_CLS                      '
            + '   and   B.DEPT_CD   = A.DEPT_CD                       '
            + '   and   B.YR        = A.YR                            '
            + '   and   B.SEQ       = A.SEQ                           '
            + '   and   A.TOUT_CLS  = :TOUT_CLS                       '
            + '   and   A.DEPT_CD   = :DEPT_CD                        '
            + '   and   A.YR        = :YR                             '
            + '   and   A.SEQ       = :SEQ                            ';

         parameters.ParamByName('DTE').Value := FormatDateTime('YYYY-MM-DD', dtpDate.Date);
         parameters.ParamByName('TOUT_CLS').Value := stxType.Caption;
         parameters.ParamByName('DEPT_CD').Value := stxDept.Caption;
         parameters.ParamByName('YR').Value := spnYear.Text;
         parameters.ParamByName('SEQ').Value := StrToIntDef(edtSeq.Text, 0);
         Open;

         DisableControls;
         lstQty.Items.Clear;
         while not (EOF) do
            begin
               cCurrMony := cCurrMony + FieldByName('CurrMony').AsCurrency;
               lstQty.Items.Add(FieldByName('B_MTR_CD').AsString +
                  FieldByName('B_MTR_SUBCD').AsString + '=' +
                  FieldByName('B_QTY').AsString);
               Inc(nItemCnt);
               Next;
            end;

         try
            nLineNo := FieldByName('B_LINE_NO').AsInteger;
         except
            nLineNo := 0;
         end;

         First;
         if RecordCount = 0 then
            edtSeq.Text := '0';                   //2005-01-04
         EnableControls;
      end;

   stxCnt.Caption := IntToStr(nItemCnt);
   stxMony.Caption := Format('%m', [cCurrMony]);
end;

procedure TGE5702S0.edtMgtExit(Sender: TObject);
begin
   {   if not(CheckEM(edtMgt.Text)) or (stxMgt.Caption = '') then begin
         MessageBox(Self.Handle, '부서코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         stxMgt.Caption := '';
         edtMgt.Text    := '';
         Exit;
      end;
      }
   GetGeemdept;
end;

procedure TGE5702S0.DBGrid1Enter(Sender: TObject);
begin
   if CDSet1.Active then
      Exit;

   if (stxUser.Caption = '') then
      begin
         MessageBox(Self.Handle, '병동코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
         //      cboUser.SetFocus;
         //      Exit;
      end;

   btnFindClick(sender);
end;

procedure TGE5702S0.edtSeqExit(Sender: TObject);
begin
   if IsDigit(edtSeq.Text) then
      Exit;
   edtSeq.Text := '0';
end;

procedure TGE5702S0.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case Key of
      vk_Return:
         begin
            PostMessage(DBGrid1.Handle, wm_KeyDown, vk_Tab, 0);
            Key := 0;
         end;
      vk_Down:
         if (CDSet1.State = dsInsert) then
            Key := 0;
   end;
end;

procedure TGE5702S0.ds1StateChange(Sender: TObject);
begin
   {
      with CDSet1 do begin
         case State of
            dsEdit   : if (FieldByName('StateFlg').AsString = '') then
                          FieldByName('StateFlg').AsString := '수정';
            dsInsert :
               FieldByName('StateFlg').AsString  := '추가';
         end; // case end
      end;
   }
end;

procedure TGE5702S0.DBNavigator1BeforeAction(Sender: TObject;
   Button: TNavigateBtn);
begin
   with CDSet1 do
      begin
         if (State in [dsEdit, dsInsert]) then
            Exit;

         case Button of
            nbDelete:
               begin
                  //  Dec(iTotCnt);
                  if (FieldByName('StateFlg').AsString <> '추가') then
                     begin
                        Edit;
                        FieldByName('StateFlg').AsString := '삭제';
                        Post;
                        Abort;
                     end;
               end;
            nbRefresh:
               begin
                  if (FieldByName('StateFlg').AsString = '삭제') then
                     begin
                        //     Inc(iTotCnt);
                        Edit;
                        FieldByName('StateFlg').AsString := '';
                        Post;
                     end;
                  Abort;
               end;
         end;                                     { case end }
      end;
end;

procedure TGE5702S0.btnSaveClick(Sender: TObject);
var
   LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, oldQTY, QTY, StateFlg: Variant;
   nTot, rv, nDel: LongInt;
   sFlg, sMstUpdate: string;

   procedure CreateVariant;
   begin
      nTot := nItemCnt - 1;
      LINE_NO := VarArrayCreate([0, nTot], varOleStr);
      ASSET_CLS := VarArrayCreate([0, nTot], varOleStr);
      MTR_CD := VarArrayCreate([0, nTot], varOleStr);
      MTR_SUBCD := VarArrayCreate([0, nTot], varOleStr);
      QTY := VarArrayCreate([0, nTot], varOleStr);
      oldQTY := VarArrayCreate([0, nTot], varOleStr);
      StateFlg := VarArrayCreate([0, nTot], varOleStr);
   end;

begin
   if (CDSet1.State in [dsEdit, dsInsert]) then
      begin
         CDSet1.Post;                             //2005-01-04
      end;

   ShowWait(2);
   Application.ProcessMessages;

   if (edtSeq.Text = '0') then
      sMstUpdate := 'I'
   else
      sMstUpdate := 'E';
   if (TBitBtn(Sender).Name = 'btnDelete') then
      sMstUpdate := 'D';

   CreateVariant;
   nTot := 0;
   nDel := 0;

   with CDSet1 do
      begin
         DisableControls;
         First;
         while not (EOF) do
            begin
               sFlg := FieldByName('StateFlg').AsString;
               if (sMstUpdate = 'I') or (sFlg = '추가') then
                  StateFlg[nTot] := 'I'
               else
                  if (sFlg = '수정') then
                  StateFlg[nTot] := 'E'
               else
                  if (sMstUpdate = 'D') or (sFlg = '삭제') then
                  begin
                     StateFlg[nTot] := 'D';
                     Inc(nDel);
                  end
               else
                  begin
                     Next;
                     Continue;
                  end;

               LINE_NO[nTot] := FieldByName('B_LINE_NO').AsString;
               ASSET_CLS[nTot] := FieldByName('B_ASSET_CLS').AsString;
               MTR_CD[nTot] := FieldByName('B_MTR_CD').AsString;
               MTR_SUBCD[nTot] := FieldByName('B_MTR_SUBCD').AsString;
               QTY[nTot] := FieldByName('B_QTY').AsString;
               oldQTY[nTot] := lstQty.Items.Values[FieldByName('B_MTR_CD').AsString +
                  FieldByName('B_MTR_SUBCD').AsString];

               Inc(nTot);
               Next;
            end;
         EnableControls;
      end;                                        { with end }

   if (nItemCnt = nDel) then
      sMstUpdate := 'D';                          // 명세의 모든것이 삭제면 공통삭제
   if (sMstUpdate <> 'D') and (nTot <= 0) then
      begin
         HideWait;
         MessageBox(Self.Handle, '변경된 자료가 없습니다.', pMsgTitle, mb_IconInformation);
         Exit;
      end;

   rv := ge2_t_07_001(stxType.Caption, stxDept.Caption, spnYear.Text, edtSeq.Text,
      cboUser.Text, FormatDateTime('yyyy-mm-dd', dtpDate.Date),
      '4',                                        // 불출사유 (4:비품반납)
      nItemCnt, uInfo.s_UserId, FormatDateTime('yyyy-mm-dd', Date),
      sMstUpdate, nTot, LINE_NO, ASSET_CLS, MTR_CD,
      MTR_SUBCD, oldQTY, QTY, StateFlg);

   HideWait;
   if (rv <= 0) then
      begin
         Exit;
      end;

   MessageBox(Self.Handle, '변경 사항을 저장했습니다.', pMsgTitle, mb_IconInformation);
   edtSeq.Text := IntToStr(rv);
   cboUser.Enabled := False;
   dtpDate.Enabled := False;
   btnDelete.Enabled := True;
   btnSave.Enabled := False;

   InitDataSet;
   stxCnt.Caption := IntToStr(nItemCnt);
   stxMony.Caption := Format('%m', [cCurrMony]);
   FlagClear(CDSet1, 'StateFlg');
end;

procedure TGE5702S0.InitDataSet;
begin
   lstQty.Items.Clear;
   cCurrMony := 0;
   nItemCnt := 0;

   with CDSet1 do
      begin
         DisableControls;
         First;
         while not (EOF) do
            begin
               if (FieldByName('StateFlg').AsString = '삭제') then
                  begin
                     CDSet1.Delete;
                     Continue;
                  end;

               cCurrMony := cCurrMony + FieldByName('CurrMony').AsCurrency;
               Inc(nItemCnt);
               lstQty.Items.Add(FieldByName('B_MTR_CD').AsString +
                  FieldByName('B_MTR_SUBCD').AsString + '=' +
                  FieldByName('B_QTY').AsString);
               Next;
            end;
         First;
         EnableControls;
      end;
end;

procedure TGE5702S0.ADOQuery1AfterOpen(DataSet: TDataSet);
begin
   btn8204.Enabled := True;
   btnDelete.Enabled := True;
   DBGrid1.SetFocus;

   with DataSet do
      begin
         if FieldByName('A_RECE_DEPT_CD').AsString <> '' then
            cboUser.Text := FieldByName('A_RECE_DEPT_CD').AsString;
         stxUser.Caption := GetDeptNM(cboUser.Text);
         try
            if FieldByName('A_TOUT_DTE').AsString <> '' then
               dtpDate.Date := StrToDate(FieldByName('A_TOUT_DTE').AsString);
            cboUser.Enabled := False;
            dtpDate.Enabled := False;
         except
            dtpDate.Date := Date;
            cboUser.Enabled := True;
            dtpDate.Enabled := True;
         end;
      end;
end;

procedure TGE5702S0.ADOQuery1BeforeClose(DataSet: TDataSet);
begin
   btn8204.Enabled := False;
   btnDelete.Enabled := False;
   btnSave.Enabled := False;
   nLineNo := 0;
end;

procedure TGE5702S0.ADOQuery1BeforeInsert(DataSet: TDataSet);
begin
   DBGrid1.SelectedIndex := 0;
end;

procedure TGE5702S0.ADOQuery1BeforePost(DataSet: TDataSet);
begin
   with CDSet1 do
      begin
         if (CDSet1.FieldByName('CurrQty').IsNull) then
            begin
               MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconWarning);
               Abort;
               Exit;
            end;

         cCurrMony := cCurrMony - FieldByName('CurrMony').AsFloat;
         FieldByName('CurrMony').AsFloat := FieldByName('B_QTY').AsFloat *
            FieldByName('D_AVE_PRC').AsFloat;
         cCurrMony := cCurrMony + FieldByName('CurrMony').AsFloat;
         if (State = dsInsert) then
            begin
               Inc(nLineNo);
               Inc(nItemCnt);
               FieldByName('B_LINE_NO').AsInteger := nLineNo;
            end;
      end;

   stxCnt.Caption := IntToStr(nItemCnt);
   stxMony.Caption := Format('%m', [cCurrMony]);
   btnSave.Enabled := True;
end;

procedure TGE5702S0.CDSet1AfterEdit(DataSet: TDataSet);
begin
   with DataSet do
      begin
         if (FieldByName('StateFlg').AsString = '') then
            FieldByName('StateFlg').AsString := '수정';
      end;
end;

procedure TGE5702S0.CDSet1NewRecord(DataSet: TDataSet);
begin
   DataSet.FieldByName('StateFlg').AsString := '추가';
end;

end.
