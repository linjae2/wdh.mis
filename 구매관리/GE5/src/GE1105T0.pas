{==============================================================================
   파일이름 : GE1105T0
   관련화면 : GE1105S0
   작성일자 : 1998.
   작 성 자 : 김 태훈
   파일설명 : 구매/재고 청구관리 물품청구SET관리
   수정이력 : 사용부서 재고물품의 적정재고 insert/edit한다.
              관리부서가 같은것만 추가한다.
 ==============================================================================}
unit GE1105T0;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     ExtCtrls,
     StdCtrls,
     Db,
     Buttons,
     DBCtrls,
     Grids,
     DBGrids,
     variants,
     ADODB,
     Dialogs;

type
     TGE1105S0 = class (TForm)
          Panel7: TPanel;
          DS1: TDataSource;
          DS0: TDataSource;
          Panel2: TPanel;
          Label9: TLabel;
          bbt_Query: TBitBtn;
          Edit_DeptCd: TEdit;
          Dept_StaticTxt1: TStaticText;
          Bevel1: TBevel;
          edtMgt: TEdit;
          spbDept: TSpeedButton;
          CDSet0: TADOQuery;
          CDSet1: TADOQuery;
          CDSet_Cloned: TADOQuery;
          CDSet2: TADOQuery;
          CDS_Stand: TADOQuery;
          ADOQuery9: TADOQuery;
          Label1: TLabel;
          CDSet0DEPT_CD: TStringField;
          CDSet0DMD_SET_CD: TStringField;
          CDSet0SET_NM: TStringField;
          CDSet0StateFlag: TStringField;
          Memo1: TMemo;
          Panel3: TPanel;
          Panel4: TPanel;
          dbgd0: TDBGrid;
          Splitter1: TSplitter;
          Panel5: TPanel;
          dbgd1: TDBGrid;
          Panel6: TPanel;
          DBGrid1: TDBGrid;
          Splitter2: TSplitter;
          Panel8: TPanel;
          BitBtn1: TBitBtn;
          Panel9: TPanel;
          DBNavigator1: TDBNavigator;
          CDSet_Delete: TADOQuery;
          DS_Delete: TDataSource;
          Panel10: TPanel;
          bbtExit: TBitBtn;
          bbtDelete: TBitBtn;
          bbtMtr_find: TBitBtn;
          bbtSelect: TBitBtn;
          bbt_Print: TBitBtn;
          BitBtn: TBitBtn;
          bbtSave: TBitBtn;
          procedure FormClose (Sender: TObject; var Action: TCloseAction);
          procedure bbtExitClick (Sender: TObject);
          procedure bbtMtr_findClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure bbt_QueryClick (Sender: TObject);
          procedure bitBtnOnClick (Sender: TObject);
          procedure bbtSaveClick (Sender: TObject);
          procedure dbgd1ColExit (Sender: TObject);
          procedure bbtSelectClick (Sender: TObject);
          procedure Edit_DeptCdExit (Sender: TObject);
          procedure DS1StateChange (Sender: TObject);
          procedure DBNavigator1BeforeAction (Sender: TObject;
               Button: TNavigateBtn);
          procedure CDSet1AfterPost (DataSet: TDataSet);
          procedure CDSet1BeforeInsert (DataSet: TDataSet);
          procedure DS1DataChange (Sender: TObject; Field: TField);
          procedure dbgd1KeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure FormKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure CDSet1BeforePost (DataSet: TDataSet);
          procedure FormActivate (Sender: TObject);
          procedure spbDeptClick (Sender: TObject);
          procedure bbt_PrintClick (Sender: TObject);
          procedure dbgd0ColExit (Sender: TObject);
          procedure DBNavigator1Click (Sender: TObject; Button: TNavigateBtn);
          procedure CDSet1NewRecord (DataSet: TDataSet);
          procedure CDSet1AfterEdit (DataSet: TDataSet);
          procedure BitBtnClick (Sender: TObject);
          procedure CDSet1AfterScroll (DataSet: TDataSet);
          procedure CDSet1AfterOpen (DataSet: TDataSet);
          procedure CDSet0AfterOpen (DataSet: TDataSet);
          procedure CDSet0BeforeInsert (DataSet: TDataSet);
          procedure CDSet0AfterScroll (DataSet: TDataSet);
          procedure CDSet0AfterEdit (DataSet: TDataSet);
          procedure FormShow (Sender: TObject);
          procedure CDSet0NewRecord (DataSet: TDataSet);
          procedure CDSet0BeforePost (DataSet: TDataSet);
          procedure CDSet0AfterPost (DataSet: TDataSet);
          procedure FormDestroy (Sender: TObject);
          procedure BitBtn1Click (Sender: TObject);

     private
          { Private declarations }
          pMsgTitle: PChar;
          pop: Boolean;
     public
          { Public declarations }
          sOwner: string;
          hOwner: THandle;
     end;

var
     GE1105S0: TGE1105S0;

implementation

uses DBT0,
     GEWait,
     GEFunc,
     GE8206T0,
     ge2_t_02_c,
     GE8204T0,
     GE1105B0,
     DBT1;
//   GE8204T0, ge2_t_02_c, DModule3, GE1101T0, GEWait, GEFunc, GE1102T0,
//  GE8206T0, GE1105B0;

{$R *.DFM}

procedure TGE1105S0.FormCreate (Sender: TObject);
begin
  Edit_DeptCd.Text := s_WDeptCD;
  //Edit_DeptCd.Text := s_DeptCd;
  Dept_StaticTxt1.Caption := GetDeptNm (Edit_DeptCd.Text);

  pMsgTitle := StrAlloc (256);
  StrPCopy (pMsgTitle, '청구물품 SET 관리');
end;

procedure TGE1105S0.FormActivate (Sender: TObject);
var
     i, nPos: Integer;
     sSubCD, sAsset, sCD: string;
begin
  if sDeptCd <> '' then begin
    Edit_DeptCd.Text := sDeptCd;
    Dept_StaticTxt1.Caption := sDeptNm;
    //2004-09-06 bbt_QueryClick(Sender);
  end;

   if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;     
{
     GE8204S0.hCallForm := 0;
     //   ShowWait(5, Self);
     ShowWait (10, Self);
     Application.ProcessMessages;

     if (CDSet1.RecordCount = 1) and (CDSet1.FieldByName ('MTR_CD').AsString = '') then
          CDSet1.Edit;
     for i := 0 to (GE8204S0.slMarkItem.Count - 1) do
     begin // 담아온 내용을 수행
          sSubCD := GE8204S0.slMarkItem.Strings[i]; // 자산구분을 가져온다.
          nPos := Pos (':', sSubCD);
          sAsset := Copy (sSubCD, 1, (nPos - 1));
          Delete (sSubCD, 1, nPos);

          nPos := Pos (':', sSubCD); // 물품코드 7자리
          sCD := Copy (sSubCD, 1, (nPos - 1));
          Delete (sSubcd, 1, nPos);
          // 0:0:0 이므로 나머지는 자동으로 부코드로 들어간다.

          with CDSet1 do
          begin
               if not (CDSet1.State in [dsEdit, dsInsert]) then
                    Insert;
               FieldByName ('ASSET_CLS').AsString := sAsset;
               FieldByName ('MTR_CD').AsString := sCD;
               FieldByName ('MTR_SUBCD').AsString := sSubCD;
               FieldByName ('DEL_YN').AsString := 'N';
               dbgd1.SelectedIndex := 0;
               dbgd1ColExit (dbgd1);
          end;
          CDSet1.Post;
     end;

     HideWait (Self);
}     
end;

procedure TGE1105S0.FormClose (Sender: TObject; var Action: TCloseAction);
begin
  StrDispose (pMsgTitle);
  Action := caFree;
end;

procedure TGE1105S0.bbtExitClick (Sender: TObject);
begin
     Close;
end;

procedure TGE1105S0.bbtMtr_findClick (Sender: TObject);
begin
  if CDSet0.IsEmpty then begin
    MessageDlg ('등록된 SET이 없습니다.' + #13 + 'SET항목부터 입력하세요', mtInformation, [mbOK], 0);
    Exit;
  end;

     {2004-09-13
     CDSet1.Edit;
     CDSet1.Post;
     }
     if CDSet1.State in [dsEdit] then CDset1.Post;
     GE8204S0 := ShowClientWindow (TGE8204S0, GE8204S0);
     GE8204S0.hCallForm := Self.Handle;
     GE8204S0.FormCreate (Sender);
     //2004-08-30   GE8204S0.bbt_SelectClick(Sender);

end;

procedure TGE1105S0.bbt_QueryClick (Sender: TObject);
begin
  ShowWait (1, Self);
  Application.ProcessMessages;

  with CDSet0 do begin
    Close;
    with SQL do begin
      Clear;
      ADD ('select                                     ');
      ADD ('		distinct DEPT_CD,                       ');
      ADD ('		DMD_SET_CD,                             ');
      ADD ('		SET_NM  ,                               ');
      ADD ('   convert(varchar,'''')   StateFlag       ');
               ADD ('from                                       ');
               ADD ('	GEREQSTT                                  ');
               ADD ('where                                      ');
               ADD ('        DEPT_CD = ''' + Edit_DeptCd.Text + ''' ');
               ADD ('    and SET_NM is not null                 ');
               ADD (' order by DMD_SET_CD                       ');
          end;

          if memo1.Visible then
               memo1.Lines.Add (sql.Text);

          Open;

          if IsEmpty then
          begin
               if CDSet1.Active = True then
                    CDSet1.Close;
          end;
     end;

     with CDSet0 do
     begin
          dbGd0.Columns[0].ReadOnly := not SameText (Trim (FieldByName ('DMD_SET_CD').AsString), EmptyStr);
     end;

     HideWait (Self);
     dbgd0.SelectedIndex := 0;
     dbgd0.SetFocus;

end;

procedure TGE1105S0.bitBtnOnClick (Sender: TObject);
var
     rv: LongInt;
     strDelSetMtrCd: string;
begin
     strDelSetMtrCd := '';
     with CDSet0 do
     begin
          strDelSetMtrCd := Trim (FieldByName ('DMD_SET_CD').AsString) + ' - ' +
               Trim (FieldByName ('SET_NM').AsString) + ' 해당하는 모든 자료를 삭제합니다. ' + #13 +
               '모두 삭제 하시겠습니까?'
     end;

     if MessageDlg (strDelSetMtrCd, mtConfirmation, [mbYes, mbNo], 0) = mrNo then
          Exit;
     rv := ge2_t_02_021 (Edit_DeptCd.Text,
          CDSet0.FieldByName ('DMD_SET_CD').AsString);

     if rv <= 0 then
     begin
          MessageBox (Self.Handle, '삭제가 되지 않았습니다.', pMsgTitle, mb_IconWarning);
          Exit;
     end;

     CDSet0.Delete;
     MessageBox (Self.Handle, '성공적으로 삭제되었습니다.', pMsgTitle, mb_IconInformation);
end;

procedure TGE1105S0.bbtSaveClick (Sender: TObject);
var
     rv: LongInt;
     nTot: LongInt;
     count: Integer;
     i: Integer;
     ASSET_CLS, MTR_CD, MTR_SUBCD, SOME_STCK, QTY, StateFlag: Variant;

     procedure CreateVariant;
     begin
          nTot := CDSet1.RecordCount - 1;

          ASSET_CLS := VarArrayCreate ([0, nTot], varOleStr);
          MTR_CD := VarArrayCreate ([0, nTot], varOleStr);
          MTR_SUBCD := VarArrayCreate ([0, nTot], varOleStr);
          SOME_STCK := VarArrayCreate ([0, nTot], varOleStr);
          QTY := VarArrayCreate ([0, nTot], varOleStr);
          StateFlag := VarArrayCreate ([0, nTot], varOleStr);
     end;

begin
     //   if (CDSet1.State in [dsEdit, dsInsert]) then begin
     //      MessageBox(Self.Handle, '추가/수정을 완료하십시오.', pMsgTitle, mb_IconInformation);
     //      dbgd1.SetFocus;
     //      Exit;
     //   end;
     if (CDSet1.State in [dsEdit, dsInsert]) then
          CDSet1.Post; //2005-01-04
     CDSet1.First;

     ShowWait (2, Self);
     Application.ProcessMessages;

     CreateVariant;
     nTot := 0;
     count := CDSet1.RecordCount;

     with CDSet1 do
     begin
          DisableControls;
          while not EOF do
          begin
               if (FieldByName ('StateFlag').AsString = '추가') then
                    StateFlag[nTot] := 'I'
               else if (FieldByName ('StateFlag').AsString = '수정') then
                    StateFlag[nTot] := 'E'
               else if (FieldByName ('StateFlag').AsString = '삭제') then
                    StateFlag[nTot] := 'D'
               else
               begin
                    Next;
                    Continue;
               end;
               //         ASSET_CLS[nTot] := FieldByName('ASSET_CLS').AsString;
               ASSET_CLS[nTot] := FieldByName ('ASSET_CLS').AsString;
               MTR_CD[nTot] := FieldByName ('MTR_CD').AsString;
               MTR_SUBCD[nTot] := FieldByName ('MTR_SUBCD').AsString;
               SOME_STCK[nTot] := FieldByName ('SOME_STCK').AsString;
               QTY[nTot] := FieldByName ('QTY').AsString;
               Next;
               inc (nTot);
          end;
          EnableControls;
     end;

     if (nTot <= 0) then
     begin
          HideWait (Self);
          MessageBox (Self.Handle, '변경된 자료가 없습니다.', pMsgTitle, mb_IconInformation);
          Exit;
     end;

     rv := ge2_t_02_022 (Edit_DeptCd.Text,
          CDSet0.FieldByName ('DMD_SET_CD').AsString,
          CDSet0.FieldByName ('SET_NM').AsString,
          edtMgt.Text,
          FormatDateTime ('YYYY-MM-DD', Date),
          count,
          ASSET_CLS,
          MTR_CD,
          MTR_SUBCD,
          SOME_STCK,
          QTY,
          StateFlag);

     HideWait (Self);

     MessageBox (Self.Handle, '변경 사항을 저장했습니다.', pMsgTitle, mb_IconInformation);
     if Sender <> nil then //2005-01-04 CDSet0BeforePost에서 저장이벤트 호출일경우는 제외
          bbt_QueryClick (Sender);

     {
     with CDSet1 do begin
            Active := False;
         with SQL do begin
            Clear;
            ADD('Select                                       ');
            ADD('          A.ASSET_CLS             ASSET_CLS,');
            ADD('          A.MTR_CD                MTR_CD,   ');
            ADD('          A.MTR_SUBCD             MTR_SUBCD,');
            ADD('          isnull(A.QTY, 0)           QTY,     ');
            ADD('          B.MGT_DEPT              MGT_DEPT, ');
            ADD('          B.MTR_NM_KOR            MTR_NM_KOR, ');
            ADD('          B.SZ                    SZ,       ');
            ADD('          isnull(C.UNT, B.UNT)       UNT,      ');
            ADD('          C.CONV_UNT		CASE_UNT, 						');
            ADD('          B.ACCT_CD               ACCT_CD, 	 ');
            ADD('          isnull(C.SOME_STCK, 0)     SOME_STCK, ');
            ADD('          ''수정'' 			StateFlag ');
            ADD('from                                              ');
            ADD('        GEREQSTT A, GEMTCDIT B, GEUSDSTT C        ');
            ADD('Where                                             ');
            ADD('	A.ASSET_CLS    = B.ASSET_CLS              ');
            ADD('    and A.MTR_CD       = B.MTR_CD                 ');
            ADD('    and A.MTR_SUBCD    = B.MTR_SUBCD              ');
            ADD('    and B.BUY_REQ_YN = ''Y''                        ');
            ADD('    and A.DEPT_CD      *= C.USE_DEPT_CD         ');
            ADD('    and A.ASSET_CLS    *= C.ASSET_CLS           ');
            ADD('    and A.MTR_CD       *= C.MTR_CD              ');
            ADD('    and A.MTR_SUBCD    *= C.MTR_SUBCD           ');
            ADD('    and A.DEPT_CD      = '''+Edit_DeptCd.Text+'''                                ');
            ADD('    and A.DMD_SET_CD   = '''+CDSet0.FieldByName('DMD_SET_CD').AsString+'''                             ');
        end;
          Active := True;
       end;
       }
    //   FlagClear(CDSet1, 'StateFlag');
end;

procedure TGE1105S0.dbgd1ColExit (Sender: TObject);
var
     sAssetCls, sMtrCd, sSubCd: string;
begin
     if (CDSet1.State = dsBrowse) then
          exit;

     case dbgd1.SelectedIndex of
          0..1:
               begin

                    if CDSet1.FieldByName ('ASSET_CLS').IsNull then
                         CDSet1.FieldByName ('ASSET_CLS').AsString := '1';
                    if CDSet1.FieldByName ('MTR_SUBCD').IsNull then
                         CDSet1.FieldByName ('MTR_SUBCD').AsString := '01';

                    sAssetCls := CDSet1.FieldByName ('ASSET_CLS').AsString;
                    sMtrCd := CDSet1.FieldByName ('MTR_CD').AsString;
                    sSubCd := CDSet1.FieldByName ('MTR_SUBCD').AsString;

                    CDSet_Cloned.Clone (CDSet1);
                    if CDSet_Cloned.Locate ('ASSET_CLS;MTR_CD;MTR_SUBCD',
                         VarArrayOf ([sAssetCls, sMtrCd, sSubCd]), []) then
                    begin
                         HideWait (Self);
                         MessageBox (Self.Handle, Pchar ('물품코드 ' + CDSet1.FieldByName ('MTR_CD').AsString + '가 이미 존재합니다.'), pMsgTitle,
                              mb_IconWarning);
                         CDSet1.Cancel;
                         CDSet1.Append;
                         Abort;
                         Exit;
                    end;

                    // 물품코드를 입력시 오른쪽 칼럼에 조회결과를 보이기 위해 조건 검색.
                    if (sMtrCd = '') then
                    begin
                         HideWait (Self);
                         // MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconInformation);
                         dbgd1.SelectedField := CDSet1.FieldByName ('MTR_CD');
                         Abort;
                         Exit;
                    end;

                    CDSet2.Active := False;
                    with CDSet2 do
                    begin
                         with SQL do
                         begin
                              Clear;
                              ADD (' select 	MGT_DEPT,               ');
                              ADD ('		ACCT_CD,                      ');
                              ADD ('		MTR_NM_KOR,                   ');
                              ADD ('		SZ,                           ');
                              ADD ('		UNT,                          ');
                              ADD ('	  CASE_UNT,                     ');
                              ADD ('	  ASSET_CLS                     ');
                              ADD ('   from                          ');
                              ADD ('        GEMTCDIT                 ');
                              ADD ('  where MTR_CD    = ''' + sMtrCd + ''' ');
                              ADD ('	   and ASSET_CLS in (''1'') '); //2005-01-05 재고자산으로 자산구분 한정
                              //              ADD('	ASSET_CLS = '''+sAssetCls+'''   ');
                              //              ADD('    and MTR_CD    = '''+sMtrCd+'''    ');
                              ADD ('    and MTR_SUBCD = ''' + sSubCd + ''' ');
                              ADD ('    and BUY_REQ_YN = ''Y''         ');
                         end;
                         Open;
                         if (RecordCount <= 0) then
                         begin
                              HideWait (Self);
                              MessageBox (Self.Handle, '해당 물품정보가 없습니다.', pMsgTitle, mb_IconWarning);
                              CDSet1.Cancel; //2005-01-03
                              CDSet1.Append;
                              Close;
                              Abort;
                              Exit;
                         end;

                         if (edtMgt.Text = '') then
                              edtMgt.Text := FieldByName ('MGT_DEPT').AsString;
                         if (edtMgt.Text <> FieldByName ('MGT_DEPT').AsString) then
                         begin
                              HideWait (Self);
                              MessageBox (Self.Handle, '해당 관리부서가 다릅니다.', pMsgTitle, mb_IconWarning);
                              Close;
                              Abort;
                              Exit;
                         end;

                         CDSet1.FieldByName ('ASSET_CLS').AsString := FieldByName ('ASSET_CLS').AsString;
                         //            CDSet1.FieldByName('MTR_SUBCD').AsString  := sSubCd;
                         CDSet1.FieldByName ('MGT_DEPT').AsString := FieldByName ('MGT_DEPT').AsString;
                         CDSet1.FieldByName ('MTR_NM_KOR').AsString := FieldByName ('MTR_NM_KOR').AsString;
                         CDSet1.FieldByName ('SZ').AsString := FieldByName ('SZ').AsString;
                         CDSet1.FieldByName ('UNT').AsString := FieldByName ('UNT').AsString;
                         //            CDSet1.FieldByName('CASE_UNT').AsString   := FieldByName('CASE_UNT').AsString;
                         CDSet1.FieldByName ('ACCT_CD').AsString := FieldByName ('ACCT_CD').AsString;
                         CDSet1.FieldByName ('QTY').AsFloat := 0;
                         Close;
                    end; // with EP2 end

                    with CDS_Stand do
                    begin
                         with SQL do
                         begin
                              Clear;
                              ADD ('select                                                ');
                              ADD ('	isnull(CURR_STCK_QTY, 0) 	CURR_STCK_QTY,');
                              ADD ('	isnull(SOME_STCK, 0) 	SOME_STCK,            ');
                              ADD ('	UNT			UNT,                  ');
                              ADD ('	CONV_UNT		CONVUNT               ');
                              ADD ('from                                                  ');
                              ADD ('	GEUSDSTT                                      ');
                              ADD ('where                                                 ');
                              ADD ('	USE_DEPT_CD = ''' + Edit_DeptCd.Text + '''              ');
                              ADD ('    and ASSET_CLS   = ''' + sAssetCls + '''                ');
                              ADD ('    and MTR_CD      = ''' + sMtrCd + '''                   ');
                              ADD ('    and MTR_SUBCD   = ''' + sSubCd + '''                ');
                         end;
                         Open;
                         if (RecordCount > 0) then
                         begin
                              CDSet1.FieldByName ('SOME_STCK').AsFloat := FieldByName ('SOME_STCK').AsFloat;
                              CDSet1.FieldByName ('UNT').AsString := FieldByName ('UNT').AsString;
                              CDSet1.FieldByName ('CASE_UNT').AsString := FieldByName ('CONVUNT').AsString;
                         end
                         else
                              CDSet1.FieldByName ('SOME_STCK').AsFloat := 0;
                         Close;
                    end;

                    dbgd1.SelectedIndex := 7; // 청구예정수량
               end; // case 0..1 RecNo end
     end; // case ends....

end;

procedure TGE1105S0.bbtSelectClick (Sender: TObject);
begin
     {
        dbgd0.ReadOnly := False;
        dbgd1.ReadOnly := False;

        if (sOwner = '') then Exit;
        BringWindowToTop(hOwner);
        Application.ProcessMessages;

        if (sOwner = 'GE1101S0') then // 청구
           with GE1101S0.CDSet1 do begin
              CDSet1.First;
              while not CDSet1.EOF do begin
                 // 추가 하고자 하는 CDSet의 상태 점검.
                 if (State in [dsEdit, dsInsert]) then Cancel;
                 Insert;
                 FieldByName('B_ASSET_CLS').Value
                            := CDSet1.FieldByName('ASSET_CLS').AsString;
                 FieldByName('B_MTR_CD').Value
                            := CDSet1.FieldByName('MTR_CD').AsString;
                 FieldByName('B_MTR_SUBCD').Value
                            := CDSet1.FieldByName('MTR_SUBCD').AsString;

                 GE1101S0.dbgd1.SelectedIndex := 0;
                 GE1101S0.dbgd1ColExit(GE1101S0.dbgd1);
                 FieldByName('B_DMD_QTY').Value
                            := CDSet1.FieldByName('QTY').AsString;
                 if State = dsInsert then Post;
                 CDSet1.Next;
                 Application.ProcessMessages;
              end; // WHILE END
           end // WITH GE1101S0 END
        else
           with GE1102S0.CDSet1 do begin // 간호청구
              CDSet1.First;
              while not CDSet1.EOF do begin
                 // 추가 하고자 하는 CDSet의 상태 점검.
                 if State in [dsEdit, dsInsert] then Cancel;
                 Insert;
                 FieldByName('B_ASSET_CLS').Value
                            := CDSet1.FieldByName('ASSET_CLS').AsString;
                 FieldByName('B_MTR_CD').Value
                            := CDSet1.FieldByName('MTR_CD').AsString;
                 FieldByName('B_MTR_SUBCD').Value
                            := CDSet1.FieldByName('MTR_SUBCD').AsString;

                 GE1102S0.dbgd1.SelectedIndex := 0;
                 GE1102S0.dbgd1ColExit(nil);
                 FieldByName('B_DMD_QTY').Value
                            := CDSet1.FieldByName('QTY').AsString;
                 if State = dsInsert then Post;
                 CDSet1.Next;
                 Application.ProcessMessages;
              end; // WHILE END
           end; // WITH GE1102S0 END
           }
end;

procedure TGE1105S0.Edit_DeptCdExit (Sender: TObject);
begin
     if Edit_DeptCd.Modified then
          Dept_StaticTxt1.Caption := GetDeptNm (Edit_DeptCd.Text);
end;

procedure TGE1105S0.DS1StateChange (Sender: TObject);
begin
     {2004-09-06
        with CDSet1 do
           case State of
              dsEdit :
                 if (FieldByName('StateFlag').AsString = '') then
                    FieldByName('StateFlag').AsString := '수정';
              dsInsert : FieldByName('StateFlag').AsString := '추가';
           end;
          }
end;

procedure TGE1105S0.DBNavigator1BeforeAction (Sender: TObject;
     Button: TNavigateBtn);
begin
     with CDSet1 do
     begin
          if (State in [dsEdit, dsInsert]) then
               Exit;

          case Button of
               nbDelete:
                    if (FieldByName ('StateFlag').AsString <> '추가') then
                    begin
                         Edit;
                         FieldByName ('StateFlag').AsString := '삭제';
                         Post;
                         Abort;
                    end;
               nbRefresh:
                    begin
                         if (FieldByName ('StateFlag').AsString = '삭제') then
                         begin
                              Edit;
                              FieldByName ('StateFlag').AsString := '';
                              Post;
                         end;
                         Abort;
                    end;
          end; { case end }
     end;
end;

procedure TGE1105S0.CDSet1AfterPost (DataSet: TDataSet);
begin
     bbtSave.Enabled := True;
end;

procedure TGE1105S0.dbgd1KeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     case Key of
          vk_Return:
               with TDBGrid (Sender) do
               begin
                    if (Name = 'dbgd1') then
                    begin
                         if dbgd1.SelectedIndex >= 7 then
                         begin
                              dbgd1.DataSource.DataSet.Append;
                              dbgd1.SelectedIndex := 0;
                         end
                         else
                         begin
                              PostMessage (dbgd1.Handle, wm_KeyDown, vk_Tab, 0);
                              Key := 0;
                         end;
                    end
                    else
                    begin
                         if (DataSource.DataSet.State in [dsEdit, dsInsert]) then
                         begin
                              if (SelectedIndex = 0) then
                                   SelectedIndex := 1
                              else
                                   SelectedIndex := 0;
                         end
                         else
                              Key := vk_Tab;
                    end;
               end;
          vk_Up, vk_Down:
               if (TDBGrid (Sender).DataSource.DataSet.State in [dsEdit, dsInsert]) then
                    Key := 0;
     end;
     //if dbgd1.SelectedIndex = 7 then
     // dbgd1.SelectedIndex := 0;
end;

procedure TGE1105S0.CDSet1BeforeInsert (DataSet: TDataSet);
begin
     dbgd1.SelectedIndex := 0;
end;

procedure TGE1105S0.DS1DataChange (Sender: TObject; Field: TField);
var
     bTF: Boolean;
begin
     {   bTF := not((CDSet1.FieldByName('MTR_CD').AsString = '') or
                   (CDSet1.FieldByName('StateFlag').AsString = '추가'));
        dbgd1.Columns[0].ReadOnly := bTF;
        dbgd1.Columns[1].ReadOnly := bTF;
        bbtSave.Enabled := true;
        }
end;

procedure TGE1105S0.FormKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (ActiveControl is TDBGrid) then
          Exit;
     if (Key = vk_Return) then
          SelectNext (ActiveControl, True, True);
end;

procedure TGE1105S0.CDSet1BeforePost (DataSet: TDataSet);
begin
     with CDSet1 do
     begin
          //2005-01-03
          if FieldByName ('MTR_CD').AsString = '' then
          begin
               Cancel;
               Abort;
          end;
          if (FieldByName ('MTR_NM_KOR').AsString = '') then
          begin
               MessageBox (Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconWarning);
               Abort;
               Exit;
          end;
          if (FieldByName ('SOME_STCK').AsFloat > 9999999999) then
          begin
               MessageBox (Self.Handle, '표준수량이 너무 많습니다.', pMsgTitle, mb_IconWarning);
               Abort;
               Exit;
          end;
          if (FieldByName ('QTY').AsFloat > 999999999) then
          begin
               MessageBox (Self.Handle, '청구예정수량이 너무 많습니다.', pMsgTitle, mb_IconWarning);
               Abort;
          end;

          // filter조건에서 빠지지 않도록 기본값 지정..
          if (FieldByName ('DEL_YN').AsString = EmptyStr) then
          begin
               FieldByName ('DEL_YN').AsString := 'N';
          end;
     end;
end;

procedure TGE1105S0.spbDeptClick (Sender: TObject);
begin
  Application.CreateForm (TGE8206S0, GE8206S0);
  GE8206S0.hCallForm := Self.Handle;
  pop := true;
end;

procedure TGE1105S0.bbt_PrintClick (Sender: TObject);
begin
     GE1105R0 := TGE1105R0.Create (Application);

     GE1105R0.QRL_DeptNm.Caption := '부 서 명 : ' + Dept_StaticTxt1.Caption;

     //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
     GE1105R0.QuickRep1.Print;

     GE1105R0.Close;
end;

procedure TGE1105S0.dbgd0ColExit (Sender: TObject);
begin
     {2005-01-04
        if (CDSet0.State <> dsEdit) then exit;

        case dbgd0.SelectedIndex of
           1 : begin
                  CDSet1.Edit;
                  CDSet1.FieldByName('StateFlag').AsString := '수정';
                  CDSet1.Post;
               end;
        end; // case ends....
     }
end;

procedure TGE1105S0.DBNavigator1Click (Sender: TObject;
     Button: TNavigateBtn);
begin
     {
          case Button of
              nbInsert : begin
                    CDSet1.Edit;
              CDSet1.Insert;
                    CDSet1.FieldByName('StateFlag').AsString := '추가';
                 end;
              nbDelete : begin

                    CDSet1.Edit;
                    CDSet1.FieldByName('StateFlag').AsString := '삭제';

                 end;
          end;
     }
end;

procedure TGE1105S0.CDSet1NewRecord (DataSet: TDataSet);
begin
     CDSet1.Edit;
     CDSet1.FieldByName ('StateFlag').Value := '추가';
     {   dbgd1.SelectedField := CDSet1.FieldByName('MTR_CD');  //2004-09-06
        dbgd1.SetFocus;}
end;

procedure TGE1105S0.CDSet1AfterEdit (DataSet: TDataSet);
begin
     with CDSet1 do
     begin
          if FieldByName ('StateFlag').Value <> '추가' then
               FieldByName ('StateFlag').Value := '수정';
     end;
end;

procedure TGE1105S0.BitBtnClick (Sender: TObject);
begin
     if CDSet1.FieldByName ('MTR_CD').AsString = '' then
          exit;
     if MessageDlg (CDSet1.FieldByName ('MTR_CD').AsString + '을 SET 목록에서 삭제 하시겠습니까?',
          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
          ADOQuery9.Close;
          with ADOQuery9 do
          begin
               SQL.Clear;
               with SQL do
               begin
                    ADD (' delete  GEREQSTT                  ');
                    ADD ('  where                            ');
                    ADD ('	(DEPT_CD      =''' + Edit_DeptCd.Text + ''') ');
                    ADD ('    and	(DMD_SET_CD   =''' + CDSet1.FieldByName ('DMD_SET_CD').AsString + ''') ');
                    ADD ('    and	(ASSET_CLS    =''' + CDSet1.FieldByName ('ASSET_CLS').AsString + ''') ');
                    ADD ('    and	(MTR_CD       =''' + CDSet1.FieldByName ('MTR_CD').AsString + ''')    ');
                    ADD ('    and	(MTR_SUBCD    =''' + CDSet1.FieldByName ('MTR_SUBCD').AsString + ''') ');
               end;
          end;

          try
               ADOQuery9.ExecSQL;
          except
               MessageDlg ('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK], 0);
               exit;
          end;
     end;
     CDSet0AfterScroll (nil); //2005-01-10 CDSet1 재오픈

end;

procedure TGE1105S0.CDSet1AfterScroll (DataSet: TDataSet);

var
     bTF: Boolean;
begin
     bTF := not ((CDSet1.FieldByName ('MTR_CD').AsString = '') or
          (CDSet1.FieldByName ('StateFlag').AsString = '추가'));
     dbgd1.Columns[0].ReadOnly := bTF;
     dbgd1.Columns[1].ReadOnly := bTF;
     bbtSave.Enabled := true;
end;

procedure TGE1105S0.CDSet1AfterOpen (DataSet: TDataSet);
begin
     edtMgt.Text := CDSet1.FieldByName ('MGT_DEPT').AsString;
     bbtMtr_find.Enabled := True;
end;

procedure TGE1105S0.CDSet0AfterOpen (DataSet: TDataSet);
begin
     bbt_Print.Enabled := True;
     bbtDelete.Enabled := True;
     if bbtSelect.Visible then
          bbtSelect.Enabled := True; // 선택 버튼 GE1101T0
end;

procedure TGE1105S0.CDSet0BeforeInsert (DataSet: TDataSet);
begin
     dbgd0.SelectedIndex := 0;

end;

procedure TGE1105S0.CDSet0AfterScroll (DataSet: TDataSet);
var
     strDelYNMtrCd: string;
begin
     strDelYNMtrCd := '';
     CDSet1.Filtered := False;

     with CDSet0 do
     begin
          dbGd0.Columns[0].ReadOnly := (FieldByName ('DMD_SET_CD').AsString <> '');
     end;

     with CDSet1 do
     begin
          //Active := False;
          Close;
          SQL.Clear;
          SQL.ADD (' Select                                                                     ');
          SQL.ADD ('           A.DMD_SET_CD            DMD_SET_CD,                              ');
          SQL.ADD ('           A.DEPT_CD               DEPT_CD,                                 ');
          SQL.ADD ('           A.ASSET_CLS             ASSET_CLS,                               ');
          SQL.ADD ('           A.MTR_CD                MTR_CD,                                  ');
          SQL.ADD ('           A.MTR_SUBCD             MTR_SUBCD,                               ');
          SQL.ADD ('           isnull(A.QTY, 0)        QTY,                                     ');
          SQL.ADD ('           B.MGT_DEPT              MGT_DEPT,                                ');
          SQL.ADD ('           B.MTR_NM_KOR            MTR_NM_KOR,                              ');
          SQL.ADD ('           B.SZ                    SZ,                                      ');
          SQL.ADD ('           isnull(C.UNT, B.UNT)    UNT,                                     ');
          SQL.ADD ('           C.CONV_UNT              CASE_UNT,                                ');
          SQL.ADD ('           B.ACCT_CD               ACCT_CD,                                 ');
          SQL.ADD ('           isnull(C.SOME_STCK, 0)  SOME_STCK,                               ');
          SQL.ADD ('           convert(varchar,'''')   StateFlag,                               ');
          SQL.ADD ('           isnull(B.DEL_YN,''N'')  DEL_YN                                   ');
          SQL.ADD (' from                                                                       ');
          SQL.ADD ('         GEREQSTT A, GEMTCDIT B, GEUSDSTT C                                 ');
          SQL.ADD (' Where   1 = 1   ');
          //SQL.ADD(' Where   isnull(B.DEL_YN,''N'') <> ''Y''                                    ');
          SQL.ADD ('     and A.ASSET_CLS    = B.ASSET_CLS                                       ');
          SQL.ADD ('     and A.MTR_CD       = B.MTR_CD                                          ');
          SQL.ADD ('     and A.MTR_SUBCD    = B.MTR_SUBCD                                       ');
          SQL.ADD ('     and B.BUY_REQ_YN = ''Y''                                               ');
          SQL.ADD ('     and A.DEPT_CD      *= C.USE_DEPT_CD                                    ');
          SQL.ADD ('     and A.ASSET_CLS    *= C.ASSET_CLS                                      ');
          SQL.ADD ('     and A.MTR_CD       *= C.MTR_CD                                         ');
          SQL.ADD ('     and A.MTR_SUBCD    *= C.MTR_SUBCD                                      ');
          SQL.ADD ('     and A.DEPT_CD      = ''' + Edit_DeptCd.Text + '''                          ');
          SQL.ADD ('     and A.DMD_SET_CD   = ''' + CDSet0.FieldByName ('DMD_SET_CD').AsString + ''' ');
          if memo1.Visible then
               memo1.Lines.Add ('CDSet1 Open : ' + sql.Text);
          Open;
          //Active := True;
          CDSet_Delete.Clone (CDSet1);
          if RecordCount < 1 then
               Append;
     end;
     {
       with CDSet_Delete do
       begin
               //Active := False;
             Close;
             SQL.Clear;
             SQL.ADD(' Select                                                                     ');
             SQL.ADD('           A.DMD_SET_CD            DMD_SET_CD,                              ');
             SQL.ADD('           A.DEPT_CD               DEPT_CD,                                 ');
             SQL.ADD('           A.ASSET_CLS             ASSET_CLS,                               ');
             SQL.ADD('           A.MTR_CD                MTR_CD,                                  ');
             SQL.ADD('           A.MTR_SUBCD             MTR_SUBCD,                               ');
             SQL.ADD('           isnull(A.QTY, 0)        QTY,                                     ');
             SQL.ADD('           B.MGT_DEPT              MGT_DEPT,                                ');
             SQL.ADD('           B.MTR_NM_KOR            MTR_NM_KOR,                              ');
             SQL.ADD('           B.SZ                    SZ,                                      ');
             SQL.ADD('           isnull(C.UNT, B.UNT)    UNT,                                     ');
             SQL.ADD('           C.CONV_UNT              CASE_UNT,                                ');
             SQL.ADD('           B.ACCT_CD               ACCT_CD,                                 ');
             SQL.ADD('           isnull(C.SOME_STCK, 0)  SOME_STCK,                               ');
             SQL.ADD('           convert(varchar,'''')   StateFlag,                               ');
             SQL.ADD('           isnull(B.DEL_YN,''N'')  DEL_YN                                   ');
             SQL.ADD(' from                                                                       ');
             SQL.ADD('         GEREQSTT A, GEMTCDIT B, GEUSDSTT C                                 ');
             SQL.ADD(' Where  DEL_YN = ''Y''                                                      ');
             SQL.ADD('     and A.ASSET_CLS    = B.ASSET_CLS                                       ');
             SQL.ADD('     and A.MTR_CD       = B.MTR_CD                                          ');
             SQL.ADD('     and A.MTR_SUBCD    = B.MTR_SUBCD                                       ');
             SQL.ADD('     and B.BUY_REQ_YN = ''Y''                                               ');
             SQL.ADD('     and A.DEPT_CD      *= C.USE_DEPT_CD                                    ');
             SQL.ADD('     and A.ASSET_CLS    *= C.ASSET_CLS                                      ');
             SQL.ADD('     and A.MTR_CD       *= C.MTR_CD                                         ');
             SQL.ADD('     and A.MTR_SUBCD    *= C.MTR_SUBCD                                      ');
             SQL.ADD('     and A.DEPT_CD      = ''' + Edit_DeptCd.Text + '''                          ');
             SQL.ADD('     and A.DMD_SET_CD   = ''' + CDSet0.FieldByName('DMD_SET_CD').AsString + ''' ');
             Open;
       end;
     }
end;

procedure TGE1105S0.CDSet0AfterEdit (DataSet: TDataSet);
begin
     //2005-01-03
     if CDSet1.State <> dsEdit then
          CDSet1.Edit;
     CDSet1.FieldByName ('StateFlag').AsString := '수정';

     if CDSet0.FieldByName ('StateFlag').AsString <> '추가' then
          CDSet0.FieldByName ('StateFlag').AsString := '수정';
end;

procedure TGE1105S0.FormShow (Sender: TObject);
begin
  bbt_QueryClick (Sender); //2005-01-04
end;

procedure TGE1105S0.CDSet0NewRecord (DataSet: TDataSet);
begin
     //2005-01-04
     CDSet0.FieldByName ('StateFlag').AsString := '추가';
end;

procedure TGE1105S0.CDSet0BeforePost (DataSet: TDataSet);
begin
     //2005-01-04
     if Trim (CDSet0.FieldByName ('StateFlag').AsString) <> '' then
     begin
          if MessageDlg (CDSet0.FieldByName ('SET_NM').AsString +
               '의 내용이 변경되었습니다. 저장하시겠습니까?' + #13#10 +
               '[ 저장하지 않을경우 변경정보는 취소됩니다. ]', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
          begin
               CDSet0.Cancel;
               Abort;
          end;
          bbtSaveClick (nil);
     end;
end;

procedure TGE1105S0.CDSet0AfterPost (DataSet: TDataSet);
begin
     //2005-01-04
     // 2005-01-04 CDSet0BeforePost에서 저장버튼이벤트 호출하였을경우 청구셋조회후에 dataset을 refresh해야함.
     try
          bbt_QueryClick (nil);
          CDSet0.refresh;
     except
     end;
end;

procedure TGE1105S0.FormDestroy (Sender: TObject);
begin
     GE1105S0 := nil;
end;

procedure TGE1105S0.BitBtn1Click (Sender: TObject);
begin
     if CDSet_Delete.FieldByName ('MTR_CD').AsString = '' then
          exit;
     if MessageDlg (CDSet_Delete.FieldByName ('MTR_CD').AsString + '을 SET 목록에서 삭제 하시겠습니까?',
          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
          ADOQuery9.Close;
          with ADOQuery9 do
          begin
               SQL.Clear;
               with SQL do
               begin
                    ADD (' delete  GEREQSTT                  ');
                    ADD ('  where                            ');
                    ADD ('	(DEPT_CD      =''' + Edit_DeptCd.Text + ''') ');
                    ADD ('    and	(DMD_SET_CD   =''' + CDSet_Delete.FieldByName ('DMD_SET_CD').AsString + ''') ');
                    ADD ('    and	(ASSET_CLS    =''' + CDSet_Delete.FieldByName ('ASSET_CLS').AsString + ''') ');
                    ADD ('    and	(MTR_CD       =''' + CDSet_Delete.FieldByName ('MTR_CD').AsString + ''')    ');
                    ADD ('    and	(MTR_SUBCD    =''' + CDSet_Delete.FieldByName ('MTR_SUBCD').AsString + ''') ');
               end;
          end;

          try
               ADOQuery9.ExecSQL;
          except
               MessageDlg ('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK], 0);
               exit;
          end;
     end;
     CDSet0AfterScroll (nil); //2005-01-10 CDSet1 재오픈
end;

end.
