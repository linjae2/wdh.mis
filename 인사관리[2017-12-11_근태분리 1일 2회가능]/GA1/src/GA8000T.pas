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
  DBGridEH, DBCtrls, Db, DBClient, NumEdit, ADODB;

type
  TGA8000S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    Panel2: TPanel;
    bbt_find: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    Panel3: TPanel;
    Splitter1: TSplitter;
    Panel4: TPanel;
    DS1: TDataSource;
    DS2: TDataSource;
    DS3: TDataSource;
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
    DBGrid1: TDBGrid;
    CDSet1JOBNAME: TStringField;
    DBGrid2: TDBGrid;
    Label10: TLabel;
    ed_JobType: TEdit;
    Label11: TLabel;
    ed_POSRK: TEdit;
    Label1: TLabel;
    dbe_CAPA: TDBEdit;
    Label3: TLabel;
    Label2: TLabel;
    dtp_Date: TDateTimePicker;
    dbe_DTE: TDBEdit;
    DBGrid3: TDBGrid;
    Panel10: TPanel;
    CDSet2JOBNAME: TStringField;
    CDSet3EDIT_DTE: TStringField;
    Label4: TLabel;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet3AfterInsert(DataSet: TDataSet);
    procedure bbt_saveClick(Sender: TObject);
    procedure dtp_DateChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_deleteClick(Sender: TObject);
    procedure CDSet3BeforeInsert(DataSet: TDataSet);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure FormShow(Sender: TObject);
    procedure DS2DataChange(Sender: TObject; Field: TField);
  private
    sCnt,sDTE,sJobTypeCd,sPosrkCd : String;
    MyTreeNode,MyTreeNode1 : TTreeNode;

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

procedure TGA8000S.FormShow(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  //---------------------------------------------------------------------------
  // Description	: 직종 정현원테이블을 조회한다.
  // Relational Table: GACAPACT
  //---------------------------------------------------------------------------
  CDSet1.Active := True;

  dtp_Date.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  sJobTypeCd := '';
  sPosrkCd := '';

end;

procedure TGA8000S.prListQueryRet;
var
  n_Row,n_Error : Integer;
begin
  Try
    pl_Wait.Visible := True;

    sysDelay(1);

    //---------------------------------------------------------------------------
    // Description	: 직종,직급 정원테이블을 조회한다.
    // Relational Table: GACAPADT
    //---------------------------------------------------------------------------
    CDSet3.Active := False;
    CDSet3.Parameters.ParamByName('IN_JOBTYPE_CD').Value := sJobTypeCd;
    CDSet3.Parameters.ParamByName('IN_POSRK_CD').Value   := sPosrkCd;
    CDSet3.Active := True;

    if not CDSet3.IsEmpty then
    begin
      if Length(CDSet3.FieldByName('DTE').AsString) > 0 then
        dtp_Date.Date := StrToDate2(CDSet3.FieldByName('DTE').AsString);
    end;

  finally
    pl_Wait.Visible := False;
    Screen.Cursor := crArrow;
  end;
end;

procedure TGA8000S.RefreshTree;
begin
  try
    pl_Wait.Visible := True;
    sysDelay(1);

    CDSet1.Active := False;
    CDSet2.Active := False;
    CDSet1.Active := True;

    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;
    dtp_Date.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    GADMCOS.CDSet_Sysdate.Active := False;

    prListQueryRet;

  finally
    Screen.Cursor := crDefault;
    pl_Wait.Visible := False;
  end;
end;

procedure TGA8000S.DS1DataChange(Sender: TObject; Field: TField);
begin
  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    // Description	: 직종/직급 정현원테이블을 조회한다.
    // Relational Table: GACAPACT
    //---------------------------------------------------------------------------
    CDSet2.Active := False;
    CDSet2.Parameters.ParamByName('IN_JOBTYPE_CD1').Value := CDSet1.FieldByName('CCD').AsString;
    //CDSet2.Parameters.ParamByName('IN_JOBTYPE_CD2').Value := CDSet1.FieldByName('CCD').AsString;
    CDSet2.Active := True;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA8000S.DS2DataChange(Sender: TObject; Field: TField);
begin
  if CDSet3.State in [dsEdit, dsInsert] then
    case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
       mrYes :
       begin
         CDSet3.Post;
         ShowMessage('변경하였습니다.');
       end;
    end;

  ed_POSRK.Clear;
  sJobTypeCd := '';
  sPosrkCd := '';
  ed_JobType.Text := CDSet1.FieldByName('CODNAME').AsString;
  ed_POSRK.Text   := CDSet2.FieldByName('NM').AsString;

  sJobTypeCd := CDSet1.FieldByName('CCD').AsString;
  sPosrkCd   := CDSet2.FieldByName('POSRK_CD').AsString;

  prListQueryRet;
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
  ed_JobType.Clear;
  ed_POSRK.Clear;
  dbe_CAPA.Clear;
  CDSet3.Active := False;
  
  RefreshTree;
end;

procedure TGA8000S.CDSet3AfterInsert(DataSet: TDataSet);
begin
  CDSet3.FieldByName('JOBTYPE_CD').AsString := sJobTypeCd;
  CDSet3.FieldByName('POSRK_CD').AsString   := sPosrkCd;
  GADMCOS.CDSet_Sysdate.Active := True;
  CDSet3.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  GADMCOS.CDSet_Sysdate.Active := False;
  CDSet3.FieldByName('EDIT_ID').Value := s_UserId;
  GADMCOS.CDSet_Sysdate.Active := False;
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

          bbt_findClick(Sender);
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

procedure TGA8000S.CDSet1CalcFields(DataSet: TDataSet);
begin
  with CDSet1 do
  begin
    DataSet.FieldByName('JOBNAME').AsString := FieldByName('CCD').AsString+' '+
                                               FieldByName('CODNAME').AsString+' [' +
                                               FieldByName('CAPASUM').AsString+'/'  +
                                               FieldByName('CNT').AsString+'］';
  end;                                             
end;

procedure TGA8000S.CDSet2CalcFields(DataSet: TDataSet);
begin
  with CDSet2 do
  begin
    DataSet.FieldByName('JOBNAME').AsString := FieldByName('POSRK_CD').AsString+' '+
                                               FieldByName('NM').AsString+'  ［'+
                                               FieldByName('CAPASUM').AsString+'/'+
                                               FieldByName('CNT').AsString+']';
  end;
end;



end.
