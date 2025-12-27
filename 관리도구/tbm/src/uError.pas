unit uError;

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
   StdCtrls,
   Buttons,
   ExtCtrls,
   QuickRpt,
   QRCtrls,
   jpeg,
   Clipbrd;

type
   TfrmError = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      ChildBand1: TQRChildBand;
      QRImage1: TQRImage;
      Panel3: TPanel;
      BitBtn2: TBitBtn;
      BitBtn3: TBitBtn;
      QRLabel1: TQRLabel;
      QRSysData1: TQRSysData;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRLabel2: TQRLabel;
      QRShape3: TQRShape;
      QRLabel3: TQRLabel;
      QRSysData2: TQRSysData;
      Panel8: TPanel;
      Image1: TImage;
      Panel6: TPanel;
      Panel7: TPanel;
      Panel9: TPanel;
      m_system: TMemo;
      Panel4: TPanel;
      Panel5: TPanel;
      m_user: TMemo;
      BitBtn4: TBitBtn;
      QRLabel4: TQRLabel;
      st_msg: TStaticText;
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn4Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure m_userEnter(Sender: TObject);
      procedure m_userExit(Sender: TObject);
    procedure st_msgClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   frmError: TfrmError;

implementation

{$R *.dfm}

procedure TfrmError.BitBtn2Click(Sender: TObject);
begin
   self.QuickRep1.Preview;

end;

procedure TfrmError.BitBtn4Click(Sender: TObject);
begin
   try
      //      if (MessageDlg('이미지를 교체하시겠습니까?' + #13 + #10 + '' + #13 + #10 + '오류가 발생 캡쳐화면을 직접 화면캡쳐한 이미지로 교체합니다.', mtConfirmation, [mbYes, mbNo], 0) <> mrYes) then
      //         exit;
      self.Image1.Picture.Assign(Clipboard);
      self.QRImage1.Picture.Assign(Clipboard);

      BitBtn2.Click;
   except
   end;
end;

procedure TfrmError.BitBtn3Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmError.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TfrmError.FormDestroy(Sender: TObject);
begin
   frmError := nil;
end;

procedure TfrmError.m_userEnter(Sender: TObject);
begin
   st_msg.Visible := False;
end;

procedure TfrmError.m_userExit(Sender: TObject);
begin
   st_msg.Visible := not SameText(Trim(m_user.Text), EmptyStr);
end;

procedure TfrmError.st_msgClick(Sender: TObject);
begin
   st_msg.Visible := False;
   m_user.SetFocus;
end;

end.

