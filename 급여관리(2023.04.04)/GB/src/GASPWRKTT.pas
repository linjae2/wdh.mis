unit GASPWRKTT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, ComCtrls, ExtCtrls,
  DB, ADODB,comobj, ActiveX, AdvObj;

type
  TGASPWRKT = class(TForm)
    Panel1: TPanel;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    btn_add: TButton;
    btn_delete: TButton;
    btn_save: TButton;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    DTPJ1: TDateTimePicker;
    DTPJ2: TDateTimePicker;
    btn_search: TButton;
    ed_Id: TEdit;
    Panel3: TPanel;
    StringGrid1: TAdvColumnGrid;
    AQuery: TADOQuery;
    Label2: TLabel;
    btn_close: TButton;
    btn_GB: TButton;
    btn_excel: TButton;
    pl_NM: TPanel;
    pl_dept: TPanel;
    pl_costdp: TPanel;
    BQuery: TADOQuery;
    btn_search1: TButton;
    StringGrid2: TAdvColumnGrid;
    CQuery: TADOQuery;
    btn_search2: TButton;
    StringGrid11: TAdvColumnGrid;
    Label3: TLabel;
    procedure btn_addClick(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);
    procedure btn_searchClick(Sender: TObject);
    procedure btn_deleteClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btn_closeClick(Sender: TObject);
    procedure btn_excelClick(Sender: TObject);
    procedure StringGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure StringGrid1EditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure StringGrid1ClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure ed_IdKeyPress(Sender: TObject; var Key: Char);
    procedure btn_GBClick(Sender: TObject);
    procedure btn_search1Click(Sender: TObject);
    procedure StringGrid1GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure btn_search2Click(Sender: TObject);
  private
    { Private declarations }
    select_row : Integer;
    function getBeForeMonth(bfMonth, sDate: string): string;

  public
    { Public declarations }
   isyn : integer;
  end;

var
  GASPWRKT: TGASPWRKT;

implementation

uses mUtils,   comfunc,   GBDMT,   GASPLHT;

{$R *.dfm}

procedure Value_Insert(Query : TADOQuery; FieldNo : Integer; var data: Variant);
Var
   i : Integer;
Begin
   Query.First;
   Data := VarArrayCreate([0, Query.RecordCount], varVariant);

   i := 0;
   Repeat
      Data[i] := Query.Fields[FieldNo].AsString;
      inc(i);
      Query.Next;
   Until Query.Eof;
End;

procedure Set_Record(Sender: TStringGrid);
begin
  GASPWRKT.StringGrid1.Cells[ 0,0] :='No'                ;
  GASPWRKT.StringGrid1.Cells[ 1,0] :='개인번호'          ;
  GASPWRKT.StringGrid1.Cells[ 2,0] :='성    명'          ;
  GASPWRKT.StringGrid1.Cells[ 3,0] :='근태구분'          ;
  GASPWRKT.StringGrid1.Cells[ 4,0] :='초과근무일'        ;
  GASPWRKT.StringGrid1.Cells[ 5,0] :='근무시간(FROM)'    ;
  GASPWRKT.StringGrid1.Cells[ 6,0] :='근무시간(TO)'      ;
  GASPWRKT.StringGrid1.Cells[ 7,0] :='총근무시간'        ;
  GASPWRKT.StringGrid1.Cells[ 8,0] :='시간외 업무상세명' ;
  GASPWRKT.StringGrid1.Cells[ 9,0] :='근태구분코드'      ;
  GASPWRKT.StringGrid1.Cells[10,0] :='DEPT_CD'           ;
  GASPWRKT.StringGrid1.Cells[11,0] :='COST_UNT_CD'       ;
  GASPWRKT.StringGrid1.Cells[12,0] :='DTE'               ;
  GASPWRKT.StringGrid1.Cells[13,0] :='STM'               ;
  GASPWRKT.StringGrid1.Cells[14,0] :='ETM'               ;
  GASPWRKT.StringGrid1.Cells[15,0] :=''               ;
  GASPWRKT.StringGrid1.Cells[16,0] :=''               ;
  GASPWRKT.StringGrid1.Cells[17,0] :=''               ;
  GASPWRKT.StringGrid1.Cells[18,0] :=''               ;
  GASPWRKT.StringGrid1.ColWidths[15] := 0;
  GASPWRKT.StringGrid1.ColWidths[16] := 0;
  GASPWRKT.StringGrid1.ColWidths[17] := 0;
  GASPWRKT.StringGrid1.ColWidths[18] := 0;
end ;

procedure Set_Record_1(Sender: TStringGrid);
begin
  GASPWRKT.StringGrid2.Cells[ 0,0] :='No'                ;
  GASPWRKT.StringGrid2.Cells[ 1,0] :='     월 '          ;
  GASPWRKT.StringGrid2.Cells[ 2,0] :='개인번호'          ;
  GASPWRKT.StringGrid2.Cells[ 3,0] :='성    명'          ;
  GASPWRKT.StringGrid2.Cells[ 4,0] :='시간외근무시간'    ;
  GASPWRKT.StringGrid2.Cells[ 5,0] :='휴일근무시간'      ;
end ;

procedure Set_Record_3(Sender: TStringGrid);
begin
  GASPWRKT.StringGrid11.Cells[ 0,0] :='No'                ;
  GASPWRKT.StringGrid11.Cells[ 1,0] :='개인번호'          ;
  GASPWRKT.StringGrid11.Cells[ 2,0] :='성    명'          ;
  GASPWRKT.StringGrid11.Cells[ 3,0] :='근태구분'          ;
  GASPWRKT.StringGrid11.Cells[ 4,0] :='초과근무일'        ;
  GASPWRKT.StringGrid11.Cells[ 5,0] :='근무시간(FROM)'    ;
  GASPWRKT.StringGrid11.Cells[ 6,0] :='근무시간(TO)'      ;
  GASPWRKT.StringGrid11.Cells[ 7,0] :='시간외 업무상세명' ;
  GASPWRKT.StringGrid11.Cells[ 8,0] :='총근무시간'        ;
  GASPWRKT.StringGrid11.Cells[ 9,0] :='시간당 금액'     ;
  GASPWRKT.StringGrid11.Cells[10,0] :='해당초과근무수당';
  GASPWRKT.StringGrid11.Cells[11,0] :='통상임금'        ;
end ;

procedure TGASPWRKT.FormShow(Sender: TObject);
var
last_day :string;
begin
    GBDMS.CDSet_Sysdate.Active := True;
 //1.조회하는 시점의 월의 첫날   예를들면 2011.11.29 조회하면 2011.11에 첫날인 01을 더해 2011.11.01
     DTPJ1.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] +GBDMS.CDSet_Sysdate.FieldValues['SYS_M']+ '01');
 //2.조회하는 시점의 월의 다음달 예를들면 2011.11.29 조회하면 2011.11에 다음달인  01을 더하고 첫날 01을 더해  2011.12.01
     last_day := getBeForeMonth('+1',GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] +GBDMS.CDSet_Sysdate.FieldValues['SYS_M']+GBDMS.CDSet_Sysdate.FieldValues['SYS_D'])+'01';
 //3.2번에서 바꾼 날짜에서 하루를 빼면 조회하는 달의 마지막 날이된다.
     DTPJ2.Date := StrToDate2(last_day)-1;
    GBDMS.CDSet_Sysdate.Active := False;

  //폼이 열릴떄 기본으로 시간외로 셋팅해주려고..
  StringGrid1.Cells[3, 1] := '시간외근무                   /1';
  StringGrid1.Cells[8, 1] := '토요진료';

 //순번 셋팅
  StringGrid1.Cells[0, 1] := '1';
  StringGrid1.SetFocus;
  StringGrid1.Col := 1;

    isyn :=1 ;
//  btn_searchClick(sender);

end;

procedure TGASPWRKT.StringGrid1KeyPress(Sender: TObject; var Key: Char);
var
s_ID,v_ID, v_NM,v_DEPT_CD,v_COST_UNT_CD: string;
nValue :integer;
v_STM, v_ETM :string;
begin
//1.개인번호 또는 사원명 치면 사원명 나오도록
  IF (Key = #13) AND (StringGrid1.Col = 1) THEN
  BEGIN
      if (Length(StringGrid1.Cells[1, StringGrid1.row]) = 0) then
      begin
         Exit;
      end;


     s_ID := StringGrid1.Cells[1, StringGrid1.row];

    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GBDMS.ADOConnection1;

      with AQuery  do begin
         Close;
         sql.Clear;
         sql.Add(' SELECT ID,NM , DEPT_CD,COST_UNT_CD ');
         sql.Add(' FROM GAINSAMT                      ');
         sql.Add(' WHERE (ID = '''+ s_ID +''' )       ');
         sql.Add('    OR (NM = '''+ s_ID +''' )       ');

         if  (copy(s_ID,1,1) <> '2') then
         begin
         sql.Add('  AND isNull(rTrim(RET_DTE), ''99999999'') >= convert(char(8),getdate(),112)       ');
         end;

         open;
         v_ID           := FieldByName('ID').AsString;
         v_NM           := FieldByName('NM').AsString;
         v_DEPT_CD      := FieldByName('DEPT_CD').AsString;
         v_COST_UNT_CD  := FieldByName('COST_UNT_CD').AsString;

      end;

    If AQuery.RecordCount > 0 Then
     Begin
     StringGrid1.Cells[ 1, StringGrid1.row] := v_ID         ;
     StringGrid1.Cells[ 2, StringGrid1.row] := v_NM         ;
     StringGrid1.Cells[10, StringGrid1.row] := v_DEPT_CD    ;
     StringGrid1.Cells[11, StringGrid1.row] := v_COST_UNT_CD;
     StringGrid1.Col := 2;
     End
    Else
     Begin
     StringGrid1.Col := 1;
     showmessage('존재하지 않는 개인번호 또는 성명입니다! 확인하세요!');
     exit;
     End ;
    AQuery.Close;
    AQuery.Free;    //AQuery.Destroy;
  END;

     ///개인번호에에 포커스가 가면 자동으로 엔터를 쳐서 다음 순번인 접수일자로 포커스가 가도록
     if StringGrid1.Col = 2 then
        begin
        key := #13;
     end;

    IF Key = #13  THEN
     BEGIN
        //cell값이 null이면  tab오더가 되지 않도록 하는 쿼리
        If (StringGrid1.Col = 4)  then
         Begin
            if (length(trim(StringReplace(StringGrid1.Cells[StringGrid1.Col, StringGrid1.row], '-', '', [rfReplaceAll ])))= 8) then
                begin
                 if  (StringGrid1.Cells[ 9, StringGrid1.row] = '7' ) then
                      StringGrid1.Col := StringGrid1.Col + 3
                 else
                      StringGrid1.Col := StringGrid1.Col + 1 ;
                end
            else
              begin
              ShowMessage('날짜 형식이 맞지않습니다!확인하세요!');
              Exit;
              end;
         End
        Else if (StringGrid1.Cells[StringGrid1.Col, StringGrid1.row]<>'') and (StringGrid1.Col < 3 ) then
                 StringGrid1.Col := StringGrid1.Col + 2
        Else if (StringGrid1.Cells[StringGrid1.Col, StringGrid1.row]<>'') and (StringGrid1.Col < 7 ) then
               BEgin
               //근태 구분이 7 기타인 경우 시간 넣지않고 가도록 한다 2013.11.27 신규 생성 start
               IF  StringGrid1.Cells[ 9, StringGrid1.row] <> '7' THEN
               bEGIN
                If (StringGrid1.Col = 5) or (StringGrid1.Col = 6) then
                  Begin
                      v_STM :=trim(StringReplace(StringGrid1.Cells[ 5,StringGrid1.row], ':', '', [rfReplaceAll ]));
                      v_ETM :=trim(StringReplace(StringGrid1.Cells[ 6,StringGrid1.row], ':', '', [rfReplaceAll ]));

                     //07:00 이와같은 형태인지 점검 -start
                      if  ((StringGrid1.Col = 5) and (length(v_STM) < 4) )       OR
                           ( (StringGrid1.Col = 5) and (length(v_STM) = 4) and (copy(v_STM,1,2)='00') )
                       then
                       begin
                       showmessage('근무시작시간이 바르게 입력 되지않았습니다. 확인하세요!');
                       exit;
                       end ;

                      if  ((StringGrid1.Col = 6) and (length(v_ETM) < 4))   OR
                           ((StringGrid1.Col = 6) and (length(v_ETM) = 4) and (copy(v_ETM,1,2)='00') )
                       then
                       begin
                       showmessage('근무종료시간이 바르게 입력 되지않았습니다. 확인하세요!');
                       exit;
                       end ;
                     //07:00 이와같은 형태인지 점검 end

                    //근무시간산출 분(MM)까지 체크되지않음 -start
                    if (v_STM <> '') and (v_ETM <> '')  and
                       (StrToInt(v_STM)  < StrToInt(v_ETM) ) then
                     begin
                     nValue := StrToInt(Copy(v_ETM, 1, 2)) - StrToInt(Copy(v_STM, 1, 2));
                     StringGrid1.Cells[ 7, StringGrid1.row] :=IntToStr(nValue);
                     end ;

                     if (v_STM <> '') and (v_ETM <> '')  and
                       (StrToInt(v_STM)  >= StrToInt(v_ETM) ) then
                     begin
                       showmessage('근무종료시간이 근무시작시간보다 빠를 수는 없습니다.');
                       exit;
                     end ;

                    //근무시간산출 분까지 체크되지않음 -end
                   StringGrid1.Col := StringGrid1.Col + 1
                  End
               eLSE
                bEGIN
                 StringGrid1.Col := StringGrid1.Col + 1 ;
                eND;
               eND;
               //근태 구분이 7 기타인 경우 시간 넣지않고 가도록 한다 2013.11.27 신규 생성  -end
               ENd
        //2013.09.25 시간을을 입력하지 않으면 저장되지 않도록
        Else
         Begin
              //시간이 null값을수 없어서 변환//
                if trim(StringGrid1.Cells[ 7, StringGrid1.row]) ='' then
                    StringGrid1.Cells[ 7, StringGrid1.row] :='0';
             //비교
             if StrToInt(StringGrid1.Cells[ 7, StringGrid1.row]) <= 0  then
                 begin
                 StringGrid1.Cells[ 7, StringGrid1.row] := '';
                 ShowMessage('!! 총근무시간이 입력되지 않았습니다!');
                 Exit;
                 end ;

              if ((StrToInt(StringGrid1.Cells[ 7, StringGrid1.row]) > 0) and  (StringGrid1.Cells[ 9, StringGrid1.row] <> '7')) then
                bEgin

                    iF  (trim(StringReplace(StringGrid1.Cells[ 5,StringGrid1.row], ':', '', [rfReplaceAll ])) ='') then
                     begin
                     ShowMessage('!! 근무시작시간이 입력되지 않았습니다!');
                     StringGrid1.Cells[ 7, StringGrid1.row] := '';
                     Exit;
                     end
                    eLse if (trim(StringReplace(StringGrid1.Cells[ 6,StringGrid1.row], ':', '', [rfReplaceAll ])) ='') then
                     begin
                     ShowMessage('!! 근무종료시간이 입력되지 않았습니다!');
                     StringGrid1.Cells[ 7, StringGrid1.row] := '';
                     Exit;
                     end
                eNd  ;

             btn_saveClick(sender);
             //초과근무일이 없는 상태에서 계속 row만 add되는걸 막기 위해
             //마지막 row여야만 추가되도록 한다 -start
             if  ((StringGrid1.RowCount-1) = StringGrid1.row) then
               begin
               btn_addClick(sender);
               end;
         End;
     END;
     //사원명에 포커스가 가면 자동으로 엔터를 쳐서 다음 순번인 접수일자로 포커스가 가도록
end;

procedure TGASPWRKT.StringGrid1EditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
nValue :integer;
v_STM, v_ETM,v_DTE :string;
begin
 //2014.03.18 출근관리에 값이 있으면 일단 갖고와서 보여준다.-start
   If (ACol in [4]) and (ARow = ARow) and
      (Copy(StringGrid1.Cells[ 3, ARow],Pos('/',StringGrid1.Cells[ 3, ARow])+1,1) <>'7') then
     begin
       v_DTE :=StringReplace(StringGrid1.Cells[ 4,ARow], '-', '', [rfReplaceAll ]);
       AQuery := TADOQuery.Create(Application);
       AQuery.Connection := GBDMS.ADOConnection1;

        With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select   min(case when (ASSIGUBN =''1'') and (isnull(FLAG,'''') in (''I'',''''))  then  ENTDATE                ');
          SQl.Add('                  when (ASSIGUBN =''1'') and (isnull(FLAG,'''') =''U'') then  UENTDATE   end )     ENTDATE     ');
          SQl.Add('        ,max(case when (ASSIGUBN =''2'') and (isnull(FLAG,'''') in (''I'',''''))  then  ENTDATE                ');
          SQl.Add('                  when (ASSIGUBN =''2'') and (isnull(FLAG,'''') =''U'') then  UENTDATE   end )     ENTDATE1    ');
          SQl.Add('  from  jmis.dbo.GAENTERADM                                                                                    ');
          SQl.Add(' where convert(char(8),ENTDATE, 112) ='''+ v_DTE+'''                                      ');
          SQl.Add('  and   ID ='''+ StringGrid1.Cells[ 1,ARow]+'''                                                                ');
         Open;
        first;
         If AQuery.RecordCount > 0 Then
         Begin
          if AQuery.FieldByName('ENTDATE').AsString <> '' then
             begin
             StringGrid1.Cells[ 5,ARow] := copy(AQuery.FieldByName('ENTDATE').AsString,12,5);
             StringGrid1.Cells[13,ARow] := copy(AQuery.FieldByName('ENTDATE').AsString,12,2)+copy(AQuery.FieldByName('ENTDATE').AsString,15,2);
             end ;
          if AQuery.FieldByName('ENTDATE1').AsString <> '' then
             begin
             StringGrid1.Cells[ 6,ARow] := copy(AQuery.FieldByName('ENTDATE1').AsString,12,5);
             StringGrid1.Cells[14,ARow] := copy(AQuery.FieldByName('ENTDATE1').AsString,12,2)+copy(AQuery.FieldByName('ENTDATE1').AsString,15,2);
             end;
         End;
        end;
       AQuery.Close;
       AQuery.Free;
     end;
 //2014.03.18 출근관리에 값이 있으면 일단 갖고와서 보여준다.-end



 //1.근무일,근무시간(from,To)에서 입력한 값을 (-,:)없는 상태로 옮긴다. -start
    if (ACol = 4) and (ARow = ARow) then
     begin
     StringGrid1.Cells[12,ARow]  :=StringReplace(StringGrid1.Cells[ 4,ARow], '-', '', [rfReplaceAll ]);
     end
    else if (ACol = 5) and (ARow = ARow) then
     begin
     StringGrid1.Cells[13,ARow]  :=StringReplace(StringGrid1.Cells[ 5,ARow], ':', '', [rfReplaceAll ]);
     v_STM := trim(StringGrid1.Cells[13, ARow]);
         if v_STM ='' then   v_STM :='0' ;
     end
    else if (ACol = 6) and (ARow = ARow) then
     begin
     StringGrid1.Cells[14,ARow]  :=StringReplace(StringGrid1.Cells[ 6,ARow], ':', '', [rfReplaceAll ]);
     v_ETM := trim(StringGrid1.Cells[14, ARow]);
          if v_ETM ='' then   v_ETM :='0' ;
     end;
 //1.근무시간(from,To)에서 입력한 값을 :없는 상태로 옮긴다. -end

 //2.근무시간을 계산한다.-start
   If (ACol in [5, 6]) and (ARow = ARow) Then
    Begin
     v_STM := trim(StringReplace(StringGrid1.Cells[ 5,ARow], ':', '', [rfReplaceAll ]));
     v_ETM := trim(StringReplace(StringGrid1.Cells[ 6,ARow], ':', '', [rfReplaceAll ]));
      iF StringGrid1.Cells[ 3,ARow] <> '7'  tHEN
      bEGIN
       if (v_STM <> '') and (v_ETM <> '')  and
          (StrToInt(v_STM)  < StrToInt(v_ETM) ) then
        begin
        nValue := StrToInt(Copy(v_ETM, 1, 2)) - StrToInt(Copy(v_STM, 1, 2));
        StringGrid1.Cells[ 7, ARow] :=IntToStr(nValue);
        end
       else if   v_ETM = '0' then
        begin
        StringGrid1.Cells[ 7, ARow] :='';
        end;
      eND;
    End;
 //2.근무시간을 계산한다.-end

 //3.근태구분값을 갖고온다 -start
     If (ACol in [3]) and (ARow = ARow) Then
     begin
     StringGrid1.Cells[ 9,ARow] := Copy(StringGrid1.Cells[ 3, ARow],Pos('/',StringGrid1.Cells[ 3, ARow])+1,1);
     end;
 //3.근태구분값을 갖고온다 -end

{//3.근무시간을 강제로 입력한 경우 워닝 띄우기 -start
   IF (ACol =7) and (ARow = ARow) THEN
    BEGIN
       v_STM := trim(StringReplace(StringGrid1.Cells[ 5,ARow], ':', '', [rfReplaceAll ]));
       v_ETM := trim(StringReplace(StringGrid1.Cells[ 6,ARow], ':', '', [rfReplaceAll ]));

       If (v_STM <> '') and (v_ETM <> '')  And
          (StrToInt(v_STM)  < StrToInt(v_ETM) ) Then
        Begin
        nValue := StrToInt(Copy(v_ETM, 1, 2)) - StrToInt(Copy(v_STM, 1, 2));
          //기존 입력값과 계산값 비교 후 메세지창
          iF StringGrid1.Cells[ 7, ARow] <> IntToStr(nValue) tHen
           bEgin
             if MessageDlg('입력하신 근무시간이 '+#13#10+#13#10+
                          '근무시작시간과 근무종료시간의 계산과 다릅니다.'+#13#10+  #13#10+
                          '계속 하시겠습니까?'
                          , mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                begin
                StringGrid1.Cells[ 7, ARow] := StringGrid1.Cells[ 7, ARow] ;
                end
             else
                begin
                StringGrid1.Cells[ 7, ARow] :=IntToStr(nValue);
                end;
           eNd
          eLse
           bEgin
            StringGrid1.Cells[ 7, ARow] :=IntToStr(nValue);
           eNd;
        End;
    END;

//3.근무시간을 강제로 입력한 경우 워닝 띄우기 -end  }

end;

procedure TGASPWRKT.StringGrid1ClickCell(Sender: TObject; ARow,
  ACol: Integer);
var
nValue :integer;
v_STM, v_ETM :string;
begin
 //3.근태구분값을 갖고온다 -start
     If (ACol in [3]) and (ARow = ARow) Then
     begin
     StringGrid1.Cells[ 9,ARow] := Copy(StringGrid1.Cells[ 3, ARow],Pos('/',StringGrid1.Cells[ 3, ARow])+1,1);
     end;
 //3.근태구분값을 갖고온다 -end


 //1.근무시간(from)가  근무시간(To)보다 작을 수 없다.-start
    If (ACol = 6) and (ARow = ARow) Then
    Begin
     StringGrid1.Cells[13,ARow]  :=StringReplace(StringGrid1.Cells[ 5,ARow], ':', '', [rfReplaceAll ]);
     v_STM := trim(StringGrid1.Cells[13, ARow]);

     if v_STM ='' then   v_STM :='0' ;

     StringGrid1.Cells[14,ARow]  :=StringReplace(StringGrid1.Cells[ 6,ARow], ':', '', [rfReplaceAll ]);
     v_ETM := trim(StringGrid1.Cells[14, ARow]);

     if v_ETM ='' then   v_ETM :='0' ;

      iF StringGrid1.Cells[ 9,ARow] <> '7'  tHEN
      bEGIN

     //2.근무시간을 계산한다.-start
       if (v_STM <> '')   and (v_ETM <> '')  and
          (StrToInt(v_STM)  < StrToInt(v_ETM) ) then
        begin
        nValue := StrToInt(Copy(v_ETM, 1, 2)) - StrToInt(Copy(v_STM, 1, 2));
        StringGrid1.Cells[ 7, ARow] :=IntToStr(nValue);
        end ;
     eND;


     {  else if   v_ETM <> '0' then
        begin
        ShowMessage('근무시간을 확인하시기 바랍니다.' + #13#13 +
                    '근무시작시간이 근무종료시간보다 작거나 같을 수 없습니다.');
        exit;
        end;
      }
     //2.근무시간을 계산한다.-end
    End;
 //1.근무시간(from,To)에서 입력한 값을 :없는 상태로 옮긴다. -end
end;

function TGASPWRKT.getBeForeMonth(bfMonth, sDate: string): string;
var
    wADOQuery: TADOQuery;
    iResult, Calc_Month: string;
begin
    iResult := '';
    Calc_Month := '';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT (VARCHAR(6),DATEADD(MM,' + bfMonth + ',CONVERT(DATETIME, ' + '''' + Trim(sDate) +
            ''')), 112)');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


procedure TGASPWRKT.ed_IdKeyPress(Sender: TObject; var Key: Char);
var
s_ID :string;
begin
 If key = #13 then
  Begin

    if trim(ed_Id.Text) = '' then
     begin
      pl_NM.Caption        := '';
      pl_dept.Caption      := '';
      pl_costdp.Caption    := '';
      Exit;
     end;

    s_ID := trim(ed_Id.Text);

    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GBDMS.ADOConnection1;

      with AQuery  do begin
         Close;
         sql.Clear;
         sql.Add(' SELECT ID,NM , DEPT_CD,COST_UNT_CD ');
         sql.Add(' FROM GAINSAMT                      ');
         sql.Add(' WHERE (ID = '''+ s_ID +''' )       ');
         sql.Add('    OR (NM = '''+ s_ID +''' )       ');
        if  (copy(s_ID,1,1) <> '2') then
         begin
         sql.Add('  AND isNull(rTrim(RET_DTE), ''99999999'') >= convert(char(8),getdate(),112)       ');
         end;


         open;
         ed_Id.Text           := FieldByName('ID').AsString;
         pl_NM.Caption        := FieldByName('NM').AsString;
         pl_dept.Caption      := FieldByName('DEPT_CD').AsString;
         pl_costdp.Caption    := FieldByName('COST_UNT_CD').AsString;
      end;
      AQuery.Close;
      AQuery.Free;

   if isyn = 1 then
     btn_searchClick(Sender)
   else if isyn = 2 then
     btn_search1Click(Sender)
   else if isyn = 3 then
     btn_search2Click(Sender) ;




 End;
end;

procedure TGASPWRKT.btn_addClick(Sender: TObject);
begin
    if StringGrid1.RowCount = 2 then
     begin
        if StringGrid1.Cells[0, 1] = '' then
            select_row := 1
        else
        begin
            select_row := StringGrid1.RowCount;
            StringGrid1.RowCount := StringGrid1.RowCount + 1;
        end;
     end
    else
     begin
        select_row := StringGrid1.RowCount;
        StringGrid1.RowCount := StringGrid1.RowCount + 1;
     end;

    StringGrid1.Cells[ 0, select_row] := IntToStr(select_row);
    if pl_NM.Caption <> '' then
     begin
      StringGrid1.Cells[ 1, select_row] := trim(ed_Id.Text);
      StringGrid1.Cells[ 2, select_row] := pl_NM.Caption  ;
      StringGrid1.Cells[ 3, select_row] := '시간외근무                   /1';// '';
      StringGrid1.Cells[ 4, select_row] := '';
      StringGrid1.Cells[ 5, select_row] := '';
      StringGrid1.Cells[ 6, select_row] := '';
      StringGrid1.Cells[ 8, select_row] := '토요진료';
      StringGrid1.Cells[10, select_row] := pl_dept.Caption ;
      StringGrid1.Cells[11, select_row] := pl_costdp.Caption;

      StringGrid1.SetFocus;
      StringGrid1.row := select_row;
      StringGrid1.Col := 4;

     end
    else
     begin
      StringGrid1.Cells[ 1, select_row] := '';
      StringGrid1.Cells[ 2, select_row] := '';
      StringGrid1.Cells[ 3, select_row] := '시간외근무                   /1';// '';
      StringGrid1.Cells[ 4, select_row] := '';
      StringGrid1.Cells[ 5, select_row] := '';
      StringGrid1.Cells[ 6, select_row] := '';
      StringGrid1.Cells[ 8, select_row] := '토요진료';

      StringGrid1.SetFocus;
      StringGrid1.row := select_row;
      StringGrid1.Col := 1;
     end;
end;

procedure TGASPWRKT.btn_searchClick(Sender: TObject);
var
v_from, v_to :string;
i:integer;
begin
  isyn               :=1 ;
  btn_add.Enabled    :=true ;
  btn_save.Enabled   :=true ;
  btn_delete.Enabled :=true ;
  StringGrid1.Visible:=true ;
  StringGrid2.Visible:=false ;
  StringGrid11.Visible:=false ;
  Label3.Visible:=false ;

  StringGrid1.row:=0;
  StringGrid1.ClearNormalCells;
  StringGrid1.RowCount:=1;


    if trim(ed_Id.Text) = '' then
     begin
      pl_NM.Caption        := '';
      pl_dept.Caption      := '';
      pl_costdp.Caption    := '';
     end;


//기간
 v_from  :=  DateToStr2(DTPJ1.Date) ;
 v_to    :=  DateToStr2(DTPJ2.Date) ;

  Set_Record(StringGrid1);

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select  a.ID                                                                      /*개인번호*/         ');
          SQl.Add('       ,b.NM                                                                      /*성명*/             ');
          SQl.Add('       ,case when a.N_BB = 1 then ''시간외근무                   /1''                                  ');
          SQl.Add('             when a.N_BB = 2 then ''휴일근무                     /2''                                  ');
          SQl.Add('             when a.N_BB = 7 then ''기타근무                     /7''   end  N_NN /*근태구분*/         ');
          SQl.Add('       ,a.DTE                                                                     /*초과근무일*/       ');
          SQl.Add('       ,case when  a.N_BB in (1,7) then a.OT_STM                                                       ');
          SQl.Add('             when  a.N_BB = 2 then a.HOLI_STM  end  STM                           /*초과근무시작시간*/ ');
          SQl.Add('       ,case when  a.N_BB in (1,7) then a.OT_ETM                                                       ');
          SQl.Add('             when  a.N_BB = 2 then a.HOLI_ETM  end  ETM                           /*초과근무종료시간*/ ');
          //SQl.Add('       ,a.N_CC                                                                    /*총근무시간*/       ');
          SQl.Add('       ,case when  a.N_BB in (1,7) then a.OT                                                           ');
          SQl.Add('             when  a.N_BB = 2 then a.HOLI  end  TM                                /*총근무시간*/       ');
          SQl.Add('       ,a.OT_NM                                                                   /*시간외업무상세명*/ ');
          SQl.Add('       ,a.N_BB                                                                    /*근태구분코드*/     ');
          SQl.Add('       ,b.COST_UNT_CD   DEPT_CD                                                   /*발령부서*/         ');
          SQl.Add('       ,b.COST_UNT_CD                                                             /*소속부서*/         ');
          SQl.Add('       ,isnull(a.APPR_YN,''N'')  APPR_YN                                          /*급여반영*/         ');
          SQl.Add('from  GASPWRKT  a,  GBSALBCT b                                                   ');
          SQl.Add('where a.ID  = b.ID                                                               ');
          SQl.Add('and   a.DTE >=''' + copy(v_from,1,8)+ '''                                        ');
          SQl.Add('and   a.DTE <=''' + copy(v_to,1,8)+ '''                                          ');
          if trim(ed_Id.Text) <> '' then
          begin
          SQl.Add('and   a.ID =''' + trim(ed_Id.Text)+ '''                                          ');
          end;
          SQl.Add('order By a.ID,a.DTE                                                              ');
         Open;

         first;

           if AQuery.RecordCount <= 0 then
            begin
            showmessage('자료가 없습니다');
            StringGrid1.row:=0;
            StringGrid1.ClearNormalCells;
            StringGrid1.RowCount:=1;
            Set_Record(StringGrid1);

            end
           else
            StringGrid1.RowCount :=  1;

           i :=1 ;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid1.RowCount:=StringGrid1.RowCount + 1;
              StringGrid1.Cells[ 0,StringGrid1.RowCount-1] := IntToStr(i);
              StringGrid1.Cells[ 1,StringGrid1.RowCount-1] := AQuery.FieldByName('ID').AsString;
              StringGrid1.Cells[ 2,StringGrid1.RowCount-1] := AQuery.FieldByName('NM').AsString;
              StringGrid1.Cells[ 3,StringGrid1.RowCount-1] := AQuery.FieldByName('N_NN').AsString;
              StringGrid1.Cells[ 4,StringGrid1.RowCount-1] := copy(AQuery.FieldByName('DTE').AsString,1,4) +'-'+copy(AQuery.FieldByName('DTE').AsString,5,2) +'-'+copy(AQuery.FieldByName('DTE').AsString,7,2)   ;
              if  AQuery.FieldByName('N_BB').AsInteger <> 7 then
              begin
              StringGrid1.Cells[ 5,StringGrid1.RowCount-1] := copy(AQuery.FieldByName('STM').AsString,1,2) +':'+copy(AQuery.FieldByName('STM').AsString,3,2) ;
              StringGrid1.Cells[ 6,StringGrid1.RowCount-1] := copy(AQuery.FieldByName('ETM').AsString,1,2) +':'+copy(AQuery.FieldByName('ETM').AsString,3,2) ;
              end
              else
              begin
              StringGrid1.Cells[ 5,StringGrid1.RowCount-1] :=  '';
              StringGrid1.Cells[ 6,StringGrid1.RowCount-1] :=  '';
              end;
              StringGrid1.Cells[ 7,StringGrid1.RowCount-1] := IntToStr(AQuery.FieldByName('TM').AsInteger)   ;
              StringGrid1.Cells[ 8,StringGrid1.RowCount-1] := AQuery.FieldByName('OT_NM').AsString           ;
              StringGrid1.Cells[ 9,StringGrid1.RowCount-1] := IntToStr(AQuery.FieldByName('N_BB').AsInteger) ;
              StringGrid1.Cells[10,StringGrid1.RowCount-1] := AQuery.FieldByName('DEPT_CD').AsString         ;
              StringGrid1.Cells[11,StringGrid1.RowCount-1] := AQuery.FieldByName('COST_UNT_CD').AsString     ;
              StringGrid1.Cells[12,StringGrid1.RowCount-1] := AQuery.FieldByName('DTE').AsString             ;
              StringGrid1.Cells[13,StringGrid1.RowCount-1] := AQuery.FieldByName('STM').AsString             ;
              StringGrid1.Cells[14,StringGrid1.RowCount-1] := AQuery.FieldByName('ETM').AsString             ;
              StringGrid1.Cells[15,StringGrid1.RowCount-1] := AQuery.FieldByName('APPR_YN').AsString         ;

              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;


procedure TGASPWRKT.btn_search1Click(Sender: TObject);
var
v_from, v_to :string;
i:integer;
begin
  isyn               :=2 ;
  btn_add.Enabled    :=false ;
  btn_save.Enabled   :=false ;
  btn_delete.Enabled :=false ;
  StringGrid1.Visible:=false ;
  StringGrid2.Visible:=true  ;
  StringGrid11.Visible:=false ;
  Label3.Visible:=false ;



  StringGrid2.row:=0;
  StringGrid2.ClearNormalCells;
  StringGrid2.RowCount:=1;


    if trim(ed_Id.Text) = '' then
     begin
      pl_NM.Caption        := '';
      pl_dept.Caption      := '';
      pl_costdp.Caption    := '';
     end;
  

//기간
 v_from  :=  DateToStr2(DTPJ1.Date) ;
 v_to    :=  DateToStr2(DTPJ2.Date) ;

  Set_Record_1(StringGrid2);

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

    With AQuery Do Begin
     Close;
      SQL.Clear;
      SQl.Add('select substring(a.DTE,1,6) DTE                                            ');
      SQl.Add('      ,a.ID  ,b.NM                                                         ');
      SQl.Add('      ,sum(case when a.N_BB in (1 , 7) then a.N_CC else 0 end) OT_OVR_TM   ');
      SQl.Add('      ,sum(case when a.N_BB = 2 then a.N_CC else 0 end) OT_HOL_TM          ');
      SQl.Add('from  GASPWRKT  a,  GBSALBCT b                                             ');
      SQl.Add('where a.ID  = b.ID                                                         ');
      SQl.Add('and   a.DTE >=''' + copy(v_from,1,8)+ '''                                  ');
      SQl.Add('and   a.DTE <=''' + copy(v_to,1,8)+ '''                                    ');
      if trim(ed_Id.Text) <> '' then
      begin
      SQl.Add('and   a.ID =''' + trim(ed_Id.Text)+ '''                            ');
      end;
      SQl.Add('group By  substring(a.DTE,1,6),a.ID ,b.NM                          ');
     Open;

    first;

   if AQuery.RecordCount <= 0 then
    begin
    showmessage('자료가 없습니다');
    StringGrid2.row:=0;
    StringGrid2.ClearNormalCells;
    StringGrid2.RowCount:=1;
    Set_Record_1(StringGrid2);

    end
      else
       StringGrid2.RowCount :=  1;

           i :=1 ;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid2.RowCount:=StringGrid2.RowCount + 1;
              StringGrid2.Cells[ 0,StringGrid2.RowCount-1] := IntToStr(i);
              StringGrid2.Cells[ 1,StringGrid2.RowCount-1] := copy(AQuery.FieldByName('DTE').AsString,1,4)+'-'+copy(AQuery.FieldByName('DTE').AsString,5,2);
              StringGrid2.Cells[ 2,StringGrid2.RowCount-1] := AQuery.FieldByName('ID').AsString;
              StringGrid2.Cells[ 3,StringGrid2.RowCount-1] := AQuery.FieldByName('NM').AsString;
              StringGrid2.Cells[ 4,StringGrid2.RowCount-1] := IntToStr(AQuery.FieldByName('OT_OVR_TM').AsInteger)   ;
              StringGrid2.Cells[ 5,StringGrid2.RowCount-1] := IntToStr(AQuery.FieldByName('OT_HOL_TM').AsInteger)   ;
              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;


procedure TGASPWRKT.btn_saveClick(Sender: TObject);
var
i,nValue : integer ;
v_STM, v_ETM,v_gubun :string;
v_OT_STM,v_OT_ETM ,v_HOLI_STM,v_HOLI_ETM :String;
v_N_BB  ,v_OT     ,v_HOLI    ,v_N_CC    : integer ;
v_EDIT_ID,v_EDIT_ID1, v_EDIT_DTE,v_EDIT_DTE1 :String;
begin

 FOR i := 1 to StringGrid1.RowCount-1 do
  BEGIN
   IF  (StringGrid1.Cells[1,i]  <> '') AND
       (StringGrid1.Cells[4,i]  <> '') AND
      // (StringGrid1.Cells[5,i]  <> '') AND
      // (StringGrid1.Cells[6,i]  <> '') AND
       (StringGrid1.Cells[7,i]  <> '')
   THEN
    BEGIN
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GBDMS.ADOConnection1;

   //1.근무시간을 강제로 입력한 경우 워닝 띄우기 -start
     //2014.03.18 '  :  '로 값이 들어갈때 에러가 날수 있으므로 00:00이 들어가게 변경 -start
      if (StringGrid1.Cells[ 9, i] <> '7') then
        begin
          if (StringGrid1.Cells[ 5, i] = '  :  ') then StringGrid1.Cells[ 5, i] :='00:00' ;
          if (StringGrid1.Cells[ 6, i] = '  :  ') then StringGrid1.Cells[ 6, i] :='00:00' ;
        end;
     //2014.03.18 '  :  '로 값이 들어갈때 에러가 날수 있으므로 00:00이 들어가게 변경 -end

       v_STM := trim(StringReplace(StringGrid1.Cells[ 5, i], ':', '', [rfReplaceAll ]));
       v_ETM := trim(StringReplace(StringGrid1.Cells[ 6, i], ':', '', [rfReplaceAll ]));
        if (StringGrid1.Cells[ 9, i] <> '7') then
         begin
         nValue := StrToInt(Copy(v_ETM, 1, 2)) - StrToInt(Copy(v_STM, 1, 2));
         end;

       If (StringGrid1.Cells[ 7, i] <> IntToStr(nValue)) AND (StringGrid1.Cells[ 9, i] <> '7') Then
        Begin
             if MessageDlg('직원 '+ StringGrid1.Cells[ 2, i]+'님 '+#13#10+  #13#10+
                           StringGrid1.Cells[ 4, i]+' 의'+#13#10+  #13#10+
                          '입력하신 근무시간이 '+#13#10+ #13#10+
                          '근무시작시간과 근무종료시간의 계산과 다릅니다.'+#13#10+#13#10+
                          '계속 하시겠습니까?'
                          , mtConfirmation, [mbYes, mbNo], 0) = mrYES then
                begin
                StringGrid1.Cells[ 7, i] := StringGrid1.Cells[ 7, i] ;
                end
             else
                begin
                StringGrid1.Cells[ 7, i] :=IntToStr(nValue);
                end;
        End;
   //1.근무시간을 강제로 입력한 경우 워닝 띄우기 -end

   //2.근무시간 입력 형태 -start
   //07:00 이와같은 형태인지 점검 -start

  IF StringGrid1.Cells[ 9, i]  <> '7' THEN
  BEGIN
      if   (length(v_STM) < 4)       OR
           ((length(v_STM) = 4) and (copy(v_STM,1,2)='00') )
       then
       begin
       showmessage( '직원 '+ StringGrid1.Cells[ 2, i]+'님 '+#13#10+  #13#10+
                     StringGrid1.Cells[ 4, i]+' 의'        +#13#10+  #13#10+
                    '근무시작시간이 바르게 입력 되지않았습니다. 확인하세요!');
       exit;
       end ;

      if   (length(v_ETM) < 4)   OR
           ((length(v_ETM) = 4) and (copy(v_ETM,1,2)='00') )
       then
       begin
       showmessage( '직원 '+ StringGrid1.Cells[ 2, i]+'님 '+#13#10+  #13#10+
                     StringGrid1.Cells[ 4, i]+' 의'        +#13#10+  #13#10+
                    '근무종료시간이 바르게 입력 되지않았습니다. 확인하세요!');
       exit;
       end ;
      //07:00 이와같은 형태인지 점검 end

      if (v_STM <> '') and (v_ETM <> '')  and
        (StrToInt(v_STM)  >= StrToInt(v_ETM) ) then
      begin
        showmessage( '직원 '+ StringGrid1.Cells[ 2, i]+'님 '+#13#10+  #13#10+
                      StringGrid1.Cells[ 4, i]+' 의'        +#13#10+  #13#10+
                     '근무종료시간이 근무시작시간보다 빠를 수는 없습니다.');
        exit;
      end ;
   //근무시간산출 분까지 체크되지않음 -end
   //2.근무시간 입력 형태 -end
  END;

    StringGrid1.Cells[ 9,i] := Copy(StringGrid1.Cells[ 3, i],Pos('/',StringGrid1.Cells[ 3, i])+1,1);

    if  (StrToInt(StringGrid1.Cells[ 9,i]) =1) or (StrToInt(StringGrid1.Cells[ 9,i]) =7)   then
     begin
      v_OT_STM     := trim(StringGrid1.Cells[13,i]);
      v_OT_ETM     := trim(StringGrid1.Cells[14,i]);
      v_HOLI_STM   := '' ;
      v_HOLI_ETM   := '' ;
      end
    else if  StrToInt(StringGrid1.Cells[ 9,i]) =2  then
      begin
       v_OT_STM     := '' ;
       v_OT_ETM     := '' ;
       v_HOLI_STM   := trim(StringGrid1.Cells[13,i]);
       v_HOLI_ETM   := trim(StringGrid1.Cells[14,i]);
      end;


    StringGrid1.Cells[12,i]  :=StringReplace(StringGrid1.Cells[ 4,i], '-', '', [rfReplaceAll ]);
    StringGrid1.Cells[13,i]  :=StringReplace(StringGrid1.Cells[ 5,i], ':', '', [rfReplaceAll ]);
    StringGrid1.Cells[14,i]  :=StringReplace(StringGrid1.Cells[ 6,i], ':', '', [rfReplaceAll ]);

     With AQuery Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                  ');
          sql.Add('   SELECT  DTE                                                    ');
          sql.Add('   FROM  GASPWRKT                                                 ');
          sql.Add('   WHERE ID = ''' + StringGrid1.Cells[ 1,i] + '''                 ');
          sql.Add('   AND   DTE =''' + StringGrid1.Cells[12,i] + '''           )     ');
          sql.Add('Begin                                                             ');
          sql.Add('INSERT INTO GASPWRKT (ID,                                         ');   //개인번호
          sql.Add('                     DTE,                                         ');   //초과근무일
          sql.Add('                     REAPP_CLS,                                   ');   //고정값
          sql.Add('                     N_BB,                                        ');   //근태구분코드
          sql.Add('                     OT,                                          ');   //시간외
          sql.Add('                     OT_STM,                                      ');   //시간외근무시간(FROM)
          sql.Add('                     OT_ETM,                                      ');   //시간외근무시간(TO)
          sql.Add('                     HOLI,                                        ');   //휴일
          sql.Add('                     HOLI_STM,                                    ');   //휴일근무시간(FROM)
          sql.Add('                     HOLI_ETM,                                    ');   //휴일근무시간(TO)
          sql.Add('                     OT_NM,                                       ');   //시간외 업무상세명
          sql.Add('                     N_CC,                                        ');   //총근무시간
          sql.Add('                     DEPT_CD,                                     ');
          sql.Add('                     COST_UNT_CD,                                 ');
          sql.Add('                     EDIT_ID, EDIT_DTE )                          ');
          sql.Add('    VALUES (  ''' + StringGrid1.Cells[ 1,i]+ '''   ,              ');    //개인번호
          sql.Add('              ''' + StringGrid1.Cells[12,i] + '''  ,              ');    //초과근무일
          sql.Add('              ''N''                                ,              ');    //고정값
          sql.Add('              :v_N_BB                              ,              ');    //근태구분코드
          sql.Add('              :v_OT                                ,              ');    //시간외
          sql.Add('              :v_OT_STM                            ,              ');    //시간외근무시간(FROM)
          sql.Add('              :v_OT_ETM                            ,              ');    //시간외근무시간(TO)
          sql.Add('              :v_HOLI                              ,              ');    //휴일
          sql.Add('              :v_HOLI_STM                          ,              ');    //휴일근무시간(FROM)
          sql.Add('              :v_HOLI_ETM                          ,              ');    //휴일근무시간(TO)
          sql.Add('              ''' + StringGrid1.Cells[ 8,i]  + ''' ,              ');   //시간외 업무상세명
          sql.Add('              :v_N_CC                              ,              ');   //총근무시간
          sql.Add('              ''' + StringGrid1.Cells[10,i] + '''  ,              ');
          sql.Add('              ''' + StringGrid1.Cells[11,i] + '''  ,              ');
          sql.Add('              ''' + s_UserId                + '''  ,              ');
          sql.Add('              CONVERT(CHAR(8),GETDATE(),112)       )              ');
          sql.Add('    RETURN                                                        ');
          sql.Add(' End                                                              ');
          sql.Add(' ELSE BEGIN                                                       ');
          sql.Add('  UPDATE  GASPWRKT                                                ');
          sql.Add('  SET     N_BB       = :v_N_BB1                               ,   ');
          sql.Add('          OT         = :v_OT1                                 ,   ');
          sql.Add('          OT_STM     = :v_OT_STM1                             ,   ');
          sql.Add('          OT_ETM     = :v_OT_ETM1                             ,   ');
          sql.Add('          HOLI       = :v_HOLI1                               ,   ');
          sql.Add('          HOLI_STM   = :v_HOLI_STM1                           ,   ');
          sql.Add('          HOLI_ETM   = :v_HOLI_ETM1                           ,   ');
          sql.Add('          OT_NM      = ''' + StringGrid1.Cells[ 8,i]  + '''   ,   ');
          sql.Add('          N_CC       =:v_N_CC1                                ,   ');
          sql.Add('          EDIT_ID    = ''' + s_UserId        + '''            ,   ');
          sql.Add('          EDIT_DTE   = CONVERT(CHAR(8),GETDATE(),112)             ');
          sql.Add('   WHERE ID = ''' + StringGrid1.Cells[ 1,i] + '''                 ');
          sql.Add('   AND   DTE =''' + StringGrid1.Cells[12,i] + '''                 ');
          sql.Add('  RETURN                                                          ');
          sql.Add('End                                                               ');


           Parameters.ParamByName('v_N_BB').Value      := StrToInt(StringGrid1.Cells[ 9,i]) ;
           Parameters.ParamByName('v_N_BB1').Value     := StrToInt(StringGrid1.Cells[ 9,i]) ;

           if  (StrToInt(StringGrid1.Cells[ 9,i]) =1) or (StrToInt(StringGrid1.Cells[ 9,i]) =7) then
            begin
            Parameters.ParamByName('v_OT').Value        := StrToInt(StringGrid1.Cells[ 7,i]) ;
            Parameters.ParamByName('v_HOLI').Value      :=  0 ;

            Parameters.ParamByName('v_OT1').Value       := StrToInt(StringGrid1.Cells[ 7,i]) ;
            Parameters.ParamByName('v_HOLI1').Value     :=  0 ;
            end
           else if StrToInt(StringGrid1.Cells[ 9,i]) =2 then
            begin
            Parameters.ParamByName('v_OT').Value        := 0  ;
            Parameters.ParamByName('v_HOLI').Value      := StrToInt(StringGrid1.Cells[ 7,i]) ;

            Parameters.ParamByName('v_OT1').Value       := 0  ;
            Parameters.ParamByName('v_HOLI1').Value     := StrToInt(StringGrid1.Cells[ 7,i]) ;
           end;


            Parameters.ParamByName('v_OT_STM').Value    := v_OT_STM;
            Parameters.ParamByName('v_OT_ETM').Value    := v_OT_ETM;
            Parameters.ParamByName('v_HOLI_STM').Value  := v_HOLI_STM ;
            Parameters.ParamByName('v_HOLI_ETM').Value  := v_HOLI_ETM ;

            Parameters.ParamByName('v_OT_STM1').Value   := v_OT_STM;
            Parameters.ParamByName('v_OT_ETM1').Value   := v_OT_ETM;
            Parameters.ParamByName('v_HOLI_STM1').Value := v_HOLI_STM ;
            Parameters.ParamByName('v_HOLI_ETM1').Value := v_HOLI_ETM ;


           Parameters.ParamByName('v_N_CC').Value       := StrToInt(StringGrid1.Cells[ 7,i]) ;
           Parameters.ParamByName('v_N_CC1').Value      := StrToInt(StringGrid1.Cells[ 7,i]) ;

         ExecSQL;
      End;
       AQuery.Close;
       AQuery.Free;
    END;
 END;
  //   btn_searchClick(sender);
end;

procedure TGASPWRKT.btn_deleteClick(Sender: TObject);
begin
  StringGrid1.Cells[12,StringGrid1.Row]  :=StringReplace(StringGrid1.Cells[ 4,StringGrid1.Row], '-', '', [rfReplaceAll ]);

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

     With AQuery Do
        Begin
          sql.Add('   DELETE FROM GASPWRKT                                          ');
          sql.Add('   WHERE ID = ''' + StringGrid1.Cells[ 1,StringGrid1.Row] + '''  ');
          sql.Add('   AND   DTE =''' + StringGrid1.Cells[12,StringGrid1.Row] + '''  ');
         ExecSQL;

     End;
       AQuery.Close;
       AQuery.Free;

    btn_searchClick(sender);

end;

procedure TGASPWRKT.btn_GBClick(Sender: TObject);
var
//v_OT_HOL_TM,v_OT_OVR_TM :integer;
v_ID,v_from, v_to :string;
begin
 v_from  :=  DateToStr2(DTPJ1.Date) ;
 v_to    :=  DateToStr2(DTPJ2.Date) ;

//기존데이터를 먼저 초기화 시킨다.-start
  CQuery := TADOQuery.Create(Application);
  CQuery.Connection := GBDMS.ADOConnection1;

        With CQuery Do Begin
         Close;
          SQL.Clear;
      //1.급여마스터에 있는 시간외,휴일근무 업데이트 -start
          SQl.Add('update  GBSALBCT       ');
          SQl.Add('set OT_OVR_TM = 0      ');
          SQl.Add('   ,OT_HOL_TM = 0      ');
          SQl.Add('where  isnull(RET_DT,''99999999'') >=convert(char(8),getdate(),112)  ');
        ExecSql;
      //1.급여마스터에 있는 시간외,휴일근무 업데이트 -end
       End;
       CQuery.Close;
       CQuery.Free;

//기존데이터를 먼저 초기화 시킨다.-end



  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

    With AQuery Do Begin
     Close;
      SQL.Clear;
      SQl.Add('select substring(a.DTE,1,6)  mon                                         ');
      SQl.Add('      ,a.ID  ,b.NM                                                       ');
      SQl.Add('      ,sum(case when a.N_BB in (1, 7) then a.N_CC else 0 end) OT_OVR_TM  ');
      SQl.Add('      ,sum(case when a.N_BB = 2 then a.N_CC else 0 end) OT_HOL_TM        ');
      SQl.Add('from  GASPWRKT  a,  GBSALBCT b                                           ');
      SQl.Add('where a.ID  = b.ID                                                       ');
      SQl.Add('and   a.DTE >=''' + copy(v_from,1,8)+ '''                                ');
      SQl.Add('and   a.DTE <=''' + copy(v_to,1,8)+ '''                                  ');
      //급여이관 하지 않은 데이터만 해서 옮긴다
      //꼭 해달월이 아닐수도 있기때문에 기간을 한정하진 않는다.-start
      //SQl.Add('and   isnull(a.APPR_YN,''N'') =''N''                               ');
      //꼭 해달월이 아닐수도 있기때문에 기간을 한정하진 않는다.-end

      if trim(ed_Id.Text) <> '' then
      begin
      SQl.Add('and   a.ID =''' + trim(ed_Id.Text)+ '''                            ');
      end;
      SQl.Add('group By  substring(a.DTE,1,6),a.ID ,b.NM                          ');
     Open;

     first;

     if AQuery.RecordCount <= 0 then
      begin
      showmessage('자료가 없습니다');
      exit;
      end
     else
      BEGIN
       If AQuery.RecordCount > 0 Then
         Repeat
           BQuery := TADOQuery.Create(Application);
           BQuery.Connection := GBDMS.ADOConnection1;

             With BQuery Do Begin
              Close;
               SQL.Clear;
           //1.급여마스터에 있는 시간외,휴일근무 업데이트 -start
               SQl.Add('update  GBSALBCT                 ');
               SQl.Add('set OT_OVR_TM =:v_OT_OVR_TM      ');
               SQl.Add('   ,OT_HOL_TM =:v_OT_HOL_TM      ');
               SQl.Add('where ID = :v_ID                 ');
               Parameters.ParamByName('v_ID').Value         :=  AQuery.FieldByName('ID').AsString;
               Parameters.ParamByName('v_OT_OVR_TM').Value  :=  AQuery.FieldByName('OT_OVR_TM').AsInteger;
               Parameters.ParamByName('v_OT_HOL_TM').Value  :=  AQuery.FieldByName('OT_HOL_TM').AsInteger;
             ExecSql;
           //1.급여마스터에 있는 시간외,휴일근무 업데이트 -end

           //2.초과근무를 급여로 넘겼는지 확인  -start
               SQl.Add('update  GASPWRKT                             ');
               SQl.Add('set    APPR_YN  =''Y''                       ');
               SQl.Add('where ID = :s_ID                             ');
               SQl.Add('and   DTE >=''' + copy(v_from,1,8)+ '''      ');
               SQl.Add('and   DTE <=''' + copy(v_to,1,8)+ '''        ');
               SQl.Add('and   isnull(APPR_YN,''N'') =''N''           ');

               Parameters.ParamByName('s_ID').Value         :=  AQuery.FieldByName('ID').AsString;
             ExecSql;
           //2.초과근무를 급여로 넘겼는지 확인  -end
            End;
            BQuery.Close;
            BQuery.Free;
         AQuery.Next;
         Until AQuery.Eof;
      END;
     end;
   AQuery.Close;
   AQuery.Free;


   showmessage('저장 완료 되었습니다!');

   if isyn = 1 then
     btn_searchClick(Sender)
   else if isyn = 2 then
     btn_search1Click(Sender) ;

end;


procedure TGASPWRKT.btn_excelClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
   i_fromdate,i_todate :string ;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin
    i_fromdate := formatdatetime('yyyy/mm/dd', DTPJ1.Date)  ;
    i_todate   := formatdatetime('yyyy/mm/dd', DTPJ2.Date)  ;

{    if isyn =true then
      sGrid := StringGrid1
    else
      sGrid := StringGrid2 ;
}

   if  isyn =1 then
      sGrid := StringGrid1
   else if  isyn =2 then
       sGrid := StringGrid2
   else if  isyn =3 then
       sGrid := StringGrid11 ;


     if Trim(sGrid.Cells[1, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

           xlsheet.Name := '시간외 내역'+ i_fromdate +' ~ '+  i_todate;

        xl.Visible := True;

      //xlsheet.Cells[1, 7]:= '기간 :'+ i_fromdate +' ~ '+  i_todate;
      xlsheet.Cells[1, 60]:= '출력시간:' ;
      xlsheet.Cells[1, 61]:= formatdatetime('yyyy/mm/dd hh:mm', Now());

        for jj := 1 to sGrid.ColCount do begin
          IF   isyn < 3 THEN
          BEGIN
           if  (jj < 10) then
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
          END
          ELSE  IF   isyn =3 THEN
          BEGIN
           if  (jj < 13) then
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
          END ;

            //xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
                if (jj>=1) and (jj < 2) then
                xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else if  (jj = 4) then
                 xlsheet.Cells[ii + 2, jj] := copy(sGrid.Cells[jj - 1, ii],1,20)
                else if  (jj < 10) and (isyn < 3) then
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii]
                else if  (jj < 13) and (isyn = 3) then
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii] ;
        end;

        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
       // xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
        xlsheet.Cells.Font.Name :='굴림체';      //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;
     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
     end;
end;

procedure TGASPWRKT.btn_closeClick(Sender: TObject);
begin
close ;
end;

procedure TGASPWRKT.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GASPWRKT := nil;
end;
procedure TGASPWRKT.StringGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if StringGrid1.Cells[15, ARow]= 'Y' then
     begin
     AFont.Color := $00B5A40F;
     AFont.Style := [fsItalic] ;
     end;
end;

procedure TGASPWRKT.btn_search2Click(Sender: TObject);
var
v_from, v_to :string;
i:integer;
begin
  isyn               :=3 ;
  btn_add.Enabled    :=true ;
  btn_save.Enabled   :=true ;
  btn_delete.Enabled :=true ;
  StringGrid1.Visible:=false ;
  StringGrid2.Visible:=false ;
  StringGrid11.Visible:=true ;
  Label3.Visible:=true ;

  StringGrid11.row:=0;
  StringGrid11.ClearNormalCells;
  StringGrid11.RowCount:=1;


    if trim(ed_Id.Text) = '' then
     begin
      pl_NM.Caption        := '';
      pl_dept.Caption      := '';
      pl_costdp.Caption    := '';
     end;


//기간
 v_from  :=  DateToStr2(DTPJ1.Date) ;
 v_to    :=  DateToStr2(DTPJ2.Date) ;

  Set_Record_3(StringGrid11);

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select  a.ID                                                                      /*개인번호*/                             ');
          SQl.Add('       ,b.NM                                                                      /*성명*/                                 ');
          SQl.Add('       ,case when a.N_BB = 1 then ''시간외근무                   /1''                                                      ');
          SQl.Add('             when a.N_BB = 2 then ''휴일근무                     /2''                                                      ');
          SQl.Add('             when a.N_BB = 7 then ''기타근무                     /7''   end  N_NN   /*근태구분*/                           ');
          SQl.Add('       ,a.DTE                                                                     /*초과근무일*/                           ');
          SQl.Add('       ,case when  a.N_BB in (1,7) then a.OT_STM                                                                           ');
          SQl.Add('             when  a.N_BB = 2 then a.HOLI_STM  end  STM                           /*초과근무시작시간*/                     ');
          SQl.Add('       ,case when  a.N_BB in (1,7) then a.OT_ETM                                                                           ');
          SQl.Add('             when  a.N_BB = 2 then a.HOLI_ETM  end  ETM                           /*초과근무종료시간*/                     ');
          SQl.Add('       ,case when  a.N_BB in (1,7) then a.OT                                                                               ');
          SQl.Add('             when  a.N_BB = 2 then a.HOLI  end  TM                                /*총근무시간*/                           ');
          SQl.Add('       ,a.OT_NM                                                                   /*시간외업무상세명*/                     ');
          SQl.Add('       ,a.N_BB                                                                    /*근태구분코드*/                         ');
          SQl.Add('       ,b.COST_UNT_CD   DEPT_CD                                                   /*발령부서*/                             ');
          SQl.Add('       ,b.COST_UNT_CD                                                             /*소속부서*/                             ');
          SQl.Add('       ,isnull(a.APPR_YN,''N'')  APPR_YN                                            /*급여반영*/                           ');
          SQl.Add('       ,c.NORMAL_SAL                                                                                                       ');
          //2014년부터  가족수당 제외
          SQl.Add('       ,case when substring(c.PY_DT,1,4) <= ''2013'' then (c.PYMT_BON + c.DUTY_ALW+ c.FAMLY_ALW+c.OTH5_ALW+ c.LTERM_ALW+BNS_ALW)    ');
          SQl.Add('              else (c.PYMT_BON + c.DUTY_ALW+ c.OTH5_ALW+ c.LTERM_ALW+BNS_ALW) end CA_NORMAL_SAL /*계산통상임금*/                    ');
          SQl.Add('       ,a.N_CC                                                                   /*초과근무시간*/                          ');
          SQl.Add('       ,Round((c.NORMAL_SAL * 1.5 / 184),-1)      TI_MONEY                       /*시간당 금액*/                           ');              
          SQl.Add('       ,Round(((c.NORMAL_SAL * 1.5 / 184) * a.N_CC ),-1)  CA_CHOGA               /*계산 초과근무수당*/                     ');
          SQl.Add('       ,case when a.N_BB in (1,7) then  c.OT_ALW                                                                           ');
          SQl.Add('             when a.N_BB = 2      then  c.HOLI_ALW        end  CHOGA             /*초과근무수당*/                          ');    
         // SQl.Add('      ,c.HOLI_ALW                                                                                                       ');
         // SQl.Add('      ,c.OT_ALW                                                                                                         ');
         // SQl.Add('      , convert(char(6),dateadd(mm,1, convert(date,a.DTE)),112)                                                         ');
          SQl.Add('from  GASPWRKT  a,  GBSALBCT b  , GBMOSALT c                                     ');
          SQl.Add('where a.ID  = b.ID                                                               ');
          SQl.Add('and   convert(char(6),dateadd(mm,1, convert(date,a.DTE)),112) = substring(c.PY_DT,1,6) /*익월을 구하자*/ ');
          SQl.Add('and   c.PYMT_BON > 0                                                             ');
          SQl.Add('and   a.ID  = c.ID                                                               ');
          SQl.Add('and   a.DTE >=''' + copy(v_from,1,8)+ '''                                        ');
          SQl.Add('and   a.DTE <=''' + copy(v_to,1,8)+ '''                                          ');
          if trim(ed_Id.Text) <> '' then
          begin
          SQl.Add('and   a.ID =''' + trim(ed_Id.Text)+ '''                                          ');
          end;
          SQl.Add('order By a.ID,a.DTE                                                              ');
         Open;

         first;

           if AQuery.RecordCount <= 0 then
            begin
            showmessage('자료가 없습니다');
            StringGrid11.row:=0;
            StringGrid11.ClearNormalCells;
            StringGrid11.RowCount:=1;
            Set_Record_3(StringGrid11);

            end
           else
            StringGrid11.RowCount :=  1;

           i :=1 ;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid11.RowCount:=StringGrid11.RowCount + 1;
              StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(i);
              StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('ID').AsString;
              StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').AsString;
              StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('N_NN').AsString;
              StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := copy(AQuery.FieldByName('DTE').AsString,1,4) +'-'+copy(AQuery.FieldByName('DTE').AsString,5,2) +'-'+copy(AQuery.FieldByName('DTE').AsString,7,2)   ;
              if  AQuery.FieldByName('N_BB').AsInteger <> 7 then
              begin
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] := copy(AQuery.FieldByName('STM').AsString,1,2) +':'+copy(AQuery.FieldByName('STM').AsString,3,2) ;
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] := copy(AQuery.FieldByName('ETM').AsString,1,2) +':'+copy(AQuery.FieldByName('ETM').AsString,3,2) ;
              end
              else
              begin
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] :=  '';
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] :=  '';
              end;
              StringGrid11.Cells[ 7,StringGrid11.RowCount-1] := AQuery.FieldByName('OT_NM').AsString           ;
              StringGrid11.Cells[ 8,StringGrid11.RowCount-1] := IntToStr(AQuery.FieldByName('TM').AsInteger)   ;
              StringGrid11.Cells[ 9,StringGrid11.RowCount-1] := FormatFloat('#,#0',AQuery.FieldByName('TI_MONEY').Value);
              StringGrid11.Cells[10,StringGrid11.RowCount-1] := FormatFloat('#,#0',AQuery.FieldByName('CA_CHOGA').Value        );
              StringGrid11.Cells[11,StringGrid11.RowCount-1] := FormatFloat('#,#0',AQuery.FieldByName('NORMAL_SAL').Value     );
              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;

end.
