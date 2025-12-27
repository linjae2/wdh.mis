unit GA9202_1B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGA9202_1R = class(TForm)
    QuickRep1: TQuickRep;
    DetailBand1: TQRBand;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape10: TQRShape;
    QRShape17: TQRShape;
    QRShape16: TQRShape;
    QRShape34: TQRShape;
    PageFooterBand1: TQRBand;
    QRBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRlbl_dept: TQRLabel;
    QRLabel1: TQRLabel;
    QRShape45: TQRShape;
    QRShp_6: TQRShape;
    QRLbl_6: TQRLabel;
    QRShp_5: TQRShape;
    QRShp_4: TQRShape;
    QRShp_3: TQRShape;
    QRShp_2: TQRShape;
    QRShp_1: TQRShape;
    QRShp_7: TQRShape;
    QRlbl_1: TQRLabel;
    QRlbl_2: TQRLabel;
    QRlbl_3: TQRLabel;
    QRlbl_4: TQRLabel;
    QRlbl_5: TQRLabel;
    QRBand2: TQRBand;
    QRLabel11: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel34: TQRLabel;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRLabel55: TQRLabel;
    QRShape4: TQRShape;
    QRShape14: TQRShape;
    QRLabel3: TQRLabel;
    QRShape9: TQRShape;
    day1: TQRLabel;
    day2: TQRLabel;
    day4: TQRLabel;
    day3: TQRLabel;
    day5: TQRLabel;
    day6: TQRLabel;
    day7: TQRLabel;
    day8: TQRLabel;
    day9: TQRLabel;
    day10: TQRLabel;
    day13: TQRLabel;
    day11: TQRLabel;
    day14: TQRLabel;
    day15: TQRLabel;
    day16: TQRLabel;
    day17: TQRLabel;
    day18: TQRLabel;
    day19: TQRLabel;
    day21: TQRLabel;
    day20: TQRLabel;
    day22: TQRLabel;
    day23: TQRLabel;
    day24: TQRLabel;
    day25: TQRLabel;
    day26: TQRLabel;
    day27: TQRLabel;
    day29: TQRLabel;
    day28: TQRLabel;
    day30: TQRLabel;
    day31: TQRLabel;
    day12: TQRLabel;
    QRShape12: TQRShape;
    week1: TQRLabel;
    week2: TQRLabel;
    week4: TQRLabel;
    week3: TQRLabel;
    week5: TQRLabel;
    week6: TQRLabel;
    week7: TQRLabel;
    week8: TQRLabel;
    week9: TQRLabel;
    week10: TQRLabel;
    week12: TQRLabel;
    week11: TQRLabel;
    week13: TQRLabel;
    week14: TQRLabel;
    week15: TQRLabel;
    week16: TQRLabel;
    week17: TQRLabel;
    week18: TQRLabel;
    week20: TQRLabel;
    week19: TQRLabel;
    week21: TQRLabel;
    week22: TQRLabel;
    week23: TQRLabel;
    week24: TQRLabel;
    week25: TQRLabel;
    week26: TQRLabel;
    week28: TQRLabel;
    week27: TQRLabel;
    week29: TQRLabel;
    week30: TQRLabel;
    week31: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape13: TQRShape;
    QRShape20: TQRShape;
    QRShape26: TQRShape;
    gubn4: TQRLabel;
    gubn5: TQRLabel;
    gubn6: TQRLabel;
    gubn7: TQRLabel;
    gubn8: TQRLabel;
    gubn9: TQRLabel;
    gubn10: TQRLabel;
    gubn13: TQRLabel;
    gubn11: TQRLabel;
    gubn14: TQRLabel;
    gubn15: TQRLabel;
    gubn16: TQRLabel;
    gubn17: TQRLabel;
    gubn18: TQRLabel;
    gubn19: TQRLabel;
    gubn21: TQRLabel;
    gubn20: TQRLabel;
    gubn22: TQRLabel;
    gubn23: TQRLabel;
    gubn24: TQRLabel;
    gubn25: TQRLabel;
    gubn26: TQRLabel;
    gubn27: TQRLabel;
    gubn29: TQRLabel;
    gubn28: TQRLabel;
    gubn30: TQRLabel;
    gubn31: TQRLabel;
    gubn12: TQRLabel;
    gubn3: TQRLabel;
    gubn2: TQRLabel;
    gubn1: TQRLabel;
    QRShape81: TQRShape;
    QRShape82: TQRShape;
    QRShape83: TQRShape;
    QRShape84: TQRShape;
    QRShape85: TQRShape;
    QRShape86: TQRShape;
    QRShape87: TQRShape;
    QRShape88: TQRShape;
    QRShape89: TQRShape;
    QRShape90: TQRShape;
    QRShape91: TQRShape;
    QRShape92: TQRShape;
    QRShape93: TQRShape;
    QRShape94: TQRShape;
    QRShape95: TQRShape;
    QRShape96: TQRShape;
    QRShape97: TQRShape;
    QRShape98: TQRShape;
    QRShape99: TQRShape;
    QRShape100: TQRShape;
    QRShape101: TQRShape;
    QRShape102: TQRShape;
    QRShape103: TQRShape;
    QRShape104: TQRShape;
    QRShape105: TQRShape;
    QRShape106: TQRShape;
    QRShape107: TQRShape;
    QRShape108: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRShape15: TQRShape;
    QRShape19: TQRShape;
    QRShape23: TQRShape;
    QRShape28: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape42: TQRShape;
    QRShape44: TQRShape;
    QRShape46: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRShape61: TQRShape;
    QRShape62: TQRShape;
    QRShape63: TQRShape;
    QRShape64: TQRShape;
    QRShape7: TQRShape;
    QRShape52: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    ADOQuery2: TADOQuery;
    QRLabel24: TQRLabel;
    QRLabel28: TQRLabel;
    ChildBand1: TQRChildBand;
    QRLabel12: TQRLabel;
    QRShape18: TQRShape;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRShape11: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape27: TQRShape;
    QRShape41: TQRShape;
    QRShape43: TQRShape;
    QRLabel19: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel23: TQRLabel;
    QRShape65: TQRShape;
    QRShape77: TQRShape;
    QRShape53: TQRShape;
    QRShape66: TQRShape;
    QRShape67: TQRShape;
    QRShape68: TQRShape;
    QRShape69: TQRShape;
    QRShape70: TQRShape;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRShape71: TQRShape;
    QRLabel33: TQRLabel;
    QRShape72: TQRShape;
    QRLabel36: TQRLabel;
    QRLabel35: TQRLabel;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    nCount, nCnt, nCount1, nCnt1 : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9202_1R: TGA9202_1R;

implementation

uses GA9202T, GADMCOT;

{$R *.dfm}

procedure TGA9202_1R.QuickRep1NeedData(Sender: TObject;
  var MoreData: Boolean);
var
     i: integer;

     aq01, aq02: TADOQuery;
     v_meddept, v_dutydate       : String;           //단순 select

begin


  if Trim(GA9202S.cb_deptcd.Text) <> '' then
    v_meddept := GA9202S.cb_deptcd.ColumnItems[GA9202S.cb_deptcd.ItemIndex,1];

  // 근무표 년월, 근무표의 날짜는 무조건 그달의 1일로 들어 있습니다. ㅂㅎㅅ
  if StrToInt(GA9202S.se_Month.text) < 10 then
    v_dutydate := GA9202S.se_Year.Text +  '0' + IntToStr(StrToInt(GA9202S.se_Month.Text))
  else
    v_dutydate := GA9202S.se_Year.Text + GA9202S.se_Month.Text ;


  aq01 := TADOQuery.Create(Application);
  aq02 := TADOQuery.Create(Application);

  aq01.Connection := GADMCOS.ADOConn;
  aq02.Connection := GADMCOS.ADOConn;

   // 가족내역
//   Sql.ADD('
{
   aq01.SQL.Text := 'SELECT ID, SUBSTRING(ONWTCH_DTE,1,6)   MON, '
      + #13 + 'SUM(CONVERT(INTEGER,ONWTCH_CD)) D_WORK1,'
      + #13 + 'SUM(CONVERT(INTEGER,HOLI_YN)) N_WORK1,'
      + #13 + 'SUM(CONVERT(INTEGER,SAT_CD)) S_WORK1'
      + #13 + 'FROM GADANGPT'
      + #13 + ' WHERE ONWTCH_DTE LIKE ''' + Trim(v_dutydate) + '%'' '
      + #13 + '   AND ONWTCH_PLC = ''' + Trim(v_meddept) + ''' '
      + #13 + ' GROUP BY ID,SUBSTRING(ONWTCH_DTE,1,6)'
      + #13 + ' ORDER BY ID,SUBSTRING(ONWTCH_DTE,1,6)';
   aq01.Open;
}
  with aq01 do
  begin
     Sql.Clear;
      Sql.ADD('SELECT ID, SUBSTRING(ONWTCH_DTE,1,6)   MON,          ');
      Sql.ADD('SUM(CONVERT(INTEGER,ONWTCH_CD)) D_WORK1,             ');
      Sql.ADD('SUM(CONVERT(INTEGER,HOLI_YN)) N_WORK1,               ');
      Sql.ADD('SUM(CONVERT(INTEGER,SAT_CD)) S_WORK1                 ');
      Sql.ADD('FROM GADANGPT                                        ');
      Sql.ADD(' WHERE ONWTCH_DTE LIKE ''' + Trim(v_dutydate) + '%'' ');
      if Trim(GA9202S.cb_deptcd.Text) <> '' then
        Sql.ADD('   AND ONWTCH_PLC = ''' + Trim(v_meddept) + '''      ');
      Sql.ADD(' GROUP BY ID,SUBSTRING(ONWTCH_DTE,1,6)               ');
      Sql.ADD(' ORDER BY ID,SUBSTRING(ONWTCH_DTE,1,6)               ');
      Open;
  end;

  with aq02 do
  begin
     Sql.Clear;
      Sql.ADD('SELECT SUBSTRING(ONWTCH_DTE,1,6)   MON,              ');
      Sql.ADD('SUM(CONVERT(INTEGER,ONWTCH_CD)) D_WORK1,             ');
      Sql.ADD('SUM(CONVERT(INTEGER,HOLI_YN)) N_WORK1,               ');
      Sql.ADD('SUM(CONVERT(INTEGER,SAT_CD)) S_WORK1                 ');
      Sql.ADD('FROM GADANGPT                                        ');
      Sql.ADD(' WHERE ONWTCH_DTE LIKE ''' + Trim(v_dutydate) + '%'' ');
      if Trim(GA9202S.cb_deptcd.Text) <> '' then
        Sql.ADD('   AND ONWTCH_PLC = ''' + Trim(v_meddept) + '''      ');
      Sql.ADD(' GROUP BY SUBSTRING(ONWTCH_DTE,1,6)               ');
      Sql.ADD(' ORDER BY SUBSTRING(ONWTCH_DTE,1,6)               ');
      Open;
  end;

  if (nCnt >= nCount) then
  begin
    QRLabel6.Caption := GA9202S.CDSet1CODNAME.Value;
    QRLabel7.Caption := GA9202S.CDSet1NM.Value;
    QRLabel8.Caption := GA9202S.CDSet1ID.Value;   // 개인번호
    QRLabel9.Caption := GA9202S.CDSet1CODNAME1.Value;
    QRLabel36.Caption := IntToStr(nCount);

    gubn1.Caption := '';
    gubn2.Caption := '';
    gubn3.Caption := '';
    gubn4.Caption := '';
    gubn5.Caption := '';
    gubn6.Caption := '';
    gubn7.Caption := '';
    gubn8.Caption := '';
    gubn9.Caption := '';
    gubn10.Caption := '';
    gubn11.Caption := '';
    gubn12.Caption := '';
    gubn13.Caption := '';
    gubn14.Caption := '';
    gubn15.Caption := '';
    gubn16.Caption := '';
    gubn17.Caption := '';
    gubn18.Caption := '';
    gubn19.Caption := '';
    gubn20.Caption := '';
    gubn21.Caption := '';
    gubn22.Caption := '';
    gubn23.Caption := '';
    gubn24.Caption := '';
    gubn25.Caption := '';
    gubn26.Caption := '';
    gubn27.Caption := '';
    gubn28.Caption := '';
    gubn29.Caption := '';
    gubn30.Caption := '';
    gubn31.Caption := '';

    QRLabel5.Caption := '';
    QRLabel4.Caption := '';
    QRLabel2.Caption := '';

    QRLabel29.Caption := '';
    QRLabel30.Caption := '';
    QRLabel31.Caption := '';


    if aq01.RecordCount > 0 then
    begin
      aq01.First;
      While Not aq01.Eof do
      begin
        if QRLabel8.Caption = aq01.FieldByName('ID').AsString then
        begin
           QRLabel5.Caption := aq01.FieldByName('D_WORK1').AsString;
           QRLabel4.Caption := aq01.FieldByName('N_WORK1').AsString;
           QRLabel2.Caption := aq01.FieldByName('S_WORK1').AsString;
        end;
{
        else
        begin
           QRLabel5.Caption := '';
           QRLabel4.Caption := '';
           QRLabel2.Caption := '';
        end;
}
      aq01.Next;
      end;
   end;
//   aq01.Destroy;

    if aq02.RecordCount > 0 then
    begin
      aq02.First;
      While Not aq02.Eof do
      begin
        QRLabel29.Caption := aq02.FieldByName('D_WORK1').AsString;
        QRLabel30.Caption := aq02.FieldByName('N_WORK1').AsString;
        QRLabel31.Caption := aq02.FieldByName('S_WORK1').AsString;
        aq02.Next;
      end;
    end;

    if GA9202S.CDSet2.RecordCount > 0 then
    begin
      GA9202S.CDSet2.First;
      While Not GA9202S.CDSet2.Eof do
      begin
          if QRLabel8.Caption = GA9202S.CDSet2ID.Value then
          begin
             if GA9202S.CDSet2DAY.Value = '01' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn1.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn1.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn1.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn1.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn1.Caption := 'B'
                else gubn1.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '02' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn2.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn2.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn2.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn2.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn2.Caption := 'B'
                else gubn2.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '03' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn3.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn3.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn3.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn3.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn3.Caption := 'B'
                else gubn3.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '04' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn4.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn4.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn4.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn4.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn4.Caption := 'B'
                else gubn4.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '05' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn5.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn5.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn5.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn5.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn5.Caption := 'B'
                else gubn5.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '06' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn6.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn6.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn6.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn6.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn6.Caption := 'B'
                else gubn6.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '07' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn7.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn7.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn7.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn7.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn7.Caption := 'B'
                else gubn7.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '08' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn8.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn8.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn8.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn8.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn8.Caption := 'B'
                else gubn8.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '09' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn9.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn9.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn9.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn9.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn9.Caption := 'B'
                else gubn9.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '10' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn10.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn10.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn10.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn10.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn10.Caption := 'B'
                else gubn10.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '11' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn11.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn11.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn11.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn11.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn11.Caption := 'B'
                else gubn11.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '12' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn12.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn12.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn12.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn12.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn12.Caption := 'B'
                else gubn12.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '13' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn13.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn13.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn13.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn13.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn13.Caption := 'B'
                else gubn13.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '14' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn14.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn14.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn14.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn14.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn14.Caption := 'B'
                else gubn14.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '15' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn15.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn15.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn15.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn15.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn15.Caption := 'B'
                else gubn15.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '16' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn16.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn16.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn16.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn16.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn16.Caption := 'B'
                else gubn16.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '17' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn17.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn17.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn17.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn17.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn17.Caption := 'B'
                else gubn17.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '18' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn18.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn18.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn18.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn18.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn18.Caption := 'B'
                else gubn18.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '19' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn19.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn19.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn19.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn19.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn19.Caption := 'B'
                else gubn19.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '20' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn20.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn20.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn20.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn20.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn20.Caption := 'B'
                else gubn20.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '21' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn21.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn21.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn21.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn21.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn21.Caption := 'B'
                else gubn21.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '22' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn22.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn22.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn22.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn22.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn22.Caption := 'B'
                else gubn22.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '23' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn23.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn23.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn23.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn23.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn23.Caption := 'B'
                else gubn23.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '24' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn24.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn24.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn24.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn24.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn24.Caption := 'B'
                else gubn24.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '25' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn25.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn25.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn25.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn25.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn25.Caption := 'B'
                else gubn25.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '26' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn26.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn26.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn26.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn26.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn26.Caption := 'B'
                else gubn26.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '27' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn27.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn27.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn27.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn27.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn27.Caption := 'B'
                else gubn27.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '28' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn28.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn28.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn28.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn28.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn28.Caption := 'B'
                else gubn28.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '29' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn29.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn29.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn29.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn29.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn29.Caption := 'B'
                else gubn29.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '30' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn30.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn30.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn30.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn30.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn30.Caption := 'B'
                else gubn30.Caption := ' ';
             end
             else if GA9202S.CDSet2DAY.Value = '31' then
             begin
                if GA9202S.CDSet2D_WORK.Value <> ' ' then gubn31.Caption := 'D'
                else if GA9202S.CDSet2N_WORK.Value <> ' ' then gubn31.Caption := 'N'
                else if GA9202S.CDSet2S_WORK.Value <> ' ' then gubn31.Caption := 'S'
                else if GA9202S.CDSet2A_WORK.Value <> ' ' then gubn31.Caption := 'A'
                else if GA9202S.CDSet2B_WORK.Value <> ' ' then gubn31.Caption := 'B'
                else gubn31.Caption := ' ';
             end;
          end;
      GA9202S.CDSet2.Next;
      end;
    end;
    inc(nCount);
    GA9202S.CDSet1.Next;

    MoreData := True;
 end;
{
  else
  begin
    if (nCount < 6)then
    //if (nCnt < 5) and (nCount < 6)then
    begin
    QRLabel6.Caption := '';
    QRLabel7.Caption := '';

     inc(nCount);
     MoreData := True;
    end
    else
    begin
     MoreData := False;
    end;
  end;
}
//  aq01.Destroy;

//    i := 0;
{
    if GA9202S.StringGrid1.RowCount > i then
      MoreData := True
    else
      MoreData := False;

    if MoreData = True then
}
{
    if GA9202S.StringGrid1.RowCount > i then
    begin
      day1.Caption := GA9202S.StringGrid1.Cells[2,0];
      day2.Caption := GA9202S.StringGrid1.Cells[3,0];
      day3.Caption := GA9202S.StringGrid1.Cells[4,0];
      day4.Caption := GA9202S.StringGrid1.Cells[5,0];
      day5.Caption := GA9202S.StringGrid1.Cells[6,0];
      day6.Caption := GA9202S.StringGrid1.Cells[7,0];
      day7.Caption := GA9202S.StringGrid1.Cells[8,0];
      day8.Caption := GA9202S.StringGrid1.Cells[9,0];
      day9.Caption := GA9202S.StringGrid1.Cells[10,0];
      day10.Caption := GA9202S.StringGrid1.Cells[11,0];
      day11.Caption := GA9202S.StringGrid1.Cells[12,0];
      day12.Caption := GA9202S.StringGrid1.Cells[13,0];
      day13.Caption := GA9202S.StringGrid1.Cells[14,0];
      day14.Caption := GA9202S.StringGrid1.Cells[15,0];
      day15.Caption := GA9202S.StringGrid1.Cells[16,0];
      day16.Caption := GA9202S.StringGrid1.Cells[17,0];
      day17.Caption := GA9202S.StringGrid1.Cells[18,0];
      day18.Caption := GA9202S.StringGrid1.Cells[19,0];
      day19.Caption := GA9202S.StringGrid1.Cells[20,0];
      day20.Caption := GA9202S.StringGrid1.Cells[21,0];
      day21.Caption := GA9202S.StringGrid1.Cells[22,0];
      day22.Caption := GA9202S.StringGrid1.Cells[23,0];
      day23.Caption := GA9202S.StringGrid1.Cells[24,0];
      day24.Caption := GA9202S.StringGrid1.Cells[25,0];
      day25.Caption := GA9202S.StringGrid1.Cells[26,0];
      day26.Caption := GA9202S.StringGrid1.Cells[27,0];
      day27.Caption := GA9202S.StringGrid1.Cells[28,0];
      day28.Caption := GA9202S.StringGrid1.Cells[29,0];
      day29.Caption := GA9202S.StringGrid1.Cells[30,0];
      day30.Caption := GA9202S.StringGrid1.Cells[31,0];
      day31.Caption := GA9202S.StringGrid1.Cells[32,0];

      week1.Caption := GA9202S.StringGrid1.Cells[2,1];
      week2.Caption := GA9202S.StringGrid1.Cells[3,1];
      week3.Caption := GA9202S.StringGrid1.Cells[4,1];
      week4.Caption := GA9202S.StringGrid1.Cells[5,1];
      week5.Caption := GA9202S.StringGrid1.Cells[6,1];
      week6.Caption := GA9202S.StringGrid1.Cells[7,1];
      week7.Caption := GA9202S.StringGrid1.Cells[8,1];
      week8.Caption := GA9202S.StringGrid1.Cells[9,1];
      week9.Caption := GA9202S.StringGrid1.Cells[10,1];
      week10.Caption := GA9202S.StringGrid1.Cells[11,1];
      week11.Caption := GA9202S.StringGrid1.Cells[12,1];
      week12.Caption := GA9202S.StringGrid1.Cells[13,1];
      week13.Caption := GA9202S.StringGrid1.Cells[14,1];
      week14.Caption := GA9202S.StringGrid1.Cells[15,1];
      week15.Caption := GA9202S.StringGrid1.Cells[16,1];
      week16.Caption := GA9202S.StringGrid1.Cells[17,1];
      week17.Caption := GA9202S.StringGrid1.Cells[18,1];
      week18.Caption := GA9202S.StringGrid1.Cells[19,1];
      week19.Caption := GA9202S.StringGrid1.Cells[20,1];
      week20.Caption := GA9202S.StringGrid1.Cells[21,1];
      week21.Caption := GA9202S.StringGrid1.Cells[22,1];
      week22.Caption := GA9202S.StringGrid1.Cells[23,1];
      week23.Caption := GA9202S.StringGrid1.Cells[24,1];
      week24.Caption := GA9202S.StringGrid1.Cells[25,1];
      week25.Caption := GA9202S.StringGrid1.Cells[26,1];
      week26.Caption := GA9202S.StringGrid1.Cells[27,1];
      week27.Caption := GA9202S.StringGrid1.Cells[28,1];
      week28.Caption := GA9202S.StringGrid1.Cells[29,1];
      week29.Caption := GA9202S.StringGrid1.Cells[30,1];
      week30.Caption := GA9202S.StringGrid1.Cells[31,1];
      week31.Caption := GA9202S.StringGrid1.Cells[32,1];

      inc(i);
      MoreData := True;
    end
    else
    begin
      MoreData := False;
    end;
}
end;

procedure TGA9202_1R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  nCount := 1;
  nCnt := GA9202S.CDSet1.RecordCount;
  nCount1 := 1;
  nCnt1 := GA9202S.CDSet1.RecordCount;
  GA9202S.CDSet1.First;
  GA9202S.CDSet2.First;

  
end;

procedure TGA9202_1R.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
{
var
   aq01: TADOQuery;
   v_meddept, v_dutydate       : String;           //단순 select
}
begin
{
  if Trim(GA9202S.cb_deptcd.Text) <> '' then
    v_meddept := GA9202S.cb_deptcd.ColumnItems[GA9202S.cb_deptcd.ItemIndex,1];

  // 근무표 년월, 근무표의 날짜는 무조건 그달의 1일로 들어 있습니다. ㅂㅎㅅ
  if StrToInt(GA9202S.se_Month.text) < 10 then
    v_dutydate := GA9202S.se_Year.Text +  '0' + IntToStr(StrToInt(GA9202S.se_Month.Text))
  else
    v_dutydate := GA9202S.se_Year.Text + GA9202S.se_Month.Text ;


  aq01 := TADOQuery.Create(Application);
  aq01.Connection := GADMCOS.ADOConn;

   // 가족내역
   aq01.SQL.Text := 'SELECT ID, SUBSTRING(ONWTCH_DTE,1,6)   MON, '
      + #13 + 'SUM(CONVERT(INTEGER,ONWTCH_CD)) D_WORK1,'
      + #13 + 'SUM(CONVERT(INTEGER,HOLI_YN)) N_WORK1,'
      + #13 + 'SUM(CONVERT(INTEGER,SAT_CD)) S_WORK1'
      + #13 + 'FROM GADANGPT'
      + #13 + ' WHERE ONWTCH_DTE LIKE ''' + Trim(v_dutydate) + '%'' '
      + #13 + '   AND ONWTCH_PLC = ''' + Trim(v_meddept) + ''' '
      + #13 + ' GROUP BY ID,SUBSTRING(ONWTCH_DTE,1,6)'
      + #13 + ' ORDER BY ID,SUBSTRING(ONWTCH_DTE,1,6)';

   aq01.Open;

   if not aq01.Eof then
   begin
      if QRLabel8.Caption = aq01.FieldByName('ID').AsString then
      begin
         QRLabel5.Caption := aq01.FieldByName('D_WORK1').AsString;
         QRLabel4.Caption := aq01.FieldByName('N_WORK1').AsString;
         QRLabel2.Caption := aq01.FieldByName('S_WORK1').AsString;
         aq01.Next;
      end
      else
      begin
         QRLabel5.Caption := '';
         QRLabel4.Caption := '';
         QRLabel2.Caption := '';
      end;
   end
   else
   begin
     QRLabel5.Caption := '';
     QRLabel4.Caption := '';
     QRLabel2.Caption := '';
   end;
   aq01.Destroy;
}
end;

procedure TGA9202_1R.DetailBand1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
{
var
   aq01: TADOQuery;
   v_meddept, v_dutydate       : String;           //단순 select
}
begin
{
  if Trim(GA9202S.cb_deptcd.Text) <> '' then
    v_meddept := GA9202S.cb_deptcd.ColumnItems[GA9202S.cb_deptcd.ItemIndex,1];

  // 근무표 년월, 근무표의 날짜는 무조건 그달의 1일로 들어 있습니다. ㅂㅎㅅ
  if StrToInt(GA9202S.se_Month.text) < 10 then
    v_dutydate := GA9202S.se_Year.Text +  '0' + IntToStr(StrToInt(GA9202S.se_Month.Text))
  else
    v_dutydate := GA9202S.se_Year.Text + GA9202S.se_Month.Text ;


  aq01 := TADOQuery.Create(Application);
  aq01.Connection := GADMCOS.ADOConn;

   // 가족내역
   aq01.SQL.Text := 'SELECT ID, SUBSTRING(ONWTCH_DTE,1,6)   MON, '
      + #13 + 'SUM(CONVERT(INTEGER,ONWTCH_CD)) D_WORK1,'
      + #13 + 'SUM(CONVERT(INTEGER,HOLI_YN)) N_WORK1,'
      + #13 + 'SUM(CONVERT(INTEGER,SAT_CD)) S_WORK1'
      + #13 + 'FROM GADANGPT'
      + #13 + ' WHERE ONWTCH_DTE LIKE ''' + Trim(v_dutydate) + '%'' '
//      + #13 + '   AND ONWTCH_PLC = ''' + Trim(v_meddept) + ''' '
      + #13 + ' GROUP BY ID,SUBSTRING(ONWTCH_DTE,1,6)'
      + #13 + ' ORDER BY ID,SUBSTRING(ONWTCH_DTE,1,6)';

   aq01.Open;

   GA9202S.CDSet1.First;

   if not aq01.Eof then
   begin
      if (nCnt1 >= nCount1) then
      begin
        QRLabel8.Caption := GA9202S.CDSet1ID.Value;   // 개인번호
        if QRLabel8.Caption = aq01.FieldByName('ID').AsString then
        begin
           QRLabel5.Caption := aq01.FieldByName('D_WORK1').AsString;
           QRLabel4.Caption := aq01.FieldByName('N_WORK1').AsString;
           QRLabel2.Caption := aq01.FieldByName('S_WORK1').AsString;
           aq01.Next;
        end
        else
        begin
           QRLabel5.Caption := '';
           QRLabel4.Caption := '';
           QRLabel2.Caption := '';
        end;
      inc(nCount1);
      GA9202S.CDSet1.Next;
      end;
   end
   else
   begin
     QRLabel5.Caption := '';
     QRLabel4.Caption := '';
     QRLabel2.Caption := '';
   end;
   aq01.Destroy;
}

end;

end.
