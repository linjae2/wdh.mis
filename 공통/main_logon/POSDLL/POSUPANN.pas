unit POSUPANN;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Variants;

type
  TPOSFPANN = class( TForm )
    Memo1: TMemo;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel3: TPanel;
    Panel6: TPanel;
    OpenDialog: TOpenDialog;
    Panel7: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    ComboBox1: TComboBox;
    Edit1: TEdit;
    LabelFileName: TLabel;
    Panel8: TPanel;
    BitBtn3: TBitBtn;
    procedure BitBtn2Click( Sender: TObject );
    procedure BitBtn1Click( Sender: TObject );
    procedure FormCreate( Sender: TObject );
    procedure Edit1KeyDown( Sender: TObject; var Key: Word;
      Shift: TShiftState );
    procedure BitBtn3Click( Sender: TObject );
    procedure DateTimePicker1KeyDown( Sender: TObject; var Key: Word;
      Shift: TShiftState );
    procedure DateTimePicker2KeyDown( Sender: TObject; var Key: Word;
      Shift: TShiftState );
    procedure ComboBox1KeyDown( Sender: TObject; var Key: Word;
      Shift: TShiftState );
    procedure DateTimePicker1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
  public
    { Public declarations }
  end;

var
  POSFPANN: TPOSFPANN;

implementation

uses POSUMAIN, smrposwms_c, poswms_c, POSUPANS, UNITVDEO, ComFunc, DateUtils,
  DLLUnit;

{$R *.DFM}

procedure TPOSFPANN.BitBtn2Click( Sender: TObject );
begin
  close;
end;

procedure TPOSFPANN.BitBtn1Click( Sender: TObject );
var
  v_workdate, v_userid, v_fromdate: string;
  v_enddate, v_rsltname, v_text: string;
  v_filename, v_extension: string;
  i, rows, l_size, AmountTransferred: Longint;
  p_file: Pointer;
  F: file of Byte;
  va_file: Variant;
begin
  //필요한 값을 가져온다.
  v_workdate := FormatDateTime( 'yyyy/mm/dd hh:mm:ss', Now );
  v_userid := g_userid;
  v_fromdate := FormatDateTime( 'yyyy/mm/dd', DateTimePicker1.Date );

  //전산개선요구및 응답은 기간을 1년을 연장 시킨다.
  {
  if ( ComboBox1.ItemIndex = 1 ) or
    ( ComboBox1.ItemIndex = 2 ) or
    ( ComboBox1.ItemIndex = 7 ) then
    v_enddate := FormatDateTime( 'yyyy/mm/dd', DateTimePicker2.Date + 365 )
  else
  }
    v_enddate := FormatDateTime( 'yyyy/mm/dd', DateTimePicker2.Date );

  v_rsltname := Edit1.Text;
  v_text := Memo1.Text;

  if ComboBox1.ItemIndex = -1 then begin
    MessageDlg( '구분을 선택해 주십시요.', mtInformation, [mbOK], 0 );
    ComboBox1.SetFocus;
    exit;
  end;

  if Trim( v_rsltname ) = '' then begin
    MessageDlg( '제목을 입력하세요.', mtInformation, [mbOK], 0 );
    Edit1.SetFocus;
    exit;
  end;

  if Trim( v_text ) = '' then begin
    MessageDlg( '내용을 입력하세요.', mtInformation, [mbOK], 0 );
    Memo1.SetFocus;
    exit;
  end;
  //##############################################################################
  try
    Screen.Cursor := crHourGlass;
    if ( LabelFileName.Caption <> '' ) then begin
      v_filename := LabelFileName.Hint;
      AssignFile( F, v_filename );
      Reset( F );
      l_size := FileSize( F );

      if l_size > MAX_FILE_SIZE then begin
        MessageDLG( '선택된 File 이 너무 커서 첨부가 불가합니다.', mtWarning,
          [mbOk], 0 );
        exit;
      end
      else if l_size > 0 then begin
        va_file := VarArrayCreate( [0, l_size - 1], varByte );
        p_file := VarArrayLock( va_file );
        BlockRead( F, p_file^, l_size, AmountTransferred );

        VarArrayUnLock( va_file );
        if l_size < AmountTransferred then begin
          MessageDlg( 'File Load 실패!', mtError, [mbOK], 0 );
          exit;
        end;
      end;

      v_filename := Copy(LabelFileName.Caption, 1,
                         Pos(ExtractFileExt(LabelFileName.Caption), LabelFileName.Caption) -1);
      v_extension := ExtractFileExt( LabelFileName.Caption );
      if length( v_filename ) > MAX_PATH then v_filename := copy( v_filename, 1, MAX_PATH );
      if length( v_extension ) > 5 then v_extension := copy( v_filename, 1, 5 );
    end
    else begin
      v_filename := '';
      v_extension := '';
      l_size := 0;
      p_file := nil;
    end;

    if LabelFileName.Caption = '' then
      rows := pos_dta_posfpann_i02(
        v_workdate, v_userid, IntToStr( ComboBox1.ItemIndex ), //v_gubun,
        v_fromdate, v_enddate,
        MakeEnteraStr( v_rsltname ), MakeEnteraStr( v_text ) )
    else
      rows := pos_dta_posfpann_i01( v_workdate, v_userid, IntToStr( ComboBox1.ItemIndex ),
        //v_gubun: String;
        v_fromdate, v_enddate,
        MakeEnteraStr( v_rsltname ), MakeEnteraStr( v_text ),
        v_filename, v_extension, l_size, p_file );
    if Rpc_Error( 'pos_dta_posfpann_i', rows ) then Exit;

    MessageBox(Handle, PChar('저장 되었습니다.'), PChar('저장'),
                MB_OK+MB_ICONINFORMATION);

    //게시판을 다시 조회한다.
    POSFPANS.GetNotice;
  finally
    if ( LabelFileName.Caption <> '' ) then CloseFile( F );
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANN.FormCreate( Sender: TObject );
var
  vcommcode, vcodename: Variant;
  i: Integer;
begin
  ComboBox1.ItemIndex := POSFPANS.ComboBox1.ItemIndex;
  DateTimePicker1.Date := Date();

  // 디폴트 1개월로 잡았다.
  DateTimePicker2.Date := IncMonth(Date(), 1);
  //DateTimePicker2.Date := StrToDate('2999/12/31');

  {
  DateTimePicker2.Date := Now()+14;//디폴트로 2주간
  }
  res := POS_DTA_COCODEMT_QRY01('914', vcommcode, vcodename);
  if IsError('POS_DTA_COCODEMT_QRY01') then Exit;

  for i := 0 to res -1 do
    ComboBox1.Items.Add(vcodename[i]);
  ComboBox1.ItemIndex := 0;
end;

procedure TPOSFPANN.Edit1KeyDown( Sender: TObject; var Key: Word;
  Shift: TShiftState );
begin
  if Key = VK_RETURN then Memo1.SetFocus;
end;

procedure TPOSFPANN.BitBtn3Click( Sender: TObject );
begin
  if OpenDialog.Execute then begin
    LabelFileName.Hint := OpenDialog.FileName;
    LabelFileName.Caption := ExtractFileName( OpenDialog.FileName );
  end;
end;

procedure TPOSFPANN.DateTimePicker1KeyDown( Sender: TObject; var Key: Word;
  Shift: TShiftState );
begin
  if Key = VK_RETURN then DateTimePicker2.SetFocus;
end;

procedure TPOSFPANN.DateTimePicker2KeyDown( Sender: TObject; var Key: Word;
  Shift: TShiftState );
begin
  if Key = VK_RETURN then ComboBox1.SetFocus;
end;

procedure TPOSFPANN.ComboBox1KeyDown( Sender: TObject; var Key: Word;
  Shift: TShiftState );
begin
  if Key = VK_RETURN then Edit1.SetFocus;
end;

procedure TPOSFPANN.DateTimePicker1Change(Sender: TObject);
begin
  DateTimePicker2.Date := DateTimePicker1.Date;
end;

procedure TPOSFPANN.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

procedure TPOSFPANN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  POSFPANN := nil;  
end;

end.

