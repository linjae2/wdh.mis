// 프로그램명 : 병역코드관리(GA0950S)
unit GA0950T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, StdCtrls, Buttons, Mask, DBCtrls, Grids,
  DBGrids, ADODB, ExtCtrls;

type
  TGA0950S = class(TForm)
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    DBGrid2: TDBGrid;
    DBEditCCD: TDBEdit;
    DBEditCODNAME: TDBEdit;
    bbt_close: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    DS1: TDataSource;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSet1: TADOQuery;
    CDSetga7code: TADOQuery;
    CDSetga7codeCODEGUBN: TStringField;
    CDSetga7codeCODNAME: TStringField;
    DSga7code: TDataSource;
    CDSet1CCD: TStringField;
    CDSet1CODEGUBN: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1ETC: TStringField;
    CDSet1YN: TStringField;
    CDSet1CODNM2: TStringField;

    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_printClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure DSga7codeDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0950S: TGA0950S;

implementation

uses
    GADMCOT,GA0950B ;

{$R *.DFM}

procedure TGA0950S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    // Description	: 공통코드테이블에 입력/한다(민방위용)
    // Relational Table: CCCODELT  ('013','014','015','016','017','018','035','036','051')
    //---------------------------------------------------------------------------
    CDSetga7code.Active := False;
    CDSetga7code.Active := True;

  finally
    Screen.Cursor := crDefault;
  end;  
end;

procedure TGA0950S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0950S := nil;
   Action  := caFree;
end;

procedure TGA0950S.bbt_inputClick(Sender: TObject);
begin
  CDSet1.Append;

  DBGrid2.SetFocus;
end;

procedure TGA0950S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
begin
  //---------------------------------------------------------------------------
  // Description	: 공통코드테이블을 삭제한다.(민방위용)
  // Relational Table: CCCODEST  ('013','014','015','016','017','018','035','036','051')
  //---------------------------------------------------------------------------
   if CDSet1.RecordCount > 0 then
   begin
      sString := '코드명 : ' + CDSet1.FieldByName('CODNAME').Value;
      case MessageDlg(sString + ' 코드를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          sString := InputBox('삭제 확인', '삭제 비밀번호 입력', '');
          if sString = 'insa' then
          begin
            CDSet1.Delete;
            ShowMessage('삭제하였습니다.');
          end
          else
            ShowMessage('비밀번호를 다시 입력하십시오.');
        end;
      end;
   end;
end;

procedure TGA0950S.bbt_saveClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crSQLWait;

   //---------------------------------------------------------------------------
   // Description	: 공통코드테이블을 입력/수정한다.(민방위용)
   // Relational Table: CCCODEST  ('013','014','015','016','017','018','035','036','051')
   //---------------------------------------------------------------------------
    Try
      if ( CDSet1.State in [ dsEdit, dsInsert] ) then
      begin
        sString := '코드명 : ' + CDSet1.FieldByName('CODNAME').Value;
        CDSet1.Post;
        MessageDlg(sString + '를(을) 저장하였습니다.', mtInformation, [mbOk], 0);
      end;

    Except on E : Exception do
    begin
      raise;
        MessageBox(Self.Handle, pchar(E.Message),'확인',MB_ICONINFORMATION + MB_OK);
        screen.Cursor := crDefault;
        Exit;
      end;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0950S.bbt_closeClick(Sender: TObject);
begin
   GA0950S.Close;
end;

procedure TGA0950S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  rc : Integer;
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes :
        begin
          ShowMessage('저장 실패');
        end;

        mrCancel :
          CanClose := False;
    end;
end;

procedure TGA0950S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
     MessageDlg('출력할 내용이 없습니다.', mtWarning, [mbOk], 0);
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;

     GA0950R := TGA0950R.create(Application);

     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     with GA0950R do
     begin
       QRLabelSubject.Caption := CDSetga7code.FieldByName('CODNAME').AsString;
       QRLabelDate.Caption    := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,1,4)
                            +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,5,2)
                            +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,7,2);

       if (Sender as TBitBtn).Tag = 1 then
       begin
         Screen.Cursor := crDefault;
         QuickRep1.Preview;
         Free;
       end
       else if (Sender as TBitBtn).Tag = 2 then
       begin
         QuickRep1.Print;
         Free;
       end;
     end;

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA0950S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('CODEGUBN').AsString  := CDSetga7code.FieldValues['CODEGUBN'];
   CDSet1.FieldByName('YN').AsString  := 'Y';
end;

procedure TGA0950S.DSga7codeDataChange(Sender: TObject; Field: TField);
begin
  //---------------------------------------------------------------------------
  // Description	: 공통코드테이블을 조회한다.(민방위용)
  // Relational Table: CCCODEST
  //---------------------------------------------------------------------------
   with CDSet1 do
   begin
     Try
       Close;
       SQL.Clear;
       SQL.Add('SELECT CCD, CODEGUBN, CODNAME, ETC, YN, CODNM2 ');
       SQL.Add('FROM CCCODEST ');
       SQL.Add('WHERE CODEGUBN = :CODEGUBN ');
       SQL.Add('ORDER BY CCD, CODNAME ');

       Parameters.ParamByName('CODEGUBN').Value := CDSetga7code.FieldValues['CODEGUBN'];

       open;
     Except on E : Exception do
     begin
       raise;
         MessageBox(Self.Handle, pchar(E.Message),'확인',MB_ICONINFORMATION + MB_OK);
         screen.Cursor := crDefault;
         Exit;
       end;
     end;
   end;
end;

end.
