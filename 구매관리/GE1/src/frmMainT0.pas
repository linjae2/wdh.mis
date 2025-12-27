unit frmMainT0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  StdCtrls, ExtCtrls, ComCtrls, Buttons, Dialogs, Db,  
         ADODB;

type
  TfrmMain = class(TForm)
    edtDept: TEdit;
    dtpFrom: TDateTimePicker;
    Bevel1: TBevel;
    lstMsg: TListBox;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dtpTo: TDateTimePicker;
    ed_MtrCd: TEdit;
    Label4: TLabel;
    DS_CC182: TDataSource;
    CDS_CC182: TADOQuery;
    CDS_CC182CODEGUBN: TStringField;
    CDS_CC182CCD: TStringField;
    CDS_CC182CODNAME: TStringField;
    CDS_CC182ETC: TStringField;
    ADOQuery1: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure chbx_MtrCdClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

uses
   GeFunc, Main, DBT1, DBT0, GEWait,GECommon;

{$R *.DFM}

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  dtpFrom.Date := Date;
  dtpTo.Date   := Date;


end;

procedure TfrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin

   Action := caFree;
   frmMain := nil;
end;

procedure TfrmMain.SpeedButton1Click(Sender: TObject);
begin
   //부서가 안들어오면 못하게
  if Trim(edtDept.Text) =  '' then
  begin
     Showmessage('자산 부서를 입력하십시오');
     Exit;
  end;

  lstMsg.Items.clear;
  with CDS_CC182 do
  begin
    Active := False;
    with CDS_CC182.Parameters do begin
      ParamByName('I_CODEGUBN').Value := '182';
      ParamByName('I_CCD').Value      := edtDept.Text;
    end;
    Active := True;

    if RecordCount > 0 then
    begin
       if (dtpFrom.Date - StrToDate(FieldByName('CODNAME').AsString)) < 0 then begin
         MessageDlg('최종마감일' + '(' + FieldByName('CODNAME').AsString + ')' +
                    '이후 날짜로 입력하십시요!!', mtWarning, [mbOK], 0);
         Exit;
       end;
    end;   
  end;

  lstMsg.Items.Add('시작시간:' + FormatDateTime('hh:mm:ss', Now));
  ShowWait(2);
  Application.ProcessMessages;

  (* CREATE PROCEDURE SETMANAGE_STOCK @St_Date VarChar(10),@Ed_Date VarChar(05),@Dept_cd VarChar(05),@Mtr_Cd VarChar(07) *)
  try
    
     (*물품별 자산관리부서 자산입출고 수불계산프로시져 호출*)
     ADOQuery1.SQL.Text := ' EXEC SETMANAGE_STOCK '
                         + '  ''' + FormatDateTime('yyyy-mm-dd', dtpFrom.Date) + ''''
                         + ', ''' + FormatDateTime('yyyy-mm-dd', dtpTo.Date)   + ''''
                         + ', ''' + Trim(edtDept.Text)                         + ''''
                         + ', ''' + Trim(ed_MtrCd.Text)                        + '''' ;

     Memo1.Lines.Text := ADOQuery1.SQL.Text;
     ADOQUery1.ExecSQL;
   except
      on E: Exception do
      begin
         ShowMessage('물품별 자산관리부서 자산입출고 수불계산 프로시져 호출 오류입니다'+#13#10 + E.Message);
         HideWait;
         Exit;
      end;
   end;

  lstMsg.Items.Add('종료시간:' + FormatDateTime('hh:mm:ss', Now));
  HideWait;


  MessageDlg('작업 성공!!!', mtInformation, [mbOK], 0);
end;

procedure TfrmMain.chbx_MtrCdClick(Sender: TObject);
begin
  ed_MtrCd.Text := '';
end;

procedure TfrmMain.FormShow(Sender: TObject);
begin
  edtDept.Text := s_DeptCD;  // 사용자의 ID를 받고서 사용자의 부서코드를 뿌려주는 루틴(DM1.pas)
end;

end.

