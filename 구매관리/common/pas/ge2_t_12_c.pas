unit ge2_t_12_c;

interface

uses SysUtils, Windows, Messages, Classes, Controls, Forms, ADODB, Dialogs, variants;

function sel_gem_GEMTCDIT (FRM_CLS: string): Integer;
function gep_sel_GEPDTQTT (ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD: string): Integer;
function gep_ins_GEPDTQTT (ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD, CHK_CTNT: string): Integer;
function gep_upd_GEPDTQTT (CHK_CTNT, ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD: string): Integer;
function gep_del_GEPDTQTT (ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD: string): Integer;

function ge2_t_12_001 (ASSET_CLS: string;
     PROD_CD: string;
     PROD_MTR_SUBCD: string;
     PROD_SZE: string;
     PROD_MAKE_WAY: string;
     PROD_AVAR: string;
     REM: string;
     BomSave: string;
     FRM_CLS: string;
     AllSave: Integer;
     COUNT: Integer;
     RAW_ASSET_CLS: Variant;
     RAW_MTR_CD: Variant;
     RAW_MTR_SUBCD: Variant;
     BASIC_USE: Variant;
     STATE_FLAG: Variant): LongInt;
function ge2_t_12_002 (DELSAVE: string;
     COUNT: Integer;
     ASSET_CLS: string;
     PROD_CD: string;
     PROD_MTR_SUBCD: string;
     FRM_CLS: string;
     QUAL_CHEC_CD: Variant;
     CHK_CTNT: Variant;
     STATE_FLAG: Variant): LongInt;

implementation

uses DBT0, GeCommon;

function gep_del_GEPDTQTT (ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'gep_del_GEPDTQTT';
               with SQL do
               begin
                    Clear;
                    ADD ('delete  GEPDTQTT                               ');
                    ADD (' where                                         ');
                    ADD ('       ASSET_CLS      = rtrim(''' + ASSETCLS + ''')       ');
                    ADD ('   and PROD_MTR_CD    = rtrim(''' + MTRCD + ''')     ');
                    ADD ('   and PROD_MTR_SUBCD = rtrim(''' + SUBCD + ''')  ');
                    ADD ('   and QUAL_CHEC_CD   like rtrim(''' + QUAL_CHEC_CD + ''') ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 0;
end;

function gep_upd_GEPDTQTT (CHK_CTNT, ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'gep_upd_GEPDTQTT';
               with SQL do
               begin
                    Clear;
                    ADD ('update GEPDTQTT                             				  ');
                    ADD ('   set CHK_CTNT       = rtrim(''' + CHK_CTNT + ''')      ');
                    ADD (' where                                     				  ');
                    ADD ('       ASSET_CLS      = rtrim(''' + ASSETCLS + ''')      ');
                    ADD ('   and PROD_MTR_CD    = rtrim(''' + MTRCD + ''')         ');
                    ADD ('   and PROD_MTR_SUBCD = rtrim(''' + SUBCD + ''')         ');
                    ADD ('   and QUAL_CHEC_CD   = rtrim(''' + QUAL_CHEC_CD + ''')  ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 0;
end;

function gep_ins_GEPDTQTT (ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD, CHK_CTNT: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'gep_ins_GEPDTQTT';
               with SQL do
               begin
                    Clear;
                    ADD ('insert into GEPDTQTT(ASSET_CLS,            ');
                    ADD ('                     PROD_MTR_CD,          ');
                    ADD ('                     PROD_MTR_SUBCD,       ');
                    ADD ('                     QUAL_CHEC_CD,         ');
                    ADD ('                     CHK_CTNT)             ');
                    ADD ('              values(rtrim(''' + ASSETCLS + '''),     ');
                    ADD ('                     rtrim(''' + MTRCD + '''),   ');
                    ADD ('                     rtrim(''' + SUBCD + '''),');
                    ADD ('                     rtrim(''' + QUAL_CHEC_CD + '''),  ');
                    ADD ('                     rtrim(''' + CHK_CTNT + '''))      ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 0;
end;

function gep_sel_GEPDTQTT (ASSETCLS, MTRCD, SUBCD, QUAL_CHEC_CD: string): INteger;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'gep_sel_GEPDTQTT';
               with SQL do
               begin
                    Clear;
                    ADD ('select 	''A'' TEST                            ');
                    ADD ('from 	GEPDTQTT                               ');
                    ADD ('where                                          ');
                    ADD ('				ASSET_CLS      = ''' + ASSETCLS + '''      ');
                    ADD ('  and	PROD_MTR_CD    = ''' + MTRCD + '''    ');
                    ADD ('  and	PROD_MTR_SUBCD = ''' + SUBCD + '''   ');
                    ADD ('  and	QUAL_CHEC_CD   = ''' + QUAL_CHEC_CD + '''   ');
               end;
               Open;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := ADOQuery9.RecordCount;
end;

function sel_gem_GEMTCDIT (FRM_CLS: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               lsStep := 'sel_gem_GEMTCDIT';
               with SQL do
               begin
                    Clear;
                    ADD ('select                                 ');
                    ADD ('	  A.ASSET_CLS,                       ');
                    ADD ('	  A.PROD_CD,                         ');
                    ADD ('	  A.PROD_MTR_SUBCD                   ');
                    ADD ('from                                   ');
                    ADD ('	GEMTCDIT B, GEPDTBMT A        			 ');
                    ADD ('where                                  ');
                    ADD ('				B.ASSET_CLS = A.ASSET_CLS      	');
                    ADD ('  and	B.MTR_CD    = A.PROD_CD        	');
                    ADD ('  and	B.MTR_SUBCD = A.PROD_MTR_SUBCD	');
                    ADD ('  and  B.FRM_CLS   = ''' + FRM_CLS + '''   ');
               end;
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := ADOQuery9.RecordCount;
end;

function ge2_t_12_001 (ASSET_CLS: string;
     PROD_CD: string;
     PROD_MTR_SUBCD: string;
     PROD_SZE: string;
     PROD_MAKE_WAY: string;
     PROD_AVAR: string;
     REM: string;
     BomSave: string;
     FRM_CLS: string;
     AllSave: Integer;
     COUNT: Integer;
     RAW_ASSET_CLS: Variant;
     RAW_MTR_CD: Variant;
     RAW_MTR_SUBCD: Variant;
     BASIC_USE: Variant;
     STATE_FLAG: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx, llRc: Integer;
     lsStep: string;

begin
     llRc := 0;
     liInx := 0;
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               SQL.Clear;
               if BomSave = 'I' then
               begin
                    if AllSave = 1 then
                    begin
                         lsStep := ' GEPDTBMT   Insert ';
                         SQL.Text := ' insert into GEPDTBMT(ASSET_CLS, ' +
                              '             PROD_CD,            ' +
                              '             PROD_MTR_SUBCD,     ' +
                              '             PROD_SZE,           ' +
                              '             PROD_MAKE_WAY,      ' +
                              '             PROD_AVAR,          ' +
                              '             REM)                ' +
                              '(select A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, A.SZ, ''' + PROD_MAKE_WAY + ''',''' + PROD_AVAR + ''',''' + REM + '''' +
                              ' from GEMTCDIT A where FRM_CLS = ''' + FRM_CLS + '''' +
                              '                   and Not Exists(Select ''X'' from GEPDTBMT B ' +
                              '                                  Where B.ASSET_CLS   = A.ASSET_CLS  ' +
                              '                                    and B.PROD_CD     = A.MTR_CD     ' +
                              '                                    and B.PROD_MTR_SUBCD= A.MTR_SUBCD' +
                              '                                    and B.PROD_SZE      = A.SZ) )    ';
                         EXECSQL;
                    end
                    else
                    begin
                         lsStep := ' GEPDTBMT   Insert ';
                         SQL.Text := ' insert into GEPDTBMT(ASSET_CLS,     ' +
                              '                      PROD_CD,       ' +
                              '                      PROD_MTR_SUBCD,' +
                              '	                    PROD_SZE,      ' +
                              '	                    PROD_MAKE_WAY, ' +
                              ' 	                    PROD_AVAR,     ' +
                              '	                    REM)           ' +
                              ' values ( Rtrim(''' + ASSET_CLS + '''),  ' +
                              '	        Rtrim(''' + PROD_CD + '''),    ' +
                              '          Rtrim(''' + PROD_MTR_SUBCD + '''),' +
                              '          Rtrim(''' + PROD_SZE + '''),   ' +
                              '          Rtrim(''' + PROD_MAKE_WAY + '''),' +
                              '          Rtrim(''' + PROD_AVAR + '''),   ' +
                              '          Rtrim(''' + REM + ''') )        ';
                         EXECSQL;
                    end
               end
               else if BomSave = 'E' then
               begin
                    lsStep := ' GEPDTBMT   Update ';
                    SQL.Text := ' Update GEPDTBMT        ' +
                         '    set PROD_MAKE_WAY = ''' + PROD_MAKE_WAY + ''',' +
                         '        PROD_AVAR     = ''' + PROD_AVAR + ''',    ' +
                         '        REM           = ''' + REM + '''' +
                         ' where ASSET_CLS      = ''' + ASSET_CLS + '''' +
                         '   and PROD_CD        = ''' + PROD_CD + '''' +
                         '   and PROD_MTR_SUBCD = ''' + PROD_MTR_SUBCD + '''';
                    EXECSQL;
               end
               else if BomSave = 'D' then
               begin
                    lsStep := ' GEPDTBST   delete ';
                    SQL.Text := ' delete from GEPDTBST                          ' +
                         ' where PROD_ASSET_CLS  = ''' + ASSET_CLS + '''' +
                         '   and PROD_CD         = ''' + PROD_CD + '''' +
                         '   and PROD_MTR_SUBCD  = ''' + PROD_MTR_SUBCD + '''';
                    EXECSQL;

                    SQL.Clear;
                    lsStep := ' GEPDTBMT   delete ';
                    SQL.Text := ' delete from GEPDTBMT                       ' +
                         ' where ASSET_CLS     = ''' + ASSET_CLS + '''' +
                         '   and PROD_CD       = ''' + PROD_CD + '''' +
                         '   and PROD_MTR_SUBCD= ''' + PROD_MTR_SUBCD + '''';
                    EXECSQL;
               end;

               for liInx := 0 to COUNT - 1 do
               begin
                    SQL.Clear;
                    if BASIC_USE[liInx] = '' then
                         BASIC_USE[liInx] := '0';
                    if STATE_FLAG[liInx] = 'I' then
                    begin
                         lsStep := ' GEPDTBST   insert ';
                         SQL.Text := ' insert into GEPDTBST(PROD_ASSET_CLS,               '
                              + '                      PROD_CD,                      '
                              + '                      PROD_MTR_SUBCD,               '
                              + '                      RAW_ASSET_CLS,                '
                              + '                      RAW_MTR_CD,                   '
                              + '                      RAW_MTR_SUBCD,                '
                              + '                      BASIC_USE)                    '
                              + '             values(  rtrim(''' + ASSET_CLS + ''') '
                              + '                    , rtrim(''' + PROD_CD + ''') '
                              + '                    , rtrim(''' + PROD_MTR_SUBCD + ''') '
                              + '                    , rtrim(''' + RAW_ASSET_CLS[liInx] + ''') '
                              + '                    , rtrim(''' + RAW_MTR_CD[liInx] + ''') '
                              + '                    , rtrim(''' + RAW_MTR_SUBCD[liInx] + ''') '
                              + '                    ,         ' + BASIC_USE[liInx] + ')';
                         EXECSQL;
                    end
                    else if STATE_FLAG[liInx] = 'E' then
                    begin
                         lsStep := ' GEPDTBST   update ';
                         SQL.Text := ' update GEPDTBST                         '
                              + '   set BASIC_USE     = ' + BASIC_USE[liInx]
                              + ' where PROD_CD       = ''' + PROD_CD + ''''
                              + '   and PROD_ASSET_CLS= ''' + ASSET_CLS + ''''
                              + '   and PROD_MTR_SUBCD= ''' + PROD_MTR_SUBCD + ''''
                              + '   and RAW_MTR_SUBCD = ' + RAW_MTR_SUBCD[liInx] + ''''
                              + '   and RAW_MTR_CD    = ''' + RAW_MTR_CD[liInx] + ''''
                              + '   and RAW_ASSET_CLS = ''' + RAW_ASSET_CLS[liInx] + '''';
                         EXECSQL;
                    end
                    else if STATE_FLAG[liInx] = 'D' then
                    begin
                         lsStep := ' GEPDTBST   delete ';
                         SQL.Text := ' delete  from GEPDTBST                    '
                              + ' where  PROD_ASSET_CLS = ''' + ASSET_CLS + ''''
                              + '   and  PROD_CD        = ''' + PROD_CD + ''''
                              + '   and  PROD_MTR_SUBCD = ''' + PROD_MTR_SUBCD + ''''
                              + '   and  RAW_ASSET_CLS  = ' + RAW_ASSET_CLS[liInx] + ''''
                              + '   and  RAW_MTR_CD     = ''' + RAW_MTR_CD[liInx] + ''''
                              + '   and  RAW_MTR_SUBCD  = ''' + RAW_MTR_SUBCD[liInx] + '''';
                         EXECSQL;
                    end;

               end;
          end;
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     //   llRc := StrToIntDef(lsNextSeq,0);
     Result := llRc;
end;

function ge2_t_12_002 (DELSAVE: string;
     COUNT: Integer;
     ASSET_CLS: string;
     PROD_CD: string;
     PROD_MTR_SUBCD: string;
     FRM_CLS: string;
     QUAL_CHEC_CD: Variant;
     CHK_CTNT: Variant;
     STATE_FLAG: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx, llRc: Integer;
     lsStep: string;
     cnt: Integer;
     i, j, rv: Integer;
     ASSETCLS, MTRCD, SUBCD: variant;
begin
     llRc := 0;
     liInx := 0;
     Result := llRc;
     ASSETCLS := VarArrayCreate ([0, 1000], varVariant);
     MTRCD := VarArrayCreate ([0, 1000], varVariant);
     SUBCD := VarArrayCreate ([0, 1000], varVariant);

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               with SQL do
               begin
                    Clear;
                    ADD ('select                                 ');
                    ADD ('	  A.ASSET_CLS,           ');
                    ADD ('	  A.PROD_CD,             ');
                    ADD ('	  A.PROD_MTR_SUBCD       ');
                    ADD ('from                                   ');
                    ADD ('	GEMTCDIT B, GEPDTBMT A         ');
                    ADD ('where                                  ');
                    ADD ('				B.ASSET_CLS = A.ASSET_CLS      	');
                    ADD ('  and	B.MTR_CD    = A.PROD_CD        	');
                    ADD ('  and	B.MTR_SUBCD = A.PROD_MTR_SUBCD	');
                    ADD ('  and  B.FRM_CLS   = ''' + FRM_CLS + '''   ');
               end;
               Open;
               cnt := ADOQuery9.RecordCount;
               ADOQuery9.First;
               for i := 0 to cnt - 1 do
               begin
                    ASSETCLS[i] := ADOQuery9.Fields[0].AsString;
                    MTRCD[i] := ADOQuery9.Fields[1].AsString;
                    SUBCD[i] := ADOQuery9.Fields[2].AsString;
                    ADOQuery9.Next;
               end; // for end

               for i := 0 to COUNT - 1 do
               begin
                    if STATE_FLAG[i] = 'I' then
                    begin
                         for j := 0 to cnt - 1 do
                         begin
                              rv := gep_sel_GEPDTQTT (ASSETCLS[j], MTRCD[j], SUBCD[j], QUAL_CHEC_CD[i]);
                              if rv <= 0 then
                                   rv := gep_ins_GEPDTQTT (ASSETCLS[j], MTRCD[j], SUBCD[j], QUAL_CHEC_CD[i], CHK_CTNT[i]);
                         end; // for end
                    end
                    else if STATE_FLAG[i] = 'E' then
                    begin
                         for j := 0 to cnt - 1 do
                              rv := gep_upd_GEPDTQTT (CHK_CTNT[i], ASSETCLS[j], MTRCD[j], SUBCD[j], QUAL_CHEC_CD[i]);
                    end
                    else if STATE_FLAG[i] = 'D' then
                    begin
                         for j := 0 to cnt - 1 do
                              rv := gep_del_GEPDTQTT (ASSETCLS[j], MTRCD[j], SUBCD[j], QUAL_CHEC_CD[i]);
                    end; // else if end
               end; // for end
          end; // ADOQuery9 end
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     //   llRc := StrToIntDef(lsNextSeq,0);
     Result := llRc;
end;

end.
