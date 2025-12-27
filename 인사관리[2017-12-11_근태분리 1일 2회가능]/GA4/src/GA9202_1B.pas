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
    QRShape73: TQRShape;
    QRShape74: TQRShape;
    QRShape75: TQRShape;
    QRShape76: TQRShape;
    QRShape78: TQRShape;
    QRShape79: TQRShape;
    QRShape80: TQRShape;
    QRShape109: TQRShape;
    QRShape110: TQRShape;
    QRShape111: TQRShape;
    QRShape112: TQRShape;
    QRShape113: TQRShape;
    QRShape114: TQRShape;
    QRShape115: TQRShape;
    QRShape116: TQRShape;
    QRShape117: TQRShape;
    QRShape118: TQRShape;
    QRShape119: TQRShape;
    QRShape120: TQRShape;
    QRShape121: TQRShape;
    QRShape122: TQRShape;
    QRShape123: TQRShape;
    QRShape124: TQRShape;
    QRShape67: TQRShape;
    QRShape68: TQRShape;
    QRShape69: TQRShape;
    QRShape125: TQRShape;
    QRShape126: TQRShape;
    QRShape127: TQRShape;
    QRShape128: TQRShape;
    QRShape129: TQRShape;
    QRShape130: TQRShape;
    QRShape131: TQRShape;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
    QRLabel58: TQRLabel;
    QRLabel59: TQRLabel;
    QRLabel60: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRLabel96: TQRLabel;
    QRLabel97: TQRLabel;
    QRLabel98: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRLabel101: TQRLabel;
    QRLabel102: TQRLabel;
    QRLabel103: TQRLabel;
    QRLabel104: TQRLabel;
    QRLabel105: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel111: TQRLabel;
    QRLabel112: TQRLabel;
    QRLabel113: TQRLabel;
    QRLabel114: TQRLabel;
    QRLabel115: TQRLabel;
    QRLabel116: TQRLabel;
    QRLabel117: TQRLabel;
    QRLabel118: TQRLabel;
    QRLabel119: TQRLabel;
    QRLabel120: TQRLabel;
    QRLabel121: TQRLabel;
    QRLabel122: TQRLabel;
    QRLabel123: TQRLabel;
    QRLabel124: TQRLabel;
    QRLabel125: TQRLabel;
    QRLabel126: TQRLabel;
    QRLabel127: TQRLabel;
    QRLabel128: TQRLabel;
    QRLabel129: TQRLabel;
    QRLabel130: TQRLabel;
    QRLabel131: TQRLabel;
    QRLabel132: TQRLabel;
    QRLabel133: TQRLabel;
    QRLabel134: TQRLabel;
    QRLabel135: TQRLabel;
    QRLabel136: TQRLabel;
    QRLabel137: TQRLabel;
    QRLabel138: TQRLabel;
    QRLabel139: TQRLabel;
    QRLabel140: TQRLabel;
    QRLabel141: TQRLabel;
    QRLabel142: TQRLabel;
    QRLabel143: TQRLabel;
    QRLabel144: TQRLabel;
    QRLabel145: TQRLabel;
    QRLabel146: TQRLabel;
    QRLabel147: TQRLabel;
    QRLabel148: TQRLabel;
    QRLabel149: TQRLabel;
    QRLabel150: TQRLabel;
    QRLabel151: TQRLabel;
    QRLabel152: TQRLabel;
    QRLabel153: TQRLabel;
    QRLabel154: TQRLabel;
    QRLabel155: TQRLabel;
    QRLabel156: TQRLabel;
    QRLabel157: TQRLabel;
    QRLabel158: TQRLabel;
    QRLabel159: TQRLabel;
    QRLabel160: TQRLabel;
    QRLabel161: TQRLabel;
    QRShape132: TQRShape;
    QRShape133: TQRShape;
    QRShape134: TQRShape;
    QRLabel162: TQRLabel;
    QRLabel163: TQRLabel;
    QRLabel164: TQRLabel;
    QRLabel165: TQRLabel;
    QRLabel166: TQRLabel;
    QRSysData1: TQRSysData;
    procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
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

     aq01, aq02, aq03: TADOQuery;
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
  aq03 := TADOQuery.Create(Application);

  aq01.Connection := GADMCOS.ADOConn;
  aq02.Connection := GADMCOS.ADOConn;
  aq03.Connection := GADMCOS.ADOConn;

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
        Sql.ADD('   AND ONWTCH_PLC = ''' + Trim(v_meddept) + '''    ');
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
        Sql.ADD('   AND ONWTCH_PLC = ''' + Trim(v_meddept) + '''    ');
      Sql.ADD(' GROUP BY SUBSTRING(ONWTCH_DTE,1,6)                  ');
      Sql.ADD(' ORDER BY SUBSTRING(ONWTCH_DTE,1,6)                  ');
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

      aq01.Next;
      end;
   end;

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

/////2008.06.04 이주희 선생님 요청사항반영////
      QRLabel37.Caption  := GA9202S.StringGrid3.Cells[1,0];
      QRLabel69.Caption  := GA9202S.StringGrid3.Cells[1,1];
      QRLabel100.Caption := GA9202S.StringGrid3.Cells[1,2];
      QRLabel131.Caption := GA9202S.StringGrid3.Cells[1,3];

      QRLabel38.Caption  := GA9202S.StringGrid3.Cells[2,0];
      QRLabel70.Caption  := GA9202S.StringGrid3.Cells[2,1];
      QRLabel101.Caption := GA9202S.StringGrid3.Cells[2,2];
      QRLabel132.Caption := GA9202S.StringGrid3.Cells[2,3];

      QRLabel39.Caption  := GA9202S.StringGrid3.Cells[3,0];
      QRLabel71.Caption  := GA9202S.StringGrid3.Cells[3,1];
      QRLabel102.Caption := GA9202S.StringGrid3.Cells[3,2];
      QRLabel133.Caption := GA9202S.StringGrid3.Cells[3,3];

      QRLabel40.Caption  := GA9202S.StringGrid3.Cells[4,0];
      QRLabel72.Caption  := GA9202S.StringGrid3.Cells[4,1];
      QRLabel103.Caption := GA9202S.StringGrid3.Cells[4,2];
      QRLabel134.Caption := GA9202S.StringGrid3.Cells[4,3];

      QRLabel41.Caption  := GA9202S.StringGrid3.Cells[5,0];
      QRLabel73.Caption  := GA9202S.StringGrid3.Cells[5,1];
      QRLabel104.Caption := GA9202S.StringGrid3.Cells[5,2];
      QRLabel135.Caption := GA9202S.StringGrid3.Cells[5,3];

      QRLabel42.Caption  := GA9202S.StringGrid3.Cells[6,0];
      QRLabel74.Caption  := GA9202S.StringGrid3.Cells[6,1];
      QRLabel105.Caption := GA9202S.StringGrid3.Cells[6,2];
      QRLabel136.Caption := GA9202S.StringGrid3.Cells[6,3];

      QRLabel43.Caption  := GA9202S.StringGrid3.Cells[7,0];
      QRLabel75.Caption  := GA9202S.StringGrid3.Cells[7,1];
      QRLabel106.Caption := GA9202S.StringGrid3.Cells[7,2];
      QRLabel137.Caption := GA9202S.StringGrid3.Cells[7,3];

      QRLabel44.Caption  := GA9202S.StringGrid3.Cells[8,0];
      QRLabel76.Caption  := GA9202S.StringGrid3.Cells[8,1];
      QRLabel107.Caption := GA9202S.StringGrid3.Cells[8,2];
      QRLabel138.Caption := GA9202S.StringGrid3.Cells[8,3];

      QRLabel45.Caption  := GA9202S.StringGrid3.Cells[9,0];
      QRLabel77.Caption  := GA9202S.StringGrid3.Cells[9,1];
      QRLabel108.Caption := GA9202S.StringGrid3.Cells[9,2];
      QRLabel139.Caption := GA9202S.StringGrid3.Cells[9,3];

      QRLabel46.Caption  := GA9202S.StringGrid3.Cells[10,0];
      QRLabel78.Caption  := GA9202S.StringGrid3.Cells[10,1];
      QRLabel109.Caption := GA9202S.StringGrid3.Cells[10,2];
      QRLabel140.Caption := GA9202S.StringGrid3.Cells[10,3];

      QRLabel47.Caption  := GA9202S.StringGrid3.Cells[11,0];
      QRLabel79.Caption  := GA9202S.StringGrid3.Cells[11,1];
      QRLabel110.Caption := GA9202S.StringGrid3.Cells[11,2];
      QRLabel141.Caption := GA9202S.StringGrid3.Cells[11,3];

      QRLabel48.Caption  := GA9202S.StringGrid3.Cells[12,0];
      QRLabel80.Caption  := GA9202S.StringGrid3.Cells[12,1];
      QRLabel111.Caption := GA9202S.StringGrid3.Cells[12,2];
      QRLabel142.Caption := GA9202S.StringGrid3.Cells[12,3];

      QRLabel49.Caption  := GA9202S.StringGrid3.Cells[13,0];
      QRLabel81.Caption  := GA9202S.StringGrid3.Cells[13,1];
      QRLabel112.Caption := GA9202S.StringGrid3.Cells[13,2];
      QRLabel143.Caption := GA9202S.StringGrid3.Cells[13,3];

      QRLabel50.Caption  := GA9202S.StringGrid3.Cells[14,0];
      QRLabel82.Caption  := GA9202S.StringGrid3.Cells[14,1];
      QRLabel113.Caption := GA9202S.StringGrid3.Cells[14,2];
      QRLabel144.Caption := GA9202S.StringGrid3.Cells[14,3];

      QRLabel51.Caption  := GA9202S.StringGrid3.Cells[15,0];
      QRLabel83.Caption  := GA9202S.StringGrid3.Cells[15,1];
      QRLabel114.Caption := GA9202S.StringGrid3.Cells[15,2];
      QRLabel145.Caption := GA9202S.StringGrid3.Cells[15,3];

      QRLabel52.Caption  := GA9202S.StringGrid3.Cells[16,0];
      QRLabel84.Caption  := GA9202S.StringGrid3.Cells[16,1];
      QRLabel115.Caption := GA9202S.StringGrid3.Cells[16,2];
      QRLabel146.Caption := GA9202S.StringGrid3.Cells[16,3];

      QRLabel53.Caption  := GA9202S.StringGrid3.Cells[17,0];
      QRLabel85.Caption  := GA9202S.StringGrid3.Cells[17,1];
      QRLabel116.Caption := GA9202S.StringGrid3.Cells[17,2];
      QRLabel147.Caption := GA9202S.StringGrid3.Cells[17,3];

      QRLabel54.Caption  := GA9202S.StringGrid3.Cells[18,0];
      QRLabel86.Caption  := GA9202S.StringGrid3.Cells[18,1];
      QRLabel117.Caption := GA9202S.StringGrid3.Cells[18,2];
      QRLabel148.Caption := GA9202S.StringGrid3.Cells[18,3];

      QRLabel56.Caption  := GA9202S.StringGrid3.Cells[19,0];
      QRLabel87.Caption  := GA9202S.StringGrid3.Cells[19,1];
      QRLabel118.Caption := GA9202S.StringGrid3.Cells[19,2];
      QRLabel149.Caption := GA9202S.StringGrid3.Cells[19,3];

      QRLabel57.Caption  := GA9202S.StringGrid3.Cells[20,0];
      QRLabel88.Caption  := GA9202S.StringGrid3.Cells[20,1];
      QRLabel119.Caption := GA9202S.StringGrid3.Cells[20,2];
      QRLabel150.Caption := GA9202S.StringGrid3.Cells[20,3];

      QRLabel58.Caption  := GA9202S.StringGrid3.Cells[21,0];
      QRLabel89.Caption  := GA9202S.StringGrid3.Cells[21,1];
      QRLabel120.Caption := GA9202S.StringGrid3.Cells[21,2];
      QRLabel151.Caption := GA9202S.StringGrid3.Cells[21,3];

      QRLabel59.Caption  := GA9202S.StringGrid3.Cells[22,0];
      QRLabel90.Caption  := GA9202S.StringGrid3.Cells[22,1];
      QRLabel121.Caption := GA9202S.StringGrid3.Cells[22,2];
      QRLabel152.Caption := GA9202S.StringGrid3.Cells[22,3];

      QRLabel60.Caption  := GA9202S.StringGrid3.Cells[23,0];
      QRLabel91.Caption  := GA9202S.StringGrid3.Cells[23,1];
      QRLabel122.Caption := GA9202S.StringGrid3.Cells[23,2];
      QRLabel153.Caption := GA9202S.StringGrid3.Cells[23,3];

      QRLabel61.Caption  := GA9202S.StringGrid3.Cells[24,0];
      QRLabel92.Caption  := GA9202S.StringGrid3.Cells[24,1];
      QRLabel123.Caption := GA9202S.StringGrid3.Cells[24,2];
      QRLabel154.Caption := GA9202S.StringGrid3.Cells[24,3];

      QRLabel62.Caption  := GA9202S.StringGrid3.Cells[25,0];
      QRLabel93.Caption  := GA9202S.StringGrid3.Cells[25,1];
      QRLabel124.Caption := GA9202S.StringGrid3.Cells[25,2];
      QRLabel155.Caption := GA9202S.StringGrid3.Cells[25,3];

      QRLabel63.Caption  := GA9202S.StringGrid3.Cells[26,0];
      QRLabel94.Caption  := GA9202S.StringGrid3.Cells[26,1];
      QRLabel125.Caption := GA9202S.StringGrid3.Cells[26,2];
      QRLabel156.Caption := GA9202S.StringGrid3.Cells[26,3];

      QRLabel64.Caption  := GA9202S.StringGrid3.Cells[27,0];
      QRLabel95.Caption  := GA9202S.StringGrid3.Cells[27,1];
      QRLabel126.Caption := GA9202S.StringGrid3.Cells[27,2];
      QRLabel157.Caption := GA9202S.StringGrid3.Cells[27,3];

      QRLabel65.Caption  := GA9202S.StringGrid3.Cells[28,0];
      QRLabel96.Caption  := GA9202S.StringGrid3.Cells[28,1];
      QRLabel127.Caption := GA9202S.StringGrid3.Cells[28,2];
      QRLabel158.Caption := GA9202S.StringGrid3.Cells[28,3];

      QRLabel66.Caption  := GA9202S.StringGrid3.Cells[29,0];
      QRLabel97.Caption  := GA9202S.StringGrid3.Cells[29,1];
      QRLabel128.Caption := GA9202S.StringGrid3.Cells[29,2];
      QRLabel159.Caption := GA9202S.StringGrid3.Cells[29,3];

      QRLabel67.Caption  := GA9202S.StringGrid3.Cells[30,0];
      QRLabel98.Caption  := GA9202S.StringGrid3.Cells[30,1];
      QRLabel129.Caption := GA9202S.StringGrid3.Cells[30,2];
      QRLabel160.Caption := GA9202S.StringGrid3.Cells[30,3];

      QRLabel68.Caption  := GA9202S.StringGrid3.Cells[31,0];
      QRLabel99.Caption  := GA9202S.StringGrid3.Cells[31,1];
      QRLabel130.Caption := GA9202S.StringGrid3.Cells[31,2];
      QRLabel161.Caption := GA9202S.StringGrid3.Cells[31,3];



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



end.
