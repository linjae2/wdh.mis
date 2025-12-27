//--------------------------------------------------------------------------------//
//  Form Id     : GEDBT1
//  Description :  구매재고 공통 모듈
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 3, 14
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit DBT1;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     Dialogs,
     Db,
     ActnList,
     ADODB;

type
     TDM1 = class (TDataModule)
          CDPrc: TADOQuery;
          CDSet_IdDept: TADOQuery;
          CDSet_VndrCdNm: TADOQuery;
          CDSet_MakerNmQry: TADOQuery;
          CDSet_MgtQry: TADOQuery;
          CDSet_onlyMgtDept: TADOQuery;
          CDSet_ACCT_CD: TADOQuery;
          CDSet_MGT_Dept: TADOQuery;
          CDSet_Vendor: TADOQuery;
          CDSet_Dept: TADOQuery;
          CDSet_Maker: TADOQuery;
          CDSet_CdQry: TADOQuery;
          CDSet_CdNmQry: TADOQuery;
          CDSet_IDNM: TADOQuery;
          CDSet_Eqal: TADOQuery;
          CDSet_Maker_Nm: TADOQuery;
          CDSet_2402: TADOQuery;
          CDSet_2402_1: TADOQuery;
          CDSet_FrctCls: TADOQuery;
          CDSet_FrcClsNm: TADOQuery;
          CDSet_VendorNm: TADOQuery;
          CDSet4619: TADOQuery;
          DS_onlyMgtDept: TDataSource;
          DS_ACCT_CD: TDataSource;
          DS_MGT_Dept: TDataSource;
          DS_Vendor: TDataSource;
          DS_Dept: TDataSource;
          DS_CdQry: TDataSource;
          DS_CdNmQry: TDataSource;
          DS_IDNM: TDataSource;
          DS164: TDataSource;
          DS_Maker: TDataSource;
          DS_Maker_Nm: TDataSource;
          DS_Eqal: TDataSource;
          DS_VendorNm: TDataSource;
          CDSet_Back: TADOQuery;
          CDS164: TADOQuery;
          CDSet_BackCLS: TStringField;
          CDSet_BackMGT_DEPT: TStringField;
          CDSet_BackYR: TStringField;
          CDSet_BackSEQ: TIntegerField;
          CDSet_BackLINE_NO: TIntegerField;
          CDSet_BackASSET_CLS: TStringField;
          CDSet_BackMTR_CD: TStringField;
          CDSet_BackMTR_SUBCD: TStringField;
          CDSet_BackQTY: TBCDField;
          CDSet_BackDTE: TStringField;
          CDSet_BackUSE_DEPT: TStringField;
          CDSet_BackUSE_DEPT_NM: TStringField;
          CDSet_BackMTR_NM_KOR: TStringField;
          CDSet_BackMTR_NM_ENG2: TStringField;
          CDSet_BackFRM_CLS: TStringField;
          CDSet_BackDRUG_CLS: TStringField;
          CDSet_BackSZ: TStringField;
          CDSet_BackUNT: TStringField;
          CDSet_BackACCT_CD: TStringField;
          CDSet_BackCURR_QTY: TBCDField;
          CDSet_BackBACK_RSN: TStringField;
          CDSet_BackCaNo: TStringField;
          CDSet_BackLuDeptNm: TStringField;
          CDSet_BackLuBackNm: TStringField;
          CDSet_onlyMgtDept2: TADOQuery;
          DS_onlyMgtDept2: TDataSource;
          DS_ACCT_CD2: TDataSource;
          CDSet_ACCT_CD2: TADOQuery;
          CDSet_UseDept: TADOQuery;
          DS_UseDept: TDataSource;
          procedure CDSet_2402CalcFields (DataSet: TDataSet);
          procedure CDSet4619CalcFields (DataSet: TDataSet);
          procedure CDSet_BackCalcFields (DataSet: TDataSet);

     private
          { Private declarations }
     public

          { Public declarations }
     end;

var
     DM1: TDM1;

     bView: Boolean;
     nRecNum: Integer;
     sAcct_cd, s_UserId, s_DeptCD, s_WDeptCD
   , s_PassWord, sMtrNm,
          sSZ, s_DeptNm, s_WkGrd, s_RIS: string;
     mDEPT: Boolean;

implementation

uses DBT0,
     GeFunc;

{$R *.DFM}

procedure TDM1.CDSet_2402CalcFields (DataSet: TDataSet);
begin
     with DataSet do
     begin
          if FieldByName ('C_INS_CLS').AsString = 'Y' then
               FieldByName ('CaInsClsNm').AsString := '보험'
          else if FieldByName ('C_INS_CLS').AsString = 'N' then
               FieldByName ('CaInsClsNm').AsString := '비보험';

          if FieldByName ('C_INP_LIST_CD').AsString = 'Y' then
               FieldByName ('CaInpListCdNm').AsString := '국외'
          else if FieldByName ('C_INP_LIST_CD').AsString = 'N' then
               FieldByName ('CaInpListCdNm').AsString := '국내';
     end;
end;

procedure TDM1.CDSet4619CalcFields (DataSet: TDataSet);
begin
     with DataSet do
     begin
          if (RecNo = 1) or (sMtrNm <> FieldByName ('MTR_NM_ENG2').Value) then
          begin
               sMtrNm := FieldByName ('MTR_NM_ENG2').AsString;
               FieldByName ('CaMtrNm').Value := FieldByName ('MTR_NM_ENG2').Value;
               {      if(sSz <> FieldByName('SZ').AsString) then
                     begin
                       sSz   := FieldByName('SZ').AsString;
                       FieldByName('CaSZ').Value := FieldByName('SZ').Value;
                     end;
                   }
          end;
     end;
end;

procedure TDM1.CDSet_BackCalcFields (DataSet: TDataSet);
begin
     with DataSet do
     begin
          FieldByName ('CaNo').Value := FieldByName ('CLS').AsString + '-'
               + FieldByName ('MGT_DEPT').AsString + '-'
               + FieldByName ('YR').AsString + '-'
               + FieldByName ('SEQ').AsString;

     end;
end;

end.
