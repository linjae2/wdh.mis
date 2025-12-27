unit GA9830T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid,
  DB, ADODB,comobj, ActiveX, Excels;

type
  TGA9830S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    adv_1: TAdvColumnGrid;
    aQuery: TADOQuery;
    Button4: TButton;
    adv_2: TAdvColumnGrid;
    Excel1: TExcel;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9830S: TGA9830S;

implementation
uses
 mUtils ,GADMCOT , GA9830PT;
{$R *.dfm}

procedure TGA9830S.FormShow(Sender: TObject);
begin

   if DataBaseString_Returnn_Value = 'jmis' then
      GA9830S.Caption := GA9830S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [운영모드]'
   else
      GA9830S.Caption := GA9830S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [테스트모드]';

     With GADMCOS do
     begin
       CDSet_Sysdate.Active := False;
       CDSet_Sysdate.Active := True;

      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

end;

procedure TGA9830S.Button1Click(Sender: TObject);
begin

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   adv_1.Visible := True;
   adv_2.Visible := False;


   adv_1.row:=0;
   adv_1.ClearNormalCells;
   adv_1.RowCount:=2;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT  P.JOBTYPE_CD,P.CODNAME, SUM(P.JO) ,  SUM(P.HY),                                                      ');
          SQl.Add('       (convert(numeric(10,2),SUM(P.JO)))/(convert(numeric(10,2),SUM(P.HY))) es                              ');
          SQl.Add(' FROM                                                                                                        ');
          SQl.Add('   (                                                                                                         ');
          SQl.Add('SELECT A.JOBTYPE_CD,D.CODNAME, 0 JO, COUNT(A.JOBTYPE_CD) HY                                                  ');
          SQl.Add('  FROM GAINSAMT A,                                                                                           ');
          SQl.Add(' (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' AND SUBSTRING(CCD,1,1) <> ''Z'') D,   ');
          SQl.Add(' (                                                                                                           ');
          SQl.Add('   SELECT DD.* FROM GAAPOINT DD,                                                                             ');
          SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                             ');
          SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                       ');
          SQl.Add('     AND DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + ''' GROUP BY ID ) AA                                     ');
          SQl.Add('    WHERE B.ID = AA.ID                                                                                       ');
          SQl.Add('     AND B.DTE = AA.A_DTE                                                                                    ');
          SQl.Add('   GROUP BY B.ID) BB,                                                                                        ');
          SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                             ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND A.DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                      ');
          SQl.Add('   GROUP BY A.ID ) CC                                                                                        ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND DD.ID = BB.ID                                                                                         ');
          SQl.Add('   AND DD.ID = CC.ID                                                                                         ');
          SQl.Add('   AND DD.SEQ = BB.BB_SEQ                                                                                    ');
          SQl.Add('   AND DD.DTE = CC.A_DTE                                                                                     ');
          SQl.Add('    ) K                                                                                                      ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                   ');
          SQl.Add('   AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP2.Date)) + '''OR RTRIM(A.RET_DTE) IS NULL)                     ');
          SQl.Add('   AND A.ID NOT LIKE ''T%''                                                                                  ');
          SQl.Add('   AND A.ID NOT LIKE ''Y%''                                                                                  ');
          SQl.Add('   AND A.ID =K.ID                                                                                            ');
          SQl.Add('   AND A.JOBTYPE_CD = D.CCD                                                                                  ');
          SQl.Add('  GROUP BY A.JOBTYPE_CD,D.CODNAME                                                                            ');
          SQl.Add('UNION ALL                                                                                                    ');
          SQl.Add(' SELECT A.JOBTYPE_CD,D.CODNAME,  COUNT(A.JOBTYPE_CD)JO, 0  HY                                                ');
          SQl.Add('   FROM GAINSAMT A,                                                                                          ');
          SQl.Add('   (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' AND SUBSTRING(CCD,1,1) <> ''Z'') D, ');
          SQl.Add('    (                                                                                                        ');
          SQl.Add('     SELECT DD.* FROM GAAPOINT DD,                                                                           ');
          SQl.Add('    (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                           ');
          SQl.Add('    (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                     ');
          SQl.Add('      AND DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + ''' GROUP BY ID ) AA                                    ');
          SQl.Add('      WHERE B.ID = AA.ID                                                                                     ');
          SQl.Add('      AND B.DTE = AA.A_DTE                                                                                   ');
          SQl.Add('     GROUP BY B.ID) BB,                                                                                      ');
          SQl.Add('    (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                           ');
          SQl.Add('      WHERE 1=1                                                                                              ');
          SQl.Add('      AND A.DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                   ');
          SQl.Add('     GROUP BY A.ID ) CC                                                                                      ');
          SQl.Add('        WHERE 1=1                                                                                            ');
          SQl.Add('     AND DD.ID = BB.ID                                                                                       ');
          SQl.Add('     AND DD.ID = CC.ID                                                                                       ');
          SQl.Add('     AND DD.SEQ = BB.BB_SEQ                                                                                  ');
          SQl.Add('     AND DD.DTE = CC.A_DTE                                                                                   ');
          SQl.Add('     ) K                                                                                                     ');
          SQl.Add('    WHERE 1=1                                                                                                ');
          SQl.Add('    AND A.IN_DTE  <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                 ');
          SQl.Add('    AND A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                 ');
          SQl.Add('    AND A.RET_DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                 ');
          SQl.Add('    AND A.ID NOT LIKE ''T%''                                                                                 ');
          SQl.Add('    AND A.ID NOT LIKE ''Y%''                                                                                 ');
          SQl.Add('    AND A.ID =K.ID                                                                                           ');
          SQl.Add('    AND A.JOBTYPE_CD = D.CCD                                                                                 ');
          SQl.Add('   GROUP BY A.JOBTYPE_CD,D.CODNAME                                                                           ');
          SQl.Add(' ) P                                                                                                         ');
          SQl.Add('  GROUP BY P.JOBTYPE_CD,P.CODNAME                                                                            ');

         Open;

         first;

           If AQuery.RecordCount > 0 Then
           Repeat
              adv_1.RowCount:=adv_1.RowCount + 1;
              adv_1.Cells[0,adv_1.RowCount-2] := AQuery.Fields[0].AsString;
              adv_1.Cells[1,adv_1.RowCount-2] := AQuery.Fields[1].AsString;
              adv_1.Cells[2,adv_1.RowCount-2] := AQuery.Fields[3].AsString;
              adv_1.Cells[3,adv_1.RowCount-2] := AQuery.Fields[2].AsString;
              adv_1.Cells[4,adv_1.RowCount-2] := AQuery.Fields[4].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGA9830S.Button4Click(Sender: TObject);
begin
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   adv_2.Visible := True;
   adv_1.Visible := False;

   adv_2.row:=0;
   adv_2.ClearNormalCells;
   adv_2.RowCount:=2;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT  A.JOBTYPE_CD,D.CODNAME,A.ID,A.NM                                                                    ');
          SQl.Add('        , substring(A.RET_DTE,1,4)+''-''+substring(A.RET_DTE,5,2)+''-''+substring(A.RET_DTE,7,2)RET_DTE      ');
          SQl.Add('         ,COUNT(A.JOBTYPE_CD)JO, 0  HY                                                                       ');
          SQl.Add('   FROM GAINSAMT A,                                                                                          ');
          SQl.Add('   (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' AND SUBSTRING(CCD,1,1) <> ''Z'') D, ');
          SQl.Add('    (                                                                                                        ');
          SQl.Add('     SELECT DD.* FROM GAAPOINT DD,                                                                           ');
          SQl.Add('    (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                           ');
          SQl.Add('    (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                     ');
          SQl.Add('      AND DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + ''' GROUP BY ID ) AA                                    ');
          SQl.Add('      WHERE B.ID = AA.ID                                                                                     ');
          SQl.Add('      AND B.DTE = AA.A_DTE                                                                                   ');
          SQl.Add('     GROUP BY B.ID) BB,                                                                                      ');
          SQl.Add('    (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                           ');
          SQl.Add('      WHERE 1=1                                                                                              ');
          SQl.Add('      AND A.DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                   ');
          SQl.Add('     GROUP BY A.ID ) CC                                                                                      ');
          SQl.Add('        WHERE 1=1                                                                                            ');
          SQl.Add('     AND DD.ID = BB.ID                                                                                       ');
          SQl.Add('     AND DD.ID = CC.ID                                                                                       ');
          SQl.Add('     AND DD.SEQ = BB.BB_SEQ                                                                                  ');
          SQl.Add('     AND DD.DTE = CC.A_DTE                                                                                   ');
          SQl.Add('     ) K                                                                                                     ');
          SQl.Add('    WHERE 1=1                                                                                                ');
          SQl.Add('    AND A.IN_DTE  <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                 ');
          SQl.Add('    AND A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                 ');
          SQl.Add('    AND A.RET_DTE <= ''' + Trim(DateToStr2(DTP2.Date)) + '''                                                 ');
          SQl.Add('    AND A.ID NOT LIKE ''T%''                                                                                 ');
          SQl.Add('    AND A.ID NOT LIKE ''Y%''                                                                                 ');
          SQl.Add('    AND A.ID =K.ID                                                                                           ');
          SQl.Add('    AND A.JOBTYPE_CD = D.CCD                                                                                 ');
          SQl.Add('   GROUP BY A.JOBTYPE_CD,D.CODNAME,  A.ID,A.NM                                                               ');
          SQl.Add('           , substring(A.RET_DTE,1,4)+''-''+substring(A.RET_DTE,5,2)+''-''+substring(A.RET_DTE,7,2)          ');

         Open;

         first;

           If AQuery.RecordCount > 0 Then
           Repeat
              adv_2.RowCount:=adv_2.RowCount + 1;
              adv_2.Cells[0,adv_2.RowCount-2] := AQuery.Fields[0].AsString;
              adv_2.Cells[1,adv_2.RowCount-2] := AQuery.Fields[1].AsString;
              adv_2.Cells[2,adv_2.RowCount-2] := AQuery.Fields[2].AsString;
              adv_2.Cells[3,adv_2.RowCount-2] := AQuery.Fields[3].AsString;
              adv_2.Cells[4,adv_2.RowCount-2] := AQuery.Fields[4].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;

procedure TGA9830S.Button2Click(Sender: TObject);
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

   if adv_1.Visible = true then
      sGrid := adv_1
   else if adv_2.Visible = true then
      sGrid := adv_2 ;

     if Trim(sGrid.Cells[0, 1]) = '' then begin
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

procedure TGA9830S.Button3Click(Sender: TObject);
begin
   GA9830P := TGA9830P.Create(Application);
   if adv_1.Visible = true then
      begin
      GA9830P.QRLabel1.caption :='이직률 리스트 ' ;
      GA9830P.QRLabel4.caption :='직    종' ;
      GA9830P.QRLabel5.caption :='현    원' ;
      GA9830P.QRLabel6.caption :='이 직 수' ;
      GA9830P.QRLabel7.caption :='이 직 률(이직수/현원)' ;
      end
   else if adv_2.Visible = true then
      begin
      GA9830P.QRLabel1.caption :='퇴직자 리스트' ;
      GA9830P.QRLabel4.caption :='직    종' ;
      GA9830P.QRLabel5.caption :='사    번' ;
      GA9830P.QRLabel6.caption :='사 원 명' ;
      GA9830P.QRLabel7.caption :='퇴직일자' ;
      end   ;

   GA9830P.QuickRep1.Preview;
end;

procedure TGA9830S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GA9830S := nil;
end;

end.
