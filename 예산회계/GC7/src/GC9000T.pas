unit GC9000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  StdCtrls, ExtCtrls, Grids, DBGrids, DBCtrls, Buttons, ComCtrls, 
   Db,  Mask;

type
  TGC9000S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label10: TLabel;
    TreeView1: TTreeView;
    CDSet1: TClientDataSet;
    EP9000_1: TEnteraProvider;
    Label2: TLabel;
    Label11: TLabel;
    Label4: TLabel;
    Label23: TLabel;
    CDSet2: TClientDataSet;
    CDSet3: TClientDataSet;
    CDSet4: TClientDataSet;
    CDSet5: TClientDataSet;
    CDSet6: TClientDataSet;
    DS2: TDataSource;
    DS3: TDataSource;
    DS4: TDataSource;
    DS5: TDataSource;
    DS6: TDataSource;
    Label24: TLabel;
    CDSet9: TClientDataSet;
    Label26: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label5: TLabel;
    CBox1: TComboBox;
    Label6: TLabel;
    CBox2: TComboBox;
    Label7: TLabel;
    CBox3: TComboBox;
    Label8: TLabel;
    CBox4: TComboBox;
    Label9: TLabel;
    CBox5: TComboBox;
    Panel4: TPanel;
    Panel5: TPanel;
    DBText1: TDBText;
    DBText2: TDBText;
    EP9000_9: TEnteraProvider;
    Label16: TLabel;
    Label17: TLabel;
    DBEdit2: TDBEdit;
    DBEdit1: TDBEdit;
    DBEdit3: TDBEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox8: TDBCheckBox;
    DBCheckBox14: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    DBCheckBox3: TDBCheckBox;
    DBCheckBox4: TDBCheckBox;
    DBCheckBox5: TDBCheckBox;
    DBLCBox03: TDBLookupComboBox;
    DBLookupComboBox3: TDBLookupComboBox;
    DBCheckBox7: TDBCheckBox;
    DBCheckBox6: TDBCheckBox;
    DBCheckBox9: TDBCheckBox;
    DBCheckBox10: TDBCheckBox;
    DBCheckBox11: TDBCheckBox;
    DBCheckBox12: TDBCheckBox;
    DBCheckBox13: TDBCheckBox;
    DBCheckBox15: TDBCheckBox;
    DBCheckBox16: TDBCheckBox;
    DBLCBox22: TDBLookupComboBox;
    DBLCBox221: TDBLookupComboBox;
    DBLCBox222: TDBLookupComboBox;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    Edit1: TEdit;
    Edit2: TEdit;
    BitBtnUnd: TBitBtn;
    BitBtnSav: TBitBtn;
    BitBtnEnd: TBitBtn;
    BitBtnNew: TBitBtn;
    BitBtnDel: TBitBtn;
    BitBtnSel: TBitBtn;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_BLN: TIntegerField;
    CDSet1LEVL: TIntegerField;
    CDSet1ACCT1: TIntegerField;
    CDSet1ACCT2: TIntegerField;
    CDSet1ACCT3: TIntegerField;
    CDSet1ACCT4: TIntegerField;
    CDSet1ACCT5: TIntegerField;
    CDSet1ACCT_NM: TStringField;
    CDSet1VALID: TStringField;
    CDSet1REGDTE: TStringField;
    CDSet1REG_USR: TStringField;
    CDSet1UPDT_DTE: TStringField;
    CDSet1UPDTPS: TStringField;
    CDSet1OLD_CD: TStringField;
    CDSet1CD_YN: TStringField;
    CDSet1D_MONY_CD: TStringField;
    CDSet1C_MONY_CD: TStringField;
    CDSet1BIL_CD: TStringField;
    CDSet1SUP_ACCT_CD: TStringField;
    CDSet1IN_ACCT_YN: TStringField;
    CDSet1BS_YN: TStringField;
    CDSet1PL_YN: TStringField;
    CDSet1CFLOW_YN: TStringField;
    CDSet1TB_YN: TStringField;
    CDSet1BUD_CD: TStringField;
    CDSet1BUD_AGRE_YN: TStringField;
    CDSet1VENDOR_YN: TStringField;
    CDSet1BNK_YN: TStringField;
    CDSet1ACCNO_YN: TStringField;
    CDSet1MGTNO_YN: TStringField;
    CDSet1EXC_RAT_YN: TStringField;
    CDSet1NOFX_ACCT_YN: TStringField;
    CDSet1SDTE_YN: TStringField;
    CDSet1EDTE_YN: TStringField;
    CDSet1MGTITEM1_NM: TStringField;
    CDSet1MGTITEM2_NM: TStringField;
    CDSet1MGTITEM3_NM: TStringField;
    CDSet1D_ACCT_CD: TStringField;
    CDSet1C_ACCT_CD: TStringField;
    CDSet1DPRC_YN: TStringField;
    CDSet1BUD_CALC: TStringField;
    CDSet1MSTER_CD: TStringField;
    CDSet1LuC_ACCT_CD: TStringField;
    CDSet1LuD_ACCT_CD: TStringField;
    DS1: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure BitBtnSelClick(Sender: TObject);
    procedure BitBtnSavClick(Sender: TObject);
    procedure TreeView1Click(Sender: TObject);
    procedure BitBtnNewClick(Sender: TObject);
    procedure TreeView1Change(Sender: TObject; Node: TTreeNode);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure TreeView1Changing(Sender: TObject; Node: TTreeNode;
      var AllowChange: Boolean);
    procedure MakeNewACCT(DataSet:TClientDataSet);
    procedure DBEdit2Exit(Sender: TObject);
    procedure DBEdit1Exit(Sender: TObject);
    procedure BitBtnEndClick(Sender: TObject);
    procedure DBCheckBox1Click(Sender: TObject);
    procedure BitBtnDelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EnterKeyPress(Sender: TObject; var Key: Char);
    procedure BackKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtnUndClick(Sender: TObject);
  private
    procedure SelectAcctCd;   // 계정코드 조회
  public
    { Public declarations }
  end;

type
  PAcctNode = ^TAcctNode;
  TAcctNode = record
    ACCT_CD : String;
    NEW_CD  : String;
    Levl    : Integer;
  end;

var
  GC9000S: TGC9000S;

implementation

uses GCCMNDMT, GC1DMT, GCCommon;

{$R *.DFM}

// 화면생성시
procedure TGC9000S.FormCreate(Sender: TObject);
begin
  SelectAcctCd;
end;

// 계정코드조회
procedure TGC9000S.SelectAcctCd;
var AcctNodePtr : PAcctNode;
begin
  try
    ShowWait(901);
    Application.ProcessMessages;

    CDSet1.Active := False;
    CDSet1.Active := True;
    if CDSet1.RecordCount = 0 then begin
      MessageDlgTimer('의료정보실에 문의하십시요.');
      Exit;
    end;

    CDSet9.CloneCursor(CDSet1,False);

    CDSet1.DisableControls;
    with TreeView1 do
    begin
      //새로운 노드를 생성
      New(AcctNodePtr);
      AcctNodePtr^.ACCT_CD := CDSet1.FieldByName('ACCT_CD').Value;
      AcctNodePtr^.Levl    := CDSet1.FieldByName('Levl').Value;
      //노드를 붙이고 선택된 노드를 변경
      Selected := Items.AddObject(nil,CDSet1.FieldByName('ACCT_CD').Value + ' ' +
                                  CDSet1.FieldByName('ACCT_NM').Value,AcctNodePtr);
      //다음번 레코드로 이동
      CDSet1.Next;
      //트리뷰를 구성한다.
      while not CDSet1.EOF do
      begin
        //새로운 노드를 생성
        New(AcctNodePtr);
        AcctNodePtr^.ACCT_CD := CDSet1.FieldByName('ACCT_CD').Value;
        AcctNodePtr^.Levl    := CDSet1.FieldByName('Levl').Value;
        //노드를 붙이고 선택된 노드를 변경
        if PAcctNode(Selected.Data)^.Levl < CDSet1.FieldByName('Levl').Value then
          Selected := Items.AddChildObject(Selected,CDSet1.FieldByName('ACCT_CD').Value + ' ' +
                                           CDSet1.FieldByName('ACCT_NM').Value,AcctNodePtr)
        else begin
          //같은 레벨과 상위노드의 처리.
          while not (PAcctNode(Selected.Data)^.Levl = CDSet1.FieldByName('Levl').Value)  do begin
            Selected := Selected.Parent;
            Selected.Expanded := False;
          end;
          Selected := Items.AddObject(Selected,CDSet1.FieldByName('ACCT_CD').Value + ' ' +
                                      CDSet1.FieldByName('ACCT_NM').Value,AcctNodePtr)
        end;
        CDSet1.Next;
      end;

      //트리완성후 트리구조를 닫는다.
      while not (TreeView1.Selected.Level = 0 ) do
      begin
        Selected          := Selected.Parent;
        Selected.Expanded := False;
      end;

      //최초트리 구성을 완료한 후 Tag를 변경한다.
      CDSet1.First;
      TreeView1.Selected := TreeView1.TopItem;
      Tag := 1;
    end;
    CDSet1.EnableControls;

    //소트가 가능한지 테스트해보자.
    TreeView1.AlphaSort;

  finally
    HideWait;
  end;
end;

// 조회
procedure TGC9000S.BitBtnSelClick(Sender: TObject);
var
  i           : Integer;
  AllowChange : Boolean;
begin
  {
     조회를 실시할 경우 CDSet1의 커서가 바뀐다.
     따라서, 커서의 위치를 바꾸기전에 CDSet1의 상태를 체크한다.
     CDSet1의 상태를 체크하는 함수는 TreeView1Changing이다.
  }
  TreeView1Changing(Sender, TreeView1.Selected, AllowChange);

  if AllowChange then begin
    with CDSet1 do begin
      if Edit1.Text <> '' then begin
        //CDSet에서 Locate메소드를 이용하여 해당 레코드로 자리를 이동한다.
        if not Locate('ACCT_CD',VarArrayOf([Edit1.Text])[0],[]) then begin
          MessageDlgTimer('계정코드가 존재하지 않습니다.');
          Edit1.SetFocus;
          Edit1.SelectAll;
        end
        else begin
          //레코드가 존재하면 트리에서 해당 노드를 선택노드로 바꾼다.
          for i := 0 to TreeView1.Items.Count - 1 do begin
            if PAcctNode(TreeView1.Items[i].Data)^.ACCT_CD = FieldByName('ACCT_CD').Value then begin
              TreeView1.SetFocus;
              TreeView1.Selected := TreeView1.Items[i];
              Exit;
            end;
          end; // for
        end
      end
      else begin
        CDSet1.Active := False;
        CDSet1.Active := True;
        //레코드가 존재하면 트리에서 해당 노드를 선택노드로 바꾼다.
        for i := 0 to TreeView1.Items.Count - 1 do begin
          if PAcctNode(TreeView1.Items[i].Data)^.ACCT_CD = FieldByName('ACCT_CD').Value then begin
            TreeView1.SetFocus;
            TreeView1.Selected := TreeView1.Items[i];
            Exit;
          end;
        end; // for
      end; // else
    end; // with
  end; // if
end;

// 저장
procedure TGC9000S.BitBtnSavClick(Sender: TObject);
var sAcctCd : String;
begin
  // 입력이나 수정한 계정 저장
  sAcctCd := DBEdit1.Text;
  
  if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then CDSet1.Post;

  if CDSet1.ChangeCount > 0 then begin
    try
      Screen.Cursor := crHourGlass;

      try
        CDSet1.ApplyUpdates(0);
        MessageDlgTimer('저장이 완료되었습니다.');
      except
        MessageDlgTimer('저장이 실패되었습니다.');
      end;

    finally
      Screen.Cursor := crDefault;
    end;
  end;

  CDSet9.CloneCursor(CDSet1,False);
end;

// Tree Click
procedure TGC9000S.TreeView1Click(Sender: TObject);
var
  AllowChange : Boolean;
begin
  TreeView1Changing(Sender, TreeView1.Selected, AllowChange);
  if AllowChange then begin
    //노드를 선택시 해당 위치로 커서 이동
    CDSet1.Locate('ACCT_CD',VarArrayOf([PAcctNode(TreeView1.Selected.Data)^.ACCT_CD])[0],[]);
  end;
end;

// 추가
procedure TGC9000S.BitBtnNewClick(Sender: TObject);
var
   AcctNodePtr : PAcctNode;
begin
  {새로운 계정을 추가하는 루틴이다.
  새로운 계정을 추가하기 위해서는 트리의 갱신과, CDSet의 갱신이 모두 필요하다.
  먼저 트리에 노드를 추가하고, CDSet에 필요한 정보를 덧붙인다.}
  //1.TreeNode의 추가.
  if TreeView1.Selected.Level = 0 then
  begin
    MessageDlgTimer('계정분류에는 추가하실 수 없습니다.');
    Exit;
  end;

  New(AcctNodePtr);
  AcctNodePtr^.ACCT_CD := '';//계정코드
  AcctNodePtr^.NEW_CD  := '';//신코드

  //버튼을 누르고 난 후 다시 트리로 포커스를 이동한다.
  SetFocus;

  //최상위게정과 아래의 로직을 고쳐야 한다.
  with TreeView1 do begin
    if Selected.Level < 5 then begin
      case MessageDlg('하위 계정을 추가하시겠습니까?' + Chr(13) +
                      '(Yes):하위레벨에 추가, (No):같은레벨에 추가',
                       mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        //하위 레벨로 추가
        mrYes:
          begin
            if Selected.Count = 0 then
            begin
              MessageDlgTimer('현 계정은 더이상 입력계정이 아닙니다.');
              CDSet1.Edit;
              CDSet1.FieldByName('IN_ACCT_YN').Value := 'N';
              CDset1.Post;
            end;
            AcctNodePtr^.Levl := PAcctNode(Selected.Data)^.Levl + 1;
            Selected := Items.AddChildObject(Selected,'하위레벨',AcctNodePtr);
          end;

        //같은 레벨로 추가
        mrNo :
          begin
            AcctNodePtr^.Levl := PAcctNode(Selected.Data)^.Levl;
            Selected := Items.AddObject(Selected,'같은레벨',AcctNodePtr);
          end;

        //추가 취소 및 메모리 해제
        mrCancel :
          begin
            FreeMem(AcctNodePtr);
            Exit;
          end;
      end
    end
    else begin
      case MessageDlg('계정을 추가하시겠습니까?',mtConfirmation, [mbYes, mbNo], 0) of
        //같은 레벨로 추가
        mrYes:
          begin
            AcctNodePtr^.Levl := PAcctNode(Selected.Data)^.Levl;
            Selected := Items.AddObject(Selected,'하위레벨',AcctNodePtr);
          end;
        //추가 취소 및 메모리 해제
        mrNo :
          begin
            FreeMem(AcctNodePtr);
            Exit;
          end;
      end;
    end;
  end;

  MakeNewACCT(CDSet1);
  DBEdit2.SetFocus;
end;

//노드를 선택시 해당 위치로 커서 이동
procedure TGC9000S.TreeView1Change(Sender: TObject; Node: TTreeNode);
var AllowChange : Boolean;
begin
  if TreeView1.Tag > 0 then
    CDSet1.Locate('ACCT_CD', VarArrayOf([PAcctNode(TreeView1.Selected.Data)^.ACCT_CD])[0],[]);
end;

// 신계정코드를 치면 조회로 간다.
procedure TGC9000S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then BitBtnSelClick(Sender);
end;

// 트리의 노드값이 변경될 때
procedure TGC9000S.TreeView1Changing(Sender: TObject; Node: TTreeNode;
  var AllowChange: Boolean);
begin
  AllowChange := True;

  //편집상태이면 Post를 할 것인지 확인.
  if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
  begin
    {
    편집시 계정코드는 손을 대지 못하게 한다.
    계정코드가 입력되지 않았을 경우,
    1.입력을 취소.
    2.재입력 실시. 트리의 포커스를 움직이면 안된다.
    }
    //계정코드와 게정과목이 모두 Null이 아니어야 한다.
    if (DBEdit1.Text <> '') and (DBEdit2.Text <> '') then begin
      case MessageDlg('작업내역을 반영하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes    : CDSet1.Post;
        mrNo     : CDSet1.Cancel;
        mrCancel : AllowChange := False;
      end
    end
    else begin
      MessageDlgTimer('계정이름과 코드를 입력하십시요.');
      AllowChange := False;
      DBEdit2.SetFocus;
    end;
  end;
end;

// 새로운 트리 생성
procedure TGC9000S.MakeNewACCT(DataSet:TClientDataSet);
var
   i, j, iIndex : Integer;
begin
  //상위게정의 값을 복사하기 위해 데이터셋의 커서을 복사한다.
  CDSet9.CloneCursor(DataSet,False);

  //상위계정으로 이동.
  if TreeView1.Selected.Level > 0 then
    CDSet9.Locate('ACCT_CD', VarArrayOf([PAcctNode(TreeView1.Selected.Parent.Data)^.ACCT_CD])[0],[])
  else begin
    MessageDlgTimer('최상위계정에는 입력할 수 없습니다.');
    TreeView1.Items.Delete(TreeView1.Selected);
  end;

  //상위계정의 자료구조를 복사한다.
  with DataSet do
  begin
    Append;
    //상위계정을 세팅.
    FieldByName('SUP_ACCT_CD').Value  := CDSet9.FieldByName('ACCT_CD').Value;
    //레벨을 세팅. 레벨 := 상위레벨 + 1;
    FieldByName('LEVL').Value         := CDSet9.FieldByName('LEVL').AsInteger + 1;
    //입력게정,미정산계정여부, 하위계정이 없으므로 입력계정으로 세팅.
    FieldByName('IN_ACCT_YN').Value   := 'Y';
    FieldByName('NOFX_ACCT_YN').Value := 'N';
    //대차대조표,손익계산서,현금흐름표에 관한 정보는 상위계정과 같게 세팅
    FieldByName('BS_YN').Value        := CDSet9.FieldByName('BS_YN').Value;
    FieldByName('PL_YN').Value        := CDSet9.FieldByName('PL_YN').Value;
    FieldByName('CFLOW_YN').Value     := CDSet9.FieldByName('CFLOW_YN').Value;
    FieldByName('TB_YN').Value        := CDSet9.FieldByName('TB_YN').Value;

    //계정정보를 세팅한다. ACCT_BLN,ACCT1,ACCT2,ACCT3,ACCT4,...
    for i:=1 to CDSet9.FieldByName('LEVL').Value + 1 do begin
      Fields[i].Value := CDSet9.Fields[i].Value;
    end;

    //LEVL+1까지 Assign한 상태. i의 값은 LEVL+2의 값이 된다.
    iIndex := TreeView1.Selected.Index;

    //자기 앞의 계정으로 커서를 이동. 계정을 무효화하는 경우에는 어떻게 하나?
    if iIndex > 0 then begin
      CDSet9.Locate('ACCT_CD', VarArrayOf([PAcctNode(TreeView1.Selected.Parent.Item[iIndex-1].Data)^.ACCT_CD])[0],[]);
      Fields[i].Value := CDSet9.Fields[i].Value + 1;
    end
    else Fields[i].Value := 1;

    //하위값을 세팅
    i := i + 1;
    if i < 7 then begin
      for j:= i to 6 do Fields[j].Value := 0;
    end;
  end;
end;

//계정명칭을 입력하고 EditBox에서 벗어날때.
procedure TGC9000S.DBEdit2Exit(Sender: TObject);
begin
  if (CDSet1.State = dsInsert) then begin
    if CDSet9.Locate('ACCT_NM',VarArrayOf([DBEdit2.Text])[0],[]) then
    begin
      MessageDlgTimer('같은 계정명칭이 존재합니다.');
      CDSet1.FieldByName('ACCT_NM').Value:= '';
      DBEdit2.SetFocus;
      Exit;
    end;
  end;
  TreeView1.Selected.Text := DBEdit1.Text + ' '+ DBEdit2.Text;
end;

//계정코드를 입력하고 EditBox에서 벗어날 때.
procedure TGC9000S.DBEdit1Exit(Sender: TObject);
begin
  if (CDSet1.State = dsInsert) then begin
    if CDSet9.Locate('ACCT_CD',VarArrayOf([DBEdit1.Text])[0],[]) then begin
      MessageDlgTimer('같은 계정코드가 존재합니다.');
      CDSet1.FieldByName('ACCT_CD').Value:= '';
      DBEdit1.SetFocus;
      Exit;
    end;
  end;

  if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
    PAcctNode(TreeView1.Selected.Data)^.ACCT_CD := DBEdit1.Text;
end;

// 닫기
procedure TGC9000S.BitBtnEndClick(Sender: TObject);
begin
  Close;
end;

// 입력계정여부 클릭시
procedure TGC9000S.DBCheckBox1Click(Sender: TObject);
begin
  if TreeView1.Tag > 0 then begin
    if (TreeView1.Selected.Count > 0) then begin
      if DBCheckBox1.Checked then begin
        MessageDlgTimer('하위계정이 존재합니다.');
        DBCheckBox1.Checked := False;
      end;
    end
    else DBCheckBox1.Checked := True;
  end;
end;

// 취소
procedure TGC9000S.BitBtnUndClick(Sender: TObject);
begin
  if CDSet1.ChangeCount > 0 then CDSet1.CancelUpdates;
end;

// 삭제
procedure TGC9000S.BitBtnDelClick(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    if TreeView1.Selected.HasChildren then
    begin
      MessageDlgTimer('하위게정이 존재합니다. 하위계정을 먼저 삭제하십시요.');
      Exit;
    end;
    CDSet1.Delete;
    TreeView1.Items.Delete(TreeView1.Selected);
  end;
end;

// 화면닫기
procedure TGC9000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

// 엔터키 이벤트
procedure TGC9000S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
end;

// Back Key Down
procedure TGC9000S.BackKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_Back) or (Key = VK_Delete) then TDBLookupComboBox(Sender).KeyValue := '';
end;

end.



