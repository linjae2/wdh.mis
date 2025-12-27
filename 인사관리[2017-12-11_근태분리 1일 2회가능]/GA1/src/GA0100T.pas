// 프로그램명 : 직종직급코드관리(GA0100S)

unit GA0100T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Buttons, ExtCtrls, Mask, DBCtrls, Db, DBClient, Grids, DBGridEH,
   DBGrids, ADODB, Variants;

type
   TGA0100S = class(TForm)
      DS1: TDataSource;
      DS2: TDataSource;
      GroupBox1: TGroupBox;
      DBGridEH1: TDBGridEH;
      GroupBox2: TGroupBox;
      DBGridEH2: TDBGridEH;
      bbt_delete: TBitBtn;
      DBGrid1: TDBGrid;
      DBEditCCD: TDBEdit;
      DBEditCODNAME: TDBEdit;
      Label1: TLabel;
      DBLCBox005: TDBLookupComboBox;
      DBLCBox0507: TDBLookupComboBox;
      bbt_close: TBitBtn;
      Label2: TLabel;
      Panel5: TPanel;
      Panel1: TPanel;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDSet2JOBTYPE_CD: TStringField;
      CDSet2POSRK_CD: TStringField;
      CDSet2NM: TStringField;
      CDSet1CCD: TStringField;
      CDSet1CODEGUBN: TStringField;
      CDSet1CODNAME: TStringField;
      CDSet1ETC: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure DBLCBox005Click(Sender: TObject);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
   private
    { Private declarations }
   public
    { Public declarations }
   end;

var
   GA0100S: TGA0100S;

implementation

uses
   GADMCOT  ;

{$R *.DFM}

procedure TGA0100S.FormShow(Sender: TObject);
var
   iResult: Integer;
begin
   try
      Screen.Cursor := crHourGlass;

    //--------------------------------------------------
    //  Description	: CDSet1
    //  공통통코드테이블을 조회한다.(직종)
    //  CODEGUBN = '005'
    //  AND SUBSTR(CCD,1,1) <> 'Z'
    //--------------------------------------------------
      CDSet1.Active := False;
      CDSet1.Active := True;

    //--------------------------------------------------
    //  Description	: CDSet2
    //  직종직급코드테이블을 조회
    //  GAJOBPOT
    //--------------------------------------------------
      CDSet2.Active := False;
      CDSet2.Active := True;

    //--------------------------------------------------
    //  Description	: GADMCOS.CDSet007
    //  공통코드테이블을 조회한다.(전부)	002~097
    //  CCCODEST
    //--------------------------------------------------
      GADMCOS.CDSet007.Active := False;
      GADMCOS.CDSet007.Active := True;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA0100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0100S := nil;
   Action := caFree;
end;

procedure TGA0100S.bbt_closeClick(Sender: TObject);
begin
   GA0100S.Close;
   GA0100S.Free;
end;

procedure TGA0100S.bbt_deleteClick(Sender: TObject);
var
   iResult: Integer;
   sString: string;
begin
   if DBGridEH2.RowCount > 1 then
   begin
      sString := '직급 : ' + CDSet2.FieldByName('NM').Value;
      case MessageDlg(sString + ' 코드를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
         mrYes:
            begin
               sString := InputBox('삭제 확인', '삭제 비밀번호 입력', '');
               if sString = 'insa' then
               begin
                  CDSet2.Delete;
                  ShowMessage('삭제하였습니다.');
               end
               else
                  ShowMessage('비밀번호를 다시 입력하십시오.');
            end;
      end;
   end;

   DBGrid1.SetFocus;
end;

procedure TGA0100S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue: string;
begin
   if (DBLCBox005.KeyValue <> Null) then
   begin
      //직종콤보에서 직종코드를 얻어온다.
      sKeyValue := DBLCBox005.KeyValue;

      //--------------------------------------------------
      //  Description	: CDSet1
      //  직종에 대한직급만 선택한다.
      //  GAJOBPOT
      //--------------------------------------------------
      with GADMCOS.CDSet0507 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT JOBTYPE_CD, POSRK_CD, NM ');
         Sql.Add('FROM GAJOBPOT ');
         Sql.Add('WHERE JOBTYPE_CD = :JOBTYPE_CD ');
         Sql.Add('ORDER BY CONVERT(INTEGER, JOBTYPE_CD), CONVERT(INTEGER, POSRK_CD)');

         Parameters.ParamByName('JOBTYPE_CD').Value := sKeyValue;
         open;
      end;
   end;
end;

procedure TGA0100S.DBGrid1DblClick(Sender: TObject);
var
   sString: string;
begin
   try
      Screen.Cursor := crHourGlass;

    //직급을 추가한다.
    //동일 데이타가 들어 있는지 확인한다.
      CDSet2.First;

      while not CDSet2.EOF do
      begin
         if CDSet2.Locate('POSRK_CD', GADMCOS.CDSet007.FieldByName('CCD').Value, []) then
         begin
            MessageDlg('동일한 직급이 존재합니다.', mtWarning, [mbOk], 0);
            Exit;
         end;

         CDSet2.Next;
      end;

    //먼저 빈 레코드를 하나 추가한다.
      CDSet2.Append;

    //대상자Grid에 없는 정보는 기본정보에서 대입한다.
      CDSet2.FieldByName('JOBTYPE_CD').Value := CDSet1.FieldByName('CCD').Value;
      CDSet2.FieldByName('POSRK_CD').Value   := GADMCOS.CDSet007.FieldByName('CCD').Value;
      CDSet2.FieldByName('NM').Value         := GADMCOS.CDSet007.FieldByName('CODNAME').Value;
      CDSet2.Post;
      sString := '직급 : ' + CDSet2.FieldByName('NM').AsString;
      ShowMessage(sString + ' 코드를 추가하였습니다.');

   finally
      Screen.Cursor := crDefault;
   end;
end;


procedure TGA0100S.DS1DataChange(Sender: TObject; Field: TField);
begin
   try
      Screen.Cursor := crHourGlass;

    //--------------------------------------------------
    //  Description	: CDSet2
    //  직종에 따른 직종직급코드테이블을 조회
    //  GAJOBPOT
    //--------------------------------------------------
      with CDSet2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT JOBTYPE_CD, POSRK_CD, NM                                  ');
         Sql.Add('FROM GAJOBPOT                                                    ');
         Sql.Add('WHERE JOBTYPE_CD = :JOBTYPE_CD                                   ');
         Sql.Add('ORDER BY CONVERT(INTEGER, JOBTYPE_CD), CONVERT(INTEGER, POSRK_CD)');
         Parameters.ParamByName('JOBTYPE_CD').Value := CDSet1.Fields.Fields[0].AsVariant;
         open;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

end.

