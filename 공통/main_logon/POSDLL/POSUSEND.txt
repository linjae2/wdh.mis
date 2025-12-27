unit POSUSEND;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls, IniFiles;

type
  TPOSFSEND = class(TForm)
    StringGrid2: TStringGrid;
    Panel1: TPanel;
    BitBtnDELETE: TBitBtn;
    BitBtnCLOSE: TBitBtn;
    Splitter1: TSplitter;
    Memo2: TMemo;
    BitBtn4: TBitBtn;
    Image1: TImage;
    LabelFILENAME: TLabel;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure BitBtnCLOSEClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure BitBtnDELETEClick(Sender: TObject);
    procedure StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure StringGrid2DblClick(Sender: TObject);
    procedure StringGrid2SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure BitBtn4Click(Sender: TObject);
    procedure StringGrid2Click(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    LoginTime: String;
    WorkDir : String;
    AttachFiles:TStringList;  
    procedure DownLoad_MAIL;
    function  Execute_MAIL :Integer;
  public
    procedure Get_SEND;
    procedure GetDetail(Row:Integer ; Sender:TObject);
    { Public declarations }
  end;

var
  POSFSEND: TPOSFSEND;

implementation

uses FmxUtils,POSUMAIL,POSUPANS,{ODET3020,}UNITVDEO,poswms_c, ComFunc,
  ConfirmUnit, ShellAPI, DLLUnit;

{$R *.DFM}

function INI_HANDLE(Operation,ExtName,Path :string ): String;
var Ini : TiniFile;
begin
  with TIniFile.Create('..\cfg\ocs.ini') do
    try
      if Operation = 'READ' then
        Result := ReadString('ExecFile_Management', ExtName, '')
      else if Operation = 'WRITE' then
        WriteString('ExecFile_Management', ExtName, Path);
    finally
      Free;
    end;
end;

procedure TPOSFSEND.BitBtnCLOSEClick(Sender: TObject);
begin
    close;
end;

procedure TPOSFSEND.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
end;

procedure TPOSFSEND.FormCreate(Sender: TObject);
begin
    //발신함 화면의 제목을 정한다.
    StringGrid2.ColCount := 9;
    with StringGrid2 do
    begin
         Cells[0,0] := '작성일시';
         Cells[1,0] := '제    목';
         Cells[2,0] := '수신자';
         Cells[3,0] := '부    서';
         Cells[4,0] := '개봉일자';
         Cells[5,0] := '작업자';   ColWidths[5] := -1;
         Cells[6,0] := 'filename'; ColWidths[6] := -1;
         Cells[7,0] := '첨부';     ColWidths[7] := 40;
                                   ColWidths[8] := -1;
    end;
    //발신함을 가져온다.
    Get_SEND;
    //초기화면을 구성한다.
    Memo2.Clear;
end;


procedure TPOSFSEND.Get_SEND;
var  i,cnt : integer;
     msg :array [0..100] of char;
     v_userid:string;
var  va_workdate,va_rsltname,va_recid, va_hname,va_deptname,
     va_recdate,va_filename,va_extension  : Variant;
begin
     v_userid := g_Userid; //POSFPANS.USERID;

     cnt := wms_dta_send(v_userid,
           	          va_workdate, va_rsltname , va_recid   , va_hname,
                          va_deptname, va_recdate  , va_filename, va_extension);
     if RPC_ERROR('wms_dta_send', cnt) then Exit;
     {
     if dce_error(msg) <> 0 then begin
        MessageDlg('RPC ERROR :wms_dta_send'+ chr(13)+msg,mtError,[mbOK],0);
        exit;
     end;
     if cnt < 0 then begin
        MessageDlg('DataBase Error ==> ' + IntToStr(cnt),mtError,[mbOK],0);
        exit;
     end;
     }
     //Data가 없으면 끝낸다.
     if cnt = 0 then
     begin
         StringGrid2.RowCount   := 2;
         StringGrid2.Cells[0,1] := '';
         StringGrid2.Cells[1,1] := '';
         StringGrid2.Cells[2,1] := '';
         StringGrid2.Cells[3,1] := '';
         StringGrid2.Cells[4,1] := '';
         StringGrid2.Cells[7,1] := '';
         StringGrid2.Cells[8,1] := '';
         exit;
     end;
     //가져온 값의 총갯수를 보낸다.
     StringGrid2.RowCount := cnt+1;
     //가져온 값을 화면에 보낸다.
     with StringGrid2 do begin
         for i := 1 to cnt do begin
             Cells[0,i] :=  va_workdate[i-1];
             Cells[1,i] :=  va_rsltname[i-1];
             Cells[2,i] :=  va_hname[i-1];
             Cells[3,i] :=  va_deptname[i-1];
             Cells[4,i] :=  va_recdate[i-1];
             Cells[5,i] :=  v_userid;
             if (va_filename[i-1] <> '') then
                Cells[6,i] :=  va_filename[i-1]+ va_extension[i-1];
             if Cells[6,i] <> '' then Cells[7,i] := '【첨】';
             Cells[8,i] :=  va_recid[i-1];
         end;
     end;
end;


procedure TPOSFSEND.BitBtnDELETEClick(Sender: TObject);
var  cnt : integer;
begin
  if StringGrid2.Cells[0, StringGrid2.Row] = '' then Exit;
  
     if MessageBox(Handle, PChar('발송된 메일 내역을 삭제하시겠습니까?'),
                 PChar('발송 메일 삭제'), MB_YESNO+MB_ICONQUESTION) = ID_NO then Exit;
     try
     Screen.Cursor := crHourGlass;

     cnt := wms_dta_send_del(StringGrid2.Cells[0,StringGrid2.Row],//workdate
                             StringGrid2.Cells[5,StringGrid2.Row],//userid
                             StringGrid2.Cells[8,StringGrid2.Row]);//recid
     if RPC_ERROR('wms_dta_send_del', cnt) then Exit;
     {
     if dce_error(msg) <> 0 then begin
        MessageDlg('RPC ERROR :wms_dta_send_del'+ chr(13)+msg,mtError,[mbOK],0);
        exit;
     end;

     if cnt < 0 then begin
        MessageDlg('DataBase Error ==> ' + IntToStr(cnt),mtError,[mbOK],0);
        exit;
     end;
     }
     //다시조회한다.
     Get_SEND;
     if StringGrid2.Cells[4,StringGrid2.Row] = '' then POSFPANS.GetNewMail
     else                                              POSFPANS.GetOldMail;
     MessageBox(Handle, PChar('메일이 삭제되었습니다.'),
       PChar('삭제'), MB_OK+MB_ICONINFORMATION);
     finally
        Screen.Cursor := crDefault;
     end;
end;


procedure TPOSFSEND.StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
     //TITLE 변경
     ALLDrawCell(Sender,Col, Row, Rect, State);
end;

procedure TPOSFSEND.StringGrid2DblClick(Sender: TObject);
begin
    GetDetail(StringGrid2.Row,Sender);
end;

procedure TPOSFSEND.StringGrid2SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
    Memo2.clear;
end;


procedure TPOSFSEND.GetDetail(Row:Integer ; Sender:TObject);
var cnt     :integer;
var va_text  :Variant;
var msg      :array [0..100] of char;
begin
  if StringGrid2.Cells[0, Row] = '' then Exit;
  
    cnt := wms_dta_mail_text(StringGrid2.Cells[0,Row], //workdate
                             StringGrid2.Cells[5,Row], //userid
                             va_text);
    if RPC_ERROR('wms_dta_mail_text', cnt) then Exit;
    {
    if dce_error(msg) <> 0 then begin
       MessageDlg('RPC ERROR :wms_dta_mail_text'+ chr(13)+msg,mtError,[mbOK],0);
       exit;
    end;
    if cnt < 0 then begin
       MessageDlg('DataBase Error ==> ' + IntToStr(cnt),mtError,[mbOK],0);
       exit;
    end;
    }
    //화면에 보낸다.
    Memo2.Lines.Clear;
    Memo2.Lines.Add(va_text[0]);

    //첨부파일 여부
    if StringGrid2.Cells[6,StringGrid2.Row] <> '' then
    begin
         LabelFILENAME.Caption := StringGrid2.Cells[6,StringGrid2.Row];
         LabelFILENAME.Hint    := Copy(StringGrid2.Cells[6,StringGrid2.Row],
                                       Pos('.',StringGrid2.Cells[6,StringGrid2.Row])+1,
                                       Length(StringGrid2.Cells[6,StringGrid2.Row])  );
         Image1.Visible := True;
    end
    else begin
         LabelFILENAME.Caption := '';
         LabelFILENAME.Hint    := '';
         Image1.Visible := False;
    end;
end;


procedure TPOSFSEND.BitBtn4Click(Sender: TObject);
begin
    StringGrid2DblClick(Sender);
end;

procedure TPOSFSEND.StringGrid2Click(Sender: TObject);
begin
    StringGrid2DblClick(Sender);
end;

procedure TPOSFSEND.Image1Click(Sender: TObject);
var  ExecHandle :Integer;
begin
     if LabelFILENAME.Caption = '' then exit;
     DownLoad_MAIL;
     ExecHandle := Execute_MAIL;
end;

procedure TPOSFSEND.DownLoad_MAIL;
var l_file_size,rows ,i: Longint;
    p_file: Pointer;
    F : File of Byte;
    v_workdate,v_userid: String;
    va_filename,va_extension: Variant;
    AmtTransferred : Integer   ;
begin
     try
     Screen.Cursor := crHourGlass;
     if LabelFILENAME.Caption = '' then  Exit;

     SetCurrentDir(TempDir);
     v_workdate := StringGrid2.Cells[0,StringGrid2.Row];
     v_userid   := StringGrid2.Cells[4,StringGrid2.Row];
     rows := wms_dta_file_s(' mdxmailt ',//v_table: String;
                             v_workdate ,//'yyyy/mm/dd hh24:mi:ss'
                             v_userid,
	                     va_filename,va_extension,
	                     l_file_size,p_file);

     RPC_ERROR('wms_dta_file_s',rows);
     if rows <= 0 then exit;

     if l_file_size > 0 then begin
         //여기서 path 지정 확인
         AssignFile(F,LabelFILENAME.Caption);
         Rewrite(F);

         BlockWrite(F,p_file^, l_file_size,AmtTransferred);
         CloseFile(F);
         if l_file_size < AmtTransferred then begin
             MessageDLG('Loading Error'+chr(13)+'File 내려받기 중 실패!',mtError,[mbOk],0);
             LabelFILENAME.Hint := '' ;
             Exit;
         end;
     end
     else begin
         MessageDLG('Loading Error'+chr(13)+'File 내려받기 중 실패!',mtError,[mbOk],0);
         LabelFILENAME.Hint := '' ;
         Exit;
     end;
     AttachFiles.Add(LabelFILENAME.Caption);

     finally
         Screen.Cursor := crDefault;
     end;
end;

function  TPOSFSEND.Execute_MAIL :Integer;
var ExecFileName : String;
    ToFile : String;
begin
  if LabelFILENAME.Caption = '' then exit;

  case CustomMessageBox('작업 선택', '원하시는 작업을 선택하십시요.') of
    // 열기
    ID_OK: begin
        ShellExecute(Handle, nil, PChar(TempDir + LabelFileName.Caption), nil, nil, SW_SHOWNORMAL);
      end;
    // 저장
    ID_YES: begin
        SaveDialog.FileName := LabelFileName.Caption;
        if SaveDialog.Execute then begin
          ToFile := SaveDialog.FileName;
          CopyFile(TempDir + LabelFileName.Caption, ToFile);
        end;
      end;
    // 취소
    ID_CANCEL: ;
  end;
  {
     if  LabelFILENAME.Hint = '' then exit;

     try
     Screen.Cursor := crHourGlass;
     Result :=  0;

     if UpperCase(LabelFILENAME.Hint) <> 'EXE' then begin
         ExecFileName :=  INI_HANDLE('READ',UpperCase(LabelFILENAME.Hint),'');

         if ExecFileName = '' then begin
            if (MessageDLG('연결 프로그램이 등록되어 있지 않습니다.'+ chr(13)+chr(13)+
                           '연결 프로그램을 등록하시겠습니까?',mtConfirmation,[mbYes,mbNo],0) = mrYes ) then
            begin
                OpenDialog.Title := '연결 프로그램 찾기';
                if OpenDialog.Execute  then
                    ExecFileName := OpenDialog.FileName;
                    INI_HANDLE('WRITE',UpperCase(LabelFILENAME.Hint),ExecFileName);
            end
            else exit;
         end;
         Result := ExecuteFile(ExecFileName,TempDIR+LabelFILENAME.Caption,'',SW_SHOW);
     end
     else begin
         if (MessageDLG('실행 파일을 저장하시겠습니까?',mtConfirmation,[mbYes,mbNo],0) = mrYes ) then
         begin
             SaveDialog.FileName := LabelFILENAME.Caption;
             if SaveDialog.Execute then begin
                ToFile := SaveDialog.FileName;
                CopyFile(TempDIR+LabelFILENAME.Caption, ToFile); // Full Path +File NAME
             end;
         end;
         Result := ExecuteFile(TempDIR+LabelFILENAME.Caption,'','',SW_SHOW);
     end;
     finally
        Screen.Cursor := crDefault;
     end;
  }     
end;


procedure TPOSFSEND.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

end.
