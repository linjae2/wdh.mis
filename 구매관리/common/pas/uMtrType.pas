unit uMtrType;

interface

type
  PCodeMst = ^TCodeMst;
  TCodeMst = Record
    code, name: String;
  end;
  ACodeMst = Array of TCodeMst;

  PDEPTRec = ^TDEPTRec;
  TDEPTRec = Record
    code, name: String;
  end;
  ADeptList = Array of TDEPTRec;

  PMTRITEM = ^RMTRITEM;
  RMTRITEM = Record
    ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, ACCT_CD, MTR_FRCT_CLS, MTR_NM_KOR, AFTER_MTR_YN: String;
    SZ, UNT: String;
  end;
  AMTRLIST = Array of RMTRITEM;

  PMtrDetail = ^TMtrDetail;
  TMtrDetail = Record
    ITEM: RMTRITEM;
    MTR_NM_ENG1, MTR_NM_ENG2, ACCT_NM: String;
    DRUG_MGT_CLS, EDI_NO, INS_CLS: String;
    FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS: String;

    LST_CONT_DTE, LAST_CONT_EDTE: TDateTime;
    PRC_CONT_YN: String;
    VENDOR_CD, MAKER_CD: String;
    LST_PRC: Double;

    CASE_UNT, USE_UNT: String; CONV_QTY, USE_CONV_QTY: Integer;
    PROT_STCK, SOME_STCK: Double;
    INP_LIST_CD: String;  // 수입품 여부
    MGT_CLS: String;      // 물품분류
    CMT: String;
    DEL_YN: String;
  end;


  TASSETCLSRec = Record
    code, name: pChar;
  end;

const
  AssetCls_List: Array[0..3] of TDEPTRec =
    (
      (code: '1'; name: '재고자산')
    , (code: '2'; name: '유형자산')
    , (code: '3'; name: '부외자산')
    , (code: '4'; name: '직접비용')
    );

var
  MgtDepts: ADeptList;

    function Str2Date(const date: String; di: String = '-'): TDateTime;
    function AssetClsCodeIndexOf(const code: String): Integer;
    function DEPTIndexOf(const code: String): Integer;

implementation

uses
  SysUtils;

function Str2Date(const date: String; di: String = '-'): TDateTime;
var
  Year, Month, Day: Word;
// out Date: TDateTime): Boolean;
begin
  StringReplace(date, di, '', [rfReplaceAll]);
  Year  := StrToIntDef(Copy(date, 1, 4), 9999);
  Month := StrToIntDef(Copy(date, 5, 2), 12);
  Day   := StrToIntDef(Copy(date, 7, 2), 31);
  TryEncodeDate(Year, Month, Day, Result);
end;

function AssetClsCodeIndexOf(const code: String): Integer;
var
  idx: Integer;
begin
  Result := -1;
  for idx := Low(AssetCls_List) to High(AssetCls_List) do begin
    if (AssetCls_List[idx].code = code) then begin
      Result := idx; break;
    end;
  end;
end;

function DEPTIndexOf(const code: String): Integer;
var
  idx: Integer;
  p: PDEPTRec;
begin
  Result := -1;
  for idx := Low(MgtDepts) to High(MgtDepts) do begin
    if (MgtDepts[idx].code = code) then begin
      Result := idx;
      Break;
    end;
  end;
end;
end.
