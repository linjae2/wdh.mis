unit ge1_ez_module;

interface

uses Windows,
   Messages,
   Classes,
   Ora,
   DBAccess,
   Forms,
   SysUtils,
   Dialogs,
   ADODB,
   Variants;

function ge1_ez_module_Material(ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string;
   CHA_DTETM: string;
   MGT_DEPT: string;
   ACCT_CD: string;
   MTR_FRCT_CLS: string;
   DRUG_MGT_CLS: string;
   EDI_NO: string;
   INS_CLS: string;
   FEECD: string;
   SUGA_DTE: string;
   FRM_CLS: string;
   DRUG_CLS: string;
   VENDOR_CD: string;
   MAKER_CD: string;
   MTR_NM_KOR: string;
   MTR_NM_ENG2: string;
   MTR_NM_ENG1: string;
   SZ: string;
   UNT: string;
   CASE_UNT: string;
   CONV_QTY: string;
   DCMAL_YN: string;
   LST_PRC: string;
   LST_CONT_DTE: string;
   LAST_CONT_EDTE: string;
   PRC_CONT_YN: string;
   BUY_REQ_YN: string;
   INP_LIST_CD: string;
   PUBL_EFT: string;
   SELF_PROD_CD: string;
   USE_DEPT_STCK_FLG: string;
   EQUIP_MGTNO: string;
   POSI_CD: string;
   CHK_YN: string;
   MGT_CLS: string;
   SAVE_CLS: string;
   GAR_RAT: string;
   REQ_PERS_NO: string;
   UPDT_DTE: string;
   UPDTPS: string;
   PROT_STCK: string;
   SOME_STCK: string;
   KIND: string;
   G_CNV: string;
   KIND_VALUE: string;
   PREORDER_YN: string): Integer;

function ge1_ez_module_Vendor(VENDOR_CD: string;
   VENDOR_NM: string;
   NAT_YN: string;
   REG_DEPT_CD: string;
   VALID: string;
   BIZSNO: string;
   PRESI: string;
   ADDR: string;
   ZIPCODE: string;
   PHONE1: string;
   PHONE2: string;
   FAX1: string;
   FAX2: string;
   BIZ_CLS: string;
   BIZ_TYPE: string;
   EMAIL: string;
   ID: string;
   KIND_VALUE: string;
   CLASS_VALUE: string): Integer;

function ge1_ez_module_Storage(TR_KIND: string;
   SLIP_CLS: string;
   DEPT: string;
   YEAR: string;
   SEQ: string;
   CONT_DTE: string): LongInt;

function ins_Storage_Main(TR_NO: string;
   TR_KIND: string;
   TR_DETAIL_YN: string;
   SLIP_CLS: string;
   DEPT: string;
   YEAR: string;
   SEQ: string;
   SUB_SLIP_NO: string;
   JOBDATE: string;
   VENDOR: string;
   DUEDATE: string;
   SEND_END_CD: string;
   TOTAL_MONEY: string;
   COUNT: string;
   OCC_CD: string;
   CONT_CLS: string;
   NAT_YN: string;
   EXP_NM: string;
   CUR_UNT: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   MTR_CNT: string;
   COMMENTS: string): Integer;                    //2004-07-22비고추가

function ins_Storage_Detail(TR_NO: string;
   TR_KIND: string;
   COUNT: string;
   LINE_NO: Variant;
   MTR_CD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   ACCT_CD: Variant;
   QTY: Variant;
   PRICE: Variant;
   MONEY: Variant;
   MAKER_CD: Variant;
   ASSET_CLS: Variant;
   MTR_SUBCD: Variant;
   LST_PUTIN_DTE: Variant;
   ACPTNO: Variant;
   MTR_NM_KOR: Variant;
   SZ: Variant;
   UNT: Variant): Integer;

function ge1_ez_module_Gebrcmst(
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   DTE: string;
   BUY_REQ_CLS: string;
   REG_CD: string;
   ACPTNO: string;
   ACPT_DTE: string): LongInt;

function ins_GEBRCMST(OraQuery1: TOraQuery;
   TR_NO: string;
   TR_KIND: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUY_REQ_CLS: string;
   REG_CD: string;
   ACPTNO: string;
   ACPT_DTE: string): Integer;

function ins_GEBRDEST(OraQuery1: TOraQuery;
   TR_NO: string;
   TR_KIND: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   ACPTNO: string): Integer;

function get_next_TR_NO(I_TR_CLS, I_DEPT_CD, I_USER_DATE: string): string;
function get_Material_KIND(ASSET_LCLS, MTR_CD, MTR_SUB_CD: string): Integer;
function get_Vendor_KIND(TR_CLASS, VENDOR_CD: string): Integer;
function ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE: string): string;
function sendMIS_INVOICE(aTR_KIND, aPUTIN_CLS, aDEPT_CD, aYR, aSEQ: string): Integer;
function sendMIS_INVOICE2(aTR_KIND, aPUTIN_CLS, aDEPT_CD, aYR, aSEQ: string): Integer;

//function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue : String) : String;
function sendMIS_GEDRGCPT(TR_KIND, DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CD, CHO_YN, CHO_RANK: string): Integer;
function ge1_ez_module_Gebr_Check(BUY_CLS, DEPT_CD, YR, SEQ, DTE: string): string;

var
   TR_NO, TR_KIND, ACCT_NM, TR_CLASS: string;
implementation

uses DBT0,
   GECommon,
   GeFunc
, DebugPrint, uLoggerConst, uLogger;

(*ge1_ez_module_Material : MDVan 전송 : 물품코드 등록  *)

function SQLDebug(Query: TOraQuery): string;
var
   i, n: Integer;
   SQL: string;
   name: string;
   value: string;
   vType: TVarType;
begin
  SQL := '';
  for i := 0 to Query.SQL.Count - 1 do
    SQL := SQL + Query.SQL[i] + #13#10;


  if Query.Params.Count > 0 then
  for i := 0 to Query.Params.Count - 1 do begin
    name := string(Query.Params.Items[i].Name);

    vType := varType(Query.Params.Items[i].Value);
    case vType of
      varEmpty: begin
        value := ':' + name
      end;

      varDate: begin
        value := '''' + FormatDateTime('yyyy.mm.dd hh:nn:ss.zzz', Query.Params.Items[i].Value) + '''';
      end;

      varOleStr, varString: begin
          value := '''' + Query.Params.Items[i].Value + '''';
      end;

      else begin
        value := Query.Params.Items[i].Value;
      end;
    end;

    //SQL := SQLReplace(SQL, name, value, [rfReplaceAll, rfIgnoreCase]);
    SQL := SQLReplace(SQL, name, value);
  end;
  Result := SQL;
end;

function ge1_ez_module_Material(
   ASSET_CLS: string;
   MTR_CD: string;
   MTR_SUBCD: string;
   CHA_DTETM: string;
   MGT_DEPT: string;
   ACCT_CD: string;
   MTR_FRCT_CLS: string;
   DRUG_MGT_CLS: string;
   EDI_NO: string;
   INS_CLS: string;
   FEECD: string;
   SUGA_DTE: string;
   FRM_CLS: string;
   DRUG_CLS: string;
   VENDOR_CD: string;
   MAKER_CD: string;
   MTR_NM_KOR: string;
   MTR_NM_ENG2: string;
   MTR_NM_ENG1: string;
   SZ: string;
   UNT: string;
   CASE_UNT: string;
   CONV_QTY: string;
   DCMAL_YN: string;
   LST_PRC: string;
   LST_CONT_DTE: string;
   LAST_CONT_EDTE: string;
   PRC_CONT_YN: string;
   BUY_REQ_YN: string;
   INP_LIST_CD: string;
   PUBL_EFT: string;
   SELF_PROD_CD: string;
   USE_DEPT_STCK_FLG: string;
   EQUIP_MGTNO: string;
   POSI_CD: string;
   CHK_YN: string;
   MGT_CLS: string;
   SAVE_CLS: string;
   GAR_RAT: string;
   REQ_PERS_NO: string;
   UPDT_DTE: string;
   UPDTPS: string;
   PROT_STCK: string;
   SOME_STCK: string;
   KIND: string;
   G_CNV: string;
   KIND_VALUE: string;
   PREORDER_YN: string): Integer;
var
   OraQuery1: TOraQuery;
   llRc: Integer;
   lsStep: string;

begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      OraQuery1 := TOraQuery.Create(Application);
      try
         OraQuery1.Connection := DM0.OraSession1;
         with OraQuery1 do
         begin
            if CONV_QTY = '' then
               CONV_QTY := '0';
            if LST_PRC = '' then
               LST_PRC := '0';
            if GAR_RAT = '' then
               GAR_RAT := '0';

            ACCT_NM := OneCodeResult('GCCACCTT', 'ACCT_NM', 'ACCT_CD', ACCT_CD);
            TR_NO := 'M' + ConCatDept(MGT_DEPT) + FormatDateTime('YYYYMMDD', now) +
               get_next_TR_NO('M', MGT_DEPT, FormatDateTime('YYYYMMDD', now));
            if get_Material_KIND(ASSET_CLS, MTR_CD, '01') = 0 then
               TR_KIND := 'I'
            else
               TR_KIND := KIND_VALUE;

            (*----------- MDVan 물품코드 테이블 (MIS_MATERIAL_MASTER) insert ------------*)
            SQL.Clear;
            lsStep := 'MDVan 물품코드 테이블[MIS_MATERIAL_MASTER] 등록 ';

            SQL.Text := ' insert into MIS_MATERIAL_MASTER            '
               + '                    ( TR_NO               , '
               + '                      TR_KIND             , '
               + '                      ASSET_CLS           , '
               + '                      MTR_CD              , '
               + '                      MGT_DEPT            , '
               + '                      ACCT_CD             , '
               + '                      ACCT_NM             , '
               + '                      MTR_FRCT_CLS        , '
               + '                      DRUG_MGT_CLS        , '
               + '                      EDI_NO              , '
               + '                      INS_CLS             , '
               + '                      FEECD               , '
               + '                      SUGA_DTE            , '
               + '                      FRM_CLS             , '
               + '                      DRUG_CLS            , '
               + '                      VENDOR_CD           , '
               + '                      MAKER_CD            , '
               + '                      MTR_NM_KOR          , '
               + '                      MTR_NM_ENG2         , '
               + '                      MTR_NM_ENG1         , '
               + '                      SZ                  , '
               + '                      UNT                 , '
               + '                      CASE_UNT            , '
               + '                      CONV_QTY            , '
               + '                      LST_PRC             , '
               + '                      LST_CONT_DTE        , '
               + '                      LAST_CONT_EDTE      , '
               + '                      PRC_CONT_YN         , '
               + '                      BUY_REQ_YN          , '
               + '                      INP_LIST_CD         , '
               + '                      PUBL_EFT            , '
               + '                      MGT_CLS             , '
               + '                      SAVE_CLS            , '
               + '                      GAR_RAT             , '
               + '                      PREORDER_YN         , '
               + '                      USER_DATE           ) '
               + '             values ( ''' + TR_NO + ''''
               + '                     ,''' + TR_KIND + ''''
               + '                     ,''' + ASSET_CLS + ''''
               + '                     ,''' + MTR_CD + ''''
               //                   + '                     ,''' + MTR_SUB_CD      + ''''
            + '                     ,''' + MGT_DEPT + ''''
               + '                     ,''' + ACCT_CD + ''''
               + '                     ,''' + ACCT_NM + ''''
               + '                     ,''' + MTR_FRCT_CLS + ''''
               + '                     ,''' + DRUG_MGT_CLS + ''''
               + '                     ,''' + EDI_NO + ''''
               + '                     ,''' + INS_CLS + ''''
               + '                     ,''' + FEECD + ''''
               + '                     ,''' + SUGA_DTE + ''''
               + '                     ,''' + FRM_CLS + ''''
               + '                     ,''' + DRUG_CLS + ''''
               + '                     ,''' + VENDOR_CD + ''''
               + '                     ,''' + MAKER_CD + ''''
               + '                     ,''' + MTR_NM_KOR + ''''
               + '                     ,''' + MTR_NM_ENG2 + ''''
               + '                     ,''' + MTR_NM_ENG1 + ''''
               + '                     ,''' + SZ + ''''
               + '                     ,''' + UNT + ''''
               + '                     ,''' + CASE_UNT + ''''
               + '                     ,''' + CONV_QTY + ''''
               + '                     ,''' + LST_PRC + ''''
               + '                     ,''' + LST_CONT_DTE + ''''
               + '                     ,''' + LAST_CONT_EDTE + ''''
               + '                     ,''' + PRC_CONT_YN + ''''
               + '                     ,''' + BUY_REQ_YN + ''''
               + '                     ,''' + INP_LIST_CD + ''''
               + '                     ,''' + PUBL_EFT + ''''
               + '                     ,''' + MGT_CLS + ''''
               + '                     ,''' + SAVE_CLS + ''''
               + '                     ,''' + GAR_RAT + ''''
               + '                     ,''' + PREORDER_YN + ''''
               + '                     ,to_date(''' + FormatDateTime('YYYYMMDD', now) + ''', ''YYYYMMDD'')'
               + '                     )';
            ExecSQL;

         end;

      except
         on E: Exception do
         begin
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
      llRc := ora_commit_work(OraQuery1);
      //2004-07-08   MessageDlg('전송이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      llRc := 1;
      Result := llRc;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;
end;

function ge1_ez_module_Vendor(VENDOR_CD: string;
   VENDOR_NM: string;
   NAT_YN: string;
   REG_DEPT_CD: string;
   VALID: string;
   BIZSNO: string;
   PRESI: string;
   ADDR: string;
   ZIPCODE: string;
   PHONE1: string;
   PHONE2: string;
   FAX1: string;
   FAX2: string;
   BIZ_CLS: string;
   BIZ_TYPE: string;
   EMAIL: string;
   ID: string;
   KIND_VALUE: string;
   CLASS_VALUE: string): Integer;
var
   OraQuery1: TOraQuery;
   llRc: Integer;
   lsStep: string;

begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      OraQuery1 := TOraQuery.Create(Application);
      try
         OraQuery1.Connection := DM0.OraSession1;

         TR_NO := 'M' + ConCatDept(VENDOR_CD) + FormatDateTime('YYYYMMDD', now) +
            get_next_TR_NO('M', VENDOR_CD, FormatDateTime('YYYYMMDD', now));
         if get_Vendor_KIND(CLASS_VALUE, VENDOR_CD) = 0 then
            TR_KIND := 'I'
         else
            TR_KIND := KIND_VALUE;
         TR_CLASS := CLASS_VALUE;

         with OraQuery1 do
         begin

            (*----------- MDVan 물품코드 테이블 (MIS_VENDOR_MASTER) insert ------------*)
            Close;
            SQL.Clear;
            lsStep := 'MDVan 거래처, 제조사 테이블[MIS_VENDOR_MASTER] 등록 ';

            SQL.Text := 'insert into MIS_VENDOR_MASTER'
               + '                    (TR_NO, TR_KIND, TR_CLASS, VENDOR_CD, VENDOR_NM'
               + '                   , NAT_YN, REG_DEPT_CD, VALID, BIZSNO'
               + '                   , PRESI, ADDR, ZIPCODE, PHONE1, PHONE2'
               + '                   , FAX1, FAX2, BIZ_CLS, BIZ_TYPE, EMAIL, ID, USER_DATE)'
               + '             values ( ''' + TR_NO + ''''
               + '                     ,''' + TR_KIND + ''''
               + '                     ,''' + TR_CLASS + ''''
               + '                     ,''' + VENDOR_CD + ''''
               + '                     ,''' + VENDOR_NM + ''''
               + '                     ,''' + NAT_YN + ''''
               + '                     ,''' + REG_DEPT_CD + ''''
               + '                     ,''' + VALID + ''''
               + '                     ,''' + BIZSNO + ''''
               + '                     ,''' + PRESI + ''''
               + '                     ,''' + ADDR + ''''
               + '                     ,''' + ZIPCODE + ''''
               + '                     ,''' + PHONE1 + ''''
               + '                     ,''' + PHONE2 + ''''
               + '                     ,''' + FAX1 + ''''
               + '                     ,''' + FAX2 + ''''
               + '                     ,''' + BIZ_CLS + ''''
               + '                     ,''' + BIZ_TYPE + ''''
               + '                     ,''' + EMAIL + ''''
               //+ '                     ,''' + ID + ''''
               + '                     ,''00000'''
               + '                     ,to_date(''' + FormatDateTime('YYYYMMDD', now) + ''', ''YYYYMMDD'') '
               + '                     )';
            LogWrite(TraceValue, 'ez', 'ge1_ez_module_Vendor' + CRLF + SQLDebug(OraQuery1));
            ExecSQL;

         end;

      except
         on E: Exception do
         begin
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
      llRc := ora_commit_work(OraQuery1);
      //2004-07-08   MessageDlg('전송이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      llRc := 1;
      Result := llRc;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;

end;

(*ge1_ez_module_Storage : MDVan 전송할 계약, 납품지시공통 및  지시명세 목록산출  *)

function ge1_ez_module_Storage(
   TR_KIND: string;
   SLIP_CLS: string;
   DEPT: string;
   YEAR: string;
   SEQ: string;
   CONT_DTE: string): Integer;
var
   ADOQuery9: TADOQuery;
   OraQuery1: TOraQuery;
   i, rv, llRc: Integer;
   lsStep: string;
   VENDOR, DUEDATE, NAT_YN, CUR_UNT, TOTAL_MONEY, MTR_CNT, EXP_NM, JOBDATE,
      OCC_CD, SEND_END_CD, CONT_CLS, CHRG, ID, USER_DATE, COUNT, TR_DETAIL_YN, SUB_SLIP_NO: string;
   COMMENTS: string;                              //2004-07-22비고추가
   LINE_NO, MTR_CD, CASE_UNT, CONV_QTY, ACCT_CD, QTY,
      PRICE, MONEY, MAKER_CD, ASSET_CLS, MTR_SUBCD, LST_PUTIN_DTE, ACPTNO,
      MTR_NM_KOR, SZ, UNT: Variant;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;

   ADOQuery9 := TADOQuery.Create(Application);
   try
      ADOQuery9.Connection := DM0.ADOConnection1;
      try
         with ADOQuery9 do
         begin
            Close;
            SQL.Clear;
            SQL.Text := ' SELECT * FROM GECDCMNT                         '
               + '  WHERE CONT_SEND_CD         = ''' + SLIP_CLS + ''''
               + '    AND DEPT_CD              = ''' + DEPT + ''''
               + '    AND YR                   = ''' + YEAR + ''''
               + '    AND Convert(char, SEQ)   = ''' + SEQ + '''';

            Open;

            if RecordCount = 0 then
            begin
               Showmessage('납품지시에 대한 전송대상 데이터가 없습니다.');
               Exit;
            end;

            //계약, 납품 공통지시 자료
            VENDOR := FieldByName('VENDOR_CD').AsString; //거래처코드
            DUEDATE := FieldByName('CONT_EDTE').AsString; //납품일자
            NAT_YN := FieldByName('NAT_YN').AsString; //국적구분
            CUR_UNT := FieldByName('CUR_UNT').AsString; //화폐
            if SLIP_CLS = 'H' then
               TOTAL_MONEY := ''                  //선납인경우 금액을 안넘겨준다...
            else
               TOTAL_MONEY := FieldByName('CONT_MONY').AsString; //합계금액
            MTR_CNT := FieldByName('MTR_CNT').AsString; //물품수량
            EXP_NM := FieldByName('EXP_NM').AsString; //물픔건명
            OCC_CD := FieldByName('OCC_CD').AsString; //발주구분
            SEND_END_CD := FieldByName('SEND_END_CD').AsString; //납품완료구분(입고만해당)
            CONT_CLS := FieldByName('CONT_CLS').AsString; //계약구분
            CHRG := FieldByName('CHRG').AsString; //딤딩
            ID := FieldByName('ID').AsString;     //ID
            USER_DATE := FieldByName('USER_DATE').AsString; //USERDATE
            COMMENTS := FIeldByName('COMMENTS').AsString; //2004-07-22비고추가

            Close;
            SQL.Clear;
            SQL.Text := ' SELECT   A.LINE_NO             A_LINE_NO,          '
               + '          A.MTR_CD              A_MTR_CD,           '
               + '          A.CASE_UNT            A_CASE_UNT,         '
               + '          A.CONV_QTY            A_CONV_QTY,         '
               + '          A.ACCT_CD             A_ACCT_CD,          '
               + '          A.CONT_POINT_QTY      A_CONT_POINT_QTY,   '
               + '          A.PRC                 A_PRC,              '
               + '          A.MONY                A_MONY,             '
               + '          A.MAKER_CD            A_MAKER_CD,         '
               + '          A.ASSET_CLS           A_ASSET_CLS,        '
               + '          A.MTR_SUBCD           A_MTR_SUBCD,        '
               + '          A.LST_PUTIN_DTE       A_LST_PUTIN_DTE,    '
               + '          A.ACPTNO              A_ACPTNO,           '
               + '          B.MTR_NM_KOR          B_MTR_NM_KOR,       '
               + '          B.SZ                  B_SZ,               '
               + '          B.UNT                 B_UNT               '
               + '   FROM GECDDETT A, GEMTCDIT B                      '
               + '  WHERE A.CONT_SEND_CD        = ''' + SLIP_CLS + ''''
               + '    AND A.DEPT_CD             = ''' + DEPT + ''''
               + '    AND A.YR                  = ''' + YEAR + ''''
               + '    AND Convert(Char, A.SEQ)  = ''' + SEQ + ''''
               + '    AND B.ASSET_CLS = A.ASSET_CLS                   '
               + '    AND B.MTR_CD    = A.MTR_CD                      '
               + '    AND B.MTR_SUBCD = A.MTR_SUBCD                   '
               ;
            Open;

            First;
            Edit;
            Post;
            //계약, 납품 상세지시 자료
            COUNT := IntToStr(RecordCount);
            LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ACCT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr); //CONT_POINT_QTY:계약지시수량
            PRICE := VarArrayCreate([0, RecordCount - 1], VarOleStr); //PRC : 추정단가
            MONEY := VarArrayCreate([0, RecordCount - 1], VarOleStr); //MONE : 금액(CONT_POINT_QTY*PRC)
            MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            LST_PUTIN_DTE := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            ACPTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_NM_KOR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            SZ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);

            for i := 0 to RecordCount - 1 do
            begin
               LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
               MTR_CD[i] := FieldByName('A_MTR_CD').AsString;
               CASE_UNT[i] := FieldByName('A_CASE_UNT').AsString;
               CONV_QTY[i] := FieldByName('A_CONV_QTY').AsString;
               ACCT_CD[i] := FieldByName('A_ACCT_CD').AsString;
               QTY[i] := FieldByName('A_CONT_POINT_QTY').AsString;
               if SLIP_CLS = 'H' then
               begin
                  PRICE[i] := '';
                  MONEY[i] := '';
               end
               else
               begin
                  PRICE[i] := FieldByName('A_PRC').AsString;
                  MONEY[i] := FieldByName('A_MONY').AsString;
               end;
               MAKER_CD[i] := FieldByName('A_MAKER_CD').AsString;
               ASSET_CLS[i] := FieldByName('A_ASSET_CLS').AsString;
               MTR_SUBCD[i] := FieldByName('A_MTR_SUBCD').AsString;
               LST_PUTIN_DTE[i] := FieldByName('A_LST_PUTIN_DTE').AsString;
               ACPTNO[i] := FieldByName('A_ACPTNO').AsString;
               MTR_NM_KOR[i] := FieldByName('B_MTR_NM_KOR').AsString;
               SZ[i] := FieldByName('B_SZ').AsString;
               UNT[i] := FieldByName('B_UNT').AsString;

               Next;
            end;
         end;

         { 2005-01-26
         TR_NO   := SLIP_CLS + ConCatDept(DEPT) + CONT_DTE +
                    get_next_TR_NO (SLIP_CLS, DEPT, CONT_DTE);
          }
         TR_NO := SLIP_CLS + ConCatDept(DEPT) + FormatDateTime('YYYYMMDD', now) +
            get_next_TR_NO(SLIP_CLS, DEPT, FormatDateTime('YYYYMMDD', now));

         TR_DETAIL_YN := 'Y';
         SUB_SLIP_NO := SLIP_CLS + ConCatDept(DEPT) + copy(CONT_DTE, 1, 4) + SEQ;
         JOBDATE := copy(CONT_DTE, 1, 4) + '-' + copy(CONT_DTE, 5, 2) + '-' + copy(CONT_DTE, 7, 2);

         OraQuery1 := TOraQuery.Create(Application);
         OraQuery1.Connection := DM0.OraSession1;
         OraQuery1.Session.AutoCommit := False;
         //EZ 전송( 납품지시공통 및 지시 명세 등록 )
         llRc := ins_Storage_Main(TR_NO, TR_KIND, TR_DETAIL_YN, SLIP_CLS, DEPT, YEAR, SEQ, SUB_SLIP_NO,
            JOBDATE, VENDOR, DUEDATE, SEND_END_CD, TOTAL_MONEY, COUNT,
            OCC_CD, CONT_CLS, NAT_YN, EXP_NM, CUR_UNT,
            CHRG, '', USER_DATE, MTR_CNT, COMMENTS); //2004-07-22비고추가
            //CHRG, ID, USER_DATE, MTR_CNT, COMMENTS); //2004-07-22비고추가

         if llRc < 1 then
         begin
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            Exit;
         end;

         for i := 0 to StrToInt(COUNT) - 1 do
         begin
            if CONV_QTY[i] = '' then
               CONV_QTY[i] := '0';
            if QTY[i] = '' then
               QTY[i] := '0';
            if PRICE[i] = '' then
               PRICE[i] := '0';
            if MONEY[i] = '' then
               MONEY[i] := '0';

            llRc := ins_Storage_Detail(TR_NO, TR_KIND, COUNT,
               LINE_NO[i], MTR_CD[i], CASE_UNT[i], CONV_QTY[i], ACCT_CD[i],
               QTY[i], PRICE[i], MONEY[i], MAKER_CD[i], ASSET_CLS[i], MTR_SUBCD[i],
               LST_PUTIN_DTE[i], ACPTNO[i], MTR_NM_KOR[i], SZ[i], UNT[i]);
            if llRc < 1 then
            begin
               llRc := ora_rollback_work(OraQuery1);
               llRc := 0;
               Exit;
            end;
         end;

      except
         on E: Exception do
         begin
            llRc := ora_rollback_work(OraQuery1);
            rv := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;

      llRc := ora_commit_work(OraQuery1);
      //    MessageDlg('EZ 전송이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
      rv := 1;
      Result := rv;
   finally
      ADOQuery9.Close;
      ADOQuery9.Free;
   end;
end;

(*ge1_ez_module_Storage : MDVan 전송 : 납품지시서  등록  *)

function ins_Storage_Main(TR_NO: string;
   TR_KIND: string;
   TR_DETAIL_YN: string;
   SLIP_CLS: string;
   DEPT: string;
   YEAR: string;
   SEQ: string;
   SUB_SLIP_NO: string;
   JOBDATE: string;
   VENDOR: string;
   DUEDATE: string;
   SEND_END_CD: string;
   TOTAL_MONEY: string;
   COUNT: string;
   OCC_CD: string;
   CONT_CLS: string;
   NAT_YN: string;
   EXP_NM: string;
   CUR_UNT: string;
   CHRG: string;
   ID: string;
   USER_DATE: string;
   MTR_CNT: string;
   COMMENTS: string): Integer;                    //2004-07-22비고추가
var
   OraQuery1: TOraQuery;
   llRc: Integer;
   lsStep: string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      OraQuery1 := TOraQuery.Create(Application);
      try
         OraQuery1.Connection := DM0.OraSession1;
         OraQuery1.Session.AutoCommit := False;

         if SEQ = '' then
            SEQ := '0';
         if TOTAL_MONEY = '' then
            TOTAL_MONEY := '0';

         with OraQuery1 do
         begin
            (*----------- MDVan 납품지시공통 테이블 (MIS_STORAGE_MAIN) insert ------------*)
            SQL.Clear;
            lsStep := 'MDVan 납품지시공통 테이블[MIS_STORAGE_MAIN] 등록 ';

            SQL.Text := ' insert into MIS_STORAGE_MAIN           '
               + '                    ( TR_NO               , '
               + '                      TR_KIND             , '
               + '                      TR_DETAIL_YN        , '
               + '                      SLIP_CLS            , '
               + '                      DEPT                , '
               + '                      YEAR                , '
               + '                      SEQ                 , '
               + '                      SUB_SLIP_NO         , '
               + '                      JOBDATE             , '
               + '                      VENDOR              , '
               + '                      DUEDATE             , '
               + '                      SEND_END_CD         , '
               + '                      TOTAL_MONEY         , '
               + '                      COUNT               , '
               + '                      OCC_CD              , '
               + '                      CONT_CLS            , '
               + '                      NAT_YN              , '
               + '                      EXP_NM              , '
               + '                      CUR_CNT             , '
               + '                      CHRG                , '
               + '                      ID                  , '
               + '                      USER_DATE           , '
               + '                      COMMENTS            , '
               + '                      MTR_CNT             ) '
               + '             values ( ''' + TR_NO + ''''
               + '                     ,''' + TR_KIND + ''''
               + '                     ,''' + TR_DETAIL_YN + ''''
               + '                     ,''' + SLIP_CLS + ''''
               + '                     ,''' + DEPT + ''''
               + '                     ,''' + YEAR + ''''
               + '                     ,''' + SEQ + ''''
               + '                     ,''' + SUB_SLIP_NO + ''''
               + '                     ,''' + JOBDATE + ''''
               + '                     ,''' + VENDOR + ''''
               + '                     ,''' + DUEDATE + ''''
               + '                     ,''' + SEND_END_CD + ''''
               + '                     ,''' + TOTAL_MONEY + ''''
               + '                     ,''' + COUNT + ''''
               + '                     ,''' + OCC_CD + ''''
               + '                     ,''' + CONT_CLS + ''''
               + '                     ,''' + NAT_YN + ''''
               + '                     ,''' + EXP_NM + ''''
               + '                     ,''' + CUR_UNT + ''''
               + '                     ,''' + CHRG + ''''
               //+ '                     ,''' + ID + ''''
               + '                     ,''00000'''
               + '                     ,to_date(''' + FormatDateTime('YYYYMMDD', now) + ''', ''YYYYMMDD'') '
               + '                     ,''' + COMMENTS + ''''
               + '                     ,''' + MTR_CNT + ''''
               + '                     )';
            ExecSQL;
         end;
      except
         on E: Exception do
         begin
            llRc := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
      llRc := 1;
      Result := llRc;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;
end;

(*ge1_ez_module_Storage : MDVan 전송 : 납품지시서명세  등록  *)

function ins_Storage_Detail(TR_NO: string;
   TR_KIND: string;
   COUNT: string;
   LINE_NO: Variant;
   MTR_CD: Variant;
   CASE_UNT: Variant;
   CONV_QTY: Variant;
   ACCT_CD: Variant;
   QTY: Variant;
   PRICE: Variant;
   MONEY: Variant;
   MAKER_CD: Variant;
   ASSET_CLS: Variant;
   MTR_SUBCD: Variant;
   LST_PUTIN_DTE: Variant;
   ACPTNO: Variant;
   MTR_NM_KOR: Variant;
   SZ: Variant;
   UNT: Variant): Integer;
var
   OraQuery1: TOraQuery;
   llRc: Integer;
   lsStep, ACCT_NM: string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      OraQuery1 := TOraQuery.Create(Application);
      try
         OraQuery1.Connection := DM0.OraSession1;
         OraQuery1.Session.AutoCommit := False;
         with OraQuery1 do
         begin
            ACCT_NM := OneCodeResult('GCCACCTT', 'ACCT_NM', 'ACCT_CD', ACCT_CD);

            (*----------- MDVan 납품지시명세 테이블 (MIS_STORAGE_DETAIL) insert ------------*)
            SQL.Clear;
            lsStep := 'MDVan 납품지시명세 테이블[MIS_STORAGE_DETAIL] 등록 ';

            SQL.Text := ' insert into MIS_STORAGE_DETAIL       '
               + '                    ( TR_NO         , '
               + '                      LINE_NO       , '
               + '                      TR_KIND       , '
               + '                      MTR_CD        , '
               + '                      CASE_UNT      , '
               + '                      CONV_QTY      , '
               + '                      ACCT_CD       , '
               + '                      ACCT_NM       , '
               + '                      QTY           , '
               + '                      PRICE         , '
               + '                      MONEY         , '
               + '                      MAKER_CD      , '
               + '                      ASSET_CLS     , '
               + '                      MTR_SUBCD     , '
               + '                      LST_PUTIN_DTE , '
               + '                      ACPTNO        , '
               + '                      MTR_NM_KOR    , '
               + '                      SZ            , '
               + '                      UNT           ) '
               + '             values ( ''' + TR_NO + ''''
               + '                     ,''' + LINE_NO + ''''
               + '                     ,''' + TR_KIND + ''''
               + '                     ,''' + MTR_CD + ''''
               + '                     ,''' + CASE_UNT + ''''
               + '                     ,''' + CONV_QTY + ''''
               + '                     ,''' + ACCT_CD + ''''
               + '                     ,''' + ACCT_NM + ''''
               + '                     ,''' + QTY + ''''
               + '                     ,''' + PRICE + ''''
               + '                     ,''' + MONEY + ''''
               + '                     ,''' + MAKER_CD + ''''
               //                   + '                     ,''' +  ''''                  //SUB_DOC_QTY : 참조장표수량(입고만)
//                   + '                     ,''' +  ''''                  //PUTIN_END_YN : 입고완료구분
//                   + '                     ,''' +  ''''                  //BUYER_NO :계약번호
            + '                     ,''' + ASSET_CLS + ''''
               + '                     ,''' + MTR_SUBCD + ''''
               + '                     ,''' + LST_PUTIN_DTE + ''''
               + '                     ,''' + ACPTNO + ''''
               + '                     ,''' + MTR_NM_KOR + ''''
               + '                     ,''' + SZ + ''''
               + '                     ,''' + UNT + ''''
               //                   + '                     ,''' +  ''''           //대체물품코드(진단방사선과용)
            + '                     )';
            ExecSQL;
         end;

      except
         on E: Exception do
         begin
            llRc := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
      llRc := 1;
      Result := llRc;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;
end;

(*-------------------------------------------------------------------------
   함수명 : ge1_ez_module_Gebrcmst
   설명   : 구매요그 EZ중간서버에 보낼 구매요구 공통 및 명세자산 목록 산출
---------------------------------------------------------------------------*)

function ge1_ez_module_Gebrcmst(
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   DTE: string;
   BUY_REQ_CLS: string;
   REG_CD: string;
   ACPTNO: string;
   ACPT_DTE: string): Integer;
var
   rv, llRc: Integer;
   OraQuery1: TOraQuery;
   lsStep, TR_NO, TR_KIND: string;
begin
   rv := 0;
   lsStep := '';
   Result := rv;

   OraQuery1 := TOraQuery.Create(Application);
   try
      OraQuery1.Connection := DM0.OraSession1;
      //    OraQuery1.Session.StartTransaction;
      OraQuery1.Session.AutoCommit := False;

      {    //구매요구 공통지시 자료
          TR_NO   := BUY_CLS + ConCatDept(DEPT_CD) + DTE +
                     get_next_TR_NO (BUY_CLS, DEPT_CD, DTE);
      }
          //구매요구 공통지시 자료
      TR_NO := BUY_CLS + ConCatDept(DEPT_CD) + FormatDateTime('YYYYMMDD', now) +
         get_next_TR_NO(BUY_CLS, DEPT_CD, FormatDateTime('YYYYMMDD', now));

      TR_KIND := 'I';

      (* ------중간서버 구매요구 마스터 [MIS_GEBRCMST]에 등록 ------*)
      llRc := ins_GEBRCMST(OraQuery1, TR_NO, TR_KIND, BUY_CLS, DEPT_CD, YR, SEQ, BUY_REQ_CLS, REG_CD, ACPTNO, ACPT_DTE);
      if llRc < 1 then
      begin
         llRc := ora_rollback_work(OraQuery1);
         llRc := 0;
         Exit;
      end;

      (* ------중간서버 구매요구 디테일 [MIS_GEBRDEST]에 등록 ------*)
      llRc := ins_GEBRDEST(OraQuery1, TR_NO, TR_KIND, BUY_CLS, DEPT_CD, YR, SEQ, ACPTNO);
      if llRc < 1 then
      begin
         llRc := ora_rollback_work(OraQuery1);
         llRc := 0;
         Exit;
      end;

      llRc := ora_commit_work(OraQuery1);
      rv := 1;
      Result := rv;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;
end;

function ins_GEBRCMST(OraQuery1: TOraQuery;
   TR_NO: string;
   TR_KIND: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BUY_REQ_CLS: string;
   REG_CD: string;
   ACPTNO: string;
   ACPT_DTE: string): Integer;
var
   ADOQuery9: TADOQuery;
   //    OraQuery1: TOraQuery;
   llRc: Integer;
   lsStep, DEPT_NM: string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;

   DEPT_NM := OneCodeResult('CCDEPART', 'DEPT_NM', 'DEPT_CD', DEPT_CD);

   ADOQuery9 := TADOQuery.Create(Application);
   try
      ADOQuery9.Connection := DM0.ADOConnection1;
      try
         with ADOQuery9 do
         begin
            Close;
            SQL.Clear;
            lsStep := '구매번호에 대한 EZ전송 대상 데이터조회 ';
            SQL.Text := ' SELECT * FROM GEBRCMST                               '
               + '  WHERE BUY_CLS              = ''' + BUY_CLS + ''''
               + '    AND DEPT_CD              = ''' + DEPT_CD + ''''
               + '    AND YR                   = ''' + YR + ''''
               + '    AND Convert(char, SEQ)   = ''' + SEQ + ''''
               + '    AND BUY_REQ_CLS          = ''' + BUY_REQ_CLS + ''''
               + '    AND REG_CD               = ''' + REG_CD + '''';
            //   BUY_REQ_CLS : 구매요구구분(1:일반, 2:단가, 3:선납)
            //   REG_CD : 정규구분(1:정규, 2:수시)
            Open;

            if RecordCount = 0 then
            begin
               Showmessage('구매요구에 대한 전송대상 데이터가 없습니다.');
               Exit;
            end;

            (* -------중간서버에 접속 -----------------------------------------------------*)
                    OraQuery1 := TOraQuery.Create(Application);
                    OraQuery1.Connection := DM0.OraSession1;

                    OraQuery1.Close;


            //@ORACLE@

            OraQuery1.SQL.Clear;
            lsStep := '구매요구에 대한 중간서버 MIS_GEBRCMST 에 등록 ';
            OraQuery1.SQL.Text := ' insert into MIS_GEBRCMST                                    '
               + ' values ( ''' + TR_NO + ''''
               + '        , ''' + TR_KIND + ''''
               + '        , ''' + BUY_CLS + ''''
               + '        , ''' + DEPT_CD + ''''
               + '        , ''' + YR + ''''
               + '        , ' + IntToStr(FieldByName('SEQ').AsInteger)
               + '        , ''' + FieldByName('DTE').AsString + ''''
               + '        , ' + FloatToStr(FieldByName('TOT_MONY').AsFloat)
               + '        , ' + FloatToStr(FieldByName('MTR_CNT').AsFloat)
               + '        , ''' + FieldByName('BUY_REQ_RSN').AsString + ''''
               + '        , ''' + FieldByName('REG_CD').AsString + ''''
               + '        , ''' + FieldByName('BUY_REQ_CLS').AsString + ''''
               + '        , ''' + FieldByName('BUY_NO').AsString + ''''
               + '        , ''' + ACPTNO + ''''
               + '        , ''' + ACPT_DTE + ''''
               + '        , ''' + FieldByName('CNSLT_END_CLS').AsString + ''''
               + '        , ''' + FieldByName('PROC_END_CD').AsString + ''''
               + '        , ''' + FieldByName('PROC_END_YN').AsString + ''''
               + '        , ''' + FieldByName('BUD_AGRE_YN').AsString + ''''
               + '        , ''' + FieldByName('BUD_AGRE_NO').AsString + ''''
               + '        , ''' + FieldByName('SELECT_CLS').AsString + ''''
               + '        , ''' + ''{FieldByName('ID').AsString} + ''''
               + '        , to_date(''' + FormatDateTime('YYYYMMDD', now) + ''',''YYYYMMDD'')'
               + '        , ''' + FieldByName('DTE_FROM').AsString + ''''
               + '        , ''' + FieldByName('DTE_TO').AsString + ''''
               + '        , '''''                 //RETURN_CODE
            + '        , '''''                    //RETURN_DATE
            + '        , ''' + DEPT_NM + ''''
               + '        , '''''                 //CONFIRM_YN
            + '        ) ';
            OraQuery1.ExecSQL;

         end;
      except
         on E: Exception do
         begin
            llRc := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
      llRc := 1;
      Result := llRc;
   finally
      ADOQuery9.Close;
      ADOQuery9.Free;
   end;
end;

(*-------------------------------------------------------------------------
   함수명 : ins_GEBRDEST
   설명   : 구매요그 EZ중간서버에 보낼 구매요구명세자산 등록
---------------------------------------------------------------------------*)

function ins_GEBRDEST(OraQuery1: TOraQuery;
   TR_NO: string;
   TR_KIND: string;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   ACPTNO: string): Integer;
var
   //    OraQuery1: TOraQuery;
   ADOQuery9: TADOQuery;
   lsStep, VENDOR_NM, ACCT_NM: string;
   llRc: Integer;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;

   ADOQuery9 := TADOQuery.Create(Application);
   try
      ADOQuery9.Connection := DM0.ADOConnection1;
      try
         with ADOQuery9 do
         begin
            Close;
            SQL.Clear;
            lsStep := '구매요구에 대한 EZ전송 명세자산 데이타 목록검색 ';
            SQL.Text := ' select A.LINE_NO               LINE_NO,      '
               + '        A.SEQ                   SEQ,          '
               + '        A.ASSET_CLS             ASSET_CLS,    '
               + '        A.MTR_CD                MTR_CD,       '
               + '        A.MTR_SUBCD             MTR_SUBCD,    '
               + '        A.CASE_UNT              CASE_UNT,     '
               + '        A.CONV_QTY              CONV_QTY,     '
               + '        A.REQ_DTE               REQ_DTE,      '
               + '        A.ACCT_CD               ACCT_CD,      '
               + '        A.CURR_STCK_QTY         CURR_STCK_QTY,'
               + '        A.REQ_QTY               REQ_QTY,      '
               + '        A.AUTH_QTY              AUTH_QTY,     '
               + '        A.MAYB_PRC              MAYB_PRC,     '
               + '        A.MONY                  MONY,         '
               + '        A.CNSLT_SUM_QTY         CNSLT_SUM_QTY,'
               + '        A.CNSLT_END_CLS         CNSLT_END_CLS,'
               + '        A.CNSLT_NO              CNSLT_NO,     '
               + '        A.BID_NO                BID_NO,       '
               + '        A.SEQ_NO                SEQ_NO,       '
               + '        A.BID_CLS               BID_CLS,      '
               + '        A.FXASSET_MGTNO         FXASSET_MGTNO,'
               + '        A.MGT_CLS               MGT_CLS,      '
               + '        A.VENDOR_CD             VENDOR_CD,    '
               //                  + '        A.MEMO                  MEMO,         '
//                  + '        B.VENDOR_NM             VENDOR_NM,    '
//                  + '        B.ACCT_NM               ACCT_NM,      '
            + '        B.SZ                    SZ,           '
               + '        B.UNT                   UNT,          '
               + '        B.MTR_NM_KOR            MTR_NM_KOR    '
               + ' from GEBRDEST A, GEMTCDIT B                  '
               + ' where A.BUY_CLS = ''' + BUY_CLS + ''''
               + '   AND A.DEPT_CD = ''' + DEPT_CD + ''''
               + '   AND A.YR      = ''' + YR + ''''
               + '   AND Convert(char, A.SEQ) = ''' + SEQ + ''''
               + '   AND A.ASSET_CLS   = B.ASSET_CLS      '
               + '   AND A.MTR_CD      = B.MTR_CD         '
               + '   AND A.MTR_SUBCD   = B.MTR_SUBCD      '
               + '   AND B.BUY_REQ_YN  = ''Y''           ';
            Open;

            if RecordCount = 0 then
            begin
               Showmessage('구매요구에 대한 전송대상 데이터가 없습니다.');
               Exit;
            end;

            First;
            while not (EOF) do
            begin
               if FieldByName('VENDOR_CD').AsString = '' then
                  VENDOR_NM := ''
               else
                  VENDOR_NM := OneCodeResult('CCDEPART', 'VENDOR_NM', 'VENDOR_CD', FieldByName('VENDOR_CD').AsString);

               if FieldByName('ACCT_CD').AsString = '' then
                  ACCT_NM := ''
               else
                  ACCT_NM := OneCodeResult('GCCACCTT', 'ACCT_NM', 'ACCT_CD', FieldByName('ACCT_CD').AsString);

               //SEND_CD     := FieldByName('ACCEPT_N0').AsString + SEQ + IntToStr(FieldByName('LINE_NO').AsInteger);
       (* ------중간서버 구매요구 디테일 [MIS_GEBRDEST]에 등록 ------*)
               OraQuery1.Close;

               //@ORACLE@

               OraQuery1.SQL.Clear;
               OraQuery1.SQL.Text := ' insert into MIS_GEBRDEST                        '
                  + '            ( TR_NO, LINE_NO, TR_KIND, BUY_CLS, DEPT_CD, YR, SEQ, '
                  + '              ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY, REQ_DTE, '
                  + '              ACCT_CD, CURR_STCK_QTY, REQ_QTY, AUTH_QTY, MAYB_PRC, MONY, '
                  + '              CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, BID_NO, SEQ_NO, BID_CLS, '
                  + '              FXASSET_MGTNO, MGT_CLS, VENDOR_CD, MEMO, SEND_NO, VENDOR_NM, ACCT_NM, '
                  + '              SZ, UNT, MTR_NM_KOR ) '
                  + ' values ( ''' + TR_NO + ''''
                  + '        ,   ' + FloatToStr(FieldByName('LINE_NO').AsFloat)
                  + '        , ''' + TR_KIND + ''''
                  + '        , ''' + BUY_CLS + ''''
                  + '        , ''' + DEPT_CD + ''''
                  + '        , ''' + YR + ''''
                  + '        ,   ' + FloatToStr(FieldByName('SEQ').AsFloat)
                  + '        , ''' + FieldByName('ASSET_CLS').AsString + ''''
                  + '        , ''' + FieldByName('MTR_CD').AsString + ''''
                  + '        , ''' + FieldByName('MTR_SUBCD').AsString + ''''
                  + '        , ''' + FieldByName('CASE_UNT').AsString + ''''
                  + '        , ''' + FieldByName('CONV_QTY').AsString + ''''
                  + '        , ''' + FieldByName('REQ_DTE').AsString + ''''
                  + '        , ''' + FieldByName('ACCT_CD').AsString + ''''
                  + '        ,   ' + FloatToStr(FieldByName('CURR_STCK_QTY').AsFloat)
                  + '        ,   ' + FloatToStr(FieldByName('REQ_QTY').AsFloat)
                  + '        ,   ' + FloatToStr(FieldByName('AUTH_QTY').AsFloat)
                  + '        ,   ' + FloatToStr(FieldByName('MAYB_PRC').AsFloat)
                  + '        ,   ' + FloatToStr(FieldByName('MONY').AsFloat)
                  + '        ,   ' + FloatToStr(FieldByName('CNSLT_SUM_QTY').AsFloat)
                  + '        , ''' + FieldByName('CNSLT_END_CLS').AsString + ''''
                  + '        , ''' + ACPTNO + ''''
                  + '        , ''' + FieldByName('BID_NO').AsString + ''''
                  + '        ,   ' + IntToStr(FieldByName('SEQ_NO').AsInteger)
                  + '        , ''' + FieldByName('BID_CLS').AsString + ''''
                  + '        , ''' + FieldByName('FXASSET_MGTNO').AsString + ''''
                  + '        , ''' + FieldByName('MGT_CLS').AsString + ''''
                  + '        , ''' + FieldByName('VENDOR_CD').AsString + ''''
                  + '        , '''''              //MEMO
               + '        , '''''                 //SEND_NO
               + '        , ''' + VENDOR_NM + ''''
                  + '        , ''' + ACCT_NM + ''''
                  + '        , ''' + FieldByName('SZ').AsString + ''''
                  + '        , ''' + FieldByName('UNT').AsString + ''''
                  + '        , ''' + StringReplace(FieldByName('MTR_NM_KOR').AsString, '''', '''''', [rfReplaceAll, rfIgnoreCase]) + ''''
                  + '        ) ';
               OraQuery1.ExecSQL;
               Next;
            end;                                  //(with ADOQuery9 do)
         end;
      except
         on E: Exception do
         begin
            llRc := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;
      end;
      llRc := 1;
      Result := llRc;
   finally
      ADOQuery9.Close;
      ADOQuery9.Free;
   end
end;

(* 코드를 확인하여 결과를 Return 한다(Single) *)
{
function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue : String) : String;
var
    ADOQuery8 : TADOQuery;
begin
    ADOQuery8 := TADOQuery.Create(Application);
    ADOQuery8.Connection := DM0.ADOConnection1;
    with ADOQuery8 do
    begin
       Close;
       SQL.Clear;
       SQL.Text := ' Select ' + ArgReField
                 + '   From ' + ArgTableName
                 + '  Where ' + ArgFieldName
                 + '           = ''' + ArgFieldValue + '''';
       try
            Open;
            Result := FieldByName(ArgReField).AsString;
            SQL.Clear;
            Close;
       except

       end;
    end;
end;
}

(*새로운 EZ전송 고유번호  생성*)

function get_next_TR_NO(I_TR_CLS, I_DEPT_CD, I_USER_DATE: string): string;
var
   ADOQuery9: TADOQuery;
   lsNextSeq, lsStep: string;
   lsUPD_DATE: string;
begin
   Result := '0';
   lsUPD_DATE := FormatDateTime('YYYYMMDD', Date); //2005-01-13 TR_NO를 작업일자로
   ADOQuery9 := TADOQuery.Create(Application);
   try
      try
         lsNextSeq := '1';
         ADOQuery9.Connection := DM0.ADOConnection1;
         ADOquery9.LockType := ltBatchOptimistic;
         with ADOQuery9 do
         begin
            lsStep := ' EZ전송 고유번호[GEEZTRMT] 조회 ';
            Close;
            SQL.Clear;
            SQL.Text := ' Select  isnull(Max(SEQ),0)+1   nextSEQ  '
               + '   from  GEEZTRMT                        '
               + '  Where  TR_CLS     = ''' + I_TR_CLS + ''''
               + '    And  DEPT_CD    = ''' + I_DEPT_CD + ''''
               + '    And  USER_DATE  = ''' + lsUPD_DATE + '''';
            Open;
            if FieldByName('nextSEQ').Value > 1 then
            begin
               lsNextSeq := FieldByName('nextSEQ').Value;

               lsStep := ' EZ전송 고유번호 테이블[GEEZTRMT] 수정 ';
               Close;
               SQL.Clear;
               SQL.Text := ' update GEEZTRMT                                   '
                  + '    set SEQ         = ' + lsNextSeq
                  + '  where TR_CLS      = rtrim(''' + I_TR_CLS + ''')'
                  + '    and DEPT_CD     = rtrim(''' + I_DEPT_CD + ''')'
                  + '    and USER_DATE   = rtrim(''' + lsUPD_DATE + ''')';
            end
            else
               if FieldByName('nextSEQ').Value = 1 then
            begin
               lsStep := ' EZ전송 고유번호 테이블[GEEZTRMT] 등록 ';
               Close;
               SQL.Clear;
               SQL.Text := ' insert into GEEZTRMT(TR_CLS,                '
                  + '                      DEPT_CD,               '
                  + '                      USER_DATE,             '
                  + '                      SEQ    )               '
                  + '              values ( rtrim(''' + I_TR_CLS + ''')'
                  + '                      ,rtrim(''' + I_DEPT_CD + ''')'
                  + '                      ,rtrim(''' + lsUPD_DATE + ''')'
                  + '                      , 1                    '
                  + '                     )                       ';
            end;

            ExecSQL;
            Close;
         end;
      except
         on E: Exception do
         begin
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
         end;
      end;
      Result := Format('%6.6d', [StrToInt(lsNextSeq)]);
   finally
      ADOQuery9.Close;
      ADOQuery9.Free;
   end;
end;

(*새로운 MDVan 물품관리 트랜잭션 종류 Check *)

function get_Material_KIND(ASSET_LCLS, MTR_CD, MTR_SUB_CD: string): Integer;
var
   lsStep: string;
   OraQuery1: TOraQuery;
begin
   OraQuery1 := TOraQuery.Create(Application);
   try
      try
         OraQuery1.Connection := DM0.OraSession1;
         with OraQuery1 do
         begin
            Close;
            lsStep := 'MDVan 물품관리 트랜잭션 종류 Check';
            SQL.Clear;
            SQL.Text := ' SELECT COUNT(*) MATERIAL_COUNT FROM MIS_MATERIAL_MASTER '
               + ' WHERE ASSET_CLS     = ''' + ASSET_LCLS + ''''
               + '   AND MTR_CD        = ''' + MTR_CD + '''';
            //                   + '   AND MTR_SUB_CD    = ''' + MTR_SUB_CD     + '''';
            OPEN;

            Result := FieldByName('MATERIAL_COUNT').AsInteger;
            Close;
         end;
      except
         on E: Exception do
         begin
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
         end;
      end;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;
end;

(*새로운 MDVan 거래처, 제조사  트랜잭션 종류 Check *)

function get_Vendor_KIND(TR_CLASS, VENDOR_CD: string): Integer;
var
   lsStep: string;
   OraQuery1: TOraQuery;
begin
   OraQuery1 := TOraQuery.Create(Application);
   try
      try
         OraQuery1.Connection := DM0.OraSession1;
         with OraQuery1 do
         begin
            Close;
            lsStep := 'MDVan 거래처, 제조사 트랜잭션 종류 Check';
            SQL.Clear;
            SQL.Text := ' SELECT COUNT(*) NUM FROM MIS_VENDOR_MASTER '
               + ' WHERE TR_CLASS     = ''' + TR_CLASS + ''''
               + '   AND VENDOR_CD    = ''' + VENDOR_CD + '''';
            OPEN;

            Result := FieldByName('NUM').AsInteger;
            Close;
         end;
      except
         on E: Exception do
         begin
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
         end;
      end;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;
end;

//EZ전송 성공 여부 CHECK

function ge1_ez_module_Storage_Check(SLIP_CLS, DEPT, YEAR, SEQ, CONT_DTE: string): string;
var
   lsStep: string;
   OraQuery1: TOraQuery;
begin
   OraQuery1 := TOraQuery.Create(Application);
   try
      try
         OraQuery1.Connection := DM0.OraSession1;
         with OraQuery1 do
         begin
            Close;
            lsStep := '납품지시서 전송 성공 여부 Check ';
            SQL.Clear;
            SQL.Text := ' SELECT TR_KIND                 KIND     '
               + '   FROM MIS_STORAGE_MAIN                 '
               + '  WHERE TR_NO =                          '
               + '               ( SELECT MAX(TR_NO) TR_NO  '
               + '                   FROM MIS_STORAGE_MAIN  '
               + '                  WHERE SLIP_CLS =  ''' + SLIP_CLS + ''''
               + '                    AND DEPT     =  ''' + DEPT + ''''
               + '                    AND YEAR     =  ''' + YEAR + ''''
               + '                    AND SEQ      =  ''' + SEQ + ''''
               + '                ) ';

            OPEN;
            Result := FieldByName('KIND').AsString;
         end;
      except
         on E: Exception do
         begin
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
         end;
      end;
   finally
      OraQuery1.Close;
      OraQuery1.Free;
   end;
end;

(*-----------------------------------------------------------
   함수명 : sendMIS_INVOICE
   설명   : 입고내역 EZ중간서버 MIS_INVOICE테이블에 반영
-----------------------------------------------------------*)

function sendMIS_INVOICE(aTR_KIND, aPUTIN_CLS, aDEPT_CD, aYR, aSEQ: string): Integer;
var
   OraQuery1: TOraQuery;
   ADOQuery9: TADOQuery;
   lsStep, lsTR_NO, lsPUTIN_DTE: string;
begin
   Result := 0;
   lsStep := '';

   OraQuery1 := TOraQuery.Create(Application);
   ADOQuery9 := TADOQuery.Create(Application);
   try
      try
         OraQuery1.Session := DM0.OraSession1;
         ADOQuery9.Connection := DM0.ADOConnection1;

         with ADOQuery9 do
         begin
            Close;
            SQL.Clear;
            lsStep := '입고번호에 대한 EZ전송 대상 데이터조회 ';
            SQL.Text := ' select ''' + aTR_KIND + '''    TR_KIND                      '
               + '       ,A.PUTIN_CLS             PUTIN_CLS                    '
               + '       ,A.DEPT_CD               DEPT_CD                      '
               + '       ,A.YR                    YR                           '
               + '       ,A.SEQ                   SEQ                          '
               + '       ,B.LINE_NO               LINE_NO                      '
               + '       ,A.SEND_DEPT_CD          SEND_DEPT_CD                 '
               + '       ,A.VENDOR_CD             VENDOR_CD                    '
               + '       ,D.VENDOR_NM             VENDOR_NM                    '
               + '       ,A.SUB_DOC_NO            SUB_DOC_NO                   '
               + '       ,A.PUTIN_DTE             PUTIN_DTE                    '
               + '       ,A.TOT_MONY              TOT_MONY                     '
               + '       ,A.MTR_CNT               MTR_CNT                      '
               + '       ,A.PUTIN_CLS_CD          PUTIN_CLS_CD                 '
               + '       ,A.DELAY_DAYS            DELAY_DAYS                   '
               + '       ,A.PLACE                 PLACE                        '
               + '       ,B.ASSET_CLS             ASSET_CLS                    '
               + '       ,B.MTR_CD                MTR_CD                       '
               + '       ,B.QTY                   QTY                          '
               + '       ,B.PRC                   PRC                          '
               + '       ,B.PUTIN_MONY            PUTIN_MONY                   '
               + '       ,B.MAKER_CD              MAKER_CD                     '
               + '       ,B.CONT_POINT_QTY        CONT_POINT_QTY               '
               + '       ,A.ID                    ID                           '
               + '       ,A.USER_DATE             USER_DATE                    '
               + '       ,C.CONV_QTY              CONV_QTY                     '
               + '       ,C.MTR_NM_KOR            MTR_NM_KOR                   '
               + '       ,B.SERVICES_MONEY        SERVICES_MONEY               '
               + '       ,B.SERVICES_H_MONEY      SERVICES_H_MONEY             '
               + '       ,B.SERVICERATE           SERVICERATE                  '
               + '       ,B.SERVICERATE_H         SERVICERATE_H                '
               + '   from GEMDPICT A, GEMDPIDT B, GEMTCDIT C, GEVNDIFT D       '
               + '  where A.PUTIN_CLS = ''' + aPUTIN_CLS + '''               '
               + '    and A.DEPT_CD   = ''' + aDEPT_CD + '''               '
               + '    and A.YR        = ''' + aYR + '''               '
               + '    and A.SEQ       = ' + aSEQ
               + '    and B.PUTIN_CLS = A.PUTIN_CLS                            '
               + '    and B.DEPT_CD   = A.DEPT_CD                              '
               + '    and B.YR        = A.YR                                   '
               + '    and B.SEQ       = A.SEQ                                  '
               + '    and C.ASSET_CLS = B.ASSET_CLS                            '
               + '    and C.MTR_CD    = B.MTR_CD                               '
               + '    and C.MTR_SUBCD = B.MTR_SUBCD                            '
               + '    and D.VENDOR_CD = A.VENDOR_CD                            '
               + ' order by B.LINE_NO                                          ';

            Open;

            if RecordCount = 0 then
            begin
               Showmessage('입고번호에 대한 전송대상 데이터가 없습니다.');
               Exit;
            end;

            First;
            lsPUTIN_DTE := StringReplace(FieldByName('PUTIN_DTE').AsString, '-', '', [rfReplaceAll]);
            { 2005-01-25
            lsTR_NO := 'A' + concatDept(FieldByName('DEPT_CD').AsString) + lsPUTIN_DTE
                     + get_next_TR_NO('A', FieldByName('DEPT_CD').AsString, lsPUTIN_DTE ) ;
             }

            lsTR_NO := 'A' + concatDept(FieldByName('DEPT_CD').AsString) + FormatDateTime('YYYYMMDD', now)
               + get_next_TR_NO('A', FieldByName('DEPT_CD').AsString, FormatDateTime('YYYYMMDD', now));

            while not (EOF) do
            begin

               oraQuery1.SQL.Clear;
               lsStep := 'EZ입고물품 등록';
               oraQuery1.SQL.Text := 'insert into MIS_INVOICE                                    '
                  + '           (   TR_NO                                                        '
                  + '             , TR_KIND                                                      '
                  + '             , PUTIN_CLS                                                    '
                  + '             , DEPT_CD                                                      '
                  + '             , YR                                                           '
                  + '             , SEQ                                                          '
                  + '             , LINE_NO                                                      '
                  + '             , SEND_DEPT_CD                                                 '
                  + '             , VENDOR_CD                                                    '
                  + '             , VENDOR_NM                                                    '
                  + '             , SUB_DOC_NO                                                   '
                  + '             , PUTIN_DTE                                                    '
                  + '             , TOT_MONY                                                     '
                  + '             , MTR_CNT                                                      '
                  + '             , PUTIN_CLS_CD                                                 '
                  + '             , DELAY_DAYS                                                   '
                  + '             , PLACE                                                        '
                  + '             , ASSET_CLS                                                    '
                  + '             , MTR_CD                                                       '
                  + '             , QTY                                                          '
                  + '             , PRC                                                          '
                  + '             , PUTIN_MONY                                                   '
                  + '             , MAKER_CD                                                     '
                  + '             , CONT_POINT_QTY                                               '
                  + '             , ID                                                           '
                  + '             , USER_DATE                                                    '
                  + '             , CONV_QTY                                                     '
                  + '             , MTR_NM_KOR                                                   '
                  + '             , SERVICES_MONEY                                               '
                  + '             , SERVICES_H_MONEY                                             '
                  + '             , SERVICES_RATE                                                '
                  + '             , SERVICES_H_RATE )                                            '
                  + '     values (''' + lsTR_NO + ''''
                  + '           , ''' + FieldByName('TR_KIND').AsString + ''''
                  + '           , ''' + FieldByName('PUTIN_CLS').AsString + ''''
                  + '           , ''' + FieldByName('DEPT_CD').AsString + ''''
                  + '           , ''' + FieldByName('YR').AsString + ''''
                  + '           , ' + IntToStr(FieldByName('SEQ').AsInteger)
                  + '           , ' + IntToStr(FieldByName('LINE_NO').AsInteger)
                  + '           , ''' + FieldByName('SEND_DEPT_CD').AsString + ''''
                  + '           , ''' + FieldByName('VENDOR_CD').AsString + ''''
                  + '           , ''' + FieldByName('VENDOR_NM').AsString + ''''
                  + '           , ''' + FieldByName('SUB_DOC_NO').AsString + ''''
                  + '           , ''' + FieldByName('PUTIN_DTE').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('TOT_MONY').AsFloat)
                  + '           , ' + IntToStr(FieldByName('MTR_CNT').AsInteger)
                  + '           , ''' + FieldByName('PUTIN_CLS_CD').AsString + ''''
                  + '           , ' + IntToStr(FieldByName('DELAY_DAYS').AsInteger)
                  + '           , ' + FloatToStr(FieldByName('PLACE').AsFloat)
                  + '           , ''' + FieldByName('ASSET_CLS').AsString + ''''
                  + '           , ''' + FieldByName('MTR_CD').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('QTY').AsFloat)
                  + '           , ' + FloatToStr(FieldByName('PRC').AsFloat)
                  + '           , ' + FloatToStr(FieldByName('PUTIN_MONY').AsFloat)
                  + '           , ''' + FieldByName('MAKER_CD').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('CONT_POINT_QTY').AsFloat)
                  + '           , NULL'//+ '           , ''' + FieldByName('ID').AsString + ''''
                  + '           , ''' + FieldByName('USER_DATE').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('CONV_QTY').AsFloat)
                  + '           , ''' + FieldByName('MTR_NM_KOR').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('SERVICES_MONEY').AsFloat)
                  + '           , ' + FloatToStr(FieldByName('SERVICES_H_MONEY').AsFloat)
                  + '           , ' + FloatToStr(FieldByName('SERVICERATE').AsFloat)
                  + '           , ' + FloatToStr(FieldByName('SERVICERATE_H').AsFloat)
                  + '           )                                                                ';
               oraQuery1.ExecSQL;

               Next;
            end;                                  // while

         end;                                     (*end-with ADOQuery9 *)

      except
         on E: Exception do
         begin
            Result := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;

      end;
      Result := 1;
   finally
      oraQuery1.Free;
      ADOQuery9.Free;
   end;
end;

(*-----------------------------------------------------------
   함수명 : sendMIS_INVOICE2
   설명   : 입고내역 EZ중간서버 MIS_INVOICE2테이블에 반영
-----------------------------------------------------------*)
function sendMIS_INVOICE2(aTR_KIND, aPUTIN_CLS, aDEPT_CD, aYR, aSEQ: string): Integer;
var
   OraQuery1: TOraQuery;
   ADOQuery9: TADOQuery;
   lsStep, lsTR_NO, lsPUTIN_DTE: string;
begin
   Result := 0;
   lsStep := '';
   OraQuery1 := TOraQuery.Create(Application);
   ADOQuery9 := TADOQuery.Create(Application);
   try
      try
         OraQuery1.Session := DM0.OraSession1;
         ADOQuery9.Connection := DM0.ADOConnection1;

         with ADOQuery9 do
         begin
            Close;
            SQL.Clear;
            lsStep := '선납입고번호에 대한 EZ전송 대상 데이터조회 ';
            SQL.Text := ' select ''' + aTR_KIND + '''    TR_KIND                      '
               + '       ,A.PRE_PUTIN_CD          PUTIN_CLS                    '
               + '       ,A.DEPT_CD               DEPT_CD                      '
               + '       ,A.YR                    YR                           '
               + '       ,A.SEQ                   SEQ                          '
               + '       ,B.LINE_NO               LINE_NO                      '
               + '       ,A.DEPT_CD               SEND_DEPT_CD                 '
               + '       ,A.VENDOR_CD             VENDOR_CD                    '
               + '       ,D.VENDOR_NM             VENDOR_NM                    '
               + '       ,A.SUB_DOC_NO            SUB_DOC_NO                   '
               + '       ,A.PUTIN_DTE             PUTIN_DTE                    '
               + '       ,A.TOT_MONY              TOT_MONY                     '
               + '       ,A.MTR_CNT               MTR_CNT                      '
               + '       ,A.PRE_CLS_CD            PUTIN_CLS_CD                 '
               + '       ,A.DELAY_DAYS            DELAY_DAYS                   '
               + '       ,A.PLACE                 PLACE                        '
               + '       ,B.ASSET_CLS             ASSET_CLS                    '
               + '       ,B.MTR_CD                MTR_CD                       '
               + '       ,B.QTY                   QTY                          '
               + '       ,B.PRC                   PRC                          '
               + '       ,B.PUTIN_MONY            PUTIN_MONY                   '
               + '       ,B.MAKER_CD              MAKER_CD                     '
               + '       ,B.REQST_QTY             CONT_POINT_QTY               '
               + '       ,A.ID                    ID                           '
               + '       ,A.USER_DATE             USER_DATE                    '
               + '       ,C.CONV_QTY              CONV_QTY                     '
               + '       ,C.MTR_NM_KOR            MTR_NM_KOR                   '
               + '       ,B.SERVICES_MONEY        SERVICES_MONEY               '
               + '       ,B.SERVICES_H_MONEY      SERVICES_H_MONEY             '
               + '       ,B.SERVICERATE           SERVICERATE                  '
               + '       ,B.SERVICERATE_H         SERVICERATE_H                '
               + '   from GESINCMT A, GESINDET B, GEMTCDIT C, GEVNDIFT D       '
               + '  where A.PRE_PUTIN_CD = ''' + aPUTIN_CLS + '''            '
               + '    and A.DEPT_CD      = ''' + aDEPT_CD + '''            '
               + '    and A.YR           = ''' + aYR + '''            '
               + '    and A.SEQ          = ' + aSEQ
               + '    and B.PRE_PUTIN_CD = A.PRE_PUTIN_CD                      '
               + '    and B.DEPT_CD      = A.DEPT_CD                           '
               + '    and B.YR           = A.YR                                '
               + '    and B.SEQ          = A.SEQ                               '
               + '    and C.ASSET_CLS    = B.ASSET_CLS                         '
               + '    and C.MTR_CD       = B.MTR_CD                            '
               + '    and C.MTR_SUBCD    = B.MTR_SUBCD                         '
               + '    and D.VENDOR_CD    = A.VENDOR_CD                         '
               + ' order by B.LINE_NO                                          ';

            Open;

            if RecordCount = 0 then
            begin
               Showmessage('선납 입고번호에 대한 전송대상 데이터가 없습니다.');
               Exit;
            end;

            First;
            lsPUTIN_DTE := StringReplace(FieldByName('PUTIN_DTE').AsString, '-', '', [rfReplaceAll]);
            {2005-01-25
            lsTR_NO := 'A' + concatDept(FieldByName('DEPT_CD').AsString) + lsPUTIN_DTE
                     + get_next_TR_NO('A', FieldByName('DEPT_CD').AsString, lsPUTIN_DTE ) ;
            }

            lsTR_NO := 'A' + concatDept(FieldByName('DEPT_CD').AsString) + FormatDateTime('YYYYMMDD', now)
               + get_next_TR_NO('A', FieldByName('DEPT_CD').AsString, FormatDateTime('YYYYMMDD', now));

            while not (EOF) do
            begin

               oraQuery1.SQL.Clear;
               lsStep := 'EZ선납입고물품 등록';
               oraQuery1.SQL.Text := 'insert into MIS_INVOICE2                                                    '
                  + '           (   TR_NO                                                        '
                  + '             , TR_KIND                                                      '
                  + '             , PUTIN_CLS                                                    '
                  + '             , DEPT_CD                                                      '
                  + '             , YR                                                           '
                  + '             , SEQ                                                          '
                  + '             , LINE_NO                                                      '
                  + '             , SEND_DEPT_CD                                                 '
                  + '             , VENDOR_CD                                                    '
                  + '             , VENDOR_NM                                                    '
                  + '             , SUB_DOC_NO                                                   '
                  + '             , PUTIN_DTE                                                    '
                  + '             , TOT_MONY                                                     '
                  + '             , MTR_CNT                                                      '
                  + '             , PUTIN_CLS_CD                                                 '
                  + '             , DELAY_DAYS                                                   '
                  + '             , CONT_NO                                                      '
                  + '             , PLACE                                                        '
                  + '             , ASSET_CLS                                                    '
                  + '             , MTR_CD                                                       '
                  + '             , QTY                                                          '
                  + '             , PRC                                                          '
                  + '             , PUTIN_MONY                                                   '
                  + '             , MAKER_CD                                                     '
                  + '             , CONT_POINT_QTY                                               '
                  + '             , ID                                                           '
                  + '             , USER_DATE                                                    '
                  + '             , CONV_QTY                                                     '
                  + '             , MTR_NM_KOR                                                   '
                  (*                                + '             , SERVICES_MONEY                                               '
  + '             , SERVICES_H_MONEY                                             '
  + '             , SERVICES_RATE                                                '
  + '             , SERVICES_H_RATE                                              '
*)+ '             )                                                              '
               + '     values (''' + lsTR_NO + ''''
                  + '           , ''' + FieldByName('TR_KIND').AsString + ''''
                  + '           , ''' + FieldByName('PUTIN_CLS').AsString + ''''
                  + '           , ''' + FieldByName('DEPT_CD').AsString + ''''
                  + '           , ''' + FieldByName('YR').AsString + ''''
                  + '           , ' + IntToStr(FieldByName('SEQ').AsInteger)
                  + '           , ' + IntToStr(FieldByName('LINE_NO').AsInteger)
                  + '           , ''' + FieldByName('SEND_DEPT_CD').AsString + ''''
                  + '           , ''' + FieldByName('VENDOR_CD').AsString + ''''
                  + '           , ''' + FieldByName('VENDOR_NM').AsString + ''''
                  + '           , ''' + FieldByName('SUB_DOC_NO').AsString + ''''
                  + '           , ''' + FieldByName('PUTIN_DTE').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('TOT_MONY').AsFloat)
                  + '           , ' + IntToStr(FieldByName('MTR_CNT').AsInteger)
                  + '           , ''' + FieldByName('PUTIN_CLS_CD').AsString + ''''
                  + '           , ' + IntToStr(FieldByName('DELAY_DAYS').AsInteger)
                  + '           , null                                                           '
                  + '           , ' + FloatToStr(FieldByName('PLACE').AsFloat)
                  + '           , ''' + FieldByName('ASSET_CLS').AsString + ''''
                  + '           , ''' + FieldByName('MTR_CD').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('QTY').AsFloat)
                  + '           , ' + FloatToStr(FieldByName('PRC').AsFloat)
                  + '           , ' + FloatToStr(FieldByName('PUTIN_MONY').AsFloat)
                  + '           , ''' + FieldByName('MAKER_CD').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('CONT_POINT_QTY').AsFloat)
                  + '           , ''' + FieldByName('ID').AsString + ''''
                  + '           , ''' + FieldByName('USER_DATE').AsString + ''''
                  + '           , ' + FloatToStr(FieldByName('CONV_QTY').AsFloat)
                  + '           , ''' + StringReplace(FieldByName('MTR_NM_KOR').AsString, '''', '''''', [rfReplaceAll, rfIgnoreCase]) + ''''
                  + '           )                                                                ';
               oraQuery1.ExecSQL;

               Next;
            end;
         end;                                     (*end-with ADOQuery9 *)

      except
         on E: Exception do
         begin
            Result := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;

      end;
      Result := 1;
   finally
      OraQuery1.Free;
      ADOQuery9.Free;
   end;
end;

(*-----------------------------------------------------------
   함수명 : sendMIS_GEDRGCPT
   설명   : 선전제조회사 EZ중간서버 MIS_GEDRGCPT테이블에 반영
-----------------------------------------------------------*)

function sendMIS_GEDRGCPT(TR_KIND, DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, MAKER_CD, CHO_YN, CHO_RANK: string): Integer;
var
   OraQuery1: TOraQuery;
   lsStep, lsTR_NO: string;
begin
   Result := 0;
   lsStep := '';
   OraQuery1 := TOraQuery.Create(Application);
   try
      try
         OraQuery1.Session := DM0.OraSession1;

         with OraQuery1 do
         begin
            lsTR_NO := 'A' + concatDept(DEPT_CD) + FormatDateTime('YYYYMMDD', date)
               + get_next_TR_NO('A', DEPT_CD, FormatDateTime('YYYYMMDD', date));
            SQL.Clear;
            lsStep := '선정제조회사 EZ중간서버 MIS_GEDRGCPT테이블에 반영';
            SQL.Add(' insert into MIS_GEDRGCPT                     ');
            SQL.Add('            ( TR_NO                           ');
            SQL.Add('             ,TR_KIND                         ');
            SQL.Add('             ,ASSET_CLS                       ');
            SQL.Add('             ,MTR_CD                          ');
            SQL.Add('             ,MTR_SUBCD                       ');
            SQL.Add('             ,MAKER_CD                        ');
            SQL.Add('             ,CHO_YN                          ');
            SQL.Add('             ,CHO_RANK                        ');
            SQL.Add('             )                                ');
            SQL.Add('       values(                                ');
            SQL.Add('                     ''' + lsTR_NO + '''  ');
            SQL.Add('             , rtrim(''' + TR_KIND + ''') ');
            SQL.Add('             , rtrim(''' + ASSET_CLS + ''') ');
            SQL.Add('             , rtrim(''' + MTR_CD + ''') ');
            SQL.Add('             , rtrim(''' + MTR_SUBCD + ''') ');
            SQL.Add('             , rtrim(''' + MAKER_CD + ''') ');
            SQL.Add('             , rtrim(''' + CHO_YN + ''') ');
            SQL.Add('             , ' + CHO_RANK);
            SQL.Add('             )                                ');

            ExecSQL;

         end;                                     (*end-with ADOQuery9 *)

      except
         on E: Exception do
         begin
            Result := 0;
            if lsStep <> '' then
               lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
         end;

      end;
      Result := 1;
   finally
      OraQuery1.Free;
   end;
end;

function ge1_ez_module_Gebr_Check
   (BUY_CLS: string; DEPT_CD: string;
   YR: string; SEQ: string; DTE: string): string;
var
   OraQuery1: TOraQuery;
begin
   Result := '0';
   OraQuery1 := TOraQuery.Create(Application);
   try
      OraQuery1.Session := DM0.OraSession1;

      with OraQuery1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT TR_NO, CT_HOSDOCNO ,                                   '
            + ' TO_CHAR(RETURN_DATE, ''YYYYMMDD'')||DEL_REASON  RESULT '
            + '   FROM MIS_CT_CANCEL A,                                '
            + '    (SELECT TR_NO,        '
            + '''' + BUY_CLS + concatDept(DEPT_CD) + YR + SEQ + ''''
            + '    NO '
            + '       FROM MIS_GEBRCMST                 '
            + '      WHERE BUY_CLS = ''' + BUY_CLS + ''''
            + '        AND DEPT_CD = ''' + DEPT_CD + ''''
            + '        AND YR =      ''' + YR + ''''
            + '        AND SEQ =     ''' + SEQ + ''''
            + '     ) B '
            + '   WHERE A.CT_HOSDOCNO(+) = B.NO ';
         //LogWrite(TraceValue, 'MtrSql', 'gemtcdit_i00 : qry_i10' + CRLF + SQLDebug(OraQuery1));
         Open;
         if Not (OraQuery1.Eof) then begin
           if FieldByName('TR_NO').AsString <> '' then
           begin
              if FieldByName('CT_HOSDOCNO').AsString <> '' then
                 Result := FieldByName('RESULT').AsString //전송, 반려(Y)
              else
                 Result := '1';                     //전송,반려(N)
           end
           else
              Result := '0';                        //미전송
         end;

         Close;
      end;
   finally
      OraQuery1.Free;
   end;
end;
end.

