unit GAENTERADM;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, Buttons, CheckLst, ComCtrls, Grids,
  BaseGrid, AdvGrid, AdvCGrid, Mask, RzButton, ExtCtrls,ActiveX,comobj,DBTables,
  AdvObj;

type
  TGAENTERADMT = class(TForm)
    PageControl2: TPageControl;
    TabSheet1: TTabSheet;
    Panel36: TPanel;
    GroupBox2: TGroupBox;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label26: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    ed_id: TEdit;
    cb_deptcds: TComboBox;
    GroupBox3: TGroupBox;
    Panel7: TPanel;
    Label11: TLabel;
    lb_count: TLabel;
    MaskEditANF: TMaskEdit;
    MaskEditANT: TMaskEdit;
    Panel4: TPanel;
    cb_late: TComboBox;
    cb_depts: TComboBox;
    StringGrid1: TAdvColumnGrid;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    Panel16: TPanel;
    Animate3: TAnimate;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    Label10: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    DTP3: TDateTimePicker;
    ed_seid: TEdit;
    MaskEdit4: TMaskEdit;
    pl_name: TPanel;
    DTP4: TDateTimePicker;
    MaskEdit5: TMaskEdit;
    pl_deptname: TPanel;
    ed_reason: TEdit;
    Panel2: TPanel;
    GroupBox8: TGroupBox;
    btn_search2: TRzBitBtn;
    btn_idsave: TRzBitBtn;
    TabSheet3: TTabSheet;
    Panel22: TPanel;
    Panel1: TPanel;
    TabSheet4: TTabSheet;
    pl_Input: TPanel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    lb_su: TLabel;
    Label15: TLabel;
    CListBox1: TCheckListBox;
    bbt_inserDate: TBitBtn;
    bbt_save: TBitBtn;
    DTPM1: TDateTimePicker;
    DTPM2: TDateTimePicker;
    GroupBox1: TGroupBox;
    AdvCGrid: TAdvColumnGrid;
    OpenDialog1: TOpenDialog;
    sbFName: TStatusBar;
    Bevel1: TBevel;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    Bevel2: TBevel;
    Bevel3: TBevel;
    StaticText3: TStaticText;
    Bevel4: TBevel;
    Bevel5: TBevel;
    Bevel6: TBevel;
    Bevel7: TBevel;
    StaticText4: TStaticText;
    StaticText5: TStaticText;
    StaticText6: TStaticText;
    StaticText7: TStaticText;
    Label1: TLabel;
    AQuery: TADOQuery;
    Label2: TLabel;
    pl_Wait1: TPanel;
    Label17: TLabel;
    Animate2: TAnimate;
    GroupBox4: TGroupBox;
    GroupBox5: TGroupBox;
    DTP_from: TDateTimePicker;
    DTP_to: TDateTimePicker;
    Label9: TLabel;
    pl_Wait11: TPanel;
    Label3: TLabel;
    Animate4: TAnimate;
    btn_open: TRzBitBtn;
    btn_save: TRzBitBtn;
    btn_Clear: TRzBitBtn;
    btn_search: TRzBitBtn;
    btn_delete: TRzBitBtn;
    btn_exit: TRzBitBtn;
    ed_NM: TEdit;
    GroupBox9: TGroupBox;
    GroupBox10: TGroupBox;
    btn_exit1: TRzBitBtn;
    btn_excel: TRzBitBtn;
    btn_search1: TRzBitBtn;
    pl_Wait3: TPanel;
    Label12: TLabel;
    Animate5: TAnimate;
    Label13: TLabel;
    Bevel8: TBevel;
    Label14: TLabel;
    ed_ID1: TEdit;
    ed_NM1: TEdit;
    cbx_chul: TCheckBox;
    cbx_tae: TCheckBox;
    Label4: TLabel;
    BQuery: TADOQuery;
    Label5: TLabel;
    ed_reason1: TEdit;
    MaskEdit1: TMaskEdit;
    MaskEdit2: TMaskEdit;
    btn_iddel: TRzBitBtn;
    Label7: TLabel;
    cb_day: TComboBox;
    Panel3: TPanel;
    Panel5: TPanel;
    DTP_GET: TDateTimePicker;
    cbx_chul1: TCheckBox;
    cbx_tae1: TCheckBox;
    cb_chustat: TComboBox;
    cb_taestat: TComboBox;
    TabSheet2: TTabSheet;
    GroupBox11: TGroupBox;
    GroupBox12: TGroupBox;
    btn_exit3: TRzBitBtn;
    btn_excel3: TRzBitBtn;
    btn_search3: TRzBitBtn;
    Panel8: TPanel;
    GroupBox13: TGroupBox;
    Label19: TLabel;
    Label23: TLabel;
    DTP13: TDateTimePicker;
    DTP23: TDateTimePicker;
    MaskEditANF3: TMaskEdit;
    MaskEditANT3: TMaskEdit;
    StringGrid3: TAdvColumnGrid;
    Panel9: TPanel;
    Animate6: TAnimate;
    pl_Wait23: TPanel;
    Animate7: TAnimate;
    Label16: TLabel;
    ed_id3: TEdit;
    ed_NM3: TEdit;
    Label18: TLabel;
    Label25: TLabel;
    Label27: TLabel;
    procedure btn_openClick(Sender: TObject);
    procedure btn_exitClick(Sender: TObject);
    procedure btn_saveClick(Sender: TObject);
    procedure btn_ClearClick(Sender: TObject);
    procedure btn_searchClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btn_deleteClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ed_idKeyPress(Sender: TObject; var Key: Char);
    procedure ed_idExit(Sender: TObject);
    procedure btn_excelClick(Sender: TObject);
    procedure btn_search2Click(Sender: TObject);
    procedure ed_ID1Exit(Sender: TObject);
    procedure ed_ID1KeyPress(Sender: TObject; var Key: Char);
    procedure btn_search1Click(Sender: TObject);
    procedure StringGrid1DblClick(Sender: TObject);
    procedure bbt_inserDateClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure btn_idsaveClick(Sender: TObject);
    procedure ed_seidExit(Sender: TObject);
    procedure ed_seidKeyPress(Sender: TObject; var Key: Char);
    procedure btn_iddelClick(Sender: TObject);
    procedure StringGrid1GetCellColor(Sender: TObject; ARow, ACol: Integer;
      AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure DTP2Exit(Sender: TObject);
    procedure btn_exit3Click(Sender: TObject);
    procedure btn_excel3Click(Sender: TObject);
    procedure btn_search3Click(Sender: TObject);
    procedure ed_id3Exit(Sender: TObject);
    procedure ed_id3KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
      procedure ClearStringGride;
      procedure InitControl;

  function getBeForeMonth(bfMonth, sDate: string): string;
  function deptcd_select(var v_cd, v_nm :Variant ) :  LongInt;

    procedure Gainsamt_Search(sID: string);
    procedure Gainsamt_Search1(sID: string);
    procedure Gainsamt_Search2(sID: string);
    procedure Gainsamt_Search3(sID: string);

  function Insert_GAWORKDAY(WORK_YEAR, INDTE1 : string; YEAR:integer ): Integer;

  function search_enttime(var v_from, v_to, v_dept , v_id ,v_gubun ,v_day  :String ;
                          var va_COST_UNT_CD , va_DEPT_NM , va_BIOID , va_NM ,
                              va_ENTDATE     , va_ENT     , va_TIME  , va_SAYU ,
                               va_TIME1      , va_SAYU1   , va_TIME2 , va_SAYU2,
                               va_TIME3      , va_SAYU3   , va_SAYU4 ,
                               va_CH         , va_CH1 :Variant  ) :  LongInt;

  function search_COUNT(  var v_from, v_to ,v_id                   :String ;
                          var va_BIOID , va_NM     , va_GYUGEN,
                              va_CHUL  , va_JIGAK  , va_CHULMI,
                              va_TAE   , va_JOGITAE, va_TAEMI ,
                              va_JUMAL , va_GITA
                              :Variant  ) :  LongInt;

  public
    { Public declarations }
  end;

var
  GAENTERADMT: TGAENTERADMT;

implementation

uses GADMCOT, mUtils, Math, GA1001T;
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

procedure Value_Inserts(Query : TQuery; FieldNo : Integer; var data: Variant);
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

procedure TGAENTERADMT.btn_exitClick(Sender: TObject);
begin
  Close;
end;

procedure TGAENTERADMT.btn_openClick(Sender: TObject);
var
  ARow: Integer;
begin
   if OpenDialog1.Execute then
   begin
      try
         Screen.Cursor := crHourGlass;
         AdvCGrid.Clear;
         sbFName.Panels.Items[0].Text := OpenDialog1.FileName;
         Self.Update;
         AdvCGrid.LoadFromXLS(OpenDialog1.FileName);
         For ARow := 0 to AdvCGrid.ColCount - 1 do
         begin
            AutoSizeGridColumnSync(AdvCGrid, ARow);
         end;
      finally
         Screen.Cursor := crDefault;
      end;
   end;
//파일을 열고 저장할지를 물어본다 -start
if MessageDlg( 'DB저장 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
begin
 btn_saveClick(sender);
end
else
begin
 exit;
end;
//파일을 열고 저장할지를 물어본다 -end
end;

procedure TGAENTERADMT.btn_ClearClick(Sender: TObject);
begin
   ClearStringGride;

   exit;
   if OpenDialog1.Execute then
   begin
      AdvCGrid.LoadFromCSV(OpenDialog1.FileName);
   end;
end;

procedure TGAENTERADMT.ClearStringGride;
var
   i, j: Integer;
begin

   for i := 0 to AdvCGrid.ColCount - 1 do
   begin
      for j := 0 to AdvCGrid.RowCount - 1 do
      begin
         AdvCGrid.Cells[i, j] := '';
      end;
   end;
end;

procedure TGAENTERADMT.btn_saveClick(Sender: TObject);
var i     : integer ;
s_ASSIGUB : string;
begin

//1.업로드 열기하여 그리드에 뿌려진 내역의 첫번째 값이 있는지 확인한다 -start
 if  AdvCGrid.Cells[0,1] = '' then
  begin
  showmessage('자료가 존재하지 않습니다!');
  exit;
  end;
//1.업로드 열기하여 그리드에 뿌려진 내역의 첫번째 값이 있는지 확인한다 -end

//2.저장하기전에 건수를 보여주고 실행할지를 물어보고 저장한다.-start
//if MessageDlg( IntToStr(AdvCGrid.RowCount-1)+'건 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
if MessageDlg( '저장하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
begin

 pl_Wait1.Visible := True;
 Application.ProcessMessages;
 sysDelay(1);

   FOR i := 1 to AdvCGrid.RowCount-1 do
    BEGIN
     IF  (AdvCGrid.Cells[1,i]  <> '') and (length(AdvCGrid.Cells[1,i]) = 7) THEN
      BEgin
         if trim(AdvCGrid.Cells[ 6,i]) ='출근' then
            s_ASSIGUB := '1'
         else if trim(AdvCGrid.Cells[ 6,i]) ='퇴근' then
            s_ASSIGUB := '2' ;

      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn;

       With AQuery Do
          Begin
            Close;
            sql.Clear;
            Sql.Add('IF NOT EXISTS  (                                              ');
            sql.Add('   SELECT  ENTDATE                                            ');
            sql.Add('   FROM GAENTERADM                                            ');
            sql.Add('   WHERE ID         =''' +AdvCGrid.Cells[ 1,i] + '''          ');
            sql.Add('   AND   ENTDATE    =''' +AdvCGrid.Cells[ 0,i] + '''      )   ');
            sql.Add('Begin                                                         ');
            sql.Add('INSERT INTO GAENTERADM ( ENTDATE                              ');
            sql.Add('                        ,ID                                   ');
            sql.Add('                        ,NM                                   ');
            sql.Add('                        ,HOSPNM                               ');
            sql.Add('                        ,DEPTNM                               ');
           // sql.Add('                        ,GAENGB                               ');
            sql.Add('                        ,ASSINM                               ');
            sql.Add('                        ,ASSIGUBN                             ');
            sql.Add('                        ,MAGAM                                ');
            sql.Add('                        ,WORKDATE                             ');
            sql.Add('                        ,WORKID    )                          ');
            sql.Add('    VALUES (  ''' +AdvCGrid.Cells[ 0,i] + '''                 ');
            sql.Add('            , ''' +AdvCGrid.Cells[ 1,i] + '''                 ');
            sql.Add('            , ''' +AdvCGrid.Cells[ 2,i] + '''                 ');
            sql.Add('            , ''' +AdvCGrid.Cells[ 3,i] + '''                 ');
            sql.Add('            , ''' +AdvCGrid.Cells[ 4,i] + '''                 ');
           // sql.Add('            , ''' +AdvCGrid.Cells[ 5,i] + '''                 ');
            sql.Add('            , ''' +AdvCGrid.Cells[ 6,i] + '''                 ');
            sql.Add('            , ''' + s_ASSIGUB           + '''                 ');
            sql.Add('            ,  ''1''                                          ');
            sql.Add('            ,  getdate()                                      ');
            sql.Add('            ,  :v_EDIT_ID                               )     ');
            sql.Add('    RETURN                                                    ');
            sql.Add(' End                                                          ');

             Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           ExecSQL;
        End;
         AQuery.Close;
         AQuery.Free;
      ENd;
   END;
  pl_Wait1.Visible := False;
  Screen.Cursor := crDefault;

  showmessage('저장이 완료되었습니다.');

end
else
begin
 showmessage('저장을 취소하셨습니다.');
 exit;
end;
end;

procedure TGAENTERADMT.btn_searchClick(Sender: TObject);
var
v_from , v_to ,sID :string;
begin

  pl_Wait3.Visible := True;
  Application.ProcessMessages;
  sysDelay(1);

 v_from  :=  DateToStr2(DTP_from.Date) ;
 v_to    :=  DateToStr2(DTP_to.Date +1) ;
 sID     :=  trim(ed_ID1.text) ;

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   AdvCGrid.row:=0;
   AdvCGrid.ClearNormalCells;

   AdvCGrid.ClearRows(1, AdvCGrid.RowCount-1);

   AdvCGrid.Cells[0,0] :='일 시'      ;
   AdvCGrid.Cells[1,0] :='사원 번호'  ;
   AdvCGrid.Cells[2,0] :='사용자 명'  ;
   AdvCGrid.Cells[3,0] :='구분'       ;
   AdvCGrid.Cells[4,0] :='근무 부서'  ;
   AdvCGrid.Cells[5,0] :='근무 일정'  ;
   AdvCGrid.Cells[6,0] :='근무 회사'  ;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT  ENTDATE       ,              ');
          SQl.Add('        ID            ,              ');
          SQl.Add('        NM            ,              ');
          SQl.Add('        HOSPNM        ,              ');
          SQl.Add('        DEPTNM        ,              ');
          SQl.Add('        ''기본근무''  ,              ');
          SQl.Add('        ASSINM                       ');
          SQl.Add('FROM  GAENTERADM                     ');
          SQl.Add('WHERE ENTDATE >=''' + v_from + '''   ');
          SQl.Add('AND   ENTDATE < ''' + v_to + '''     ');
          if  sID <> '' then
          begin
          SQl.Add('AND (ID = ''' + sID  + '''           ');
          SQl.Add(' OR upper(NM)= upper('''+ sID+ ''')) ');
          end;
          SQl.Add('AND   ISNULL(MAGAM,'''') =''1''      ');
          SQl.Add('ORDER BY ENTDATE, ID                 ');
          Open;

         first;

           if AQuery.RecordCount <= 0 then
             begin
              AdvCGrid.RowCount := 2 ;
              showmessage('자료가 없습니다!');
             end
           else
              begin
              AdvCGrid.RowCount :=  1;
              end;

           If AQuery.RecordCount > 0 Then
           Repeat
              AdvCGrid.RowCount:=AdvCGrid.RowCount + 1;
              AdvCGrid.Cells[0,AdvCGrid.RowCount-1] := AQuery.Fields[0].AsString;
              AdvCGrid.Cells[1,AdvCGrid.RowCount-1] := AQuery.Fields[1].AsString;
              AdvCGrid.Cells[2,AdvCGrid.RowCount-1] := AQuery.Fields[2].AsString;
              AdvCGrid.Cells[3,AdvCGrid.RowCount-1] := AQuery.Fields[6].AsString;
              AdvCGrid.Cells[4,AdvCGrid.RowCount-1] := AQuery.Fields[4].AsString;
              AdvCGrid.Cells[5,AdvCGrid.RowCount-1] := AQuery.Fields[5].AsString;
              AdvCGrid.Cells[6,AdvCGrid.RowCount-1] := AQuery.Fields[3].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
      pl_Wait3.Visible := False;

end;

function TGAENTERADMT.getBeForeMonth(bfMonth, sDate: string): string;
var
    wADOQuery: TADOQuery;
    iResult, Calc_Month: string;
begin
    iResult := '';
    Calc_Month := '';
    wADOQuery :=TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;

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

function TGAENTERADMT.deptcd_select(var v_cd, v_nm :Variant):  LongInt;
var
   AQuery: TADOQuery;
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT DEPT_CD, DEPT_NM  ');
          SQl.Add(' FROM CCDEPART           ');
          SQl.Add('ORDER BY DEPT_NM         ');

      Open;

       Value_Insert(AQuery,  0,  v_cd  );
       Value_Insert(AQuery,  1,  v_nm  );
      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGAENTERADMT.InitControl;
var
s_NM :string;
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;
    With AQuery Do Begin
    Close;
     SQL.Clear;
     SQl.Add('SELECT ID,NM                          ');
     SQl.Add('FROM   GAINSAMT                       ');
     SQl.Add('where ID =''' + Trim(s_UserId) + '''  ');
     Open;
    first;

      If AQuery.RecordCount > 0 Then
         s_NM := AQuery.FieldByName('NM').Value
      Else
         s_NM := '' ;
    End;
      AQuery.Close;
      AQuery.Free;
  //2014.01.20 본인 및 부서장은 조회가능하도록 변경 -end




   if AnsiCompareText(ExtractFileName(Application.ExeName), 'GA4.exe') = 0 then
   begin
      TabSheet3.TabVisible :=false;
      TabSheet2.TabVisible :=false;
      GroupBox6.Visible    :=false;
      GroupBox10.Visible   :=false;
      cb_depts.Enabled     :=false;
      Panel3.Height        := 138;
      ed_id.Text        :=s_UserId ;
      ed_NM.Text        :=s_NM ;
      ed_id.Enabled     :=false;
      ed_NM.Enabled     :=false;
      StringGrid1.Columns[12].Width := 0;
      StringGrid1.Columns[13].Width := 0;
   end
   else
   begin
     TabSheet3.TabVisible :=true;
     TabSheet2.TabVisible :=true;
     GroupBox6.Visible    :=true;
     GroupBox10.Visible   :=true;
     cb_depts.Enabled     :=true;
     Panel3.Height        :=289;
     ed_id.Text        :=s_UserId ;
     ed_NM.Text        :=s_NM ;
     ed_id.Enabled     :=true;
     ed_NM.Enabled     :=true;
   end;

end;

procedure TGAENTERADMT.FormShow(Sender: TObject);
var
last_day :string;
v_cd, v_nm :variant ;
rows,i :  Integer;

begin

 InitControl;

    if  GetUserIP ='192.168.2.202' then
       TabSheet4.TabVisible :=true
    else
       TabSheet4.TabVisible :=false;

   with GADMCOS do
    begin
      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;
//**A.CAPS데이터 업로드 -start   **/
 //1.조회하는 시점의 월의 첫날   예를들면 2011.11.29 조회하면 2011.11에 첫날인 01을 더해 2011.11.01
     DTP_from.Date := StrToDate2(CDSet_Sysdate.FieldValues['SYS_Y'] +CDSet_Sysdate.FieldValues['SYS_M']+ '01');
 //2.조회하는 시점의 월의 다음달 예를들면 2011.11.29 조회하면 2011.11에 다음달인  01을 더하고 첫날 01을 더해  2011.12.01
     last_day := getBeForeMonth('+1',CDSet_Sysdate.FieldValues['SYS_Y'] +CDSet_Sysdate.FieldValues['SYS_M']+CDSet_Sysdate.FieldValues['SYS_D'])+'01';
 //3.2번에서 바꾼 날짜에서 하루를 빼면 조회하는 달의 마지막 날이된다.
     DTP_to.Date := StrToDate2(last_day)-1;
//**A.CAPS데이터 업로드 -end   **/

//**B.일별출근상세내역 -start   **/
      DTP1.Date      := StrToDate2(CDSet_Sysdate.FieldValues['SYS_Y'] +CDSet_Sysdate.FieldValues['SYS_M']+ '01');
      DTP2.Date      := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);//StrToDate2(last_day)-1;

      DTP3.Date      := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP4.Date      := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      MaskEditANF.text := '00:00';
      MaskEditANT.text := '23:59';
      MaskEdit4.text := '00:00';
      MaskEdit5.text := '00:00';
//**B.일별출근상세내역 -end   **/
      DTP_GET.Date      := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);

//**C.통계 -start **/
     DTP13.Date := StrToDate2(CDSet_Sysdate.FieldValues['SYS_Y'] +CDSet_Sysdate.FieldValues['SYS_M']+ '01');
     DTP23.Date := StrToDate2(last_day)-1;
     MaskEditANF3.text := '00:00';
     MaskEditANT3.text := '23:59';
//**C.통계 -end **/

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

procedure TGAENTERADMT.btn_deleteClick(Sender: TObject);
var i : integer ;
begin

//1.삭제하기 전에 그리드에 뿌려진 내역의 첫번째 값이 있는지 확인한다 -start
 if  AdvCGrid.Cells[0,1] = '' then
  begin
  showmessage('자료가 존재하지 않습니다!');
  exit;
  end;
//1.삭제하기 전에 그리드에 뿌려진 내역의 첫번째 값이 있는지 확인한다 -end

//2.삭제전에 건수를 보여주고 실행할지를 물어보고 저장한다.-start
if MessageDlg( IntToStr(AdvCGrid.RowCount-1)+'건 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
begin

 pl_Wait11.Visible := True;
 Application.ProcessMessages;
 sysDelay(1);

   FOR i := 1 to AdvCGrid.RowCount-1 do
    BEGIN
     IF  (AdvCGrid.Cells[1,i]  <> '') and (length(AdvCGrid.Cells[1,i]) = 7) THEN
      BEgin
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GADMCOS.ADOConn;

       With AQuery Do
          Begin
            Close;
            sql.Clear;
            sql.Add('DELETE FROM GAENTERADM                                 ');
            sql.Add('   WHERE ID         =''' +AdvCGrid.Cells[ 1,i] + '''   ');
            sql.Add('   AND   ENTDATE    =''' +AdvCGrid.Cells[ 0,i] + '''   ');
           ExecSQL;
        End;
         AQuery.Close;
         AQuery.Free;
      ENd;
   END;
  pl_Wait11.Visible := False;
  Screen.Cursor := crDefault;
  showmessage('삭제를 완료되었습니다.');
  btn_searchClick(sender);
end
else
begin
 showmessage('삭제를 취소하셨습니다.');
 exit;
end;
end;

procedure TGAENTERADMT.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  GAENTERADMT := nil;
end;
procedure TGAENTERADMT.ed_idKeyPress(Sender: TObject; var Key: Char);
begin
IF Key = #13 THEN
 BEGIN
   Gainsamt_Search(ed_id.Text);
 end;
end;

procedure TGAENTERADMT.ed_idExit(Sender: TObject);
begin
 if length(trim(ed_id.Text)) > 2 then
 Gainsamt_Search(ed_id.Text);
end;

procedure TGAENTERADMT.Gainsamt_Search(sID: string);
var
   sString: string;
begin

   GA1001S := TGA1001S.Create(Application);
   GA1001S.CDSetnm.Close;
   GA1001S.CDSetnm.SQL.Clear;

   sString := ' SELECT                            '
            + '    ID,	                          '//*Y*//*개인번호*/
            + '    NM,		                        '//*성명*//
            + '    SSN,		      									'//*주민등록번호*/
            + '    JOBTYPE_CD,         	  	  	  '//*현재직종코드*/
            + '    POSRK_CD,	                    '//*현재직급코드*/
            + '    DEPT_CD,                       '
            + '    RET_DTE                        '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR upper(NM )= upper(''' + (Trim(sID)) + ''')) ';

   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   if GA1001S.CDSetnm.IsEmpty then
   begin
      ShowMessage('동일명이 없습니다 !');
      GA1001S.Free;
      Exit;
   end;

   //동명이인이 없을경우 조회한다
   If (GA1001S.CDSetnm.RecordCount = 1) then
   Begin
      ed_id.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      ed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
      //동명이인이 있을 경우 화면을 띄운다
   Else if GA1001S.ShowModal = mrOk then
   Begin
      ed_id.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      ed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
   Else
   Begin
     GA1001S.CDSetnm.Close;
     GA1001S.CDSetnm.SQL.Clear;

     sID :=ed_id.Text ;
     sString := ' SELECT     *                    '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR NM = ''' + Trim(sID) + ''') ';
   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   ed_id.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
   ed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
   End ;
end;

procedure TGAENTERADMT.Gainsamt_Search1(sID: string);
var
   sString: string;
begin

   GA1001S := TGA1001S.Create(Application);
   GA1001S.CDSetnm.Close;
   GA1001S.CDSetnm.SQL.Clear;

   sString := ' SELECT                            '
            + '    ID,	                          '//*Y*//*개인번호*/
            + '    NM,		                        '//*성명*//
            + '    SSN,		      									'//*주민등록번호*/
            + '    JOBTYPE_CD,         	  	  	  '//*현재직종코드*/
            + '    POSRK_CD,	                    '//*현재직급코드*/
            + '    DEPT_CD,                       '
            + '    RET_DTE                        '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR upper(NM )= upper(''' + (Trim(sID)) + ''')) ';

   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   if GA1001S.CDSetnm.IsEmpty then
   begin
      ShowMessage('동일명이 없습니다 !');
      GA1001S.Free;
      Exit;
   end;

   //동명이인이 없을경우 조회한다
   If (GA1001S.CDSetnm.RecordCount = 1) then
   Begin
      ed_ID1.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      ed_NM1.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
      //동명이인이 있을 경우 화면을 띄운다
   Else if GA1001S.ShowModal = mrOk then
   Begin
      ed_ID1.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      ed_NM1.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
   Else
   Begin
     GA1001S.CDSetnm.Close;
     GA1001S.CDSetnm.SQL.Clear;

     sID :=ed_id.Text ;
     sString := ' SELECT     *                    '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR NM = ''' + Trim(sID) + ''') ';
   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   ed_ID1.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
   ed_NM1.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
   End ;
end;

procedure TGAENTERADMT.Gainsamt_Search2(sID: string);
var
   sString: string;
begin

   GA1001S := TGA1001S.Create(Application);
   GA1001S.CDSetnm.Close;
   GA1001S.CDSetnm.SQL.Clear;

   sString := ' SELECT                            '
            + '    ID,	                          '//*Y*//*개인번호*/
            + '    NM,		                        '//*성명*//
            + '    SSN,		      									'//*주민등록번호*/
            + '    JOBTYPE_CD,         	  	  	  '//*현재직종코드*/
            + '    POSRK_CD,	                    '//*현재직급코드*/
            + '    DEPT_CD,                       '
            + '    RET_DTE                        '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR upper(NM )= upper(''' + (Trim(sID)) + ''')) ';

   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   if GA1001S.CDSetnm.IsEmpty then
   begin
      ShowMessage('동일명이 없습니다 !');
      GA1001S.Free;
      Exit;
   end;

   //동명이인이 없을경우 조회한다
   If (GA1001S.CDSetnm.RecordCount = 1) then
   Begin
      ed_seid.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      pl_name.caption := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
      //동명이인이 있을 경우 화면을 띄운다
   Else if GA1001S.ShowModal = mrOk then
   Begin
      ed_seid.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      pl_name.caption := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
   Else
   Begin
     GA1001S.CDSetnm.Close;
     GA1001S.CDSetnm.SQL.Clear;

     sID :=ed_id.Text ;
     sString := ' SELECT     *                    '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR NM = ''' + Trim(sID) + ''') ';
   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   ed_seid.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
   pl_name.caption := GA1001S.CDSetnm.FieldByName('NM').AsString ;
   End ;
end;

procedure TGAENTERADMT.btn_excelClick(Sender: TObject);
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
    i_fromdate := formatdatetime('yyyy/mm/dd', DTP1.Date) +' '+  MaskEditANF.Text ;
    i_todate   := formatdatetime('yyyy/mm/dd', DTP2.Date) +' '+  MaskEditANT.Text ;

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

   IF AnsiCompareText(ExtractFileName(Application.ExeName), 'GA4.exe') = 0 THEN
    BEGIN
        for jj := 1 to sGrid.ColCount  do begin
            if (jj <> 11) and (jj <> 12) and (jj <> 13) and (jj <> 14) then
             begin
              if jj < 11 then
              xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0]
              else   if (jj > 12) and (jj < 15) then
              xlsheet.Cells[2, jj-4] := sGrid.Cells[jj - 1, 0] ;

             end ;
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount  do
                if (jj <> 11) and (jj <> 12)  and (jj <> 13) and (jj <> 14) then
                 begin
                 if jj < 11 then
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii]
                 else  if (jj > 12) and (jj < 15) then
                 xlsheet.Cells[ii + 2, jj-4] := sGrid.Cells[jj - 1, ii] ;
                 end;
        end;
    END
   ELSE
    BEGIN
        for jj := 1 to sGrid.ColCount  do begin
            if (jj <> 11) and (jj <> 12)   then
             begin
              if jj < 11 then
              xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0]
              else   if (jj > 12) and (jj < 16)  then
              xlsheet.Cells[2, jj-2] := sGrid.Cells[jj - 1, 0] ;

             end ;
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount  do
                if (jj <> 11) and (jj <> 12)   then
                 begin
                 if jj < 11 then
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii]
                 else  if (jj > 12) and (jj < 16)  then
                 xlsheet.Cells[ii + 2, jj-2] := sGrid.Cells[jj - 1, ii] ;
                 end;
        end;
       END;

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

procedure TGAENTERADMT.btn_search2Click(Sender: TObject);
var
v_from,v_to  ,v_dept , v_id ,v_chdate ,v_gubun ,s_SAYU,v_day: string;
i,rows,k,j                   : longint;
va_COST_UNT_CD,va_DEPT_NM , va_BIOID, va_NM ,va_ENTDATE ,va_ENT ,va_TIME ,va_SAYU  ,
va_TIME1  ,va_SAYU1    ,va_TIME2  ,va_SAYU2 ,va_TIME3  ,va_SAYU3,va_SAYU4,
va_CH     , va_CH1
:variant;
begin
// pl_Wait2.Visible := True;
// pl_Wait2.Caption :='자료조회 중 입니다.' ;

 //일단 먼저 clear시킨다.-start
 cbx_chul.Checked  :=false  ;
 cbx_chul1.Checked :=false  ;
 cbx_tae.Checked   :=false  ;
 cbx_tae1.Checked  :=false  ;
 cb_chustat.ItemIndex :=-1;
 cb_taestat.ItemIndex :=-1;
 MaskEdit4.Text := '00:00' ;
 MaskEdit5.Text := '00:00' ;
//일단 먼저 clear시킨다.-end

 Application.ProcessMessages;

//1.기간
 v_from  :=  DateToStr2(DTP4.Date) +' '+  '00:00' ;
 v_to    :=  DateToStr2(DTP4.Date) +' '+  '23:59' ;


//2.조건
  v_dept :='N' ;
  v_id    := trim(ed_seid.Text) ;//이름

//3.근태사유
    v_gubun :='N'   ;

//4.요일 선택
  v_day :='N';

//5.조회해보장
 Rows := search_enttime(   v_from
                         , v_to
                         , v_dept
                         , v_id
                         , v_gubun
                         , v_day
                         , va_COST_UNT_CD
                         , va_DEPT_NM
                         , va_BIOID
                         , va_NM
                         , va_ENTDATE
                         , va_ENT
                         , va_TIME
                         , va_SAYU
                         , va_TIME1
                         , va_SAYU1
                         , va_TIME2
                         , va_SAYU2
                         , va_TIME3
                         , va_SAYU3
                         , va_SAYU4
                         , va_CH
                         , va_CH1   );

  if Rows = 0 then  begin
     pl_Wait2.Visible := False;
     showmessage('자료가 없습니다');
     StringGrid1.row:=0;
     StringGrid1.ClearNormalCells;
     StringGrid1.RowCount:=1;
     end
  else if Rows > 0 then begin
    StringGrid1.RowCount := rows + 1;
    k:=1;
    for i := 0 to rows - 1 do
     begin
       StringGrid1.Cells[ 0, i + 1] := IntToStr(k)   ;
       StringGrid1.Cells[ 1, i + 1] := va_DEPT_NM[i] ;
       StringGrid1.Cells[ 2, i + 1] := va_BIOID[i]   ;
       StringGrid1.Cells[ 3, i + 1] := va_NM[i]      ;
       StringGrid1.Cells[ 4, i + 1] := va_ENTDATE[i] ;
       StringGrid1.Cells[ 5, i + 1] := copy(va_ENT[i],1,4) +'-'+ copy(va_ENT[i],5,2) +'-'+ copy(va_ENT[i],7,2)   ;
       StringGrid1.Cells[10, i + 1] := va_ENT[i]     ;
       // StringGrid1.Cells[14, i + 1] := va_SAYU3[i] ;

       StringGrid1.Cells[15, i + 1] := va_CH[i]     ;
       StringGrid1.Cells[16, i + 1] := va_CH1[i]     ;

       //반차면 보여준다.  반차의 경우 출근시간과 퇴근시간이 필요함으로 반차의경우엔 보여준다.
       //조퇴,출장,교육 도 추가해서 보여준다
        s_SAYU :='';
       if       (va_SAYU4[i]  ='반차') then s_SAYU :='반차'
       else if  (va_SAYU4[i]  ='조퇴') then s_SAYU :='조퇴'
       else if  (va_SAYU4[i]  ='출장') then s_SAYU :='출장'
       else if  (va_SAYU4[i]  ='교육') then s_SAYU :='교육' ;

       if s_SAYU <> '' then
        begin
         BQuery := TADOQuery.Create(Application);
         BQuery.Connection := GADMCOS.ADOConn;

          with BQuery do
          begin
           Close;
           sql.Clear;
           sql.Add('SELECT b.RSN_NM                         ');
           sql.Add('FROM   GAWRKSAT a, GAVACCDT b           ');
           sql.Add('WHERE  a.RSN_CD = b.RSN_CD              ');
           sql.Add('AND   a.ID     = '''+ va_BIOID[i]+'''   ');
           sql.Add('AND   a.SDTE   = '''+ va_ENT[i]+'''     ');
           if  s_SAYU  ='반차' then
            sql.Add('AND   a.CLS_CD =''22''                ')
           else  if s_SAYU ='조퇴' then
            sql.Add('AND   a.CLS_CD =''07''                ')
           else  if s_SAYU ='출장' then
            sql.Add('AND   a.CLS_CD =''23''                ')
           else  if s_SAYU ='교육' then
            sql.Add('AND   a.CLS_CD =''11''                ') ;

           Open;
           first;
            if (BQuery.RecordCount > 0) and (trim(BQuery.Fields[0].AsString) <>'')  then
               StringGrid1.Cells[14, i + 1] := s_SAYU+'(' +BQuery.Fields[0].AsString +')'
            else
               StringGrid1.Cells[14, i + 1] := s_SAYU;
           end;
         BQuery.Close;
         BQuery.Free ;
        end
      else
       StringGrid1.Cells[14, i + 1] := va_SAYU4[i] ;

     //1.수정출근시간이 있으면 그값을 보여준다. -start
       If (trim(va_TIME2[i]) <> '') and  (trim(va_TIME2[i]) <> '00:00') and (trim(va_TIME2[i]) <> '23:59')  Then
        Begin
        StringGrid1.Cells[ 6, i + 1] := va_TIME2[i]    ;
        StringGrid1.Cells[ 7, i + 1] := va_SAYU2[i]    ;
        StringGrid1.Cells[12, i + 1] := va_TIME[i]     ;
        MaskEdit5.Text := va_TIME2[i]     ;
        MaskEdit1.Text := va_TIME2[i]     ;

        //사유를 찾는다.
          v_chdate :=  trim(va_ENT[i])+' '+  MaskEdit5.Text ;
          BQuery := TADOQuery.Create(Application);
          BQuery.Connection := GADMCOS.ADOConn;

          with BQuery do
          begin
           Close;
           sql.Clear;
           sql.Add('   SELECT  isnull(UREASON,'''')  UREASON                                    ');
           sql.Add('   FROM GAENTERADM                                                          ');
           sql.Add('   WHERE ID         = ''' + ed_seid.Text +'''                               ');
           sql.Add('   AND   ASSIGUBN   =''1''                                                  ');
           sql.Add('   AND   isnull(FLAG,'''') in (''U'',''I'')                                 ');
           sql.Add('   AND (( convert(char(8),ENTDATE, 112)+'' ''+convert(char(5),ENTDATE, 108) ');
           sql.Add('         = ''' + v_chdate + '''  )                                          ');
           sql.Add('   or ( convert(char(8),UENTDATE, 112)+'' ''+convert(char(5),UENTDATE, 108) ');
           sql.Add('         = ''' + v_chdate + '''  ) )                                        ');

           Open;
           first;
           if (BQuery.RecordCount > 0) and (trim(BQuery.Fields[0].AsString) <>'')  then
            ed_reason.Text  :=BQuery.Fields[0].AsString
           else
            ed_reason.Text :='';
          end;
        BQuery.Close;
        BQuery.Free ;
        End
       Else
        Begin
        StringGrid1.Cells[ 6, i + 1] := va_TIME[i]    ;
        StringGrid1.Cells[ 7, i + 1] := va_SAYU[i]    ;
        StringGrid1.Cells[12, i + 1] := ''            ;
        MaskEdit5.Text := va_TIME[i]     ;
        MaskEdit1.Text := va_TIME[i]     ;
        ed_reason.Text :='';
        End ;
     //1.수정출근시간이 있으면 그값을 보여준다. -end

     //2.수정퇴근시간이 있으면 그값을 보여준다.-start
       If (trim(va_TIME3[i]) <> '') and  (trim(va_TIME3[i]) <> '00:00') and  (trim(va_TIME3[i]) <> '23:59')  then
        Begin
        StringGrid1.Cells[ 8, i + 1] := va_TIME3[i]   ;
        StringGrid1.Cells[ 9, i + 1] := va_SAYU3[i]   ;
        StringGrid1.Cells[13, i + 1] := va_TIME1[i]   ;
        MaskEdit4.Text := va_TIME3[i]     ;
        MaskEdit2.Text := va_TIME3[i]     ;
        //사유를 찾는다.
         v_chdate :=  trim(va_ENT[i])+' '+ MaskEdit4.Text ;

          BQuery := TADOQuery.Create(Application);
          BQuery.Connection := GADMCOS.ADOConn;

          with BQuery do
          begin
           Close;
           sql.Clear;
           sql.Add('   SELECT  isnull(UREASON1,'''')  UREASON                                   ');
           sql.Add('   FROM GAENTERADM                                                          ');
           sql.Add('   WHERE ID         = ''' + ed_seid.Text +'''                               ');
           sql.Add('   AND   ASSIGUBN   =''2''                                                  ');
           sql.Add('   AND   isnull(FLAG,'''') in (''U'',''I'')                                 ');
           sql.Add('   AND (( convert(char(8),ENTDATE, 112)+'' ''+convert(char(5),ENTDATE, 108) ');
           sql.Add('         = ''' + v_chdate + '''  )                                          ');
           sql.Add('   or ( convert(char(8),UENTDATE, 112)+'' ''+convert(char(5),UENTDATE, 108) ');
           sql.Add('         = ''' + v_chdate + '''  ) )                                        ');
           Open;
           first;
           if (BQuery.RecordCount > 0) and(trim(BQuery.Fields[0].AsString) <>'') then
             ed_reason1.Text  := BQuery.Fields[0].AsString
           else
            ed_reason1.Text  := '';
          end;
        BQuery.Close;
        BQuery.Free ;
        End
       Else
        Begin
        StringGrid1.Cells[ 8, i + 1] := va_TIME1[i]   ;
        StringGrid1.Cells[ 9, i + 1] := va_SAYU1[i]   ;
        StringGrid1.Cells[13, i + 1] := ''            ;
        MaskEdit4.Text := va_TIME1[i]     ;
        MaskEdit2.Text := va_TIME1[i]     ;
        ed_reason1.Text  :='';
        End ;
     //2.수정퇴근시간이 있으면 그값을 보여준다.-end

      //3.수정전 출근시간과 퇴근시간이 23:59면 null로 보여준다.-start
       if  (StringGrid1.Cells[12, i + 1] ='23:59') then StringGrid1.Cells[12, i + 1] := '' ;
       if  (StringGrid1.Cells[13, i + 1] ='23:59') then StringGrid1.Cells[13, i + 1] := '' ;
      //3.수정전 출근시간과 퇴근시간이 23:59면 null로 보여준다.-end
      //4.출근시간과 퇴근시간이 23:59면 null로 보여준다.-start
       if  (StringGrid1.Cells[ 6, i + 1] ='23:59') then StringGrid1.Cells[ 6, i + 1] := '' ;
       if  (StringGrid1.Cells[ 8, i + 1] ='23:59') then StringGrid1.Cells[ 8, i + 1] := '' ;
      //4.출근시간과 퇴근시간이 23:59면 null로 보여준다.-end

      //5.출근상태와 퇴근상태가 공란이면 참고사항을 뿌려준다.-start
       if (trim(StringGrid1.Cells[ 7, i + 1]) = '') and  (trim(StringGrid1.Cells[ 9, i + 1]) = '') then
          begin
          StringGrid1.Cells[ 7, i + 1] :=StringGrid1.Cells[14, i + 1];
          StringGrid1.Cells[ 9, i + 1] :=StringGrid1.Cells[14, i + 1];
          end;
      //5.출근상태와 퇴근상태가 공란이면 참고사항을 뿌려준다.-end

       Inc(k);
     end;
  end;

  if MaskEdit4.Text = '  :  ' then  MaskEdit4.Text := '00:00' ;
  if MaskEdit5.Text = '  :  ' then  MaskEdit5.Text := '00:00' ;
  if MaskEdit1.Text = '  :  ' then  MaskEdit1.Text := '00:00' ;
  if MaskEdit2.Text = '  :  ' then  MaskEdit2.Text := '00:00' ;

//  pl_Wait2.Visible := False;
  Screen.Cursor := crDefault;

end;

procedure TGAENTERADMT.ed_ID1Exit(Sender: TObject);
begin
 if length(trim(ed_ID1.Text)) > 2 then
   Gainsamt_Search1(ed_ID1.Text);
end;

procedure TGAENTERADMT.ed_ID1KeyPress(Sender: TObject; var Key: Char);
begin
IF Key = #13 THEN
 BEGIN
   Gainsamt_Search1(ed_ID1.Text);
 end;
end;

procedure TGAENTERADMT.btn_search1Click(Sender: TObject);
var
v_from,v_to  ,v_dept , v_id ,v_gubun,s_SAYU ,v_day  : string;
i,rows,k,j                   : longint;
va_COST_UNT_CD,va_DEPT_NM , va_BIOID, va_NM ,va_ENTDATE ,va_ENT,
va_TIME ,va_SAYU  ,va_TIME1  ,va_SAYU1, va_TIME2 ,va_SAYU2 , va_TIME3 ,va_SAYU3 ,va_SAYU4,
va_CH   , va_CH1
:variant;
begin

 pl_Wait2.Visible := True;
 pl_Wait2.Caption :='자료조회 중 입니다.' ;
 sysDelay(1);
 Application.ProcessMessages;

 StringGrid1.row:=0;
 StringGrid1.ClearNormalCells;
 StringGrid1.RowCount:=1;
 lb_count.Caption :='';

//1.기간
 v_from  :=  DateToStr2(DTP1.Date) +' '+  MaskEditANF.Text ;
 v_to    :=  DateToStr2(DTP2.Date) +' '+  MaskEditANT.Text ;


//2.부서코드
  if trim(cb_depts.Text) ='' then
     v_dept :='N'
  else
     v_dept := cb_deptcds.Items[cb_depts.ItemIndex];
//3.사번
  v_id    :=  ed_id.Text  ;

 if trim(ed_id.Text) ='' then  ed_NM.Text :='';


//4.근태사유
  if trim(cb_late.Text) ='' then
    v_gubun :='N'
  else
    v_gubun := cb_late.Text ;

//5.요일 선택
  if trim(cb_day .Text) ='' then
    v_day :='N'
  else if (cb_day.Text ='월요일' )  then
    v_day := 'Monday'
  else if (cb_day.Text ='화요일' )  then
    v_day := 'Tuesday'
  else if (cb_day.Text ='수요일' )  then
    v_day := 'Wednesday'
  else if (cb_day.Text ='목요일' )  then
    v_day := 'Thursday'
  else if (cb_day.Text ='금요일' )  then
    v_day := 'Friday'
  else if (cb_day.Text ='토요일' )  then
    v_day := 'Saturday'
  else if (cb_day.Text ='일요일' )  then
    v_day := 'Sunday' ;


  Rows := search_enttime(  v_from
                         , v_to
                         , v_dept
                         , v_id
                         , v_gubun
                         , v_day
                         , va_COST_UNT_CD
                         , va_DEPT_NM
                         , va_BIOID
                         , va_NM
                         , va_ENTDATE
                         , va_ENT
                         , va_TIME
                         , va_SAYU
                         , va_TIME1
                         , va_SAYU1
                         , va_TIME2
                         , va_SAYU2
                         , va_TIME3
                         , va_SAYU3
                         , va_SAYU4
                         , va_CH
                         , va_CH1
                         );


  if Rows = 0 then  begin
       StringGrid1.row:=0;
       StringGrid1.ClearNormalCells;
       StringGrid1.RowCount:=1;
       lb_count.Caption :='0' ;
     end
  else if Rows > 0 then begin
    StringGrid1.RowCount := rows + 1;
    k:=1;
    for i := 0 to rows - 1 do
     begin
       StringGrid1.Cells[ 0, i + 1] := IntToStr(k)   ;
       StringGrid1.Cells[ 1, i + 1] := va_DEPT_NM[i] ;
       StringGrid1.Cells[ 2, i + 1] := va_BIOID[i]   ;
       StringGrid1.Cells[ 3, i + 1] := va_NM[i]      ;
       StringGrid1.Cells[ 4, i + 1] := va_ENTDATE[i] ;
       StringGrid1.Cells[ 5, i + 1] := copy(va_ENT[i],1,4) +'-'+ copy(va_ENT[i],5,2) +'-'+ copy(va_ENT[i],7,2)   ;
       StringGrid1.Cells[10, i + 1] := va_ENT[i]     ;
       // StringGrid1.Cells[14, i + 1] := va_SAYU3[i] ;

       StringGrid1.Cells[15, i + 1] := va_CH[i]     ;
       StringGrid1.Cells[16, i + 1] := va_CH1[i]     ;

       //반차면 보여준다.  반차의 경우 출근시간과 퇴근시간이 필요함으로 반차의경우엔 보여준다.
       //조퇴,출장,교육 도 추가해서 보여준다
       s_SAYU :='';
      if       (va_SAYU4[i]  ='반차') then s_SAYU :='반차'
      else if  (va_SAYU4[i]  ='조퇴') then s_SAYU :='조퇴'
      else if  (va_SAYU4[i]  ='출장') then s_SAYU :='출장'
      else if  (va_SAYU4[i]  ='교육') then s_SAYU :='교육' ;

       if s_SAYU <> '' then
        begin
         BQuery := TADOQuery.Create(Application);
         BQuery.Connection := GADMCOS.ADOConn;

          with BQuery do
          begin
           Close;
           sql.Clear;
           sql.Add('SELECT b.RSN_NM                         ');
           sql.Add('FROM   GAWRKSAT a, GAVACCDT b           ');
           sql.Add('WHERE  a.RSN_CD = b.RSN_CD              ');
           sql.Add('AND   a.ID     = '''+ va_BIOID[i]+'''   ');
           sql.Add('AND   a.SDTE   = '''+ va_ENT[i]+'''     ');
           if  s_SAYU  ='반차' then
            sql.Add('AND   a.CLS_CD =''22''                ')
           else  if s_SAYU ='조퇴' then
            sql.Add('AND   a.CLS_CD =''07''                ')
           else  if s_SAYU ='출장' then
            sql.Add('AND   a.CLS_CD =''23''                ')
           else  if s_SAYU ='교육' then
            sql.Add('AND   a.CLS_CD =''11''                ') ;

           Open;
           first;
            if (BQuery.RecordCount > 0) and (trim(BQuery.Fields[0].AsString) <>'')  then
               StringGrid1.Cells[14, i + 1] := s_SAYU+'(' +BQuery.Fields[0].AsString +')'
            else
               StringGrid1.Cells[14, i + 1] := s_SAYU ;
           end;
         BQuery.Close;
         BQuery.Free ;
        end
       else
       StringGrid1.Cells[14, i + 1] :=va_SAYU4[i] ; 

     //1.수정출근시간이 있으면 그값을 보여준다.
       if (trim(va_TIME2[i]) <> '') and  (trim(va_TIME2[i]) <> '00:00') and  (trim(va_TIME2[i]) <> '23:59') then
        begin
        StringGrid1.Cells[ 6, i + 1] := va_TIME2[i]    ;
        StringGrid1.Cells[ 7, i + 1] := va_SAYU2[i]    ;
        StringGrid1.Cells[12, i + 1] := va_TIME[i]     ;
        end
       else
        begin
        StringGrid1.Cells[ 6, i + 1] := va_TIME[i]    ;
        StringGrid1.Cells[ 7, i + 1] := va_SAYU[i]    ;
        StringGrid1.Cells[12, i + 1] := ''            ;
        end ;

     //2.수정퇴근시간이 있으면 그값을 보여준다.
       if (trim(va_TIME3[i]) <> '') and  (trim(va_TIME3[i]) <> '00:00') and  (trim(va_TIME3[i]) <> '23:59') then
        begin
        StringGrid1.Cells[ 8, i + 1] := va_TIME3[i]   ;
        StringGrid1.Cells[ 9, i + 1] := va_SAYU3[i]   ;
        StringGrid1.Cells[13, i + 1] := va_TIME1[i]     ;
        end
       else
        begin
        StringGrid1.Cells[ 8, i + 1] := va_TIME1[i]   ;
        StringGrid1.Cells[ 9, i + 1] := va_SAYU1[i]   ;
        StringGrid1.Cells[13, i + 1] := ''            ;
        end ;

      //3.수정전 출근시간과 퇴근시간이 23:59면 null로 보여준다.-start
       if  (StringGrid1.Cells[12, i + 1] ='23:59') then StringGrid1.Cells[12, i + 1] := '' ;
       if  (StringGrid1.Cells[13, i + 1] ='23:59') then StringGrid1.Cells[13, i + 1] := '' ;
      //3.수정전 출근시간과 퇴근시간이 23:59면 null로 보여준다.-end

      //4.출근시간과 퇴근시간이 23:59면 null로 보여준다.-start
       if  (StringGrid1.Cells[ 6, i + 1] ='23:59') then StringGrid1.Cells[ 6, i + 1] := '' ;
       if  (StringGrid1.Cells[ 8, i + 1] ='23:59') then StringGrid1.Cells[ 8, i + 1] := '' ;
      //4.출근시간과 퇴근시간이 23:59면 null로 보여준다.-end

      //5.출근상태와 퇴근상태가 공란이면 참고사항을 뿌려준다.-start
       if (trim(StringGrid1.Cells[ 7, i + 1]) = '') and  (trim(StringGrid1.Cells[ 9, i + 1]) = '') then
          begin
          StringGrid1.Cells[ 7, i + 1] :=StringGrid1.Cells[14, i + 1];
          StringGrid1.Cells[ 9, i + 1] :=StringGrid1.Cells[14, i + 1];
          end;
      //5.출근상태와 퇴근상태가 공란이면 참고사항을 뿌려준다.-end

       Inc(k);
     end;
  lb_count.Caption :=IntToStr(k-1)+ ' 건';
  end;

 pl_Wait2.Visible := False;

end;

function TGAENTERADMT.search_enttime(var v_from, v_to, v_dept , v_id ,v_gubun ,v_day  :String ;
                                     var va_COST_UNT_CD ,va_DEPT_NM  , va_BIOID , va_NM ,
                                         va_ENTDATE     , va_ENT     , va_TIME  , va_SAYU ,
                                         va_TIME1      , va_SAYU1    , va_TIME2 , va_SAYU2,
                                         va_TIME3      , va_SAYU3    , va_SAYU4 ,
                                         va_CH         , va_CH1       :Variant  ) : LongInt ;
var
   AQuery: TADOQuery;
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

     With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.COST_UNT_CD, A.DEPT_NM,A.BIOID, A.NM                                                                                       ');
          SQl.Add('       ,case when A.ENTDATE =''Monday''    then  ''월요일''                                                                         ');
          SQl.Add('             when A.ENTDATE =''Tuesday''   then  ''화요일''                                                                         ');
          SQl.Add('             when A.ENTDATE =''Wednesday'' then  ''수요일''                                                                         ');
          SQl.Add('             when A.ENTDATE =''Thursday''  then  ''목요일''                                                                         ');
          SQl.Add('             when A.ENTDATE =''Friday''    then  ''금요일''                                                                         ');
          SQl.Add('             when A.ENTDATE =''Saturday''  then  ''토요일''                                                                         ');
          SQl.Add('             when A.ENTDATE =''Sunday''    then  ''일요일''  end  ENTDATE                                                           ');
          SQl.Add('       ,A.ENT                                                                                                                       ');
          SQl.Add('       ,A.TIME  ,A.SAYU                                                                                                             ');
          SQl.Add('       ,A.TIME1  ,A.SAYU1                                                                                                           ');
          SQl.Add('       ,A.TIME2  ,A.SAYU2                                                                                                           ');
          SQl.Add('       ,A.TIME3                                                                                                                     ');
          SQl.Add('       ,A.SAYU3                                                                                                                     ');
          SQl.Add('       ,A.SAYU4                                                                                                                     ');
          SQl.Add('       ,A.CH,A.CH1                                                                                                                  ');
          SQl.Add('FROM (                                                                                                                              ');
          SQl.Add(' select y.COST_UNT_CD, y.DEPT_NM,y.BIOID,y.NM                                                                                       ');
          SQl.Add('      , datename(dw,convert(date,y.ENT)) ENTDATE                                                                                    ');
          SQl.Add('      , y.ENT                                                                                                                       ');
          SQl.Add('      , case when  (isnull(y.CODNAME,'''') = ''''  )  and (y.ENTDATE = ''2999-12-31 23:59'') then ''''                              ');
          SQl.Add('             else convert(char(5),y.ENTDATE,108)  end TIME                                                                          ');
          SQl.Add('      , case when (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                          ');
          SQl.Add('                  (isnull(y.CODNAME,'''') = ''출근'')   and (convert(char(5),y.ENTDATE,108) <= ''08:30'')  then ''정상출근''        ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                   (isnull(y.CODNAME,'''') = ''출근'')   and (convert(char(5),y.ENTDATE,108) > ''08:30'')   then ''지각''           ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                   (isnull(y.CODNAME,'''') not in ('''', ''출근''))  then y.CODNAME                                                 ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                   ((isnull(y.CODNAME,'''') ='''')  and  (isnull(y.CODNAME1,'''') ='''')     and                                    ');
          SQl.Add('                    (isnull(y.CODNAME2,'''') ='''') and   (isnull(y.CODNAME3,'''') =''''))  and                                     ');
          SQl.Add('                 isnull(y.CODNAME4,'''')  in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근'') then ''결근''');
          SQl.Add('             when   (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                        ');
          SQl.Add('                   (isnull(y.CODNAME,'''') = ''''  )   and (y.ENTDATE = ''2999-12-31 23:59'')  then  ''출근미처리'' end SAYU        ');
          SQl.Add('      , case when  (isnull(y.CODNAME1,'''') = ''''  )  and (y.ENTDATE1 = ''2999-12-31 23:59'') then ''''                            ');
          SQl.Add('             else convert(char(5),y.ENTDATE1,108) end  TIME1                                                                        ');
          SQl.Add('      , case when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                  (isnull(y.CODNAME1,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE1,108) >= ''17:30'')  then ''정상퇴근''       ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                  (isnull(y.CODNAME1,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE1,108) <  ''17:30'')  then ''조기퇴근''       ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                   (isnull(y.CODNAME1,'''') not in ('''', ''퇴근''))  then y.CODNAME1                                               ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                   ((isnull(y.CODNAME,'''') ='''')  and  (isnull(y.CODNAME1,'''') ='''')     and                                    ');
          SQl.Add('                    (isnull(y.CODNAME2,'''') ='''') and   (isnull(y.CODNAME3,'''') =''''))  and                                     ');
          SQl.Add('                 isnull(y.CODNAME4,'''')  in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근'') then ''결근''');
          SQl.Add('             when   (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                        ');
          SQl.Add('                  (isnull(y.CODNAME1,'''') = ''''  )  and (y.ENTDATE1 = ''2999-12-31 23:59'')  then ''퇴근미처리 ''                 ');
          SQl.Add('             when (isnull(y.CODNAME1,'''') = ''''  )  and (convert(char(5),y.ENTDATE1,108) =  ''00:00'')  then ''''  end SAYU1      ');
          SQl.Add('     , case when  (isnull(y.CODNAME2,'''') = ''''  )  and (y.ENTDATE2 = ''2999-12-31 23:59'') then ''''                             ');
          SQl.Add('            else convert(char(5),y.ENTDATE2,108)  end TIME2                                                                         ');
          SQl.Add('     , case when (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                           ');
          SQl.Add('                 (isnull(y.CODNAME2,'''') = ''출근'')   and (convert(char(5),y.ENTDATE2,108) <= ''08:30'')  then ''정상출근''       ');
          SQl.Add('            when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                          ');
          SQl.Add('                 (isnull(y.CODNAME2,'''') = ''출근'')   and (convert(char(5),y.ENTDATE2,108) > ''08:30'')   then ''지각''           ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                         ');
          SQl.Add('                   (isnull(y.CODNAME2,'''') not in ('''', ''출근''))  then y.CODNAME2                                               ');
          SQl.Add('            when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                          ');
          SQl.Add('                  (isnull(y.CODNAME2,'''') = ''''  )   and (y.ENTDATE2 = ''2999-12-31 23:59'')  then  ''출근미처리''  end SAYU2     ');
          SQl.Add('   , case when  (isnull(y.CODNAME3,'''') = ''''  )  and (y.ENTDATE3 = ''2999-12-31 23:59'') then ''''                               ');
          SQl.Add('          else convert(char(5),y.ENTDATE3,108)  end TIME3                                                                           ');
          SQl.Add('   , case when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                            ');
          SQl.Add('                (isnull(y.CODNAME3,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE3,108) >= ''17:30'')  then ''정상퇴근''         ');
          SQl.Add('          when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                            ');
          SQl.Add('                (isnull(y.CODNAME3,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE3,108) <  ''17:30'')  then ''조기퇴근''         ');
          SQl.Add('          when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                            ');
          SQl.Add('                (isnull(y.CODNAME3,'''') not in ('''', ''퇴근''))  then y.CODNAME3                                                  ');
          SQl.Add('          when   (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and                                           ');
          SQl.Add('               (isnull(y.CODNAME3,'''') = ''''  )  and (y.ENTDATE3 = ''2999-12-31 23:59'')  then ''퇴근미처리 ''                    ');
          SQl.Add('          when (isnull(y.CODNAME3,'''') = ''''  )  and (convert(char(5),y.ENTDATE3,108) =  ''00:00'')  then ''''  end SAYU3         ');
          SQl.Add('    , isnull(y.CODNAME4,'''')  SAYU4                                                                                                ');
          SQl.Add('    , y.CH, y.CH1                                                                                                                   ');
          SQl.Add(' from                                                                                                                               ');
          SQl.Add(' (                                                                                                                                  ');
          SQl.Add('SELECT a.COST_UNT_CD,b.DEPT_NM,x.BIOID, a.NM, x.ENT                                                                                 ');
          SQl.Add('      , min(x.ENTDATE) ENTDATE                                                                                                      ');
          SQl.Add('      , max(x.CODNAME) CODNAME                                                                                                      ');
          SQl.Add('      , min(x.ENTDATE1) ENTDATE1                                                                                                    ');
          SQl.Add('      , max(x.CODNAME1) CODNAME1                                                                                                    ');
          SQl.Add('      , min(x.ENTDATE2) ENTDATE2                                                                                                    ');
          SQl.Add('      , max(x.CODNAME2) CODNAME2                                                                                                    ');
          SQl.Add('      , min(x.ENTDATE3) ENTDATE3                                                                                                    ');
          SQl.Add('      , max(x.CODNAME3) CODNAME3                                                                                                    ');
          SQl.Add('      , max(x.CODNAME4) CODNAME4                                                                                                    ');
          SQl.Add('      , max(x.CH      )  CH                                                                                                         ');
          SQl.Add('      , max(x.CH1      ) CH1                                                                                                        ');
          SQl.Add(' FROM                                                                                                                               ');
          SQl.Add(' (                                                                                                                                  ');
          SQl.Add(' /*1.출근데이터* -start*/                                                                                                           ');
          SQl.Add(' select  b.ID BIOID                                                                                                                 ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT                                                                                        ');
          SQl.Add('        ,min(case when isnull(b.FLAG,'''') =''I'' then  null /*''2999-12-31 23:59''*/                                                        ');
          SQl.Add('             else b.ENTDATE   end )     ENTDATE     /*출근시간*/                                                                    ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE1       /*퇴근시간*/                                                                           ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE2       /*수정출근시간*/                                                                       ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE3       /*수정퇴근시간*/                                                                       ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                          ');
          SQl.Add('             else ''출근''       end  CODNAME                                                                                       ');
          SQl.Add('        ,''''     CODNAME1                                                                                                          ');
          SQl.Add('        ,''''     CODNAME2                                                                                                          ');
          SQl.Add('        ,''''     CODNAME3                                                                                                          ');
          SQl.Add('        ,''''     CODNAME4                                                                                                          ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH           ');
          SQl.Add('        ,'''' CH1                                                                                                                   ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b                                                                                                        ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT                                       ');
          SQl.Add('            where  substring(ID,1,1) < ''A''                                                                                        ');
          SQl.Add('              and  JOBTYPE_CD <> ''01''                                                                                             ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''                                                                                          ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''                                                                             ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c                                          ');
          SQl.Add(' where b.ENTDATE >= ''' + v_from + '''                                                                                              ');
          SQl.Add(' and   b.ENTDATE <= ''' + v_to+ '''                                                                                                 ');
          SQl.Add(' and   b.ASSIGUBN =''1''                                                                                                            ');
          SQl.Add(' and   b.ID = c.ID                                                                                                                  ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE                                                                                   ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE                                                                                  ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('  and  b.ID  = ''' + v_id + '''                                                                                                     ');
          end;
          if  v_day <> 'N' then
          begin
          SQl.Add(' and datename(dw,convert(date,b.ENTDATE)) ='''+ v_day+'''                                                                          ');
          end;
          SQl.Add('  group by b.ID ,convert(char(8),b.ENTDATE,112)                                                                                     ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                          ');
          SQl.Add('             else ''출근''       end                                                                                                ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end              ');
          SQl.Add(' /*1.출근데이터* -end*/                                                                                                             ');
          SQl.Add(' union all                                                                                                                          ');
          SQl.Add(' /*2.수정출근데이터* -start*/                                                                                                       ');
          SQl.Add(' select  b.ID BIOID                                                                                                                 ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT                                                                                        ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE        /*출근시간*/                                                                           ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE1       /*퇴근시간*/                                                                           ');
          SQl.Add('        ,min(case when isnull(b.FLAG,'''') =''I'' then  (b.ENTDATE)                                                                 ');
          SQl.Add('                  when isnull(b.FLAG,'''') =''U'' then  (b.UENTDATE)   end )     ENTDATE2       /*수정출근시간*/                    ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE3       /*수정퇴근시간*/                                                                       ');
          SQl.Add('        ,''''                 CODNAME                                                                                               ');
          SQl.Add('        ,''''                 CODNAME1                                                                                              ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                          ');
          SQl.Add('             else ''출근''       end  CODNAME2                                                                                      ');
          SQl.Add('        ,''''                 CODNAME3                                                                                              ');
          SQl.Add('        ,''''                 CODNAME4                                                                                              ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH           ');
          SQl.Add('        ,'''' CH1                                                                                                                   ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b                                                                                                        ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT                                       ');
          SQl.Add('            where  substring(ID,1,1) < ''A''                                                                                        ');
          SQl.Add('              and  JOBTYPE_CD <> ''01''                                                                                             ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''                                                                                          ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''                                                                             ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c                                          ');
          SQl.Add(' where b.ENTDATE >= ''' + v_from + '''                                                                                              ');
          SQl.Add(' and   b.ENTDATE <= ''' + v_to+ '''                                                                                                 ');
          SQl.Add(' and   b.ASSIGUBN =''1''                                                                                                            ');
          SQl.Add(' and   b.ID = c.ID                                                                                                                  ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE                                                                                   ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE                                                                                  ');
          SQl.Add(' and   isnull(b.FLAG,'''')  in (''U'',''I'')                                                                                        ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('  and  b.ID  = ''' + v_id + '''                                                                                                     ');
          end;
          if  v_day <> 'N' then
          begin
          SQl.Add(' and datename(dw,convert(date,b.ENTDATE)) ='''+ v_day+'''                                                                          ');
          end;
          SQl.Add('  group by b.ID ,convert(char(8),b.ENTDATE,112)                                                                                     ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                          ');
          SQl.Add('             else ''출근''       end                                                                                                ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end              ');
          SQl.Add(' /*2.수정출근데이터* -end*/                                                                                                         ');
          SQl.Add(' union all                                                                                                                          ');
          SQl.Add(' /*3.퇴근데이터* -start*/                                                                                                           ');
          SQl.Add(' select  b.ID BIOID                                                                                                                 ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT                                                                                        ');
          SQl.Add('        ,''2999-12-31 23:59''  ENTDATE                  /*출근시간*/                                                                ');
          SQl.Add('        ,max(case when isnull(b.FLAG,'''') =''I'' then null                                                                         ');
          SQl.Add('                  else  b.ENTDATE   end )     ENTDATE1                                                                              ');
          SQl.Add('        ,''2999-12-31 23:59''  ENTDATE2                 /*수정출근시간*/                                                            ');
          SQl.Add('        ,''2999-12-31 23:59''  ENTDATE3                 /*수정퇴근시간*/                                                            ');
          SQl.Add('        ,''''      CODNAME                                                                                                          ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                         ');
          SQl.Add('              else ''퇴근''       end  CODNAME1                                                                                     ');
          SQl.Add('        ,''''      CODNAME2                                                                                                         ');
          SQl.Add('        ,''''      CODNAME3                                                                                                         ');
          SQl.Add('        ,''''      CODNAME4                                                                                                         ');
          SQl.Add('        ,'''' CH                                                                                                                    ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH1          ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b                                                                                                        ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT                                       ');
          SQl.Add('            where  substring(ID,1,1) < ''A''                                                                                        ');
          SQl.Add('              and  JOBTYPE_CD <> ''01''                                                                                             ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''                                                                                          ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''                                                                             ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c                                          ');
          SQl.Add(' where b.ENTDATE >=  ''' + v_from + '''                                                                                             ');
          SQl.Add(' and   b.ENTDATE <=  ''' + v_to+ '''                                                                                                ');
          SQl.Add(' and   b.ASSIGUBN =''2''                                                                                                            ');
          SQl.Add(' and   b.ID = c.ID                                                                                                                  ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE                                                                                   ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE                                                                                  ');

          if (trim(v_id) <>  '') then begin
          SQl.Add(' and  b.ID  = ''' + v_id + '''                                                                                                      ');
          end;
          if  v_day <> 'N' then
          begin
          SQl.Add(' and datename(dw,convert(date,b.ENTDATE)) ='''+ v_day+'''                                                                          ');
          end;
          SQl.Add(' group by b.ID ,convert(char(8),b.ENTDATE,112)                                                                                      ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                         ');
          SQl.Add('              else ''퇴근''       end                                                                                              ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end              ');
          SQl.Add(' /*3.퇴근데이터* -end*/                                                                                                             ');
          SQl.Add(' union all                                                                                                                          ');
          SQl.Add(' /*4.수정퇴근데이터* -start*/                                                                                                       ');
          SQl.Add(' select  b.ID BIOID                                                                                                                 ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT                                                                                        ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE                  /*출근시간*/                                                                 ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE1                 /*퇴근시간*/                                                                 ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE2                 /*수정출근시간*/                                                             ');
          SQl.Add('        ,max(case when isnull(b.FLAG,'''') =''I'' then  (b.ENTDATE)                                                                 ');
          SQl.Add('                  when isnull(b.FLAG,'''') =''U'' then  (b.UENTDATE)   end )     ENTDATE3        /*수정퇴근시간*/                   ');
          SQl.Add('        ,''''       CODNAME                                                                                                         ');
          SQl.Add('        ,''''       CODNAME1                                                                                                        ');
          SQl.Add('        ,''''       CODNAME2                                                                                                        ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                         ');
          SQl.Add('              else ''퇴근''       end  CODNAME3                                                                                     ');
          SQl.Add('        ,''''       CODNAME4                                                                                                         ');
          SQl.Add('        ,'''' CH                                                                                                                    ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH1          ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b                                                                                                        ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT                                       ');
          SQl.Add('            where  substring(ID,1,1) < ''A''                                                                                        ');
          SQl.Add('              and  JOBTYPE_CD <> ''01''                                                                                             ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''                                                                                          ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''                                                                             ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c                                          ');
          SQl.Add(' where b.ENTDATE >=  ''' + v_from + '''                                                                                             ');
          SQl.Add(' and   b.ENTDATE <=  ''' + v_to+ '''                                                                                                ');
          SQl.Add(' and   b.ASSIGUBN =''2''                                                                                                            ');
          SQl.Add(' and   b.ID = c.ID                                                                                                                  ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE                                                                                   ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE                                                                                  ');
          SQl.Add(' and   isnull(b.FLAG,'''')    in (''U'',''I'')                                                                                      ');
          if (trim(v_id) <>  '') then begin
          SQl.Add(' and  b.ID  = ''' + v_id + '''                                                                                                      ');
          end;
          if  v_day <> 'N' then
          begin
          SQl.Add(' and datename(dw,convert(date,b.ENTDATE)) ='''+ v_day+'''                                                                          ');
          end;
          SQl.Add(' group by b.ID ,convert(char(8),b.ENTDATE,112)                                                                                      ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB                         ');
          SQl.Add('              else ''퇴근''       end                                                                                               ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end              ');

          SQl.Add(' /*4.수정퇴근데이터* -end*/                                                                                                         ');

          SQl.Add(' /*3.근태데이터*-start*/                                                                                                            ');
          SQl.Add(' union all                                                                                                                             ');
          SQl.Add(' Select A.ID  BIOID                                                                                                                 ');
          SQl.Add('       ,B.DTE ENT                                                                                                                   ');
          SQl.Add('       , null ENTDATE                                                                                                               ');
          SQl.Add('       , null ENTDATE1                                                                                                              ');
          SQl.Add('       , null ENTDATE2                                                                                                              ');
          SQl.Add('       , null ENTDATE3                                                                                                              ');
          SQl.Add('       ,''''       CODNAME                                                                                                          ');
          SQl.Add('       ,''''       CODNAME1                                                                                                         ');
          SQl.Add('       ,''''       CODNAME2                                                                                                         ');
          SQl.Add('       ,''''       CODNAME3                                                                                                         ');
          SQl.Add('       ,G.CODNAME  CODNAME4                                                                                                         ');
          SQl.Add('       ,'''' CH                                                                                                                     ');
          SQl.Add('       ,'''' CH1                                                                                                                    ');
          SQl.Add(' From  jmis.dbo.GAWRKSAT  A,  jmis.dbo.GAWRKSDT B ,jmis.dbo.CCDEPART C,                                                             ');
          SQl.Add('      (select B.CCD, B.CODNAME  from jmis.dbo.CCCODEST B where B.CODEGUBN = ''003'')  G                                             ');
          SQl.Add(' Where 1=1                                                                                                                          ');
          SQl.Add('  And A.ID          = B.ID                                                                                                          ');
          SQl.Add('  And A.SDTE        = B.SDTE                                                                                                        ');
          SQl.Add('  And A.COST_UNT_CD = C.DEPT_CD                                                                                                     ');
          SQl.Add('  And A.CLS_CD      = G.CCD                                                                                                         ');
          SQl.Add('  And B.DTE         >=  ''' + copy(v_from,1,8)+ '''                                                                                 ');
          SQl.Add('  And B.DTE         <=  ''' + copy(v_to,1,8)+ '''                                                                                   ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('  And B.ID  = ''' + v_id + '''                                                                                                      ');
          end;
          if  v_day <> 'N' then
          begin
          SQl.Add(' and datename(dw,convert(date,A.SDTE)) ='''+ v_day+'''                                                                              ');
          end;
//          SQl.Add('  AND A.CLS_CD <> ''13''   /*휴직제외*/                                                                                             ');
          SQl.Add(' /*3.근태데이터*-end*/                                                                                                              ');
          SQl.Add(' /*4.결근데이터*-start*/                                                                                                            ');
          SQl.Add(' union all                                                                                                                             ');
          SQl.Add(' Select A.ID BIOID                                                                                                                  ');
          SQl.Add('       ,A.ENT                                                                                                                       ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE                                                                                        ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE1                                                                                       ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE2                                                                                       ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE3                                                                                       ');
          SQl.Add('       ,''''        CODNAME                                                                                                         ');
          SQl.Add('       ,''''        CODNAME1                                                                                                        ');
          SQl.Add('       ,''''        CODNAME2                                                                                                        ');
          SQl.Add('       ,''''        CODNAME3                                                                                                        ');
          SQl.Add('       ,A.CODNAME   CODNAME4                                                                                                        ');
          SQl.Add('       ,'''' CH                                                                                                                     ');
          SQl.Add('       ,'''' CH1                                                                                                                    ');
          SQl.Add(' From (                                                                                                                             ');
          SQl.Add('    select c.ID                                                                                                                     ');
          SQl.Add('          ,convert(char(8),convert(date,INDTE1),112) ENT                                                                            ');
          SQl.Add('          ,convert(date,INDTE1) ENTDATE                                                                                             ');
          SQl.Add('          ,case when (isnull(b.holiday,'''') = '''' ) and                                                                           ');
          SQl.Add('                     (datename(dw,convert(date,a.INDTE1)) = ''Saturday'') then ''토요일''                                           ');
          SQl.Add('                when (isnull(b.holiday,'''') = '''' ) and                                                                           ');
          SQl.Add('                     (datename(dw,convert(date,a.INDTE1)) = ''Sunday'') then ''일요일''                                             ');
          SQl.Add('                when (isnull(b.holiday,'''') <> '''' ) then  holiname else ''결근'' end CODNAME                                     ');
          SQl.Add('      from jmis.dbo.JGAWORKDAY   a                                                                                                  ');
          SQl.Add('          ,(select holiday,holiname from jocs.dbo.coholymt                                                                           ');
          SQl.Add('            where holiday >=''' + v_from + ''' and   holiday <=''' + v_to + '''                                                     ');
          SQl.Add('              and datename(dw,convert(date,holiday))  not in (''Saturday'',''Sunday'') ) b                                          ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT                                       ');
          SQl.Add('            where  substring(ID,1,1) < ''A''                                                                                        ');
          SQl.Add('              and  JOBTYPE_CD <> ''01''                                                                                             ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''                                                                                          ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''                                                                             ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c                                          ');
          SQl.Add('      where a.INDTE1  >='''+ copy(v_from,1,4)+'-' + copy(v_from,5,2)+'-' +copy(v_from,7,2) +'''                                     ');
          SQl.Add('        and a.INDTE1  <= '''+ copy(v_to,1,4)+'-'  + copy(v_to,5,2)+'-'  +copy(v_to,7,2)  +'''                                       ');
          SQl.Add('        and convert(char(8),convert(date,a.INDTE1),112) >= c.IN_DTE                                                                 ');
          SQl.Add('        and convert(char(8),convert(date,a.INDTE1),112) <= c.RET_DTE                                                                ');
          SQl.Add('        and a.INDTE1 *=holiday                                                                                                      ');
          if  v_day <> 'N' then
          begin
          SQl.Add(' and datename(dw,convert(date,a.INDTE1)) ='''+ v_day+'''                                                                            ');
          end;
          SQl.Add('        ) A                                                                                                                         ');
          SQl.Add(' Where not exists ( SElect distinct 1 FRom                                                                                          ');
          SQl.Add('                    (Select a.ID,a.DTE From                                                                                         ');
          SQl.Add('                      (select B.ID,B.DTE                                                                                            ');
          SQl.Add('                        from jmis.dbo.GAWRKSAT  A,  jmis.dbo.GAWRKSDT B                                                             ');
          SQl.Add('                        where A.ID          = B.ID                                                                                  ');
          SQl.Add('                        and   A.SDTE        = B.SDTE                                                                                ');
          SQl.Add('                        and   B.DTE         >= ''' + copy(v_from,1,8)+ '''                                                          ');
          SQl.Add('                        and   B.DTE         <= ''' + copy(v_to,1,8)+ '''                                                            ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('                        and   A.ID  = ''' + v_id + '''                                                                              ');
          end;
          if  v_day <> 'N' then
          begin
          SQl.Add('                       and datename(dw,convert(date,A.SDTE)) ='''+ v_day+'''                                                        ');
          end;
          SQl.Add('                        union all                                                                                                   ');
          SQl.Add('                        select b.ID                                                                                                 ');
          SQl.Add('                              ,convert(char(8),b.ENTDATE,112)  ENT                                                                  ');
          SQl.Add('                        from jmis.dbo.GAENTERADM b                                                                                  ');
          SQl.Add('                        where b.ENTDATE >= ''' + v_from + '''                                                                       ');
          SQl.Add('                        and   b.ENTDATE <= ''' + v_to+ '''                                                                          ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('                        and   b.ID  = ''' + v_id + '''                                                                              ');
          end;
          if  v_day <> 'N' then
          begin
          SQl.Add('                       and datename(dw,convert(date,b.ENTDATE)) ='''+ v_day+'''                                                     ');
          end;
          SQl.Add('                        ) a                                                                                                         ');
          SQl.Add('                     ) b  Where A.ID = b.ID   And  A.ENT =b.DTE  )                                                                  ');
          SQl.Add('                                                                                                                                    ');
          SQl.Add('/*4.결근데이터*-end*/                                                                                                               ');
          SQl.Add(' ) x,jmis.dbo.GAINSAMT a, jmis.dbo.CCDEPART b                                                                                       ');
          SQl.Add(' WHERE x.BIOID =a.ID                                                                                                                ');
          SQl.Add(' AND   a.COST_UNT_CD = b.DEPT_CD                                                                                                    ');
          SQl.Add(' GROUP BY a.COST_UNT_CD,b.DEPT_NM,x.BIOID, a.NM, x.ENT                                                                              ');
          SQl.Add(' ) y    ) A                                                                                                                         ');

         //A.소속부서 지정하고, 사번이 있을경우
         If (v_dept <> 'N') and (trim(v_id) <> '') Then Begin
          SQl.Add('WHERE A.COST_UNT_CD    = ''' + v_dept + '''                         ');
          SQl.Add('AND   (A.BIOID  = ''' + v_id + ''' OR A.NM   = ''' + v_id + ''' )   ');
            if (v_gubun = '결근') then
               SQl.Add('AND  isnull(A.SAYU4,'''')  = ''' + v_gubun + '''  ')
            else if (v_gubun = '정상출근') or (v_gubun = '지각') or (v_gubun = '출근미처리') then
              begin
              SQl.Add('and (case  when ((A.TIME2 <> '''') and (A.TIME2 <> ''00:00'') and (A.TIME2 <> ''23:59'')) then  A.SAYU2 ');
              SQl.Add('     else  A.SAYU  end )  =''' + v_gubun + '''                                                          ');
              end
            else if (v_gubun = '정상퇴근') or (v_gubun = '조기퇴근')  or  (v_gubun = '퇴근미처리') then
              begin
              SQl.Add('and (case  when ((A.TIME3 <> '''') and (A.TIME3 <> ''00:00'') and (A.TIME3 <> ''23:59'')) then  A.SAYU3 ');
              SQl.Add('     else  A.SAYU1  end )  =''' + v_gubun + '''                                                         ');
              end  ;
         End;

         //B.소속부서 지정하지 않고, 사번이 있을경우
         If (v_dept = 'N') and (trim(v_id) <> '') Then Begin
          SQl.Add('WHERE  (A.BIOID  = ''' + v_id + ''' OR A.NM   = ''' + v_id + ''' )   ');
            if (v_gubun = '결근') then
               SQl.Add('AND  ((isnull(A.SAYU4,'''')  = ''' + v_gubun + ''' ) or  (isnull(A.SAYU1,'''')  = ''' + v_gubun + ''' ))                   ')
            else if (v_gubun = '정상출근') or (v_gubun = '지각') or (v_gubun = '출근미처리') then
              begin
              SQl.Add('and (case  when ((A.TIME2 <> '''') and (A.TIME2 <> ''00:00'') and (A.TIME2 <> ''23:59'')) then  A.SAYU2 ');
              SQl.Add('     else  A.SAYU  end )  =''' + v_gubun + '''                                                          ');
              end
            else if (v_gubun = '정상퇴근') or (v_gubun = '조기퇴근')  or  (v_gubun = '퇴근미처리') then
              begin
              SQl.Add('and (case  when ((A.TIME3 <> '''') and (A.TIME3 <> ''00:00'') and (A.TIME3 <> ''23:59'')) then  A.SAYU3 ');
              SQl.Add('     else  A.SAYU1  end )  =''' + v_gubun + '''                                                         ');
              end  ;
         End;

         //C.소속부서 지정하고, 사번이 없을경우
         If (v_dept <> 'N') and (trim(v_id) = '') Then Begin
          SQl.Add('WHERE A.COST_UNT_CD    = ''' + v_dept + '''                          ');
            if (v_gubun = '결근') then
               SQl.Add('AND  ((isnull(A.SAYU4,'''')  = ''' + v_gubun + ''' ) or  (isnull(A.SAYU1,'''')  = ''' + v_gubun + ''' ))                   ')
            else if (v_gubun = '정상출근') or (v_gubun = '지각') or (v_gubun = '출근미처리') then
              begin
              SQl.Add('and (case  when ((A.TIME2 <> '''') and (A.TIME2 <> ''00:00'') and (A.TIME2 <> ''23:59'')) then  A.SAYU2 ');
              SQl.Add('     else  A.SAYU  end )  =''' + v_gubun + '''                                                          ');
              end
            else if (v_gubun = '정상퇴근') or (v_gubun = '조기퇴근')  or  (v_gubun = '퇴근미처리') then
              begin
              SQl.Add('and (case  when ((A.TIME3 <> '''') and (A.TIME3 <> ''00:00'') and (A.TIME3 <> ''23:59'')) then  A.SAYU3 ');
              SQl.Add('     else  A.SAYU1  end )  =''' + v_gubun + '''                                                         ');
              end  ;
         End;

         //D.소속부서 지정하지않고,사번도 없으면서 근태구분값이 있을경우
         If (v_dept = 'N') and (trim(v_id) = '')  Then Begin
            if (v_gubun = '결근') then
               SQl.Add('WHERE  ((isnull(A.SAYU4,'''')  = ''' + v_gubun + ''' ) or  (isnull(A.SAYU1,'''')  = ''' + v_gubun + ''' ))                   ')

            else if (v_gubun = '정상출근') or (v_gubun = '지각') or (v_gubun = '출근미처리') then
              begin
              SQl.Add('WHERE (case  when ((A.TIME2 <> '''') and (A.TIME2 <> ''00:00'') and (A.TIME2 <> ''23:59'')) then  A.SAYU2 ');
              SQl.Add('     else  A.SAYU  end )  =''' + v_gubun + '''                                                            ');
              end
            else if (v_gubun = '정상퇴근') or (v_gubun = '조기퇴근')  or  (v_gubun = '퇴근미처리') then
              begin
              SQl.Add('WHERE (case  when ((A.TIME3 <> '''') and (A.TIME3 <> ''00:00'') and (A.TIME3 <> ''23:59'')) then  A.SAYU3 ');
              SQl.Add('     else  A.SAYU1  end )  =''' + v_gubun + '''                                                           ');
              end  ;
         End;

          SQl.Add(' order by A.BIOID, A.ENT                                                                                                            ');

        if GetUserIP ='192.168.2.202' then
         begin
         AQuery.SQL.SaveToFile('C:\insa.TXT');
         end;
         
        Open;
         first;

       If  AQuery.RecordCount <= 0 Then
         Begin
         AQuery.Close;
         Result := 0;
         Exit;
       End;

       Value_Insert(AQuery,  0,  va_COST_UNT_CD  );
       Value_Insert(AQuery,  1,  va_DEPT_NM      );    
       Value_Insert(AQuery,  2,  va_BIOID        );    
       Value_Insert(AQuery,  3,  va_NM           );
       Value_Insert(AQuery,  4,  va_ENTDATE      );
       Value_Insert(AQuery,  5,  va_ENT          );
       Value_Insert(AQuery,  6,  va_TIME         );
       Value_Insert(AQuery,  7,  va_SAYU         );
       Value_Insert(AQuery,  8,  va_TIME1        );
       Value_Insert(AQuery,  9,  va_SAYU1        );
       Value_Insert(AQuery, 10,  va_TIME2        );
       Value_Insert(AQuery, 11,  va_SAYU2        );
       Value_Insert(AQuery, 12,  va_TIME3        );
       Value_Insert(AQuery, 13,  va_SAYU3        );
       Value_Insert(AQuery, 14,  va_SAYU4        );
       Value_Insert(AQuery, 15,  va_CH           );
       Value_Insert(AQuery, 16,  va_CH1          );

      Result := RecordCount;
    end;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGAENTERADMT.StringGrid1DblClick(Sender: TObject);
var
v_chdate :string;
begin
 //일단 먼저 clear시킨다.-start
 cbx_chul.Checked  :=false  ;
 cbx_chul1.Checked :=false  ;
 cbx_tae.Checked   :=false  ;
 cbx_tae1.Checked  :=false  ;
 cb_chustat.ItemIndex :=-1;
 cb_taestat.ItemIndex :=-1;
 MaskEdit4.Text := '00:00' ;
 MaskEdit5.Text := '00:00' ;
 //일단 먼저 clear시킨다.-end

   ed_seid.Text        := StringGrid1.Cells[2, StringGrid1.Row] ;
   pl_name.Caption     := StringGrid1.Cells[3, StringGrid1.Row] ;
   pl_deptname.Caption := StringGrid1.Cells[1, StringGrid1.Row] ;
//출근시간
    DTP4.Date           := StrToDatetime(trim(StringGrid1.Cells[5, StringGrid1.Row]) +' '+StringGrid1.Cells[6, StringGrid1.Row] ) ;
    MaskEdit5.Text      := StringGrid1.Cells[6, StringGrid1.Row] ;
    MaskEdit1.Text      := StringGrid1.Cells[6, StringGrid1.Row] ;
//퇴근시간
   DTP3.Date           := StrToDatetime(trim(StringGrid1.Cells[5, StringGrid1.Row]) +' '+StringGrid1.Cells[8, StringGrid1.Row] ) ;
   MaskEdit4.Text      := StringGrid1.Cells[8, StringGrid1.Row] ;
   MaskEdit2.Text      := StringGrid1.Cells[6, StringGrid1.Row] ;

  if MaskEdit4.Text = '  :  ' then  MaskEdit4.Text := '00:00' ;
  if MaskEdit5.Text = '  :  ' then  MaskEdit5.Text := '00:00' ;
  if MaskEdit1.Text = '  :  ' then  MaskEdit1.Text := '00:00' ;
  if MaskEdit2.Text = '  :  ' then  MaskEdit2.Text := '00:00' ;

// btn_search2Click(sender);

    v_chdate :=  trim(StringGrid1.Cells[10, StringGrid1.Row]) ;
 //1.출근변경사유가 있으면 표기 -start
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := GADMCOS.ADOConn;

     with BQuery do
     begin
      Close;
      sql.Clear;
      sql.Add('SELECT  max(isnull(UREASON,''''))  UREASON               ');
      sql.Add(' FROM GAENTERADM                                         ');
      sql.Add(' WHERE ID         = ''' + ed_seid.Text +'''              ');
      sql.Add(' AND   ASSIGUBN   =''1''                                 ');
      sql.Add(' AND   isnull(FLAG,'''') in (''U'',''I'')                ');
      sql.Add(' AND  convert(char(8),ENTDATE, 112)= '''+ v_chdate+'''   ');
      Open;
      first;
      if (BQuery.RecordCount > 0) and (trim(BQuery.Fields[0].AsString) <>'')  then
       ed_reason.Text  :=BQuery.Fields[0].AsString
      else
       ed_reason.Text :='';
     end;
   BQuery.Close;
   BQuery.Free;
 //1.출근변경사유가 있으면 표기 -end

 //2.퇴근변경사유가 있으면 표기 -start
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := GADMCOS.ADOConn;

     with BQuery do
     begin
      Close;
      sql.Clear;
      sql.Add('SELECT  max(isnull(UREASON1,''''))  UREASON1             ');
      sql.Add(' FROM GAENTERADM                                         ');
      sql.Add(' WHERE ID         = ''' + ed_seid.Text +'''              ');
      sql.Add(' AND   ASSIGUBN   =''2''                                 ');
      sql.Add(' AND   isnull(FLAG,'''') in (''U'',''I'')                ');
      sql.Add(' AND  convert(char(8),ENTDATE, 112)= '''+ v_chdate+'''   ');
      Open;
      first;
      if (BQuery.RecordCount > 0) and (trim(BQuery.Fields[0].AsString) <>'')  then
       ed_reason1.Text  :=BQuery.Fields[0].AsString
      else
       ed_reason1.Text :='';
     end;
   BQuery.Close;
   BQuery.Free;
 //2.퇴근변경사유가 있으면 표기 -end

end;

procedure TGAENTERADMT.bbt_inserDateClick(Sender: TObject);
var
 i: integer;
 dSDate, dEDate: TDate;
 v_date :string;
begin
    dSDate := 0;
    dEDate := 0;
    dSDate:=DTPM1.Date ;
    dEDate:=DTPM2.Date ;
    CListBox1.Items.Clear;
    for i := 0 to Trunc(dEDate - dSDate) do
    begin
        CListBox1.Items.Add(DateToStr(dSDate + i));
        CListBox1.Checked[i] := True;
    end;
   lb_su.Caption :=IntToStr(i);
end;

procedure TGAENTERADMT.bbt_saveClick(Sender: TObject);
var
i,Rc :integer;
begin
     for i := 0 to CListBox1.Items.Count - 1 do
     begin
         begin
             Rc := 0;
             Rc := Insert_GAWORKDAY( copy(Trim(DateToStr(StrToDate(CListBox1.Items.Strings[i]))),1,4),
                 Trim(DateToStr(StrToDate(CListBox1.Items.Strings[i]))), i );
         end;
     end;
    showmessage('저장완료');
end;

function TGAENTERADMT.Insert_GAWORKDAY(WORK_YEAR, INDTE1 : string; YEAR:integer ): Integer;
var
   AQuery: TADOQuery;
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;
    try
        Result := 0;
        with AQuery do
        begin
            Sql.Clear;
            Sql.Add(' INSERT INTO JGAWORKDAY (WORK_GUBN,WORK_YEAR,YEAR,INDTE1,INDTE2) VALUES (');
            Sql.Add(' ''1''                                                                 ,');
            sql.Add(' ''' +Trim(WORK_YEAR)    +'''                                          ,');
            Sql.Add(' :YEAR                                                                 ,');
            sql.Add(' ''' +Trim(INDTE1)    +'''                                             ,');
            Sql.Add(' ''1900-01-01''                                                        )');
            Parameters.ParamByName('YEAR').Value :=YEAR ;
            ExecSql;
        end;
    except
        on E: Exception do
        begin
            Result := -1;
        end;
    end;
end;

procedure TGAENTERADMT.btn_idsaveClick(Sender: TObject);
var
v_chdate, v_taedate,v_id ,v_nm ,v_DEPTNM,v_chdate1,v_taedate1,s_chdate,s_taedate :string;
AQuery ,BQuery : TADOQuery;
begin
 if (cbx_chul.Checked = false) and (cbx_tae.Checked = false)  and
    (cbx_chul1.Checked = false) and (cbx_tae1.Checked = false)
   then
   begin
   showmessage('변경할 출근 또는 퇴근이 선택되지 않았습니다! 선택하세요!');
   exit;
   end;

 if trim(ed_seid.Text) ='' then
   begin
   showmessage('저장할 사번이 선택되지 않았습니다! 입력하세요!');
   exit;
   end;

//1.출근시간과 퇴근시간을 구한다.
  if MaskEdit4.Text = '  :  ' then
     MaskEdit4.Text := '00:00' ;

  if MaskEdit5.Text = '  :  ' then
     MaskEdit5.Text := '00:00' ;

  if MaskEdit1.Text = '  :  ' then
     MaskEdit1.Text := '00:00' ;

  if MaskEdit2.Text = '  :  ' then
     MaskEdit2.Text := '00:00' ;



   v_chdate    := DateToStr2(DTP4.Date) ;// +' '+  MaskEdit5.Text ;
   v_chdate1   := DateToStr2(DTP4.Date) +' '+  MaskEdit5.Text ;

   v_taedate   := DateToStr2(DTP4.Date) ;//+' '+  MaskEdit4.Text ;
   v_taedate1  := DateToStr2(DTP4.Date) +' '+  MaskEdit4.Text ;

  if (cbx_chul.Checked =TRUE) and ((MaskEdit5.Text = '00:00' ) or  (MaskEdit5.Text = '  :  ')) then
     begin
     showmessage('변경할 출근시간이 입력되지않아 저장되지 않습니다. 시간을 확인하세요!');
     exit;
     end;


  if (cbx_tae.Checked =TRUE) and ((MaskEdit4.Text = '00:00' ) or  (MaskEdit4.Text = '  :  ' )) then
     begin
     showmessage('변경할 퇴근시간이 입력되지않아 저장되지 않습니다. 시간을 확인하세요!');
     exit;
     end;


//2.이름이나 사번을 이용했을때 각각의 경우에도 사번 및 성명을 조회할 수 있도록 추가
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := GADMCOS.ADOConn;

     With BQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select a.ID, a.NM  ,a.JOBTYPE_CD, a.COST_UNT_CD ,  ');
          SQl.Add('       b.DEPT_NM, c.CODNAME AS JOB_NM              ');
          SQl.Add(' from GAINSAMT a , CCDEPART b ,                    ');
          SQl.Add('     (SELECT CCD, CODNAME FROM CCCODEST            ');
          SQl.Add('      WHERE 1=1 AND CODEGUBN = ''005'') c          ');
          SQl.Add('where (a.ID  = ''' + ed_seid.Text + '''            ');
          SQl.Add('        OR a.NM    = ''' + ed_seid.Text+ '''  )    ');
          SQl.Add(' and a.COST_UNT_CD  = b.DEPT_CD                    ');
          SQl.Add(' and a.JOBTYPE_CD =  c.CCD                         ');

      Open;
       v_id     :=  BQuery.Fields[0].AsString;
       v_nm     :=  BQuery.Fields[1].AsString;
       v_DEPTNM :=  BQuery.Fields[4].AsString;
      End;
      BQuery.Close;
      BQuery.Free;

//3.insert &  update작업을 진행한다
//3-1.출근시간변경 -start
 IF cbx_chul.Checked =TRUE THEN
 BEGIN
   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GADMCOS.ADOConn;

     With AQuery Do
      Begin
       Close;
       sql.Clear;
       Sql.Add('IF NOT EXISTS  (                                                                ');
       sql.Add('   SELECT  ENTDATE                                                              ');
       sql.Add('   FROM GAENTERADM                                                              ');
       sql.Add('   WHERE ID         = ''' + ed_seid.Text +'''                                   ');
       sql.Add('   AND   ASSIGUBN   =''1''                                                      ');
      // sql.Add('   AND   convert(char(8),ENTDATE, 112)+'' ''+convert(char(5),ENTDATE, 108)      ');
      // sql.Add('      = ''' + v_chdate + '''      )                                            ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''      )            ');
       sql.Add('Begin                                                                           ');
       sql.Add('INSERT INTO GAENTERADM (ENTDATE   ,                                             ');
       sql.Add('                        ID        ,                                             ');
       sql.Add('                        NM        ,                                             ');
       sql.Add('                        HOSPNM    ,                                             ');
       sql.Add('                        DEPTNM    ,                                             ');
       sql.Add('                        ASSINM    ,                                             ');
       sql.Add('                        ASSIGUBN  ,                                             ');
       sql.Add('                        WORKDATE  ,                                             ');
       sql.Add('                        WORKID    ,                                             ');
       sql.Add('                        FLAG      ,                                             ');
       sql.Add('                        UREASON   )                                             ');
       sql.Add('    VALUES (  ''' + v_chdate1 +'''                                              ');
       sql.Add('            ,  ''' + v_id     +'''                                              ');
       sql.Add('            ,  ''' + v_nm     +'''                                              ');
       sql.Add('            ,  ''서울시립장애인치과병원''                                       ');
       sql.Add('            ,  ''' + v_DEPTNM     +'''                                          ');
       sql.Add('            ,  ''출근''                                                         ');
       sql.Add('            ,  ''1''                                                            ');
       sql.Add('            ,  getdate()                                                        ');
       sql.Add('            ,  ''' + s_UserId + '''                                             ');
       sql.Add('            ,  ''I''                                                            ');
       sql.Add('            ,  ''' + ed_reason.Text + '''    )                                  ');
       sql.Add('    RETURN                                                                      ');
       sql.Add(' End                                                                            ');
       sql.Add(' ELSE BEGIN                                                                     ');
       sql.Add('  UPDATE  GAENTERADM                                                            ');
       sql.Add('  SET     UENTDATE    = ''' + v_chdate1+ '''       ,                            ');
       sql.Add('          UID         = ''' + s_UserId + '''      ,                             ');
       sql.Add('          FLAG        = ''U''                     ,                             ');
       sql.Add('          UWORKDATE   = getdate()                 ,                             ');
       sql.Add('          UREASON     =''' + ed_reason.Text + '''                               ');
       sql.Add('   WHERE ID        = ''' + ed_seid.Text +'''                                    ');
//       sql.Add('   AND   convert(char(8),ENTDATE, 112)+'' ''+convert(char(5),ENTDATE, 108)      ');
//       sql.Add('      = ''' + v_chdate + '''                                                    ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''                   ');
       sql.Add('   AND   ASSIGUBN  =''1''                                                       ');
       sql.Add('  RETURN                                                                        ');
       sql.Add('End                                                                             ');
       ExecSQL;
      End;
     AQuery.Close;
     AQuery.Free;
 END;
//3-1.출근시간변경 -end

//3-2.퇴근시간변경 -start
 IF cbx_tae.Checked =TRUE THEN
 BEGIN
   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GADMCOS.ADOConn;

     With AQuery Do
      Begin
       Close;
       sql.Clear;
       Sql.Add('IF NOT EXISTS  (                                                                ');
       sql.Add('   SELECT  ENTDATE                                                              ');
       sql.Add('   FROM GAENTERADM                                                              ');
       sql.Add('   WHERE ID         = ''' + ed_seid.Text +'''                                   ');
       sql.Add('   AND   ASSIGUBN   =''2''                                                      ');
//       sql.Add('   AND   convert(char(8),ENTDATE, 112)+'' ''+convert(char(5),ENTDATE, 108)      ');
//       sql.Add('      = ''' + v_taedate + '''      )                                            ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112) = ''' + v_taedate + '''      )           ');
       sql.Add('Begin                                                                           ');
       sql.Add('INSERT INTO GAENTERADM (ENTDATE   ,                                             ');
       sql.Add('                        ID        ,                                             ');
       sql.Add('                        NM        ,                                             ');
       sql.Add('                        HOSPNM    ,                                             ');
       sql.Add('                        DEPTNM    ,                                             ');
       sql.Add('                        ASSINM    ,                                             ');
       sql.Add('                        ASSIGUBN  ,                                             ');
       sql.Add('                        WORKDATE  ,                                             ');
       sql.Add('                        WORKID    ,                                             ');
       sql.Add('                        FLAG      ,                                             ');
       sql.Add('                        UREASON1  )                                             ');
       sql.Add('    VALUES (  ''' + v_taedate1 +'''                                             ');
       sql.Add('            ,  ''' + v_id     +'''                                              ');
       sql.Add('            ,  ''' + v_nm     +'''                                              ');
       sql.Add('            ,  ''서울시립장애인치과병원''                                       ');
       sql.Add('            ,  ''' + v_DEPTNM     +'''                                          ');
       sql.Add('            ,  ''퇴근''                                                         ');
       sql.Add('            ,  ''2''                                                            ');
       sql.Add('            ,  getdate()                                                        ');
       sql.Add('            ,  ''' + s_UserId + '''                                             ');
       sql.Add('            ,  ''I''                                                            ');
       sql.Add('            ,  ''' + ed_reason1.Text + '''    )                                 ');
       sql.Add('    RETURN                                                                      ');
       sql.Add(' End                                                                            ');
       sql.Add(' ELSE BEGIN                                                                     ');
       sql.Add('  UPDATE  GAENTERADM                                                            ');
       sql.Add('  SET     UENTDATE    = ''' + v_taedate1+ '''      ,                            ');
       sql.Add('          UID         = ''' + s_UserId + '''      ,                             ');
       sql.Add('          FLAG        = ''U''                     ,                             ');
       sql.Add('          UWORKDATE   = getdate()                 ,                             ');
       sql.Add('          UREASON1    =''' + ed_reason1.Text + '''                              ');
       sql.Add('   WHERE ID        = ''' + ed_seid.Text +'''                                    ');
//       sql.Add('   AND   convert(char(8),ENTDATE, 112)+'' ''+convert(char(5),ENTDATE, 108)      ');
//       sql.Add('      = ''' + v_taedate + '''                                                   ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112)  = ''' + v_taedate + '''                 ');
       sql.Add('   AND   ASSIGUBN  =''2''                                                       ');
       sql.Add('  RETURN                                                                        ');
       sql.Add('End                                                                             ');
       ExecSQL;
      End;
     AQuery.Close;
     AQuery.Free;
 END;
//3-2.퇴근시간변경 -end


//3-3.출근상태변경 -start
 IF cbx_chul1.Checked =TRUE THEN
 BEGIN

    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := GADMCOS.ADOConn;

     With BQuery Do Begin
         Close;
          SQL.Clear;
          sql.Add('SELECT  ENTDATE                                            ');
          sql.Add('FROM GAENTERADM                                            ');
          sql.Add('WHERE ID         = ''' + ed_seid.Text +'''                 ');
          sql.Add('AND   ASSIGUBN   =''1''                                    ');
          sql.Add('AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + ''' ');
       Open;
       If BQuery.RecordCount > 0 then
          s_chdate :=  BQuery.Fields[0].AsString
       Else
         Begin
          if ((MaskEdit5.Text = '00:00' ) or  (MaskEdit5.Text = '  :  '))  then
           begin
           showmessage('출근시간이 없습니다! 출근시간을 입력하세요!');
           cbx_chul.Checked :=true;
           exit;
           end
          else
           begin
           s_chdate  :=  v_chdate1;
           end
         End;
      End;
      BQuery.Close;
      BQuery.Free;


   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GADMCOS.ADOConn;

     With AQuery Do
      Begin
       Close;
       sql.Clear;
       Sql.Add('IF NOT EXISTS  (                                                                ');
       sql.Add('   SELECT  ENTDATE                                                              ');
       sql.Add('   FROM GAENTERADM                                                              ');
       sql.Add('   WHERE ID         = ''' + ed_seid.Text +'''                                   ');
       sql.Add('   AND   ASSIGUBN   =''1''                                                      ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''      )            ');
       sql.Add('Begin                                                                           ');
       sql.Add('INSERT INTO GAENTERADM (ENTDATE   ,                                             ');
       sql.Add('                        ID        ,                                             ');
       sql.Add('                        NM        ,                                             ');
       sql.Add('                        HOSPNM    ,                                             ');
       sql.Add('                        DEPTNM    ,                                             ');
       sql.Add('                        ASSINM    ,                                             ');
       sql.Add('                        ASSIGUBN  ,                                             ');
       sql.Add('                        WORKDATE  ,                                             ');
       sql.Add('                        WORKID    ,                                             ');
       sql.Add('                        FLAG      ,                                             ');
       sql.Add('                        GAENGB    )                                             ');
       sql.Add('    VALUES (  ''' + s_chdate +'''                                               ');
       sql.Add('            ,  ''' + v_id     +'''                                              ');
       sql.Add('            ,  ''' + v_nm     +'''                                              ');
       sql.Add('            ,  ''서울시립장애인치과병원''                                       ');
       sql.Add('            ,  ''' + v_DEPTNM     +'''                                          ');
       sql.Add('            ,  ''출근''                                                         ');
       sql.Add('            ,  ''1''                                                            ');
       sql.Add('            ,  getdate()                                                        ');
       sql.Add('            ,  ''' + s_UserId + '''                                             ');
       sql.Add('            ,  ''I''                                                            ');
       sql.Add('            ,  ''' + cb_chustat.Text + '''    )                                 ');
       sql.Add('    RETURN                                                                      ');
       sql.Add(' End                                                                            ');
       sql.Add(' ELSE BEGIN                                                                     ');
       sql.Add('  UPDATE  GAENTERADM                                                            ');
       sql.Add('  SET     UID         = ''' + s_UserId + '''      ,                             ');
       sql.Add('          FLAG        = ''U''                     ,                             ');
       sql.Add('          UWORKDATE   = getdate()                 ,                             ');
       sql.Add('          GAENGB     =''' + cb_chustat.Text + '''                               ');
       sql.Add('   WHERE ID        = ''' + ed_seid.Text +'''                                    ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''                   ');
       sql.Add('   AND   ASSIGUBN  =''1''                                                       ');
       sql.Add('  RETURN                                                                        ');
       sql.Add('End                                                                             ');
       ExecSQL;
      End;
     AQuery.Close;
     AQuery.Free;
 END;
//3-3.출근상태변경 -end

//3-4.퇴근상태변경 -start
 IF cbx_tae1.Checked =TRUE THEN
 BEGIN

    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := GADMCOS.ADOConn;

     With BQuery Do Begin
         Close;
          SQL.Clear;
          sql.Add('SELECT  ENTDATE                                            ');
          sql.Add('FROM GAENTERADM                                            ');
          sql.Add('WHERE ID         = ''' + ed_seid.Text +'''                 ');
          sql.Add('AND   ASSIGUBN   =''2''                                    ');
          sql.Add('AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + ''' ');
       Open;
       If BQuery.RecordCount > 0 then
          s_taedate :=  BQuery.Fields[0].AsString
       Else
         Begin
          if ((MaskEdit4.Text = '00:00' ) or  (MaskEdit4.Text = '  :  '))  then
           begin
           showmessage('퇴근시간이 없습니다! 퇴근시간을 입력하세요!');
           cbx_tae.Checked :=true;
           exit;
           end
          else
           begin
           s_taedate  :=  v_taedate1;
           end
         End;
      End;
      BQuery.Close;
      BQuery.Free;


   AQuery := TADOQuery.Create(Application);
   AQuery.Connection := GADMCOS.ADOConn;

     With AQuery Do
      Begin
       Close;
       sql.Clear;
       Sql.Add('IF NOT EXISTS  (                                                                ');
       sql.Add('   SELECT  ENTDATE                                                              ');
       sql.Add('   FROM GAENTERADM                                                              ');
       sql.Add('   WHERE ID         = ''' + ed_seid.Text +'''                                   ');
       sql.Add('   AND   ASSIGUBN   =''2''                                                      ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''      )            ');
       sql.Add('Begin                                                                           ');
       sql.Add('INSERT INTO GAENTERADM (ENTDATE   ,                                             ');
       sql.Add('                        ID        ,                                             ');
       sql.Add('                        NM        ,                                             ');
       sql.Add('                        HOSPNM    ,                                             ');
       sql.Add('                        DEPTNM    ,                                             ');
       sql.Add('                        ASSINM    ,                                             ');
       sql.Add('                        ASSIGUBN  ,                                             ');
       sql.Add('                        WORKDATE  ,                                             ');
       sql.Add('                        WORKID    ,                                             ');
       sql.Add('                        FLAG      ,                                             ');
       sql.Add('                        GAENGB    )                                             ');
       sql.Add('    VALUES (  ''' + s_taedate +'''                                              ');
       sql.Add('            ,  ''' + v_id     +'''                                              ');
       sql.Add('            ,  ''' + v_nm     +'''                                              ');
       sql.Add('            ,  ''서울시립장애인치과병원''                                       ');
       sql.Add('            ,  ''' + v_DEPTNM     +'''                                          ');
       sql.Add('            ,  ''퇴근''                                                         ');
       sql.Add('            ,  ''2''                                                            ');
       sql.Add('            ,  getdate()                                                        ');
       sql.Add('            ,  ''' + s_UserId + '''                                             ');
       sql.Add('            ,  ''I''                                                            ');
       sql.Add('            ,  ''' + trim(cb_chustat.Text) + '''    )                           ');
       sql.Add('    RETURN                                                                      ');
       sql.Add(' End                                                                            ');
       sql.Add(' ELSE BEGIN                                                                     ');
       sql.Add('  UPDATE  GAENTERADM                                                            ');
       sql.Add('  SET     UID         = ''' + s_UserId + '''      ,                             ');
       sql.Add('          FLAG        = ''U''                     ,                             ');
       sql.Add('          UWORKDATE   = getdate()                 ,                             ');
       sql.Add('          GAENGB     =''' + trim(cb_taestat.Text) + '''                         ');
       sql.Add('   WHERE ID        = ''' + ed_seid.Text +'''                                    ');
       sql.Add('   AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''                   ');
       sql.Add('   AND   ASSIGUBN  =''2''                                                       ');
       sql.Add('  RETURN                                                                        ');
       sql.Add('End                                                                             ');
       ExecSQL;
      End;
     AQuery.Close;
     AQuery.Free;
 END;
//3-4.퇴근상태변경 -end


 btn_search2Click(sender);
 showmessage('저장되었습니다!');

end;

procedure TGAENTERADMT.ed_seidExit(Sender: TObject);
begin
 if length(trim(ed_seid.Text)) > 2 then
 Gainsamt_Search2(ed_seid.Text);

end;

procedure TGAENTERADMT.ed_seidKeyPress(Sender: TObject; var Key: Char);
begin
IF Key = #13 THEN
 BEGIN
   Gainsamt_Search2(ed_seid.Text);
   btn_search2Click(sender);
 end;
end;

procedure TGAENTERADMT.btn_iddelClick(Sender: TObject);
var
v_chdate, v_id ,v_nm ,v_DEPTNM,s_ment,s_ment1 :string;
AQuery ,BQuery : TADOQuery;
begin
 if (cbx_chul.Checked = false) and (cbx_tae.Checked = false) then
   begin
   showmessage('삭제할 출근 또는 퇴근이 선택되지 않았습니다! 선택하세요!');
   exit;
   end;

 if trim(ed_seid.Text) ='' then
   begin
   showmessage('삭제할 사번이 선택되지 않았습니다! 입력하세요!');
   exit;
   end;


   v_chdate  := DateToStr2(DTP4.Date) ;

 s_ment  :='';
 s_ment1 :='';

 if (cbx_chul.Checked = true) then   s_ment  :=copy(v_chdate,1,4) +'년 '+ copy(v_chdate,5,2) +'월 '+copy(v_chdate,7,2) +'일의 출근 내역' ;

 if (cbx_tae.Checked = true) then    s_ment1 :=copy(v_chdate,1,4) +'년 '+ copy(v_chdate,5,2) +'월 '+copy(v_chdate,7,2) +'일의 퇴근 내역' ;


//2.이름이나 사번을 이용했을때 각각의 경우에도 사번 및 성명을 조회할 수 있도록 추가
    BQuery := TADOQuery.Create(Application);
    BQuery.Connection := GADMCOS.ADOConn;

     With BQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select a.ID, a.NM  ,a.JOBTYPE_CD, a.COST_UNT_CD ,  ');
          SQl.Add('       b.DEPT_NM, c.CODNAME AS JOB_NM              ');
          SQl.Add(' from GAINSAMT a , CCDEPART b ,                    ');
          SQl.Add('     (SELECT CCD, CODNAME FROM CCCODEST            ');
          SQl.Add('      WHERE 1=1 AND CODEGUBN = ''005'') c          ');
          SQl.Add('where (a.ID  = ''' + ed_seid.Text + '''            ');
          SQl.Add('        OR a.NM    = ''' + ed_seid.Text+ '''  )    ');
          SQl.Add(' and a.COST_UNT_CD  = b.DEPT_CD                    ');
          SQl.Add(' and a.JOBTYPE_CD =  c.CCD                         ');

      Open;
       v_id     :=  BQuery.Fields[0].AsString;
       v_nm     :=  BQuery.Fields[1].AsString;
       v_DEPTNM :=  BQuery.Fields[4].AsString;
      End;
      BQuery.Close;
      BQuery.Free;

//3.삭제작업을 진행할것인지 물어본다.
 If MessageDlg( v_nm+' 님의 '+ s_ment +''+ s_ment1+' 을 삭제하시겠습니까?'               +#13#10+ ''  +#13#10+
                '사용자가 입력한 데이터만 삭제됩니다.기존 CAPS자료는 삭제되지않습니다.'
                , mtConfirmation, [mbYes, mbNo], 0) = mrYES then
  Begin
   //출근기록을 삭제한다.
    if cbx_chul.Checked =TRUE then
     begin
     AQuery := TADOQuery.Create(Application);
     AQuery.Connection := GADMCOS.ADOConn;

        With AQuery Do
        Begin
          Close;
          sql.Clear;
          sql.Add('DELETE FROM GAENTERADM                                          ');
          sql.Add('WHERE ID         =''' + ed_seid.Text +'''                       ');
          sql.Add('AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''      ');
          sql.Add('AND   ASSIGUBN  =''1''                                          ');
          sql.Add('AND   isnull(FLAG,'''')  in (''U'',''I'')                       ');
          SQl.Add('AND   ISNULL(MAGAM,'''') <>''1''                                ');

          ExecSQL;
        End;
        AQuery.Close;
        AQuery.Free;
     end;

     //퇴근기록을 삭제한다.
      if cbx_tae.Checked =TRUE then
       begin
       AQuery := TADOQuery.Create(Application);
       AQuery.Connection := GADMCOS.ADOConn;
        With AQuery Do
        Begin
          Close;
          sql.Clear;
          sql.Add('DELETE FROM GAENTERADM                                       ');
          sql.Add('WHERE ID         =''' + ed_seid.Text +'''                    ');
          sql.Add('AND   convert(char(8),ENTDATE, 112) = ''' + v_chdate + '''   ');
          sql.Add('AND   ASSIGUBN  =''2''                                       ');
          sql.Add('AND   isnull(FLAG,'''')  in (''U'',''I'')                    ');
          SQl.Add('AND   ISNULL(MAGAM,'''') <>''1''                             ');
          ExecSQL;
        End;
        AQuery.Close;
        AQuery.Free;
       end;

   btn_search2Click(sender);
   showmessage('삭제되었습니다!');
  End
  Else
  Begin
  showmessage('삭제를 취소하셨습니다.');
  exit;
  end;
end;
procedure TGAENTERADMT.StringGrid1GetCellColor(Sender: TObject; ARow,
  ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
   if ARow > 0 then
   begin
      begin
         if Trim(StringGrid1.Cells[ 4, ARow]) ='토요일' then
         begin
            ABrush.Color := $00FAE6FB;
            AFont.Color  := clBlue;
         end
         else if Trim(StringGrid1.Cells[4, ARow]) = '일요일' then
         begin
            ABrush.Color := $00F0B6F3;
            AFont.Color :=  clBlue;
         end
         else if (Trim(StringGrid1.Cells[14, ARow]) = '결근') or (Trim(StringGrid1.Cells[ 7, ARow]) = '결근') then
         begin
            AFont.Color :=  clRed;
         end ;

         if (Trim(StringGrid1.Cells[15, ARow]) = 'A' )  and (ACol = 7) then
         begin
            AFont.Color :=  clGreen;
         end ;

         if (Trim(StringGrid1.Cells[16, ARow]) = 'A') and  (ACol = 9) then
         begin
            AFont.Color :=  clPurple;
         end ;

      end;
   end;

end;

procedure TGAENTERADMT.DTP2Exit(Sender: TObject);
begin
 If AnsiCompareText(ExtractFileName(Application.ExeName), 'GA4.exe') = 0 Then
  Begin
   if Trim(DateToStr2(DTP2.Date))  > Trim(DateToStr2(DTP_GET.Date))   then
      begin
      showmessage('조회기간을 현재일자보다 큰 날짜는 선택할 수 없습니다!'  +#13#10 +
                   ''+#13#10 +
                   '현재 일자로 선택됩니다!');
      DTP2.Date :=  DTP_GET.Date;
      btn_search1Click(sender);
      end;
  End;
end;

function TGAENTERADMT.search_COUNT(  var v_from, v_to ,v_id        :String ;
                                     var va_BIOID , va_NM     , va_GYUGEN,
                                         va_CHUL  , va_JIGAK  , va_CHULMI,
                                         va_TAE   , va_JOGITAE, va_TAEMI ,
                                         va_JUMAL , va_GITA
                                         :Variant  ) :  LongInt;
//var
   //AQuery: TADOQuery;
begin


     With GADMCOS.Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add('select p.BIOID,p.NM');
          SQl.Add('      ,sum(case when (p.SAYU4 =''결근'') or (p.SAYU =''결근'')  then 1 else 0 end) GYUGEN /*결근*/');
          SQl.Add('      ,sum(case when ((p.TIME2 <> '''') and (p.TIME2 <> ''00:00'') and (p.TIME2 <> ''23:59'')) and (p.SAYU2 =''정상출근'') and ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1');
          SQl.Add('                when ((p.TIME2 = '''')  or  (p.TIME2 = ''00:00'')  or  (p.TIME2 = ''23:59''))  and (p.SAYU =''정상출근'')  and ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 else 0 end ) CHUL  /*정상출근*/');
          SQl.Add('      ,sum(case when ((p.TIME2 <> '''') and (p.TIME2 <> ''00:00'') and (p.TIME2 <> ''23:59'')) and (p.SAYU2 =''지각'')   and  ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 ');
          SQl.Add('                when ((p.TIME2 = '''')  or  (p.TIME2 = ''00:00'')  or  (p.TIME2 = ''23:59''))  and (p.SAYU =''지각'')    and  ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 else 0 end )   JIGAK  /*지각*/');
          SQl.Add('      ,sum(case when ((p.TIME2 <> '''') and (p.TIME2 <> ''00:00'') and (p.TIME2 <> ''23:59'')) and (p.SAYU2 =''출근미처리'') and   ');
          SQl.Add('               ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 ');
          SQl.Add('                when ((p.TIME2 = '''')  or  (p.TIME2 = ''00:00'')  or  (p.TIME2 = ''23:59''))  and (p.SAYU =''출근미처리'') and ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 else 0 end ) CHULMI /*출근미처리*/');
          SQl.Add('      ,sum(case when ((p.TIME3 <> '''') and (p.TIME3 <> ''00:00'') and (p.TIME3 <> ''23:59'')) and (p.SAYU3 =''정상퇴근'') and ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1');
          SQl.Add('                when ((p.TIME3 = '''')  or  (p.TIME3 = ''00:00'')  or  (p.TIME3 = ''23:59''))  and (p.SAYU1 =''정상퇴근'') and ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 else 0 end )  TAE  /*정상퇴근*/');
          SQl.Add('      ,sum(case when ((p.TIME3 <> '''') and (p.TIME3 <> ''00:00'') and (p.TIME3 <> ''23:59'')) and (p.SAYU3 =''조기퇴근'') and  ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1  ');
          SQl.Add('                when ((p.TIME3 = '''')  or  (p.TIME3 = ''00:00'')  or  (p.TIME3 = ''23:59''))  and (p.SAYU1 =''조기퇴근'') and ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 else 0 end )  JOGITAE  /*조기퇴근*/ ');
          SQl.Add('      ,sum(case when ((p.TIME3 <> '''') and (p.TIME3 <> ''00:00'') and (p.TIME3 <> ''23:59'')) and (p.SAYU3 =''퇴근미처리'') and  ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 ');
          SQl.Add('                when ((p.TIME3 = '''')  or  (p.TIME3 = ''00:00'')  or  (p.TIME3 = ''23:59''))  and (p.SAYU1 =''퇴근미처리'') and  ');
          SQl.Add('                ((isnull(p.SAYU4,'''') ='''') or  (isnull(p.SAYU4,'''') in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근''))) then 1 else 0 end ) TAEMI  /*퇴근미처리*/ ');
          SQl.Add('      ,sum(case when p.ENTDATE in (''토요일'',''일요일'') then  1 else 0 end )  JUMAL    /*주말*/ ');
          SQl.Add('      ,sum(case when (isnull(p.SAYU4,'''')   not in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근'')) and (p.ENTDATE not in (''토요일'',''일요일'')) then 1 else 0 end )  GITA  /*기타*/');
          SQl.Add('from ( ');
          SQl.Add('SELECT A.COST_UNT_CD, A.DEPT_NM,A.BIOID, A.NM  ');
          SQl.Add('       ,case when A.ENTDATE =''Monday''    then  ''월요일''');
          SQl.Add('             when A.ENTDATE =''Tuesday''   then  ''화요일''');
          SQl.Add('             when A.ENTDATE =''Wednesday'' then  ''수요일''');
          SQl.Add('             when A.ENTDATE =''Thursday''  then  ''목요일''');
          SQl.Add('             when A.ENTDATE =''Friday''    then  ''금요일''');
          SQl.Add('             when A.ENTDATE =''Saturday''  then  ''토요일''');
          SQl.Add('             when A.ENTDATE =''Sunday''    then  ''일요일''  end  ENTDATE ');
          SQl.Add('       ,A.ENT             ');
          SQl.Add('       ,A.TIME   ,A.SAYU  ');
          SQl.Add('       ,A.TIME1  ,A.SAYU1 ');
          SQl.Add('       ,A.TIME2  ,A.SAYU2 ');
          SQl.Add('       ,A.TIME3           ');
          SQl.Add('       ,A.SAYU3           ');
          SQl.Add('       ,A.SAYU4           ');
          SQl.Add('       ,A.CH,A.CH1        ');
          SQl.Add('FROM (  ');
          SQl.Add(' select y.COST_UNT_CD, y.DEPT_NM,y.BIOID,y.NM    ');
          SQl.Add('      , datename(dw,convert(date,y.ENT)) ENTDATE ');
          SQl.Add('      , y.ENT                                    ');
          SQl.Add('      , case when  (isnull(y.CODNAME,'''') = ''''  )  and (y.ENTDATE = ''2999-12-31 23:59'') then ''''  ');
          SQl.Add('             else convert(char(5),y.ENTDATE,108)  end TIME   ');
          SQl.Add('      , case when (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and ');
          SQl.Add('                  (isnull(y.CODNAME,'''') = ''출근'')   and (convert(char(5),y.ENTDATE,108) <= ''08:30'')  then ''정상출근''  ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and   ');
          SQl.Add('                   (isnull(y.CODNAME,'''') = ''출근'')   and (convert(char(5),y.ENTDATE,108) > ''08:30'')   then ''지각'' ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                   (isnull(y.CODNAME,'''') not in ('''', ''출근''))  then y.CODNAME  ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and ');
          SQl.Add('                   ((isnull(y.CODNAME,'''') ='''')  and  (isnull(y.CODNAME1,'''') ='''')     and ');
          SQl.Add('                    (isnull(y.CODNAME2,'''') ='''') and   (isnull(y.CODNAME3,'''') =''''))  and  ');
          SQl.Add('                 isnull(y.CODNAME4,'''')  in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근'') then ''결근''');
          SQl.Add('             when   (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                   (isnull(y.CODNAME,'''') = ''''  )   and (y.ENTDATE = ''2999-12-31 23:59'')  then  ''출근미처리'' end SAYU ');
          SQl.Add('      , case when  (isnull(y.CODNAME1,'''') = ''''  )  and (y.ENTDATE1 = ''2999-12-31 23:59'') then '''' ');
          SQl.Add('             else convert(char(5),y.ENTDATE1,108) end  TIME1  ');
          SQl.Add('      , case when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                  (isnull(y.CODNAME1,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE1,108) >= ''17:30'')  then ''정상퇴근''');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and   ');
          SQl.Add('                  (isnull(y.CODNAME1,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE1,108) <  ''17:30'')  then ''조기퇴근''');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                   (isnull(y.CODNAME1,'''') not in ('''', ''퇴근''))  then y.CODNAME1 ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and ');
          SQl.Add('                   ((isnull(y.CODNAME,'''') ='''')  and  (isnull(y.CODNAME1,'''') ='''')     and ');
          SQl.Add('                    (isnull(y.CODNAME2,'''') ='''') and   (isnull(y.CODNAME3,'''') =''''))  and ');
          SQl.Add('                 isnull(y.CODNAME4,'''')  in (''반차'',''조퇴'',''출장'',''교육'','''',''토요일'',''일요일'',''결근'') then ''결근''');
          SQl.Add('             when   (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                  (isnull(y.CODNAME1,'''') = ''''  )  and (y.ENTDATE1 = ''2999-12-31 23:59'')  then ''퇴근미처리''  ');
          SQl.Add('             when (isnull(y.CODNAME1,'''') = ''''  )  and (convert(char(5),y.ENTDATE1,108) =  ''00:00'')  then ''''  end SAYU1 ');
          SQl.Add('     , case when  (isnull(y.CODNAME2,'''') = ''''  )  and (y.ENTDATE2 = ''2999-12-31 23:59'') then '''' ');
          SQl.Add('            else convert(char(5),y.ENTDATE2,108)  end TIME2  ');
          SQl.Add('     , case when (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                 (isnull(y.CODNAME2,'''') = ''출근'')   and (convert(char(5),y.ENTDATE2,108) <= ''08:30'')  then ''정상출근''');
          SQl.Add('            when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                 (isnull(y.CODNAME2,'''') = ''출근'')   and (convert(char(5),y.ENTDATE2,108) > ''08:30'')   then ''지각'' ');
          SQl.Add('             when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and ');
          SQl.Add('                   (isnull(y.CODNAME2,'''') not in ('''', ''출근''))  then y.CODNAME2 ');
          SQl.Add('            when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('                  (isnull(y.CODNAME2,'''') = ''''  )   and (y.ENTDATE2 = ''2999-12-31 23:59'')  then  ''출근미처리''  end SAYU2  ');
          SQl.Add('   , case when  (isnull(y.CODNAME3,'''') = ''''  )  and (y.ENTDATE3 = ''2999-12-31 23:59'') then '''' ');
          SQl.Add('          else convert(char(5),y.ENTDATE3,108)  end TIME3');
          SQl.Add('   , case when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and ');
          SQl.Add('                (isnull(y.CODNAME3,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE3,108) >= ''17:30'')  then ''정상퇴근''');
          SQl.Add('          when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and ');
          SQl.Add('                (isnull(y.CODNAME3,'''') = ''퇴근'')  and (convert(char(5),y.ENTDATE3,108) <  ''17:30'')  then ''조기퇴근''');
          SQl.Add('          when  (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and ');
          SQl.Add('                (isnull(y.CODNAME3,'''') not in ('''', ''퇴근''))  then y.CODNAME3  ');
          SQl.Add('          when   (datename(dw,convert(date,y.ENT))  not in (''Saturday'',''Sunday'')) and  ');
          SQl.Add('               (isnull(y.CODNAME3,'''') = ''''  )  and (y.ENTDATE3 = ''2999-12-31 23:59'')  then ''퇴근미처리''');
          SQl.Add('          when (isnull(y.CODNAME3,'''') = ''''  )  and (convert(char(5),y.ENTDATE3,108) =  ''00:00'')  then ''''  end SAYU3');
          SQl.Add('    , isnull(y.CODNAME4,'''')  SAYU4 ');
          SQl.Add('    , y.CH, y.CH1');
          SQl.Add(' from');
          SQl.Add(' (');
          SQl.Add('SELECT a.COST_UNT_CD,b.DEPT_NM,x.BIOID, a.NM, x.ENT');
          SQl.Add('      , min(x.ENTDATE) ENTDATE   ');
          SQl.Add('      , max(x.CODNAME) CODNAME   ');
          SQl.Add('      , min(x.ENTDATE1) ENTDATE1 ');
          SQl.Add('      , max(x.CODNAME1) CODNAME1 ');
          SQl.Add('      , min(x.ENTDATE2) ENTDATE2 ');
          SQl.Add('      , max(x.CODNAME2) CODNAME2 ');
          SQl.Add('      , min(x.ENTDATE3) ENTDATE3 ');
          SQl.Add('      , max(x.CODNAME3) CODNAME3 ');
          SQl.Add('      , max(x.CODNAME4) CODNAME4 ');
          SQl.Add('      , max(x.CH      ) CH ');
          SQl.Add('      , max(x.CH1     ) CH1');
          SQl.Add(' FROM ');
          SQl.Add(' (');
          SQl.Add(' /*1.출근데이터-start*/');
          SQl.Add(' select  b.ID BIOID ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT ');
          SQl.Add('        ,min(case when isnull(b.FLAG,'''') =''I'' then  null /*''2999-12-31 23:59''*/ ');
          SQl.Add('             else b.ENTDATE   end )     ENTDATE     /*출근시간*/');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE1       /*퇴근시간*/       ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE2       /*수정출근시간*/   ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE3       /*수정퇴근시간*/   ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB');
          SQl.Add('             else ''출근''       end  CODNAME ');
          SQl.Add('        ,''''     CODNAME1       ');
          SQl.Add('        ,''''     CODNAME2       ');
          SQl.Add('        ,''''     CODNAME3       ');
          SQl.Add('        ,''''     CODNAME4       ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH ');
          SQl.Add('        ,'''' CH1 ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT ');
          SQl.Add('            where  substring(ID,1,1) < ''A''');
          SQl.Add('              and  JOBTYPE_CD <> ''01''     ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''  ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''   ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c ');
          SQl.Add(' where b.ENTDATE >= ''' + v_from + ''' ');
          SQl.Add(' and   b.ENTDATE <= ''' + v_to+ '''    ');
          SQl.Add(' and   b.ASSIGUBN =''1''               ');
          SQl.Add(' and   b.ID = c.ID                     ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE');
          if (trim(v_id) <>  '') then begin
          SQl.Add('  and  b.ID  = ''' + v_id + '''                   ');
          end;
          SQl.Add('  group by b.ID ,convert(char(8),b.ENTDATE,112)   ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB ');
          SQl.Add('             else ''출근''       end ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end ');
          SQl.Add(' /*1.출근데이터-end*/');
          SQl.Add(' union all  ');
          SQl.Add(' /*2.수정출근데이터-start*/  ');
          SQl.Add(' select  b.ID BIOID          ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE    /*출근시간*/ ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE1   /*퇴근시간*/ ');
          SQl.Add('        ,min(case when isnull(b.FLAG,'''') =''I'' then  (b.ENTDATE)  ');
          SQl.Add('                  when isnull(b.FLAG,'''') =''U'' then  (b.UENTDATE)   end )     ENTDATE2       /*수정출근시간*/ ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE3       /*수정퇴근시간*/ ');
          SQl.Add('        ,''''                 CODNAME        ');
          SQl.Add('        ,''''                 CODNAME1       ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB ');
          SQl.Add('             else ''출근''    end  CODNAME2  ');
          SQl.Add('        ,''''                 CODNAME3       ');
          SQl.Add('        ,''''                 CODNAME4       ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH ');
          SQl.Add('        ,'''' CH1    ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT');
          SQl.Add('            where  substring(ID,1,1) < ''A''');
          SQl.Add('              and  JOBTYPE_CD <> ''01''     ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''  ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ ''' ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c');
          SQl.Add(' where b.ENTDATE >= ''' + v_from + ''' ');
          SQl.Add(' and   b.ENTDATE <= ''' + v_to+ '''    ');
          SQl.Add(' and   b.ASSIGUBN =''1''               ');
          SQl.Add(' and   b.ID = c.ID                     ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE');
          SQl.Add(' and   isnull(b.FLAG,'''')  in (''U'',''I'')      ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('  and  b.ID  = ''' + v_id + '''                   ');
          end;
          SQl.Add('  group by b.ID ,convert(char(8),b.ENTDATE,112)   ');
          SQl.Add('       ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB ');
          SQl.Add('             else ''출근''       end  ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end ');
          SQl.Add(' /*2.수정출근데이터-end*/ ');
          SQl.Add(' union all   ');
          SQl.Add(' /*3.퇴근데이터-start*/   ');
          SQl.Add(' select  b.ID BIOID   ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT  ');
          SQl.Add('        ,''2999-12-31 23:59''  ENTDATE     /*출근시간*/      ');
          SQl.Add('        ,max(case when isnull(b.FLAG,'''') =''I'' then null  ');
          SQl.Add('                  else  b.ENTDATE   end )     ENTDATE1       ');
          SQl.Add('        ,''2999-12-31 23:59''  ENTDATE2    /*수정출근시간*/  ');
          SQl.Add('        ,''2999-12-31 23:59''  ENTDATE3    /*수정퇴근시간*/  ');
          SQl.Add('        ,''''      CODNAME                ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB');
          SQl.Add('              else ''퇴근''   end  CODNAME1 ');
          SQl.Add('        ,''''      CODNAME2   ');
          SQl.Add('        ,''''      CODNAME3   ');
          SQl.Add('        ,''''      CODNAME4   ');
          SQl.Add('        ,'''' CH              ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH1 ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b  ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT ');
          SQl.Add('            where  substring(ID,1,1) < ''A'' ');
          SQl.Add('              and  JOBTYPE_CD <> ''01''      ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''   ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''  ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c ');
          SQl.Add(' where b.ENTDATE >=  ''' + v_from + ''' ');
          SQl.Add(' and   b.ENTDATE <=  ''' + v_to+ '''    ');
          SQl.Add(' and   b.ASSIGUBN =''2''                ');
          SQl.Add(' and   b.ID = c.ID                      ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE  ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE ');
          if (trim(v_id) <>  '') then begin
          SQl.Add(' and  b.ID  = ''' + v_id + '''                     ');
          end;
          SQl.Add(' group by b.ID ,convert(char(8),b.ENTDATE,112)     ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB ');
          SQl.Add('              else ''퇴근''       end     ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end  ');
          SQl.Add(' /*3.퇴근데이터-end*/ ');
          SQl.Add(' union all  ');
          SQl.Add(' /*4.수정퇴근데이터-start*/ ');
          SQl.Add(' select  b.ID BIOID         ');
          SQl.Add('        ,convert(char(8),b.ENTDATE,112)  ENT   ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE      /*출근시간*/      ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE1     /*퇴근시간*/      ');
          SQl.Add('        ,''2999-12-31 23:59'' ENTDATE2     /*수정출근시간*/  ');
          SQl.Add('        ,max(case when isnull(b.FLAG,'''') =''I'' then  (b.ENTDATE)   ');
          SQl.Add('                  when isnull(b.FLAG,'''') =''U'' then  (b.UENTDATE)   end )     ENTDATE3  /*수정퇴근시간*/');
          SQl.Add('        ,''''       CODNAME   ');
          SQl.Add('        ,''''       CODNAME1  ');
          SQl.Add('        ,''''       CODNAME2  ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB ');
          SQl.Add('              else ''퇴근''       end  CODNAME3 ');
          SQl.Add('        ,''''       CODNAME4                    ');
          SQl.Add('        ,'''' CH                                ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end CH1  ');
          SQl.Add(' from  jmis.dbo.GAENTERADM b   ');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT ');
          SQl.Add('            where  substring(ID,1,1) < ''A''');
          SQl.Add('              and  JOBTYPE_CD <> ''01''     ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''  ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''  ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c');
          SQl.Add(' where b.ENTDATE >=  ''' + v_from + ''' ');
          SQl.Add(' and   b.ENTDATE <=  ''' + v_to+ '''    ');
          SQl.Add(' and   b.ASSIGUBN =''2''                ');
          SQl.Add(' and   b.ID = c.ID                      ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) >= c.IN_DTE  ');
          SQl.Add(' and   convert(char(8),b.ENTDATE,112) <= c.RET_DTE ');
          SQl.Add(' and   isnull(b.FLAG,'''')    in (''U'',''I'')     ');
          if (trim(v_id) <>  '') then begin
          SQl.Add(' and  b.ID  = ''' + v_id + '''                     ');
          end;
          SQl.Add(' group by b.ID ,convert(char(8),b.ENTDATE,112)     ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  b.GAENGB  ');
          SQl.Add('              else ''퇴근''       end   ');
          SQl.Add('        ,case when (isnull(b.FLAG,'''') in (''I'',''U'')) and (isnull(b.GAENGB,'''') <>'''') then  ''A'' else '''' end  ');
          SQl.Add(' /*4.수정퇴근데이터 -end*/');
          SQl.Add(' /*3.근태데이터-start*/   ');
          SQl.Add(' union all                    ');
          SQl.Add(' Select A.ID  BIOID        ');
          SQl.Add('       ,B.DTE ENT          ');
          SQl.Add('       , null ENTDATE      ');
          SQl.Add('       , null ENTDATE1     ');
          SQl.Add('       , null ENTDATE2     ');
          SQl.Add('       , null ENTDATE3     ');
          SQl.Add('       ,''''       CODNAME ');
          SQl.Add('       ,''''       CODNAME1');
          SQl.Add('       ,''''       CODNAME2');
          SQl.Add('       ,''''       CODNAME3');
          SQl.Add('       ,G.CODNAME  CODNAME4');
          SQl.Add('       ,'''' CH            ');
          SQl.Add('       ,'''' CH1           ');
          SQl.Add(' From  jmis.dbo.GAWRKSAT  A,  jmis.dbo.GAWRKSDT B ,jmis.dbo.CCDEPART C,');
          SQl.Add('      (select B.CCD, B.CODNAME  from jmis.dbo.CCCODEST B where B.CODEGUBN = ''003'')  G ');
          SQl.Add(' Where 1=1                      ');
          SQl.Add('  And A.ID          = B.ID      ');
          SQl.Add('  And A.SDTE        = B.SDTE    ');
          SQl.Add('  And A.COST_UNT_CD = C.DEPT_CD ');
          SQl.Add('  And A.CLS_CD      = G.CCD     ');
          SQl.Add('  And B.DTE         >=  ''' + copy(v_from,1,8)+ ''' ');
          SQl.Add('  And B.DTE         <=  ''' + copy(v_to,1,8)+ '''   ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('  And B.ID  = ''' + v_id + '''                      ');
          end;
//          SQl.Add('  AND A.CLS_CD <> ''13''   /*휴직제외*/');
          SQl.Add(' /*3.근태데이터-end*/    ');
          SQl.Add(' /*4.결근데이터-start*/  ');
          SQl.Add(' union all ');
          SQl.Add(' Select A.ID BIOID ');
          SQl.Add('       ,A.ENT      ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE  ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE1 ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE2 ');
          SQl.Add('       ,convert(datetime, A.ENTDATE) ENTDATE3 ');
          SQl.Add('       ,''''        CODNAME  ');
          SQl.Add('       ,''''        CODNAME1 ');
          SQl.Add('       ,''''        CODNAME2 ');
          SQl.Add('       ,''''        CODNAME3 ');
          SQl.Add('       ,A.CODNAME   CODNAME4 ');
          SQl.Add('       ,'''' CH  ');
          SQl.Add('       ,'''' CH1 ');
          SQl.Add(' From (          ');
          SQl.Add('    select c.ID  ');
          SQl.Add('          ,convert(char(8),convert(date,INDTE1),112) ENT ');
          SQl.Add('          ,convert(date,INDTE1) ENTDATE                  ');
          SQl.Add('          ,case when (isnull(b.holiday,'''') = '''' ) and');
          SQl.Add('                     (datename(dw,convert(date,a.INDTE1)) = ''Saturday'') then ''토요일''');
          SQl.Add('                when (isnull(b.holiday,'''') = '''' ) and ');
          SQl.Add('                     (datename(dw,convert(date,a.INDTE1)) = ''Sunday'') then ''일요일''');
          SQl.Add('                when (isnull(b.holiday,'''') <> '''' ) then  holiname else ''결근'' end CODNAME  ');
          SQl.Add('      from jmis.dbo.JGAWORKDAY   a  ');
          SQl.Add('          ,(select holiday,holiname from jocs.dbo.coholymt');
          SQl.Add('            where holiday >=''' + v_from + ''' and   holiday <=''' + v_to + '''');
          SQl.Add('              and datename(dw,convert(date,holiday))  not in (''Saturday'',''Sunday'') ) b');
          SQl.Add('         ,(select ID,NM,IN_DTE ,isNull(RET_DTE, ''99999999'') RET_DTE  from jmis.dbo.GAINSAMT');
          SQl.Add('            where  substring(ID,1,1) < ''A''');
          SQl.Add('              and  JOBTYPE_CD <> ''01''     ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('               and  ID  = ''' + v_id + '''  ');
          end;
          SQl.Add('              and  IN_DTE  <= ''' + copy(v_to,1,8)+ '''  ');
          SQl.Add('              and  isNull(rTrim(RET_DTE), ''99999999'') >=''' + copy(v_from,1,8)+ '''  ) c     ');
          SQl.Add('      where a.INDTE1  >='''+ copy(v_from,1,4)+'-' + copy(v_from,5,2)+'-' +copy(v_from,7,2) +'''');
          SQl.Add('        and a.INDTE1  <= '''+ copy(v_to,1,4)+'-'  + copy(v_to,5,2)+'-'  +copy(v_to,7,2)  +'''  ');
          SQl.Add('        and convert(char(8),convert(date,a.INDTE1),112) >= c.IN_DTE   ');
          SQl.Add('        and convert(char(8),convert(date,a.INDTE1),112) <= c.RET_DTE  ');
          SQl.Add('        and a.INDTE1 *=holiday   ');
          SQl.Add('        ) A  ');
          SQl.Add(' Where not exists ( SElect distinct 1 FRom  ');
          SQl.Add('                    (Select a.ID,a.DTE From ');
          SQl.Add('                      (select B.ID,B.DTE    ');
          SQl.Add('                        from jmis.dbo.GAWRKSAT  A,  jmis.dbo.GAWRKSDT B   ');
          SQl.Add('                        where A.ID          = B.ID    ');
          SQl.Add('                        and   A.SDTE        = B.SDTE  ');
          SQl.Add('                        and   B.DTE         >= ''' + copy(v_from,1,8)+ '''');
          SQl.Add('                        and   B.DTE         <= ''' + copy(v_to,1,8)+ '''  ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('                        and   A.ID  = ''' + v_id + '''    ');
          end;
          SQl.Add('                        union all   ');
          SQl.Add('                        select b.ID  ');
          SQl.Add('                              ,convert(char(8),b.ENTDATE,112)  ENT   ');
          SQl.Add('                        from jmis.dbo.GAENTERADM b    ');
          SQl.Add('                        where b.ENTDATE >= ''' + v_from + ''' ');
          SQl.Add('                        and   b.ENTDATE <= ''' + v_to+ '''    ');
          if (trim(v_id) <>  '') then begin
          SQl.Add('                        and   b.ID  = ''' + v_id + '''  ');
          end;
          SQl.Add('                        ) a ');
          SQl.Add('                     ) b  Where A.ID = b.ID   And  A.ENT =b.DTE  )   ');
          SQl.Add('/*4.결근데이터-end*/ ');
          SQl.Add(' ) x,jmis.dbo.GAINSAMT a, jmis.dbo.CCDEPART b  ');
          SQl.Add(' WHERE x.BIOID =a.ID  ');
          SQl.Add(' AND   a.COST_UNT_CD = b.DEPT_CD ');
          SQl.Add(' GROUP BY a.COST_UNT_CD,b.DEPT_NM,x.BIOID, a.NM, x.ENT ');
          SQl.Add(' ) y    ) A   ');
           if (trim(v_id) <>  '') then begin
          SQl.Add('WHERE  (A.BIOID  = ''' + v_id + '''   OR A.NM   = ''' + v_id + '''   )   ');
          end;
          SQl.Add(') p   group by  p.BIOID,p.NM  ');

        if GetUserIP ='192.168.2.202' then
         begin
         GADMCOS.Query.SQL.SaveToFile('C:\insacount.TXT');
         end;

        Open;
         first;

       If  GADMCOS.Query.RecordCount <= 0 Then
         Begin
         GADMCOS.Query.Close;
         Result := 0;
         Exit;
       End;

       Value_Inserts(GADMCOS.Query,  0, va_BIOID    );
       Value_Inserts(GADMCOS.Query,  1, va_NM       );
       Value_Inserts(GADMCOS.Query,  2, va_GYUGEN   );
       Value_Inserts(GADMCOS.Query,  3, va_CHUL     );
       Value_Inserts(GADMCOS.Query,  4, va_JIGAK    );
       Value_Inserts(GADMCOS.Query,  5, va_CHULMI   );
       Value_Inserts(GADMCOS.Query,  6, va_TAE      );
       Value_Inserts(GADMCOS.Query,  7, va_JOGITAE  );
       Value_Inserts(GADMCOS.Query,  8, va_TAEMI    );
       Value_Inserts(GADMCOS.Query,  9, va_JUMAL    );
       Value_Inserts(GADMCOS.Query, 10, va_GITA     );

      Result := RecordCount;
    end;
end;


procedure TGAENTERADMT.btn_search3Click(Sender: TObject);
var
v_from,v_to ,v_id  : string;
i,rows,k,j    : longint;
va_BIOID , va_NM     , va_GYUGEN,
va_CHUL  , va_JIGAK  , va_CHULMI,
va_TAE   , va_JOGITAE, va_TAEMI ,
va_JUMAL , va_GITA
:variant;
begin

 pl_Wait23.Visible := True;
 pl_Wait23.Caption :='자료조회 중 입니다.' ;
 sysDelay(1);
 Application.ProcessMessages;

 StringGrid3.row:=0;
 StringGrid3.ClearNormalCells;
 StringGrid3.RowCount:=1;

//1.기간
 v_from  :=  DateToStr2(DTP13.Date) +' '+  MaskEditANF3.Text ;
 v_to    :=  DateToStr2(DTP23.Date) +' '+  MaskEditANT3.Text ;

//2.이름
 v_id    :=  ed_id3.Text  ;


  Rows := search_COUNT(  v_from
                       , v_to
                       , v_id
                       , va_BIOID
                       , va_NM
                       , va_GYUGEN
                       , va_CHUL
                       , va_JIGAK
                       , va_CHULMI
                       , va_TAE
                       , va_JOGITAE
                       , va_TAEMI
                       , va_JUMAL
                       , va_GITA
                       );


  if Rows = 0 then  begin
       StringGrid3.row:=0;
       StringGrid3.ClearNormalCells;
       StringGrid3.RowCount:=1;
     end
  else if Rows > 0 then begin
    StringGrid3.RowCount := rows + 1;
    k:=1;
    for i := 0 to rows - 1 do
     begin
       StringGrid3.Cells[ 0, i + 1] := IntToStr(k)   ;
       StringGrid3.Cells[ 1, i + 1] := va_BIOID[i]   ;
       StringGrid3.Cells[ 2, i + 1] := va_NM[i]      ;
       StringGrid3.Cells[ 3, i + 1] := va_GYUGEN[i]  ;
       StringGrid3.Cells[ 4, i + 1] := va_CHUL[i]    ;
       StringGrid3.Cells[ 5, i + 1] := va_JIGAK[i]   ;
       StringGrid3.Cells[ 6, i + 1] := va_CHULMI[i]  ;
       StringGrid3.Cells[ 7, i + 1] := va_TAE[i]     ;
       StringGrid3.Cells[ 8, i + 1] := va_JOGITAE[i] ;
       StringGrid3.Cells[ 9, i + 1] := va_TAEMI[i]   ;
       StringGrid3.Cells[10, i + 1] := va_JUMAL[i]   ;
       StringGrid3.Cells[11, i + 1] := va_GITA[i]    ;
       StringGrid3.Cells[12, i + 1] := IntToStr(strtoint(va_GYUGEN[i])+ strtoint(va_CHUL[i])+ strtoint(va_JIGAK[i]  )+ strtoint(va_CHULMI[i])+ strtoint(va_JUMAL[i]) +strtoint(va_GITA[i]));
       StringGrid3.Cells[13, i + 1] := IntToStr(strtoint(va_GYUGEN[i])+ strtoint(va_TAE[i] )+ strtoint(va_JOGITAE[i])+ strtoint(va_TAEMI[i] )+ strtoint(va_JUMAL[i]) +strtoint(va_GITA[i]));

       Inc(k);
     end;
  end;

 pl_Wait23.Visible := False;

end;

procedure TGAENTERADMT.btn_exit3Click(Sender: TObject);
begin
  Close;
end;

procedure TGAENTERADMT.btn_excel3Click(Sender: TObject);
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
    i_fromdate := formatdatetime('yyyy/mm/dd', DTP13.Date) +' '+  MaskEditANF3.Text ;
    i_todate   := formatdatetime('yyyy/mm/dd', DTP23.Date) +' '+  MaskEditANT3.Text ;

      sGrid := StringGrid3 ;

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

        for jj := 1 to sGrid.ColCount  do begin
           xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0]
          end ;
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount  do
                 xlsheet.Cells[ii + 2, jj] := sGrid.Cells[jj - 1, ii]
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

procedure TGAENTERADMT.ed_id3Exit(Sender: TObject);
begin
 if length(trim(ed_id3.Text)) > 2 then
 Gainsamt_Search3(ed_id3.Text);

end;

procedure TGAENTERADMT.ed_id3KeyPress(Sender: TObject; var Key: Char);
begin
IF Key = #13 THEN
 BEGIN
   Gainsamt_Search3(ed_id3.Text);
 end;

end;

procedure TGAENTERADMT.Gainsamt_Search3(sID: string);
var
   sString: string;
begin

   GA1001S := TGA1001S.Create(Application);
   GA1001S.CDSetnm.Close;
   GA1001S.CDSetnm.SQL.Clear;

   sString := ' SELECT                            '
            + '    ID,	                          '//*Y*//*개인번호*/
            + '    NM,		                        '//*성명*//
            + '    SSN,		      									'//*주민등록번호*/
            + '    JOBTYPE_CD,         	  	  	  '//*현재직종코드*/
            + '    POSRK_CD,	                    '//*현재직급코드*/
            + '    DEPT_CD,                       '
            + '    RET_DTE                        '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR upper(NM )= upper(''' + (Trim(sID)) + ''')) ';

   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   if GA1001S.CDSetnm.IsEmpty then
   begin
      ShowMessage('동일명이 없습니다 !');
      GA1001S.Free;
      Exit;
   end;

   //동명이인이 없을경우 조회한다
   If (GA1001S.CDSetnm.RecordCount = 1) then
   Begin
      ed_id3.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      ed_NM3.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
      //동명이인이 있을 경우 화면을 띄운다
   Else if GA1001S.ShowModal = mrOk then
   Begin
      ed_id3.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
      ed_NM3.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
      GA1001S.Free;
   End
   Else
   Begin
     GA1001S.CDSetnm.Close;
     GA1001S.CDSetnm.SQL.Clear;

     sID :=ed_id.Text ;
     sString := ' SELECT     *                    '
            + 'FROM GAINSAMT                      '
            + 'WHERE (ID = ''' + Trim(sID) + '''  '
            + '    OR NM = ''' + Trim(sID) + ''') ';
   GA1001S.CDSetnm.SQL.Text := sString;
   GA1001S.CDSetnm.Open;

   ed_id3.Text := GA1001S.CDSetnm.FieldByName('ID').AsString ;
   ed_NM3.Text := GA1001S.CDSetnm.FieldByName('NM').AsString ;
   End ;
end;

end.
