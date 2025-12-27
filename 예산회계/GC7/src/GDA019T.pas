
unit GDA019T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, ComCtrls,
   ImgList , Db      , StdCtrls, Buttons  , ADODB   ,
   ExtCtrls;

type
   TGDA019S = class(TForm)
      ImageList1 : TImageList;
      CDSetRepNameTr : TADOQuery;
      Panel1 : TPanel;
      TreeRep : TTreeView;
      pl_command : TPanel;
      Label1 : TLabel;
      Edit1 : TEdit;
      ed_dept : TEdit;
      BitBtn3 : TBitBtn;
      BitBtn1 : TBitBtn;
      BitBtn2 : TBitBtn;
      bbtnFind : TBitBtn;
      BitBtn5 : TBitBtn;
      Button1 : TButton;
      bbtnNext : TBitBtn;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn1Click(Sender : TObject);
      procedure TreeRepClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure bbtnSearchClick(Sender : TObject);
      procedure BitBtn5Click(Sender : TObject);
      procedure SearchKeyWord(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbtnFindClick(Sender : TObject);
   private
      { Private declarations }
      function FindNode(APreNode : TTreeNode) : TTreeNode;
   public
      { Public declarations }
   end;

type
   // 트리구조생성
   PDeptNode = ^TDeptNode;
   TDeptNode = record
      Dept_CD : string;
      NEW_CD  : string;
      LEVL    : Integer;

   end;

var
   GDA019S : TGDA019S;
implementation

uses mUtils, GCCommon, GC7DMT;

{$R *.DFM}
procedure TGDA019S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action  := CaFree;
   GDA019S := nil;
end;

procedure TGDA019S.BitBtn1Click(Sender : TObject);
var
   DeptNodePtr : PDeptNode;
begin

   // Tree에 있는 자료를 모두 Clear
   TreeRep.Items.Clear;
   // 부서코드 조회
   with CDSetRepNameTr do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.DEPT_CD DEPT_CD, A.DEPT_NM DEPT_NM, ISNULL(CONVERT(VARCHAR(10), A.DEPT_LEVEL), ''0'')  DEPT_LEVEL FROM CCDEPART A, CCDEPART_CON B ');
      Sql.Add(' WHERE A.DEPT_CD = B.DEPT_CD      ');
      Sql.Add('--   AND A.DEPT_LEVEL IS NOT NULL ');
      Sql.Add(' ORDER BY A.SEQ1, B.FUL_DEPT_CD   ');
      Close;
      Open;
   end;
   CDSetRepNameTr.Active := True;

   CDSetRepNameTr.First;
   with TreeRep do
   begin
      //새로운 노드를 생성
      New(DeptNodePtr);
      DeptNodePtr^.Dept_CD := CDSetRepNameTr.FieldByName('Dept_CD').Value;
      DeptNodePtr^.LEVL    := CDSetRepNameTr.FieldByName('DEPT_LEVEL').Value;

      //노드를 붙이고 선택된 노드를 변경
      Selected := Items.AddObject(nil, CDSetRepNameTr.FieldByName('Dept_CD').Value + ' ' +
                                       CDSetRepNameTr.FieldByName('Dept_NM').Value, DeptNodePtr);

      //다음번 레코드로 이동
      CDSetRepNameTr.Next;

      //트리뷰를 구성한다.
      while not CDSetRepNameTr.EOF do
      begin
         //새로운 노드를 생성
         New(DeptNodePtr);
         DeptNodePtr^.Dept_CD := CDSetRepNameTr.FieldByName('Dept_CD').Value;
         DeptNodePtr^.LEVL    := CDSetRepNameTr.FieldByName('DEPT_LEVEL').Value;

         //노드를 붙이고 선택된 노드를 변경
         if PDeptNode(Selected.Data)^.LEVL < CDSetRepNameTr.FieldByName('DEPT_LEVEL').Value then
         begin
            // 하위레벨에 노드추가
            Selected := Items.AddChildObject(Selected, CDSetRepNameTr.FieldByName('Dept_CD').Value + ' ' +
                                                       CDSetRepNameTr.FieldByName('Dept_NM').Value, DeptNodePtr)
         end
         else
         begin
            //같은 레벨과 상위노드의 처리.
            while not (PDeptNode(Selected.Data)^.LEVL = CDSetRepNameTr.FieldByName('DEPT_LEVEL').Value) do
            begin
               Selected := Selected.Parent;
               Selected.Expanded := False;
            end;
            Selected := Items.AddObject(Selected, CDSetRepNameTr.FieldByName('Dept_CD').Value + ' ' +
                                                  CDSetRepNameTr.FieldByName('Dept_NM').Value, DeptNodePtr)
         end;

         CDSetRepNameTr.Next;
      end;

      // 트리완성후 트리구조를 닫는다. (최초계정단계만 보이도록 하는 루틴)
      while not (TreeRep.Selected.Level = 0) do
      begin
         Selected := Selected.Parent;
         Selected.Expanded := False;
      end;

      // 제일위의 노드를 선택되게 한다.
      TreeRep.Selected := TreeRep.TopItem;
      CDSetRepNameTr.First;

      // 최초트리 구성을 완료한 후 Tag를 변경한다.
      Tag := 1;
   end;
   CDSetRepNameTr.EnableControls;

   // 소트가 가능한지 테스트해보자.
   TreeRep.AlphaSort;

end;

procedure TGDA019S.TreeRepClick(Sender : TObject);
begin
   edit1.Text := PDeptNode(TreeRep.Selected.Data)^.Dept_CD;
end;

procedure TGDA019S.FormShow(Sender : TObject);
begin
   BitBtn1Click(Sender);
end;

procedure TGDA019S.BitBtn3Click(Sender : TObject);
begin
   pl_command.Visible := false;
   try
      Self.Refresh;
      Self.Print;
   finally
      pl_command.Visible := True;
   end;
end;

procedure TGDA019S.bbtnSearchClick(Sender : TObject);
var
   RetNode : TTreeNode;
begin

   screen.Cursor := crHourGlass;
   try
      TreeRep.FullExpand;

      if not Assigned(TreeRep.Selected) then
         TreeRep.Selected := TreeRep.Items.Item[0];

      RetNode := FindNode(TreeRep.Selected);

      if Assigned(RetNode) then
         TreeRep.Selected := RetNode
      else
         MessageDlgTimer('더이상 일치하는 자료가 없습니다.');

      if Assigned(TreeRep.Selected) then
         TreeRep.Selected.Expand(True);
   finally
      screen.Cursor := crDefault;
   end;

end;

function TGDA019S.FindNode(APreNode : TTreeNode) : TTreeNode;
var
   Node : TTreeNode;
begin
   Result := nil;
   Node := APreNode.GetNextVisible;
   while Assigned(Node) do
   begin
      if SameText(PDeptNode(node.Data)^.Dept_CD, Trim(ed_dept.Text)) or
         (pos(Trim(ed_dept.Text), node.Text) > 0) then
      begin
         self.Edit1.Text := PDeptNode(node.Data)^.Dept_CD;

         Result := Node;
         Break;
      end;

      Node := Node.GetNextVisible;
   end;
end;

procedure TGDA019S.BitBtn5Click(Sender : TObject);
begin
   try
      TBitBtn(Sender).Tag := strToint(BoolTostr(not strToBool(inttostr(TBitBtn(Sender).Tag))));

      if strToBool(inttostr(TBitBtn(Sender).Tag)) then
         TreeRep.FullExpand
      else
         TreeRep.FullCollapse;
   except
   end;
end;

procedure TGDA019S.SearchKeyWord(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      self.bbtnFind.Click;
end;

procedure TGDA019S.bbtnFindClick(Sender : TObject);
var
   RetNode : TTreeNode;
begin
   screen.Cursor := crHourGlass;
   try
      TreeRep.FullExpand;

      TreeRep.Selected := TreeRep.Items.Item[0];

      RetNode := FindNode(TreeRep.Selected);

      if Assigned(RetNode) then
         TreeRep.Selected := RetNode
      else
         MessageDlgTimer('원하는 자료를 찾을 수 없습니다.');

      if Assigned(TreeRep.Selected) then
         TreeRep.Selected.Expand(True);
   finally
      screen.Cursor := crDefault;
   end;

end;

end.
