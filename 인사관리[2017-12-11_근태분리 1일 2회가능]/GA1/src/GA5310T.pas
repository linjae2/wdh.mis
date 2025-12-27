unit GA5310T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, DBGrids, Db, DBClient, ADODB;

type
  TGA5310S = class(TForm)
    bbt_close: TBitBtn;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    lb_1: TLabel;
    CDSet1: TADOQuery;
    CDSet1DTE: TStringField;
    CDSet1Lu_CLS_CD: TStringField;
    CDSet1CLS_CD: TStringField;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA5310S: TGA5310S;

implementation

uses
    GADMCOT, mUtils, GA5300T    ;

{$R *.DFM}

procedure TGA5310S.bbt_closeClick(Sender: TObject);
begin
     Close;
end;

procedure TGA5310S.FormShow(Sender: TObject);
var
   sString, sYYMM, sCLS_CD, sID : string ;
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet003.Active := True;
    
    //조회한 직원의 성명과 개인번호를 보여준다.
    lb_1.Caption :=  '개인번호 : '
                   +  GA5300S.dbgd_1.Columns[4].Field.AsString
                   + '    성명 : '
                   + GA5300S.dbgd_1.Columns[3].Field.AsString ;

    //조회할 개인번호를 얻는다
    sID := GA5300S.dbgd_1.Columns[4].Field.AsString;
    //조회할 근태년월을 얻는다
    sYYMM := IntToStr(GA5300S.dbgd_1.SelectedIndex-5);
       {월의 자릿수가 1자리면서 값이 10보다 작을때 앞에 '0'을 붙여주기 위해}
       if ( Length(sYYMM) = 1 ) then
          sYYMM := '0'+sYYMM;
       //년도를 앞에 붙인다
       sYYMM := GA5300S.SpinEditYY.Text + sYYMM;
    //조회할 근태구분을 얻는다
    sCLS_CD := GA5300S.dbgd_1.Columns[18].Field.AsString;

    //---------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAWRKSDT5310					|
    //	Description	: 연간근태현황(월별상세)을 조회한다.			|
    //	Relational Table: GAWRKSAT, GAINSAMT, GAWRKSDT,				|
    //---------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT '
              +'    B.DTE	DTE,      '
              +'    B.CLS_CD CLS_CD  '
              +' FROM GAWRKSAT A, GAWRKSDT B, GAINSAMT C '
              +' WHERE A.ID = B.ID '
              +' AND C.ID = B.ID   '
              +' AND A.SDTE = B.SDTE '
              +' AND SUBSTRING(B.DTE,1,6) = ''' + sYYMM + ''' '
              +' AND C.ID = ''' + sID + ''' '
              +' AND B.CLS_CD = ''' + sCLS_CD + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
