//------------------------------------------------------------------------------
// 프로그램명 : 교육코드관리(GA0400S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA0400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, DBCtrls, Grids, DBGrids, Db, DBClient, ExtCtrls, ADODB;

type
  TGA0400S = class(TForm)
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    DBEditCCD: TDBEdit;
    DBEditCODNAME: TDBEdit;
    bbt_close: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    DS1: TDataSource;
    DBGrid2: TDBGrid;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    DS_GAEDCURT: TDataSource;
    DSga3code: TDataSource;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSetga3code: TADOQuery;
    CDSetga3codeCODEGUBN: TStringField;
    CDSetga3codeCODNAME: TStringField;
    CDSetga3codeCLASS: TStringField;
    CDSetga3codeJOBID: TStringField;
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODEGUBN: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1ETC: TStringField;
    CDSet1YN: TStringField;
    CDSet_GAEDCURT: TADOQuery;
    CDSet_GAEDCURTEDU_CRSE_CD: TStringField;
    CDSet_GAEDCURTEDU_CRSE_NM: TStringField;
    CDSet_GAEDCURTEDU_CLS_CD: TStringField;
    CDSet_GAEDCURTEDU_PTS: TFloatField;
    CDSet_GAEDCURTPERSN_CON: TStringField;
    CDSet_GAEDCURTNEC_CLS: TStringField;
    CDSet_GAEDCURTREGDTE: TStringField;
    CDSet_GAEDCURTCHA_DTE: TStringField;
    CDSet_GAEDCURTYN_YN: TStringField;
    CDSet_GAEDCURTRE_YN: TStringField;
    CDSet_GAEDCURTLu_EDU_CLS_CD: TStringField;
    CDSet1SORT: TBCDField;
    CDSet1CODNM2: TStringField;
    CDSet_GAEDCURTEDU_CTNT: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure bbt_printClick(Sender: TObject);
    procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure DSga3codeDataChange(Sender: TObject; Field: TField);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0400S: TGA0400S;

implementation

uses
    GADMCOT,
    GA0400B
    ;

{$R *.DFM}

procedure TGA0400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0400S := nil;
   Action := caFree;
end;

procedure TGA0400S.bbt_closeClick(Sender: TObject);
begin
   GA0400S.Close;
end;

procedure TGA0400S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass; //모래시계시작

    //--------------------------------------------------------------------------
    // Description	: 공통코드구분테이블을 조회한다.(교육계용)
    // Relational Table: CCCODELT
    //--------------------------------------------------------------------------
    with CDSetga3code do
    begin
      SQL.Clear;
      SQL.Text :=  ' SELECT CODEGUBN, CODNAME, MIN(CLASS) CLASS, MIN(JOBID) JOBID '
                 + ' FROM CCCODELT '
                 + ' WHERE CODEGUBN IN (''037'',''038'',''039'',''052'',''053'') '
                 + ' GROUP BY CODEGUBN, CODNAME';


      Open;
    end;

    GADMCOS.CDSet037.Active := False;
    GADMCOS.CDSet037.Active := True;
    
  finally
    Screen.Cursor := crDefault;  //모래시계끝
  end;
end;

procedure TGA0400S.bbt_inputClick(Sender: TObject);
begin
   //Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
   //ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet1.Append;
   DBGrid2.SetFocus;
   DBGrid2.SelectedIndex := 0 ;
end;

procedure TGA0400S.bbt_deleteClick(Sender: TObject);
begin
   if Not CDSet1.IsEmpty then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          //DB그리드에서 넘겨받은 코드(교육구분코드)를 이용하여 교육과정을 조회.
          CDSet_GAEDCURT.Active := False;
          CDSet_GAEDCURT.Parameters.ParamByName('IN_EDU_CLS_CD').Value := DBGrid2.Fields[0].Text;
          CDSet_GAEDCURT.Active := True;

          if Not CDSet_GAEDCURT.IsEmpty then
          begin
            showmessage('교육과정이 존재하므로 코드를 삭제할 수 없습니다');
            exit;
          end;

          CDSet1.Delete;
          
        end
      end;
   end;
end;

procedure TGA0400S.bbt_saveClick(Sender: TObject);
begin
   // 추가,삭제된 레코드가 존재하면 저장되도록 설정.
   if (CDSet1.State in [dsInsert])  then
      CDSet1.Post;
end;

procedure TGA0400S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if Length(CDSet1.FieldByName('CCD').AsString)  > 4  then
      ShowMessage('코드를 4자리 이하로 입력하십시요');
end;

procedure TGA0400S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
     ShowMessage('출력할 내용이 없습니다 !');
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     GA0400R := TGA0400R.create(Application);
     GA0400R.QRLabelSubject.Caption := CDSetga3code.FieldByName('CODNAME').AsString;
     GA0400R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                               +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;

     if (Sender as TBitBtn).Tag = 1 then
     begin
       Screen.Cursor := crDefault ;//모래시계끝
       GA0400R.QuickRep1.Preview;
       GA0400R.Free;
     end
     else if (Sender as TBitBtn).Tag = 2 then
     begin
       GA0400R.QuickRep1.Print;
       GA0400R.Free;
     end;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA0400S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
//var
//  sKey : String;
begin
{ if DBGrid2.SelectedIndex = 3 then
  begin
    sKey := Uppercase(Key);
    if  NOT (sKey = 'Y') AND
        NOT (sKey = 'N') Then
    begin
      Key := #0;
    end
    else
    begin
      CDSet1.Edit;
      CDSet1.FieldByName('YN').AsString := sKey;
      DBGrid2.Fields[4].Text := sKey;
    end;
  end;}
  if Key = #13 then
  begin
    if DBGrid2.SelectedIndex = 0 then
    begin
      CDSet1.Edit;
      DBGrid2.Fields[3].Text := InttoStr(0);
      DBGrid2.Fields[4].Text := 'Y';
    end;
    SendMessage(DBGrid2.Handle, WM_KEYDOWN, VK_TAB, 0 );
  end;
end;

procedure TGA0400S.DSga3codeDataChange(Sender: TObject; Field: TField);
begin
  //---------------------------------------------------------------------------
  // Description	: 공통코드테이블을 조회한다.(전부)
  // Relational Table: CCCODEST
  //---------------------------------------------------------------------------
   with CDSet1 do
   begin
     Close;
     SQL.Clear;
     SQL.Text := ' SELECT CCD, CODEGUBN, CODNAME, ETC, '
               + ' ISNULL(SORT, 0) SORT, YN, CODNM2 '
               + ' FROM CCCODEST '
               + ' WHERE CODEGUBN = ''' + CDSetga3code.FieldValues['CODEGUBN'] + ''' '
               + ' ORDER BY CCD, CODNAME';

     open;
   end;
end;

procedure TGA0400S.CDSet1BeforePost(DataSet: TDataSet);
begin
  CDSet1.Edit;
  CDSet1.FieldByName('CODEGUBN').AsString := CDSetga3code.FieldByName('CODEGUBN').AsString
end;

end.
