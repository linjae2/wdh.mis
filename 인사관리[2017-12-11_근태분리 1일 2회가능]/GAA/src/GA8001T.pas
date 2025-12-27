//------------------------------------------------------------------------------
// 프로그램명 : 직종/직급별/부서별 정원등록관리(GA8001S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA8001T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, Mask, DBCtrls, StdCtrls, ComCtrls, ExtCtrls, Buttons,
  Db, DBClient, Provider, EntProv, DBGrids, ImgList, eprovider, endbclient,
  Variants, ADODB;

type
  TGA8001S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    Panel2: TPanel;
    tv_List: TTreeView;
    Panel3: TPanel;
    Splitter1: TSplitter;
    Panel4: TPanel;
    Panel5: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    dtp_Date: TDateTimePicker;
    dbe_DTE: TDBEdit;
    Label4: TLabel;
    DS3: TDataSource;
    dblkcb_COST: TDBLookupComboBox;
    GroupBox1: TGroupBox;
    Label10: TLabel;
    ed_JobType: TEdit;
    Label11: TLabel;
    ed_POSRK: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    EP1: TEnteraProvider;
    DS1: TDataSource;
    DS2: TDataSource;
    EP2: TEnteraProvider;
    Label7: TLabel;
    Label8: TLabel;
    ed_Nusuck: TEdit;
    imgList: TImageList;
    dbe_CAPA: TDBEdit;
    cbb_Dept: TComboBox;
    Panel9: TPanel;
    DBGrid1: TDBGrid;
    EP3: TEnteraProvider;
    EP4: TEnteraProvider;
    DS4: TDataSource;
    Panel8: TPanel;
    Label9: TLabel;
    dblkcb_DEPT: TDBLookupComboBox;
    bbt_Clear: TBitBtn;
    Label13: TLabel;
    Panel6: TPanel;
    Panel7: TPanel;
    lb_Part: TListBox;
    pl_Wait: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    bbt_input: TBitBtn;
    dbe_CAPA1: TDBEdit;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet4: TADOQuery;
    CDSet3: TADOQuery;
    CDSet3DTE: TStringField;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3POSRK_CD: TStringField;
    CDSet3EDIT_ID: TStringField;
    CDSet3DEPT_CD: TStringField;
    CDSet3DEPT_LK: TStringField;
    CDSet3CalcSum: TIntegerField;
    CDSet1CAPASUM: TBCDField;
    CDSet1CNT: TIntegerField;
    CDSet4DEPT_CD: TStringField;
    CDSet4DEPT_NM: TStringField;
    CDSet3CAPA_CNT: TBCDField;
    CDSet2CAPASUM: TBCDField;
    CDSet2CNT: TIntegerField;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tv_ListClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet3AfterInsert(DataSet: TDataSet);
    procedure bbt_saveClick(Sender: TObject);
    procedure dtp_DateChange(Sender: TObject);
    procedure CDSet3BeforeInsert(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet4CalcFields(DataSet: TDataSet);
    procedure DS4DataChange(Sender: TObject; Field: TField);
    procedure tv_ListExpanded(Sender: TObject; Node: TTreeNode);
    procedure tv_ListCollapsed(Sender: TObject; Node: TTreeNode);
    procedure dblkcb_COSTEnter(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_deleteClick(Sender: TObject);
    procedure dblkcb_DEPTClick(Sender: TObject);
    procedure cbb_DeptClick(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure lb_PartClick(Sender: TObject);
  private
    sCnt,sDTE,sJobTypeCd,sPosrkCd : String;
    nCalc : Integer;
    st_DeptCd : TStringList;
    procedure prListQueryRet;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8001S: TGA8001S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}


procedure TGA8001S.FormCreate(Sender: TObject);
var
  MyTreeNode1, MyTreeNode2: TTreeNode;
begin
  nCalc := 0;

  st_DeptCd := TStringList.Create;

  //---------------------------------------------------------------------------
  // Description	: 공통부서테이블을 조회한다.(인사사용만)
  // Relational Table: CCDEPART        GAR_DTE is null AND GA_YN is not null
  //---------------------------------------------------------------------------
  With GADMCOS.CDSet099 do
  begin
    First;
    While Not Eof do
    begin
      cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
      st_DeptCd.Add(FieldByName('CCD').AsString);
      Next;
    end;
  end;

  //---------------------------------------------------------------------------
  // Description	: 직종 정현원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  //---------------------------------------------------------------------------
  // Description	: 직종/직급 정현원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  
  With CDSet1 do
  begin
    CDSet1.Parameters.ParamByName('IN_DATE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    Active := True;

    CDSet2.Parameters.ParamByName('IN_DATE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet2.Active := True;

    While Not Eof do
    begin
      MyTreeNode1 := tv_List.Items.Add(tv_List.Selected, FieldByName('CCD').AsString+'  '+
                                       FieldByName('CODNAME').AsString+'  ［ '+
                                       FieldByName('CAPASUM').AsString+'/'+
                                       FieldByName('CNT').AsString+' ］');
      MyTreeNode1.ImageIndex := 2;

      CDSet2.First;
      While Not CDSet2.Eof do
      begin
        tv_List.Items.AddChild(MyTreeNode1, CDSet2.FieldByName('POSRK_CD').AsString+'  '+
                                       CDSet2.FieldByName('NM').AsString+'  ［ '+
                                       CDSet2.FieldByName('CAPASUM').AsString+'/'+
                                       CDSet2.FieldByName('CNT').AsString+' ］');

        //tv_List.Items.AddChild(MyTreeNode1,CDSet2.FieldByName('POSRK_CD').AsString+'  '+
        //                       CDSet2.FieldByName('NM').AsString);
        CDSet2.Next;
      end;
      Next;
    end;
  end;

  dtp_Date.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  sJobTypeCd := '';
  sPosrkCd := '';

  prListQueryRet;
end;

procedure TGA8001S.bbt_closeClick(Sender: TObject);
begin
     GA8001S.Close;
end;

procedure TGA8001S.tv_ListClick(Sender: TObject);
var
  MyTreeNode,MyTreeNode1 : TTreeNode;
begin
  with CDSet3 do
    if ( State in [dsEdit, dsInsert] ) and
       ((Length(FieldByName('DTE').AsString) > 0) and
        (Length(FieldByName('DEPT_CD').AsString) > 0) and
        (Length(FieldByName('CAPA_CNT').AsString) > 0)) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes : Post;
        mrNo  : CancelUpdates;
    end;

  With tv_List do
  begin
    ed_Nusuck.Clear;
    cbb_Dept.Text := '';
    MyTreeNode := Selected;

    if (MyTreeNode.Level = 0) and (not MyTreeNode.HasChildren) then
    begin
      CDSet2.Active := False;
      dbe_CAPA.ReadOnly := True;
      dbe_DTE.ReadOnly := True;
      dtp_Date.Enabled := False;
      dbe_CAPA.Color := clBtnFace;
      dbe_DTE.Color := clBtnFace;

      ed_JobType.Text := Trim(Copy(MyTreeNode.Text,1,Pos('［',MyTreeNode.Text)));
      //ed_JobType.Text := Trim(Copy(MyTreeNode.Text,Pos('  ',MyTreeNode.Text)+1,Length(MyTreeNode.Text)));
      ed_POSRK.Clear;

      sJobTypeCd := '';
      sPosrkCd := '';

      CDSet3.Active := False;

      //prListQueryRet;

    end
    else if (MyTreeNode.Level = 0) and (MyTreeNode.HasChildren) then
    begin
      dbe_CAPA.ReadOnly := False;
      dbe_DTE.ReadOnly := False;
      dtp_Date.Enabled := True;
      dbe_CAPA.Color := clWindow;
      dbe_DTE.Color := clWindow;

      ed_JobType.Text := Trim(Copy(MyTreeNode.Text,1,Pos('［',MyTreeNode.Text)));
      //ed_JobType.Text := Trim(Copy(MyTreeNode.Text,Pos('  ',MyTreeNode.Text)+1,Length(MyTreeNode.Text)));
      ed_POSRK.Clear;

      {
      MyTreeNode1 := MyTreeNode.GetFirstChild;

      ed_JobType.Text := Copy(MyTreeNode.Text,Pos('  ',MyTreeNode.Text)+1,Length(MyTreeNode.Text));
      ed_POSRK.Text := Copy(MyTreeNode1.Text,Pos('  ',MyTreeNode1.Text)+1,Length(MyTreeNode1.Text));
      sJobTypeCd := Copy(MyTreeNode.Text,1,Pos('  ',MyTreeNode.Text)-1);
      sPosrkCd := Copy(MyTreeNode1.Text,1,Pos('  ',MyTreeNode1.Text)-1);

      sJobTypeCd := Copy(MyTreeNode.Text,1,Pos('  ',MyTreeNode.Text)-1);
      sPosrkCd := Copy(MyTreeNode1.Text,1,Pos('  ',MyTreeNode1.Text)-1);
      }

      sJobTypeCd := '';
      sPosrkCd := '';

      CDSet3.Active := False;

      //prListQueryRet;

    end
    else if (MyTreeNode.Level = 1) then
    begin
      dbe_CAPA.ReadOnly := False;
      dbe_DTE.ReadOnly := False;
      dtp_Date.Enabled := True;
      dbe_CAPA.Color := clWindow;
      dbe_DTE.Color := clWindow;

      MyTreeNode1 := MyTreeNode.Parent;
      ed_JobType.Text := Trim(Copy(MyTreeNode1.Text,1,Pos('［',MyTreeNode1.Text)));
      //ed_JobType.Text := Trim(Copy(MyTreeNode1.Text,Pos('  ',MyTreeNode1.Text)+1,Length(MyTreeNode1.Text)));
      ed_POSRK.Text := Trim(Copy(MyTreeNode.Text,1,Pos('［',MyTreeNode.Text)));
      //ed_POSRK.Text := Trim(Copy(MyTreeNode.Text,Pos('  ',MyTreeNode.Text)+1,Length(MyTreeNode.Text)));
      sJobTypeCd := Copy(MyTreeNode1.Text,1,Pos('  ',MyTreeNode1.Text)-1);
      sPosrkCd := Copy(MyTreeNode.Text,1,Pos('  ',MyTreeNode.Text)-1);

      prListQueryRet;
    end;
      //prListQueryRet;
  end;
end;

procedure TGA8001S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA8001S := nil;
   Action := caFree;
end;

procedure TGA8001S.prListQueryRet;
var
  n_Row,n_Error : Integer;
begin
  try
    Screen.Cursor := crSqlWait;
    
    try
      pl_Wait.Visible := True;

      sysDelay(1);

      //---------------------------------------------------------------------------
      // Description	: 직종,직급,부서별 정원테이블을 조회한다.
      // Relational Table: GACAPACT
      //---------------------------------------------------------------------------
      CDSet4.Active := False;
      CDSet4.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
      CDSet4.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
      CDSet4.Active := True;

      lb_Part.Clear;
      CDSet4.First;
      while not CDSet4.Eof do
      begin
        lb_Part.Items.Add(Format('%-100s',[CDSet4.FieldByName('DEPT_NM').AsString])+
                          CDSet4.FieldByName('DEPT_CD').AsString);
        CDSet4.Next;
      end;
      CDSet4.First;

      dblkcb_DEPT.KeyValue := CDSet4.FieldByName('DEPT_CD').AsString;
      dblkcb_COST.KeyValue := CDSet4.FieldByName('DEPT_CD').AsString;

      //---------------------------------------------------------------------------
      // Description	: 직종,직급,부서별 정원테이블을 조회한다.
      // Relational Table: GACAPACT
      //---------------------------------------------------------------------------
      CDSet3.Active := False;
      CDSet3.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
      CDSet3.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
      CDSet3.Parameters.ParamByName('IN_DEPT_CD').Value   := dblkcb_COST.KeyValue;
      CDSet3.Active := True;

      if not CDSet3.IsEmpty then
      begin
        if Length(CDSet3.FieldByName('DTE').AsString) > 0 then
          dtp_Date.Date := StrToDate(CDSet3.FieldByName('DTE').AsString);
      end;
    except
    end;

  finally
    pl_Wait.Visible := False;
    Screen.Cursor := crArrow;
  end;
end;

procedure TGA8001S.bbt_inputClick(Sender: TObject);
begin
  if Length(ed_JobType.Text) = 0 then
  begin
    MessageDlg('직종을 선택하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;

  if Length(ed_POSRK.Text) = 0 then
  begin
    MessageDlg('직급을 선택하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;

  if Length(dblkcb_COST.Text) = 0 then
  begin
    MessageDlg('부서를 선택하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;


  CDSet3.Insert;
  dbe_DTE.SetFocus;
end;

procedure TGA8001S.bbt_findClick(Sender: TObject);
begin
  if Length(ed_JobType.Text) = 0 then
  begin
    MessageDlg('직종을 선택하십시오.', mtWarning, [mbOk], 0);
    tv_List.SetFocus;
    Exit;
  end;

  if Length(ed_POSRK.Text) = 0 then
  begin
    MessageDlg('직급을 선택하십시오.', mtWarning, [mbOk], 0);
    tv_List.SetFocus;
    Exit;
  end;

  prListQueryRet;
end;

procedure TGA8001S.CDSet3AfterInsert(DataSet: TDataSet);
begin
  //---------------------------------------------------------------------------
  // Description	: 직종,직급,부서별 정원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  CDSet3.FieldByName('JOBTYPE_CD').AsString := sJobTypeCd;
  CDSet3.FieldByName('POSRK_CD').AsString   := sPosrkCd;
  CDSet3.FieldByName('DEPT_CD').AsString    := dblkcb_COST.KeyValue;
  CDSet3.FieldByName('EDIT_ID').AsString    := '11111';
end;

procedure TGA8001S.bbt_saveClick(Sender: TObject);
var
  i : Integer;
begin

  if Length(dblkcb_COST.Text) = 0 then
  begin
    MessageDlg('부서를 선택하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;

  if Length(dbe_CAPA.Text) = 0 then
  begin
    MessageDlg('정원을 입력하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;

  if Length(dbe_DTE.Text) = 0 then
  begin
    MessageDlg('적용일자를 입력하십시오.', mtWarning, [mbOk], 0);
    Exit;
  end;

  if Length(dbe_CAPA1.Text) > 0 then
  begin
    if nCalc > StrToInt(dbe_CAPA1.Text) then
    begin
      MessageDlg('정원을 초과하였습니다.', mtWarning, [mbOk], 0);
      Exit;
    end;
  end;

  With CDSet3 do
  begin
    if ( Modified ) or (State in [dsInsert, dsEdit]) then
    begin
      try
        Screen.Cursor := crSQLWait;
        try
          CDSet3.FieldByName('DTE').AsString       := DateToStr2(dtp_Date.Date);
          CDSet3.FieldByName('CAPA_CNT').AsInteger := StrToInt(dbe_CAPA.Text);
          Post;

          MessageDlg('저장 하였습니다.', mtInformation, [mbOk], 0);
          Refresh;

         except
         end;
      finally
        Screen.Cursor := crArrow;
      end;
    end;
  end;

  bbt_ClearClick(Sender);

  //---------------------------------------------------------------------------
  // Description	: 직종,직급,부서별 정원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  CDSet4.Active := False;
  CDSet4.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
  CDSet4.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
  CDSet4.Active := True;

  lb_Part.Clear;
  CDSet4.First;
  while not CDSet4.Eof do
  begin
    lb_Part.Items.Add(Format('%-100s',[CDSet4.FieldByName('DEPT_NM').AsString])+
                          CDSet4.FieldByName('DEPT_CD').AsString);
    CDSet4.Next;
  end;
  
  CDSet4.First;
  for i := 0 to lb_Part.Items.Count-1 do
  begin
    if Trim(Copy(lb_Part.Items[i],101,Length(lb_Part.Items[i]))) = dblkcb_COST.KeyValue then
    begin
      lb_Part.ItemIndex := i;
      Break;
    end;
  end;

  dblkcb_DEPT.KeyValue := dblkcb_COST.KeyValue;
end;

procedure TGA8001S.dtp_DateChange(Sender: TObject);
begin
  With CDSet3 do
  begin
    if IsEmpty then
    begin
      Insert;
      FieldByName('DTE').AsString := DateToStr2(dtp_Date.Date);
      Exit;
    end;

    if (State in [dsInsert,dsEdit]) then
    begin
      FieldByName('DTE').AsString := DateToStr2(dtp_Date.Date);
    end
    else
    begin
      Edit;
      FieldByName('DTE').AsString := DateToStr2(dtp_Date.Date);
    end;
  end;
end;

procedure TGA8001S.CDSet3BeforeInsert(DataSet: TDataSet);
begin
  if Length(ed_JobType.Text) = 0 then
  begin
    MessageDlg('직종을 선택하십시오.', mtWarning, [mbOk], 0);
    CDSet3.CancelUpdates;
    Exit;
  end;

  if Length(ed_POSRK.Text) = 0 then
  begin
    MessageDlg('직급을 선택하십시오.', mtWarning, [mbOk], 0);
    CDSet3.CancelUpdates;
    Exit;
  end;
end;

procedure TGA8001S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet3 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;
        mrCancel : CanClose := False;
    end;
end;

procedure TGA8001S.CDSet4CalcFields(DataSet: TDataSet);
begin
  nCalc := nCalc+CDSet3CAPA_CNT.AsInteger;
  CDSet3.FieldByName('CalcSum').AsInteger := nCalc;
  ed_Nusuck.Text := IntToStr(nCalc);
end;

procedure TGA8001S.DS4DataChange(Sender: TObject; Field: TField);
begin
  nCalc := 0;
end;

procedure TGA8001S.tv_ListExpanded(Sender: TObject; Node: TTreeNode);
begin
  Node.ImageIndex := 0;
end;

procedure TGA8001S.tv_ListCollapsed(Sender: TObject; Node: TTreeNode);
begin
  Node.ImageIndex := 2; 
end;

procedure TGA8001S.dblkcb_COSTEnter(Sender: TObject);
begin
  if (dblkcb_COST.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(dblkcb_COST.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  dblkcb_COST.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA8001S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;
  cbb_Dept.Visible := False;
  dblkcb_COST.Visible := True;
end;

procedure TGA8001S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
        dblkcb_DEPT.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
        dblkcb_DEPTClick(Sender);
        //prListQueryRet;
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA8001S.bbt_deleteClick(Sender: TObject);
var
  i : Integer;
begin
  if CDSet3.IsEmpty then
  begin
    MessageDlg('삭제할 내용이 없습니다.', mtWarning, [mbOk], 0);
    Exit;
  end;

  try
    CDSet3.Delete;

    //---------------------------------------------------------------------------
    // Description	: 직종,직급,부서별 정원테이블을 조회한다.
    // Relational Table: GACAPACT
    //---------------------------------------------------------------------------    
    if CDSet3.IsEmpty then
    begin
      CDSet4.Active := False;
      CDSet4.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
      CDSet4.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
      CDSet4.Active := True;

      lb_Part.Clear;
      while not CDSet4.Eof do
      begin
        lb_Part.Items.Add(Format('%-100s',[CDSet4.FieldByName('DEPT_NM').AsString])+
                              CDSet4.FieldByName('DEPT_CD').AsString);
        CDSet4.Next;
      end;

      CDSet4.First;
      for i := 0 to lb_Part.Items.Count-1 do
      begin
        if Trim(Copy(lb_Part.Items[i],101,Length(lb_Part.Items[i]))) = dblkcb_COST.KeyValue then
        begin
          lb_Part.ItemIndex := i;
          Break;
        end;
      end;

      dblkcb_DEPT.KeyValue := '';
      dblkcb_COST.KeyValue := '';
    end;
  finally
  end;
end;

procedure TGA8001S.dblkcb_DEPTClick(Sender: TObject);
var
  i : Integer;
begin
  dblkcb_COST.KeyValue := dblkcb_DEPT.KeyValue;

  //---------------------------------------------------------------------------
  // Description	: 직종,직급,부서별 정원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  CDSet3.Active := False;
  CDSet3.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
  CDSet3.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
  CDSet3.Parameters.ParamByName('IN_DEPT_CD').Value    := dblkcb_COST.KeyValue;
  CDSet3.Active := True;

  if not CDSet3.IsEmpty then
  begin
    if Length(CDSet3.FieldByName('DTE').AsString) > 0 then
      dtp_Date.Date := StrToDate(CDSet3.FieldByName('DTE').AsString);
  end;

  lb_Part.ItemIndex := -1;
  for i := 0 to lb_Part.Items.Count-1 do
  begin
    if Trim(Copy(lb_Part.Items[i],101,Length(lb_Part.Items[i]))) = dblkcb_COST.KeyValue then
    begin
      lb_Part.ItemIndex := i;
      Break;
    end;
  end;
end;

procedure TGA8001S.cbb_DeptClick(Sender: TObject);
begin
  if (cbb_Dept.ItemIndex >= 0) then
  begin
    dblkcb_COST.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
    dblkcb_DEPT.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
    dblkcb_DEPTClick(Sender);
  end;
end;

procedure TGA8001S.bbt_ClearClick(Sender: TObject);
begin
  cbb_Dept.Text := '';
  dblkcb_COST.KeyValue := '';

  //---------------------------------------------------------------------------
  // Description	: 직종,직급,부서별 정원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  CDSet3.Active := False;
  CDSet3.Parameters.ParamByName('IN_JOBTYPE_CD').Value := '';
  CDSet3.Parameters.ParamByName('IN_POSRK_CD').Value   := '';
  CDSet3.Active := True;

end;

procedure TGA8001S.lb_PartClick(Sender: TObject);
begin
  dblkcb_DEPT.KeyValue := Trim(Copy(lb_Part.Items[lb_Part.ItemIndex],101,Length(lb_Part.Items[lb_Part.ItemIndex])));
  dblkcb_DEPTClick(Sender);
end;

end.
