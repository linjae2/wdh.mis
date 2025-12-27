// 프로그램명 : 학교코드관리(GA1600S)
unit GA0160T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, StdCtrls, Db, DBClient, Buttons, Mask, ExtCtrls, ADODB;

type
  TGA0160S = class(TForm)
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    bbt_input: TBitBtn;
    ed_codname: TEdit;
    med_ccd: TMaskEdit;
    bbt_check: TBitBtn;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODEGUBN: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1ETC: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_checkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
var
  GA0160S: TGA0160S;

implementation

uses
    GADMCOT ;

{$R *.DFM}

procedure TGA0160S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0160S := nil;
   Action := caFree;
end;

procedure TGA0160S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    //---------------------------------------------------------------------------
    // Description	: 공통코드테이블을 조회한다.(학교)
    // Relational Table: CCCODEST         '001'
    //---------------------------------------------------------------------------
    CDSet1.Active := False;
    CDSet1.Active := True;

  finally
    Screen.Cursor := crDefault;
  end;  
end;

procedure TGA0160S.bbt_inputClick(Sender: TObject);
begin
   if Trim(ed_codname.Text) = '' then
   begin
     MessageDlg('학교명을 입력하십시오.', mtWarning, [mbOk], 0);
     ed_codname.SetFocus;
     Exit;
   end;

   if Length(med_ccd.Text) = 0 then
   begin
     MessageDlg('학교코드를 입력하십시오.', mtWarning, [mbOk], 0);
     med_ccd.SetFocus;
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;

     //동일 학교명이 존재하는지 첵크
     CDSet1.First;
     CDSet1.DisableControls;

     if CDSet1.Locate('CODNAME',ed_codname.Text, []) then
     begin
       MessageDlg('등록되어 있는 학교명이 있습니다.', mtWarning, [mbOk], 0);
       CDSet1.EnableControls;
       Exit;
     end;

     CDSet1.EnableControls;

     //동일 코드가 들어 있는지 확인한다.
     if CDSet1.Locate('CCD', med_ccd.Text, []) then
     begin
       MessageDlg('등록된 코드가 있습니다.', mtWarning, [mbOk], 0);
       Exit;
     end;

     //---------------------------------------------------------------------------
     // Description	: 공통코드테이블에 입력한다.(학교)
     // Relational Table: CCCODEST         '001'
     //---------------------------------------------------------------------------

     //먼저 빈 레코드를 하나 추가한다.
     CDSet1.Append;
     CDSet1.FieldByName('CCD').Value      := med_ccd.Text;
     CDSet1.FieldByName('CODEGUBN').Value := '001';
     CDSet1.FieldByName('CODNAME').Value  := ed_codname.Text;
     CDSet1.FieldByName('ETC').Value      := '';

     CDSet1.Post;
     MessageDlg(ed_codname.Text + ' 를(을) 저장하였습니다.', mtInformation, [mbOk], 0);

   finally
     Screen.Cursor := crDefault;
   end;
end;

procedure TGA0160S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet1.RecordCount > 0 then
   begin
      sString := '학교명 : ' + CDSet1.FieldByName('CODNAME').Value;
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

procedure TGA0160S.bbt_closeClick(Sender: TObject);
begin
   GA0160S.Close;
   GA0160S.Free;
end;

procedure TGA0160S.bbt_checkClick(Sender: TObject);
begin
  if Trim(ed_codname.Text) = '' then
  begin
    ShowMessage('학교명을 입력하십시오.');
    ed_codname.SetFocus;
    exit;
  end;
    
  Try
    Screen.Cursor := crHourGlass ;

    //동일 데이타가 들어 있는지 확인한다.
    CDSet1.First;
    CDSet1.DisableControls;

    if CDSet1.Locate('CODNAME',ed_codname.Text, []) then
    begin
      MessageDlg('등록되어 있는 학교명이 있습니다.', mtWarning, [mbOk], 0);
      CDSet1.EnableControls;
      Exit;
    end
    else
      ShowMessage('등록할 수 있는 학교명입니다.');

    CDSet1.EnableControls;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
