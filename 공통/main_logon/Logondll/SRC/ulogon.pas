unit ulogon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ExtCtrls, JPEG, RxGIF;
type
  TfLogon = class( TForm )
    EditName: TEdit;
    EditUserid: TEdit;
    ComboBoxMEDDEPT: TComboBox;
    EditPassword: TEdit;
    Image1: TImage;
    Shape1: TShape;
    Shape2: TShape;
    Shape3: TShape;
    Image2: TImage;
    Image4: TImage;
    Image3: TImage;
    procedure EditUseridChange( Sender: TObject );
    procedure EditPasswordKeyPress( Sender: TObject; var Key: Char );
    procedure FormCreate( Sender: TObject );
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Image2Click(Sender: TObject);
    procedure Image4Click(Sender: TObject);
    procedure EditUseridKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
      FIsVerifiedUser: Boolean;
  public
//     FVerifiedUser: Boolean;
     Userid: String;
     Name: String;
     PASSWORD: String;
     GRADE: String;
     HOSPTYPE: String;
     GROUPW: String;
     GROUPB: String;
     SECRET: String;
     PWUPDTT: String;
     WORKDEPT: String;

     MyPassword: string;
      property IsVerifiedUser: Boolean read FIsVerifiedUser default False;
  end;

implementation

uses check, Comfunc, lgn_dta_m01_c, GB1112T;

{$R *.DFM}

procedure TfLogon.EditUseridChange( Sender: TObject );
var
   rows: Integer;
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
     EditName.Text := '';
     MyPassword := '';

     Userid     := '';
     Name       := '';
     PASSWORD   := '^^^^^';
     GRADE      := '';
     HOSPTYPE   := '';
     GROUPW     := '';
     GROUPB     := '';
     SECRET     := '';
     PWUPDTT    := '';
     WORKDEPT   := '';

     FIsVerifiedUser := False;
////
{
   if (Length(EditUserID.Text) >= 7) and (Length(EditUSERID.Text) <= 8)  then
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
            EditName.Text   := GB1112S.CDSetnm.FieldByName('NM').AsString;
         end;
      end;
      GB1112S.Free;
   end;
}   
//////////


     {
     ComboBoxMEDDEPT.Items.Clear();
     ComboBoxMEDDEPT.Enabled := False;
     ComboBoxMEDDEPT.Visible := False;
     }

     //if (Length(EditUserID.Text) >= 6) and (Length(EditUSERID.Text) <= 7) then begin
     if Length(EditUserID.Text)  = 7 then begin
{
        rows := lgn_dta_cousermt_qry02(EditUSERID.Text,
                                       va_hname,
                                       va_password);
}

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


        if res < 0 then begin
           ShowMessage('SQL Error in lgn_dta_cousermt_qry02');
           Exit;
        end;

        if res = 0 then begin
           Exit;
        end;

        EditName.Text := v_HNAME[0];
        MyPassword    := v_PASSWORD[0];

        Userid    := v_ID[0];
        Name      := v_HNAME[0];
        PASSWORD  := v_PASSWORD[0];
        GRADE     := v_HOSPTYPE[0];
        HOSPTYPE  := v_GROUPW[0];
        GROUPW    := v_GROUPB[0];
        GROUPB    := v_GRADE[0];
        SECRET    := v_SECRET[0];
        PWUPDTT   := v_PWUPDTT[0];
        WORKDEPT  := v_WORKDEPT[0];

        EditPassword.SetFocus;        
     end;
end;

procedure TfLogon.EditPasswordKeyPress( Sender: TObject; var Key: Char );
begin
     if Key = #13 then begin
        Key := #0;

        if EditPassword.Text <> '' then
           Image2Click(Image2);
     end;
end;

procedure TfLogon.FormCreate( Sender: TObject );
begin
     EditPassword.PasswordChar := '*';

     EditUserid.Text := '';
     EditPassword.Text := '';
     EditName.Text := '';

     FIsVerifiedUser := False;
end;

procedure TfLogon.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
end;

procedure TfLogon.Image2Click(Sender: TObject);
var
   rows: Integer;

   va_hname,
   va_password: Variant;
begin
     FIsVerifiedUser := False;

     if MyPassword = EditPassword.Text then begin
        FIsVerifiedUser := True;
        Close;
     end

     else begin
          rows := lgn_dta_cousermt_qry02(EditUSERID.Text,
                                         va_hname,
                                         va_password);
          if rows < 0 then begin
             ShowMessage('SQL Error in lgn_dta_cousermt_qry02');
             Exit;
          end;

          if rows > 0 then begin
             if va_password[0] = EditPassword.Text then begin
                FIsVerifiedUser := True;
                Close;
             end;
          end;

          EditName.Text := va_hname[0];
          MyPassword    := va_password[0];

          if not FIsVerifiedUser then begin
             MessageDlg('등록되지 않은 사용자 이거나 비밀번호가 틀립니다.'+ #13#13 +
                        '확인 하신 후 다시 입력하십시요.', mtInformation, [mbOk], 0);

             EditPassword.Clear;
             EditPassword.SetFocus;
          end;
     end;
end;

procedure TfLogon.Image4Click(Sender: TObject);
begin
     EditPassword.Text := '';
     Close;
end;

procedure TfLogon.EditUseridKeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then
        Key := #0;
end;

procedure TfLogon.FormShow(Sender: TObject);
var
   rows: Integer;

   va_sysdate: Variant;

   my_date: string;
begin
     //
     try
        rows := LGN_DTA_SYSDATE_QRY01(va_SYSDATE);
        if rows < 0 then begin
           Exit;
        end;
        if rows = 0 then
           my_date := FormatDateTime('yyyy/mm/dd', Date)
        else
            my_date := Copy(va_SYSDATE[0], 1, 10);

        //
        {
        if Copy(my_date, 6, 5) = '12/24' then begin
           Image1.Visible    := False;
           ImageXMas.Visible := True;

           Shape1.Left := 132;
           Shape1.Top  := 24;

           EditUserid.Left := 137;
           EditUserid.Top  := 28;

           EditName.Left   := 205;
           EditName.Top    := 28;

           Shape2.Left := 132;
           Shape2.Top  := 52;

           EditPassword.Left := 137;
           EditPassword.Top  := 57;

           Image2.Left := 68;
           Image2.Top  := 246;
        end
        else begin
        }
             Image1.Visible    := True;
             //ImageXMas.Visible := False;

             Shape1.Left := 140;
             Shape1.Top  := 159;
             EditUserid.Left := 145;
             EditUserid.Top  := 163;
             EditName.Left   := 213;
             EditName.Top    := 163;

             Shape2.Left := 140;
             Shape2.Top  := 190;
             EditPassword.Left := 145;
             EditPassword.Top  := 195;

             Image2.Left := 340;
             Image2.Top  := 158;
        //end;
     except

     end;
end;

end.

