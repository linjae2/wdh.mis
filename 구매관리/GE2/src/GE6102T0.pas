{==============================================================================
   화일이름 : GE6102T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 생산관리 생산BOM관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 물품기본정보(원내제제'Y') ===> 생산BOM
                                     ==> 생산BOM_SUB --- 물품기본정보
 ==============================================================================}
unit GE6102T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      StdCtrls, Buttons, DBCtrls, Mask, Grids,
  DBGrids, ExtCtrls, Dialogs, ADODB, variants;

type
  TGE6102S0 = class(TForm)
    Panel1: TPanel;
    bbtClose: TBitBtn;
    bbtDelete: TBitBtn;
    bbtSearch: TBitBtn;
    Panel7: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label13: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label9: TLabel;
    dbgdData: TDBGrid;
    Label5: TLabel;
    bbtSave: TBitBtn;
    Panel2: TPanel;
    DBGrid2: TDBGrid;
    Splitter1: TSplitter;
    dsr3: TDataSource;
    Label10: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    dsr2: TDataSource;
    DBEdit7: TDBEdit;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    DBNavigator1: TDBNavigator;
    DBEdit8: TDBEdit;
    spdInsert: TSpeedButton;
    btnCancel: TBitBtn;
    Label12: TLabel;
    DBEdit9: TDBEdit;
    Label14: TLabel;
    CDSet2: TADOQuery;
    CDSetTmp: TADOQuery;
    CDSet3: TADOQuery;
    CDSetItem: TADOQuery;
    CDSet3A_RAW_ASSET_CLS: TStringField;
    CDSet3A_RAW_MTR_SUBCD: TStringField;
    CDSet3A_RAW_MTR_CD: TStringField;
    CDSet3A_BASIC_USE: TBCDField;
    CDSet3B_MTR_NM_KOR: TStringField;
    CDSet3B_MTR_NM_ENG2: TStringField;
    CDSet3B_SZ: TStringField;
    CDSet3B_UNT: TStringField;
    CDSet3C_CONV_UNT: TStringField;
    CDSet3C_UNT: TStringField;
    CDSet3StateFlag: TStringField;
    edtDept: TEdit;
    edCode: TEdit;
    edSub: TEdit;
    sbtSear: TSpeedButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtCloseClick(Sender: TObject);
    procedure bbtSearchClick(Sender: TObject);
    procedure sbtSearClick(Sender: TObject);
    procedure dsr3StateChange(Sender: TObject);
    procedure dbgdDataColExit(Sender: TObject);
    procedure bbtSaveClick(Sender: TObject);
    procedure CDSet2AfterOpen(DataSet: TDataSet);
    procedure dbgdDataKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spdInsertClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CDSet2BeforeEdit(DataSet: TDataSet);
    procedure btnCancelClick(Sender: TObject);
    procedure dsr2DataChange(Sender: TObject; Field: TField);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure CDSet2AfterClose(DataSet: TDataSet);
    procedure CDSet3BeforePost(DataSet: TDataSet);
    procedure dsr3DataChange(Sender: TObject; Field: TField);
    procedure CDSet3AfterClose(DataSet: TDataSet);
    procedure FormActivate(Sender: TObject);
    procedure CDSet3AfterEdit(DataSet: TDataSet);
    procedure CDSet3NewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    pMsgTitle : PChar;
  public
    { Public declarations }
  end;

var
  GE6102S0: TGE6102S0;

implementation

uses  DBT1, DBT0, GE8204T0, ge2_t_12_c, GeFunc,GEWait;

{$R *.DFM}

procedure TGE6102S0.FormCreate(Sender: TObject);
begin
   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '생산BOM관리');
   edtDept.Text := s_DeptCD;
end;

procedure TGE6102S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet2.Close;
   Action   := caFree;
   GE6102S0 := nil;
end;

procedure TGE6102S0.bbtCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6102S0.bbtSearchClick(Sender: TObject);
begin
   GE8204S0 := ShowClientWindow(TGE8204S0, GE8204S0);
   GE8204S0.hCallForm := Self.Handle;
end;

procedure TGE6102S0.sbtSearClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   with CDSet2 do begin
      Close;
      SQL.Clear;
      SQL.Add(' Select  A_ASSET_CLS  = A.ASSET_CLS,     ');
      SQL.Add('     	  A_PROD_CD    = A.PROD_CD ,      ');
      SQL.Add('   		  A_PROD_MTR_SUBCD = A.PROD_MTR_SUBCD,');
      SQL.Add('  		    A_PROD_SZE   = A.PROD_SZE,          ');
      SQL.Add('		      A_PROD_MAKE_WAY = A.PROD_MAKE_WAY,  ');
      SQL.Add('		      A_PROD_AVAR  = A.PROD_AVAR ,  ');
      SQL.Add('    		  A_REM        = A.REM,         ');
      SQL.Add('		      B_MTR_NM_KOR = B.MTR_NM_KOR , ');
      SQL.Add('		      B_MTR_NM_ENG2= B.MTR_NM_ENG2, ');
      SQL.Add('		      B_SZ         = B.SZ ,         ');
      SQL.Add('         B_UNT        = B.UNT,         ');
      SQL.Add('		      B_CASE_UNT   = B.CASE_UNT,    ');
      SQL.Add('	        B_FRM_CLS    = B.FRM_CLS ,    ');
      SQL.Add('       	C_CONV_QTY   = IsNull(C.CONV_QTY,0) ');
      SQL.Add(' from GEPDTBMT A, GEMTCDIT B, GEUSDSTT C     ');
      SQL.Add(' where A.ASSET_CLS  = :I_ASSET_CLS ');
      SQL.Add('   and	A.PROD_CD   like :I_PROD_CD ');
      SQL.Add('   and	A.PROD_MTR_SUBCD like :I_PROD_MTR_SUBCD ');
      SQL.Add('   and	B.SELF_PROD_CD = :I_SELF_PROD_CD ');
      SQL.Add('   and B.BUY_REQ_YN   = ''Y''           ');
      SQL.Add('   and	B.ASSET_CLS    = A.ASSET_CLS     ');
      SQL.Add('   and	B.MTR_CD       = A.PROD_CD       ');
      SQL.Add('   and	B.MTR_SUBCD    = A.PROD_MTR_SUBCD');
      SQL.Add('   and C.USE_DEPT_CD  = ''' + edtDept.Text + ''' ');
//2005-01-15      SQL.Add('   and C.MANA_DEPT_CD = B.MGT_DEPT      ');
      SQL.Add('   and C.ASSET_CLS    = B.ASSET_CLS     ');
      SQL.Add('   and C.MTR_CD       = B.MTR_CD        ');
      SQL.Add('   and C.MTR_SUBCD    = B.MTR_SUBCD     ');
      parameters.ParamByName('I_ASSET_CLS').Value      := '1';
      parameters.ParamByName('I_PROD_CD').Value        := edCode.Text+ '%';
      parameters.ParamByName('I_PROD_MTR_SUBCD').Value := edSub.Text+ '%';
      parameters.ParamByName('I_SELF_PROD_CD').Value   := 'Y';
   end;
   CDSet2.Open;

   if CDSet2.RecordCount < 1 then
      Showmessage('자료가 없습니다, 확인 후 다시 하세요!!');

   HideWait;
end;

procedure TGE6102S0.dsr3StateChange(Sender: TObject);
begin
   bbtSave.Enabled := True;
end;

procedure TGE6102S0.dbgdDataColExit(Sender: TObject);
var
   sAsset, sCd, sSub : string;

   function GetItemInfo : Boolean;
   begin
      Result := False;
      with CDSetItem do begin
         SQL.Clear;
         SQL.Text := ' Select A.MTR_NM_KOR	MTR_NM_KOR, '+
                     '     		A.MTR_NM_ENG2	MTR_NM_ENG2,'+
                     '		    A.SZ		SZ,               '+
                     '    		A.UNT		UNT,              '+
                     '		    A.UNT		CASE_UNT,         '+
                     '	      A.SELF_PROD_CD	SELF_PROD_CD,'+
                     '	      A.FRM_CLS	FRM_CLS            '+
                     ' from GEUSDSTT B, GEMTCDIT A    '+
                     ' where A.ASSET_CLS   = :I_ASSET_CLS  '+
                     '   and A.MTR_CD      = :I_MTR_CD     '+
                     '   and A.MTR_SUBCD   = :I_MTR_SUBCD  '+
                     '   and A.BUY_REQ_YN  = ''Y''         '+
                     '   and B.USE_DEPT_CD = :I_USE_DEPT_CD'+
//2005-01-15                     '   and B.MANA_DEPT_CD= A.MGT_DEPT    '+
                     '   and B.ASSET_CLS   = A.ASSET_CLS   '+
                     '   and B.MTR_CD      = A.MTR_CD      '+
                     '   and B.MTR_SUBCD   = A.MTR_SUBCD   ';
         parameters.ParamByName('I_ASSET_CLS').Value   := sAsset;
         parameters.ParamByName('I_MTR_CD').Value      := sCd;
         parameters.ParamByName('I_MTR_SUBCD').Value   := sSub;
         parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;
      end;

      with CDSetItem do begin
         Filter   := 'SELF_PROD_CD <> ''Y''';
         Filtered := True;
         Open;
         Result := (RecordCount <= 0);
         CDSet3.FieldByName('A_RAW_ASSET_CLS').AsString := sAsset;
         CDSet3.FieldByName('B_MTR_NM_KOR').AsString    := FieldByName('MTR_NM_KOR').AsString;
         CDSet3.FieldByName('B_SZ').AsString            := FieldByName('SZ').AsString;
         CDSet3.FieldByName('B_UNT').AsString           := FieldByName('UNT').AsString;
         CDSet3.FieldByName('A_BASIC_USE').AsFloat      := 0;
         Close;
         Filtered := False;
      end;
   end;

begin
   if (CDSet3.State = dsBrowse) then Exit;

   CDSetTmp.Clone(CDSet3);
   case dbgdData.SelectedIndex of
      0..1 : begin
         sAsset := '1';
         if (CDSet3.FieldByName('A_RAW_MTR_SUBCD').AsString = '') then
            CDSet3.FieldByName('A_RAW_MTR_SUBCD').AsString := '01';
         sCd  := CDSet3.FieldByName('A_RAW_MTR_CD').AsString;
         sSub := CDSet3.FieldByName('A_RAW_MTR_SUBCD').AsString;

         if CDSetTmp.Locate('A_RAW_ASSET_CLS;A_RAW_MTR_CD;A_RAW_MTR_SUBCD',
                            VarArrayOf([sAsset, sCd, sSub]), []) then begin
            MessageBox(Self.Handle, '같은 자료가 있습니다.', pMsgTitle, mb_IconWarning);
            Abort;
         end;

         if GetItemInfo then begin
            MessageBox(Self.Handle, '물품기본정보가 없습니다.', pMsgTitle, mb_IconWarning);
            Abort;
         end;

         dbgdData.SelectedIndex := 5;
      end;
   end; { case end }
end;

procedure TGE6102S0.bbtSaveClick(Sender: TObject);
var
   SAVE_MAIN : string;
   RAW_ASSET_CLS, RAW_MTR_CD, RAW_MTR_SUBCD, BASIC_USE, STATE_FLAG : Variant;
   nTot,rv : Integer;

   procedure VariantCreate;
   begin
      nTot  := CDSet3.RecordCount - 1;
      RAW_ASSET_CLS  := VarArrayCreate([0, nTot], varOleStr);
      RAW_MTR_CD     := VarArrayCreate([0, nTot], varOleStr);
      RAW_MTR_SUBCD  := VarArrayCreate([0, nTot], varOleStr);
      BASIC_USE      := VarArrayCreate([0, nTot], varOleStr);
      STATE_FLAG     := VarArrayCreate([0, nTot], varOleStr);
   end;

begin
   case CDSet2.State of
      dsEdit   : SAVE_MAIN  := 'E';
      dsInsert : SAVE_MAIN  := 'I';
      else       SAVE_MAIN  := 'N';
   end;

   if (CDSet3.State in [dsEdit, dsInsert]) then CDSet3.Cancel;

   if (TBitBtn(Sender).Name = 'bbtDelete') then begin
      if (MessageBox(Self.Handle, '생산BOM 자료를 삭제할까요?'#13+
                     ' (원료List까지 모두 삭제)', pMsgTitle,
                     mb_IconQuestion + mb_YesNo) = idNo) then Exit;
      SAVE_MAIN := 'D';
   end;

   ShowWait(2);
   Application.ProcessMessages;

   VariantCreate;
   nTot  := 0;
   with CDSet3 do begin
      First;
      while not(EOF) do begin
         if (FieldByName('StateFlag').AsString = '') then begin
            Next;
            Continue;
         end;
         RAW_ASSET_CLS[nTot]  := FieldByName('A_RAW_ASSET_CLS').AsString;
         RAW_MTR_CD[nTot]     := FieldByName('A_RAW_MTR_CD').AsString;
         RAW_MTR_SUBCD[nTot]  := FieldByName('A_RAW_MTR_SUBCD').AsString;
         BASIC_USE[nTot]      := FieldByName('A_BASIC_USE').AsString;
         if (FieldByName('StateFlag').AsString = '삭제') then
            STATE_FLAG[nTot]  := 'D'
         else if (FieldByName('StateFlag').AsString = '추가') then
            STATE_FLAG[nTot]  := 'I'
         else
            STATE_FLAG[nTot]  := 'E';
         Next;
         Inc(nTot);
      end; { while end }
   end; { with CDSet3 end }
   rv := ge2_t_12_001(CDSet2.FieldByName('A_ASSET_CLS').AsString,
                      CDSet2.FieldByName('A_PROD_CD').AsString,
                      CDSet2.FieldByName('A_PROD_MTR_SUBCD').AsString,
                      CDSet2.FieldByName('B_SZ').AsString,
                      CDSet2.FieldByName('A_PROD_MAKE_WAY').AsString,
                      CDSet2.FieldByName('A_PROD_AVAR').AsString,
                      CDSet2.FieldByName('A_REM').AsString,
                      SAVE_MAIN, CDSet2.FieldByName('B_FRM_CLS').AsString,
                      0, nTot,
                      RAW_ASSET_CLS, RAW_MTR_CD, RAW_MTR_SUBCD,
                      BASIC_USE, STATE_FLAG);
   HideWait;
   if (rv <= 0) then begin
      MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK],0);
      Exit;
   end;

   if (SAVE_MAIN = 'D') then CDSet2.Delete;
   DBGrid2.Enabled := True;
   bbtSave.Enabled := False;
   FlagClear(CDSet3, 'StateFlag');
   MessageBox(Self.Handle, '저장했습니다.', pMsgTitle, mb_IconInformation);
end;

procedure TGE6102S0.CDSet2AfterOpen(DataSet: TDataSet);
begin
   bbtDelete.Enabled := (CDSet2.Fields[0].AsString <> '');
   spdInsert.Enabled := CDSet2.Active;
   bbtSearch.Enabled := True;
end;

procedure TGE6102S0.dbgdDataKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      vk_Return : begin
         PostMessage(dbgdData.Handle, wm_KeyDown, vk_Tab, 0);
         Key := 0;
      end;
      vk_Down :
         if (CDSet3.State = dsInsert) then Key := 0;
   end;
end;

procedure TGE6102S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (ActiveControl is TDBGrid) or (ActiveControl is TDBMemo) then Exit;
   if (Key = vk_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE6102S0.spdInsertClick(Sender: TObject);
const
   sAsset : string = '1';
begin
   if (edCode.Text = '') or (edSub.Text = '') then begin
      MessageBox(Self.Handle, '제제코드가 없습니다.', pMsgTitle, mb_IconInformation);
      Exit;
   end;

   if CDSet2.Locate('A_ASSET_CLS;A_PROD_CD;A_PROD_MTR_SUBCD',
                    VarArrayOf([sAsset, edCode.Text, edSub.Text]), []) then begin
      MessageBox(Self.Handle, '제제코드가 존재합니다.', pMsgTitle, mb_IconInformation);
      Exit;
   end;

   with CDSetItem do begin
      SQL.Clear;
      SQL.Text := ' Select A.MTR_NM_KOR	MTR_NM_KOR, '+
                  '     	A.MTR_NM_ENG2	MTR_NM_ENG2,'+
                  '		    A.SZ		SZ,               '+
                  '    		A.UNT		UNT,              '+
                  '		    A.UNT		CASE_UNT,         '+
                  '	      A.SELF_PROD_CD	SELF_PROD_CD,'+
                  '	      A.FRM_CLS	FRM_CLS            '+
                  ' from GEUSDSTT B, GEMTCDIT A    '+
                  ' where A.ASSET_CLS   = :I_ASSET_CLS  '+
                  '   and A.MTR_CD      = :I_MTR_CD     '+
                  '   and A.MTR_SUBCD   = :I_MTR_SUBCD  '+
                  '   and A.BUY_REQ_YN  = ''Y''         '+
                  '   and B.USE_DEPT_CD = :I_USE_DEPT_CD'+
//2005-01-15                  '   and B.MANA_DEPT_CD= A.MGT_DEPT    '+
                  '   and B.ASSET_CLS   = A.ASSET_CLS   '+
                  '   and B.MTR_CD      = A.MTR_CD      '+
                  '   and B.MTR_SUBCD   = A.MTR_SUBCD   ';
      parameters.ParamByName('I_ASSET_CLS').Value   := sAsset;
      parameters.ParamByName('I_MTR_CD').Value      := edCode.Text;
      parameters.ParamByName('I_MTR_SUBCD').Value   := edSub.Text;
      parameters.ParamByName('I_USE_DEPT_CD').Value := edtDept.Text;

   end;
   with CDSetItem do begin
      Filter   := 'SELF_PROD_CD = ''Y''';
      Filtered := True;
      Open;
      if (RecordCount > 0) then begin
         CDSet2.Insert;
         CDSet2.FieldByName('A_ASSET_CLS').AsString      := sAsset;
         CDSet2.FieldByName('A_PROD_CD').AsString        := edCode.Text;
         CDSet2.FieldByName('A_PROD_MTR_SUBCD').AsString := edSub.Text;
         CDSet2.FieldByName('B_MTR_NM_KOR').AsString     := FieldByName('MTR_NM_KOR').AsString;
         CDSet2.FieldByName('B_MTR_NM_ENG2').AsString    := FieldByName('MTR_NM_ENG2').AsString;
         CDSet2.FieldByName('B_SZ').AsString             := FieldByName('SZ').AsString;
         CDSet2.FieldByName('B_UNT').AsString            := FieldByName('UNT').AsString;
         CDSet2.FieldByName('B_CASE_UNT').AsString       := FieldByName('CASE_UNT').AsString;
         CDSet2.FieldByName('B_FRM_CLS').AsString        := FieldByName('FRM_CLS').AsString;
      end else
         MessageBox(Self.Handle, '물품기본정보가 없습니다.', pMsgTitle, mb_IconInformation);

      Close;
      Filtered := False;
   end;
end;

procedure TGE6102S0.CDSet2BeforeEdit(DataSet: TDataSet);
begin
   btnCancel.Enabled := True;
   bbtSave.Enabled   := True;
   DBGrid2.Enabled   := False;
end;

procedure TGE6102S0.btnCancelClick(Sender: TObject);
begin
   CDSet2.Cancel;
   DBGrid2.Enabled   := True;
   btnCancel.Enabled := False;
   bbtSave.Enabled   := False;
end;

procedure TGE6102S0.dsr2DataChange(Sender: TObject; Field: TField);
begin
   if (CDSet2.State = dsEdit) then Exit;
   with CDSet3 do begin
      SQL.Clear;
      SQL.Text := ' Select A.RAW_ASSET_CLS A_RAW_ASSET_CLS ,'+
                  ' 	     A.RAW_MTR_SUBCD A_RAW_MTR_SUBCD, '+
                  '    	   A.RAW_MTR_CD    A_RAW_MTR_CD,    '+
                  '	       IsNull(A.BASIC_USE,0) A_BASIC_USE,'+
                  '	       B.MTR_NM_KOR    B_MTR_NM_KOR,    '+
                  '	       B.MTR_NM_ENG2   B_MTR_NM_ENG2,   '+
                  '	       B.SZ            B_SZ,            '+
                  '	       B.UNT           B_UNT,           '+
                  '   	    C.CONV_UNT      C_CONV_UNT,      '+
                  '	       C.UNT           C_UNT,           '+
                  '	       convert(varchar,'''') StateFlag  '+
                  ' from	GEUSDSTT C, GEMTCDIT B, GEPDTBST A '+
                  ' where A.PROD_CD        = :I_PROD_CD  '+
                  '   and A.PROD_ASSET_CLS = :I_PROD_ASSET_CLS'+
                  '   and A.PROD_MTR_SUBCD = :I_PROD_MTR_SUBCD'+
                  '   and B.BUY_REQ_YN     = ''Y''            '+
                  '   and B.ASSET_CLS      = A.RAW_ASSET_CLS  '+
                  '   and B.MTR_CD         = A.RAW_MTR_CD     '+
                  '   and B.MTR_SUBCD      = A.RAW_MTR_SUBCD  '+
                  '   and C.USE_DEPT_CD    = :I_USE_DEPT_CD   '+
//2005-01-15                  '   and C.MANA_DEPT_CD   = B.MGT_DEPT       '+
                  '   and C.ASSET_CLS      = A.RAW_ASSET_CLS  '+
                  '   and C.MTR_CD         = A.RAW_MTR_CD     '+
                  '   and C.MTR_SUBCD      = A.RAW_MTR_SUBCD  ';
      parameters.ParamByName('I_USE_DEPT_CD').Value    := edtDept.Text;
      parameters.ParamByName('I_PROD_CD').Value        := CDSet2.FieldByName('A_PROD_CD').AsString;
      parameters.ParamByName('I_PROD_ASSET_CLS').Value := CDSet2.FieldByName('A_ASSET_CLS').AsString;
      parameters.ParamByName('I_PROD_MTR_SUBCD').Value := CDSet2.FieldByName('A_PROD_MTR_SUBCD').AsString;
      Open;
   end;
   CDSet3.Edit;
end;

procedure TGE6102S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet3 do begin
      if (State in [dsEdit, dsInsert]) then Exit;

      case Button of
         nbDelete :
            if (TrimRight(FieldByName('StateFlag').AsString) <> '추가') then begin
               Edit;
               FieldByName('StateFlag').AsString := '삭제';
               Post;
               Abort;
            end;
         nbRefresh : begin
            if (TrimRight(FieldByName('StateFlag').AsString) = '삭제') then begin
               Edit;
               FieldByName('StateFlag').AsString := '';
               Post;
            end;
            Abort;
         end;
      end; { case end }
   end;
end;

procedure TGE6102S0.CDSet2AfterClose(DataSet: TDataSet);
begin
   bbtSearch.Enabled := False;
end;

procedure TGE6102S0.CDSet3BeforePost(DataSet: TDataSet);
begin
   with DataSet do begin
      if (FieldByName('B_MTR_NM_KOR').AsString = '') then begin
         MessageBox(Self.Handle, '물품코드를 정확히 입력하세요.', pMsgTitle, mb_IconWarning);
         Abort;
      end;
      if (FieldByName('A_BASIC_USE').AsFloat > 99999999) then begin
         MessageBox(Self.Handle, '기본사용량이 너무 많습니다.', pMsgTitle, mb_IconInformation);
         Abort;
      end;
   end;
end;

procedure TGE6102S0.dsr3DataChange(Sender: TObject; Field: TField);
var bTF : Boolean;
begin
   bTF := not((TrimRight(CDSet3.FieldByName('A_RAW_MTR_CD').AsString) = '') or
              (TrimRight(CDSet3.FieldByName('StateFlag').AsString)= '추가'));
   dbgdData.Columns[0].ReadOnly := bTF;
end;

procedure TGE6102S0.CDSet3AfterClose(DataSet: TDataSet);
begin
   bbtSave.Enabled := False;
end;

procedure TGE6102S0.FormActivate(Sender: TObject);
var
   i, nPos : Integer;
   sSubCD, sAsset, sCD : String;
begin
  if (GE8204S0 = nil) or (Self.Handle <> GE8204S0.hCallForm) then Exit;
  if Not (CDSet3.Active) then Exit;

  
  // 관린부서가 틀린 자료가 등록될 수 있음.
  for i := 0 to (GE8204S0.slMarkItem.Count - 1) do begin    // 담아온 내용을 수행
    sSubCD := GE8204S0.slMarkItem.Strings[i];               // 자산구분을 가져온다
    nPos   := Pos(':', sSubCD);
    sAsset := Copy(sSubCD, 1, (nPos - 1));
    Delete(sSubCD, 1, nPos);

    nPos   := Pos(':', sSubCD);               // 물품코드 7자리
    sCD    := Copy(sSubCD, 1, (nPos - 1));
    Delete(sSubcd, 1, nPos);

    if Not(CDSet3.State in [dsInsert]) then CDSet3.Insert;
    dbgdData.SelectedField :=  CDSet3.FieldByName('A_RAW_MTR_CD');
    CDSet3.FieldByName('A_RAW_MTR_CD').AsString := sCD;
    CDSet3.FieldByName('A_RAW_MTR_SUBCD').AsString := sSubCd;
    dbgdData.SelectedField :=  CDSet3.FieldByName('A_BASIC_USE');
    dbgdData.SetFocus ;


  end;
end;

procedure TGE6102S0.CDSet3AfterEdit(DataSet: TDataSet);
begin
   with DataSet do
   begin
      if (TrimRight(FieldByName('StateFlag').AsString) = '') then
         FieldByName('StateFlag').AsString := '수정';
   end;
end;

procedure TGE6102S0.CDSet3NewRecord(DataSet: TDataSet);
begin
   with DataSet do
   begin
      FieldByName('StateFlag').AsString := '추가';
   end;
end;

end.

