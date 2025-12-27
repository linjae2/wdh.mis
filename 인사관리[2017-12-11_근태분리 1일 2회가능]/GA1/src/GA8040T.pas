//------------------------------------------------------------------------------
// 프로그램명 : 정현원표 인쇄(GA8040S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA8040T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, DBCtrls, OleCtrls,
  Db, Grids, DBGrids, ADODB; //FPSpread_TLB, 

type
  TGA8040S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    Label2: TLabel;
    Bevel4: TBevel;
    dtp_Date: TDateTimePicker;
    me_Date: TMaskEdit;
    DS1: TDataSource;
    lb_Dept: TListBox;
    DS2: TDataSource;
    DataSource1: TDataSource;
    lb_JungWon: TListBox;
    Panel1: TPanel;
    rb1: TRadioButton;
    rb2: TRadioButton;
    rb3: TRadioButton;
    rb4: TRadioButton;
    me_Date1: TMaskEdit;
    dtp_Date1: TDateTimePicker;
    Label1: TLabel;
    me_Date2: TMaskEdit;
    dtp_Date2: TDateTimePicker;
    DS4: TDataSource;
    Edit1: TEdit;
    DS5: TDataSource;
    DS6: TDataSource;
    lb_Posrk: TListBox;
    Button1: TButton;
    DS7: TDataSource;
    pl_Wait: TPanel;
    Label6: TLabel;
    Animate1: TAnimate;
    CDSet1: TADOQuery;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1DEPT_NM: TStringField;
    CDSet1CAPA_CNT: TIntegerField;
    CDSet1IDCNT: TIntegerField;
    CDSet2: TADOQuery;
    CDSet2DEPT_CD: TStringField;
    CDSet2DEPT_NM: TStringField;
    CDSet2CAPA_CNT: TIntegerField;
    CDSet2IDCNT: TIntegerField;
    CDSet3: TADOQuery;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3POSRK_CD: TStringField;
    CDSet4: TADOQuery;
    CDSet4JOBTYPE_CD: TStringField;
    CDSet4POSRK_CD: TStringField;
    CDSet5: TADOQuery;
    CDSet6: TADOQuery;
    CDSet6JOBTYPE_CD: TStringField;
    CDSet6JOBTYPE_NM: TStringField;
    CDSet6POSRK_CD: TStringField;
    CDSet6POSRK_NM: TStringField;
    CDSet6DEPT_CD: TStringField;
    CDSet6DEPT_NM: TStringField;
    CDSet6CAPA_CNT: TIntegerField;
    CDSet6IDCNT: TIntegerField;
    CDSet7: TADOQuery;
    CDSet4CAPA_CNT: TBCDField;
    CDSet4CAPA_CNT1: TBCDField;
    CDSet3Lu_JOBTYPE_CD: TStringField;
    CDSet3Lu_POSRK_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet3TOTALIDCNT: TIntegerField;
    CDSet3TOTALCNT: TBCDField;
    CDSet3BONWONIDCNT: TIntegerField;
    CDSet3BONWONCNT: TBCDField;
    CDSet3BORAIDCNT: TIntegerField;
    CDSet3BORACNT: TBCDField;
    CDSet5TOTALCNT: TBCDField;
    CDSet5BONWONCNT: TBCDField;
    CDSet5BORACNT: TBCDField;
    CDSet4Lu_JOBTYPE_CD: TStringField;
    CDSet4Lu_POSRK_CD: TStringField;
    StatusBar1: TStatusBar;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure dtp_DateEnter(Sender: TObject);
    procedure dtp_DateCloseUp(Sender: TObject);
    procedure dtp_Date1CloseUp(Sender: TObject);
    procedure dtp_Date2CloseUp(Sender: TObject);
    procedure dtp_Date1Enter(Sender: TObject);
    procedure dtp_Date2Enter(Sender: TObject);
  private
    sBRANCHCD : array[1..9] of String;
    sBRANCHNM : array[1..9] of String;

    procedure SetText(Col,Row :Integer; Text : String);
    procedure SetText2(Col,Row :Integer; Text : String);
    procedure SetText3(Col,Row :Integer; Text : String);
    procedure BumunPrn;
    procedure Prn;
    procedure CmpPrn;
    procedure BumunPartPrn(sString : String;BranchIndex: Integer);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8040S: TGA8040S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGA8040S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA8040S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GA8040S := nil;
end;

procedure TGA8040S.FormCreate(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;
  dtp_Date.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  dtp_Date1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  dtp_Date2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  me_Date.Text := FormatDateTime('yyyyMMdd',dtp_Date.Date);
  me_Date1.Text := FormatDateTime('yyyyMMdd',dtp_Date.Date);
  me_Date2.Text := FormatDateTime('yyyyMMdd',dtp_Date.Date);

   sBRANCHCD[1] := 'CLS';
   sBRANCHCD[2] := 'DEH';
   sBRANCHCD[3] := 'CHH';
   sBRANCHCD[4] := 'ADS';
   sBRANCHCD[5] := 'HIS';
   sBRANCHCD[6] := 'NU';
   sBRANCHCD[7] := 'CRI';
   sBRANCHCD[8] := 'BOH';
   sBRANCHCD[9] := 'RTO';

   sBRANCHNM[1] := '진료부문정현원표';
   sBRANCHNM[2] := '치과진료부문정현원표';
   sBRANCHNM[3] := '소아진료부문정현원표';
   sBRANCHNM[4] := '행정처정현원표';
   sBRANCHNM[5] := '의료정보실정현원표';
   sBRANCHNM[6] := '간호부정현원표';
   sBRANCHNM[7] := '임상의학정현원표';
   sBRANCHNM[8] := '보라매정현원표';
   sBRANCHNM[9] := '교육연구부정현원표';
{
  vaSpread1.Col := -1;
  vaSpread1.Row:= -1;
  vaSpread1.FontName := '굴림체';
  vaSpread1.FontBold := False;
  //vaSpread1.FontSize := 9;
  vaSpread1.FontSize := 6;

  vaSpread1.Col := -1;
  vaSpread1.Row:= 1;
  vaSpread1.FontName := '굴림체';
  vaSpread1.FontBold := False;
  vaSpread1.FontSize := 6;

  vaSpread1.RowHeight[-1] := 7;

  vaSpread1.ColWidth[-1] := 2;
  vaSpread1.ColWidth[1] := 8;
  vaSpread1.ColWidth[2] := 8;

  vaSpread2.Col := -1;
  vaSpread2.Row:= -1;
  vaSpread2.FontName := '굴림체';
  vaSpread2.FontBold := False;
  vaSpread2.FontSize := 7;

  vaSpread2.Col := -1;
  vaSpread2.Row:= 1;
  vaSpread2.FontName := '굴림체';
  vaSpread2.FontBold := False;
  vaSpread2.FontSize := 8;

  vaSpread2.Row := 2;
  vaSpread2.Col := 1;
  vaSpread2.CellBorderType := 2;
  vaSpread2.CellBorderStyle := 6;
  vaSpread2.Action := 16;

  vaSpread3.ColWidth[-1] := 9;
  vaSpread3.ColWidth[1] := 14;
  vaSpread3.ColWidth[2] := 14;

  vaSpread3.Col := -1;
  vaSpread3.Row:= -1;
  vaSpread3.FontName := '굴림체';
  vaSpread3.FontBold := False;
  vaSpread3.FontSize := 7;

  vaSpread3.Col := -1;
  vaSpread3.Row:= 1;
  vaSpread3.FontName := '굴림체';
  vaSpread3.FontBold := False;
  vaSpread3.FontSize := 9;

  vaSpread3.ColWidth[-1] := 12;
  vaSpread3.ColWidth[1] := 14;
  vaSpread3.ColWidth[2] := 14;
}
end;

procedure TGA8040S.SetText(Col,Row :Integer; Text : String);
begin
  //vaSpread1.SetText(Col,Row,Text);
end;

procedure TGA8040S.SetText2(Col,Row :Integer; Text : String);
begin
  //vaSpread2.SetText(Col,Row,Text);
end;

procedure TGA8040S.SetText3(Col,Row :Integer; Text : String);
begin
  //vaSpread3.SetText(Col,Row,Text);
end;

procedure TGA8040S.bbt_printClick(Sender: TObject);
var
  i : Integer;
begin
  if rb3.Checked then
  begin
    if me_Date1.Text >= me_Date2.Text then
    begin
      ShowMessage('일자별정현원표의 조회조건이 틀렸습니다 !');
      Exit;
    end;
  end;

  if Messagedlg('인쇄하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  //vaSpread1.Visible := False;
  //vaSpread2.Visible := False;
  //vaSpread3.Visible := False;

  if rb1.Checked then
  begin
    ////vaSpread2.Visible := True;
    Prn;
  end
  else if rb2.Checked then
  begin
    ////vaSpread1.Visible := False;
    BumunPrn;
  end
  else if rb3.Checked then
  begin
    if me_Date1.Text >= me_Date2.Text then
    begin
      ShowMessage('조회조건이 틀렸습니다 !');
      Exit;
    end;
    ////vaSpread3.Visible := True;
    CmpPrn;
  end
  else if rb4.Checked then
  begin
    for i := 2 to 2 do
      BumunPartPrn('',i);
  end;
end;

procedure TGA8040S.Prn;
var
  Cnt,nJobRow,nDetailJung,nDetailHyun,nDetailTotJung : Integer;
  nDetailTotHyun,nTotalJung,nTotalHyun,nRowDept,nColDept,nRow,nCol : Integer;
  font1,font2,sText,sText1,sJobType,sPosrk : String;
  nBonTotJung,nBonTotHyun,nBorTotJung,nBorTotHyun,nBonWonJung,nBonWonHyun,nBorameJung,nBorameHyun : Integer;
  cl_Color : TColor;
  nPageCnt : Integer;
  sString : String;
begin
  try
    pl_Wait.Visible := True;
    Label6.Caption := '자료조회 중입니다...';
    sysDelay(1);

    //vaSpread2.Row := -1;
    //vaSpread2.Col := -1;
    //vaSpread2.action := 12;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GACAPACT8042					|
    //	Description	: 정원표를 구한다.				 	|
    //	Relational Table: GACAPADCT						|
    //--------------------------------------------------------------------------
    with CDSet3 do begin
      SQL.Clear;

      sString := ' SELECT '
               +'    A.JOBTYPE_CD            JOBTYPE_CD,   '
               +'    A.POSRK_CD              POSRK_CD,     '
               +'    ISNULL(A.TOTALIDCNT,0)  TOTALIDCNT,   '
               +'    ISNULL(A.TOTALCNT,0)    TOTALCNT,     '
               +'    ISNULL(B.BONWONIDCNT,0) BONWONIDCNT,  '
               +'    ISNULL(B.BONWONCNT,0)   BONWONCNT,    '
               +'    ISNULL(C.BORAIDCNT,0)   BORAIDCNT,    '
               +'    ISNULL(C.BORACNT,0) 	   BORACNT       '
               +' FROM                                     '
               +' (                                        '
               +'   SELECT B.JOBTYPE_CD,B.POSRK_CD,COUNT(A.ID) TOTALIDCNT, B.CAPA_CNT TOTALCNT '
               +'   FROM GAINSAMT A, '
               +'   (                '
               +'     SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, A.CAPA_CNT CAPA_CNT '
               +'     FROM '
               +'     (    '
               +'       SELECT A.JOBTYPE_CD, A.POSRK_CD '
               +'       FROM GACAPADT A '
               +'       WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'       UNION '
               +'       SELECT	A.JOBTYPE_CD, A.POSRK_CD '
               +'       FROM GAINSAMT A '
               +'       WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'       AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
               +'     ) B, '
               +'     (    '
               +'     SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, A.CAPA_CNT CAPA_CNT '
               +'     FROM GACAPADT A, '
               +'     ( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX '
               +'       FROM GACAPADT '
               +'       WHERE DTE <= ''' + me_Date.Text + ''' '
               +'       GROUP BY JOBTYPE_CD,POSRK_CD) B '
               +'     WHERE A.JOBTYPE_CD = B.JOBTYPE_CD '
               +'     AND	  A.POSRK_CD = B.POSRK_CD '
               +'     AND   A.DTE = B.DTEMAX '
               +'   ) A '
               +'     WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD '
               +'     AND	  A.POSRK_CD   =* B.POSRK_CD '
               +'   ) B, GACAPADT C '
               +'   WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD '
               +'   AND	  A.POSRK_CD   =* B.POSRK_CD '
               +'   AND	  B.JOBTYPE_CD *= C.JOBTYPE_CD '
               +'   AND	  B.POSRK_CD   *= C.POSRK_CD   '
               +'   AND	  (A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
               +'   GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT '
               +' ) A, '
               +' (    '
               +'   SELECT B.JOBTYPE_CD,B.POSRK_CD,COUNT(A.ID) BONWONIDCNT, B.CAPA_CNT BONWONCNT '
               +'   FROM GAINSAMT A, '
               +'   ( '
               +'     SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA_CNT CAPA_CNT '
               +'     FROM '
               +'     (    '
               +'       SELECT A.JOBTYPE_CD, A.POSRK_CD '
               +'       FROM GACAPACT A '
               +'       WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'       AND A.DEPT_CD <> ''BOH'' '
               +'       UNION '
               +'       SELECT	A.JOBTYPE_CD, A.POSRK_CD '
               +'       FROM GAINSAMT A '
               +'       WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'       AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
               +'     ) B, '
               +'     (SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT '
               +'      FROM GACAPACT A, '
               +'          ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX '
               +'            FROM GACAPACT '
               +'            WHERE DTE <= ''' + me_Date.Text + ''' '
               +'            GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) C '
               +'      WHERE A.JOBTYPE_CD = C.JOBTYPE_CD '
               +'      AND A.POSRK_CD = C.POSRK_CD '
               +'      AND A.DEPT_CD = C.DEPT_CD '
               +'      AND A.DTE = C.DTEMAX '
               +'      AND A.DEPT_CD <> ''BOH'' '
               +'        GROUP BY A.JOBTYPE_CD,A.POSRK_CD '
               +'     ) C '
               +'     WHERE C.JOBTYPE_CD =* B.JOBTYPE_CD '
               +'     AND   C.POSRK_CD   =* B.POSRK_CD '
               +'   ) B '
               +'   WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD '
               +'   AND	  A.POSRK_CD   =* B.POSRK_CD '
               +'   AND	  A.DEPT_CD  <> ''BOH'' '
               +'   AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
               +'   AND	A.IN_DTE <= ''' + me_Date.Text + ''' '
               +'   GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT '
               +' ) B, '
               +' (    '
               +'   SELECT B.JOBTYPE_CD,B.POSRK_CD,COUNT(A.ID) BORAIDCNT, B.CAPA_CNT BORACNT '
               +'   FROM GAINSAMT A, '
               +'   ( '
               +'     SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA_CNT CAPA_CNT '
               +'     FROM '
               +'     ( '
               +'       SELECT A.JOBTYPE_CD, A.POSRK_CD '
               +'       FROM GACAPACT A '
               +'     WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'       UNION '
               +'       SELECT	A.JOBTYPE_CD, A.POSRK_CD '
               +'       FROM GAINSAMT A '
               +'     WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'       AND A.DEPT_CD = ''BOH'' '
               +'       AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
               +'     ) B, '
               +'     (SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT '
               +'      FROM GACAPACT A, '
               +'          ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX '
               +'            FROM GACAPACT WHERE DTE <= ''' + me_Date.Text + ''' '
               +'            GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) C '
               +'      WHERE A.JOBTYPE_CD = C.JOBTYPE_CD '
               +'      AND A.POSRK_CD = C.POSRK_CD '
               +'      AND A.DEPT_CD = C.DEPT_CD '
               +'      AND A.DTE = C.DTEMAX '
               +'      AND A.DEPT_CD = ''BOH'' '
               +'      GROUP BY A.JOBTYPE_CD,A.POSRK_CD '
               +'     ) C '
               +'     WHERE C.JOBTYPE_CD =* B.JOBTYPE_CD '
               +'    AND   C.POSRK_CD   =* B.POSRK_CD '
               +'   ) B '
               +'   WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD '
               +'   AND	  A.POSRK_CD   =* B.POSRK_CD '
               +'   AND	  A.DEPT_CD = ''BOH'' '
               +'   AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
               +'   AND	A.IN_DTE <= ''' + me_Date.Text + ''' '
               +'   GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT '
               +' ) C '
               +' WHERE A.JOBTYPE_CD *= B.JOBTYPE_CD '
               +' AND	  A.POSRK_CD   *= B.POSRK_CD '
               +' AND	  A.JOBTYPE_CD *= C.JOBTYPE_CD '
               +' AND	  A.POSRK_CD   *= C.POSRK_CD';

      CDSet3.SQL.Text := sString;
      CDSet3.Open;

      nRow := 1;
      nCol := 5;

      nTotalJung := 0;
      nTotalHyun := 0;
      nDetailTotJung := 0;
      nDetailTotHyun := 0;
      nDetailJung := 0;
      nDetailHyun := 0;
      nRowDept := 0;
      nJobRow := 0;
      nPageCnt :=  0;
      nBonWonJung := 0;
      nBonWonHyun := 0;
      nBorameJung := 0;
      nBorameHyun := 0;
      nBonTotJung := 0;
      nBonTotHyun := 0;
      nBorTotJung := 0;
      nBorTotHyun := 0;
      nPageCnt := 83;

      cl_Color := clWhite;

      Cnt := 0;
      //vaSpread2.BackColorStyle := 1;
      While Not Eof do
      begin
        if (nRow = 1) or ((nRow mod nPageCnt) = 0) then
        begin
          //vaSpread2.Col := -1;
          //vaSpread2.Row:= nRow;
          //vaSpread2.FontName := '굴림체';
          //vaSpread2.FontBold := False;
          //vaSpread2.FontSize := 8;

          //vaSpread2.Col := 1;
          //vaSpread2.Row:= nRow;
          //vaSpread2.TypeHAlign := 2;
          //vaSpread2.Col := 8;
          //vaSpread2.Row:= nRow;
          //vaSpread2.TypeHAlign := 0;

          if nRow = 1 then
          begin
            SetText2(1,2,'총');
            SetText2(2,2,'계');
          end;

          SetText2(1,nRow,'구');
          SetText2(2,nRow,'분');
          SetText2(3,nRow,'합');
          SetText2(4,nRow,'계');

          SetText2(3,nRow,'총');
          SetText2(4,nRow,'계');

          SetText2(5,nRow,'본');
          SetText2(6,nRow,'원');

          SetText2(7,nRow,'보 ');
          SetText2(8,nRow,'라 매');

          //vaSpread2.Row := nRow;
          //vaSpread2.Col := 1;
          //vaSpread2.CellBorderType := 2;
          //vaSpread2.CellBorderStyle := 6;
          //vaSpread2.Action := 16;

          //vaSpread2.Row := nRow;
          //vaSpread2.Col := 3;
          //vaSpread2.CellBorderType := 2;
          //vaSpread2.CellBorderStyle := 6;
          //vaSpread2.Action := 16;

          //vaSpread2.Row := nRow;
          //vaSpread2.Col := 5;
          //vaSpread2.CellBorderType := 2;
          //vaSpread2.CellBorderStyle := 6;
          //vaSpread2.Action := 16;

          //vaSpread2.Row := nRow;
          //vaSpread2.Col := 7;
          //vaSpread2.CellBorderType := 2;
          //vaSpread2.CellBorderStyle := 6;
          //vaSpread2.Action := 16;

          if nRow = 1 then
            nRow := nRow+2
          else
          begin
            //if nPageCnt = 67 then
            //  Dec(nPageCnt);
            nRow := nRow+1;
          end;
        end;

        if sJobType <> FieldByName('Lu_JOBTYPE_CD').AsString then
        begin
          if Cnt = 0 then
          begin
            cl_Color := $00E6E6E6;
            Cnt := 1;
          end
          else
          begin
            //cl_Color := $00A2FFFF;
            cl_Color := clWhite;
            Cnt := 0;
          end;

          //vaSpread2.Row := nRow;
          //vaSpread2.Col := -1;
          //vaSpread2.BackColor := cl_Color;

          // 직종을 출력한다.
          SetText2(1,nRow,FieldByName('Lu_JOBTYPE_CD').AsString);
          SetText2(2,nRow,'소계');

          // 직종의 소계를 출력한다.
          if nJobRow <> 0 then
          begin
             if nDetailTotJung > 0 then
               SetText2(3,nJobRow,IntToStr(nDetailTotJung));
             if nDetailTotHyun > 0 then
               SetText2(4,nJobRow,IntToStr(nDetailTotHyun));
             nDetailTotJung := 0;
             nDetailTotHyun := 0;

             if (nBonWonJung>0) then
               SetText2(5,nJobRow,IntToStr(nBonWonJung));
             if (nBonWonHyun>0) then
               SetText2(6,nJobRow,IntToStr(nBonWonHyun));

             if (nBorameJung>0) then
               SetText2(7,nJobRow,IntToStr(nBorameJung));
             if (nBorameHyun>0) then
               SetText2(8,nJobRow,IntToStr(nBorameHyun));
             nBonWonJung := 0;
             nBonWonHyun := 0;
             nBorameJung := 0;
             nBorameHyun := 0;
          end;

          // 직급의 계를 출력한다.
          if nRowDept <> 0 then
          begin
             if nDetailJung > 0 then
               SetText2(3,nRowDept,IntToStr(nDetailJung));
             if nDetailHyun > 0 then
               SetText2(4,nRowDept,IntToStr(nDetailHyun));
             nDetailJung := 0;
             nDetailHyun := 0;
             nRowDept := 0;
          end;

          nJobRow := nRow;
          nRow := nRow+1;
          sJobType := FieldByName('Lu_JOBTYPE_CD').AsString;
        end;

        // 직급을 출력한다.
        if sPosrk <> FieldByName('Lu_POSRK_CD').AsString then
        begin
          // 새로운 부서를 출력한다..
          SetText2(2,nRow,FieldByName('Lu_POSRK_CD').AsString);

          // 직급의 계를 출력한다.
          if nRowDept <> 0 then
          begin
             if nDetailJung > 0 then
               SetText2(3,nRowDept,IntToStr(nDetailJung));
             if nDetailHyun > 0 then
               SetText2(4,nRowDept,IntToStr(nDetailHyun));
             nDetailJung := 0;
             nDetailHyun := 0;
          end;

          nRowDept := nRow;
          nRow := nRow+1;
        end;

        nColDept := 5;

        nBonWonJung := nBonWonJung+FieldByName('BONWONCNT').AsInteger;
        nBonWonHyun := nBonWonHyun+FieldByName('BONWONIDCNT').AsInteger;

        nBorameJung := nBorameJung+FieldByName('BORACNT').AsInteger;
        nBorameHyun := nBorameHyun+FieldByName('BORAIDCNT').AsInteger;

        if (FieldByName('BONWONCNT').AsInteger > 0) then
          SetText2(5,nRowDept,FieldByName('BONWONCNT').AsString);
        if (FieldByName('BONWONIDCNT').AsInteger > 0) then
          SetText2(6,nRowDept,FieldByName('BONWONIDCNT').AsString);

        if (FieldByName('BORACNT').AsInteger > 0) then
          SetText2(7,nRowDept,FieldByName('BORACNT').AsString);
        if (FieldByName('BORAIDCNT').AsInteger > 0) then
          SetText2(8,nRowDept,FieldByName('BORAIDCNT').AsString);

        // 직종을 출력한다.
        //vaSpread2.Row := nRowDept;
        //vaSpread2.Col := -1;
        //vaSpread2.BackColor := cl_Color;

        // 전체의 정원/현원
        nTotalJung := nTotalJung+FieldByName('TOTALCNT').AsInteger;
        nTotalHyun := nTotalHyun+FieldByName('TOTALIDCNT').AsInteger;

        // 직종총계의 정원/현원의 소계
        nDetailTotJung := nDetailTotJung+FieldByName('TOTALCNT').AsInteger;
        nDetailTotHyun := nDetailTotHyun+FieldByName('TOTALIDCNT').AsInteger;

        // 직급총계의 정원/현원
        nDetailJung := nDetailJung+FieldByName('TOTALCNT').AsInteger;
        nDetailHyun := nDetailHyun+FieldByName('TOTALIDCNT').AsInteger;

        nBonTotJung := nBonTotJung+FieldByName('BONWONCNT').AsInteger;
        nBonTotHyun := nBonTotHyun+FieldByName('BONWONIDCNT').AsInteger;

        nBorTotJung := nBorTotJung+FieldByName('BORACNT').AsInteger;
        nBorTotHyun := nBorTotHyun+FieldByName('BORAIDCNT').AsInteger;

  //      if (FieldByName('JOBTYPE_NM').AsString = '보건직') then
        begin
  //          ShowMessage('a');
        end;
        Next;
      end;

      // 마지막의 계를 출력한다.
      // 직종의 소계를 출력한다.
      if nJobRow <> 0 then
      begin
        if nDetailTotJung > 0 then
          SetText2(3,nJobRow,IntToStr(nDetailTotJung));
        if nDetailTotHyun > 0 then
          SetText2(4,nJobRow,IntToStr(nDetailTotHyun));
        nDetailTotJung := 0;
        nDetailTotHyun := 0;
      end;

      // 직종을 출력한다.
      //vaSpread2.Row := nRowDept-1;
      //vaSpread2.Col := -1;
      //vaSpread2.BackColor := cl_Color;

      // 직급의 계를 출력한다.
      if nRowDept <> 0 then
      begin
        if nDetailJung > 0 then
          SetText2(3,nRowDept,IntToStr(nDetailJung));
        if nDetailHyun > 0 then
          SetText2(4,nRowDept,IntToStr(nDetailHyun));
        nDetailJung := 0;
        nDetailHyun := 0;
      end;

      if (nBonWonJung>0) then
        SetText2(5,nJobRow,IntToStr(nBonWonJung));
      if (nBonWonHyun>0) then
        SetText2(6,nJobRow,IntToStr(nBonWonHyun));

      if (nBorameJung>0) then
        SetText2(7,nJobRow,IntToStr(nBorameJung));
      if (nBorameHyun>0) then
        SetText2(8,nJobRow,IntToStr(nBorameHyun));

      // 본원의 정원현원 총계를 출력한다.
      if (nBonTotJung>0) then
        SetText2(5,2,IntToStr(nBonTotJung));
      if (nBonTotHyun>0) then
        SetText2(6,2,IntToStr(nBonTotHyun));

      // 보라매병원의 정원현원 총계를 출력한다.
      if (nBorTotJung>0) then
        SetText2(7,2,IntToStr(nBorTotJung));
      if (nBorTotHyun>0) then
        SetText2(8,2,IntToStr(nBorTotHyun));

      //ShowMessage(FloatToStr(nTotalJung)+','+FloatToStr(nTotalHyun));
      // 총계를 출력한다.
      if nTotalJung > 0 then
        SetText2(3,2,IntToStr(nTotalJung));
      if nTotalHyun > 0 then
        SetText2(4,2,IntToStr(nTotalHyun));
   end;

    SetText2(1,nRowDept+1,'중앙화');

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GACAPACT8042_1				|
    //	Description	: 정현원표 중앙회를 구한다.				|
    //	Relational Table: GACAPADCT						|
    //--------------------------------------------------------------------------
    CDSet5.SQL.Clear;

    sString := ' SELECT '
              +'    ISNULL(A.TOTALCNT,  0)	TOTALCNT,  '
              +'    ISNULL(B.BONWONCNT, 0)	BONWONCNT, '
              +'    ISNULL(C.BORACNT,   0)	BORACNT    '
              +' FROM '
              +' ( '
              +'  SELECT B.JOBTYPE_CD,B.POSRK_CD,SUM(B.CAPA_CNT) TOTALCNT '
              +'  FROM '
              +'  ( '
              +'      SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, A.CAPA_CNT CAPA_CNT, C.DTEMAX '
              +'      FROM GACAPADT A, '
              +'      ( '
              +'        SELECT A.JOBTYPE_CD, A.POSRK_CD '
              +'        FROM GACAPADT A '
              +'        WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
              +'        UNION '
              +'        SELECT A.JOBTYPE_CD, A.POSRK_CD '
              +'        FROM GAINSAMT A '
              +'        WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
              +'        AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
              +'      ) B, '
              +'      ( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX FROM GACAPADT WHERE DTE <= ''' + me_Date.Text + ''' GROUP BY JOBTYPE_CD,POSRK_CD) C '
              +'      WHERE A.JOBTYPE_CD =* B.JOBTYPE_CD '
              +'      AND	  A.POSRK_CD   =* B.POSRK_CD '
              +'      AND   C.JOBTYPE_CD =* B.JOBTYPE_CD '
              +'      AND   C.POSRK_CD   =* B.POSRK_CD '
              +'  ) B, GACAPADT C '
              +'  WHERE B.JOBTYPE_CD *= C.JOBTYPE_CD '
              +'  AND	  B.POSRK_CD   *= C.POSRK_CD '
              +'  AND   B.DTEMAX     *= C.DTE '
              +'  GROUP BY B.JOBTYPE_CD,B.POSRK_CD '
              +' ) A, '
              +' ( '
              +'  SELECT B.JOBTYPE_CD,B.POSRK_CD, B.CAPA_CNT BONWONCNT '
              +'  FROM '
              +'  ( '
              +'      SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA_CNT CAPA_CNT '
              +'      FROM '
              +'      ( '
              +'        SELECT A.JOBTYPE_CD, A.POSRK_CD '
              +'        FROM GACAPACT A '
              +'        WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
              +'        AND A.DEPT_CD <> ''BOH'' '
              +'        UNION '
              +'        SELECT A.JOBTYPE_CD, A.POSRK_CD '
              +'        FROM GAINSAMT A '
              +'        WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
              +'        AND A.DEPT_CD <> ''BOH'' '
              +'        AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
              +'      ) B, '
              +'      (SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT '
              +'       FROM GACAPACT A, '
              +'           ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX FROM GACAPACT WHERE DTE <= ''' + me_Date.Text + ''' GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) C '
              +'       WHERE A.JOBTYPE_CD = C.JOBTYPE_CD '
              +'       AND A.POSRK_CD = C.POSRK_CD '
              +'       AND A.DEPT_CD = C.DEPT_CD '
              +'       AND A.DTE = C.DTEMAX '
              +'       AND A.DEPT_CD <> ''BOH'' '
              +'       GROUP BY A.JOBTYPE_CD,A.POSRK_CD '
              +'      ) C '
              +'      WHERE C.JOBTYPE_CD =* B.JOBTYPE_CD '
              +'      AND   C.POSRK_CD   =* B.POSRK_CD '
              +'  ) B '
              +'  GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT '
              +' ) B, '
              +' ( '
              +'  SELECT B.JOBTYPE_CD,B.POSRK_CD, B.CAPA_CNT BORACNT '
              +'  FROM '
              +'  ( '
              +'      SELECT B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD, C.CAPA_CNT CAPA_CNT '
              +'      FROM '
              +'      ( '
              +'          SELECT A.JOBTYPE_CD, A.POSRK_CD '
              +'          FROM GACAPACT A '
              +'          WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
              +'          AND A.DEPT_CD = ''BOH'' '
              +'          UNION '
              +'          SELECT A.JOBTYPE_CD, A.POSRK_CD '
              +'          FROM GAINSAMT A '
              +'          WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
              +'          AND A.DEPT_CD = ''BOH'' '
              +'          AND	(A.RET_DTE IS NULL OR DATALENGTH(A.RET_DTE)=0) '
              +'        ) B, '
              +'        (SELECT A.JOBTYPE_CD,A.POSRK_CD, SUM(A.CAPA_CNT) CAPA_CNT '
              +'         FROM GACAPACT A, '
              +'             ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX FROM GACAPACT WHERE DTE <= ''' + me_Date.Text + ''' GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) C '
              +'         WHERE A.JOBTYPE_CD = C.JOBTYPE_CD '
              +'         AND A.POSRK_CD = C.POSRK_CD '
              +'         AND A.DEPT_CD = C.DEPT_CD '
              +'         AND A.DTE = C.DTEMAX '
              +'         AND A.DEPT_CD = ''BOH'' '
              +'           GROUP BY A.JOBTYPE_CD,A.POSRK_CD '
              +'        ) C  '
              +'        WHERE C.JOBTYPE_CD *= B.JOBTYPE_CD '
              +'        AND   C.POSRK_CD   *= B.POSRK_CD '
              +'  ) B '
              +'  GROUP BY B.JOBTYPE_CD,B.POSRK_CD,B.CAPA_CNT '
              +' ) C '
              +' WHERE A.JOBTYPE_CD *= B.JOBTYPE_CD '
              +' AND	A.POSRK_CD   *= B.POSRK_CD '
              +' AND	A.JOBTYPE_CD *= C.JOBTYPE_CD '
              +' AND	A.POSRK_CD   *= C.POSRK_CD '
              +' AND ( A.TOTALCNT > 0 OR B.BONWONCNT > 0 OR C.BORACNT > 0 )';

    CDSet5.SQL.Text := sString;
    CDSet5.Open;

    nTotalJung := 0;
    nTotalHyun := 0;
    while not CDSet5.Eof do
    begin
//      if CDSet5.FieldByName('BONWONCNT').AsInteger > 0 then
      if CDSet5.FieldByName('TOTALCNT').AsInteger > CDSet5.FieldByName('BONWONCNT').AsInteger then
        nTotalJung := nTotalJung+(CDSet5.FieldByName('TOTALCNT').AsInteger - CDSet5.FieldByName('BONWONCNT').AsInteger);

      if CDSet5.FieldByName('TOTALCNT').AsInteger > CDSet5.FieldByName('BORACNT').AsInteger then
        nTotalHyun := nTotalHyun+(CDSet5.FieldByName('TOTALCNT').AsInteger - CDSet5.FieldByName('BORACNT').AsInteger);

      CDSet5.Next;
    end;

    if nTotalJung > 0 then
      SetText2(5,nRowDept+1,IntToStr(nTotalJung));

    if nTotalHyun > 0 then
      SetText2(7,nRowDept+1,IntToStr(nTotalHyun));

    if (nTotalHyun > 0) or (nTotalJung > 0) then
      SetText2(3,nRowDept+1,IntToStr(nTotalHyun+nTotalJung));

    pl_Wait.Visible := False;
    if not (CDSet3.IsEmpty) then
    begin
      //vaSpread2.PrintColor := True;
      //vaSpread2.PrintMarginLeft := 70;
      //vaSpread2.PrintAbortMsg := '...잠시만 기다리십시오 !!';
      font1 := '/n/c/fn"굴림체"/fz"14"/fb1 /fi0 /fu1/fk0 /fs1'+
               '정 현 원 표'+'/n/r/fn"굴림체"/fz"10"/fu0/fb0기준일자 : '+InsertBar(me_Date.Text)+'/n';
      //vaSpread2.PrintHeader := font1;

      font2 := '/n/c/fn"굴림체"/fz"10"/fb1 /fi0 /fu0/fk0 /fs1';
      //vaSpread2.PrintFooter := font2+'서울대학교치과병원        ';

      //vaSpread2.Action := 13;
    end
    else
    begin
      pl_Wait.Visible := False;
      ShowMessage('출력할 내용이 없습니다 !');
    end;
  finally
    pl_Wait.Visible := False;
  end;
end;

procedure TGA8040S.BumunPrn;
var
  i,nArrIndex,nJobRow,nDetailJung,nDetailHyun,nDetailTotJung,nDetailTotHyun,nTotalJung,nTotalHyun,nRowDept,nColDept,nRow,nCol : Integer;
  font1,font2,sText,sText1,sJobType,sPosrk : String;
  aPartSum,aPartSum1 : array[0..200] of Integer;
  aPosrkIdx : array[0..10] of Integer;
  aPosrkSum : array[0..1,0..10] of Integer;
  Cnt,nIndex : Integer;
  cl_Color : TColor;
  aDepartSum : array[0..1,0..50] of Integer;
  sString : String;
begin
  try
    pl_Wait.Visible := True;
    Label6.Caption := '자료조회 중입니다...';
    sysDelay(1);
    for i := 0 to 200 do
    begin
      aPartSum[i] := 0;
      aPartSum1[i] := 0;
    end;

    for i := 0 to 50 do
    begin
      aDepartSum[0,i] := 0;
      aDepartSum[1,i] := 0;
    end;

    for i := 0 to 10 do
    begin
      aPosrkSum[0,i] := 0;
      aPosrkSum[1,i] := 0;
    end;

    lb_Dept.Clear;
    lb_JungWon.Clear;
    lb_POSRK.Clear;
    //vaSpread1.Row := -1;
    //vaSpread1.Col := -1;
    //vaSpread1.action := 12;

    sString := '';
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GACAPACT8040					|
    //	Description	: 직종,직급,부서별 정원표 조회한다.			|
    //	Relational Table: GACAPADCT						|
    //--------------------------------------------------------------------------
    With CDSet1 do
    begin
      Close;
      SQL.Clear;
      sString := 'SELECT '
                +'   A.JOBTYPE_CD        JOBTYPE_CD,  '
                +'   A.POSRK_CD          POSRK_CD,    '
                +'   A.DEPT_CD           DEPT_CD,     '
                +'   D.DEPT_NM           DEPT_NM,     '
                +'   ISNULL(A.CAPA_CNT,0)   CAPA_CNT, '
                +'   ISNULL(A.IDCNT,0)      IDCNT     '
               +' FROM '
               +' (    '
               +'    SELECT '
               +'       C.JOBTYPE_CD 	 JOBTYPE_CD, '
               +'       C.POSRK_CD 		 POSRK_CD,   '
               +'       D.BUMUN_1_LEVEL  DEPT_CD,  '
               +'       SUM(A.CAPA_CNT)  CAPA_CNT, '
               +'       SUM(B.IDCNT)	 	 IDCNT     '
               +' FROM '
               +' ( '
               +'    SELECT '
               +'       A.JOBTYPE_CD JOBTYPE_CD, '
               +'       A.POSRK_CD POSRK_CD, '
               +'       A.DEPT_CD DEPT_CD, '
               +'       A.CAPA_CNT CAPA_CNT '
               +'    FROM GACAPACT A, '
               +'         (SELECT F.JOBTYPE_CD,F.POSRK_CD,F.DEPT_CD,F.CAPA_CNT CAPASUM FROM GACAPACT F, '
               +'            ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX FROM GACAPACT WHERE DTE <= ''' + me_Date.Text + ''' GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) G '
               +'              WHERE F.JOBTYPE_CD = G.JOBTYPE_CD '
               +'              AND F.POSRK_CD = G.POSRK_CD '
               +'              AND F.DEPT_CD = G.DEPT_CD '
               +'              AND F.DTE = G.DTEMAX '
               +'       ) B '
               +'    WHERE A.JOBTYPE_CD = B.JOBTYPE_CD '
               +'    AND	  A.POSRK_CD = B.POSRK_CD '
               +'    AND	  A.DEPT_CD = B.DEPT_CD '
               +' ) A, '
               +' ( '
               +'    SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,COUNT(ID) IDCNT '
               +'    FROM GAINSAMT '
               +'    WHERE JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'    AND (RET_DTE IS NULL OR DATALENGTH(RET_DTE)=0) '
               +'    AND IN_DTE <= ''' + me_Date.Text + ''' '
               +'    GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD '
               +' ) B, '
               +' ( '
               +'    SELECT A.JOBTYPE_CD,A.POSRK_CD,A.DEPT_CD '
               +'    FROM '
               +'    (    '
               +'      SELECT A.JOBTYPE_CD, A.POSRK_CD, A.DEPT_CD '
               +'      FROM GACAPACT A '
               +'      WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'      UNION '
               +'      SELECT A.JOBTYPE_CD, A.POSRK_CD, A.DEPT_CD '
               +'      FROM GAINSAMT A '
               +'        WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
               +'    ) A, '
               +'    ( '
               +'      SELECT DEPT_CD DEPT_CD '
               +'      FROM CCDEPART '
               +'      WHERE DEPT_CD IN (  SELECT DEPT_CD FROM CCDEPART '
               +'                            START WITH DEPT_LEVEL = 0 AND DEPT_CD NOT IN (''HT21C'',''BOH'',''OTHER'',''OSV'',''OLDCD'') '
               +'                            CONNECT BY PRIOR DEPT_CD = SUP_DEPT_CD '
               +'                        ) '
               +'      ) B '
               +'    WHERE A.DEPT_CD = B.DEPT_CD '
               +' ) C, '
               +' (    '
               +'    SELECT B.DEPT_CD DEPT_CD,A.DEPT_CD BUMUN_1_LEVEL '
               +'    FROM CCDEPART A, '
               +'    ( '
               +'      SELECT A.DEPT_CD, ROOT_GROUP '
               +'        FROM  CCDEPART A '
               +'        WHERE DEPT_CD IN (  SELECT DEPT_CD FROM CCDEPART '
               +'                            START WITH DEPT_LEVEL = 0 AND DEPT_CD NOT IN (''HT21C'',''BOH'',''OTHER'',''OSV'',''OLDCD'') '
               +'                              CONNECT BY PRIOR DEPT_CD = SUP_DEPT_CD '
               +'                         ) '
               +'    ) B '
               +'    WHERE A.DEPT_CD IN (  SELECT DEPT_CD FROM CCDEPART '
               +'                          START WITH DEPT_CD = B.DEPT_CD '
               +'                          CONNECT BY PRIOR SUP_DEPT_CD = DEPT_CD '
               +'                       ) '
               +'    AND A.DEPT_LEVEL = 0 '
               +' ) D '
               +' WHERE C.JOBTYPE_CD *= A.JOBTYPE_CD '
               +' AND C.POSRK_CD     *= A.POSRK_CD '
               +' AND	C.DEPT_CD      *= A.DEPT_CD '
               +' AND	C.JOBTYPE_CD   *= B.JOBTYPE_CD '
               +' AND	C.POSRK_CD     *= B.POSRK_CD '
               +' AND	C.DEPT_CD      *= B.DEPT_CD '
               +' AND	C.DEPT_CD       = D.DEPT_CD '
               +' AND	(A.CAPA_CNT > 0 OR B.IDCNT > 0) '
               +' GROUP BY C.JOBTYPE_CD, C.POSRK_CD, D.BUMUN_1_LEVEL '
               +' ) A, CCDEPART D '
               +' WHERE A.DEPT_CD = D.DEPT_CD '
               +' ORDER BY D.SERIALNO';

      SQL.Text := sString;
      Open;

      nRow := 3;
      nCol := 5;

      nTotalJung := 0;
      nTotalHyun := 0;
      nDetailTotJung := 0;
      nDetailTotHyun := 0;
      nDetailJung := 0;
      nDetailHyun := 0;
      nRowDept := 0;
      nJobRow := 0;
      nArrIndex := 0;

      SetText(1,1,'구');
      SetText(2,1,'분');
      SetText(3,1,'합');
      SetText(4,1,'계');

      SetText(1,2,'총');
      SetText(2,2,'계');

      sJobType := '';

      //vaSpread1.Row := 1;
      //vaSpread1.Col := 1;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      //vaSpread1.Row := 1;
      //vaSpread1.Col := 3;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      //vaSpread1.Row := 2;
      //vaSpread1.Col := 1;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      Cnt := 0;
      //nPageCnt := 91;

      //vaSpread1.BackColorStyle := 1;
      While Not Eof do
      begin
{        if (nRow mod nPageCnt) = 0 then
        begin
          SetText2(1,nRow,'구');
          SetText2(2,nRow,'분');
          SetText2(3,nRow,'합');
          SetText2(4,nRow,'계');

          SetText2(3,nRow,'총');
          SetText2(4,nRow,'계');

          //vaSpread1.Row := nRow;
          //vaSpread1.Col := 1;
          //vaSpread1.CellBorderType := 2;
          //vaSpread1.CellBorderStyle := 6;
          //vaSpread1.Action := 16;

          //vaSpread1.Row := nRow;
          //vaSpread1.Col := 3;
          //vaSpread1.CellBorderType := 2;
          //vaSpread1.CellBorderStyle := 6;
          //vaSpread1.Action := 16;

          //vaSpread1.Row := nRow+1;
          //vaSpread1.Col := 1;
          //vaSpread1.CellBorderType := 2;
          //vaSpread1.CellBorderStyle := 6;
          //vaSpread1.Action := 16;

          if nRow = 1 then
            nRow := nRow+2
          else
          begin
            if nPageCnt = 67 then
            Dec(nPageCnt);
            nRow := nRow+1;
          end;
        end;
}
        // 새로운 부서를 출력한다..
        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) < 0 then
        begin
          lb_Dept.Items.Add(FieldByName('DEPT_NM').AsString);
          sText := FieldByName('DEPT_NM').AsString;

          //vaSpread1.Row := 1;
          //vaSpread1.Col := nCol;
          //vaSpread1.CellBorderType := 2;
          //vaSpread1.CellBorderStyle := 6;
          //vaSpread1.Action := 16;

          if Length(sText) > 4 then
          begin
            sText1 := Copy(sText,1,4);
            SetText(nCol,1,sText1);
            sText1 := Copy(sText,5,Length(sText));
            SetText(nCol+1,1,sText1);
          end
          else
          begin
            SetText(nCol,1,sText);
          end;
          {
          if Length(sText) > 8 then
          begin
            sText1 := Copy(sText,1,8);
            SetText(nCol,1,sText1);
            sText1 := Copy(sText,9,Length(sText));
            SetText(nCol+1,1,sText1);
          end
          else
          begin
            SetText(nCol,1,sText);
          end;
          }
          nCol := nCol+2;
        end;

        // 직종을 출력한다.
        if sJobType <> FieldByName('Lu_JOBTYPE_CD').AsString then
        begin
          if Cnt = 0 then
          begin
            cl_Color := $00E6E6E6;
            Cnt := 1;
          end
          else
          begin
            //cl_Color := $00A2FFFF;
            cl_Color := clWhite;
            Cnt := 0;
          end;

          //vaSpread1.Row := nRow;
          //vaSpread1.Col := -1;
          //vaSpread1.BackColor := cl_Color;

          SetText(1,nRow,FieldByName('Lu_JOBTYPE_CD').AsString);
          SetText(2,nRow,'소계');

          // 직종의 소계를 출력한다.
          if nJobRow <> 0 then
          begin
             // 부서부문 소계를 출력한다.
             for i := 0 to lb_Dept.Items.Count-1 do
             begin
               nArrIndex := i*2+5;
               if (aPartSum[i]>0) then
                 SetText(nArrIndex,nJobRow,IntToStr(aPartSum[i]));
               if (aPartSum1[i]>0) then
                 SetText(nArrIndex+1,nJobRow,IntToStr(aPartSum1[i]));
             end;

             for i := 0 to lb_Dept.Items.Count-1 do
             begin
               aPartSum[i] := 0;
               aPartSum1[i] := 0;
             end;
             nDetailTotJung := 0;
             nDetailTotHyun := 0;
             // 직급들의 소계를 출력한다.
             for i := 0 to lb_Posrk.Items.Count-1 do
             begin
               nIndex := aPosrkIdx[i];
               nDetailTotJung := nDetailTotJung+aPosrkSum[0,i];
               nDetailTotHyun := nDetailTotHyun+aPosrkSum[1,i];
               if aPosrkSum[0,i] > 0 then
                 SetText(3,nIndex,IntToStr(aPosrkSum[0,i]));
               if aPosrkSum[1,i] > 0 then
                 SetText(4,nIndex,IntToStr(aPosrkSum[1,i]));
             end;

             if nDetailTotJung > 0 then
               SetText(3,nJobRow,IntToStr(nDetailTotJung));
             if nDetailTotHyun> 0 then
               SetText(4,nJobRow,IntToStr(nDetailTotHyun));
             nDetailTotJung := 0;
             nDetailTotHyun := 0;

             for i := 0 to 10 do
             begin
               aPosrkSum[0,i] := 0;
               aPosrkSum[1,i] := 0;
             end;

             lb_Posrk.Clear;
             sPosrk := '';
          end;

          // 직급의 계를 출력한다.
          if nRowDept <> 0 then
          begin
             if nDetailJung > 0 then
               SetText(3,nRowDept,IntToStr(nDetailJung));
             if nDetailHyun> 0 then
               SetText(4,nRowDept,IntToStr(nDetailHyun));
             nDetailJung := 0;
             nDetailHyun := 0;
             nRowDept := 0;
          end;

          nJobRow := nRow;
          nRow := nRow+1;
          sJobType := FieldByName('Lu_JOBTYPE_CD').AsString;
          lb_POSRK.Clear;
          sPosrk := '';
        end;

        // 직급을 출력한다.
        if lb_POSRK.Items.IndexOf(FieldByName('Lu_POSRK_CD').AsString) < 0 then
        begin
          if sPosrk <> FieldByName('Lu_POSRK_CD').AsString then
          begin
            SetText(2,nRow,FieldByName('Lu_POSRK_CD').AsString);

            // 직급의 계를 출력한다.
            if nRowDept <> 0 then
            begin
              if nDetailJung > 0 then
                SetText(3,nRowDept,IntToStr(nDetailJung));
              if nDetailHyun> 0 then
                SetText(4,nRowDept,IntToStr(nDetailHyun));
              nDetailJung := 0;
              nDetailHyun := 0;
           end;

           sPosrk := FieldByName('Lu_POSRK_CD').AsString;
           nRowDept := nRow;
           nRow := nRow+1;

           lb_POSRK.Items.Add(FieldByName('Lu_POSRK_CD').AsString);
           aPosrkIdx[lb_POSRK.Items.Count-1] := nRowDept;
           nIndex := lb_POSRK.Items.Count-1;
         end;
        end
        else
        begin
          nRowDept := aPosrkIdx[lb_POSRK.Items.IndexOf(FieldByName('Lu_POSRK_CD').AsString)];
          nIndex := lb_POSRK.Items.IndexOf(FieldByName('Lu_POSRK_CD').AsString);
        end;

        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) >= 0 then
        begin
          nColDept := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString)*2+5;

          nArrIndex := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString);
          aPartSum[nArrIndex] := aPartSum[nArrIndex]+FieldByName('CAPA_CNT').AsInteger;
          aPartSum1[nArrIndex] := aPartSum1[nArrIndex]+FieldByName('IDCNT').AsInteger;

          //vaSpread1.Row := nRowDept;
          //vaSpread1.Col := -1;
          //vaSpread1.BackColor := cl_Color;

          if FieldByName('CAPA_CNT').AsString <> '0' then
            SetText(nColDept,nRowDept,FieldByName('CAPA_CNT').AsString);
          if FieldByName('IDCNT').AsString <> '0' then
            SetText(nColDept+1,nRowDept,FieldByName('IDCNT').AsString);
        end;
        nArrIndex := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString);
        // 전체의 정원/현원
        nTotalJung := nTotalJung+FieldByName('CAPA_CNT').AsInteger;
        nTotalHyun := nTotalHyun+FieldByName('IDCNT').AsInteger;

        aPosrkSum[0,nIndex] := aPosrkSum[0,nIndex]+FieldByName('CAPA_CNT').AsInteger;
        aPosrkSum[1,nIndex] := aPosrkSum[1,nIndex]+FieldByName('IDCNT').AsInteger;
        aDepartSum[0,nArrIndex] := aDepartSum[0,nArrIndex]+FieldByName('CAPA_CNT').AsInteger;
        aDepartSum[1,nArrIndex] := aDepartSum[1,nArrIndex]+FieldByName('IDCNT').AsInteger;

        // 직종의 정원/현원의 소계
        //nDetailTotJung := nDetailTotJung+FieldByName('CAPA_CNT').AsInteger;
        //nDetailTotHyun := nDetailTotHyun+FieldByName('IDCNT').AsInteger;

        // 직급의 정원/현원
        nDetailJung := nDetailJung+FieldByName('CAPA_CNT').AsInteger;
        nDetailHyun := nDetailHyun+FieldByName('IDCNT').AsInteger;
        Next;
      end;

      // 마지막의 계를 출력한다.
      // 직종의 소계를 출력한다.
      if nJobRow <> 0 then
      begin
        // 직급들의 소계를 출력한다.
        for i := 0 to lb_Posrk.Items.Count-1 do
        begin
          nIndex := aPosrkIdx[i];
          nDetailTotJung := nDetailTotJung+aPosrkSum[0,i];
          nDetailTotHyun := nDetailTotHyun+aPosrkSum[1,i];
          if aPosrkSum[0,i] > 0 then
            SetText(3,nIndex,IntToStr(aPosrkSum[0,i]));
          if aPosrkSum[1,i] > 0 then
            SetText(4,nIndex,IntToStr(aPosrkSum[1,i]));

          if nDetailTotJung > 0 then
            SetText(3,nJobRow,IntToStr(nDetailTotJung));
          if nDetailTotHyun> 0 then
            SetText(4,nJobRow,IntToStr(nDetailTotHyun));
        end;
        //if nDetailTotJung > 0 then
        //  SetText(3,nJobRow,IntToStr(nDetailTotJung));
        //if nDetailTotHyun > 0 then
        //  SetText(4,nJobRow,IntToStr(nDetailTotHyun));

        nDetailTotJung := 0;
        nDetailTotHyun := 0;
      end;

      // 직급의 계를 출력한다.
      if nRowDept <> 0 then
      begin
        if nDetailJung > 0 then
          SetText(3,nRowDept,IntToStr(nDetailJung));
        if nDetailHyun > 0 then
          SetText(4,nRowDept,IntToStr(nDetailHyun));
        nDetailJung := 0;
        nDetailHyun := 0;
        nRowDept := 0;
      end;

      for i := 0 to lb_Dept.Items.Count-1 do
      begin
        nArrIndex := i*2+5;
        if (aPartSum[i]>0) then
          SetText(nArrIndex,nJobRow,IntToStr(aPartSum[i]));
        if (aPartSum1[i]>0) then
          SetText(nArrIndex+1,nJobRow,IntToStr(aPartSum1[i]));
      end;

      // 총계를 출력한다.
      if nTotalJung > 0 then
        SetText(3,2,IntToStr(nTotalJung));
      if nTotalHyun > 0 then
        SetText(4,2,IntToStr(nTotalHyun));
    end;

    for i := 0 to lb_Dept.Items.Count-1 do
    begin
      nArrIndex := i*2+5;
      if (aDepartSum[0,i]>0) then
        SetText(nArrIndex,2,IntToStr(aDepartSum[0,i]));
      if (aDepartSum[1,i]>0) then
        SetText(nArrIndex+1,2,IntToStr(aDepartSum[1,i]));
    end;

{
    With CDSet2 do
    begin
      Active := True;
      While Not Eof do
      begin
        // 부서별 총계를 출력한다.
        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) >= 0 then
        begin
          nColDept := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString)*2+5;
          SetText(nColDept,2,FieldByName('CAPA_CNT').AsString);
          SetText(nColDept+1,2,FieldByName('IDCNT').AsString);
        end;

        Next;
      end;
    end;
}
    pl_Wait.Visible := False;
    //if not (CDSet1.IsEmpty) and not (CDSet2.IsEmpty) then
    if not (CDSet1.IsEmpty) then
    begin
      //vaSpread1.PrintColor := True;
      //vaSpread1.PrintAbortMsg := '...잠시만 기다리십시오 !!';
      font1 := '/n/c/fn"굴림체"/fz"14"/fb1 /fi0 /fu1/fk0 /fs1'+
               '부문별정현원표'+'/n/r/fn"굴림체"/fz"10"기준일자 : '+InsertBar(me_Date.Text)+'/n';
      //vaSpread1.PrintHeader := font1;

      font2 := '/n/c/fn"굴림체"/fz"10"/fb1 /fi0 /fu0/fk0 /fs1';
      //vaSpread1.PrintFooter := font2+'서울대학교치과병원';

      //vaSpread1.Action := 13;
    end
    else
    begin
      pl_Wait.Visible := False;
      ShowMessage('출력할 내용이 없습니다 !');
    end;
  finally
    pl_Wait.Visible := False;
  end;
end;
{
procedure TGA8040S.BumunPrn;
var
  i,nArrIndex,nJobRow,nDetailJung,nDetailHyun,nDetailTotJung,nDetailTotHyun,nTotalJung,nTotalHyun,nRowDept,nColDept,nRow,nCol : Integer;
  font1,font2,sText,sText1,sJobType,sPosrk : String;
  aPartSum,aPartSum1 : array[0..200] of Integer;
begin
  try
    pl_Wait.Visible := True;
    Label6.Caption := '자료조회 중입니다...';
    sysDelay(1);

    //vaSpread1.Row := -1;
    //vaSpread1.Col := -1;
    //vaSpread1.action := 12;

    for i := 0 to 200 do
    begin
      aPartSum[i] := 0;
      aPartSum1[i] := 0;
    end;

    With CDSet1 do
    begin
      Active := True;
      nRow := 3;
      nCol := 5;

      nTotalJung := 0;
      nTotalHyun := 0;
      nDetailTotJung := 0;
      nDetailTotHyun := 0;
      nDetailJung := 0;
      nDetailHyun := 0;
      nRowDept := 0;
      nJobRow := 0;
      nArrIndex := 0;

      SetText(1,1,'구');
      SetText(2,1,'분');
      SetText(3,1,'합');
      SetText(4,1,'계');

      SetText(1,2,'총');
      SetText(2,2,'계');

      sJobType := '';

      //vaSpread1.Row := 1;
      //vaSpread1.Col := 1;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      //vaSpread1.Row := 1;
      //vaSpread1.Col := 3;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      //vaSpread1.Row := 2;
      //vaSpread1.Col := 1;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      While Not Eof do
      begin
        // 새로운 부서를 출력한다..
        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) < 0 then
        begin
          lb_Dept.Items.Add(FieldByName('DEPT_NM').AsString);
          sText := FieldByName('DEPT_NM').AsString;

          //vaSpread1.Row := 1;
          //vaSpread1.Col := nCol;
          //vaSpread1.CellBorderType := 2;
          //vaSpread1.CellBorderStyle := 6;
          //vaSpread1.Action := 16;

          if Length(sText) > 8 then
          begin
            sText1 := Copy(sText,1,8);
            SetText(nCol,1,sText1);
            sText1 := Copy(sText,9,Length(sText));
            SetText(nCol+1,1,sText1);
          end
          else
          begin
            SetText(nCol,1,sText);
          end;

          nCol := nCol+2;
        end;

        // 직종을 출력한다.
        if sJobType <> FieldByName('CODNAME').AsString then
        begin
          SetText(1,nRow,FieldByName('CODNAME').AsString);
          SetText(2,nRow,'소계');

          // 직종의 소계를 출력한다.
          if nJobRow <> 0 then
          begin
             SetText(3,nJobRow,IntToStr(nDetailTotJung));
             SetText(4,nJobRow,IntToStr(nDetailTotHyun));
             nDetailTotJung := 0;
             nDetailTotHyun := 0;

             for i := 0 to lb_Dept.Items.Count-1 do
             begin
               nArrIndex := i*2+5;
               if (aPartSum[i]>0) or (aPartSum1[i]>0) then
               begin
                 SetText(nArrIndex,nJobRow,IntToStr(aPartSum[i]));
                 SetText(nArrIndex+1,nJobRow,IntToStr(aPartSum1[i]));
               end;
             end;
             for i := 0 to lb_Dept.Items.Count-1 do
             begin
               aPartSum[i] := 0;
               aPartSum1[i] := 0;
             end;
          end;

          // 직급의 계를 출력한다.
          if nRowDept <> 0 then
          begin
             SetText(3,nRowDept,IntToStr(nDetailJung));
             SetText(4,nRowDept,IntToStr(nDetailHyun));
             nDetailJung := 0;
             nDetailHyun := 0;
             nRowDept := 0;
          end;

          nJobRow := nRow;
          nRow := nRow+1;
          sJobType := FieldByName('CODNAME').AsString;
        end;

        // 직급을 출력한다.
        if sPosrk <> FieldByName('NM').AsString then
        begin
          SetText(2,nRow,FieldByName('NM').AsString);

          // 직급의 계를 출력한다.
          if nRowDept <> 0 then
          begin
             SetText(3,nRowDept,IntToStr(nDetailJung));
             SetText(4,nRowDept,IntToStr(nDetailHyun));
             nDetailJung := 0;
             nDetailHyun := 0;
          end;

          sPosrk := FieldByName('NM').AsString;
          nRowDept := nRow;
          nRow := nRow+1;
        end;

        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) >= 0 then
        begin
          nColDept := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString)*2+5;

          nArrIndex := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString);
          aPartSum[nArrIndex] := aPartSum[nArrIndex]+FieldByName('CAPA_CNT').AsInteger;
          aPartSum1[nArrIndex] := aPartSum1[nArrIndex]+FieldByName('IDCNT').AsInteger;

          SetText(nColDept,nRowDept,FieldByName('CAPA_CNT').AsString);
          SetText(nColDept+1,nRowDept,FieldByName('IDCNT').AsString);
        end;

        // 전체의 정원/현원
        nTotalJung := nTotalJung+FieldByName('CAPA_CNT').AsInteger;
        nTotalHyun := nTotalHyun+FieldByName('IDCNT').AsInteger;

        // 직종의 정원/현원의 소계
        nDetailTotJung := nDetailTotJung+FieldByName('CAPA_CNT').AsInteger;
        nDetailTotHyun := nDetailTotHyun+FieldByName('IDCNT').AsInteger;

        // 직급의 정원/현원
        nDetailJung := nDetailJung+FieldByName('CAPA_CNT').AsInteger;
        nDetailHyun := nDetailHyun+FieldByName('IDCNT').AsInteger;
        Next;
      end;

      // 마지막의 계를 출력한다.
      // 직종의 소계를 출력한다.
      if nJobRow <> 0 then
      begin
        SetText(3,nJobRow,IntToStr(nDetailTotJung));
        SetText(4,nJobRow,IntToStr(nDetailTotHyun));
        nDetailTotJung := 0;
        nDetailTotHyun := 0;
      end;

      // 직급의 계를 출력한다.
      if nRowDept <> 0 then
      begin
        SetText(3,nRowDept,IntToStr(nDetailJung));
        SetText(4,nRowDept,IntToStr(nDetailHyun));
        nDetailJung := 0;
        nDetailHyun := 0;
        nRowDept := 0;
      end;

      for i := 0 to lb_Dept.Items.Count-1 do
      begin
        nArrIndex := i*2+5;
        if (aPartSum[i]>0) or (aPartSum1[i]>0) then
        begin
           SetText(nArrIndex,nJobRow,IntToStr(aPartSum[i]));
           SetText(nArrIndex+1,nJobRow,IntToStr(aPartSum1[i]));
        end;
      end;

      // 총계를 출력한다.
      SetText(3,2,IntToStr(nTotalJung));
      SetText(4,2,IntToStr(nTotalHyun));
    end;
    pl_Wait.Visible := False;
    if not (CDSet1.IsEmpty) and not (CDSet2.IsEmpty) then
    begin
      //vaSpread1.PrintAbortMsg := '...잠시만 기다리십시오 !!';
      font1 := '/n/c/fn"굴림체"/fz"14"/fb1 /fi0 /fu1/fk0 /fs1'+
               '부문별정현원표'+'/n/r/fn"굴림체"/fz"10"기준일자 : '+me_Date.Text+'/n';
      //vaSpread1.PrintHeader := font1;

      font2 := '/n/c/fn"굴림체"/fz"10"/fb1 /fi0 /fu0/fk0 /fs1';
      //vaSpread1.PrintFooter := font2+'서울대학교치과병원';

      //vaSpread1.Action := 13;
    end
    else
    begin
      pl_Wait.Visible := False;
      ShowMessage('출력할 내용이 없습니다 !');
    end;
  finally
    pl_Wait.Visible := False;
  end;
end;
}
procedure TGA8040S.CmpPrn;
var
  nDiv,nDivDetailTot,nJobRow,nDetailTotJung,nDetailTotHyun : Integer;
  nTotalJung,nTotalHyun,nRowDept,nColDept,nRow,nCol : Integer;
  font1,font2,sText,sText1,sJobType,sPosrk : String;
  sString : String;
begin
  try
    pl_Wait.Visible := True;
    sysDelay(1);

    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GACAPADT8043					|
    //	Description	: 일자별 정원비교현황을 구한다.				|
    //	Relational Table: GACAPADCT						|
    //------------------------------------------------------------------------------+
    With CDSet4 do
    begin
      Close;
      SQL.Clear;

      sString := ' SELECT                           '
                +'      E.JOBTYPE_CD JOBTYPE_CD,    '
                +'      E.POSRK_CD POSRK_CD,        '
                +'      E.CAPA_CNT CAPA_CNT,        '
                +'      E.CAPA_CNT1 CAPA_CNT1       '
                +' FROM                             '
                +' (                                '
                +'   SELECT                         '
                +'     B.JOBTYPE_CD JOBTYPE_CD,     '
                +'     B.POSRK_CD POSRK_CD,         '
                +'     ISNULL(A.CAPA_CNT,0) CAPA_CNT, '
                +'     ISNULL(B.CAPA_CNT,0) CAPA_CNT1 '
                +'   FROM                           '
                +'     (                            '
                +'     SELECT C.JOBTYPE_CD,C.POSRK_CD,C.DTE,C.CAPA_CNT CAPA_CNT FROM GACAPADT C, '
                +'           ( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX FROM GACAPADT          '
                +'             WHERE DTE <= ''' + me_Date1.Text + ''' '
                +'             GROUP BY JOBTYPE_CD,POSRK_CD                                      '
                +'           ) D                                                                 '
                +'       WHERE C.JOBTYPE_CD = D.JOBTYPE_CD                                       '
                +'     AND C.POSRK_CD = D.POSRK_CD                                               '
                +'     AND C.DTE = D.DTEMAX                                                      '
                +'     ) A,                                                                      '
                +'     (                                                                         '
                +'     SELECT C.JOBTYPE_CD,C.POSRK_CD,C.DTE,C.CAPA_CNT CAPA_CNT FROM GACAPADT C, '
                +'           ( SELECT JOBTYPE_CD,POSRK_CD,MAX(DTE) DTEMAX FROM GACAPADT          '
                +'             WHERE DTE <= ''' + me_Date2.Text + ''' '
                +'           GROUP BY JOBTYPE_CD,POSRK_CD                                        '
                +'           ) D                                                                 '
                +'     WHERE C.JOBTYPE_CD = D.JOBTYPE_CD                                         '
                +'     AND C.POSRK_CD = D.POSRK_CD                                               '
                +'     AND C.DTE = D.DTEMAX                                                      '
                +'     ) B                                                                       '
                +'   WHERE B.JOBTYPE_CD = A.JOBTYPE_CD                                           '
                +'   AND   B.POSRK_CD = A.POSRK_CD                                               '
                +' ) E            '
                +' WHERE E.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') ';

      SQL.Text := sString;
      Open;

      if IsEmpty then
      begin
        ShowMessage('조회한 내용이 없습니다 !');
        Exit;
      end;

      nRow := 3;
      nCol := 5;

      nTotalJung := 0;
      nTotalHyun:= 0;
      nDetailTotJung := 0;
      nDetailTotHyun := 0;
      nRowDept := 0;
      nJobRow := 0;
      nDivDetailTot := 0;
      nDiv := 0;

      SetText3(1,1,'구');
      SetText3(2,1,'분');
      SetText3(3,1,InsertBar(me_Date1.Text));
      SetText3(4,1,InsertBar(me_Date2.Text));
      SetText3(5,1,'증감');

      SetText3(1,2,'총');
      SetText3(2,2,'계');

      sJobType := '';

      //vaSpread3.Row := 1;
      //vaSpread3.Col := 1;
      //vaSpread3.CellBorderType := 2;
      //vaSpread3.CellBorderStyle := 6;
      //vaSpread3.Action := 16;

      //vaSpread3.Row := 2;
      //vaSpread3.Col := 1;
      //vaSpread3.CellBorderType := 2;
      //vaSpread3.CellBorderStyle := 6;
      //vaSpread3.Action := 16;

      While Not Eof do
      begin
        // 직종을 출력한다.
        if sJobType <> FieldByName('Lu_JOBTYPE_CD').AsString then
        begin
          SetText3(1,nRow,FieldByName('Lu_JOBTYPE_CD').AsString);
          SetText3(2,nRow,'소계');

          // 직종의 소계를 출력한다.
          if nJobRow <> 0 then
          begin
          {
             //vaSpread3.Row := nJobRow;
             //vaSpread3.Row2 := nJobRow;
             //vaSpread3.Col := 3;
             //vaSpread3.Col2 := 5;
             //vaSpread3.BackColor := clSilver;
          }
             SetText3(3,nJobRow,IntToStr(nDetailTotJung));
             SetText3(4,nJobRow,IntToStr(nDetailTotHyun));
             if nDivDetailTot > 0 then
               SetText3(5,nJobRow,'+'+IntToStr(nDivDetailTot))
             else
               SetText3(5,nJobRow,IntToStr(nDivDetailTot));
             nDetailTotJung := 0;
             nDetailTotHyun:= 0;
             nDivDetailTot := 0;
          end;

          nJobRow := nRow;
          nRow := nRow+1;
          sJobType := FieldByName('Lu_JOBTYPE_CD').AsString;
        end;

        // 직급을 출력한다.
        if sPosrk <> FieldByName('Lu_POSRK_CD').AsString then
        begin
          SetText3(2,nRow,FieldByName('Lu_POSRK_CD').AsString);

          nRowDept := nRow;
          nRow := nRow+1;
        end;

        nColDept := 5;

        SetText3(3,nRowDept,FieldByName('CAPA_CNT').AsString);
        SetText3(4,nRowDept,FieldByName('CAPA_CNT1').AsString);

        nDiv := FieldByName('CAPA_CNT1').AsInteger-FieldByName('CAPA_CNT').AsInteger;

        if nDiv > 0 then
          SetText3(5,nRowDept,'+'+IntToStr(nDiv))
        else
          SetText3(5,nRowDept,IntToStr(nDiv));

        // 직종소계의 증감 Total
        nDivDetailTot := nDiv+nDivDetailTot;

        // 전체의 From Date Total /  To Date Total
        nTotalJung := nTotalJung+FieldByName('CAPA_CNT').AsInteger;
        nTotalHyun := nTotalHyun+FieldByName('CAPA_CNT1').AsInteger;

        // 직종소계의 From Date Total /  To Date Total
        nDetailTotJung := nDetailTotJung+FieldByName('CAPA_CNT').AsInteger;
        nDetailTotHyun := nDetailTotHyun+FieldByName('CAPA_CNT1').AsInteger;

        Next;
      end;

      // 마지막의 계를 출력한다.
      // 직종의 소계를 출력한다.
      if nJobRow <> 0 then
      begin
      {
        //vaSpread3.Row := nJobRow;
        //vaSpread3.Row2 := nJobRow;
        //vaSpread3.Col := 3;
        //vaSpread3.Col2 := 5;
        //vaSpread3.BackColor := clSilver;
      }
        SetText3(3,nJobRow,IntToStr(nDetailTotJung));
        SetText3(4,nJobRow,IntToStr(nDetailTotHyun));

        if nDivDetailTot > 0 then
          SetText3(5,nJobRow,'+'+IntToStr(nDivDetailTot))
        else
          SetText3(5,nJobRow,IntToStr(nDivDetailTot));

        nDetailTotJung := 0;
        nDetailTotHyun := 0;
      end;

      if nJobRow <> 0 then
      begin
      {
        //vaSpread3.Row := 2;
        //vaSpread3.Row2 := 2;
        //vaSpread3.Col := 3;
        //vaSpread3.Col2 := 5;
        //vaSpread3.BackColor := clSilver;
       }
        SetText3(3,2,IntToStr(nTotalJung));
        SetText3(4,2,IntToStr(nTotalHyun));

        nDivDetailTot := nTotalHyun-nTotalJung;

        if nDivDetailTot > 0 then
          SetText3(5,2,'+'+IntToStr(nDivDetailTot))
        else
          SetText3(5,2,IntToStr(nDivDetailTot));

      end;
    end;

    pl_Wait.Visible := False;
    if not (CDSet4.IsEmpty) then
    begin
      //vaSpread3.PrintColor := True;
      //vaSpread3.PrintMarginLeft := 300;
      //vaSpread3.PrintAbortMsg := '...잠시만 기다리십시오 !!';
      font1 := '/n/c/fn"굴림체"/fz"14"/fb1 /fi0 /fu1/fk0 /fs1'+
               '일자별 정원 비교현황'+'/n/r/fn"굴림체"/fz"10"/fu0/fb0기준일자 : '+InsertBar(me_Date.Text)+'/n';
      //vaSpread3.PrintHeader := font1;

      font2 := '/n/c/fn"굴림체"/fz"10"/fb1 /fi0 /fu0/fk0 /fs1';
      //vaSpread3.PrintFooter := font2+'서울대학교치과병원        ';

      //vaSpread3.Action := 13;
    end
    else
    begin
      pl_Wait.Visible := False;
      ShowMessage('출력할 내용이 없습니다 !');
    end;
  finally
    pl_Wait.Visible := False;
  end;
end;

procedure TGA8040S.dtp_DateEnter(Sender: TObject);
begin
  try
    if Length(me_Date.Text) = 10 then
    begin
      dtp_Date.Date := StrToDate(me_Date.Text);
    end;
  except
  end;
end;

procedure TGA8040S.dtp_DateCloseUp(Sender: TObject);
begin
  me_Date.Text := FormatDateTime('yyyyMMdd',dtp_Date.Date);
end;

procedure TGA8040S.dtp_Date1CloseUp(Sender: TObject);
begin
  me_Date1.Text := FormatDateTime('yyyy-MM-dd',dtp_Date1.Date);
end;

procedure TGA8040S.dtp_Date2CloseUp(Sender: TObject);
begin
  me_Date2.Text := FormatDateTime('yyyy-MM-dd',dtp_Date2.Date);
end;

procedure TGA8040S.dtp_Date1Enter(Sender: TObject);
begin
  try
    if Length(me_Date1.Text) = 10 then
    begin
      dtp_Date1.Date := StrToDate(me_Date1.Text);
    end;
  except
  end;
end;

procedure TGA8040S.dtp_Date2Enter(Sender: TObject);
begin
  try
    if Length(me_Date2.Text) = 10 then
    begin
      dtp_Date2.Date := StrToDate(me_Date2.Text);
    end;
  except
  end;
end;

procedure TGA8040S.BumunPartPrn(sString : String;BranchIndex: Integer);
var
  i,nArrIndex,nJobRow,nDetailJung,nDetailHyun,nDetailTotJung,nDetailTotHyun,nTotalJung,nTotalHyun,nRowDept,nColDept,nRow,nCol : Integer;
  font1,font2,sText,sText1,sJobType,sPosrk : String;
  aPartSum,aPartSum1 : array[0..200] of Integer;
  aPosrkIdx : array[0..10] of Integer;
  aPosrkSum : array[0..1,0..10] of Integer;
  Cnt,nIndex : Integer;
  cl_Color : TColor;
  aDepartSum : array[0..1,0..50] of Integer;
begin
  try
    pl_Wait.Visible := True;
    Label6.Caption := sBRANCHNM[BranchIndex]+' 자료조회 중입니다...';
    sysDelay(1);
    for i := 0 to 200 do
    begin
      aPartSum[i] := 0;
      aPartSum1[i] := 0;
    end;

    for i := 0 to 50 do
    begin
      aDepartSum[0,i] := 0;
      aDepartSum[1,i] := 0;
    end;

    for i := 0 to 10 do
    begin
      aPosrkSum[0,i] := 0;
      aPosrkSum[1,i] := 0;
    end;

    lb_Dept.Clear;
    lb_JungWon.Clear;
    lb_POSRK.Clear;
    //vaSpread1.Row := -1;
    //vaSpread1.Col := -1;
    //vaSpread1.action := 12;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GACAPACT8040_1				|
    //	Description	: 부문별 출력.						|
    //	Relational Table: GACAPADCT						|
    //--------------------------------------------------------------------------
    With CDSet6 do
    begin
      SQL.Clear;
//      EP6.SelectRPC.Params.ParamByName('iBRANCH_CD').Value := sBRANCHCD[BranchIndex];
//      EP6.SelectRPC.Params.ParamByName('iDTE').Value := me_Date.Text;
      sString := ' SELECT                             '
                +'     A.JOBTYPE_CD       JOBTYPE_CD, '
                +'     A.POSRK_CD           POSRK_CD, '
                +'     A.DEPT_CD             DEPT_CD, '
                +'     D.DEPT_NM             DEPT_NM, '
                +'     ISNULL(A.CAPA_CNT,0) CAPA_CNT, '
                +'     ISNULL(A.IDCNT,0)       IDCNT '
                +' FROM '
                +' ( '
                +'     SELECT '
                +'      C.JOBTYPE_CD    JOBTYPE_CD, '
                +'      C.POSRK_CD      POSRK_CD, '
                +'      D.BUMUN_1_LEVEL DEPT_CD, '
                +'      SUM(A.CAPA_CNT) CAPA_CNT, '
                +'      SUM(B.IDCNT)    IDCNT '
                +'     FROM '
                +'     ( '
                +'      SELECT '
                +'          A.JOBTYPE_CD JOBTYPE_CD, '
                +'          A.POSRK_CD POSRK_CD, '
                +'          A.DEPT_CD DEPT_CD, '
                +'          A.CAPA_CNT CAPA_CNT '
                +'      FROM GACAPACT A, '
                +'           (SELECT F.JOBTYPE_CD,F.POSRK_CD,F.DEPT_CD,F.CAPA_CNT CAPASUM FROM GACAPACT F, '
                +'                ( SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,MAX(DTE) DTEMAX FROM GACAPACT WHERE DTE <= ''' + me_Date.Text + ''' GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD) G '
                +'                  WHERE F.JOBTYPE_CD = G.JOBTYPE_CD '
                +'                     AND F.POSRK_CD = G.POSRK_CD '
                +'                     AND F.DEPT_CD = G.DEPT_CD '
                +'                     AND F.DTE = G.DTEMAX '
                +'           ) B '
                +'      WHERE A.JOBTYPE_CD = B.JOBTYPE_CD '
                +'      AND   A.POSRK_CD = B.POSRK_CD '
                +'      AND   A.DEPT_CD = B.DEPT_CD '
                +' ) A, '
                +' ( '
                +'  SELECT JOBTYPE_CD,POSRK_CD,DEPT_CD,COUNT(ID) IDCNT '
                +'  FROM GAINSAMT '
                +'  WHERE JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
                +'  AND (RET_DTE IS NULL OR LENGTH(RET_DTE)=0) '
                +'  AND IN_DTE <= $IDTE[CHAR] '
                +'  GROUP BY JOBTYPE_CD,POSRK_CD,DEPT_CD '
                +' ) B, '
                +' ( '
                +'  SELECT A.JOBTYPE_CD,A.POSRK_CD,A.DEPT_CD, B.DEPT_LEVEL '
                +'  FROM '
                +'  ( '
                +'      SELECT A.JOBTYPE_CD, A.POSRK_CD, A.DEPT_CD '
                +'      FROM GACAPACT A '
                +'      WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
                +'      UNION '
                +'      SELECT A.JOBTYPE_CD, A.POSRK_CD, A.DEPT_CD '
                +'      FROM GAINSAMT A '
                +'      WHERE A.JOBTYPE_CD NOT IN (''11'',''12'',''20'',''23'',''61'',''91'',''99'',''Z01'',''Z02'',''Z03'',''Z04'',''Z05'') '
                +'  ) A, '
                +'  ( '
                +'      SELECT DEPT_CD,DEPT_LEVEL '
                +'      FROM  CCDEPART '
                +'      WHERE DEPT_CD IN (  SELECT DEPT_CD FROM CCDEPART '
                +'                      START WITH SUP_DEPT_CD = $IBRANCH_CD[CHAR] '
                +'                                 OR DEPT_CD = $IBRANCH_CD[CHAR]  '
                +'                           CONNECT BY PRIOR DEPT_CD = SUP_DEPT_CD  '
                +'                       ) '
                +'     ) B '
                +'  WHERE A.DEPT_CD = B.DEPT_CD '
                +' ) C, '
                +' ( '
                +'  SELECT B.DEPT_CD DEPT_CD,A.DEPT_CD BUMUN_1_LEVEL '
                +'  FROM CCDEPART A, '
                +'  ( '
                +'      SELECT A.DEPT_CD, ROOT_GROUP '
                +'      FROM  CCDEPART A '
                +'      WHERE DEPT_CD IN ( SELECT DEPT_CD FROM CCDEPART '
                +'                          START WITH SUP_DEPT_CD = $IBRANCH_CD[CHAR] '
                +'                                 OR DEPT_CD = $IBRANCH_CD[CHAR]      '
                +'                           CONNECT BY PRIOR DEPT_CD = SUP_DEPT_CD    '
                +'                       ) '
                +'  ) B '
                +'  WHERE A.DEPT_CD IN (  SELECT DEPT_CD FROM CCDEPART '
                +'                      START WITH DEPT_CD = B.DEPT_CD '
                +'                           CONNECT BY PRIOR SUP_DEPT_CD = DEPT_CD  '
                +'                       ) '
                +'  AND A.DEPT_LEVEL = 1 '
                +' ) D '
                +' WHERE C.JOBTYPE_CD *= A.JOBTYPE_CD '
                +' AND C.POSRK_CD     *= A.POSRK_CD '
                +' AND  C.DEPT_CD      *= A.DEPT_CD '
                +' AND  C.JOBTYPE_CD   *= B.JOBTYPE_CD '
                +' AND  C.POSRK_CD     *= B.POSRK_CD '
                +' AND  C.DEPT_CD      *= B.DEPT_CD '
                +' AND  C.DEPT_CD       = D.DEPT_CD '
                +' AND  (A.CAPA_CNT > 0 OR B.IDCNT > 0) '
                +' GROUP BY C.JOBTYPE_CD, C.POSRK_CD, D.BUMUN_1_LEVEL '
                +' ) A, CCDEPART D '
                +' WHERE A.DEPT_CD = D.DEPT_CD '
                +' ORDER BY D.SERIALNO';

      SQL.Text := sString;
      Open;

      nRow := 3;
      nCol := 5;

      nTotalJung := 0;
      nTotalHyun := 0;
      nDetailTotJung := 0;
      nDetailTotHyun := 0;
      nDetailJung := 0;
      nDetailHyun := 0;
      nRowDept := 0;
      nJobRow := 0;
      nArrIndex := 0;

      SetText(1,1,'구');
      SetText(2,1,'분');
      SetText(3,1,'합');
      SetText(4,1,'계');

      SetText(1,2,'총');
      SetText(2,2,'계');

      sJobType := '';

      //vaSpread1.Row := 1;
      //vaSpread1.Col := 1;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      //vaSpread1.Row := 1;
      //vaSpread1.Col := 3;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      //vaSpread1.Row := 2;
      //vaSpread1.Col := 1;
      //vaSpread1.CellBorderType := 2;
      //vaSpread1.CellBorderStyle := 6;
      //vaSpread1.Action := 16;

      Cnt := 0;

      //vaSpread1.BackColorStyle := 1;
      While Not Eof do
      begin
        // 새로운 부서를 출력한다..
        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) < 0 then
        begin
          lb_Dept.Items.Add(FieldByName('DEPT_NM').AsString);
          sText := FieldByName('DEPT_NM').AsString;

          //vaSpread1.Row := 1;
          //vaSpread1.Col := nCol;
          //vaSpread1.CellBorderType := 2;
          //vaSpread1.CellBorderStyle := 6;
          //vaSpread1.Action := 16;

          if Length(sText) > 4 then
          begin
            sText1 := Copy(sText,1,4);
            SetText(nCol,1,sText1);
            sText1 := Copy(sText,5,Length(sText));
            SetText(nCol+1,1,sText1);
          end
          else
          begin
            SetText(nCol,1,sText);
          end;
          {
          if Length(sText) > 8 then
          begin
            sText1 := Copy(sText,1,8);
            SetText(nCol,1,sText1);
            sText1 := Copy(sText,9,Length(sText));
            SetText(nCol+1,1,sText1);
          end
          else
          begin
            SetText(nCol,1,sText);
          end;
          }
          nCol := nCol+2;
        end;

        // 직종을 출력한다.
        if sJobType <> FieldByName('JOBTYPE_NM').AsString then
        begin
          if Cnt = 0 then
          begin
            cl_Color := $00E6E6E6;
            Cnt := 1;
          end
          else
          begin
            //cl_Color := $00A2FFFF;
            cl_Color := clWhite;
            Cnt := 0;
          end;

          //vaSpread1.Row := nRow;
          //vaSpread1.Col := -1;
          //vaSpread1.BackColor := cl_Color;

          SetText(1,nRow,FieldByName('JOBTYPE_NM').AsString);
          SetText(2,nRow,'소계');

          // 직종의 소계를 출력한다.
          if nJobRow <> 0 then
          begin
             // 부서부문 소계를 출력한다.
             for i := 0 to lb_Dept.Items.Count-1 do
             begin
               nArrIndex := i*2+5;
               if (aPartSum[i]>0) then
                 SetText(nArrIndex,nJobRow,IntToStr(aPartSum[i]));
               if (aPartSum1[i]>0) then
                 SetText(nArrIndex+1,nJobRow,IntToStr(aPartSum1[i]));
             end;

             for i := 0 to lb_Dept.Items.Count-1 do
             begin
               aPartSum[i] := 0;
               aPartSum1[i] := 0;
             end;
             nDetailTotJung := 0;
             nDetailTotHyun := 0;
             // 직급들의 소계를 출력한다.
             for i := 0 to lb_Posrk.Items.Count-1 do
             begin
               nIndex := aPosrkIdx[i];
               nDetailTotJung := nDetailTotJung+aPosrkSum[0,i];
               nDetailTotHyun := nDetailTotHyun+aPosrkSum[1,i];
               if aPosrkSum[0,i] > 0 then
                 SetText(3,nIndex,IntToStr(aPosrkSum[0,i]));
               if aPosrkSum[1,i] > 0 then
                 SetText(4,nIndex,IntToStr(aPosrkSum[1,i]));
             end;

             if nDetailTotJung > 0 then
               SetText(3,nJobRow,IntToStr(nDetailTotJung));
             if nDetailTotHyun> 0 then
               SetText(4,nJobRow,IntToStr(nDetailTotHyun));
             nDetailTotJung := 0;
             nDetailTotHyun := 0;

             for i := 0 to 10 do
             begin
               aPosrkSum[0,i] := 0;
               aPosrkSum[1,i] := 0;
             end;

             lb_Posrk.Clear;
             sPosrk := '';
          end;

          // 직급의 계를 출력한다.
          if nRowDept <> 0 then
          begin
             if nDetailJung > 0 then
               SetText(3,nRowDept,IntToStr(nDetailJung));
             if nDetailHyun> 0 then
               SetText(4,nRowDept,IntToStr(nDetailHyun));
             nDetailJung := 0;
             nDetailHyun := 0;
             nRowDept := 0;
          end;

          nJobRow := nRow;
          nRow := nRow+1;
          sJobType := FieldByName('JOBTYPE_NM').AsString;
          lb_POSRK.Clear;
          sPosrk := '';
        end;

        // 직급을 출력한다.
        if lb_POSRK.Items.IndexOf(FieldByName('POSRK_NM').AsString) < 0 then
        begin
          if sPosrk <> FieldByName('POSRK_NM').AsString then
          begin
            SetText(2,nRow,FieldByName('POSRK_NM').AsString);

            // 직급의 계를 출력한다.
            if nRowDept <> 0 then
            begin
              if nDetailJung > 0 then
                SetText(3,nRowDept,IntToStr(nDetailJung));
              if nDetailHyun> 0 then
                SetText(4,nRowDept,IntToStr(nDetailHyun));
              nDetailJung := 0;
              nDetailHyun := 0;
           end;

           sPosrk := FieldByName('POSRK_NM').AsString;
           nRowDept := nRow;
           nRow := nRow+1;

           lb_POSRK.Items.Add(FieldByName('POSRK_NM').AsString);
           aPosrkIdx[lb_POSRK.Items.Count-1] := nRowDept;
           nIndex := lb_POSRK.Items.Count-1;
         end;
        end
        else
        begin
          nRowDept := aPosrkIdx[lb_POSRK.Items.IndexOf(FieldByName('POSRK_NM').AsString)];
          nIndex := lb_POSRK.Items.IndexOf(FieldByName('POSRK_NM').AsString);
        end;

        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) >= 0 then
        begin
          nColDept := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString)*2+5;

          nArrIndex := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString);
          aPartSum[nArrIndex] := aPartSum[nArrIndex]+FieldByName('CAPA_CNT').AsInteger;
          aPartSum1[nArrIndex] := aPartSum1[nArrIndex]+FieldByName('IDCNT').AsInteger;

          if FieldByName('CAPA_CNT').AsString <> '0' then
            SetText(nColDept,nRowDept,FieldByName('CAPA_CNT').AsString);
          if FieldByName('IDCNT').AsString <> '0' then
            SetText(nColDept+1,nRowDept,FieldByName('IDCNT').AsString);
        end;
        nArrIndex := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString);
        // 전체의 정원/현원
        nTotalJung := nTotalJung+FieldByName('CAPA_CNT').AsInteger;
        nTotalHyun := nTotalHyun+FieldByName('IDCNT').AsInteger;

        aPosrkSum[0,nIndex] := aPosrkSum[0,nIndex]+FieldByName('CAPA_CNT').AsInteger;
        aPosrkSum[1,nIndex] := aPosrkSum[1,nIndex]+FieldByName('IDCNT').AsInteger;
        aDepartSum[0,nArrIndex] := aDepartSum[0,nArrIndex]+FieldByName('CAPA_CNT').AsInteger;
        aDepartSum[1,nArrIndex] := aDepartSum[1,nArrIndex]+FieldByName('IDCNT').AsInteger;

        // 직종의 정원/현원의 소계
        //nDetailTotJung := nDetailTotJung+FieldByName('CAPA_CNT').AsInteger;
        //nDetailTotHyun := nDetailTotHyun+FieldByName('IDCNT').AsInteger;

        // 직급의 정원/현원
        nDetailJung := nDetailJung+FieldByName('CAPA_CNT').AsInteger;
        nDetailHyun := nDetailHyun+FieldByName('IDCNT').AsInteger;
        Next;
      end;

      // 마지막의 계를 출력한다.
      // 직종의 소계를 출력한다.
      if nJobRow <> 0 then
      begin
        // 직급들의 소계를 출력한다.
        for i := 0 to lb_Posrk.Items.Count-1 do
        begin
          nIndex := aPosrkIdx[i];
          nDetailTotJung := nDetailTotJung+aPosrkSum[0,i];
          nDetailTotHyun := nDetailTotHyun+aPosrkSum[1,i];
          if aPosrkSum[0,i] > 0 then
            SetText(3,nIndex,IntToStr(aPosrkSum[0,i]));
          if aPosrkSum[1,i] > 0 then
            SetText(4,nIndex,IntToStr(aPosrkSum[1,i]));

          if nDetailTotJung > 0 then
            SetText(3,nJobRow,IntToStr(nDetailTotJung));
          if nDetailTotHyun> 0 then
            SetText(4,nJobRow,IntToStr(nDetailTotHyun));
        end;
        //if nDetailTotJung > 0 then
        //  SetText(3,nJobRow,IntToStr(nDetailTotJung));
        //if nDetailTotHyun > 0 then
        //  SetText(4,nJobRow,IntToStr(nDetailTotHyun));

        nDetailTotJung := 0;
        nDetailTotHyun := 0;
      end;

      // 직급의 계를 출력한다.
      if nRowDept <> 0 then
      begin
        if nDetailJung > 0 then
          SetText(3,nRowDept,IntToStr(nDetailJung));
        if nDetailHyun > 0 then
          SetText(4,nRowDept,IntToStr(nDetailHyun));
        nDetailJung := 0;
        nDetailHyun := 0;
        nRowDept := 0;
      end;

      for i := 0 to lb_Dept.Items.Count-1 do
      begin
        nArrIndex := i*2+5;
        if (aPartSum[i]>0) then
          SetText(nArrIndex,nJobRow,IntToStr(aPartSum[i]));
        if (aPartSum1[i]>0) then
          SetText(nArrIndex+1,nJobRow,IntToStr(aPartSum1[i]));
      end;

      // 총계를 출력한다.
      if nTotalJung > 0 then
        SetText(3,2,IntToStr(nTotalJung));
      if nTotalHyun > 0 then
        SetText(4,2,IntToStr(nTotalHyun));
    end;

    for i := 0 to lb_Dept.Items.Count-1 do
    begin
      nArrIndex := i*2+5;
      if (aDepartSum[0,i]>0) then
        SetText(nArrIndex,2,IntToStr(aDepartSum[0,i]));
      if (aDepartSum[1,i]>0) then
        SetText(nArrIndex+1,2,IntToStr(aDepartSum[1,i]));
    end;

{
    With CDSet2 do
    begin
      Active := True;
      While Not Eof do
      begin
        // 부서별 총계를 출력한다.
        if lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString) >= 0 then
        begin
          nColDept := lb_Dept.Items.IndexOf(FieldByName('DEPT_NM').AsString)*2+5;
          SetText(nColDept,2,FieldByName('CAPA_CNT').AsString);
          SetText(nColDept+1,2,FieldByName('IDCNT').AsString);
        end;

        Next;
      end;
    end;
}
    pl_Wait.Visible := False;
    //if not (CDSet1.IsEmpty) and not (CDSet2.IsEmpty) then
    if not (CDSet6.IsEmpty) then
    begin
      //vaSpread1.PrintColor := True;
      //vaSpread1.PrintAbortMsg := '...잠시만 기다리십시오 !!';
      font1 := '/n/c/fn"굴림체"/fz"14"/fb1 /fi0 /fu1/fk0 /fs1'+
               sBRANCHNM[BranchIndex]+'/n/r/fn"굴림체"/fz"10"기준일자 : '+InsertBar(me_Date.Text)+'/n';
      //vaSpread1.PrintHeader := font1;

      font2 := '/n/c/fn"굴림체"/fz"10"/fb1 /fi0 /fu0/fk0 /fs1';
      //vaSpread1.PrintFooter := font2+'서울대학교치과병원';

      //vaSpread1.Action := 13;
    end
    else
    begin
      pl_Wait.Visible := False;
      ShowMessage('출력할 내용이 없습니다 !');
    end;
  finally
    pl_Wait.Visible := False;
  end;
end;

end.
