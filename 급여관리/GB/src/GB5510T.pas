unit GB5510T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, ComCtrls, Mask, ExtCtrls, Buttons, Variants;

type
  TGB5510S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel2: TPanel;
    gbx_Print: TGroupBox;
    bbt_5510R: TBitBtn;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    ed_SaveFile: TEdit;
    bbt_Act: TBitBtn;
    Svdlg_File: TSaveDialog;
    bbt_Data_Upload: TBitBtn;
    Label5: TLabel;
    ed_OpenFile: TEdit;
    Edit1: TEdit;
    lbx_Error: TListBox;
    Label4: TLabel;
    sped_Year: TSpinEdit;
    gbx_5430B: TGroupBox;
    lb_PrintSort: TLabel;
    lb_Temp1: TLabel;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    cbx_Nm: TCheckBox;
    cbx_Ssn: TCheckBox;
    bbt_Preview: TBitBtn;
    bbt_Cancel: TBitBtn;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_Data_UploadClick(Sender: TObject);
    procedure cbx_NmClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure CDDataSet_Open_Procedure(ADJMT_YYYY : String);
  public
    { Public declarations }
  end;

var
  GB5510S: TGB5510S;

implementation

uses GB5510B, GBDMT, mUtils ,gby_p_04, GASPLHT;

{$R *.DFM}

procedure TGB5510S.FormShow(Sender: TObject);
begin
  {system time을 지정진료년월에 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;
  lbx_Error.Height := 325;
end;

procedure TGB5510S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5510S := nil;
  Action := caFree;
end;

procedure TGB5510S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5510S.Close;
end;

procedure TGB5510S.bbt_ActClick(Sender: TObject);
var
  rc: Double;
  oerrmsg: String;
  oerrorid : Variant;

  svrname: String;
  isvg_filename, iadj_yr : String;
  pnt_str, j : integer;
begin
  pnt_str := 0 ;

  lbx_Error.Clear;

  if MessageDlg('연금산정용 연간보수총액 자료를 생성하시겠습니까?',
     mtInformation,[mbYes,mbNo],0) = mrNo then
     Exit;

  if MessageDlg('주의하십시요! '+#13+
                '생성시킬 파일명은 영문만 가능합니다.'+#13+
                '저장될 파일명을 선택하십시요.',mtInformation,
                 [mbYes,mbNo],0) = mrNo then
    Exit;

  /// 저장화일 지정하기 ///
  Svdlg_File.Execute;
  ed_SaveFile.Text := ( Svdlg_File.FileName );

  {서버에서 만들어질 화일명은 C:\DownLoad\...등으로 만들어지는 것이 아니라
    화일명만 지정해주면 되기 때문에, 필요한 작업 - From}
  for j := 0 to length(Svdlg_File.FileName) - 1 do
      begin
      if Svdlg_File.FileName[j] = '\' then
         pnt_str := j;
      end;

  svrname := copy(Svdlg_File.FileName, pnt_str + 1,
                                       length(Svdlg_File.FileName) - pnt_str );
  { Svdlg_File.FileName은 Full Path의 파일명이고, svrname은 파일명 }

  {만약 저장할 화일명을 선택하지 않았다면}
  if Length( svrname ) = 0 then
  begin
    ShowMessage('결과값을 저장할 FILE명을 선택하십시요.'+#13+
                '국세청보고용 근로소득자료 생성작업을 취소합니다.');
    Exit;
  end;

  GB5510S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해

  oerrorid := VarArrayCreate([0,0],VarOleStr);

  //isvg_filename := svrname + '.txt' ;
  isvg_filename := svrname;
  iadj_yr := sped_Year.Text ;

  Try
     GASPLHS := TGASPLHS.Create(Application);
     GASPLHS.Lbl_Message.Caption := '자료 생성 중입니다...';
     GASPLHS.Show;
     GASPLHS.Refresh;
     // call rpc
       rc := gby_calc04_proc(isvg_filename ,
                             iadj_yr ,
                             lbx_Error ,
                             Memo1 );
  Finally
     GASPLHS.Hide;
     GASPLHS.Free;
  end;

  if rc <> 0 then ShowMessage( '자료를 생성하였습니다.' );

{  if rc = 0 then
  begin
    ShowMessage( oerrmsg );
    rc := 1 ;
  end
  else
  begin
    ShowMessage( oerrmsg );
  end;
{
  NMFTP1.Host := 'snuh3';
  NMFTP1.UserID   := 'insa';
  NMFTP1.Password := 'insa123';
  NMFTP1.Connect;
  NMFTP1.ChangeDir('/hosp/snuh/app/insa/spool');
  NMFTP1.Download(svrname, Svdlg_File.FileName);  }
end;

procedure TGB5510S.bbt_Data_UploadClick(Sender: TObject);
begin
  lbx_Error.Clear;
  ShowMessage('개발 중입니다. ^_^;');
end;

procedure TGB5510S.cbx_NmClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  i,j : Shortint;
  arr_Pn : Array[1..2, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 2 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=3 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 2 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 1 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[2,1]:='';
        arr_Pn[2,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
end;

procedure TGB5510S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
end;

procedure TGB5510S.bbt_PreviewClick(Sender: TObject);
var
  sYear : String;
begin
  sYear := sped_Year.Text;


  GB5510R := TGB5510R.Create(Application);
  GB5510R.QuickRep1.PreviewInitialState := wsMaximized;
  with GB5510R do
  begin
     CDDataSet_Open_Procedure(sYear);
     //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint;

    if CDSet1.RecordCount < 1 then
    begin
      ShowMessage('자료가 없습니다.');
      GB5510R.Close;
      GB5510R.Free;
      Screen.Cursor := crArrow;
      Exit;
    end;
  end;

  {system-date를 가져와서 레포트에 찍는 루틴}
  GBDMS.CDSet_Sysdate.Active := True;
  GB5510R.qrlb_Sysdate1.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GB5510R.qrlb_Sysdate2.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GB5510R.qrlb_YYYY1.Caption := sYear;
  GB5510R.qrlb_YYYY2.Caption := sYear;
  GBDMS.CDSet_Sysdate.Active := False;
  Screen.Cursor := crArrow;

  {출력순서를 레포트에 보여주는 부분}
  GB5510R.qrlb_Sequence1.Caption := pn_Seq1.Caption+'  '
                                   +pn_Seq2.Caption;
  GB5510R.qrlb_Sequence2.Caption := pn_Seq1.Caption+'  '
                                   +pn_Seq2.Caption;

  if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
    GB5510R.QuickRep1.Preview
  else
    GB5510R.QuickRep1.Print;

  GB5510R.Close;
end;

procedure TGB5510S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYNBOST5510B                               |
#|      Description     : 연말정산 보수총액신고 테이블을 조회한다.            |
#|                         (5510B에서 필요함)                                 |
#|      Relational Table: GBYNBOST                                            |
#+----------------------------------------------------------------------------+}
procedure TGB5510S.CDDataSet_Open_Procedure(ADJMT_YYYY : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with GB5510R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  /* Y */ /*개인번호*/         A.ID                ID         ,   ');
               Sql.Add('          /*성명*/                     A.NM                NM         ,   ');
               Sql.Add('          /*주민번호(국민연금번호)*/   A.SSN               SSN        ,   ');
               Sql.Add('          /*년간 근무개월 수 */        B.WORK_MM           WORK_MONTH ,   ');
               Sql.Add('          /*년간 보수총액   */         B.BOSUAMT           BOSUAMT    ,   ');
               Sql.Add('          /*입사일*/                   A.IN_HOSPI_DT       IN_HOSPI_DT    ');
               Sql.Add('    FROM  GBYRADJT A, GBYNBOST B                                          ');
               Sql.Add('   WHERE  SUBSTRING(A.ADJMT_DT,1,4) = ' + '''' + Trim(ADJMT_YYYY) + '''   ');
               Sql.Add('     AND  A.ID = B.ID                                                     ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;
end.
