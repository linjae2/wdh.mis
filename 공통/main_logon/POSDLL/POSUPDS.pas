unit POSUPDS;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Buttons, ExtCtrls;

type
  TPOSFPDS = class(TForm)
    Memo1: TMemo;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel3: TPanel;
    Panel6: TPanel;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    Edit1: TEdit;
    Panel7: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog: TOpenDialog;
    CheckBox1: TCheckBox;
    LabelFileName: TLabel;
    Panel5: TPanel;
    BitBtn3: TBitBtn;
    procedure CheckBox1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  POSFPDS: TPOSFPDS;

implementation

{$R *.dfm}

uses DateUtils, ComFunc, POSUPANS, UNITVDEO, poswms_c, DLLUnit;

procedure TPOSFPDS.CheckBox1Click(Sender: TObject);
begin
  DateTimePicker2.Enabled := not CheckBox1.Checked;
end;

procedure TPOSFPDS.FormCreate(Sender: TObject);
begin
  DateTimePicker1.Date := Date();
  DateTimePicker2.Date := IncYear(Date(), 1);  // 기본 1 년간 게시하는 것으로 한다.
end;

procedure TPOSFPDS.BitBtn3Click(Sender: TObject);
begin
  if OpenDialog.Execute then begin
    LabelFileName.Caption := ExtractFileName(OpenDialog.FileName);
    LabelFileName.Hint := OpenDialog.FileName;
  end
  else begin
    LabelFileName.Caption := '';
    LabelFileName.Hint := '';
  end;
end;

procedure TPOSFPDS.BitBtn1Click(Sender: TObject);
var
  workdate, fromdate, todate, title, atext, filename, Extension: string;
  l_size, AmountTransferred: LongInt;
  p_file: Pointer;
  F: file of Byte;
  va_file: Variant;
  rows: Integer;
begin
  if Trim(Edit1.Text) = '' then begin
    MessageBox(Handle, PChar('자료의 제목이 입력되지 않았습니다.'), PChar('자료실'),
                MB_OK+MB_ICONEXCLAMATION);
    Edit1.SetFocus();
    Exit;
  end;
  if Trim(Memo1.Text) = '' then begin
    MessageBox(Handle, PChar('자료의 내용이 입력되지 않았습니다.'), PChar('자료실'),
                MB_OK+MB_ICONEXCLAMATION);
    Memo1.SetFocus();
    Exit;
  end;
  if LabelFileName.Caption = '' then begin
    MessageBox(Handle, PChar('첨부 자료가 입력되지 않았습니다.'), PChar('자료실'),
                MB_OK+MB_ICONEXCLAMATION);
    Exit;
  end;

  workdate := FormatDateTime('yyyy/MM/dd hh:mm:ss', Now());
  fromdate := FormatDateTime('yyyy/MM/dd', DateTimePicker1.Date);
  if CheckBox1.Checked then todate := '2999/12/31'
  else todate := FormatDateTime('yyyy/MM/dd', DateTimePicker2.Date);
  title := Edit1.Text;
  atext := Memo1.Text;

  Screen.Cursor := crHourGlass;  
  try
    filename := LabelFileName.Hint;

    AssignFile( F, filename );
    Reset( F );
    try
      l_size := FileSize( F );

      if l_size > MAX_FILE_SIZE then begin
        MessageDLG( '선택된 File 이 너무 커서 첨부가 불가합니다.', mtWarning,
          [mbOk], 0 );
        Exit;
      end
      else if l_size > 0 then begin
        va_file := VarArrayCreate( [0, l_size - 1], varByte );
        try
          p_file := VarArrayLock( va_file );
          BlockRead( F, p_file^, l_size, AmountTransferred );
        finally
          VarArrayUnLock( va_file );
        end;

        if l_size < AmountTransferred then begin
          MessageDlg( 'File Load 실패!', mtError, [mbOK], 0 );
          Exit;
        end;
      end;
    finally
      CloseFile(F);
    end;

    filename := StringReplace(LabelFileName.Caption, ExtractFileExt(LabelFileName.Caption),
                    '', [rfReplaceAll]);
    Extension := ExtractFileExt(LabelFileName.Caption);

    if length( filename ) > 20 then filename := copy( filename, 1, 20 );
    if length( extension ) > 5 then extension := copy( filename, 1, 5 );

    rows := pos_dta_posfpann_i01( workdate, g_userid, 'X', fromdate, todate,
               MakeEnteraStr( title ), MakeEnteraStr( atext ),
               filename, extension, l_size, p_file );

    if Rpc_Error( 'pos_dta_posfpann_i01', rows ) then Exit;

    MessageBox(Handle, PChar('저장 되었습니다.'), PChar('저장'),
                MB_OK+MB_ICONINFORMATION);

    POSFPANS.GetPdsList();
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPDS.BitBtn2Click(Sender: TObject);
begin
  Close();
end;

procedure TPOSFPDS.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

procedure TPOSFPDS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  POSFPDS := nil;
end;

end.
