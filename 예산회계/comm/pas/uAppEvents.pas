{/*

기능
    1. 사용자 정의 에러처리
    2. 디비그리드 휠마우스 이벤트 처리

사용방법.
    1. 프로젝트(.dpr)파일에 uError와 uAppEvents를 프로젝트 파일로 추가.

    2. 메인폼 implementation의 uses 절에 uAppEvents 지정.

    3. 메인 폼의 formcreate이벤트에 기술..
      var
         myAppEvent: TMyAppEvents;
      begin
         myAppEvent := TMyAppEvents.Create;
         try
            myAppEvent.Init;
         finally
            FreeAndNil(myAppEvent);
         end;

*/}

unit uAppEvents;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   Buttons,
   ExtCtrls,
   QuickRpt,
   QRCtrls,
   jpeg,
   Clipbrd,
   Grids,
   DBGrids;

type
   TMyAppEvents = class
      procedure Init;
   private
   public
      procedure MyExceptionDebug(Sender : TObject; E : Exception);
      procedure MOUSEwheelMessage(var Msg : TMsg; var Handled : Boolean);
   end;

implementation
uses
   GCCommon,
   uError;

procedure TMyAppEvents.Init;
begin
   Application.OnException := Self.MyExceptionDebug;
   Application.OnMessage := Self.MOUSEwheelMessage;
end;

procedure TMyAppEvents.MyExceptionDebug(Sender : TObject; E : Exception);
var
   bmp : tbitmap;
   i : integer;
   ErrMsg : string;
   SenderClassName : string;
begin
   bmp := tbitmap.Create;
   try
      // 메인폼의 활성된 mdi child폼이 있을경우
      if Application.MainForm.ActiveMDIChild <> nil then
         bmp.Assign(Application.MainForm.ActiveMDIChild.GetFormImage) // child 폼의 이미지를 캡쳐한다.
      else
         if Sender.ClassType = TForm then         // 현재메시지를 발생시킨 객체가 폼이면 이미지를 캡쳐한다.
         bmp.Assign(TForm(Sender).GetFormImage);

      // 에러메시지를 보여줄 폼을 생성한다.
      if not Assigned(frmError) then
         frmError := TfrmError.Create(Application);

      with frmError do
      begin

         if pos('not a valid floating point value', e.Message) > 0 then
         begin
            SetSimpleMessage(
               '숫자를 입력해야할 곳에 숫자이외의 문자가 입력되었습니다.' + #13#10
               + '콤마(,)및 화폐단위 표시등을 제외하고 숫자만 입력하십시오.' + #13#10
               + '입력예) -123000 또는 348500 등과 같이 입력하십시오.');
         end
         else
         begin
            SetSimpleMessage(e.Message);
         end;

         SenderClassName := Sender.ClassName;
         // 메모리상에 캡쳐된 이미지를 이미지 컨트롤로 대입한다.
         Image1.Picture.Assign(bmp);
         QRImage1.Picture.Assign(bmp);
         // 에러내용을 표시한다.
         m_system.Lines.Add('에러위치 : ' + ActiveMDIChild.Caption);
         m_system.Lines.Add('객 체 명 : ' + SenderClassName);

         SenderClassName := UpperCase(SenderClassName);
         if SameText(SenderClassName, 'TDBGRID') then
            m_system.Lines.Add('           ' + TDBGrid(Sender).Owner.Name + ' in ' + TDBGrid(Sender).Name);

         m_system.Lines.Add('메 시 지 : ' + e.ClassName);
         m_system.Lines.Add('           ' + e.Message);
         m_system.Lines.Add('발생시각 : ' + DateTimeToStr(now));
         m_system.Lines.Add('사 용 자 : ' + s_UserID + '-' + s_UserNM);

         QRLabel1.Caption := m_system.Text;
         QRLabel2.Caption := m_user.Text;

         // 메인폼이 mdi이면 활성화되어있는 child 폼 리스트를 구한다.
         if Application.MainForm.FormStyle = fsMDIForm then
         begin
            QRLabel4.Lines.Add('실행중인 프로그램 목록');

            for i := 0 to Application.MainForm.MDIChildCount - 1 do
            begin
               //if Application.MainForm.MDIChildren[i].ClassType = TmyQRPreview then
               if Application.MainForm.MDIChildren[i].FormStyle = fsStayOnTop then
                  Application.MainForm.MDIChildren[i].FormStyle := fsNormal;

               QRLabel4.Lines.Add(Application.MainForm.MDIChildren[i].Caption);
            end;

            QRLabel4.Caption := QRLabel4.Lines.Text;
         end;

      end;

   finally
      bmp.FreeImage;
      bmp.Free;
   end;

end;

procedure TMyAppEvents.MOUSEwheelMessage(var Msg : TMsg; var Handled : Boolean);
var
   Form : TForm;
   Control : TControl;

begin
   try
      if Msg.Message = WM_MOUSEwheel then
      begin
         Form := Screen.ActiveForm;
         if (Form <> nil) and (Form.FormStyle in [fsNormal, fsMDIChild, fsStayOnTop]) then
         begin
            Control := Form.ActiveControl;
            if (Control <> nil) and (pos('DBGrid', Control.ClassName) > 0) then
            begin
               if Msg.wParam > 0 then
               begin
                  keybd_event(VK_UP, VK_UP, 0, 0);
                  keybd_event(VK_UP, VK_UP, KEYEVENTF_KEYUP, 0);
               end
               else
               begin
                  if Msg.wParam < 0 then
                  begin
                     keybd_event(VK_DOWN, VK_DOWN, 0, 0);
                     keybd_event(VK_DOWN, VK_DOWN, KEYEVENTF_KEYUP, 0);
                  end;
               end;

               Control.Invalidate;
            end;
         end;
      end;
   except
   end;
end;

end.
