unit GB9701T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, ComCtrls, StdCtrls, Mask,
  ExtCtrls, Buttons, DB, ADODB,comobj,Excels,ActiveX, AdvObj;

type
  TGB9701S = class(TForm)
    Panel5: TPanel;
    GroupBox4: TGroupBox;
    Label9: TLabel;
    DTP_gifrom: TDateTimePicker;
    DTP_gito: TDateTimePicker;
    Panel6: TPanel;
    ed_NAME: TEdit;
    Panel1: TPanel;
    cb_YN: TComboBox;
    Panel2: TPanel;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    spbt_SaveFile: TSpeedButton;
    SpeedButton1: TSpeedButton;
    bbt_Query: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    GroupBox2: TGroupBox;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Insert: TBitBtn;
    bbt_Delete: TBitBtn;
    Label7: TLabel;
    lb_Tot_Sum: TLabel;
    bbt_Preview: TBitBtn;
    StringGrid1: TAdvColumnGrid;
    aQuery: TADOQuery;
    bQuery: TADOQuery;
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure StringGrid1GetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure StringGrid1EditCellDone(Sender: TObject; ACol,
      ARow: Integer);
    procedure StringGrid1CanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure StringGrid1ClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure StringGrid1GetDisplText(Sender: TObject; ACol, ARow: Integer;
      var Value: String);
    procedure StringGrid1GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure bbt_InsertClick(Sender: TObject);
    procedure StringGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  select_row : Integer;
  GetSysTime : String;
  function  search_GBKJFEET(var v_from   , v_to ,v_ID ,v_magam:String ;
                                  var va_ID    ,va_NM       ,va_SSN ,va_DEPT_NM    ,va_KJO_WEEK  ,va_KJO_CD, va_ITM_NM ,va_KJO_MONY  ,va_PY_BOOK_1,
                                      va_KOR_NM,va_BOKJI_CHK,va_REM, va_COST_UNT_CD,va_PY_BNK_CD1,va_SSN1  ,va_KJO_WEEK1, va_WEEK_SEQ:variant  ) :  LongInt;

  function  select_GBPYNMMT(var v_ITM_SMA_CD, v_ITM_NM ,v_ITM_MN :Variant):  LongInt;
  function  Search_SEQ(ID, KJO_WEEK, KJO_CD: string): Integer;  

  public
    { Public declarations }
  end;

var
  GB9701S: TGB9701S;

implementation

uses GBDMT, mUtils;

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

function TGB9701S.search_GBKJFEET(var v_from   , v_to ,v_ID,v_magam :String ;
                                  var va_ID    ,va_NM       ,va_SSN ,va_DEPT_NM    ,va_KJO_WEEK  ,va_KJO_CD, va_ITM_NM ,va_KJO_MONY  ,va_PY_BOOK_1,
                                      va_KOR_NM,va_BOKJI_CHK,va_REM ,va_COST_UNT_CD,va_PY_BNK_CD1,va_SSN1  , va_KJO_WEEK1, va_WEEK_SEQ  :variant  ) :  LongInt;
var
   AQuery: TADOQuery;
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;


     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT   A.ID              ID           /*개인번호 */                                 ');
          SQl.Add('        ,B.NM              NM           /*성명     */                                 ');
          SQl.Add('        ,SUBSTRING(B.SSN,1,6) + ''-'' + SUBSTRING(B.SSN,7,7)   SSN                    ');
          SQl.Add('        ,E.DEPT_NM                                                                    ');
          SQl.Add('        ,SUBSTRING(A.KJO_WEEK,1,4)+''-''+SUBSTRING(A.KJO_WEEK,5,2)+''-''+ SUBSTRING(A.KJO_WEEK,7,2) KJO_WEEK  /*경조연월 */ ');
          SQl.Add('        ,A.KJO_CD          KJO_CD       /*경조코드 */                                 ');
          SQl.Add('        ,D.ITM_NM          ITM_NM       /*경조명*/                                    ');
          SQl.Add('        ,A.KJO_MONY        KJO_MONY     /*경조금액      */                            ');
          SQl.Add('        ,A.PY_BOOK_1       PY_BOOK_1    /*계좌번호       */                           ');
          SQl.Add('        ,C.KOR_NM          KOR_NM       /*은행명       */                             ');
          SQl.Add('        ,A.BOKJI_CHK       BOKJI_CHK    /*복지과확인여부 */                           ');
          SQl.Add('        ,A.REM             REM          /*비고           */                           ');
          SQl.Add('        ,A.COST_UNT_CD     COST_UNT_CD  /*부서           */                           ');
          SQl.Add('        ,B.PY_BNK_CD1      PY_BNK_CD1   /*은행코드*/                                  ');
          SQl.Add('        ,B.SSN             SSN1         /*주민번호*/                                  ');
          SQl.Add('        ,A.KJO_WEEK        KJO_WEEK1    /*경조연월 */                                 ');
          SQl.Add('        ,A.WEEK_SEQ        WEEK_SEQ     /*연번 */                                     ');  //2021.05.25 경조 연번...
          SQl.Add('FROM GBKJFEET A ,GBSALBCT B  ,CCDEPART E                                              ');
          SQl.Add('   ,(SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCCODET             ');
          SQl.Add('         WHERE LARGRP_CD = ''C'') C                                                   ');
          SQl.Add('   ,(SELECT  ITM_SMA_CD,ISNULL(ITM_MN,0)  ITM_MN,  ITM_NM   ITM_NM FROM  GBPYNMMT     ');
          SQl.Add('       WHERE ITM_LAR_CD = ''E3'' ) D                                                  ');
          SQl.Add('WHERE  1  =  1                                                                        ');
          SQl.Add('  AND B.PY_BNK_CD1 = C.SMAGRP_CD                                                      ');
          SQl.Add('  AND A.ID        = B.ID                                                              ');
          SQl.Add('  AND A.KJO_CD    = D.ITM_SMA_CD                                                      ');
          SQl.Add('  AND A.COST_UNT_CD =E.DEPT_CD                                                        ');

         if  v_magam = 'Y' then
          begin
          Sql.Add('  AND isnull(A.BOKJI_CHK,''N'') = ''Y''                                   ');
          end
         else if  v_magam = 'N'  then
          begin
          Sql.Add('  AND isnull(A.BOKJI_CHK,''N'') = ''N''                                   ');
          end ;

        IF v_ID='' then
          begin
          SQl.Add('AND A.KJO_WEEK >=''' + v_from + '''                         ');
          SQl.Add('AND A.KJO_WEEK <=''' + v_to + '''                           ');
          end
        Else
         begin
          SQl.Add('AND ((A.ID ='''+ v_ID +''') or (B.NM='''+ v_ID + '''))      ');
         end;

          Sql.Add(' ORDER BY  A.KJO_WEEK DESC,A.ID ');

      Open;

       Value_Insert(AQuery,  0,  va_ID          );
       Value_Insert(AQuery,  1,  va_NM          );
       Value_Insert(AQuery,  2,  va_SSN         );
       Value_Insert(AQuery,  3,  va_DEPT_NM     );
       Value_Insert(AQuery,  4,  va_KJO_WEEK    );
       Value_Insert(AQuery,  5,  va_KJO_CD      );
       Value_Insert(AQuery,  6,  va_ITM_NM      );
       Value_Insert(AQuery,  7,  va_KJO_MONY    );
       Value_Insert(AQuery,  8,  va_PY_BOOK_1   );
       Value_Insert(AQuery,  9,  va_KOR_NM      );
       Value_Insert(AQuery, 10,  va_BOKJI_CHK   );
       Value_Insert(AQuery, 11,  va_REM         );
       Value_Insert(AQuery, 12,  va_COST_UNT_CD );
       Value_Insert(AQuery, 13,  va_PY_BNK_CD1  );
       Value_Insert(AQuery, 14,  va_SSN1        );
       Value_Insert(AQuery, 15,  va_KJO_WEEK1   );
       Value_Insert(AQuery, 16,  va_WEEK_SEQ    );

      Result := RecordCount;
    end;
    AQuery.Destroy;
     // AQuery.Close;
     // AQuery.Free;
end;


procedure TGB9701S.bbt_QueryClick(Sender: TObject);
var
v_from,v_to ,v_id , v_magam :string;
i,rows,k,TotalMN : longint;
va_ID    ,va_NM       ,va_SSN ,va_DEPT_NM ,va_KJO_WEEK,va_ITM_NM     ,va_KJO_MONY  ,va_PY_BOOK_1,
va_KOR_NM,va_BOKJI_CHK,va_REM, va_KJO_CD  ,va_COST_UNT_CD,va_PY_BNK_CD1,va_SSN1 ,va_KJO_WEEK1, va_WEEK_SEQ :variant;
begin
 TotalMN := 0 ;

 StringGrid1.row:=0;
 StringGrid1.ClearNormalCells;
 StringGrid1.RowCount:=1;
 lb_Tot_Sum.Caption :='';

//1.기간
 v_from  := DateToStr2(DTP_gifrom.Date);
 v_to    := DateToStr2(DTP_gito.Date)   ;

//2.이름
  v_id    :=  ed_NAME.Text  ;

//3.결재유무
  if trim(cb_YN.text) ='완료' then
     v_magam   := 'Y'
  else  if trim(cb_YN.text) ='미완료'  then
     v_magam   := 'N'
  else
    v_magam    := 'A' ;

  Rows :=search_GBKJFEET( v_from        ,
                          v_to          ,
                          v_id          ,
                          v_magam       ,
                          va_ID         ,
                          va_NM         ,
                          va_SSN        ,
                          va_DEPT_NM    ,
                          va_KJO_WEEK   ,
                          va_KJO_CD     ,
                          va_ITM_NM     ,
                          va_KJO_MONY   ,
                          va_PY_BOOK_1  ,
                          va_KOR_NM     ,
                          va_BOKJI_CHK  ,
                          va_REM        ,
                          va_COST_UNT_CD,
                          va_PY_BNK_CD1 ,
                          va_SSN1       ,
                          va_KJO_WEEK1  ,
                          va_WEEK_SEQ);          //2021.05.25 경조 연번 추가....


  if Rows = 0 then  begin
       showmessage('자료가 없습니다');
       StringGrid1.row:=0;
       StringGrid1.ClearNormalCells;
       StringGrid1.RowCount:=1;
     end
  else if Rows > 0 then begin
    StringGrid1.RowCount := rows + 1;
    k:=1;
      BEGIN
         for i := 0 to rows - 1 do begin

           StringGrid1.Cells[ 0, K ] := IntToStr(k)       ;
           StringGrid1.Cells[ 1, K ] := va_ID[i]          ;
           StringGrid1.Cells[ 2, K ] := va_NM[i]          ;
           StringGrid1.Cells[ 3, K ] := va_SSN[i]         ;
           StringGrid1.Cells[ 4, K ] := va_DEPT_NM[i]     ;
           StringGrid1.Cells[ 5, K ] := va_KJO_WEEK[i]    ;
           StringGrid1.Cells[ 6, K ] := va_KJO_CD[i]      ;
           StringGrid1.Cells[ 7, K ] := va_ITM_NM[i]      ;
           StringGrid1.Cells[ 8, K ] := va_KJO_MONY[i]    ;
           StringGrid1.Cells[ 9, K ] := va_PY_BOOK_1[i]   ;
           StringGrid1.Cells[10, K ] := va_KOR_NM[i]      ;
           StringGrid1.Cells[11, K ] := va_BOKJI_CHK[i]   ;
           StringGrid1.Cells[12, K ] := va_REM[i]         ;
           StringGrid1.Cells[13, K ] := va_COST_UNT_CD[i] ;
           StringGrid1.Cells[14, K ] := va_PY_BNK_CD1[i]  ;
           StringGrid1.Cells[15, K ] := va_SSN1[i]        ;
           StringGrid1.Cells[16, K ] := va_KJO_WEEK1[i]   ;
           StringGrid1.Cells[17, K ] := va_WEEK_SEQ[i]    ;  // 2021.05.25

           TotalMN :=TotalMN + va_KJO_MONY[i];
           Inc(k);
          end;
      END;
    end;

 lb_Tot_Sum.Caption := FormatFloat('#,#0',TotalMN);//IntToStr(TotalMN);

end;

procedure TGB9701S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GB9701S := nil;
end;

procedure TGB9701S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   DTP_gifrom.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DTP_gito.Date   := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GetSysTime   := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value ;
   GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB9701S.bbt_ExitClick(Sender: TObject);
begin
   GB9701S.Close;
end;

procedure TGB9701S.spbt_SaveFileClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
   i_fromdate, i_todate  : String;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin
    i_fromdate := formatdatetime('yyyy/mm/dd', DTP_gifrom.Date)  ;
    i_todate   := formatdatetime('yyyy/mm/dd', DTP_gito.Date)  ;

      sGrid := StringGrid1 ;

     if Trim(sGrid.Cells[1, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

           xlsheet.Name := '내역' ;

        xl.Visible := True;
        xlsheet.Cells[1, 2]:= '기간 :'+ i_fromdate +' ~ '+  i_todate;

        for jj := 1 to sGrid.ColCount do begin
            if jj < 14  then
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
                if jj = 7 then
               xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else  if jj < 14  then
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii] ;
        end;

        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
        xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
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

function TGB9701S.select_GBPYNMMT(var v_ITM_SMA_CD, v_ITM_NM ,v_ITM_MN :Variant):  LongInt;
var
   AQuery: TADOQuery;
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

     With AQuery Do Begin
         Close;
          SQL.Clear;
            Sql.Add(' SELECT ITM_SMA_CD           ITM_SMA_CD  ');
            Sql.Add('      , ITM_NM               ITM_NM      ');
            Sql.Add('      , ISNULL(ITM_MN,0)     ITM_MN      ');
            Sql.Add('  FROM GBPYNMMT                          ');
            Sql.Add(' WHERE ITM_LAR_CD = ''E3''               ');
            Sql.Add('ORDER BY  ITM_NM                         ');
      Open;

       Value_Insert(AQuery,  0,  v_ITM_SMA_CD  );
       Value_Insert(AQuery,  1,  v_ITM_NM  );
       Value_Insert(AQuery,  2,  v_ITM_MN  );

      Result := RecordCount;
    end;
    AQuery.Destroy;
     // AQuery.Close;
     // AQuery.Free;
end;

procedure TGB9701S.StringGrid1GetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
var
v_ITM_SMA_CD, v_ITM_NM, v_ITM_MN :variant;
rows,i :integer;
begin
   if (ACol=11)  then
      AEditor := edComboList ;

    if (ACol=7)  then
     Begin
      AEditor := edComboList ;
      StringGrid1.ClearComboString ;
      StringGrid1.AddComboString(' ');
      rows := select_GBPYNMMT( v_ITM_SMA_CD, v_ITM_NM, v_ITM_MN );

     for i := 0 to rows - 1 do
       StringGrid1.AddComboString(v_ITM_NM[i] );
    End;


end;

procedure TGB9701S.StringGrid1EditCellDone(Sender: TObject; ACol,
  ARow: Integer);
var
S_ID :String ;
begin
   //1.경조명
     if (trim(StringGrid1.Cells[7,ARow]) <> '') and (ACol  =7) then
     begin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection :=  GBDMS.ADOConnection1; ;

       With AQuery Do Begin
         Close;
          Sql.Clear;
          Sql.Add(' SELECT ITM_SMA_CD           ITM_SMA_CD  ');
          Sql.Add('      , ITM_NM               ITM_NM      ');
          Sql.Add('      , ISNULL(ITM_MN,0)     ITM_MN      ');
          Sql.Add('  FROM GBPYNMMT                          ');
          Sql.Add(' WHERE ITM_LAR_CD = ''E3''               ');
          Sql.Add('   AND ITM_NM    =''' +Trim(StringGrid1.Cells[7,ARow]) + '''   ');
        open;

       if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 경조명입니다!!');
         end;

        If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid1.Cells[ 6, ARow] := AQuery.Fields[0].AsString;
              StringGrid1.Cells[ 8, ARow] := IntToStr(AQuery.Fields[2].AsVariant);
              AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Destroy;
     end  ;

 //경조명
      if (trim(StringGrid1.Cells[7,ARow]) = '') and (ACol  =7) then
       begin
       StringGrid1.Cells[ 6, ARow] :='';
       StringGrid1.Cells[ 8, ARow] :='';
       end;

  //2.경조일자
   if (trim(StringGrid1.Cells[5,ARow]) <> '') and (ACol  =5) then
      StringGrid1.Cells[ 16, ARow] :=StringReplace(StringGrid1.Cells[5,ARow], '-', '', [rfReplaceAll ]);

end;

procedure TGB9701S.StringGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin

   if (ACol in [0,1,2,3,4,5,6,7,8,9,10]) and (ARow = ARow)  then
   begin
      if  Trim(StringGrid1.Cells[11, ARow]) = 'Y' then
      begin
         CanEdit := False;
      end
      else
      begin
         CanEdit := True;
      end;
   end;

end;

procedure TGB9701S.StringGrid1ClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
   if (ACol in [0,1,2,3,4,5,6,7,8,9,10]) and (ARow = ARow)  then
   begin
      if  Trim(StringGrid1.Cells[11, ARow]) = 'Y' then
      begin
      Showmessage('지출완료된 경조는 수정 및 삭제할 수 없습니다.' +#13#10+
                   '수정 및 삭제를 하시려면 지출완료유무를 "N"으로 변경하세요!');
      exit;
      end
   end;
end;

procedure TGB9701S.StringGrid1GetDisplText(Sender: TObject; ACol,
  ARow: Integer; var Value: String);
var
   i, E: Integer;
begin
   if (ACol = 8)  then
   begin
      if Value <> '' then
      begin
         Val(Value, i, E);
         if E = 0 then
            Value := FormatFloat('#,##0', i);
      end;
   end;

end;

procedure TGB9701S.StringGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
 if (ARow > 0) and (StringGrid1.Cells[11, ARow] = 'Y') then
    begin
    ABrush.Color := clSkyBlue;
    AFont.Color  := clNavy;
    end
 else if  ACol =1 then
    AFont.Color  := clNavy
 else if  (ACol =5) or (ACol =6) or (ACol =8) then
    AFont.Color  := clred
 else
    AFont.Color  := clBlack;
end;

procedure TGB9701S.bbt_InsertClick(Sender: TObject);
begin

    if StringGrid1.RowCount = 2 then
    begin
        if StringGrid1.Cells[1, 1] = '' then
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
    StringGrid1.Cells[ 1, select_row] := '';
    StringGrid1.Cells[ 2, select_row] := '';
    StringGrid1.Cells[ 3, select_row] := '';
    StringGrid1.Cells[ 4, select_row] := '';
    StringGrid1.Cells[ 5, select_row] :=copy(GetSysTime,1,4)+'-'+ copy(GetSysTime,5,2)+'-' +copy(GetSysTime,7,2) ;
    StringGrid1.Cells[ 6, select_row] := '';
    StringGrid1.Cells[ 7, select_row] := '';
    StringGrid1.Cells[ 8, select_row] := '';
    StringGrid1.Cells[ 9, select_row] := '';
    StringGrid1.Cells[10, select_row] := '';
    StringGrid1.Cells[11, select_row] := '';
    StringGrid1.Cells[12, select_row] := '';
    StringGrid1.Cells[13, select_row] := '';
    StringGrid1.Cells[14, select_row] := '';
    StringGrid1.Cells[15, select_row] := '';
    StringGrid1.Cells[16, select_row] :=GetSysTime;
    StringGrid1.Cells[17, select_row] := ''; // 2021.05.25 경조연번...    

    StringGrid1.SetFocus;
    StringGrid1.row := select_row;
////사번에  포커스가라고 만들었음..^^
    StringGrid1.Col := 1;
end;

procedure TGB9701S.StringGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
   S_ID,v_patname  : String;
   i : Integer;
begin

 if ( Key = 13) and (StringGrid1.Col = 1) then
   begin
     if (Length(StringGrid1.Cells[1, StringGrid1.row]) = 0) then
        begin
         Exit;
        end;

     S_ID :=  UpperCase(trim(StringGrid1.Cells[1, StringGrid1.row]))  ;


      AQuery := TADOQuery.Create(Application);
      AQuery.Connection :=  GBDMS.ADOConnection1; ;

       With AQuery Do Begin
         Close;
          Sql.Clear;
          Sql.Add('SELECT   B.ID              ID           /*개인번호 */                    ');
          Sql.Add('        ,B.NM              NM           /*성명     */                    ');
          Sql.Add('        ,SUBSTRING(B.SSN,1,6) + ''-'' + SUBSTRING(B.SSN,7,7)   SSN       ');
          Sql.Add('        ,E.DEPT_NM                                                       ');
          Sql.Add('        ,B.PY_BOOK_1       PY_BOOK_1    /*계좌번호       */              ');
          Sql.Add('        ,C.KOR_NM          KOR_NM       /*은행명       */                ');
          Sql.Add('        ,B.COST_UNT_CD     COST_UNT_CD  /*부서           */              ');
          Sql.Add('        ,B.PY_BNK_CD1      PY_BNK_CD1   /*은행코드*/                     ');
          Sql.Add('        ,B.SSN             SSN1         /*주민번호*/                     ');
          Sql.Add('FROM GBSALBCT B  ,CCDEPART E                                             ');
          Sql.Add('   ,(SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCCODET');
          Sql.Add('         WHERE LARGRP_CD = ''C'') C                                      ');
          Sql.Add('WHERE  1  =  1                                                           ');
          Sql.Add('  AND B.PY_BNK_CD1 = C.SMAGRP_CD                                         ');
          Sql.Add('  AND B.COST_UNT_CD =E.DEPT_CD                                           ');
          Sql.Add('  AND ((B.ID    ='''+S_ID+''' ) or (B.NM    ='''+S_ID+''' ) )            ');
         open;

       if  AQuery.RecordCount = 0 then
         begin
         showmessage('존재하지않는 사원입니다!사번을 확인하세요!');
         StringGrid1.Cells[ 1, StringGrid1.row ] :='';
         exit;
         end;


        If AQuery.RecordCount > 0 Then
           Repeat
           StringGrid1.Cells[ 1, StringGrid1.row ] := AQuery.fieldbyname('ID').AsString ;
           StringGrid1.Cells[ 2, StringGrid1.row ] := AQuery.fieldbyname('NM').AsString ;
           StringGrid1.Cells[ 3, StringGrid1.row ] := AQuery.fieldbyname('SSN').AsString ;
           StringGrid1.Cells[ 4, StringGrid1.row ] := AQuery.fieldbyname('DEPT_NM').AsString ;
           StringGrid1.Cells[ 9, StringGrid1.row ] := AQuery.fieldbyname('PY_BOOK_1').AsString  ;
           StringGrid1.Cells[10, StringGrid1.row ] := AQuery.fieldbyname('KOR_NM').AsString  ;
           StringGrid1.Cells[13, StringGrid1.row ] := AQuery.fieldbyname('COST_UNT_CD').AsString ;
           StringGrid1.Cells[14, StringGrid1.row ] := AQuery.fieldbyname('PY_BNK_CD1').AsString ;
           StringGrid1.Cells[15, StringGrid1.row ] := AQuery.fieldbyname('SSN1').AsString ;

           AQuery.Next;
           Until AQuery.Eof;
      END;
      AQuery.Destroy;

     end  ;

    ///환자명에 포커스가 가면 자동으로 엔터를 쳐서 다음 순번인 접수일자로 포커스가 가도록
    if StringGrid1.Col = 2 then
       key :=  VK_RETURN ;

     if  Key = VK_RETURN then
      begin
      ////cell값이 null이면  tab오더가 되지 않도록 하는 쿼리
       if  (StringGrid1.Cells[StringGrid1.Col, StringGrid1.row]<>'')
            and (StringGrid1.Col = 1 ) then
            StringGrid1.Col := StringGrid1.Col + 4
       else if (StringGrid1.Col = 5 ) then
         begin
           if Length(trim(StringReplace(StringGrid1.Cells[5,StringGrid1.Row], '-', '', [rfReplaceAll ]))) < 8 then
              begin
              showmessage('날짜를 확인하세요!');
              exit;
              end
           else
            StringGrid1.Col := StringGrid1.Col + 2 ;
         end
       else
            bbt_SaveClick(sender);
    end;

end;

procedure TGB9701S.bbt_SaveClick(Sender: TObject);
var
i : integer ;
PROM,PaKJO_CD :string ;
i_SEQNO : Integer;
begin

{ if Length(trim(StringGrid1.Cells[16,StringGrid1.Row])) < 8 then
    begin
    showmessage('날짜를 확인하세요!');
    exit;
    end  ;

 if trim(StringGrid1.Cells[ 2,StringGrid1.Row]) ='' then
    begin
    showmessage('사번을 확인하세요!');
    exit;
    end  ;
}

 PROM := 'GB9701S(급여)/'+GetUserIP+'/';//+GetSysTime+'/' ;

 FOR i := 1 to StringGrid1.RowCount-1 do
  BEGIN
   IF  (trim(StringGrid1.Cells[1,i]) <> '')  OR  (trim(StringGrid1.Cells[8,i]) <> '') THEN
    BEGIN
      //1.경조코드를 바꿀경우를 대비해서 지난 경조코드를 갖고온다.-start
      bQuery := TADOQuery.Create(Application);
      bQuery.Connection :=  GBDMS.ADOConnection1; ;
       With bQuery Do Begin
         Close;
          Sql.Clear;
          sql.Add('   SELECT  KJO_CD                                           ');
          sql.Add('   FROM  GBKJFEET                                           ');
          sql.Add('   WHERE KJO_WEEK = ''' +StringGrid1.Cells[16, i] + '''     ');
          sql.Add('   AND   ID       = ''' +StringGrid1.Cells[ 1, i] + '''     ');
         Open;

          If bQuery.RecordCount > 0 Then
              PaKJO_CD :=bQuery.Fields[0].AsString +'/';
        End;
      bQuery.Destroy;
      //1.경조코드를 바꿀경우를 대비해서 지난 경조코드를 갖고온다.-end

      i_SEQNO := 0;
//      i_SEQNO := Search_SEQ(StringGrid1.Cells[ 1, i], StringGrid1.Cells[16, i], StringGrid1.Cells[ 6, i]);

     //2.경조값을 입력한다.-start
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection :=  GBDMS.ADOConnection1; ;

       With AQuery Do Begin
         Close;
          Sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                            ');
          sql.Add('   SELECT  ID                                                               ');
          sql.Add('   FROM  GBKJFEET                                                           ');
          sql.Add('   WHERE KJO_WEEK   = ''' +StringGrid1.Cells[16, i] + '''                   '); //StringGrid1.Row
          sql.Add('   AND   ID         = ''' +StringGrid1.Cells[ 1, i] + '''                   ');
          sql.Add('   AND   KJO_CD     = ''' +StringGrid1.Cells[ 6, i] + '''                   '); // 2021.05.25 경조코드 추가 조건 설정
          sql.Add('   AND   WEEK_SEQ   = CONVERT(INT, ''' +StringGrid1.Cells[17, i] + ''')  )  '); // 2021.05.25 경조연번 추가....

          sql.Add('Begin                                                       ');
          sql.Add('    insert into  GBKJFEET    (                              ');
          sql.Add('                 ID,                                        ');
          sql.Add('                 KJO_WEEK,                                  ');
          sql.Add('                 KJO_CD,                                    ');
          sql.Add('                 KJO_MONY,                                  ');
          sql.Add('                 COST_UNT_CD,                               ');
          sql.Add('                 PY_BOOK_1,                                 ');
          sql.Add('                 REM,                                       ');
          sql.Add('                 EDIT_DT,                                   ');
          sql.Add('                 EDIT_ID,                                   ');
          sql.Add('                 WEEK_SEQ,                                  ');   // 2021.05.25 경조 연번 추가...
          sql.Add('                 REMARK )                                   ');
          sql.Add('         values( ''' +StringGrid1.Cells[ 1, i] + '''   ,    ');
          sql.Add('                 ''' +StringGrid1.Cells[16, i] + '''   ,    ');
          sql.Add('                 ''' +StringGrid1.Cells[ 6, i] + '''   ,    ');
          sql.Add('                 :KJO_MONY                             ,    ');
          sql.Add('                 ''' +StringGrid1.Cells[13, i] + '''   ,    ');
          sql.Add('                 ''' +StringGrid1.Cells[ 9, i] + '''   ,    ');
          sql.Add('                 ''' +StringGrid1.Cells[12, i] + '''   ,    ');
          sql.Add('                 CONVERT(VARCHAR(8), GETDATE(), 112)   ,    ');
          sql.Add('                 '''+s_UserId+'''                      ,    ');
          sql.Add('                 :WEEK_SEQ                             ,    ');  // 2021.05.25 경조 연번 추가...
          sql.Add('                 '''+ PROM+'''                        )     ');
          sql.Add('    RETURN                                                  ');
          sql.Add(' End                                                        ');
          sql.Add(' ELSE BEGIN                                                 ');
          sql.Add('  UPDATE  GBKJFEET                                          ');
          sql.Add('  SET    BOKJI_CHK =''' +StringGrid1.Cells[11, i] + ''',    ');
          sql.Add('         KJO_CD    =''' +StringGrid1.Cells[ 6, i] + ''',    ');
          sql.Add('         KJO_MONY  =:KJO_MONY1,                             ');
//          sql.Add('         WEEK_SEQ  =:WEEK_SEQ ,                             ');   // 2021.05.25 경조 연번 추가...
          sql.Add('         REMARK    ='''+ PROM +PaKJO_CD+'''+CONVERT(VARCHAR(8),GETDATE(),112) +''''+ CONVERT(VARCHAR(5),GETDATE(), 108)       ');
          sql.Add('   WHERE KJO_WEEK = ''' +StringGrid1.Cells[16, i] + '''     ');
          sql.Add('   AND   ID       = ''' +StringGrid1.Cells[ 1, i] + '''     ');
          sql.Add('   AND   KJO_CD   = ''' +StringGrid1.Cells[ 6, i] + '''     ');
          Sql.Add('   AND   isnull(BOKJI_CHK,''N'') <> ''Y''                   ');
          sql.Add('   AND   WEEK_SEQ = CONVERT(INT, ''' +StringGrid1.Cells[17, i] + ''')   ');
          sql.Add('  RETURN                                                    ');
          sql.Add('End                                                         ');

          Parameters.ParamByName('WEEK_SEQ').Value := Search_SEQ(StringGrid1.Cells[ 1, i], StringGrid1.Cells[16, i], StringGrid1.Cells[ 6, i]);

           if StringGrid1.Cells[8, i] =''  then StringGrid1.Cells[8, i] :='0'  ;
            Parameters.ParamByName('KJO_MONY').Value := StrToFloat(StringReplace(StringGrid1.Cells[ 8, i], ',', '', [rfReplaceAll ]));
            Parameters.ParamByName('KJO_MONY1').Value := StrToFloat(StringReplace(StringGrid1.Cells[ 8, i], ',', '', [rfReplaceAll ]));

         ExecSQL;
       End;
    AQuery.Destroy;
   END;
  //2.경조값을 입력한다.-end
 END;
// bbt_QueryClick(Sender);
end;

procedure TGB9701S.bbt_DeleteClick(Sender: TObject);
begin

  if  StringGrid1.Cells[11,StringGrid1.Row]  = 'Y' then
   begin
   showmessage('결재완료된 내역은 삭제할 수 없습니다!');
   exit;
   end;

 if Length(trim(StringGrid1.Cells[16,StringGrid1.Row])) < 8 then
    begin
    showmessage('날짜를 확인하세요!');
    exit;
    end  ;

 if trim(StringGrid1.Cells[ 2,StringGrid1.Row]) ='' then
    begin
    showmessage('사번을 확인하세요!');
    exit;
    end  ;

   AQuery := TADOQuery.Create(Application);
   AQuery.Connection :=  GBDMS.ADOConnection1; ;

    With AQuery Do Begin
      Close;
       Sql.Clear;
       sql.Add('   DELETE FROM GBKJFEET                                               ');
       sql.Add('   WHERE KJO_WEEK = ''' +StringGrid1.Cells[16,StringGrid1.Row] + '''  ');
       sql.Add('   AND   ID       = ''' +StringGrid1.Cells[ 1,StringGrid1.Row] + '''  ');
       sql.Add('   AND   KJO_CD   = ''' +StringGrid1.Cells[ 6,StringGrid1.Row] + '''  ');
       Sql.Add('   AND   isnull(BOKJI_CHK,''N'') <> ''Y''                             ');
      ExecSQL;
    End;
   AQuery.Destroy;

   bbt_QueryClick(Sender);

   showmessage('삭제되었습니다!');

end;

procedure TGB9701S.BitBtn2Click(Sender: TObject);
var
i :integer;
begin

 FOR i := 1 to StringGrid1.RowCount-1 do
  BEGIN
    IF  (trim(StringGrid1.Cells[1,i]) <> '')  OR  (trim(StringGrid1.Cells[8,i]) <> '') THEN
    BEGIN
     //1.일괄지출완료.-start
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection :=  GBDMS.ADOConnection1; ;

       With AQuery Do Begin
         Close;
          Sql.Clear;
          sql.Add('  UPDATE  GBKJFEET                                      ');
          sql.Add('  SET    BOKJI_CHK =''Y''                               ');
          sql.Add('   WHERE KJO_WEEK = ''' +StringGrid1.Cells[16, i] + ''' ');
          sql.Add('   AND   ID       = ''' +StringGrid1.Cells[ 1, i] + ''' ');
          Sql.Add('   AND   KJO_CD   = ''' +StringGrid1.Cells[ 6, i] + ''' ');
         ExecSQL;
       End;
    AQuery.Destroy;
    END;
    //1.일괄지출완료.-end
 END;
   bbt_QueryClick(Sender);
   showmessage('일괄지출완료 저장완료!!');

end;

procedure TGB9701S.BitBtn1Click(Sender: TObject);
var
i :integer;
begin

 FOR i := 1 to StringGrid1.RowCount-1 do
  BEGIN
    IF  (trim(StringGrid1.Cells[1,i]) <> '')  OR  (trim(StringGrid1.Cells[8,i]) <> '') THEN
    BEGIN
     //1.일괄지출완료.-start
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection :=  GBDMS.ADOConnection1; ;

       With AQuery Do Begin
         Close;
          Sql.Clear;
          sql.Add('  UPDATE  GBKJFEET                                      ');
          sql.Add('  SET    BOKJI_CHK =''N''                               ');
          sql.Add('   WHERE KJO_WEEK = ''' +StringGrid1.Cells[16, i] + ''' ');
          sql.Add('   AND   ID       = ''' +StringGrid1.Cells[ 1, i] + ''' ');
          Sql.Add('   AND   KJO_CD   = ''' +StringGrid1.Cells[ 6, i] + ''' ');
         ExecSQL;
       End;
     AQuery.Destroy;
    END;
     //1.일괄지출완료.-end
  END;
   bbt_QueryClick(Sender);
   showmessage('일괄지출미완료 저장완료!!');
end;

procedure TGB9701S.bbt_PrintClick(Sender: TObject);
begin
{
   GB9701P := TGB9701P.Create(Application);
      GB9701P.QuickRep1.PreviewInitialState := wsMaximized;
      GBDMS.CDSet_Sysdate.Active := True;
      GB9701P.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      GBDMS.CDSet_Sysdate.Active := False;
      GB9701P.QRLabel11.Caption   :=lb_Tot_Sum.Caption+' 원' ;

      if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
         GB9701P.QuickRep1.Preview
      else
         GB9701P.QuickRep1.Print;

      GB9701P.Close;
}
end;


procedure TGB9701S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
  bbt_QueryClick(sender);
  end;
end;

function TGB9701S.Search_SEQ(ID, KJO_WEEK, KJO_CD: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GBDMS.ADOConnection1;

   with wADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT ISNULL(MAX(WEEK_SEQ), 0) + 1 FROM GBKJFEET    ');
      Sql.Add('WHERE ID       = ' + '''' + Trim(ID) + '''           ');
      Sql.Add('  AND KJO_WEEK = ' + '''' + Trim(KJO_WEEK) + '''     ');
      Sql.Add('  AND KJO_CD   = ' + '''' + Trim(KJO_CD) + '''       ');
      Open;
      if Trim(Fields[0].AsString) = '' then
      begin
         iResult := 1;
      end
      else
      begin
         iResult := Fields[0].AsInteger;
      end
   end;

   Result := iResult;
end;

end.
