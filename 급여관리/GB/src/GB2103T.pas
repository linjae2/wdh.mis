unit GB2103T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ComCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid,
  StdCtrls, ExtCtrls,comobj, ActiveX, AdvObj;

type
  TGB2103S = class(TForm)
    GroupBox1: TGroupBox;
    bt_search: TButton;
    bt_close: TButton;
    bt_excel: TButton;
    Panel1: TPanel;
    GroupBox3: TGroupBox;
    Label3: TLabel;
    ed_ID: TEdit;
    AdvColumnGrid1: TAdvColumnGrid;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    AQuery: TADOQuery;
    E_ORDYEAR: TComboBox;
    DTP1: TDateTimePicker;
    Label1: TLabel;
    GroupBox2: TGroupBox;
    GroupBox4: TGroupBox;
    btn_save: TButton;
    DTP2: TDateTimePicker;
    Label2: TLabel;
    BQuery: TADOQuery;
    btn_tax: TButton;
    btn_search2: TButton;
    Label4: TLabel;
    ed_ID1: TEdit;
    GroupBox5: TGroupBox;
    Label6: TLabel;
    E_ORDYEAR1: TComboBox;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bt_closeClick(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);
    procedure btn_taxClick(Sender: TObject);
    procedure btn_search2Click(Sender: TObject);
    procedure ed_ID1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
 function  s_johoi_1 (var g_date ,l_date ,y_date,v_ID  :String ;
                      var va_ID       ,va_NM     , va_IN_D  ,  va_YONCHA ,
                          va_S_PYDY , va_S_USE ,  va_Y_USE   :Variant  ) :  LongInt;

  function calc_month_tax_ja(): LongInt;
  procedure fn_calc_tax_ja();
  function fn_calc_tax_201309(): Integer;
  function fn_update_tax(): Integer;
  function update_tax_gbmosalt(): Integer;
  function cut_10(x : Integer) : Integer;

  public
    { Public declarations }
  end;

var
  GB2103S: TGB2103S;

implementation

uses mUtils,   comfunc,   GBDMT, GBSALBCT, GBMOSALT, PCLASS2,  GASPLHT,DateUtils ;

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

procedure TGB2103S.FormShow(Sender: TObject);
var
 wk_date,wk_date1, i : Integer;
begin
//연차조회임으로 당해년 01월01일부터 당해년 12월31일까지
    GBDMS.CDSet_Sysdate.Active := True;
    DTP1.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
    DTP2.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);

   wk_date := StrToInt(FormatDateTime('yyyy', Now));
   For i := 2000 To wk_date Do
     E_ORDYEAR.Items.Add(IntToStr(i));
     E_ORDYEAR.ItemIndex := E_ORDYEAR.Items.Count-1;

   wk_date1 := StrToInt(FormatDateTime('yyyy', Now));
   For i := 2000 To wk_date1 Do
     E_ORDYEAR1.Items.Add(IntToStr(i));
     E_ORDYEAR1.ItemIndex := E_ORDYEAR1.Items.Count-1;

    GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB2103S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2103S := nil;
   Action := caFree;
end;

procedure TGB2103S.bt_closeClick(Sender: TObject);
begin
 close;
end;

procedure Set_Record(Sender: TStringGrid);
begin
   GB2103S.AdvColumnGrid1.Cells[ 0,0] := '순번            ';
   GB2103S.AdvColumnGrid1.Cells[ 1,0] := '개인번호        ';
   GB2103S.AdvColumnGrid1.Cells[ 2,0] := '이름            ';
   GB2103S.AdvColumnGrid1.Cells[ 3,0] := '입사일          ';
   GB2103S.AdvColumnGrid1.Cells[ 4,0] := '연차산정기준년  ';
   GB2103S.AdvColumnGrid1.Cells[ 5,0] := '소속부서        ';
   GB2103S.AdvColumnGrid1.Cells[ 6,0] := '연차발생일      ';
   GB2103S.AdvColumnGrid1.Cells[ 7,0] := '연차사용일      ';
   GB2103S.AdvColumnGrid1.Cells[ 8,0] := '연차잔여일      ';
   GB2103S.AdvColumnGrid1.Cells[ 9,0] := '연차금액        ';
   GB2103S.AdvColumnGrid1.Cells[10,0] := '   기본월액     ';
   GB2103S.AdvColumnGrid1.Cells[11,0] := '  직책수당      ';
   GB2103S.AdvColumnGrid1.Cells[12,0] := '  가족수당      ';
   GB2103S.AdvColumnGrid1.Cells[13,0] := '장애인진료수당  ';
   GB2103S.AdvColumnGrid1.Cells[14,0] := ' 상여수당       ';
   GB2103S.AdvColumnGrid1.Cells[15,0] := ' 계산통상임금   ';
   GB2103S.AdvColumnGrid1.Cells[16,0] := '  통상임금      ';
end ;

procedure Set_Record1(Sender: TStringGrid);
begin
   GB2103S.AdvColumnGrid1.Cells[ 0,0] := '순번            ';
   GB2103S.AdvColumnGrid1.Cells[ 1,0] := '개인번호        ';       
   GB2103S.AdvColumnGrid1.Cells[ 2,0] := '이름            ';
   GB2103S.AdvColumnGrid1.Cells[ 3,0] := '입사일          ';  
   GB2103S.AdvColumnGrid1.Cells[ 4,0] := '연차산정기준년  ';  
   GB2103S.AdvColumnGrid1.Cells[ 5,0] := '소속부서        ';  
   GB2103S.AdvColumnGrid1.Cells[ 6,0] := '연차발생일      ';
   GB2103S.AdvColumnGrid1.Cells[ 7,0] := '연차사용일      ';
   GB2103S.AdvColumnGrid1.Cells[ 8,0] := '연차잔여일      ';
   GB2103S.AdvColumnGrid1.Cells[ 9,0] := '급여일자        ';
   GB2103S.AdvColumnGrid1.Cells[10,0] := '연차금액        ';
   GB2103S.AdvColumnGrid1.Cells[11,0] := '급여갑근세      ';
   GB2103S.AdvColumnGrid1.Cells[12,0] := '급여주민세      ';
   GB2103S.AdvColumnGrid1.Cells[13,0] := '고용보험        ';
   GB2103S.AdvColumnGrid1.Cells[14,0] := '공제액계        ';
   GB2103S.AdvColumnGrid1.Cells[15,0] := '급여총액        ';
   GB2103S.AdvColumnGrid1.Cells[16,0] := '실수령액        ';
  // GB2103S.AdvColumnGrid1.Cells[16,0] := '   기본월액     ';
  // GB2103S.AdvColumnGrid1.Cells[17,0] := '  직책수당      ';
  // GB2103S.AdvColumnGrid1.Cells[18,0] := '  가족수당      ';
  // GB2103S.AdvColumnGrid1.Cells[19,0] := '장애인진료수당  ';
  // GB2103S.AdvColumnGrid1.Cells[20,0] := ' 상여수당       ';

end ;


procedure TGB2103S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
  bt_searchClick(sender);
  end;

end;

procedure TGB2103S.bt_excelClick(Sender: TObject);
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
   i_fromdate :=E_ORDYEAR.Text ;
    sGrid := AdvColumnGrid1 ;

     if Trim(sGrid.Cells[1, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

        xlsheet.Name := i_fromdate +' 연차급여내역' ;

        xl.Visible := True;

      xlsheet.Cells[1, 60]:= '출력시간:' ;
      xlsheet.Cells[1, 61]:= formatdatetime('yyyy/mm/dd hh:mm', Now());

        for jj := 1 to 17 do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to  17 do
            //    if (jj>=1) and (jj < 2) then
            //   xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
             //   else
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

procedure TGB2103S.bt_searchClick(Sender: TObject);
var
rows,i ,k, m  :integer;
i_YONCHA  : longint;
g_date ,y_date ,l_date,v_ID : string;
va_ID       ,va_NM      ,va_IN_D  , va_YONCHA  ,
va_DEPT_NM  ,va_S_PYDY  ,va_S_USE , va_Y_USE   , va_CNOREST_ALW :variant;
begin
 pl_Wait2.Visible := True;
 pl_Wait2.Caption :='자료조회 중 입니다.' ;
 // sysDelay있어야 pl_Wait2가 보인다.
 sysDelay(1);


 AdvColumnGrid1.row:=0;
 AdvColumnGrid1.ClearNormalCells;
 AdvColumnGrid1.RowCount:=1;
 Set_Record(AdvColumnGrid1);

 g_date  := DateToStr2(DTP1.Date) ;
 y_date  := E_ORDYEAR.text;
 //l_date  := IntToStr(StrToInt(E_ORDYEAR.text)-1);
 l_date  := IntToStr(StrToInt(E_ORDYEAR.text));
 v_ID   := trim(ed_ID.Text);

  Rows := s_johoi_1(  g_date
                     ,l_date
                     ,y_date
                     ,v_ID
                     ,va_ID
                     ,va_NM
                     ,va_IN_D
                     ,va_YONCHA
                     ,va_S_PYDY
                     ,va_S_USE
                     ,va_Y_USE ) ;

     IF Rows = 0 THEN
      BEGIN
           showmessage('자료가 없습니다');
            AdvColumnGrid1.row:=0;
            AdvColumnGrid1.ClearNormalCells;
            AdvColumnGrid1.RowCount:=1;
            Set_Record(AdvColumnGrid1);
      END
     ELSE IF Rows > 0 then
      BEGIN
           AdvColumnGrid1.RowCount := rows + 1;
           k:=1;
           Begin
            for i := 0 to rows - 1 do
            begin
            AdvColumnGrid1.Cells[ 0, i + 1] := IntToStr(k)          ;
            AdvColumnGrid1.Cells[ 1, i + 1] := va_ID[i]             ;
            AdvColumnGrid1.Cells[ 2, i + 1] := va_NM[i]             ;
            AdvColumnGrid1.Cells[ 3, i + 1] := va_IN_D[i]           ; //입사일
            AdvColumnGrid1.Cells[ 4, i + 1] := va_YONCHA[i]         ; //연차산정기준년
            AdvColumnGrid1.Cells[ 6, i + 1] := va_S_PYDY[i]         ; //연차발생일
            AdvColumnGrid1.Cells[ 7, i + 1] := va_S_USE[i]          ; //연차사용일
            AdvColumnGrid1.Cells[ 8, i + 1] := va_Y_USE[i]          ; //연차잔여일


            //
             AQuery := TADOQuery.Create(Application);
             AQuery.Connection := GBDMS.ADOConnection1;

               With AQuery Do Begin
               Close;
               SQL.Clear;
               SQl.Add('/*3.연차발생 직전월(12월)통상임금 */                                                                          ');
               SQl.Add(' select a.ID,b.NM  ,c.DEPT_NM                                                                                 ');
               SQl.Add('       , case when substring(a.PY_DT,1,4) < ''2013'' then  (isnull(a.NORMAL_SAL,0)- isnull(a.FAMLY_ALW ,0))   ');
               SQl.Add('              else  isnull(a.NORMAL_SAL,0) end NORMAL_SAL               /*통상 임금*/                             ');
               SQl.Add('       ,  isnull(a.PYMT_BON  ,0)                                    /*본봉     */                             ');
               SQl.Add('        + isnull(a.LTERM_ALW ,0) PYMT_BON                           /*장기근속수당추가*/                      ');
               SQl.Add('       ,  isnull(a.DUTY_ALW  ,0) DUTY_ALW                           /*직책수당 */                             ');
               SQl.Add('       ,  isnull(a.FAMLY_ALW ,0) FAMLY_ALW                        /*가족수당 */                             ');
               SQl.Add('       ,  isnull(a.OTH5_ALW  ,0) OTH5_ALW                           /*장애인진료수당*/                        ');
               SQl.Add('       ,  isnull(a.BNS_ALW   ,0) BNS_ALW                            /*상여수당 */                             ');
               SQl.Add('       ,  isnull(a.PYMT_BON  ,0) + isnull(a.LTERM_ALW  ,0) + isnull(a.DUTY_ALW  ,0)                           ');
              // SQl.Add('        + isnull(a.FAMLY_ALW ,0)                                                                            ');
               SQl.Add('          + isnull(a.OTH5_ALW  ,0)  + isnull(a.BNS_ALW   ,0) TPAY  /*계산통상 임금*/                          ');
               SQl.Add('       , a.JOBTYPE1_CD                                                                                        ');
               SQl.Add(' from GBMOSALT a ,  GAINSAMT b ,CCDEPART c                                                                    ');
               SQl.Add(' where a.ID  =b.ID                                                                                            ');
               SQl.Add(' and   ((a.PY_DT ='''+l_date +'''+''1225'') or (a.PY_DT ='''+l_date +'''+''1210'') )                          ');
              // SQl.Add(' and   ((a.PY_DT ='''+y_date +'''+''1225'') or (a.PY_DT ='''+y_date +'''+''1210'') )                          ');
               SQl.Add(' and   substring(isnull(a.OLD_ID,''N''),1,1) <>''D''               /*파견직제외*/                             ');
               SQl.Add(' and   a.JOBTYPE_CD    <> ''01''                                   /*원장제외 */                              ');
               SQl.Add(' and   isnull(b.IN_DTE,''99999999'') <='''+g_date+'''                                                         ');
               SQl.Add(' and   isnull(b.RET_DTE,''99999999'')>='''+g_date+'''                                                         ');
               SQl.Add(' and   b.DEPT_CD  = c.DEPT_CD                                                                                 ');
               SQl.Add(' and   a.ID ='''+ va_ID[i]+'''                                                                                ');
               Open;
               first;

               if AQuery.RecordCount > 0 Then
               begin
               i_YONCHA := 0 ;
               AdvColumnGrid1.Cells[ 5, i + 1] := AQuery.FieldByName('DEPT_NM').Value;
               i_YONCHA                        := (va_S_PYDY[i] - va_S_USE[i] ) * (AQuery.FieldByName('TPAY').Value/23*1.5)  ;  //연차금액
               AdvColumnGrid1.Cells[ 9, i + 1] := FormatFloat('#,#0',(Trunc(i_YONCHA * 0.1) * 10 ));
               AdvColumnGrid1.Cells[10, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('PYMT_BON').Value     );                //*본봉 +장기근속수당추가     */
               AdvColumnGrid1.Cells[11, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('DUTY_ALW').Value     );                //*직책수당 */
               AdvColumnGrid1.Cells[12, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('FAMLY_ALW').Value    );                //*가족수당 */
               AdvColumnGrid1.Cells[13, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('OTH5_ALW').Value     );                //*장애인진료수당*/
               AdvColumnGrid1.Cells[14, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('BNS_ALW').Value      );                //*상여수당 */
               AdvColumnGrid1.Cells[15, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('TPAY').Value         );                //*계산통상 임금*/
               AdvColumnGrid1.Cells[16, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('NORMAL_SAL').Value   );                //*통상 임금*/
               AdvColumnGrid1.Cells[17, i + 1] := AQuery.FieldByName('JOBTYPE1_CD').Value;
               end
              else
               begin
              AdvColumnGrid1.Cells[ 9, i + 1] := '0';
               end;
             AQuery.Close;
             AQuery.Free;
            End;
            Inc(k);
            end;
           End;
     END ;

 pl_Wait2.Visible := False;
 Screen.Cursor := crDefault;

end;

function TGB2103S.s_johoi_1 (var g_date ,l_date ,y_date,v_ID   :String ;
                             var va_ID       ,va_NM     , va_IN_D  ,  va_YONCHA ,
                                 va_S_PYDY , va_S_USE ,  va_Y_USE   :Variant  ) :  LongInt;
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

     With AQuery Do Begin
     close;
     SQL.Clear;
     SQl.Add('SELECT  C.ID                                                                                                                                    ');
     SQl.Add('        ,C.NM                                                                                                                                   ');
     SQl.Add('        ,substring(C.IN_DTE,1,4)+''.''+substring(C.IN_DTE,5,2)+''.''+ substring(C.IN_DTE,7,2) IN_D                                              ');
     SQl.Add('        ,convert(char(4),convert(int,substring(C.IN_DTE,1,4))+1) YONCHA                                                                         ');
     SQl.Add('        ,isnull(A.S_PYDY,0)  S_PYDY                                                                                                             ');
     SQl.Add('        ,(isnull(B.S_USE,0) +( isnull(B.T_USE,0)*0.5) )                       S_USE                                                             ');
     SQl.Add('        , isnull(A.S_PYDY,0) -(isnull(B.S_USE,0) +( isnull(B.T_USE,0)*0.5) )  Y_USE                                                             ');
     SQl.Add(' FROM (/*1.연차일수산정 */                                                                                                                      ');
     SQl.Add('        select ID,                                                                                                                              ');
     SQl.Add('          sum(YRVAC_OCCR   ) S_PYDY,                                                                                                            ');
     SQl.Add('          sum(YRVAC_USE    ) T_PYDY                                                                                                             ');
     SQl.Add('        from GAPWKSTT                                                                                                                           ');
//     SQl.Add('        where YR = '''+l_date +'''                                                                                                              ');
     SQl.Add('        where YR = '''+y_date +'''                                                                                                              ');
     SQl.Add('        group by ID                                                                                                                             ');
     SQl.Add('          ) A,                                                                                                                                  ');
     SQl.Add('      (/*2.근태연차사용일수산정*/                                                                                                               ');
     SQl.Add('       select ID,                                                                                                                               ');
     SQl.Add('           sum(case when CLS_CD = ''04'' then DTE_CNT else 0 end) S_USE,                                                                        ');
     SQl.Add('           sum(case when CLS_CD = ''22'' then DTE_CNT else 0 end) T_USE                                                                         ');
     SQl.Add('         from GAWRKSAT GAWRKSAT                                                                                                                 ');
    // SQl.Add('        where SUBSTRING(SDTE,1,4) ='''+l_date +'''                                                                                              ');
     SQl.Add('        where SUBSTRING(SDTE,1,4) ='''+y_date +'''                                                                                              ');
     SQl.Add('          and CLS_CD in (''04'' ,''22'')                                                                                                        ');
     SQl.Add('       group by ID                                                                                                                              ');
     SQl.Add('          ) B ,  GAINSAMT C                                                                                                                     ');
     SQl.Add('   WHERE A.ID *= B.ID                                                                                                                           ');
     SQl.Add('     AND A.ID  = C.ID                                                                                                                           ');
     SQl.Add('     AND isnull(C.IN_DTE ,''99999999'') <='''+g_date+'''                                                                                        ');
     SQl.Add('     AND isnull(C.RET_DTE,''99999999'') >='''+g_date+'''                                                                                        ');
     SQl.Add('     AND substring(C.ID,1,1) < ''A''                                                                                                            ');
     SQl.Add('     AND substring(isnull(C.PREV_ID,''N''),1,1) <> ''D''                                                                                        ');
     SQl.Add('     AND C.JOBTYPE_CD <> ''01''                                                                                                                 ');
     SQl.Add('     AND isnull(A.S_PYDY,0) > 0                                                                                                                 ');

     if ( v_ID <> '')  then
     begin
     SQl.Add('     AND ((C.ID ='''+ v_ID +''') OR   (C.NM ='''+ v_ID+''') )                                                                                      ');
     end;
    // AQuery.SQL.SaveToFile('C:\YONCH.TXT');
     Open;

     Value_Insert(AQuery,  0, va_ID           );
     Value_Insert(AQuery,  1, va_NM           );
     Value_Insert(AQuery,  2, va_IN_D         );
     Value_Insert(AQuery,  3, va_YONCHA       );
     Value_Insert(AQuery,  4, va_S_PYDY       );
     Value_Insert(AQuery,  5, va_S_USE        );
     Value_Insert(AQuery,  6, va_Y_USE        );
     Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

{
//sub쿼리가 너무 많아서 ado에서는 돌지않아서 분리..--;; -start
//이쿼리가 안돌아서 두번으로 나누어서 돌림
function TGB2103S.s_johoi_1 (var g_date ,l_date   :String ;
                             var va_ID       ,va_NM     , va_IN_D  ,  va_YONCHA ,
                                 va_DEPT_NM  ,va_S_PYDY , va_S_USE ,  va_Y_USE  , va_CNOREST_ALW :Variant  ) :  LongInt;
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GBDMS.ADOConnection1;

     With AQuery Do Begin
     close;
     SQL.Clear;
     SQl.Add('select x.ID,x.NM,x.IN_D,x.YONCHA,x.DEPT_NM                                                                                                      ');
     SQl.Add('       ,max(x.S_PYDY)       S_PYDY         /*연차일수      */                                                                                   ');
     SQl.Add('       ,max(x.S_USE)        S_USE          /*연차사용일수  */                                                                                   ');
     SQl.Add('       ,max(x.Y_USE)        Y_USE          /*연차남은일수  */                                                                                   ');
     SQl.Add('       ,max(x.CNOREST_ALW)  CNOREST_ALW    /*계산연차금    */                                                                                   ');
     SQl.Add('from (                                                                                                                                          ');
     SQl.Add('SELECT  C.ID                                                                                                                                    ');
     SQl.Add('        ,C.NM                                                                                                                                   ');
     SQl.Add('        ,substring(C.IN_DTE,1,4)+''.''+substring(C.IN_DTE,5,2)+''.''+ substring(C.IN_DTE,7,2) IN_D                                              ');
     SQl.Add('        ,convert(char(4),convert(int,substring(C.IN_DTE,1,4))+1) YONCHA                                                                         ');
     SQl.Add('        ,D.DEPT_NM                                                                                                                              ');
     SQl.Add('        ,isnull(A.S_PYDY,0)  S_PYDY                                                                                                             ');
     SQl.Add('        ,(isnull(B.S_USE,0) +( isnull(B.T_USE,0)*0.5) )                       S_USE                                                             ');
     SQl.Add('        , isnull(A.S_PYDY,0) -(isnull(B.S_USE,0) +( isnull(B.T_USE,0)*0.5) )  Y_USE                                                             ');
     SQl.Add('        ,Round(((isnull(A.S_PYDY,0) -(isnull(B.S_USE,0) +( isnull(B.T_USE,0)*0.5) ) ) *  Round((isnull(TPAY,0) * 1.5/23),-1) ),-1) CNOREST_ALW  ');
     SQl.Add(' FROM (/*1.연차일수산정 */                                                                                                                      ');
     SQl.Add('        select ID,                                                                                                                              ');
     SQl.Add('          sum(YRVAC_OCCR   ) S_PYDY,                                                                                                            ');
     SQl.Add('          sum(YRVAC_USE    ) T_PYDY                                                                                                             ');
     SQl.Add('        from GAPWKSTT                                                                                                                           ');
     SQl.Add('        where YR = '''+l_date +'''                                                                                                              ');
     SQl.Add('        group by ID                                                                                                                             ');
     SQl.Add('          ) A,                                                                                                                                  ');
     SQl.Add('      (/*2.근태연차사용일수산정*/                                                                                                               ');
     SQl.Add('       select ID,                                                                                                                               ');
     SQl.Add('           sum(case when CLS_CD = ''04'' then DTE_CNT else 0 end) S_USE,                                                                        ');
     SQl.Add('           sum(case when CLS_CD = ''22'' then DTE_CNT else 0 end) T_USE                                                                         ');
     SQl.Add('         from GAWRKSAT GAWRKSAT                                                                                                                 ');
     SQl.Add('        where SUBSTRING(SDTE,1,4) ='''+l_date +'''                                                                                              ');
     SQl.Add('          and CLS_CD in (''04'' ,''22'')                                                                                                        ');
     SQl.Add('       group by ID                                                                                                                              ');
     SQl.Add('          ) B,                                                                                                                                  ');
     SQl.Add('       (/*3.연차발생 직전월(12월)통상임금 */                                                                                                    ');
     SQl.Add('        select a.ID,b.NM                                                                                                                        ');
     SQl.Add('              ,  isnull(a.NORMAL_SAL,0) NORMAL_SAL                                                    /*통상 임금*/                             ');
     SQl.Add('              ,  isnull(a.PYMT_BON  ,0)                                                               /*본봉     */                             ');
     SQl.Add('               + isnull(a.LTERM_ALW ,0) PYMT_BON                                                      /*장기근속수당추가*/                      ');
     SQl.Add('              ,  isnull(a.DUTY_ALW  ,0) DUTY_ALW                                                      /*직책수당 */                             ');
     SQl.Add('              ,  isnull(a.FAMLY_ALW ,0) FAMLY_ALW                                                     /*가족수당 */                             ');
     SQl.Add('              ,  isnull(a.OTH5_ALW  ,0) OTH5_ALW                                                      /*장애인진료수당*/                        ');
     SQl.Add('              ,  isnull(a.BNS_ALW   ,0) BNS_ALW                                                       /*상여수당 */                             ');
     SQl.Add('              ,  isnull(a.PYMT_BON  ,0) + isnull(a.LTERM_ALW  ,0) + isnull(a.DUTY_ALW  ,0)                                                      ');
     SQl.Add('               + isnull(a.FAMLY_ALW ,0) + isnull(a.OTH5_ALW  ,0)  + isnull(a.BNS_ALW   ,0) TPAY       /*계산통상 임금*/                         ');
     SQl.Add('        from GBMOSALT a ,  GBSALBCT b                                                                                                           ');
     SQl.Add('        where a.ID  =b.ID                                                                                                                       ');
     SQl.Add('        and   a.PY_DT ='''+l_date +'''+''1225''                                                                                                 ');
     SQl.Add('        and   substring(a.OLD_ID,1,1) <>''D''                                                         /*파견직제외*/                            ');
     SQl.Add('        and   a.JOBTYPE_CD    <> ''01''                                                               /*원장제외 */                             ');
     SQl.Add('        and   isnull(b.IN_HOSPI_DT,''99999999'') <='''+g_date+'''                                                                               ');
     SQl.Add('        and   isnull(b.RET_DT,''99999999'')      >='''+g_date+'''                                                                               ');
     SQl.Add('       ) F ,                                                                                                                                    ');
     SQl.Add('          GAINSAMT C,                                                                                                                           ');
     SQl.Add('          CCDEPART D                                                                                                                            ');
     SQl.Add('   WHERE B.ID *= A.ID                                                                                                                           ');
     SQl.Add('     AND C.COST_UNT_CD *= D.DEPT_CD                                                                                                             ');
     SQl.Add('     AND C.ID *= B.ID                                                                                                                           ');
     SQl.Add('     AND isnull(C.IN_DTE ,''99999999'') <='''+g_date+'''                                                                                        ');
     SQl.Add('     AND isnull(C.RET_DTE,''99999999'') >='''+g_date+'''                                                                                        ');
     SQl.Add('     AND substring(C.ID,1,1) < ''A''                                                                                                            ');
     SQl.Add('     AND substring(isnull(C.PREV_ID,''N''),1,1) <> ''D''                                                                                        ');
     SQl.Add('     AND C.JOBTYPE_CD <> ''01''                                                                                                                 ');
     SQl.Add('     AND C.ID = F.ID                                                                                                                            ');
     if trim(ed_ID.Text) <> '' then
     begin
     SQl.Add('     AND ((C.ID ='''+ trim(ed_ID.Text)+''') OR   (C.NM ='''+ trim(ed_ID.Text)+''') )                                                                                      ');
     end;
     SQl.Add('  ) x                                                                                                                                           ');
     SQl.Add('group by  x.ID,x.NM,x.IN_D,x.YONCHA,x.DEPT_NM                                                                                                    ');

     AQuery.SQL.SaveToFile('C:\YONCH.TXT');
     Open;

     Value_Insert(AQuery,  0, va_ID           );
     Value_Insert(AQuery,  1, va_NM           );
     Value_Insert(AQuery,  2, va_IN_D         );
     Value_Insert(AQuery,  3, va_YONCHA       );
     Value_Insert(AQuery,  4, va_DEPT_NM      );
     Value_Insert(AQuery,  5, va_S_PYDY       );
     Value_Insert(AQuery,  6, va_S_USE        );
     Value_Insert(AQuery,  7, va_Y_USE        );
     Value_Insert(AQuery,  8, va_CNOREST_ALW  );
     Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;
//sub쿼리가 너무 많아서 ado에서는 돌지않아서 분리..--;; -end
}
procedure TGB2103S.btn_saveClick(Sender: TObject);
var
      i: integer;
 s_PYDT: string;
begin
 s_PYDT := DateToStr2(DTP2.Date) ;

IF MessageDlg( '연차일수가  0일인 사원의 급여는 생성되지 않습니다.' +#13#10+#13#10+
               '연차급여 ' + copy(s_PYDT,1,4)+'-'+ copy(s_PYDT,5,2)+'-' + copy(s_PYDT,7,2) +' 로 생성하시겠습니까?'// +#13#10+#13#10+
               , mtConfirmation, [mbYes, mbNo], 0) = mrYES then
Begin
 pl_Wait2.Visible := True;
 pl_Wait2.Caption :='연월차 내역 저장 중 입니다.' ;
 // sysDelay있어야 pl_Wait2가 보인다.
 sysDelay(1);

  FOR i := 1 to AdvColumnGrid1.RowCount-1 do
   BEGIN
      IF DeleteComma(AdvColumnGrid1.Cells[ 9, i ]) <> '0' THEN
       beGin
       AQuery := TADOQuery.Create(Application);
       AQuery.Connection := GBDMS.ADOConnection1;

        With AQuery Do
        Begin
           Close;
           Sql.Clear;
           sql.Add('   SELECT  ID                                                                   ');
           sql.Add('   FROM GBMOSALT                                                                ');
           sql.Add('   WHERE ID    = ''' + AdvColumnGrid1.Cells[ 1, i ] + '''                       ');
           sql.Add('   AND   PY_DT = ''' + s_PYDT + '''                                             ');
           Open;
           first;
            If AQuery.RecordCount <= 0 then
             BEgin
                BQuery := TADOQuery.Create(Application);
                BQuery.Connection := GBDMS.ADOConnection1;

                With BQuery Do
                Begin
                Close;
                Sql.Clear;
                Sql.Add('  INSERT INTO GBMOSALT  (                                                       ');
                sql.Add('      PY_DT        , PY_CD      , HOSPI_CLS    , ID          , END_CLS          ');
                sql.Add('    , JOBTYPE_CD   , NM         , SSN          , JOBTYPE1_CD , POSRK_CD         ');
                sql.Add('    , NEW_PYSTEP   , OLD_PYSTEP , CU_DUTY_CD   , COST_UNT_CD , PYSTEP_DT        ');
                sql.Add('    , IN_HOSPI_DT  , ENTR_CLS_CD, OLD_ID       , RINSU_CP    , RINSU_NO         ');
                sql.Add('    , RET_PEN_CP   , RET_PEN_NO , PYBON_CLS    , OTH_CLS     , SPSE             ');
                Sql.Add('    , DTAX_SPRT    , SPRT       , ROLD_SPRT    , CRIPPLE     , F_HUSEH          ');
                sql.Add('    , NO_HOUSE     , DINCM_D    , SPARE_1      , SPARE_2     , DUTY_ALWCD       ');
                sql.Add('    , TECH_ALWCD   , MNTR_ALWCD , SPEC_ALWCD   , SP_C_ALWCD  , SP_P_ALWCD       ');
                sql.Add('    , SP_E_ALWCD   , AUDT_ALWCD , SEC_ALWCD    , LDR_ALWCD   , FXMN_ALWCD       ');
                sql.Add('    , DNGR_ALWCD   , DWOO_ALWCD , PRMT_ALWCD                                    ');
                sql.Add('    , OTH1_ALWCD   , OTH2_ALWCD , OTH3_ALWCD   , OTH4_ALWCD  , OTH5_ALWCD       ');
                Sql.Add('    , UNFEE_DEDCD  , DON_DEDCD  , LFUND_DEDCD  , ASCN_DEDCD  , HAMSU_DEDCD      ');
                sql.Add('    , PARKI_DEDCD  , BNKLN_DEDCD, TENI_DEDCD   , DOCT_DEDCD  , IMMI_DEDCD       ');
                sql.Add('    , OTH1_DEDCD   , OTH2_DEDCD , OTH3_DEDCD   , OTH4_DEDCD  , OTH5_DEDCD       ');
                sql.Add('    , MIDDLE_CLS   , HIGH_CLS   , UNIV_FEE     , WK_ABS_CLS                     ');
                sql.Add('    , WK_CUT_CLS   , WK_CUT_FDT , WK_CUT_TDT                                    ');
                sql.Add('    , WK_SIC_CLS   , WK_SIC_FDT , WK_SIC_TDT                                    ');
                Sql.Add('    , WK_SUS_CLS   , WK_SUS_FDT , WK_SUS_TDT                                    ');
                sql.Add('    , WK_EDU_CLS   , WK_EDU_FDT , WK_EDU_TDT                                    ');
                sql.Add('    , WK_PA_CLS    , WK_PA_FDT  , WK_PA_TDT    , PA_PL_CLS                      ');
                sql.Add('    , WK_SSP_CLS   , WK_SSP_FDT , WK_SSP_TDT                                    ');
                sql.Add('    , WK_OTH1      , WK_OTH1_FDT, WK_OTH1_TDT                                   ');
                sql.Add('    , WK_OTH2      , WK_OTH3    , OT_HOL_WK    , OT_OVR_TM  , OT_NGT_TM         ');
                Sql.Add('    , OT_NORMAL    , OT_PTM_WTM , OT_PTM_OTM                                    ');
                sql.Add('    , OT_TM1       , OT_TM2     , OT_TM3       , OT_TM4     , ABS_DAYS          ');
                sql.Add('    , PYMT_HUND    , PYMT_BON   , DUTY_ALW     , JOB_ALW    , TRT_ALW           ');
                sql.Add('    , PRTRT_ALW    , TECH_ALW   , MNTR_ALW     , SPEC_ALW   , AUDT_ALW          ');
                sql.Add('    , SEC_ALW      , LDR_ALW    , FXMN_ALW     , LTERM_ALW  , LVSPRT_ALW        ');
                sql.Add('    , MEAL_SPRT_M  , TRAF_SPRT_M, FAMLY_ALW    , DNGR_ALW   , DWOO_ALW          ');
                Sql.Add('    , OTH1_ALW     , OTH2_ALW   , OTH3_ALW     , OTHER_PY1  , OTHER_PY2         ');
                sql.Add('    , TEEN_FEE     , UNIV_SPRT  , PRMT_ALW     , HOLI_ALW   , OT_ALW            ');
                sql.Add('    , NGT_ALW      , NNGT_ALW   , PTM_PTMPY    , PTM_OTPY                       ');
                sql.Add('    , BNS          , SPC_BNS    , PTRAIN_MN    , ATT_ALW    , INCNTIV           ');
                sql.Add('    , NOREST_ALW  /*연월차 */                                                   ');
                sql.Add('    , PY_GATAX     , PY_TAX_D   , PY_FUND_MN   , PY_GATAX_C , PY_RES_TAX        ');
                Sql.Add('    , BNS_GATAX    , BNS_TAX_D  , BNS_FUND_MN  , BNS_GATAX_C, BNS_RES_TAX       ');
                sql.Add('    , JAEH_SVG     , WKER_SVG   , RURAL_TAX    , EXEMPT     , TEACH_MN          ');
                sql.Add('    , TEACH_LND    , NPEN_MONY  , CAREINS_MN   , VILBNK_RPY , UNFEE_DED         ');
                sql.Add('    , DON_DED      , LFUND_DED  , ASCN_DED     , HAMSU_DED  , PARKI_DED         ');
                sql.Add('    , BNKLN_DED    , DONAT_MONY , OTH_TENNIS   , OTH_DR     , OTH_INLAB         ');
                sql.Add('    , OTH_D_MN1    , OTH_D_MN2  , DEPOSIT      , BOOK_MAGA  , EMP_INS           ');
                Sql.Add('    , INDI_INS     , D_MONY_SUM , PY_T_SUM     , NETINCOM   , CREDIT_FS         ');
                sql.Add('    , ONWTCH_MN    , TVAC_BON   , RSRCH_ALW    , NT_TEACH_S , FX_EDU_S          ');
                sql.Add('    , TEXT_RSRCH   , PROF_RSRCH , PROF_DENBN   , TVAC_WKALW , SP_C_ALW          ');
                sql.Add('    , SP_P_ALW     , SP_E_ALW   , NORMAL_SAL   , CAREINS_NO , NPEN_GRCD         ');
                sql.Add('    , NPEN_DCSN    , TEACH_NUM  , PY_BNK_CD1   , PY_BOOK_1  , PY_BNK_CD2        ');
                sql.Add('    , PY_BOOK_2    , B_RATE     , EDIT_DT      , EDIT_ID     )                  ');
                Sql.Add('      SELECT                                                                    ');
                sql.Add('    '''+s_PYDT+'''  , ''1''       ,''1''          , ID           , ''N''        ');
                sql.Add('    , JOBTYPE_CD    , NM          , SSN           , JOBTYPE1_CD  , POSRK_CD     ');
                sql.Add('    , NEW_PYSTEP    , OLD_PYSTEP  , CU_DUTY_CD    , COST_UNT_CD  , PYSTEP_DT    ');
                sql.Add('    , IN_HOSPI_DT   , ENTR_CLS_CD , OLD_ID        , RINSU_CP     , RINSU_NO     ');
                sql.Add('    , RET_PEN_CP    , RET_PEN_NO  , PYBON_CLS     , OTH_CLS      , SPSE         ');
                Sql.Add('    , DTAX_SPRT     , SPRT        , ROLD_SPRT     , CRIPPLE      , F_HUSEH      ');
               // sql.Add('    , NO_HOUSE      , DINCME_D    , SPARE_1       , SPARE_2      , DUTY_ALWCD   ');
                sql.Add('    , NO_HOUSE      , DINCME_D    ,             0 ,            0 , DUTY_ALWCD   ');
                sql.Add('    , TECH_ALWCD    , MNTR_ALWCD  , SPEC_ALWCD    , SP_C_ALWCD   , SP_P_ALWCD   ');
                sql.Add('    , SP_E_ALWCD    , AUDT_ALWCD  , SEC_ALWCD     , LDR_ALWCD    , FXMN_ALWCD   ');
                sql.Add('    , DNGR_ALWCD    , DWOO_ALWCD  , PRMT_ALWCD                                  ');
                sql.Add('    , OTH1_ALWCD    , OTH2_ALWCD  , OTH3_ALWCD    , OTH4_ALWCD   , OTH5_ALWCD   ');
                Sql.Add('    , UNFEE_DEDCD   , DON_DEDCD   , LFUND_DEDCD   , ASCN_DEDCD   , HAMSU_DEDCD  ');
                sql.Add('    , PARKI_DEDCD   , BNKLN_DEDCD , TENI_DEDCD    , DOCT_DEDCD   , IMMI_DEDCD   ');
                sql.Add('    , OTH1_DEDCD    , OTH2_DEDCD  , OTH3_DEDCD    , OTH4_DEDCD   , OTH5_DEDCD   ');
                sql.Add('    , MIDDLE_CLS    , HIGH_CLS    , UNIV_FEE      , WK_ABS_CLS                  ');
                sql.Add('    , WK_CUT_CLS    , WK_CUT_FDT  , WK_CUT_TDT                                  ');
                sql.Add('    , WK_SIC_CLS    , WK_SIC_FDT  , WK_SIC_TDT                                  ');
                Sql.Add('    , WK_SUS_CLS    , WK_SUS_FDT  , WK_SUS_TDT                                  ');
                sql.Add('    , WK_EDU_CLS    , WK_EDU_FDT  , WK_EDU_TDT                                  ');
                sql.Add('    , WK_PA_CLS     , WK_PA_FDT   , WK_PA_TDT     , PA_PL_CLS                   ');
                sql.Add('    , WK_SSP_CLS    , WK_SSP_FDT  , WK_SSP_TDT                                  ');
                sql.Add('    , WK_OTH1       , WK_OTH1_FDT , WK_OTH1_TDT                                 ');
                sql.Add('    , WK_OTH2       , WK_OTH3     , OT_HOL_WK     , OT_OVR_TM    , OT_NGT_TM    ');
                Sql.Add('    , OT_NORMAL     , OT_PTM_WTM  , OT_PTM_OTM                                  ');
                sql.Add('    , OT_TM1        , OT_TM2      , OT_TM3        , OT_TM4       , ABS_DAYS     ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                Sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0               ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,     :NOREST_ALW                                                           ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                Sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                Sql.Add('    ,              0,            0,      :PY_T_SUM,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,             0,         0    ');
                sql.Add('    ,              0,            0,              0,    CAREINS_NO, NPEN_GRCD    ');
                sql.Add('    ,      NPEN_DCSN,    TEACH_NUM,     PY_BNK_CD1,     PY_BOOK_1,PY_BNK_CD2    ');
                sql.Add('    ,      PY_BOOK_2,       B_RATE,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID      ');
                Sql.Add('    FROM GBSALBCT                                                               ');
                sql.Add('   WHERE ID    = ''' + AdvColumnGrid1.Cells[ 1, i ] + '''                       ');
                Parameters.ParamByName('EDIT_ID').Value      := s_UserId                                  ;
                Parameters.ParamByName('NOREST_ALW').Value   := StrTOInt(DeleteComma(AdvColumnGrid1.Cells[ 9, i ])) ;
                Parameters.ParamByName('PY_T_SUM').Value     := StrTOInt(DeleteComma(AdvColumnGrid1.Cells[ 9, i ])) ;
                ExecSql;
              End;
             BQuery.Close;
             BQuery.Free;
             ENd
            ELse
             BEgin
                BQuery := TADOQuery.Create(Application);
                BQuery.Connection := GBDMS.ADOConnection1;

                With BQuery Do
                Begin
                Close;
                Sql.Clear;
                sql.Add('  UPDATE  GBMOSALT                                                              ');
                sql.Add('  SET      NOREST_ALW  = :NOREST_ALW1                                           ');
                sql.Add('         , PY_T_SUM    = :PY_T_SUM1                                             ');
                sql.Add('         , EDIT_ID     = :EDIT_ID1                                              ');
                sql.Add('         , EDIT_DT     = CONVERT(CHAR(8),GETDATE(),112)                         ');
                sql.Add('   WHERE ID    = ''' + AdvColumnGrid1.Cells[ 1, i ] + '''                       ');
                sql.Add('   AND   PY_DT = ''' + s_PYDT + '''                                             ');
                Parameters.ParamByName('EDIT_ID1').Value     :=s_UserId                                   ;
                Parameters.ParamByName('NOREST_ALW1').Value  := StrTOInt(DeleteComma(AdvColumnGrid1.Cells[ 9, i ])) ;
                Parameters.ParamByName('PY_T_SUM1').Value     := StrTOInt(DeleteComma(AdvColumnGrid1.Cells[ 9, i ])) ;
                ExecSql;
                End;
             BQuery.Close;
             BQuery.Free;
             ENd;
      AQuery.Close;
      AQuery.Free;
         end;
        end;
       enD;
   END;
 pl_Wait2.Visible := False;
 Screen.Cursor := crDefault;
 showmessage('저장되었습니다!');
End;

procedure TGB2103S.btn_taxClick(Sender: TObject);
var
      i: integer;
 s_PYDT: string;
begin
 s_PYDT := DateToStr2(DTP2.Date) ;

IF MessageDlg( '연차급여가 0원인 사원의 급여는 세금계산 되지 않습니다.' +#13#10+#13#10+
               '세금계산 하시겠습니까?'
               , mtConfirmation, [mbYes, mbNo], 0) = mrYES then
Begin
 pl_Wait2.Visible := True;
 pl_Wait2.Caption :='세금계산중 입니다.' ;
 // sysDelay있어야 pl_Wait2가 보인다.
 sysDelay(1);

  FOR i := 1 to AdvColumnGrid1.RowCount-1 do
   BEGIN
      IF DeleteComma(AdvColumnGrid1.Cells[ 9, i ]) <> '0' THEN
       beGin
       PAY_DT       := s_PYDT ;
       PAY_CD       := '1';
       JOBTYPE1_CD  := AdvColumnGrid1.Cells[ 17, i ]   ;
       ID_CALC      := AdvColumnGrid1.Cells[  1, i ]   ;

       calc_month_tax_ja();

       enD;
   END;
End;
 pl_Wait2.Visible := False;
 Screen.Cursor := crDefault;
 showmessage('계산 완료 되었습니다!');
end;

function TGB2103S.calc_month_tax_ja(): LongInt;
var
   i_sum, fail_cnt: Integer;
   wADOQuery: TADOQuery;
   sSql: String;
   wRc:  Integer;
begin
     Result := 0;
     i_sum  := 0;
     fail_cnt := 0;


     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;

     with wADOQuery do begin
          try
             Sql.Clear;
             Sql.BeginUpdate;
             {*-----------------------------------------------------------------------
             월별급여 TABLE을 읽는다.
             -------------------------------------------------------------------------*}
             Sql.ADD('select  /*+ rule */                                     ');
             Sql.ADD('       A.ID                                          ,  '); //*개인번호             */
             Sql.ADD('       A.JOBTYPE_CD                                  ,  '); //*직종코드             */
             Sql.ADD('       A.JOBTYPE1_CD                                 ,  '); //*대분직종-파트        */
             Sql.ADD('       B.SPSE                                        ,  '); //*배우자               */
             Sql.ADD('       A.SPRT                                        ,  '); //*부양가족세금계산용(2013.09부터 사용)           */
             Sql.ADD('       A.ROLD_SPRT                                   ,  '); //*다자녀세금계산용(2013.09부터 사용)             */
             Sql.ADD('       A.DTAX_SPRT                                   ,  '); //*세공제 부양가족      */
             Sql.ADD('       A.UNFEE_DEDCD                                 ,  ');
             Sql.ADD('       SUM(  B.PYMT_HUND    ) as PYMT_HUND           ,  '); //*본봉100%             */
             Sql.ADD('       SUM(  B.PYMT_BON     ) as PYMT_BON            ,  '); //*본봉                 */
             Sql.ADD('       SUM(  B.DUTY_ALW     ) as DUTY_ALW            ,  '); //*직책수당             */
             Sql.ADD('       SUM(  B.JOB_ALW      ) as JOB_ALW             ,  '); //*직무수당             */
             Sql.ADD('       SUM(  B.TRT_ALW      ) as TRT_ALW             ,  '); //*진료수당             */
             Sql.ADD('       SUM(  B.PRTRT_ALW    ) as PRTRT_ALW           ,  '); //*지정진료수당         */
             Sql.ADD('       SUM(  B.TECH_ALW     ) as TECH_ALW            ,  '); //*기술수당             */
             Sql.ADD('       SUM(  B.JD_ALW       ) as JD_ALW              ,  '); //*기술수당             */
             Sql.ADD('       SUM(  B.MNTR_ALW     ) as MNTR_ALW            ,  '); //*출납수당             */
             Sql.ADD('       SUM(  B.SPEC_ALW     ) as SPEC_ALW            ,  '); //*별정수당             */
             Sql.ADD('       SUM(  B.AUDT_ALW     ) as AUDT_ALW            ,  '); //*감사수당             */
             Sql.ADD('       SUM(  B.SEC_ALW      ) as SEC_ALW             ,  '); //*비서수당             */
             Sql.ADD('       SUM(  B.LDR_ALW      ) as LDR_ALW             ,  '); //*반장수당             */
             Sql.ADD('       SUM(  B.FXMN_ALW     ) as FXMN_ALW            ,  '); //*정액수당             */
             Sql.ADD('       SUM(  B.LTERM_ALW    ) as LTERM_ALW           ,  '); //*장기근속수당         */
             Sql.ADD('       SUM(  B.LVSPRT_ALW   ) as LVSPRT_ALW          ,  '); //*가계보조수당         */
             Sql.ADD('       SUM(  B.MEAL_SPRT_M  ) as MEAL_SPRT_M         ,  '); //*급식보조비           */
             Sql.ADD('       SUM(  B.TRAF_SPRT_M  ) as TRAF_SPRT_M         ,  '); //*교통보조비           */
             Sql.ADD('       SUM(  B.FAMLY_ALW    ) as FAMLY_ALW           ,  '); //*가족수당             */
             Sql.ADD('       SUM(  B.DNGR_ALW     ) as DNGR_ALW            ,  '); //*위험수당             */
             Sql.ADD('       SUM(  B.DWOO_ALW     ) as DWOO_ALW            ,  '); //*대우수당             */
             Sql.ADD('       SUM(  B.OTH1_ALW     ) as OTH1_ALW            ,  '); //*기타수당1            */
             Sql.ADD('       SUM(  B.OTH2_ALW     ) as OTH2_ALW            ,  '); //*기타수당2            */
             Sql.ADD('       SUM(  B.OTH3_ALW     ) as OTH3_ALW            ,  '); //*기타수당3            */
             Sql.ADD('       SUM(  B.OTH4_ALW     ) as OTH4_ALW            ,  '); //*기타수당4            */
             Sql.ADD('       SUM(  B.OTH5_ALW     ) as OTH5_ALW            ,  '); //*기타수당5            */
             Sql.ADD('       SUM(  B.BNS_ALW      ) as BNS_ALW             ,  '); //*기타수당5            */          
             Sql.ADD('       SUM(  B.SDAY_ALW     ) as SDAY_ALW            ,  '); //*장애인의날행사지원수당*/
             Sql.ADD('       SUM(  B.OTHER_PY1    ) as OTHER_PY1           ,  '); //*기타지급1            */
             Sql.ADD('       SUM(  B.OTHER_PY2    ) as OTHER_PY2           ,  '); //*기타지급2            */
             Sql.ADD('       SUM(  B.TEEN_FEE     ) as TEEN_FEE            ,  '); //*중고학자금           */
             Sql.ADD('       SUM(  B.UNIV_SPRT    ) as UNIV_SPRT           ,  '); //*대학학비보조         */
             Sql.ADD('       SUM(  B.PRMT_ALW     ) as PRMT_ALW            ,  '); //*업무보조비           */
             Sql.ADD('       SUM(  B.HOLI_ALW     ) as HOLI_ALW            ,  '); //*휴일근무수당         */
             Sql.ADD('       SUM(  B.OT_ALW       ) as OT_ALW              ,  '); //*시간외수당           */
             Sql.ADD('       SUM(  B.NGT_ALW      ) as NGT_ALW             ,  '); //*야간근무수당         */
             Sql.ADD('       SUM(  B.NNGT_ALW     ) as NNGT_ALW            ,  '); //*통상야근수당         */
             Sql.ADD('       SUM(  B.PTM_PTMPY    ) as PTM_PTMPY           ,  '); //*시간제시간급         */
             Sql.ADD('       SUM(  B.PTM_OTPY     ) as PTM_OTPY            ,  '); //*시간제ＯＴ수당       */
             Sql.ADD('       SUM(  B.BNS          ) as BNS                 ,  '); //*상여금               */
             Sql.ADD('       SUM(  B.SPC_BNS      ) as SPC_BNS             ,  '); //*특별상여금           */
             Sql.ADD('       SUM(  B.PTRAIN_MN    ) as PTRAIN_MN           ,  '); //*체력단련비           */
             Sql.ADD('       SUM(  B.ATT_ALW      ) as ATT_ALW             ,  '); //*정근수당             */
             Sql.ADD('       SUM(  B.INCNTIV      ) as INCNTIV             ,  '); //*성과급               */
             Sql.ADD('       SUM(  B.NOREST_ALW   ) as NOREST_ALW          ,  '); //*연월차수당           */
             Sql.ADD('       SUM(  B.PY_GATAX     ) as PY_GATAX            ,  '); //*급여갑근세           */
             Sql.ADD('       SUM(  B.PY_TAX_D     ) as PY_TAX_D            ,  '); //*급여세액공제         */
             Sql.ADD('       SUM(  B.PY_FUND_MN   ) as PY_FUND_MN          ,  '); //*급여기금출연금       */
             Sql.ADD('       SUM(  B.PY_GATAX_C   ) as PY_GATAX_C          ,  '); //*갑근세징수액         */
             Sql.ADD('       SUM(  B.PY_RES_TAX   ) as PY_RES_TAX          ,  '); //*급여주민세           */
             Sql.ADD('       SUM(  B.BNS_GATAX    ) as BNS_GATAX           ,  '); //*상여갑근세           */
             Sql.ADD('       SUM(  B.BNS_TAX_D    ) as BNS_TAX_D           ,  '); //*상여세액공제         */
             Sql.ADD('       SUM(  B.BNS_FUND_MN  ) as BNS_FUND_MN         ,  '); //*상여기금출연         */
             Sql.ADD('       SUM(  B.BNS_GATAX_C  ) as BNS_GATAX_C         ,  '); //*상여갑근세징수       */
             Sql.ADD('       SUM(  B.BNS_RES_TAX  ) as BNS_RES_TAX         ,  '); //*상여주민세           */
             Sql.ADD('       SUM(  B.JAEH_SVG     ) as JAEH_SVG            ,  '); //*재형저축             */
             Sql.ADD('       SUM(  B.WKER_SVG     ) as WKER_SVG            ,  '); //*근로자장기저축       */
             Sql.ADD('       SUM(  B.RURAL_TAX    ) as RURAL_TAX           ,  '); //*농어촌특별세         */
             Sql.ADD('       SUM(  B.EXEMPT       ) as EXEMPT              ,  '); //*비과세               */
             Sql.ADD('       SUM(  B.TEACH_MN     ) as TEACH_MN            ,  '); //*교원공제금           */
             Sql.ADD('       SUM(  B.TEACH_LND    ) as TEACH_LND           ,  '); //*교원공제대출         */
             Sql.ADD('       SUM(  B.NPEN_MONY    ) as NPEN_MONY           ,  '); //*국민연금             */
             Sql.ADD('       SUM(  B.CAREINS_MN   ) as CAREINS_MN          ,  '); //*의료보험료           */
             
             Sql.ADD('       SUM(  B.SPARE_1      ) as SPARE_1             ,  '); //*장기요양보험         */
             Sql.ADD('       SUM(  B.SPARE_2      ) as SPARE_2             ,  '); //*의료보험             */
             
             Sql.ADD('       SUM(  B.WFARE_ALW    ) as WFARE_ALW           ,  '); //*의료보험             */
             
             Sql.ADD('       SUM(  B.VILBNK_RPY   ) as VILBNK_RPY          ,  '); //*마을금고상환         */
             Sql.ADD('       SUM(  B.UNFEE_DED    ) as UNFEE_DED           ,  '); //*노조회비             */
             Sql.ADD('       SUM(  B.DON_DED      ) as DON_DED             ,  '); //*기숙사비             */
             Sql.ADD('       SUM(  B.LFUND_DED    ) as LFUND_DED           ,  '); //*장기발전기금         */
             Sql.ADD('       SUM(  B.ASCN_DED     ) as ASCN_DED            ,  '); //*간호협회비           */
             Sql.ADD('       SUM(  B.HAMSU_DED    ) as HAMSU_DED           ,  '); //*함수회비             */
             Sql.ADD('       SUM(  B.PARKI_DED    ) as PARKI_DED           ,  '); //*주차요금             */
             Sql.ADD('       SUM(  B.BNKLN_DED    ) as BNKLN_DED           ,  '); //*은행대출상환         */
             Sql.ADD('       SUM(  B.DONAT_MONY   ) as DONAT_MONY          ,  '); //*기부금               */
             Sql.ADD('       SUM(  B.OTH_TENNIS   ) as OTH_TENNIS          ,  '); //*기타테니스           */
             Sql.ADD('       SUM(  B.OTH_DR       ) as OTH_DR              ,  '); //*기타의국             */
             Sql.ADD('       SUM(  B.OTH_INLAB    ) as OTH_INLAB           ,  '); //*기타내과임상         */
             Sql.ADD('       SUM(  B.OTH_D_MN1    ) as OTH_D_MN1           ,  '); //*기타공제금액1        */
             Sql.ADD('       SUM(  B.OTH_D_MN2    ) as OTH_D_MN2           ,  '); //*기타공제금액2        */
             Sql.ADD('       SUM(  B.OTH_WFARE    ) as OTH_WFARE           ,  '); //*선택적복지초과금액   */
             Sql.ADD('       SUM(  B.DEPOSIT      ) as DEPOSIT             ,  '); //*정산예치금           */
             Sql.ADD('       SUM(  B.BOOK_MAGA    ) as BOOK_MAGA           ,  '); //*도서잡지대           */
             Sql.ADD('       SUM(  B.EMP_INS      ) as EMP_INS             ,  '); //*고용보험             */
             Sql.ADD('       SUM(  B.INDI_INS     ) as INDI_INS            ,  '); //*산재보험             */
             Sql.ADD('       SUM(  B.D_MONY_SUM   ) as D_MONY_SUM          ,  '); //*공제액계             */
             Sql.ADD('       SUM(  B.PY_T_SUM     ) as PY_T_SUM            ,  '); //*급여총액             */
             Sql.ADD('       SUM(  B.NETINCOM     ) as NETINCOM            ,  '); //*실수령액             */
             Sql.ADD('       SUM(  B.CREDIT_FS    ) as CREDIT_FS           ,  '); //*채권가압류           */
             Sql.ADD('       SUM(  B.ONWTCH_MN    ) as ONWTCH_MN           ,  '); //*당직비               */
             Sql.ADD('       SUM(  B.TVAC_BON     ) as TVAC_BON            ,  '); //*명절휴가비           */
             Sql.ADD('       SUM(  B.STVAC_BON    ) as STVAC_BON           ,  '); //*여름휴가비           */
             Sql.ADD('       SUM(  B.RSRCH_ALW    ) as RSRCH_ALW           ,  '); //*연구보조비           */
             Sql.ADD('       SUM(  B.NT_TEACH_S   ) as NT_TEACH_S          ,  '); //*국고교원보조         */
             Sql.ADD('       SUM(  B.FX_EDU_S     ) as FX_EDU_S            ,  '); //*정액교육지원비       */
             Sql.ADD('       SUM(  B.TEXT_RSRCH   ) as TEXT_RSRCH          ,  '); //*교재연구비           */
             Sql.ADD('       SUM(  B.PROF_RSRCH   ) as PROF_RSRCH          ,  '); //*교수직연구비         */
             Sql.ADD('       SUM(  B.PROF_DENBN   ) as PROF_DENBN          ,  '); //*교수직치과성과급     */
             Sql.ADD('       SUM(  B.TVAC_WKALW   ) as TVAC_WKALW          ,  '); //*명절근무수당         */
             Sql.ADD('       SUM(  B.SP_C_ALW     ) as SP_C_ALW            ,  '); //*별정직책수당         */
             Sql.ADD('       SUM(  B.SP_P_ALW     ) as SP_P_ALW            ,  '); //*별정업무보조수당     */
             Sql.ADD('       SUM(  B.SP_E_ALW     ) as SP_E_ALW            ,  '); //*별정전문직수당       */
             Sql.ADD('       SUM(  B.COO_TRT_ALW  ) as COO_TRT_ALW         ,  '); //*별정전문직수당       */
             Sql.ADD('       SUM(  B.NORMAL_SAL   ) as NORMAL_SAL,            '); //*통상임금             */
             Sql.ADD('       SUM(  B.UNFEE_MN     ) as UNFEE_MN,              '); //*통상임금             */
             Sql.ADD('       SUM(  B.IM_DANG_ALW  ) as IM_DANG_ALW,           '); //*통상임금             */
             Sql.ADD('       SUM(  B.NPEN_DCSN    ) as NPEN_DCSN,             '); //*통상임금             */
             Sql.ADD('       SUM(  B.CON_TRT_ALW  ) as CON_TRT_ALW,           ');
             Sql.ADD('       SUM(  B.HEALTH_ALW   ) as HEALTH_ALW,            '); //*보육수당             */
             Sql.ADD('       SUM(  B.EM_DANG_ALW  ) as EM_DANG_ALW            '); //*통상임금             */
             Sql.ADD(' from  GBSALBCT A, GBMOSALT B                           ');
             Sql.ADD('where  B.PY_DT    LIKE ''' + Trim(PAY_DT) + '''         ');
             Sql.ADD('  and  B.PY_CD       = ''' + PAY_CD + '''               ');
             Sql.ADD('  and  B.HOSPI_CLS   = ''1''                            ');
             Sql.ADD('  and  B.JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''          ');
             
             if Trim(ID_CALC) <> '' then begin
                 Sql.ADD('  and  B.ID = ISNULL( LTRIM(RTRIM(''' + ID_CALC + ''')), B.ID )       ');
             end;

             Sql.ADD('  and  ISNULL( LTRIM(RTRIM(B.END_CLS)), ''N'' ) != ''Y''       ');
             //* 마감처리되지 않은 DATA들만 계산 */
             Sql.ADD('  and  A.ID = B.ID                        ');
             Sql.ADD('group by                                              ');
             Sql.ADD('       A.ID                                        ,  '); //*개인번호             */
             Sql.ADD('       A.JOBTYPE_CD                                ,  '); //*직종코드             */
             Sql.ADD('       A.JOBTYPE1_CD                               ,  '); //*대분직종-파트        */
             Sql.ADD('       B.SPSE                                      ,  '); //*배우자               */
             Sql.ADD('       A.SPRT                                      ,  '); //*부양가족세금계산용(2013.09부터 사용)           */
             Sql.ADD('       A.ROLD_SPRT                                 ,  '); //*다자녀세금계산용(2013.09부터 사용)             */
             Sql.ADD('       A.DTAX_SPRT                                 ,  '); //*세공제 부양가족      */
             Sql.ADD('       A.UNFEE_DEDCD                                  ');


             Sql.EndUpdate;
             Open;
          except on E: Exception do begin
                    wADOQuery.Destroy;
                    ShowMessage('cursor taxmas error' + #13#10 + '[' + E.Message + ']');
                    Exit;
                 end;
          end;

          First;

          while not Eof do begin

                //* 급여계산에 사용되는 변수를 모두지운다. */
                clear_all_variables();

                tsa_ID          := FieldByName('ID').AsString;           //*P     개인번호       */
                tsa_JOBTYPE_CD  := FieldByName('JOBTYPE_CD').AsString;   //*직종코드             */
                tsa_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString;  //*대분직종-파트        */
                tsa_SPSE        := FieldByName('SPSE').AsString;         //*배우자               */
                tsa_SPRT        := FieldByName('SPRT').AsInteger;        //*부양가족세금계산용(2013.09부터 사용) */
                tsa_ROLD_SPRT   := FieldByName('ROLD_SPRT').AsInteger;   //*다자녀세금계산용(2013.09부터 사용)   */
                tsa_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString;  //*배우자               */
                tsa_DTAX_SPRT   := FieldByName('DTAX_SPRT').AsInteger;   //*세공제 부양가족      */
                tmo_PYMT_HUND   := FieldByName('PYMT_HUND').AsInteger;   //*본봉100%             */
                tmo_PYMT_BON    := FieldByName('PYMT_BON').AsInteger;    //*본봉                 */
                tmo_DUTY_ALW    := FieldByName('DUTY_ALW').AsInteger;    //*직책수당             */
                tmo_JOB_ALW     := FieldByName('JOB_ALW').AsInteger;     //*직무수당             */
                tmo_TRT_ALW     := FieldByName('TRT_ALW').AsInteger;     //*진료수당             */
                tmo_PRTRT_ALW   := FieldByName('PRTRT_ALW').AsInteger;   //*지정진료수당         */
                tmo_TECH_ALW    := FieldByName('TECH_ALW').AsInteger;    //*기술수당             */
                tmo_JD_ALW      := FieldByName('JD_ALW').AsInteger;      //*기술수당             */
                tmo_MNTR_ALW    := FieldByName('MNTR_ALW').AsInteger;    //*출납수당             */
                tmo_SPEC_ALW    := FieldByName('SPEC_ALW').AsInteger;    //*별정수당             */
                tmo_AUDT_ALW    := FieldByName('AUDT_ALW').AsInteger;    //*감사수당             */
                tmo_SEC_ALW     := FieldByName('SEC_ALW').AsInteger;     //*비서수당             */
                tmo_LDR_ALW     := FieldByName('LDR_ALW').AsInteger;     //*반장수당             */
                tmo_FXMN_ALW    := FieldByName('FXMN_ALW').AsInteger;    //*정액수당             */
                tmo_LTERM_ALW   := FieldByName('LTERM_ALW').AsInteger;   //*장기근속수당         */
                tmo_LVSPRT_ALW  := FieldByName('LVSPRT_ALW').AsInteger;  //*가계보조수당         */
                tmo_MEAL_SPRT_M := FieldByName('MEAL_SPRT_M').AsInteger; //*급식보조비           */
                tmo_TRAF_SPRT_M := FieldByName('TRAF_SPRT_M').AsInteger; //*교통보조비           */
                tmo_FAMLY_ALW   := FieldByName('FAMLY_ALW').AsInteger;   //*가족수당             */
                tmo_DNGR_ALW    := FieldByName('DNGR_ALW').AsInteger;    //*위험수당             */
                tmo_DWOO_ALW    := FieldByName('DWOO_ALW').AsInteger;    //*대우수당             */
                tmo_OTH1_ALW    := FieldByName('OTH1_ALW').AsInteger;    //*기타수당1            */
                tmo_OTH2_ALW    := FieldByName('OTH2_ALW').AsInteger;    //*기타수당2            */
                tmo_OTH3_ALW    := FieldByName('OTH3_ALW').AsInteger;    //*기타수당3            */
                tmo_OTH4_ALW    := FieldByName('OTH4_ALW').AsInteger;    //*기타수당4            */
                tmo_OTH5_ALW    := FieldByName('OTH5_ALW').AsInteger;    //*장애인근로수당       */
                tmo_BNS_ALW     := FieldByName('BNS_ALW').AsInteger;     //*상여수당       */
                tmo_SDAY_ALW    := FieldByName('SDAY_ALW').AsInteger;    //*장애인의날 행사지원수당       */
                tmo_OTHER_PY1   := FieldByName('OTHER_PY1').AsInteger;   //*기타지급1            */
                tmo_OTHER_PY2   := FieldByName('OTHER_PY2').AsInteger;   //*기타지급2            */
                tmo_TEEN_FEE    := FieldByName('TEEN_FEE').AsInteger;    //*중고학자금           */
                tmo_UNIV_SPRT   := FieldByName('UNIV_SPRT').AsInteger;   //*대학학비보조         */
                tmo_PRMT_ALW    := FieldByName('PRMT_ALW').AsInteger;    //*업무보조비           */
                tmo_HOLI_ALW    := FieldByName('HOLI_ALW').AsInteger;    //*휴일근무수당         */
                tmo_OT_ALW      := FieldByName('OT_ALW').AsInteger;      //*시간외수당           */
                tmo_NGT_ALW     := FieldByName('NGT_ALW').AsInteger;     //*야간근무수당         */
                tmo_NNGT_ALW    := FieldByName('NNGT_ALW').AsInteger;    //*통상야근수당         */
                tmo_PTM_PTMPY   := FieldByName('PTM_PTMPY').AsInteger;   //*시간제시간급         */
                tmo_PTM_OTPY    := FieldByName('PTM_OTPY').AsInteger;    //*시간제ＯＴ수당       */
                tmo_BNS         := FieldByName('BNS').AsInteger;         //*상여금               */
                tmo_SPC_BNS     := FieldByName('SPC_BNS').AsInteger;     //*특별상여금           */
                tmo_PTRAIN_MN   := FieldByName('PTRAIN_MN').AsInteger;   //*체력단련비           */
                tmo_ATT_ALW     := FieldByName('ATT_ALW').AsInteger;     //*정근수당             */
                tmo_INCNTIV     := FieldByName('INCNTIV').AsInteger;     //*성과급               */
                tmo_NOREST_ALW  := FieldByName('NOREST_ALW').AsInteger;  //*연월차수당           */
                tmo_PY_GATAX    := FieldByName('PY_GATAX').AsInteger;    //*급여갑근세           */
                tmo_PY_TAX_D    := FieldByName('PY_TAX_D').AsInteger;    //*급여세액공제         */
                tmo_PY_FUND_MN  := FieldByName('PY_FUND_MN').AsInteger;  //*급여기금출연금       */
                tmo_PY_GATAX_C  := FieldByName('PY_GATAX_C').AsInteger;  //*갑근세징수액         */
                tmo_PY_RES_TAX  := FieldByName('PY_RES_TAX').AsInteger;  //*급여주민세           */
                tmo_BNS_GATAX   := FieldByName('BNS_GATAX').AsInteger;   //*상여갑근세           */
                tmo_BNS_TAX_D   := FieldByName('BNS_TAX_D').AsInteger;   //*상여세액공제         */
                tmo_BNS_FUND_MN := FieldByName('BNS_FUND_MN').AsInteger; //*상여기금출연         */
                tmo_BNS_GATAX_C := FieldByName('BNS_GATAX_C').AsInteger; //*상여갑근세징수       */
                tmo_BNS_RES_TAX := FieldByName('BNS_RES_TAX').AsInteger; //*상여주민세           */
                tmo_JAEH_SVG    := FieldByName('JAEH_SVG').AsInteger;    //*재형저축             */
                tmo_WKER_SVG    := FieldByName('WKER_SVG').AsInteger;    //*근로자장기저축       */
                tmo_RURAL_TAX   := FieldByName('RURAL_TAX').AsInteger;   //*농어촌특별세         */
                tmo_EXEMPT      := FieldByName('EXEMPT').AsInteger;      //*비과세               */
                tmo_TEACH_MN    := FieldByName('TEACH_MN').AsInteger;    //*교원공제금           */
                tmo_TEACH_LND   := FieldByName('TEACH_LND').AsInteger;   //*교원공제대출         */
                tmo_NPEN_MONY   := FieldByName('NPEN_MONY').AsInteger;   //*국민연금             */
                tmo_CAREINS_MN  := FieldByName('CAREINS_MN').AsInteger;  //*의료보험료           */
                
                tmo_SPARE_1     := FieldByName('SPARE_1').AsInteger;  //*장기요양보험         */
                tmo_SPARE_2     := FieldByName('SPARE_2').AsInteger;  //*의료보험료           */
                
                tmo_WFARE_ALW   := FieldByName('WFARE_ALW').AsInteger;  //*선택적복지           */
                
                tmo_VILBNK_RPY  := FieldByName('VILBNK_RPY').AsInteger;  //*마을금고상환         */
                tmo_UNFEE_DED   := FieldByName('UNFEE_DED').AsInteger;   //*노조회비             */
                tmo_DON_DED     := FieldByName('DON_DED').AsInteger;     //*기숙사비             */
                tmo_LFUND_DED   := FieldByName('LFUND_DED').AsInteger;   //*장기발전기금         */
                tmo_ASCN_DED    := FieldByName('ASCN_DED').AsInteger;    //*간호협회비           */
                tmo_HAMSU_DED   := FieldByName('HAMSU_DED').AsInteger;   //*함수회비             */
                tmo_PARKI_DED   := FieldByName('PARKI_DED').AsInteger;   //*주차요금             */
                tmo_BNKLN_DED   := FieldByName('BNKLN_DED').AsInteger;   //*은행대출상환         */
                tmo_DONAT_MONY  := FieldByName('DONAT_MONY').AsInteger;  //*기부금               */
                tmo_OTH_TENNIS  := FieldByName('OTH_TENNIS').AsInteger;  //*기타테니스           */
                tmo_OTH_DR      := FieldByName('OTH_DR').AsInteger;      //*기타의국             */
                tmo_OTH_INLAB   := FieldByName('OTH_INLAB').AsInteger;   //*기타내과임상         */
                tmo_OTH_D_MN1   := FieldByName('OTH_D_MN1').AsInteger;   //*기타공제금액1        */
                tmo_OTH_D_MN2   := FieldByName('OTH_D_MN2').AsInteger;   //*기타공제금액2        */
                tmo_OTH_WFARE   := FieldByName('OTH_WFARE').AsInteger;   //*선택적복지초과수당   */
                tmo_DEPOSIT     := FieldByName('DEPOSIT').AsInteger;     //*정산예치금           */
                tmo_BOOK_MAGA   := FieldByName('BOOK_MAGA').AsInteger;   //*도서잡지대           */
                tmo_EMP_INS     := FieldByName('EMP_INS').AsInteger;     //*고용보험             */
                tmo_INDI_INS    := FieldByName('INDI_INS').AsInteger;    //*산재보험             */
                tmo_D_MONY_SUM  := FieldByName('D_MONY_SUM').AsInteger;  //*공제액계             */
                tmo_PY_T_SUM    := FieldByName('PY_T_SUM').AsInteger;    //*급여총액             */
                tmo_NETINCOM    := FieldByName('NETINCOM').AsInteger;    //*실수령액             */
                tmo_CREDIT_FS   := FieldByName('CREDIT_FS').AsInteger;   //*채권가압류           */
                tmo_ONWTCH_MN   := FieldByName('ONWTCH_MN').AsInteger;   //*당직비               */
                tmo_TVAC_BON    := FieldByName('TVAC_BON').AsInteger;    //*명절휴가비           */
                tmo_STVAC_BON   := FieldByName('STVAC_BON').AsInteger;   //*여름휴가비           */
                tmo_RSRCH_ALW   := FieldByName('RSRCH_ALW').AsInteger;   //*연구보조비           */
                tmo_NT_TEACH_S  := FieldByName('NT_TEACH_S').AsInteger;  //*국고교원보조         */
                tmo_FX_EDU_S    := FieldByName('FX_EDU_S').AsInteger;    //*정액교육지원비       */
                tmo_TEXT_RSRCH  := FieldByName('TEXT_RSRCH').AsInteger;  //*교재연구비           */
                tmo_PROF_RSRCH  := FieldByName('PROF_RSRCH').AsInteger;  //*교수직연구비         */
                tmo_PROF_DENBN  := FieldByName('PROF_DENBN').AsInteger;  //*교수직치과성과급     */
                tmo_TVAC_WKALW  := FieldByName('TVAC_WKALW').AsInteger;  //*명절근무수당         */
                tmo_SP_C_ALW    := FieldByName('SP_C_ALW').AsInteger;    //*별정직책수당         */
                tmo_SP_P_ALW    := FieldByName('SP_P_ALW').AsInteger;    //*별정업무보조수당     */
                tmo_SP_E_ALW    := FieldByName('SP_E_ALW').AsInteger;    //*별정전문직수당       */
                tmo_NORMAL_SAL  := FieldByName('NORMAL_SAL').AsInteger;  //*통상임금             */
                tmo_UNFEE_MN    := FieldByName('UNFEE_MN').AsInteger;    //*통상임금             */
                tmo_COO_TRT_ALW := FieldByName('COO_TRT_ALW').AsInteger; //*통상임금             */
                tmo_IM_DANG_ALW := FieldByName('IM_DANG_ALW').AsInteger; //*통상임금             */
                tmo_NPEN_DCSN   := FieldByName('NPEN_DCSN').AsInteger;   //*통상임금             */
                tmo_EM_DANG_ALW := FieldByName('EM_DANG_ALW').AsInteger; //*통상임금             */
                tmo_CON_TRT_ALW := FieldByName('CON_TRT_ALW').AsInteger; //*통상임금             */
                tmo_HEALTH_ALW  := FieldByName('HEALTH_ALW').AsInteger;  //*보육수당             */


                fn_calc_tax_ja(); //* 세금 계산                        */
                fn_update_tax() ;

                Next;
          end;
     end;

     wADOQuery.Destroy;
     Result := fail_cnt;
end;

procedure TGB2103S.fn_calc_tax_ja();
var
   i_yp,
   i_gn,
   i_gwapyo,
   i_gigum,
   i_bulamt: Integer;
begin
     i_yp     := 0;     // 연봉
     i_gn     := 0;
     i_gwapyo := 0;
     i_gigum  := 0;
     i_bulamt := 0;

     i_NTMP_TOTBONG := 0;
     i_NTMP1        := 0;
     i_NTMP2        := 0;

     i_NTMP_TOTBONG := (tmo_PY_T_SUM) -             // 급여총액 -
                       (tmo_BNS       +             // 상여금
                        tmo_SPC_BNS   +             // 특별상여
                        tmo_TVAC_BON  +             // 명절휴가비
                        tmo_STVAC_BON +             // 여름휴가비
                        tmo_INCNTIV   +             // 성과금

                        //tmo_NOREST_ALW +            // 연월차수당
                        tmo_WFARE_ALW  +            // 선택적복지수당

                        tmo_PTRAIN_MN);             // 체력단련비

     i_NTMP_TOTBONG := (tmo_PY_T_SUM);             // 체력단련비


     {**************************************************************************
      ------  급여세금부분 계산  -----------------------------------------------
      **************************************************************************}

       tmo_PY_GATAX   := fn_calc_tax_201309();

     tmo_PY_GATAX_C := cut_10(tmo_PY_GATAX);

     //*------- 급여주민세 ----------*/
     tmo_PY_RES_TAX := cut_10(Trunc(tmo_PY_GATAX_C * 0.1)); //버림으로 20050108 신정선


     {*--------------------------------------------------------------------*
      * 상여세금 계산 여부 체크                                            *
      *--------------------------------------------------------------------*}

     tmo_BNS_GATAX_C := 0;
     tmo_BNS_RES_TAX := 0;
     tmo_BNS_TAX_D   := 0;



     ///갑근세와 주민세가 마이너스인경우 0으로 처리
     if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) < 0 then begin
        tmo_PY_GATAX_C := 0;
        tmo_BNS_GATAX_C := 0;
     end;

     if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) < 0 then begin
        tmo_PY_RES_TAX := 0;
        tmo_BNS_RES_TAX := 0;
     end;


     tmo_EMP_INS    := fn_get_emp_ja();      // 고용보험료계산


     //*------- 실수령액＝급여총액－공제액계 ----------*/
     tmo_D_MONY_SUM := (tmo_PY_FUND_MN  +      //*급여기금출연금*/
                        tmo_BNS_FUND_MN +      //*상여기금출연*/
                        tmo_NPEN_MONY +        //*국민연금*/
                        tmo_SPARE_1 +          //장기요양보험
                        tmo_SPARE_2 +          //의료보험
                        tmo_OTH_D_MN1 +        //*기타공제금액1*/
                        tmo_EMP_INS +          //*고용보험*/
                        tmo_INDI_INS +         //*산재보험*/
                        tmo_RETCOM_ALW +
                        tmo_CON_TRT_ALW +      // 일괄공제  2006-09-22 추가
                        tmo_RETCOM_D_MN +      //연말정산결정세액
                        tmo_WFARE_ALW +
                        tmo_OTH_WFARE );

     if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) > 0 then begin
        tmo_D_MONY_SUM := tmo_D_MONY_SUM + tmo_PY_GATAX_C + tmo_BNS_GATAX_C;
     end;

     if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) > 0 then begin
        tmo_D_MONY_SUM := tmo_D_MONY_SUM + tmo_PY_RES_TAX + tmo_BNS_RES_TAX;
     end;

     //*실수령액 구하기*/
     tmo_NETINCOM := (tmo_PY_T_SUM - tmo_D_MONY_SUM);
end;

function TGB2103S.fn_calc_tax_201309(): Integer;
var
    i_yp, i_gn, i_gwapyo, i_gigum, i_bulamt, i_EXEMPT: Integer;
    i_GANSO_SUM, i_GANSO_CHOSUM : longint  ;
    i_GANSO_IN  : Integer  ;
    rQuery: TADOQuery;
begin
    i_yp := 0;
    i_gn := 0;
    i_gwapyo := 0;
    i_gigum  := 0;
    i_bulamt := 0;

    i_GANSO_SUM :=0 ;   //*월급여액 */
    i_GANSO_IN  :=0 ;   //*공제인원수 */
    i_GANSO_CHOSUM := 0 ; //*세액계산을 위한 월급여액(천만원이상이면 천만원으로 산정)*/
    i_EXEMPT       := 0 ; //*비과세

    i_NTMP_TOTBONG := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;
//2012.09.14 간이세액 테이블(GBTAXGASE)에서 해당 소득세를 갖고오는 로직 -start
     //1.월급여액  =급여총액 -비과세-(중고학비+ 대학학비)
     i_GANSO_SUM := tmo_PY_T_SUM  - tmo_EXEMPT - ( tmo_TEEN_FEE +  tmo_UNIV_SPRT) ;

     //2.월급여액이 천만원 넘는경우 차액 산출
      if i_GANSO_SUM > 10000000 then
       begin
       i_GANSO_CHOSUM := 10000000 ;
       end
      else
       begin
       i_GANSO_CHOSUM := i_GANSO_SUM ;
       end ;

     //3.공제대상 인원수 산출
     if (tsa_ROLD_SPRT >= 2 ) then //*다자녀 공제 (20세미만 자녀가 2명 이상이면) */
      begin
                    //전체공제인원수 + (다자녀공제인원수-1)
      i_GANSO_IN := tsa_SPRT +( tsa_ROLD_SPRT-1) ;
      end
     else
      begin
      i_GANSO_IN := tsa_SPRT  ;
      end ;

     //4.간이세액표에 의한 세액 계산
     // 4-1: 공제대상인원이 1명에서 11명까지는 GBTAXGASE에 있는 값을 사용하고
     // 4-2:  11명 이상인경우 = 공제대상 11명 세액 -((공제대상 10명 세액 - 공제대상 11명 세액) X (11명초과하는 가족수) )
        rQuery :=  TADOQuery.Create(Application);
        rQuery.Connection := GBDMS.ADOConnection1;
        With rQuery Do Begin
            Close;
            SQL.Clear;
            SQl.Add(' SELECT CASE WHEN   ' + IntToStr(i_GANSO_IN) + ' = 1 THEN    FM1        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 2 THEN    FM2        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 3 THEN    FM3        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 4 THEN    FM4        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 5 THEN    FM5        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 6 THEN    FM6        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 7 THEN    FM7        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 8 THEN    FM8        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 9 THEN    FM9        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' =10 THEN   FM10        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' =11 THEN   FM11        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + '>=12 THEN               ');
            SQl.Add('     ( FM11 -((FM10 -FM11) * ((' + IntToStr(i_GANSO_IN) + ' -11) ))) END');
            SQl.Add('  FROM GBTAXGASE                                                        ');
            SQl.Add(' WHERE  FROMDATE <='''+ PAY_DT+'''                                      ');
            Sql.Add('   AND  YR_FMONY <= ' + IntToStr(i_GANSO_CHOSUM) + '                    ');
            Sql.Add('   AND  YR_TMONY >  ' + IntToStr(i_GANSO_CHOSUM) + '                    ');
            Sql.Add('ORDER BY FROMDATE DESC      ');
            OPEN ;
             If rQuery.RecordCount > 0 Then
              Begin
              tmo_PY_GATAX_C     :=Fields[0].AsInteger;
              tmo_BNS_GATAX_C    := 0 ;
              tmo_BNS_RES_TAX    := 0 ;
              End
             Else
              begin
              tmo_PY_GATAX_C  := 0;
              tmo_BNS_GATAX_C := 0;
              tmo_PY_RES_TAX  := 0;
              tmo_BNS_RES_TAX := 0;
              end
          End;
        rQuery.Destroy;

   //5.  천만원(10,000,000) 초과 한 경우
   //5-1. 천만원초과 천사백만원 이하  (10,000,000 초과  14,000,000이하)
   //     (10,000,000원인 경우의 해당 세액) + (10,000,000원을 초과하는 금액 중 98%를 곱한 금액의 35% 상당액) + 25,000원
   //5-2. 천사백만원초과 이천팔백만원 이하  (14,000,000 초과  28,000,000이하)
   //     (10,000,000원인 경우의 해당 세액) + (1,397,000원) + (10,000,000원을 초과하는 금액 중 98%를 곱한 금액의 38% 상당액)
   //5-2. 이천팔백만원 초과  (28,000,000초과)
   //     (10,000,000원인 경우의 해당세액) + (6,610,600원) + (28,000,000원을 초과하는 금액 중 98%를 곱한 금액의 40% 상당액)
   //2023.09.26 update

         //5-1.
      if  (i_GANSO_SUM > 10000000) and (i_GANSO_SUM <= 14000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 25000 + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35)   ;
       end
      else if  (i_GANSO_SUM > 14000000) and (i_GANSO_SUM <= 28000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1397000 + Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) ;
       end
      else if  (i_GANSO_SUM > 28000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 6610600 + Trunc(((i_GANSO_SUM -28000000) * 0.98) * 0.40) ;
       end
      else
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C ;
       end;

   //6.주민세를 구한다. 소득세의 10%
    //   tmo_PY_RES_TAX     := cut_10(Trunc(tmo_PY_GATAX_C * 0.1));
   //7.소득세를 원단위 절사해준다.
       tmo_PY_GATAX_C      := cut_10(tmo_PY_GATAX_C);

//2013.09.10 간이세액 테이블(GBTAXGASE)에서 해당 소득세를 갖고오는 로직 -end
//*****************************************************************************//
     Result :=  tmo_PY_GATAX_C;

end;

function TGB2103S.fn_update_tax(): Integer;
begin
    Result := update_tax_gbmosalt(); //*     월별급여/상여 table              */
end;

{*----------------------------------------------------------------------------*
 *     세금계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*}

function TGB2103S.update_tax_gbmosalt(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;

    i_return := 0;
    sSql := 'UPDATE   GBMOSALT  SET                                       ' +
            '    PY_GATAX        =  ' + IntToStr(tmo_PY_GATAX) + '     ,  ' + //*      급여갑근세            */
            '    PY_TAX_D        =  ' + IntToStr(tmo_PY_TAX_D) + '     ,  ' + //*      급여세액공제          */
            '    PY_FUND_MN      =  ' + IntToStr(tmo_PY_FUND_MN) + '   ,  ' + //*      급여기금출연금        */
            '    PY_GATAX_C      =  ' + IntToStr(tmo_PY_GATAX_C) + '   ,  ' + //*      갑근세징수액          */
            '    PY_RES_TAX      =  ' + IntToStr(tmo_PY_RES_TAX) + '   ,  ' + //*      급여주민세            */
            '    BNS_GATAX       =  ' + IntToStr(tmo_BNS_GATAX) + '    ,  ' + //*      상여갑근세            */
            '    BNS_TAX_D       =  ' + IntToStr(tmo_BNS_TAX_D) + '    ,  ' + //*      상여세액공제          */
            '    BNS_FUND_MN     =  ' + IntToStr(tmo_BNS_FUND_MN) + '  ,  ' + //*      상여기금출연          */
            '    BNS_GATAX_C     =  ' + IntToStr(tmo_BNS_GATAX_C) + '  ,  ' + //*      상여갑근세징수        */
            '    BNS_RES_TAX     =  ' + IntToStr(tmo_BNS_RES_TAX) + '  ,  ' + //*      상여주민세            */
            '    RURAL_TAX       =  ' + IntToStr(tmo_RURAL_TAX) + '    ,  ' + //*      농어촌특별세          */
            '    EXEMPT          =  ' + IntToStr(tmo_EXEMPT) + '       ,  ' + //*      비과세                */
            '    NPEN_MONY       =  ' + IntToStr(tmo_NPEN_MONY) + '    ,  ' + //*      국민연금              */
            '    EMP_INS         =  ' + IntToStr(tmo_EMP_INS) + '      ,  ' + //*      고용보험              */
            '    INDI_INS        =  ' + IntToStr(tmo_INDI_INS) + '     ,  ' + //*      산재보험              */
            '    D_MONY_SUM      =  ' + IntToStr(tmo_D_MONY_SUM) + '   ,  ' + //*      공제액계              */
            '    PY_T_SUM        =  ' + IntToStr(tmo_PY_T_SUM) + '     ,  ' + //*      급여총액              */
            '    NETINCOM        =  ' + IntToStr(tmo_NETINCOM) + '     ,  ' + //*      실수령액              */
            '    CREDIT_FS       =  ' + IntToStr(tmo_CREDIT_FS) + '    ,  ' + //*      채권가압류            */
            '    RETCOM_D_MN     =  ' + IntToStr(tmo_RETCOM_D_MN) + '  ,  ' + //*      연말정산결정세액      */
            '    RETCOM_ALW      =  ' + IntToStr(tmo_RETCOM_ALW) + '   ,  ' + //*      연말정산결정세액      */
            '    CON_TRT_ALW     =  ' + IntToStr(tmo_CON_TRT_ALW) + '  ,  ' + //*      연말정산결정세액      */
            '    EM_DANG_ALW     =  ' + IntToStr(tmo_EM_DANG_ALW) + '  ,  ' + //*      연말정산결정세액      */
            '    IM_DANG_ALW     =  ' + IntToStr(tmo_IM_DANG_ALW) + '  ,  ' + //*      연말정산결정세액      */
            '    EDIT_DT         =  CONVERT(CHAR(8),getdate() ,112)  , ' + //*      수정일                  */
            '    EDIT_ID         =  ''' + ID_WK + '''    ' + //*      수정자                  */
            'where PY_DT         =  ''' + PAY_DT + '''    ' +
            '  and PY_CD         =  ''' + PAY_CD + '''    ' +
            '  and HOSPI_CLS     =  ''1''                 ' +
            '  and JOBTYPE1_CD   =  ''' + JOBTYPE1_CD + ''' ' +
            '  and ID            =  ''' + tsa_ID + '''  ';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Close;
            wRc := begin_work(wADOQuery);
            Sql.Clear;
            Sql.Add(sSql);
            ExecSql;
        except
            on E: Exception do
            begin
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('세금차액테이블 수정 실패' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wRc := commit_work(wADOQuery);
    wADOQuery.Destroy;
end;

function TGB2103S.cut_10(x : Integer) : Integer;
begin
  Result := x - (x mod 10);
end;

procedure TGB2103S.btn_search2Click(Sender: TObject);
var
rows,i ,k, m ,j :integer;
i_YONCHA  : longint;
g_date ,y_date ,l_date,v_ID : string;
va_ID       ,va_NM      ,va_IN_D  , va_YONCHA  ,
va_DEPT_NM  ,va_S_PYDY  ,va_S_USE , va_Y_USE   , va_CNOREST_ALW :variant;
begin
 pl_Wait2.Visible := True;
 pl_Wait2.Caption :='자료조회 중 입니다.' ;
 // sysDelay있어야 pl_Wait2가 보인다.
 sysDelay(1);


 AdvColumnGrid1.row:=0;
 AdvColumnGrid1.ClearNormalCells;
 AdvColumnGrid1.RowCount:=1;

 Set_Record1(AdvColumnGrid1);

 g_date  := DateToStr2(DTP2.Date) ;
 y_date  := E_ORDYEAR1.text;
 l_date  := IntToStr(StrToInt(E_ORDYEAR1.text)-1);
 v_ID   := trim(ed_ID1.Text);

  Rows := s_johoi_1(  g_date
                     ,l_date
                     ,y_date
                     ,v_ID
                     ,va_ID
                     ,va_NM
                     ,va_IN_D
                     ,va_YONCHA
                     ,va_S_PYDY
                     ,va_S_USE
                     ,va_Y_USE ) ;

     IF Rows = 0 THEN
      BEGIN
           showmessage('자료가 없습니다');
            AdvColumnGrid1.row:=0;
            AdvColumnGrid1.ClearNormalCells;
            AdvColumnGrid1.RowCount:=1;
            Set_Record1(AdvColumnGrid1);
      END
     ELSE IF Rows > 0 then
      BEGIN
           AdvColumnGrid1.RowCount := rows + 1;
           k:=1; j:=0;
           Begin
            for i := 0 to rows - 1 do
            begin

            AdvColumnGrid1.Cells[ 0, j + 1] := IntToStr(k)          ;
            AdvColumnGrid1.Cells[ 1, j + 1] := va_ID[i]             ;
            AdvColumnGrid1.Cells[ 2, j + 1] := va_NM[i]             ;
            AdvColumnGrid1.Cells[ 3, j + 1] := va_IN_D[i]           ; //입사일
            AdvColumnGrid1.Cells[ 4, j + 1] := va_YONCHA[i]         ; //연차산정기준년
            AdvColumnGrid1.Cells[ 6, j + 1] := va_S_PYDY[i]         ; //연차발생일
            AdvColumnGrid1.Cells[ 7, j + 1] := va_S_USE[i]          ; //연차사용일
            AdvColumnGrid1.Cells[ 8, j + 1] := va_Y_USE[i]          ; //연차잔여일

             AQuery := TADOQuery.Create(Application);
             AQuery.Connection := GBDMS.ADOConnection1;

               With AQuery Do Begin
               Close;
               SQL.Clear;
               SQl.Add('select b.ID,b.NM  ,c.DEPT_NM ,isnull(a.PY_DT,'''')  PY_DT            ');
               SQl.Add('      ,substring(b.IN_DTE,1,4)+''.''+substring(b.IN_DTE,5,2)+''.''+ substring(b.IN_DTE,7,2) IN_D ');
               SQl.Add('      ,convert(char(4),convert(int,substring(b.IN_DTE,1,4))+1) YONCHA                            ');
               SQl.Add('      ,  isnull(a.NORMAL_SAL,0) NORMAL_SAL     /*통상 임금*/         ');
               SQl.Add('      ,  isnull(a.PYMT_BON  ,0)                /*본봉     */         ');
               SQl.Add('       + isnull(a.LTERM_ALW ,0) PYMT_BON       /*장기근속수당추가*/  ');
               SQl.Add('      ,  isnull(a.DUTY_ALW  ,0) DUTY_ALW       /*직책수당 */         ');
               SQl.Add('      ,  isnull(a.FAMLY_ALW ,0) FAMLY_ALW      /*가족수당 */         ');
               SQl.Add('      ,  isnull(a.OTH5_ALW  ,0) OTH5_ALW       /*장애인진료수당*/    ');
               SQl.Add('      ,  isnull(a.BNS_ALW   ,0) BNS_ALW        /*상여수당 */         ');
               SQl.Add('      ,  isnull(a.NOREST_ALW,0) NOREST_ALW     /*연월차수당 */       ');
               SQl.Add('      ,  isnull(a.PY_GATAX  ,0) PY_GATAX       /*급여갑근세*/        ');
               SQl.Add('      ,  isnull(a.PY_RES_TAX,0) PY_RES_TAX     /*급여주민세*/        ');
               SQl.Add('      ,  isnull(a.EMP_INS   ,0) EMP_INS        /*고용보험*/          ');
               SQl.Add('      ,  isnull(a.D_MONY_SUM,0) D_MONY_SUM     /*공제액계*/          ');
               SQl.Add('      ,  isnull(a.PY_T_SUM  ,0) PY_T_SUM       /*급여총액*/          ');
               SQl.Add('      ,  isnull(a.NETINCOM  ,0) NETINCOM       /*실수령액*/          ');
               SQl.Add('from GBMOSALT a ,  GAINSAMT b ,CCDEPART c                            ');
               SQl.Add('where a.ID   =*b.ID                                                  ');
               SQl.Add('and   a.PY_DT like '''+IntToStr(StrToInt(E_ORDYEAR1.text)+1) +'''+''%''                             ');
               SQl.Add('and   substring(isnull(a.OLD_ID,''N''),1,1) <>''D'' /*파견직제외*/   ');
               SQl.Add('and   a.JOBTYPE_CD    <> ''01''                     /*원장제외 */    ');
               SQl.Add('and   isnull(b.IN_DTE,''99999999'') <='''+g_date+'''                 ');
               SQl.Add('and   isnull(b.RET_DTE,''99999999'')>='''+g_date+'''                 ');
               SQl.Add('and   b.DEPT_CD  = c.DEPT_CD                                         ');
               SQl.Add('and   b.ID ='''+ va_ID[i]+'''                                        ');
               SQl.Add('and   isnull(a.NOREST_ALW,0) > 0                                     ');
               Open;
               first;

               If AQuery.RecordCount > 0 Then
               Begin
                m:=0;
               Repeat
                AdvColumnGrid1.Cells[ 1, j + 1] := AQuery.FieldByName('ID').Value;
                AdvColumnGrid1.Cells[ 2, j + 1] := AQuery.FieldByName('NM').Value;
                AdvColumnGrid1.Cells[ 3, j + 1] := AQuery.FieldByName('IN_D').Value;
                AdvColumnGrid1.Cells[ 4, j + 1] := AQuery.FieldByName('YONCHA').Value;
                AdvColumnGrid1.Cells[ 5, j + 1] := AQuery.FieldByName('DEPT_NM').Value;
                if  trim(AQuery.FieldByName('PY_DT').Value) <> '' then
                begin
                AdvColumnGrid1.Cells[ 9, j + 1] := copy(AQuery.FieldByName('PY_DT').Value,1,4)+'-'+ copy(AQuery.FieldByName('PY_DT').Value,5,2)+'-'+copy(AQuery.FieldByName('PY_DT').Value,7,2);
                end
                else
                begin
                AdvColumnGrid1.Cells[ 9, j + 1] :=  AQuery.FieldByName('PY_DT').Value;
                end;

                AdvColumnGrid1.Cells[10, j + 1] := FormatFloat('#,#0',AQuery.FieldByName('NOREST_ALW').Value   );  //연차금액
                AdvColumnGrid1.Cells[11, j + 1] := FormatFloat('#,#0',AQuery.FieldByName('PY_GATAX').Value     );  //*급여갑근세*/
                AdvColumnGrid1.Cells[12, j + 1] := FormatFloat('#,#0',AQuery.FieldByName('PY_RES_TAX').Value   );  //*급여주민세*/
                AdvColumnGrid1.Cells[13, j + 1] := FormatFloat('#,#0',AQuery.FieldByName('EMP_INS').Value      );  //*고용보험*/
                AdvColumnGrid1.Cells[14, j + 1] := FormatFloat('#,#0',AQuery.FieldByName('D_MONY_SUM').Value   );  //*공제액계*/
                AdvColumnGrid1.Cells[15, j + 1] := FormatFloat('#,#0',AQuery.FieldByName('PY_T_SUM').Value     );  //*급여총액*/
                AdvColumnGrid1.Cells[16, j + 1] := FormatFloat('#,#0',AQuery.FieldByName('NETINCOM').Value     );  //*실수령액*/
           //    AdvColumnGrid1.Cells[16, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('PYMT_BON').Value     );  //*본봉 +장기근속수당추가     */
           //    AdvColumnGrid1.Cells[17, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('DUTY_ALW').Value     );  //*직책수당 */
           //    AdvColumnGrid1.Cells[18, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('FAMLY_ALW').Value    );  //*가족수당 */
           //    AdvColumnGrid1.Cells[19, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('OTH5_ALW').Value     );  //*장애인진료수당*/
           //    AdvColumnGrid1.Cells[20, i + 1] := FormatFloat('#,#0',AQuery.FieldByName('BNS_ALW').Value      );  //*상여수당 */
                 inc(m);
                 if (AQuery.RecordCount <> m) then
                  begin
                  AdvColumnGrid1.RowCount:=AdvColumnGrid1.RowCount+1;
                  end;
                 inc(j);
                 AQuery.Next;
                Until AQuery.Eof;
               End
               Else
               Begin
               AdvColumnGrid1.Cells[10, j + 1] := '0';
               End;
             AQuery.Close;
             AQuery.Free;
            End;
            Inc(k);
            end;
           End;
     END ;

 pl_Wait2.Visible := False;
 Screen.Cursor := crDefault;
end;

procedure TGB2103S.ed_ID1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if (Key = VK_Return) then
  begin
    btn_search2Click(sender);
  end;
end;

end.
