//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// Program Name :
//
// Description  :
//
// Comp Function: bbt_Sel -
//
// Global Var   :
//
// Notation     :
//
// Creation     : 1999.03.14
//
// Modify       :
//
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

unit GDA009T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
   StdCtrls, ExtCtrls, Buttons, Db,    Mask,
   DBCtrls, Grids, DBGridEH, ComCtrls, Menus, ImgList, DBGrids;

const
   IMG_NODE_ROOT = 0;
   IMG_NODE_CLOSED = 1;
   IMG_NODE_OPEN = 2;
   IMG_NODE_END = 3;

type
  TGDA009S = class(TForm)
    EP1: TEnteraProvider;
    CDSet1: TClientDataSet;
    DS1: TDataSource;
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    bbt_New: TBitBtn;
    bbt_Sav: TBitBtn;
    bbt_Del: TBitBtn;
    bbt_End: TBitBtn;
    EPCostChk: TEnteraProvider;
    CDSetCostChk: TClientDataSet;
    CDSetChk: TClientDataSet;
    StringField1: TStringField;
    EP2: TEnteraProvider;
    CDSetCost: TClientDataSet;
    CDSetCostLEVEL: TStringField;
    CDSetCostCOST_UNT: TStringField;
    CDSetCostCOST_UNT_NM: TStringField;
    EPCost: TEnteraProvider;
    EP3: TEnteraProvider;
    EP4: TEnteraProvider;
    CDSet1EMP_NO: TStringField;
    CDSet1EMP_NM: TStringField;
    CDSet1COST_UNT: TStringField;
    CDSet1COST_UNT_NM: TStringField;
    CDSet1COST_LEVEL: TStringField;
    CDSet1AUTHORITY: TStringField;
    CDSet1PASSWD: TStringField;
    TreeRep: TTreeView;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    Panel5: TPanel;
    Panel2: TPanel;
    RG: TRadioGroup;
    cbx1: TCheckBox;
    bbt_Sel: TBitBtn;
    Ed_emp_nm: TEdit;
    Ed_emp_no: TEdit;
    Bevel1: TBevel;
    ed_Cost_Nm: TEdit;
    dbgd1: TDBGrid;
    EPInsa: TEnteraProvider;
    CDSetInsa: TClientDataSet;
    CDSetInsaNM: TStringField;
    CDSetInsaDEPT_CD: TStringField;
    CDSetInsaDEPT_NM: TStringField;
    EPInsaB: TEnteraProvider;
    CDSetInsaB: TClientDataSet;
    CDSetInsaBNM: TStringField;
    CDSetInsaBDEPT_CD: TStringField;
    CDSetInsaBDEPT_NM: TStringField;
    CDSet1Lu_Cost_Nm: TStringField;
    procedure BitBtnSelClick(Sender: TObject);
    procedure BitBtnDelClick(Sender: TObject);
    procedure BitBtnSavClick(Sender: TObject);
    procedure BitBtnEndClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Image1DblClick(Sender: TObject);
    procedure ed_cost_unt_nmKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure bbt_NewClick(Sender: TObject);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure CDSet1AfterPost(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure ed_cost_unt_nmEnter(Sender: TObject);
    procedure Ed_emp_nmEnter(Sender: TObject);
    procedure Ed_emp_noEnter(Sender: TObject);
    procedure TreeRepClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure TreeRepCollapsing(Sender: TObject; Node: TTreeNode;
      var AllowCollapse: Boolean);
    procedure TreeRepCollapsed(Sender: TObject; Node: TTreeNode);
    procedure TreeRepGetSelectedIndex(Sender: TObject; Node: TTreeNode);
    procedure dbgd1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  type
    PRepTree = ^TRepTree;
    TRepTree = record
      RepCode: string;
  end;

var
   GDA009S: TGDA009S;
   RepTreePtr: PRepTree;

implementation

uses MainDMT, GDA016T, mUtils, GDA019T;

{$R *.DFM}

procedure TGDA009S.BitBtnSelClick(Sender: TObject);
begin
   CDSet1.Active := False;
   Screen.Cursor := crHourGlass;
   Case RG.ItemIndex of
      0: begin
            //부서명이 없을 경우 Error처리
            if  (ed_Cost_Nm.Text = '') then
            begin
               MessageDlgTimer('부서를 선택하세요!');
               TreeRep.SetFocus;
               Screen.Cursor := crDefault;
               Exit;
            end;
            // EnterKey 이벤트를 발생시킨다.
//            cKey := Char(vk_Return);
//            ed_cost_unt_nmKeyPress(Sender, cKey);

            if cbx1.Checked then
            begin// 하위부서포함 CheckBox1을 선택했을 경우
               CDSet1.ProviderName := 'EP2';
               EP2.SelectRPC.Params.ParamByName('iCost_Unt').Value
                  := PRepTree(TreeRep.Selected.Data)^.RepCode;
            end
            else
            begin// 하위부서포함 CheckBox1을 선택안했을 경우
               CDSet1.ProviderName := 'EP1';
               EP1.SelectRPC.Params.ParamByName('iCost_Unt').Value
                  := PRepTree(TreeRep.Selected.Data)^.RepCode;
            end;
         end;
      1: begin
            CDSet1.ProviderName := 'EP3';
            EP3.SelectRPC.Params.ParamByName('iEmp_Nm').Value
               := '%'+ ed_emp_nm.Text + '%';
         end;
      2: begin
            if (ed_emp_no.Text = '') then
            begin
               MessageDlgTimer('개인번호를 입력하세요!');
               ed_emp_no.SetFocus;
               Screen.Cursor := crDefault;
               Exit;
            end;
            CDSet1.ProviderName := 'EP4';
            EP4.SelectRPC.Params.ParamByName('iEmp_no').Value
               := ed_emp_no.Text;
         end;
   end;
   CDSet1.Active := True;
   CDSet1.IndexFieldNames := 'EMP_NO';

   if CDSet1.Active then
   begin
      CDSetChk.Data := CDSet1.Data;
      CDSetChk.IndexFieldNames := 'EMP_NO';
   end;
   Screen.Cursor := crDefault;
   // 사용자가 없을경우
   if CDSet1.RecordCount < 0 Then
      case MessageDlg('사용자가 없습니다 등록하시겠습니까?', mtConfirmation,
             [mbYes, mbNo], 0) of
         mrYes : CDSet1.Append;
         mrNo  : Exit;
      end;
end;

procedure TGDA009S.BitBtnDelClick(Sender: TObject);
begin
   if (CDSet1.Active) and (CDSet1.RecordCount > 0) then
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,
                      [mbYes, mbNo, mbCancel], 0) of
         mrYes : begin
//                    CDSetChk.FindKey([CDSet1.FieldByName('EMP_NO').AsString]);
                    CDSet1.Delete;
                    CDSet1.ApplyUpdates(0);
                    CDSetChk.Data := CDSet1.Data;
                    StatusBar1.SimpleText := '삭제되었습니다!';
                 end;
         mrCancel : Exit;
      end;
end;

procedure TGDA009S.BitBtnSavClick(Sender: TObject);
begin
   if CDSet1.Active then //State in [dsInsert, dsEdit]  then
   begin
      CDSet1.ApplyUpdates(0);
      StatusBar1.SimpleText := '변경되었습니다!';
   end;
end;

procedure TGDA009S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGDA009S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GDA009S := nil;
   Action := caFree;
end;

procedure TGDA009S.Image1DblClick(Sender: TObject);
begin
{@@@###   if GDA014S = nil then
   begin
      Application.CreateForm(TGDA014S,GDA014S);
   end else
      GDA014S.BringToFront;
}
end;

procedure TGDA009S.ed_cost_unt_nmKeyPress(Sender: TObject; var Key: Char);
begin
{   if Key = #13 then
   begin
      CDSetCost.FindNearest([ed_cost_unt_nm.Text]);
      if ed_cost_unt_nm.Text <> CDSetCost.FieldByName('COST_UNT_NM').Value then
         ed_cost_unt_nm.Text := CDSetCost.FieldByName('COST_UNT_NM').Value;
   end;  }
end;

procedure TGDA009S.FormShow(Sender: TObject);
var
   iCount, i, iLevel : integer;
begin
{   CDSetCost.Active := False;
   CDSetCost.Active := True;
   CDSetCost.IndexFieldNames := 'COST_UNT_NM';
}
{   Screen.Cursor := crHourGlass;
   with MainDM do
   begin
      if not CDSetRepName.Active then
      begin
        CDSetRepName.Active := False;
        EPRepName.SelectRPC.Params.ParamByName('iCost_Unt').Value
          := G_COST_UNT;  //최상위부서
        CDSetRepName.Active := True;
      end;
      CDSetRepName.First;
      iCount := CDSetRepName.RecordCount;
      //최상위부서 노드를 붙이는 작업.
      if iCount > 0 then
      begin
         //새로운 노드를 생성.
         New(RepTreePtr);
         RepTreePtr^.RepCode := CDSetRepName.FieldByName('Cost_Unt').Value;
         //붙이는 작업.
         TreeRep.Items.AddObject(nil, CDSetRepName.FieldByName('Cost_Unt_nm').Value, RepTreePtr);
         //붙인 후의 작업. - 트리의 Depth를 파악하기 위해 설정. 1로 세팅된다.
         iLevel := CDSetRepName.FieldByName('LEVEL').Value;
         TreeRep.Selected := TreeRep.Items[TreeRep.Items.Count-1];
         CDSetRepName.Next;
      end;
   end;
   if GDA016S = nil then
      Application.CreateForm(TGDA016S, GDA016S);
   GDA016S.Visible := True;
   GDA016S.BringToFront;
   sysDelay(1);
   GDA016S.PgBar1.Max := iCount;
   GDA016S.PgBar1.Position := 1;
   with MainDM.CDSetRepName do
   while not Eof do
   begin
      //새로운 노드를 생성. - 붙이기 전의 작업.
      New(RepTreePtr);
      RepTreePtr^.RepCode := FieldByName('Cost_Unt').Value;
      //노드를 붙이기 위한 작업
      if ilevel = FieldByName('LEVEL').Value then
         TreeRep.Items.AddObject(TreeRep.Selected, FieldByName('Cost_Unt_nm').Value, RepTreePtr)
      else
      begin
         //작을 경우
         if ilevel < FieldByName('LEVEL').Value then
         begin
            TreeRep.Items[TreeRep.Items.Count-1].ImageIndex := 0;  // <<--추가
            TreeRep.Items.AddChildObject(TreeRep.Selected, FieldByName('Cost_Unt_nm').Value , RepTreePtr)
         end
         else
         //클 경우
         begin
           //Parent로 이동한다.
           for i:=1 to (iLevel - FieldByName('LEVEL').Value) do
           begin
             TreeRep.Selected := TreeRep.Selected.Parent;
             TreeRep.Selected.Expanded := False;
           end;
           TreeRep.Items.AddObject(TreeRep.Selected, FieldByName('Cost_Unt_nm').Value, RepTreePtr);
         end;
      end;
      //붙인 후의 작업.
      iLevel := FieldByName('LEVEL').Value;//레벨의 변경.
      TreeRep.Selected := TreeRep.Items[TreeRep.Items.Count-1];//Tree의 Selected노드 변경.

      TreeRep.Items[TreeRep.Items.Count-1].ImageIndex := 1;  // <<--추가
      Next;//커서를 변경.
      GDA016S.PgBar1.Position := GDA016S.PgBar1.Position + 1;
   end;

   for i:=1 to (iLevel - 1) do
   begin
      TreeRep.Selected := TreeRep.Selected.Parent;
      TreeRep.Selected.Expanded := False;
   end;

   TreeRep.Selected.Expanded := True;
   Screen.Cursor := crDefault;
   ed_Cost_Nm.Text := TreeRep.Selected.Text;
   GDA016S.PgBar1.Position := 1;
   GDA016S.Close;  }
   Screen.Cursor := crHourGlass;
   if GDA019S = nil then
   begin
     Application.CreateForm(TGDA019S, GDA019S);
     GDA019S.Visible := False;
   end;
   TreeRep.Items := GDA019S.TreeRep.Items;
   Screen.Cursor := crDefault;
end;


procedure TGDA009S.bbt_NewClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Insert; // Append;
end;

procedure TGDA009S.CDSet1AfterInsert(DataSet: TDataSet);
begin
   //신규추가시 Default값 설정.
   dbgd1.Fields[4].Text := 'E';
end;

procedure TGDA009S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   dbgd1.Columns[0].ReadOnly := False;
   //신규추가시 포커스를 개인번호로 준다.
   CDSet1.FieldByName('EMP_NO').FocusControl;
end;

procedure TGDA009S.CDSet1AfterPost(DataSet: TDataSet);
begin
   CDSetChk.Data := CDSet1.Data;
   dbgd1.Columns[0].ReadOnly := True;

end;

procedure TGDA009S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet1.Modified then
      case MessageDlg('변경내용을 저장하시겠습니까?',
                       mtConfirmation,[mbYes,mbNo,mbCancel],0) of
        mrYes : CDSet1.ApplyUpdates(0);
        mrCancel : CanClose := False;
      end;
end;

procedure TGDA009S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
   begin
      if CDSet1.FieldByName('EMP_NO').Value = null then
      begin
         MessageDlgTimer('OCS:<안내> 개인번호를 입력하세요!');
         Abort;
         CDSet1.FieldByName('EMP_NO').FocusControl;
         Exit;
      end;
      if CDSetChk.FindKey([CDSet1.FieldByName('EMP_NO').AsString]) then
      begin
         // 개인번호가 존재하면 작업한 내용을 삭제한다.
         MessageDlgTimer('OCS:<안내> 이미등록된 사용자가 있습니다!');
         Abort;
         CDSet1.FieldByName('EMP_NO').FocusControl;
         Exit;
      end;
   end;
   //수정또는 신규입력시 공란을 check한다.
   if (CDSet1.FieldByName('EMP_NM').Value = null)      OR
      (CDSet1.FieldByName('EMP_NM').Value = null)      OR
      (CDSet1.FieldByName('COST_UNT').Value = null)    OR
      (CDSet1.FieldByName('COST_UNT_NM').Value = null) Then
   begin
      MessageDlgTimer('OCS:<안내> 빈란이 있으면 저장되지 않습니다!');
      Abort;
      Exit;
   end;
{부서수준 없어졌슴
   if (CDSet1.FieldByName('COST_LEVEL').Value  <> 'A') and
      (CDSet1.FieldByName('COST_LEVEL').Value <> 'C')  then
   begin
      MessageDlgTimer('OCS:<안내> 부서수준설정이 잘못되었습니다!');
      Abort;
      CDSet1.FieldByName('COST_LEVEL').FocusControl;
      Exit;
   end;
}
   if (CDSet1.FieldByName('AUTHORITY').Value <> 'E') and
      (CDSet1.FieldByName('AUTHORITY').Value <> 'D') and
      (CDSet1.FieldByName('AUTHORITY').Value <> 'S') then
   begin
      MessageDlgTimer('OCS:<안내> 권한설정이 잘못되었습니다!');
      Abort;
      CDSet1.FieldByName('COST_LEVEL').FocusControl;
      Exit;
   end;
   if CDSet1.State = dsInsert then
      CDSet1.FieldByName('PASSWD').Value
         :=  CDSet1.FieldByName('EMP_NO').Value ;

end;

procedure TGDA009S.ed_cost_unt_nmEnter(Sender: TObject);
begin
   RG.ItemIndex := 0;
end;

procedure TGDA009S.Ed_emp_nmEnter(Sender: TObject);
begin
   RG.ItemIndex := 1;
end;

procedure TGDA009S.Ed_emp_noEnter(Sender: TObject);
begin
   RG.ItemIndex := 2;
end;

procedure TGDA009S.TreeRepClick(Sender: TObject);
begin
   ed_Cost_Nm.Text := TreeRep.Selected.Text;
   RG.ItemIndex := 0;
   if CDSet1.State = dsInsert then
   begin
     CDSet1.FieldByName('COST_UNT').Value
       := PRepTree(TreeRep.Selected.Data)^.RepCode;
     CDSet1.FieldByName('COST_UNT_NM').Value
       := TreeRep.Selected.Text;

   end;
end;

procedure TGDA009S.N2Click(Sender: TObject);
begin
   bbt_New.Click;
end;

procedure TGDA009S.N3Click(Sender: TObject);
begin
   bbt_Sav.Click;
end;

procedure TGDA009S.N4Click(Sender: TObject);
begin
   bbt_Del.Click;
end;

procedure TGDA009S.N1Click(Sender: TObject);
begin
   bbt_Sel.Click;
end;

procedure TGDA009S.N6Click(Sender: TObject);
begin
   bbt_End.Click;
end;

procedure TGDA009S.TreeRepCollapsing(Sender: TObject; Node: TTreeNode;
  var AllowCollapse: Boolean);
begin
   Screen.Cursor := crDefault;
end;

procedure TGDA009S.TreeRepCollapsed(Sender: TObject; Node: TTreeNode);
begin
   Screen.Cursor := crDefault;
end;

procedure TGDA009S.TreeRepGetSelectedIndex(Sender: TObject;
  Node: TTreeNode);
begin
   Node.SelectedIndex := Node.ImageIndex;
end;

procedure TGDA009S.dbgd1KeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and
     (CDSet1.State in [dsEdit, dsInsert]) and
     (dbgd1.SelectedField.FieldName = 'EMP_NO') then
  begin
    CDSet1.Post;
    // 빈란일 경우, 이름과 부서명도 지운다.
    if dbgd1.SelectedField.AsString = '' then
      with CDSet1 do
      begin
        Edit;
        FieldByName('EMP_NM').AsString := '';
        FieldByName('COST_UNT').AsString
          := '';
        Exit;
      end;

    // 인사테이블에서 관리자의 성명과 부서를 가져온다.
    CDSetInsa.Close;
    EPInsa.SelectRPC.Params.ParamByName('iID').Value
      := dbgd1.SelectedField.AsString;
    CDSetInsa.Open;
    if CDSetInsa.RecordCount > 0 then
       with CDSet1 do
       begin
          Edit;
          FieldByName('EMP_NM').AsString := CDSetInsa.FieldByName('NM').AsString;
          FieldByName('COST_UNT').AsString
             := CDSetInsa.FieldByName('DEPT_CD').AsString;
       end
    else
    begin
       // 인사B테이블에서 관리자의 성명과 부서를 가져온다.
       CDSetInsaB.Close;
       EPInsaB.SelectRPC.Params.ParamByName('iID').Value
         := dbgd1.SelectedField.AsString;
       CDSetInsaB.Open;
       if CDSetInsaB.RecordCount > 0 then
          with CDSet1 do
          begin
             Edit;
             FieldByName('EMP_NM').AsString := CDSetInsaB.FieldByName('NM').AsString;
             FieldByName('COST_UNT').AsString
                := CDSetInsaB.FieldByName('DEPT_CD').AsString;
          end
       else
       begin
          // 해당사번의 개인이 존재하지 않는다면 관리자번호를 지운다.
          MessageDlg('존재하지 않는 개인번호입니다.' + #13 + '개인번호를 확인하세요',
                      mtWarning, [mbYes], 0);
          CDSet1.RevertRecord;
       end;
    end; //else end
  end; // if end
end;

end.

