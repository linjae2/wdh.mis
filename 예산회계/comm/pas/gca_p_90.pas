unit gca_p_90;

interface

uses SysUtils,
   Windows,
   Messages,
   Classes,
   Controls,
   Forms,
   ADODB,
   Dialogs,
   myDialogs;

(*거래처 테이블 수정*)
function upd_GEVNDIFT(VENDOR_NM, REG_DEPT_CD, REG_USR,
   REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
   PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD : string) : Integer;

(*거래처 테이블 등록*)
function ins_GEVENCLT(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
   REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
   PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD : string) : Integer;

(*관리부서별 거래처 테이블 등록*)
function ins_GEMDVNDT(MGT_DEPT, VENDOR_CD : string) : Integer;
(*관리부서별 거래처 테이블 수정*)
function upd_GEMDVNDT(OLD_MANA_DEPT_CD, OLD_VENDOR_CD, MANA_DEPT_CD, VENDOR_CD : string) : Integer;

(*관리부서별 제조회사 테이블 등록*)
function ins_GEMDMKRT(MGT_DEPT, MAKER_CD : string) : Integer;
(*관리부서별 제조회사 테이블 수정*)
function upd_GEMDMKRT(OLD_MGT_DEPT, OLD_MAKER_CD, MGT_DEPT, MAKER_CD : string) : Integer;


function ge1_t_04_064(VENDOR_CD : string;
   CHA_DTETM : string;
   VENDOR_NM : string;
   REG_DEPT_CD : string;
   REG_USR : string;
   REGDTE : string;
   VALID : string;
   BIZSNO : string;
   PRESI : string;
   ADDR : string;
   ZIPCODE : string;
   PHONE1 : string;
   PHONE2 : string;
   FAX1 : string;
   FAX2 : string;
   BIZ_CLS : string;
   BIZ_TYPE : string;
   EMAIL : string;
   VENDOR_CLS_CD : string;
   MGT_DEPT_COUNT : string;
   MGT_DEPT : Variant;
   OLD_MGT_DEPT : Variant;
   StateFlag : Variant) : LongInt;

function ge1_t_04_063(VENDOR_CD : string;
   CHA_DTETM : string;
   VENDOR_NM : string;
   REG_DEPT_CD : string;
   REG_USR : string;
   REGDTE : string;
   VALID : string;
   BIZSNO : string;
   PRESI : string;
   ADDR : string;
   ZIPCODE : string;
   PHONE1 : string;
   PHONE2 : string;
   FAX1 : string;
   FAX2 : string;
   BIZ_CLS : string;
   BIZ_TYPE : string;
   EMAIL : string;
   VENDOR_CLS_CD : string;
   MGT_DEPT_COUNT : string;
   MGT_DEPT : Variant;
   OLD_MGT_DEPT : Variant;
   StateFlag : Variant) : LongInt;
function ge1_t_04_065(VENDOR_CD : string;
   CHA_DTETM : string;
   VENDOR_NM : string;
   REG_DEPT_CD : string;
   REG_USR : string;
   REGDTE : string;
   VALID : string;
   BIZSNO : string;
   PRESI : string;
   ADDR : string;
   ZIPCODE : string;
   PHONE1 : string;
   PHONE2 : string;
   FAX1 : string;
   FAX2 : string;
   BIZ_CLS : string;
   BIZ_TYPE : string;
   EMAIL : string;
   VENDOR_CLS_CD : string;
   MGT_DEPT_COUNT : string;
   MGT_DEPT : Variant;
   StateFlag : Variant) : LongInt;


implementation

uses GCCmnDMT, GCCommon;

(*거래처 테이블 수정*)

function upd_GEVNDIFT(VENDOR_NM, REG_DEPT_CD, REG_USR,
   REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
   PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD : string) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   Result := 0;
   lsStep := '0';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '거래처 테이블[GEVNDIFT] 수정 ';
         SQL.Text := ' update GEVNDIFT              '
            + '  set                         '
            + '       VENDOR_NM            = rtrim(''' + VENDOR_NM + ''') '
            + '     ,  REG_DEPT_CD         = rtrim(''' + REG_DEPT_CD + ''') '
            + '     ,  REG_USR             = rtrim(''' + REG_USR + ''') '
            + '     ,  REGDTE              = rtrim(''' + REGDTE + ''') '
            + '     ,  VALID               = rtrim(''' + VALID + ''') '
            + '     ,  BIZSNO              = rtrim(''' + BIZSNO + ''') '
            + '     ,  PRESI               = rtrim(''' + PRESI + ''') '
            + '     ,  ADDR                = rtrim(''' + ADDR + ''') '
            + '     ,  ZIPCODE             = rtrim(''' + ZIPCODE + ''') '
            + '     ,  PHONE1              = rtrim(''' + PHONE1 + ''') '
            + '     ,  PHONE2              = rtrim(''' + PHONE2 + ''') '
            + '     ,  FAX1                = rtrim(''' + FAX1 + ''') '
            + '     ,  FAX2                = rtrim(''' + FAX2 + ''') '
            + '     ,  BIZ_CLS             = rtrim(''' + BIZ_CLS + ''') '
            + '     ,  BIZ_TYPE            = rtrim(''' + BIZ_TYPE + ''') '
            + '     ,  EMAIL               = rtrim(''' + EMAIL + ''') '
            + '     ,  VENDOR_CLS_CD       = rtrim(''' + VENDOR_CLS_CD + ''') '
            + '  where                       '
            + '       VENDOR_CD           =  rtrim(''' + VENDOR_CD + ''') ';

         ExecSQL;
      end;
   except
      on E : Exception do
      begin
         Result := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*거래처 테이블 등록*)

function ins_GEVENCLT(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
   REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
   PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD : string) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '거래처 테이블[GEVENCLT] 등록 ';
         SQL.Text := 'insert into GEVENCLT(  VENDOR_CD       '
            + '                     , CHA_DTETM       '
            + '                     , VENDOR_NM       '
            + '                     , REG_DEPT_CD     '
            + '                     , REG_USR         '
            + '                     , REGDTE          '
            + '                     , VALID           '
            + '                     , BIZSNO          '
            + '                     , PRESI           '
            + '                     , ADDR            '
            + '                     , ZIPCODE         '
            + '                     , PHONE1          '
            + '                     , PHONE2          '
            + '                     , FAX1            '
            + '                     , FAX2            '
            + '                     , BIZ_CLS         '
            + '                     , BIZ_TYPE        '
            + '                     , EMAIL           '
            + '                     , VENDOR_CLS_CD   '
            + '		             )                       '
            + '            values(                    '
            + '                     rtrim(''' + VENDOR_CD + ''')'
            + '                   , CONVERT(DATETIME,' + '''' + CHA_DTETM + ''')  '
            + '                   , rtrim(''' + VENDOR_NM + ''')'
            + '                   , rtrim(''' + REG_DEPT_CD + ''')'
            + '                   , rtrim(''' + REG_USR + ''')'
            + '                   , rtrim(''' + REGDTE + ''')'
            + '                   , rtrim(''' + VALID + ''')'
            + '                   , rtrim(''' + BIZSNO + ''')'
            + '                   , rtrim(''' + PRESI + ''')'
            + '                   , rtrim(''' + ADDR + ''')'
            + '                   , rtrim(''' + ZIPCODE + ''')'
            + '                   , rtrim(''' + PHONE1 + ''')'
            + '                   , rtrim(''' + PHONE2 + ''')'
            + '                   , rtrim(''' + FAX1 + ''')'
            + '                   , rtrim(''' + FAX2 + ''')'
            + '                   , rtrim(''' + BIZ_CLS + ''')'
            + '                   , rtrim(''' + BIZ_TYPE + ''')'
            + '                   , rtrim(''' + EMAIL + ''')'
            + '                   , rtrim(''' + VENDOR_CLS_CD + ''')'
            + '                  )';
         ExecSQL;
      end;
   except
      on E : Exception do
      begin
         Result := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

function ins_GEMDVNDT(MGT_DEPT, VENDOR_CD : string) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '관리부서별 거래처 테이블[GEMDVNDT] 등록 ';
         SQL.Text := ' insert into GEMDVNDT(MANA_DEPT_CD        '
            + '                     ,VENDOR_CD           '
            + '                   )                      '
            + '             values(                      '
            + '                 rtrim(''' + MGT_DEPT + ''')  '
            + '                ,rtrim(''' + VENDOR_CD + ''')  '
            + '                   )';
         ExecSQL;
      end;
   except
      on E : Exception do
      begin
         Result := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

function upd_GEMDVNDT(OLD_MANA_DEPT_CD, OLD_VENDOR_CD, MANA_DEPT_CD, VENDOR_CD : string) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '관리부서별 거래처 테이블[GEMDVNDT] 수정 ';
         SQL.Text := ' update GEMDVNDT      '
            + '    set MANA_DEPT_CD= rtrim(''' + MANA_DEPT_CD + ''') '
            + '      , VENDOR_CD   = rtrim(''' + VENDOR_CD + ''') '
            + '  where               '
            + '        MANA_DEPT_CD= rtrim(''' + OLD_MANA_DEPT_CD + ''') '
            + '    and VENDOR_CD   = rtrim(''' + OLD_VENDOR_CD + ''') ';
         ExecSQL;
      end;
   except
      on E : Exception do
      begin
         Result := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

function ins_GEMDMKRT(MGT_DEPT, MAKER_CD : string) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '관리부서별 제조회사[GEMDMKRT] 등록 ';
         SQL.Text := ' insert into GEMDMKRT(MGT_DEPT_CD,MAKER_CD) '
            + '             values(                      '
            + '                  rtrim(''' + MGT_DEPT + ''')  '
            + '                , rtrim(''' + MAKER_CD + ''')  '
            + '                   )';
         ExecSQL;
      end;
   except
      on E : Exception do
      begin
         Result := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;
(*관리부서별 제조회사 테이블 수정*)

function upd_GEMDMKRT(OLD_MGT_DEPT, OLD_MAKER_CD, MGT_DEPT, MAKER_CD : string) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '관리부서별 제조회사 테이블[GEMDMKRT] 수정 ';
         SQL.Text := ' update GEMDMKRT      '
            + '    set MGT_DEPT_CD = rtrim(''' + MGT_DEPT + ''') '
            + '      , MAKER_CD    = rtrim(''' + MAKER_CD + ''') '
            + '  where MGT_DEPT_CD = rtrim(''' + OLD_MGT_DEPT + ''') '
            + '    and MAKER_CD    = rtrim(''' + OLD_MAKER_CD + ''') ';
         ExecSQL;
      end;
   except
      on E : Exception do
      begin
         Result := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;



function ge1_t_04_063(VENDOR_CD : string;
   CHA_DTETM : string;
   VENDOR_NM : string;
   REG_DEPT_CD : string;
   REG_USR : string;
   REGDTE : string;
   VALID : string;
   BIZSNO : string;
   PRESI : string;
   ADDR : string;
   ZIPCODE : string;
   PHONE1 : string;
   PHONE2 : string;
   FAX1 : string;
   FAX2 : string;
   BIZ_CLS : string;
   BIZ_TYPE : string;
   EMAIL : string;
   VENDOR_CLS_CD : string;
   MGT_DEPT_COUNT : string;
   MGT_DEPT : Variant;
   OLD_MGT_DEPT : Variant;
   StateFlag : Variant) : LongInt;
var
   llRc : Integer;
   liInx : Integer;
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         Close;
         SQL.Clear;
         lsStep := '거래처정보 테이블[GEVNDIFT] 등록 ';
         SQL.Text := 'insert into GEVNDIFT(  VENDOR_CD       '
            + '                     , VENDOR_NM       '
            + '                     , REG_DEPT_CD     '
            + '                     , REG_USR         '
            + '                     , REGDTE          '
            + '                     , VALID           '
            + '                     , BIZSNO          '
            + '                     , PRESI           '
            + '                     , ADDR            '
            + '                     , ZIPCODE         '
            + '                     , PHONE1          '
            + '                     , PHONE2          '
            + '                     , FAX1            '
            + '                     , FAX2            '
            + '                     , BIZ_CLS         '
            + '                     , BIZ_TYPE        '
            + '                     , EMAIL           '
            + '                     , VENDOR_CLS_CD   '
            + '		             )                       '
            + '            values(                    '
            + '                     rtrim(''' + VENDOR_CD + ''') '
            + '                   , rtrim(''' + VENDOR_NM + ''') '
            + '                   , rtrim(''' + REG_DEPT_CD + ''') '
            + '                   , rtrim(''' + REG_USR + ''') '
            + '                   , rtrim(''' + REGDTE + ''') '
            + '                   , rtrim(''' + VALID + ''') '
            + '                   , rtrim(''' + BIZSNO + ''') '
            + '                   , rtrim(''' + PRESI + ''') '
            + '                   , rtrim(''' + ADDR + ''') '
            + '                   , rtrim(''' + ZIPCODE + ''') '
            + '                   , rtrim(''' + PHONE1 + ''') '
            + '                   , rtrim(''' + PHONE2 + ''') '
            + '                   , rtrim(''' + FAX1 + ''') '
            + '                   , rtrim(''' + FAX2 + ''') '
            + '                   , rtrim(''' + BIZ_CLS + ''') '
            + '                   , rtrim(''' + BIZ_TYPE + ''') '
            + '                   , rtrim(''' + EMAIL + ''') '
            + '                   , rtrim(''' + VENDOR_CLS_CD + ''') '
            + '                  )';

         ExecSQL;

         (*거래처 변경이력 등록*)
         llRc := ins_GEVENCLT(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
            REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
            PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*관리부서별 거래처 테이블 수정시킨다.*)
         if StrToIntDef(MGT_DEPT_COUNT, 0) > 0 then
         begin
            for liInx := 0 to StrToIntDef(MGT_DEPT_COUNT, 0) - 1 do
            begin
               if StateFlag[liInx] = 'I' then
               begin
                  llRc := ins_GEMDVNDT(MGT_DEPT[liInx], VENDOR_CD);
                  if llRc < 1 then
                  begin
                     llRc := rollback_work(ADOQuery9);
                     llRc := 0;
                     Exit;
                  end;
               end
               else
                  if StateFlag[liInx] = 'E' then
               begin
                  llRc := upd_GEMDVNDT(OLD_MGT_DEPT[liInx], VENDOR_CD, MGT_DEPT[liInx], VENDOR_CD);
                  if llRc < 1 then
                  begin
                     llRc := rollback_work(ADOQuery9);
                     llRc := 0;
                     Exit;
                  end;
               end;
            end;
         end;

      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_04_064(VENDOR_CD : string;
   CHA_DTETM : string;
   VENDOR_NM : string;
   REG_DEPT_CD : string;
   REG_USR : string;
   REGDTE : string;
   VALID : string;
   BIZSNO : string;
   PRESI : string;
   ADDR : string;
   ZIPCODE : string;
   PHONE1 : string;
   PHONE2 : string;
   FAX1 : string;
   FAX2 : string;
   BIZ_CLS : string;
   BIZ_TYPE : string;
   EMAIL : string;
   VENDOR_CLS_CD : string;
   MGT_DEPT_COUNT : string;
   MGT_DEPT : Variant;
   OLD_MGT_DEPT : Variant;
   StateFlag : Variant) : LongInt;
var
   llRc : Integer;
   liInx : Integer;
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*거래처 테이블 수정*)
         llRc := upd_GEVNDIFT(VENDOR_NM, REG_DEPT_CD, REG_USR,
            REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
            PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*거래처 변경이력 등록*)
         llRc := ins_GEVENCLT(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
            REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
            PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*관리부서별 거래처 테이블 수정시킨다.*)
         if StrToIntDef(MGT_DEPT_COUNT, 0) > 0 then
         begin
            for liInx := 0 to StrToIntDef(MGT_DEPT_COUNT, 0) - 1 do
            begin
               if StateFlag[liInx] = 'I' then
               begin
                  llRc := ins_GEMDVNDT(MGT_DEPT[liInx], VENDOR_CD);
                  if llRc < 1 then
                  begin
                     llRc := rollback_work(ADOQuery9);
                     llRc := 0;
                     Exit;
                  end;
               end
               else
                  if StateFlag[liInx] = 'E' then
               begin
                  llRc := upd_GEMDVNDT(OLD_MGT_DEPT[liInx], VENDOR_CD, MGT_DEPT[liInx], VENDOR_CD);
                  if llRc < 1 then
                  begin
                     llRc := rollback_work(ADOQuery9);
                     llRc := 0;
                     Exit;
                  end;
               end;
            end;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_04_065(VENDOR_CD : string;
   CHA_DTETM : string;
   VENDOR_NM : string;
   REG_DEPT_CD : string;
   REG_USR : string;
   REGDTE : string;
   VALID : string;
   BIZSNO : string;
   PRESI : string;
   ADDR : string;
   ZIPCODE : string;
   PHONE1 : string;
   PHONE2 : string;
   FAX1 : string;
   FAX2 : string;
   BIZ_CLS : string;
   BIZ_TYPE : string;
   EMAIL : string;
   VENDOR_CLS_CD : string;
   MGT_DEPT_COUNT : string;
   MGT_DEPT : Variant;
   StateFlag : Variant) : LongInt;
var
   llRc : Integer;
   liInx : Integer;
   ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := GCCmnDMS.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*거래처 테이블 VALID='N'으로만 수정*)
         llRc := upd_GEVNDIFT(VENDOR_NM, REG_DEPT_CD, REG_USR,
            REGDTE, 'N', BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
            PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD, VENDOR_CD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*거래처 변경이력 등록*)
         llRc := ins_GEVENCLT(VENDOR_CD, CHA_DTETM, VENDOR_NM, REG_DEPT_CD, REG_USR,
            REGDTE, VALID, BIZSNO, PRESI, ADDR, ZIPCODE, PHONE1,
            PHONE2, FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, VENDOR_CLS_CD);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*관리부서별 거래처 테이블 삭제시킨다.*)
         if StrToIntDef(MGT_DEPT_COUNT, 0) > 0 then
         begin
            for liInx := 0 to StrToIntDef(MGT_DEPT_COUNT, 0) - 1 do
            begin
               SQL.Clear;
               lsStep := '관리부서별 거래처 테이블[GEMDVNDT] 삭제 ';
               SQL.Text := ' delete GEMDVNDT                                     '
                  + ' where                                               '
                  + '       MANA_DEPT_CD = ''' + MGT_DEPT[liInx] + ''''
                  + '   and VENDOR_CD    = ''' + VENDOR_CD + '''';

               ExecSQL;
            end;
         end;

      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then
            lsStep := lsStep + ' 오류입니다' + #13#10;
         MessageDlgTimer(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

end.
