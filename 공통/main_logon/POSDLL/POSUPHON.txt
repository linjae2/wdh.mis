unit POSUPHON;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Buttons, Grids, Mask;

type
  TPOSFPHON = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Chospinm: TComboBox;
    Panel4: TPanel;
    Ehname: TEdit;
    BitBtnSELECT: TBitBtn;
    clsbtn: TBitBtn;
    BitBtnUPDATE: TBitBtn;
    Panel12: TPanel;
    Label1: TLabel;
    Pempno: TPanel;
    Panel5: TPanel;
    Panel3: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel11: TPanel;
    Pjobnm: TPanel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Panel9: TPanel;
    Edit5: TEdit;
    Pzipnm: TPanel;
    Edit6: TEdit;
    Panel10: TPanel;
    EditPHONE2: TEdit;
    Panel13: TPanel;
    StringGrid1: TStringGrid;
    procedure SELECTTELNO(Sender: TObject);
    procedure BitBtnSELECTClick(Sender: TObject);
    procedure clsbtnClick(Sender: TObject);
    procedure EhnameKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure BitBtnUPDATEClick(Sender: TObject);
    procedure Edit5Change(Sender: TObject);
    procedure Edit4Change(Sender: TObject);
    procedure Edit4KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Edit5KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StringGrid1SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure FormShow(Sender: TObject);
    procedure StringGrid1Click(Sender: TObject);
    procedure StringGrid1DblClick(Sender: TObject);
    procedure EhnameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
    empno, name, htel, ctel, hpost, hjuso : Variant;
    phone, hospinm, job, buseo, zipnm : Variant;
    rc, rv : integer;
    procedure Clear_Info;
    procedure Check_Privilege(i_Enable:Boolean);
  public
  end;

var POSFPHON: TPOSFPHON;

implementation
uses {ODET3020,}poswms_c, POSUPANS,UNITVDEO, ComFunc, DLLUnit;

{$R *.DFM}

procedure TPOSFPHON.BitBtnSELECTClick(Sender: TObject);
begin
     SELECTTELNO(Sender);
end;

procedure TPOSFPHON.clsbtnClick(Sender: TObject);
begin
     Close;
end;

procedure TPOSFPHON.EhnameKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
end;

//이름으로 직원정보 조회
procedure TPOSFPHON.SELECTTELNO(Sender: TObject);
var hosptype, hname                   : String  ;
    index1, index2, col, row, cnt     : Integer ;
    va_empno , va_name   , va_htel    : variant ;
    va_ctel  , va_hpost  , va_hjuso   : variant ;
    va_phone , va_hospinm, va_zipnm   : variant ;
    va_job   , va_buseo  , va_phoneno2: variant ;
    CanSelect                         : boolean ;
begin
     if Trim(Ehname.text ) = '' then begin
         MessageDLG('성명을 입력하십시요.',mtWarning,[mbOk],0);
         Ehname.SetFocus;
         Exit;
     end;
     Clear_Record(StringGrid1);
     Clear_Info;
     
     try
     Screen.cursor := crhourglass;

     hosptype := Trim(copy(Chospinm.Text,1,2));
     hname    := Ehname.text;

     cnt := gamast1t_sel( hosptype, hname,
                          va_empno, va_name , va_htel    , va_ctel   ,
                          va_hpost, va_hjuso, va_phone   , va_hospinm,
	                  va_job  , va_buseo, va_phoneno2);
     RPC_ERROR('gamast1t_sel',cnt);
     if cnt < 0 then begin
         MessageDlg('gamast1t_sel오류=>전산실로 연락하세요',mtError,[mbOK],0);
         Exit;
     end;
     if cnt = 0 then begin
         MessageDlg('조건에 맞는 자료가 없읍니다. 병원구분이나 성명을 확인하세요.',mtInformation,[mbOK],0);
         Ehname.SetFocus;
         Exit;
     end;

     StringGrid1.RowCount := cnt + 1;
     with StringGrid1 do begin
        for index1 := 1 to cnt do begin
            cells[0,index1] := va_empno[index1-1];
            cells[1,index1] := va_name[index1-1];
            cells[2,index1] := va_hospinm[index1-1];
            cells[3,index1] := va_buseo[index1-1];
            cells[4,index1] := va_job[index1-1];

            cells[5,index1] := va_ctel[index1-1];
            cells[6,index1] := va_phone[index1-1];
            cells[7,index1] := va_htel[index1-1];
            cells[8,index1] := va_phoneno2[index1-1];
            cells[9,index1] := va_hpost[index1-1];
            cells[10,index1]:= va_hjuso[index1-1];
        end;
     end;
     //항목세팅
     Pempno.caption  := va_empno[0];
     Pjobnm.caption  := va_job[0];
     Edit1.Text      := va_ctel[0];
     Edit2.Text      := va_phone[0];
     Edit3.Text      := va_htel[0];
     EditPHONE2.Text := va_phoneno2[0];

     //주소를 가져옴.
     cnt := 0;
     if va_hpost[0] <> '' then
         cnt := gazipnot_sel(va_hpost[0], va_zipnm);
     RPC_ERROR('gazipnot_sel',cnt);
     if cnt <= 0 then Exit;//등록안된경우 그냥나감.
     Edit4.Text     := copy(va_hpost[0],1,3);
     Edit5.Text     := copy(va_hpost[0],4,3);
     Edit6.Text     := va_hjuso[0];
     Pzipnm.Caption := va_zipnm[0];

     //권한체크
     if g_Userid{POSFPANS.USERID} = va_empno[0] then  Check_Privilege(True)
     else                                   Check_Privilege(False);
     finally
         Screen.Cursor := crDefault;
         Ehname.SetFocus;
     end;
end;

procedure TPOSFPHON.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
    ALLDrawCell(Sender, Col, Row, Rect,State);
end;

procedure TPOSFPHON.BitBtnUPDATEClick(Sender: TObject);
var v_empno : string;
    cnt,i  : integer;
    CanSelect: Boolean;
begin
     Try
     Screen.Cursor := crHourGlass;

     v_empno := StringGrid1.cells[0,StringGrid1.Row];
     if v_empno = '' then exit;

     if length(Pzipnm.Caption) = 0 then begin
         MessageDlg('우편번호/주소를 확인하십시요!',mtWarning,[mbOK],0);
         Edit6.SetFocus;
         exit;
     end;

     cnt := gamast1t_up(Edit1.Text,             //v_telno2: String;
                        Edit2.Text,             //v_phoneno: String;
                        Edit3.Text,             //v_telno: String;
                        Edit4.Text + Edit5.Text,//v_zipcode: String;
                        Edit6.Text,             //v_address: String;
                        EditPHONE2.Text,        //v_phoneno2: String;
                        v_empno);

     RPC_ERROR('gamast1t_up',cnt);
     if cnt <= 0 then  MessageDLG('개인정보변경 실패 !!',mtError,[mbOk],0)
     else              MessageDLG('수정완료 !!',mtInformation,[mbOk],0);

     Clear_Info;
     Clear_Record(StringGrid1);
     SELECTTELNO(Sender);

     for  i := 1 to StringGrid1.RowCount - 1 do
          if StringGrid1.cells[0,i] = g_Userid{POSFPANS.USERID} then begin
               StringGrid1.Row := i;
               StringGrid1SelectCell(nil, 0, i, CanSelect);
               Break;
          end;
     Finally
        Screen.Cursor := crArrow;
     End;
end;

procedure TPOSFPHON.Edit5Change(Sender: TObject);
var cnt :integer;
    va_zipnm : Variant;
begin
    Pzipnm.Caption := '';

    if Length(Trim(Edit5.Text)) = Edit5.MaxLength then begin
         cnt := 0;
         if Trim(Edit4.Text+Edit5.Text) <> '' then
             cnt := gazipnot_sel(Edit4.Text+Edit5.Text,va_zipnm);
         RPC_ERROR('gazipnot_sel',cnt);

         if cnt < 0 then  Exit
         else if cnt = 0 then begin
              if MessageDLG('입력한 우편번호가 등록되어 있지 않습니다.'+ chr(13) + '다시 입력하시겠습니까?'
                            ,mtWarning,[mbYes,mbNo],0) = mrYES then
                 Edit5.Clear;
         end
         else begin
              Pzipnm.Caption := va_zipnm[0];
              Edit6.SetFocus;
         end;
    end;
end;

procedure TPOSFPHON.Edit4Change(Sender: TObject);
var cnt  :integer;
    va_zipnm : Variant;
begin
    Pzipnm.Caption := '';

    if ( Length(Trim(Edit4.Text)) = Edit4.MaxLength ) and
       ( Length(Trim(Edit5.Text)) = Edit5.MaxLength ) then begin
         cnt := 0;
         if Trim(Edit4.Text+Edit5.Text) <> '' then
             cnt := gazipnot_sel(Edit4.Text+Edit5.Text,va_zipnm);
         RPC_ERROR('gazipnot_sel',cnt);

         if cnt < 0 then  Exit
         else if cnt = 0 then begin
              if MessageDLG('입력한 우편번호가 등록되어 있지 않습니다.'+ chr(13) + '다시 입력하시겠습니까?'
                            ,mtWarning,[mbYes,mbNo],0) = mrYES then
                 Edit4.Clear;
         end
         else begin
              Pzipnm.Caption := va_zipnm[0];
              Edit5.SetFocus;
         end;
    end;
end;


procedure TPOSFPHON.Clear_Info;
begin
     Pempno.caption := '';      Pjobnm.caption := '';
     Edit1.Text     := '';      Edit2.Text     := '';
     Edit3.Text     := '';      EditPHONE2.Text := '';

     Edit4.Text  := '';         Edit5.Text  := '';
     Edit6.Text  := '';         Pzipnm.Caption := '';
end;

procedure TPOSFPHON.Check_Privilege(i_Enable:Boolean);
begin
     BitBtnUPDATE.Enabled :=     i_Enable ;
     Edit1.ReadOnly       := not i_Enable ;
     Edit2.ReadOnly       := not i_Enable ;
     Edit3.ReadOnly       := not i_Enable ;
     EditPHONE2.ReadOnly  := not i_Enable ;
     Edit4.ReadOnly       := not i_Enable ;
     Edit5.ReadOnly       := not i_Enable ;
     Edit6.ReadOnly       := not i_Enable ;
     //권한에 따라 보여주는 내용
     //if BitBtnUPDATE.Enabled then POSFPHON.Height := 330
     //                        else POSFPHON.Height := 230;

end;

procedure TPOSFPHON.Edit4KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Edit4.Focused) and (Key = 13) then Edit5.SetFocus;
end;

procedure TPOSFPHON.Edit5KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Edit5.Focused) and (Key = 13) then Edit6.SetFocus;
end;


procedure TPOSFPHON.StringGrid1SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
var va_zipnm   : Variant;
    cnt :Integer;
begin
     Try
     Screen.Cursor := crHourGlass;

     if StringGrid1.cells[0,StringGrid1.Row]  = '' then Exit;

     if g_userid{POSFPANS.USERID}  = StringGrid1.cells[0,StringGrid1.row] then  Check_Privilege(True)
     else                                                             Check_Privilege(False);

     Clear_Info;

     Pempno.caption := StringGrid1.cells[0,StringGrid1.Row] ;
     Pjobnm.caption := StringGrid1.cells[4,StringGrid1.Row] ;

     Edit1.Text      := StringGrid1.cells[5,StringGrid1.Row] ;
     Edit2.Text      := StringGrid1.cells[6,StringGrid1.Row] ;
     Edit3.Text      := StringGrid1.cells[7,StringGrid1.Row] ;
     EditPHONE2.Text := StringGrid1.cells[8,StringGrid1.Row] ;
     cnt := 0;
     if StringGrid1.cells[9,StringGrid1.Row] <> '' then
         cnt := gazipnot_sel(StringGrid1.cells[9,StringGrid1.Row],va_zipnm);
     RPC_ERROR('gazipnot_sel',cnt);

     if cnt <= 0 then Exit
     else begin
         Edit4.Text     := copy(StringGrid1.cells[9,StringGrid1.Row],1,3);
         Edit5.Text     := copy(StringGrid1.cells[9,StringGrid1.Row],4,3);
         Edit6.Text     := StringGrid1.cells[10,StringGrid1.Row];
         Pzipnm.Caption := va_zipnm[0];
     end;

     Finally
        Screen.Cursor := crArrow;
     End;
end;

procedure TPOSFPHON.FormShow(Sender: TObject);
var cnt, index : integer;
    commcode, codename : variant;
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
    
   Try
   Screen.Cursor := crHourGlass;
    //StringGrid Title
    With StringGrid1 do begin
        ColCount     := 11;
        cells[0,0]   := '교  번';
        cells[1,0]   := '성  명';
        cells[2,0]   := '병  원  명';
        cells[3,0]   := '근 무 부 서';
        cells[4,0]   := '담당업무';

        ColWidths[5] := -1;
        ColWidths[6] := -1;
        ColWidths[7] := -1;
        ColWidths[8] := -1;
        ColWidths[9] := -1;
        ColWidths[10]:= -1;
    end;

    //병원구분코드
    cnt := cocodemt_sel(commcode, codename);
    RPC_ERROR('cocodemt_sel',cnt);
    if (cnt <= 0) then begin
        MessageDlg('병원구분코드가 등록되어 있지 않읍니다.',mtError,[mbOk],0);
        exit;
    end;

    for index := 0 to cnt-1 do
        Chospinm.items.Add(commcode[index] + ' ' +
                                 codename[index]);
    Chospinm.ItemIndex := 0;
    Ehname.SetFocus;
   Finally
       Screen.Cursor := crArrow;
   End;
end;

procedure TPOSFPHON.StringGrid1Click(Sender: TObject);
var empno : string;
    htel ,  ctel, hpost,  hjuso : Variant;
    phone, cpost, cjuso,  job   : Variant;
begin
   Try
   Screen.Cursor := crHourGlass;

    empno := StringGrid1.cells[0,StringGrid1.row];//사원번호
    Ehname.Text      := StringGrid1.cells[1,StringGrid1.row];//이름
    Pjobnm.caption   := StringGrid1.cells[4,StringGrid1.row];//직업

    rc := gamast1t_sel2(empno,htel,ctel,hpost,hjuso,phone);

    Pempno.caption := empno;
    Pzipnm.Caption := '';
    Edit1.Text     := ctel[0];
    Edit2.Text     := phone[0];
    Edit3.Text     := htel[0];
    Edit4.Text     := '';
    Edit5.Text     := '';
    Edit6.Text     := '';
    rc := 0;
    if hpost[0] <> '' then
        rc := gazipnot_sel(hpost[0], zipnm);
    if rc > 0 then begin
        Edit4.Text     := copy(hpost[0],1,3);
        Edit5.Text     := copy(hpost[0],4,3);
        Edit6.Text     := hjuso[0];
        Pzipnm.Caption := zipnm[0];
    end;
   Finally
       Screen.Cursor := crArrow;
   End;
end;

procedure TPOSFPHON.StringGrid1DblClick(Sender: TObject);
begin
   StringGrid1Click(Sender);
end;

procedure TPOSFPHON.EhnameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if key = VK_RETURN then SELECTTELNO(Sender);
end;

procedure TPOSFPHON.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  POSFPHON := nil;  
end;

end.


