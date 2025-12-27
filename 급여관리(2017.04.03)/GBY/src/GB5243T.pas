unit GB5243T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, ComCtrls, StdCtrls, Buttons,
  Gauges, ExtCtrls, DB, ADODB;

type
  TGB5243S = class(TForm)
    Panel1: TPanel;
    Gauge1: TGauge;
    Label1: TLabel;
    bbt_save: TBitBtn;
    bbt_clear: TBitBtn;
    BitBtn1: TBitBtn;
    btn_jo: TBitBtn;
    dtp_Accur_Dt: TDateTimePicker;
    AdvStringGrid1: TAdvColumnGrid;
    OpenDialog1: TOpenDialog;
    UpdateQuery: TADOQuery;
    BitBtn2: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_clearClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure AdvStringGrid1GetDisplText(Sender: TObject; ACol,
      ARow: Integer; var Value: String);
    procedure btn_joClick(Sender: TObject);
    procedure AdvStringGrid1GetAlignment(Sender: TObject; ARow,
      ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
  private
    { Private declarations }
    procedure ClearStringGride;

  public
    { Public declarations }
  end;

var
  GB5243S: TGB5243S;

implementation

uses GBDMT, mUtils, comfunc;

{$R *.dfm}

procedure TGB5243S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_Accur_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5243S.BitBtn1Click(Sender: TObject);
begin
  AdvStringGrid1.ColCount := 4;

   if OpenDialog1.Execute then
   begin
     if Pos('.XLS', UpperCase(OpenDialog1.FileName)) > 0 then
         AdvStringGrid1.LoadFromXLS(OpenDialog1.FileName)
      else if Pos('.XLSX', UpperCase(OpenDialog1.FileName)) > 0 then
         AdvStringGrid1.LoadFromXLS(OpenDialog1.FileName) ;
   end;

   if AdvStringGrid1.ColCount <=4 then
    begin
     bbt_save.Enabled :=true ;
    end
   else
    begin
     bbt_save.Enabled :=false ;
    end ;


end;

procedure TGB5243S.ClearStringGride;
var
   i, j: Integer;
begin

   for i := 0 to AdvStringGrid1.ColCount - 1 do
   begin
      for j := 1 to AdvStringGrid1.RowCount - 1 do
      begin
         AdvStringGrid1.Cells[i, j] := '';
      end;
   end;
end;

procedure TGB5243S.bbt_clearClick(Sender: TObject);
begin
   ClearStringGride;
end;

procedure TGB5243S.bbt_saveClick(Sender: TObject);
var
i  : integer;
v_ACCUR_DT, v_ID,v_ACCUR_CLS, v_ACCUR_MN, v_EDIT_DT :string ;
begin

 If MessageDlg('지급일자 '+DateToStr(dtp_Accur_Dt.Date) + ' 로 복지카드 비용을 입력하시겠습니까?',
                 mtWarning, [mbYes, mbNo], 0) = mrYes then
  BEgin
    v_ACCUR_DT  :=DateToStr2(dtp_Accur_Dt.Date);

       FOR i := 1 to AdvStringGrid1.RowCount-1 do
     BEGIN
         IF  AdvStringGrid1.Cells[0,i]  <> '' THEN
          BEgin

             //1.연말정산 추가지급 복지카드 비용을 입력한다. (GBYREXTT에 값생성)-start
             With UpdateQuery  Do
                   Begin
                     Close;
                     sql.Clear;
                     Sql.Add('IF NOT EXISTS  (                                                        ');
                     sql.Add('   SELECT  ID                                                           ');
                     sql.Add('   FROM  GBYREXTT                                                       ');
                     sql.Add('   WHERE ACCUR_DT  = ''' + Trim(v_ACCUR_DT) + '''                       ');
                     sql.Add('   AND   ID        =''' +AdvStringGrid1.Cells[8,i] + '''                ');
                     sql.Add('   AND   ACCUR_CLS = ''14''     )                                       ');
                     sql.Add('Begin                                                                   ');
                     sql.Add('    insert into  GBYREXTT(                                              ');
                     sql.Add('                 ACCUR_DT   ,                                           '); //*발생일자*/
                     sql.Add('                 ID         ,                                           '); //*개인번호*/
                     sql.Add('                 ACCUR_CLS  ,                                           '); //*발생구분*/
                     sql.Add('                 ACCUR_MN   ,                                           '); //*발생금액*/
                     sql.Add('                 EDIT_DT    ,                                           '); //*수정일*/
                     sql.Add('                 EDIT_ID    ,                                           '); //*입력/수정자*/
                     sql.Add('                 ACCUR_NOTE ,                                           '); //*발생내역입력*/
                     sql.Add('                 DEPT_CD    )                                           '); //*요청부서*/
                     sql.Add('         values(  ''' + Trim(v_ACCUR_DT) + '''                ,         ');
                     sql.Add('                  ''' + Trim(AdvStringGrid1.Cells[0,i]) + ''' ,         ');
                     sql.Add('                  ''14''                                      ,         ');
                     sql.Add('                  ' + DeleteComma(AdvStringGrid1.Cells[2,i])+ ',        ');
                     sql.Add('                  CONVERT(CHAR(8),GETDATE(),112)              ,         ');
                     sql.Add('                  ''' + Trim(s_UserId)  + '''                 ,         ');
                     sql.Add('                  ''' + Trim(AdvStringGrid1.Cells[3,i])+ '''  ,         ');
                     sql.Add('                  ''22BAC''                                    )        '); //*요청부서는 복지팀=22BAC으로 고정*/
                     sql.Add(' RETURN                                                                 ');
                     sql.Add(' End                                                                    ');
                     sql.Add(' ELSE BEGIN                                                             ');
                     sql.Add('  UPDATE  GBYREXTT                                                      ');
                     sql.Add('  SET   ACCUR_MN   = ' +DeleteComma(AdvStringGrid1.Cells[2,i]) + ',     ');
                     sql.Add('        EDIT_DT    = CONVERT(CHAR(8),GETDATE(),112)              ,      ');
                     sql.Add('        EDIT_ID    = ''' + Trim(s_UserId)  + '''                        ');
                     sql.Add('   WHERE ACCUR_DT  = ''' + Trim(v_ACCUR_DT) + '''                       ');
                     sql.Add('   AND   ID        = ''' + Trim(AdvStringGrid1.Cells[0,i]) + '''        ');
                     sql.Add('   AND   ACCUR_CLS = ''14''                                             ');
                     sql.Add('  RETURN                                                                ');
                     sql.Add('End                                                                     ');


                 ExecSQL;
                End;
             //1.연말정산 추가지급 복지카드 비용을 입력한다 (GBYREXTT에 값생성)-end
          ENd;
        END;
        showmessage('지급일자 '+DateToStr(dtp_Accur_Dt.Date) + ' 로'+ IntToStr(i-1)+' 명 저장되었습니다!');
   ENd
 ELse
  BEgin
  exit;
  ENd;

end;

procedure TGB5243S.BitBtn2Click(Sender: TObject);
begin
   Close;
end;

procedure TGB5243S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 GB5243S := nil;
 Action := caFree;
end;

procedure TGB5243S.AdvStringGrid1GetDisplText(Sender: TObject; ACol,
  ARow: Integer; var Value: String);
var
   i, E: Integer;
begin
   if ACol in [2,9] then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

end;

procedure TGB5243S.btn_joClick(Sender: TObject);
var
v_ACCUR_DT :String ;
i :integer;
begin

 AdvStringGrid1.ColCount := 10;

 ClearStringGride ;

  AdvStringGrid1.Cells[0 ,0] := '순    번';      AdvStringGrid1.ColWidths[0] := 50;
  AdvStringGrid1.Cells[1 ,0] := '개인번호';      AdvStringGrid1.ColWidths[1] := 80;
  AdvStringGrid1.Cells[2 ,0] := '성    명';      AdvStringGrid1.ColWidths[2] := 80;
  AdvStringGrid1.Cells[3 ,0] := '주민번호';      AdvStringGrid1.ColWidths[3] :=100;
  AdvStringGrid1.Cells[4 ,0] := '직    종';      AdvStringGrid1.ColWidths[4] :=100;
  AdvStringGrid1.Cells[5 ,0] := '부    서';      AdvStringGrid1.ColWidths[5] :=100;
  AdvStringGrid1.Cells[6 ,0] := '발생일자';      AdvStringGrid1.ColWidths[6] := 80;
  AdvStringGrid1.Cells[7 ,0] := '요청부서';      AdvStringGrid1.ColWidths[7] :=100;
  AdvStringGrid1.Cells[8 ,0] := '발생명칭';      AdvStringGrid1.ColWidths[8] :=100;
  AdvStringGrid1.Cells[9 ,0] := '발생금액';      AdvStringGrid1.ColWidths[9] := 80;

    v_ACCUR_DT  :=DateToStr2(dtp_Accur_Dt.Date);

   With UpdateQuery Do Begin
      Close;
      SQL.Clear;
      SQL.Add(' select  A.ID                                                               '); //*개인번호*/
      SQL.Add('        ,B.NM                                                               '); //*성명*/
      SQL.Add('        ,B.SSN                                                              '); //*주민등록번호*/
      SQL.Add('        ,D.JOBTYPE_NAME                                                     '); //*직종*/
      SQL.Add('        ,D.COST_UNT_NAME                                                    '); //*부서*/
      SQL.Add('        ,A.ACCUR_DT                                                         '); //*발생일자*/
      SQL.Add('        ,E.DEPT_NM                                                          '); //*요청부서*/
      SQL.Add('        , case  when isnull(A.ACCUR_NOTE,'''') ='''' then C.KOR_NM          '); //*발생명칭*/
      SQL.Add('          else A.ACCUR_NOTE end ACCUR_NOTE                                  '); //*발생금액*/
      SQL.Add('        ,A.ACCUR_MN                                                         ');
      SQL.Add('        ,A.ACCUR_CLS                                                        ');
      SQL.Add('from GBYREXTT A, GBSALBCT B   ,GBCCODET C ,GAINSAMT_VIEW  D  ,CCDEPART E    ');
      SQL.Add('where A.ACCUR_DT  = ''' + Trim(v_ACCUR_DT) + '''                            ');
      SQL.Add('  and A.ACCUR_CLS = ''14''                                                  ');
      SQL.Add('  and B.ID        = A.ID                                                    ');
      SQL.Add('  and C.LARGRP_CD = ''J2''                                                  ');
      SQL.Add('  and A.ID        = D.ID                                                    ');
      SQL.Add('  and A.DEPT_CD   = E.DEPT_CD                                               ');
      SQL.Add('  and A.ACCUR_CLS*= C.SMAGRP_CD                                             ');

      Open;
      first;

      AdvStringGrid1.RowCount := RecordCount + 1;

      Gauge1.Visible  := True;
      Gauge1.MaxValue := RecordCount;

      for i := 0 to RecordCount - 1 do
      begin
        AdvStringGrid1.Cells[0, i + 1] := IntToStr(i+1);
        AdvStringGrid1.Cells[1, i + 1] := Fields[0].AsString;  //*개인번호*/
        AdvStringGrid1.Cells[2, i + 1] := Fields[1].AsString;  //*성명*/
        AdvStringGrid1.Cells[3, i + 1] := copy(Fields[2].AsString,1,6)+'-'+ copy(Fields[2].AsString,7,7);  //*주민등록번호*/
        AdvStringGrid1.Cells[4, i + 1] := Fields[3].AsString;  //*직종*/
        AdvStringGrid1.Cells[5, i + 1] := Fields[4].AsString;  //*부서*/
        AdvStringGrid1.Cells[6, i + 1] := copy(Fields[5].AsString,1,4)+'-'+ copy(Fields[5].AsString,5,2)+'-'+ copy(Fields[5].AsString,7,2);//*발생일자*/
        AdvStringGrid1.Cells[7, i + 1] := Fields[6].AsString;  //*요청부서*/
        AdvStringGrid1.Cells[8, i + 1] := Fields[7].AsString;  //*발생명칭*/
        AdvStringGrid1.Cells[9, i + 1] := Fields[8].AsString;  //*발생금액*/
        Gauge1.Progress := i + 1;
        Next;
      end;

      if UpdateQuery.RecordCount =0 then showmessage('조회된 내용이 없습니다!');

   End;
  UpdateQuery.Close;
end;

procedure TGB5243S.AdvStringGrid1GetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
    if  (ACol in [9]) then
         HAlign := taRightJustify
    else
         HAlign := taCenter   ;
end;

end.
