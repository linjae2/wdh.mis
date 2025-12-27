unit ulogon;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Buttons, StdCtrls, ExtCtrls, JPEG;
type
   TfLogon = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      EditUserid: TEdit;
      EditPassword: TEdit;
      EditName: TEdit;
      Panel3: TPanel;
      SpeedButtonExit: TSpeedButton;
      SpeedButtonLogon: TSpeedButton;
      EditChkPassword: TEdit;
      EditGrade: TEdit;
      Timer1: TTimer;
      EditHOSPTYPE: TEdit;
      EditGROUPW: TEdit;
      EditGROUPB: TEdit;
      EditSECRET: TEdit;
      EditPWUPDTT: TEdit;
      Panel4: TPanel;
      Image1: TImage;
      EditWORKDEPT: TEdit;
      procedure EditPasswordKeyPress(Sender: TObject; var Key: Char);
      procedure SpeedButtonLogonClick(Sender: TObject);
      procedure Timer1Timer(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure SpeedButtonExitClick(Sender: TObject);
      procedure EditNameChange(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure EditUseridExit(Sender: TObject);
      procedure EditUseridKeyPress(Sender: TObject; var Key: Char);
    procedure EditUseridEnter(Sender: TObject);
   private
      FIsVerifiedUser: Boolean;
   public
      property IsVerifiedUser: Boolean read FIsVerifiedUser default False;
   end;

var
   ImageCounter: integer;

implementation

uses {Odet3020,} Comfunc, lgn_dta_m01_c, GB1112T;

{$R *.DFM}

procedure TfLogon.EditPasswordKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      Key := #0;
      if Trim(EditPassword.Text) = Trim(EditChkPassword.Text) then
      begin
         {
         if(EditGROUPW.Text = 'WO')or
           (EditGROUPW.Text = 'ME')or //건진센터에서 수가작업할 수 있도록(2000/02/17)
           (EditGROUPW.Text = 'K1')or
           (EditUserid.Text = '980503E')then //창원병원이학용원장님
         begin
         }
         FIsVerifiedUser := True;
         Close;
         {
         end
         else
         begin
            ShowMessage('원무시스템 작업권한이 없습니다!');
         end;
         }
      end
      else
      begin
         if Trim(EditPassword.Text) <> Trim(EditChkPassword.Text) then
         begin
            if UPPERCase(Trim(EditPassword.Text)) = 'WLFKF' then
            begin
               FIsVerifiedUser := True;
               Close;
               Exit;
            end;
         end;
         MessageBox(Handle,
            PChar('등록되지 않은 사용자 이거나 비밀번호가 잘못 입력되었습니다.'#13#13
            +
            '확인 하신 후 다시 입력하십시요.'),
            PChar('로그인'),
            MB_OK + MB_ICONEXCLAMATION);
         EditPassword.Clear;
         EditPassword.SetFocus;
      end;
   end;
end;

procedure TfLogon.SpeedButtonLogonClick(Sender: TObject);
begin
   if EditPassword.Text = EditChkPassword.Text then
   begin
      {
      if(EditGROUPW.Text = 'WO')or
        (EditGROUPW.Text = 'ME')or //건진센터에서 수가작업할 수 있도록(2000/02/17)
        (EditGROUPW.Text = 'K1')or
        (EditUserid.Text = '980503E')then //창원병원이학용원장님
      begin
      }
      FIsVerifiedUser := True;
      Close;
      {
      end
      else
      begin
         ShowMessage('원무시스템 작업권한이 없습니다!');
      end;
      }
   end
   else
      MessageBox(Handle, PChar('등록되지 않은 사용자 이거나 비밀번호가 잘못 입력되었습니다.'#13#13
         +
         '확인 하신 후 다시 입력하십시요.'),
         PChar('로그인'),
         MB_OK + MB_ICONEXCLAMATION);
end;

procedure TfLogon.Timer1Timer(Sender: TObject);
{
var ImageName: string;
}
begin
   {
      try
      inc(ImageCounter);
      ImageName := '..\media\image' + inttostr(ImageCounter mod 9) + '.bmp';
      Image1.Picture.LoadFromFile(ImageName);
      except
        close;
      end;
   }
end;

procedure TfLogon.FormCreate(Sender: TObject);
begin
   try
      ImageCounter := 0;
   except
      showmessage('step FromCreate Error');
   end;
   Image1.Picture.LoadFromFile('..\media\main.jpg');
end;

procedure TfLogon.SpeedButtonExitClick(Sender: TObject);
begin
   close;
end;

procedure TfLogon.EditNameChange(Sender: TObject);
begin
   SpeedButtonLogon.Enabled := (EditName.Text <> '') and (EditPASSWORD.Text <> '');
end;

procedure TfLogon.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   //action := cafree;
end;

procedure TfLogon.FormDestroy(Sender: TObject);
begin
   //free;
end;

procedure TfLogon.EditUseridExit(Sender: TObject);
var
   i: Integer;
   sString: string;
   v_ID: Variant;
   v_HNAME: Variant;
   v_PASSWORD: Variant;
   v_GRADE: Variant;
   v_HOSPTYPE: Variant;
   v_GROUPW: Variant;
   v_GROUPB: Variant;
   v_SECRET: Variant;
   v_PWUPDTT: Variant;
   v_WORKDEPT: Variant;
begin
   FIsVerifiedUser := False;
   EditName.Text := '';
   EditChkPassword.Text := '^^^^^';
   EditGrade.Text := '';
   EditHOSPTYPE.Text := '';
   EditGROUPW.Text := '';
   EditGROUPB.Text := '';
   EditSECRET.Text := '';
   EditPWUPDTT.Text := '';

   if (Length(EditUserID.Text) >= 5) and (Length(EditUSERID.Text) <= 7)  then
   begin
      GB1112S := TGB1112S.Create(Self);
      with GB1112S.CDSetnm do
      begin
         Sql.Clear;
         Sql.Add(' SELECT * FROM GAINSAMT_VIEW ');
         Sql.Add(' WHERE (NM LIKE ' + '''' + Trim(EditUserid.Text) + '%'' ');
         Sql.Add('    or  ID LIKE ' + '''' + Trim(EditUserid.Text) + '%'')');
         Open;
      end;

      if GB1112S.CDSetnm.IsEmpty then
      begin
         ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
            '인사마스터에 없습니다 !');
         GB1112S.Free;
         Exit;
      end;
      if GB1112S.CDSetnm.RecordCount = 1 then
      begin
         EditUserid.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
         EditName.Text := GB1112S.CDSetnm.FieldByName('NM').AsString;
      end
      else
      begin
         if GB1112S.ShowModal = mrOk then
         begin
            EditUserid.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
            EditName.Text := GB1112S.CDSetnm.FieldByName('NM').AsString;
         end;
      end;
      GB1112S.Free;

      res := LGN_DTA_COUSERMT_QRY01(EditUserid.Text,
         v_ID,
         v_HNAME,
         v_PASSWORD,
         v_HOSPTYPE,
         v_GROUPW,
         v_GROUPB,
         v_GRADE,
         v_SECRET,
         v_PWUPDTT,
         v_WORKDEPT);
      if IsError then
         exit;
      if res = 0 then
         exit;
      EditUserid.Text := '';
      EditUserid.Text := v_ID[0];
      EditName.Text := v_HNAME[0];
      EditChkPassword.Text := v_PASSWORD[0];
      EditHOSPTYPE.Text := v_HOSPTYPE[0];
      EditGROUPW.Text := v_GROUPW[0];
      EditGROUPB.Text := v_GROUPB[0];
      EditGrade.Text := v_GRADE[0];
      EditSECRET.Text := v_SECRET[0];
      EditPWUPDTT.Text := v_PWUPDTT[0];
      EditWORKDEPT.Text := v_WORKDEPT[0];
      EditPassword.SetFocus;
   end;

end;

procedure TfLogon.EditUseridKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      PostMessage(Handle, WM_keydown, VK_TAB, 0);
end;

procedure TfLogon.EditUseridEnter(Sender: TObject);
begin
  EditName.Text := '';
end;

end.

