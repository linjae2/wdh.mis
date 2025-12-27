//------------------------------------------------------------------------------
// 프로그램명 : 직종/직급별 정원등록관리(GA8000S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA8000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, Mask, Grids, DBGrids, ComCtrls, Buttons, ExtCtrls,
  DBGridEH, DBCtrls, Db, DBClient, Provider, EntProv, NumEdit, ImgList,
  endbclient, eprovider, ADODB;

type
  TGA8000S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    Panel2: TPanel;
    bbt_find: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    tv_List: TTreeView;
    Panel3: TPanel;
    Splitter1: TSplitter;
    Panel4: TPanel;
    Panel5: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label2: TLabel;
    ed_JobType: TEdit;
    ed_POSRK: TEdit;
    dbe_CAPA: TDBEdit;
    Label1: TLabel;
    EP1: TEnteraProvider;
    DS1: TDataSource;
    EP2: TEnteraProvider;
    DS2: TDataSource;
    EP3: TEnteraProvider;
    DS3: TDataSource;
    Label3: TLabel;
    dtp_Date: TDateTimePicker;
    dbe_DTE: TDBEdit;
    imgList: TImageList;
    Panel6: TPanel;
    Panel10: TPanel;
    DBGrid3: TDBGrid;
    pl_Wait: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    bbt_input: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1CNT: TIntegerField;
    CDSet2: TADOQuery;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2CNT: TIntegerField;
    CDSet3: TADOQuery;
    CDSet3DTE: TStringField;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3POSRK_CD: TStringField;
    CDSet3EDIT_ID: TStringField;
    CDSet3CAPA_CNT: TBCDField;
    CDSet1CAPASUM: TBCDField;
    CDSet2CAPASUM: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tv_ListClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet3AfterInsert(DataSet: TDataSet);
    procedure bbt_saveClick(Sender: TObject);
    procedure dtp_DateChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure tv_ListExpanded(Sender: TObject; Node: TTreeNode);
    procedure tv_ListCollapsed(Sender: TObject; Node: TTreeNode);
    procedure bbt_deleteClick(Sender: TObject);
    procedure CDSet3BeforeInsert(DataSet: TDataSet);
  private
    sCnt,sDTE,sJobTypeCd,sPosrkCd : String;
    procedure prListQueryRet;
    procedure RefreshTree;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8000S: TGA8000S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA8000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8000S := nil;
   Action := caFree;
end;

procedure TGA8000S.bbt_closeClick(Sender: TObject);
begin
   GA8000S.Close;
end;

procedure TGA8000S.FormCreate(Sender: TObject);
var
  MyTreeNode1, MyTreeNode2: TTreeNode;
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  
  //---------------------------------------------------------------------------
  // Description	: 직종 정현원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  //---------------------------------------------------------------------------
  // Description	: 직종/직급 정현원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  With CDSet1 do
  begin
    CDSet1.Parameters.ParamByName('IN_DATE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    Active := True;

    CDSet2.Parameters.ParamByName('IN_DATE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet2.Active := True;

    //Next;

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
        CDSet2.Next;
      end;
      Next;
    end;
  end;
  
  dtp_Date.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  sJobTypeCd := '';
  sPosrkCd := '';

  //tv_List.FullExpand;
  prListQueryRet;
end;

procedure TGA8000S.prListQueryRet;
var
  n_Row,n_Error : Integer;
begin
  Try
    pl_Wait.Visible := True;

    sysDelay(1);
    try
      Screen.Cursor := crSqlWait;

      //---------------------------------------------------------------------------
      // Description	: 직종,직급 정원테이블을 조회한다.
      // Relational Table: GACAPADT
      //---------------------------------------------------------------------------
      CDSet3.Active := False;
      CDSet3.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd; //;
      CDSet3.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd; //;
      CDSet3.Active := True;

      if not CDSet3.IsEmpty then
      begin
        if Length(CDSet3.FieldByName('DTE').AsString) > 0 then
          dtp_Date.Date := StrToDate2(CDSet3.FieldByName('DTE').AsString);
      end;
    except
    end;
    
  finally
    pl_Wait.Visible := False;
    Screen.Cursor := crArrow;
  end;
end;

procedure TGA8000S.RefreshTree;
var
  MyTreeNode1, MyTreeNode2: TTreeNode;
begin
  try
    With CDSet1 do
    begin
      Screen.Cursor := crSqlWait;
      pl_Wait.Visible := True;

      sysDelay(1);

      tv_List.Items.Clear;

      Active := False;
      CDSet2.Active := False;
      Active := True;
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
          CDSet2.Next;
        end;
        Next;
      end;
    end;

    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    dtp_Date.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

    //tv_List.FullExpand;
    prListQueryRet;

  finally
    Screen.Cursor := crDefault;
    pl_Wait.Visible := False;
  end;
end;

procedure TGA8000S.tv_ListClick(Sender: TObject);
var
  MyTreeNode,MyTreeNode1 : TTreeNode;
begin
  with CDSet3 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes : Post;
        mrNo  : CancelUpdates;
    end;

  With tv_List do
  begin

    MyTreeNode := Selected;

    if (MyTreeNode.Level = 0) and (not MyTreeNode.HasChildren) then
    begin
      CDSet2.Active := False;
      dbe_CAPA.ReadOnly := True;
      dbe_DTE.ReadOnly := True;
      dtp_Date.Enabled := False;
      dbe_CAPA.Color := clBtnFace;
      dbe_DTE.Color := clBtnFace;

      //ed_JobType.Text := Copy(MyTreeNode.Text,Pos('  ',MyTreeNode.Text)+1,Length(MyTreeNode.Text));
      ed_JobType.Text := Trim(Copy(MyTreeNode.Text,1,Pos('［',MyTreeNode.Text)));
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
      ed_POSRK.Clear;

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

      ed_POSRK.Text := Trim(Copy(MyTreeNode.Text,1,Pos('［',MyTreeNode.Text)));
      //ed_POSRK.Text := Copy(MyTreeNode.Text,Pos('  ',MyTreeNode.Text)+1,Length(MyTreeNode.Text));
      sJobTypeCd := Copy(MyTreeNode1.Text,1,Pos('  ',MyTreeNode1.Text)-1);
      sPosrkCd := Copy(MyTreeNode.Text,1,Pos('  ',MyTreeNode.Text)-1);

      prListQueryRet;
    end;
  end;
end;

procedure TGA8000S.bbt_inputClick(Sender: TObject);
begin
  if MessageDlg('새로 갱신하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  CDSet3.Insert;
  dbe_CAPA.SetFocus;
end;

procedure TGA8000S.bbt_findClick(Sender: TObject);
begin
  RefreshTree;
end;

procedure TGA8000S.CDSet3AfterInsert(DataSet: TDataSet);
begin
  CDSet3.FieldByName('JOBTYPE_CD').AsString := sJobTypeCd;
  CDSet3.FieldByName('POSRK_CD').AsString   := sPosrkCd;
  CDSet3.FieldByName('EDIT_ID').AsString    := '11111';
end;

procedure TGA8000S.bbt_saveClick(Sender: TObject);
begin
  if Length(dbe_CAPA.Text) = 0 then
  begin
    MessageDlg('정원을 입력하십시오.', mtWarning, [mbOk], 0);
    dbe_CAPA.SetFocus;
    Exit;
  end;

  if Length(dbe_DTE.Text) = 0 then
  begin
    MessageDlg('적용일자를 입력하십시오.', mtWarning, [mbOk], 0);
    dbe_DTE.SetFocus;
    Exit;
  end;

  try
    Screen.Cursor := crSQLWait;
    With CDSet3 do
    begin
      if (State in [dsInsert, dsEdit]) then
      begin
        try
          CDSet3.FieldByName('DTE').AsString       := DateToStr2(dtp_Date.Date);
          CDSet3.FieldByName('CAPA_CNT').AsVariant := StrToInt(dbe_CAPA.Text);
          Post;
          MessageDlg('저장하였습니다.', mtWarning, [mbOk], 0);
          
        except

        end;

      end;
    end;

  finally
    Screen.Cursor := crArrow;
  end;
end;

procedure TGA8000S.dtp_DateChange(Sender: TObject);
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

procedure TGA8000S.CDSet3BeforeInsert(DataSet: TDataSet);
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
    Exit;
  end;
end;

procedure TGA8000S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
{
  with CDSet3 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes    : Post;
        mrCancel : CanClose := False;
    end;
}    
end;

procedure TGA8000S.tv_ListExpanded(Sender: TObject; Node: TTreeNode);
begin
  Node.ImageIndex := 0;
end;

procedure TGA8000S.tv_ListCollapsed(Sender: TObject; Node: TTreeNode);
begin
  Node.ImageIndex := 2;
end;

procedure TGA8000S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet3.IsEmpty then
  begin
    MessageDlg('삭제할 내용이 없습니다.', mtWarning, [mbOk], 0);
    Exit;
  end;

  try
    if MessageDlg('선택된 변경내역을 삭제하시겠습니까?',mtConfirmation,[mbYes,mbNo],0) = mrYES then
      CDSet3.Delete
    else
      exit;  

  finally
  end;
end;



end.
