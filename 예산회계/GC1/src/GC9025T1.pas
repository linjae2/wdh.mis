unit GC9025T1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, DB, ADODB, StdCtrls,
  Buttons, ExtCtrls, Gauges;

type
  TCloseNotifyEvent = procedure(Sender: TObject; IsChanged: Boolean = False) of object;

type
  TGC9025S1 = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    OpenDialog1: TOpenDialog;
    advcCodeList: TAdvColumnGrid;
    Panel2: TPanel;
    lblGroupCD: TLabel;
    lblCount: TLabel;
    Label1: TLabel;
    lblFileName: TLabel;
    Label2: TLabel;
    bbt_close: TBitBtn;
    Panel3: TPanel;
    Gauge1: TGauge;
    CDSet: TADOQuery;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
  private
    { Private declarations }
    fGroupCD: String;
    fGroupNM: String;
    IsExistGroup: Boolean;
    fOnCloseSub: TCloseNotifyEvent;

    function IsValidData: Boolean;
    function IsExistCode(aGroup, aCCD: String): Boolean;
    function InsertCode:  Integer;
  public
    { Public declarations }
    procedure SetGroup(aGroupCD, aGroupNM: String);
  published
    property OnCloseSub: TCloseNotifyEvent read fOnCloseSub write fOnCloseSub;
  end;

const
  cHeaderCnt = 7;
  cHeader: Array [0..cHeaderCnt-1] of String = ('CODEGUBN', 'CCD', 'CODNAME', 'ETC', 'SORT', 'YN', 'CODNM2');


var
  GC9025S1: TGC9025S1;

implementation

{$R *.dfm}

function TGC9025S1.IsValidData: Boolean;
var
  i: Integer;
begin
   Result := False;
   if (not IsExistGroup and (advcCodeList.ColCount <> cHeaderCnt)) or
      (IsExistGroup and (advcCodeList.ColCount <> cHeaderCnt-1)) then
   begin
      MessageDlg('저장 파일 형식이 다릅니다. 다시 확인하신 후 저장하십시오.', mtWarning, [mbOK], 0);
      exit;
   end;

   for i:=0 to cHeaderCnt-(1+Ord(IsExistGroup)) do
   begin
      if AnsiCompareText(Trim(advcCodeList.Cells[i, 0]), Trim(cHeader[i+Ord(IsExistGroup)])) <> 0 then
      begin
         MessageDlg('저장 파일 형식이 다릅니다. 다시 확인하신 후 저장하십시오.', mtWarning, [mbOK], 0);
         exit;
      end;
   end;
   Result := True;
end;

function TGC9025S1.IsExistCode(aGroup, aCCD: String): Boolean;
begin
   Result := False;
   with CDSet do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT COUNT(*) AS CNT FROM CCCODEST WHERE CODEGUBN = :CODEGUBN AND CCD = :CCD ';

      Parameters.ParamByName('CODEGUBN').Value := aGroup;
      Parameters.ParamByName('CCD').Value := aCCD;

      Open;

      if RecordCount < 1 then exit;
      if FieldByName('CNT').AsInteger > 0 then
         Result := True;
   end;
end;

function TGC9025S1.InsertCode: Integer;
var
  i, j: Integer;
  tmpStr1, tmpStr2: String;
  tmpGroup: String;
begin
   Result := 0;

   Gauge1.MinValue := 0;
   Gauge1.MaxValue := advcCodeList.RowCount;
   Gauge1.Progress := 0;

   for i:=1 to advcCodeList.RowCount-1 do
   begin
      Gauge1.Progress := i-1;

      if IsExistGroup then
         tmpGroup := Trim(fGroupCD)
      else
         tmpGroup := Trim(advcCodeList.Cells[0, i]);

      if IsExistCode(Trim(tmpGroup),
                     Trim(advcCodeList.Cells[0+Ord(not IsExistGroup), i])) then Continue;

      if (Trim(advcCodeList.Cells[0, i]) = '') or
         (Trim(advcCodeList.Cells[1, i]) = '') then Continue;

      if (not IsExistGroup) and (Trim(advcCodeList.Cells[2, i]) = '') then Continue;

      try
         with CDSet do
         begin
            Close;
            SQL.Clear;
            SQL.Text := ' INSERT INTO CCCODEST (  CODEGUBN,  CCD,  CODNAME,  ETC,  SORT,  YN,  CODNM2 )'
                      + '               VALUES ( :CODEGUBN, :CCD, :CODNAME, :ETC, :SORT, :YN, :CODNM2 )';

            Parameters.ParamByName('CODEGUBN').Value := Trim(tmpGroup);
            Parameters.ParamByName('CCD').Value      := Trim(advcCodeList.Cells[0+Ord(not IsExistGroup), i]);
            Parameters.ParamByName('CODNAME').Value  := Trim(advcCodeList.Cells[1+Ord(not IsExistGroup), i]);
            Parameters.ParamByName('ETC').Value      := Trim(advcCodeList.Cells[2+Ord(not IsExistGroup), i]);
            Parameters.ParamByName('SORT').Value     := StrToIntDef(Trim(advcCodeList.Cells[3+Ord(not IsExistGroup), i]), 0);
            Parameters.ParamByName('YN').Value       := Trim(advcCodeList.Cells[4+Ord(not IsExistGroup), i]);
            Parameters.ParamByName('CODNM2').Value   := Trim(advcCodeList.Cells[5+Ord(not IsExistGroup), i]);

            ExecSQL;
         end;
      finally
         Inc(Result);
      end;
   end;
   Gauge1.Progress := advcCodeList.RowCount;

end;

procedure TGC9025S1.BitBtn1Click(Sender: TObject);
var
  ARow: Integer;
begin
   if OpenDialog1.Execute then
   begin
      try
         lblFileName.Caption := OpenDialog1.FileName;
         Screen.Cursor := crHourGlass;
         advcCodeList.Clear;
         Application.ProcessMessages;
         advcCodeList.LoadFromXLS(OpenDialog1.FileName);
         lblCount.Caption := Format('[총 %d 건]', [advcCodeList.RowCount-1]);
      finally
         Screen.Cursor := crDefault;
      end;
   end;
end;

procedure TGC9025S1.SetGroup(aGroupCD, aGroupNM: String);
begin
   fGroupCD := aGroupCD;
   fGroupNM := aGroupNM;
   lblGroupCD.Caption := Format('[%s-%s]그룹에 코드를 추가합니다. ', [aGroupCD, aGroupNM]);
   IsExistGroup := Trim(fGroupCD) <> '';

   lblGroupCD.Visible := IsExistGroup;

   lblFileName.Caption := '';
   lblCount.Caption := '';

   advcCodeList.Clear;

end;

procedure TGC9025S1.BitBtn2Click(Sender: TObject);
var
  InsertCnt: Integer;
begin
   if not IsValidData then exit;

   InsertCnt :=  InsertCode;
   if IsExistGroup then
      MessageDlg(Format('%d건의 데이터 중 %d 건을 [%s-%s]에 저장하였습니다. ', [advcCodeList.RowCount-1,
                                                                                InsertCnt,
                                                                                fGroupCD,
                                                                                fGroupNM]),
                 mtInformation, [mbOK], 0)
   else
      MessageDlg(Format('%d건의 데이터 중 %d 건을 저장하였습니다. ', [advcCodeList.RowCount-1,
                                                                      InsertCnt]),
                 mtInformation, [mbOK], 0);

   Gauge1.Progress := 0;

   if Assigned(FOnCloseSub) then
      FOnCloseSub(Self, True);
end;

procedure TGC9025S1.bbt_closeClick(Sender: TObject);
begin
   if Assigned(FOnCloseSub) then
      FOnCloseSub(Self);
end;

end.
