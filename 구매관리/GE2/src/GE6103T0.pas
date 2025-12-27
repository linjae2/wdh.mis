{==============================================================================
   화일이름 : GE6103T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 생산관리 생산품질관리
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 생산지시 --- 물품기본정보
                    -- 생산품질관리
 ==============================================================================}
unit GE6103T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdActns, ActnList, Menus, Db,   StdCtrls,
  DBCtrls, Grids, DBGrids, Buttons, ExtCtrls, variants,
  ADODB, dialogs;

type                                                              
  TGE6103S0 = class(TForm)
    Panel1: TPanel;
    bbtClose: TBitBtn;
    bbtSave: TBitBtn;
    bbtDelete: TBitBtn;
    dsr1: TDataSource;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    DBNavigator1: TDBNavigator;
    dbgdData: TDBGrid;
    ds2: TDataSource;
    Splitter1: TSplitter;
    Panel2: TPanel;
    Label1: TLabel;
    cboFrm: TComboBox;
    lstFrm: TListBox;
    PopupMenu1: TPopupMenu;
    ActionList1: TActionList;
    EditCopy1: TEditCopy;
    EditPaste1: TEditPaste;
    N1: TMenuItem;
    Paste1: TMenuItem;
    ListBox1: TListBox;
    CDSet2: TADOQuery;
    CDSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtCloseClick(Sender: TObject);
    procedure CDSet11AfterOpen(DataSet: TDataSet);
    procedure CDSet11AfterEdit(DataSet: TDataSet);
    procedure bbtSaveClick(Sender: TObject);
    procedure CDSet11AfterDelete(DataSet: TDataSet);
    procedure dsr1StateChange(Sender: TObject);
    procedure dsr1DataChange(Sender: TObject; Field: TField);
    procedure FormCreate(Sender: TObject);
    procedure dbgdDataKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ds2DataChange(Sender: TObject; Field: TField);
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
    procedure CDSet11AfterCancel(DataSet: TDataSet);
    procedure cboFrmChange(Sender: TObject);
    procedure EditCopy1Execute(Sender: TObject);
    procedure EditPaste1Execute(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    pMsgTitle : PChar;
    nSeq : Integer;
  public
    { Public declarations }
  end;

var
  GE6103S0: TGE6103S0;

implementation

uses
   DBT0, ge2_t_12_c, GEWait, GEFunc;

{$R *.DFM}

procedure TGE6103S0.FormCreate(Sender: TObject);
begin
   ShowWait(1, Self);
   pMsgTitle := StrAlloc(256);
   StrPCopy(pMsgTitle, '생산품질관리');

   with DM0, CDS158 do begin
      CDS158.Parameters.ParamByName('I_CODEGUBN').Value := '158'; // 제형구분
      Open;
      while not(EOF) do begin
         cboFrm.Items.Add(FieldByName('CODNAME').AsString);
         lstFrm.Items.Add(FieldByName('CCD').AsString);
         Next;
      end;
      Close;
   end;

   CDSet2.Open;
   HideWait(Self);
end;

procedure TGE6103S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDSet2.Close;
   StrDispose(pMsgTitle);
   Action := caFree;
   GE6103S0 := nil;
end;

procedure TGE6103S0.bbtCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6103S0.CDSet11AfterOpen(DataSet: TDataSet);
begin
   bbtDelete.Enabled := (CDset1.RecordCount > 0);
   if CDSet1.RecordCount = 0 then exit;
   try
      CDSet1.Last;
      nSeq := StrToInt(CDSet1.FieldByName('QUAL_CHEC_CD').AsString);
   except
      nSeq := 0;
   end;
   CDSet1.First;
end;

procedure TGE6103S0.CDSet11AfterEdit(DataSet: TDataSet);
begin
   bbtSave.Enabled := True;
end;

procedure TGE6103S0.bbtSaveClick(Sender: TObject);
var
   rv   : LongInt;
   nTot, nDel : Integer;
   AllDelete : string;
   QUAL_CHEC_CD, CHK_CTNT, STATE_FLAG : Variant;

   procedure VarCreate;
   begin
      nTot := CDSet1.RecordCount - 1;
      QUAL_CHEC_CD   := VarArrayCreate([0, nTot], varOleStr);
      CHK_CTNT       := VarArrayCreate([0, nTot], varOleStr);
      STATE_FLAG     := VarArrayCreate([0, nTot], varOleStr);
   end;

begin
   if (TBitBtn(Sender).Name = 'bbtDelete') then AllDelete := 'D'
                                           else AllDelete := 'N';
   ShowWait(2, Self);
   Application.ProcessMessages;

   CDSet1.First;

   varCreate;
   nTot  := 0;
   nDel  := 0;
   with CDSet1 do begin
      while not(EOF) do begin
         if (Trim(FieldByName('StateFlag').AsString) <> '') then begin
            QUAL_CHEC_CD[nTot]  := FieldByName('QUAL_CHEC_CD').AsString;
            CHK_CTNT[nTot]      := FieldByName('CHK_CTNT').AsString;
            if (FieldByName('StateFlag').AsString = '삭제') then begin
               STATE_FLAG[nTot] := 'D';
               Inc(nDel);
            end else if (FieldByName('StateFlag').AsString = '추가') then
               STATE_FLAG[nTot] := 'I'
            else
               STATE_FLAG[nTot] := 'E';

            Inc(nTot);
         end;
         Next;
      end;
   end; { with end }

   if (nDel = CDSet1.RecordCount) then AllDelete := 'D';

   rv := ge2_t_12_002(AllDelete, nTot,
                      CDSet2.FieldByName('A_ASSET_CLS').AsString,
                      CDSet2.FieldByName('A_PROD_CD').AsString,
                      CDSet2.FieldByName('A_PROD_MTR_SUBCD').AsString,
                      CDSet2.FieldByName('B_FRM_CLS').AsString,
                      QUAL_CHEC_CD, CHK_CTNT, STATE_FLAG);
   HideWait(Self);
   if (rv <= 0) then begin
//      CheckServer(Self.Handle, 'ge2_t_12', rv, pMsgTitle);
      Exit;
   end;

   bbtSave.Enabled := False;
   FlagClear(CDSet1, 'StateFlag');
   MessageBox(Self.Handle, '저장했습니다.', pMsgTitle, mb_IconInformation);
   CDSet1.Close;
   CDSet1.Open;
end;

procedure TGE6103S0.CDSet11AfterDelete(DataSet: TDataSet);
begin
   bbtDelete.Enabled := (CDSet1.RecordCount > 0);
   bbtSave.Enabled   := True;
end;

procedure TGE6103S0.dsr1StateChange(Sender: TObject);
var
   sCD : string;
begin
//	CDSet1.Edit;

   with CDSet1 do
      case State of
         dsEdit :
            if (Trim(FieldByName('StateFlag').AsString) = '') then
               FieldByName('StateFlag').AsString := '수정';
{         dsInsert : begin
            Inc(nSeq);
            if (nSeq < 10) then sCD := '0' + IntToStr(nSeq)
                           else sCD := IntToStr(nSeq);
            FieldByName('StateFlag').AsString    := '추가';
            FieldByName('QUAL_CHEC_CD').AsString := sCD;
            dbgdData.SelectedIndex := 1;
         end;
         }
      end;

end;

procedure TGE6103S0.dsr1DataChange(Sender: TObject; Field: TField);
var
   bTF : Boolean;
begin
   if (CDSet1.State in [dsEdit, dsInsert]) then Exit;

   bTF := not((Trim(CDSet1.FieldByName('QUAL_CHEC_CD').AsString) = '') or
              (CDSet1.FieldByName('StateFlag').AsString = '추가'));
   dbgdData.Columns[0].ReadOnly := bTF;

end;

procedure TGE6103S0.dbgdDataKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

   case Key of
      vk_Return : begin
         PostMessage(dbgdData.Handle, wm_KeyDown, vk_Tab, 0);
         Key := 0;
      end;
      vk_Down :
         if (CDSet1.State = dsInsert) then Key := 0;
   end;

end;

procedure TGE6103S0.ds2DataChange(Sender: TObject; Field: TField);
begin
   with CDSet1 do begin
      Close;
      with SQL do begin
      	Clear;
        ADD('select                                 ');
        ADD('   ASSET_CLS,             ');
        ADD('   PROD_MTR_CD,           ');
        ADD('	  PROD_MTR_SUBCD,              ');
        ADD('		QUAL_CHEC_CD,          ');
        ADD('	  CHK_CTNT,                    ');
        ADD('	  ''    '' stateFlag                 ');
        ADD(' from                                  ');
        ADD('	GEPDTQTT                       ');
        ADD('where                                  ');
        ADD('	ASSET_CLS      = '''+CDSet2.FieldByName('A_ASSET_CLS').AsString+'''  ');
        ADD('    and PROD_MTR_CD    = '''+CDSet2.FieldByName('A_PROD_CD').AsString+'''     ');
        ADD('    and PROD_MTR_SUBCD = '''+CDSet2.FieldByName('A_PROD_MTR_SUBCD').AsString+'''  ');
//         ParamByName('I_ASSET_CLS').Value := FieldByName('A_ASSET_CLS').AsString;
//         ParamByName('I_MTR_CD').Value    := FieldByName('A_PROD_CD').AsString;
//         ParamByName('I_MTR_SUBCD').Value := FieldByName('A_PROD_MTR_SUBCD').AsString;
      end;
      Open;
   end;
   
end;

procedure TGE6103S0.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
   with CDSet1 do begin
      if (State in [dsEdit, dsInsert]) then Exit;

      case Button of
         nbDelete :
            if (FieldByName('StateFlag').AsString <> '추가') then begin
               Edit;
               FieldByName('StateFlag').AsString := '삭제';
//               Post;
               Abort;
            end;
         nbRefresh : begin
            if (FieldByName('StateFlag').AsString = '삭제') then begin
               Edit;
               FieldByName('StateFlag').AsString := '';
//               Post;
            end;
            Abort;
         end;
      end; { case end }
   end;
end;

procedure TGE6103S0.CDSet11AfterCancel(DataSet: TDataSet);
begin
   Dec(nSeq);
end;

procedure TGE6103S0.cboFrmChange(Sender: TObject);
begin
   if (cboFrm.ItemIndex <= -1) then Exit;

   CDSet2.Filter   := 'B_FRM_CLS = ''' + lstFrm.Items.Strings[cboFrm.ItemIndex] + '''';
   CDSet2.Filtered := True;
end;

procedure TGE6103S0.EditCopy1Execute(Sender: TObject);
begin
   ListBox1.Items.Add(CDSet1.FieldByName('CHK_CTNT').AsString);
   EditPaste1.Enabled := True;
end;

procedure TGE6103S0.EditPaste1Execute(Sender: TObject);
var
   i : Integer;
begin
   CDSet1.Cancel;
   for i := 0 to (ListBox1.Items.Count - 1) do begin
      CDSet1.Insert;
      CDSet1.FieldByName('CHK_CTNT').AsString := ListBox1.Items.Strings[i];
      CDSet1.Post;
   end;

   ListBox1.Clear;
   EditCopy1.Enabled  := True;
   EditPaste1.Enabled := False;
end;

procedure TGE6103S0.CDSet1NewRecord(DataSet: TDataSet);
var   sCD : string;
begin
	 if CDSet1.RecordCount = 0 then	nSeq := 0;
   with CDSet1 do begin
            Inc(nSeq);
            if (nSeq < 10) then sCD := '0' + IntToStr(nSeq)
                           else sCD := IntToStr(nSeq);
            FieldByName('StateFlag').AsString    := '추가';
            FieldByName('QUAL_CHEC_CD').AsString := sCD;
            dbgdData.SelectedIndex := 1;
   end;
end;

end.

