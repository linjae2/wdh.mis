unit GA2013T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, ComCtrls,
  ADODB,comobj,Excels,ActiveX,DB, ExtCtrls;

type
  TGA2013U = class(TForm)
    GroupBox1: TGroupBox;
    bt_search: TButton;
    bt_close: TButton;
    bt_excel: TButton;
    GroupBox2: TGroupBox;
    rb_spec: TRadioButton;
    rb_yon: TRadioButton;
    StringGrid1: TAdvColumnGrid;
    E_ORDYEAR: TComboBox;
    DTP1: TDateTimePicker;
    AQuery: TADOQuery;
    Pl_name: TPanel;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    StringGrid2: TAdvColumnGrid;
    procedure bt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure rb_specClick(Sender: TObject);
  private
    { Private declarations }
  function s_johoi_1(var  va_ID, va_NM ,va_IN_DTE ,va_yonch ,va_DEPT_NM  ,va_S_PYDY  ,va_S_USE  :Variant  ) :  LongInt;
  function s_johoi_2(var  va_ID, va_NM ,va_IN_DTE ,va_yonch ,va_DEPT_NM  ,va_S_PYDY  ,va_S_USE  :Variant  ) :  LongInt;

  public
    { Public declarations }
  end;

var
  GA2013U: TGA2013U;

implementation

uses GADMCOT, mUtils;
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

procedure TGA2013U.FormShow(Sender: TObject);
var
 wk_date, i : Integer;
begin

  With GADMCOS do
   begin
     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;
     DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   end;

  wk_date := StrToInt(FormatDateTime('yyyy', Now));
  For i := 2000 To wk_date Do
     E_ORDYEAR.Items.Add(IntToStr(i));
     E_ORDYEAR.ItemIndex:= E_ORDYEAR.Items.Count-1;

  Pl_name.Caption :='   '+E_ORDYEAR.Text+'년 '+'특별휴가일수표';
     
end;

procedure TGA2013U.bt_closeClick(Sender: TObject);
begin
  GA2013U.Close;
  GA2013U := nil;
end;

procedure TGA2013U.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GA2013U := nil;
end;

procedure TGA2013U.bt_excelClick(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj : Integer;
   sGrid : TStringGrid;
   Title : String;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin


    if rb_spec.Checked = true then
       sGrid := StringGrid1
    else if rb_yon.Checked = true then
       sGrid := StringGrid2 ;

     if Trim(sGrid.Cells[1, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

        xlsheet.Name := Pl_name.Caption ;
        xl.Visible := True;

        xlsheet.Cells[1, 3]:= Pl_name.Caption ;

     if rb_spec.Checked = true then
       begin
        xlsheet.Cells[1, 8]:= '                ' ;
        xlsheet.Cells[1, 9]:= '                ' ;
        xlsheet.Cells[1,10]:= '                ' ;
        xlsheet.Cells[1,11]:= '                ' ;
        xlsheet.Cells[1,12]:= '                ' ;
        xlsheet.Cells[1,13]:= '                ' ;
        xlsheet.Cells[1,14]:= '                ' ;
        xlsheet.Cells[1,15]:= '                ' ;
        xlsheet.Cells[1,16]:= '                ' ;
        xlsheet.Cells[1,17]:= '                ' ;
        xlsheet.Cells[1,18]:= '                ' ;
        xlsheet.Cells[1,19]:= '                ' ;
        xlsheet.Cells[1,20]:= '                ' ;
        xlsheet.Cells[1,21]:= '                ' ;
       end
     else if rb_yon.Checked = true then
       begin
        xlsheet.Cells[1, 8]:= '                            ' ;
        xlsheet.Cells[1, 9]:= '                            ' ;
        xlsheet.Cells[1,10]:= '                            ' ;
        xlsheet.Cells[1,11]:= '                            ' ;
        xlsheet.Cells[1,12]:= '                            ' ;
        xlsheet.Cells[1,13]:= '                            ' ;
        xlsheet.Cells[1,14]:= '                            ' ;
        xlsheet.Cells[1,15]:= '                            ' ;
        xlsheet.Cells[1,16]:= '                            ' ;
        xlsheet.Cells[1,17]:= '                            ' ;
        xlsheet.Cells[1,18]:= '                            ' ;
        xlsheet.Cells[1,19]:= '                            ' ;
        xlsheet.Cells[1,20]:= '                            ' ;
        xlsheet.Cells[1,21]:= '                            ' ;
        xlsheet.Cells[1,22]:= '                            ' ;
        xlsheet.Cells[1,23]:= '                            ' ;
        xlsheet.Cells[1,24]:= '                            ' ;
        xlsheet.Cells[1,25]:= '                            ' ;
        xlsheet.Cells[1,26]:= '                            ' ;
        xlsheet.Cells[1,27]:= '                            ' ;
        xlsheet.Cells[1,28]:= '                            ' ;
       end;


        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount  do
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

function TGA2013U.s_johoi_1(var  va_ID, va_NM ,va_IN_DTE ,va_yonch ,va_DEPT_NM  ,va_S_PYDY  ,va_S_USE  :Variant  ) :  LongInt;
var
   AQuery: TADOQuery;

begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;


     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT  C.ID                                                                                     '); //개인번호
          SQl.Add('        ,C.NM                                                                                     '); //성명
          SQl.Add('        ,substring(C.IN_DTE,1,4)+''.''+substring(C.IN_DTE,5,2)+''.''+ substring(C.IN_DTE,7,2) IN_DTE  '); //입사일
          SQl.Add('        ,convert(char(4),convert(int,substring(C.IN_DTE,1,4))+1) yonch                            ');
          SQl.Add('        ,D.DEPT_NM                                                                                '); //  근무부서
          SQl.Add('        ,isnull(A.S_PYDY,0)  S_PYDY                                                               '); //  특별일수
          SQl.Add('        ,isnull(B.S_USE,0)   S_USE                                                                '); //  특별사용일수
          SQl.Add(' FROM (                                                                                           ');
          SQl.Add('        select ID,                                                                                ');
         // SQl.Add('        sum(case when CLS_CD = ''20'' then PYDY else 0 end) P_PYDY,                             ');  // 포상일수
          SQl.Add('          sum(case when CLS_CD = ''21'' then PYDY else 0 end) S_PYDY,                             ');  // 특별일수
          SQl.Add('          sum(PYDY) T_PYDY                                                                        ');
          SQl.Add('        from GAPSHOLDAY                                                                           ');
          SQl.Add('        where YR = '''+E_ORDYEAR.text +'''                                                        ');
          SQl.Add('        group by ID                                                                               ');
          SQl.Add('          ) A,                                                                                    ');
          SQl.Add('      (                                                                                           ');
          SQl.Add('       select ID,                                                                                 ');
         // SQl.Add('           sum(case when CLS_CD = ''20'' then DTE_CNT else 0 end) P_USE,                        '); // 포상사용일수
          SQl.Add('           sum(case when CLS_CD = ''21'' then DTE_CNT else 0 end) S_USE,                          '); // 특별사용일수
          SQl.Add('           sum(DTE_CNT) T_USE                                                                     ');
          SQl.Add('         from GAWRKSAT GAWRKSAT                                                                   ');
          SQl.Add('        where SUBSTRING(SDTE,1,4) ='''+E_ORDYEAR.text +'''                                        ');
          SQl.Add('          and CLS_CD in (''20'', ''21'')                                                          ');
          //SQl.Add('         and YN = ''Y''                                                                         ');
          SQl.Add('       group by ID                                                                                ');
          SQl.Add('          ) B,                                                                                    ');
          SQl.Add('          GAINSAMT C,                                                                             ');
          SQl.Add('          CCDEPART D                                                                              ');
          SQl.Add(' WHERE B.ID *= A.ID                                                                               ');
          SQl.Add('   AND C.COST_UNT_CD *= D.DEPT_CD                                                                 ');
          SQl.Add('   AND C.ID *= B.ID                                                                               ');
          SQl.Add('   AND substring(isnull(C.IN_DTE ,''99999999''),1,4) <='''+E_ORDYEAR.text +'''                    ');
          SQl.Add('   AND substring(isnull(C.RET_DTE,''99999999''),1,4) >='''+E_ORDYEAR.text +'''                    ');
          SQl.Add('   AND substring(C.ID,1,1) < ''A''                                                                ');
          SQl.Add('   AND C.JOBTYPE_CD <> ''01''                                                                     ');
          SQl.Add(' ORDER BY D.DEPT_NM desc,C.IN_DTE asc                                                             ');

       Open;


       Value_Insert(AQuery,  0,  va_ID       );
       Value_Insert(AQuery,  1,  va_NM       );
       Value_Insert(AQuery,  2,  va_IN_DTE   );
       Value_Insert(AQuery,  3,  va_yonch    );
       Value_Insert(AQuery,  4,  va_DEPT_NM  );
       Value_Insert(AQuery,  5,  va_S_PYDY   );
       Value_Insert(AQuery,  6,  va_S_USE    );
      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

function TGA2013U.s_johoi_2(var  va_ID, va_NM ,va_IN_DTE ,va_yonch ,va_DEPT_NM  ,va_S_PYDY  ,va_S_USE  :Variant  ) :  LongInt;
var
   AQuery: TADOQuery;

begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;


     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT  C.ID                                                                                     '); //개인번호
          SQl.Add('        ,C.NM                                                                                     '); //성명
          SQl.Add('        ,substring(C.IN_DTE,1,4)+''.''+substring(C.IN_DTE,5,2)+''.''+ substring(C.IN_DTE,7,2) IN_DTE  '); //입사일
          SQl.Add('        ,convert(char(4),convert(int,substring(C.IN_DTE,1,4))+1) yonch                            ');
          SQl.Add('        ,D.DEPT_NM                                                                                '); //근무부서
          SQl.Add('        ,isnull(A.S_PYDY,0)  S_PYDY                                                               '); //연차일수
          SQl.Add('        ,(isnull(B.S_USE,0) +( isnull(B.T_USE,0)*0.5) )  S_USE                                    '); //연차사용일수 +반차사용일수 * 0.5
          SQl.Add(' FROM (                                                                                           ');
          SQl.Add('        select ID,                                                                                ');
          SQl.Add('          sum(YRVAC_OCCR   ) S_PYDY,                                                              ');  //연차발생
          SQl.Add('          sum(YRVAC_USE    ) T_PYDY                                                               ');  //연차사용
          SQl.Add('        from GAPWKSTT                                                                             ');
          SQl.Add('        where YR = '''+E_ORDYEAR.text +'''                                                        ');
          SQl.Add('        group by ID                                                                               ');
          SQl.Add('          ) A,                                                                                    ');
          SQl.Add('      (                                                                                           ');
          SQl.Add('       select ID,                                                                                 ');
          SQl.Add('           sum(case when CLS_CD = ''04'' then DTE_CNT else 0 end) S_USE,                          '); //연차사용일수
          SQl.Add('           sum(case when CLS_CD = ''22'' then DTE_CNT else 0 end) T_USE                           '); //반차사용일수
          SQl.Add('         from GAWRKSAT GAWRKSAT                                                                   ');
          SQl.Add('        where SUBSTRING(SDTE,1,4) ='''+E_ORDYEAR.text +'''                                        ');
          SQl.Add('          and CLS_CD in (''04'' ,''22'')                                                          ');
          SQl.Add('       group by ID                                                                                ');
          SQl.Add('          ) B,                                                                                    ');
          SQl.Add('          GAINSAMT C,                                                                             ');
          SQl.Add('          CCDEPART D                                                                              ');
        //  SQl.Add(' WHERE B.ID *= A.ID                                                                               ');
          SQl.Add(' WHERE A.ID *= B.ID                                                                               ');
          SQl.Add('   AND A.ID  = C.ID                                                                               ');
          SQl.Add('   AND C.COST_UNT_CD *= D.DEPT_CD                                                                 ');
       //  SQl.Add('   AND C.ID *= B.ID                                                                               ');
          SQl.Add('   AND substring(isnull(C.IN_DTE ,''99999999''),1,4) <='''+E_ORDYEAR.text +'''                    ');
          SQl.Add('   AND substring(isnull(C.RET_DTE,''99999999''),1,4) >='''+E_ORDYEAR.text +'''                    ');
          SQl.Add('   AND substring(C.ID,1,1) < ''A''                                                                ');
          SQl.Add('   AND C.JOBTYPE_CD <> ''01''                                                                     ');
          SQl.Add(' ORDER BY D.DEPT_NM desc,C.IN_DTE asc                                                             ');

       Open;


       Value_Insert(AQuery,  0,  va_ID       );
       Value_Insert(AQuery,  1,  va_NM       );
       Value_Insert(AQuery,  2,  va_IN_DTE   );
       Value_Insert(AQuery,  3,  va_yonch    );
       Value_Insert(AQuery,  4,  va_DEPT_NM  );
       Value_Insert(AQuery,  5,  va_S_PYDY   );
       Value_Insert(AQuery,  6,  va_S_USE    );
      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGA2013U.bt_searchClick(Sender: TObject);
var
rows,i ,k, m :integer;
va_ID       , va_NM     ,va_IN_DTE ,va_yonch ,
va_DEPT_NM  ,va_S_PYDY  ,va_S_USE  :variant;
begin

 pl_Wait2.Visible := True;
 pl_Wait2.Caption :='자료조회 중 입니다.' ;
 // sysDelay있어야 pl_Wait2가 보인다.
 sysDelay(1);


 if rb_spec.Checked = true then
   begin
   Pl_name.Caption :='   '+ E_ORDYEAR.Text+'년 '+'특별휴가일수표' ;
  // StringGrid1.Visible :=true;
  // StringGrid2.Visible :=false;
   end
 else if rb_yon.Checked = true then
   begin
   Pl_name.Caption :='   '+ E_ORDYEAR.Text+'년 '+'연차일수표'  ;
  // StringGrid1.Visible :=false;
  // StringGrid2.Visible :=true;
   end;


 //1.특별휴가 사용일수를 구한다.-start
 iF  rb_spec.Checked = true tHEN
  bEGIN
   StringGrid1.row:=0;
   StringGrid1.ClearNormalCells;
   StringGrid1.RowCount:=1;


  Rows := s_johoi_1(  va_ID      ,
                      va_NM      ,
                      va_IN_DTE  ,
                      va_yonch   ,
                      va_DEPT_NM ,
                      va_S_PYDY  ,
                      va_S_USE     ) ;

     IF Rows = 0 THEN
      BEGIN
           showmessage('자료가 없습니다');
            StringGrid1.row:=0;
            StringGrid1.ClearNormalCells;
            StringGrid1.RowCount:=1;
      END
     ELSE IF Rows > 0 THEN
      BEGIN
        StringGrid1.RowCount := rows + 1;
         k:=1;
        BEgin
           FOr i := 0 to rows - 1 Do
            BEGin
              StringGrid1.Cells[ 0, i + 1] :=IntToStr(k)      ;
              StringGrid1.Cells[ 1, i + 1] := va_ID[i]        ;
              StringGrid1.Cells[ 2, i + 1] := va_NM[i]        ;
              StringGrid1.Cells[ 3, i + 1] := va_IN_DTE[i]    ;
              StringGrid1.Cells[ 4, i + 1] := va_yonch[i]     ;
              StringGrid1.Cells[ 5, i + 1] := va_S_PYDY[i]    ;//va_DEPT_NM[i]   ;
              StringGrid1.Cells[ 6, i + 1] := va_S_USE[i]     ;

             AQuery := TADOQuery.Create(Application);
             AQuery.Connection := GADMCOS.ADOConn;

               With AQuery Do Begin
               Close;
               SQL.Clear;
               SQl.Add('select a.ID, a.DTE,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da   ');
               SQl.Add('from GAWRKSDT a                                                                   ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                             ');
               SQl.Add('  and   a.CLS_CD =''21''                                                          ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                     ');
               Open;
               first;

                  if AQuery.RecordCount > 0 Then
                   begin
                     m := 1 ;
                     Repeat
                      StringGrid1.Cells[ 6+m, i + 1] := AQuery.FieldByName('da').Value;
                     AQuery.Next;
                     Inc(m);
                     Until AQuery.Eof;
                   end
                  else
                   begin
                    StringGrid1.Cells[ 7, i + 1] :='';
                    StringGrid1.Cells[ 8, i + 1] :='';
                    StringGrid1.Cells[ 9, i + 1] :='';
                    StringGrid1.Cells[10, i + 1] :='';
                    StringGrid1.Cells[11, i + 1] :='';
                    StringGrid1.Cells[12, i + 1] :='';
                    StringGrid1.Cells[13, i + 1] :='';
                    StringGrid1.Cells[14, i + 1] :='';
                    StringGrid1.Cells[15, i + 1] :='';
                    StringGrid1.Cells[16, i + 1] :='';
                    StringGrid1.Cells[17, i + 1] :='';
                    StringGrid1.Cells[18, i + 1] :='';
                    StringGrid1.Cells[19, i + 1] :='';
                    StringGrid1.Cells[20, i + 1] :='';
                   end;
                 Inc(k);
                End;
             AQuery.Close;
             AQuery.Free;
           ENd;
        ENd;
      END;
  eND
 //1.특별휴가 사용일수를 구한다.-end
 //2.연차 사용일수를 구한다.-start
 eLSE iF  rb_yon.Checked = true tHEN
  bEGIN
   StringGrid2.row:=0;
   StringGrid2.ClearNormalCells;
   StringGrid2.RowCount:=1;

  Rows := s_johoi_2(  va_ID      ,
                      va_NM      ,
                      va_IN_DTE  ,
                      va_yonch   ,
                      va_DEPT_NM ,
                      va_S_PYDY  ,
                      va_S_USE     ) ;

     IF Rows = 0 THEN
      BEGIN
           showmessage('자료가 없습니다');
            StringGrid2.row:=0;
            StringGrid2.ClearNormalCells;
            StringGrid2.RowCount:=1;
      END
     ELSE IF Rows > 0 THEN
      BEGIN
        StringGrid2.RowCount := rows + 1;
         k:=1;
        BEgin
           FOr i := 0 to rows - 1 Do
            BEGin
              StringGrid2.Cells[ 0, i + 1] :=IntToStr(k)      ;
              StringGrid2.Cells[ 1, i + 1] := va_ID[i]        ;
              StringGrid2.Cells[ 2, i + 1] := va_NM[i]        ;
              StringGrid2.Cells[ 3, i + 1] := va_IN_DTE[i]    ;
              StringGrid2.Cells[ 4, i + 1] := va_yonch[i]     ;
              StringGrid2.Cells[ 5, i + 1] := va_S_PYDY[i]    ;//va_DEPT_NM[i]   ;
              StringGrid2.Cells[ 6, i + 1] := va_S_USE[i]     ;

             AQuery := TADOQuery.Create(Application);
             AQuery.Connection := GADMCOS.ADOConn;

               With AQuery Do Begin
               Close;
               SQL.Clear;
               SQl.Add('SELECT Y.ID,Y.b                                                                                              ');
               SQl.Add('FROM (                                                                                                       ');
               SQl.Add('Select  x.ID,x.da b                                                                                          ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''04''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''04''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x                                                                                                          ');
               SQl.Add('Group by  x.ID,x.da                                                                                          ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID ,Max(case when x.seq = 1 then x.da end) +''/''+ Max(case when x.seq = 2 then x.da end) b        ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x  Group by x.ID                                                                                           ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID  ,Max(case when x.seq = 3 then x.da end) +''/''+ Max(case when x.seq = 4 then x.da end) b       ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID ,Max(case when x.seq = 5 then x.da end) +''/''+ Max(case when x.seq = 6 then x.da end) b        ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID ,Max(case when x.seq = 7 then x.da end) +''/''+ Max(case when x.seq = 8 then x.da end) b        ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID ,Max(case when x.seq = 9 then x.da end) +''/''+ Max(case when x.seq =10 then x.da end) b        ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =11 then x.da end) +''/''+ Max(case when x.seq =12 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =13 then x.da end) +''/''+ Max(case when x.seq =14 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =15 then x.da end) +''/''+ Max(case when x.seq =16 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =17 then x.da end) +''/''+ Max(case when x.seq =18 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =19 then x.da end) +''/''+ Max(case when x.seq =20 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =21 then x.da end) +''/''+ Max(case when x.seq =22 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =23 then x.da end) +''/''+ Max(case when x.seq =24 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =25 then x.da end) +''/''+ Max(case when x.seq =26 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =27 then x.da end) +''/''+ Max(case when x.seq =28 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID,Max(case when x.seq =29 then x.da end) +''/''+ Max(case when x.seq =30 then x.da end) b         ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID  ,Max(case when x.seq =31 then x.da end) +''/''+ Max(case when x.seq =32 then x.da end) b       ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID ,Max(case when x.seq =33 then x.da end) +''/''+ Max(case when x.seq =34 then x.da end) b        ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID ,Max(case when x.seq =35 then x.da end) +''/''+ Max(case when x.seq =36 then x.da end) b        ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID  ,Max(case when x.seq =37 then x.da end) +''/''+ Max(case when x.seq =38 then x.da end) b       ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add('union all                                                                                                    ');
               SQl.Add('Select  x.ID ,Max(case when x.seq =39 then x.da end) +''/''+ Max(case when x.seq =40 then x.da end) b        ');
               SQl.Add('From (                                                                                                       ');
               SQl.Add('select a.ID,a.CLS_CD,a.DTE                                                                                   ');
               SQl.Add('      ,SUBSTRING(a.DTE,5,2)+''월'' +SUBSTRING(a.DTE,7,2)+''일''  da                                          ');
               SQl.Add('      ,seq = (select count(*) + 1 from GAWRKSDT b where b.DTE < a.DTE                                        ');
               SQl.Add('              and  a.ID= b.ID                                                                                ');
               SQl.Add('              and SUBSTRING(b.SDTE,1,4) = '''+E_ORDYEAR.Text +''' and   b.CLS_CD =''22''  )                  ');
               SQl.Add('from GAWRKSDT a                                                                                              ');
               SQl.Add('where SUBSTRING(a.SDTE,1,4) = '''+E_ORDYEAR.Text +'''                                                        ');
               SQl.Add('  and   a.CLS_CD =''22''                                                                                     ');
               SQl.Add('  and   ID ='''+ va_ID[i]+'''                                                                                ');
               SQl.Add(') x Group by x.ID                                                                                            ');
               SQl.Add(') Y                                                                                                          ');
               SQl.Add('WHERE DATALENGTH(Y.b) > 1                                                                                    ');
               Open;
               first;

                  if AQuery.RecordCount > 0 Then
                   begin
                     m := 1 ;
                     Repeat
                      StringGrid2.Cells[ 6+m, i + 1] := AQuery.FieldByName('b').Value;
                     AQuery.Next;
                     Inc(m);
                     Until AQuery.Eof;
                   end
                  else
                   begin
                    StringGrid2.Cells[ 7, i + 1] :='';
                    StringGrid2.Cells[ 8, i + 1] :='';
                    StringGrid2.Cells[ 9, i + 1] :='';
                    StringGrid2.Cells[10, i + 1] :='';
                    StringGrid2.Cells[11, i + 1] :='';
                    StringGrid2.Cells[12, i + 1] :='';
                    StringGrid2.Cells[13, i + 1] :='';
                    StringGrid2.Cells[14, i + 1] :='';
                    StringGrid2.Cells[15, i + 1] :='';
                    StringGrid2.Cells[16, i + 1] :='';
                    StringGrid2.Cells[17, i + 1] :='';
                    StringGrid2.Cells[18, i + 1] :='';
                    StringGrid2.Cells[19, i + 1] :='';
                    StringGrid2.Cells[20, i + 1] :='';
                    StringGrid2.Cells[21, i + 1] :='';
                    StringGrid2.Cells[22, i + 1] :='';
                    StringGrid2.Cells[23, i + 1] :='';
                    StringGrid2.Cells[24, i + 1] :='';
                    StringGrid2.Cells[25, i + 1] :='';
                    StringGrid2.Cells[26, i + 1] :='';
                   end;
                 Inc(k);
                End;
             AQuery.Close;
             AQuery.Free;
           ENd;
        ENd;
      END;
  eND ;
 //2.연차 사용일수를 구한다.-end

 pl_Wait2.Visible := False;
 Screen.Cursor := crDefault;

end;

procedure TGA2013U.rb_specClick(Sender: TObject);
begin
 if rb_spec.Checked = true then
   begin
   Pl_name.Caption :='   '+ E_ORDYEAR.Text+'년 '+'특별휴가일수표' ;
   StringGrid1.Visible :=true;
   StringGrid2.Visible :=false;
   end
 else if rb_yon.Checked = true then
   begin
   Pl_name.Caption :='   '+ E_ORDYEAR.Text+'년 '+'연차일수표'  ;
   StringGrid1.Visible :=false;
   StringGrid2.Visible :=true;
   end;
end;

end.
