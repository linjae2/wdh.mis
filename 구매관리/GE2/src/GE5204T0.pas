{==============================================================================
   화일이름 : GE5204T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고 약제부 임상시험 불출관리(실험정보계)
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
              불출번호의 부서(사용부서 재고원장)와 제조회사(물품기본정보)가
              없으면 물품코드 입력이 되지 않는다.
 ==============================================================================}
unit GE5204T0;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
     StdCtrls, DBCtrls, Grids, DBGrids, Buttons,
     Numedit, ComCtrls, ExtCtrls, ADODB, Variants;

type
     TGE5204S0 = class (TForm)
          Panel7: TPanel;
          Label1: TLabel;
          Panel1: TPanel;
          Label7: TLabel;
          Label8: TLabel;
          Label9: TLabel;
          stxType: TStaticText;
          dtpDate: TDateTimePicker;
          stxCnt: TStaticText;
          btnClose: TBitBtn;
          btnSave: TBitBtn;
          btnDelete: TBitBtn;
          btn8204: TBitBtn;
          dbgrdData: TDBGrid;
          edtSeq: TNumEdit;
          stxYear: TStaticText;
          bbtSearch: TBitBtn;
          dsr1: TDataSource;
          DBNavigator1: TDBNavigator;
          lstQty: TListBox;
          edtDept: TEdit;
          stxDept: TStaticText;
          stxMaker: TStaticText;
          cboMaker: TComboBox;
          CDSet1: TADOQuery;
          CDSet2: TADOQuery;
          CDTmp: TADOQuery;
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure btnCloseClick (Sender: TObject);
          procedure FormActivate (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure bbtSearchClick (Sender: TObject);
          procedure btn8204Click (Sender: TObject);
          procedure dbgrdDataColExit (Sender: TObject);
          procedure btnSaveClick (Sender: TObject);
          procedure dsr1StateChange (Sender: TObject);
          procedure cboMakerExit (Sender: TObject);
          procedure edtDeptExit (Sender: TObject);
          procedure FormKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure dtpDateChange (Sender: TObject);
          procedure DBNavigator1BeforeAction (Sender: TObject;
               Button: TNavigateBtn);
          procedure dbgrdDataEnter (Sender: TObject);
          procedure dbgrdDataKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure CDSet1AfterOpen (DataSet: TDataSet);
          procedure CDSet1AfterPost (DataSet: TDataSet);
          procedure CDSet1BeforeClose (DataSet: TDataSet);
          procedure CDSet1BeforeInsert (DataSet: TDataSet);
          procedure CDSet1BeforePost (DataSet: TDataSet);
          procedure CDSet1AfterEdit (DataSet: TDataSet);
          procedure CDSet1NewRecord (DataSet: TDataSet);
     private
          { Private declarations }
          nTotCnt, nLineNo: Integer;
          pMsgTitle: PChar;
          function CheckData (bTF: Boolean): Boolean;
     public
          { Public declarations }
     end;

const
     cAcct5204: string = '1317';

var
     GE5204S0: TGE5204S0;

implementation

uses
     DBT0, GE8204T0, ge2_t_08_c, GEFunc, GEWait;

{$R *.DFM}

procedure TGE5204S0.FormCreate (Sender: TObject);
begin
     ShowWait (4, Self);
     Application.ProcessMessages;

     nTotCnt := 0;
     dtpDate.Date := Date;
     stxYear.Caption := FormatDateTime ('YYYY', Date);
     edtDept.Text := uInfo.s_DeptCd;
     stxDept.Caption := uInfo.s_DeptNm;

     with DM0, CDMaker do
     begin
          parameters.ParamByName ('I_MAKER_CD').Value := '%';
          Open;
          while not (EOF) do
          begin
               cboMaker.Items.Add (FieldByName ('MAKER_CD').AsString);
               Next;
          end;
          Close;
     end;

     pMsgTitle := StrAlloc (256);
     StrPCopy (pMsgTitle, '임상약품 제조회사 반납');

     HideWait (Self);
end;

procedure TGE5204S0.FormActivate (Sender: TObject);
var
     i, nPos: Integer;
     sSubCD, sAsset, sCD: string;
begin
     if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then
          Exit;

     GE8204S0.hCallForm := 0;
     ShowWait (5, Self);
     Application.ProcessMessages;

     for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
     begin // 담아온 내용을 수행
          sSubCD := GE8204S0.slMarkItem.Strings[i]; // 자산구분을 가져온다.
          nPos := Pos (':', sSubCD);
          sAsset := Copy (sSubCD, 1, (nPos - 1));
          Delete (sSubCD, 1, nPos);

          nPos := Pos (':', sSubCD); // 물품코드 7자리
          sCD := Copy (sSubCD, 1, (nPos - 1));
          Delete (sSubcd, 1, nPos);

          with CDSet1 do
          begin
               Insert;
               FieldByName ('ASSET_CLS').AsString := sAsset;
               FieldByName ('MTR_CD').AsString := sCD;
               FieldByName ('MTR_SUBCD').AsString := sSubCD;
               dbgrdDataColExit (dbgrdData);
               Post;
          end;
     end;

     HideWait (Self);
end;

procedure TGE5204S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
     StrDispose (pMsgTitle);
     Action := caFree;
     GE5204S0 := nil;
end;

procedure TGE5204S0.btnCloseClick (Sender: TObject);
begin
     Close;
end;

function TGE5204S0.CheckData (bTF: Boolean): Boolean;
begin
     Result := False;
     if (stxDept.Caption = '') then
     begin
          MessageBox (Self.Handle, '반납부서를 입력하세요.', pMsgTitle, mb_IconInformation);
          edtDept.SetFocus;
          Result := True;
          Exit;
     end;

     if bTF then
          Exit;

     if (stxMaker.Caption = '') then
     begin
          MessageBox (Self.Handle, '제조회사를 입력하세요.', pMsgTitle, mb_IconInformation);
          cboMaker.SetFocus;
          Result := True;
     end;
end;

procedure TGE5204S0.bbtSearchClick (Sender: TObject);
begin
     if CheckData (True) then
          Exit;

     with CDSet1 do
     begin
          Close;
          SQL.Clear;
          //ge2_d_03.sql geu_sel_GEUSDODT:
          SQL.Text := ' select                                                   '
               + '         A.SEQ               A_SEQ                        '
               + '      ,  A.RECE_DEPT_CD      A_RECE_DEPT_CD               '
               + '      ,  A.MTR_CNT           A_MTR_CNT                    '
               + '      ,  B.LINE_NO           B_LINE_NO                    '
               + '      ,  B.ASSET_CLS         B_ASSET_CLS                  '
               + '      ,  B.MTR_CD            B_MTR_CD                     '
               + '      ,  B.MTR_SUBCD         B_MTR_SUBCD                  '
               + '      ,  B.QTY               B_QTY                        '
               + '      ,  C.MTR_NM_KOR        C_MTR_NM_KOR                 '
               + '      ,  C.SZ                C_SZ                         '
               + '      ,  C.MGT_DEPT          C_MGT_DEPT                   '
               + '      ,  D.UNT               D_UNT                        '
               + '      ,  D.CURR_STCK_QTY     D_CURR_STCK_QTY              '
               + '      ,  convert(varchar,'''') StateFlg                   '
               + '  from   GEUSDOCT A, GEUSDODT B, GEMTCDIT C, GEUSDSTT D   '
               + ' where   D.USE_DEPT_CD  = A.DEPT_CD                       '
               //2005-01-15                + '   and   D.MANA_DEPT_CD = C.MGT_DEPT                      '
          + '   and   D.ASSET_CLS    = B.ASSET_CLS                     '
               + '   and   D.MTR_CD       = B.MTR_CD                        '
               + '   and   D.MTR_SUBCD    = B.MTR_SUBCD                     '
               + '   and   C.ASSET_CLS    = B.ASSET_CLS                     '
               + '   and   C.MTR_CD       = B.MTR_CD                        '
               + '   and   C.MTR_SUBCD    = B.MTR_SUBCD                     '
               + '   and   C.BUY_REQ_YN   = ''Y''                           '
               + '   and   B.TOUT_CLS     = A.TOUT_CLS                      '
               + '   and   B.DEPT_CD      = A.DEPT_CD                       '
               + '   and   B.YR           = A.YR                            '
               + '   and   B.SEQ          = A.SEQ                           '
               + '   and   A.TOUT_CLS     = :TOUT_CLS                       '
               + '   and   A.DEPT_CD      = :DEPT_CD                        '
               + '   and   A.TOUT_DTE     = :TOUT_DTE                       ';

          parameters.ParamByName ('TOUT_CLS').Value := stxType.Caption;
          parameters.ParamByName ('DEPT_CD').Value := edtDept.Text;
          parameters.ParamByName ('TOUT_DTE').Value := FormatDateTime ('yyyy-mm-dd', dtpDate.Date);
          Open;
     end;

end;

procedure TGE5204S0.dbgrdDataEnter (Sender: TObject);
begin
     if CheckData (True) then
          Exit;
     if CDset1.Active then
          Exit;

     bbtSearchClick (Sender);
end;

procedure TGE5204S0.btn8204Click (Sender: TObject);
begin
     GE8204S0 := ShowClientWindow (TGE8204S0, GE8204S0);
     GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE5204S0.dbgrdDataColExit (Sender: TObject);
var
     sAsset, sCd, sSub: string;

     function GetItemData: Boolean;
     begin
          Result := True;
          with CDSet2 do
          begin
               Close;
               SQL.Clear;
               //ge2_d_03.sql gem_sel_GEMTCDIT_19:
               SQL.Text := '  select                                       '
                    + '        A.MTR_NM_KOR          A_MTR_NM_KOR     '
                    + '     ,  A.SZ                  A_SZ             '
                    + '     ,  A.MGT_DEPT            A_MGT_DEPT       '
                    + '     ,  B.UNT                 B_UNT            '
                    + '     ,  B.CURR_STCK_QTY       B_CURR_STCK_QTY  '
                    + '   from GEMTCDIT A, GEUSDSTT B                 '
                    + '  where B.ASSET_CLS    = A.ASSET_CLS           '
                    + '    and B.MTR_CD       = A.MTR_CD              '
                    + '    and B.MTR_SUBCD    = A.MTR_SUBCD           '
                    //2005-01-15                   + '    and B.MANA_DEPT_CD = A.MGT_DEPT            '
               + '    and B.USE_DEPT_CD  = :I_USE_DEPT_CD        '
                    + '    and A.ASSET_CLS    = :I_ASSET_CLS          '
                    + '    and A.MTR_CD       = :I_MTR_CD             '
                    + '    and A.MTR_SUBCD    = :I_MTR_SUBCD          '
                    + '    and A.BUY_REQ_YN   = ''Y''                 ';

               parameters.ParamByName ('I_ASSET_CLS').Value := sAsset;
               parameters.ParamByName ('I_MTR_CD').Value := sCd;
               parameters.ParamByName ('I_MTR_SUBCD').Value := sSub;
               parameters.ParamByName ('I_USE_DEPT_CD').Value := edtDept.Text;
               Open;
               if (RecordCount > 0) then
               begin
                    Result := False;
                    CDSet1.FieldByName ('C_MTR_NM_KOR').AsString := FieldByName ('A_MTR_NM_KOR').AsString;
                    CDSet1.FieldByName ('C_SZ').AsString := FieldByName ('A_SZ').AsString;
                    CDSet1.FieldByName ('D_UNT').AsString := FieldByName ('B_UNT').AsString;
                    CDSet1.FieldByName ('C_MGT_DEPT').AsString := FieldByName ('A_MGT_DEPT').AsString;
                    CDSet1.FieldByName ('D_CURR_STCK_QTY').AsFloat := FieldByName ('B_CURR_STCK_QTY').AsFloat;
                    CDSet1.FieldByName ('B_QTY').AsFloat := FieldByName ('B_CURR_STCK_QTY').AsFloat;
               end;
               Close;
          end;
     end;

begin
     if not (CDSet1.State in [dsEdit, dsInsert]) then
          Exit;

     case dbgrdData.SelectedIndex of
          0..1:
               begin
                    CDSet1.FieldByName ('B_ASSET_CLS').AsString := '1';
                    if CDSet1.FieldByName ('B_MTR_SUBCD').IsNull then
                         CDSet1.FieldByName ('B_MTR_SUBCD').AsString := '01';

                    sAsset := CDSet1.FieldByName ('B_ASSET_CLS').AsString;
                    sCd := CDSet1.FieldByName ('B_MTR_CD').AsString;
                    sSub := CDSet1.FieldByName ('B_MTR_SUBCD').AsString;

                    CDTmp.Clone (CDSet1);
                    if CDTmp.Locate ('B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
                         VarArrayOf ([sAsset, sCd, sSub]), []) then
                    begin
                         MessageBox (Self.Handle, '중복된 자료입니다.', pMsgTitle, MB_ICONWARNING);
                         Abort;
                         Exit;
                    end;

                    if GetItemData then
                    begin
                         MessageBox (Self.Handle, '물품정보가 없습니다.', pMsgTitle, MB_ICONWARNING);
                         Abort;
                         Exit;
                    end;

                    dbgrdData.SelectedIndex := 6; // 반납수량
               end; { 0..1 end }
     end; { case end }
end;

procedure TGE5204S0.btnSaveClick (Sender: TObject);
var
     rv, nTot, nDel: LongInt;
     sMstSave: string;
     ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO, MGT_DEPT, QTY, oldQTY,
          STATE_FLG, REAL_QTY, DMD_QTY: Variant;

     procedure CreateVariant;
     begin
          nTot := (CDSet1.RecordCount - 1);

          ASSET_CLS := VarArrayCreate ([0, nTot], varOleStr);
          MTR_CD := VarArrayCreate ([0, nTot], varOleStr);
          MTR_SUBCD := VarArrayCreate ([0, nTot], varOleStr);
          LINE_NO := VarArrayCreate ([0, nTot], varOleStr);
          MGT_DEPT := VarArrayCreate ([0, nTot], varOleStr);
          QTY := VarArrayCreate ([0, nTot], varOleStr);
          oldQTY := VarArrayCreate ([0, nTot], varOleStr);
          STATE_FLG := VarArrayCreate ([0, nTot], varOleStr);
          DMD_QTY := VarArrayCreate ([0, nTot], varOleStr);
          REAL_QTY := VarArrayCreate ([0, nTot], varOleStr);
     end;

begin
     if (CDSet1.State in [dsEdit, dsInsert]) then
          CDSet1.Post;

     if (edtSeq.Text = '0') then
     begin
          if CheckData (False) then
               Exit;
          sMstSave := 'I';
     end
     else
          sMstSave := 'E';
     if (TBitBtn (Sender).Name = 'btnDelete') then
     begin
          sMstSave := 'D';
          if (MessageBox (Self.Handle, '불출번호에 해당하는 모든 자료를 삭제합니다.'#13 +
               '삭제 작업을 계속할까요?', pMsgTitle,
               MB_ICONQUESTION + MB_YESNO) = idNo) then
               Exit;
     end;

     ShowWait (2, Self);
     Application.ProcessMessages;

     CreateVariant;
     nTot := 0;
     nDel := 0;
     with CDSet1 do
     begin
          DisableControls;
          First;

          while not (EOF) do
          begin
               if (sMstSave = 'D') or (FieldByName ('StateFlg').AsString <> '') then
               begin
                    ASSET_CLS[nTot] := FieldByName ('B_ASSET_CLS').AsString;
                    MTR_CD[nTot] := FieldByName ('B_MTR_CD').AsString;
                    MTR_SUBCD[nTot] := FieldByName ('B_MTR_SUBCD').AsString;
                    LINE_NO[nTot] := FieldByName ('B_LINE_NO').AsString;
                    MGT_DEPT[nTot] := FieldByName ('C_MGT_DEPT').AsString;
                    QTY[nTot] := FieldByName ('B_QTY').AsString;
                    DMD_QTY[nTot] := '0';
                    REAL_QTY[nTot] := '0';

                    oldQTY[nTot] := '0';
                    if (sMstSave = 'D') or (FieldByName ('StateFlg').AsString = '삭제') then
                    begin
                         STATE_FLG[nTot] := 'D';
                         Inc (nDel);
                    end
                    else if (FieldByName ('StateFlg').AsString = '추가') then
                         STATE_FLG[nTot] := 'I'
                    else
                    begin
                         STATE_FLG[nTot] := 'E';
                         oldQTY[nTot] := lstQty.Items.Values[FieldByName ('B_MTR_CD').AsString +
                              FieldByName ('B_MTR_SUBCD').AsString];
                    end;
                    Inc (nTot);
               end;
               Next;
          end;
          EnableControls;
     end;

     if (nTot <= 0) then
     begin
          HideWait (Self);
          MessageBox (Self.Handle, '변경된 자료가 없습니다.', pMsgTitle, mb_IconInformation);
          Exit;
     end;

     if (stxCnt.Caption = IntToStr (nDel)) then
          sMstSave := 'D';

     rv := ge2_t_08_019 (stxType.Caption, edtDept.Text, stxYear.Caption, edtSeq.Text,
          cboMaker.Text, DateToStr (dtpDate.Date),
          '8',
          'Y', //2005-01-13 BACK_YN재정의 (N,null-일반불출, Y-반납, A-일반약품조정, B-통계약품조정,D-일반물품조정
          IntToStr (CDSet1.RecordCount),
          IntToStr (nTot),
          uInfo.s_UserId, // 수정자
          DateToStr (Date), // 수정일
          sMstSave, ASSET_CLS, MTR_CD, MTR_SUBCD, LINE_NO,
          MGT_DEPT, QTY, oldQTY, STATE_FLG);

     HideWait (Self);
     if (rv <= 0) then
     begin
          Exit;
     end;

     edtSeq.Text := IntToStr (rv);
     bbtSearchClick (bbtSearch);
     btnSave.Enabled := False;
     MessageBox (Self.Handle, '변경사항을 저장 완료했습니다.', pMsgTitle, MB_ICONINFORMATION);
end;

procedure TGE5204S0.dsr1StateChange (Sender: TObject);
begin

     btnSave.Enabled := True;
end;

procedure TGE5204S0.cboMakerExit (Sender: TObject);
begin
     stxMaker.Caption := GetMakerNM (cboMaker.Text);
end;

procedure TGE5204S0.edtDeptExit (Sender: TObject);
begin
     stxDept.Caption := GetDeptNM (edtDept.Text);
end;

procedure TGE5204S0.FormKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (ActiveControl is TDBGrid) then
          Exit;
     if (Key = vk_Return) then
          SelectNext (ActiveControl, True, True);
end;

procedure TGE5204S0.dtpDateChange (Sender: TObject);
begin
     stxYear.Caption := FormatDateTime ('yyyy', dtpDate.Date);
     CDSet1.Close;
end;

procedure TGE5204S0.DBNavigator1BeforeAction (Sender: TObject;
     Button: TNavigateBtn);
begin
     with CDSet1 do
     begin
          if (State in [dsEdit, dsInsert]) then
               Exit;

          case Button of
               nbDelete:
                    if (FieldByName ('StateFlg').AsString <> '추가') then
                    begin
                         Dec (nTotCnt);
                         Edit;
                         FieldByName ('StateFlg').AsString := '삭제';
                         Post;
                         Abort;
                    end;
               nbRefresh:
                    begin
                         if (FieldByName ('StateFlg').AsString = '삭제') then
                         begin
                              Inc (nTotCnt);
                              Edit;
                              FieldByName ('StateFlg').AsString := '';
                              Post;
                         end;
                         Abort;
                    end;
          end; { case end }
     end;
end;

procedure TGE5204S0.dbgrdDataKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     case Key of
          vk_Return:
               begin
                    PostMessage (dbgrdData.Handle, wm_KeyDown, vk_Tab, 0);
                    Key := 0;
               end;
          vk_Down:
               if (CDSet1.State = dsInsert) then
                    Key := 0;
     end;
end;

procedure TGE5204S0.CDSet1AfterOpen (DataSet: TDataSet);
begin
     with DataSet do
     begin
          DisableControls;
          while not (EOF) do
          begin
               lstQty.Items.Add (FieldByName ('B_MTR_CD').AsString +
                    FieldByName ('B_MTR_SUBCD').AsString + '=' +
                    FieldByName ('B_QTY').AsString);
               Next;
          end;

          cboMaker.Text := FieldByName ('A_RECE_DEPT_CD').AsString;
          stxMaker.Caption := GetMakerNM (cboMaker.Text);
          try
               nLineNo := FieldByName ('B_LINE_NO').AsInteger;
               nTotCnt := FieldByName ('A_MTR_CNT').AsInteger;
               edtSeq.Text := IntToStr (FieldByName ('A_SEQ').AsInteger);
          except
               nLineNo := 0;
               nTotCnt := 0;
               edtSeq.Text := '0';
          end;
          First;
          EnableControls;
     end;

     stxCnt.Caption := IntToStr (nTotCnt);
     btnDelete.Enabled := True;
end;

procedure TGE5204S0.CDSet1AfterPost (DataSet: TDataSet);
begin
     stxCnt.Caption := IntToStr (nTotCnt);
end;

procedure TGE5204S0.CDSet1BeforeClose (DataSet: TDataSet);
begin
     btnDelete.Enabled := False;
     btnSave.Enabled := False;
     lstQty.Clear;
end;

procedure TGE5204S0.CDSet1BeforeInsert (DataSet: TDataSet);
begin
     dbgrdData.SelectedIndex := 6; // 반납수량
end;

procedure TGE5204S0.CDSet1BeforePost (DataSet: TDataSet);
begin
     if (CDSet1.State = dsInsert) then
          Inc (nTotCnt);
end;

procedure TGE5204S0.CDSet1AfterEdit (DataSet: TDataSet);
begin
     with CDSet1 do
     begin
          if (FieldByName ('StateFlg').AsString = '') then
               FieldByName ('StateFlg').AsString := '수정';
     end;
end;

procedure TGE5204S0.CDSet1NewRecord (DataSet: TDataSet);
begin
     with CDSet1 do
     begin
          Inc (nLineNo);
          FieldByName ('B_ASSET_CLS').AsString := '1';
          FieldByName ('B_LINE_NO').AsInteger := nLineNo;
          FieldByName ('StateFlg').AsString := '추가';
     end;
end;

end.
