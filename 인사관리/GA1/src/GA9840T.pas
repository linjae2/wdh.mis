unit GA9840T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls,ADODB,
  ComCtrls, DB, Excels,comobj, ActiveX;

type
  TGA9840S = class(TForm)
    Panel1: TPanel;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Panel2: TPanel;
    adv_1: TAdvColumnGrid;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    E_ORDYEAR: TComboBox;
    Label2: TLabel;
    rb_1: TRadioButton;
    rb_2: TRadioButton;
    rb_3: TRadioButton;
    Label3: TLabel;
    GroupBox3: TGroupBox;
    aQuery: TADOQuery;
    DTP1: TDateTimePicker;
    Label4: TLabel;
    cbx_1: TCheckBox;
    Label1: TLabel;
    Label5: TLabel;
    Excel1: TExcel;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure rb_2Click(Sender: TObject);
    procedure rb_3Click(Sender: TObject);
    procedure rb_1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9840S: TGA9840S;

implementation

uses GA9830T, GADMCOT, mUtils , GA9840PT;

{$R *.dfm}

procedure TGA9840S.FormShow(Sender: TObject);
Var
   wk_date, i : Integer;
begin

   if DataBaseString_Returnn_Value = 'jmis' then
      GA9840S.Caption := GA9840S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [운영모드]'
   else
      GA9840S.Caption := GA9840S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [테스트모드]';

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

  rb_1Click(sender);
end;


procedure TGA9840S.Button1Click(Sender: TObject);
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   adv_1.row:=0;
   adv_1.ClearNormalCells;
   adv_1.RowCount:=2;

//////정년 잔여기간은 산출
//////교수직은 65세 :  상반기는 8월에서 주민번호상의 생년월을 뺀기간, 하반기는 2월에서 주민번호상의 생년월을 뺀기간
//////일반직은 58세 :  상반기는 6월에서 주민번호상의 생년월을 뺀기간, 하반기는 12월에서 주민번호상의 생년월을 뺀기간
//////일반직 중 1급 59세 : 상반기는 6월에서 주민번호상의 생년월을 뺀기간, 하반기는 12월에서 주민번호상의 생년월을 뺀기간
////// 감사 :임기적용
    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT X.JOBTYPE_CD                                                                                                                         ');
          SQl.Add('    , X.JOB_NM                                                                                                                              ');
          SQl.Add('    , X.POSRK_NM                                                                                                                            ');
          SQl.Add('    , X.ID                                                                                                                                  ');
          SQl.Add('    , X.NM                                                                                                                                  ');
          SQl.Add('    , X.SSN                                                                                                                                 ');
          SQl.Add('    , CASE  WHEN X.JOBTYPE_CD = ''02'' THEN                                                                                                 ');
          SQl.Add('            convert(int,substring(convert(char(10),POS_EDTE1,111),1,4))                                                                     ');
          SQl.Add('            WHEN substring(X.JOBTYPE_CD,1,1) = ''2'' THEN                                                                                   ');
          SQl.Add('            convert(int,substring(convert(char(10),getdate(),111),1,4)) + (65 - convert(int, X.AGE))                                        ');
          SQl.Add('            WHEN (substring(X.JOBTYPE_CD,1,1) <> ''2''  AND X.POSRK_CD = ''31'') THEN                                                       ');
          SQl.Add('            convert(int,substring(convert(char(10),getdate(),111),1,4)) + (59 - convert(int, X.AGE))                                        ');
          SQl.Add('            ELSE convert(int,substring(convert(char(10),getdate(),111),1,4)) + (58 - convert(int, X.AGE)) END RTE                           ');
          SQl.Add('   , CASE  WHEN X.JOBTYPE_CD = ''02'' THEN '''' ELSE X.BU  END                                                                              ');
          SQl.Add('   , X.AGE                                                                                                                                  ');
          SQl.Add('   , X.IN_DTE                                                                                                                               ');
          SQl.Add('   , CASE  WHEN X.JOBTYPE_CD = ''02'' THEN  0                                                                                               ');
          SQl.Add('           WHEN substring(X.JOBTYPE_CD,1,1) = ''2'' THEN                                                                                    ');
          SQl.Add('           (65 - convert(int, X.AGE))                                                                                                       ');
          SQl.Add('           WHEN (substring(X.JOBTYPE_CD,1,1) <> ''2''  AND X.POSRK_CD = ''31'') THEN                                                        ');
          SQl.Add('           (59 - convert(int, X.AGE))                                                                                                       ');
          SQl.Add('           ELSE (58 - convert(int, X.AGE)) END GIGA                                                                                         ');
          SQl.Add('   , CASE  WHEN X.JOBTYPE_CD = ''02'' THEN  0                                                                                               ');
          SQl.Add('           WHEN ( substring(X.JOBTYPE_CD,1,1) = ''2'' AND X.BU =''상반기'' )THEN                                                            ');
          SQl.Add('           ( 8 - convert(int, substring(X.SSN,3,2)))                                                                                        ');
          SQl.Add('           WHEN ( substring(X.JOBTYPE_CD,1,1) = ''2'' AND X.BU =''하반기'' AND                                                              ');
          SQl.Add('                  substring(X.SSN,3,2) >=''09'' AND substring(X.SSN,3,2) <=''12'' )THEN                                                     ');
          SQl.Add('                ( 12 - convert(int, substring(X.SSN,3,2))+2)                                                                                ');
          SQl.Add('           WHEN ( substring(X.JOBTYPE_CD,1,1) = ''2'' AND X.BU =''하반기''  AND                                                             ');
          SQl.Add('                  substring(X.SSN,3,2) >=''01'' AND substring(X.SSN,3,2) <=''02'' )THEN                                                     ');
          SQl.Add('                ( 2 - convert(int, substring(X.SSN,3,2)))                                                                                   ');
          SQl.Add('           WHEN ( substring(X.JOBTYPE_CD,1,1) <> ''2'' AND X.BU =''상반기'' ) THEN                                                          ');
          SQl.Add('                 (6 - convert(int, substring(X.SSN,3,2)))                                                                                   ');
          SQl.Add('           WHEN ( substring(X.JOBTYPE_CD,1,1) <> ''2'' AND X.BU =''하반기'' ) THEN                                                          ');
          SQl.Add('                 (12 - convert(int, substring(X.SSN,3,2))) END MON                                                                          ');
          SQl.Add('FROM                                                                                                                                        ');
          SQl.Add(' (                                                                                                                                          ');
          SQl.Add('  SELECT K.JOBTYPE_CD,  K.POSRK_CD                                                                                                          ');
          SQl.Add('      , B.CODNAME AS JOB_NM                                                                                                                 ');
          SQl.Add('      , C.CODNAME AS POSRK_NM                                                                                                               ');
          SQl.Add('      , A.ID                                                                                                                                ');
          SQl.Add('      , A.NM                                                                                                                                ');
          SQl.Add('      , substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7) SSN                                                                                 ');
          SQl.Add('      , CASE  WHEN (substring(K.JOBTYPE_CD,1,1) <> ''2'' AND                                                                                ');
          SQl.Add('                   (substring(A.SSN,3,4) >= ''0101''     AND                                                                                ');
          SQl.Add('                    substring(A.SSN,3,4) <= ''0630''))  THEN  ''상반기''                                                                    ');
          SQl.Add('              WHEN (substring(K.JOBTYPE_CD,1,1) <> ''2'' AND                                                                                ');
          SQl.Add('                   (substring(A.SSN,3,4) >= ''0701''     AND                                                                                ');
          SQl.Add('                    substring(A.SSN,3,4) <= ''1231'')) THEN ''하반기''                                                                      ');
          SQl.Add('              WHEN (substring(K.JOBTYPE_CD,1,1) =''2''  AND                                                                                 ');
          SQl.Add('                   (substring(A.SSN,3,4) >= ''0301''    AND                                                                                 ');
          SQl.Add('                    substring(A.SSN,3,4) <= ''0831'')) THEN  ''상반기''                                                                     ');
          SQl.Add('              ELSE ''하반기''  END  BU                                                                                                      ');
          SQl.Add('       , CASE WHEN substring(A.SSN,7,1) in (''1'',''2'',''5'',''6'') THEN                                                                   ');
          SQl.Add('             convert(int,substring(convert(char(10),getdate(),111),1,4)) - convert(int,''19''+substring(A.SSN,1,2))                         ');
          SQl.Add('             ELSE   convert(int,substring(convert(char(10),getdate(),111),1,4)) - convert(int,''20''+substring(A.SSN,1,2)) END AGE          ');
          SQl.Add('      , substring(A.IN_DTE,1,4)+''-''+substring(A.IN_DTE,5,2)+''-''+substring(A.IN_DTE,7,2)IN_DTE                                           ');
          SQl.Add('      ,A.POS_EDTE1                                                                                                                          ');
          SQl.Add('  FROM GAINSAMT A,                                                                                                                          ');
          SQl.Add('  (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'') B,                                                                   ');
          SQl.Add('  (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'') C,                                                                   ');
          SQl.Add('  (                                                                                                                                         ');
          SQl.Add('  SELECT DD.* FROM GAAPOINT DD,                                                                                                             ');
          SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                                                            ');
          SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                                                      ');
          SQl.Add('  AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''   GROUP BY ID ) AA                                                                     ');
          SQl.Add('  WHERE B.ID = AA.ID                                                                                                                        ');
          SQl.Add('  AND B.DTE = AA.A_DTE                                                                                                                      ');
          SQl.Add('  GROUP BY B.ID) BB,                                                                                                                        ');
          SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                                                            ');
          SQl.Add('  WHERE 1=1                                                                                                                                 ');
          SQl.Add('  AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                      ');
          SQl.Add('  GROUP BY A.ID ) CC                                                                                                                        ');
          SQl.Add('  WHERE 1=1                                                                                                                                 ');
          SQl.Add('  AND DD.ID = BB.ID                                                                                                                         ');
          SQl.Add('  AND DD.ID = CC.ID                                                                                                                         ');
          SQl.Add('  AND DD.SEQ = BB.BB_SEQ                                                                                                                    ');
          SQl.Add('  AND DD.DTE = CC.A_DTE                                                                                                                     ');
          SQl.Add('  ) K                                                                                                                                       ');
          SQl.Add('  WHERE 1=1                                                                                                                                 ');
          SQl.Add('  AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                   ');
          SQl.Add('  AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''   OR RTRIM(A.RET_DTE) IS NULL)                                                  ');
          SQl.Add('  AND K.JOBTYPE_CD = B.CCD                                                                                                                  ');
          SQl.Add('  AND K.POSRK_CD *= C.CCD                                                                                                                   ');
          SQl.Add('  AND A.ID NOT LIKE ''T%''                                                                                                                  ');
          SQl.Add('  AND A.ID NOT LIKE ''Y%''                                                                                                                  ');
          SQl.Add('  AND A.ID =K.ID                                                                                                                            ');
          SQl.Add('  AND K.JOBTYPE_CD NOT IN (''16'',''93'',''94'',''95'',''96'',''97'')                                                                       ');
//          IF cbx_1.Checked = TRUE THEN
//             RTE
          IF rb_2.Checked =true then
          SQl.Add('  AND  substring(K.JOBTYPE_CD,1,1) = ''2''                                                                                                  ')
          ELSE IF  rb_3.Checked =true then
          SQl.Add('  AND  substring(K.JOBTYPE_CD,1,1) <> ''2''                                                                                                 ');
          SQl.Add('  ) X                                                                                                                                       ');
          Open;

         first;
                                                                                                                                                               
           If AQuery.RecordCount > 0 Then
           Repeat                                                                                                                                              
              adv_1.RowCount:=adv_1.RowCount + 1;                                                                                                              
              adv_1.Cells[0,adv_1.RowCount-2] := AQuery.Fields[0].AsString;                                                                                    
              adv_1.Cells[1,adv_1.RowCount-2] := AQuery.Fields[1].AsString;                                                                                    
              adv_1.Cells[2,adv_1.RowCount-2] := AQuery.Fields[2].AsString;
              adv_1.Cells[3,adv_1.RowCount-2] := AQuery.Fields[3].AsString;                                                                                    
              adv_1.Cells[4,adv_1.RowCount-2] := AQuery.Fields[4].AsString;
              adv_1.Cells[5,adv_1.RowCount-2] := AQuery.Fields[5].AsString;
              adv_1.Cells[6,adv_1.RowCount-2] := AQuery.Fields[6].AsString;
              adv_1.Cells[7,adv_1.RowCount-2] := AQuery.Fields[7].AsString;
              adv_1.Cells[8,adv_1.RowCount-2] := AQuery.Fields[8].AsString;
              adv_1.Cells[9,adv_1.RowCount-2] := AQuery.Fields[9].AsString;
              adv_1.Cells[10,adv_1.RowCount-2] := AQuery.Fields[10].AsString +'년'+ '    '+AQuery.Fields[11].AsString+'월';
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGA9840S.rb_2Click(Sender: TObject);
begin
Button1Click(sender);
Label4.Caption :='* 겸직교수,임상교수는 정년 65세입니다.' ;
Label5.Caption :='* 상반기 3월~8월 사이 8월31일 퇴직,  하반기 9월~ 다음해 2월 사이 2월 말일 퇴직' ;
Label1.Caption :='* 정년 잔여기간은 퇴직년도 및 시기(상반기/하반기)까지 반영하여 산정되었습니다.'  ;
end;

procedure TGA9840S.rb_3Click(Sender: TObject);
begin
Button1Click(sender);
Label4.Caption :='* 1급은 정년 59세 , 그외 직급은 정년 58세이며, 감사는 임기까지 입니다.  '  ;
Label5.Caption :='* 상반기 1월~6월 사이 6월30일 퇴직,  하반기 7월~ 12월 사이 12월 31일 퇴직'  ;
Label1.Caption :='* 정년 잔여기간은 퇴직년도 및 시기(상반기/하반기)까지 반영하여 산정되었습니다.'  ;
end;

procedure TGA9840S.rb_1Click(Sender: TObject);
begin
Button1Click(sender);
end;

procedure TGA9840S.Button2Click(Sender: TObject);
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
      sGrid := adv_1 ;

     if Trim(sGrid.Cells[0, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;

     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

           xlsheet.Name := '정년퇴직내역' ;

        xl.Visible := True;
        xlsheet.Cells[1, 1]:= '';

        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[2, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[2, jj].Interior.ColorIndex := 34;

        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
               if jj < 2 then
                xlsheet.Cells[ii + 2, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else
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

procedure TGA9840S.Button3Click(Sender: TObject);
begin
 try
    GA9840P := TGA9840P.Create(Application);
    with GA9840P do
    begin
      QuickRep1.Prepare;
      QuickRep1.Print;
    end;
  finally
    GA9840P.Free;
  end;
end;

procedure TGA9840S.Button4Click(Sender: TObject);
begin
  try
    GA9840P := TGA9840P.Create(Application);
    with GA9840P do
    begin
      QuickRep1.Prepare;
      QuickRep1.Preview;
    end;
  finally
    GA9840P.Free;
  end;
end;

procedure TGA9840S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GA9840S := nil;
end;

end.
