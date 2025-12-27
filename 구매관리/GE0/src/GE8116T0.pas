{==============================================================================
   화일이름 : GE8115T0.PAS
   작 성 일 : 1999년 07월 31일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 공통관리 재고 물품분류 관리
   수정이력 :
      수정일자 :
      수 정 자 :
      수정내역 :
 ==============================================================================}
unit GE8116T0;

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
   StdCtrls,
   ComCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   Mask,
   Db,
   DBCtrls,
   ADODB,
   variants;

type
   TGE8116S0 = class(TForm)
      Panel1: TPanel;
      bbtDelete: TBitBtn;
      bbtSave: TBitBtn;
      bbtExit: TBitBtn;
      Panel2: TPanel;
      Label7: TLabel;
      dbgd1: TDBGrid;
      bbtSearch: TBitBtn;
      Label2: TLabel;
      Label3: TLabel;
      edMtrCd: TEdit;
      edMtrSubCd: TEdit;
      DBEdit1: TDBEdit;
      DBEdit2: TDBEdit;
      DBNavigator1: TDBNavigator;
      DS0: TDataSource;
      bbtMtrFind: TBitBtn;
      edAsset_cls: TEdit;
      CDSet0: TADOQuery;
      CDSet0ASSET_CLS: TStringField;
      CDSet0MTR_CD: TStringField;
      CDSet0MTR_SUBCD: TStringField;
      CDSet0CONT_DTE: TStringField;
      CDSet0CASE_UNT: TStringField;
      CDSet0CONV_QTY: TFloatField;
      CDSet0VENDOR_CD: TStringField;
      CDSet0MAKER_CD: TStringField;
      CDSet0CONT_PRC: TFloatField;
      CDSet0MGT_CLS: TStringField;
      CDSet0BUY_REQ_CLS: TStringField;
      CDSet0SDTE: TStringField;
      CDSet0EDTE: TStringField;
      CDSet0MTR_NM_KOR: TStringField;
      CDSet0SZ: TStringField;
      CDSet0UNT: TStringField;
      CDSet0VENDOR_NM: TStringField;
      CDSet0MAKER_NM: TStringField;
      CDSet0StateFlag: TStringField;
      CDS_Vend: TADOQuery;
      procedure bbtExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtDeleteClick(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure dbgd1ColExit(Sender: TObject);
      procedure bbtSaveClick(Sender: TObject);
      procedure bbtMtrFindClick(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure DS0StateChange(Sender: TObject);
      procedure CDSet0BeforeDelete(DataSet: TDataSet);
      procedure edMtrCdExit(Sender: TObject);
      procedure edMtrCdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet0NewRecord(DataSet: TDataSet);
   private
      { Private declarations }
   public
      iRecCount: Integer;
      { Public declarations }
   end;

var
   GE8116S0: TGE8116S0;

implementation

uses DBT2,
   DBT0,
   GE8201T0,
   ge0_t_01_c_1,
   GeFunc;

{$R *.DFM}

procedure TGE8116S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8116S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM0.CDS155.Active := False;
   DM0.CDS159.Active := False;
   CDSet0.Active := False;
   CDS_Vend.Active := False;

   action := cafree;
   GE8116S0 := nil;
end;

procedure TGE8116S0.FormActivate(Sender: TObject);
begin
   with DM0 do
   begin
      // 계약구분
      CDS155.Active := False;
      with CDS155.Parameters do
      begin
         ParamByName('I_CODEGUBN').Value := '155';
      end;
      CDS155.Active := True;
      // 포장단위
      CDS159.Active := False;
      with CDS159.Parameters do
      begin
         ParamByName('I_CODEGUBN').Value := '159';
      end;
      CDS159.Active := True;
   end;
end;

procedure TGE8116S0.bbtSearchClick(Sender: TObject);
begin
   CDSet0.Active := False;
   with CDSet0 do
   begin
      SQL.Clear;
      SQL.ADD('select A.ASSET_CLS                ASSET_CLS,             ');
      SQL.ADD('       A.MTR_CD                   MTR_CD,                ');
      SQL.ADD('       A.MTR_SUBCD                MTR_SUBCD,             ');
      SQL.ADD('       A.CONT_DTE                 CONT_DTE,              ');
      SQL.ADD('       A.CASE_UNT                 CASE_UNT,              ');
      SQL.ADD('       A.CONV_QTY                 CONV_QTY,              ');
      SQL.ADD('       A.VENDOR_CD                VENDOR_CD,             ');
      SQL.ADD('       A.MAKER_CD                 MAKER_CD,              ');
      SQL.ADD('       A.CONT_PRC                 CONT_PRC,              ');
      SQL.ADD('       A.MGT_CLS                  MGT_CLS,               ');
      SQL.ADD('       A.BUY_REQ_CLS              BUY_REQ_CLS,           ');
      SQL.ADD('       A.SDTE                     SDTE,                  ');
      SQL.ADD('       A.EDTE                     EDTE,                  ');
      SQL.ADD('       B.MTR_NM_KOR               MTR_NM_KOR,            ');
      SQL.ADD('       B.SZ                       SZ,                    ');
      SQL.ADD('       B.UNT                      UNT,                   ');
      SQL.ADD('       C.VENDOR_NM                VENDOR_NM,             ');
      SQL.ADD('       D.MAKER_NM                 MAKER_NM,              ');
      SQL.ADD('       '' ''                      StateFlag              ');
      SQL.ADD('from   GEBFCSTT A, GEMTCDIT B, GEVNDIFT C, GEMANCOT D       ');
      SQL.ADD('Where  A.ASSET_CLS   = B.ASSET_CLS                          ');
      SQL.ADD('And    A.MTR_CD      = B.MTR_CD                             ');
      SQL.ADD('And    A.MTR_SUBCD   = B.MTR_SUBCD                          ');
      SQL.ADD('And    A.VENDOR_CD   *= C.VENDOR_CD                          ');
      SQL.ADD('And    A.MAKER_CD    *= D.MAKER_CD                        ');
      SQL.ADD('And    A.MTR_CD      = :I_MTR_CD                      ');
      SQL.ADD('And    A.MTR_SUBCD   = :I_MTR_SUBCD                   ');
      SQL.ADD('Order  By A.CONT_DTE                                        ');
      Parameters.ParamByName('I_MTR_CD').Value := Trim(edMtrCd.Text);
      Parameters.ParamByName('I_MTR_SUBCD').Value := Trim(edMtrSubCd.Text);
      Open;
   end;

   if CDSet0.RecordCount < 1 then
   begin
      ShowMessage('현재 입력하신 물품코드에는 자료가 없습니다');
      Exit;
   end;
end;

procedure TGE8116S0.dbgd1ColExit(Sender: TObject);
begin
   if not ((CDSet0.State = dsEdit) or (CDSet0.State = dsInsert)) then
      Exit;

   case dbgd1.SelectedIndex of
      4: // 계약구분
         begin
            if not ((CDSet0.FieldByName('BUY_REQ_CLS').AsString = '1') or
               (CDSet0.FieldByName('BUY_REQ_CLS').AsString = '2')) then
            begin
               ShowMessage('1 : 일반, 2: 단가 계약구분만 선택하세요!!');
               dbgd1.SelectedIndex := 4;
            end;
         end;
      5: // 관리 군
         begin
            if not ((Copy((CDSet0.FieldByName('MGT_CLS').AsString), 2, 1) = '1') or
               (Copy((CDSet0.FieldByName('MGT_CLS').AsString), 2, 1) = '2')) then
            begin
               ShowMessage('두번째 자리가 1 : 저장, 2: 비저장만 선택하세요!!');
               dbgd1.SelectedIndex := 5;
            end;
         end;
      7: // 환산수량
         begin
            if CDSet0.FieldByName('CONV_QTY').AsString = '' then
               CDSet0.FieldByName('CONV_QTY').AsString := '0';
         end;
      8: // 거래처코드 조회
         begin
            with CDS_Vend do
            begin
               Active := False;
               with CDS_Vend.Parameters do
               begin
                  ParamByName('I_VENDOR_CD').Value := CDSet0.FieldByName('VENDOR_CD').AsString;
               end;
               Active := True;

               if RecordCount > 0 then
                  CDSet0.FieldByName('VENDOR_NM').AsString := FieldByName('VENDOR_NM').AsString
               else
               begin
                  ShowMessage('입력 하신 거래처코드는 존재하지 않습니다!!');
                  dbgd1.SelectedIndex := 8;
               end;
            end; // cds_vend end
         end;
   end; // case ends....
end;

procedure TGE8116S0.bbtSaveClick(Sender: TObject);
var
   i, rv: Integer;

   ROW_CNT: string;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_DTE: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   VENDOR_CD: Variant;
   MAKER_CD: Variant;
   CONT_PRC: Variant;
   MGT_CLS: Variant;
   BUY_REQ_CLS: Variant;
   SDTE: Variant;
   EDTE: Variant;
   StateFlag: Variant;

begin
   CDSet0.Edit;
   CDSet0.Post;
   with CDSet0 do
   begin
      DisableControls;

      Filtered := False;
      Filter := '';
      Filter := 'StateFlag = ''E''';
      Filter := Filter + 'OR StateFlag = ''I''';
      Filtered := True;

      ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONT_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MGT_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_REQ_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      SDTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      EDTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      i := 0;
      First;
      while not Eof do
      begin
         ASSET_CLS[i] := edAsset_cls.Text;
         MTR_CD[i] := edMtrCd.Text;
         MTR_SUBCD[i] := edMtrSubCd.Text;

         CONT_DTE[i] := FieldByName('CONT_DTE').AsString;
         CASE_UNT[i] := FieldByName('CASE_UNT').AsString;
         CONV_QTY[i] := FieldByName('CONV_QTY').AsString;
         VENDOR_CD[i] := FieldByName('VENDOR_CD').AsString;
         MAKER_CD[i] := FieldByName('MAKER_CD').AsString;
         CONT_PRC[i] := FieldByName('CONT_PRC').AsString;

         if not ((Copy((FieldByName('MGT_CLS').AsString), 2, 1) = '1') or
            (Copy((FieldByName('MGT_CLS').AsString), 2, 1) = '2')) then
         begin
            ShowMessage(MTR_CD[i] + ' 관리군 두번째 자리가 1 or 2만 선택하세요');
            Exit;
         end;
         MGT_CLS[i] := FieldByName('MGT_CLS').AsString;

         if not ((FieldByName('BUY_REQ_CLS').AsString = '1') or
            (FieldByName('BUY_REQ_CLS').AsString = '2')) then
         begin
            ShowMessage(MTR_CD[i] + ' 계약구분을 1 or 2만 선택하세요');
            Exit;
         end;
         BUY_REQ_CLS[i] := FieldByName('BUY_REQ_CLS').AsString;

         SDTE[i] := FieldByName('SDTE').AsString;
         EDTE[i] := FieldByName('EDTE').AsString;

         StateFlag[i] := FieldByName('StateFlag').AsString;

         inc(i);
         Next;
      end;

      ROW_CNT := IntToStr(RecordCount);

      Filter := '';
      Filtered := False;

      EnableControls;

      rv := ge0_t_01_006(ROW_CNT,
         ASSET_CLS,
         MTR_CD,
         MTR_SUBCD,
         CONT_DTE,
         CASE_UNT,
         CONV_QTY,
         VENDOR_CD,
         MAKER_CD,
         CONT_PRC,
         MGT_CLS,
         BUY_REQ_CLS,
         SDTE,
         EDTE,
         StateFlag);

      // 서버를 점검한다.
//      prCheckConnection;

      if rv = 1 then
      begin
         showmessage('변경사항에 대해 저장을 완료 했습니다!!');
         //            FlagClear(CDSet0, 'StateFlag');
         Exit;
      end
      else
      begin
         showmessage('에러가 발생했습니다!!');
      end;

   end; // with CDSet0 do End
end;

procedure TGE8116S0.bbtMtrFindClick(Sender: TObject);
begin // 물품기본정보 조회
   if GE8201S0 = nil then
      Application.CreateForm(TGE8201S0, GE8201S0)
   else
      BringToFrontWindow(GE8201S0);
end;

procedure TGE8116S0.DS0StateChange(Sender: TObject);
begin
   with CDSet0 do
   begin
      case State of
         dsEdit:
            if (Trim(FieldByName('StateFlag').AsString) = '') then
               FieldByName('StateFlag').AsString := 'E';
         //         dsInsert : begin
         //            FieldByName('StateFlag').AsString  := 'I';
         //            Inc(iRecCount);
         //            FieldByName('LINE_NO').AsInteger := iRecCount;
         //         end;
      end; { case end }
   end;
end;

procedure TGE8116S0.CDSet0BeforeDelete(DataSet: TDataSet);
var
   i, rv: Integer;

   ROW_CNT: string;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_DTE: Variant;
   StateFlag: Variant;

begin
   with CDSet0 do
   begin
      if FieldByName('StateFlag').AsString = 'I' then
         Exit;

      ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      ASSET_CLS[0] := edAsset_cls.Text;
      MTR_CD[0] := edMtrCd.Text;
      MTR_SUBCD[0] := edMtrSubCd.Text;
      CONT_DTE[0] := FieldByName('CONT_DTE').AsString;
      StateFlag[0] := 'D';

      ROW_CNT := '1';

      rv := ge0_t_01_007(ROW_CNT,
         ASSET_CLS,
         MTR_CD,
         MTR_SUBCD,
         CONT_DTE,
         StateFlag
         );

      if rv <= 0 then
      begin
         showmessage('삭제 완료');
         Exit;
      end;
   end; // with CDSet0 do
end;

procedure TGE8116S0.bbtDeleteClick(Sender: TObject);
var
   i, rv: Integer;

   ROW_CNT: string;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
   CONT_DTE: Variant;
   StateFlag: Variant;

begin
   case MessageDlg('전체가 삭제되는데 정말로 삭제 하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) of
      mrNo: Exit;
   end;

   with CDSet0 do
   begin
      ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONT_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      i := 0;
      First;
      while not Eof do
      begin
         ASSET_CLS[i] := edAsset_cls.Text;
         MTR_CD[i] := edMtrCd.Text;
         MTR_SUBCD[i] := edMtrSubCd.Text;
         CONT_DTE[i] := FieldByName('CONT_DTE').AsString;

         StateFlag[i] := 'D';

         inc(i);
         Next;
      end;

      ROW_CNT := IntToStr(RecordCount);

      rv := ge0_t_01_007(ROW_CNT,
         ASSET_CLS,
         MTR_CD,
         MTR_SUBCD,
         CONT_DTE,
         StateFlag
         );

      // 서버를 점검한다.
//      prCheckConnection;

      if rv <= 0 then
      begin
         showmessage('전체 삭제 완료');
         bbtSearchClick(Sender);
      end;
   end; // with CDSet0 do
end;

procedure TGE8116S0.edMtrCdExit(Sender: TObject);
begin
   bbtSearchClick(Sender);
end;

procedure TGE8116S0.edMtrCdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      Key := vk_Tab;
end;

procedure TGE8116S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      Key := vk_Tab;
end;

procedure TGE8116S0.CDSet0NewRecord(DataSet: TDataSet);
begin
   with CDSet0 do
   begin
      FieldByName('StateFlag').AsString := 'I';
      //            Inc(iRecCount);
      //            FieldByName('LINE_NO').AsInteger := iRecCount;
   end;
end;

end.

