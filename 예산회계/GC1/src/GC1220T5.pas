unit GC1220T5;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   FileCtrl;

type
   TGC1220S5 = class(TForm)
      DirectoryListBox1: TDirectoryListBox;
      Panel2: TPanel;
      Label1: TLabel;
      Panel3: TPanel;
      DriveComboBox1: TDriveComboBox;
      Panel4: TPanel;
      Panel1: TPanel;
      BitBtn1: TBitBtn;
      BitBtn3: TBitBtn;
      BitBtn2: TBitBtn;
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn3Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC1220S5: TGC1220S5;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT,
   GC1220T,
   GEWait;

{$R *.DFM}

//*------------( 전체 저장 )---------------*//

procedure TGC1220S5.BitBtn1Click(Sender: TObject);
var
   sString, fName: string;
   fTextFile: TextFile;
begin
   GC1220S5.Visible := False;

   fName := Label1.Caption + '\' + 'temp.txt';    // 저장될 디렉토리 및 파일
   // 지출예정일자를 파일 이름으로 줌.
   Screen.Cursor := crHourGlass;
   GEWaitFrm := TGEWaitFrm.Create(Application);
   GEWaitFrm.lbl_Message.Caption := '파일을 저장중 입니다...';
   GEWaitFrm.Show;
   Application.ProcessMessages;

   with GC1220S.CDSet3 do
   begin
      Close;
      Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(GC1220S.DTP1.Date);
      Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(GC1220S.DTP2.Date);
      Parameters.ParamByName('iOG_DTE1').Value := DateToStr2(GC1220S.DTP1.Date);
      Parameters.ParamByName('iOG_DTE2').Value := DateToStr2(GC1220S.DTP2.Date);
      Parameters.ParamByName('iCHECK_NO1').Value := ''; // 일단 수표번호 조회제외.
      Parameters.ParamByName('iCHECK_NO2').Value := ''; // 일단 수표번호 조회제외.
      Open;
   end;

   if GC1220S.CDSet3.RecordCount < 1 then
   begin
      Screen.Cursor := crDefault;
      GEWaitFrm.lbl_Message.Caption := '지금 해당 작업을 처리하고 있습니다.';
      GEWaitFrm.Close;
      MessageDlgTimer('조건에 맞는 자료가 없습니다.');
      Exit;
   end;

   AssignFile(fTextFile, fName);

   try
      Rewrite(fTextFile);
   except
      Screen.Cursor := crDefault;
      GEWaitFrm.lbl_Message.Caption := '지금 해당 작업을 처리하고 있습니다.';
      GEWaitFrm.Close;
      MessageDlgTimer('문제가 발생했습니다.디렉토리를 확인하세요');
      Exit;
   end;

   with GC1220S.CDSet3 do
   begin
      while not eof do
      begin
         sString := '';
         sString := FieldByName('VENDOR_CD').AsString + ',' //사업자번호
         + FieldByName('VENDOR_NM').AsString + ',' //사업자명
         + FieldByName('MBRNO').AsString + ','    //가맹점번호
         + FieldByName('C_MONY').AsString + ','   //지출금액 (입고금액-지체상금)
         + FieldByName('FIS_DTE').AsString;       //만기일자
         WriteLn(fTextFile, sString);

         Next;
      end;
   end;                                           //with end

   CloseFile(fTextFile);                          //File Close

   Screen.Cursor := crDefault;
   GEWaitFrm.lbl_Message.Caption := '지금 해당 작업을 처리하고 있습니다.';
   GEWaitFrm.Close;

   MessageDlg('파일로 저장하였습니다!!', mtInformation, [mbOK], 0);
   BitBtn2Click(Sender);
end;

procedure TGC1220S5.BitBtn2Click(Sender: TObject);
begin
   close;
end;

procedure TGC1220S5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

//*------( 부분저장)------------*//

procedure TGC1220S5.BitBtn3Click(Sender: TObject);
var
   sString, fName: string;
   fTextFile: TextFile;
   bm: TBookMark;
begin
   GC1220S5.Visible := False;

   fName := Label1.Caption + '\' + 'temp_part.txt'; // 저장될 디렉토리 및 파일
   // 지출예정일자를 파일 이름으로 줌.
   Screen.Cursor := crHourGlass;
   GEWaitFrm := TGEWaitFrm.Create(Application);
   GEWaitFrm.lbl_Message.Caption := '파일을 저장중 입니다...';
   GEWaitFrm.Show;
   Application.ProcessMessages;

   {
   with GC1220S.CDSet10 do begin
     Close;
     Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(GC1220S.DTP1.Date);
     Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(GC1220S.DTP2.Date);
     Parameters.ParamByName('iOG_DTE1').Value := DateToStr2(GC1220S.DTP1.Date);
     Parameters.ParamByName('iOG_DTE2').Value := DateToStr2(GC1220S.DTP2.Date);
     Parameters.ParamByName('iCHECK_NO1').Value := ''; // 일단 수표번호 조회제외.
     Parameters.ParamByName('iCHECK_NO2').Value := ''; // 일단 수표번호 조회제외.
     Open;
   end;
   }

 //  if GC1220S.CDSet10.RecordCount < 1 then begin
   if GC1220S.CDSet11.RecordCount < 1 then
   begin
      Screen.Cursor := crDefault;
      GEWaitFrm.lbl_Message.Caption := '지금 해당 작업을 처리하고 있습니다.';
      GEWaitFrm.Close;
      MessageDlgTimer('조건에 해당하는 자료가 없습니다.');
      Exit;
   end;

   try
      AssignFile(fTextFile, fName);

      try
         Rewrite(fTextFile);
      except
         try
         CloseFile(fTextFile)except
         end;

         Screen.Cursor := crDefault;
         GEWaitFrm.lbl_Message.Caption := '지금 해당 작업을 처리하고 있습니다.';
         GEWaitFrm.Close;
         MessageDlgTimer('문제가 발생했습니다.디렉토리를 확인하세요');
         Exit;
      end;

      try
         bm := GC1220S.CDSet11.GetBookmark;
         GC1220S.CDSet11.DisableControls;

         GC1220S.CDSet11.First;
         with GC1220S.CDSet11 do
         begin
            while not eof do
            begin
               sString := '';
               sString := FieldByName('VENDOR_CD').AsString + ',' //사업자번호
               + FieldByName('VENDOR_NM').AsString + ',' //사업자명
               + FieldByName('MBRNO').AsString + ',' //가맹점번호
               + FieldByName('C_MONY').AsString + ',' //지출금액 (입고금액-지체상금)
               + FieldByName('FIS_DTE').AsString; //만기일자
               WriteLn(fTextFile, sString);

               Next;
            end;
         end;                                     //with end
      finally
         if GC1220S.CDSet11.BookmarkValid(bm) then
            GC1220S.CDSet11.GotoBookmark(bm);
         GC1220S.CDSet11.FreeBookmark(bm);
         GC1220S.CDSet11.EnableControls;
      end;

      CloseFile(fTextFile);                       //File Close
      Screen.Cursor := crDefault;
      GEWaitFrm.lbl_Message.Caption := '지금 해당 작업을 처리하고 있습니다.';
      GEWaitFrm.Close;

      MessageDlg('파일로 저장하였습니다!!', mtInformation, [mbOK], 0);
      BitBtn2Click(Sender);

   except
      try
      CloseFile(fTextFile)except
      end;
   end;
end;

end.
