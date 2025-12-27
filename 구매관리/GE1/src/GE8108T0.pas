{==============================================================================
   화일이름 : GE8108T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 공통관리 비밀번호 관리
   수정이력 :
      수정일자 :
      수 정 자 :
      수정내역 :
 ==============================================================================}
unit GE8108T0;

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
   ADODB;

type
   TGE8108S0 = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Label1: TLabel;
      Bbt_Search: TBitBtn;
      combx_MgtDept: TComboBox;
      Panel3: TPanel;
      DS_Maker: TDataSource;
      bt_Delete: TBitBtn;
      bt_Save: TBitBtn;
      bt_append: TBitBtn;
      Bbt_Close: TBitBtn;
      Panel4: TPanel;
      DBGrid1: TDBGrid;
      Panel5: TPanel;
      dbgd_Maker: TDBGrid;
      Panel6: TPanel;
      Label2: TLabel;
      sbt_Go: TSpeedButton;
      SpeedButton1: TSpeedButton;
      SpeedButton2: TSpeedButton;
      ed_MtrCd: TEdit;
      DS_MtrCd: TDataSource;
      stx_MgtDeptNm: TStaticText;
      CDSet_MtrCd: TADOQuery;
      CDSet_Maker: TADOQuery;
      CDSet_Cloned: TADOQuery;
      ADOQuery3: TADOQuery;
      CDSet_MakerASSET_CLS: TStringField;
      CDSet_MakerMTR_CD: TStringField;
      CDSet_MakerMTR_SUBCD: TStringField;
      CDSet_MakerMAKER_CD: TStringField;
      CDSet_MakerCHO_RANK: TIntegerField;
      CDSet_MakerLuMakerNm: TStringField;
      CDSet_MakerCHO_YN: TStringField;
      CDSet_Makerflag: TStringField;
      ADOQuery1: TADOQuery;
      CDSet_MakerCHO_RANK_1: TIntegerField;
      CDSet_MakerMAKER_CD_1: TStringField;
      procedure BitBtn5Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure Bbt_SearchClick(Sender: TObject);
      procedure combx_MgtDeptClick(Sender: TObject);
      procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure sbt_GoClick(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure SpeedButton2Click(Sender: TObject);
      procedure ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DS_MtrCdDataChange(Sender: TObject; Field: TField);
      procedure Bbt_CloseClick(Sender: TObject);
      procedure bt_appendClick(Sender: TObject);
      procedure CDSet_MakerNewRecord(DataSet: TDataSet);
      procedure bt_SaveClick(Sender: TObject);
      procedure bt_DeleteClick(Sender: TObject);
      procedure dbgd_MakerColExit(Sender: TObject);
      procedure ADOQuery2NewRecord(DataSet: TDataSet);
      procedure CDSet_MakerAfterEdit(DataSet: TDataSet);
      procedure dbgd_MakerKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      procedure IsMakerChoDup;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE8108S0: TGE8108S0;

implementation

uses DBT1,
   GEFunc,
   DBT0,
   GeCommon;

{$R *.DFM}

procedure TGE8108S0.IsMakerChoDup;
var
   sMaker, sMtrCd, MAKER_CD, MTR_CD: string;
begin
   if CDSet_Maker.State = dsBrowse then
      exit;
   if not (CDSet_Maker.Active) then
      exit;
   if (dbgd_Maker.Fields[1].Text = '') then
      exit;

   with CDSet_Maker do
      begin
         sMaker := dbgd_Maker.Fields[1].Text;
         CDSet_Cloned.Clone(CDSet_Maker);
         if CDSet_Cloned.Locate('MAKER_CD', sMaker, []) then
            begin
               ShowMessage('선정회사코드가 이미 존재합니다.!!');
               CDSet_Maker.Cancel;
               dbgd_Maker.SelectedIndex := 1;     // 커서의 위치를 맨앞으로 이동
               exit;
            end;
      end;
end;

procedure TGE8108S0.BitBtn5Click(Sender: TObject);
begin
   release;
   GE8108S0 := nil;
end;

procedure TGE8108S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GE8108S0 := nil;
   Action := cafree;
end;

procedure TGE8108S0.Bbt_SearchClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;
   ADOQuery1.Close;
   ADOQuery1.SQL.Add('set rowcount 0');
   ADOQuery1.ExecSQL;

   CDSet_MtrCd.Close;
   CDSet_MtrCd.Parameters.ParamByName('I_MGT_DEPT').value := Combx_MgtDept.Text;
   CDSet_MtrCd.Open;
   HideWait;
end;

procedure TGE8108S0.combx_MgtDeptClick(Sender: TObject);
begin

   if Combx_MgtDept.Text = '' then
      exit;
   with DM1 do
      begin
         CDSet_Eqal.Active := False;
         CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := Combx_MgtDept.Text;
         CDSet_Eqal.Active := True;
         stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
      end;

end;

procedure TGE8108S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Combx_MgtDeptClick(Combx_MgtDept);
end;

procedure TGE8108S0.FormCreate(Sender: TObject);
begin
   combx_MgtDept.Clear;
   with DM1.CDSet_onlyMgtDept do
      begin
         Close;
         Open;
         First;
         while not EOF do
            begin
               combx_MgtDept.Items.Add(DM1.CDSet_onlyMgtDept.Fields[0].AsString);
               Next;
            end;
      end;

   DM1.CDSet_Maker_Nm.Close;
   DM1.CDSet_Maker_Nm.Open;

end;

procedure TGE8108S0.sbt_GoClick(Sender: TObject);
begin
   if not (CDSet_MtrCd.Active) then
      begin
         MessageDlg('조회버튼을 먼저 누른후 작업하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;
   if ed_MtrCd.Text = '' then
      begin
         MessageDlg('물품코드를 입력하십시요.!!', mtWarning, [mbOK], 0);
         exit;
      end;
   if not (CDSet_MtrCd.Locate('MTR_CD', ed_MtrCd.Text, [loPartialKey])) then
      ShowMessage(ed_MtrCd.Text + ' 이란 약품코드가 존재하지 않습니다.');

end;

procedure TGE8108S0.SpeedButton1Click(Sender: TObject);
begin
   if not (CDSet_MtrCd.BOF) then
      begin
         CDSet_MtrCd.Prior;
         ed_MtrCd.Text := CDSet_MtrCd.FieldByName('MTR_CD').AsString;
      end
   else
      MessageDlg('자료가 없습니다.!!', mtWarning, [mbOK], 0);
end;

procedure TGE8108S0.SpeedButton2Click(Sender: TObject);
begin
   if not (CDSet_MtrCd.EOF) then
      begin
         CDSet_MtrCd.Next;
         ed_MtrCd.Text := CDSet_MtrCd.FieldByName('MTR_CD').AsString;
      end
   else
      MessageDlg('자료가 없습니다.!!', mtWarning, [mbOK], 0);
end;

procedure TGE8108S0.ed_MtrCdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      sbt_GoClick(Sender);
end;

procedure TGE8108S0.DS_MtrCdDataChange(Sender: TObject; Field: TField);
var
   i: integer;
   temp: integer;
begin

   ADOQuery1.Close;
   ADOQuery1.SQL.Add('set rowcount 5');
   ADOQuery1.ExecSQL;
   CDSet_Maker.SQL.Clear;
   CDSet_Maker.SQL.Add('select 	ASSET_CLS,        ');
   CDSet_Maker.SQL.Add('		MTR_CD,          		    ');
   CDSet_Maker.SQL.Add('		MTR_SUBCD,      		    ');
   CDSet_Maker.SQL.Add('		MAKER_CD,       		    ');
   CDSet_Maker.SQL.Add('		CHO_YN,       			    ');
   CDSet_Maker.SQL.Add('		CHO_RANK,			    ');
   CDSet_Maker.SQL.Add('		CHO_RANK CHO_RANK_1,			    ');
   CDSet_Maker.SQL.Add('		MAKER_CD MAKER_CD_1,			    ');
   CDSet_Maker.SQL.Add('   '' '' flag		    ');
   CDSet_Maker.SQL.Add(' from GEDRGCPT      ');
   CDSet_Maker.SQL.Add('  Where CHO_YN = ''Y''');
   CDSet_Maker.SQL.Add('  And  ASSET_CLS  = ''' + CDSet_MtrCd.FieldByName('ASSET_CLS').AsString + '''');
   CDSet_Maker.SQL.Add('   And  MTR_CD    = ''' + CDSet_MtrCd.FieldByName('MTR_CD').AsString + '''');
   CDSet_Maker.SQL.Add('   And  MTR_SUBCD = ''' + CDSet_MtrCd.FieldByName('MTR_SUBCD').AsString + '''');
   CDSet_Maker.SQL.Add('  Order by CHO_RANK			    ');
   CDSet_Maker.Open;
   ADOQuery1.Close;
   ADOQuery1.SQL.Add('set rowcount 0');
   ADOQuery1.ExecSQL;

   ed_MtrCd.Text := CDSet_MtrCd.FieldByName('MTR_CD').AsString;

   {
   begin
     Close;
     with EP_Maker.SelectRPC.Params do
     begin
       ParamByName('I_ASSET_CLS').value := CDSet_MtrCd.FieldByName('ASSET_CLS').AsString;
       ParamByName('I_MTR_CD').value    := CDSet_MtrCd.FieldByName('MTR_CD').AsString;
       ParamByName('I_MTR_SUBCD').value := CDSet_MtrCd.FieldByName('MTR_SUBCD').AsString;
     end;
     Open;
     ed_MtrCd.Text := CDSet_MtrCd.FieldByName('MTR_CD').AsString;
   end;
  }
end;

procedure TGE8108S0.Bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8108S0.bt_appendClick(Sender: TObject);
begin
   //  CDSet_Maker.Append;
   CDSet_Maker.Edit;
   CDSet_Maker.Insert;
   dbgd_Maker.SelectedIndex := 0;
end;

procedure TGE8108S0.CDSet_MakerNewRecord(DataSet: TDataSet);
begin
   with CDSet_Maker do
      begin
         FieldByName('ASSET_CLS').Value := CDSet_MtrCd.FieldByName('ASSET_CLS').Value;
         FieldByName('MTR_CD').Value := CDSet_MtrCd.FieldByName('MTR_CD').Value;
         FieldByName('MTR_SUBCD').Value := CDSet_MtrCd.FieldByName('MTR_SUBCD').Value;
         FieldByName('CHO_YN').Value := 'Y';
      end;
end;

procedure TGE8108S0.bt_SaveClick(Sender: TObject);
begin
   begin_work(ADOQuery3);
   CDSet_Maker.First;
   with CDSet_Maker do
      begin
         while not EOF do
            begin
               if CDSet_Maker.FieldByName('flag').Value = 'I' then
                  begin
                     try
                        ADOQuery3.Close;
                        ADOQuery3.SQL.Clear;
                        ADOQuery3.SQL.Add('insert into GEDRGCPT(ASSET_CLS,MTR_CD,MTR_SUBCD,MAKER_CD,CHO_YN,CHO_RANK) ');
                        ADOQuery3.SQL.Add('values(rtrim(''' + CDSet_Maker.FieldByName('ASSET_CLS').AsString + '''), ');
                        ADOQuery3.SQL.Add(' rtrim(''' + CDSet_Maker.FieldByName('MTR_CD').AsString + '''), ');
                        ADOQuery3.SQL.Add(' rtrim(''' + CDSet_Maker.FieldByName('MTR_SUBCD').AsString + '''), ');
                        ADOQuery3.SQL.Add(' rtrim(''' + CDSet_Maker.FieldByName('MAKER_CD').AsString + '''), ');
                        ADOQuery3.SQL.Add(' ''' + CDSet_Maker.FieldByName('CHO_YN').AsString + ''', ');
                        ADOQuery3.SQL.Add(' convert(integer, ''' + CDSet_Maker.FieldByName('CHO_RANK').AsString + ''') )');
                        ADOQuery3.ExecSQL;
                     except
                        on E: Exception do
                           begin
                              rollback_work(ADOQuery3);
                              ShowMessage(E.Message);
                              Exit;
                           end;
                     end;
                     CDSet_Maker.Edit;
                     CDSet_Maker.FieldByName('flag').Value := '';
                  end
               else
                  if CDSet_Maker.FieldByName('flag').Value = 'U' then
                  begin
                     try
                        ADOQuery3.Close;
                        ADOQuery3.SQL.Clear;
                        ADOQuery3.SQL.Add('update GEDRGCPT set CHO_RANK = convert(integer, ''' + CDSet_Maker.FieldByName('CHO_RANK').AsString + '''), ');
                        ADOQuery3.SQL.Add(' MAKER_CD = ''' + CDSet_Maker.FieldByName('MAKER_CD').AsString + ''' ');
                        ADOQuery3.SQL.Add(' where CHO_RANK = convert(integer, ''' + CDSet_Maker.FieldByName('CHO_RANK_1').AsString + ''') ');
                        ADOQuery3.SQL.Add(' and MTR_CD = ''' + CDSet_Maker.FieldByName('MTR_CD').AsString + '''														  ');
                        ADOQuery3.SQL.Add(' and MAKER_CD = ''' + CDSet_Maker.FieldByName('MAKER_CD_1').AsString + '''														  ');
                        ADOQuery3.ExecSQL;
                     except
                        on E: Exception do
                           begin
                              rollback_work(ADOQuery3);
                              ShowMessage(E.Message);
                              Exit;
                           end;
                     end;
                     CDSet_Maker.Edit;
                     CDSet_Maker.FieldByName('flag').Value := '';
                  end;
               CDSet_Maker.Next;
            end;
         commit_work(ADOQuery3);
         MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0)
      end;
end;

procedure TGE8108S0.bt_DeleteClick(Sender: TObject);
begin

   if CDSet_Maker.RecordCount = 0 then
      begin
         MessageDlg('삭제할 자료가 업습니다.', mtInformation, [mbOK], 0);
         exit;
      end;

   if combx_MgtDept.Text = '' then
      begin
         MessageDlg('관리부서를 선택하세요!!!', mtInformation, [mbOK], 0);
         exit;
      end;
   if combx_MgtDept.Text <> '' then
      if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
         begin
            ADOQuery3.Close;
            ADOQuery3.SQL.Clear;
            ADOQuery3.SQL.Add('delete GEDRGCPT where ASSET_CLS =:ASSET_CLS');
            ADOQuery3.SQL.Add('and MTR_CD=:MTR_CD and MTR_SUBCD=:MTR_SUBCD and MAKER_CD=:MAKER_CD');
            ADOQuery3.Parameters.ParamByName('ASSET_CLS').Value := CDSet_Maker.FieldByName('ASSET_CLS').AsString;
            ADOQuery3.Parameters.ParamByName('MTR_CD').Value := CDSet_Maker.FieldByName('MTR_CD').AsString;
            ADOQuery3.Parameters.ParamByName('MTR_SUBCD').Value := CDSet_Maker.FieldByName('MTR_SUBCD').AsString;
            ADOQuery3.Parameters.ParamByName('MAKER_CD').Value := CDSet_Maker.FieldByName('MAKER_CD').AsString;
            try
               ADOQuery3.ExecSQL;
            except
               MessageDlg('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK], 0);
               exit;
            end;
            //      CDSet_Maker.Close;
            //      CDSet_Maker.SQL.Add('set rowcount 5');
            //      CDSet_Maker.ExecSQL;
            CDSet_Maker.SQL.Clear;
            CDSet_Maker.SQL.Add('select 	ASSET_CLS,        ');
            CDSet_Maker.SQL.Add('		MTR_CD,          		    ');
            CDSet_Maker.SQL.Add('		MTR_SUBCD,      		    ');
            CDSet_Maker.SQL.Add('		MAKER_CD,       		    ');
            CDSet_Maker.SQL.Add('		CHO_YN,       			    ');
            CDSet_Maker.SQL.Add('		CHO_RANK,			    ');
            CDSet_Maker.SQL.Add('		CHO_RANK CHO_RANK_1,			    ');
            CDSet_Maker.SQL.Add('		MAKER_CD MAKER_CD_1,			    ');
            CDSet_Maker.SQL.Add('   '' '' flag		    ');
            CDSet_Maker.SQL.Add(' from GEDRGCPT      ');
            CDSet_Maker.SQL.Add('  Where CHO_YN = ''Y''');
            CDSet_Maker.SQL.Add('  And  ASSET_CLS  = ''' + CDSet_MtrCd.FieldByName('ASSET_CLS').AsString + '''');
            CDSet_Maker.SQL.Add('   And  MTR_CD    = ''' + CDSet_MtrCd.FieldByName('MTR_CD').AsString + '''');
            CDSet_Maker.SQL.Add('   And  MTR_SUBCD = ''' + CDSet_MtrCd.FieldByName('MTR_SUBCD').AsString + '''');
            CDSet_Maker.SQL.Add('  Order by CHO_RANK			    ');
            CDSet_Maker.Open;
            ed_MtrCd.Text := CDSet_MtrCd.FieldByName('MTR_CD').AsString;
         end;
end;

procedure TGE8108S0.dbgd_MakerColExit(Sender: TObject);
begin
   if dbgd_Maker.SelectedIndex = 1 then
      IsMakerChoDup;
end;

procedure TGE8108S0.ADOQuery2NewRecord(DataSet: TDataSet);
begin
   CDSet_Maker.Edit;
   CDSet_Maker.FieldByName('ASSET_CLS').Value := CDSet_MtrCd.FieldByName('ASSET_CLS').Value;
   CDSet_Maker.FieldByName('MTR_CD').Value := CDSet_MtrCd.FieldByName('MTR_CD').Value;
   CDSet_Maker.FieldByName('MTR_SUBCD').Value := CDSet_MtrCd.FieldByName('MTR_SUBCD').Value;
   CDSet_Maker.FieldByName('CHO_YN').Value := 'Y';
   CDSet_Maker.FieldByName('flag').Value := 'I';
end;

procedure TGE8108S0.CDSet_MakerAfterEdit(DataSet: TDataSet);
begin

   with CDSet_Maker do
      begin
         if FieldByName('flag').Value <> 'I' then
            FieldByName('flag').Value := 'U';
      end;

end;

procedure TGE8108S0.dbgd_MakerKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      SendMessage(dbgd_Maker.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

end.
