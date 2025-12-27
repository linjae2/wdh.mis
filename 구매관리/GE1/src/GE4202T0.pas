{==============================================================================
   화일이름 : GE4202T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 이월관리 자산관리부 마감일 등록
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
   비고 : USER_ID를 치고 들어온 담당자의 부서를 SET한다.
 ==============================================================================}
unit GE4202T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,     ADODB ;

type
  TGE4202S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    bbtExit: TBitBtn;
    Label13: TLabel;
    Label11: TLabel;
    bbtNew: TBitBtn;
    bbtSave: TBitBtn;
    Combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    bbtDelete: TBitBtn;
    dtp_EndDte: TDateTimePicker;
    sbt1: TSpeedButton;
    CDS_CC182: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtNewClick(Sender: TObject);
    procedure Combx_MgtDeptChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbtDeleteClick(Sender: TObject);
    procedure bbtSaveClick(Sender: TObject);
    procedure bbtExitClick(Sender: TObject);
    procedure sbt1Click(Sender: TObject);
    procedure Combx_MgtDeptClick(Sender: TObject);
    procedure CDS_CC182NewRecord(DataSet: TDataSet);
    procedure Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
   St_Dept_cd : String;  
    { Public declarations }
  end;

var
  GE4202S0: TGE4202S0;

implementation

uses Main, DBT2, DBT1,DBT0, GeFunc;

{$R *.DFM}


procedure TGE4202S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4202S0 := nil;
end;

procedure TGE4202S0.bbtNewClick(Sender: TObject);
begin
  CDS_CC182.Append;
end;

procedure TGE4202S0.Combx_MgtDeptChange(Sender: TObject);
begin
  stx_MgtDeptNm.Caption := GetDeptNm(Combx_MgtDept.Text);
end;

procedure TGE4202S0.FormCreate(Sender: TObject);
begin
  dtp_EndDte.Date := Date;

   // 관리부서 코드  from  관리부서별 계정과목
  with DM1.CDSet_OnlyMgtDept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      Combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString);
      Next;
    end;
  end;
end;

procedure TGE4202S0.bbtDeleteClick(Sender: TObject);
Var ADOQuery9 : TADOQuery;
begin
   if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0)= mrYes then
   begin
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1 ;
      try
         ADOQuery9.Close;
         ADOQuery9.Sql.Clear;
         ADOQuery9.sql.add(' delete CCCODEST ');
         ADOQuery9.sql.add(' where CODEGUBN = ''182''');
         ADOQuery9.sql.add('  And CCD = '''+Combx_MgtDept.Text+'''');
         ADOQuery9.ExecSql;
       except
       on E: Exception do begin
          ShowMessage(E.Message);
          Exit;
       end;
       end;
       ShowMessage('삭제되었습니다.')
   end;
end;

procedure TGE4202S0.bbtSaveClick(Sender: TObject);
Var ADOQuery9 : TADOQuery;
begin
    ADOQuery9 := TADOQuery.Create(Application);
    ADOQuery9.Connection := DM0.ADOConnection1;
    
    ADOQuery9.Close;
    ADOQuery9.Sql.Clear;
    ADOQuery9.sql.add(' Select * From CCCODEST' );
    ADOQuery9.sql.add(' Where CODEGUBN = ''182''' );
    ADOQuery9.sql.add('   And CCD = '''+Combx_MgtDept.Text+'''');
    ADOQuery9.Open;
    If ADOQuery9.RecordCount <= 0  then
    begin
       try
         ADOQuery9.Close;
         ADOQuery9.Sql.Clear;
         ADOQuery9.sql.add(' INSERT INTO CCCODEST(CODEGUBN,CCD,CODNAME)' );
         ADOQuery9.sql.add(' VALUES( ''182'','''+Combx_MgtDept.Text+''',');
         ADOQuery9.sql.add(' '''+DateToStr(dtp_EndDte.Date)+''')');
         ADOQuery9.ExecSql;
       except
       on E: Exception do begin
           ShowMessage(E.Message);
           Exit;
         end;
       end;
    end else
    begin
       try
         ADOQuery9.Close;
         ADOQuery9.Sql.Clear;
         ADOQuery9.sql.add(' Update CCCODEST Set ' );
         ADOQuery9.sql.add('   CODNAME = '''+DateToStr(dtp_EndDte.Date)+'''');
         ADOQuery9.sql.add(' Where CODEGUBN = ''182''' );
         ADOQuery9.sql.add('   And CCD = '''+Combx_MgtDept.Text+'''');
         ADOQuery9.ExecSql;
       except
       on E: Exception do begin
           ShowMessage(E.Message);
           Exit;
         end;
       end;
    end ;
    ShowMessage('저장되었습니다.') ;
end;

procedure TGE4202S0.bbtExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGE4202S0.sbt1Click(Sender: TObject);
begin
   dtp_EndDte.Date := StrToDate(Copy(DateToStr(dtp_EndDte.Date),1,5)+'12-31');
end;

procedure TGE4202S0.Combx_MgtDeptClick(Sender: TObject);
begin
  with CDS_CC182 do
  begin
    Active := False;
    Parameters.ParamByName('I_CODEGUBN').Value := '182';
    Parameters.ParamByName('I_CCD').Value      := Combx_MgtDept.Text;
    Active := True;
    if FieldByName('CODNAME').AsString <> '' then
      dtp_EndDte.Date := StrToDate(FieldByName('CODNAME').AsString)
    else
      dtp_EndDte.Date := StrToDate(Copy(DateToStr(Date),1,4)+'-01-01');
  end;
end;

procedure TGE4202S0.CDS_CC182NewRecord(DataSet: TDataSet);
begin
   with CDS_CC182 do
   begin
     Edit;
     FieldByName('CODEGUBN').AsString := '182';
     FieldByName('CCD').AsString      := Combx_MgtDept.Text;
     FieldByName('CODNAME').AsString  := DateToStr(dtp_EndDte.Date);
   end;
end;

procedure TGE4202S0.Combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = Vk_Return then Combx_MgtDeptClick(Sender);
end;

end.
