unit POSUMAIL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids, Variants;

type
  TPOSFMAIL = class(TForm)
    Memo1: TMemo;
    Panel1: TPanel;
    LabelUSERID: TLabel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Edit1: TEdit;
    Edit2: TEdit;
    Panel5: TPanel;
    OpenDialog: TOpenDialog;
    Panel6: TPanel;
    BitBtnEXIT: TBitBtn;
    BitBtnSAVE: TBitBtn;
    StringGrid2: TStringGrid;
    BitBtnDONG: TBitBtn;
    Label1: TLabel;
    MailTo: TLabel;
    MailTo2: TLabel;
    RadioGroup1: TRadioGroup;
    Panel7: TPanel;
    LabelDEPT: TLabel;
    Panel8: TPanel;
    LabelFileName: TLabel;
    BitBtn3: TBitBtn;
    procedure BitBtnEXITClick(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Edit2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtnSAVEClick(Sender: TObject);
    procedure BitBtnDONGClick(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: string;
    { Private declarations }
  public
    { Public declarations }
    rwsFlag: Integer; //1:답장쓰기2:재전송3:편지쓰기
  end;

var
  POSFMAIL: TPOSFMAIL;

implementation

uses POSUMAIN, {ODET3020,} poswms_c, POSUSELU, POSUPANS, UNITVDEO, POSUDONG,
  ComFunc, DLLUnit;

{$R *.DFM}

procedure TPOSFMAIL.BitBtnEXITClick(Sender: TObject);
begin
  close;
end;

procedure TPOSFMAIL.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string;
  va_recid: Variant;
  va_dept: Variant;
  va_hname: Variant;
  i, rows: integer;
begin
  if key = 13 then begin
    if RadioGroup1.ItemIndex <> 0 then exit;
    LabelUSERID.Caption := '';
    rows := wms_dta_recid(Edit1.Text, va_recid, va_dept, va_hname);

    if RPC_ERROR('wms_dta_recid', rows) then Exit;

    if rows = 0 then begin
      MessageDlg('전산시스템에 존재하지 않는 사람입니다.' + chr(13) +
        '수신인을 다시 입력하세요.', mtWarning, [mbOK], 0);
      Edit1.Text := '';
      LabelUSERID.Caption := '';
      exit;
    end
    else if rows = 1 then begin
      LabelUSERID.Caption := va_recid[0];
      Edit2.SetFocus;
    end
    else if rows > 1 then begin
      POSFSELU := TPOSFSELU.Create(Self);
      try
        POSFSELU.UltraGrid1.RowCount := rows+1;
        for i := 0 to rows -1 do begin
          POSFSELU.UltraGrid1.Cells[0, i+1] := va_recid[i];
          POSFSELU.UltraGrid1.Cells[1, i+1] := va_hname[i];
          POSFSELU.UltraGrid1.Cells[2, i+1] := va_dept[i];
        end;
        POSFSELU.SHOWModal;
        if Tag = 1 then
          Edit2.SetFocus
        else if Tag = 2 then
          Edit1.SetFocus;
      finally
        FreeAndNil(POSFSELU);
      end;
    end;
  end;
end;

procedure TPOSFMAIL.Edit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = 13 then Memo1.SetFocus;
end;

procedure TPOSFMAIL.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name + ' 로그 기록에 실패하였습니다.');

  Tag := 0; //수신인 미선택
  if rwsFlag = 1 then begin
    RadioGroup1.Enabled := False;
    Label1.Visible := False;
    MailTo.Visible := False;
    MailTo2.Visible := False;
  end;
  if hint = '답장' then Memo1.SetFocus;
end;

procedure TPOSFMAIL.BitBtn3Click(Sender: TObject);
begin
  if OpenDialog.Execute then begin
    LabelFileName.Hint := OpenDialog.FileName;
    LabelFileName.Caption := ExtractFileName(OpenDialog.FileName);
  end;
end;

procedure TPOSFMAIL.BitBtnSAVEClick(Sender: TObject);
var
  v_workdate, v_userid, v_recid, v_rsltname, v_text: string;
  va_recid, va_dept, va_hname, va_file: Variant;
  msg: array[0..100] of Char;
  v_filename, v_extension: string;
  p_file: Pointer;
  i, cnt, l_size, AmountTransferred: Longint;
  F: file of Byte;
  SendCnt: Integer;
begin
  v_workdate := FormatDateTime('yyyy/MM/dd hh:mm:ss', Now);
  v_userid := g_Userid {POSFPANS.USERID};
  v_recid := LabelUSERID.Caption; //보여줌
  v_rsltname := Edit2.Text;
  v_text := Memo1.Text;
  SendCnt := 0;
  if Trim(v_rsltname) = '' then begin
    MessageBox(Handle, PChar('제목을 입력하십시요.'),
      PChar('메일 보내기'), MB_OK + MB_ICONINFORMATION);
    Edit2.SetFocus;
    exit;
  end;
  if Trim(v_recid) = '' then begin
    MessageBox(Handle, PChar('수신자를 입력하십시요.'),
      PChar('메일 보내기'), MB_OK + MB_ICONINFORMATION);
    Edit1.SetFocus;
    exit;
  end;
  if Trim(v_text) = '' then begin
    MessageBox(Handle, PChar('메일의 내용을 입력하십시요.'),
      PChar('메일 보내기'), MB_OK + MB_ICONINFORMATION);
    Memo1.SetFocus;
    exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    //개인메일인경우 수신자 확인
    if RadioGroup1.ItemIndex = 0 then begin

      cnt := wms_dta_recid(Edit1.Text, va_recid, va_dept, va_hname);
      //RPC_ERROR('wms_dta_recid',cnt);
      //if cnt < 0 then begin
      //    MessageDlg('wms_dta_recid오류',mtError,[mbOK],0);
      //    Exit;
      //end;
      if cnt = 0 then begin
        MessageBox(Handle, PChar('등록되지 않는 수신자입니다.'),
          PChar('메일 보내기'),
          MB_OK + MB_ICONSTOP);
        Edit1.SetFocus;
        exit;
      end
      else if cnt = 1 then begin
        LabelUSERID.Caption := va_recid[0];
      end
      else if cnt > 1 then begin //동명이인
        for i := 0 to cnt - 1 do
          if LabelUserid.Caption = va_recid[i] then
            break;

        if i >= cnt then begin
          POSFSELU := TPOSFSELU.Create(Self);
          try
            POSFSELU.UltraGrid1.RowCount := cnt+1;
            for i := 0 to cnt-1 do begin
              POSFSELU.UltraGrid1.Cells[0, i+1] := va_recid[i];
              POSFSELU.UltraGrid1.Cells[1, i+1] := va_hname[i];
              POSFSELU.UltraGrid1.Cells[2, i+1] := va_dept[i];
            end;
            POSFSELU.SHOWModal;
          finally
            FreeAndNil(POSFSELU);
          end;
        end;
      end;
      //수신자 확인
      if LabelUSERID.Caption = '' then begin
        MessageBox(Handle, PChar('등록되지 않는 수신자입니다.'),
          PChar('메일 보내기'),
          MB_OK + MB_ICONSTOP);
        Edit1.SetFocus;
        exit;
      end;
      //StringGrid2로 복사
      Clear_Record(StringGrid2);
      StringGrid2.Cells[0, 1] := Edit1.Text;
      StringGrid2.Cells[1, 1] := LabelUSERID.Caption;
      StringGrid2.Cells[2, 1] := LabelDEPT.Caption;
      StringGrid2.Cells[3, 1] := LabelUSERID.Caption;
    end;

    //첨부파일
    if (LabelFileName.Caption <> '') then begin
      v_filename := LabelFileName.Hint;

      AssignFile(F, v_filename);
      Reset(F);
      l_size := FileSize(F);

      if l_size > MAX_FILE_SIZE then begin
        MessageBox(Handle, PChar('선택된 파일이 너무 커서 첨부가 불가합니다.'),
          PChar('파일 첨부'), MB_OK + MB_ICONERROR);
        exit;
      end
      else if l_size > 0 then begin
        va_file := VarArrayCreate([0, l_size - 1], varByte);
        try
          p_file := VarArrayLock(va_file);
          BlockRead(F, p_file^, l_size, AmountTransferred);
        finally
          VarArrayUnLock(va_file);
        end;
        
        if l_size < AmountTransferred then begin
          MessageBox(Handle, PChar('알 수 없는 이유로 파일을 읽을 수 없습니다.'),
            PChar('파일 첨부'), MB_OK + MB_ICONERROR);
          exit;
        end;
      end;

      v_filename := Copy(LabelFileName.Caption, 1,
                         Pos(ExtractFileExt(LabelFileName.Caption), LabelFileName.Caption) -1);
      v_extension := ExtractFileExt(LabelFileName.Caption);
      if Length(v_filename) > MAX_PATH then v_filename := Copy(v_filename, 1, MAX_PATH);
      if length(v_extension) > 5 then v_extension := copy(v_filename, 1, 5);
    end
    else begin
      v_filename := '';
      v_extension := '';
      l_size := 0;
      p_file := nil;
    end;

    //첨부화일여부를 확인후 입력한다.
    if LabelFileName.Caption = '' then
      for i := 1 to StringGrid2.RowCount do begin
        v_recid := StringGrid2.Cells[1, i]; //수신ID
        if v_recid = '' then Continue;

        cnt := wms_dta_mail_i2(v_workdate, v_userid, v_recid,
          MakeEnteraStr(v_rsltname),
          MakeEnteraStr(v_text));
        //RPC_ERROR('wms_dta_mail_i2',cnt);
        if cnt <= 0 then Continue;
        SendCnt := SendCnt + 1; //보낸메일수 증가
      end
    else
      for i := 1 to StringGrid2.RowCount do begin
        v_recid := StringGrid2.Cells[1, i]; //수신ID
        if v_recid = '' then Continue;

        cnt := wms_dta_mail_i1(v_workdate, v_userid, v_recid,
          MakeEnteraStr(v_rsltname),
          MakeEnteraStr(v_text),
          v_filename, v_extension,
          l_size, p_file);
        //RPC_ERROR('wms_dta_mail_i1',cnt);
        if cnt <= 0 then Continue;
        SendCnt := SendCnt + 1; //보낸메일수 증가
      end;

    if SendCnt = StringGrid2.RowCount - 1 then
      MessageBox(Handle, PChar('메일이 발송되었습니다.'), PChar('메일'),
        MB_OK + MB_ICONINFORMATION)
    else if SendCnt = 0 then
      MessageBox(Handle, PChar('메일 발송에 실패하였습니다.'), PChar('메일'),
        MB_OK + MB_ICONERROR)
    else
      MessageBox(Handle, PChar(IntToStr(SendCnt) + ' 통의 메일이 발송되었습니다.'),
        PChar('메일'), MB_OK + MB_ICONINFORMATION);

  finally
    if (LabelFileName.Caption <> '') then CloseFile(F);
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFMAIL.BitBtnDONGClick(Sender: TObject);
begin
  if RadioGroup1.ItemIndex <> 1 then exit;
  if (POSFDONG = nil) then begin
    LabelUSERID.Caption := '';
    Edit1.Text := '';
    Application.CreateForm(TPOSFDONG, POSFDONG);
  end;
  POSFDONG.ShowModal;
end;

procedure TPOSFMAIL.RadioGroup1Click(Sender: TObject);
begin
  if RadioGroup1.ItemIndex = 1 then begin
    Edit1.Enabled := False;
    Edit1.Color := clBtnFace;
    BitBtnDONGClick(Sender);
  end
  else begin
    Edit1.Enabled := True;
    Edit1.Color := clWhite;
    LabelUSERID.Caption := '';
    Clear_Record(StringGrid2);
    MailTo.Caption := '';
    MailTo2.Caption := '';
    Edit1.SetFocus;
  end;
end;

procedure TPOSFMAIL.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
end;

end.

