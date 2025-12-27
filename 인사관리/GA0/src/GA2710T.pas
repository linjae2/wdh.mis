//------------------------------------------------------------------------------
// 프로그램명 : 채용현황인쇄(GA2710S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA2710T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Spin, Db, Grids, DBGrids;

type
  TGA2710S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    RadioGroup1: TRadioGroup;
    spnYear: TSpinEdit;
    spnExp: TSpinEdit;
    Panel1: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_printClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA2710S: TGA2710S;

implementation

uses GA8600B, GA8610B, GA8630B, GA8650B;

{$R *.DFM}

procedure TGA2710S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA2710S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA2710S := nil;
   Action := caFree;
end;

procedure TGA2710S.bbt_printClick(Sender: TObject);
var
  sString : String;
begin
   if RadioGroup1.ItemIndex = -1 then
   begin
    ShowMessage('출력물을 선택하십시오.');
    Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;//모래시계시작

     case RadioGroup1.ItemIndex of
     0 :  //공개경쟁채용 시험 접수 현황
        begin
         //---------------------------------------------------------------------
         //	RPC Name	: gaa_sel_GARECNOT					|
         //	Description	: 리포트 GA8600을 작성하기위해 조회			|
         //	Relational Table: GARECNOT, GATESTET					|
         //---------------------------------------------------------------------
         GA8600R := TGA8600R.create(Application);

         GA8600R.CDSet0.Close;
         GA8600R.CDSet0.SQL.Clear;

         sString := ' SELECT '
                   +'    A.JOBTYPE_CD   AJOB,   '
                   +'    A.POSRK_CD     APOS,   '
                   +'    A.FIELD_CD     AFIELD, '
                   +'    A.RECTNO       AREC,   '
                   +'    COUNT(B.EXMNO) CNTEXM  '
                   +' FROM GARECNOT A, GATESTET B '
                   +' WHERE A.YR       = ''' + spnYear.Text + ''' '
                   +' AND A.EXP_WORKAT = ' + spnExp.Text + ' '
                   +' AND B.YR         = A.YR '
                   +' AND B.EXP_WORKAT = A.EXP_WORKAT '
                   +' AND B.JOBTYPE_CD = A.JOBTYPE_CD '
                   +' AND B.POSRK_CD   = A.POSRK_CD   '
                   +' AND B.FIELD_CD   = A.FIELD_CD   '
                   +' GROUP BY A.JOBTYPE_CD, A.POSRK_CD, A.FIELD_CD, A.RECTNO';

         GA8600R.CDSet0.SQL.Text := sString;
         GA8600R.CDSet0.Open;

         if GA8600R.CDSet0.IsEmpty then
         begin
           ShowMessage('출력할 자료가 없습니다.');
           exit;
         end;

         GA8600R.QRLabelYR.Caption := spnYear.Text;

         Screen.Cursor := crDefault ;//모래시계끝
         GA8600R.QuickRep1.preview;
         GA8600R.Free;
        end;
     1 :  //공개경쟁채용 시험 응시 및 결시자 현황
        begin
         GA8610R := TGA8610R.create(Application);

         //---------------------------------------------------------------------
         //	RPC Name	: gaa_sel_GARECNOT01					|
         //	Description	: 리포트 GA8610을 작성하기 위해 조회			|
         //	Relational Table: GARECNOT, GATESTET					|
         //---------------------------------------------------------------------
         GA8610R.CDSet1.Close;
         GA8610R.CDSet1.SQL.Clear;

         sString := ' SELECT '
                   +'    A.JOBTYPE_CD AJOB, '
                   +'    A.FIELD_CD AFIELD, '
                   +'    A.POSRK_CD APOS,   '
                   +'    A.RECTNO AREC,     '
                   +'    COUNT(B.EXMNO) CNTEXM, '
                   +'    SUM(CASE B.EXM_PASS WHEN ''결시'' THEN 1 ELSE 0 END) SUMNO  '
                   +' FROM GARECNOT A, GATESTET B '
                   +' WHERE A.YR = ''' + spnYear.Text + ''' '
                   +' AND	A.EXP_WORKAT = ' + spnExp.Text + ' '
                   +' AND	B.YR = A.YR  '
                   +' AND	B.EXP_WORKAT = A.EXP_WORKAT '
                   +' AND	B.JOBTYPE_CD = A.JOBTYPE_CD '
                   +' AND ISNULL(B.FIELD_CD, ''XXXX'') = A.FIELD_CD '
                   +' AND	B.POSRK_CD = A.POSRK_CD '
                   +' GROUP BY A.JOBTYPE_CD, A.FIELD_CD, A.POSRK_CD, A.RECTNO';

         GA8610R.CDSet1.SQL.Text := sString;
         GA8610R.CDSet1.Open;

         if GA8610R.CDSet1.IsEmpty then
         begin
           ShowMessage('출력할 자료가 없습니다.');
           exit;
         end;

         GA8610R.QRLabelYR.Caption := spnYear.Text;
         Screen.Cursor := crDefault ;//모래시계끝
         GA8610R.QuickRep1.preview;
         GA8610R.Free;
        end;
     2 :  //공개경쟁채용 필기시험 결과 통계
        begin
         GA8630R := TGA8630R.create(Application);

         //---------------------------------------------------------------------
         //	RPC Name	: gaa_sel_GARECNOT02					|
         //	Description	: 리포트 GA8630을 작성하기 위해 조회			|
         //	Relational Table: GARECNOT, GATESTET					|
         //---------------------------------------------------------------------
         GA8630R.CDSet2.Close;
         GA8630R.CDSet2.SQL.Clear;

         sString := ' SELECT  '
                   +'    A.JOBTYPE_CD AJOB,     '
                   +'    A.FIELD_CD AFIELD,     '
                   +'    A.POSRK_CD APOS,       '
                   +'    A.RECTNO AREC,         '
                   +'    COUNT(B.EXMNO) CNTEXM, '
                   +'    SUM(CASE B.EXM_PASS WHEN ''합격'' THEN 1 ELSE 0 END) SUMYES '
                   +' FROM GARECNOT A, GATESTET B '
                   +' WHERE A.YR = ''' + spnYear.Text + ''' '
                   +' AND	A.EXP_WORKAT = ' + spnExp.Text + ' '
                   +' AND	B.YR = A.YR '
                   +' AND	B.EXP_WORKAT = A.EXP_WORKAT '
                   +' AND	B.JOBTYPE_CD = A.JOBTYPE_CD '
                   +' AND ISNULL(B.FIELD_CD, ''XXXX'')   = A.FIELD_CD '
                   +' AND	B.POSRK_CD = A.POSRK_CD '
                   +' GROUP BY A.JOBTYPE_CD, A.FIELD_CD, A.POSRK_CD, A.RECTNO';

         GA8630R.CDSet2.SQL.Text := sString;
         GA8630R.CDSet2.Open;

         if GA8630R.CDSet2.IsEmpty then
         begin
           ShowMessage('출력할 자료가 없습니다.');
           exit;
         end;

         GA8630R.QRLabelYR.Caption := spnYear.Text;

         Screen.Cursor := crDefault ;//모래시계끝
         GA8630R.QuickRep1.preview;
         GA8630R.Free;
        end;
     3 :  //공개경쟁채용 2차시험 결과 통계
        begin
         GA8650R := TGA8650R.create(Application);

         //---------------------------------------------------------------------
         //	RPC Name	: gaa_sel_GARECNOT03					|
         //	Description	: 리포트 GA8650을 작성하기 위해 조회			|
         //	Relational Table: GARECNOT, GATESTET					|
         //---------------------------------------------------------------------
         GA8650R.CDSet3.Close;
         GA8650R.CDSet3.SQL.Clear;

         sString := ' SELECT                 '
                   +'    A.JOBTYPE_CD AJOB,  '
                   +'    A.FIELD_CD AFIELD,  '
                   +'    A.POSRK_CD APOS,    '
                   +'    A.RECTNO AREC,      '
                   +'    COUNT(B.EXMNO) CNTEXM, '
                   +'    SUM(CASE B.EXM_PASS WHEN ''합격'' THEN 1 ELSE 0 END) SUMYES, '
                   +'    SUM(CASE B.INTV_TEST_PASS WHEN ''합격'' THEN 1 ELSE 0 END) SUMINT '
                   +' FROM GARECNOT A, GATESTET B '
                   +' WHERE A.YR = ''' + spnYear.Text + ''' '
                   +' AND	A.EXP_WORKAT = ' + spnExp.Text + ' '
                   +' AND	B.YR = A.YR                 '
                   +' AND	B.EXP_WORKAT = A.EXP_WORKAT '
                   +' AND	B.JOBTYPE_CD = A.JOBTYPE_CD '
                   +' AND ISNULL(B.FIELD_CD,''XXXX'') = A.FIELD_CD '
                   +' AND	B.POSRK_CD = A.POSRK_CD     '
                   +' GROUP BY A.JOBTYPE_CD, A.FIELD_CD, A.POSRK_CD, A.RECTNO';

         GA8650R.CDSet3.SQL.Text := sString;
         GA8650R.CDSet3.Open;

         if GA8650R.CDSet3.IsEmpty then
         begin
           ShowMessage('출력할 자료가 없습니다.');
           exit;
         end;

         GA8650R.QRLabelYR.Caption := spnYear.Text;

         Screen.Cursor := crDefault ;//모래시계끝
         GA8650R.QuickRep1.preview;
         GA8650R.Free;
        end;
     end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
