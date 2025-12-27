//------------------------------------------------------------------------------
// 프로그램명 : 직종별이직률조회(GA8020S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA8020T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Spin, ComCtrls, Db,
  DBClient, DBGrids, ADODB;

type
  TGA8020S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    bbt_print: TBitBtn;
    bbt_find: TBitBtn;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    Label2: TLabel;
    BitBtn1: TBitBtn;
    DS1: TDataSource;
    DS2: TDataSource;
    DBGrid1: TDBGrid;
    CDSet2: TADOQuery;
    CDSet1: TADOQuery;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1CNT1: TIntegerField;
    CDSet1CNT_1: TIntegerField;
    CDSet1CNTPER1: TIntegerField;
    CDSet1CNT2: TIntegerField;
    CDSet1CNT_2: TIntegerField;
    CDSet1CNTPER2: TIntegerField;
    CDSet1CNT3: TIntegerField;
    CDSet1CNT_3: TIntegerField;
    CDSet1CNTPER3: TIntegerField;
    CDSet1CNT4: TIntegerField;
    CDSet1CNT_4: TIntegerField;
    CDSet1CNTPER4: TIntegerField;
    CDSet1CNT5: TIntegerField;
    CDSet1CNT_5: TIntegerField;
    CDSet1CNTPER5: TIntegerField;
    CDSet1TOTAL: TIntegerField;
    CDSet1TOTAL_1: TIntegerField;
    CDSet1TOTALPER: TIntegerField;
    CDSet1TOTALPER1: TIntegerField;
    CDSet2CNT1: TIntegerField;
    CDSet2CNT_1: TIntegerField;
    CDSet2CNTPER1: TIntegerField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8020S: TGA8020S;

implementation

uses GA8550B, GADMCOT, mUtils, GA8551B;

{$R *.DFM}

procedure TGA8020S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8020S := nil;
   Action := caFree;
end;

procedure TGA8020S.bbt_closeClick(Sender: TObject);
begin
   GA8020S.Close;
   GA8020S.Free;
end;

procedure TGA8020S.bbt_printClick(Sender: TObject);
var
  nYear : Integer;
begin
  Try
    Screen.Cursor := crHourGlass;

    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GAINSAMT8020					|
    //	Description	: 이직률을 조회한다.			      		|
    //	Relational Table: GAAPOINT						|
    //------------------------------------------------------------------------------+
    nYear := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
    CDSet1.Active := False;
    CDSet1.Active := True;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('자료가 없습니다.');
      exit;
    end;

    GA8550R := TGA8550R.create(Application);

    GA8550R.QRLabel24.Caption := '('+IntToStr(nYear-4)+'년~'+IntToStr(nYear)+'년)';
    GA8550R.QRLabel7.Caption  := IntToStr(nYear-4)+'년도';
    GA8550R.QRLabel14.Caption := IntToStr(nYear-3)+'년도';
    GA8550R.QRLabel18.Caption := IntToStr(nYear-2)+'년도';
    GA8550R.QRLabel22.Caption := IntToStr(nYear-1)+'년도';
    GA8550R.QRLabel26.Caption := IntToStr(nYear)+'년도';

    Screen.Cursor := crDefault ;//모래시계끝
    GA8550R.QuickRep1.preview;
    GA8550R.Close;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA8020S.FormCreate(Sender: TObject);
begin
  if GADMCOS.CDSet_Sysdate.Active = False then
    GADMCOS.CDSet_Sysdate.Active := True;

  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
end;

procedure TGA8020S.BitBtn1Click(Sender: TObject);
var
  nYear : Integer;
begin
   if CDSet2.Active = False then
   begin
     ShowMessage('조회작업을 먼저 하십시오 !');
     Exit;
   end;

   Screen.Cursor := crHourGlass ;//모래시계시작

   GA8551R := TGA8551R.create(Application);

   GA8551R.QRLabel24.Caption := FormatDateTime('yyyy"년" m"월" d"일"',DTP1.Date)+'~'+
                                FormatDateTime('yyyy"년" m"월" d"일"',DTP2.Date);
   Screen.Cursor := crDefault ;//모래시계끝
   GA8551R.QuickRep1.preview;
   GA8551R.Close;
end;

procedure TGA8020S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //------------------------------------------------------------------------------+
    //	RPC Name	: gaa_sel_GAINSAMT8021					|
    //	Description	: 이직률을 조회한다.(기간)		      		|
    //	Relational Table: GAINSAMT						|
    //------------------------------------------------------------------------------+

    CDSet2.Close;
    CDSet2.SQL.Clear;

    sString := ' SELECT                              '
              +'    C.JOBTYPE_CD	      JOBTYPE_CD,  '
              +'    ISNULL(A.CNT1,0) 		CNT1,        '
              +'    ISNULL(B.CNT_1,0) 	CNT_1,       '
              +'    ISNULL(ROUND(B.CNT_1/A.CNT1*100,1),0) CNTPER1 '
              +' FROM  '
              +' (     '
              +'    SELECT JOBTYPE_CD JOB,COUNT(ID) CNT1 '
              +'    FROM GAINSAMT                        '
              +'    WHERE IN_DTE <= ''' + DateToStr2(DTP1.Date) + ''' '
              +'    AND RET_DTE IS NULL                  '
              +'    GROUP BY JOBTYPE_CD                  '
              +' ) A,                                    '
              +' (                                       '
              +'    SELECT JOBTYPE_CD JOB,COUNT(ID) CNT_1 '
              +'    FROM GAINSAMT                         '
              +'    WHERE RET_DTE >= ''' + DateToStr2(DTP1.Date) + ''' AND RET_DTE <= ''' + DateToStr2(DTP2.Date) + ''' '
              +'    GROUP BY JOBTYPE_CD                  '
              +' ) B,                                    '
              +' ( SELECT DISTINCT JOBTYPE_CD FROM GAINSAMT ) C '
              +' WHERE A.JOB =* C.JOBTYPE_CD             '
              +' AND   B.JOB =* C.JOBTYPE_CD '
              +' AND   LTRIM(RTRIM(C.JOBTYPE_CD)) IS NOT NULL '
              +' ORDER BY JOBTYPE_CD';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
