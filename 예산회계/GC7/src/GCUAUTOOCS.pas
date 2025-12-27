unit GCUAUTOOCS;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, RzEdit, Grids, BaseGrid, AdvGrid, AdvCGrid,
  ExtCtrls, RzPanel, RzButton, DB, ADODB, AdvObj;

type
  TGCFAUTOOCS = class(TForm)
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    AdvColumnGrid1: TAdvColumnGrid;
    RzPanel3: TRzPanel;
    DateTimeEdit1: TRzDateTimeEdit;
    RzBitBtn1: TRzBitBtn;
    RzBitBtn2: TRzBitBtn;
    RzPanel4: TRzPanel;
    CDSet_AUTOOCS: TADOQuery;
    BitBtnSAVE: TRzBitBtn;
    RzBitBtn4: TRzBitBtn;
    RzBitBtn5: TRzBitBtn;
    RzBitBtn6: TRzBitBtn;
    Label1: TLabel;
    RzBitBtnDelete: TRzBitBtn;
    procedure RzBitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure RzBitBtn2Click(Sender: TObject);
    procedure BitBtnSAVEClick(Sender: TObject);
    procedure RzBitBtn4Click(Sender: TObject);
    procedure RzBitBtn6Click(Sender: TObject);
    procedure RzBitBtn5Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RzBitBtnDeleteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure DisplayData;
  end;

var
  GCFAUTOOCS: TGCFAUTOOCS;

implementation

uses mUtils, GCCommon, myDialogs, gca_p_80, GCCMNDMT;

{$R *.dfm}

procedure TGCFAUTOOCS.RzBitBtn1Click(Sender: TObject);
begin
     try
        Screen.Cursor := crHourGlass;
        DisplayData;
     finally
            Screen.Cursor := crDefault;
     end;
end;

procedure TGCFAUTOOCS.DisplayData;
var
   i_fis_dte_mask,
   i_fis_dte, i_fromdate, i_todate,

   i_sql: string;
   i_acct_cd: string;


   i_monthday: string;

   rows, i: Integer;

   va_rowno,
   va_fis_dte,
   va_acct_cd,
   va_acct_nm,
   va_title,
   va_c_mony,
   va_d_mony,
   va_vendor: Variant;   //same as va_mgtitem1


   nRowCountOf: array[1..7] of Integer;


   nVariantSize: Integer;
   nPos: Integer;
begin
     i_fis_dte := FormatDateTime('YYYYMMDD', DateTimeEdit1.Date);
     i_fis_dte_mask := FormatDateTime('YYYY/MM/DD', DateTimeEdit1.Date);

     i_fromdate := FormatDateTime('YYYY/MM/DD', DateTimeEdit1.Date) + ' 00:00:00';
     i_todate   := FormatDateTime('YYYY/MM/DD', DateTimeEdit1.Date) + ' 23:59:59';

     i_monthday := FormatDateTime('MM/DD', DateTimeEdit1.Date);
     
     
     va_rowno   := VarArrayCreate([0, 0], VarVariant);
     va_fis_dte := VarArrayCreate([0, 0], VarVariant);
     va_acct_cd := VarArrayCreate([0, 0], VarVariant);
     va_acct_nm := VarArrayCreate([0, 0], VarVariant);
     va_title   := VarArrayCreate([0, 0], VarVariant);
     va_c_mony  := VarArrayCreate([0, 0], VarVariant);
     va_d_mony  := VarArrayCreate([0, 0], VarVariant);
     va_vendor  := VarArrayCreate([0, 0], VarVariant);

     nPos := 0;


     //-------------------------------------------------------------------------
     //left side
     //-------------------------------------------------------------------------


     //------------------------------------
     //1. GET 현금 계정: 11111
     //------------------------------------
     i_acct_cd := '11111';

     i_sql := 'select ''11111'', b.ACCT_NM, sum(x.cashsum) '
            + 'from ('
            + '      select 0 cashsum '
            + '      union all '
            + '      select sum(a.cashamt) cashsum '
            + '      from jocs..acoepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '      union all '
            + '      select sum(a.rcpamt) cashsum '
            + '      from jocs..acuncamt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and a.rcpdate <= convert(datetime, :i_todate2) '
            + '        and a.rcpamt <> 0 '
            + '        and IsNull(rTrim(a.inputtyp), ''0'') <> ''1'''
            + '        and a.rcptype = ''1'' '
            + '      union all '
            + '      select sum(case incomtype when ''1'' then isnull(a.saveamt, 0) ELSE 0 end) cashsum '
            + '      from jocs..acoesavt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate3) '
            + '        and a.rcpdate <= convert(datetime, :i_todate3) '
            + '        AND a.rcptype IN (''1'', ''3'') '
            + '      union all '
            //2018.08.30 금연치료 추가 -start
            + '      select sum(isnull(cashamt,0)) cashsum'
            + '      from jocs..acmepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate4) '
            + '        and a.rcpdate <= convert(datetime, :i_todate4) '
            + '        and substring(a.patno,1,1) = ''S''             '
            //2018.08.30 금연치료 추가 -end
            + '     ) x, jmis..GCCACCTT b '
            + 'where b.ACCT_CD = ''11111'' '
            + 'group by b.ACCT_NM ';
            //+ 'having sum(x.cashsum) <> 0 ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;
          Parameters.ParamByName('i_fromdate3').Value := i_fromdate;
          Parameters.ParamByName('i_todate3').Value   := i_todate;
          Parameters.ParamByName('i_fromdate4').Value := i_fromdate;
          Parameters.ParamByName('i_todate4').Value   := i_todate;

          Open;

          if RecordCount > 0 then begin
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] := i_monthday + ' 진료수입';
             va_c_mony [nPos] := Fields[2].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '';
          end;
     end;



     //--------------------------------------------------
     //1.1 특수치료 현금 수입
     //--------------------------------------------------
     i_acct_cd := '11111';
     i_sql := 'select ''11111'', a.meddept, b.ACCT_NM, sum(a.cashamt) '
            + 'from jocs..acmepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
            + '  and b.ACCT_CD = ''11111'' '
            + '  and substring(a.patno,1,1) <>''S''            '      //2018.08.30 금연치료 추가
            + 'group by a.meddept, b.ACCT_NM '
            + 'having sum(a.cashamt) <> 0 ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[2].AsString;
             if Fields[1].AsString = '31' then
                va_title  [nPos] := i_monthday + ' 행동치료 수입'
             else
                 va_title  [nPos] := i_monthday + ' 언어치료 수입';
             va_c_mony [nPos] := Fields[3].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '';
          end;
     end;


     //------------------------------------
     //2. 신용카드 미수금 계정: 111437 GRP
     //------------------------------------
{
     i_acct_cd := '111437';
     i_sql := 'select ''111437'', b.ACCT_NM, x.cardid, y.codename, sum(x.cardsum) '
            + 'from (select substring(a.cardid1, 1, 2) cardid, sum(a.cardamt1) cardsum '
            + '      from jocs..acoepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '        and rtrim(cardid1) is not null '
            + '      group by substring(a.cardid1, 1, 2) '
            + '      union all '
            + '      select a.cardid cardid, sum(a.cardamt1) cardsum '
            + '      from jocs..acuncamt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and a.rcpdate <= convert(datetime, :i_todate2) '
            + '        and a.cardamt1 <> 0 '
            + '        and a.rcptype = ''3'' '
            + '      group by a.cardid '
            + '      union all '
            + '      select a.incomcd cardid, sum(a.saveamt) cardsum '
            + '      from jocs..acoesavt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate3) '
            + '        and a.rcpdate <= convert(datetime, :i_todate3) '
            + '        and incomtype = ''3'' '
            + '      group by a.incomcd '
            + '      union all '
            + '      select substring(a.cardid, 1, 2) cardid, sum(a.cardamt) cardsum '  //2018.08.30 금연치료 추가
            + '      from jocs..acmepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate4) '
            + '        and a.rcpdate <= convert(datetime, :i_todate4) '
            + '      group by substring(a.cardid, 1, 2) '
            + '     ) x, jocs..cocodemt y, jmis..GCCACCTT b '
            + 'where x.cardid = y.commcode '
            + '  and y.codegubn = ''060'' '
            + '  and b.ACCT_CD = ''111437'' '
            + 'group by b.ACCT_NM, x.cardid, y.codename '
            + 'having sum(x.cardsum) <> 0 '
            + 'order by x.cardid ';
}

// 2021.02.23 혜지샘 요청...외래원무 일일 의료수입 관련 카드사 정렬 하고 동일하게 회계 일일의료수입결의관리 외래 신용카드 미수금 항목도 카드사 정렬 해달라..
// 추가한 cocodemt_sub 테이블 sort로...정렬..Start
     i_acct_cd := '111437';
     i_sql := 'select ''111437'', b.ACCT_NM, x.cardid, y.codename, sum(x.cardsum), z.sort '
            + 'from (select substring(a.cardid1, 1, 2) cardid, sum(a.cardamt1) cardsum '
            + '      from jocs..acoepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '        and rtrim(cardid1) is not null '
            + '      group by substring(a.cardid1, 1, 2) '
            + '      union all '
            + '      select a.cardid cardid, sum(a.cardamt1) cardsum '
            + '      from jocs..acuncamt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and a.rcpdate <= convert(datetime, :i_todate2) '
            + '        and a.cardamt1 <> 0 '
            + '        and IsNull(rTrim(a.inputtyp), ''0'') <> ''1'''
            + '        and a.rcptype = ''3'' '
            + '      group by a.cardid '
            + '      union all '
            + '      select a.incomcd cardid, sum(a.saveamt) cardsum '
            + '      from jocs..acoesavt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate3) '
            + '        and a.rcpdate <= convert(datetime, :i_todate3) '
            + '        and incomtype = ''3'' '
            + '      group by a.incomcd '
            + '      union all '
            + '      select substring(a.cardid, 1, 2) cardid, sum(a.cardamt) cardsum '  //2018.08.30 금연치료 추가
            + '      from jocs..acmepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate4) '
            + '        and a.rcpdate <= convert(datetime, :i_todate4) '
            + '      group by substring(a.cardid, 1, 2) '
            + '     ) x, jocs..cocodemt y, jmis..GCCACCTT b, jocs..cocodemt_sub z  '
            + 'where x.cardid   = y.commcode '
            + '  and y.codegubn = z.codegubn '
            + '  and y.commcode = z.commcode '
            + '  and y.codegubn = ''060'' '
            + '  and b.ACCT_CD = ''111437'' '
            + 'group by b.ACCT_NM, x.cardid, y.codename, z.sort '
            + 'having sum(x.cardsum) <> 0 '
            + 'order by  z.sort ';
// 2021.02.23 혜지샘 요청...외래원무 일일 의료수입 관련 카드사 정렬 하고 동일하게 회계 일일의료수입결의관리 외래 신용카드 미수금 항목도 카드사 정렬 해달라..
// 추가한 cocodemt_sub 테이블 sort로...정렬..End...

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;
          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;
          Parameters.ParamByName('i_fromdate3').Value := i_fromdate;
          Parameters.ParamByName('i_todate3').Value   := i_todate;
          Parameters.ParamByName('i_fromdate4').Value := i_fromdate;
          Parameters.ParamByName('i_todate4').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);


             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 if Fields[3].AsString ='제로페이' then
                 va_title  [nPos] := i_monthday + ' ' + Fields[3].AsString + '미수금' //2019.02.13
                 else if Fields[3].AsString ='서울페이' then
                 va_title  [nPos] := i_monthday + ' ' + Fields[3].AsString + '미수금' //2023.09.13
                 else
                 va_title  [nPos] := i_monthday + ' ' + Fields[3].AsString + '카드미수금';
                 va_c_mony [nPos] := Fields[4].AsString;
                 va_d_mony [nPos] := '0';
                 va_vendor [nPos] := Fields[3].AsString;

                 Next;
             end;


          end;
     end;



     //------------------------------------
     //3. 건강보험미수금 계정 : 111433
     //------------------------------------
     i_acct_cd := '111433';
     i_sql := 'Select a.ACCT_CD,a.ACCT_NM,  sum(a.reqamt) from '
            + '( '
            + 'select ''111433''ACCT_CD , b.ACCT_NM, sum(a.reqamt) reqamt '
            + 'from jocs..acoepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
            + '  and substring(a.pattype, 1, 1) = ''1'' '
            + '  and b.ACCT_CD = ''111433'' '
            + 'group by b.ACCT_NM '
            //2018.08.30 금연치료 추가 -start
            + 'union all  '
            + 'select ''111433''ACCT_CD, b.ACCT_NM, sum(a.kospcamt) reqamt '
            + 'from jocs..acmepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '  and a.rcpdate <= convert(datetime, :i_todate1)   '
            + '  and substring(a.pattype, 1, 1) = ''1'' '
            + '  and substring(a.patno, 1, 1) = ''S''  '
            + '  and b.ACCT_CD = ''111433'' '
            + 'group by b.ACCT_NM '
            //2018.08.30 금연치료 추가 -end
            + ') a Group by a.ACCT_CD,a.ACCT_NM ' ;

    {
    i_sql := 'select ''111433'', b.ACCT_NM, sum(a.reqamt) '
            + 'from jocs..acoepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
            + '  and substring(a.pattype, 1, 1) = ''1'' '
            + '  and b.ACCT_CD = ''111433'' '
            + 'group by b.ACCT_NM ';
     }

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;
          Parameters.ParamByName('i_fromdate1').Value:= i_fromdate;
          Parameters.ParamByName('i_todate1').Value  := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 건강보험';
             va_c_mony [nPos] := Fields[2].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '국민건강보험공단';
          end;
     end;


//이전소스) 2015.07.09 장애인기금을 장애인기금-보험, 장애인기금-보호로 분리-s
{     //------------------------------------
     //4. 의료급여미수금 계정 : 111434
     //------------------------------------
     i_acct_cd := '111434';
     i_sql := 'select ''111434'', b.ACCT_NM, sum(x.reqamt), sum(x.healthamt), sum(x.jangamt) '
            + 'from (select sum(a.reqamt) reqamt, sum(a.cfhcdmdamt) healthamt, 0 jangamt '
            + '      from jocs..acoepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '        and substring(a.pattype, 1, 1) = ''2'' '
            + '      union all '
            + '      select 0 reqamt, 0 healthamt, sum(a.jangamt) jangamt '
            + '      from jocs..acoepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and a.rcpdate <= convert(datetime, :i_todate2) '
            + '     ) x, jmis..GCCACCTT b '
            + 'where b.ACCT_CD = ''111434'' '
            + 'group by b.ACCT_NM ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + 3);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + 3);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + 3);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + 3);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + 3);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + 3);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + 3);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + 3);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 의료급여';
             va_c_mony [nPos] := Fields[2].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '의료급여';

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 건강생활유지비';
             va_c_mony [nPos] := Fields[3].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '의료급여';

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 장애인기금';
             va_c_mony [nPos] := Fields[4].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '의료급여';

          end;
     end;
}//이전소스) 2015.07.09 장애인기금을 장애인기금-보험, 장애인기금-보호로 분리-e
//2015.07.09 장애인기금을 장애인기금-보험, 장애인기금-보호로 분리-s
     //------------------------------------
     //4. 의료급여미수금 계정 : 111434
     //------------------------------------
     i_acct_cd := '111434';
     i_sql := 'select ''111434'', b.ACCT_NM, sum(x.reqamt), sum(x.healthamt), sum(x.jangamt1), sum(x.jangamt2) '
            + 'from (select sum(a.reqamt) reqamt, sum(a.cfhcdmdamt) healthamt, 0 jangamt1, 0 jangamt2          '
            + '      from jocs..acoepayt a                                                                     '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1)                                        '
            + '        and a.rcpdate <= convert(datetime, :i_todate1)                                          '
            + '        and substring(a.pattype, 1, 1) = ''2''                                                  '
            + '      union all                                                                                 '
            + '      select 0 reqamt, 0 healthamt, sum(a.jangamt) jangamt1, 0 jangamt2                         '
            + '      from jocs..acoepayt a                                                                     '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2)                                        '
            + '        and a.rcpdate <= convert(datetime, :i_todate2)                                          '
            + '        and a.pattype in (''11'', ''51'')                                                       '
            + '      union all                                                                                 '
            + '      select 0 reqamt, 0 healthamt, 0 jangamt1, sum(a.jangamt) jangamt2                         '
            + '      from jocs..acoepayt a                                                                     '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate3)                                        '
            + '        and a.rcpdate <= convert(datetime, :i_todate3)                                          '
            + '        and a.pattype in (''21'', ''23'', ''52'')                                               '
            //2018.08.30 금연치료 추가 -start
            + '      union all                                                                                 '
            + '      select  sum(a.kospcamt) reqamt, 0 healthamt, 0 jangamt1, 0 jangamt2                       '
            + '      from jocs..acmepayt a                                                                     '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate4)                                        '
            + '        and a.rcpdate <= convert(datetime, :i_todate4)                                          '
            + '        and substring(a.pattype, 1, 1) = ''2''                                                  '
            + '        and substring(a.patno, 1, 1) = ''S''                                                    '
            //2018.08.30 금연치료 추가 -end
            + '     ) x, jmis..GCCACCTT b                                                                      '
            + 'where b.ACCT_CD = ''111434''                                                                    '
            + 'group by b.ACCT_NM                                                                              ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;
          Parameters.ParamByName('i_fromdate3').Value := i_fromdate;
          Parameters.ParamByName('i_todate3').Value   := i_todate;
          Parameters.ParamByName('i_fromdate4').Value := i_fromdate;
          Parameters.ParamByName('i_todate4').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + 4);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + 4);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + 4);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + 4);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + 4);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + 4);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + 4);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + 4);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 의료급여';
             va_c_mony [nPos] := Fields[2].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '의료급여';

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 건강생활유지비';
             va_c_mony [nPos] := Fields[3].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '의료급여';

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := '111433';//Fields[0].AsString;
             va_acct_nm[nPos] := '외래건강보험진료미수금';//Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 장애인기금-보험';
             va_c_mony [nPos] := Fields[4].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '국민건강보험공단';

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 장애인기금-보호';
             va_c_mony [nPos] := Fields[5].AsString;
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '의료급여';

          end;
     end;
//2015.07.09 장애인기금을 장애인기금-보험, 장애인기금-보호로 분리-e

     //------------------------------------
     //5. 외래 일반진료 미수금 계정 : 111431     ... acuncmst or acoepayt ?     group by patno
     //------------------------------------
     i_acct_cd := '111431';
//2015.07.09 이전소스-s
{     //
     //미수 발생은 acoepayt에서 일어나지만, 수납은 acuncamt에서 발생.
     //당일 미수발생, 미수수납의 경우는 제외하기 위해 acuncamt union 후 sum처리
     i_sql := 'select ''111431'', b.ACCT_NM, x.patno, c.patname, sum(x.misurcp) '
            + 'from (select a.patno, sum(a.misuamt) misurcp '
            + '      from jocs..acoepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '      group by a.patno '
            + '      having sum(a.misuamt) <> 0 '
            + '      union all '
            + '      select m.patno, sum(m.rcpamt + m.cardamt1)*-1 misurcp '    //미수수납
            + '      from jocs..acuncamt m '
            + '      where m.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and m.rcpdate <= convert(datetime, :i_todate2) '
            + '        and rcptype in ('''', ''1'', ''3'') '                          //현금, 카드
            + '      group by m.patno '
            + '      having sum(m.rcpamt + m.cardamt1) <> 0 '
            + '     ) x, jmis..GCCACCTT b, jocs..appatbat c '
            + 'where b.ACCT_CD = ''111431'' '
            + '  and x.patno = c.patno '
            + 'group by b.ACCT_NM, x.patno, c.patname '
            + 'having sum(x.misurcp) > 0 ';                                     //미수 발생이므로

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] :=  i_monthday + ' ' + Fields[3].AsString + ' 미수금';
                 va_c_mony [nPos] := Fields[4].AsString;
                 va_d_mony [nPos] := '0';
                 va_vendor [nPos] := Fields[3].AsString;

                 next;
             end;
          end;
     end;
//2015.07.09 이전소스-e
}

//2015.07.31 이전소스 -s ====================================
{//2015.07.09 미수금, 미수금수납으로 분리-s
//2015.07.31 1. 미수금 파트
     i_sql := 'select ''111431'', b.ACCT_NM, x.patno, x.meddate, x.patname, x.misurcp                '
            + 'from (select a.patno, a.meddate, c.patname, (a.misuamt) misurcp                    '
            + '      from jocs..acoepayt a, jocs..appatbat c                              '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1)                   '
            + '        and a.rcpdate <= convert(datetime, :i_todate1)                     '
            + '        and a.misuamt > 0                                                  '
            + '        and a.patno = c.patno                                              '
//            + '        group by a.patno, a.meddate, c.patname                                        '
            + '      union all                                                            '
            + '      select a.patno, a.meddate, c.patname,(a.misuamt) misurcp                     '
            + '      from jocs..acoepayt a, jocs..appatbat c                              '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2)                   '
            + '        and a.rcpdate <= convert(datetime, :i_todate2)                     '
            + '        and a.misuamt < 0                                                  '
            + '        and a.patno = c.patno                                              '
//            + '      group by a.patno, a.meddate, c.patname                                          '
//            + '      union all                                                            '
//            + '      select m.patno, m.meddate, c.patname, sum(m.rcpamt + m.cardamt1)*-1 misurcp     '
//            + '      from jocs..acuncamt m, jocs..appatbat c                              '
//            + '      where m.rcpdate >= convert(datetime, :i_fromdate3)                   '
//            + '      and m.rcpdate <= convert(datetime, :i_todate3)                       '
//            + '        and rcptype in ('''', ''1'', ''3'')                                '
//            + '        and m.patno = c.patno                                              '
//            + '      group by m.patno, m.meddate, c.patname                                          '
//            + '      having sum(m.rcpamt + m.cardamt1) <> 0                               '
//            + '     ) x, jmis..GCCACCTT b                                                 '
            + 'where b.ACCT_CD = ''111431''                                               '
            + 'group by b.ACCT_NM, x.meddate                                                         ';


     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;
//          Parameters.ParamByName('i_fromdate3').Value := i_fromdate;
//          Parameters.ParamByName('i_todate3').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 if (StrToInt(Fields[5].AsString) <> 0 ) then    //미수금
                 begin
                      va_rowno  [nPos] := IntToStr(nPos+1);
                      va_fis_dte[nPos] := i_fis_dte_mask;
                      va_acct_cd[nPos] := Fields[0].AsString;
                      va_acct_nm[nPos] := Fields[1].AsString;
                      va_title  [nPos] :=  i_monthday + ' ' + Fields[4].AsString + ' 미수금';
                      va_c_mony [nPos] := Fields[5].AsString;
                      va_d_mony [nPos] := '0';
                      va_vendor [nPos] := Fields[4].AsString;
                 end;
//
//                 else                                          //미수금수납
//                 begin
//                      va_rowno  [nPos] := IntToStr(nPos+1);
//                      va_fis_dte[nPos] := i_fis_dte_mask;
//                      va_acct_cd[nPos] := Fields[0].AsString;
//                      va_acct_nm[nPos] := Fields[1].AsString;
//                      va_title  [nPos] :=  COPY(Fields[3].AsString,6,5)  + ' ' + Fields[4].AsString + ' 미수금 수납';
//                      va_c_mony [nPos] := '0';
//                      va_d_mony [nPos] := IntToStr(StrToInt(Fields[5].AsString)*-1);
//                      va_vendor [nPos] := Fields[4].AsString;
//                 end;
//
                 next;
             end;
          end;
     end;


//2015.07.31 미수금 수납 part
     i_sql := 'select ''111431'', b.ACCT_NM, x.patno, x.meddate, x.patname, x.misurcp                '
            + 'from ( '
//            + 'from (select a.patno, a.meddate, c.patname, sum(a.misuamt) misurcp                    '
//            + '      from jocs..acoepayt a, jocs..appatbat c                              '
//            + '      where a.rcpdate >= convert(datetime, :i_fromdate1)                   '
//            + '        and a.rcpdate <= convert(datetime, :i_todate1)                     '
//            + '        and a.misuamt > 0                                                  '
//            + '        and a.patno = c.patno                                              '
//            + '        group by a.patno, a.meddate, c.patname                                        '
//            + '      union all                                                            '
//            + '      select a.patno, a.meddate, c.patname, sum(a.misuamt) misurcp                     '
//            + '      from jocs..acoepayt a, jocs..appatbat c                              '
//           + '      where a.rcpdate >= convert(datetime, :i_fromdate2)                   '
//            + '        and a.rcpdate <= convert(datetime, :i_todate2)                     '
//            + '        and a.misuamt < 0                                                  '
//            + '        and a.patno = c.patno                                              '
//            + '      group by a.patno, a.meddate, c.patname                                          '
//            + '      union all                                                            '
//            + '      select m.patno, m.meddate, c.patname, (m.rcpamt + m.cardamt1)*-1 misurcp     '
            + '      from jocs..acuncamt m, jocs..appatbat c                              '
            + '      where m.rcpdate >= convert(datetime, :i_fromdate3)                   '
            + '      and m.rcpdate <= convert(datetime, :i_todate3)                       '
            + '        and rcptype in ('''', ''1'', ''3'')                                '
            + '        and m.patno = c.patno                                              '
//            + '      group by m.patno, m.meddate, c.patname                                          '
//            + '      having sum(m.rcpamt + m.cardamt1) <> 0                               '
            + '     ) x, jmis..GCCACCTT b                                                 '
            + 'where b.ACCT_CD = ''111431''                                               '
            + 'group by b.ACCT_NM, x.meddate                                                         ';


     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

//          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
//          Parameters.ParamByName('i_todate1').Value   := i_todate;
//          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
//          Parameters.ParamByName('i_todate2').Value   := i_todate;
          Parameters.ParamByName('i_fromdate3').Value := i_fromdate;
          Parameters.ParamByName('i_todate3').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
//                 if (StrToInt(Fields[5].AsString) > 0 ) then    //미수금
//                 begin
//                      va_rowno  [nPos] := IntToStr(nPos+1);
//                      va_fis_dte[nPos] := i_fis_dte_mask;
//                      va_acct_cd[nPos] := Fields[0].AsString;
//                      va_acct_nm[nPos] := Fields[1].AsString;
//                      va_title  [nPos] :=  i_monthday + ' ' + Fields[4].AsString + ' 미수금';
//                      va_c_mony [nPos] := Fields[5].AsString;
//                      va_d_mony [nPos] := '0';
///                      va_vendor [nPos] := Fields[4].AsString;
//                end
//                 else                                          //미수금수납
//                if (StrToInt(Fields[5].AsString) <> 0 ) then
                 begin
                      va_rowno  [nPos] := IntToStr(nPos+1);
                      va_fis_dte[nPos] := i_fis_dte_mask;
                      va_acct_cd[nPos] := Fields[0].AsString;
                      va_acct_nm[nPos] := Fields[1].AsString;
                      va_title  [nPos] :=  COPY(Fields[3].AsString,6,5)  + ' ' + Fields[4].AsString + ' 미수금 수납';
                      va_c_mony [nPos] := '0';
                      va_d_mony [nPos] := IntToStr(StrToInt(Fields[5].AsString)*-1);
                      va_vendor [nPos] := Fields[4].AsString;
                 end;

                 next;
             end;
          end;
     end;

//2015.07.09 미수금, 미수금수납으로 분리-e


}//2015.07.31 이전소스 -e=========================================

//2015.07.09 미수금, 미수금수납으로 분리-s
//2015.07.31 1. 미수금 파트
     i_sql := 'select x.cd, b.ACCT_NM, x.patno, x.meddate, x.patname, x.misurcp           '
            + 'from (select ''a'' cd, a.patno, a.meddate, c.patname, (a.misuamt) misurcp  '
            + '      from jocs..acoepayt a, jocs..appatbat c                              '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1)                   '
            + '        and a.rcpdate <= convert(datetime, :i_todate1)                     '
            + '        and a.misuamt > 0                                                  '
            + '        and a.patno = c.patno                                              '
            + '        and (a.retcode <> ''99'' or a.retcode is null)                     '
            + '      union all                                                            '
            + '      select ''d'' cd, a.patno, a.meddate, c.patname,(a.misuamt) misurcp   '
            + '      from jocs..acoepayt a, jocs..appatbat c                              '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2)                   '
            + '        and a.rcpdate <= convert(datetime, :i_todate2)                     '
            + '        and a.misuamt < 0                                                  '
            + '        and a.patno = c.patno                                              '
            + '        and (a.retcode <> ''99'' or a.retcode is null)                     '
            + '      union all                                                            '
            + '      select ''d'' cd, m.patno, m.meddate, c.patname, (m.rcpamt + m.cardamt1)*-1 misurcp  '
            + '      from jocs..acuncamt m, jocs..appatbat c                              '
            + '      where m.rcpdate >= convert(datetime, :i_fromdate3)                   '
            + '      and m.rcpdate <= convert(datetime, :i_todate3)                       '
            + '        and rcptype in ('''', ''1'',''2'', ''3'')                                '
            + '        and IsNull(rTrim(m.inputtyp), ''0'') <> ''1'''
            + '        and m.patno = c.patno                                              '
            + '        and (m.rcpamt + m.cardamt1) > 0                                    '
            + '      union all                                                            '
            + '      select ''a'' cd, m.patno, m.meddate, c.patname, (m.rcpamt + m.cardamt1)*-1 misurcp  '
            + '      from jocs..acuncamt m, jocs..appatbat c                              '
            + '      where m.rcpdate >= convert(datetime, :i_fromdate4)                   '
            + '      and m.rcpdate <= convert(datetime, :i_todate4)                       '
            //+ '        and rcptype in ('''', ''1'',  ''3'')                                '
             + '        and rcptype in ('''', ''1'',''2'',  ''3'')                        '//2019.12.31 통장추가
            + '        and IsNull(rTrim(m.inputtyp), ''0'') <> ''1'''
            + '        and m.patno = c.patno                                              '
            + '        and (m.rcpamt + m.cardamt1) < 0                                    '
            //2015.07.31 외래 선수금 차감추가-s
            + '      union all                                                            '
            + '      select ''c'' cd, a.patno, a.rcpdate meddate, c.patname, sum(saveamt)*-1  '
            + '      from jocs..acoesavt a, jmis..GCCACCTT b, jocs..appatbat c            '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate5)                   '
            + '      and a.rcpdate <= convert(datetime, :i_todate5)                       '
            + '      and  b.ACCT_CD = ''21430''                                           '
            + '      and saveamt < 0                                                      '
            + '      and a.patno = c.patno                                                '
            + '      group by a.patno, a.rcpdate, c.patname                               '
            //2015.07.31 외래 선수금 차감추가-e
            + '     ) x, jmis..GCCACCTT b                                                 '
            + 'where b.ACCT_CD = ''111431''                                               '
            + 'group by b.ACCT_NM                                                         '
            + 'order by x.cd, x.patname                                                   ';


     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;
          Parameters.ParamByName('i_fromdate3').Value := i_fromdate;
          Parameters.ParamByName('i_todate3').Value   := i_todate;
          Parameters.ParamByName('i_fromdate4').Value := i_fromdate;
          Parameters.ParamByName('i_todate4').Value   := i_todate;
          Parameters.ParamByName('i_fromdate5').Value := i_fromdate;
          Parameters.ParamByName('i_todate5').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 if (Fields[0].AsString = 'a') and (StrToInt(Fields[5].AsString) <> 0 ) then    //미수금
                 begin
                      va_rowno  [nPos] := IntToStr(nPos+1);
                      va_fis_dte[nPos] := i_fis_dte_mask;
                      va_acct_cd[nPos] := '111431';// Fields[0].AsString;
                      va_acct_nm[nPos] := Fields[1].AsString;
                      va_title  [nPos] :=  i_monthday + ' ' + Fields[4].AsString +'('+Fields[2].AsString+')'+ ' 미수금';
                      va_c_mony [nPos] := Fields[5].AsString;
                      va_d_mony [nPos] := '0';
                      va_vendor [nPos] := Fields[4].AsString;
                 end
                 else if (Fields[0].AsString = 'c') and (StrToInt(Fields[5].AsString) <> 0 ) then //미수금수납
                 begin
                      va_rowno  [nPos] := IntToStr(nPos+1);
                      va_fis_dte[nPos] := i_fis_dte_mask;
                      va_acct_cd[nPos] := '21430';//Fields[0].AsString;
                      va_acct_nm[nPos] := '외래선수금';Fields[1].AsString;
                      va_title  [nPos] :=  i_monthday + ' ' + Fields[4].AsString +'('+Fields[2].AsString+')'+ ' 선수금 차감';
                      va_c_mony [nPos] := Fields[5].AsString;
                      va_d_mony [nPos] := '0';
                      va_vendor [nPos] := Fields[4].AsString;
                 end
                 else if (Fields[0].AsString = 'd') and (StrToInt(Fields[5].AsString) <> 0 ) then //미수금수납
                 begin
                      va_rowno  [nPos] := IntToStr(nPos+1);
                      va_fis_dte[nPos] := i_fis_dte_mask;
                      va_acct_cd[nPos] := '111431';// Fields[0].AsString;
                      va_acct_nm[nPos] := Fields[1].AsString;
                      va_title  [nPos] :=  COPY(Fields[3].AsString,6,5)  + ' ' + Fields[4].AsString +'('+Fields[2].AsString+')'+ ' 미수금 수납';
                      va_c_mony [nPos] := '0';
                      va_d_mony [nPos] := IntToStr(StrToInt(Fields[5].AsString)*-1);
                      va_vendor [nPos] := Fields[4].AsString;
                 end;

                 next;
             end;
          end;
     end;



{

     //------------------------------------
     //6. 외래 선수금 계정 : 21430 (차감)          ... acoesavt or acoepayt ?     group by patno
     //------------------------------------
     i_acct_cd := '21430';
     i_sql := 'select ''21430'', b.ACCT_NM, a.patno, c.patname, sum(saveamt)*-1 '
            + 'from jocs..acoesavt a, jmis..GCCACCTT b, jocs..appatbat c '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
            + '  and b.ACCT_CD = ''21430'' '
            + '  and saveamt < 0 '
            + '  and a.patno = c.patno '
            + 'group by b.ACCT_NM, a.patno, c.patname ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] :=  i_monthday + ' ' + Fields[3].AsString + ' 선수금 차감';
                 va_c_mony [nPos] := Fields[4].AsString;
                 va_d_mony [nPos] := '0';
                 va_vendor [nPos] := Fields[3].AsString;

                 next;
             end;
          end;
     end;
}
     //---------------------------------------
     //10. 외래 선수금 수납 : 21430
     //---------------------------------------
     i_acct_cd := '21430';
     i_sql :=// 'select ''21430'', b.ACCT_NM, a.patno, c.patname, sum(saveamt) '
              'select ''21430'', b.ACCT_NM, a.patno, c.patname, saveamt '
            + 'from jocs..acoesavt a, jmis..GCCACCTT b, jocs..appatbat c '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
            + '  and b.ACCT_CD = ''21430'' '
            + '  and saveamt > 0 '
            + '  and a.patno = c.patno ';
        //    + 'group by b.ACCT_NM, a.patno, c.patname ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);


             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] :=  i_monthday + ' ' + Fields[3].AsString +'('+Fields[2].AsString+')'+ ' 선수금 수납';
                 va_c_mony [nPos] := '0';
                 va_d_mony [nPos] := Fields[4].AsString;
                 va_vendor [nPos] := Fields[3].AsString;

                 next;
             end;
          end;
     end;

     //-------------------------------------------------------------------------
     //right side
     //-------------------------------------------------------------------------


     //------------------------------------
     //7. 외래일반수익 : 41210
     //------------------------------------
{     i_acct_cd := '41210';
     i_sql := 'select ''41210'', b.ACCT_NM, sum(a.totamt) '
            + 'from jocs..acoepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
//            + '  and rtrim(a.rejtid) is null '
            + '  and b.ACCT_CD = ''41210'' '
            + 'group by b.ACCT_NM ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
//             va_title  [nPos] :=  i_monthday + ' 감면전 진료수입';
//2015.06 수입을 수익으로
             va_title  [nPos] :=  i_monthday + ' 감면전 진료수익';
             va_c_mony [nPos] := '0';
             va_d_mony [nPos] := Fields[2].AsString;
             va_vendor [nPos] := '.';
          end;
     end;
}
     //------------------------------------
     //7. 외래일반수익 : 41210 => 외래건강보험수익(41230), 외래의료급여수익(41240)으로 쪼개기
     //------------------------------------
     //1) 외래건강보험수익(41230)
     i_acct_cd := '41230';

     i_sql := 'select  ''41230'', ACCT_NM, sum(totamt)  '
            + 'from (                                 '
            + '       select ''41230'', b.ACCT_NM, sum(a.totamt) totamt '
            + '       from jocs..acoepayt a, jmis..GCCACCTT b           '
            + '       where a.rcpdate >= convert(datetime, :i_fromdate0) '
            + '         and a.rcpdate <= convert(datetime, :i_todate0)   '
            + '         and a.pattype in (''11'', ''51'')               '
            + '         and b.ACCT_CD = ''41230''                       '
            + '       group by b.ACCT_NM                                '
            + '       union                                             '
            + '       select ''41230'', b.ACCT_NM, sum(a.addamt)*-1 totamt '
            + '       from jocs..acoecalt a, jmis..GCCACCTT b           '
            + '       where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '         and a.rcpdate <= convert(datetime, :i_todate1)   '
            + '         and a.pattype in (''11'', ''51'')               '
            + '         and (a.accucd = ''31'' or a.statcd = ''B1'')    '
            + '         and b.ACCT_CD = ''41230''                       '
            + '       group by b.ACCT_NM                                '
            + '       ) x                                               '
            + 'group by ACCT_NM                                         ' ;

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate0').Value := i_fromdate;
          Parameters.ParamByName('i_todate0').Value   := i_todate;
          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
//             va_title  [nPos] :=  i_monthday + ' 감면전 진료수입';
//2015.06 수입을 수익으로
             va_title  [nPos] :=  i_monthday + ' 감면전 진료수익';
             va_c_mony [nPos] := '0';
             va_d_mony [nPos] := Fields[2].AsString;
             va_vendor [nPos] := '.';
          end;
     end;

     //2) 외래의료급여수익(41240)
     i_acct_cd := '41240';

     i_sql := 'select  ''41240'', ACCT_NM, sum(totamt)  '
            + 'from (                                 '
            + '       select ''41240'', b.ACCT_NM, sum(a.totamt) totamt '
            + '       from jocs..acoepayt a, jmis..GCCACCTT b           '
            + '       where a.rcpdate >= convert(datetime, :i_fromdate0) '
            + '         and a.rcpdate <= convert(datetime, :i_todate0)   '
            + '         and a.pattype in (''21'', ''23'', ''52'')       '
            + '         and b.ACCT_CD = ''41240''                       '
            + '       group by b.ACCT_NM                                '
            + '       union                                             '
            + '       select ''41240'', b.ACCT_NM, sum(a.addamt)*-1 totamt '
            + '       from jocs..acoecalt a, jmis..GCCACCTT b           '
            + '       where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '         and a.rcpdate <= convert(datetime, :i_todate1)   '
            + '         and a.pattype in (''21'', ''23'', ''52'')       '
            + '         and (a.accucd = ''31'' or a.statcd = ''B1'')    '
            + '         and b.ACCT_CD = ''41240''                       '
            + '       group by b.ACCT_NM                                '
            + '       ) x                                               '
            + 'group by ACCT_NM                                         ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate0').Value := i_fromdate;
          Parameters.ParamByName('i_todate0').Value   := i_todate;
          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
//             va_title  [nPos] :=  i_monthday + ' 감면전 진료수입';
//2015.06 수입을 수익으로
             va_title  [nPos] :=  i_monthday + ' 감면전 진료수익';
             va_c_mony [nPos] := '0';
             va_d_mony [nPos] := Fields[2].AsString;
             va_vendor [nPos] := '.';
          end;
     end;


     //---------------------------------------
     //11. 특수치료수익 : 41970
     //---------------------------------------
     i_acct_cd := '41970';
     i_sql := 'select ''41970'', b.ACCT_NM, x.meddept, x.rcptype, sum(x.sum1) '
            + 'from (select a.meddept, ''현금'' rcptype, sum(a.cashamt) sum1 '
            + '      from jocs..acmepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '        and a.cashamt <> 0 '
            + '        and substring(a.patno,1,1) <>''S''               '  //2018.08.30 금연치료 추가
            + '      group by a.meddept, rcptype '
            + '      union all '
            + '      select a.meddept, ''카드'' rcptype, sum(a.cardamt) sum1 '
            + '      from jocs..acmepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and a.rcpdate <= convert(datetime, :i_todate2) '
            + '        and a.cardamt <> 0 '
            + '        and substring(a.patno,1,1) <>''S''               '  //2018.08.30 금연치료 추가
            + '      group by a.meddept, rcptype '
            + '     ) x, jmis..GCCACCTT b '
            + 'where b.ACCT_CD = ''41970'' '
            + 'group by b.ACCT_NM, x.meddept, x.rcptype '
            + 'having sum(x.sum1) <> 0 '
            + 'order by 3, 4 desc ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);


             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;

                 if Fields[2].AsString = '31' then
//                    va_title  [nPos] :=  i_monthday + ' 행동치료 수입' + Fields[3].AsString
                       va_title  [nPos] :=  i_monthday + ' 행동치료 수익'// + Fields[3].AsString
                   else
//                     va_title  [nPos] :=  i_monthday + ' 특수치료 수입' + Fields[3].AsString;
//2015.07.09
                       va_title  [nPos] :=  i_monthday + ' 언어치료수익';// + Fields[3].AsString;

                 va_c_mony [nPos] := '0';
                 va_d_mony [nPos] := Fields[4].AsString;
                 va_vendor [nPos] := '.';

                 next;
             end;
          end;
     end;


//2015.07.09 이전소스-s
{     //---------------------------------------
     //9. 외래 미수금 수납
     //---------------------------------------
     i_acct_cd := '111431';

     //
     //미수 발생은 acoepayt에서 일어나지만, 수납은 acuncamt에서 발생.
     //당일 미수발생, 미수수납의 경우는 제외하기 위해 acuncamt union 후 sum처리
     i_sql := 'select ''111431'', b.ACCT_NM, x.patno, x.meddate, c.patname, sum(x.misurcp) '
            + 'from (select a.patno, a.meddate, sum(a.misuamt)*-1 misurcp '                //미수발생
            + '      from jocs..acoepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '      group by a.patno, a.meddate '
            + '      having sum(a.misuamt) <> 0 '
            + '      union all '
            + '      select m.patno, m.meddate, sum(m.rcpamt + m.cardamt1) misurcp '       //미수수납
            + '      from jocs..acuncamt m '
            + '      where m.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and m.rcpdate <= convert(datetime, :i_todate2) '
            + '        and rcptype in ('''', ''1'', ''3'') '                          //현금, 카드
            + '      group by m.patno, m.meddate '
            + '      having sum(m.rcpamt + m.cardamt1) <> 0 '
            + '     ) x, jmis..GCCACCTT b, jocs..appatbat c '
            + 'where b.ACCT_CD = ''111431'' '
            + '  and x.patno = c.patno '
            + 'group by b.ACCT_NM, x.patno, x.meddate, c.patname '
            + 'having sum(x.misurcp) > 0 ';                                     //미수 수납이므로

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] := Copy(Fields[3].AsString, 6, 5) + ' ' + Fields[4].AsString + ' 미수금 수납';
                 va_c_mony [nPos] := '0';
                 va_d_mony [nPos] := Fields[5].AsString;
                 va_vendor [nPos] := Fields[4].AsString;

                 next;
             end;
          end;
     end;
}//2015.07.09 이전소스-e

      //2018.08.30 금연치료수익 추가 41920 -start
     //---------------------------------------
     // 금연치료수익 : 41920
     //---------------------------------------
     i_acct_cd := '41920';

     i_sql := 'select ''41920'', b.ACCT_NM, sum(isnull(a.amount,0)) totamt '
            + 'from jocs..acmepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate)   '
            + '  and b.ACCT_CD = ''41920''                       '
            + '  and substring(a.patno,1,1) =''S''               '
            + 'group by b.ACCT_NM ';


     {i_sql := 'select ''41920'', b.ACCT_NM, x.meddept, x.rcptype, sum(x.sum1) '
            + 'from (select a.meddept, ''현금'' rcptype, sum(a.cashamt) sum1 '
            + '      from jocs..acmepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate1) '
            + '        and a.rcpdate <= convert(datetime, :i_todate1) '
            + '        and a.cashamt <> 0 '
            + '        and substring(a.patno,1,1) =''S'' '
            + '      group by a.meddept, rcptype '
            + '      union all '
            + '      select a.meddept, ''카드'' rcptype, sum(a.cardamt) sum1 '
            + '      from jocs..acmepayt a '
            + '      where a.rcpdate >= convert(datetime, :i_fromdate2) '
            + '        and a.rcpdate <= convert(datetime, :i_todate2) '
            + '        and a.cardamt <> 0 '
            + '        and substring(a.patno,1,1) =''S'' '
            + '      group by a.meddept, rcptype '
            + '     ) x, jmis..GCCACCTT b '
            + 'where b.ACCT_CD = ''41920'' '
            + 'group by b.ACCT_NM, x.meddept, x.rcptype '
            + 'having sum(x.sum1) <> 0 '
            + 'order by 3, 4 desc ';
     }

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);


             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] :=  i_monthday + ' 금연치료수익';
                 va_c_mony [nPos] := '0';
                 va_d_mony [nPos] := Fields[2].AsString;
                 va_vendor [nPos] := '.';
             end;
          end;
     end;
      //2018.08.30 금연치료수익 추가 41920 -end


//2015.07.09 제증명, 구강용품수익 추가 -s
     //---------------------------------------
     //11. 제증명료수익 : 41930
     //---------------------------------------
     i_acct_cd := '41930';
     i_sql := 'select ''41930'', b.ACCT_NM, sum(a.addamt) totamt '
            + 'from jocs..acoecalt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate)   '
            + '  and a.pattype in (''11'', ''51'', ''21'', ''23'', ''52'') '
            + '  and a.accucd = ''31''                           '
            + '  and b.ACCT_CD = ''41930''                       '
            + 'group by b.ACCT_NM ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);


             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] :=  i_monthday + ' 제증명료수익';
                 va_c_mony [nPos] := '0';
                 va_d_mony [nPos] := Fields[2].AsString;
                 va_vendor [nPos] := '.';
             end;
          end;
     end;

     //---------------------------------------
     //12. 구강용품수익 : 41980
     //---------------------------------------
     i_acct_cd := '41980';
     i_sql := 'select ''41980'', b.ACCT_NM, sum(a.addamt) totamt '
            + 'from jocs..acoecalt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate)   '
            + '  and a.pattype in (''11'', ''51'', ''21'', ''23'', ''52'') '
            + '  and a.statcd = ''B1''                           '
            + '  and b.ACCT_CD = ''41980''                       '
            + 'group by b.ACCT_NM ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);


             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] :=  i_monthday + ' 구강용품수익';
                 va_c_mony [nPos] := '0';
                 va_d_mony [nPos] := Fields[2].AsString;
                 va_vendor [nPos] := '.';
             end;
          end;
     end;

//2015.07.09 제증명, 구강용품수익 추가 -e


     //------------------------------------
     //8. 외래진료비감면 : 41293 : negative
     //------------------------------------
{     i_acct_cd := '41293';
     i_sql := 'select ''41293'', b.ACCT_NM, sum(a.dcamt)*-1 '
            + 'from jocs..acoepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
//            + '  and rtrim(a.rejtid) is null '
            + '  and b.ACCT_CD = ''41293'' '
            + 'group by b.ACCT_NM ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 감면액';
             va_c_mony [nPos] := '0';
             va_d_mony [nPos] := Fields[2].AsString;
             va_vendor [nPos] := '.';
          end;
     end;
}
//2016.06 외래진료비감면(41293, 감면액)을 건강보험(412931), 의료급여(412932)로 쪼개기 -s
     //------------------------------------
     //8. 외래진료비감면 : 41293 : negative  => 외래진료비감면(건강보험) : 412931, 외래진료비감면(의료급여) : 412932로 쪼깨기
     //------------------------------------
     i_acct_cd := '412931';
     i_sql := 'select ''412931'', b.ACCT_NM, sum(a.dcamt)*-1 '
            + 'from jocs..acoepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
            + '  and b.ACCT_CD = ''412931'' '
            + '  and a.pattype in (''11'', ''51'') '
            + 'group by b.ACCT_NM ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 감면액';
             va_c_mony [nPos] := IntToStr(StrToInt(Fields[2].AsString)*-1);
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '.';
          end;
     end;

     i_acct_cd := '412932';
     i_sql := 'select ''412932'', b.ACCT_NM, sum(a.dcamt)*-1 '
            + 'from jocs..acoepayt a, jmis..GCCACCTT b '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate) '
            + '  and a.rcpdate <= convert(datetime, :i_todate) '
            + '  and b.ACCT_CD = ''412932'' '
            + '  and a.pattype in (''21'', ''23'', ''52'') '
            + 'group by b.ACCT_NM ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate').Value := i_fromdate;
          Parameters.ParamByName('i_todate').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             nPos := nPos + 1;
             va_rowno  [nPos] := IntToStr(nPos+1);
             va_fis_dte[nPos] := i_fis_dte_mask;
             va_acct_cd[nPos] := Fields[0].AsString;
             va_acct_nm[nPos] := Fields[1].AsString;
             va_title  [nPos] :=  i_monthday + ' 감면액';
             va_c_mony [nPos] := IntToStr(StrToInt(Fields[2].AsString)*-1);
             va_d_mony [nPos] := '0';
             va_vendor [nPos] := '.';
          end;
     end;

//2016.06 외래진료비감면(41293, 감면액)을 건강보험(412931), 의료급여(412932)로 쪼개기 -e


//2015-08-20 온라인 입금 표시(보통예금) -s

     i_acct_cd := '11113';
     i_sql :=  'select x.cd, b.ACCT_NM, x.patno, x.patname, sum(x.bankamt), x.bankid '
            //  'select x.cd, b.ACCT_NM, x.patno, x.patname, x.bankamt, x.bankid '
            + 'from (                                                               '
            + 'select ''11113'' cd,                                                 '
            + '       a.patno,                                                      '
            + '       b.patname patname,                                            '
            + '       a.bankamt,                                                    '
            + '       a.bankid+d.codename bankid                                             '
            + 'from jocs..acoepayt a, jocs..appatbat b, jmis..GCCACCTT c, jocs..cocodemt d            '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate1)                   '
            + '  and a.rcpdate <= convert(datetime, :i_todate1)                     '
            + '  and (a.retcode <> ''99'' or a.retcode is null)                       '
            + '  and a.patno = b.patno                                              '
            + '  and a.bankamt > 0                                                  '
            + '  and isnull(a.bankid, '''') <> ''''                                 '
            + '  and d.codegubn = ''096''                                           '
            + '  and a.bankid *= d.commcode                                         '
            + '  and c.ACCT_CD = ''11113''                                          '
            + 'union all                                                            '
            + 'select ''11113'' cd,                                                 '
            + '       a.patno,                                                      '
            + '       b.patname patname,                                            '
            + '       isnull(a.saveamt, 0) bankamt,                                 '
            + '        a.incomcd + h.codename  bankid                               '
            + 'from jocs..acoesavt a, jocs..appatbat b, jmis..GCCACCTT c, jocs..cocodemt h          '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate2)                   '
            + '  and a.rcpdate <= convert(datetime, :i_todate2)                     '
            + '  and a.patno = b.patno                                              '
            + '  and a.rcptype in (''1'',''3'')                                     '
            //+ '   and a.incomcd = ''26'' and a.incomtype = ''2''                    '
            + '   and ((a.incomcd in (''26'',''28''))  and a.incomtype = ''2'')     '
            + '   and h.codegubn = ''096''                                          '
            + '  and a.incomcd *= h.commcode                                        '
            + '  and c.ACCT_CD = ''11113''                                          '
            + 'union all                                                            '
            + 'select ''11113'' cd,                                                 '
            + '       a.patno,                                                      '
            + '       b.patname patname,                                            '
            + '       case isnull(rtrim(bankid),''*'') when ''*'' then 0            '
            + '                    else isnull(a.cardamt1, 0) end bankamt,          '
            + '       a.bankid+d.codename bankid                                             '
            + 'from jocs..acuncamt a, jocs..appatbat b, jmis..GCCACCTT c, jocs..cocodemt d            '
            + 'where a.rcpdate >= convert(datetime, :i_fromdate3)                   '
            + '  and a.rcpdate <= convert(datetime, :i_todate3)                     '
            + '  and a.patno = b.patno                                              '
            + '  and IsNull(rTrim(a.inputtyp),''0'') <> ''1''                       '
            + '  and isnull(a.bankid, '''') <> ''''                                 '
            + '  and d.codegubn = ''096''                                          '
            + '  and a.bankid *= d.commcode                                         '            
            + '  and c.ACCT_CD = ''11113''                                          '
            + ') x, jmis..GCCACCTT b                                                '
            + 'where b.ACCT_CD = ''11113''                                          '
            + 'group by x.cd, b.ACCT_NM, x.patno, x.patname, x.bankid               '
            + 'order by x.cd, x.patname                                             ';

     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add(i_sql);

          Parameters.ParamByName('i_fromdate1').Value := i_fromdate;
          Parameters.ParamByName('i_todate1').Value   := i_todate;
          Parameters.ParamByName('i_fromdate2').Value := i_fromdate;
          Parameters.ParamByName('i_todate2').Value   := i_todate;
          Parameters.ParamByName('i_fromdate3').Value := i_fromdate;
          Parameters.ParamByName('i_todate3').Value   := i_todate;

          Open;

          rows := RecordCount;
          if rows > 0 then begin
             VarArrayRedim(va_rowno,   VarArrayHighBound(va_rowno, 1) + rows);
             VarArrayRedim(va_fis_dte, VarArrayHighBound(va_fis_dte, 1) + rows);
             VarArrayRedim(va_acct_cd, VarArrayHighBound(va_acct_cd, 1) + rows);
             VarArrayRedim(va_acct_nm, VarArrayHighBound(va_acct_nm, 1) + rows);
             VarArrayRedim(va_title,   VarArrayHighBound(va_title, 1) + rows);
             VarArrayRedim(va_c_mony,  VarArrayHighBound(va_c_mony, 1) + rows);
             VarArrayRedim(va_d_mony,  VarArrayHighBound(va_d_mony, 1) + rows);
             VarArrayRedim(va_vendor,  VarArrayHighBound(va_vendor, 1) + rows);

             for i := 0 to rows - 1 do begin
                 nPos := nPos + 1;
                 va_rowno  [nPos] := IntToStr(nPos+1);
                 va_fis_dte[nPos] := i_fis_dte_mask;
                 va_acct_cd[nPos] := Fields[0].AsString;
                 va_acct_nm[nPos] := Fields[1].AsString;
                 va_title  [nPos] := i_monthday + ' 온라인입금(' + Fields[3].AsString +'('+Fields[2].AsString+')'+ ')';
                 if StrToInt(Fields[4].AsString) > 0 then
                 begin
                      va_c_mony [nPos] := IntToStr(StrToInt(Fields[4].AsString));
                      va_d_mony [nPos] := '0';
                 end
                 else
                 begin
                      va_c_mony [nPos] := '0';
                      va_d_mony [nPos] := IntToStr(StrToInt(Fields[4].AsString)*-1);
                 end;
                 //va_c_mony [nPos] := IntToStr(StrToInt(Fields[4].AsString));
                 //va_d_mony [nPos] := '0';
                 va_vendor [nPos] := Fields[3].AsString;
                 next;
             end;

          end;
     end;

//2016.06 외래진료비감면(41293, 감면액)을 건강보험(412931), 의료급여(412932)로 쪼개기 -e


     //--------------------------------------------
     //put variant data to grid
     //--------------------------------------------
     AdvColumnGrid1.ClearNormalCells;
     AdvColumnGrid1.RowCount := nPos + 2;

     for i := 0 to nPos do begin
         AdvColumnGrid1.Cells[0, i+1] := va_rowno[i];
         AdvColumnGrid1.Cells[1, i+1] := va_fis_dte[i];
         AdvColumnGrid1.Cells[2, i+1] := va_acct_cd[i];
         AdvColumnGrid1.Cells[3, i+1] := va_acct_nm[i];
         AdvColumnGrid1.Cells[4, i+1] := va_title[i];
         AdvColumnGrid1.Cells[5, i+1] := FormatFloat('#,0', StrToFloatDef(va_c_mony[i], 0));
         AdvColumnGrid1.Cells[6, i+1] := FormatFloat('#,0', StrToFloatDef(va_d_mony[i], 0));
         AdvColumnGrid1.Cells[7, i+1] := va_vendor[i];

         //
         //
         //
     end;

//2015-08-20 온라인 입금 표시 -s



     //------------------------------
     //자동처리 여부를 확인
     //------------------------------
     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add('select 1 from GCAUTOMT '
                 + 'where FISDATE = ''' + FormatDateTime('YYYYMMDD', DateTimeEdit1.Date) + '''');

          Open;

          if RecordCount >= 1 then begin
             Screen.Cursor := crDefault;
             MessageDlg('해당일자로 이미 자동 등록된 외래 진료 수입결의내역이 있습니다.' + #13#13
                      + '수입결의 프로그램에서 수동으로 작업하세요.', mtWarning, [mbOk], 0);
             Screen.Cursor := crHourGlass;
             BitBtnSAVE.Enabled := False;
             Label1.Font.Color := clRed;
             Label1.Caption := '처리구분 : 자동처리완료';
             Exit;
          end;

          BitBtnSAVE.Enabled := True;
          Label1.Font.Color := clBlack;          
          Label1.Caption := '처리구분 : 미처리';
     end;
end;

procedure TGCFAUTOOCS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
     GCFAUTOOCS := nil;
end;

procedure TGCFAUTOOCS.RzBitBtn2Click(Sender: TObject);
begin
     Close;
end;

procedure TGCFAUTOOCS.BitBtnSAVEClick(Sender: TObject);
  function IsCardCorp(i_data: string): Boolean;
  begin
       {if (i_data = '국민') or (i_data = '외환비자') or (i_data = '삼성') or
          (i_data = '신한') or (i_data = '현대') or (i_data = '비씨') or (i_data = '롯데') or
          (i_data = '바우처') then}
       //2015.06 결의관리 관련추가사항 - 하나카드관련 - s
       if (i_data = '국민') or (i_data = '외환비자') or (i_data = '삼성') or
          (i_data = '신한') or (i_data = '현대') or (i_data = '비씨') or (i_data = '롯데') or
          //(Copy(i_data, 1, 4) = '26신한') or  //2015.08.20 '신한은행'통장입금 추가
          (i_data = '바우처') or (i_data = '하나')
           or (i_data = '제로페이') or (i_data = '서울페이') or (i_data = '우리')  //19.02.13 제로페이 추가 , 2023.09.07 우리, 서울페이  추가
          then
       //2015.06 결의관리 관련추가사항 - 하나카드관련 - e
          Result := True
       else
           Result := False;
  end;

  function GetCardCorpRegNo(i_data: string): string;
  var
     i_code: string;
  begin
       if i_data = '국민' then
          i_code := '533'                 //i_code := '661' 2018.04.10
       else if i_data = '외환비자' then
            i_code := '670'
       else if i_data = '삼성' then
            i_code := '664'
       else if i_data = '신한' then
            i_code := '665'
       else if i_data = '현대' then
            i_code := '663'
       else if i_data = '비씨' then
            i_code := '660'
       else if i_data = '롯데' then
            i_code := '662'
       else if i_data = '바우처' then
       begin
            i_code := '666'
       end
      //2015.08.20 결의관리 관련추가사항 - 신한은행 통장입금 관련 - s
      //       else if Copy(i_data, 1, 4) = '26신한' then
      //       begin
      //            i_code := '967'
      //       end
      //2015.08.20 결의관리 관련추가사항 - 신한은행 통장입금 관련 - e
      //2015.06 결의관리 관련추가사항 - 하나카드관련 - s
       else if i_data = '하나' then
       begin
            i_code := '726'
       end
       //2015.06 결의관리 관련추가사항 - 하나카드관련 - e
       //2019.02.13 제로페이 추가
       else if i_data ='제로페이' then
       begin
//            i_code := '00628'
            i_code := '00712'       // 2020.11.09 제로페이 사업자 변경 요청(혜지샘)...사업자번호 : 597-82-00266, 한국간편결제진흥원)
       end
       //2019.02.13 제로페이 추가

       //2023.09.11 우리 추가
       else if i_data ='우리' then
       begin
            i_code := '812'
       end
       //2023.09.11 서울페이 추가
       else if i_data ='서울페이' then
       begin
               i_code := '00780' //2024.05.02 서울페이 사업자 변경 요청 (사업자 번호 : 107-88-36127 비즈플레이 컨소시엄 )황세미 선생님 요청.
            //i_code := '665'
       end ;

       with GccmnDMS.ADOQuery1 do begin
            Active := False;
            SQL.Clear;
            SQL.Add('select BIZSNO '
                  + 'from GEVNDIFT '
                  + 'where VENDOR_CD = :i_VENDOR_CD ');

            Parameters.ParamByName('i_VENDOR_CD').Value := i_code;

            try
               Active := True;

               if RecordCount > 0 then begin
                  Result := Fields[0].AsString;

               end
               else begin
                    Result := '***';
               end;
            finally
                   Active := False;
            end;
       end;
  end;
var
   nRows, i: Integer;

   //메모리를 할당한다.
    US
  , FIS_DTE
  , SLP_CD
  , SEQNO
  , ROWNO
  , HOSPI
  , VALID
  , OCC_DTE
  , REGDTE
  , REG_USR
  , UPDT_DTE
  , UPDTPS
  , DEPT_CD
  , COST_UNT
  , FUNDS_KND_CD
  , ACCT_CD
  , D_MONY
  , C_MONY
  , FUNDS_CD
  , BUD_AGRE_NO
  , DET_REQ_NO
  , RPLC_SLPNO
  , SLP_ACT_CD
  , TITLE
  , VENDOR
  , BNK_CD
  , ACCNO
  , MGTNO
  , BIL_CD
  , BIL_NO
  , CUR_CD
  , EXC_RAT
  , SDTE
  , EDTE
  , COMMENTS
  , SVG_TRS_CD
  , MGTITEM1
  , MGTITEM2
  , MGTITEM3
  , CHECK_NO
  , EXENM
  , BUD_SEQNO
  , GUBUN
  , GUBUN1
  , P_VENDOR_CD: Variant;

   rows, rv  : Integer;
   o_SEQNO   : Variant;
   tmp_vendor:String;

   BitBtnSAVEEnable: Boolean;
begin
     //-------------------------------------------------
     //Check
     //-------------------------------------------------
     if AdvColumnGrid1.Cells[1, 1] = '' then
        Exit;
  if BitBtnSAVE.Enabled = False then Exit;

  try
    BitBtnSAVEEnable := BitBtnSAVE.Enabled;
    BitBtnSAVE.Enabled := False;
     //------------------------------
     //자동처리 여부를 확인
     //------------------------------
     with CDSet_AUTOOCS do begin
          Active := False;
          SQL.Clear;
          Parameters.Clear;

          SQL.Add('select 1 from GCAUTOMT '
                 + 'where FISDATE = ''' + FormatDateTime('YYYYMMDD', DateTimeEdit1.Date) + '''');
          Open;

          if RecordCount >= 1 then begin
             MessageDlg('해당일자로 이미 자동 등록된 외래 진료 수입결의내역이 있습니다.' + #13#13
                      + '수입결의 프로그램에서 수동으로 작업하세요.', mtWarning, [mbOk], 0);

             BitBtnSAVE.Enabled := False;
             BitBtnSAVEEnable   := False;
             Label1.Font.Color  := clRed;
             Label1.Caption     := '처리구분 : 자동처리완료';
          end;
     end;


     //-----------------------------------
     //1. 차대변 금액 check
     //-----------------------------------

     // 총 처리건수
     nRows := AdvColumnGrid1.RowCount - 1;

     //메모리를 할당한다.
     US           := VarArrayCreate([0, nRows - 1], VarVariant);
     FIS_DTE      := VarArrayCreate([0, nRows - 1], VarVariant);
     SLP_CD       := VarArrayCreate([0, nRows - 1], VarVariant);
     SEQNO        := VarArrayCreate([0, nRows - 1], VarVariant);
     ROWNO        := VarArrayCreate([0, nRows - 1], VarVariant);
     HOSPI        := VarArrayCreate([0, nRows - 1], VarVariant);
     VALID        := VarArrayCreate([0, nRows - 1], VarVariant);
     OCC_DTE      := VarArrayCreate([0, nRows - 1], VarVariant);
     REGDTE       := VarArrayCreate([0, nRows - 1], VarVariant);
     REG_USR      := VarArrayCreate([0, nRows - 1], VarVariant);
     UPDT_DTE     := VarArrayCreate([0, nRows - 1], VarVariant);
     UPDTPS       := VarArrayCreate([0, nRows - 1], VarVariant);
     DEPT_CD      := VarArrayCreate([0, nRows - 1], VarVariant);
     COST_UNT     := VarArrayCreate([0, nRows - 1], VarVariant);
     FUNDS_KND_CD := VarArrayCreate([0, nRows - 1], VarVariant);
     ACCT_CD      := VarArrayCreate([0, nRows - 1], VarVariant);
     D_MONY       := VarArrayCreate([0, nRows - 1], VarVariant);
     C_MONY       := VarArrayCreate([0, nRows - 1], VarVariant);
     FUNDS_CD     := VarArrayCreate([0, nRows - 1], VarVariant);
     BUD_AGRE_NO  := VarArrayCreate([0, nRows - 1], VarVariant);
     DET_REQ_NO   := VarArrayCreate([0, nRows - 1], VarVariant);
     RPLC_SLPNO   := VarArrayCreate([0, nRows - 1], VarVariant);
     SLP_ACT_CD   := VarArrayCreate([0, nRows - 1], VarVariant);
     TITLE        := VarArrayCreate([0, nRows - 1], VarVariant);
     VENDOR       := VarArrayCreate([0, nRows - 1], VarVariant);
     BNK_CD       := VarArrayCreate([0, nRows - 1], VarVariant);
     ACCNO        := VarArrayCreate([0, nRows - 1], VarVariant);
     MGTNO        := VarArrayCreate([0, nRows - 1], VarVariant);
     BIL_CD       := VarArrayCreate([0, nRows - 1], VarVariant);
     BIL_NO       := VarArrayCreate([0, nRows - 1], VarVariant);
     CUR_CD       := VarArrayCreate([0, nRows - 1], VarVariant);
     EXC_RAT      := VarArrayCreate([0, nRows - 1], VarVariant);
     SDTE         := VarArrayCreate([0, nRows - 1], VarVariant);
     EDTE         := VarArrayCreate([0, nRows - 1], VarVariant);
     COMMENTS     := VarArrayCreate([0, nRows - 1], VarVariant);
     SVG_TRS_CD   := VarArrayCreate([0, nRows - 1], VarVariant);
     MGTITEM1     := VarArrayCreate([0, nRows - 1], VarVariant);
     MGTITEM2     := VarArrayCreate([0, nRows - 1], VarVariant);
     MGTITEM3     := VarArrayCreate([0, nRows - 1], VarVariant);
     CHECK_NO     := VarArrayCreate([0, nRows - 1], VarVariant);
     EXENM        := VarArrayCreate([0, nRows - 1], VarVariant);
     BUD_SEQNO    := VarArrayCreate([0, nRows - 1], VarVariant);
     GUBUN        := VarArrayCreate([0, nRows - 1], VarVariant);
     GUBUN1       := VarArrayCreate([0, nRows - 1], VarVariant);
     P_VENDOR_CD  := VarArrayCreate([0, nRows - 1], VarVariant);
     
     o_SEQNO      := VarArrayCreate([0, 0], VarVariant);



     for i := 0 to nRows - 1 do begin
         EXENM[i]        := 'GC1';                                              //

         US[i]           := 'I';                                                //insert
         FIS_DTE[i]      := FormatDateTime('YYYYMMDD', DateTimeEdit1.Date);     //회계일자

         SLP_CD[i]       := '1';                                                //전표구분=결의구분 (1:수입,2:지출,3:대체)
         SEQNO[i]        := '000';                                              //일련번호 : 신규로 등록해 stub에서 구하도록 한다.

         ROWNO[i]        := IntToStr(i);                                        //행번호
         HOSPI[i]        := gUserHospi;                                         //사업장 (1:본원)
         VALID[i]        := '';                                                 //유효여부
         OCC_DTE[i]      := gSysDate;                                           //발생일자

         REGDTE[i]       := gSysDate;                                           //등록일자
         REG_USR[i]      := gUserID;                                            //등록자
         UPDT_DTE[i]     := gSysDate;                                           //수정일자
         UPDTPS[i]       := gUserID;                                            //수정자

         DEPT_CD[i]      := gUserDept;                                          //부서
         COST_UNT[i]     := gUserDept;                                          //자금 책임 부서??
         FUNDS_KND_CD[i] := '1';                                                //자금종류 (1:자체자금,2:출연금,3:보조금...)

         ACCT_CD[i]      := AdvColumnGrid1.Cells[2, i+1];                       //계정과목

         D_MONY[i]       := IntToStr(RemoveComma(AdvColumnGrid1.Cells[5, i+1]));//대변금액
         C_MONY[i]       := IntToStr(RemoveComma(AdvColumnGrid1.Cells[6, i+1]));//차변금액

         FUNDS_CD[i]     := AdvColumnGrid1.Cells[2, i+1];                       //자금코드(=계정과목)

         BUD_AGRE_NO[i]  := '';                                                 //예산합의번호
         DET_REQ_NO[i]   := '';                                                 //결의요구번호
         RPLC_SLPNO[i]   := '';                                                 //대체전표번호
         SLP_ACT_CD[i]   := '7';                                                //전표처리단계코드   7(회계처리)

         TITLE[i]        := AdvColumnGrid1.Cells[4, i+1];                       //품명(적요)
         VENDOR[i]       := AdvColumnGrid1.Cells[7, i+1];                       //거래처

         BNK_CD[i]       := '';                                                 //지출계좌은행
         ACCNO[i]        := '';                                                 //지출계좌번호
         MGTNO[i]        := '';                                                 //관리번호


         BIL_CD[i]       := '3';                                                //증빙코드 (1:거래처, 2:부서, 3:기타, '':개인)
         BIL_NO[i]       := '000';                                              //증빙번호 000으로 설정하여 stub에서 생성


         CUR_CD[i]       := '';                                                 //화폐코드
         EXC_RAT[i]      := '0';                                                //환율

         SDTE[i]         := '';                                                 //시작일자
         EDTE[i]         := '';                                                 //종료일자

         COMMENTS[i]     := '자동생성';                                         //적요

         //예금처리구분
         if (ACCT_CD[i] = '11111') or (ACCT_CD[i] = '11113') or (ACCT_CD[i] = '11114') or
            (ACCT_CD[i] = '12114') or (ACCT_CD[i] = '12140') then
            SVG_TRS_CD[i] := '0'

         else if ACCT_CD[i] = '61130' then
              SVG_TRS_CD[i] := '6'

         else if ACCT_CD[i] = '11221' then
              SVG_TRS_CD[i] := '9'
              
         else
             SVG_TRS_CD[i] := '0';

         MGTITEM1[i]     := AdvColumnGrid1.Cells[7, i+1];                       //관리항목1
         MGTITEM2[i]     := '';                                                 //관리항목2
         MGTITEM3[i]     := '';                                                 //관리항목3

         CHECK_NO[i]     := '';                                                 //수표번호
         P_VENDOR_CD[i]  := '';                                                 //

         BUD_SEQNO[i]    := '0';                                                //예산항목번호
         GUBUN[i]        := '';                                                 //구분
         GUBUN1[i]       := '';                                                 //구분1


         //---------------------------------------------------------------------
         //@카드사
         //---------------------------------------------------------------------
         if IsCardCorp(VENDOR[i]) then
         begin
              tmp_vendor := VENDOR[i];
              VENDOR[i] := GetCardCorpRegNo(VENDOR[i]);
              if VENDOR[i] = '***' then
              begin
                   BIL_CD[i] := '3';
                   VENDOR[i] := AdvColumnGrid1.Cells[7, i+1];
              end
            {              else if VENDOR[i] = '2028102637' then //2015.08.20 신한은행 추가
                          begin
                               VENDOR[i] :=  tmp_vendor;
                               BIL_CD[i] := '3';
                               BNK_CD[i]       := '신한은행';     //지출계좌은행
                               ACCNO[i]        := '100021295990'; //지출계좌번호
                               MGTNO[i]        := '00003';        //관리번호
                               COMMENTS[i] := AdvColumnGrid1.Cells[7, i+1] + '-자동생성';     //적요
                          end
             }
             else
              begin
                   BIL_CD[i]   := '1';
                   COMMENTS[i] := AdvColumnGrid1.Cells[7, i+1] + '-자동생성';     //적요
              end;
         end;
     end;


     ShowWait(112);
     Application.ProcessMessages;

     // gca_p_80.pas
     try
        rv := gca_p_GCPSLPFT( IntToStr(nRows)
                            , US             
                            , FIS_DTE        
                            , SLP_CD         
                            , SEQNO          
                            , ROWNO          
                            , HOSPI          
                            , VALID          
                            , OCC_DTE        
                            , REGDTE         
                            , REG_USR        
                            , UPDT_DTE       
                            , UPDTPS         
                            , DEPT_CD        
                            , COST_UNT       
                            , FUNDS_KND_CD  
                            , ACCT_CD
                            , D_MONY         
                            , C_MONY         
                            , FUNDS_CD       
                            , BUD_AGRE_NO    
                            , DET_REQ_NO     
                            , RPLC_SLPNO     
                            , SLP_ACT_CD     
                            , TITLE          
                            , VENDOR         
                            , BNK_CD         
                            , ACCNO          
                            , MGTNO          
                            , BIL_CD         
                            , BIL_NO         
                            , CUR_CD         
                            , EXC_RAT        
                            , SDTE           
                            , EDTE           
                            , COMMENTS       
                            , SVG_TRS_CD     
                            , MGTITEM1       
                            , MGTITEM2       
                            , MGTITEM3       
                            , CHECK_NO       
                            , EXENM          
                            , BUD_SEQNO      
                            , GUBUN          
                            , GUBUN1         
                            , P_VENDOR_CD    
                            , ''
                            , o_SEQNO);
        // 성공체크
        if (rv > 0) then begin
           rows := gca_p_ins_GCAUTOMT(FormatDateTime('YYYYMMDD', DateTimeEdit1.Date));
           if rows < 0 then
              Exit;

           MessageDlgTimer('해당일 외래 수입결의 자동등록이 완료되었습니다.');
           BitBtnSAVE.Enabled := False ;
           BitBtnSAVEEnable   := False;
        end;

     finally
            //메모리를 해제한다.
            VarClear(US)          ;
            VarClear(FIS_DTE)     ;
            VarClear(SLP_CD)      ;
            VarClear(SEQNO)       ;
            VarClear(ROWNO)       ;
            VarClear(HOSPI)       ;
            VarClear(VALID)       ;
            VarClear(OCC_DTE)     ;
            VarClear(REGDTE)      ;
            VarClear(REG_USR)     ;
            VarClear(UPDT_DTE)    ;
            VarClear(UPDTPS)      ;
            VarClear(DEPT_CD)     ;
            VarClear(COST_UNT)    ;
            VarClear(FUNDS_KND_CD);
            VarClear(ACCT_CD)     ;
            VarClear(D_MONY)      ;
            VarClear(C_MONY)      ;
            VarClear(FUNDS_CD)    ;
            VarClear(BUD_AGRE_NO) ;
            VarClear(DET_REQ_NO)  ;
            VarClear(RPLC_SLPNO)  ;
            VarClear(SLP_ACT_CD)  ;
            VarClear(TITLE)       ;
            VarClear(VENDOR)      ;
            VarClear(BNK_CD)      ;
            VarClear(ACCNO)       ;
            VarClear(MGTNO)       ;
            VarClear(BIL_CD)      ;
            VarClear(BIL_NO)      ;
            VarClear(CUR_CD)      ;
            VarClear(EXC_RAT)     ;
            VarClear(SDTE)        ;
            VarClear(EDTE)        ;
            VarClear(COMMENTS)    ;
            VarClear(SVG_TRS_CD)  ;
            VarClear(MGTITEM1)    ;
            VarClear(MGTITEM2)    ;
            VarClear(MGTITEM3)    ;
            VarClear(CHECK_NO)    ;
            VarClear(EXENM)       ;
            VarClear(GUBUN)       ;
            VarClear(P_VENDOR_CD) ;

            VarClear(o_SEQNO);

            HideWait;
     end;
  finally
    BitBtnSAVE.Enabled := BitBtnSAVEEnable;
  end;
end;

procedure TGCFAUTOOCS.RzBitBtn4Click(Sender: TObject);
begin
     DateTimeEdit1.Date := DateTimeEdit1.Date - 1;
end;

procedure TGCFAUTOOCS.RzBitBtn6Click(Sender: TObject);
begin
     DateTimeEdit1.Date := DateTimeEdit1.Date + 1;
end;

procedure TGCFAUTOOCS.RzBitBtn5Click(Sender: TObject);
begin
     DateTimeEdit1.Date := Date;
end;

procedure TGCFAUTOOCS.FormShow(Sender: TObject);
begin
     DateTimeEdit1.Date := Date;

     IF (s_USERID = '2009073') THEN
     BEGIN
        RzBitBtnDelete.Visible := True;
     END;
end;

procedure TGCFAUTOOCS.RzBitBtnDeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc   : Integer;
   nCnt  : Integer;
begin

   // 2021.05.13 세미가 스스로 처리할수 있게.....
   IF (s_USERID = '2009073') THEN
   BEGIN
      IF MessageDlg('[' + DateTimeEdit1.Text + '] 의료수입 자동결의 등록 일자를 강제로 삭제하시겠습니까?' + #13#13
                  + '해당일자로 자동 등록된 외래 진료 수입결의내역이 있는 경우 수입결의 프로그램에서 반드시 삭제하세요.', mtInformation, [mbOk,
                     mbCancel], 0) = mrOK THEN
      BEGIN

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;

         WITH wQuery DO
         BEGIN
             Close;
             Sql.Clear;
             SQL.Text := 'SELECT * FROM GCAUTOMT                                                                 '
                       + ' WHERE FISDATE = ''' + StringReplace(DateTimeEdit1.Text, '-', '', [rfReplaceAll]) + ''''
                       + '   AND PROCESS = ''Y''                                                                 ';
             Open;
             nCnt := RecordCount;

             IF nCnt = 0 THEN
             BEGIN
                 MessageDlgTimer('[' + DateTimeEdit1.Text + '] 의료수입 등록일이 존재하지 않습니다.');
                 Exit;
             END
             ELSE IF (nCnt > 0) THEN
             BEGIN
//                 IF MessageDlg('[' + DateTimeEdit1.Text + '] 의료수입 등록일을 삭제 하시겠습니까?', mtInformation, [mbOk, mbCancel], 0) = mrCancel THEN
//                 Exit;

                 TRY
                    Close;
                    Sql.Clear;
                    Sql.Text := 'IF EXISTS  (                                                                             '
                              + ' SELECT * FROM GCAUTOMT                                                                  '
                              + '  WHERE FISDATE = ''' + StringReplace(DateTimeEdit1.Text, '-', '', [rfReplaceAll]) + ''' '
                              + '    AND PROCESS = ''Y''  )                                                               '
                              + 'BEGIN                                                                                    '
                              + ' DELETE FROM GCAUTOMT                                                                    '
                              + '  WHERE FISDATE = ''' + StringReplace(DateTimeEdit1.Text, '-', '', [rfReplaceAll]) + ''' '
                              + '    AND PROCESS = ''Y''                                                                  '
                              + 'END                                                                                      ';
                     ExecSQL;
                 EXCEPT
                   ON E: Exception DO BEGIN
                      wQuery.Destroy;
                      MessageDlgTimer('의료수입결의 등록 일자를 삭제하는데 실패했습니다.' + #13#10 +
                         E.Message);
                      Exit;
                   END;
                 END;
             END;
         END;
         wQuery.Destroy;
         MessageDlg('[' + DateTimeEdit1.Text + '] 의료수입 자동결의 등록 일자를 삭제하였습니다.', mtInformation, [mbOK], 0);
         RzBitBtn1.Click;
      END;
   END;

{
// if (s_USERID = '2009073') then begin
   if (s_USERID <> '') then begin
      if MessageDlg('[' + DateTimeEdit1.Text + '] 의료수입 자동결의 등록 일자를 강제로 삭제하시겠습니까?' + #13#13
                  + '해당일자로 자동 등록된 외래 진료 수입결의내역이 있는 경우 수입결의 프로그램에서 반드시 삭제하세요.', mtInformation, [mbOk,
                     mbCancel], 0) = mrOK then begin

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         try
            wQuery.SQL.Clear;
            wQuery.SQL.Text := 'DELETE FROM GCAUTOMT                                                                   '
                             + ' WHERE FISDATE = ''' + StringReplace(DateTimeEdit1.Text, '-', '', [rfReplaceAll]) + ''''
                             + '   AND PROCESS = ''Y''                                                                 ';
            wQuery.ExecSQL;
         except
            on E: Exception do begin
               wRc := rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('의료수입 자동결의 등록 일자를 삭제하는데 실패했습니다.' + #13#10 +
                  E.Message);
               Exit;
            end;
         end;

         wRc := commit_work(wQuery);
         wQuery.Destroy;

         MessageDlg('[' + DateTimeEdit1.Text + '] 의료수입 자동결의 등록 일자를 삭제하였습니다.', mtInformation, [mbOK], 0);

         RzBitBtn1.Click;
      end;
   end;
}   

END;

end.
