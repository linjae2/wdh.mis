//------------------------------------------------------------------------------
// 프로그램명 : (주차수입) 입금 통보서인쇄(GA9452S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9452T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Db, DBClient, Grids, DBGrids, ADODB;

type
  TGA9452S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    Label12: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    Label1: TLabel;
    DS1: TDataSource;
    DBGrid1: TDBGrid;
    DTPCur: TDateTimePicker;
    CDSet1: TADOQuery;
    CDSet1TOTAL: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbt_printClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9452S: TGA9452S;

implementation

uses GA9452B, mUtils, GADMCOT;

{$R *.DFM}

procedure TGA9452S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA9452S := nil;
  Action := caFree;
end;

procedure TGA9452S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA9452S.FormCreate(Sender: TObject);
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTP2.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  DTPCur.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

end;

procedure TGA9452S.bbt_printClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCDT9452					|
    //	Description	: (주차수입) 입금 통보서을 조회한다.			|
    //	Relational Table: GAVEHCDT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT SUM(TOTAL) TOTAL FROM GAVEHCDT '
              +' WHERE DTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    if CDSet1.IsEmpty then
    begin
      ShowMessage('출력할 자료가 없습니다.');
      exit;
    end;
      
    GA9452R := TGA9452R.create(Application);

    //한글금액
    GA9452R.QRLabelMM1.Caption := To_KorNumber(CDSet1.FieldByName('TOTAL').AsInteger)+'원정';
    GA9452R.QRLabelMM2.Caption := GA9452R.QRLabelMM1.Caption ;
    GA9452R.QRLabelMM3.Caption := GA9452R.QRLabelMM1.Caption ;


    if DTP1.Date = DTP2.Date then
    begin
       GA9452R.QRLabelTerm11.Caption := '( ' + DateToStr(DTP1.Date) + ' 일분 )' ;
       GA9452R.QRLabelTerm12.Caption := GA9452R.QRLabelTerm11.Caption ;
       GA9452R.QRLabelTerm13.Caption := GA9452R.QRLabelTerm11.Caption ;

       GA9452R.QRLabelTerm21.Caption := '' ;
       GA9452R.QRLabelTerm22.Caption := GA9452R.QRLabelTerm21.Caption ;
       GA9452R.QRLabelTerm23.Caption := GA9452R.QRLabelTerm21.Caption ;
    end
    else
    begin
       GA9452R.QRLabelTerm11.Caption := '( ' + DateToStr(DTP1.Date) + ' 부터 )' ;
       GA9452R.QRLabelTerm12.Caption := GA9452R.QRLabelTerm11.Caption ;
       GA9452R.QRLabelTerm13.Caption := GA9452R.QRLabelTerm11.Caption ;

       GA9452R.QRLabelTerm21.Caption := '( ' + DateToStr(DTP2.Date) + ' 일분 )' ;
       GA9452R.QRLabelTerm22.Caption := GA9452R.QRLabelTerm21.Caption ;
       GA9452R.QRLabelTerm23.Caption := GA9452R.QRLabelTerm21.Caption ;
    end;

    GA9452R.QRLabelNM1.Caption :=  s_UserNm ;
    GA9452R.QRLabelNM2.Caption :=  GA9452R.QRLabelNM1.Caption ;
    GA9452R.QRLabelNM3.Caption :=  GA9452R.QRLabelNM1.Caption ;

    GA9452R.QRLabelDate1.Caption := DateToStr(DTPCur.Date);
    GA9452R.QRLabelDate2.Caption := GA9452R.QRLabelDate1.Caption ;
    GA9452R.QRLabelDate3.Caption := GA9452R.QRLabelDate1.Caption ;


 {  GA9452R.QRLabelCur.Caption := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,1,4)
                               +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,5,2)
                               +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value,7,2);

 }
    Screen.Cursor := crDefault ;//모래시계끝
    GA9452R.QuickRep1.Preview;
    GA9452R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

end.
