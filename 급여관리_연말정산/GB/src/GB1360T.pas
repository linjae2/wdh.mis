unit GB1360T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, DBTables, ComCtrls, StdCtrls, Grids,Variants, ExtCtrls, Buttons, Spin,
  ADODB,SERPCOMM;

type
  TGB1360S = class(TForm)
    Label2: TLabel;
    sbt_OpenFile: TSpeedButton;
    pn_Button: TPanel;
    bbt_Exit: TBitBtn;
    ed_OpenFile: TEdit;
    Panel4: TPanel;
    HeaderControl2: THeaderControl;
    ed_SrhCnt: TEdit;
    HeaderControl1: THeaderControl;
    OpenDialog1: TOpenDialog;
    lb_List: TListBox;
    Label5: TLabel;
    ed_SaveFile: TEdit;
    lbx_Error: TListBox;
    bbt_Act: TBitBtn;
    Svdlg_File: TSaveDialog;
    Label1: TLabel;
    sped_Year: TSpinEdit;
    StatusBar1: TStatusBar;
    Exec_Query: TADOQuery;
    procedure sbt_OpenFileClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ActClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    i_JobWrk : Integer;
    oerrmsg: String;
    ROW_CNT: String;
    ITEM_LIST: Variant;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1360S: TGB1360S;

implementation
uses GBDMT, mUtils, GASPLHT;

{$R *.DFM}

procedure TGB1360S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB1360S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1360S := nil;
  Action := caFree;
end;

procedure TGB1360S.bbt_ExitClick(Sender: TObject);
begin
  GB1360S.Close;
end;

procedure TGB1360S.sbt_OpenFileClick(Sender: TObject);
begin
  OpenDialog1.Options := [ofFileMustExist];
  OpenDialog1.Filter := 'Text files (*.txt)|*.TXT|'+'PRN files (*.prn)|*.PRN|'+
                        'All files (*.*)|*.*|';

  if OpenDialog1.Execute then
  begin
    ed_OpenFile.Text := ( OpenDialog1.FileName );
    lb_List.Clear;
    lb_List.Items.LoadFromFile(OpenDialog1.FileName);
    ed_SrhCnt.Text := IntToStr(lb_List.Items.Count);
    lbx_Error.Clear;
  end;
end;

procedure TGB1360S.bbt_ActClick(Sender: TObject);
var
  oerrmsg: String;
  oerrorid : Variant;
  iact_yyyy, iid_wk : String;
  Cnt,i,j : Integer;
  slText : TStringList;
begin
     if MessageDlg( '조회한 직원들의 이전 급여기본정보자료를 '+#13+
                    '현 개인번호로 이관 실시 하시겠습니까?',
                   mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 이관 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          iact_yyyy    := sped_Year.Text ;
          iid_wk       := s_UserId;   //작업자 개인번호

          /// 저장화일 지정하기 ///
          Svdlg_File.Execute;
          ed_SaveFile.Text := ( Svdlg_File.FileName );

          GB1360S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해

          {만약 저장할 화일명을 선택하지 않았다면}
          if Length(ed_SaveFile.Text) = 0 then
          begin
               ShowMessage('결과값을 저장할 FILE명을 선택하십시요.'+#13+
                          '재입사자 자료이관 작업을 취소합니다.');
               Exit;
          end;

          Cnt := 0;

          Query1 := TADOQuery.Create(Application);
          Query1.Connection := GBDMS.ADOConnection1;
          Query2 := TADOQuery.Create(Application);
          Query2.Connection := GBDMS.ADOConnection1;
          for i := 0 to lb_List.Items.Count-1 do
          begin
               if Length(Trim(lb_List.Items[i])) <> 0 then
               begin
                    with Query1 do
                    begin
                              Sql.Clear;
                              Sql.Add('  SELECT SSN FROM GAINSAMT ');
                              Sql.Add('  WHERE ID = ' + '''' + Trim(lb_List.Items.Strings[i]) + '''  ');
                              Open;
                    end;
                    if Query1.RecordCount > 0 then
                    begin
                         Try
                              with Query2 do
                              begin
                                   Sql.Clear;
                                   Sql.Add('  SELECT ID,POSRK_CD FROM GBSALBCT ');
                                   Sql.Add('  WHERE ID = ' + '''' + Trim(Query1.FieldByName('SSN').AsString) + '''  ');
                                   Open;
                              end;
                              if Query2.RecordCount > 0 then
                              begin
                                   with Exec_Query do
                                   begin
                                        Sql.Clear;
                                        Sql.Add(' UPDATE GBSALBCT ');
                                        Sql.Add(' SET POSRK_CD  =  ' + '''' + Trim(Query1.FieldByName('POSRK_CD').AsString) + ''',     ');
                                        Sql.Add('     EDIT_DT   =  CONVERT(CHAR(8),GETDATE(),112) ,');
                                        Sql.Add('     EDIT_ID   =  ' + '''' + Trim(s_UserId) + '''     ');
                                        Sql.Add(' WHERE ID = ' + '''' + Trim(Query2.FieldByName('ID').AsString) + '''  ');
                                        ExecSql;
                                        lbx_Error.Items.Add( lb_List.Items.Strings[i] + ' - 급여기본정보의 직급에 upgrade SETTING 성공.');
                                        lbx_Error.Refresh;
                                   end;
                              end
                              else
                              begin
                                   lbx_Error.Items.Add( lb_List.Items.Strings[i] + ' - 급여기본정보의 존재하지 않는 자료..');
                                   lbx_Error.Refresh;
                              end;
                         Except
                              on E: Exception  do
                              begin
                                   lbx_Error.Items.Add( lb_List.Items.Strings[i] + ' - 급여기본정보의 직급에 upgrade SETTING 실패.');
                                   lbx_Error.Refresh;
                              end;
                         end;
                    end
                    else
                    begin
                         lbx_Error.Items.Add( lb_List.Items.Strings[i] + ' - 인사 기본정보에 존재하지 않는 자료.');
                         lbx_Error.Refresh;
                    end;
                    Inc(Cnt);
               end;
          end;

          if Cnt < 1 then
          begin
               MessageDlg('작업할 자료가 없습니다.'+#13+
                         '확인하십시요.',mtInformation,[mbOK],0);
               Exit;
          end;

          ROW_CNT := IntToStr(Cnt);
          slText :=  TStringList.Create;
          slText.Add(lbx_Error.Items.Text);
          slText.SaveToFile(ed_SaveFile.Text);
          ShowMessage('작업결과를 파일로 저장하였습니다');
          sltext.Clear;
          sltext.Free;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
          Query1.Close;
          Query1.Free;
          Query2.Close;
          Query2.Free;
     end;
end;

end.

