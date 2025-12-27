unit GA9850T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, BaseGrid, AdvGrid, AdvCGrid, StdCtrls, ExtCtrls, Excels,comobj, ActiveX,
  ComCtrls, DB, ADODB;

type
  TGA9850S = class(TForm)
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Button2: TButton;
    Button4: TButton;
    Button3: TButton;
    Button1: TButton;
    Panel2: TPanel;
    adv_1: TAdvColumnGrid;
    Label3: TLabel;
    Excel1: TExcel;
    DTP1: TDateTimePicker;
    aQuery: TADOQuery;
    Label1: TLabel;
    pl_Wait2: TPanel;
    Animate1: TAnimate;
    Label4: TLabel;
    cbx_2: TCheckBox;
    Label2: TLabel;
    Label5: TLabel;
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9850S: TGA9850S;

implementation

uses GA9840T, GADMCOT,mUtils, GA9850PT;

{$R *.dfm}

procedure TGA9850S.FormShow(Sender: TObject);
Var
   wk_date, i,j,wk_mon : Integer;
begin

   if DataBaseString_Returnn_Value = 'jmis' then
      GA9850S.Caption := GA9850S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [운영모드]'
   else
      GA9850S.Caption := GA9850S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [테스트모드]';

     With GADMCOS do
     begin
       CDSet_Sysdate.Active := False;
       CDSet_Sysdate.Active := True;

      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

  wk_date := StrToInt(FormatDateTime('yyyymm', Now));
{  For i := 200001 To wk_date Do
     E_ORDYEAR.Items.Add(IntToStr(i));
     E_ORDYEAR.ItemIndex:= E_ORDYEAR.Items.Count-1;
}

end;

procedure TGA9850S.Button2Click(Sender: TObject);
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

           xlsheet.Name := '근속년수내역' ;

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


procedure TGA9850S.Button1Click(Sender: TObject);
Begin
   pl_Wait2.Visible := True;

  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

   adv_1.row:=0;
   adv_1.ClearNormalCells;
   adv_1.RowCount:=2;

   pl_Wait2.Repaint;

    With AQuery Do Begin
         Close;
          SQL.Clear;
          SQl.Add('  SELECT K.JOBTYPE_CD                                                                                                                                 ');
          SQl.Add('      , B.CODNAME AS JOB_NM                                                                                                                           ');
          SQl.Add('      ,  K.POSRK_CD , C.CODNAME AS POSRK_NM                                                                                                           ');
          SQl.Add('      , A.ID                                                                                                                                          ');
          SQl.Add('      , A.NM                                                                                                                                          ');
          SQl.Add('      , substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7) SSN                                                                                           ');
{          SQl.Add('      ,CASE WHEN substring(convert(char(10),getdate(),111),6,2) >= substring(A.IN_DTE,5,2) THEN                                                       ');
          SQl.Add('            convert(int,substring(convert(char(10),getdate(),111),1,4)) - convert(int,substring(A.IN_DTE,1,4))                                        ');
          SQl.Add('            ELSE                                                                                                                                      ');
          SQl.Add('            convert(int,substring(convert(char(10),getdate(),111),1,4)) - convert(int,substring(A.IN_DTE,1,4))-1 END YE                               ');
          SQl.Add('      ,CASE WHEN substring(convert(char(10),getdate(),111),6,2) >= substring(A.IN_DTE,5,2) THEN                                                       ');
          SQl.Add('            convert(int,substring(convert(char(10),getdate(),111),6,2)) - convert(int,substring(A.IN_DTE,5,2))                                        ');
          SQl.Add('           ELSE                                                                                                                                       ');
          SQl.Add('            convert(int,substring(convert(char(10),getdate(),111),6,2)) +( 12- convert(int,substring(A.IN_DTE,5,2))) END MO                           ');
}
          SQl.Add('      ,CASE WHEN substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',5,2) >= substring(A.IN_DTE,5,2) THEN                                               ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',1,4)) - convert(int,substring(A.IN_DTE,1,4))                                ');
          SQl.Add('            ELSE                                                                                                                                      ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',1,4)) - convert(int,substring(A.IN_DTE,1,4))-1 END YE                       ');
          SQl.Add('      ,CASE WHEN substring(''' + Trim(DateToStr2(DTP1.Date))+ ''',5,2) >= substring(A.IN_DTE,5,2) THEN                                                ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',5,2)) - convert(int,substring(A.IN_DTE,5,2))                                ');
          SQl.Add('           ELSE                                                                                                                                       ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',5,2)) +( 12- convert(int,substring(A.IN_DTE,5,2))) END MO                   ');

          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''18'' THEN  G.CODNAME  END) AA                                                                                        ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''18'' THEN  substring(R.GIV_DTE,1,4)+''-''+substring(R.GIV_DTE,5,2)+''-''+substring(R.GIV_DTE ,7,2) END)  AGIV_DTE    ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''18'' THEN  F.CODNAME END) ADAJI                                                                                      ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''18'' THEN  H.DEPT_NM  END) ADABU                                                                                     ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''18'' THEN  R.ADDPTS  END) AJU                                                                                        ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''17'' THEN  G.CODNAME  END) BB                                                                                        ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''17'' THEN  substring(R.GIV_DTE,1,4)+''-''+substring(R.GIV_DTE,5,2)+''-''+substring(R.GIV_DTE ,7,2) END)  BGIV_DTE    ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''17'' THEN  F.CODNAME END) BDAJI                                                                                      ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''17'' THEN  H.DEPT_NM  END) BDABU                                                                                     ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''17'' THEN  R.ADDPTS  END) BJU                                                                                        ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''16'' THEN  G.CODNAME  END) CC                                                                                        ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''16'' THEN  substring(R.GIV_DTE,1,4)+''-''+substring(R.GIV_DTE,5,2)+''-''+substring(R.GIV_DTE ,7,2) END)  CGIV_DTE    ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''16'' THEN  F.CODNAME END) CDAJI                                                                                      ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''16'' THEN  H.DEPT_NM  END) CDABU                                                                                     ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''16'' THEN  R.ADDPTS  END) CJU                                                                                        ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''24'' THEN  G.CODNAME  END) DD                                                                                        ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''24'' THEN  substring(R.GIV_DTE,1,4)+''-''+substring(R.GIV_DTE,5,2)+''-''+substring(R.GIV_DTE ,7,2) END)  DGIV_DTE    ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''24'' THEN  F.CODNAME END) DDAJI                                                                                      ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''24'' THEN  H.DEPT_NM  END) DDABU                                                                                     ');
          SQl.Add('    ,MAX(CASE  R.AWARD_CD WHEN ''24'' THEN  R.ADDPTS  END) DJU                                                                                        ');
          SQl.Add('   FROM GAINSAMT A, GAAWARDT R,                                                                                                                       ');
          SQl.Add('  (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'') B,                                                                             ');
          SQl.Add('  (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'') C,                                                                             ');
          SQl.Add('  (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''044'') G,                                                                             ');
          SQl.Add('  (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'') F,                                                                             ');
          SQl.Add('  (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) H,                                                                                                ');
          SQl.Add('                                                                                                                                                      ');
          SQl.Add('  (                                                                                                                                                   ');
          SQl.Add('  SELECT DD.* FROM GAAPOINT DD,                                                                                                                       ');
          SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                                                                      ');
          SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                                                                ');
          SQl.Add('  AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''   GROUP BY ID ) AA                                                                               ');
          SQl.Add('  WHERE B.ID = AA.ID                                                                                                                                  ');
          SQl.Add('  AND B.DTE = AA.A_DTE                                                                                                                                ');
          SQl.Add('  GROUP BY B.ID) BB,                                                                                                                                  ');
          SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                                                                      ');
          SQl.Add('  WHERE 1=1                                                                                                                                           ');
          SQl.Add('  AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                                ');
          SQl.Add('  GROUP BY A.ID ) CC                                                                                                                                  ');
          SQl.Add('  WHERE 1=1                                                                                                                                           ');
          SQl.Add('  AND DD.ID = BB.ID                                                                                                                                   ');
          SQl.Add('  AND DD.ID = CC.ID                                                                                                                                   ');
          SQl.Add('  AND DD.SEQ = BB.BB_SEQ                                                                                                                              ');
          SQl.Add('  AND DD.DTE = CC.A_DTE                                                                                                                               ');
          SQl.Add('  ) K                                                                                                                                                 ');
          SQl.Add('  WHERE 1=1                                                                                                                                           ');
          SQl.Add('  AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                             ');
          SQl.Add('  AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''   OR RTRIM(A.RET_DTE) IS NULL)                                                            ');
          SQl.Add('  AND K.JOBTYPE_CD = B.CCD                                                                                                                            ');
          SQl.Add('  AND K.POSRK_CD *= C.CCD                                                                                                                             ');
          SQl.Add('  AND A.ID NOT LIKE ''T%''                                                                                                                            ');
          SQl.Add('  AND A.ID NOT LIKE ''Y%''                                                                                                                            ');
          SQl.Add('  AND A.ID =K.ID                                                                                                                                      ');
          SQl.Add('  AND R.AWARD_CD *= G.CCD                                                                                                                             ');
          SQl.Add('  AND R.THN_POSRK_CD *= F.CCD                                                                                                                         ');
          SQl.Add('  AND R.THN_DEPT_CD *=H.DEPT_CD                                                                                                                       ');
//          SQl.Add('  AND K.JOBTYPE_CD NOT IN (''16'',''93'',''94'',''95'',''96'',''97'')                                                                                 ');
          IF cbx_2.Checked = false then
           begin
           SQl.Add('  AND A.ID =R.ID                                                                                                                                     ');
           SQl.Add('  AND R.AWARD_CD in (''18'',''17'',''16'',''24'')                                                                                                    ');
           end
          ELSE
           begin
           SQl.Add('  AND A.ID *=R.ID                                                                                                                                    ');
           end;
          SQl.Add('  GROUP BY K.JOBTYPE_CD,  K.POSRK_CD                                                                                                                  ');
          SQl.Add('            , B.CODNAME                                                                                                                               ');
          SQl.Add('            , C.CODNAME                                                                                                                               ');
          SQl.Add('            , A.ID                                                                                                                                    ');
          SQl.Add('            , A.NM                                                                                                                                    ');
          SQl.Add('            , substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7)                                                                                         ');
 {         SQl.Add('            ,CASE WHEN substring(convert(char(10),getdate(),111),6,2) >= substring(A.IN_DTE,5,2) THEN                                                 ');
          SQl.Add('             convert(int,substring(convert(char(10),getdate(),111),1,4)) - convert(int,substring(A.IN_DTE,1,4))                                       ');
          SQl.Add('             ELSE                                                                                                                                     ');
          SQl.Add('             convert(int,substring(convert(char(10),getdate(),111),1,4)) - convert(int,substring(A.IN_DTE,1,4))-1 END                                 ');
          SQl.Add('            ,CASE WHEN substring(convert(char(10),getdate(),111),6,2) >= substring(A.IN_DTE,5,2) THEN                                                 ');
          SQl.Add('             convert(int,substring(convert(char(10),getdate(),111),6,2)) - convert(int,substring(A.IN_DTE,5,2))                                       ');
          SQl.Add('             ELSE                                                                                                                                     ');
          SQl.Add('            convert(int,substring(convert(char(10),getdate(),111),6,2)) +( 12- convert(int,substring(A.IN_DTE,5,2))) END                              ');
 }
          SQl.Add('      ,CASE WHEN substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',5,2) >= substring(A.IN_DTE,5,2) THEN                                                       ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',1,4)) - convert(int,substring(A.IN_DTE,1,4))                                        ');
          SQl.Add('            ELSE                                                                                                                                      ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',1,4)) - convert(int,substring(A.IN_DTE,1,4))-1 END                                ');
          SQl.Add('      ,CASE WHEN substring(''' + Trim(DateToStr2(DTP1.Date))+ ''',5,2) >= substring(A.IN_DTE,5,2) THEN                                                       ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',5,2)) - convert(int,substring(A.IN_DTE,5,2))                                        ');
          SQl.Add('           ELSE                                                                                                                                       ');
          SQl.Add('            convert(int,substring(''' + Trim(DateToStr2(DTP1.Date)) + ''',5,2)) +( 12- convert(int,substring(A.IN_DTE,5,2))) END                           ');



          Open;

         first;

        pl_Wait2.Visible := False;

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
              adv_1.Cells[7,adv_1.RowCount-2] := AQuery.Fields[7].AsString +'년'+ ' '+AQuery.Fields[8].AsString+'월';
              adv_1.Cells[8,adv_1.RowCount-2] := AQuery.Fields[9].AsString;
              adv_1.Cells[9,adv_1.RowCount-2] := AQuery.Fields[10].AsString;
              adv_1.Cells[10,adv_1.RowCount-2] := AQuery.Fields[11].AsString;
              adv_1.Cells[11,adv_1.RowCount-2] := AQuery.Fields[12].AsString;
              adv_1.Cells[12,adv_1.RowCount-2] := AQuery.Fields[13].AsString;
              adv_1.Cells[13,adv_1.RowCount-2] := AQuery.Fields[14].AsString;
              adv_1.Cells[14,adv_1.RowCount-2] := AQuery.Fields[15].AsString;
              adv_1.Cells[15,adv_1.RowCount-2] := AQuery.Fields[16].AsString;
              adv_1.Cells[16,adv_1.RowCount-2] := AQuery.Fields[17].AsString;
              adv_1.Cells[17,adv_1.RowCount-2] := AQuery.Fields[18].AsString;
              adv_1.Cells[18,adv_1.RowCount-2] := AQuery.Fields[19].AsString;
              adv_1.Cells[19,adv_1.RowCount-2] := AQuery.Fields[20].AsString;
              adv_1.Cells[20,adv_1.RowCount-2] := AQuery.Fields[21].AsString;
              adv_1.Cells[21,adv_1.RowCount-2] := AQuery.Fields[22].AsString;
              adv_1.Cells[22,adv_1.RowCount-2] := AQuery.Fields[23].AsString;
              adv_1.Cells[23,adv_1.RowCount-2] := AQuery.Fields[24].AsString;
              adv_1.Cells[24,adv_1.RowCount-2] := AQuery.Fields[25].AsString;
              adv_1.Cells[25,adv_1.RowCount-2] := AQuery.Fields[26].AsString;
              adv_1.Cells[26,adv_1.RowCount-2] := AQuery.Fields[27].AsString;
              adv_1.Cells[27,adv_1.RowCount-2] := AQuery.Fields[28].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
end;


procedure TGA9850S.Button4Click(Sender: TObject);
begin
 try
    GA9850P := TGA9850P.Create(Application);
    with GA9850P do
    begin
      QuickRep1.Prepare;
      QuickRep1.Preview;
    end;
  finally
    GA9850P.Free;
  end;
end;

procedure TGA9850S.Button3Click(Sender: TObject);
begin
 try
    GA9850P := TGA9850P.Create(Application);
    with GA9850P do
    begin
      QuickRep1.Prepare;
      QuickRep1.Print;
    end;
  finally
    GA9850P.Free;
  end;
end;
procedure TGA9850S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GA9850S := nil;
end;

end.




























































