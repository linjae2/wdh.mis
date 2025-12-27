unit GC8100T2N;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ComCtrls, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls,myDialogs,ComObj,
  BaseGrid, AdvGrid, AdvCGrid, AdvObj;

type
  TGC8100S2N = class(TForm)
    Panel1: TPanel;
    pl_DocKinds: TPanel;
    cbx_BNK_VEN: TCheckBox;
    cbx_BNK_ID: TCheckBox;
    Panel9: TPanel;
    pl_ActionButtons: TPanel;
    bbtn_Append: TBitBtn;
    bbtn_Save: TBitBtn;
    bbtn_Delete: TBitBtn;
    bbtn_Exit: TBitBtn;
    Panel10: TPanel;
    pc_AttachDocs: TPageControl;
    ts_BNK_VEN: TTabSheet;
    pl_BNK_VEN: TPanel;
    Panel6: TPanel;
    Label1: TLabel;
    Panel3: TPanel;
    dbg_BNK_VEN: TDBGrid;
    ts_BNK_ID: TTabSheet;
    pl_BNK_ID: TPanel;
    Panel14: TPanel;
    Label7: TLabel;
    pl_AC: TPanel;
    dbg_Ac: TDBGrid;
    qry_BNK_VEN: TADOQuery;
    qry_BNK_VENREQ_NO: TStringField;
    qry_BNK_VENKIND: TStringField;
    qry_BNK_VENSEQ: TIntegerField;
    qry_BNK_VENSLIP_NO: TStringField;
    qry_BNK_VENMAIN_NO: TStringField;
    qry_BNK_VENMAIN_NM: TStringField;
    qry_BNK_VENACCT_CD: TStringField;
    qry_BNK_VENACCT_NM: TStringField;
    qry_BNK_VENPUB_DTE: TStringField;
    qry_BNK_VENREMARK: TStringField;
    qry_BNK_VENAMOUNT: TBCDField;
    qry_BNK_VENTAX: TBCDField;
    qry_BNK_VENSUMMONEY: TBCDField;
    qry_BNK_VENFLAG: TStringField;
    qry_BNK_VENCREDIT_NO: TStringField;
    qry_BNK_VENHOSPI: TStringField;
    qry_BNK_VENREG_NO: TStringField;
    qry_BNK_VENIN_YN: TStringField;
    qry_BNK_VENlu_INYN: TStringField;
    qry_BNK_VENELECTTAX_DIV: TStringField;
    qry_BNK_VENlu_ELECTTAX_DIV: TStringField;
    ds_BNK_VEN: TDataSource;
    qryHelp: TADOQuery;
    qryHelpCODE: TStringField;
    qryHelpNAME: TStringField;
    dsHelp: TDataSource;
    ds_CCD: TDataSource;
    qry_CCD: TADOQuery;
    CDSetAC: TADOQuery;
    DSAC: TDataSource;
    qry_124: TADOQuery;
    ds_124: TDataSource;
    qry_BNK_ID: TADOQuery;
    StringField6: TStringField;
    StringField8: TStringField;
    IntegerField3: TIntegerField;
    StringField9: TStringField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField20: TStringField;
    StringField21: TStringField;
    BCDField2: TBCDField;
    StringField22: TStringField;
    StringField23: TStringField;
    BCDField3: TBCDField;
    BCDField5: TBCDField;
    StringField25: TStringField;
    StringField26: TStringField;
    StringField27: TStringField;
    StringField28: TStringField;
    StringField29: TStringField;
    ds_BNK_ID: TDataSource;
    qry_BNK_VENBNK_CD: TStringField;
    qry_BNK_VENBNK_NM: TStringField;
    qry_BNK_VENSVG_OWNR: TStringField;
    pl_BNK: TPanel;
    dbg_BANK: TDBGrid;
    CDSetBANK: TADOQuery;
    DSBANK: TDataSource;
    dbg_BNK_ID: TDBGrid;
    pl_CodeHelp: TPanel;
    dbg_Help: TDBGrid;
    qry_BNK_IDBNK_CD: TStringField;
    qry_BNK_IDBNK_NM: TStringField;
    qry_BNK_IDSVG_OWNR: TStringField;
    bbt_print1: TBitBtn;
    qryHelpBNK_CD: TStringField;
    qryHelpSVG_OWNR: TStringField;
    qryHelpACCNO: TStringField;
    qryHelpBNKNM: TStringField;
    cbx_BNK_IDO: TCheckBox;
    ts_BNK_IDO: TTabSheet;
    Panel2: TPanel;
    Panel4: TPanel;
    Label2: TLabel;
    dbg_BNK_IDO: TDBGrid;
    qry_BNK_IDO: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    IntegerField1: TIntegerField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField7: TStringField;
    StringField12: TStringField;
    BCDField1: TBCDField;
    StringField13: TStringField;
    StringField14: TStringField;
    BCDField4: TBCDField;
    BCDField6: TBCDField;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    StringField19: TStringField;
    StringField24: TStringField;
    StringField30: TStringField;
    StringField31: TStringField;
    ds_BNK_IDO: TDataSource;
    qry_BNK_ALL: TADOQuery;
    StringField32: TStringField;
    StringField33: TStringField;
    IntegerField2: TIntegerField;
    StringField34: TStringField;
    StringField35: TStringField;
    StringField36: TStringField;
    StringField37: TStringField;
    StringField38: TStringField;
    StringField39: TStringField;
    StringField40: TStringField;
    BCDField7: TBCDField;
    BCDField8: TBCDField;
    BCDField9: TBCDField;
    StringField41: TStringField;
    StringField42: TStringField;
    StringField43: TStringField;
    StringField44: TStringField;
    StringField45: TStringField;
    StringField46: TStringField;
    StringField47: TStringField;
    StringField48: TStringField;
    StringField49: TStringField;
    StringField50: TStringField;
    StringField51: TStringField;
    ds_BNK_ALL: TDataSource;
    lbl_count: TLabel;
    lbl_amount: TLabel;
    btn_sample: TBitBtn;
    btn_open: TBitBtn;
    OpenDialog1: TOpenDialog;
    ts_excel: TTabSheet;
    aQuery: TADOQuery;
    btn_save: TBitBtn;
    StringGrid1: TAdvColumnGrid;
    cQuery: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbg_BNK_VENColExit(Sender: TObject);
    procedure dbg_BNK_VENEditButtonClick(Sender: TObject);
    procedure dbg_BNK_VENKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbg_BNK_VENTitleClick(Column: TColumn);
    procedure pc_AttachDocsChange(Sender: TObject);
    procedure TabSheetVisibleChange(Sender: TObject);
    procedure qry_BNK_VENAfterEdit(DataSet: TDataSet);
    procedure qry_BNK_VENNewRecord(DataSet: TDataSet);
    procedure bbtn_AppendClick(Sender: TObject);
    procedure bbtn_SaveClick(Sender: TObject);
    procedure bbtn_DeleteClick(Sender: TObject);
    procedure bbtn_ExitClick(Sender: TObject);
    procedure dbg_HelpDblClick(Sender: TObject);
    procedure dbg_HelpExit(Sender: TObject);
    procedure dbg_HelpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbg_AcDblClick(Sender: TObject);
    procedure dbg_BANKDblClick(Sender: TObject);
    procedure dbg_AcKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbg_BANKExit(Sender: TObject);
    procedure dbg_BANKKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_print1Click(Sender: TObject);
    procedure qry_BNK_ALLAfterOpen(DataSet: TDataSet);
    procedure btn_sampleClick(Sender: TObject);
    procedure btn_openClick(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);

   private
      { Private declarations }
      FFieldName: string;
      isEditing: Boolean;

      procedure DataRefresh;
      procedure AllDelete(AttachDocKind: integer);
      function  CheckValue(ValueNo: String): Boolean;
      procedure ClearStringGride;
      procedure StringGrid_Title_Setting;


   public
      { Public declarations }
      FREQ_NO: string;                            // 지출결의 요청서 번호.
      FREG_NO: string;                            // 지출결의 등록번호
      FHOSPI: string;                             // 사업장
      FSLP_ACT_CD: string;                        // 회계처리단계
   end;

const
  iPIDSIZE = 13;   // 주민등록번호


var
  GC8100S2N: TGC8100S2N;

implementation

uses GCCMNDMT,GCCommon, GC8300T2N ;

{$R *.dfm}

procedure TGC8100S2N.TabSheetVisibleChange(Sender: TObject);
begin
   if Sender = nil then
      Exit;
   try
      // 선택이 해제되면 해당 증빙여수증 삭제여부를 확인한다.
      if not TCheckBox(Sender).Checked then
      begin
         // 선택한 체크박스에 따라 삭제할 데이터가 있는지 여부를 판별한다.
         case TCheckBox(Sender).Tag of
            4:
               begin
                  if not qry_BNK_VEN.Active or (qry_BNK_VEN.RecordCount = 0) then
                     Exit;
               end;

            5:
               begin
                  if not qry_BNK_ID.Active or (qry_BNK_ID.RecordCount = 0) then
                     Exit;
               end;
            6:
               begin
                  if not qry_BNK_IDO.Active or (qry_BNK_IDO.RecordCount = 0) then
                     Exit;
               end;
         end;

         // 삭제여부 메시지를 확인한다.
         if (MessageBox(0, PAnsiChar('입금계좌 "' + TCheckBox(Sender).Caption + '" 정보를 모두 삭제 하시겠습니까?   '), '입금계좌 삭제 확인', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST or MB_APPLMODAL or MB_DEFBUTTON2) = idYes) then
         begin
            AllDelete(TCheckBox(Sender).Tag);
         end
         else
         begin
            // 삭제를 취소했으면 체크박스의 선택상태를 선택상태로 처리한다.
            TCheckBox(Sender).Checked := True;
         end;
      end;

   finally
      // 체크박스 선택여부에 따라 탭페이지 표시여부 지정.
      ts_BNK_VEN.TabVisible      := cbx_BNK_VEN.Checked;
      ts_BNK_ID.TabVisible       := cbx_BNK_ID.Checked;
      ts_BNK_IDO.TabVisible      := cbx_BNK_IDO.Checked;

      //2016.07.20 excel 로드떄문에 추가  -start
       bbtn_Append.Enabled := true   ;
       bbtn_Delete.Enabled := true   ;
       bbtn_Save.visible   := true   ;
       btn_save.visible    := false  ;
      //2016.07.20 excel 로드떄문에 추가  -end

      // 현재 선택했던 체크박스가 선택상태이면 탭페이지 활성화
      if TCheckBox(Sender).Checked then
      begin
         Self.pc_AttachDocs.ActivePageIndex := TCheckBox(Sender).Tag -4
      end
      else
      begin
         // 선택된 체크박스에 따라 탭페이지 활성화
         if cbx_BNK_VEN.Checked then
            Self.pc_AttachDocs.ActivePageIndex := 0
         else
            if cbx_BNK_ID.Checked then
            Self.pc_AttachDocs.ActivePageIndex := 1
         else
            if cbx_BNK_IDO.Checked then
            Self.pc_AttachDocs.ActivePageIndex := 2 ;
      end;

   end;
end;

procedure TGC8100S2N.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGC8100S2N.FormCreate(Sender: TObject);
begin
   Self.qry_CCD.Open;
   Self.qry_124.Open;   

   TabSheetVisibleChange(nil);

end;

procedure TGC8100S2N.FormDestroy(Sender: TObject);
begin
 GC8100S2N := nil;
end;

procedure TGC8100S2N.DataRefresh;
begin
   Self.qry_BNK_VEN.Close;
   Self.qry_BNK_ID.Close;
   Self.qry_BNK_IDO.Close;
   //2016.06.14합계액표기때문에 추가
   Self.qry_BNK_ALL.Close;

   Self.qry_BNK_VEN.Parameters.ParamByName('HOSPI').Value      := Self.FHOSPI;
   Self.qry_BNK_ID.Parameters.ParamByName('HOSPI').Value       := Self.FHOSPI;
   Self.qry_BNK_IDO.Parameters.ParamByName('HOSPI').Value      := Self.FHOSPI;
   //2016.06.14합계액표기때문에 추가
   Self.qry_BNK_ALL.Parameters.ParamByName('HOSPI').Value      := Self.FHOSPI;

   Self.qry_BNK_VEN.Parameters.ParamByName('REG_NO').Value     := Self.FREG_NO;
   Self.qry_BNK_ID.Parameters.ParamByName('REG_NO').Value      := Self.FREG_NO;
   Self.qry_BNK_IDO.Parameters.ParamByName('REG_NO').Value     := Self.FREG_NO;
   //2016.06.14합계액표기때문에 추가
   Self.qry_BNK_ALL.Parameters.ParamByName('REG_NO').Value     := Self.FREG_NO;

   Self.qry_BNK_VEN.Open;
   Self.qry_BNK_ID.Open;
   Self.qry_BNK_IDO.Open;
   //2016.06.14합계액표기때문에 추가
   Self.qry_BNK_ALL.Open;

   Self.ts_BNK_VEN.TabVisible := (Self.qry_BNK_VEN.RecordCount > 0);
   Self.ts_BNK_ID.TabVisible  := (Self.qry_BNK_ID.RecordCount > 0);
   Self.ts_BNK_IDO.TabVisible := (Self.qry_BNK_IDO.RecordCount > 0);

   Self.cbx_BNK_VEN.Checked := (Self.qry_BNK_VEN.RecordCount > 0);
   Self.cbx_BNK_ID.Checked  := (Self.qry_BNK_ID.RecordCount > 0);
   Self.cbx_BNK_IDO.Checked := (Self.qry_BNK_IDO.RecordCount > 0);

end;

procedure TGC8100S2N.FormShow(Sender: TObject);
begin
   DataRefresh;

   if COPY(FREQ_NO,5,1) = '1' then
     isEditing := not ((pos('GC2', Application.ExeName) > 0) and (strToint(Self.FSLP_ACT_CD) in [3,5,7..8]))
   else
     isEditing := not ((pos('GC2', Application.ExeName) > 0) and (strToint(Self.FSLP_ACT_CD) in [3, 5..8]));


   // 재무프로그램이면 회계처리가 끝났는지에 따라서...
   if pos('GC1', Application.ExeName) > 0 then
      isEditing := not (strToint(Self.FSLP_ACT_CD) in [7..8]);

   pl_ActionButtons.Visible := isEditing;
   pl_DocKinds.Enabled      := isEditing;

   dbg_BNK_VEN.ReadOnly     := not isEditing;
   dbg_BNK_ID.ReadOnly      := not isEditing;
   dbg_BNK_IDO.ReadOnly     := not isEditing;

end;

procedure TGC8100S2N.dbg_BNK_VENColExit(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;

   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_BNK_VEN;
         end;
      1:
         begin
            DataSet := qry_BNK_ID;
         end;
      2:
         begin
            DataSet := qry_BNK_IDO;
         end;

   else
      Exit;
   end;

   pl_CodeHelp.Visible := False;

   FFieldName := TDBGrid(Sender).Columns.Items[TDBGrid(Sender).SelectedIndex].FieldName;

   // 아무런 데이터도 입력된것이 없으면 빠져나간다.
   if SameText(Trim(DataSet.FieldByName(FFieldName).AsString), EmptyStr) then
      Exit;

   lsKeyWord := Trim(DataSet.FieldByName(FFieldName).AsString) + '%';

   if pos('MAIN_N', FFieldName) > 0 then
   begin

      qryHelp.Close;

      QryHelp.FieldByName('CODE').EditMask := '###-##-#####;0;';
      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               qryHelp.SQL.Text := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME , a.BNK_CD,b.CODNAME BNKNM ,a.SVG_OWNR,a.ACCNO FROM GEVNDIFT a ,  CCCODEST b WHERE (a.BIZSNO LIKE ' + QuotedStr(lsKeyWord) + ' OR a.VENDOR_NM LIKE ' + QuotedStr(lsKeyWord) + ') AND ISNULL(a.VALID, ''Y'') <> ''N'' AND b.CODEGUBN = ''107'' AND   a.BNK_CD  *=b.CCD ';
            end;
         1:
            begin
               QryHelp.FieldByName('CODE').EditMask := EmptyStr;
               qryHelp.SQL.Text :=  'SELECT a.ID CODE, a.NM NAME , PY_BNK_CD1 BNK_CD ,b.CODNAME BNKNM ,a.NM SVG_OWNR,a.PY_BOOK_1  ACCNO FROM GBSALBCT a ,CCCODEST b  WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND   isnull(rtrim(a.RET_DT),'''') =''''  AND   b.CODEGUBN = ''107''  AND   a.PY_BNK_CD1  *=b.CCD ' +#13#10+
                                    'UNION ALL'+ #13#10+
                                    'SELECT a.ID CODE, a.NM NAME , '''' BNK_CD,'''' BNKNM ,'''' SVG_OWNR,'''' ACCNO  FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M'' AND   a.ID not in (select b.ID from GBSALBCT b where  (b.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR b.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND isnull(rtrim(b.RET_DT),'''') ='''') ';
            end;
         2:
            begin
               QryHelp.FieldByName('CODE').EditMask := EmptyStr;
               qryHelp.SQL.Text := 'SELECT ''XXXXX'' CODE, ''직원외 개인'' NAME , '''' BNK_CD,'''' BNKNM ,'''' SVG_OWNR,'''' ACCNO  ';
            end;

      else
         Exit;
      end;

      qryHelp.Open;

      if qryHelp.RecordCount = 1 then
      begin
         dbg_HelpDblClick(Self.dbg_Help);
      end
      else if qryHelp.RecordCount <= 0 then
      begin
         if (pc_AttachDocs.ActivePageIndex in [0]) then
         begin
            if (Length(Trim(DataSet.FieldByName('MAIN_NO').AsString)) < iPIDSIZE) then
            begin
               MessageDlg('등록된 거래처 번호가 아닙니다' + #10#13 + '거래처 정보를 등록하신(관리계 : T.2655) 후 사용하시기 바랍니다.',
                          mtInformation, [mbOk], 0);
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NO') = 0 then
                     TDBGrid(Sender).Fields[1].Text := '';
                  if AnsiCompareText(TDBGrid(Sender).Columns.Items[2].FieldName, 'MAIN_NM') = 0 then
                     TDBGrid(Sender).Fields[2].Text := '';
                  TDBGrid(Sender).SelectedIndex := 0;
                  if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
                  Abort;
            end
            else
               //이전소스) 2019.07.04
               //if not CheckPersonalID(Trim(DataSet.FieldByName('MAIN_NO').AsString)) then
               //2019.07.04 외국인 주민번호 체크 추가
               if not CheckPersonalID2(Trim(DataSet.FieldByName('MAIN_NO').AsString)) then
               begin
                  MessageDlg('유효한 주민번호가 아닙니다. 다시 확인하시기 바랍니다.', mtInformation, [mbOk], 0);
                  TDBGrid(Sender).SelectedIndex := 0;
                  Abort;
               end
               else

                  TDBGrid(Sender).SelectedIndex := 1;

         end
         else if (pc_AttachDocs.ActivePageIndex = 1) then
         begin
            MessageDlg('등록된 사원 번호가 아닙니다' + #10#13 + '사원 정보를 확인하신(인사계 : T.1627) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[0].FieldName, 'MAIN_NO') = 0 then
                  TDBGrid(Sender).Fields[0].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NM') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
         end;
      end
      else
      begin

         pl_CodeHelp.Parent := TDBGrid(Sender).Parent;

         pl_CodeHelp.Left := TDBGrid(Sender).Left + Rect.Left;
         pl_CodeHelp.Top := Rect.Top;

         pl_CodeHelp.Visible := True;
         dbg_Help.SetFocus;
      end;
   end
   else if pos('ACCT_', FFieldName) > 0 then
   begin

      CDSetAC.Close;

      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
            end;
         1:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
            end;
         2:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
            end;

      else
         Exit;
      end;

      CDSetAC.Open;

      if CDSetAC.RecordCount = 1 then
      begin
         dbg_AcDblClick(Self.dbg_Ac);
      end
      else if CDSetAC.RecordCount <= 0 then
      begin
         if (pc_AttachDocs.ActivePageIndex in [0..1]) then
         begin
            MessageDlg('등록된 계정코드가 아닙니다' + #10#13 + '계정코드 정보를 확인하신(경리계 : T.0873) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'ACCT_NO') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[2].FieldName, 'ACCT_NM') = 0 then
                  TDBGrid(Sender).Fields[2].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
         end;
    end
      else
      begin
         pl_AC.Parent := TDBGrid(Sender).Parent;

         pl_AC.Left := TDBGrid(Sender).Left + Rect.Left;
         pl_AC.Top := Rect.Top;             // + 18;

         pl_AC.Visible := True;

         dbg_Ac.SetFocus;
      end;
   end


   else if pos('BNK_', FFieldName) > 0 then
   begin

      CDSetBANK.Close;

      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               CDSetBANK.SQL.Text := 'SELECT CCD CCD, CODNAME CODNAME FROM CCCODEST  WHERE CODEGUBN = ''107''  AND (CCD LIKE ' + QuotedStr(lsKeyWord) + ' OR CODNAME LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY CCD ';
            end;
         1:
            begin
               CDSetBANK.SQL.Text := 'SELECT CCD CCD, CODNAME CODNAME FROM CCCODEST  WHERE CODEGUBN = ''107''  AND (CCD LIKE ' + QuotedStr(lsKeyWord) + ' OR CODNAME LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY CCD ';
            end;
         2:
            begin
               CDSetBANK.SQL.Text := 'SELECT CCD CCD, CODNAME CODNAME FROM CCCODEST  WHERE CODEGUBN = ''107''  AND (CCD LIKE ' + QuotedStr(lsKeyWord) + ' OR CODNAME LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY CCD ';
            end;

      else
         Exit;
      end;

      CDSetBANK.Open;

      if CDSetBANK.RecordCount = 1 then
      begin
         dbg_BANKDblClick(Self.dbg_BANK);
      end
      else if CDSetBANK.RecordCount <= 0 then
      begin
         if (pc_AttachDocs.ActivePageIndex in [0..1]) then
         begin
            MessageDlg('등록된 은행코드가 아닙니다' + #10#13 + '은행코드 정보를 확인하신(경리계 : T.0873) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'BNK_CD') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[2].FieldName, 'BNK_NM') = 0 then
                  TDBGrid(Sender).Fields[2].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
         end;
    end
      else
      begin
         pl_BNK.Parent := TDBGrid(Sender).Parent;

         pl_BNK.Left := TDBGrid(Sender).Left + Rect.Left;
         pl_BNK.Top := Rect.Top;             // + 18;

         pl_BNK.Visible := True;

         dbg_BANK.SetFocus;
      end;
   end;
end;

procedure TGC8100S2N.dbg_BNK_VENEditButtonClick(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;

   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_BNK_VEN;
         end;
      1:
         begin
            DataSet := qry_BNK_ID;
         end;
      2:
         begin
            DataSet := qry_BNK_IDO;
         end;
   else
      Exit;
   end;

   FFieldName := TDBGrid(Sender).Columns.Items[TDBGrid(Sender).SelectedIndex].FieldName;

   lsKeyWord := Trim(DataSet.FieldByName(FFieldName).AsString) + '%';

   if DataSet.State in [dsInsert, dsEdit] then
      DataSet.FieldByName(FFieldName).AsString := ' ';

   Rect := TStringGrid(Sender).CellRect(TDBGrid(Sender).SelectedIndex + 1, TDBGrid(Sender).DataSource.DataSet.RecNo);

   if pos('MAIN_N', FFieldName) > 0 then
   begin

      qryHelp.Close;

      QryHelp.FieldByName('CODE').EditMask := '###-##-#####;0;';
      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               qryHelp.SQL.Text := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME , a.BNK_CD,b.CODNAME BNKNM ,a.SVG_OWNR,a.ACCNO  FROM GEVNDIFT a ,  CCCODEST b  WHERE (a.BIZSNO LIKE ' + QuotedStr(lsKeyWord) + ' OR a.VENDOR_NM LIKE ' + QuotedStr(lsKeyWord) + ') AND ISNULL(a.VALID, ''Y'') <> ''N'' AND b.CODEGUBN = ''107'' AND   a.BNK_CD  *=b.CCD ';
            end;
         1:
            begin
               QryHelp.FieldByName('CODE').EditMask := EmptyStr;

               //qryHelp.SQL.Text := 'SELECT a.ID CODE, a.NM NAME , '''' BNK_CD,'''' BNKNM ,'''' SVG_OWNR,'''' ACCNO  FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';
               qryHelp.SQL.Text :=  'SELECT a.ID CODE, a.NM NAME , PY_BNK_CD1 BNK_CD ,b.CODNAME BNKNM ,a.NM SVG_OWNR,a.PY_BOOK_1  ACCNO FROM GBSALBCT a ,CCCODEST b  WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND   isnull(rtrim(a.RET_DT),'''') =''''  AND   b.CODEGUBN = ''107''  AND   a.PY_BNK_CD1  *=b.CCD ' +#13#10+
                                    'UNION ALL'+ #13#10+
                                    'SELECT a.ID CODE, a.NM NAME , '''' BNK_CD,'''' BNKNM ,'''' SVG_OWNR,'''' ACCNO  FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M'' AND   a.ID not in (select b.ID from GBSALBCT b where  (b.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR b.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND isnull(rtrim(b.RET_DT),'''') ='''') ';
               
            end;
         2:
            begin
               QryHelp.FieldByName('CODE').EditMask := EmptyStr;
               QryHelp.SQL.Text := 'SELECT ''XXXXX'' CODE, ''직원외 개인'' NAME , '''' BNK_CD,'''' BNKNM ,'''' SVG_OWNR,'''' ACCNO  ';
            end;
      else
         Exit;
      end;

      qryHelp.Open;

      pl_CodeHelp.Parent := TDBGrid(Sender).Parent;

      pl_CodeHelp.Left := TDBGrid(Sender).Left + Rect.Left;
      pl_CodeHelp.Top := Rect.Top;                // + 18;

      pl_CodeHelp.Visible := True;
      dbg_Help.SetFocus;
   end
   else
      if pos('ACCT_', FFieldName) > 0 then
   begin
      CDSetAC.Close;

      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
            end;
         1:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
            end;
         2:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
            end;
      else
         Exit;
      end;

      CDSetAC.Open;
      pl_AC.Parent := TDBGrid(Sender).Parent;

      pl_AC.Left := TDBGrid(Sender).Left + Rect.Left;
      pl_AC.Top  := Rect.Top;                // + 18;

      pl_AC.Visible := True;

      dbg_Ac.SetFocus;
   end
   else if pos('BNK_', FFieldName) > 0 then
   begin

      CDSetBANK.Close;

      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               CDSetBANK.SQL.Text := 'SELECT CCD CCD, CODNAME CODNAME FROM CCCODEST  WHERE CODEGUBN = ''107''  AND (CCD LIKE ' + QuotedStr(lsKeyWord) + ' OR CODNAME LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY CCD ';
            end;
         1:
            begin
               CDSetBANK.SQL.Text := 'SELECT CCD CCD, CODNAME CODNAME FROM CCCODEST  WHERE CODEGUBN = ''107''  AND (CCD LIKE ' + QuotedStr(lsKeyWord) + ' OR CODNAME LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY CCD ';
            end;
         2:
            begin
               CDSetBANK.SQL.Text := 'SELECT CCD CCD, CODNAME CODNAME FROM CCCODEST  WHERE CODEGUBN = ''107''  AND (CCD LIKE ' + QuotedStr(lsKeyWord) + ' OR CODNAME LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY CCD ';
            end;
      else
         Exit;
      end;

      CDSetBANK.Open;
      pl_BNK.Parent := TDBGrid(Sender).Parent;

      pl_BNK.Left := TDBGrid(Sender).Left + Rect.Left;
      pl_BNK.Top  := Rect.Top;                // + 18;

      pl_BNK.Visible := True;

      dbg_BANK.SetFocus;

   end;

end;

procedure TGC8100S2N.dbg_BNK_VENKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case key of
      vk_Return:
         begin
            SendMessage(TDBGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
         end;
   end;

end;

procedure TGC8100S2N.dbg_BNK_VENTitleClick(Column: TColumn);
begin
  DBGridSort(Column);
end;

procedure TGC8100S2N.pc_AttachDocsChange(Sender: TObject);
begin
   if isEditing then
      Self.bbtn_Save.Click;
end;


procedure TGC8100S2N.qry_BNK_VENAfterEdit(DataSet: TDataSet);
begin
   if DataSet.FieldByName('FLAG').AsString = ' ' then
   begin
      DataSet.Edit;
      DataSet.FieldByName('FLAG').AsString := 'U';
      DataSet.Post;
   end;

end;

procedure TGC8100S2N.qry_BNK_VENNewRecord(DataSet: TDataSet);
var
   iSLP_CD: integer;
begin
   if TryStrToint(Copy(Self.FREG_NO, 10, 1), iSLP_CD) then
   begin
      // 1 : 매출  2 : 매입
      case iSLP_CD of
         1: DataSet.FieldByName('IN_YN').AsString := '1'; // 수입결의서
         2, 3, 6: DataSet.FieldByName('IN_YN').AsString := '2'; // 지출결의서
      else
         DataSet.FieldByName('IN_YN').AsString := '2'; // 그외는 매입을 기본값으로..
      end
   end;

   DataSet.FieldByName('HOSPI').AsString := Self.FHOSPI;
   DataSet.FieldByName('FLAG').AsString := 'I';
   DataSet.FieldByName('KIND').AsString := intTostr(Self.pc_AttachDocs.ActivePageIndex+4);
   DataSet.FieldByName('REG_NO').AsString := FREG_NO;
   DataSet.FieldByName('REQ_NO').AsString := FREQ_NO;
   DataSet.FieldByName('SEQ').AsInteger := DataSet.RecordCount + 1;

end;

procedure TGC8100S2N.bbtn_AppendClick(Sender: TObject);
begin
   if not (cbx_BNK_VEN.Checked or cbx_BNK_ID.Checked or cbx_BNK_IDO.Checked) then
   begin
      MessageDlgTimer('입금계좌  대상를 먼저 선택하여 주십시오.');
      Exit;
   end;

   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            qry_BNK_VEN.Append;
            dbg_BNK_VEN.SelectedIndex := 0;
            dbg_BNK_VEN.SetFocus;
         end;
      1:
         begin
            qry_BNK_ID.Append;
            dbg_BNK_ID.SelectedIndex := 0;
            dbg_BNK_ID.SetFocus;
         end;
      2:
         begin
            qry_BNK_IDO.Append;
            dbg_BNK_IDO.SelectedIndex := 0;
            dbg_BNK_IDO.SetFocus;
         end;
   end;
end;

procedure TGC8100S2N.bbtn_SaveClick(Sender: TObject);
var
   DataSet: TDataSet;
   ADOQry: TADOQuery;
   REGDATE: String;
begin
  REGDATE := copy(FREG_NO,1,8);
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_BNK_VEN;
         end;
      1:
         begin
            DataSet := qry_BNK_ID;
         end;
      2:
         begin
            DataSet := qry_BNK_IDO;
         end;
   else
      Exit;
   end;

   if (DataSet.State in [dsEdit, dsInsert]) then
      DataSet.Post;

   DataSet.Disablecontrols;
   DataSet.Filtered := False;
   DataSet.Enablecontrols;

   DataSet.AfterScroll := nil;

   ADOQry := TADOQuery.Create(Self);
   try
      ADOQry.Connection := GCCmnDMS.ADOConnection1;

      with DataSet do
      begin
         First;
         while not Eof do
         begin
            ADOQry.SQL.Clear;
            case Self.pc_AttachDocs.ActivePageIndex of
              0:
                begin
                     DataSet := qry_BNK_VEN;
                     if  FieldByName('ACCT_CD').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계정코드'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('ACCT_NM').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계정명'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('MAIN_NO').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'사업자등록번호(개인주민번호)'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('MAIN_NM').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'사업자명'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('CREDIT_NO').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계좌번호'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('AMOUNT').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'금액'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('SVG_OWNR').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'예금주'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                end;
              1:
                begin
                     DataSet := qry_BNK_ID;
                     if  FieldByName('MAIN_NO').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'사원번호'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                        if  FieldByName('MAIN_NM').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'사원성명'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('ACCT_CD').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계정코드'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('ACCT_NM').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계정명'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('CREDIT_NO').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계좌번호'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('AMOUNT').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'금액'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('SVG_OWNR').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'예금주'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                end  ;
              2:
                begin
                     DataSet := qry_BNK_IDO;
                     if  FieldByName('ACCT_CD').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계정코드'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('ACCT_NM').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계정명'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('CREDIT_NO').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'계좌번호'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('AMOUNT').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'금액'+'"을 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                     if  FieldByName('SVG_OWNR').AsString = '' then
                         begin
                              MessageDlg('입금계좌 항목 중 "'+'예금주'+'"를 입력하신 후 저장하여 주시기 바랍니다.', mtInformation, [mbOk], 0);
                              exit;
                         end;
                end;
            else
                Exit;
            end;

          IF Self.pc_AttachDocs.ActivePageIndex  <> 2 THEN
          BEGIN
            if Length(Trim(FieldByName('MAIN_NO').AsString)) < iPIDSIZE then
            begin
                if (not CheckValue(FieldByName('MAIN_NO').AsString)) then
                begin
                   Next;
                   Continue;
                end;
            end
            else begin   // 주민번호 일경우
               //이전소스) 2019.07.04
               //if (not CheckPersonalID(Trim(FieldByName('MAIN_NO').AsString))) then
               //2019.07.04 외국인 주민번호 체크 추가
               if (not CheckPersonalID2(Trim(FieldByName('MAIN_NO').AsString))) then
               begin
                  Next;
                  Continue;
               end
            end;
          END;

            if Self.pc_AttachDocs.ActivePageIndex <= 1 then
            begin
                if FieldByName('FLAG').AsString = 'I' then
                begin
                   ADOQry.SQL.Text := ' INSERT INTO GCATCHDC '
                      + ' (HOSPI,REG_NO,REQ_NO,KIND,SEQ,IN_YN,SLIP_NO,MAIN_NO,MAIN_NM,CREDIT_NO,REMARK,AMOUNT,ACCT_CD, ACCT_NM,PUB_DTE,BNK_CD,BNK_NM,SVG_OWNR ) '
                      + ' SELECT '
                      + QuotedStr(FieldByName('HOSPI').AsString)     + ' , '
                      + QuotedStr(FieldByName('REG_NO').AsString)    + ' , '
                      + QuotedStr(FieldByName('REQ_NO').AsString)    + ' , '
                      + QuotedStr(FieldByName('KIND').AsString)      + ' , '
                      + ' ISNULL(MAX(SEQ),0) + 1                         , '
                      + QuotedStr(FieldByName('IN_YN').AsString)     + ' , '
                      + QuotedStr(FieldByName('SLIP_NO').AsString)   + ' , '
                      + QuotedStr(FieldByName('MAIN_NO').AsString)   + ' , '
                      + QuotedStr(FieldByName('MAIN_NM').AsString)   + ' , '
                      + QuotedStr(FieldByName('CREDIT_NO').AsString) + ' , '
                      + QuotedStr(FieldByName('REMARK').AsString)    + ' , '
                      + floatTostr(FieldByName('AMOUNT').AsFloat)    + ' , '
                      + QuotedStr(FieldByName('ACCT_CD').AsString)   + ' , '
                      + QuotedStr(FieldByName('ACCT_NM').AsString)   + ' , '
                      + QuotedStr(REGDATE)                           + ' , '
                      + QuotedStr(FieldByName('BNK_CD').AsString)   + ' , '
                      + QuotedStr(FieldByName('BNK_NM').AsString)   + ' , '
                      + QuotedStr(FieldByName('SVG_OWNR').AsString)
                      + ' FROM GCATCHDC '
                      + ' WHERE '
                      + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                      + ' KIND = ' + QuotedStr(FieldByName('KIND').AsString);
                end
                else
                   if FieldByName('FLAG').AsString = 'U' then
                begin
                   ADOQry.SQL.Text := ' UPDATE GCATCHDC SET '
                      + ' REQ_NO  = ' + QuotedStr(FieldByName('REQ_NO').AsString)      + ' , '
                      + ' IN_YN   = ' + QuotedStr(FieldByName('IN_YN').AsString)       + ' , '
                      + ' SLIP_NO = ' + QuotedStr(FieldByName('SLIP_NO').AsString)     + ' , '
                      + ' MAIN_NO = ' + QuotedStr(FieldByName('MAIN_NO').AsString)     + ' , '
                      + ' MAIN_NM = ' + QuotedStr(FieldByName('MAIN_NM').AsString)     + ' , '
                      + ' CREDIT_NO = ' + QuotedStr(FieldByName('CREDIT_NO').AsString) + ' , '
                      + ' REMARK    = ' + QuotedStr(FieldByName('REMARK').AsString)    + ' , '
                      + ' AMOUNT    = ' + floatTostr(FieldByName('AMOUNT').AsFloat)    + ' , '
                      + ' ACCT_CD   = ' + QuotedStr(FieldByName('ACCT_CD').AsString)   + ' , '
                      + ' ACCT_NM   = ' + QuotedStr(FieldByName('ACCT_NM').AsString)   + ' , '
                      + ' PUB_DTE   = ' + QuotedStr(REGDATE)                           + ' , '
                      + ' BNK_CD    = ' + QuotedStr(FieldByName('BNK_CD').AsString)    + ' , '
                      + ' BNK_NM    = ' + QuotedStr(FieldByName('BNK_NM').AsString)    + ' , '
                      + ' SVG_OWNR  = ' + QuotedStr(FieldByName('SVG_OWNR').AsString)
                      + ' WHERE '
                      + ' HOSPI = ' + QuotedStr(FieldByName('HOSPI').AsString) + ' AND '
                      + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                      + ' KIND = ' + QuotedStr(FieldByName('KIND').AsString) + ' AND '
                      + ' SEQ = ' + Trim(FieldByName('SEQ').AsString);
                end
                else
                   if FieldByName('FLAG').AsString = 'D' then
                begin
                   ADOQry.SQL.Text := ' DELETE FROM GCATCHDC '
                      + ' WHERE '
                      + ' HOSPI = ' + QuotedStr(FieldByName('HOSPI').AsString) + ' AND '
                      + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                      + ' KIND = ' + QuotedStr(FieldByName('KIND').AsString) + ' AND '
                      + ' SEQ = ' + Trim(FieldByName('SEQ').AsString);
                end;
            end
            else if Self.pc_AttachDocs.ActivePageIndex = 2 then
            begin
                if FieldByName('FLAG').AsString = 'I' then
                begin
                   ADOQry.SQL.Text := ' INSERT INTO GCATCHDC '
                      + ' (HOSPI,REG_NO,REQ_NO,KIND,SEQ,IN_YN,SLIP_NO,MAIN_NO,MAIN_NM,CREDIT_NO,REMARK,AMOUNT,TAX,ACCT_CD, ACCT_NM,PUB_DTE,BNK_CD,BNK_NM,SVG_OWNR ) '
                      + ' SELECT '
                      + QuotedStr(FieldByName('HOSPI').AsString)     + ' , '
                      + QuotedStr(FieldByName('REG_NO').AsString)    + ' , '
                      + QuotedStr(FieldByName('REQ_NO').AsString)    + ' , '
                      + QuotedStr(FieldByName('KIND').AsString)      + ' , '
                      + ' ISNULL(MAX(SEQ),0) + 1                         , '
                      + QuotedStr(FieldByName('IN_YN').AsString)     + ' , '
                      + QuotedStr(FieldByName('SLIP_NO').AsString)   + ' , '
                      //+ QuotedStr(FieldByName('MAIN_NO').AsString)   + ' , '
                      //+ QuotedStr(FieldByName('MAIN_NM').AsString)   + ' , '
                      + '''XXXXX'''+' , '
                      + '''직원외 개인'''+' , '
                      + QuotedStr(FieldByName('CREDIT_NO').AsString) + ' , '
                      + QuotedStr(FieldByName('REMARK').AsString)    + ' , '
                      + floatTostr(FieldByName('AMOUNT').AsFloat)    + ' , '
                      + floatTostr(FieldByName('TAX').AsFloat)       + ' , '
                      + QuotedStr(FieldByName('ACCT_CD').AsString)   + ' , '
                      + QuotedStr(FieldByName('ACCT_NM').AsString)   + ' , '
                      + QuotedStr(REGDATE)                           + ' , '
                      + QuotedStr(FieldByName('BNK_CD').AsString)    + ' , '
                      + QuotedStr(FieldByName('BNK_NM').AsString)    + ' , '
                      + QuotedStr(FieldByName('SVG_OWNR').AsString)
                      + ' FROM GCATCHDC '
                      + ' WHERE '
                      + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                      + ' KIND = ' + QuotedStr(FieldByName('KIND').AsString);
                end
                else
                   if FieldByName('FLAG').AsString = 'U' then
                begin
                   ADOQry.SQL.Text := ' UPDATE GCATCHDC SET '
                      + ' REQ_NO    = ' + QuotedStr(FieldByName('REQ_NO').AsString)    + ' , '
                      + ' IN_YN     = ' + QuotedStr(FieldByName('IN_YN').AsString)     + ' , '
                      + ' SLIP_NO   = ' + QuotedStr(FieldByName('SLIP_NO').AsString)   + ' , '
                      //+ ' MAIN_NO   = ' + QuotedStr(FieldByName('MAIN_NO').AsString)   + ' , '
                      //+ ' MAIN_NM   = ' + QuotedStr(FieldByName('MAIN_NM').AsString)   + ' , '
                      + ' MAIN_NO   = ''XXXXX''       , '
                      + ' MAIN_NM   = ''직원외 개인'' , '
                      + ' CREDIT_NO = ' + QuotedStr(FieldByName('CREDIT_NO').AsString) + ' , '
                      + ' REMARK    = ' + QuotedStr(FieldByName('REMARK').AsString)    + ' , '
                      + ' AMOUNT    = ' + floatTostr(FieldByName('AMOUNT').AsFloat)    + ' , '
                      + ' TAX       = ' + floatTostr(FieldByName('TAX').AsFloat)       + ' , '
                      + ' ACCT_CD   = ' + QuotedStr(FieldByName('ACCT_CD').AsString)   + ' , '
                      + ' ACCT_NM   = ' + QuotedStr(FieldByName('ACCT_NM').AsString)   + ' , '
                      + ' PUB_DTE   = ' + QuotedStr(REGDATE)                           + ' , '
                      + ' BNK_CD    = ' + QuotedStr(FieldByName('BNK_CD').AsString)    + ' , '
                      + ' BNK_NM    = ' + QuotedStr(FieldByName('BNK_NM').AsString)    + ' , '
                      + ' SVG_OWNR  = ' + QuotedStr(FieldByName('SVG_OWNR').AsString)
                      + ' WHERE '
                      + ' HOSPI  = ' + QuotedStr(FieldByName('HOSPI').AsString)  + ' AND '
                      + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                      + ' KIND   = ' + QuotedStr(FieldByName('KIND').AsString)   + ' AND '
                      + ' SEQ    = ' + Trim(FieldByName('SEQ').AsString);
                end
                else
                   if FieldByName('FLAG').AsString = 'D' then
                begin
                   ADOQry.SQL.Text := ' DELETE FROM GCATCHDC '
                      + ' WHERE '
                      + ' HOSPI  = ' + QuotedStr(FieldByName('HOSPI').AsString)  + ' AND '
                      + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                      + ' KIND   = ' + QuotedStr(FieldByName('KIND').AsString)   + ' AND '
                      + ' SEQ    = ' + Trim(FieldByName('SEQ').AsString);
                end;
            end;

            //MessageDlgTimer(adoqry.sql.text);
            if not SameText(ADOQry.SQL.Text, EmptyStr) then
            begin
               SQLWriter(ADOQry);
               ADOQry.ExecSQL;
            end;

            Next;
         end;

         DataSet.Close;
         DataSet.Open;
         DataSet.Filtered := True;
      end;

      ADOQry.Close;
      ADOQry.Free;
   except
      Rollback_Work(ADOQry);
      ADOQry.Close;
      ADOQry.Free;
   end;

   //2016.06.14합계액표기때문에 추가  -start
   Self.qry_BNK_ALL.Close;
   Self.qry_BNK_ALL.Parameters.ParamByName('HOSPI').Value      := Self.FHOSPI;
   Self.qry_BNK_ALL.Parameters.ParamByName('REG_NO').Value     := Self.FREG_NO;
   Self.qry_BNK_ALL.Open;
   //2016.06.14합계액표기때문에 추가  -end

end;

procedure TGC8100S2N.bbtn_DeleteClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   try
      case Self.pc_AttachDocs.ActivePageIndex of
         0:
            begin
               DataSet := qry_BNK_VEN;
            end;
         1:
            begin
               DataSet := qry_BNK_ID;
            end;
         2:
            begin
               DataSet := qry_BNK_IDO;
            end;
      else
         Exit;
      end;

      if not DataSet.Active then
         Exit;

      if (DataSet.State in [dsEdit, dsInsert]) then
      begin
         DataSet.Cancel;
         Exit;
      end;

      if DataSet.FieldByName('FLAG').AsString = 'I' then
      begin
         DataSet.Delete;
         Exit;
      end;

      // DataSet.Edit; 실행후에 State가 dsEdit로 설정이 안되어서 두번연속 검사하여 처리함..ㅡㅡ;
      // 두번째 처리하면 반영됨..ㅡㅡ;
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('FLAG').AsString := 'D';
      DataSet.Post;

      // 삭제된 필드를 안 보여주기 위하여 필터링을 한다.
      DataSet.DisableControls;
      DataSet.Filtered := False;
      DataSet.Filter := '(FLAG <> ''D'')';
      DataSet.Filtered := True;
      DataSet.EnableControls;

   finally
      self.bbtn_Save.Click;
   end;

end;

procedure TGC8100S2N.bbtn_ExitClick(Sender: TObject);
begin
Close;
end;

procedure TGC8100S2N.dbg_HelpDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_BNK_VEN;
         end;
      1:
         begin
            DataSet := qry_BNK_ID;
         end;
      2:
         begin
            DataSet := qry_BNK_IDO;
         end;
   else
      Exit;
   end;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('MAIN_NO').AsString   := qryHelp.FieldByName('CODE').AsString;
      DataSet.FieldByName('MAIN_NM').AsString   := qryHelp.FieldByName('NAME').AsString;

      //2016.07.20 개인이나 직원외는 은행명과 계좌가 없는 경우가 있음으로 거래처일때만 쓴다.
      if Self.pc_AttachDocs.ActivePageIndex = 0 then
      begin
      DataSet.FieldByName('BNK_CD').AsString    := qryHelp.FieldByName('BNK_CD').AsString;
      DataSet.FieldByName('BNK_NM').AsString    := qryHelp.FieldByName('BNKNM').AsString;
      DataSet.FieldByName('CREDIT_NO').AsString := qryHelp.FieldByName('ACCNO').AsString;
      DataSet.FieldByName('SVG_OWNR').AsString  := qryHelp.FieldByName('SVG_OWNR').AsString;
      end;
      //2017.03.20 직원급여계좌
      if (Self.pc_AttachDocs.ActivePageIndex = 1) and (qryHelp.FieldByName('BNK_CD').AsString <> '') then
      begin
      DataSet.FieldByName('BNK_CD').AsString    := qryHelp.FieldByName('BNK_CD').AsString;
      DataSet.FieldByName('BNK_NM').AsString    := qryHelp.FieldByName('BNKNM').AsString;
      DataSet.FieldByName('CREDIT_NO').AsString := qryHelp.FieldByName('ACCNO').AsString;
      DataSet.FieldByName('SVG_OWNR').AsString  := qryHelp.FieldByName('SVG_OWNR').AsString;
      end;


      DataSet.Post;
   except
   end;

   TDBGrid(Sender).Parent.Visible := False;

   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            dbg_BNK_VEN.SetFocus;
         end;
      1:
         begin
            dbg_BNK_ID.SetFocus;
         end;
      2:
         begin
            dbg_BNK_IDO.SetFocus;
         end;
   else
      Exit;
   end;

end;

procedure TGC8100S2N.dbg_HelpExit(Sender: TObject);
begin
  TDBGrid(Sender).Parent.Visible := False;
end;

procedure TGC8100S2N.dbg_HelpKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case key of
      vk_Return: dbg_HelpDblClick(Self.dbg_Help);
      vk_Escape: pl_CodeHelp.Visible := False;
   end;

end;

procedure TGC8100S2N.dbg_AcDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_BNK_VEN;
         end;
      1:
         begin
            DataSet := qry_BNK_ID;
         end;
      2:
         begin
            DataSet := qry_BNK_IDO;
         end;
   else
      Exit;
   end;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('ACCT_CD').AsString := CDSetAC.FieldByName('CODE').AsString;
      DataSet.FieldByName('ACCT_NM').AsString := CDSetAC.FieldByName('NAME').AsString;

      DataSet.Post;
   except
   end;

   TDBGrid(Sender).Parent.Visible := False;

   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            dbg_BNK_VEN.SetFocus;
         end;
      1:
         begin
            dbg_BNK_ID.SetFocus;
         end;
      2:
         begin
            dbg_BNK_IDO.SetFocus;
         end;

   else
      Exit;
   end;
end;

function  TGC8100S2N.CheckValue(ValueNo: String): Boolean;
var
  StrQry: String;
  StrQry_Ac: String;
begin
   Result := True;
   if not (pc_AttachDocs.ActivePageIndex in [0..1]) then exit;

   if (pc_AttachDocs.ActivePageIndex in [0]) then
   begin
     // StrQry := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME FROM GEVNDIFT a WHERE (a.BIZSNO LIKE ' + QuotedStr(ValueNo) + ') AND ISNULL(a.VALID, ''Y'') <> ''N''';
     StrQry := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME , a.BNK_CD,b.CODNAME BNKNM ,a.SVG_OWNR,a.ACCNO FROM GEVNDIFT a ,  CCCODEST b WHERE (a.BIZSNO LIKE ' + QuotedStr(ValueNo) + ') AND ISNULL(a.VALID, ''Y'') <> ''N'' AND b.CODEGUBN = ''107'' AND   a.BNK_CD  *=b.CCD ';

   end
   else if (pc_AttachDocs.ActivePageIndex in [1]) then
   begin
    //  StrQry := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(ValueNo) +  ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';
      StrQry := 'SELECT a.ID CODE, a.NM NAME , '''' BNK_CD,'''' BNKNM ,'''' SVG_OWNR,'''' ACCNO FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(ValueNo) +  ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';

   end;
   qryHelp.Close;
   qryHelp.SQL.Clear;
   qryHelp.SQL.Text := StrQry;
   qryHelp.Open;
   if qryHelp.RecordCount <= 0 then
      Result := False;
end;


procedure TGC8100S2N.AllDelete(AttachDocKind: integer);
var
   DataSet: TDataSet;
   ADOQry: TADOQuery;
begin
   ADOQry := TADOQuery.Create(Self);
   try
      ADOQry.Connection := GCCmnDMS.ADOConnection1;

      ADOQry.SQL.Clear;

      ADOQry.SQL.Text := ' DELETE FROM GCATCHDC '
         + ' WHERE '
         + ' REQ_NO = ' + QuotedStr(self.FREQ_NO) + ' AND '
         + ' KIND = ' + QuotedStr(intTostr(AttachDocKind));

      ADOQry.ExecSQL;

      DataRefresh;

   finally
      ADOQry.Close;
      ADOQry.Free;
   end;

end;

procedure TGC8100S2N.dbg_BANKDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_BNK_VEN;
         end;
      1:
         begin
            DataSet := qry_BNK_ID;
         end;
      2:
         begin
            DataSet := qry_BNK_IDO;
         end;
   else
      Exit;
   end;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('BNK_CD').AsString := CDSetBANK.FieldByName('CCD').AsString;
      DataSet.FieldByName('BNK_NM').AsString := CDSetBANK.FieldByName('CODNAME').AsString;

      DataSet.Post;
   except
   end;

   TDBGrid(Sender).Parent.Visible := False;

   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            dbg_BNK_VEN.SetFocus;
         end;
      1:
         begin
            dbg_BNK_ID.SetFocus;
         end;
      2:
         begin
            dbg_BNK_IDO.SetFocus;
         end;

   else
      Exit;
   end;
end;

procedure TGC8100S2N.dbg_AcKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     case key of
      vk_Return: dbg_AcDblClick(Self.dbg_Help);
      vk_Escape: pl_AC.Visible := False;
   end;

end;

procedure TGC8100S2N.dbg_BANKExit(Sender: TObject);
begin
   TDBGrid(Sender).Parent.Visible := False;
end;

procedure TGC8100S2N.dbg_BANKKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case key of
      vk_Return: dbg_BANKDblClick(Self.dbg_Help);
      vk_Escape: pl_BNK.Visible := False;
   end;

end;

procedure TGC8100S2N.bbt_print1Click(Sender: TObject);
begin

   Application.CreateForm(TGC8300S2N, GC8300S2N);
   GC8300S2N.qry_BNK_ID.Close;

   GC8300S2N.qry_BNK_ID.Parameters.ParamByName('HOSPI').Value  :=  Self.FHOSPI;
   GC8300S2N.qry_BNK_ID.Parameters.ParamByName('REG_NO').Value :=  Self.FREG_NO ;
   SQLWriter(GC8300S2N.qry_BNK_ID);
   GC8300S2N.qry_BNK_ID.Open;

   if GC8300S2N.qry_BNK_ID.RecordCount = 0 then
   begin
      MessageDlg('출력할 입금내역 자료가 없습니다.', mtWarning, [mbOK], 0);
      exit;
   end;


   GC8300S2N.QuickRep1.PreviewModal;

   //GC8300S2N.QuickRep1.Preview;
   GC8300S2N.Close;
end;

//2016.06.14합계액표기때문에 추가
procedure TGC8100S2N.qry_BNK_ALLAfterOpen(DataSet: TDataSet);
var
   bm: TBookMark;
   amt: Double;
begin
   with DataSet do
   begin
      try
         DisableControls;
         bm := GetBookMark;

         First;

         amt := 0;
         while not Eof do
         begin
            amt := amt + FieldByName('AMOUNT').AsFloat;
            Next;
         end;

         Self.lbl_amount.Caption := '사용금액 :  ' + FormatFloat('#,##0', amt) + '원';
         Self.lbl_count.Caption  := '사용건수 :  ' + intTostr(RecordCount) + '건';

         if BookmarkValid(bm) then
            GotoBookMark(bm);

         FreeBookMark(bm);

      finally
         EnableControls;
      end;
   end;
end;

procedure TGC8100S2N.btn_sampleClick(Sender: TObject);
var
   xl, xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

        xlsheet.Name := '대량입금계좌 sample' ;
        xl.Visible := True;
        xlsheet.Cells[1, 1]:= '';

        for jj := 1 to 11 do begin
           if  jj =1 then
            xlsheet.Cells[2, jj] := '순번'
           else if  jj =2 then
            xlsheet.Cells[2, jj] := '사업자등록번호/사원번호'
           else if  jj =3 then
            xlsheet.Cells[2, jj] := '거래처/사원명'
           else if  jj =4 then
            xlsheet.Cells[2, jj] := '은행'
           else if  jj =5 then
            xlsheet.Cells[2, jj] := '은행명'
           else if  jj =6 then
            xlsheet.Cells[2, jj] := '계좌번호'
           else if  jj =7 then
            xlsheet.Cells[2, jj] := '금액'
           else if  jj =8 then
            xlsheet.Cells[2, jj] := '예금주'
           else if  jj =9 then
            xlsheet.Cells[2, jj] := '계정코드'
           else if  jj =10 then
            xlsheet.Cells[2, jj] := '계정명'
           else if  jj =11 then
            xlsheet.Cells[2, jj] := '품명'  ;

            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;


        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
        xlsheet.Cells.Font.Name :='맑은 고딕';       //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;

     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
     end;
end;

procedure TGC8100S2N.ClearStringGride;
var
   i, j: Integer;
begin
   for i := 0 to StringGrid1.ColCount - 1 do
   begin
      for j := 0 to StringGrid1.RowCount - 1 do
      begin
         StringGrid1.Cells[i, j] := '';
      end;
   end;
end;

procedure TGC8100S2N.btn_openClick(Sender: TObject);
var
   i: integer;
begin
   Self.pc_AttachDocs.ActivePageIndex := 3 ;
   ts_excel.Visible         :=true;
   pl_ActionButtons.Visible :=true;
   bbtn_Append.Enabled := false ;
   bbtn_Delete.Enabled := false ;
   bbtn_Save.visible   := false ;
   btn_save.visible    := true  ;

   ClearStringGride;
   StringGrid_Title_Setting ;
   StringGrid1.ColCount := 11;
   if OpenDialog1.Execute then
   begin
      if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
         StringGrid1.LoadFromXLS(OpenDialog1.FileName)
      else if Pos('.CSV', UpperCase(OpenDialog1.FileName)) > 0 then
         StringGrid1.LoadFromCSV(OpenDialog1.FileName);
   end;
end;

procedure TGC8100S2N.StringGrid_Title_Setting;
var
   i: Integer;
begin
   ClearStringGride;
   StringGrid1.FixedRows := 1;
   StringGrid1.ColCount := 11;
   StringGrid1.RowCount := 5;
   StringGrid1.Cells[ 0, 0] := '순번';
   StringGrid1.Cells[ 1, 0] := '사업자등록번호/사원번호';
   StringGrid1.Cells[ 2, 0] := '거래처/사원명';
   StringGrid1.Cells[ 3, 0] := '은행';
   StringGrid1.Cells[ 4, 0] := '은행명';
   StringGrid1.Cells[ 5, 0] := '계좌번호';
   StringGrid1.Cells[ 6, 0] := '금액';
   StringGrid1.Cells[ 7, 0] := '예금주';
   StringGrid1.Cells[ 8, 0] := '계정코드';
   StringGrid1.Cells[ 9, 0] := '계정명';
   StringGrid1.Cells[10, 0] := '품명';

end;

procedure TGC8100S2N.btn_saveClick(Sender: TObject);
var
i,h ,k,sSLP_CD :integer;
sPUB_DTE,sHOSPI   ,sREG_NO    ,sREQ_NO    ,sIN_YN  ,sSEQ     ,
sKIND   ,sMAIN_NO ,sMAIN_NM   ,sCREDIT_NO ,sAMOUNT ,sSLIP_NO ,
sREMARK ,sACCT_CD ,sACCT_NM   ,sBNK_CD    ,sBNK_NM ,sSVG_OWNR: string;
aQuery,cQuery : TADOQuery;
begin
 // LIKE ' + '''%' + Trim(ed_Ctnt.Text) + '%'' ');

 sPUB_DTE := copy(FREG_NO,1,8);
 sHOSPI   := Self.FHOSPI;
 sREG_NO  := FREG_NO;
 sREQ_NO  := FREQ_NO;

    if TryStrToint(Copy(Self.FREG_NO, 10, 1), sSLP_CD) then
   begin
      // 1 : 매출  2 : 매입
      case sSLP_CD of
         1:       sIN_YN := '1'; // 수입결의서
         2, 3, 6: sIN_YN := '2'; // 지출결의서
      else
         sIN_YN  := '2'; // 그외는 매입을 기본값으로..
      end
   end;


  aQuery := TADOQuery.Create(Application);
  aQuery.Connection := GCCmnDMS.ADOConnection1;

  //1.엑셀로 로드한 값을 insert하는 roope
   FOR i := 1 to StringGrid1.RowCount-1 DO
   BEGIN
   ///****************************************************//
     sMAIN_NO    := StringReplace(trim(StringGrid1.Cells[1,i]), '-', '', [rfReplaceAll ]);
     sMAIN_NM    := trim(StringGrid1.Cells[ 2, i]) ;

     IF (sMAIN_NO <> '') OR (sMAIN_NM <> '') THEN
     BEGIN
        sCREDIT_NO  := trim(StringGrid1.Cells[ 5, i]);
        sREMARK     := trim(StringGrid1.Cells[10, i]);
        sAMOUNT     := trim(StringGrid1.Cells[ 6, i]);
        sSVG_OWNR   := trim(StringGrid1.Cells[ 7, i]);

        //A.거래처인지,직원인지,일반인지 구분하기 위해 -start
        //4:입금계좌(거래처),5:입금계좌(사원), 6:입금계좌(일반)
        If length(sMAIN_NO) =10 Then
           Begin
           sKIND       := '4' ;
           End
        Else if length(sMAIN_NO) =5 then
          Begin
            cQuery := TADOQuery.Create(Application);
            cQuery.Connection :=  GCCmnDMS.ADOConnection1;
            with cQuery do
            begin
             Close;
             sql.Clear;
             sql.Add(' SELECT ID,NM                                     ');
             sql.Add('   FROM GAINSAMT                                  ');
             sql.Add(' WHERE  ID =  upper(''' + (Trim(sMAIN_NO)) + ''') ');
             open;
              if cQuery.RecordCount > 0 then
               begin
               sKIND       := '5' ;
               sMAIN_NO    := cQuery.Fields[0].AsString;
               sMAIN_NM    := cQuery.Fields[1].AsString;
               end
              else
               begin
               sKIND       := '6' ;
               sMAIN_NO    := 'XXXXX' ;
               sMAIN_NM    := '직원외 개인';
               end;
            end ;
            cQuery.Close;
            cQuery.Free;
          End
        Else
          Begin
          sKIND       := '6' ;
          sMAIN_NO    := 'XXXXX' ;
          sMAIN_NM    := '직원외 개인';
          End;
        //A.거래처인지,직원인지,일반인지 구분하기 위해 -end

        //B.은행코드가 없으면 은행명으로 찾는다.-start
        sBNK_CD      := trim(StringGrid1.Cells[ 3, i]);
        sBNK_NM      := trim(StringGrid1.Cells[ 4, i]);
         If  (sBNK_CD='') and ( sBNK_NM <> '')  Then
          Begin
            cQuery := TADOQuery.Create(Application);
            cQuery.Connection :=  GCCmnDMS.ADOConnection1;
            with cQuery Do
            begin
            Close;
            sql.Clear;
            sql.Add(' SELECT  CCD  ,CODNAME                  ');
            sql.Add('   FROM CCCODEST                        ');
            sql.Add(' WHERE  CODNAME like '''+sBNK_NM + '%'' ');
            sql.Add('   AND  CODEGUBN = ''107''              ');
            open;

             if cQuery.RecordCount > 0 then
             begin
             sBNK_CD := cQuery.Fields[0].AsString;
             sBNK_NM := cQuery.Fields[1].AsString;
             end ;
            end;
           cQuery.Close;
           cQuery.Free;
          End
         Else If  (sBNK_CD<>'') and ( sBNK_NM = '')  Then
          Begin
            cQuery := TADOQuery.Create(Application);
            cQuery.Connection :=  GCCmnDMS.ADOConnection1;
            with cQuery Do
            begin
            Close;
            sql.Clear;
            sql.Add(' SELECT  CCD  ,CODNAME               ');
            sql.Add('   FROM CCCODEST                     ');
            sql.Add(' WHERE  CCD like '''+sBNK_CD  + '%'' ');
            sql.Add('   AND  CODEGUBN = ''107''           ');
            open;
             if cQuery.RecordCount > 0 then
             begin
             sBNK_CD := cQuery.Fields[0].AsString;
             sBNK_NM := cQuery.Fields[1].AsString;
             end ;
            end;
           cQuery.Close;
           cQuery.Free;
          End ;
        //B.은행코드가 없으면 은행명으로 찾는다.-end

        //C. 계정과목명이 없으면 찾는다.-start
        sACCT_CD := trim(StringGrid1.Cells[ 8, i]);
        sACCT_NM := trim(StringGrid1.Cells[ 9, i]);
         If  (sACCT_CD <>'')  Then
          Begin
            cQuery := TADOQuery.Create(Application);
            cQuery.Connection :=  GCCmnDMS.ADOConnection1;
            with cQuery Do
            begin
            Close;
            sql.Clear;
            sql.Add(' SELECT  ACCT_CD  ,ACCT_NM             ');
            sql.Add('   FROM GCCACCTT                       ');
            sql.Add(' WHERE  ACCT_CD like '''+sACCT_CD+ '%''');
            open;
             if cQuery.RecordCount > 0 then
             begin
             sACCT_CD  := cQuery.Fields[0].AsString;
             sACCT_NM  := cQuery.Fields[1].AsString;
             end ;
           cQuery.Close;
           cQuery.Free;
          End ;
        //C. 계정과목명이 없으면 찾는다.-end

       //D.순번을 구한다. -start
            cQuery := TADOQuery.Create(Application);
            cQuery.Connection :=  GCCmnDMS.ADOConnection1;
            with cQuery Do
            begin
            Close;
            sql.Clear;
            sql.Add(' SELECT   ISNULL(MAX(SEQ),0) + 1   ,MAX(SLIP_NO)  ');
            sql.Add('  FROM GCATCHDC                        ');
            sql.Add('  WHERE REG_NO = ''' + sREG_NO +'''    ');
            sql.Add('    AND KIND   = ''' + sKIND   +'''    ');
            open;
             if cQuery.RecordCount > 0 then
             begin
             sSEQ      := IntToStr(cQuery.Fields[0].AsInteger);
             sSLIP_NO  := cQuery.Fields[1].AsString;
             end ;
            end;
           cQuery.Close;
           cQuery.Free;

       //D.순번을 구한다. -end

   // ///****************************************************//


           //저장-start
             With aQuery Do
                Begin
                  Close;
                  sql.Clear;
                  Sql.Add(' INSERT INTO GCATCHDC                       ');
                  sql.Add('         (HOSPI                             ');
                  sql.Add('         ,REG_NO                            ');
                  sql.Add('         ,REQ_NO                            ');
                  sql.Add('         ,KIND                              ');
                  sql.Add('         ,SEQ                               ');
                  sql.Add('         ,IN_YN                             ');
                  sql.Add('         ,SLIP_NO                           ');
                  sql.Add('         ,MAIN_NO                           ');
                  sql.Add('         ,MAIN_NM                           ');
                  sql.Add('         ,CREDIT_NO                         ');
                  sql.Add('         ,REMARK                            ');
                  sql.Add('         ,AMOUNT                            ');
                  sql.Add('         ,ACCT_CD                           ');
                  sql.Add('         ,ACCT_NM                           ');
                  sql.Add('         ,PUB_DTE                           ');
                  sql.Add('         ,BNK_CD                            ');
                  sql.Add('         ,BNK_NM                            ');
                  sql.Add('         ,SVG_OWNR )                        ');
                  sql.Add(' VALUES (                                   ');
                  sql.Add('         ''' + sHOSPI   +'''                ');
                  sql.Add('        ,''' + sREG_NO  +'''                ');
                  sql.Add('        ,''' + sREQ_NO  +'''                ');
                  sql.Add('        ,''' + sKIND + '''                  ');
                  sql.Add('        ,convert(int,'''+ sSEQ+''')         ');
                  sql.Add('        ,''' + sIN_YN   + '''               ');
                  sql.Add('        ,''' + sSLIP_NO + '''               ');
                  sql.Add('        ,''' + sMAIN_NO    +'''             ');
                  sql.Add('        ,''' + sMAIN_NM     +'''            ');
                  sql.Add('        ,''' + sCREDIT_NO  +'''             ');
                  sql.Add('        ,''' + sREMARK     +'''             ');
                  sql.Add('        ,convert(float,'''+ sAMOUNT+''')    ');
                  sql.Add('        ,''' + sACCT_CD    +'''             ');
                  sql.Add('        ,''' + sACCT_NM    +'''             ');
                  sql.Add('        ,''' + sPUB_DTE    +'''             ');
                  sql.Add('        ,''' + sBNK_CD     +'''             ');
                  sql.Add('        ,''' + sBNK_NM     +'''             ');
                  sql.Add('        ,''' + sSVG_OWNR   +'''           ) ');
                  //aQuery.SQL.SaveToFile('C:\GCATCHDC.TXT');

                 ExecSQL;
                 end;
      end;
     END; 
   END;
    aQuery.Close;
    aQuery.Free;

 showmessage('저장되었습니다!!');
 ts_excel.Visible :=False;
 DataRefresh;

end;
end.
