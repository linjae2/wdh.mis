unit GA9815T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, ExtCtrls,
  DB, ADODB;

type
  TGA9815S = class(TForm)
    aQuery: TADOQuery;
    b_Query: TADOQuery;
    c_Query: TADOQuery;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label11: TLabel;
    cmb_sutkid: TComboBox;
    Button1: TButton;
    GroupBox2: TGroupBox;
    Cb_1: TCheckBox;
    Cb_2: TCheckBox;
    Cb_3: TCheckBox;
    Panel2: TPanel;
    Panel3: TPanel;
    Label1: TLabel;
    adv_1: TAdvColumnGrid;
    Panel4: TPanel;
    Label2: TLabel;
    adv_2: TAdvColumnGrid;
    Panel5: TPanel;
    Label3: TLabel;
    Panel6: TPanel;
    Panel7: TPanel;
    Label4: TLabel;
    adv_3: TAdvColumnGrid;
    Panel8: TPanel;
    adv_4: TAdvColumnGrid;
    Panel9: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    ed_1: TEdit;
    ed_2: TEdit;
    ed_3: TEdit;
    ed_4: TEdit;
    DTP2: TDateTimePicker;
    Button2: TButton;
    ed_11: TEdit;
    ed_22: TEdit;
    DTP1: TDateTimePicker;
    ed_33: TEdit;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    Label7: TLabel;
    Label12: TLabel;
    ed_5: TEdit;
    Label13: TLabel;
    Button3: TButton;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure cmb_sutkidChange(Sender: TObject);
    procedure adv_1ClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure adv_2ClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure adv_3ClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9815S: TGA9815S;

implementation

uses  mUtils ,GADMCOT ;

{$R *.dfm}

procedure TGA9815S.FormShow(Sender: TObject);
begin

   if DataBaseString_Returnn_Value = 'jmis' then
      GA9815S.Caption := GA9815S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [운영모드]'
   else
      GA9815S.Caption := GA9815S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [테스트모드]';

     With GADMCOS do
     begin
       CDSet_Sysdate.Active := False;
       CDSet_Sysdate.Active := True;

     DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

   c_Query := TADOQuery.Create(Application);
   c_Query.Connection := GADMCOS.ADOConn;
   cmb_sutkid.Clear;

      With c_Query Do Begin
        Close;
         SQL.Clear;
          SQL.Add('  select DTE            ');
          SQL.Add('    from GACAPADT       ');
          SQL.Add('   GROUP BY   DTE       ');
           SQL.Add('  order BY   DTE  desc ');
         Open;
          repeat
            cmb_sutkid.Items.Add( copy(fields[0].AsString,1,4)+'-'+copy(fields[0].AsString,5,2)+'-'+copy(fields[0].AsString,7,2) );
            next;
          until eof;
       c_Query.Close;
       c_Query.Free;

   end;
end;

procedure TGA9815S.Button1Click(Sender: TObject);
begin
//  FormShow
  AQuery := TADOQuery.Create(Application);
  AQuery.Connection := GADMCOS.ADOConn;

  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

  c_Query := TADOQuery.Create(Application);
  c_Query.Connection := GADMCOS.ADOConn;



   ed_1.Text  :='';
   ed_2.Text  :='';
   ed_11.Text :='';
   ed_22.Text :='';
   ed_3.Text  :='';
   ed_33.Text :='';

   adv_1.row:=0;
   adv_1.ClearNormalCells;
   adv_1.RowCount:=2;

   adv_2.row:=0;
   adv_2.ClearNormalCells;
   adv_2.RowCount:=2;



   adv_3.row:=0;
   adv_3.ClearNormalCells;
   adv_3.RowCount:=2;


   adv_4.row:=0;
   adv_4.ClearNormalCells;
   adv_4.RowCount:=2;

/////1.직종추가및 조회//////////////
  IF  Cb_1.Checked =false THEN
     BEGIN
      With AQuery Do Begin
         Close;
        SQL.Clear;
        SQl.Add(' SELECT  P.JOBTYPE_CD,P.CODNAME, SUM(P.JO) ,  SUM(P.HY)                                                        ');
        SQl.Add(' FROM                                                                                                          ');
        SQl.Add('   (                                                                                                           ');
        SQl.Add(' SELECT  B.JOBTYPE_CD,D.CODNAME,  SUM(B.CAPA_CNT) JO, 0 HY                                                     ');
        SQl.Add('   FROM   GACAPADT  B,                                                                                         ');
        SQl.Add(' (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005''                                         ');
        SQl.Add('                                             AND SUBSTRING(CCD,1,1) <> ''Z'') D                                ');
        SQl.Add(' WHERE B.JOBTYPE_CD = D.CCD                                                                                    ');
        SQl.Add('   AND B.DTE = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                         ');
        SQl.Add('GROUP BY  B.JOBTYPE_CD,D.CODNAME                                                                               ');
        SQl.Add('UNION ALL                                                                                                      ');
        SQl.Add('SELECT  KK.JOBTYPE_CD, KK.CODNAME,KK.JO, SUM(KK.HY) HY                                                         ');
        SQl.Add('  FROM                                                                                                         ');
        SQl.Add('(                                                                                                              ');
        SQl.Add(' SELECT K.BLN_CD DEPT_CD,DD.CODNAME, 0 JO, COUNT(A.DEPT_CD) HY,K.JOBTYPE_CD, K.POSRK_CD                        ');
        SQl.Add('  FROM GAINSAMT A,                                                                                             ');
        SQl.Add('  (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D,                                                         ');
        SQl.Add(' (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) DD,                                   ');
///정원등록된 현원만 나오도록
        SQl.Add('  (SELECT  B.JOBTYPE_CD,B.POSRK_CD  FROM   GACAPADT  B   WHERE  B.DTE =''' + Trim(DateToStr2(DTP1.Date)) + ''')  X,');
///정원등록된 현원만 나오도록
        SQl.Add(' (                                                                                                             ');
        SQl.Add('   SELECT DD.* FROM GAAPOINT DD,                                                                               ');
        SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                               ');
        SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                         ');
        SQl.Add('     AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''   GROUP BY ID ) AA                                     ');
        SQl.Add('    WHERE B.ID = AA.ID                                                                                         ');
        SQl.Add('     AND B.DTE = AA.A_DTE                                                                                      ');
        SQl.Add('   GROUP BY B.ID) BB,                                                                                          ');
        SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                               ');
        SQl.Add('   WHERE 1=1                                                                                                   ');
        SQl.Add('   AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                        ');
        SQl.Add('   GROUP BY A.ID ) CC                                                                                          ');
        SQl.Add('   WHERE 1=1                                                                                                   ');
        SQl.Add('   AND DD.ID = BB.ID                                                                                           ');
        SQl.Add('   AND DD.ID = CC.ID                                                                                           ');
        SQl.Add('   AND DD.SEQ = BB.BB_SEQ                                                                                      ');
        SQl.Add('   AND DD.DTE = CC.A_DTE                                                                                       ');
        SQl.Add('    ) K                                                                                                        ');
        SQl.Add('   WHERE 1=1                                                                                                   ');
        SQl.Add('   AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                     ');
        SQl.Add('   AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''  OR RTRIM(A.RET_DTE) IS NULL)                     ');
        SQl.Add('   AND A.ID NOT LIKE ''T%''                                                                                    ');
        SQl.Add('   AND A.ID NOT LIKE ''Y%''                                                                                    ');
        SQl.Add('   AND A.ID =K.ID                                                                                              ');
        SQl.Add('   AND K.BLN_CD  = D.DEPT_CD                                                                                   ');
        SQl.Add('   AND K.JOBTYPE_CD = DD.CCD                                                                                   ');
        SQl.Add('   AND K.JOBTYPE_CD =X.JOBTYPE_CD                                                                              ');
        SQl.Add('   AND K.POSRK_CD =X.POSRK_CD                                                                              ');
        SQl.Add('   GROUP BY K.BLN_CD,DD.CODNAME ,K.JOBTYPE_CD, K.POSRK_CD                                                      ');
        SQl.Add(')KK                                                                                                            ');
        SQl.Add('GROUP BY  KK.JOBTYPE_CD, KK.CODNAME,KK.JO                                                                      ');
        SQl.Add(') P                                                                                                            ');
        SQl.Add(' GROUP BY P.JOBTYPE_CD,P.CODNAME                                                                               ');
        SQl.Add(' ORDER BY CONVERT(INTEGER, P.JOBTYPE_CD)                                                                       ');
        Open;

         first;

           If AQuery.RecordCount > 0 Then
           Repeat
              adv_1.RowCount:=adv_1.RowCount + 1;
              adv_1.Cells[0,adv_1.RowCount-2] := AQuery.Fields[0].AsString;
              adv_1.Cells[1,adv_1.RowCount-2] := AQuery.Fields[1].AsString;
              IF  adv_1.Cells[2,adv_1.RowCount-2] ='' THEN
                  adv_1.Cells[2,adv_1.RowCount-2] := '0'  ;
              IF  adv_1.Cells[3,adv_1.RowCount-2] ='' THEN
                  adv_1.Cells[3,adv_1.RowCount-2] := '0'  ;

               adv_1.Cells[2,adv_1.RowCount-2] := AQuery.Fields[2].AsString;
               adv_1.Cells[3,adv_1.RowCount-2] := AQuery.Fields[3].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
   END
  ELSE IF  Cb_1.Checked = true THEN
     BEGIN
        With AQuery Do Begin
         Close;
         SQL.Clear;
         SQl.Add(' SELECT CCD, CODNAME, 0 JO,  0 HY                           ');
         SQl.Add(' FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005''             ');
         SQl.Add('   AND SUBSTRING(CCD,1,1) <> ''Z''                          ');
//         SQl.Add('   AND  ISNULL(YN,''Y'') =''Y'' ;                           ');
          Open;

         first;

           If AQuery.RecordCount > 0 Then
           Repeat
              adv_1.RowCount:=adv_1.RowCount + 1;
              adv_1.Cells[0,adv_1.RowCount-2] := AQuery.Fields[0].AsString;
              adv_1.Cells[1,adv_1.RowCount-2] := AQuery.Fields[1].AsString;
              IF  adv_1.Cells[2,adv_1.RowCount-2] ='' THEN
                  adv_1.Cells[2,adv_1.RowCount-2] := '0'  ;
              IF  adv_1.Cells[3,adv_1.RowCount-2] ='' THEN
                  adv_1.Cells[3,adv_1.RowCount-2] := '0'  ;

               adv_1.Cells[2,adv_1.RowCount-2] := AQuery.Fields[2].AsString;
               adv_1.Cells[3,adv_1.RowCount-2] := AQuery.Fields[3].AsString;
              AQuery.Next;
            Until AQuery.Eof;
      END;
      AQuery.Close;
      AQuery.Free;
  END;

////2.직종추가및 조회
   IF Cb_2.Checked = TRUE THEN
     BEGIN
      With b_Query Do Begin
         Close;
         SQL.Clear;
         SQl.Add(' SELECT CCD, CODNAME, 0 JO,  0 HY                           ');
         SQl.Add(' FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007''             ');
         SQl.Add('   AND SUBSTRING(CCD,1,1) <> ''Z''                          ');
//         SQl.Add('   AND  ISNULL(YN,''Y'') =''Y'' ;                           ');
          Open;

         first;

           If b_Query.RecordCount > 0 Then
           Repeat
              adv_2.RowCount:=adv_2.RowCount + 1;
              adv_2.Cells[0,adv_2.RowCount-2] := b_Query.Fields[0].AsString;
              adv_2.Cells[1,adv_2.RowCount-2] := b_Query.Fields[1].AsString;
              IF  adv_2.Cells[2,adv_2.RowCount-2] ='' THEN
                  adv_2.Cells[2,adv_2.RowCount-2] := '0'  ;
              IF  adv_2.Cells[3,adv_2.RowCount-2] ='' THEN
                  adv_2.Cells[3,adv_2.RowCount-2] := '0'  ;

               adv_2.Cells[2,adv_2.RowCount-2] := b_Query.Fields[2].AsString;
               adv_2.Cells[3,adv_2.RowCount-2] := b_Query.Fields[3].AsString;
              b_Query.Next;
            Until b_Query.Eof;
       END;
      b_Query.Close;
      b_Query.Free;
     END;

////3.부서추가및 조회
   IF  Cb_3.Checked =true THEN
    BEGIN
      With c_Query Do Begin
         Close;
         SQL.Clear;
         SQl.Add(' SELECT DEPT_CD, DEPT_NM, 0 JO, 0 HY FROM CCDEPART WHERE 1=1             ');

         Open;
         first;

           If c_Query.RecordCount > 0 Then
           Repeat
              adv_3.RowCount:=adv_3.RowCount + 1;
              adv_3.Cells[0,adv_3.RowCount-2] := c_Query.Fields[0].AsString;
              adv_3.Cells[1,adv_3.RowCount-2] := c_Query.Fields[1].AsString;
              adv_3.Cells[2,adv_3.RowCount-2] := c_Query.Fields[2].AsString;
              adv_3.Cells[3,adv_3.RowCount-2] := c_Query.Fields[3].AsString;
              c_Query.Next;
            Until c_Query.Eof;
       END;
      c_Query.Close;
      c_Query.Free;
     END ;

end;

procedure TGA9815S.Button2Click(Sender: TObject);
var
v_JOBTYPE_CD,v_POSRK_CD ,v_BLN_CD,
v_EDIT_ID ,v_EDIT_DTE,v_EDIT_ID1 ,v_EDIT_DTE1 : variant ;
v_CNT,v_CNT1 : integer ;
begin

  if ( ed_1.text ='') then
     begin
      showmessage('직종을 선택하십시오!!! ');
      exit;
     end
  else if (ed_2.text ='') then
     begin
      showmessage('직급을 선택하십시오!!! ');
      exit;
     end
  else if  (ed_4.text ='') then
      begin
      showmessage('정원을 입력하십시오!!! ');
      exit;
     end;


  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                                       ');
          sql.Add('   SELECT  CAPA_CNT                                                                    ');
          sql.Add('   FROM GACAPADT                                                                       ');
          sql.Add('   WHERE DTE = ''' + Trim(DateToStr2(DTP2.Date)) + '''                                 ');
          sql.Add('   AND   JOBTYPE_CD =''' +   ed_11.Text + '''                                          ');
          sql.Add('   AND   POSRK_CD   =''' +   ed_22.Text   + '''                              )         ');
          sql.Add('Begin                                                                                  ');
          sql.Add('INSERT INTO GACAPADT (DTE,                                                             ');
          sql.Add('                      JOBTYPE_CD,                                                      ');
          sql.Add('                      POSRK_CD,                                                        ');
          sql.Add('                      CAPA_CNT,                                                        ');
          sql.Add('                      EDIT_ID ,EDIT_DTE )                                              ');
          sql.Add('    VALUES (  ''' + Trim(DateToStr2(DTP2.Date)) + '''   ,                              ');
          sql.Add('              ''' +    ed_11.Text + ''' ,                                              ');
          sql.Add('              ''' +    ed_22.Text  + ''' ,                                             ');
          sql.Add('              :v_CNT     ,                                                             ');
          sql.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )                      ');
          sql.Add('    RETURN                                                                             ');
          sql.Add(' End                                                                                   ');
          sql.Add(' ELSE BEGIN                                                                            ');
          sql.Add('  UPDATE  GACAPADT                                                                     ');
          sql.Add('  SET     CAPA_CNT = :v_CNT1                                                           ');
          sql.Add('         ,EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                                   ');
          sql.Add('  WHERE   DTE = ''' + Trim(DateToStr2(DTP2.Date)) + '''                                ');
          sql.Add('    AND   JOBTYPE_CD = ''' +    ed_11.Text   + '''                                     ');
          sql.Add('    AND   POSRK_CD   = ''' +    ed_22.Text   + '''                                     ');
          sql.Add('  RETURN                                                                               ');
          sql.Add('End                                                                                    ');

           Parameters.ParamByName('v_CNT').Value        := StrToFloat(ed_4.Text);
           Parameters.ParamByName('v_CNT1').Value       := StrToFloat(ed_4.Text);
           Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
           Parameters.ParamByName('v_EDIT_ID1').Value   := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE1').Value  := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
         ExecSQL;

         showmessage('알림!'+'  적용일자   '+''+copy(Trim(DateToStr2(DTP2.Date)),1,4)+'년 '+copy(Trim(DateToStr2(DTP2.Date)),5,2)+'월 '+copy(Trim(DateToStr2(DTP2.Date)),7,2)+'일로  '+ '  정원'+ed_4.Text+' 명'+''+'   저장되었습니다!!!') ;
     End;
       b_Query.Close;
       b_Query.Free;


end;



procedure TGA9815S.cmb_sutkidChange(Sender: TObject);
var
 s_dte : string ;
begin
     s_dte  := copy(cmb_sutkid.Text,1,4)+ copy(cmb_sutkid.Text,6,2)+copy(cmb_sutkid.Text,9,2)  ;
     DTP1.Date := StrToDate2(s_dte);

end;
procedure TGA9815S.adv_1ClickCell(Sender: TObject; ARow, ACol: Integer);
var
v_JOBTYPE_CD  : variant ;

begin
    b_Query := TADOQuery.Create(Application);
    b_Query.Connection := GADMCOS.ADOConn;

    adv_2.row:=0;
    adv_2.ClearNormalCells;
    adv_2.RowCount:=2;


  IF  Cb_2.Checked =true THEN
    BEGIN
      With b_Query Do Begin
         Close;
         SQL.Clear;
         SQl.Add(' SELECT CCD, CODNAME, 0 JO,  0 HY                           ');
         SQl.Add(' FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007''             ');
         SQl.Add('   AND SUBSTRING(CCD,1,1) <> ''Z''                          ');
//         SQl.Add('   AND  ISNULL(YN,''Y'') =''Y'' ;                           ');
          Open;
         first;

           If b_Query.RecordCount > 0 Then
           Repeat
              adv_2.RowCount:=adv_2.RowCount + 1;
              adv_2.Cells[0,adv_2.RowCount-2] := b_Query.Fields[0].AsString;
              adv_2.Cells[1,adv_2.RowCount-2] := b_Query.Fields[1].AsString;
              IF  adv_2.Cells[2,adv_2.RowCount-2] ='' THEN
                  adv_2.Cells[2,adv_2.RowCount-2] := '0'  ;
              IF  adv_2.Cells[3,adv_2.RowCount-2] ='' THEN
                  adv_2.Cells[3,adv_2.RowCount-2] := '0'  ;

               adv_2.Cells[2,adv_2.RowCount-2] := b_Query.Fields[2].AsString;
               adv_2.Cells[3,adv_2.RowCount-2] := b_Query.Fields[3].AsString;
              b_Query.Next;
            Until b_Query.Eof;
      END;
      b_Query.Close;
      b_Query.Free;
      ed_11.Text := adv_1.Cells[0, adv_1.row] ;
      ed_1.Text  := adv_1.Cells[1, adv_1.row] ;
    END
  ELSE IF Cb_1.Checked =false THEN
     BEGIN
        With b_Query Do Begin
         Close;
        SQL.Clear;
        SQl.Add(' SELECT  P.POSRK_CD,P.CODNAME, SUM(P.JO) ,  SUM(P.HY)                                                              ');
        SQl.Add(' FROM                                                                                                              ');
        SQl.Add('   (                                                                                                               ');
        SQl.Add(' SELECT  B.POSRK_CD,D.CODNAME,  SUM(B.CAPA_CNT) JO, 0 HY                                                           ');
        SQl.Add('   FROM   GACAPADT  B,                                                                                             ');
        SQl.Add(' (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007''                                             ');
        SQl.Add('                                             AND SUBSTRING(CCD,1,1) <> ''Z'') D                                    ');
        SQl.Add(' WHERE B.POSRK_CD = D.CCD                                                                                          ');
        SQl.Add('   AND B.DTE = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                             ');
        SQl.Add('   AND B.JOBTYPE_CD = ''' +    adv_1.Cells[0, adv_1.row]  + '''                                                    ');
        SQl.Add('GROUP BY  B.POSRK_CD,D.CODNAME                                                                                     ');
        SQl.Add('UNION ALL                                                                                                          ');
        SQl.Add('SELECT  KK.POSRK_CD, KK.CODNAME,KK.JO, SUM(KK.HY) HY                                                               ');
        SQl.Add('  FROM                                                                                                             ');
        SQl.Add('(                                                                                                                  ');
        SQl.Add(' SELECT K.BLN_CD DEPT_CD,DD.CODNAME, 0 JO, COUNT(A.DEPT_CD) HY,K.JOBTYPE_CD, K.POSRK_CD                            ');
        SQl.Add('  FROM GAINSAMT A,                                                                                                 ');
        SQl.Add('  (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D,                                                             ');
        SQl.Add(' (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD,                                       ');
///정원등록된 현원만 나오도록
        SQl.Add('  (SELECT  B.JOBTYPE_CD,B.POSRK_CD  FROM   GACAPADT  B   WHERE  B.DTE =''' + Trim(DateToStr2(DTP1.Date)) + ''')  X,');
///정원등록된 현원만 나오도록
        SQl.Add(' (                                                                                                                 ');
        SQl.Add('   SELECT DD.* FROM GAAPOINT DD,                                                                                   ');
        SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                                   ');
        SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                             ');
        SQl.Add('     AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''      GROUP BY ID ) AA                                      ');
        SQl.Add('    WHERE B.ID = AA.ID                                                                                             ');
        SQl.Add('     AND B.DTE = AA.A_DTE                                                                                          ');
        SQl.Add('   GROUP BY B.ID) BB,                                                                                              ');
        SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                                   ');
        SQl.Add('   WHERE 1=1                                                                                                       ');
        SQl.Add('   AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                            ');
        SQl.Add('   GROUP BY A.ID ) CC                                                                                              ');
        SQl.Add('   WHERE 1=1                                                                                                       ');
        SQl.Add('   AND DD.ID = BB.ID                                                                                               ');
        SQl.Add('   AND DD.ID = CC.ID                                                                                               ');
        SQl.Add('   AND DD.SEQ = BB.BB_SEQ                                                                                          ');
        SQl.Add('   AND DD.DTE = CC.A_DTE                                                                                           ');
        SQl.Add('    ) K                                                                                                            ');
        SQl.Add('   WHERE 1=1                                                                                                       ');
        SQl.Add('   AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                         ');
        SQl.Add('   AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''     OR RTRIM(A.RET_DTE) IS NULL)                      ');
        SQl.Add('   AND A.ID NOT LIKE ''T%''                                                                                        ');
        SQl.Add('   AND A.ID NOT LIKE ''Y%''                                                                                        ');
        SQl.Add('   AND A.ID =K.ID                                                                                                  ');
        SQl.Add('   AND K.BLN_CD  = D.DEPT_CD                                                                                       ');
        SQl.Add('   AND K.POSRK_CD = DD.CCD                                                                                         ');
        SQl.Add('   AND K.JOBTYPE_CD =X.JOBTYPE_CD                                                                              ');
        SQl.Add('   AND K.POSRK_CD =X.POSRK_CD                                                                              ');
        SQl.Add('   AND K.JOBTYPE_CD = ''' +    adv_1.Cells[0, adv_1.row]  + '''                                                    ');
        SQl.Add('   GROUP BY K.BLN_CD,DD.CODNAME ,K.JOBTYPE_CD, K.POSRK_CD                                                          ');
        SQl.Add(')KK                                                                                                                ');
        SQl.Add('GROUP BY  KK.POSRK_CD, KK.CODNAME,KK.JO                                                                            ');
        SQl.Add('                                                                                                                   ');
        SQl.Add(') P                                                                                                                ');
        SQl.Add(' GROUP BY P.POSRK_CD,P.CODNAME                                                                                     ');
        SQl.Add(' ORDER BY CONVERT(INTEGER, P.POSRK_CD)                                                                             ');
                                                                                                                                    
         Open;

           If b_Query.RecordCount > 0 Then
           Repeat
              adv_2.RowCount:=adv_2.RowCount + 1;
              adv_2.Cells[0,adv_2.RowCount-2] := b_Query.Fields[0].AsString;
              adv_2.Cells[1,adv_2.RowCount-2] := b_Query.Fields[1].AsString;
              IF  adv_2.Cells[2,adv_2.RowCount-2] ='' THEN
                  adv_2.Cells[2,adv_2.RowCount-2] := '0'  ;
              IF  adv_2.Cells[3,adv_2.RowCount-2] ='' THEN
                  adv_2.Cells[3,adv_2.RowCount-2] := '0'  ;                                                                         

               adv_2.Cells[2,adv_2.RowCount-2] := b_Query.Fields[2].AsString;
               adv_2.Cells[3,adv_2.RowCount-2] := b_Query.Fields[3].AsString;
               adv_2.Cells[4,adv_2.RowCount-2] := adv_1.Cells[0, adv_1.row];
              b_Query.Next;
            Until b_Query.Eof;
      END;
      b_Query.Close;
      b_Query.Free;

     ed_11.Text := adv_1.Cells[0, adv_1.row] ;
     ed_1.Text  := adv_1.Cells[1, adv_1.row] ;

     END
  ELSE IF Cb_1.Checked =TRUE THEN BEGIN
     ed_11.Text := adv_1.Cells[0, adv_1.row] ;
     ed_1.Text  := adv_1.Cells[1, adv_1.row] ;
  END ;

end;

procedure TGA9815S.adv_2ClickCell(Sender: TObject; ARow, ACol: Integer);
var
v_JOBTYPE_CD,v_POSRK_CD ,v_JOBTYPE_CD1,v_POSRK_CD1 : variant ;
begin

  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

   adv_4.ClearNormalCells;

   adv_3.row:=0;
   adv_3.ClearNormalCells;
   adv_3.RowCount:=2;

  IF  Cb_3.Checked =true THEN
    BEGIN
      With b_Query Do Begin
         Close;
         SQL.Clear;
         SQl.Add(' SELECT DEPT_CD, DEPT_NM, 0 JO, 0 HY FROM CCDEPART WHERE 1=1             ');

         Open;
         first;

           If b_Query.RecordCount > 0 Then
           Repeat
              adv_3.RowCount:=adv_3.RowCount + 1;
              adv_3.Cells[0,adv_3.RowCount-2] := b_Query.Fields[0].AsString;
              adv_3.Cells[1,adv_3.RowCount-2] := b_Query.Fields[1].AsString;
              adv_3.Cells[2,adv_3.RowCount-2] := b_Query.Fields[2].AsString;
              adv_3.Cells[3,adv_3.RowCount-2] := b_Query.Fields[3].AsString;
              b_Query.Next;
            Until b_Query.Eof;
     END;
      b_Query.Close;
      b_Query.Free;
      ed_22.Text := adv_2.Cells[0, adv_2.row] ;
      ed_2.Text  := adv_2.Cells[1, adv_2.row] ;
    END
  ELSE IF Cb_3.Checked =false THEN
    BEGIN
     With b_Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT  P.DEPT_CD,P.DEPT_NM, SUM(P.JO) ,  SUM(P.HY)                                                          ');
          SQl.Add(' FROM                                                                                                        ');
          SQl.Add('   (                                                                                                         ');
          SQl.Add(' SELECT  KK.DEPT_CD, KK.DEPT_NM, SUM(KK.JO) JO,KK.HY                                                         ');
          SQl.Add('   FROM                                                                                                      ');
          SQl.Add('     (                                                                                                       ');
          SQl.Add('  SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DEPT_CD, D.DEPT_NM ,  SUM(B.CAPA_CNT) JO, 0 HY                          ');
          SQl.Add('    FROM   GACAPACT    B,                                                                                    ');
          SQl.Add('   (SELECT   A.POSRK_CD,A.DEPT_CD ,A.DTE DTE FROM GACAPACT  A                                                ');
          SQl.Add('   WHERE   A.DTE = ''' + Trim(DateToStr2(DTP1.Date)) + ''' GROUP BY   A.POSRK_CD,A.DEPT_CD,A.DTE  ) C,       ');
          SQl.Add('    (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D                                                      ');
          SQl.Add('      WHERE    B.DEPT_CD  = C.DEPT_CD                                                                        ');
          SQl.Add('        AND    B.DTE       = C.DTE                                                                           ');
          SQl.Add('        AND    B.POSRK_CD = C.POSRK_CD                                                                       ');
          SQl.Add('        AND    B.DEPT_CD  = D.DEPT_CD                                                                        ');
          SQl.Add('        GROUP BY B.JOBTYPE_CD, B.POSRK_CD,B.DEPT_CD, D.DEPT_NM                                               ');
          SQl.Add('        )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                       ');
          SQl.Add('        WHERE KK.POSRK_CD = DD.CCD                                                                           ');
          SQl.Add('          AND KK.JOBTYPE_CD = :v_JOBTYPE_CD                                                                  ');
          SQl.Add('          AND KK.POSRK_CD  = :v_POSRK_CD                                                                     ');
          SQl.Add('          GROUP BY KK.DEPT_CD, KK.DEPT_NM,KK.HY                                                              ');
          SQl.Add('UNION ALL                                                                                                    ');
          SQl.Add('SELECT K.BLN_CD DEPT_CD,D.DEPT_NM, 0 JO, COUNT(A.DEPT_CD) HY                                                 ');
          SQl.Add('  FROM GAINSAMT A,                                                                                           ');
          SQl.Add('  (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D,                                                       ');
          SQl.Add(' (                                                                                                           ');
          SQl.Add('   SELECT DD.* FROM GAAPOINT DD,                                                                             ');
          SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                             ');
          SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                       ');
          SQl.Add('     AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + ''' GROUP BY ID ) AA                                     ');
          SQl.Add('    WHERE B.ID = AA.ID                                                                                       ');
          SQl.Add('     AND B.DTE = AA.A_DTE                                                                                    ');
          SQl.Add('   GROUP BY B.ID) BB,                                                                                        ');
          SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                             ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                      ');
          SQl.Add('   GROUP BY A.ID ) CC                                                                                        ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND DD.ID = BB.ID                                                                                         ');
          SQl.Add('   AND DD.ID = CC.ID                                                                                         ');
          SQl.Add('   AND DD.SEQ = BB.BB_SEQ                                                                                    ');
          SQl.Add('   AND DD.DTE = CC.A_DTE                                                                                     ');
          SQl.Add('    ) K                                                                                                      ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                   ');
          SQl.Add('   AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''OR RTRIM(A.RET_DTE) IS NULL)                     ');
          SQl.Add('   AND A.ID NOT LIKE ''T%''                                                                                  ');
          SQl.Add('   AND A.ID NOT LIKE ''Y%''                                                                                  ');
          SQl.Add('   AND A.ID =K.ID                                                                                            ');
          SQl.Add('   AND K.BLN_CD  = D.DEPT_CD                                                                                 ');
          SQl.Add('   AND K.JOBTYPE_CD = :v_JOBTYPE_CD1                                                                         ');
          SQl.Add('   AND K.POSRK_CD   = :v_POSRK_CD1                                                                           ');
          SQl.Add('  GROUP BY K.BLN_CD,D.DEPT_NM  ) P                                                                           ');
          SQl.Add('  GROUP BY P.DEPT_CD,P.DEPT_NM                                                                               ');


           Parameters.ParamByName('v_JOBTYPE_CD').Value := adv_2.Cells[4, adv_2.row];
           Parameters.ParamByName('v_POSRK_CD').Value   := adv_2.Cells[0, adv_2.row];
           Parameters.ParamByName('v_JOBTYPE_CD1').Value := adv_2.Cells[4, adv_2.row];
           Parameters.ParamByName('v_POSRK_CD1').Value   := adv_2.Cells[0, adv_2.row];


         Open;

         first;

           If b_Query.RecordCount > 0 Then
           Repeat
              adv_3.RowCount:=adv_3.RowCount + 1;
              adv_3.Cells[0,adv_3.RowCount-2] := b_Query.Fields[0].AsString;
              adv_3.Cells[1,adv_3.RowCount-2] := b_Query.Fields[1].AsString;
              IF  adv_3.Cells[2,adv_3.RowCount-2] ='' THEN
                  adv_3.Cells[2,adv_3.RowCount-2] := '0'  ;
              IF  adv_3.Cells[3,adv_3.RowCount-2] ='' THEN
                  adv_3.Cells[3,adv_3.RowCount-2] := '0'  ;

               adv_3.Cells[2,adv_3.RowCount-2] := b_Query.Fields[2].AsString;
               adv_3.Cells[3,adv_3.RowCount-2] := b_Query.Fields[3].AsString;
               adv_3.Cells[4,adv_3.RowCount-2] := adv_2.Cells[4, adv_2.row];
               adv_3.Cells[5,adv_3.RowCount-2] := adv_2.Cells[0, adv_2.row];
              b_Query.Next;
            Until b_Query.Eof;
        END;
       b_Query.Close;
       b_Query.Free;

     ed_22.Text := adv_2.Cells[0, adv_2.row] ;
     ed_2.Text  := adv_2.Cells[1, adv_2.row] ;
     END ;

end;

procedure TGA9815S.adv_3ClickCell(Sender: TObject; ARow, ACol: Integer);
var
v_JOBTYPE_CD,v_POSRK_CD ,v_BLN_CD,
v_JOBTYPE_CD1,v_POSRK_CD1 ,v_BLN_CD1 ,
v_JOBTYPE_CD2,v_POSRK_CD2 ,v_BLN_CD2: variant ;
i : integer ;
begin

  ed_33.Text := adv_3.Cells[0, adv_3.row] ;
  ed_3.Text  := adv_3.Cells[1, adv_3.row] ;

  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

   adv_4.row:=0;
   adv_4.ClearNormalCells;
   adv_4.RowCount:=2;

    With b_Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add('SELECT A.ID  , A.NM, substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7) SSN                                     ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''-''+substring(A.IN_DTE,5,2)+''-''+substring(A.IN_DTE,7,2)IN_DTE  ,A.PYSTEP');
          SQl.Add('       , substring(A.BLN_DTE,1,4)+''-''+substring(A.BLN_DTE,5,2)+''-''+substring(A.BLN_DTE,7,2)BLN_DTE       ');
          SQl.Add('      , substring(A.POSRK_DTE,1,4)+''-''+substring(A.POSRK_DTE,5,2)+''-''+substring(A.POSRK_DTE,7,2)POSRK_DTE');
          SQl.Add('  FROM GAINSAMT A,                                                                                           ');
          SQl.Add('  (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D,                                                       ');
          SQl.Add(' (                                                                                                           ');
          SQl.Add('   SELECT DD.* FROM GAAPOINT DD,                                                                             ');
          SQl.Add('  (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                             ');
          SQl.Add('  (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                       ');
          SQl.Add('     AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + ''' GROUP BY ID ) AA                                     ');
          SQl.Add('    WHERE B.ID = AA.ID                                                                                       ');
          SQl.Add('     AND B.DTE = AA.A_DTE                                                                                    ');
          SQl.Add('   GROUP BY B.ID) BB,                                                                                        ');
          SQl.Add('  (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                             ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                      ');
          SQl.Add('   GROUP BY A.ID ) CC                                                                                        ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND DD.ID = BB.ID                                                                                         ');
          SQl.Add('   AND DD.ID = CC.ID                                                                                         ');
          SQl.Add('   AND DD.SEQ = BB.BB_SEQ                                                                                    ');
          SQl.Add('   AND DD.DTE = CC.A_DTE                                                                                     ');
          SQl.Add('    ) K                                                                                                      ');
          SQl.Add('   WHERE 1=1                                                                                                 ');
          SQl.Add('   AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                   ');
          SQl.Add('   AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + '''OR RTRIM(A.RET_DTE) IS NULL)                     ');
          SQl.Add('   AND A.ID NOT LIKE ''T%''                                                                                  ');
          SQl.Add('   AND A.ID NOT LIKE ''Y%''                                                                                  ');
          SQl.Add('   AND A.ID =K.ID                                                                                            ');
          SQl.Add('   AND K.BLN_CD  = D.DEPT_CD                                                                                 ');
          SQl.Add('   AND K.JOBTYPE_CD = :v_JOBTYPE_CD                                                                          ');
          SQl.Add('   AND K.POSRK_CD   = :v_POSRK_CD                                                                            ');
          SQl.Add('   AND K.BLN_CD   = :v_BLN_CD                                                                                ');
//          SQl.Add('  GROUP BY A.ID  , A.NM, A.SSN , A.IN_DTE,A.PYSTEP, A.BLN_DTE,A.POSRK_DTE                                    ');
          SQl.Add('GROUP BY A.ID  , A.NM, substring(A.SSN,1,6)+''-''+substring(A.SSN,7,7)                                      ');
          SQl.Add('       , substring(A.IN_DTE,1,4)+''-''+substring(A.IN_DTE,5,2)+''-''+substring(A.IN_DTE,7,2)  ,A.PYSTEP      ');
          SQl.Add('       , substring(A.BLN_DTE,1,4)+''-''+substring(A.BLN_DTE,5,2)+''-''+substring(A.BLN_DTE,7,2)              ');
          SQl.Add('       , substring(A.POSRK_DTE,1,4)+''-''+substring(A.POSRK_DTE,5,2)+''-''+substring(A.POSRK_DTE,7,2)         ');


           Parameters.ParamByName('v_BLN_CD').Value     := ed_33.text ;//adv_3.Cells[0, adv_3.row];
           Parameters.ParamByName('v_JOBTYPE_CD').Value := ed_11.text ;//adv_3.Cells[4, adv_3.row];
           Parameters.ParamByName('v_POSRK_CD').Value   := ed_22.text ;//adv_3.Cells[5, adv_3.row];


         Open;

         first;
           i := 0 ;
           If b_Query.RecordCount > 0 Then
           Repeat

              adv_4.RowCount:=adv_4.RowCount + 1;
              adv_4.Cells[0,adv_4.RowCount-2] :=  IntToStr(adv_4.RowCount-2 )  ;
              adv_4.Cells[1,adv_4.RowCount-2] := b_Query.Fields[0].AsString;
              adv_4.Cells[2,adv_4.RowCount-2] := b_Query.Fields[1].AsString;
              adv_4.Cells[3,adv_4.RowCount-2] := b_Query.Fields[2].AsString;
              adv_4.Cells[4,adv_4.RowCount-2] := b_Query.Fields[3].AsString;
              adv_4.Cells[5,adv_4.RowCount-2] := b_Query.Fields[4].AsString;
              adv_4.Cells[6,adv_4.RowCount-2] := b_Query.Fields[5].AsString;
              adv_4.Cells[7,adv_4.RowCount-2] := b_Query.Fields[6].AsString;

              b_Query.Next;
            Until b_Query.Eof;
      END;
       b_Query.Close;
       b_Query.Free;

{         With b_Query Do Begin
           Close;
           SQL.Clear;
           SQl.Add('   SELECT   B.CODNAME AS JOB_NM                                                            ');
           SQl.Add('          , C.CODNAME AS POSRK_NM                                                          ');
           SQl.Add('          , D.DEPT_NM AS DEPT_NM                                                           ');
           SQl.Add('    FROM                                                                                   ');
           SQl.Add('     (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'') B,   -- 직종     ');
           SQl.Add('     (SELECT CCD, CODNAME FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'') C,   -- 직급     ');
           SQl.Add('     (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D                                   ');
           SQl.Add('    WHERE  B.CCD   =:v_JOBTYPE_CD1                                                         ');
           SQl.Add('    AND    C.CCD   =:v_POSRK_CD1                                                           ');
           SQl.Add('    AND    DEPT_CD =:v_BLN_CD1                                                             ');

           Parameters.ParamByName('v_JOBTYPE_CD1').Value := adv_3.Cells[4, adv_3.row];
           Parameters.ParamByName('v_POSRK_CD1').Value   := adv_3.Cells[5, adv_3.row];
           Parameters.ParamByName('v_BLN_CD1').Value     := adv_3.Cells[0, adv_3.row];

         Open;

           ed_1.Text := b_Query.Fields[0].AsString;
           ed_2.Text := b_Query.Fields[1].AsString;
           ed_3.Text := b_Query.Fields[2].AsString;

        END;
       b_Query.Close;
       b_Query.Free;
}
END;


procedure TGA9815S.Button3Click(Sender: TObject);
var
v_JOBTYPE_CD,v_POSRK_CD ,v_BLN_CD,
v_EDIT_ID ,v_EDIT_DTE,v_EDIT_ID1 ,v_EDIT_DTE1 : variant ;
v_CNT,v_CNT1 : integer ;
begin

  if ( ed_1.text ='') then
     begin
      showmessage('직종을 선택하십시오!!! ');
      exit;
     end
  else if (ed_2.text ='') then
     begin
      showmessage('직급을 선택하십시오!!! ');
      exit;
     end
  else if  (ed_3.text ='') then
     begin
      showmessage('부서를 선택하십시오!!! ');
      exit;
     end
  else if  (ed_5.text ='') then
      begin
      showmessage('정원을 입력하십시오!!! ');
      exit;
     end;


  b_Query := TADOQuery.Create(Application);
  b_Query.Connection := GADMCOS.ADOConn;

     With b_Query Do
        Begin
          Close;
          sql.Clear;
          Sql.Add('IF NOT EXISTS  (                                                                       ');
          sql.Add('   SELECT  CAPA_CNT                                                                    ');
          sql.Add('   FROM GACAPACT                                                                       ');
          sql.Add('   WHERE DTE = ''' + Trim(DateToStr2(DTP2.Date)) + '''                                 ');
          sql.Add('   AND   JOBTYPE_CD =''' +    ed_11.text  + '''                                        ');
          sql.Add('   AND   POSRK_CD   =''' +    ed_22.text  + '''                                        ');
          sql.Add('   AND   DEPT_CD    =''' +    ed_33.text  + '''                     )                  ');
          sql.Add('Begin                                                                                  ');
          sql.Add('INSERT INTO GACAPACT (DTE,                                                             ');
          sql.Add('                      JOBTYPE_CD,                                                      ');
          sql.Add('                      POSRK_CD,                                                        ');
          sql.Add('                      DEPT_CD,                                                         ');
          sql.Add('                      CAPA_CNT,                                                        ');
          sql.Add('                      EDIT_ID ,EDIT_DTE )                                              ');
          sql.Add('    VALUES (  ''' + Trim(DateToStr2(DTP2.Date)) + '''   ,                              ');
          sql.Add('              ''' +  ed_11.text    + ''' ,                                             ');
          sql.Add('              ''' +  ed_22.text    + ''' ,                                             ');
          sql.Add('              ''' +  ed_33.text    + ''' ,                                             ');
          sql.Add('              :v_CNT     ,                                                             ');
          sql.Add('              :v_EDIT_ID, :v_EDIT_DTE                           )                      ');
          sql.Add('    RETURN                                                                             ');
          sql.Add(' End                                                                                   ');
          sql.Add(' ELSE BEGIN                                                                            ');
          sql.Add('  UPDATE  GACAPACT                                                                     ');
          sql.Add('  SET     CAPA_CNT = :v_CNT1                                                           ');
          sql.Add('         ,EDIT_ID=:v_EDIT_ID1, EDIT_DTE=:v_EDIT_DTE1                                   ');
          sql.Add('  WHERE   DTE = ''' + Trim(DateToStr2(DTP2.Date)) + '''                                ');
          sql.Add('    AND   JOBTYPE_CD = ''' + ed_11.text        + '''                                   ');
          sql.Add('    AND   POSRK_CD   = ''' + ed_22.text        + '''                                   ');
          sql.Add('    AND   DEPT_CD    = ''' + ed_33.text        + '''                                   ');
          sql.Add('  RETURN                                                                               ');
          sql.Add('End                                                                                    ');

           Parameters.ParamByName('v_CNT').Value       := StrToFloat(ed_5.Text);
           Parameters.ParamByName('v_CNT1').Value       := StrToFloat(ed_5.Text);
           Parameters.ParamByName('v_EDIT_ID').Value    := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE').Value   := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
           Parameters.ParamByName('v_EDIT_ID1').Value   := s_UserId;
           Parameters.ParamByName('v_EDIT_DTE1').Value  := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
         ExecSQL;

         showmessage('알림!'+'  적용일자   '+''+copy(Trim(DateToStr2(DTP2.Date)),1,4)+'년 '+copy(Trim(DateToStr2(DTP2.Date)),5,2)+'월 '+copy(Trim(DateToStr2(DTP2.Date)),7,2)+'일로  '+ '  정원'+ed_5.Text+' 명'+''+'   저장되었습니다!!!') ;
     End;
       b_Query.Close;
       b_Query.Free;

   ed_4.Text :='';
   adv_2ClickCell(sender, 0, adv_2.Row);
end;

end.
