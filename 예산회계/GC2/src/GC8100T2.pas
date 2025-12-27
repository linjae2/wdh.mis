unit GC8100T2;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   ComCtrls,
   Grids,
   StdCtrls,
   ExtCtrls,
   Buttons,
   Menus,
   ToolWin,
   DB,
   ADODB,
   DBGrids;

type
   TGC8100S2 = class(TForm)
      Panel1: TPanel;
      pl_DocKinds: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      pc_AttachDocs: TPageControl;
      ts_Tax: TTabSheet;
      ts_Bill: TTabSheet;
      ts_CreditCard: TTabSheet;
      pl_Tax: TPanel;
      Panel6: TPanel;
      Label1: TLabel;
      pl_Bill: TPanel;
      Panel7: TPanel;
      pl_CreditCard: TPanel;
      Panel8: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      cbx_Tax: TCheckBox;
      cbx_Bill: TCheckBox;
      cbx_CreditCard: TCheckBox;
      bbtn_Exit: TBitBtn;
      dbg_CreditCard: TDBGrid;
      qry_Tax: TADOQuery;
      ds_Tax: TDataSource;
      qry_TaxREQ_NO: TStringField;
      qry_TaxKIND: TStringField;
      qry_TaxSEQ: TIntegerField;
      qry_TaxSLIP_NO: TStringField;
      qry_TaxMAIN_NO: TStringField;
      qry_TaxMAIN_NM: TStringField;
      qry_TaxPUB_DTE: TStringField;
      qry_TaxREMARK: TStringField;
      qry_TaxAMOUNT: TBCDField;
      qry_TaxTAX: TBCDField;
      qry_TaxSUMMONEY: TBCDField;
      qry_TaxFLAG: TStringField;
      qry_Bill: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      IntegerField1: TIntegerField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField7: TStringField;
      BCDField1: TBCDField;
      StringField12: TStringField;
      ds_Bill: TDataSource;
      qry_CreditCard: TADOQuery;
      StringField13: TStringField;
      StringField14: TStringField;
      IntegerField2: TIntegerField;
      StringField15: TStringField;
      StringField16: TStringField;
      StringField17: TStringField;
      StringField18: TStringField;
      StringField19: TStringField;
      BCDField4: TBCDField;
      StringField24: TStringField;
      ds_CreditCard: TDataSource;
      qry_BillREMARK: TStringField;
      qry_TaxCREDIT_NO: TStringField;
      qry_BillCREDIT_NO: TStringField;
      qry_BillTAX: TBCDField;
      qry_BillSUMMONEY: TBCDField;
      qry_CreditCardREMARK: TStringField;
      qry_CreditCardTAX: TBCDField;
      qry_CreditCardSUMMONEY: TBCDField;
      mc_Date: TMonthCalendar;
      pl_ActionButtons: TPanel;
      bbtn_Append: TBitBtn;
      bbtn_Save: TBitBtn;
      bbtn_Delete: TBitBtn;
      qryHelp: TADOQuery;
      dsHelp: TDataSource;
      dbg_Help: TDBGrid;
      qryHelpCODE: TStringField;
      qryHelpNAME: TStringField;
      pl_CodeHelp: TPanel;
      qry_TaxHOSPI: TStringField;
      qry_BillHOSPI: TStringField;
      qry_CreditCardHOSPI: TStringField;
      qry_TaxREG_NO: TStringField;
      qry_BillREG_NO: TStringField;
      qry_CreditCardREG_NO: TStringField;
      qry_TaxIN_YN: TStringField;
      qry_BillIN_YN: TStringField;
      qry_CreditCardIN_YN: TStringField;
      qry_Taxlu_INYN: TStringField;
      ds_CCD: TDataSource;
      qry_CCD: TADOQuery;
      qry_Billlu_INYN: TStringField;
    qry_TaxACCT_CD: TStringField;
    qry_BillACCT_CD: TStringField;
    qry_CreditCardACCT_CD: TStringField;
    CDSetAC: TADOQuery;
    DSAC: TDataSource;
    Panel2: TPanel;
    dbg_Ac: TDBGrid;
    qry_TaxACCT_NM: TStringField;
    qry_BillACCT_NM: TStringField;
    qry_CreditCardACCT_NM: TStringField;
    Panel3: TPanel;
    dbg_Tax: TDBGrid;
    Panel4: TPanel;
    Label4: TLabel;
    Panel5: TPanel;
    dbg_Bill: TDBGrid;
    Panel11: TPanel;
    Label5: TLabel;
      procedure FormCreate(Sender: TObject);
      procedure TabSheetVisibleChange(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure bbtn_ExitClick(Sender: TObject);
      procedure bbtn_AppendClick(Sender: TObject);
      procedure qry_TaxNewRecord(DataSet: TDataSet);
      procedure qry_TaxAfterEdit(DataSet: TDataSet);
      procedure bbtn_DeleteClick(Sender: TObject);
      procedure bbtn_SaveClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure DBGridEditButtonClick(Sender: TObject);
      procedure DBGridNextColumn(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure mc_DateDblClick(Sender: TObject);
      procedure DBGridSortOfColumn(Column: TColumn);
      procedure qry_TaxSUMMONEYSetText(Sender: TField; const Text: string);
      procedure pc_AttachDocsChanging(Sender: TObject;
         var AllowChange: Boolean);
      procedure qry_TaxAMOUNTSetText(Sender: TField; const Text: string);
      procedure qry_TaxTAXSetText(Sender: TField; const Text: string);
      procedure dbg_HelpDblClick(Sender: TObject);
      procedure dbg_HelpKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbg_HelpExit(Sender: TObject);
      procedure dbg_ColExitAutoHelper(Sender: TObject);
    procedure dbg_AcDblClick(Sender: TObject);
    procedure dbg_AcKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
   private
      { Private declarations }
      FFieldName: string;
      isEditing: Boolean;

      procedure DataRefresh;
      procedure AllDelete(AttachDocKind: integer);
      function  CheckValue(ValueNo: String): Boolean;    // 2007.05.10 (+)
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
   GC8100S2: TGC8100S2;

implementation
uses
   GCCMNDMT,
   GCCommon
, DebugPrint, uLoggerConst, uLogger;

{$R *.dfm}

procedure TGC8100S2.FormCreate(Sender: TObject);
begin
   Self.qry_CCD.Open;

   TabSheetVisibleChange(nil);
end;

procedure TGC8100S2.AllDelete(AttachDocKind: integer);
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

procedure TGC8100S2.TabSheetVisibleChange(Sender: TObject);
begin
   if Sender = nil then
      Exit;
   try
      // 선택이 해제되면 해당 증빙여수증 삭제여부를 확인한다.
      if not TCheckBox(Sender).Checked then
      begin
         // 선택한 체크박스에 따라 삭제할 데이터가 있는지 여부를 판별한다.
         case TCheckBox(Sender).Tag of
            0:
               begin
                  if not qry_Tax.Active or (qry_Tax.RecordCount = 0) then
                     Exit;
               end;

            1:
               begin
                  if not qry_Bill.Active or (qry_Bill.RecordCount = 0) then
                     Exit;
               end;
            2:
               begin
                  if not qry_CreditCard.Active or (qry_CreditCard.RecordCount = 0) then
                     Exit;
               end;
         end;

         // 삭제여부 메시지를 확인한다.
         if (MessageBox(0, PAnsiChar('증빙 영수증 자료중 "' + TCheckBox(Sender).Caption + '" 정보를 모두 삭제 하시겠습니까?   '), '증빙영수증 삭제 확인', MB_ICONQUESTION or MB_YESNO or MB_TOPMOST or MB_APPLMODAL or MB_DEFBUTTON2) = idYes) then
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
      ts_Tax.TabVisible := cbx_Tax.Checked;
      ts_Bill.TabVisible := cbx_Bill.Checked;
      ts_CreditCard.TabVisible := cbx_CreditCard.Checked;

      // 현재 선택했던 체크박스가 선택상태이면 탭페이지 활성화
      if TCheckBox(Sender).Checked then
      begin
         Self.pc_AttachDocs.ActivePageIndex := TCheckBox(Sender).Tag
      end
      else
      begin
         // 선택된 체크박스에 따라 탭페이지 활성화
         if cbx_Tax.Checked then
            Self.pc_AttachDocs.ActivePageIndex := 0
         else
            if cbx_Bill.Checked then
            Self.pc_AttachDocs.ActivePageIndex := 1
         else
            if cbx_CreditCard.Checked then
            Self.pc_AttachDocs.ActivePageIndex := 2;
      end;

   end;
end;

procedure TGC8100S2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8100S2.FormDestroy(Sender: TObject);
begin
   GC8100S2 := nil;
end;

procedure TGC8100S2.bbtn_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC8100S2.bbtn_AppendClick(Sender: TObject);
begin
   if not (cbx_Tax.Checked or cbx_Bill.Checked or cbx_CreditCard.Checked) then
   begin
      MessageDlgTimer('증빙영수증 종류를 먼저 선택하여 주십시오.');
      Exit;
   end;

   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            qry_Tax.Append;
            dbg_Tax.SelectedIndex := 0;
            dbg_Tax.SetFocus;
         end;
      1:
         begin
            qry_Bill.Append;
            dbg_Bill.SelectedIndex := 0;
            dbg_Bill.SetFocus;
         end;
      2:
         begin
            qry_CreditCard.Append;
            dbg_CreditCard.SelectedIndex := 0;
            dbg_CreditCard.SetFocus;
         end;
   end;
end;

procedure TGC8100S2.qry_TaxNewRecord(DataSet: TDataSet);
var
   iSLP_CD: integer;
begin
   {
   SELECT CODEGUBN, CCD	, CODNAME, ETC
     FROM CCCODEST
   WHERE CODEGUBN = '105'
   ORDER BY CCD
   }

{ // 2020.04.13 backup Start..........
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
}    //2020.04.13 backup ............End


// 2020.04.13 세미샘...증빙영수증관리에 매입/매출 구분 중 매입만 사용하므로 매출은 보이지 않게 해달라...
   if TryStrToint(Copy(Self.FREG_NO, 10, 1), iSLP_CD) then
   begin
      // 1 : 매출  2 : 매입
      case iSLP_CD of
         1, 2, 3, 6: DataSet.FieldByName('IN_YN').AsString := '2'; // 수입결의서
      else
         DataSet.FieldByName('IN_YN').AsString := '2'; // 그외는 매입을 기본값으로..
      end
   end;

   DataSet.FieldByName('HOSPI').AsString := Self.FHOSPI;
   DataSet.FieldByName('FLAG').AsString := 'I';
   DataSet.FieldByName('KIND').AsString := intTostr(Self.pc_AttachDocs.ActivePageIndex);
   DataSet.FieldByName('REG_NO').AsString := FREG_NO;
   DataSet.FieldByName('REQ_NO').AsString := FREQ_NO;
   DataSet.FieldByName('SEQ').AsInteger := DataSet.RecordCount + 1;
end;

procedure TGC8100S2.qry_TaxAfterEdit(DataSet: TDataSet);
begin
   if DataSet.FieldByName('FLAG').AsString = ' ' then
   begin
      DataSet.Edit;
      DataSet.FieldByName('FLAG').AsString := 'U';
      DataSet.Post;
   end;
end;

procedure TGC8100S2.bbtn_DeleteClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   try
      case Self.pc_AttachDocs.ActivePageIndex of
         0:
            begin
               DataSet := qry_Tax;
            end;
         1:
            begin
               DataSet := qry_Bill;
            end;
         2:
            begin
               DataSet := qry_CreditCard;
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

procedure TGC8100S2.bbtn_SaveClick(Sender: TObject);
var
   DataSet: TDataSet;
   ADOQry: TADOQuery;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_Tax;
         end;
      1:
         begin
            DataSet := qry_Bill;
         end;
      2:
         begin
            DataSet := qry_CreditCard;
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

      Begin_Work(ADOQry);
      with DataSet do
      begin
         First;
         while not Eof do
         begin
            ADOQry.SQL.Clear;
//////////////// 2008.07.08 (+)
            if Length(Trim(FieldByName('MAIN_NO').AsString)) < iPIDSIZE then
            begin
///////////////////////////
//////////////// 2007.05.10 (+)
                if (not CheckValue(FieldByName('MAIN_NO').AsString)) then
                begin
                   Next;    // 2007.05.10 (+)
                   Continue;
                end;
//////////////////////////////////
//////////////// 2008.07.08 (+)
            end

            else begin   // 주민번호 일경우
               if (not CheckPersonalID(Trim(FieldByName('MAIN_NO').AsString))) then
               begin
                  Next;
                  Continue;
               end
            end;
//2015.05.28 세금계산서 발행일 안넣는 경우 발생. 처리 -s
//showmessage(Trim(FieldByName('PUB_DTE').AsString));
IF Trim(FieldByName('PUB_DTE').AsString) = '' then
begin
     showmessage('발행일자를 입력한 후 저장하세요!');
     exit;
end;
IF Trim(FieldByName('REMARK').AsString) = '' then
begin
     showmessage('적요를 입력한 후 저장하세요!');
     exit;
end;
//2015.05.28 세금계산서 발행일 안넣는 경우 발생. 처리 -e
/////////////////////////////
            if FieldByName('FLAG').AsString = 'I' then
            begin
               ADOQry.SQL.Text := ' INSERT INTO GCATCHDC '
                  + ' (HOSPI,REG_NO,REQ_NO,KIND,SEQ,IN_YN,SLIP_NO,MAIN_NO,MAIN_NM,CREDIT_NO,PUB_DTE,REMARK,AMOUNT,TAX,ACCT_CD, ACCT_NM) '
                  + ' SELECT '
                  + QuotedStr(FieldByName('HOSPI').AsString) + ' , '
                  + QuotedStr(FieldByName('REG_NO').AsString) + ' , '
                  + QuotedStr(FieldByName('REQ_NO').AsString) + ' , '
                  + QuotedStr(FieldByName('KIND').AsString) + ' , '
                  + ' ISNULL(MAX(SEQ),0) + 1, '
                  + QuotedStr(FieldByName('IN_YN').AsString) + ' , '
                  + QuotedStr(FieldByName('SLIP_NO').AsString) + ' , '
                  + QuotedStr(FieldByName('MAIN_NO').AsString) + ' , '
                  + QuotedStr(FieldByName('MAIN_NM').AsString) + ' , '
                  + QuotedStr(FieldByName('CREDIT_NO').AsString) + ' , '
                  + QuotedStr(FieldByName('PUB_DTE').AsString) + ' , '
                  + QuotedStr(FieldByName('REMARK').AsString) + ' , '
                  + floatTostr(FieldByName('AMOUNT').AsFloat) + ' , '
                  + floatTostr(FieldByName('TAX').AsFloat) + ' , '
                  + QuotedStr(FieldByName('ACCT_CD').AsString) + ' , '
                  + QuotedStr(FieldByName('ACCT_NM').AsString)
                  + ' FROM GCATCHDC '
                  + ' WHERE '
                  + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                  + ' KIND = ' + QuotedStr(FieldByName('KIND').AsString);
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               ADOQry.SQL.Text := ' UPDATE GCATCHDC SET '
                  + ' REQ_NO = ' + QuotedStr(FieldByName('REQ_NO').AsString) + ' , '
                  + ' IN_YN = ' + QuotedStr(FieldByName('IN_YN').AsString) + ' , '
                  + ' SLIP_NO = ' + QuotedStr(FieldByName('SLIP_NO').AsString) + ' , '
                  + ' MAIN_NO = ' + QuotedStr(FieldByName('MAIN_NO').AsString) + ' , '
                  + ' MAIN_NM = ' + QuotedStr(FieldByName('MAIN_NM').AsString) + ' , '
                  + ' CREDIT_NO = ' + QuotedStr(FieldByName('CREDIT_NO').AsString) + ' , '
                  + ' PUB_DTE = ' + QuotedStr(FieldByName('PUB_DTE').AsString) + ' , '
                  + ' REMARK = ' + QuotedStr(FieldByName('REMARK').AsString) + ' , '
                  + ' AMOUNT = ' + floatTostr(FieldByName('AMOUNT').AsFloat) + ' , '
                  + ' TAX = ' + floatTostr(FieldByName('TAX').AsFloat) + ' , '
                  + ' ACCT_CD = ' + QuotedStr(FieldByName('ACCT_CD').AsString) + ' , '
                  + ' ACCT_NM = ' + QuotedStr(FieldByName('ACCT_NM').AsString)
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

      Commit_Work(ADOQry);
      ADOQry.Close;
      ADOQry.Free;
   except
      Rollback_Work(ADOQry);
      ADOQry.Close;
      ADOQry.Free;
   end;
end;

procedure TGC8100S2.DataRefresh;
begin
   Self.qry_Tax.Close;
   Self.qry_Bill.Close;
   Self.qry_CreditCard.Close;

   Self.qry_Tax.Parameters.ParamByName('HOSPI').Value := Self.FHOSPI;
   Self.qry_Bill.Parameters.ParamByName('HOSPI').Value := Self.FHOSPI;
   Self.qry_CreditCard.Parameters.ParamByName('HOSPI').Value := Self.FHOSPI;

   Self.qry_Tax.Parameters.ParamByName('REG_NO').Value := Self.FREG_NO;
   Self.qry_Bill.Parameters.ParamByName('REG_NO').Value := Self.FREG_NO;
   Self.qry_CreditCard.Parameters.ParamByName('REG_NO').Value := Self.FREG_NO;

   LogWrite(TraceValue, 'TGC8100S2', 'qry_Tax' + CRLF + SQLDebug(qry_Tax));
   LogWrite(TraceValue, 'TGC8100S2', 'qry_Bill' + CRLF + SQLDebug(qry_Bill));
   LogWrite(TraceValue, 'TGC8100S2', 'qry_CreditCard' + CRLF + SQLDebug(qry_CreditCard));
   Self.qry_Tax.Open;
   Self.qry_Bill.Open;
   Self.qry_CreditCard.Open;

   Self.ts_Tax.TabVisible := (Self.qry_Tax.RecordCount > 0);
   Self.ts_Bill.TabVisible := (Self.qry_Bill.RecordCount > 0);
   Self.ts_CreditCard.TabVisible := (Self.qry_CreditCard.RecordCount > 0);

   Self.cbx_Tax.Checked := (Self.qry_Tax.RecordCount > 0);
   Self.cbx_Bill.Checked := (Self.qry_Bill.RecordCount > 0);
   Self.cbx_CreditCard.Checked := (Self.qry_CreditCard.RecordCount > 0);
end;

procedure TGC8100S2.FormShow(Sender: TObject);
begin
   DataRefresh;

   {
      103	1	부서결재
      103	2	예산반려
      103	3	예산합의
      103	4	합의취소
      103	5	감사합의
      103	6	회계반려
      103	7	처리
      103	8	지출완료
   }

   // 회계처리단계와 프로그램 모듈명을 검사하여 추가, 수정, 삭제 가능여부를 설정한다.
   isEditing := not ((pos('GC2', Application.ExeName) > 0) and (strToint(Self.FSLP_ACT_CD) in [3, 5..8]));

   // 재무프로그램이면 회계처리가 끝났는지에 따라서...
   if pos('GC1', Application.ExeName) > 0 then
      isEditing := not (strToint(Self.FSLP_ACT_CD) in [7..8]);

   pl_ActionButtons.Visible := isEditing;
   pl_DocKinds.Enabled := isEditing;

   dbg_Tax.ReadOnly := not isEditing;
   dbg_Bill.ReadOnly := not isEditing;
   dbg_CreditCard.ReadOnly := not isEditing;

end;

procedure TGC8100S2.DBGridEditButtonClick(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;

   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_Tax;
         end;
      1:
         begin
            DataSet := qry_Bill;
         end;
      2:
         begin
            DataSet := qry_CreditCard;
         end;
   else
      Exit;
   end;

   FFieldName := TDBGrid(Sender).Columns.Items[TDBGrid(Sender).SelectedIndex].FieldName;

   lsKeyWord := Trim(DataSet.FieldByName(FFieldName).AsString) + '%';

   if DataSet.State in [dsInsert, dsEdit] then
      DataSet.FieldByName(FFieldName).AsString := ' ';

   Rect := TStringGrid(Sender).CellRect(TDBGrid(Sender).SelectedIndex + 1, TDBGrid(Sender).DataSource.DataSet.RecNo);
   if pos('DTE', FFieldName) > 0 then
   begin
      mc_Date.Date := Now;

      mc_Date.Parent := TDBGrid(Sender).Parent;

      mc_Date.Left := TDBGrid(Sender).Left + Rect.Left + 1;
      mc_Date.Top := Rect.Top + 1;

      mc_Date.Visible := True;
   end
   else
      if pos('MAIN_N', FFieldName) > 0 then
   begin

      qryHelp.Close;

      QryHelp.FieldByName('CODE').EditMask := '###-##-#####;0;';
      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               qryHelp.SQL.Text := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME FROM GEVNDIFT a WHERE (a.BIZSNO LIKE ' + QuotedStr(lsKeyWord) + ' OR a.VENDOR_NM LIKE ' + QuotedStr(lsKeyWord) + ') AND ISNULL(a.VALID, ''Y'') <> ''N''';
            end;
         1:
            begin
               qryHelp.SQL.Text := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME FROM GEVNDIFT a WHERE (a.BIZSNO LIKE ' + QuotedStr(lsKeyWord) + ' OR a.VENDOR_NM LIKE ' + QuotedStr(lsKeyWord) + ') AND ISNULL(a.VALID, ''Y'') <> ''N''';
            end;
         2:
            begin
               QryHelp.FieldByName('CODE').EditMask := EmptyStr;

               qryHelp.SQL.Text := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';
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

      Panel2.Parent := TDBGrid(Sender).Parent;

      Panel2.Left := TDBGrid(Sender).Left + Rect.Left;
      Panel2.Top := Rect.Top;                // + 18;

      Panel2.Visible := True;
      dbg_Ac.SetFocus;

   end;

end;

procedure TGC8100S2.DBGridNextColumn(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case key of
      vk_Return:
         begin
            SendMessage(TDBGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
         end;
      vk_Escape:
         begin
            mc_Date.Visible := False;
         end;
   end;
end;

procedure TGC8100S2.mc_DateDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_Tax;
         end;
      1:
         begin
            DataSet := qry_Bill;
         end;
      2:
         begin
            DataSet := qry_CreditCard;
         end;
   else
      Exit;
   end;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName(FFieldName).AsString := FormatDateTime('yyyyMMdd', TMonthCalendar(Sender).Date);

      DataSet.Post;
   except
   end;

   TMonthCalendar(Sender).Visible := False;

   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            dbg_Tax.SetFocus;
            dbg_Tax.SelectedIndex := dbg_Tax.SelectedIndex + 1;
         end;
      1:
         begin
            dbg_Bill.SetFocus;
            dbg_Bill.SelectedIndex := dbg_Bill.SelectedIndex + 1;
         end;
      2:
         begin
            dbg_CreditCard.SetFocus;
            dbg_CreditCard.SelectedIndex := dbg_CreditCard.SelectedIndex + 1;
         end;
   else
      Exit;
   end;

end;

procedure TGC8100S2.DBGridSortOfColumn(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC8100S2.qry_TaxSUMMONEYSetText(Sender: TField;
   const Text: string);
var
   SumMoney: Double;
begin
   SumMoney := To_Number(Text);

   SumMoney := Round(SumMoney / 1.1);

   qry_Tax.FieldByName('AMOUNT').AsFloat := SumMoney;
   qry_Tax.FieldByName('Tax').AsFloat := To_Number(Text) - SumMoney;
   qry_Tax.FieldByName('SUMMONEY').AsFloat := To_Number(Text);

end;

procedure TGC8100S2.pc_AttachDocsChanging(Sender: TObject;
   var AllowChange: Boolean);
begin
   if isEditing then
      Self.bbtn_Save.Click;
end;

procedure TGC8100S2.qry_TaxAMOUNTSetText(Sender: TField;
   const Text: string);
var
   AmountMoney: Double;
begin
   AmountMoney := To_Number(Text);

   AmountMoney := Trunc(AmountMoney * 0.1);

   if ((qry_Tax.FieldByName('SUMMONEY').AsFloat = 0) or
      (qry_Tax.FieldByName('SUMMONEY').AsFloat <> (AmountMoney + qry_Tax.FieldByName('Tax').AsFloat))) then
   begin

      qry_Tax.FieldByName('AMOUNT').AsFloat := To_Number(Text);
      qry_Tax.FieldByName('Tax').AsFloat := AmountMoney;
      qry_Tax.FieldByName('SUMMONEY').AsFloat := To_Number(Text) + AmountMoney;
   end;
end;

procedure TGC8100S2.qry_TaxTAXSetText(Sender: TField; const Text: string);
var
   TaxMoney: Double;
begin
   TaxMoney := To_Number(Text);

   if ((qry_Tax.FieldByName('SUMMONEY').AsFloat = 0) or
      (qry_Tax.FieldByName('SUMMONEY').AsFloat <> (qry_Tax.FieldByName('AMOUNT').AsFloat + TaxMoney))) then
   begin
      qry_Tax.FieldByName('Tax').AsFloat := TaxMoney;
      qry_Tax.FieldByName('SUMMONEY').AsFloat := qry_Tax.FieldByName('AMOUNT').AsFloat + TaxMoney;
   end;

end;

procedure TGC8100S2.dbg_HelpDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_Tax;
         end;
      1:
         begin
            DataSet := qry_Bill;
         end;
      2:
         begin
            DataSet := qry_CreditCard;
         end;
   else
      Exit;
   end;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('MAIN_NO').AsString := qryHelp.FieldByName('CODE').AsString;
      DataSet.FieldByName('MAIN_NM').AsString := qryHelp.FieldByName('NAME').AsString;

      DataSet.Post;
   except
   end;

   TDBGrid(Sender).Parent.Visible := False;

   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            dbg_Tax.SetFocus;
//            dbg_Tax.SelectedIndex := dbg_Tax.SelectedIndex + 1;
         end;
      1:
         begin
            dbg_Bill.SetFocus;
//            dbg_Bill.SelectedIndex := dbg_Bill.SelectedIndex + 1;
         end;
      2:
         begin
            dbg_CreditCard.SetFocus;
//            dbg_CreditCard.SelectedIndex := dbg_CreditCard.SelectedIndex + 1;
         end;
   else
      Exit;
   end;

end;

procedure TGC8100S2.dbg_HelpKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case key of
      vk_Return: dbg_HelpDblClick(Self.dbg_Help);
      vk_Escape: pl_CodeHelp.Visible := False;
   end;
end;

procedure TGC8100S2.dbg_HelpExit(Sender: TObject);
begin
   TDBGrid(Sender).Parent.Visible := False;
end;

function  TGC8100S2.CheckValue(ValueNo: String): Boolean;
var
  StrQry: String;
  StrQry_Ac: String;
begin
   Result := True;
   if not (pc_AttachDocs.ActivePageIndex in [0..2]) then exit;

   if (pc_AttachDocs.ActivePageIndex in [0..1]) then
   begin
      StrQry := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME FROM GEVNDIFT a WHERE (a.BIZSNO LIKE ' + QuotedStr(ValueNo) + ') AND ISNULL(a.VALID, ''Y'') <> ''N''';
//      StrQry_Ac := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(ValueNo) + ') ORDER BY ACCT_BLN, ACCT_CD ';
   end
   else
   begin
      StrQry := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(ValueNo) +  ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';
//      StrQry_Ac := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(ValueNo) + ') ORDER BY ACCT_BLN, ACCT_CD ';
   end;
   qryHelp.Close;
//   CDSetAC.Close;
   qryHelp.SQL.Clear;
//   CDSetAC.SQL.Clear;
   qryHelp.SQL.Text := StrQry;
//   CDSetAC.SQL.Text := StrQry_Ac;
   qryHelp.Open;
//   CDSetAC.Open;
   if qryHelp.RecordCount <= 0 then
      Result := False;
//   if CDSetAC.RecordCount <= 0 then
//      Result := False;
end;

procedure TGC8100S2.dbg_ColExitAutoHelper(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;

   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_Tax;
         end;
      1:
         begin
            DataSet := qry_Bill;
         end;
      2:
         begin
            DataSet := qry_CreditCard;
         end;
   else
      Exit;
   end;

   mc_Date.Visible := False;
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
               qryHelp.SQL.Text := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME FROM GEVNDIFT a WHERE (a.BIZSNO LIKE ' + QuotedStr(lsKeyWord) + ' OR a.VENDOR_NM LIKE ' + QuotedStr(lsKeyWord) + ') AND ISNULL(a.VALID, ''Y'') <> ''N''';
//               Self.dbg_Tax.SelectedIndex := 2;
            end;
         1:
            begin
               qryHelp.SQL.Text := 'SELECT a.BIZSNO CODE, a.VENDOR_NM NAME FROM GEVNDIFT a WHERE (a.BIZSNO LIKE ' + QuotedStr(lsKeyWord) + ' OR a.VENDOR_NM LIKE ' + QuotedStr(lsKeyWord) + ') AND ISNULL(a.VALID, ''Y'') <> ''N''';
//               Self.dbg_Bill.SelectedIndex := 2;
            end;
         2:
            begin
               QryHelp.FieldByName('CODE').EditMask := EmptyStr;
               qryHelp.SQL.Text := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';
//               Self.dbg_CreditCard.SelectedIndex := 1;
            end;
      else
         Exit;
      end;

      qryHelp.Open;

      if qryHelp.RecordCount = 1 then
      begin
         dbg_HelpDblClick(Self.dbg_Help);
      end
///////// 2007.05.10 (+)
      else if qryHelp.RecordCount <= 0 then
      begin
         if (pc_AttachDocs.ActivePageIndex in [0..1]) then
         begin
//////// 2008.07.08 (+)
            if (Length(Trim(DataSet.FieldByName('MAIN_NO').AsString)) < iPIDSIZE) then
            begin
////////////////////
               MessageDlg('등록된 거래처 번호가 아닙니다' + #10#13 + '거래처 정보를 등록하신(관리계 : T.2655) 후 사용하시기 바랍니다.',
                          mtInformation, [mbOk], 0);
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NO') = 0 then
                     TDBGrid(Sender).Fields[1].Text := '';
                  if AnsiCompareText(TDBGrid(Sender).Columns.Items[2].FieldName, 'MAIN_NM') = 0 then
                     TDBGrid(Sender).Fields[2].Text := '';
                  TDBGrid(Sender).SelectedIndex := 3;
                  if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
                  Abort;
            end
//////// 2008.07.08 (+)
            else

               if not CheckPersonalID(Trim(DataSet.FieldByName('MAIN_NO').AsString)) then
               begin
                  MessageDlg('유효한 주민번호가 아닙니다. 다시 확인하시기 바랍니다.', mtInformation, [mbOk], 0);
                  TDBGrid(Sender).SelectedIndex := 3;
                  Abort;
               end
               else
               
                  TDBGrid(Sender).SelectedIndex := 4;
////////

         end
         else if (pc_AttachDocs.ActivePageIndex = 2) then
         begin
            MessageDlg('등록된 사원 번호가 아닙니다' + #10#13 + '사원 정보를 확인하신(인사계 : T.1627) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[0].FieldName, 'MAIN_NO') = 0 then
                  TDBGrid(Sender).Fields[0].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NM') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
//            DataSet.Cancel;
//            DataSet.Append;
         end;
      end
/////////////////////////////////////////
      else
      begin

         pl_CodeHelp.Parent := TDBGrid(Sender).Parent;

         pl_CodeHelp.Left := TDBGrid(Sender).Left + Rect.Left;
         pl_CodeHelp.Top := Rect.Top;             // + 18;

         pl_CodeHelp.Visible := True;
         dbg_Help.SetFocus;
      end;
   end
   else if pos('ACCT_', FFieldName) > 0 then
   begin

      CDSetAC.Close;

//      QryHelp.FieldByName('CODE').EditMask := '###-##-#####;0;';
      case pc_AttachDocs.ActivePageIndex of
         0:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
//               Self.dbg_Tax.SelectedIndex := 2;
            end;
         1:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
//               Self.dbg_Bill.SelectedIndex := 2;
            end;
         2:
            begin
               CDSetAC.SQL.Text := 'SELECT ACCT_CD CODE, ACCT_NM NAME FROM GCCACCTT WHERE IN_ACCT_YN = ''Y'' AND (ACCT_CD LIKE ' + QuotedStr(lsKeyWord) + ' OR ACCT_NM LIKE ' + QuotedStr(lsKeyWord) + ') ORDER BY ACCT_BLN, ACCT_CD ';
//               Self.dbg_CreditCard.SelectedIndex := 1;
            end;
      else
         Exit;
      end;

      CDSetAC.Open;

      if CDSetAC.RecordCount = 1 then
      begin
         dbg_AcDblClick(Self.dbg_Ac);
      end
///////// 2007.05.10 (+)
      else if CDSetAC.RecordCount <= 0 then
      begin
         if (pc_AttachDocs.ActivePageIndex in [0..2]) then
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
{
         else if (pc_AttachDocs.ActivePageIndex = 2) then
         begin
            MessageDlg('등록된 사원 번호가 아닙니다' + #10#13 + '사원 정보를 확인하신(인사계 : T.1627) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[0].FieldName, 'MAIN_NO') = 0 then
                  TDBGrid(Sender).Fields[0].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NM') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
//            DataSet.Cancel;
//            DataSet.Append;
         end;
}
      end
/////////////////////////////////////////
      else
      begin

         Panel2.Parent := TDBGrid(Sender).Parent;

         Panel2.Left := TDBGrid(Sender).Left + Rect.Left;
         Panel2.Top := Rect.Top;             // + 18;

         Panel2.Visible := True;
         dbg_Ac.SetFocus;
      end;
   end;


end;

procedure TGC8100S2.dbg_AcDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   case Self.pc_AttachDocs.ActivePageIndex of
      0:
         begin
            DataSet := qry_Tax;
         end;
      1:
         begin
            DataSet := qry_Bill;
         end;
      2:
         begin
            DataSet := qry_CreditCard;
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
            dbg_Tax.SetFocus;
//            dbg_Tax.SelectedIndex := dbg_Tax.SelectedIndex + 1;
         end;
      1:
         begin
            dbg_Bill.SetFocus;
//            dbg_Bill.SelectedIndex := dbg_Bill.SelectedIndex + 1;
         end;
      2:
         begin
            dbg_CreditCard.SetFocus;
//            dbg_CreditCard.SelectedIndex := dbg_CreditCard.SelectedIndex + 1;
         end;
   else
      Exit;
   end;

end;

procedure TGC8100S2.dbg_AcKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case key of
      vk_Return: dbg_AcDblClick(Self.dbg_Help);
      vk_Escape: Panel2.Visible := False;
   end;
end;

end.

