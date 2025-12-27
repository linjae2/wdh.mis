// 프로그램명 : 근태현황인쇄(GA5820S)
unit GA5820T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, DBCtrls, ComCtrls, Spin, Db, Grids, DBGrids,
  Variants, ADODB;

type
  TGA5820S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    rg_BAK: TRadioGroup;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DTP1: TDateTimePicker;
    DBLCBox005: TDBLookupComboBox;
    DBLCBox0507: TDBLookupComboBox;
    DBLCBox099: TDBLookupComboBox;
    DS8260: TDataSource;
    Panel5: TPanel;
    Panel1: TPanel;
    cbb_Dept: TComboBox;
    bbt_Preview: TBitBtn;
    CDSet8260: TADOQuery;
    CDSet8260Lu_JOBTYPE_CD: TStringField;
    CDSet8260NM: TStringField;
    CDSet8260ID: TStringField;
    CDSet8260DTE01: TIntegerField;
    CDSet8260DTE04: TIntegerField;
    CDSet8260DTE05: TIntegerField;
    CDSet8260DTE06: TIntegerField;
    CDSet8260DTE07: TIntegerField;
    CDSet8260DTE08: TIntegerField;
    CDSet8260DTE09: TIntegerField;
    CDSet8260DTE10: TIntegerField;
    CDSet8260JOBTYPE_CD: TStringField;
    CDSet8260DTE11: TIntegerField;
    CDSet8260DTE12: TIntegerField;
    CDSet8260Ca_SUM: TIntegerField;
    rg_1: TRadioGroup;
    Memo1: TMemo;
    BitBtn1: TBitBtn;
    CDSet2: TADOQuery;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Ca_SUM: TIntegerField;
    CDSet2DEPT_CD: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2NM: TStringField;
    CDSet2ID: TStringField;
    CDSet2DTE01: TIntegerField;
    CDSet2DTE02: TIntegerField;
    CDSet2DTE04: TIntegerField;
    CDSet2DTE05: TIntegerField;
    CDSet2DTE06: TIntegerField;
    CDSet2DTE07: TIntegerField;
    CDSet2DTE08: TIntegerField;
    CDSet2DTE09: TIntegerField;
    CDSet2DTE10: TIntegerField;
    CDSet2DTE11: TIntegerField;
    CDSet2DTE12: TIntegerField;
    CDSet8260POSRK_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet8260LU_POSRK: TStringField;
    CDSet2LU_POSRK: TStringField;
    SDTE: TDateTimePicker;
    EDTE: TDateTimePicker;
    Label4: TLabel;
    CDSet8260DTE02: TIntegerField;
    CDSet8260DTE03: TIntegerField;
    CDSet8260DTE13: TIntegerField;
    CDSet8260DTE14: TIntegerField;
    CDSet8260DTE15: TIntegerField;
    CDSet8260DTE16: TIntegerField;
    CDSet2DTE03: TIntegerField;
    CDSet2DTE13: TIntegerField;
    CDSet2DTE14: TIntegerField;
    CDSet2DTE15: TIntegerField;
    CDSet2DTE16: TIntegerField;
    procedure bbt_printClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBLCBox005Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBLCBox099KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox005KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBLCBox0507KeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure CDSet8260CalcFields(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    procedure ExcelDown_Procedure(AQuery : TADOQuery);
  public
    { Public declarations }
  end;

var
  GA5820S: TGA5820S;

implementation

uses
    GA8260B, GA8310B, GADMCOT, mUtils, GA8261B;

{$R *.DFM}


procedure TGA5820S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;

    //----------------------------------------------------------------------
    // Description	: 공통부서테이블을 조회한다.(인사사용만)
    // Relational Table: CCDEPART
    //----------------------------------------------------------------------
    With GADMCOS.CDSet099 do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;


    With GADMCOS do
    begin
      CDSet_dept.Active := False;
      CDSet_dept.Active := True;
      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;
      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      SDTE.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_Y').AsString + '0101');
      EDTE.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA5820S.bbt_printClick(Sender: TObject);
var
  strCondition, sString : string ;
begin
  Try
    Screen.Cursor := crHourGlass;

    //출력물인쇄
    case rg_1.ItemIndex of
    -1 :
       begin
          ShowMessage('출력물을 선택하십시오.');
          Exit;
       end;
    0 :  //직종별연간근태통계
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAWRKSDT8260R					|
          //	Description	: 직종별연간근태통계를 조회한다.			|
          //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT,				|
          //--------------------------------------------------------------------
          CDSet8260.Close;                                                          
          CDSet8260.SQL.Clear;                                                      
                                                                                    
          CDSet8260.Sql.Add( ' SELECT JOBTYPE_CD,POSRK_CD, ID, NM, ');              
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE01), 0) DTE01, ');                  
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE02), 0) DTE02, ');                  
{/////2008.12.08 월차 삭제 요청   이주희선생님////                                  
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE03), 0) DTE03, ');                  
/////2008.12.08 월차 삭제 요청   이주희선생님////}                                  
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE04), 0) DTE04, ');                  
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE05), 0) DTE05, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE06), 0) DTE06, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE07), 0) DTE07, ');                  
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE08), 0) DTE08, ');                  
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE09), 0) DTE09, ');                  
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE10), 0) DTE10, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE11), 0) DTE11, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE12, ');

          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE13), 0) DTE13, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE14), 0) DTE14, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE15), 0) DTE15, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE16), 0) DTE16  ');

          CDSet8260.Sql.Add( ' FROM (  SELECT A.*,JOBTYPE_CD,NM,B.POSRK_CD FROM  ');
          CDSet8260.Sql.Add( '   (SELECT A.ID	ID, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''01'' THEN 1 END), 0) DTE01, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''02'' THEN 1 END), 0) DTE02, ');
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''03'' THEN 1 END), 0) DTE03, ');
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''04'' THEN 1 END), 0) DTE04, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''05'' THEN 1 END), 0) DTE05, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''06'' THEN 1 END), 0) DTE06, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''07'' THEN 1 END), 0) DTE07, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''08'' THEN 1 END), 0) DTE08, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''09'' THEN 1 END), 0) DTE09, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''10'' THEN 1 END), 0) DTE10, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''11'' THEN 1 END), 0) DTE11, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''12'' THEN 1 END), 0) DTE12, ');

          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''18'' THEN 1 END), 0) DTE13, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''19'' THEN 1 END), 0) DTE14, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''20'' THEN 1 END), 0) DTE15, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''21'' THEN 1 END), 0) DTE16  ');

          CDSet8260.Sql.Add( '   FROM GAWRKSAT A,  GAWRKSDT C ');
          CDSet8260.Sql.Add( '   WHERE A.ID =  C.ID   '        );
          CDSet8260.Sql.Add( '   AND A.SDTE =  C.SDTE ');
          if DBLCBox099.Text <> '' then
            CDSet8260.Sql.Add( ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');

          CDSet8260.Sql.Add( ' AND (C.DTE >= ''' + Trim(DateToStr2(SDTE.Date)) + ''' AND C.DTE < ' + '''' + Trim(DateToStr2(EDTE.Date)) + ''') ');
          CDSet8260.Sql.Add( ' AND A.YN IN (''Y'', ''y'') ');
          CDSet8260.Sql.Add( ' GROUP BY A.ID ) A, GAINSAMT B');
          CDSet8260.Sql.Add( ' WHERE A.ID = B.ID ');
          CDSet8260.Sql.Add( '   AND RET_DTE IS NULL ');
          if DBLCBox005.Text <> '' then
            CDSet8260.Sql.Add( ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet8260.Sql.Add( ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet8260.Sql.Add( ' UNION ');
          CDSet8260.Sql.Add( '   SELECT ID, '  );
          CDSet8260.Sql.Add( '      0 DTE01, ' );
          CDSet8260.Sql.Add( '      0 DTE02, ' );
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet8260.Sql.Add( '      0 DTE03, ' );
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet8260.Sql.Add( '      0 DTE04, ' );
          CDSet8260.Sql.Add( '      0 DTE05, ' );
          CDSet8260.Sql.Add( '      0 DTE06, ' );
          CDSet8260.Sql.Add( '      0 DTE07, ' );
          CDSet8260.Sql.Add( '      0 DTE08, ' );
          CDSet8260.Sql.Add( '      0 DTE09, ' );
          CDSet8260.Sql.Add( '      0 DTE10, ' );
          CDSet8260.Sql.Add( '      0 DTE11, ' );
          CDSet8260.Sql.Add( '      0 DTE12, ' );

          CDSet8260.Sql.Add( '      0 DTE13, ' );
          CDSet8260.Sql.Add( '      0 DTE14, ' );
          CDSet8260.Sql.Add( '      0 DTE15, ' );
          CDSet8260.Sql.Add( '      0 DTE16, ' );

          CDSet8260.Sql.Add( '      JOBTYPE_CD,NM,POSRK_CD ');
          CDSet8260.Sql.Add( '   FROM GAINSAMT ');
          CDSet8260.Sql.Add( '   WHERE RET_DTE IS NULL ');
          if DBLCBox099.Text <> '' then
            CDSet8260.Sql.Add( ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
          if DBLCBox005.Text <> '' then
            CDSet8260.Sql.Add( ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet8260.Sql.Add( ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet8260.Sql.Add( ' ) A ');
          CDSet8260.Sql.Add( ' GROUP BY JOBTYPE_CD,POSRK_CD,ID, NM');
          CDSet8260.Sql.Add( ' ORDER BY JOBTYPE_CD,ID');
          Memo1.Text := CDSet8260.Sql.Text;
          CDSet8260.Open;

          if CDSet8260.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            CDSet8260.Active := False;
            Exit;
          end;

          //보고서
          GA8260R := TGA8260R.create(Application);

          //조회조건을 찍는다.
          strCondition := '조회조건 =';
          if (DBLCBox099.Text <> '' ) then
            strCondition := strCondition + ' 소속부서:'+ DBLCBox099.Text ;
          if (DBLCBox005.Text <> '' ) then
            strCondition := strCondition + ' 직종:'+ DBLCBox005.Text ;
          if (DBLCBox0507.Text <> '' ) then
            strCondition := strCondition + ' 직급:'+ DBLCBox0507.Text ;

          if  (DBLCBox099.Text = '' )  and (DBLCBox005.Text = '' ) and
              (DBLCBox0507.Text = '' ) then
             strCondition := strCondition + ' 전체';

          GA8260R.QRLabelYY.Caption := '조회 기간 : ' + InsertBar(DateToStr2(SDTE.Date)) + '부터 ' + InsertBar(DateToStr2(EDTE.Date)) + ' 까지 ';
          GA8260R.QRLabel_Condition.Caption := strCondition;

          //인쇄 또는 preview
          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8260R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8260R.QuickRep1.Print;

          GA8260R.Close;
       end;
     1 :  //직종별연간근태통계
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAWRKSDT8260R					|
          //	Description	: 직종별연간근태통계를 조회한다.			|
          //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT,				|                              
          //--------------------------------------------------------------------                   
          CDSet2.Close;                                                                            
          CDSet2.SQL.Clear;                                                                        
                                                                                                   
          CDSet2.Sql.Add( ' SELECT DEPT_CD, JOBTYPE_CD,POSRK_CD, ID, NM, ');                       
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE01), 0) DTE01, ');                                    
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE02), 0) DTE02, ');                                    
{/////2008.12.08 월차 삭제 요청   이주희선생님////                                                 
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE03), 0) DTE03, ');                                    
/////2008.12.08 월차 삭제 요청   이주희선생님////}                                                 
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE04), 0) DTE04, ');                                    
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE05), 0) DTE05, ');                                    
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE06), 0) DTE06, ');                                    
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE07), 0) DTE07, ');                                    
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE08), 0) DTE08, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE09), 0) DTE09, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE10), 0) DTE10, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE11), 0) DTE11, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE12, ');

          CDSet2.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE13, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE14, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE15, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE16  ');

          CDSet2.Sql.Add( ' FROM (  SELECT A.*,JOBTYPE_CD,NM,B.POSRK_CD POSRK_CD FROM  ');
          CDSet2.Sql.Add( '   (SELECT  A.DEPT_CD	DEPT_CD,  A.ID	ID, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''01'' THEN 1 END), 0) DTE01, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''02'' THEN 1 END), 0) DTE02, ');
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''03'' THEN 1 END), 0) DTE03, ');
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''04'' THEN 1 END), 0) DTE04, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''05'' THEN 1 END), 0) DTE05, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''06'' THEN 1 END), 0) DTE06, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''07'' THEN 1 END), 0) DTE07, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''08'' THEN 1 END), 0) DTE08, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''09'' THEN 1 END), 0) DTE09, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''10'' THEN 1 END), 0) DTE10, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''11'' THEN 1 END), 0) DTE11, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''12'' THEN 1 END), 0) DTE12, ');

          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''18'' THEN 1 END), 0) DTE13, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''19'' THEN 1 END), 0) DTE14, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''20'' THEN 1 END), 0) DTE15, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''21'' THEN 1 END), 0) DTE16  ');

          CDSet2.Sql.Add( '   FROM GAWRKSAT A,  GAWRKSDT C ');
          CDSet2.Sql.Add( '   WHERE A.ID =  C.ID   '        );
          CDSet2.Sql.Add( '   AND A.SDTE =  C.SDTE ');
          if DBLCBox099.Text <> '' then
            CDSet2.Sql.Add( ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');

          //CDSet2.Sql.Add( ' AND C.DTE LIKE ''' + SpinEditYY.Text + '%''' );
          CDSet2.Sql.Add( ' AND (C.DTE >= ''' + Trim(DateToStr2(SDTE.Date)) + ''' AND C.DTE < ' + '''' + Trim(DateToStr2(EDTE.Date)) + ''') ');
          CDSet2.Sql.Add( ' AND A.YN IN (''Y'', ''y'') ');
          CDSet2.Sql.Add( ' GROUP BY A.DEPT_CD,  A.ID ) A, GAINSAMT B');
          CDSet2.Sql.Add( ' WHERE A.ID = B.ID ');
          CDSet2.Sql.Add( '   AND RET_DTE IS NULL ');
          if DBLCBox005.Text <> '' then
            CDSet2.Sql.Add( ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet2.Sql.Add( ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet2.Sql.Add( ' UNION ');
          CDSet2.Sql.Add( '   SELECT DEPT_CD, ID, '  );
          CDSet2.Sql.Add( '      0 DTE01, ' );
          CDSet2.Sql.Add( '      0 DTE02, ' );
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet2.Sql.Add( '      0 DTE03, ' );
/////2008.12.08 월차 삭제 요청   이주희선생님///}
          CDSet2.Sql.Add( '      0 DTE04, ' );
          CDSet2.Sql.Add( '      0 DTE05, ' );
          CDSet2.Sql.Add( '      0 DTE06, ' );
          CDSet2.Sql.Add( '      0 DTE07, ' );
          CDSet2.Sql.Add( '      0 DTE08, ' );
          CDSet2.Sql.Add( '      0 DTE09, ' );
          CDSet2.Sql.Add( '      0 DTE10, ' );
          CDSet2.Sql.Add( '      0 DTE11, ' );
          CDSet2.Sql.Add( '      0 DTE12, ' );

          CDSet2.Sql.Add( '      0 DTE13, ' );
          CDSet2.Sql.Add( '      0 DTE14, ' );
          CDSet2.Sql.Add( '      0 DTE15, ' );
          CDSet2.Sql.Add( '      0 DTE16, ' );

          CDSet2.Sql.Add( '      JOBTYPE_CD,NM,POSRK_CD ');
          CDSet2.Sql.Add( '   FROM GAINSAMT ');
          CDSet2.Sql.Add( '   WHERE RET_DTE IS NULL ');
          if DBLCBox099.Text <> '' then
            CDSet2.Sql.Add( ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
          if DBLCBox005.Text <> '' then
            CDSet2.Sql.Add( ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet2.Sql.Add( ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet2.Sql.Add( ' ) A ');
          CDSet2.Sql.Add( ' GROUP BY DEPT_CD, POSRK_CD,JOBTYPE_CD,ID, NM ');
          CDSet2.Sql.Add( ' ORDER BY DEPT_CD,JOBTYPE_CD, ID');
          Memo1.Text := CDSet2.Sql.Text;
          CDSet2.Open;

          if CDSet2.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            CDSet2.Active := False;
            Exit;
          end;

          //보고서
          GA8261R := TGA8261R.create(Application);

          //조회조건을 찍는다.
          strCondition := '조회조건 =';
          if (DBLCBox099.Text <> '' ) then
            strCondition := strCondition + ' 소속부서:'+ DBLCBox099.Text ;
          if (DBLCBox005.Text <> '' ) then
            strCondition := strCondition + ' 직종:'+ DBLCBox005.Text ;
          if (DBLCBox0507.Text <> '' ) then
            strCondition := strCondition + ' 직급:'+ DBLCBox0507.Text ;

          if (DBLCBox099.Text = '' ) and (DBLCBox005.Text = '' )   and
             (DBLCBox0507.Text = '') then
             strCondition := strCondition + ' 전체';

          GA8261R.QRLabelYY.Caption := '조회 기간 : ' + InsertBar(DateToStr2(SDTE.Date)) + '부터 ' + InsertBar(DateToStr2(EDTE.Date)) + ' 까지 ';
          GA8261R.QRLabel_Condition.Caption := strCondition;

          //인쇄 또는 preview
          if (Sender as TBitBtn).Tag = 1 then
          begin
            Screen.Cursor := crDefault ;
            GA8261R.QuickRep1.preview;
          end
          else if (Sender as TBitBtn).Tag = 2 then
            GA8261R.QuickRep1.Print;

          GA8261R.Close;
       end;
     end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA5820S.bbt_closeClick(Sender: TObject);
begin
   GA5820S.Close;
   GA5820S.Free;
end;

procedure TGA5820S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA5820S := nil;
   Action := caFree;
end;

procedure TGA5820S.DBLCBox005Click(Sender: TObject);
var
   sKeyValue : String;
begin
   GADMCOS.CDSet0507.Active := False;
   //직종콤보에서 직종코드를 얻어온다.
   sKeyValue := DBLCBox005.KeyValue;
   //직종에 대한직급만 선택한다.
   GADMCOS.CDSet0507.Filter := 'JOBTYPE_CD = '''+sKeyValue+'''';   // 직급
   GADMCOS.CDSet0507.Filtered := True;
   GADMCOS.CDSet0507.Active := True;
end;

procedure TGA5820S.DBLCBox099KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox099.KeyValue := '';
end;

procedure TGA5820S.DBLCBox005KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox005.KeyValue := '';
end;

procedure TGA5820S.DBLCBox0507KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if Key = vk_delete then
     DBLCBox0507.KeyValue := '';
end;

procedure TGA5820S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end;

  if Length(Trim(cbb_Dept.Text)) = 0 then
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA5820S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];

      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA5820S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA5820S.CDSet8260CalcFields(DataSet: TDataSet);
begin
   CDSet8260Ca_SUM.Value := CDSet8260DTE01.Value + CDSet8260DTE02.Value
                          + CDSet8260DTE04.Value
                          + CDSet8260DTE05.Value + CDSet8260DTE06.Value
                          + CDSet8260DTE07.Value + CDSet8260DTE08.Value
                          + CDSet8260DTE09.Value + CDSet8260DTE10.Value
                          + CDSet8260DTE11.Value + CDSet8260DTE12.Value ;
end;

procedure TGA5820S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible = False then Memo1.Visible := True
    else Memo1.Visible := False;
  end;
end;

procedure TGA5820S.CDSet2CalcFields(DataSet: TDataSet);
begin
   CDSet2Ca_SUM.Value := CDSet2DTE01.Value + CDSet2DTE02.Value
                       + CDSet2DTE04.Value
                       + CDSet2DTE05.Value + CDSet2DTE06.Value
                       + CDSet2DTE07.Value + CDSet2DTE08.Value
                       + CDSet2DTE09.Value + CDSet2DTE10.Value
                       + CDSet2DTE11.Value + CDSet2DTE12.Value ;

end;

procedure TGA5820S.BitBtn1Click(Sender: TObject);
var
  strCondition, sString : string ;
begin
  Try
    Screen.Cursor := crHourGlass;

    //출력물인쇄
    case rg_1.ItemIndex of
    -1 :
       begin
          ShowMessage('출력물을 선택하십시오.');
          Exit;
       end;
     0 :  //직종별연간근태통계
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAWRKSDT8260R					|
          //	Description	: 직종별연간근태통계를 조회한다.			|
          //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT,				|
          //--------------------------------------------------------------------
          CDSet8260.Close;
          CDSet8260.SQL.Clear;

          CDSet8260.Sql.Add( ' SELECT JOBTYPE_CD,POSRK_CD, ID, NM, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE01), 0) DTE01, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE02), 0) DTE02, ');
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE03), 0) DTE03, ');
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE04), 0) DTE04, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE05), 0) DTE05, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE06), 0) DTE06, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE07), 0) DTE07, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE08), 0) DTE08, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE09), 0) DTE09, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE10), 0) DTE10, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE11), 0) DTE11, ');
          CDSet8260.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE12  ');
          CDSet8260.Sql.Add( ' FROM (  SELECT A.*,JOBTYPE_CD,NM,B.POSRK_CD FROM  ');
          CDSet8260.Sql.Add( '   (SELECT A.ID	ID, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''01'' THEN 1 END), 0) DTE01, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''02'' THEN 1 END), 0) DTE02, ');
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''03'' THEN 1 END), 0) DTE03, ');
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''04'' THEN 1 END), 0) DTE04, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''05'' THEN 1 END), 0) DTE05, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''06'' THEN 1 END), 0) DTE06, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''07'' THEN 1 END), 0) DTE07, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''08'' THEN 1 END), 0) DTE08, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''09'' THEN 1 END), 0) DTE09, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''10'' THEN 1 END), 0) DTE10, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''11'' THEN 1 END), 0) DTE11, ');
          CDSet8260.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''12'' THEN 1 END), 0) DTE12  ');
          CDSet8260.Sql.Add( '   FROM GAWRKSAT A,  GAWRKSDT C ');
          CDSet8260.Sql.Add( '   WHERE A.ID =  C.ID   '        );
          CDSet8260.Sql.Add( '   AND A.SDTE =  C.SDTE ');
          if DBLCBox099.Text <> '' then
            CDSet8260.Sql.Add( ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');

          CDSet8260.Sql.Add( ' AND (C.DTE >= ''' + Trim(DateToStr2(SDTE.Date)) + ''' AND C.DTE < ' + '''' + Trim(DateToStr2(EDTE.Date)) + ''') ');
          CDSet8260.Sql.Add( ' AND A.YN IN (''Y'', ''y'') ');
          CDSet8260.Sql.Add( ' GROUP BY A.ID ) A, GAINSAMT B');
          CDSet8260.Sql.Add( ' WHERE A.ID = B.ID ');
          CDSet8260.Sql.Add( '   AND RET_DTE IS NULL ');
          if DBLCBox005.Text <> '' then
            CDSet8260.Sql.Add( ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet8260.Sql.Add( ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet8260.Sql.Add( ' UNION ');
          CDSet8260.Sql.Add( '   SELECT ID, '  );
          CDSet8260.Sql.Add( '      0 DTE01, ' );
          CDSet8260.Sql.Add( '      0 DTE02, ' );
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet8260.Sql.Add( '      0 DTE03, ' );
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet8260.Sql.Add( '      0 DTE04, ' );
          CDSet8260.Sql.Add( '      0 DTE05, ' );
          CDSet8260.Sql.Add( '      0 DTE06, ' );
          CDSet8260.Sql.Add( '      0 DTE07, ' );
          CDSet8260.Sql.Add( '      0 DTE08, ' );
          CDSet8260.Sql.Add( '      0 DTE09, ' );
          CDSet8260.Sql.Add( '      0 DTE10, ' );
          CDSet8260.Sql.Add( '      0 DTE11, ' );
          CDSet8260.Sql.Add( '      0 DTE12, ' );
          CDSet8260.Sql.Add( '      JOBTYPE_CD,NM,POSRK_CD ');
          CDSet8260.Sql.Add( '   FROM GAINSAMT ');
          CDSet8260.Sql.Add( '   WHERE RET_DTE IS NULL ');
          if DBLCBox099.Text <> '' then
            CDSet8260.Sql.Add( ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
          if DBLCBox005.Text <> '' then
            CDSet8260.Sql.Add( ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet8260.Sql.Add( ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet8260.Sql.Add( ' ) A ');
          CDSet8260.Sql.Add( ' GROUP BY JOBTYPE_CD,POSRK_CD,ID, NM');
          CDSet8260.Sql.Add( ' ORDER BY JOBTYPE_CD,ID');
          Memo1.Text := CDSet8260.Sql.Text;
          CDSet8260.Open;


          if CDSet8260.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            CDSet8260.Active := False;
            Exit;
          end;
          CDSToExcel(CDSet8260);
       end;
     1 :  //직종별연간근태통계
       begin
          //--------------------------------------------------------------------
          //	RPC Name	: gaa_sel_GAWRKSDT8260R					|
          //	Description	: 직종별연간근태통계를 조회한다.			|
          //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT,				|
          //--------------------------------------------------------------------
          CDSet2.Close;
          CDSet2.SQL.Clear;

          CDSet2.Sql.Add( ' SELECT DEPT_CD, JOBTYPE_CD,POSRK_CD, ID, NM, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE01), 0) DTE01, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE02), 0) DTE02, ');
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE03), 0) DTE03, ');
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE04), 0) DTE04, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE05), 0) DTE05, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE06), 0) DTE06, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE07), 0) DTE07, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE08), 0) DTE08, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE09), 0) DTE09, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE10), 0) DTE10, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE11), 0) DTE11, ');
          CDSet2.Sql.Add( '    ISNULL(SUM(DTE12), 0) DTE12  ');
          CDSet2.Sql.Add( ' FROM (  SELECT A.*,JOBTYPE_CD,NM,B.POSRK_CD POSRK_CD FROM  ');
          CDSet2.Sql.Add( '   (SELECT  A.DEPT_CD	DEPT_CD,  A.ID	ID, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''01'' THEN 1 END), 0) DTE01, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''02'' THEN 1 END), 0) DTE02, ');
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''03'' THEN 1 END), 0) DTE03, ');
/////2008.12.08 월차 삭제 요청   이주희선생님////}
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''04'' THEN 1 END), 0) DTE04, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''05'' THEN 1 END), 0) DTE05, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''06'' THEN 1 END), 0) DTE06, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''07'' THEN 1 END), 0) DTE07, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''08'' THEN 1 END), 0) DTE08, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''09'' THEN 1 END), 0) DTE09, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''10'' THEN 1 END), 0) DTE10, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''11'' THEN 1 END), 0) DTE11, ');
          CDSet2.Sql.Add( '       ISNULL(SUM(CASE C.CLS_CD WHEN ''12'' THEN 1 END), 0) DTE12  ');
          CDSet2.Sql.Add( '   FROM GAWRKSAT A,  GAWRKSDT C ');
          CDSet2.Sql.Add( '   WHERE A.ID =  C.ID   '        );
          CDSet2.Sql.Add( '   AND A.SDTE =  C.SDTE ');
          if DBLCBox099.Text <> '' then
            CDSet2.Sql.Add( ' AND A.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');

          CDSet2.Sql.Add( ' AND (C.DTE >= ''' + Trim(DateToStr2(SDTE.Date)) + ''' AND C.DTE < ' + '''' + Trim(DateToStr2(EDTE.Date)) + ''') ');
          CDSet2.Sql.Add( ' AND A.YN IN (''Y'', ''y'') ');
          CDSet2.Sql.Add( ' GROUP BY A.DEPT_CD,  A.ID ) A, GAINSAMT B');
          CDSet2.Sql.Add( ' WHERE A.ID = B.ID ');
          CDSet2.Sql.Add( '   AND RET_DTE IS NULL ');
          if DBLCBox005.Text <> '' then
            CDSet2.Sql.Add( ' AND A.JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet2.Sql.Add( ' AND A.POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet2.Sql.Add( ' UNION ');
          CDSet2.Sql.Add( '   SELECT DEPT_CD, ID, '  );
          CDSet2.Sql.Add( '      0 DTE01, ' );
          CDSet2.Sql.Add( '      0 DTE02, ' );
{/////2008.12.08 월차 삭제 요청   이주희선생님////
          CDSet2.Sql.Add( '      0 DTE03, ' );
/////2008.12.08 월차 삭제 요청   이주희선생님///}
          CDSet2.Sql.Add( '      0 DTE04, ' );
          CDSet2.Sql.Add( '      0 DTE05, ' );
          CDSet2.Sql.Add( '      0 DTE06, ' );
          CDSet2.Sql.Add( '      0 DTE07, ' );
          CDSet2.Sql.Add( '      0 DTE08, ' );
          CDSet2.Sql.Add( '      0 DTE09, ' );
          CDSet2.Sql.Add( '      0 DTE10, ' );
          CDSet2.Sql.Add( '      0 DTE11, ' );
          CDSet2.Sql.Add( '      0 DTE12, ' );
          CDSet2.Sql.Add( '      JOBTYPE_CD,NM,POSRK_CD ');
          CDSet2.Sql.Add( '   FROM GAINSAMT ');
          CDSet2.Sql.Add( '   WHERE RET_DTE IS NULL ');
          if DBLCBox099.Text <> '' then
            CDSet2.Sql.Add( ' AND DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ');
          if DBLCBox005.Text <> '' then
            CDSet2.Sql.Add( ' AND JOBTYPE_CD = ''' + DBLCBox005.KeyValue + ''' ');
          if DBLCBox0507.Text <> '' then
            CDSet2.Sql.Add( ' AND POSRK_CD = ''' + DBLCBox0507.KeyValue + ''' ');

          CDSet2.Sql.Add( ' ) A ');
          CDSet2.Sql.Add( ' GROUP BY DEPT_CD, POSRK_CD,JOBTYPE_CD,ID, NM ');
          CDSet2.Sql.Add( ' ORDER BY DEPT_CD,JOBTYPE_CD, ID');
          Memo1.Text := CDSet2.Sql.Text;
          CDSet2.Open;


          if CDSet2.IsEmpty then
          begin
            ShowMessage('자료가 없습니다.');
            CDSet2.Active := False;
            Exit;
          end;
          CDSToExcel(CDSet2);
        end;
     end;

  finally
    Screen.Cursor := crDefault ;
  end;

end;


procedure TGA5820S.ExcelDown_Procedure(AQuery : TADOQuery);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if AQuery.IsEmpty then
    exit;

    CDSToExcel(AQuery);
end;


end.
