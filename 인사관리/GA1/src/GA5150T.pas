unit GA5150T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, Mask, StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Db,
  DBCtrls, DBGrids, DBClient;

type
  TGA5150S = class(TForm)
    Panel1: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_find: TBitBtn;
    CDSetnm: TClientDataSet;
    CDSetnmID: TStringField;
    DSnm: TDataSource;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    DS1: TDataSource;
    CDSetnmLu_DEPT_CD: TStringField;
    DBGrid1: TDBGrid;
    bbt_finddept: TBitBtn;
    CDSet1: TClientDataSet;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1YN: TStringField;
    CDSet1M_HRS: TStringField;
    CDSet1L_HRS: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1DTE: TStringField;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    DTP1: TDateTimePicker;
    Panel4: TPanel;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    CDSetnmRET_DTE: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_finddeptClick(Sender: TObject);
    procedure CDSet1ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure DTP1Change(Sender: TObject);
    procedure CDSet1IDChange(Sender: TField);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    procedure ReadOnly_True;
    procedure ReadOnly_False;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA5150S: TGA5150S;

implementation

uses GA8900B, GADMCOT, mUtils, ccc111p1;

{$R *.DFM}

procedure TGA5150S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA5150S := nil;
   Action := caFree;
end;

procedure TGA5150S.bbt_closeClick(Sender: TObject);
begin
   GA5150S.Close;
   GA5150S.Free;
end;

procedure TGA5150S.bbt_printClick(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   GA8900R := TGA8900R.create(Application);
   //일자를 찍는다
   GA8900R.QRLabelDate.Caption
           := FormatDateTime('yyyy"년" m"월" d',DTP1.Date);
   Screen.Cursor := crDefault ;//모래시계끝
   GA8900R.QRLabelDate1.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4)
                              +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2)
                              +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

   if (Sender as TBitBtn).Tag = 1 then
   begin
     GA8900R.QuickRep1.Preview;
     GA8900R.Free;
   end
   else if (Sender as TBitBtn).Tag = 2 then
   begin
     GA8900R.QuickRep1.Print;
     GA8900R.Free;
   end;
end;

procedure TGA5150S.bbt_findClick(Sender: TObject);
begin
   //서무직원의 소속부서를 받아와 부서를 넣어준다 (@DEPT_CD)
//   EP1.SelectRPC.Params.ParamByName('iDEPT_CD').Value := '0000';
   //날자
   EP1.SelectRPC.Params.ParamByName('iDTE').Value := DateToStr2(DTP1.Date);
   CDSet1.Active:= False;
   CDSet1.Active:= True;

   if CDSet1.IsEmpty then
   begin
     ShowMessage('자료가 없습니다.');
     Exit;
   end;
   //CDSet1.IndexFieldNames := 'ID'
end;

procedure TGA5150S.bbt_saveClick(Sender: TObject);
begin
  With CDSet1 do
  begin
     rc := ApplyUpdates(0);
     if rc <> 0 then
     begin
       UndoLastChange(True) ;
       exit;
     end;
     ShowMessage('저장되었습니다 !');
  end;
end;

procedure TGA5150S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  With CDSet1 do
  begin
     Delete;
     rc := ApplyUpdates(0);
     if rc <> 0 then
     begin
       UndoLastChange(True) ;
       exit;
     end;
     ShowMessage('삭제되었습니다 !');
  end;
end;

procedure TGA5150S.FormShow(Sender: TObject);
begin
  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  CDSetnm.Active := True;
  EP1.SelectRPC.Params.ParamByName('iDTE').Value := DateToStr2(DTP1.Date);
  CDSet1.Active:= False;
  CDSet1.Active:= True;
end;

procedure TGA5150S.bbt_finddeptClick(Sender: TObject);
begin
{   //서무직원의 소속부서를 받아와 부서를 넣어준다 (@DEPT_CD)
   EP2.SelectRPC.Params.ParamByName('iDEPT_CD').Value := '0000';
   //날자
   EP2.SelectRPC.Params.ParamByName('iDTE').Value := DateToStr2(DTP1.Date);
//클라이언트 데이터셋을 초기화하기 위해 닫는다.
   CDSet1.Active:= False;
//
   CDSet1.ProviderName := 'EP2';
//쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
   CDSet1.Active:= True;
   }
end;

procedure TGA5150S.CDSet1ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
var
   a : integer;
   err, rpcname : string;
   RpcKind : TRpcKind;
begin
   // 에러메세지에서 에러번호를 짤라냄.
   a := pos(':', E.message);
   err := copy(E.message, a + 1,
                     length(E.message)- a);
   // 에러처리
   Case UpdateKind of
      ukModify :
         begin
         RpcKind := Upd;
         rpcname := 'Update';
         end;
      ukInsert :
         begin
         RpcKind := Ins;
         rpcname := 'Insert';
         end;
      ukDelete :
         begin
         RpcKind := Del;
         rpcname := 'Delete';
         end
      else
   end;
   RpcCallNoError(RpcKind, StrToInt(err), rpcname, RpcErrorMsg);
   Action := raAbort	;
end;

procedure TGA5150S.DTP1Change(Sender: TObject);
begin
  with CDSet1 do
    if (Modified) or ( changecount > 0 ) or ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo], 0 ) of
        mrYes : bbt_saveClick(Sender);
    end;

  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA5150S.CDSet1IDChange(Sender: TField);
begin
  EPnm.SelectRPC.Params.ParamByName('iID').Value := CDSet1.FieldByName('ID').Value;
  //클라이언트 데이터셋을 초기화하기 위해 닫는다.
  CDSetnm.Active:= False;
  //쿼리문을 실행하여 클라이언트 데이터셋을 구축한다.
  CDSetnm.Active:= True;
  if CDSetnm.IsEmpty then
  begin
    ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
    ReadOnly_True;
    CDSet1.Cancel;
    CDSet1.Append;

    DBGrid1.SelectedIndex := 0;
    DBGrid1.SetFocus;
    Exit;
  end;

  {
  if CDSetnm.FieldByName('DEPT_CD').AsString <> DBLCBox099.KeyValue then
  begin
    ShowMessage('소속부서가 틀립니다 !');
    ReadOnly_True;
    CDSet1.Cancel;
    CDSet1.Append;

    DBGrid1.SelectedIndex := 0;
    DBGrid1.SetFocus;
    Exit;
  end;
}
  if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
  begin
    ShowMessage('퇴직처리된 사원입니다 !');
    ReadOnly_True;
    CDSet1.Cancel;
    CDSet1.Append;

    DBGrid1.SelectedIndex := 0;
    DBGrid1.SetFocus;
    Exit;
  end;

  ReadOnly_False;
  //인사사항조회
//  CDSet1.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
  CDSet1.FieldByName('NM').Value := CDSetnm.FieldByName('NM').Value;
  CDSet1.FieldByName('DEPT_CD').Value := CDSetnm.FieldByName('DEPT_CD').Value;
  CDSet1.FieldByName('DTE').Value := DateToStr2(DTP1.Date);

  DBGrid1.SelectedIndex := 3;
  DBGrid1.SetFocus;
end;

procedure TGA5150S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
     Key := #0;
     with DBGrid1 do
     begin
       if SelectedIndex = (FieldCount -1) then
         SelectedIndex := 0
       else
         SelectedIndex := SelectedIndex + 1;
     end;
   end;
end;

procedure TGA5150S.ReadOnly_True;
begin
  DBGrid1.Columns[3].ReadOnly := True;
  DBGrid1.Columns[4].ReadOnly := True;
  DBGrid1.Columns[5].ReadOnly := True;
end;

procedure TGA5150S.ReadOnly_False;
begin
  DBGrid1.Columns[3].ReadOnly := False;
  DBGrid1.Columns[4].ReadOnly := False;
  DBGrid1.Columns[5].ReadOnly := False;
end;

end.
