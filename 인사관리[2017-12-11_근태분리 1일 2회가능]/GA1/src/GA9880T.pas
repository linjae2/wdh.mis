unit GA9880T;

interface

uses
  Windows , Messages, SysUtils, Variants, Classes , Graphics, Controls, Forms  ,
  Dialogs , DB      , ADODB   , ComCtrls, ExtCtrls, Grids   , BaseGrid, AdvGrid,
  AdvCGrid, StdCtrls, AdvCombo, ColCombo, comobj  , Excels  , ActiveX , AdvObj ;

type
  TGA9880S = class(TForm)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Panel36: TPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    cbx_in: TCheckBox;
    DTP4: TDateTimePicker;
    DTP3: TDateTimePicker;
    DTP2: TDateTimePicker;
    DTP1: TDateTimePicker;
    cbx_out: TCheckBox;
    cbx_jajik: TCheckBox;
    GroupBox3: TGroupBox;
    rb_all: TRadioButton;
    rb_doc: TRadioButton;
    rb_off: TRadioButton;
    rb_dh: TRadioButton;
    rb_gita: TRadioButton;
    GroupBox4: TGroupBox;
    Label10: TLabel;
    Label3: TLabel;
    ed_DEPT_NM: TEdit;
    ed_ID: TEdit;
    ed_NAME: TEdit;
    cb_deptcds: TComboBox;
    cb_depts: TComboBox;
    GroupBox5: TGroupBox;
    bt_close: TButton;
    bt_search: TButton;
    bt_excel: TButton;
    StringGrid1: TAdvColumnGrid;
    pl_Wait2: TPanel;
    TabSheet2: TTabSheet;
    cb_A: TCheckBox;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    cbx_jajik1: TCheckBox;
    cb_A1: TCheckBox;
    GroupBox8: TGroupBox;
    rb_study: TRadioButton;
    rb_family: TRadioButton;
    rb_licence: TRadioButton;
    rb_prize: TRadioButton;
    rb_punish: TRadioButton;
    Label6: TLabel;
    ed_DEPT_NM1: TEdit;
    ed_ID1: TEdit;
    ed_NAME1: TEdit;
    GroupBox10: TGroupBox;
    bt_close1: TButton;
    bt_search1: TButton;
    bt_excel1: TButton;
    StringGrid11: TAdvColumnGrid;
    Panel1: TPanel;
    Animate2: TAnimate;
    AQuery: TADOQuery;
    rb_histo: TRadioButton;
    procedure FormShow(Sender: TObject);
    procedure cb_deptsKeyPress(Sender: TObject; var Key: Char);
    procedure cb_deptsExit(Sender: TObject);
    procedure bt_closeClick(Sender: TObject);
    procedure bt_excelClick(Sender: TObject);
    procedure ed_IDKeyPress(Sender: TObject; var Key: Char);
    procedure ed_IDExit(Sender: TObject);
    procedure bt_searchClick(Sender: TObject);
    procedure cbx_jajikExit(Sender: TObject);
    procedure cbx_inExit(Sender: TObject);
    procedure cbx_outExit(Sender: TObject);
    procedure ed_ID1Exit(Sender: TObject);
    procedure ed_ID1KeyPress(Sender: TObject; var Key: Char);
    procedure bt_search1Click(Sender: TObject);
  private
    { Private declarations }
    function  deptcd_select(var v_cd, v_nm :Variant ) :  LongInt;
    procedure Gainsamt_Search(sID: string);
    function s_johoi_1(var v_NOW ,v_JOB     ,v_DEPT   , v_NM ,
                           v_IN  ,v_FDATE   ,v_TDATE  ,
                           v_RE  ,v_RFDATE  ,v_RTDATE , v_ID  ,v_DAN :String ;
                       var va_ID       ,va_NM            ,va_SSN     ,
                           va_DEPT_NM  ,va_COST_UNT_NM   ,va_JOB_NM  ,va_POSRK_NM ,
                           va_IN_DTE   ,va_RET_DTE       ,va_BLN_DTE ,va_POSRK_DTE,
                           va_ADDR_ZIP ,va_ZIPNM         ,va_ADDR    ,va_HPHONE_NO,
                           va_sex      ,va_MRY           ,va_LICNO   ,
                           va_HDC_CD   ,va_HDCNM         ,va_HDC_TYPE,va_HDCTYPE  ,
                           va_BOHUN_CD ,va_BOHUNNM       ,va_BOHUN_NO,va_BIRTH    , va_email:Variant      ) :  LongInt;


  public
    { Public declarations }

  end;

var
  GA9880S: TGA9880S;

implementation

uses GADMCOT,mUtils, GA1001T;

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

function getNowdatetime : TDateTime;
var
   CQuery: TADOQuery;
begin
  CQuery := TADOQuery.Create(Application);
  CQuery.Connection := GADMCOS.ADOConn;

     With CQuery Do Begin
         Close;
          SQL.Clear;
          Sql.Add(' select  getdate() sysdate');
          Open;

        If IsEmpty Then Begin
           Exit;
        End;
        Result := Fields[0].AsDateTime;
	   End;
end;

function TGA9880S.deptcd_select(var v_cd, v_nm :Variant):  LongInt;
var
   AQuery: TADOQuery;
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT DEPT_CD, DEPT_NM ');
          SQl.Add(' FROM CCDEPART          ');
          SQl.Add('WHERE DEPT_CD  in(''11AA'',''12AA'',''13AA'',''17AA'',''22BA'',''22BB'',''23AA'',''11AZ'',''11AO'',''22BO'') ');
          SQl.Add('ORDER BY DEPT_NM     ');

      Open;

       Value_Insert(AQuery,  0,  v_cd  );
       Value_Insert(AQuery,  1,  v_nm  );
      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGA9880S.FormShow(Sender: TObject);
var
v_cd, v_nm :variant ;
rows,i :  Integer;
begin
  With GADMCOS do
   begin
     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;
     DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     DTP3.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
     DTP4.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    CDSet_Sysdate.Active := False;
   end;

  cb_depts.Items.Add(' ');
  cb_deptcds.Items.Add(' ');

  rows := deptcd_select( v_cd, v_nm );
  for i := 0 to rows - 1 do
       cb_deptcds.Items.Add(v_cd[i]);

  for i := 0 to rows - 1 do
       cb_depts.Items.Add(v_nm[i]);
       cb_depts.ItemIndex := -1;
end;

procedure TGA9880S.cb_deptsKeyPress(Sender: TObject; var Key: Char);
var
 AQuery: TADOQuery;
 sText : String;
begin
   if Key = #13 then
   begin
      if Length(Trim(cb_depts.Text)) = 0 then
         Exit;
      if cb_depts.DroppedDown then
         cb_depts.DroppedDown := False
      else
      begin
         sText := cb_depts.Text+'%';

          AQuery := TADOQuery.Create(Application);
          AQuery.Connection := GADMCOS.ADOConn;

           With AQuery Do Begin
               Close;
                SQL.Clear;
                SQl.Add('SELECT DEPT_CD, DEPT_NM     ');
                SQl.Add(' FROM CCDEPART              ');
                SQl.Add('WHERE DEPT_CD  in(''11AA'',''12AA'',''13AA'',''17AA'',''22BA'',''22BB'',''23AA'') ');
                SQl.Add(' AND  DEPT_NM like '''+ sText+''' ) ');

            Open;

            If AQuery.RecordCount > 0 Then
              begin
              cb_deptcds.Text:= AQuery.Fields[0].AsString;
              cb_depts.Text  := AQuery.Fields[1].AsString;
              end
            Else
             begin
              cb_depts.ItemIndex := -1;
             end;
           End;
          AQuery.Close;
          AQuery.Free;

         cb_depts.DroppedDown := True;
         Key := #0;
      end;
   end;
end;

procedure TGA9880S.cb_deptsExit(Sender: TObject);
begin
    if  cb_depts.Items.IndexOf(cb_depts.Text) = -1 then
    begin
        cb_depts.Text :='';
        cb_deptcds.Text :='';
    end
    else
        cb_deptcds.ItemIndex := cb_depts.Items.IndexOf(cb_depts.Text);

end;

procedure TGA9880S.Gainsamt_Search(sID: string);
var
   sString: string;
begin

   GA1001S := TGA1001S.Create(Application);
   GA1001S.CDSetnm.Close;
   GA1001S.CDSetnm.SQL.Clear;

   sString := 'SELECT  a.ID, a.NM,  a.SSN,	           '
            + '        a.JOBTYPE_CD, a.POSRK_CD,	     '
            + '        a.DEPT_CD, b.DEPT_NM Lu_DEPT_CD, a.RET_DTE '
            + 'FROM GAINSAMT a , CCDEPART   b   		   '
            + 'WHERE a.DEPT_CD *=b.DEPT_CD       	  	 '
            + ' AND (a.ID = ''' + Trim(sID) + '''      '
            + '      OR a.NM =  ''' + (Trim(sID)) + ''') ';

   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   if GA1001S.CDSetnm.IsEmpty then
   begin
      ShowMessage('동일명이 없습니다 !');
      GA1001S.Free;
      Exit;
   end;

   //동명이인이 없을경우 조회한다
   if (GA1001S.CDSetnm.RecordCount = 1) then
   begin
       if PageControl2.ActivePage = TabSheet1 then
        begin
        ed_ID.Text     := GA1001S.CDSetnm.FieldByName('ID').AsString ;
        ed_NAME.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString ;
        ed_DEPT_NM.Text:= GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString ;
       end
       else if PageControl2.ActivePage = TabSheet2 then
        begin
        ed_ID1.Text     := GA1001S.CDSetnm.FieldByName('ID').AsString ;
        ed_NAME1.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString ;
        ed_DEPT_NM1.Text:= GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString ;
       end ;

      GA1001S.Free;
   end
      //동명이인이 있을 경우 화면을 띄운다
   else if GA1001S.ShowModal = mrOk then
   begin
       if PageControl2.ActivePage = TabSheet1 then
        begin
        ed_ID.Text     := GA1001S.CDSetnm.FieldByName('ID').AsString ;
        ed_NAME.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString ;
        ed_DEPT_NM.Text:= GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString ;
       end
       else if PageControl2.ActivePage = TabSheet2 then
        begin
        ed_ID1.Text     := GA1001S.CDSetnm.FieldByName('ID').AsString ;
        ed_NAME1.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString ;
        ed_DEPT_NM1.Text:= GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString ;
       end ;
      GA1001S.Free;
   end
//2008.12.17김준형선생님 요청
   else
   begin
     GA1001S.CDSetnm.Close;
     GA1001S.CDSetnm.SQL.Clear;

     sID :=ed_ID.Text ;
     sString :=  'SELECT  a.ID, a.NM,  a.SSN,	         '
            + '        a.JOBTYPE_CD, a.POSRK_CD,	     '
            + '        a.DEPT_CD, b.DEPT_NM Lu_DEPT_CD, a.RET_DTE '
            + 'FROM GAINSAMT a , CCDEPART   b   		   '
            + 'WHERE a.DEPT_CD *=b.DEPT_CD       	  	 '
            + 'AND (a.ID = ''' + Trim(sID) + '''       '
            + '    OR a.NM = ''' + Trim(sID) + ''')    ';

    GA1001S.CDSetnm.SQL.Text := sString;
    GA1001S.CDSetnm.Open;

       if PageControl2.ActivePage = TabSheet1 then
        begin
        ed_ID.Text     := GA1001S.CDSetnm.FieldByName('ID').AsString ;
        ed_NAME.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString ;
        ed_DEPT_NM.Text:= GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString ;
       end
       else if PageControl2.ActivePage = TabSheet2 then
        begin
        ed_ID1.Text     := GA1001S.CDSetnm.FieldByName('ID').AsString ;
        ed_NAME1.Text   := GA1001S.CDSetnm.FieldByName('NM').AsString ;
        ed_DEPT_NM1.Text:= GA1001S.CDSetnm.FieldByName('Lu_DEPT_CD').AsString ;
       end ;

   end ;
end;

procedure TGA9880S.ed_IDKeyPress(Sender: TObject; var Key: Char);
begin
IF Key = #13 THEN
 BEGIN
   Gainsamt_Search(ed_ID.Text);
 end;
end;

procedure TGA9880S.ed_IDExit(Sender: TObject);
begin
 if length(trim(ed_ID.Text)) = 0 then
 begin
 ed_ID.Text      :='';
 ed_NAME.Text    :='';
 ed_DEPT_NM.Text :='';
 end ;

 if length(trim(ed_ID.Text)) > 2 then
  Gainsamt_Search(ed_ID.Text);
end;


procedure TGA9880S.bt_closeClick(Sender: TObject);
begin
   GA9880S.Close;
   GA9880S.Free;
end;

procedure TGA9880S.bt_excelClick(Sender: TObject);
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
    i_fromdate := formatdatetime('yyyy/mm/dd', DTP1.Date)  ;
    i_todate   := formatdatetime('yyyy/mm/dd', DTP2.Date)  ;

    if   PageControl2.ActivePageIndex = 0 then
        sGrid := StringGrid1
    else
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

    If PageControl2.ActivePageIndex = 0  Then
      Begin
        xlsheet.Name := '직원리스트' ;
        xlsheet.Cells[1, 2]:= '기간 :'+ i_fromdate +' ~ '+  i_todate;
      End

    Else If PageControl2.ActivePageIndex = 1  Then
      Begin
       if  rb_study.Checked =true then
           xlsheet.Name := '학력리스트'
       else if rb_family.Checked =true then
           xlsheet.Name := '가족리스트'
       else if rb_licence.Checked =true then
           xlsheet.Name := '자격면허리스트'
       else if rb_prize.Checked =true then
           xlsheet.Name :=  '상훈리스트'
       else if rb_punish.Checked =true then
           xlsheet.Name := '징계리스트'
       else if rb_histo.Checked =true then
           xlsheet.Name := '경력리스트'  ;

      End ;


        xl.Visible := True;

        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
                if  sGrid.Cells[jj - 1, ii] <>  '' then
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii]
                else
                 xlsheet.Cells[ii + 2, jj] :='';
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


procedure TGA9880S.bt_searchClick(Sender: TObject);
var
rows,i ,k, m :integer;
v_NOW ,v_JOB     ,v_DEPT   , v_NM ,
v_IN  ,v_FDATE   ,v_TDATE  ,
v_RE  ,v_RFDATE  ,v_RTDATE ,v_ID  ,v_DAN      :string;

va_ID       ,va_NM            ,va_SSN     ,
va_DEPT_NM  ,va_COST_UNT_NM   ,va_JOB_NM  ,va_POSRK_NM ,
va_IN_DTE   ,va_RET_DTE       ,va_BLN_DTE ,va_POSRK_DTE,
va_ADDR_ZIP ,va_ZIPNM         ,va_ADDR    ,va_HPHONE_NO,
va_sex      ,va_MRY           ,va_LICNO   ,
va_HDC_CD   ,va_HDCNM         ,va_HDC_TYPE,va_HDCTYPE  ,
va_BOHUN_CD ,va_BOHUNNM       ,va_BOHUN_NO,va_BIRTH ,va_email:variant;
begin

 pl_Wait2.Visible := True;
 pl_Wait2.Caption :='자료조회 중 입니다.' ;
 // sysDelay있어야 pl_Wait2가 보인다.
 sysDelay(1);

 StringGrid1.row:=0;
 StringGrid1.ClearNormalCells;
 StringGrid1.RowCount:=1;

  If (cbx_jajik.Checked =True) And ( cbx_out.Checked = true) Then
  Begin
  showmessage('「현 재직자만 조회」와 「퇴사일」을 동시에 선택할 수 없습니다.');
  exit;
  End;

   if length(trim(ed_ID.Text)) = 0 then
   begin
   ed_ID.Text      :='';
   ed_NAME.Text    :='';
   ed_DEPT_NM.Text :='';
   end ;


  //1.현재 재직자
  if cbx_jajik.Checked = true then
      v_NOW :='Y'
  else
      v_NOW :='N' ;

 //2.직종구분
 if rb_all.Checked = true then
    v_JOB :=''
 else if rb_doc.Checked = true then
    v_JOB := 'AND isnull(A.JOBTYPE_CD,'''') in (''01'',''16'',''17'' ) '
 else if rb_off.Checked =true then
    v_JOB := 'AND isnull(A.JOBTYPE_CD,'''') in (''31'',''35'',''37'',''41'' ) '
 else if rb_dh.Checked = true then
    v_JOB := 'AND isnull(A.JOBTYPE_CD,'''') in (''32'',''34'' ) '
 else if  rb_gita.Checked =true  then
    v_JOB := 'AND isnull(A.JOBTYPE_CD,'''') not in (''01'',''16'',''17'',''31'',''32'',''34'',''35'',''37'',''41'' ) ' ;

 //3.부서
  if trim(cb_depts.Text) ='' then
     v_DEPT :='ALL'
  else
     v_DEPT := cb_deptcds.Items[cb_depts.ItemIndex];

  //4.입사일 체크
  if cbx_in.Checked = true then
   begin
    v_IN    :='Y'                  ;
    v_FDATE :=DateToStr2(DTP1.Date);
    v_TDATE :=DateToStr2(DTP2.Date);
   end ;

 //5.퇴직일 체크
  if cbx_out.Checked = true then
   begin
    v_RE      :='Y'                  ;
    v_RFDATE :=DateToStr2(DTP3.Date) ;
    v_RTDATE :=DateToStr2(DTP4.Date) ;
   end ;

 //6.성명또는 사번
  if trim(ed_ID.text) ='' then
     v_ID  :='N'
  else
     v_ID :=  trim(ed_ID.text);
 //7.단시간 제외
  if cb_A.Checked = true then
     v_DAN :=  'AND substring(A.ID,1,1) < ''A''   '
  else
     v_DAN := '';


  Rows := s_johoi_1(  v_NOW
                   ,  v_JOB
                   ,  v_DEPT
                   ,  v_NM
                   ,  v_IN
                   ,  v_FDATE
                   ,  v_TDATE
                   ,  v_RE
                   ,  v_RFDATE
                   ,  v_RTDATE
                   ,  v_ID
                   ,  v_DAN
                   ,  va_ID
                   ,  va_NM
                   ,  va_SSN
                   ,  va_DEPT_NM
                   ,  va_COST_UNT_NM
                   ,  va_JOB_NM
                   ,  va_POSRK_NM
                   ,  va_IN_DTE
                   ,  va_RET_DTE
                   ,  va_BLN_DTE
                   ,  va_POSRK_DTE
                   ,  va_ADDR_ZIP
                   ,  va_ZIPNM
                   ,  va_ADDR
                   ,  va_HPHONE_NO
                   ,  va_sex
                   ,  va_MRY
                   ,  va_LICNO
                   ,  va_HDC_CD
                   ,  va_HDCNM
                   ,  va_HDC_TYPE
                   ,  va_HDCTYPE
                   ,  va_BOHUN_CD
                   ,  va_BOHUNNM
                   ,  va_BOHUN_NO
                   ,  va_BIRTH
                   ,  va_email );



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
           FOr i := 0 to rows - 1 Do
            BEGin
              StringGrid1.Cells[ 0, i + 1] :=IntToStr(k)      ;
              StringGrid1.Cells[ 1, i + 1] :=va_ID[i]         ;
              StringGrid1.Cells[ 2, i + 1] :=va_NM[i]         ;
              StringGrid1.Cells[ 3, i + 1] :=va_SSN[i]        ;
              StringGrid1.Cells[ 4, i + 1] :=va_DEPT_NM[i]    ;
              StringGrid1.Cells[ 5, i + 1] :=va_COST_UNT_NM[i];
              StringGrid1.Cells[ 6, i + 1] :=va_JOB_NM[i]     ;
              StringGrid1.Cells[ 7, i + 1] :=va_POSRK_NM[i]   ;
              StringGrid1.Cells[ 8, i + 1] :=va_IN_DTE[i]     ;
              StringGrid1.Cells[ 9, i + 1] :=va_RET_DTE[i]    ;
              StringGrid1.Cells[10, i + 1] :=va_BLN_DTE[i]    ;
              StringGrid1.Cells[11, i + 1] :=va_POSRK_DTE[i]  ;
              StringGrid1.Cells[12, i + 1] :=va_ADDR_ZIP[i]   ;
              StringGrid1.Cells[13, i + 1] :=va_ZIPNM[i]      ;
              StringGrid1.Cells[14, i + 1] :=va_ADDR[i]       ;
              StringGrid1.Cells[15, i + 1] :=va_HPHONE_NO[i]  ;
              StringGrid1.Cells[16, i + 1] :=va_sex[i]        ;
              StringGrid1.Cells[17, i + 1] :=va_MRY[i]        ;
              StringGrid1.Cells[18, i + 1] :=va_LICNO[i]      ;
              StringGrid1.Cells[19, i + 1] :=va_HDCNM[i]      ;
              StringGrid1.Cells[20, i + 1] :=va_HDCTYPE[i]    ;
              StringGrid1.Cells[21, i + 1] :=va_BOHUNNM[i]    ;
              StringGrid1.Cells[22, i + 1] :=va_BOHUN_NO[i]   ;
              StringGrid1.Cells[23, i + 1] :=va_BIRTH[i]      ;
              StringGrid1.Cells[24, i + 1] :=va_email[i]      ;

            inc(k);
           ENd;
      END;
 pl_Wait2.Visible := False;
 Screen.Cursor := crDefault;
end;


function TGA9880S.s_johoi_1(var v_NOW ,v_JOB     ,v_DEPT   , v_NM ,
                                v_IN  ,v_FDATE   ,v_TDATE  ,
                                v_RE  ,v_RFDATE  ,v_RTDATE , v_ID , v_DAN :String ;
                   var va_ID       ,va_NM            ,va_SSN     ,
                       va_DEPT_NM  ,va_COST_UNT_NM   ,va_JOB_NM  ,va_POSRK_NM ,
                       va_IN_DTE   ,va_RET_DTE       ,va_BLN_DTE ,va_POSRK_DTE,
                       va_ADDR_ZIP ,va_ZIPNM         ,va_ADDR    ,va_HPHONE_NO,
                       va_sex      ,va_MRY           ,va_LICNO   ,
                       va_HDC_CD   ,va_HDCNM         ,va_HDC_TYPE,va_HDCTYPE  ,
                       va_BOHUN_CD ,va_BOHUNNM       ,va_BOHUN_NO,va_BIRTH    , va_email:Variant      ) :  LongInt;
var
   AQuery: TADOQuery;

begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;


     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.ID                                                                                                                                    ');
          SQl.Add('     , A.NM                                                                                                                                    ');
          SQl.Add('     , substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7) SSN                                                                                     ');
          SQl.Add('     , D.DEPT_NM  DEPT_NM                                                                                                                      ');
          SQl.Add('     , E.DEPT_NM  COST_UNT_NM                                                                                                                  ');
          SQl.Add('     , B.CODNAME  JOB_NM                                                                                                                       ');
          SQl.Add('     , C.CODNAME  POSRK_NM                                                                                                                     ');
          SQl.Add('     , substring(A.IN_DTE,1,4)+''-''+substring(A.IN_DTE,5,2)+''-''+substring(A.IN_DTE,7,2) IN_DTE                                              ');
          SQl.Add('     , case when isnull(A.RET_DTE,'''') <>'''' then                                                                                            ');
          SQl.Add('                  substring(A.RET_DTE,1,4)+''-''+substring(A.RET_DTE,5,2)+''-''+substring(A.RET_DTE,7,2) else A.RET_DTE end RET_DTE            ');
          SQl.Add('     , case when isnull(A.BLN_DTE,'''') <>'''' then                                                                                            ');
          SQl.Add('                  substring(A.BLN_DTE,1,4)+''-''+substring(A.BLN_DTE,5,2)+''-''+substring(A.BLN_DTE,7,2) else A.BLN_DTE end BLN_DTE            ');
          SQl.Add('     , case when isnull(A.POSRK_DTE,'''') <>'''' then                                                                                          ');
          SQl.Add('                  substring(A.POSRK_DTE,1,4)+''-''+substring(A.POSRK_DTE,5,2)+''-''+substring(A.POSRK_DTE,7,2) else A.POSRK_DTE end POSRK_DTE  ');
          SQl.Add('     , case when isnull(A.ADDR_ZIP,'''') <> '''' then  substring(A.ADDR_ZIP,1,3)+''-''+substring(A.ADDR_ZIP,4,3) else A.ADDR_ZIP end ADDR_ZIP  ');
          SQl.Add('     , case when isnull(A.JUSO,'''') <> '''' then A.JUSO else F.ZIPNM end ZIPNM                                                                ');
          SQl.Add('     , A.ADDR                                                                                                                                  ');
          SQl.Add('     , A.HPHONE_NO                                                                                                                             ');
          SQl.Add('     , case when substring(A.SSN,7,1) in (''1'',''3'',''5'',''7'') then ''M''                                                                  ');
          SQl.Add('            when substring(A.SSN,7,1) in (''2'',''4'',''6'',''8'') then ''F'' end sex                                                          ');
          SQl.Add('     , case when isnull(A.MRY,''N'') =''Y'' then ''Y'' else ''N'' end MRY                                                                      ');
          SQl.Add('     , A.LICNO                                                                                                                                 ');
          SQl.Add('     , A.HDC_CD   ,G.CODNAME  HDCNM                           /*장애등급*/                                                                     ');
          SQl.Add('     , A.HDC_TYPE ,H.CODNAME  HDCTYPE                         /*장애유형*/                                                                     ');
          SQl.Add('     , A.BOHUN_CD ,J.CODNAME  BOHUNNM                         /*보훈등급*/                                                                     ');
          SQl.Add('     , A.BOHUN_NO                                             /*보훈번호*/                                                                     ');
          SQl.Add('     , case when  substring(A.SSN,7,1) in (''1'',''2'',''5'',''6'') then ''19''+substring(A.SSN,1,2)                                           ');
          SQl.Add('            else  ''20''+substring(A.SSN,1,2) end BIRTH                                                                                        ');
          SQl.Add('     , A.EMAIL_ADDR                                                                                                                            ');
          SQl.Add('FROM GAINSAMT A,                                                                                                                               ');
          SQl.Add('(SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'') B,                                                                        ');
          SQl.Add('(SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'') C,                                                                        ');
          SQl.Add('(SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D,                                                                                           ');
          SQl.Add('(SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) E,                                                                                           ');
          SQl.Add('(SELECT CCD    , CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''043'') G,                                                                    ');
          SQl.Add('(SELECT CCD    , CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''045'') H,                                                                    ');
          SQl.Add('(SELECT CCD    , CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''042'') J,                                                                    ');
          SQl.Add('(SELECT x.ZIPCODE, min(x.ZIPNM) ZIPNM                                                                                                          ');
          SQl.Add(' FROM (                                                                                                                                        ');
          SQl.Add(' select  zipcode ZIPCODE ,   address  + '' '' + bunji  ZIPNM                                                                                   ');
          SQl.Add('  from  jocs.dbo.gazipnotEx a                                                                                                                   ');
          SQl.Add('  union                                                                                                                                        ');
          SQl.Add(' select ZIPCODE  , ZIPNM + '''' + BUNJI + '''' + HO ZIPNM                                                                                      ');
          SQl.Add('  from  GAZIPNOT                                                                                                                               ');
          SQl.Add('  ) x                                                                                                                                          ');
          SQl.Add('  GROUP BY  x.ZIPCODE ) F                                                                                                                      ');
          SQl.Add('WHERE 1=1                                                                                                                                      ');

         //1.현재 재직자
         if v_NOW ='Y' then
         begin
          SQl.Add('AND  isnull(A.IN_DTE,''99999999'') <= convert(char(8),getdate(),112)                                                                           ');
          SQl.Add('AND (isnull(A.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(A.RET_DTE) IS NULL)                                              ');
         end ;

        //4.입사일 체크
         if v_IN ='Y'  then
          begin
          SQl.Add('AND  isnull(A.IN_DTE,''99999999'') >= '''+v_FDATE +'''   ');
          SQl.Add('AND  isnull(A.IN_DTE,''99999999'') <= '''+v_TDATE +'''   ');
          end ;



        //2.직종구분
        if  v_JOB <> '' then
        begin
         SQL.Add(v_JOB);
        end;
       //3.부서
        if v_dept <> 'ALL' then begin
          SQl.Add('AND A.DEPT_CD    = ''' + v_dept + '''                      ');
         end;


        IF  v_NOW <> 'Y' THEN
        BEGIN
        // if v_IN ='Y'  then
        //  begin
        //  SQl.Add('AND  isnull(A.IN_DTE,''99999999'') >= '''+v_FDATE +'''   ');
        //  SQl.Add('AND  isnull(A.IN_DTE,''99999999'') <= '''+v_TDATE +'''   ');
        //  end ;
        // else
        //  begin
        //  SQl.Add('AND  isnull(A.IN_DTE,''99999999'') <= convert(char(8),getdate(),112) ');
        //  end ;

         //5.퇴직일 체크
         if v_RE ='Y'  then
          begin
          SQl.Add('AND  isnull(A.RET_DTE,''99999999'') >='''+ v_RFDATE +'''              ');
          SQl.Add('AND  isnull(A.RET_DTE,''99999999'') <='''+ v_RTDATE +'''              ');
          end ;
       //  else
       //   begin
       //   SQl.Add('AND (isnull(A.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(A.RET_DTE) IS NULL)  ');
       //   end ;
        END;

      //6.성명 또는 아이디로 조회
        if  v_ID <> 'N' then
          begin
           SQl.Add('AND  (A.ID ='''+v_ID +''' or A.NM  ='''+v_ID +''' ) ');
          end;
      //7.단시간 제외
        if  v_DAN <> '' then
         begin
         SQL.Add(v_DAN);
         end;


          SQl.Add('AND A.DEPT_CD     *= D.DEPT_CD      ');
          SQl.Add('AND A.COST_UNT_CD *= E.DEPT_CD      ');
          SQl.Add('AND A.JOBTYPE_CD  *= B.CCD          ');
          SQl.Add('AND A.POSRK_CD    *= C.CCD          ');
          SQl.Add('AND A.ADDR_ZIP    *= F.ZIPCODE      ');
          SQl.Add('AND A.HDC_CD      *= G.CCD          ');
          SQl.Add('AND A.HDC_TYPE    *= H.CCD          ');
          SQl.Add('AND A.BOHUN_CD    *= J.CCD          ');
          SQl.Add('AND substring(A.ID,1,1) <> ''U''    ');

        //AQuery.SQL.SaveToFile('C:\GAINSAMT.TXT');
       Open;


       Value_Insert(AQuery, 0, va_ID          );
       Value_Insert(AQuery, 1, va_NM          );
       Value_Insert(AQuery, 2, va_SSN         );
       Value_Insert(AQuery, 3, va_DEPT_NM     );
       Value_Insert(AQuery, 4, va_COST_UNT_NM );
       Value_Insert(AQuery, 5, va_JOB_NM      );
       Value_Insert(AQuery, 6, va_POSRK_NM    );
       Value_Insert(AQuery, 7, va_IN_DTE      );
       Value_Insert(AQuery, 8, va_RET_DTE     );
       Value_Insert(AQuery, 9, va_BLN_DTE     );
       Value_Insert(AQuery,10, va_POSRK_DTE   );
       Value_Insert(AQuery,11, va_ADDR_ZIP    );
       Value_Insert(AQuery,12, va_ZIPNM       );
       Value_Insert(AQuery,13, va_ADDR        );
       Value_Insert(AQuery,14, va_HPHONE_NO   );
       Value_Insert(AQuery,15, va_sex         );
       Value_Insert(AQuery,16, va_MRY         );
       Value_Insert(AQuery,17, va_LICNO       );
       Value_Insert(AQuery,18, va_HDC_CD      );
       Value_Insert(AQuery,19, va_HDCNM       );
       Value_Insert(AQuery,20, va_HDC_TYPE    );
       Value_Insert(AQuery,21, va_HDCTYPE     );
       Value_Insert(AQuery,22, va_BOHUN_CD    );
       Value_Insert(AQuery,23, va_BOHUNNM     );
       Value_Insert(AQuery,24, va_BOHUN_NO    );
       Value_Insert(AQuery,25, va_BIRTH       );
       Value_Insert(AQuery,26, va_email       );

      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;


procedure TGA9880S.cbx_jajikExit(Sender: TObject);
begin
 StringGrid1.row:=0;
 StringGrid1.ClearNormalCells;
 StringGrid1.RowCount:=1;


 if cbx_jajik.Checked =true then
  begin
  cbx_in.Checked   :=false ;
  cbx_out.Checked  :=false ;
  end ;
end;

procedure TGA9880S.cbx_inExit(Sender: TObject);
begin
 StringGrid1.row:=0;
 StringGrid1.ClearNormalCells;
 StringGrid1.RowCount:=1;

 if cbx_in.Checked =true then
  begin
  cbx_jajik.Checked   :=false ;
  end ;
end;

procedure TGA9880S.cbx_outExit(Sender: TObject);
begin
 StringGrid1.row:=0;
 StringGrid1.ClearNormalCells;
 StringGrid1.RowCount:=1;

 if cbx_out.Checked =true then
  begin
  cbx_jajik.Checked   :=false ;
  end ;
end;

procedure TGA9880S.ed_ID1Exit(Sender: TObject);
begin
 if length(trim(ed_ID1.Text)) > 2 then
  Gainsamt_Search(ed_ID1.Text);
end;

procedure TGA9880S.ed_ID1KeyPress(Sender: TObject; var Key: Char);
begin
IF Key = #13 THEN
 BEGIN
   Gainsamt_Search(ed_ID1.Text);
 end;
end;


procedure TGA9880S.bt_search1Click(Sender: TObject);
var
i :integer;
begin
//1.학력  -start
 IF rb_study.Checked = true THEN
 BEGIN
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   StringGrid11.row:=0;
   StringGrid11.ClearNormalCells;

   StringGrid11.ClearRows(1, StringGrid11.RowCount-1);

   StringGrid11.Cells[0,0] := 'No.';
   StringGrid11.Cells[1,0] :='개인번호'  ;
   StringGrid11.Cells[2,0] :='성명'      ;
   StringGrid11.Cells[3,0] :='학력구분'  ;
   StringGrid11.Cells[4,0] :='학교명'    ;
   StringGrid11.Cells[5,0] :='시작일'    ;
   StringGrid11.Cells[6,0] :='종료일'    ;
   StringGrid11.Cells[7,0] :='전공학과'  ;
   StringGrid11.Cells[8,0] :='부전공학과';
   StringGrid11.Cells[9,0] :='야간여부'  ;
   StringGrid11.Cells[10,0]:=''  ;
   StringGrid11.ColWidths[10]:=0;

   StringGrid11.ColWidths[0] := 50  ;
   StringGrid11.ColWidths[1] := 70  ;
   StringGrid11.ColWidths[2] := 70  ;
   StringGrid11.ColWidths[3] := 100  ;
   StringGrid11.ColWidths[4] := 150 ;
   StringGrid11.ColWidths[5] := 70  ;
   StringGrid11.ColWidths[6] := 70  ;
   StringGrid11.ColWidths[7] := 100 ;
   StringGrid11.ColWidths[8] := 100 ;
   StringGrid11.ColWidths[9] := 70  ;
   StringGrid11.ColWidths[10]:= 0   ;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT   A.ID , E.NM                                                                                                                                     ');
          SQl.Add('        , B.CODNAME  HRNM                                                                                                                                ');
          SQl.Add('        , A.SCHOOL_NM_CD                                                                                                                                 ');
          SQl.Add('        , case when isnull(A.SCHOLAR_SDTE,'''') <> '''' then                                                                                             ');
          SQl.Add('                   substring(A.SCHOLAR_SDTE,1,4) +''-''+ substring(A.SCHOLAR_SDTE,5,2) +''-''+substring(A.SCHOLAR_SDTE,7,2) else '''' end  SCHOLAR_SDTE  ');
          SQl.Add('        , case when isnull(A.SCHOLAR_EDTE,'''') <> '''' then                                                                                             ');
          SQl.Add('                   substring(A.SCHOLAR_EDTE,1,4) +''-''+ substring(A.SCHOLAR_EDTE,5,2) +''-''+substring(A.SCHOLAR_EDTE,7,2) else '''' end  SCHOLAR_EDTE  ');
          SQl.Add('        , case when isnull(C.CODNAME,'''') =''''  then isnull(A.SUBJECT_CD,'''')                                                                         ');
          SQl.Add('               else C.CODNAME end SUBJECT                                                                                                                ');
          SQl.Add('        , case when isnull(D.CODNAME,'''') =''''   then isnull(A.MAJ2_CD,'''')                                                                           ');
          SQl.Add('               else D.CODNAME end  MAJ2                                                                                                                  ');
          SQl.Add('        , case when isnull(A.DAY_NHT_CD,''N'') =''Y'' then ''야간'' else '''' end  DAY_NHT_CD                                                            ');
          SQl.Add('FROM GASCHOLT A,CCCODEST  B, CCCODEST C,CCCODEST D ,                                                                                                     ');
          SQl.Add('     GAINSAMT  E                                                                                                                                         ');
          SQl.Add('WHERE   A.ID =E.ID                                                                                                                                         ');
          SQl.Add('AND   A.SCHOLAR_CLS_CD =B.CCD                                                                                                                            ');
          SQl.Add('AND   B.CODEGUBN = ''021''                                                                                                                               ');
          SQl.Add('AND   A.SUBJECT_CD *=C.CCD                                                                                                                               ');
          SQl.Add('AND   C.CODEGUBN = ''023''                                                                                                                               ');
          SQl.Add('AND   A.MAJ2_CD *=D.CCD                                                                                                                                  ');
          SQl.Add('AND   D.CODEGUBN = ''023''                                                                                                                               ');

     //a.현재 재직자
         if cbx_jajik1.Checked =true then
         begin
          SQl.Add('AND  isnull(E.IN_DTE,''99999999'') <= convert(char(8),getdate(),112)                                                                                                   ');
          SQl.Add('AND (isnull(E.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(E.RET_DTE) IS NULL)                                              ');
         end ;

      //b.성명 또는 아이디로 조회
        if  trim(ed_ID1.Text) <> '' then
          begin
           SQl.Add('AND  (E.ID ='''+ trim(ed_ID1.Text)+''' or E.NM  ='''+ trim(ed_ID1.Text) +''' ) ');
          end;

      //c.단시간 제외
        if  cb_A.Checked =true then
         begin
           SQL.Add('AND substring(E.ID,1,1) < ''A''  ' );
         end;


          SQl.Add('order by  A.ID,A.SCHOLAR_CLS_CD    ');
          Open;
          first;

           if AQuery.RecordCount <= 0 then
              StringGrid11.RowCount := 2
           else
              StringGrid11.RowCount :=  1;

           i :=1;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid11.RowCount:=StringGrid11.RowCount + 1;
              StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(i);
              StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('ID').Value;
              StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').Value;
              StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('HRNM').Value;
              StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := AQuery.FieldByName('SCHOOL_NM_CD').Value;
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] := AQuery.FieldByName('SCHOLAR_SDTE').Value;
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] := AQuery.FieldByName('SCHOLAR_EDTE').Value;
              StringGrid11.Cells[ 7,StringGrid11.RowCount-1] := AQuery.FieldByName('SUBJECT').Value     ;
              StringGrid11.Cells[ 8,StringGrid11.RowCount-1] := AQuery.FieldByName('MAJ2').Value        ;
              StringGrid11.Cells[ 9,StringGrid11.RowCount-1] := AQuery.FieldByName('DAY_NHT_CD').Value  ;
              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      End;
      AQuery.Close;
      AQuery.Free;
 END
//1.학력  -end

//2.가족  -start
 ELSE IF rb_family.Checked = true THEN
 BEGIN
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   StringGrid11.row:=0;
   StringGrid11.ClearNormalCells;

   StringGrid11.ClearRows(1, StringGrid11.RowCount-1);


   StringGrid11.Cells[0,0] := 'No.';
   StringGrid11.Cells[1,0] :='개인번호'  ;
   StringGrid11.Cells[2,0] :='성명'      ;
   StringGrid11.Cells[3,0] :='가족성명'  ;
   StringGrid11.Cells[4,0] :='주민등록번호';
   StringGrid11.Cells[5,0] :='가족관계'    ;
   StringGrid11.Cells[6,0] :='직업'        ;
   StringGrid11.Cells[7,0] :='학력'        ;
   StringGrid11.Cells[8,0] :='';
   StringGrid11.Cells[9,0] :='';
   StringGrid11.Cells[10,0]:='';

   StringGrid11.ColWidths[0] := 50  ;
   StringGrid11.ColWidths[1] := 70  ;
   StringGrid11.ColWidths[2] := 70  ;
   StringGrid11.ColWidths[3] := 70  ;
   StringGrid11.ColWidths[4] := 100 ;
   StringGrid11.ColWidths[5] := 70  ;
   StringGrid11.ColWidths[6] := 100 ;
   StringGrid11.ColWidths[7] := 100 ;
   StringGrid11.ColWidths[8] := 0;
   StringGrid11.ColWidths[9] := 0;
   StringGrid11.ColWidths[10]:= 0;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT   A.ID , E.NM                          ');
          SQl.Add('         ,isnull(A.FAMLY_NM,'''') FAMLY_NM    ');
          SQl.Add('         ,isnull(A.SSN,'''')  SSN             ');
          SQl.Add('         ,isnull(C.CODNAME,'''') JOBNAME      ');
          SQl.Add('         ,isnull(A.JOB,'''') JOB              ');
          SQl.Add('         ,isnull(B.CODNAME,'''') SCHOLARNM    ');
          SQl.Add('         ,isnull(A.FAMLY_CD,'''') FAMLY_CD    ');
          SQl.Add('         ,isnull(A.SCHOLAR_CD,'''') SCHOLAR_CD');
          SQl.Add('         ,isnull(C.SORT, 99)  SORT            ');
          SQl.Add('FROM GAFAMLYT A,CCCODEST  B, CCCODEST C,      ');
          SQl.Add('     GAINSAMT  E                              ');
          SQl.Add('WHERE   A.ID =E.ID                            ');
          SQl.Add('AND     SCHOLAR_CD *=B.CCD                    ');
          SQl.Add('AND     B.CODEGUBN = ''021''                  ');
          SQl.Add('AND     FAMLY_CD *=C.CCD                      ');
          SQl.Add('AND     C.CODEGUBN = ''012''                  ');

     //a.현재 재직자
         if cbx_jajik1.Checked =true then
         begin
          SQl.Add('AND  isnull(E.IN_DTE,''99999999'') <= convert(char(8),getdate(),112)                                  ');
          SQl.Add('AND (isnull(E.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(E.RET_DTE) IS NULL)     ');
         end ;

      //b.성명 또는 아이디로 조회
        if  trim(ed_ID1.Text) <> '' then
          begin
           SQl.Add('AND  (E.ID ='''+ trim(ed_ID1.Text)+''' or E.NM  ='''+ trim(ed_ID1.Text) +''' ) ');
          end;

      //c.단시간 제외
        if  cb_A.Checked =true then
         begin
           SQL.Add('AND substring(E.ID,1,1) < ''A''  ' );
         end;


          SQl.Add('order by  A.ID,isnull(C.SORT, 99)    ');
          Open;
          first;

           if AQuery.RecordCount <= 0 then
              StringGrid11.RowCount := 2
           else
              StringGrid11.RowCount :=  1;

           i :=1;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid11.RowCount:=StringGrid11.RowCount + 1;
              StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(i);
              StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('ID').AsString      ;
              StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').AsString      ;
              StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('FAMLY_NM').AsString;
              StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := copy(AQuery.FieldByName('SSN').AsString,1,6)+'-'+ copy(AQuery.FieldByName('SSN').AsString,7,7);
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] := AQuery.FieldByName('JOBNAME').AsString ;
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] := AQuery.FieldByName('JOB').AsString     ;
              StringGrid11.Cells[ 7,StringGrid11.RowCount-1] := AQuery.FieldByName('SCHOLARNM').AsString ;
              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      End;
      AQuery.Close;
      AQuery.Free;
 END
//2.가족 -end

//3.자격면허  -start
 ELSE IF rb_licence.Checked = true THEN
 BEGIN
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   StringGrid11.row:=0;
   StringGrid11.ClearNormalCells;

   StringGrid11.ClearRows(1, StringGrid11.RowCount-1);


   StringGrid11.Cells[0,0] := 'No.';
   StringGrid11.Cells[1,0] :='개인번호'  ;
   StringGrid11.Cells[2,0] :='성명'      ;
   StringGrid11.Cells[3,0] :='자격면허명'      ;
   StringGrid11.Cells[4,0] :='취득일자'        ;
   StringGrid11.Cells[5,0] :='자격면허인가번호';
   StringGrid11.Cells[6,0] :='발행기관'        ;
   StringGrid11.Cells[7,0] :='';
   StringGrid11.Cells[8,0] :='';
   StringGrid11.Cells[9,0] :='';
   StringGrid11.Cells[10,0]:='';

   StringGrid11.ColWidths[0] := 50  ;
   StringGrid11.ColWidths[1] := 70  ;
   StringGrid11.ColWidths[2] := 70  ;
   StringGrid11.ColWidths[3] := 150  ;
   StringGrid11.ColWidths[4] := 100  ;
   StringGrid11.ColWidths[5] := 100  ;
   StringGrid11.ColWidths[6] := 100  ;
   StringGrid11.ColWidths[7] :=0;
   StringGrid11.ColWidths[8] :=0;
   StringGrid11.ColWidths[9] :=0;
   StringGrid11.ColWidths[10]:=0;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.ID , E.NM                                                       ');
          SQl.Add('      ,case when isnull(C.CODNAME,'''') ='''' then ''''                  ');
          SQl.Add('       else C.CODNAME end   LIC_NM                                       ');
          SQl.Add('      ,case when isnull(A.LIC_ACQ_DTE,'''') <> '''' then                 ');
          SQl.Add('                 substring(A.LIC_ACQ_DTE,1,4) +''-''+                    ');
          SQl.Add('                 substring(A.LIC_ACQ_DTE,5,2) +''-''+                    ');
          SQl.Add('                 substring(A.LIC_ACQ_DTE,7,2) else '''' end  LIC_ACQ_DTE ');
          SQl.Add('      ,isnull(LIC_NO,'''') LIC_NO                                        ');
          SQl.Add('      ,isnull(ORGN_NM,'''') ORGN_NM                                      ');
          SQl.Add('FROM GAQULICT A  ,CCCODEST  C ,                                          ');
          SQl.Add('     GAINSAMT  E                        ');
          SQl.Add('WHERE   A.ID =E.ID                      ');
          SQl.Add('AND    LIC_CD *=C.CCD                   ');
          SQl.Add('AND   C.CODEGUBN = ''024''              ');

     //a.현재 재직자
         if cbx_jajik1.Checked =true then
         begin
          SQl.Add('AND  isnull(E.IN_DTE,''99999999'') <= convert(char(8),getdate(),112)                                  ');
          SQl.Add('AND (isnull(E.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(E.RET_DTE) IS NULL)     ');
         end ;

      //b.성명 또는 아이디로 조회
        if  trim(ed_ID1.Text) <> '' then
          begin
           SQl.Add('AND  (E.ID ='''+ trim(ed_ID1.Text)+''' or E.NM  ='''+ trim(ed_ID1.Text) +''' ) ');
          end;

      //c.단시간 제외
        if  cb_A.Checked =true then
         begin
           SQL.Add('AND substring(E.ID,1,1) < ''A''  ' );
         end;


          SQl.Add('order by  A.ID  ');
          Open;
          first;

           if AQuery.RecordCount <= 0 then
              StringGrid11.RowCount := 2
           else
              StringGrid11.RowCount :=  1;

           i :=1;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid11.RowCount:=StringGrid11.RowCount + 1;
              StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(i);
              StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('ID').AsString      ;
              StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').AsString      ;
              StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('LIC_NM').AsString;
              StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := AQuery.FieldByName('LIC_ACQ_DTE').AsString ;
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] := AQuery.FieldByName('LIC_NO').AsString     ;
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] := AQuery.FieldByName('ORGN_NM').AsString ;
              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      End;
      AQuery.Close;
      AQuery.Free;
 END
//3.자격면허 -end

//4.상훈  -start
 ELSE IF rb_prize.Checked = true THEN
 BEGIN
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   StringGrid11.row:=0;
   StringGrid11.ClearNormalCells;

   StringGrid11.ClearRows(1, StringGrid11.RowCount-1);


   StringGrid11.Cells[0,0] := 'No.';
   StringGrid11.Cells[1,0] :='개인번호'  ;
   StringGrid11.Cells[2,0] :='성명'      ;
   StringGrid11.Cells[3,0] :='수여일자'  ;
   StringGrid11.Cells[4,0] :='상훈명'    ;
   StringGrid11.Cells[5,0] :='수여기관'  ;
   StringGrid11.Cells[6,0] :='가점'      ;
   StringGrid11.Cells[7,0] :='당시직종'  ;
   StringGrid11.Cells[8,0] :='당시직급'  ;
   StringGrid11.Cells[9,0] :='소속부서'  ;
   StringGrid11.Cells[10,0]:='비고'      ;

   StringGrid11.ColWidths[0] := 50  ;
   StringGrid11.ColWidths[1] := 70  ;
   StringGrid11.ColWidths[2] := 70  ;
   StringGrid11.ColWidths[3] := 70  ;
   StringGrid11.ColWidths[4] := 100  ;
   StringGrid11.ColWidths[5] := 100  ;
   StringGrid11.ColWidths[6] := 70  ;
   StringGrid11.ColWidths[7] := 100  ;
   StringGrid11.ColWidths[8] := 100  ;
   StringGrid11.ColWidths[9] := 100  ;
   StringGrid11.ColWidths[10]:= 100  ;


    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.ID , G.NM                                           ');
          SQl.Add('      , case when isnull(A.GIV_DTE,'''') <> '''' then        ');
          SQl.Add('           substring(A.GIV_DTE,1,4) +''-''+                  ');
          SQl.Add('           substring(A.GIV_DTE,5,2) +''-''+                  ');
          SQl.Add('           substring(A.GIV_DTE,7,2) else '''' end  GIV_DTE   ');
          SQl.Add('      , B.CODNAME  AWARNM                                    ');
          SQl.Add('      , C.CODNAME  GIVNM                                     ');
          SQl.Add('      , isnull(A.ADDPTS,0)      ADDPTS                       ');
          SQl.Add('      , isnull(D.CODNAME,'''')  JOBNM                        ');
          SQl.Add('      , isnull(E.CODNAME,'''')  POSNM                        ');
          SQl.Add('      , isnull(F.DEPT_NM,'''')  DEPT_NM                      ');
          SQl.Add('      , isnull(A.REM,'''')   REM                             ');
          SQl.Add('FROM GAAWARDT A, CCCODEST  B, CCCODEST C,                    ');
          SQl.Add('     CCCODEST  D, CCCODEST E ,CCDEPART F,                    ');
          SQl.Add('     GAINSAMT  G                        ');
          SQl.Add('WHERE   A.ID =G.ID                      ');
          SQl.Add('AND A.AWARD_CD      *=B.CCD             ');
          SQl.Add('AND  B.CODEGUBN      = ''044''          ');
          SQl.Add('AND  A.GIV_ORGN_CD  *=C.CCD             ');
          SQl.Add('AND  C.CODEGUBN      = ''032''          ');
          SQl.Add('AND  A.THN_JOBTYPE_CD*=D.CCD            ');
          SQl.Add('AND  D.CODEGUBN       = ''005''         ');
          SQl.Add('AND  A.THN_POSRK_CD   *=E.CCD           ');
          SQl.Add('AND  E.CODEGUBN        = ''007''        ');
          SQl.Add('AND  A.THN_DEPT_CD    *=F.DEPT_CD       ');

     //a.현재 재직자
         if cbx_jajik1.Checked =true then
         begin
          SQl.Add('AND  isnull(G.IN_DTE,''99999999'') <= convert(char(8),getdate(),112)                                  ');
          SQl.Add('AND (isnull(G.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(G.RET_DTE) IS NULL)     ');
         end ;

      //b.성명 또는 아이디로 조회
        if  trim(ed_ID1.Text) <> '' then
          begin
           SQl.Add('AND  (G.ID ='''+ trim(ed_ID1.Text)+''' or G.NM  ='''+ trim(ed_ID1.Text) +''' ) ');
          end;

      //c.단시간 제외
        if  cb_A.Checked =true then
         begin
           SQL.Add('AND substring(G.ID,1,1) < ''A''  ' );
         end;


          SQl.Add('order by  A.ID  ');
          Open;
          first;

           if AQuery.RecordCount <= 0 then
              StringGrid11.RowCount := 2
           else
              StringGrid11.RowCount :=  1;

           i :=1;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid11.RowCount:=StringGrid11.RowCount + 1;
              StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(i);
              StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('ID').AsString      ;
              StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').AsString      ;
              StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('GIV_DTE').AsString ;
              StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := AQuery.FieldByName('AWARNM').AsString  ;
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] := AQuery.FieldByName('GIVNM').AsString   ;
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] := FloatToStr(AQuery.FieldByName('ADDPTS').Value) ;
              StringGrid11.Cells[ 7,StringGrid11.RowCount-1] := AQuery.FieldByName('JOBNM').AsString   ;
              StringGrid11.Cells[ 8,StringGrid11.RowCount-1] := AQuery.FieldByName('POSNM').AsString   ;
              StringGrid11.Cells[ 9,StringGrid11.RowCount-1] := AQuery.FieldByName('DEPT_NM').AsString ;
              StringGrid11.Cells[10,StringGrid11.RowCount-1] := AQuery.FieldByName('REM').AsString     ;

              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      End;
      AQuery.Close;
      AQuery.Free;
 END
//4.상훈 -end

//5.징계  -start
 ELSE IF rb_punish.Checked = true THEN
 BEGIN
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   StringGrid11.row:=0;
   StringGrid11.ClearNormalCells;

   StringGrid11.ClearRows(1, StringGrid11.RowCount-1);


   StringGrid11.Cells[0,0] := 'No.';
   StringGrid11.Cells[1,0] :='개인번호'  ;
   StringGrid11.Cells[2,0] :='성명'      ;
   StringGrid11.Cells[3,0] :='징계일자'  ;
   StringGrid11.Cells[4,0] :='징계구분'  ;
   StringGrid11.Cells[5,0] :='징계종료'  ;
   StringGrid11.Cells[6,0] :='당시직종'  ;
   StringGrid11.Cells[7,0] :='당시직급'  ;
   StringGrid11.Cells[8,0] :='소속부서'  ;
   StringGrid11.Cells[9,0] :='징계내역'  ;
   StringGrid11.Cells[10,0]:='';
   StringGrid11.ColWidths[0] := 50  ;
   StringGrid11.ColWidths[1] := 70  ;
   StringGrid11.ColWidths[2] := 70  ;
   StringGrid11.ColWidths[3] := 70  ;
   StringGrid11.ColWidths[4] := 70  ;
   StringGrid11.ColWidths[5] := 70  ;
   StringGrid11.ColWidths[6] := 70  ;
   StringGrid11.ColWidths[7] := 70  ;
   StringGrid11.ColWidths[8] := 70  ;
   StringGrid11.ColWidths[9] := 100  ;
   StringGrid11.ColWidths[10]:=0;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.ID , G.NM                                                    ');
          SQl.Add('      , case when isnull(A.DTE,'''') <> '''' then                     ');
          SQl.Add('               substring(A.DTE,1,4) +''-''+                           ');
          SQl.Add('               substring(A.DTE,5,2) +''-''+                           ');
          SQl.Add('               substring(A.DTE,7,2) else '''' end  PUNDTE             ');
          SQl.Add('      ,   B.CODNAME PUNNM                                             ');
          SQl.Add('      , case when isnull(A.EDTE,'''') <> '''' then                    ');
          SQl.Add('               substring(A.EDTE,1,4) +''-''+                          ');
          SQl.Add('               substring(A.EDTE,5,2) +''-''+                          ');
          SQl.Add('               substring(A.EDTE,7,2) else '''' end  PUNEDTE           ');
          SQl.Add('      ,  isnull(D.CODNAME,'''')  JOBNM                                ');
          SQl.Add('      ,  isnull(E.CODNAME,'''')  POSNM                                ');
          SQl.Add('      ,  isnull(F.DEPT_NM,'''')  DEPT_NM                              ');
          SQl.Add('      ,   A.CTNT                                         ');
          SQl.Add(' FROM GAPUNSHT A, CCCODEST  B,CCCODEST  D, CCCODEST E ,  CCDEPART F   ');
          SQl.Add('     ,GAINSAMT  G                       ');
          SQl.Add('WHERE   A.ID =G.ID                      ');
          SQl.Add('AND  A.CD *=B.CCD                ');
          SQl.Add('AND   B.CODEGUBN = ''033''       ');
          SQl.Add('AND  A.JOBTYPE_CD *=D.CCD        ');
          SQl.Add('AND  D.CODEGUBN = ''005''        ');
          SQl.Add('AND  A.POSRK_CD *=E.CCD          ');
          SQl.Add('AND  E.CODEGUBN = ''007''        ');
          SQl.Add('AND  A.DEPT_CD *=F.DEPT_CD       ');

     //a.현재 재직자
         if cbx_jajik1.Checked =true then
         begin
          SQl.Add('AND  isnull(G.IN_DTE,''99999999'') <= convert(char(8),getdate(),112)                                  ');
          SQl.Add('AND (isnull(G.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(G.RET_DTE) IS NULL)     ');
         end ;

      //b.성명 또는 아이디로 조회
        if  trim(ed_ID1.Text) <> '' then
          begin
           SQl.Add('AND  (G.ID ='''+ trim(ed_ID1.Text)+''' or G.NM  ='''+ trim(ed_ID1.Text) +''' ) ');
          end;

      //c.단시간 제외
        if  cb_A.Checked =true then
         begin
           SQL.Add('AND substring(G.ID,1,1) < ''A''  ' );
         end;


          SQl.Add('order by  A.ID  ');
          Open;
          first;

           if AQuery.RecordCount <= 0 then
              StringGrid11.RowCount := 2
           else
              StringGrid11.RowCount :=  1;

           i :=1;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid11.RowCount:=StringGrid11.RowCount + 1;
              StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(i);
              StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('ID').AsString      ;
              StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').AsString      ;
              StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('PUNDTE').AsString  ;
              StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := AQuery.FieldByName('PUNNM').AsString   ;
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] := AQuery.FieldByName('PUNEDTE').AsString  ;
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] := AQuery.FieldByName('JOBNM').AsString   ;
              StringGrid11.Cells[ 7,StringGrid11.RowCount-1] := AQuery.FieldByName('POSNM').AsString   ;
              StringGrid11.Cells[ 8,StringGrid11.RowCount-1] := AQuery.FieldByName('DEPT_NM').AsString ;
              StringGrid11.Cells[ 9,StringGrid11.RowCount-1] := AQuery.FieldByName('CTNT').AsString     ;
              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      End;
      AQuery.Close;
      AQuery.Free;
 END
//5.징계-end
//6.경력 -start
 ELSE IF rb_histo.Checked = true THEN
 BEGIN
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   StringGrid11.row:=0;
   StringGrid11.ClearNormalCells;

   StringGrid11.ClearRows(1, StringGrid11.RowCount-1);


   StringGrid11.Cells[0,0] := 'No.'      ;
   StringGrid11.Cells[1,0] :='개인번호'  ;
   StringGrid11.Cells[2,0] :='성명'      ;
   StringGrid11.Cells[3,0] :='시작일자 ' ;
   StringGrid11.Cells[4,0] :='종료일자'  ;
   StringGrid11.Cells[5,0] :='근무처명'  ;
   StringGrid11.Cells[6,0] :='직명'      ;
   StringGrid11.Cells[7,0] :='환산비율'  ;
   StringGrid11.Cells[8,0] :='';
   StringGrid11.Cells[9,0] :='';
   StringGrid11.Cells[10,0]:='';

   StringGrid11.ColWidths[0] := 50  ;
   StringGrid11.ColWidths[1] := 70  ;
   StringGrid11.ColWidths[2] := 70  ;
   StringGrid11.ColWidths[3] := 100  ;
   StringGrid11.ColWidths[4] := 100  ;
   StringGrid11.ColWidths[5] := 100  ;
   StringGrid11.ColWidths[6] := 100  ;
   StringGrid11.ColWidths[7] := 80 ;
   StringGrid11.ColWidths[8] :=0;
   StringGrid11.ColWidths[9] :=0;
   StringGrid11.ColWidths[10]:=0;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT  A.ID                                                     ');
          SQl.Add('        ,E.NM                                                     ');
          SQl.Add('        ,case when isnull(A.CRR_SDTE,'''') <> '''' then           ');
          SQl.Add('           substring(A.CRR_SDTE,1,4) +''-''+                      ');
          SQl.Add('           substring(A.CRR_SDTE,5,2) +''-''+                      ');
          SQl.Add('           substring(A.CRR_SDTE,7,2) else '''' end  CRR_SDTE      ');
          SQl.Add('        ,case when isnull(A.CRR_EDTE,'''') <> '''' then           ');
          SQl.Add('           substring(A.CRR_EDTE,1,4) +''-''+                      ');
          SQl.Add('           substring(A.CRR_EDTE,5,2) +''-''+                      ');
          SQl.Add('           substring(A.CRR_EDTE,7,2) else '''' end  CRR_EDTE      ');
          SQl.Add('        ,A.WKAT_NM                                                ');
          SQl.Add('        ,A.JOB                                                    ');
          SQl.Add('        ,isnull(A.CONV_RAT,0)  CONV_RAT                           ');
          SQl.Add('        ,A.SEQ                                                    ');
          SQl.Add(' FROM GAWOIWKT   A   , GAINSAMT E                                 ');
          SQl.Add(' WHERE   A.ID =E.ID                                               ');

     //a.현재 재직자
         if cbx_jajik1.Checked =true then
         begin
          SQl.Add('AND  isnull(E.IN_DTE,''99999999'') <= convert(char(8),getdate(),112)                                  ');
          SQl.Add('AND (isnull(E.RET_DTE,''99999999'') >=convert(char(8),getdate(),112) OR RTRIM(E.RET_DTE) IS NULL)     ');
         end ;

      //b.성명 또는 아이디로 조회
        if  trim(ed_ID1.Text) <> '' then
          begin
           SQl.Add('AND  (E.ID ='''+ trim(ed_ID1.Text)+''' or E.NM  ='''+ trim(ed_ID1.Text) +''' ) ');
          end;

      //c.단시간 제외
        if  cb_A.Checked =true then
         begin
           SQL.Add('AND substring(E.ID,1,1) < ''A''  ' );
         end;
          SQl.Add(' ORDER BY  A.ID    ,A.CRR_SDTE                                    ');
          Open;
          first;

           if AQuery.RecordCount <= 0 then
              StringGrid11.RowCount := 2
           else
              StringGrid11.RowCount :=  1;

           i :=1;
           If AQuery.RecordCount > 0 Then
           Repeat
              StringGrid11.RowCount:=StringGrid11.RowCount + 1;
              StringGrid11.Cells[ 0,StringGrid11.RowCount-1] := IntToStr(i);
              StringGrid11.Cells[ 1,StringGrid11.RowCount-1] := AQuery.FieldByName('ID').AsString       ;
              StringGrid11.Cells[ 2,StringGrid11.RowCount-1] := AQuery.FieldByName('NM').AsString       ;
              StringGrid11.Cells[ 3,StringGrid11.RowCount-1] := AQuery.FieldByName('CRR_SDTE').AsString ;
              StringGrid11.Cells[ 4,StringGrid11.RowCount-1] := AQuery.FieldByName('CRR_EDTE').AsString ;
              StringGrid11.Cells[ 5,StringGrid11.RowCount-1] := AQuery.FieldByName('WKAT_NM').AsString  ;
              StringGrid11.Cells[ 6,StringGrid11.RowCount-1] := AQuery.FieldByName('JOB').AsString     ;
              StringGrid11.Cells[ 7,StringGrid11.RowCount-1] := FloatToStr(AQuery.FieldByName('CONV_RAT').Value)     ;
              inc(i);
              AQuery.Next;
            Until AQuery.Eof;
      End;
      AQuery.Close;
      AQuery.Free;
 END ;
//6.경력 -end


end;

end.
