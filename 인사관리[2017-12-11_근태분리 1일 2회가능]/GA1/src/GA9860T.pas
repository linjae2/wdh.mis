unit GA9860T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DB, ADODB, Grids, BaseGrid, AdvGrid,
  AdvCGrid, ComCtrls, Excels,comobj, ActiveX;

type
  TGA9860S = class(TForm)
    Panel2: TPanel;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Label1: TLabel;
    adv_1: TAdvColumnGrid;
    b_Query: TADOQuery;
    aQuery: TADOQuery;
    Button5: TButton;
    c_Query: TADOQuery;
    Excel1: TExcel;
    pl_Wait2: TPanel;
    Label5: TLabel;
    Animate1: TAnimate;
    Button4: TButton;
    Button6: TButton;
    Label2: TLabel;
    Label3: TLabel;
    cmb_sutkid: TComboBox;
    cmb_sutkid1: TComboBox;
    dQuery: TADOQuery;
    rb_1: TRadioButton;
    rb_2: TRadioButton;
    Button7: TButton;
    Label4: TLabel;
    cbx_1: TComboBox;
    DTP1: TDateTimePicker;
    procedure FormShow(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure rb_1Click(Sender: TObject);
    procedure rb_2Click(Sender: TObject);
    procedure cmb_sutkidChange(Sender: TObject);

  private
    { Private declarations }
    function s_GACAPACT(var v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1 :Variant ) :  LongInt;
    function s_GACAPACT_n( v_CODNAME ,v_CODNAME1 :String ;var va_CODNAME , va_CODNAME1,va_TJO, va_DTE ,va_JOBTYPE_CD,va_POSRK_CD :Variant ) :  Integer;
    function s_GACAPACT_p(var v_dte :Variant ) :  Integer;
    function s_GACAPACT_np(s_dte,s_dte1, v_CODNAME ,v_CODNAME1 :String ;var va_CODNAME , va_CODNAME1,va_TJO, va_DTE ,va_SEQ :Variant ) :  Integer;
    function s_GACAPACT_pp(s_dte,s_dte1 :String ;var v_dte :Variant ) :  Integer;

    function s_GACAPACT_DEPT(v_gro,v_gro1 :String ;var v_dept,v_deptnm :Variant ) :  Integer;
    function s_GACAPACT_deptn(v_gro,v_gro1:String ;var v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1 :Variant ) :  LongInt;
    function s_GACAPACT_dept_k(v_CODNAME ,v_CODNAME1 :String ;var va_CODNAME , va_CODNAME1,va_DEPT_NM, va_TJO, va_THY :Variant ) :  Integer;
//    function s_GACAPACT_dept_k(var va_CODNAME , va_CODNAME1,va_DEPT_NM, va_TJO, va_THY :Variant ) :  Integer;
  public
   strsutkid  : Tstringlist;
    { Public declarations }
  end;

var
  GA9860S: TGA9860S;

implementation

uses GADMCOT, mUtils    , GA9860PT, GA9860PNT;

{$R *.dfm}

procedure Value_Insert(Query : TADOQuery; FieldNo : Integer; var data: Variant);
Var
   i : Integer;
Begin
   Query.First;
   Data := VarArrayCreate([0, Query.RecordCount], varVariant);

   i := 0;
   Repeat
      Data[i] := Query.Fields[FieldNo].AsString;
      inc(i);
      Query.Next;
   Until Query.Eof;
End;



procedure TGA9860S.FormShow(Sender: TObject);
begin
   if DataBaseString_Returnn_Value = 'jmis' then
      GA9860S.Caption := GA9860S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [운영모드]'
   else
      GA9860S.Caption := GA9860S.Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [테스트모드]';

     With GADMCOS do
     begin
       CDSet_Sysdate.Active := False;
       CDSet_Sysdate.Active := True;
//       DTP1.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
//       DTP2.Date := StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
        end;

   c_Query := TADOQuery.Create(Application);
   c_Query.Connection := GADMCOS.ADOConn;

   cmb_sutkid.Clear;
   cmb_sutkid1.Clear;
      With c_Query Do Begin
        Close;
         SQL.Clear;
          SQL.Add('  select DTE                ');
          SQL.Add('    from  GACAPADT          ');  //     GACAPACT
          SQL.Add('   GROUP BY   DTE           ');
          SQL.Add('   order BY   DTE    desc   ');
         Open;
          repeat
            cmb_sutkid.Items.Add( copy(fields[0].AsString,1,4)+'-'+copy(fields[0].AsString,5,2)+'-'+copy(fields[0].AsString,7,2) );
            cmb_sutkid1.Items.Add( copy(fields[0].AsString,1,4)+'-'+copy(fields[0].AsString,5,2)+'-'+copy(fields[0].AsString,7,2) );
           next;
          until eof;
       c_Query.Close;
       c_Query.Free;
   end;

end;

function TGA9860S.s_GACAPACT(var v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1 :Variant ) :  LongInt;
var
   aQuery: TADOQuery;
begin

aQuery := TADOQuery.Create(Application);
aQuery.Connection := GADMCOS.ADOConn;

{       With aQuery Do Begin
        Close;
         SQL.Clear;
         SQl.Add(' SELECT  CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''298''                                                                                ');
         SQl.Add('                WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''297''                                                                                               ');
         SQl.Add('                ELSE ZZ.JOBTYPE_CD END  JOBTYPE_CD                                                                                                                 ');
         SQl.Add('        ,CASE   WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''            ');
         SQl.Add('                WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD      ');
         SQl.Add('                ELSE ''''  END POSRK_CD                                                                                                                            ');
         SQl.Add('        ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                             ');
         SQl.Add('                WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                            ');
         SQl.Add('                ELSE ZZ.CODNAME END  CODNAME                                                                                                                       ');
         SQl.Add('        ,CASE   WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''       ');
         SQl.Add('                WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1   ');
         SQl.Add('                ELSE ''''  END CODNAME1                                                                                                                            ');
         SQl.Add('FROM                                                                                                                                                               ');
         SQl.Add(' (                                                                                                                                                                 ');
         SQl.Add('SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1, SUM(KK.JO) JO                                                                          ');
         SQl.Add('  FROM                                                                                                                                                             ');
         SQl.Add('     (                                                                                                                                                             ');
         SQl.Add('    SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DTE,SUM(B.CAPA_CNT) JO                                                                                                      ');
         SQl.Add('      FROM   GACAPADT    B                                                                                                                                         ');
         SQl.Add('    GROUP BY B.JOBTYPE_CD, B.POSRK_CD, B.DTE                                                                                                                       ');
         SQl.Add('    )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                                 ');
         SQl.Add('    ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                    ');
         SQl.Add('    WHERE KK.POSRK_CD = DD.CCD                                                                                                                                     ');
         SQl.Add('     AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                                  ');
         SQl.Add('     GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME                                                                                            ');
         SQl.Add('  )ZZ                                                                                                                                                              ');
         SQl.Add(' GROUP BY                                                                                                                                                          ');
         SQl.Add('    CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''298''                                                                                     ');
         SQl.Add('          WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''297''                                                                                                     ');
         SQl.Add('          ELSE ZZ.JOBTYPE_CD END                                                                                                                                   ');
         SQl.Add('   ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''                  ');
         SQl.Add('          WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD            ');
         SQl.Add('           ELSE ''''  END                                                                                                                                          ');
         SQl.Add('                                                                                                                                                                   ');
         SQl.Add('   ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                                  ');
         SQl.Add('          WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                                  ');
         SQl.Add('          ELSE ZZ.CODNAME END                                                                                                                                      ');
         SQl.Add('     ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''           ');
         SQl.Add('           WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1        ');
         SQl.Add('           ELSE ''''  END                                                                                                                                          ');
         SQl.Add('UNION ALL                                                                                                                                                          ');
         SQl.Add('  SELECT    CASE WHEN  PP.SEQ =''999'' THEN ''299''                                                                                                                ');
         SQl.Add('                 ELSE (PP.SEQ+''1'') END JOBTYPE_CD , '''' POSRK_CD,                                                                                               ');
         SQl.Add('                 PP.CODNAME +''소계'' CODNAME                                                                                                                      ');
         SQl.Add('                 ,'''' CODNAME1                                                                                                                                    ');
         SQl.Add('  FROM                                                                                                                                                             ');
         SQl.Add('  (                                                                                                                                                                ');
         SQl.Add('  SELECT  CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''소계''                                       ');
         SQl.Add('                ELSE ZZ.CODNAME END CODNAME                                                                                                                        ');
         SQl.Add('        , CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''999''                                        ');
         SQl.Add('                ELSE ZZ.JOBTYPE_CD END SEQ                                                                                                                         ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''02'' THEN  ZZ.JO ELSE 0 END) KA                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''20'' THEN  ZZ.JO ELSE 0 END) KB                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''23'' THEN  ZZ.JO ELSE 0 END) KC                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''24'' THEN  ZZ.JO ELSE 0 END) KD                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''16'' THEN  ZZ.JO ELSE 0 END) TA                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''94'' THEN  ZZ.JO ELSE 0 END) TB                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''95'' THEN  ZZ.JO ELSE 0 END) TC                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''96'' THEN  ZZ.JO ELSE 0 END) TD                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''93'' THEN  ZZ.JO ELSE 0 END) TF                                                                                             ');
         SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''97'' THEN  ZZ.JO ELSE 0 END) TG                                                                                             ');
         SQl.Add('     ,SUM(CASE WHEN ZZ.JOBTYPE_CD NOT IN (''02'',''20'',''23'',''24'',''16'',''94'', ''95'', ''96'',''93'',''97'') THEN ZZ.JO ELSE 0 END) JO                       ');
         SQl.Add('     ,ZZ.DTE                                                                                                                                                       ');
         SQl.Add('  FROM                                                                                                                                                             ');
         SQl.Add('  (                                                                                                                                                                ');
         SQl.Add('SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1, SUM(KK.JO) JO                                                                          ');
         SQl.Add('  FROM                                                                                                                                                             ');
         SQl.Add('     (                                                                                                                                                             ');
         SQl.Add('    SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DTE,SUM(B.CAPA_CNT) JO                                                                                                      ');
         SQl.Add('      FROM   GACAPADT    B                                                                                                                                         ');
         SQl.Add('    GROUP BY B.JOBTYPE_CD, B.POSRK_CD, B.DTE                                                                                                                       ');
         SQl.Add('    )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                                 ');
         SQl.Add('    ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                    ');
         SQl.Add('    WHERE KK.POSRK_CD = DD.CCD                                                                                                                                     ');
         SQl.Add('     AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                                  ');
         SQl.Add('     GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME                                                                                            ');
         SQl.Add('  )ZZ                                                                                                                                                              ');
         SQl.Add('  GROUP BY                                                                                                                                                         ');
         SQl.Add('          CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''소계''                                       ');
         SQl.Add('                ELSE ZZ.CODNAME END                                                                                                                                ');
         SQl.Add('        , CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''999''                                        ');
         SQl.Add('                ELSE ZZ.JOBTYPE_CD END                                                                                                                             ');
         SQl.Add('         ,ZZ.DTE                                                                                                                                                   ');
         SQl.Add('  )PP                                                                                                                                                              ');
         SQl.Add('  GROUP BY CASE WHEN  PP.SEQ =''999'' THEN ''299''                                                                                                                 ');
         SQl.Add('               ELSE (PP.SEQ+''1'') END,                                                                                                                            ');
         SQl.Add('          PP.CODNAME +''소계''                                                                                                                                     ');
         SQl.Add('  ORDER BY  JOBTYPE_CD                                                                                                                                             ');
}
         With aQuery Do Begin
         Close;
         SQL.Clear;
         SQl.Add(' select  jt.JOBTYPE_CD, jt.POSRK_CD                                                                                               ');
         SQl.Add('         , case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end JOBTYPE_NM                                       ');
         SQl.Add('         , case jt.POSRK_CD   when '' 1'' then ''겸직''   when '' 2'' then ''임상''                                               ');
         SQl.Add('                              when '' 3'' then ''전임의'' when '' 4'' then ''전공의''                                             ');
         SQl.Add('                              when ''34'' then ''4급이하''else CC007.CODNAME end POSRK_NM                                         ');
         SQl.Add('   from                                                                                                                           ');
         SQl.Add('         (                                                                                                                        ');
         SQl.Add('           select  case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''           ');
         SQl.Add('                                        else JOBTYPE_CD end JOBTYPE_CD                                                            ');
         SQl.Add('                  ,case when JOBTYPE_CD in (''20'')                                  then '' 1''                                  ');
         SQl.Add('                        when JOBTYPE_CD in (''23'')                                  then '' 2''                                  ');
         SQl.Add('                        when JOBTYPE_CD in (''93'', ''97'')                          then '' 3''                                  ');
         SQl.Add('                        when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')          then '' 4''                                  ');
         SQl.Add('                        when POSRK_CD   in (''34'', ''35'', ''36'')                  then ''34''                                  ');
         SQl.Add('                        else POSRK_CD   end POSRK_CD                                                                              ');
         SQl.Add('            from (                                                                                                                ');
         SQl.Add('                            select DTE, JOBTYPE_CD, POSRK_CD from GACAPADT                                                        ');
         SQl.Add('                             group by DTE,JOBTYPE_CD, POSRK_CD                                                                    ');
         SQl.Add('                        ) jt                                                                                                      ');
         SQl.Add('           group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''          ');
         SQl.Add('                                         else JOBTYPE_CD end                                                                      ');
         SQl.Add('                   ,case when JOBTYPE_CD  in (''20'')                                  then '' 1''                                ');
         SQl.Add('                         when JOBTYPE_CD  in (''23'')                                  then '' 2''                                ');
         SQl.Add('                         when JOBTYPE_CD  in (''93'', ''97'')                          then '' 3''                                ');
         SQl.Add('                         when JOBTYPE_CD  in (''16'', ''94'', ''95'', ''96'')          then '' 4''                                ');
         SQl.Add('                         when POSRK_CD    in (''34'', ''35'', ''36'')                  then ''34''                                ');
         SQl.Add('                         else POSRK_CD    end                                                                                     ');
         SQl.Add('  ) jt    left join CCCODEST CC005 on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                      ');
         SQl.Add('          left join CCCODEST CC007     on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                                    ');
         SQl.Add(' group by    jt.JOBTYPE_CD, jt.POSRK_CD                                                                                           ');
         SQl.Add('            ,case jt.JOBTYPE_CD when ''00'' then ''의사직''  else CC005.CODNAME end                                               ');
         SQl.Add('            ,case jt.POSRK_CD   when '' 1'' then ''겸직''    when '' 2'' then ''임상''                                            ');
         SQl.Add('                                when '' 3'' then ''전임의''  when '' 4'' then ''전공의''                                          ');
         SQl.Add('                                when ''34'' then ''4급이하'' else CC007.CODNAME end                                               ');
         SQl.Add('UNION ALL                                                                                                                         ');
         SQl.Add('select  jt.JOBTYPE_CD, ''ZZ''   POSRK_CD                                                                                          ');
         SQl.Add('        ,case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end JOBTYPE_NM                                         ');
         SQl.Add('        ,''소계''   POSRK_NM                                                                                                      ');
         SQl.Add('  from                                                                                                                            ');
         SQl.Add('  	(                                                                                                                             ');
         SQl.Add('		   select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                ');
         SQl.Add('                   else JOBTYPE_CD end JOBTYPE_CD                                                                                 ');
         SQl.Add('          	 , case  when JOBTYPE_CD in (''20'')                        then '' 1''                                               ');
         SQl.Add('    					       when JOBTYPE_CD in (''23'')					              then '' 2''                                               ');
         SQl.Add('               			 when JOBTYPE_CD in (''93'', ''97'')			          then '' 3''                                               ');
         SQl.Add('               			 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')then '' 4''                                               ');
         SQl.Add('          					 when POSRK_CD   in (''34'', ''35'', ''36'')     	  then ''34''                                               ');
         SQl.Add('          					 else POSRK_CD   end POSRK_CD                                                                                 ');
         SQl.Add('         from (                                                                                                                   ');
         SQl.Add('						       	select DTE, JOBTYPE_CD, POSRK_CD from GACAPADT                                                                ');
         SQl.Add('                    group by  DTE, JOBTYPE_CD, POSRK_CD                                                                           ');
         SQl.Add('      						) jt                                                                                                            ');
         SQl.Add('		     group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''            ');
         SQl.Add('                       else JOBTYPE_CD end                                                                                        ');
         SQl.Add('       					, case when JOBTYPE_CD in (''20'')                            then '' 1''                                         ');
         SQl.Add('			      					     when JOBTYPE_CD in (''23'')					              then '' 2''                                         ');
         SQl.Add('      								     when JOBTYPE_CD in (''93'', ''97'')  			        then '' 3''                                         ');
         SQl.Add('      								     when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')then '' 4''                                         ');
         SQl.Add('      								     when POSRK_CD in (''34'', ''35'', ''36'')          then ''34''                                         ');
         SQl.Add('                  else POSRK_CD end                                                                                               ');
         SQl.Add('  )jt      left join CCCODEST CC005	on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                     ');
         SQl.Add('               left join CCCODEST CC007 	on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                                 ');
         SQl.Add(' group by jt.JOBTYPE_CD,                                                                                                          ');
         SQl.Add('         case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end                                                    ');
         SQl.Add(' order by jt.JOBTYPE_CD, jt.POSRK_CD                                                                                              ');
         SQl.Add('                                                                                                                                  ');
                                                                                                                                                    
        Open;

        Value_Insert(aQuery,  0, v_JOBTYPE_CD);
        Value_Insert(aQuery,  1, v_POSRK_CD);                                                                                                       
        Value_Insert(aQuery,  2, v_CODNAME);
        Value_Insert(aQuery,  3, v_CODNAME1);
         Result := RecordCount;
    end;
     aQuery.Close;
     aQuery.Free;
end;

function TGA9860S.s_GACAPACT_n(v_CODNAME ,v_CODNAME1 :String ;var va_CODNAME , va_CODNAME1,va_TJO, va_DTE ,va_JOBTYPE_CD,va_POSRK_CD :Variant ) :  Integer;
var
b_Query: TADOQuery;
begin

    b_Query := TADOQuery.Create(Application);
    b_Query.Connection := GADMCOS.ADOConn;


{        With b_Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' SELECT  Q.CODNAME,Q.CODNAME1,Q.TJO ,Q.DTE ,Q.SEQ                                                                                                                         ');
          SQl.Add('   FROM                                                                                                                                                                   ');
          SQl.Add('    (                                                                                                                                                                     ');
          SQl.Add('    SELECT  PP.CODNAME                                                                                                                                                    ');
          SQl.Add('           ,PP.CODNAME1                                                                                                                                                   ');
          SQl.Add('           ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''997'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''02'' THEN   ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''20'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''23'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''24'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 ELSE PP.JOBTYPE_CD END SEQ                                                                                                                               ');
          SQl.Add('           ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN                                                                                                                        ');
          SQl.Add('                    TA + TB + TC +TD                                                                                                                                      ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''997'' THEN                                                                                                                        ');
          SQl.Add('                    TF + TG                                                                                                                                               ');
          SQl.Add('                 ELSE PP.JO END TJO     ,PP.DTE                                                                                                                           ');
          SQl.Add('    FROM                                                                                                                                                                  ');
          SQl.Add('     (                                                                                                                                                                    ');
          SQl.Add('       SELECT  CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                                 ');
          SQl.Add('                      WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                                ');
          SQl.Add('                      ELSE ZZ.JOBTYPE_CD END  JOBTYPE_CD                                                                                                                  ');
          SQl.Add('              ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                              ');
          SQl.Add('                      WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                             ');
          SQl.Add('                      ELSE ZZ.CODNAME END  CODNAME                                                                                                                        ');
          SQl.Add('              ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''              ');
          SQl.Add('                      WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD       ');
          SQl.Add('                      ELSE ''''  END POSRK_CD                                                                                                                             ');
          SQl.Add('              ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''         ');
          SQl.Add('                     WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1     ');
          SQl.Add('                     ELSE ''''  END CODNAME1                                                                                                                              ');
          SQl.Add('             ,SUM( CASE   WHEN ZZ.JOBTYPE_CD =''02'' THEN  ZZ.JO   /*감사*/                                                                                               ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD =''20'' THEN  ZZ.JO   /*겸직교수 */                                                                                          ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD =''23'' THEN  ZZ.JO   /*임상교수 */                                                                                          ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD =''24'' THEN  ZZ.JO   /*촉탁교수 */                                                                                          ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD NOT IN (''16'',''94'', ''95'', ''96'',''93'',''97'' ) THEN  ZZ.JO                                                            ');
          SQl.Add('                    END ) JO                                                                                                                                              ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''16'' THEN  ZZ.JO ELSE 0 END) TA                                                                                            ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''94'' THEN  ZZ.JO ELSE 0 END) TB                                                                                            ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''95'' THEN  ZZ.JO ELSE 0  END) TC                                                                                           ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''96'' THEN  ZZ.JO ELSE 0 END) TD                                                                                            ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''93'' THEN  ZZ.JO ELSE 0  END) TF                                                                                           ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''97'' THEN  ZZ.JO ELSE 0  END) TG   ,ZZ.DTE                                                                                 ');
          SQl.Add('         FROM                                                                                                                                                             ');
          SQl.Add('          (                                                                                                                                                               ');
          SQl.Add('SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1, SUM(KK.JO) JO                                                                          ');
          SQl.Add('  FROM                                                                                                                                                             ');
          SQl.Add('     (                                                                                                                                                             ');
          SQl.Add('    SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DTE,SUM(B.CAPA_CNT) JO                                                                                                      ');
          SQl.Add('      FROM   GACAPADT    B                                                                                                                                         ');
          SQl.Add('    GROUP BY B.JOBTYPE_CD, B.POSRK_CD, B.DTE                                                                                                                       ');
          SQl.Add('    )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                                 ');
          SQl.Add('    ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                    ');
          SQl.Add('    WHERE KK.POSRK_CD = DD.CCD                                                                                                                                     ');
          SQl.Add('     AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                                  ');
          SQl.Add('     GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME                                                                                            ');
          SQl.Add('         )ZZ                                                                                                                                                              ');
          SQl.Add('     GROUP BY                                                                                                                                                             ');
          SQl.Add('            CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                                    ');
          SQl.Add('                  WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                                    ');
          SQl.Add('                  ELSE ZZ.JOBTYPE_CD END                                                                                                                                  ');
          SQl.Add('           ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                                 ');
          SQl.Add('                  WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                                 ');
          SQl.Add('                  ELSE ZZ.CODNAME END                                                                                                                                     ');
          SQl.Add('           ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''                 ');
          SQl.Add('                  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD           ');
          SQl.Add('                   ELSE ''''  END                                                                                                                                         ');
          SQl.Add('           ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''            ');
          SQl.Add('                   WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1       ');
          SQl.Add('                   ELSE ''''  END       ,ZZ.DTE                                                                                                                           ');
          SQl.Add('        ) PP                                                                                                                                                              ');
          SQl.Add('   group by PP.CODNAME                                                                                                                                                    ');
          SQl.Add('           ,PP.CODNAME1                                                                                                                                                   ');
          SQl.Add('           ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''997'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''02'' THEN   ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''20'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''23'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''24'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 ELSE PP.JOBTYPE_CD END   ,PP.DTE                                                                                                                         ');
          SQl.Add('  UNION ALL                                                                                                                                                               ');
          SQl.Add('SELECT  PP.CODNAME +''소계'' CODNAME                                                                                                                                      ');
          SQl.Add('        ,'''' CODNAME1,PP.SEQ                                                                                                                                             ');
          SQl.Add('        ,(CASE WHEN PP.SEQ  =''999'' THEN                                                                                                                                 ');
          SQl.Add('                   TA + TB + TC +TD +TF + TG + KA + KB + KC +KD                                                                                                           ');
          SQl.Add('              ELSE PP.JO END )TJO     ,PP.DTE                                                                                                                             ');
          SQl.Add('FROM                                                                                                                                                                      ');
          SQl.Add(' (                                                                                                                                                                        ');
          SQl.Add(' SELECT  CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''소계''                                               ');
          SQl.Add('             ELSE ZZ.CODNAME END CODNAME                                                                                                                                  ');
          SQl.Add('     , CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''999''                                                  ');
          SQl.Add('             ELSE ZZ.JOBTYPE_CD END SEQ                                                                                                                                   ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''02'' THEN  ZZ.JO ELSE 0 END) KA                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''20'' THEN  ZZ.JO ELSE 0 END) KB                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''23'' THEN  ZZ.JO ELSE 0 END) KC                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''24'' THEN  ZZ.JO ELSE 0 END) KD                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''16'' THEN  ZZ.JO ELSE 0 END) TA                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''94'' THEN  ZZ.JO ELSE 0 END) TB                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''95'' THEN  ZZ.JO ELSE 0 END) TC                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''96'' THEN  ZZ.JO ELSE 0 END) TD                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''93'' THEN  ZZ.JO ELSE 0 END) TF                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''97'' THEN  ZZ.JO ELSE 0 END) TG                                                                                                    ');
          SQl.Add('    ,SUM(CASE WHEN ZZ.JOBTYPE_CD NOT IN (''02'',''20'',''23'',''24'',''16'',''94'', ''95'', ''96'',''93'',''97'') THEN ZZ.JO ELSE 0 END) JO        ,ZZ.DTE                ');
          SQl.Add('    FROM                                                                                                                                                                  ');
          SQl.Add('  (                                                                                                                                                                       ');
          SQl.Add('SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1, SUM(KK.JO) JO                                                                          ');
          SQl.Add('  FROM                                                                                                                                                             ');
          SQl.Add('     (                                                                                                                                                             ');
          SQl.Add('    SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DTE,SUM(B.CAPA_CNT) JO                                                                                                      ');
          SQl.Add('      FROM   GACAPADT    B                                                                                                                                         ');
          SQl.Add('    GROUP BY B.JOBTYPE_CD, B.POSRK_CD, B.DTE                                                                                                                       ');
          SQl.Add('    )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                                 ');
          SQl.Add('    ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                    ');
          SQl.Add('    WHERE KK.POSRK_CD = DD.CCD                                                                                                                                     ');
          SQl.Add('     AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                                  ');
          SQl.Add('     GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME                                                                                            ');
          SQl.Add('  )ZZ                                                                                                                                                                     ');
          SQl.Add('  GROUP BY                                                                                                                                                                ');
          SQl.Add('          CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''소계''                                              ');
          SQl.Add('                ELSE ZZ.CODNAME END                                                                                                                                       ');
          SQl.Add('        , CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''999''                                               ');
          SQl.Add('                ELSE ZZ.JOBTYPE_CD END    ,ZZ.DTE                                                                                                                         ');
          SQl.Add('  )PP                                                                                                                                                                     ');
          SQl.Add('  GROUP BY  PP.CODNAME,PP.SEQ  ,PP.DTE                                                                                                                                    ');
          SQl.Add('  )Q                                                                                                                                                                      ');
          SQl.Add(' WHERE  Q.CODNAME = :v_CODNAME                                                                                                                                            ');
          SQl.Add('     AND Q.CODNAME1 =:v_CODNAME1                                                                                                                                          ');
          SQl.Add('  GROUP BY Q.CODNAME,Q.CODNAME1,Q.TJO ,Q.DTE ,Q.SEQ                                                                                                                       ');
          SQl.Add('  HAVING Q.TJO >  0                                                                                                                                                       ');
          SQl.Add(' ORDER BY  Q.DTE DESC,Q.SEQ DESC ,Q.TJO ,Q.CODNAME,Q.CODNAME1                                                                                                             ');
}
      With b_Query Do Begin
         Close;
          SQL.Clear;
          SQl.Add(' select PP.CODNAME,PP.CODNAME1,PP.TJO,PP.DTE, PP.JOBTYPE_CD, PP.POSRK_CD                                                              ');
          SQl.Add('  FROM                                                                                                                                ');
          SQl.Add('    (                                                                                                                                 ');
          SQl.Add('      select jt.JOBTYPE_CD, jt.POSRK_CD,                                                                                              ');
          SQl.Add('              case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end CODNAME                                           ');
          SQl.Add('             ,case jt.POSRK_CD   when '' 1'' then ''겸직''   when '' 2'' then ''임상''                                                ');
          SQl.Add('                                 when '' 3'' then ''전임의'' when '' 4'' then ''전공의''                                              ');
          SQl.Add('                                 when ''34'' then ''4급이하''else CC007.CODNAME end CODNAME1                                          ');
          SQl.Add('          , CAPA_CNT  TJO, jt.DTE                                                                                                     ');
          SQl.Add('      from                                                                                                                            ');
          SQl.Add('         (                                                                                                                            ');
          SQl.Add('        select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                   ');
          SQl.Add('                                                     else JOBTYPE_CD end JOBTYPE_CD                                                   ');
          SQl.Add('                    , case when JOBTYPE_CD in (''20'')                                               then '' 1''                      ');
          SQl.Add('                                 when JOBTYPE_CD in (''23'')                                         then '' 2''                      ');
          SQl.Add('                                 when JOBTYPE_CD in (''93'', ''97'')                                 then '' 3''                      ');
          SQl.Add('                                 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')                 then '' 4''                      ');
          SQl.Add('                                 when POSRK_CD   in (''34'', ''35'', ''36'')                         then ''34''                      ');
          SQl.Add('                                 else POSRK_CD   end POSRK_CD                                                                         ');
          SQl.Add('                 , sum(CAPA_CNT) CAPA_CNT,DTE                                                                                         ');
          SQl.Add('            from (                                                                                                                    ');
          SQl.Add('                            select DTE, JOBTYPE_CD, POSRK_CD, CAPA_CNT from GACAPADT                                                  ');
          SQl.Add('                            group by DTE,JOBTYPE_CD, POSRK_CD, CAPA_CNT                                                               ');
          SQl.Add('                        ) jt                                                                                                          ');
          SQl.Add('        group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                 ');
          SQl.Add('                                    else JOBTYPE_CD end                                                                               ');
          SQl.Add('                    , case when JOBTYPE_CD in (''20'')                                               then '' 1''                      ');
          SQl.Add('                                 when JOBTYPE_CD in (''23'')                                         then '' 2''                      ');
          SQl.Add('                                 when JOBTYPE_CD in (''93'', ''97'')                                 then '' 3''                      ');
          SQl.Add('                                 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')                 then '' 4''                      ');
          SQl.Add('                                 when POSRK_CD   in (''34'', ''35'', ''36'')                         then ''34''                      ');
          SQl.Add('                                 else POSRK_CD   end,DTE                                                                              ');
          SQl.Add(') jt  left join CCCODEST CC005  on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                             ');
          SQl.Add('                     left join CCCODEST CC007   on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                               ');
          SQl.Add('union all                                                                                                                             ');
          SQl.Add('select    jt.JOBTYPE_CD, ''ZZ'',                                                                                                      ');
          SQl.Add('         case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end CODNAME                                                ');
          SQl.Add('          , ''소계'' CODNAME1                                                                                                         ');
          SQl.Add('          , sum(CAPA_CNT)  TJO, jt.DTE                                                                                                ');
          SQl.Add('from                                                                                                                                  ');
          SQl.Add('        (                                                                                                                             ');
          SQl.Add('         select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                  ');
          SQl.Add('                                     else JOBTYPE_CD end JOBTYPE_CD                                                                   ');
          SQl.Add('                    , case when JOBTYPE_CD in (''20'')                        then '' 1''                                             ');
          SQl.Add('                           when JOBTYPE_CD in (''23'')                        then '' 2''                                             ');
          SQl.Add('                           when JOBTYPE_CD in (''93'', ''97'')                then '' 3''                                             ');
          SQl.Add('                           when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')then '' 4''                                             ');
          SQl.Add('                           when POSRK_CD   in (''34'', ''35'', ''36'')        then ''34''                                             ');
          SQl.Add('                           else POSRK_CD   end POSRK_CD                                                                               ');
          SQl.Add('                 , sum(CAPA_CNT) CAPA_CNT,DTE                                                                                         ');
          SQl.Add('            from (                                                                                                                    ');
          SQl.Add('                            select DTE, JOBTYPE_CD, POSRK_CD,  CAPA_CNT from GACAPADT                                                 ');
          SQl.Add('                            group by DTE,JOBTYPE_CD, POSRK_CD,  CAPA_CNT                                                              ');
          SQl.Add('                        ) jt                                                                                                          ');
          SQl.Add('        group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                 ');
          SQl.Add('                                    else JOBTYPE_CD end                                                                               ');
          SQl.Add('                    , case when JOBTYPE_CD in (''20'')                                                 then '' 1''                    ');
          SQl.Add('                                 when JOBTYPE_CD in (''23'')                                           then '' 2''                    ');
          SQl.Add('                                 when JOBTYPE_CD in (''93'', ''97'')                                   then '' 3''                    ');
          SQl.Add('                                 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')                   then '' 4''                    ');
          SQl.Add('                                 when POSRK_CD   in (''34'', ''35'', ''36'')                           then ''34''                    ');
          SQl.Add('                                 else POSRK_CD   end ,DTE                                                                             ');
          SQl.Add(') jt  left join CCCODEST CC005  on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                             ');
          SQl.Add('                     left join CCCODEST CC007   on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                               ');
          SQl.Add('                                                                                                                                      ');
          SQl.Add('    group by  jt.JOBTYPE_CD, case   jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end, jt.DTE                          ');
          SQl.Add(' )PP                                                                                                                                  ');
          SQl.Add('WHERE  PP.CODNAME = :v_CODNAME                                                                                                        ');
          SQl.Add('  AND  PP.CODNAME1 =:v_CODNAME1                                                                                                       ');
          SQl.Add('group by PP.CODNAME,PP.CODNAME1,PP.TJO,PP.DTE, PP.JOBTYPE_CD, PP.POSRK_CD                                                             ');
          SQl.Add('order by PP.JOBTYPE_CD, PP.POSRK_CD                                                                                                   ');

                                                                                                                                                         
       b_Query.Parameters.ParamByName('v_CODNAME').Value :=   v_CODNAME   ;                                                                              
       b_Query.Parameters.ParamByName('v_CODNAME1').Value :=  v_CODNAME1  ;                                                                              
                                                                                                                                                         
         Open;                                                                                                                                           

        Value_Insert(b_Query,  0, va_CODNAME);
        Value_Insert(b_Query,  1, va_CODNAME1);
        Value_Insert(b_Query,  2, va_TJO);
        Value_Insert(b_Query,  3, va_DTE);
        Value_Insert(b_Query,  4, va_JOBTYPE_CD);
        Value_Insert(b_Query,  5, va_POSRK_CD);
       Result := RecordCount;
      end;
      b_Query.Close;
      b_Query.Free;
end;


function TGA9860S.s_GACAPACT_p(var v_dte :Variant ) :  Integer;
var
   c_Query: TADOQuery;
   i, iResult: Integer;
begin

c_Query := TADOQuery.Create(Application);
c_Query.Connection := GADMCOS.ADOConn;


       With c_Query Do Begin
        Close;
         SQL.Clear;
         SQl.Add('SELECT   DTE         ');
         SQl.Add('FROM   GACAPADT     ');    //GACAPACT
         SQl.Add('GROUP BY   DTE      ');

       Open;

      if ReCordCount > 0 then
         v_dte := VarArrayCreate([0, RecordCount-1], VarVariant);
         for i := 0 to RecordCount - 1 do begin
             v_dte[i] := c_Query.FieldByName('DTE').AsString;
             Next;
         end;
         Result := RecordCount;
      end;

     c_Query.Close;
     c_Query.Free;
end;

function TGA9860S.s_GACAPACT_np(s_dte,s_dte1,v_CODNAME ,v_CODNAME1 :String ;var va_CODNAME , va_CODNAME1,va_TJO, va_DTE ,va_SEQ :Variant ) :  Integer;
var
b_Query: TADOQuery;
begin

    b_Query := TADOQuery.Create(Application);
    b_Query.Connection := GADMCOS.ADOConn;


        With b_Query Do Begin
         Close;
          SQL.Clear;

          SQl.Add(' SELECT  Q.CODNAME,Q.CODNAME1,Q.TJO ,Q.DTE ,Q.SEQ                                                                                                                         ');
          SQl.Add('   FROM                                                                                                                                                                   ');
          SQl.Add('    (                                                                                                                                                                     ');
          SQl.Add('    SELECT  PP.CODNAME                                                                                                                                                    ');
          SQl.Add('           ,PP.CODNAME1                                                                                                                                                   ');
          SQl.Add('           ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''997'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''02'' THEN   ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''20'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''23'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''24'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 ELSE PP.JOBTYPE_CD END SEQ                                                                                                                               ');
          SQl.Add('           ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN                                                                                                                        ');
          SQl.Add('                    TA + TB + TC +TD                                                                                                                                      ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''997'' THEN                                                                                                                        ');
          SQl.Add('                    TF + TG                                                                                                                                               ');
          SQl.Add('                 ELSE PP.JO END TJO     ,PP.DTE                                                                                                                           ');
          SQl.Add('    FROM                                                                                                                                                                  ');
          SQl.Add('     (                                                                                                                                                                    ');
          SQl.Add('       SELECT  CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                                 ');
          SQl.Add('                      WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                                ');
          SQl.Add('                      ELSE ZZ.JOBTYPE_CD END  JOBTYPE_CD                                                                                                                  ');
          SQl.Add('              ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                              ');
          SQl.Add('                      WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                             ');
          SQl.Add('                      ELSE ZZ.CODNAME END  CODNAME                                                                                                                        ');
          SQl.Add('              ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''              ');
          SQl.Add('                      WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD       ');
          SQl.Add('                      ELSE ''''  END POSRK_CD                                                                                                                             ');
          SQl.Add('              ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''         ');
          SQl.Add('                     WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1     ');
          SQl.Add('                     ELSE ''''  END CODNAME1                                                                                                                              ');
          SQl.Add('             ,SUM( CASE   WHEN ZZ.JOBTYPE_CD =''02'' THEN  ZZ.JO   /*감사*/                                                                                               ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD =''20'' THEN  ZZ.JO   /*겸직교수 */                                                                                          ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD =''23'' THEN  ZZ.JO   /*임상교수 */                                                                                          ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD =''24'' THEN  ZZ.JO   /*촉탁교수 */                                                                                          ');
          SQl.Add('                          WHEN ZZ.JOBTYPE_CD NOT IN (''16'',''94'', ''95'', ''96'',''93'',''97'' ) THEN  ZZ.JO                                                            ');
          SQl.Add('                    END ) JO                                                                                                                                              ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''16'' THEN  ZZ.JO ELSE 0 END) TA                                                                                            ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''94'' THEN  ZZ.JO ELSE 0 END) TB                                                                                            ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''95'' THEN  ZZ.JO ELSE 0  END) TC                                                                                           ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''96'' THEN  ZZ.JO ELSE 0 END) TD                                                                                            ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''93'' THEN  ZZ.JO ELSE 0  END) TF                                                                                           ');
          SQl.Add('             ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''97'' THEN  ZZ.JO ELSE 0  END) TG   ,ZZ.DTE                                                                                 ');
          SQl.Add('         FROM                                                                                                                                                             ');
          SQl.Add('          (                                                                                                                                                               ');
          SQl.Add('         SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1, SUM(KK.JO) JO                                                                        ');
          SQl.Add('           FROM                                                                                                                                                           ');
          SQl.Add('              (                                                                                                                                                           ');
          SQl.Add('             SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DEPT_CD,B.DTE,    SUM(B.CAPA_CNT) JO                                                                                      ');
          SQl.Add('               FROM   GACAPACT    B,                                                                                                                                      ');
          SQl.Add('              (SELECT   A.POSRK_CD,A.DEPT_CD ,A.DTE DTE FROM GACAPACT  A                                                                                                  ');
          SQl.Add('               GROUP BY   A.POSRK_CD,A.DEPT_CD,A.DTE  ) C,                                                                                                                ');
          SQl.Add('             (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D                                                                                                          ');
          SQl.Add('                WHERE  B.DEPT_CD  = C.DEPT_CD                                                                                                                             ');
          SQl.Add('                  AND    B.DTE        = C.DTE                                                                                                                             ');
          SQl.Add('                  AND    B.POSRK_CD = C.POSRK_CD                                                                                                                          ');
          SQl.Add('                  AND    B.DEPT_CD  = D.DEPT_CD                                                                                                                           ');
          SQl.Add('             GROUP BY B.JOBTYPE_CD, B.POSRK_CD, B.DEPT_CD,B.DTE                                                                                                           ');
          SQl.Add('             )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                               ');
          SQl.Add('             ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                  ');
          SQl.Add('             WHERE KK.POSRK_CD = DD.CCD                                                                                                                                   ');
          SQl.Add('             AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                                 ');
          SQl.Add('             GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME                                                                                           ');
          SQl.Add('         )ZZ                                                                                                                                                              ');
          SQl.Add('     GROUP BY                                                                                                                                                             ');
          SQl.Add('            CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                                    ');
          SQl.Add('                  WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                                    ');
          SQl.Add('                  ELSE ZZ.JOBTYPE_CD END                                                                                                                                  ');
          SQl.Add('           ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                                 ');
          SQl.Add('                  WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                                 ');
          SQl.Add('                  ELSE ZZ.CODNAME END                                                                                                                                     ');
          SQl.Add('           ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''                 ');
          SQl.Add('                  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD           ');
          SQl.Add('                   ELSE ''''  END                                                                                                                                         ');
          SQl.Add('           ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''            ');
          SQl.Add('                   WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1       ');
          SQl.Add('                   ELSE ''''  END       ,ZZ.DTE                                                                                                                           ');
          SQl.Add('        ) PP                                                                                                                                                              ');
          SQl.Add('   group by PP.CODNAME                                                                                                                                                    ');
          SQl.Add('           ,PP.CODNAME1                                                                                                                                                   ');
          SQl.Add('           ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''997'' THEN  ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''02'' THEN   ''999''                                                                                                               ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''20'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''23'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 WHEN PP.JOBTYPE_CD  =''24'' THEN  ''999''                                                                                                                ');
          SQl.Add('                 ELSE PP.JOBTYPE_CD END   ,PP.DTE                                                                                                                         ');
          SQl.Add('  UNION ALL                                                                                                                                                               ');
          SQl.Add('SELECT  PP.CODNAME +''소계'' CODNAME                                                                                                                                      ');
          SQl.Add('        ,'''' CODNAME1,PP.SEQ                                                                                                                                             ');
          SQl.Add('        ,(CASE WHEN PP.SEQ  =''999'' THEN                                                                                                                                 ');
          SQl.Add('                   TA + TB + TC +TD +TF + TG + KA + KB + KC +KD                                                                                                           ');
          SQl.Add('              ELSE PP.JO END )TJO     ,PP.DTE                                                                                                                             ');
          SQl.Add('FROM                                                                                                                                                                      ');
          SQl.Add(' (                                                                                                                                                                        ');
          SQl.Add(' SELECT  CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''소계''                                               ');
          SQl.Add('             ELSE ZZ.CODNAME END CODNAME                                                                                                                                  ');
          SQl.Add('     , CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''999''                                                  ');
          SQl.Add('             ELSE ZZ.JOBTYPE_CD END SEQ                                                                                                                                   ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''02'' THEN  ZZ.JO ELSE 0 END) KA                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''20'' THEN  ZZ.JO ELSE 0 END) KB                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''23'' THEN  ZZ.JO ELSE 0 END) KC                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''24'' THEN  ZZ.JO ELSE 0 END) KD                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''16'' THEN  ZZ.JO ELSE 0 END) TA                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''94'' THEN  ZZ.JO ELSE 0 END) TB                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''95'' THEN  ZZ.JO ELSE 0 END) TC                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''96'' THEN  ZZ.JO ELSE 0 END) TD                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''93'' THEN  ZZ.JO ELSE 0 END) TF                                                                                                    ');
          SQl.Add('     ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''97'' THEN  ZZ.JO ELSE 0 END) TG                                                                                                    ');
          SQl.Add('    ,SUM(CASE WHEN ZZ.JOBTYPE_CD NOT IN (''02'',''20'',''23'',''24'',''16'',''94'', ''95'', ''96'',''93'',''97'') THEN ZZ.JO ELSE 0 END) JO        ,ZZ.DTE                ');
          SQl.Add('    FROM                                                                                                                                                                  ');
          SQl.Add('  (                                                                                                                                                                       ');
          SQl.Add('  SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1, SUM(KK.JO) JO                                                                               ');
          SQl.Add('   FROM                                                                                                                                                                   ');
          SQl.Add('      (                                                                                                                                                                   ');
          SQl.Add('     SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DEPT_CD,B.DTE,    SUM(B.CAPA_CNT) JO                                                                                              ');
          SQl.Add('       FROM   GACAPACT    B,                                                                                                                                              ');
          SQl.Add('     (SELECT   A.POSRK_CD,A.DEPT_CD ,A.DTE DTE FROM GACAPACT  A                                                                                                           ');
          SQl.Add('        GROUP BY   A.POSRK_CD,A.DEPT_CD,A.DTE  ) C,                                                                                                                       ');
          SQl.Add('     (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D                                                                                                                  ');
          SQl.Add('        WHERE  B.DEPT_CD  = C.DEPT_CD                                                                                                                                     ');
          SQl.Add('          AND    B.DTE        = C.DTE                                                                                                                                     ');
          SQl.Add('          AND    B.POSRK_CD = C.POSRK_CD                                                                                                                                  ');
          SQl.Add('          AND    B.DEPT_CD  = D.DEPT_CD                                                                                                                                   ');
          SQl.Add('     GROUP BY B.JOBTYPE_CD, B.POSRK_CD, B.DEPT_CD,B.DTE                                                                                                                   ');
          SQl.Add('     )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                                       ');
          SQl.Add('     ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                          ');
          SQl.Add('     WHERE KK.POSRK_CD = DD.CCD                                                                                                                                           ');
          SQl.Add('     AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                                         ');
          SQl.Add('     GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME                                                                                                   ');
          SQl.Add('  )ZZ                                                                                                                                                                     ');
          SQl.Add('  GROUP BY                                                                                                                                                                ');
          SQl.Add('          CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''소계''                                              ');
          SQl.Add('                ELSE ZZ.CODNAME END                                                                                                                                       ');
          SQl.Add('        , CASE  WHEN ZZ.JOBTYPE_CD IN (''02'',''20'',''23'',''24'',''16'',''94'',''95'',''96'',''93'',''97'')  THEN ''999''                                               ');
          SQl.Add('                ELSE ZZ.JOBTYPE_CD END    ,ZZ.DTE                                                                                                                         ');
          SQl.Add('  )PP                                                                                                                                                                     ');
          SQl.Add('  GROUP BY  PP.CODNAME,PP.SEQ  ,PP.DTE                                                                                                                                    ');
          SQl.Add('  )Q                                                                                                                                                                      ');
          SQl.Add(' WHERE  Q.CODNAME = :v_CODNAME                                                                                                                                            ');
          SQl.Add('     AND Q.CODNAME1 =:v_CODNAME1                                                                                                                                          ');
          SQl.Add('     AND Q.DTE  >=:s_dte                                                                                                                                          ');
          SQl.Add('     AND Q.DTE  <=:s_dte1                                                                                                                                          ');

          SQl.Add('  GROUP BY Q.CODNAME,Q.CODNAME1,Q.TJO ,Q.DTE ,Q.SEQ                                                                                                                       ');
          SQl.Add(' ORDER BY  Q.DTE DESC,Q.SEQ DESC ,Q.TJO ,Q.CODNAME,Q.CODNAME1                                                                                                             ');

       b_Query.Parameters.ParamByName('v_CODNAME').Value :=   v_CODNAME   ;
       b_Query.Parameters.ParamByName('v_CODNAME1').Value :=  v_CODNAME1  ;
       b_Query.Parameters.ParamByName('s_dte').Value :=   s_dte   ;
       b_Query.Parameters.ParamByName('s_dte1').Value :=  s_dte1  ;

         Open;

        Value_Insert(b_Query,  0, va_CODNAME);
        Value_Insert(b_Query,  1, va_CODNAME1);
        Value_Insert(b_Query,  2, va_TJO);
        Value_Insert(b_Query,  3, va_DTE);
        Value_Insert(b_Query,  4, va_SEQ);
       Result := RecordCount;
      end;
      b_Query.Close;
      b_Query.Free;
end;


function TGA9860S.s_GACAPACT_pp(s_dte,s_dte1 :String ;var v_dte :Variant ) :  Integer;
var
   c_Query: TADOQuery;
   i, iResult: Integer;
begin

c_Query := TADOQuery.Create(Application);
c_Query.Connection := GADMCOS.ADOConn;


       With c_Query Do Begin
        Close;
         SQL.Clear;
         SQl.Add('SELECT   DTE         ');
         SQl.Add('FROM   GACAPACT      ');
         SQl.Add('WHERE DTE  >=:s_dte  ');
         SQl.Add('AND DTE  <=:s_dte1   ');
         SQl.Add('GROUP BY   DTE       ');

       c_Query.Parameters.ParamByName('s_dte').Value :=   s_dte   ;
       c_Query.Parameters.ParamByName('s_dte1').Value :=  s_dte1  ;

       Open;

      if ReCordCount > 0 then
         v_dte := VarArrayCreate([0, RecordCount-1], VarVariant);
         for i := 0 to RecordCount - 1 do begin
             v_dte[i] := c_Query.FieldByName('DTE').AsString;
             Next;
         end;
         Result := RecordCount;
      end;

     c_Query.Close;
     c_Query.Free;
end;

procedure TGA9860S.Button4Click(Sender: TObject);
var
i, j, h, k, l                       : integer;
rows, Cnt, Lns                      : longint;
v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1,v_dte :Variant ;
va_CODNAME,va_CODNAME1,va_TJO, va_DTE ,va_SEQ  :Variant ;
t_TJO : Real;
s_dte, s_dte1  : string ;
begin


   pl_Wait2.Visible := True;
   pl_Wait2.Repaint;

     s_dte  := copy(cmb_sutkid.Text,1,4)+ copy(cmb_sutkid.Text,6,2)+copy(cmb_sutkid.Text,9,2)  ;
     s_dte1  := copy(cmb_sutkid1.Text,1,4)+ copy(cmb_sutkid1.Text,6,2)+copy(cmb_sutkid1.Text,9,2);



    Rows := s_GACAPACT_pp(s_dte,s_dte1,v_dte) ;
    if Rows < 0 then begin
       showmessage('자료가 없습니다');
       exit;
       end;

     adv_1.ColCount := 2 + rows;
     for i := 0 to rows-1 do
    begin
      adv_1.Columns[2 + i].Width := 80;
      adv_1.Columns[2+ i].Alignment := taRightJustify;
      adv_1.Columns[2+ i].Header := v_dte[i] ;
    end;

     Cnt := s_GACAPACT(v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1  ) ;

     adv_1.Clear;
     adv_1.ShowColumnHeaders;
     adv_1.RowCount := Cnt+1;

     for i := 1 to Cnt  do
     begin
       Lns :=  s_GACAPACT_np(s_dte,s_dte1,v_CODNAME[i-1],v_CODNAME1[i-1] , va_CODNAME , va_CODNAME1, va_TJO, va_DTE ,va_SEQ  );

      for j := 1 to Lns do
       begin
        adv_1.Cells[0,i] := va_CODNAME[j-1];
        adv_1.Cells[1,i] := va_CODNAME1[j-1];

      for h := 1 to rows do
      begin
           k := 0;
           l := 0;

        if adv_1.Cells[1+h ,0] = (va_DTE[j-1]) then
              if adv_1.Cells[1+h ,i] = '' then
                 adv_1.Cells[1+h ,i] := va_TJO[j-1] ;

      end;
    end;
 end;
     pl_Wait2.Visible := False;
     Button2Click(sender);
end;

procedure TGA9860S.Button1Click(Sender: TObject);
var
   xl,   xlbook, xlsheet : Variant;
   ii, jj,h : Integer;
   sGrid : TStringGrid;
   Title : String;
const
     xlEdgeLeft   = 7;
     xlContinuous = 1;
     xlThin       = 2;
begin
      sGrid := adv_1 ;

{     if Trim(sGrid.Cells[0, 1]) = '' then begin
        showmessage('변환할 자료가 없습니다!');
        Exit;
     end;
 }
     CoInitialize(nil);

     try
        xl:= CreateOleObject('Excel.Application');
        xlbook  := xl.WorkBooks.Add;
        xlsheet := xlbook.Sheets['sheet1'];

        if rb_1.Checked = true then
           xlsheet.Name := '정원표'
        else if  rb_2.Checked = true then
         xlsheet.Name := '정현원현황' ;

        xl.Visible := True;
       if rb_1.Checked = true then
           xlsheet.Cells[1, 5]:='정원변경이력'
        else if  rb_2.Checked = true then
            begin
            xlsheet.Cells[1, 5]:= '정현원현황' ;
            xlsheet.Cells[2, 1]:= '조회구분 :';
            xlsheet.Cells[2, 2]:= copy(cbx_1.Text,6,20) ;
            xlsheet.Cells[2, 3]:= '기준일자 :';
            xlsheet.Cells[2, 4]:= copy(Trim(DateToStr2(DTP1.Date)),1,4) +'-' +copy(Trim(DateToStr2(DTP1.Date)),5,2) +'-'+copy(Trim(DateToStr2(DTP1.Date)),7,2);
           end;

      IF rb_1.Checked = true then BEGIN
        for jj := 1 to sGrid.ColCount do begin
             if jj < 3 then
               xlsheet.Cells[3, jj] := sGrid.Cells[jj - 1, 0]
             else
              xlsheet.Cells[3, jj] := copy(sGrid.Cells[jj - 1, 0],1,4)+'-'+copy(sGrid.Cells[jj - 1, 0],5,2)+'-'+copy(sGrid.Cells[jj - 1, 0],7,2);
            xlsheet.Columns.Cells[3, jj].Interior.ColorIndex := 34;
        end;

        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
               if jj < 2 then
                xlsheet.Cells[ii + 3, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else
                 xlsheet.Cells[ii + 3, jj] := sGrid.Cells[jj - 1, ii] ;
        end;
       END
      ELSE IF rb_2.Checked = true then BEGIN
        for jj := 1 to sGrid.ColCount do begin
            xlsheet.Cells[3, jj] := sGrid.Cells[jj - 1, 0];
            xlsheet.Columns.Cells[3, jj].Interior.ColorIndex := 34;

            if (jj > 1) and (jj <=  round(sGrid.ColCount/2)) then
             begin
              xlsheet.Cells[4 ,jj*2-1] := '정원';
              xlsheet.Cells[4 ,jj*2] := '현원';
             end;
       end;


        for ii := 1 to sGrid.RowCount - 1 do begin
            for jj := 1 to sGrid.ColCount do
               if jj < 2 then
                xlsheet.Cells[ii + 4, jj] := ''''+ sGrid.Cells[jj - 1, ii]
                else
                 xlsheet.Cells[ii + 4, jj] := sGrid.Cells[jj - 1, ii] ;
        end;
       END  ;



        xlsheet.Columns.EntireColumn.AutoFit;    //자동줄맞춤
        xlsheet.Columns.EntireColumn.HorizontalAlignment := -4108; // 가운데 정렬
        xlsheet.Cells.Font.Name :='굴림체';      //글자체설정
        xlsheet.Cells.Font.FontStyle :='보통';
        xlsheet.Cells.Font.Size := 9;
     except on E:EOleException do begin
               ShowMessage(E.Message);
               xlbook.Close;
               xl.Quit;
            end;
     end;

end;

procedure TGA9860S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GA9860S := nil;
end;

procedure TGA9860S.Button2Click(Sender: TObject);
begin
 try
    GA9860P := TGA9860P.Create(Application);
    with GA9860P do
    begin
      QuickRep1.Prepare;
      QuickRep1.Preview;
    end;
  finally
    GA9860P.Free;
  end;

end;

procedure TGA9860S.Button3Click(Sender: TObject);
begin
 try
    GA9860P := TGA9860P.Create(Application);
    with GA9860P do
    begin
      QuickRep1.Prepare;
      QuickRep1.Print;
    end;
  finally
    GA9860P.Free;
  end;

end;

procedure TGA9860S.Button5Click(Sender: TObject);
var
i, j, h, k, l                       : integer;
rows, Cnt, Lns                      : longint;
v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1,v_dte :Variant ;
va_CODNAME,va_CODNAME1,va_TJO, va_DTE ,va_SEQ  :Variant ;
t_TJO : Real;
va_DEPT_NM, va_THY,  v_dept,v_deptnm, va_JOBTYPE_CD,va_POSRK_CD : variant  ;
v_gro,v_gro1  : string ;
begin

 IF rb_1.Checked = True THEN BEGIN
///1.정원변경이력
   pl_Wait2.Visible := True;
   pl_Wait2.Repaint;

    Rows := s_GACAPACT_p(v_dte) ;

     adv_1.ColCount := 2 + rows;
     for i := 0 to rows-1 do
    begin
      adv_1.Columns[2 + i].Width := 80;
      adv_1.Columns[2+ i].Alignment := taRightJustify;
      adv_1.Columns[2+ i].Header := v_dte[i] ;
    end;

     Cnt := s_GACAPACT(v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1  ) ;

     adv_1.Clear;
     adv_1.ShowColumnHeaders;
     adv_1.RowCount := Cnt+1;

     for i := 1 to Cnt  do
     begin
       Lns :=  s_GACAPACT_n(v_CODNAME[i-1],v_CODNAME1[i-1] , va_CODNAME , va_CODNAME1, va_TJO, va_DTE ,va_JOBTYPE_CD,va_POSRK_CD  );

      for j := 1 to Lns do
       begin
        adv_1.Cells[0,i] := va_CODNAME[j-1];
        adv_1.Cells[1,i] := va_CODNAME1[j-1];

      for h := 1 to rows do
      begin
           k := 0;
           l := 0;

        if adv_1.Cells[1+h ,0] = (va_DTE[j-1]) then
              if adv_1.Cells[1+h ,i] = '' then
                 adv_1.Cells[1+h ,i] := va_TJO[j-1];
      end;
    end;
  end ;
 end
 ELSE  IF  rb_2.Checked = True THEN BEGIN
///2.정현원 현황
   pl_Wait2.Visible := True;
   pl_Wait2.Repaint;

      v_gro  :=copy(cbx_1.Text,1,4) ;
      v_gro1 :=copy(cbx_1.Text,1,4) ;

    Rows := s_GACAPACT_DEPT(v_gro,v_gro1,v_dept,v_deptnm) ;

     adv_1.ColCount := 2 + rows;

   for i := 0 to rows-1 do
    begin
      adv_1.Columns[2 + i].Width := 80;
      adv_1.Columns[2+ i].Alignment := taRightJustify;
      adv_1.Columns[2+ i].Header := v_deptnm[i] ;
    end;

     Cnt := s_GACAPACT_deptn(v_gro,v_gro1,v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1  ) ;

     adv_1.Clear;
     adv_1.ShowColumnHeaders;
     adv_1.RowCount := Cnt+1;

     for i := 1 to Cnt  do
     begin
       Lns :=  s_GACAPACT_dept_k(v_CODNAME[i-1] ,v_CODNAME1[i-1],va_CODNAME , va_CODNAME1,va_DEPT_NM, va_TJO, va_THY );

      for j := 1 to Lns do
       begin
        adv_1.Cells[0,i] := va_CODNAME[j-1];
        adv_1.Cells[1,i] := va_CODNAME1[j-1];


       for h := 1 to Round(rows/2) +1 do
      begin

        if adv_1.Cells[h*2-2 ,0] = (va_DEPT_NM[j-1]) then begin
           adv_1.Cells[h*2-2 ,i] := va_TJO[j-1];
           adv_1.Cells[h*2-1 ,i] := va_THY[j-1];
        end;

      end;
    end;
 end;

END ;

     pl_Wait2.Visible := False;
     Button1Click(sender);

end;

procedure TGA9860S.Button6Click(Sender: TObject);
var
i, j, h, k, l                       : integer;
rows, Cnt, Lns                      : longint;
v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1,v_dte :Variant ;
va_CODNAME,va_CODNAME1,va_TJO, va_DTE ,va_SEQ  :Variant ;
t_TJO : Real;
s_dte, s_dte1  : string ;
begin

   pl_Wait2.Visible := True;
   pl_Wait2.Repaint;

     s_dte  := copy(cmb_sutkid.Text,1,4)+ copy(cmb_sutkid.Text,6,2)+copy(cmb_sutkid.Text,9,2)  ;
     s_dte1  := copy(cmb_sutkid1.Text,1,4)+ copy(cmb_sutkid1.Text,6,2)+copy(cmb_sutkid1.Text,9,2);



    Rows := s_GACAPACT_pp(s_dte,s_dte1,v_dte) ;
    if Rows < 0 then begin
       showmessage('자료가 없습니다');
       exit;
       end;

     adv_1.ColCount := 2 + rows;
     for i := 0 to rows-1 do
    begin
      adv_1.Columns[2 + i].Width := 80;
      adv_1.Columns[2+ i].Alignment := taRightJustify;
      adv_1.Columns[2+ i].Header := v_dte[i] ;
    end;

     Cnt := s_GACAPACT(v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1  ) ;

     adv_1.Clear;
     adv_1.ShowColumnHeaders;
     adv_1.RowCount := Cnt+1;

     for i := 1 to Cnt  do
     begin
       Lns :=  s_GACAPACT_np(s_dte,s_dte1,v_CODNAME[i-1],v_CODNAME1[i-1] , va_CODNAME , va_CODNAME1, va_TJO, va_DTE ,va_SEQ  );

      for j := 1 to Lns do
       begin
        adv_1.Cells[0,i] := va_CODNAME[j-1];
        adv_1.Cells[1,i] := va_CODNAME1[j-1];

      for h := 1 to rows do
      begin
           k := 0;
           l := 0;

        if adv_1.Cells[1+h ,0] = (va_DTE[j-1]) then
              if adv_1.Cells[1+h ,i] = '' then
                 adv_1.Cells[1+h ,i] := va_TJO[j-1]  ;

      end;
    end;
 end;
     pl_Wait2.Visible := False;
     Button3Click(sender);
end;


function TGA9860S.s_GACAPACT_DEPT(v_gro ,v_gro1:String ;var v_dept,v_deptnm :Variant ) :  Integer;
var
   c_Query: TADOQuery;
   i, iResult: Integer;
begin

dQuery := TADOQuery.Create(Application);
dQuery.Connection := GADMCOS.ADOConn;
 IF   v_gro <> 'ALL2' THEN
     BEGIN
       With dQuery Do Begin
        Close;
         SQL.Clear;
         SQl.Add('  SELECT A.DEPT_CD DEPT_CD, A.DEPT_NM DEPT_NM ,B.FUL_DEPT_CD                                                           ');
         SQl.Add('    FROM CCDEPART A, CCDEPART_CON B                                                                                    ');
         SQl.Add('   WHERE   A.DEPT_CD = B.DEPT_CD                                                                                       ');
       if v_gro ='ALL1' then begin
          SQl.Add('     AND   A.DEPT_CD in (''22AA'',''22EA'',''22CA'',''22CB'',''22CF'',''22CH'',''22CE'',''22DA'',''23AA'',''11JA'',''24AC'')   ');
          end
       else
          begin
          SQl.Add('    AND substring(FUL_DEPT_CD,1,4)= :v_gro                                                                            ');
          SQl.Add('    AND ISNULL(CONVERT(VARCHAR(10), A.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                            ');
          end ;
         SQl.Add(' UNION ALL                                                                                                             ');
         SQl.Add('  SELECT A.DEPT_CD DEPT_CD, A.DEPT_NM DEPT_NM ,B.FUL_DEPT_CD                                                           ');
         SQl.Add('    FROM CCDEPART A, CCDEPART_CON B                                                                                    ');
         SQl.Add('   WHERE   A.DEPT_CD = B.DEPT_CD                                                                                       ');
      if v_gro1 ='ALL1' then begin
         SQl.Add('     AND   A.DEPT_CD in (''22AA'',''22EA'',''22CA'',''22CB'',''22CF'',''22CH'',''22CE'',''22DA'',''23AA'',''11JA'',''24AC'')    ');
         end
      else
        begin
         SQl.Add('    AND substring(FUL_DEPT_CD,1,4)= :v_gro1                                                                           ');
         SQl.Add('    AND ISNULL(CONVERT(VARCHAR(10), A.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                            ');
        end ;
        SQl.Add('ORDER BY  B.FUL_DEPT_CD                                                                                                ');


      if (v_gro <> 'ALL1')  then begin
       dQuery.Parameters.ParamByName('v_gro').Value :=   v_gro   ;
       dQuery.Parameters.ParamByName('v_gro1').Value :=   v_gro1   ;
      end;
       Open;

        Value_Insert(dQuery,  0, v_dept);
        Value_Insert(dQuery,  1, v_deptnm);
        Result := RecordCount;
    end;
  END
  ELSE IF v_gro ='ALL2' THEN
        BEGIN
       With dQuery Do Begin
        Close;
         SQL.Clear;
         SQl.Add('  SELECT distinct A.DEPT_CD, A.DEPT_NM DEPT_NM                                                   ');
         SQl.Add('   FROM CCDEPART  A, CCDEPART_CON    B                                                           ');
         SQl.Add('  WHERE  A.DEPT_CD in  (''22AA'',''22EO'',''11AO'',''22BO'',''22CO'',''22DO'',''23AO'',''24AD'' )');
         SQl.Add('    AND    A.DEPT_CD *= substring(B.FUL_DEPT_CD,1,4)                                             ');
         SQl.Add('    AND    ISNULL(CONVERT(VARCHAR(10), A.DEPT_LEVEL), ''0'') IN (''0'',''1'')                    ');
         SQl.Add('  UNION ALL                                                                                      ');
         SQl.Add('  SELECT distinct A.DEPT_CD, A.DEPT_NM DEPT_NM                                                   ');
         SQl.Add('   FROM CCDEPART  A, CCDEPART_CON    B                                                           ');
         SQl.Add('  WHERE  A.DEPT_CD in  (''22AA'',''22EO'',''11AO'',''22BO'',''22CO'',''22DO'',''23AO'',''24AD'' )');
         SQl.Add('    AND    A.DEPT_CD *= substring(B.FUL_DEPT_CD,1,4)                                             ');
         SQl.Add('    AND    ISNULL(CONVERT(VARCHAR(10), A.DEPT_LEVEL), ''0'') IN (''0'',''1'')                    ');
         SQl.Add('ORDER BY  DEPT_CD                                                                                ');

       Open;

        Value_Insert(dQuery,  0, v_dept);
        Value_Insert(dQuery,  1, v_deptnm);
        Result := RecordCount;
    end;
   END;
     dQuery.Close;
     dQuery.Free;
end;

function TGA9860S.s_GACAPACT_deptn(v_gro,v_gro1 :String; var v_JOBTYPE_CD , v_POSRK_CD,v_CODNAME, v_CODNAME1 :Variant ) :  LongInt;
var
   aQuery: TADOQuery;
begin

aQuery := TADOQuery.Create(Application);
aQuery.Connection := GADMCOS.ADOConn;

       With aQuery Do Begin
        Close;
         SQL.Clear;

{         SQl.Add(' SELECT  CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''298''                                                                                ');
         SQl.Add('                WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''297''                                                                                               ');
         SQl.Add('                ELSE ZZ.JOBTYPE_CD END  JOBTYPE_CD                                                                                                                 ');
         SQl.Add('        ,CASE   WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''            ');
         SQl.Add('                WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD      ');
         SQl.Add('                ELSE ''''  END POSRK_CD                                                                                                                            ');
         SQl.Add('        ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                             ');
         SQl.Add('                WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                            ');
         SQl.Add('                ELSE ZZ.CODNAME END  CODNAME                                                                                                                       ');
         SQl.Add('        ,CASE   WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''       ');
         SQl.Add('                WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1   ');
         SQl.Add('                ELSE ''''  END CODNAME1                                                                                                                            ');
         SQl.Add('FROM                                                                                                                                                               ');
         SQl.Add(' (                                                                                                                                                                 ');
         SQl.Add('SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1/*, SUM(KK.JO) JO */                                                                     ');
         SQl.Add('  FROM                                                                                                                                                             ');
         SQl.Add('     (                                                                                                                                                             ');
         SQl.Add('    SELECT  B.JOBTYPE_CD, B.POSRK_CD,B.DEPT_CD,B.DTE/*,    SUM(B.CAPA_CNT) JO  */                                                                                  ');
         SQl.Add('      FROM   GACAPACT    B,                                                                                                                                        ');
         SQl.Add('    (SELECT   A.POSRK_CD,A.DEPT_CD ,A.DTE DTE FROM GACAPACT  A                                                                                                     ');
         SQl.Add('       GROUP BY   A.POSRK_CD,A.DEPT_CD,A.DTE  ) C,                                                                                                                 ');
         SQl.Add('    (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D                                                                                                            ');
         SQl.Add('    , CCDEPART_CON KB                                                                                                                                              ');
         SQl.Add('       WHERE  B.DEPT_CD  = C.DEPT_CD                                                                                                                               ');
         SQl.Add('         AND    B.DTE        = C.DTE                                                                                                                               ');
         SQl.Add('         AND    B.POSRK_CD = C.POSRK_CD                                                                                                                            ');
         SQl.Add('         AND    B.DEPT_CD  = D.DEPT_CD                                                                                                                             ');
         SQl.Add('         AND    D.DEPT_CD = KB.DEPT_CD                                                                                                                             ');
       if v_gro ='ALL1' then  begin
         SQl.Add('        AND substring(KB.FUL_DEPT_CD,1,4) in (''22AO'',''22EO'',''22CO'',''22DO'',''23AO'',''24AD'')                                                               ');
         end
       else
         begin
         SQl.Add('        AND substring(KB.FUL_DEPT_CD,1,4)= :v_gro                                                                                                                  ');
         end ;
         SQl.Add('         AND ISNULL(CONVERT(VARCHAR(10), KB.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                                                                   ');
         SQl.Add('    GROUP BY B.JOBTYPE_CD, B.POSRK_CD, B.DEPT_CD,B.DTE                                                                                                             ');
         SQl.Add('    )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                                 ');
         SQl.Add('    ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                    ');
         SQl.Add('    WHERE KK.POSRK_CD = DD.CCD                                                                                                                                     ');
         SQl.Add('     AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                                  ');
         SQl.Add('     GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME                                                                                            ');
         SQl.Add('  )ZZ                                                                                                                                                              ');
         SQl.Add(' GROUP BY                                                                                                                                                          ');
         SQl.Add('    CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''298''                                                                                     ');
         SQl.Add('          WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''297''                                                                                                     ');
         SQl.Add('          ELSE ZZ.JOBTYPE_CD END                                                                                                                                   ');
         SQl.Add('   ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''                  ');
         SQl.Add('          WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD            ');
         SQl.Add('           ELSE ''''  END                                                                                                                                          ');
         SQl.Add('   ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                                  ');
         SQl.Add('          WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                                  ');
         SQl.Add('          ELSE ZZ.CODNAME END                                                                                                                                      ');
         SQl.Add('     ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''           ');
         SQl.Add('           WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1        ');
         SQl.Add('           ELSE ''''  END                                                                                                                                          ');
    SQl.Add('ORDER BY  JOBTYPE_CD                                                                                                                                               ');
}
         SQl.Add('          select  jt.JOBTYPE_CD, jt.POSRK_CD                                                                                                                       ');
         SQl.Add('                , case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end JOBTYPE_NM                                                                 ');
         SQl.Add('                , case jt.POSRK_CD   when '' 1'' then ''겸직''   when '' 2'' then ''임상''                                                                         ');
         SQl.Add('                                     when '' 3'' then ''전임의'' when '' 4'' then ''전공의''                                                                       ');
         SQl.Add('                                     when ''34'' then ''4급이하''else CC007.CODNAME end POSRK_NM                                                                   ');
         SQl.Add('           from                                                                                                                                                    ');
         SQl.Add('         (                                                                                                                                                         ');
         SQl.Add('           select  case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                                            ');
         SQl.Add('                                        else JOBTYPE_CD end JOBTYPE_CD                                                                                             ');
         SQl.Add('                  ,case when JOBTYPE_CD in (''20'')                                then '' 1''                                                                     ');
         SQl.Add('                        when JOBTYPE_CD in (''23'')                                then '' 2''                                                                     ');
         SQl.Add('                        when JOBTYPE_CD in (''93'', ''97'')                        then '' 3''                                                                     ');
         SQl.Add('                        when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')        then '' 4''                                                                     ');
         SQl.Add('                        when POSRK_CD   in (''34'', ''35'', ''36'')                then ''34''                                                                     ');
         SQl.Add('                        else POSRK_CD   end POSRK_CD, DEPT_CD                                                                                                      ');
         SQl.Add('            from (                                                                                                                                                 ');
         SQl.Add('                            select DTE, JOBTYPE_CD, POSRK_CD, DEPT_CD  from GACAPACT                                                                      ');
         SQl.Add('                            where DTE = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                    ');
         SQl.Add('                            group by DTE,JOBTYPE_CD, POSRK_CD, DEPT_CD                                                                                             ');
         SQl.Add('                        ) jt                                                                                                                                       ');
         SQl.Add('           group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                                           ');
         SQl.Add('                                         else JOBTYPE_CD end                                                                                                       ');
         SQl.Add('                   ,case when JOBTYPE_CD  in (''20'')                               then '' 1''                                                                    ');
         SQl.Add('                         when JOBTYPE_CD  in (''23'')                               then '' 2''                                                                    ');
         SQl.Add('                         when JOBTYPE_CD  in (''93'', ''97'')                       then '' 3''                                                                    ');
         SQl.Add('                         when JOBTYPE_CD  in (''16'', ''94'', ''95'', ''96'')       then '' 4''                                                                    ');
         SQl.Add('                         when POSRK_CD    in (''34'', ''35'', ''36'')               then ''34''                                                                    ');
         SQl.Add('                         else POSRK_CD    end, DEPT_CD                                                                                                             ');
         SQl.Add('           ) jt    left join CCCODEST CC005 on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                                              ');
         SQl.Add('                   left join CCCODEST CC007     on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                                                            ');
    if v_gro ='ALL1' then begin
         SQl.Add('                   join CCDEPART_CON KB  on jt.DEPT_CD = KB.DEPT_CD                                                                                                ');
         SQl.Add('       AND   KB.DEPT_CD in (''22AA'',''22EA'',''22CA'',''22CF'',''22CB'',''22CH'',''22CE'',''22DA'',''23AA'',''11JA'',''24AC'')                                             ');
       end
    else if v_gro='ALL2' then begin
         SQl.Add('       left join CCDEPART_CON KB  on jt.DEPT_CD =substring(KB.FUL_DEPT_CD,1,4)                                                                                     ');
         SQl.Add('                                  and  jt.DEPT_CD in  (''22AA'',''22EO'',''11AO'',''22BO'',''22CO'',''22DO'',''23AO'',''24AD'' )                                   ');
         SQl.Add('                                  and ISNULL(CONVERT(VARCHAR(10), KB.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                                           ');
      end
    else
        begin
         SQl.Add('                   join CCDEPART_CON KB  on jt.DEPT_CD = KB.DEPT_CD                                                                                                ');
         SQl.Add('    AND substring(FUL_DEPT_CD,1,4)= :v_gro                                                                                                                         ');
         SQl.Add('    AND ISNULL(CONVERT(VARCHAR(10), KB.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                                                                        ');
        end ;

         SQl.Add('                  group by    jt.JOBTYPE_CD, jt.POSRK_CD                                                                                                           ');
         SQl.Add('                              ,case jt.JOBTYPE_CD when ''00'' then ''의사직''  else CC005.CODNAME end                                                              ');
         SQl.Add('                              ,case jt.POSRK_CD   when '' 1'' then ''겸직''    when '' 2'' then ''임상''                                                           ');
         SQl.Add('                                                  when '' 3'' then ''전임의''  when '' 4'' then ''전공의''                                                         ');
         SQl.Add('                                                  when ''34'' then ''4급이하'' else CC007.CODNAME end                                                              ');
         SQl.Add('                                                                                                                                                                   ');
         SQl.Add('             UNION ALL                                                                                                                                             ');
         SQl.Add('                                                                                                                                                                   ');
         SQl.Add('           select  jt.JOBTYPE_CD, ''ZZ''                                                                                                                           ');
         SQl.Add('                  ,case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end JOBTYPE_NM                                                                ');
         SQl.Add('         	      	,''소계''                                                                                                                                        ');
         SQl.Add('             from                                                                                                                                                  ');
         SQl.Add('        		(                                                                                                                                                      ');
         SQl.Add('		          select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                                          ');
         SQl.Add('                          else JOBTYPE_CD end JOBTYPE_CD                                                                                                           ');
         SQl.Add('          					, case when JOBTYPE_CD in (''20'')			 						      then '' 1''                                                                          ');
         SQl.Add('					          			 when JOBTYPE_CD in (''23'')									      then '' 2''                                                                          ');
         SQl.Add('           								 when JOBTYPE_CD in (''93'', ''97'') 						    then '' 3''                                                                          ');
         SQl.Add('           								 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')then '' 4''                                                                          ');
         SQl.Add('          								 when POSRK_CD   in (''34'', ''35'', ''36'')				then ''34''                                                                          ');
         SQl.Add('          								 else POSRK_CD   end POSRK_CD, DEPT_CD                                                                                                   ');
         SQl.Add('              from (                                                                                                                                               ');
         SQl.Add('						       	select DTE, JOBTYPE_CD, POSRK_CD, DEPT_CD from GACAPACT                                                                              ');
         SQl.Add('                    where DTE  = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                           ');
         SQl.Add('                    group by DTE,JOBTYPE_CD, POSRK_CD, DEPT_CD                                                                                                         ');
         SQl.Add('      						) jt                                                                                                                                             ');
         SQl.Add('		     group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                                             ');
         SQl.Add('                       else JOBTYPE_CD end                                                                                                                         ');
         SQl.Add('       					, case when JOBTYPE_CD in (''20'')			 						      then '' 1''                                                                              ');
         SQl.Add('			      					 when JOBTYPE_CD in (''23'')									      then '' 2''                                                                              ');
         SQl.Add('      								 when JOBTYPE_CD in (''93'', ''97'') 						    then '' 3''                                                                              ');
         SQl.Add('      								 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')then '' 4''                                                                              ');
         SQl.Add('      								 when POSRK_CD in (''34'', ''35'', ''36'')				  then ''34''                                                                              ');
         SQl.Add('                  else POSRK_CD end, DEPT_CD                                                                                                                       ');
         SQl.Add('      )jt      left join CCCODEST CC005	on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                                                  ');
         SQl.Add('               left join CCCODEST CC007 	on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                                                                  ');
    if v_gro ='ALL1' then begin
         SQl.Add('                   join CCDEPART_CON KB  on jt.DEPT_CD = KB.DEPT_CD                                                                                                ');
         SQl.Add('       AND   KB.DEPT_CD in (''22AA'',''22EA'',''22CA'',''22CB'',''22CH'',''22CE'',''22DA'',''23AA'',''11JA'',''24AC'')                                             ');
       end
    else if v_gro='ALL2' then begin
         SQl.Add('       left join CCDEPART_CON KB  on jt.DEPT_CD =substring(KB.FUL_DEPT_CD,1,4)                                                                                     ');
         SQl.Add('                                  and  jt.DEPT_CD in  (''22AA'',''22EO'',''11AO'',''22BO'',''22CO'',''22DO'',''23AO'',''24AD'' )                                   ');
         SQl.Add('                                  and ISNULL(CONVERT(VARCHAR(10), KB.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                                           ');
      end
    else
        begin
         SQl.Add('                   join CCDEPART_CON KB  on jt.DEPT_CD = KB.DEPT_CD                                                                                                ');
         SQl.Add('    AND substring(FUL_DEPT_CD,1,4)= :v_gro1                                                                                                                        ');
         SQl.Add('    AND ISNULL(CONVERT(VARCHAR(10), KB.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                                                                        ');
        end ;
         SQl.Add('         group by jt.JOBTYPE_CD,                                                                                                                                   ');
         SQl.Add('                  case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end                                                                            ');
         SQl.Add('         order by jt.JOBTYPE_CD, jt.POSRK_CD                                                                                                                       ');
                                                                                                                                                                                     
       if ((v_gro <> 'ALL1') and (v_gro1 <> 'ALL2')) then begin
            aQuery.Parameters.ParamByName('v_gro').Value :=   v_gro   ;                                                                                                              
            aQuery.Parameters.ParamByName('v_gro1').Value :=  v_gro   ;
         end;

       Open;

        Value_Insert(aQuery,  0, v_JOBTYPE_CD);
        Value_Insert(aQuery,  1, v_POSRK_CD);
        Value_Insert(aQuery,  2, v_CODNAME);
        Value_Insert(aQuery,  3, v_CODNAME1);
         Result := RecordCount;
    end;
     aQuery.Close;
     aQuery.Free;
end;

function TGA9860S.s_GACAPACT_dept_k(v_CODNAME ,v_CODNAME1 :String ;var va_CODNAME , va_CODNAME1,va_DEPT_NM,va_TJO, va_THY :Variant ) :  Integer;
var
v_gro :string;
b_Query: TADOQuery;
begin
   v_gro  :=copy(cbx_1.Text,1,4) ;
    b_Query := TADOQuery.Create(Application);
    b_Query.Connection := GADMCOS.ADOConn;

 If v_gro <>'ALL2' then
   BEGIN
       With b_Query Do Begin
         Close;
          SQL.Clear;
          Sql.Add('	select PP.CODNAME,PP.CODNAME1,PP.DEPT_NM,PP.TJO,PP.THY                                                                          ');
          Sql.Add('	FROM                                                                                                                            ');
          Sql.Add('	(                                                                                                                               ');
 					Sql.Add('select case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end CODNAME                                             ');
					Sql.Add('		  , case jt.POSRK_CD   when '' 1'' then ''겸직''   when '' 2'' then ''임상''                                                  ');
					Sql.Add('											   when '' 3'' then ''전임의'' when '' 4'' then ''전공의''                                                  ');
					Sql.Add('											   when ''34'' then ''4급이하''else CC007.CODNAME end CODNAME1                                              ');
					Sql.Add('		  ,DEPT_NM	, CAPA_CNT  TJO , isNull(CNT, 0)    THY                                                                           ');
					Sql.Add('from                                                                                                                             ');
					Sql.Add('		(                                                                                                                             ');
					Sql.Add('		select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                   ');
					Sql.Add('													 else JOBTYPE_CD end JOBTYPE_CD                                                                         ');
					Sql.Add('					, case when JOBTYPE_CD in (''20'')			 						       then '' 1''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''23'')									       then '' 2''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''93'', ''97'') 						     then '' 3''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                                  ');
					Sql.Add('								 when POSRK_CD   in (''34'', ''35'', ''36'')				 then ''34''                                                  ');
					Sql.Add('								 else POSRK_CD   end POSRK_CD, DEPT_CD                                                                            ');
					Sql.Add('				 , sum(CAPA_CNT) CAPA_CNT                                                                                                 ');
					Sql.Add('			from (                                                                                                                      ');
					Sql.Add('							select DTE, JOBTYPE_CD, POSRK_CD, DEPT_CD, CAPA_CNT from GACAPACT                                                   ');
					Sql.Add('							where DTE = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                 ');
					Sql.Add('							group by DTE,JOBTYPE_CD, POSRK_CD, DEPT_CD , CAPA_CNT                                                                             ');
					Sql.Add('						) jt                                                                                                                  ');
					Sql.Add('		group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                 ');
					Sql.Add('									else JOBTYPE_CD end                                                                                             ');
					Sql.Add('					, case when JOBTYPE_CD in (''20'')			 						       then '' 1''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''23'')									       then '' 2''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''93'', ''97'') 						     then '' 3''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                                  ');
					Sql.Add('								 when POSRK_CD   in (''34'', ''35'', ''36'')				 then ''34''                                                  ');
					Sql.Add('								 else POSRK_CD   end, DEPT_CD                                                                                     ');
					Sql.Add('		) jt left join                                                                                                                ');
					Sql.Add('		(                                                                                                                             ');
					Sql.Add('		select case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                ');
					Sql.Add('								else pt.JOBTYPE_CD end JOBTYPE_CD                                                                                 ');
					Sql.Add('					, case when pt.JOBTYPE_CD in (''20'')			 						        then '' 1''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''23'')									        then '' 2''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''93'', ''97'') 					      then '' 3''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                               ');
					Sql.Add('								 when pt.POSRK_CD   in (''34'', ''35'', ''36'')				  then ''34''                                               ');
					Sql.Add('								 else pt.POSRK_CD end POSRK_CD, pt.BLN_CD                                                                         ');
					Sql.Add('				  , count(1) CNT                                                                                                          ');
					Sql.Add('		from GAINSAMT mt                                                                                                              ');
					Sql.Add('						join (                                                                                                                ');
					Sql.Add('									select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                                         ');
					Sql.Add('										from (select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                                 ');
					Sql.Add('														from GAAPOINT pt                                                                                      ');
					Sql.Add('														where DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                  ');
					Sql.Add('														group by ID                                                                                           ');
					Sql.Add('														having DTE = max(DTE)) pt                                                                             ');
					Sql.Add('										group by ID                                                                                                   ');
					Sql.Add('										having SEQ = max(SEQ)) pt on mt.ID = pt.ID                                                                    ');
					Sql.Add('			where mt.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                  ');
					Sql.Add('				and isNull(rTrim(mt.RET_DTE), ''99999999'') >= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                    ');
					Sql.Add('		group by case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''              ');
					Sql.Add('									else pt.JOBTYPE_CD end                                                                                          ');
					Sql.Add('					, case when pt.JOBTYPE_CD in (''20'')			 						        then '' 1''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''23'')									        then '' 2''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''93'', ''97'') 					      then '' 3''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                               ');
					Sql.Add('								 when pt.POSRK_CD   in (''34'', ''35'', ''36'')				  then ''34''                                               ');
					Sql.Add('								 else pt.POSRK_CD   end, pt.BLN_CD                                                                                ');
					Sql.Add('		) ht on jt.JOBTYPE_CD = ht.JOBTYPE_CD and jt.POSRK_CD = ht.POSRK_CD and jt.DEPT_CD = BLN_CD                                   ');
					Sql.Add('					left join CCCODEST CC005	on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                     ');
					Sql.Add('					left join CCCODEST CC007 	on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                                       ');
					Sql.Add('					join CCDEPART dt on jt.DEPT_CD = dt.DEPT_CD                                                                             ');
					Sql.Add('union all                                                                                                                        ');
 					Sql.Add('select case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end CODNAME                                             ');
					Sql.Add('		  , ''소계'' CODNAME1                                                                                                         ');
					Sql.Add('		  ,DEPT_NM	  , sum(CAPA_CNT)  TJO  , sum(isNull(CNT, 0))    THY                                                              ');
					Sql.Add('from                                                                                                                             ');
					Sql.Add('		(                                                                                                                             ');
					Sql.Add('		select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                   ');
					Sql.Add('								 else JOBTYPE_CD end JOBTYPE_CD                                                                                   ');
					Sql.Add('					, case when JOBTYPE_CD in (''20'')			 						       then '' 1''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''23'')									       then '' 2''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''93'', ''97'') 						     then '' 3''                                                  ');
					Sql.Add('								 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                                  ');
					Sql.Add('								 when POSRK_CD   in (''34'', ''35'', ''36'')				 then ''34''                                                  ');
					Sql.Add('								 else POSRK_CD   end POSRK_CD, DEPT_CD                                                                            ');
					Sql.Add('				 , sum(CAPA_CNT) CAPA_CNT                                                                                                 ');
					Sql.Add('			from (                                                                                                                      ');
					Sql.Add('							select DTE, JOBTYPE_CD, POSRK_CD, DEPT_CD, CAPA_CNT from GACAPACT                                                   ');
					Sql.Add('							where DTE = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                 ');
					Sql.Add('							group by DTE,JOBTYPE_CD, POSRK_CD, DEPT_CD, CAPA_CNT                                                                              ');
					Sql.Add('						) jt                                                                                                                  ');
					Sql.Add('		group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                 ');
					Sql.Add('									else JOBTYPE_CD end                                                                                             ');
					Sql.Add('					, case when JOBTYPE_CD in (''20'')			 						        then '' 1''                                                 ');
					Sql.Add('								 when JOBTYPE_CD in (''23'')									        then '' 2''                                                 ');
					Sql.Add('								 when JOBTYPE_CD in (''93'', ''97'') 						      then '' 3''                                                 ');
					Sql.Add('								 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')  then '' 4''                                                 ');
					Sql.Add('								 when POSRK_CD   in (''34'', ''35'', ''36'')				  then ''34''                                                 ');
					Sql.Add('								 else POSRK_CD   end, DEPT_CD                                                                                     ');
					Sql.Add('		) jt left join                                                                                                                ');
					Sql.Add('		(                                                                                                                             ');
					Sql.Add('		select case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                ');
					Sql.Add('								else pt.JOBTYPE_CD end JOBTYPE_CD                                                                                 ');
					Sql.Add('					, case when pt.JOBTYPE_CD in (''20'')			 						        then '' 1''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''23'')									        then '' 2''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''93'', ''97'') 					      then '' 3''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                               ');
					Sql.Add('								 when pt.POSRK_CD   in (''34'', ''35'', ''36'')				  then ''34''                                               ');
					Sql.Add('								 else pt.POSRK_CD   end POSRK_CD, pt.BLN_CD                                                                       ');
					Sql.Add('				  , count(1) CNT                                                                                                          ');
					Sql.Add('		from GAINSAMT mt                                                                                                              ');
					Sql.Add('						join (                                                                                                                ');
					Sql.Add('									select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                                         ');
					Sql.Add('										from (select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                                 ');
					Sql.Add('														from GAAPOINT pt                                                                                      ');
					Sql.Add('														where DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                  ');
					Sql.Add('														group by ID                                                                                           ');
					Sql.Add('														having DTE = max(DTE)) pt                                                                             ');
					Sql.Add('										group by ID                                                                                                   ');
					Sql.Add('										having SEQ = max(SEQ)) pt on mt.ID = pt.ID                                                                    ');
					Sql.Add('			where mt.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                  ');
					Sql.Add('				and isNull(rTrim(mt.RET_DTE), ''99999999'') >= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                    ');
					Sql.Add('		group by case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''              ');
					Sql.Add('						 else pt.JOBTYPE_CD end                                                                                               ');
					Sql.Add('					, case when pt.JOBTYPE_CD in (''20'')			 						        then '' 1''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''23'')									        then '' 2''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''93'', ''97'') 					      then '' 3''                                               ');
					Sql.Add('								 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                               ');
					Sql.Add('								 when pt.POSRK_CD   in (''34'', ''35'', ''36'')				  then ''34''                                               ');
					Sql.Add('								 else pt.POSRK_CD   end, pt.BLN_CD                                                                                ');
					Sql.Add('		) ht on jt.JOBTYPE_CD = ht.JOBTYPE_CD and jt.POSRK_CD = ht.POSRK_CD and jt.DEPT_CD = BLN_CD                                   ');
					Sql.Add('					left join CCCODEST CC005	on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                     ');
					Sql.Add('					join CCDEPART dt on jt.DEPT_CD = dt.DEPT_CD                                                                             ');
					Sql.Add('	group by jt.DEPT_CD, DEPT_NM, jt.JOBTYPE_CD                                                                                     ');
					Sql.Add('		      , case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end                                                 ');
          Sql.Add(' )PP                                                                                                                             ');
          Sql.Add('WHERE  PP.CODNAME = :v_CODNAME                                                                                                   ');
          Sql.Add('  AND  PP.CODNAME1 =:v_CODNAME1                                                                                                  ');

       b_Query.Parameters.ParamByName('v_CODNAME').Value :=   v_CODNAME   ;
       b_Query.Parameters.ParamByName('v_CODNAME1').Value :=  v_CODNAME1  ;

         Open;

        Value_Insert(b_Query,  0, va_CODNAME);
        Value_Insert(b_Query,  1, va_CODNAME1);
        Value_Insert(b_Query,  2, va_DEPT_NM);
        Value_Insert(b_Query,  3, va_TJO);
        Value_Insert(b_Query,  4, va_THY);
       Result := RecordCount;
      end;
   END
  ELSE IF v_gro ='ALL2' then
   BEGIN
      With b_Query Do Begin
         Close;
         SQL.Clear;
					Sql.Add('select PP.CODNAME,PP.CODNAME1, DEPT_NM, sum(PP.TJO) TJO,sum(PP.THY) THY                                                                   ');
          Sql.Add('    FROM                                                                                                                                  ');
          Sql.Add('    (                                                                                                                                     ');
          Sql.Add('select case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end CODNAME                                                      ');
					Sql.Add('          , case jt.POSRK_CD   when '' 1'' then ''겸직''   when '' 2'' then ''임상''                                                      ');
          Sql.Add('                                               when '' 3'' then ''전임의'' when '' 4'' then ''전공의''                                    ');
          Sql.Add('                                               when ''34'' then ''4급이하''else CC007.CODNAME end CODNAME1                                ');
          Sql.Add('          ,DEPT_CD  , CAPA_CNT  TJO , isNull(CNT, 0)    THY                                                                               ');
					Sql.Add('from                                                                                                                                      ');
          Sql.Add('        (                                                                                                                                 ');
          Sql.Add('        select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                       ');
          Sql.Add('                                                     else JOBTYPE_CD end JOBTYPE_CD                                                       ');
					Sql.Add('                    , case when JOBTYPE_CD in (''20'')                                           then '' 1''                              ');
          Sql.Add('                                 when JOBTYPE_CD in (''23'')                                         then '' 2''                          ');
          Sql.Add('                                 when JOBTYPE_CD in (''93'', ''97'')                             then '' 3''                              ');
          Sql.Add('                                 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                          ');
					Sql.Add('                                 when POSRK_CD   in (''34'', ''35'', ''36'')               then ''34''                                    ');
          Sql.Add('                                 else POSRK_CD   end POSRK_CD, DEPT_CD                                                                    ');
          Sql.Add('                 , sum(CAPA_CNT) CAPA_CNT                                                                                                 ');
          Sql.Add('            from (                                                                                                                        ');
					Sql.Add('                            select DTE, JOBTYPE_CD, POSRK_CD, DEPT_CD, CAPA_CNT from GACAPACT                                             ');
          Sql.Add('                            where DTE = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                           ');
          Sql.Add('                            group by DTE,JOBTYPE_CD, POSRK_CD, DEPT_CD , CAPA_CNT                                                         ');
          Sql.Add('                        ) jt                                                                                                              ');
					Sql.Add('        group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                     ');
          Sql.Add('                                    else JOBTYPE_CD end                                                                                   ');
          Sql.Add('                    , case when JOBTYPE_CD in (''20'')                                           then '' 1''                              ');
          Sql.Add('                                 when JOBTYPE_CD in (''23'')                                         then '' 2''                          ');
					Sql.Add('                                 when JOBTYPE_CD in (''93'', ''97'')                             then '' 3''                              ');
          Sql.Add('                                 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                          ');
          Sql.Add('                                 when POSRK_CD   in (''34'', ''35'', ''36'')               then ''34''                                    ');
          Sql.Add('                                 else POSRK_CD   end, DEPT_CD                                                                             ');
					Sql.Add('        ) jt left join                                                                                                                    ');
          Sql.Add('        (                                                                                                                                 ');
          Sql.Add('        select case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                    ');
          Sql.Add('                                else pt.JOBTYPE_CD end JOBTYPE_CD                                                                         ');
					Sql.Add('                    , case when pt.JOBTYPE_CD in (''20'')                                         then '' 1''                             ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''23'')                                           then '' 2''                     ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''93'', ''97'')                           then '' 3''                             ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                       ');
					Sql.Add('                                 when pt.POSRK_CD   in (''34'', ''35'', ''36'')                 then ''34''                               ');
          Sql.Add('                                 else pt.POSRK_CD end POSRK_CD, pt.BLN_CD                                                                 ');
          Sql.Add('                  , count(1) CNT                                                                                                          ');
          Sql.Add('        from GAINSAMT mt                                                                                                                  ');
					Sql.Add('                        join (                                                                                                            ');
          Sql.Add('                                    select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                               ');
          Sql.Add('                                        from (select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                     ');
          Sql.Add('                                                        from GAAPOINT pt                                                                  ');
					Sql.Add('                                                        where DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                              ');
          Sql.Add('                                                        group by ID                                                                       ');
          Sql.Add('                                                        having DTE = max(DTE)) pt                                                         ');
          Sql.Add('                                        group by ID                                                                                       ');
					Sql.Add('                                        having SEQ = max(SEQ)) pt on mt.ID = pt.ID                                                        ');
          Sql.Add('            where mt.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                    ');
          Sql.Add('                and isNull(rTrim(mt.RET_DTE), ''99999999'') >= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                    ');
          Sql.Add('        group by case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                  ');
					Sql.Add('                                    else pt.JOBTYPE_CD end                                                                                ');
          Sql.Add('                    , case when pt.JOBTYPE_CD in (''20'')                                         then '' 1''                             ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''23'')                                           then '' 2''                     ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''93'', ''97'')                           then '' 3''                             ');
					Sql.Add('                                 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                       ');
          Sql.Add('                                 when pt.POSRK_CD   in (''34'', ''35'', ''36'')                 then ''34''                               ');
          Sql.Add('                                 else pt.POSRK_CD   end, pt.BLN_CD                                                                        ');
          Sql.Add('        ) ht on jt.JOBTYPE_CD = ht.JOBTYPE_CD and jt.POSRK_CD = ht.POSRK_CD and jt.DEPT_CD = BLN_CD                                       ');
					Sql.Add('                    left join CCCODEST CC005    on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                 ');
          Sql.Add('                    left join CCCODEST CC007    on jt.POSRK_CD = CC007.CCD and CC007.CODEGUBN = ''007''                                   ');
          Sql.Add('union all                                                                                                                                 ');
          Sql.Add('select case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end CODNAME                                                      ');
					Sql.Add('          , ''소계'' CODNAME1                                                                                                             ');
          Sql.Add('          ,DEPT_CD    , sum(CAPA_CNT)  TJO  , sum(isNull(CNT, 0))    THY                                                                  ');
          Sql.Add('from                                                                                                                                      ');
          Sql.Add('        (                                                                                                                                 ');
					Sql.Add('        select case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                       ');
          Sql.Add('                                 else JOBTYPE_CD end JOBTYPE_CD                                                                           ');
          Sql.Add('                    , case when JOBTYPE_CD in (''20'')                                           then '' 1''                              ');
          Sql.Add('                                 when JOBTYPE_CD in (''23'')                                         then '' 2''                          ');
					Sql.Add('                                 when JOBTYPE_CD in (''93'', ''97'')                             then '' 3''                              ');
          Sql.Add('                                 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                          ');
          Sql.Add('                                 when POSRK_CD   in (''34'', ''35'', ''36'')               then ''34''                                    ');
          Sql.Add('                                 else POSRK_CD   end POSRK_CD, DEPT_CD                                                                    ');
					Sql.Add('                 , sum(CAPA_CNT) CAPA_CNT                                                                                                 ');
          Sql.Add('            from (                                                                                                                        ');
          Sql.Add('                            select DTE, JOBTYPE_CD, POSRK_CD, DEPT_CD, CAPA_CNT from GACAPACT                                             ');
          Sql.Add('                            where DTE = ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                           ');
					Sql.Add('                            group by DTE,JOBTYPE_CD, POSRK_CD, DEPT_CD, CAPA_CNT                                                          ');
          Sql.Add('                        ) jt                                                                                                              ');
          Sql.Add('        group by case when JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                     ');
          Sql.Add('                                    else JOBTYPE_CD end                                                                                   ');
					Sql.Add('                    , case when JOBTYPE_CD in (''20'')                                            then '' 1''                             ');
          Sql.Add('                                 when JOBTYPE_CD in (''23'')                                          then '' 2''                         ');
          Sql.Add('                                 when JOBTYPE_CD in (''93'', ''97'')                              then '' 3''                             ');
          Sql.Add('                                 when JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'')  then '' 4''                                         ');
					Sql.Add('                                 when POSRK_CD   in (''34'', ''35'', ''36'')                then ''34''                                   ');
          Sql.Add('                                 else POSRK_CD   end, DEPT_CD                                                                             ');
          Sql.Add('        ) jt left join                                                                                                                    ');
          Sql.Add('        (                                                                                                                                 ');
					Sql.Add('        select case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                    ');
          Sql.Add('                                else pt.JOBTYPE_CD end JOBTYPE_CD                                                                         ');
          Sql.Add('                    , case when pt.JOBTYPE_CD in (''20'')                                         then '' 1''                             ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''23'')                                           then '' 2''                     ');
					Sql.Add('                                 when pt.JOBTYPE_CD in (''93'', ''97'')                           then '' 3''                             ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                       ');
          Sql.Add('                                 when pt.POSRK_CD   in (''34'', ''35'', ''36'')                 then ''34''                               ');
          Sql.Add('                                 else pt.POSRK_CD   end POSRK_CD, pt.BLN_CD                                                               ');
					Sql.Add('                  , count(1) CNT                                                                                                          ');
          Sql.Add('        from GAINSAMT mt                                                                                                                  ');
          Sql.Add('                        join (                                                                                                            ');
          Sql.Add('                                    select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                               ');
					Sql.Add('                                        from (select ID, SEQ, DTE, EDTE, BLN_CD, JOBTYPE_CD, POSRK_CD                                     ');
          Sql.Add('                                                        from GAAPOINT pt                                                                  ');
          Sql.Add('                                                        where DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                              ');
          Sql.Add('                                                        group by ID                                                                       ');
					Sql.Add('                                                        having DTE = max(DTE)) pt                                                         ');
          Sql.Add('                                        group by ID                                                                                       ');
          Sql.Add('                                        having SEQ = max(SEQ)) pt on mt.ID = pt.ID                                                        ');
          Sql.Add('            where mt.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                    ');
					Sql.Add('                and isNull(rTrim(mt.RET_DTE), ''99999999'') >= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                    ');
          Sql.Add('        group by case when pt.JOBTYPE_CD in (''16'', ''20'', ''23'', ''93'', ''94'', ''95'', ''96'', ''97'') then ''00''                  ');
          Sql.Add('                         else pt.JOBTYPE_CD end                                                                                           ');
          Sql.Add('                    , case when pt.JOBTYPE_CD in (''20'')                                         then '' 1''                             ');
					Sql.Add('                                 when pt.JOBTYPE_CD in (''23'')                                           then '' 2''                     ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''93'', ''97'')                           then '' 3''                             ');
          Sql.Add('                                 when pt.JOBTYPE_CD in (''16'', ''94'', ''95'', ''96'') then '' 4''                                       ');
          Sql.Add('                                 when pt.POSRK_CD   in (''34'', ''35'', ''36'')                 then ''34''                               ');
					Sql.Add('                                 else pt.POSRK_CD   end, pt.BLN_CD                                                                        ');
          Sql.Add('        ) ht on jt.JOBTYPE_CD = ht.JOBTYPE_CD and jt.POSRK_CD = ht.POSRK_CD and jt.DEPT_CD = BLN_CD                                       ');
          Sql.Add('                    left join CCCODEST CC005    on jt.JOBTYPE_CD = CC005.CCD and CC005.CODEGUBN = ''005''                                 ');
          Sql.Add('    group by jt.DEPT_CD, DEPT_CD, jt.JOBTYPE_CD                                                                                           ');
					Sql.Add('              , case jt.JOBTYPE_CD when ''00'' then ''의사직'' else CC005.CODNAME end                                                     ');
          Sql.Add(' )PP join  CCDEPART_CON KB  on PP.DEPT_CD =KB.DEPT_CD                                                                                     ');
          Sql.Add('                            and substring(KB.FUL_DEPT_CD,1,4) in (''22AA'',''22EO'',''11AO'',''22BO'',''22CO'',''22DO'',''23AO'',''24AD'')');
          Sql.Add('                            and ISNULL(CONVERT(VARCHAR(10), KB.DEPT_LEVEL), ''0'') IN (''0'',''1'')                                       ');
					Sql.Add('      join CCDEPART dt on substring(KB.FUL_DEPT_CD,1,4) = dt.DEPT_CD                                                                      ');
          Sql.Add('WHERE  PP.CODNAME = :v_CODNAME                                                                                                            ');
          Sql.Add('  AND  PP.CODNAME1 =:v_CODNAME1                                                                                                           ');
					Sql.Add('group by PP.CODNAME,PP.CODNAME1, DEPT_NM                                                                                                  ');


       b_Query.Parameters.ParamByName('v_CODNAME').Value :=   v_CODNAME   ;
       b_Query.Parameters.ParamByName('v_CODNAME1').Value :=  v_CODNAME1  ;

         Open;

        Value_Insert(b_Query,  0, va_CODNAME);
        Value_Insert(b_Query,  1, va_CODNAME1);
        Value_Insert(b_Query,  2, va_DEPT_NM);
        Value_Insert(b_Query,  3, va_TJO);
        Value_Insert(b_Query,  4, va_THY);
       Result := RecordCount;
      end;
     END;


      b_Query.Close;
      b_Query.Free;

{          SQl.Add('SELECT  PP.CODNAME                                                                                                                                                     ');
          SQl.Add('        ,PP.CODNAME1  ,PP.DEPT_NM                                                                                                                                      ');
          SQl.Add('        ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN  ''999''                                                                                                               ');
          SQl.Add('             WHEN PP.JOBTYPE_CD  =''997'' THEN  ''999''                                                                                                                ');
          SQl.Add('             WHEN PP.JOBTYPE_CD  =''02'' THEN   ''999''                                                                                                                ');
          SQl.Add('             WHEN PP.JOBTYPE_CD  =''20'' THEN  ''999''                                                                                                                 ');
          SQl.Add('             WHEN PP.JOBTYPE_CD  =''23'' THEN  ''999''                                                                                                                 ');
          SQl.Add('             WHEN PP.JOBTYPE_CD  =''24'' THEN  ''999''                                                                                                                 ');
          SQl.Add('             ELSE PP.JOBTYPE_CD END SEQ                                                                                                                                ');
          SQl.Add('       ,MAX(CASE WHEN PP.JOBTYPE_CD  =''998'' THEN                                                                                                                     ');
          SQl.Add('                TA + TB + TC +TD                                                                                                                                       ');
          SQl.Add('             WHEN PP.JOBTYPE_CD  =''997'' THEN                                                                                                                         ');
          SQl.Add('                TF + TG                                                                                                                                                ');
          SQl.Add('             ELSE PP.JO END) TJO                                                                                                                                       ');
          SQl.Add('        ,MAX(CASE WHEN PP.JOBTYPE_CD  =''998'' THEN                                                                                                                    ');
          SQl.Add('                FA + FB + FC +FD                                                                                                                                       ');
          SQl.Add('             WHEN PP.JOBTYPE_CD  =''997'' THEN                                                                                                                         ');
          SQl.Add('                FF + FG                                                                                                                                                ');
          SQl.Add('                ELSE PP.HY END) THY                                                                                                                                    ');
          SQl.Add('   FROM                                                                                                                                                                ');
          SQl.Add('    (                                                                                                                                                                  ');
          SQl.Add('      SELECT  CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                               ');
          SQl.Add('                     WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                              ');
          SQl.Add('                     ELSE ZZ.JOBTYPE_CD END  JOBTYPE_CD                                                                                                                ');
          SQl.Add('             ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                            ');
          SQl.Add('                     WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                           ');
          SQl.Add('                     ELSE ZZ.CODNAME END  CODNAME                                                                                                                      ');
          SQl.Add('             ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''            ');
          SQl.Add('                     WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD     ');
          SQl.Add('                     ELSE ''''  END POSRK_CD                                                                                                                           ');
          SQl.Add('             ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''       ');
          SQl.Add('                    WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1   ');
          SQl.Add('                    ELSE ''''  END CODNAME1                                                                                                                            ');
          SQl.Add('            ,SUM( CASE   WHEN ZZ.JOBTYPE_CD =''02'' THEN  ZZ.JO   /*감사*/                                                                                             ');
          SQl.Add('                         WHEN ZZ.JOBTYPE_CD =''20'' THEN  ZZ.JO   /*겸직교수 */                                                                                        ');
          SQl.Add('                         WHEN ZZ.JOBTYPE_CD =''23'' THEN  ZZ.JO   /*임상교수 */                                                                                        ');
          SQl.Add('                         WHEN ZZ.JOBTYPE_CD =''24'' THEN  ZZ.JO   /*촉탁교수 */                                                                                        ');
          SQl.Add('                         WHEN ZZ.JOBTYPE_CD NOT IN (''16'',''94'', ''95'', ''96'',''93'',''97'' ) THEN  ZZ.JO                                                          ');
          SQl.Add('                   END ) JO                                                                                                                                            ');
          SQl.Add('            ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''16'' THEN  ZZ.JO ELSE 0 END) TA                                                                                          ');
          SQl.Add('            ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''94'' THEN  ZZ.JO ELSE 0 END) TB                                                                                          ');
          SQl.Add('            ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''95'' THEN  ZZ.JO ELSE 0  END) TC                                                                                         ');
          SQl.Add('            ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''96'' THEN  ZZ.JO ELSE 0 END) TD                                                                                          ');
          SQl.Add('            ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''93'' THEN  ZZ.JO ELSE 0  END) TF                                                                                         ');
          SQl.Add('            ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''97'' THEN  ZZ.JO ELSE 0  END) TG                                                                                         ');
          SQl.Add('            ,  0 HY, 0 FA , 0 FB , 0 FC , 0 FD, 0 FF, 0 FG ,ZZ.DEPT_NM                                                                                                 ');
          SQl.Add('        FROM                                                                                                                                                           ');
          SQl.Add('         (                                                                                                                                                             ');
          SQl.Add('        SELECT   KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME CODNAME1,KK.DEPT_NM ,SUM(KK.JO) JO                                                           ');
          SQl.Add('          FROM                                                                                                                                                         ');
          SQl.Add('             (                                                                                                                                                         ');
          SQl.Add('            SELECT  B.JOBTYPE_CD, B.POSRK_CD,D.DEPT_NM,B.DTE,    SUM(B.CAPA_CNT) JO                                                                                    ');
          SQl.Add('              FROM   GACAPACT    B,                                                                                                                                    ');
          SQl.Add('   (SELECT   A.POSRK_CD,A.DEPT_CD ,A.DTE DTE FROM GACAPACT  A                                                                                                          ');
          SQl.Add('   WHERE   A.DTE = ''' + Trim(DateToStr2(DTP1.Date)) + ''' GROUP BY   A.POSRK_CD,A.DEPT_CD,A.DTE  ) C,                                                                 ');
          SQl.Add('           (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) D                                                                                                         ');
          SQl.Add('               WHERE  B.DEPT_CD  = C.DEPT_CD                                                                                                                           ');
          SQl.Add('                 AND    B.DTE        = C.DTE                                                                                                                           ');
          SQl.Add('                 AND    B.POSRK_CD = C.POSRK_CD                                                                                                                        ');
          SQl.Add('                 AND    B.DEPT_CD  = D.DEPT_CD                                                                                                                         ');
          SQl.Add('            GROUP BY B.JOBTYPE_CD, B.POSRK_CD,D.DEPT_NM,B.DTE                                                                                                          ');
          SQl.Add('            )KK,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD                                                                             ');
          SQl.Add('            ,(SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' ) GG                                                                                ');
          SQl.Add('            WHERE KK.POSRK_CD = DD.CCD                                                                                                                                 ');
          SQl.Add('            AND   KK.JOBTYPE_CD  =GG.CCD                                                                                                                               ');
          SQl.Add('            GROUP BY  KK.DTE,KK.JOBTYPE_CD, GG.CODNAME,KK.POSRK_CD, DD.CODNAME ,KK.DEPT_NM                                                                             ');
          SQl.Add('        )ZZ                                                                                                                                                            ');
          SQl.Add('    GROUP BY                                                                                                                                                           ');
          SQl.Add('           CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                                  ');
          SQl.Add('                 WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                                  ');
          SQl.Add('                 ELSE ZZ.JOBTYPE_CD END                                                                                                                                ');
          SQl.Add('          ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                               ');
          SQl.Add('                 WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                               ');
          SQl.Add('                 ELSE ZZ.CODNAME END                                                                                                                                   ');
          SQl.Add('          ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''               ');
          SQl.Add('                 WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD         ');
          SQl.Add('                  ELSE ''''  END                                                                                                                                       ');
          SQl.Add('          ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''          ');
          SQl.Add('                  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1     ');
          SQl.Add('                  ELSE ''''  END  ,ZZ.DEPT_NM                                                                                                                          ');
          SQl.Add('UNION ALL                                                                                                                                                              ');
          SQl.Add('SELECT  CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                                     ');
          SQl.Add('                 WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                                  ');
          SQl.Add('                 ELSE ZZ.JOBTYPE_CD END  JOBTYPE_CD                                                                                                                    ');
          SQl.Add('         ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                                ');
          SQl.Add('                 WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                               ');
          SQl.Add('                 ELSE ZZ.CODNAME END  CODNAME                                                                                                                          ');
          SQl.Add('         ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''                ');
          SQl.Add('                 WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD         ');
          SQl.Add('                 ELSE ''''  END POSRK_CD                                                                                                                               ');
          SQl.Add('         ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''           ');
          SQl.Add('                WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1       ');
          SQl.Add('                ELSE ''''  END CODNAME1                                                                                                                                ');
          SQl.Add('        ,  0 JO, 0 TA , 0 TB , 0 TC , 0 TD, 0 TF, 0 TG                                                                                                                 ');
          SQl.Add('        ,SUM( CASE   WHEN ZZ.JOBTYPE_CD =''02'' THEN  ZZ.HY   /*감사*/                                                                                                 ');
          SQl.Add('                     WHEN ZZ.JOBTYPE_CD =''20'' THEN  ZZ.HY   /*겸직교수 */                                                                                            ');
          SQl.Add('                     WHEN ZZ.JOBTYPE_CD =''23'' THEN  ZZ.HY   /*임상교수 */                                                                                            ');
          SQl.Add('                     WHEN ZZ.JOBTYPE_CD =''24'' THEN  ZZ.HY   /*촉탁교수 */                                                                                            ');
          SQl.Add('                     WHEN ZZ.JOBTYPE_CD NOT IN (''16'',''94'', ''95'', ''96'',''93'',''97'' ) THEN  ZZ.HY                                                              ');
          SQl.Add('               END ) HY                                                                                                                                                ');
          SQl.Add('        ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''16'' THEN  ZZ.HY ELSE 0 END) FA                                                                                              ');
          SQl.Add('        ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''94'' THEN  ZZ.HY ELSE 0 END) FB                                                                                              ');
          SQl.Add('        ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''95'' THEN  ZZ.HY ELSE 0  END) FC                                                                                             ');
          SQl.Add('        ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''96'' THEN  ZZ.HY ELSE 0 END) FD                                                                                              ');
          SQl.Add('        ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''93'' THEN  ZZ.HY ELSE 0  END) FF                                                                                             ');
          SQl.Add('        ,SUM(CASE   WHEN ZZ.JOBTYPE_CD =''97'' THEN  ZZ.HY ELSE 0  END) FG ,ZZ.DEPT_NM                                                                                 ');
          SQl.Add('  FROM                                                                                                                                                                 ');
          SQl.Add(' (                                                                                                                                                                     ');
          SQl.Add('   SELECT  P.JOBTYPE_CD,P.POSRK_CD,P.CODNAME1,P.CODNAME, P.DEPT_NM, SUM(P.JO) JO ,  SUM(P.HY) HY                                                                       ');
          SQl.Add('     FROM                                                                                                                                                              ');
          SQl.Add('     (                                                                                                                                                                 ');
          SQl.Add('      SELECT K.JOBTYPE_CD,D.CODNAME,K.POSRK_CD,DD.CODNAME CODNAME1, 0 JO, XD.DEPT_NM ,COUNT(K.JOBTYPE_CD) HY                                                           ');
          SQl.Add('        FROM GAINSAMT A,                                                                                                                                               ');
          SQl.Add('       (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''005'' AND SUBSTRING(CCD,1,1) <> ''Z'') D,                                                       ');
          SQl.Add('       (SELECT CCD, CODNAME   FROM CCCODEST WHERE 1=1 AND CODEGUBN = ''007'' ) DD,                                                                                     ');
          SQl.Add('       (SELECT DEPT_CD, DEPT_NM FROM CCDEPART WHERE 1=1) XD,                                                                                                           ');
          SQl.Add('        (                                                                                                                                                              ');
          SQl.Add('         SELECT DD.* FROM GAAPOINT DD,                                                                                                                                 ');
          SQl.Add('        (SELECT B.ID, MAX(SEQ) BB_SEQ FROM GAAPOINT B,                                                                                                                 ');
          SQl.Add('        (SELECT ID, MAX(DTE) A_DTE FROM GAAPOINT A WHERE 1=1                                                                                                           ');
          SQl.Add('          AND DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''  GROUP BY ID ) AA                                                                                         ');
          SQl.Add('        WHERE B.ID = AA.ID                                                                                                                                             ');
          SQl.Add('          AND B.DTE = AA.A_DTE                                                                                                                                         ');
          SQl.Add('       GROUP BY B.ID) BB,                                                                                                                                              ');
          SQl.Add('      (SELECT A.ID, MAX(A.DTE) A_DTE FROM GAAPOINT A                                                                                                                   ');
          SQl.Add('        WHERE 1=1                                                                                                                                                      ');
          SQl.Add('          AND A.DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                                         ');
          SQl.Add('      GROUP BY A.ID ) CC                                                                                                                                               ');
          SQl.Add('  WHERE 1=1                                                                                                                                                            ');
          SQl.Add('  AND DD.ID = BB.ID                                                                                                                                                    ');
          SQl.Add('  AND DD.ID = CC.ID                                                                                                                                                    ');
          SQl.Add('  AND DD.SEQ = BB.BB_SEQ                                                                                                                                               ');
          SQl.Add('  AND DD.DTE = CC.A_DTE                                                                                                                                                ');
          SQl.Add('   ) K                                                                                                                                                                 ');
          SQl.Add('  WHERE 1=1                                                                                                                                                            ');
          SQl.Add('  AND A.IN_DTE <= ''' + Trim(DateToStr2(DTP1.Date)) + '''                                                                                                              ');
          SQl.Add('  AND (A.RET_DTE >= ''' + Trim(DateToStr2(DTP1.Date)) + ''' OR RTRIM(A.RET_DTE) IS NULL)                                                                               ');
          SQl.Add('  AND A.ID NOT LIKE ''T%''                                                                                                                                             ');
          SQl.Add('  AND A.ID NOT LIKE ''Y%''                                                                                                                                             ');
          SQl.Add('  AND A.ID =K.ID                                                                                                                                                       ');
          SQl.Add('  AND K.JOBTYPE_CD = D.CCD                                                                                                                                             ');
          SQl.Add('  AND K.POSRK_CD = DD.CCD                                                                                                                                              ');
          SQl.Add('  AND K.BLN_CD = XD.DEPT_CD                                                                                                                                            ');
          SQl.Add(' GROUP BY K.JOBTYPE_CD,D.CODNAME,K.POSRK_CD,DD.CODNAME, XD.DEPT_NM) P                                                                                                  ');
          SQl.Add(' GROUP BY P.JOBTYPE_CD,P.POSRK_CD,P.CODNAME1,P.CODNAME, P.DEPT_NM                                                                                                      ');
          SQl.Add(' )ZZ                                                                                                                                                                   ');
          SQl.Add(' GROUP BY                                                                                                                                                              ');
          SQl.Add('           CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''998''                                                                                  ');
          SQl.Add('                 WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''997''                                                                                                  ');
          SQl.Add('                 ELSE ZZ.JOBTYPE_CD END                                                                                                                                ');
          SQl.Add('          ,CASE   WHEN ZZ.JOBTYPE_CD  IN (''16'',''94'', ''95'', ''96'') THEN ''전공의''                                                                               ');
          SQl.Add('                 WHEN ZZ.JOBTYPE_CD  IN (''93'', ''97'') THEN ''전임의''                                                                                               ');
          SQl.Add('                 ELSE ZZ.CODNAME END                                                                                                                                   ');
          SQl.Add('          ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''99''               ');
          SQl.Add('                 WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN POSRK_CD         ');
          SQl.Add('                  ELSE ''''  END                                                                                                                                       ');
          SQl.Add('          ,CASE  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD IN (''34'',''35'',''36'')) THEN ''4급이하''          ');
          SQl.Add('                  WHEN (ZZ.JOBTYPE_CD IN (''31'',''32'',''33'',''34'',''35'',''36'',''37'',''54'') AND ZZ.POSRK_CD NOT IN (''34'',''35'',''36'')) THEN ZZ.CODNAME1     ');
          SQl.Add('                  ELSE ''''  END , ZZ.DEPT_NM                                                                                                                          ');
          SQl.Add(') PP                                                                                                                                                                   ');
          SQl.Add('WHERE  PP.CODNAME = :v_CODNAME                                                                                                                                         ');
          SQl.Add('  AND  PP.CODNAME1 =:v_CODNAME1                                                                                                                                        ');
          SQl.Add('GROUP BY  PP.CODNAME                                                                                                                                                   ');
          SQl.Add('          ,PP.CODNAME1 ,PP.DEPT_NM                                                                                                                                     ');
          SQl.Add('          ,CASE WHEN PP.JOBTYPE_CD  =''998'' THEN  ''999''                                                                                                             ');
          SQl.Add('                WHEN PP.JOBTYPE_CD  =''997'' THEN  ''999''                                                                                                             ');
          SQl.Add('                WHEN PP.JOBTYPE_CD  =''02'' THEN   ''999''                                                                                                             ');
          SQl.Add('                WHEN PP.JOBTYPE_CD  =''20'' THEN  ''999''                                                                                                              ');
          SQl.Add('                WHEN PP.JOBTYPE_CD  =''23'' THEN  ''999''                                                                                                              ');
          SQl.Add('                WHEN PP.JOBTYPE_CD  =''24'' THEN  ''999''                                                                                                              ');
          SQl.Add('                ELSE PP.JOBTYPE_CD END                                                                                                                                 ');
       //b_Query.Parameters.ParamByName('v_CODNAME').Value :=   v_CODNAME   ;
       //b_Query.Parameters.ParamByName('v_CODNAME1').Value :=  v_CODNAME1  ;

         Open;

        Value_Insert(b_Query,  0, va_CODNAME);
        Value_Insert(b_Query,  1, va_CODNAME1);
        Value_Insert(b_Query,  2, va_DEPT_NM);
        Value_Insert(b_Query,  3, va_TJO);
        Value_Insert(b_Query,  4, va_THY);
       Result := RecordCount;
      end;
      b_Query.Close;
      b_Query.Free;
}
end;




procedure TGA9860S.rb_1Click(Sender: TObject);
begin
 Label3.Visible      :=true ;
 cmb_sutkid1.Visible :=true ;
 rb_2.Checked        :=false;
 Label4.Visible      :=false;
 cbx_1.Visible       :=false;
 Button4.Enabled     :=true;
 Button6.Enabled     :=true;
end;

procedure TGA9860S.rb_2Click(Sender: TObject);
begin
 Label3.Visible       :=false ;
 cmb_sutkid1.Visible  :=false ;
 rb_1.Checked         :=false ;
 Label4.Visible       :=true;
 cbx_1.Visible        :=true;
 Button4.Enabled      :=false;
 Button6.Enabled      :=false;
end;


procedure TGA9860S.cmb_sutkidChange(Sender: TObject);
var
s_dte :string ;
begin
  s_dte  := copy(cmb_sutkid.Text,1,4)+ copy(cmb_sutkid.Text,6,2)+copy(cmb_sutkid.Text,9,2)  ;
  DTP1.Date := StrToDate2(s_dte);
end;

end.
