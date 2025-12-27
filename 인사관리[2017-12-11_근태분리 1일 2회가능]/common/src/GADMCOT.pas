unit GADMCOT;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Db, DBClient, ADODB, QuickRpt, DBTables,IniFiles;

type
   TGADMCOS = class(TDataModule)
      DS: TDataSource;
      DS001: TDataSource;
      DS023: TDataSource;
      DS_jobtype: TDataSource;
      DS003: TDataSource;
      DS006: TDataSource;
      DS007: TDataSource;
      DS008: TDataSource;
      DS009: TDataSource;
      DS010: TDataSource;
      DS012: TDataSource;
      DS013: TDataSource;
      DS015: TDataSource;
      DS014: TDataSource;
      DS016: TDataSource;
      DS017: TDataSource;
      DS018: TDataSource;
      DS019: TDataSource;
      DS021: TDataSource;
      DS022: TDataSource;
      DS025: TDataSource;
      DS024: TDataSource;
      DS026: TDataSource;
      DS027: TDataSource;
      DS028: TDataSource;
      DS029: TDataSource;
      DS030: TDataSource;
      DS031: TDataSource;
      DS032: TDataSource;
      DS033: TDataSource;
      DS035: TDataSource;
      DS034: TDataSource;
      DS036: TDataSource;
      DS037: TDataSource;
      DS038: TDataSource;
      DS039: TDataSource;
      DS040: TDataSource;
      DS041: TDataSource;
      DS042: TDataSource;
      DS043: TDataSource;
      DScom: TDataSource;
      DS044: TDataSource;
      DS045: TDataSource;
      DSZIP: TDataSource;
      DS005: TDataSource;
      DS0507: TDataSource;
      DSNM: TDataSource;
      DS003r: TDataSource;
      DSga7code: TDataSource;
      DS099: TDataSource;
      DS_Sysdate: TDataSource;
      DS005Z: TDataSource;
      DS_dept: TDataSource;
      DS047: TDataSource;
      DS_edu: TDataSource;
      DS048: TDataSource;
      DS049: TDataSource;
      DS050: TDataSource;
      DS051: TDataSource;
      DS0011: TDataSource;
      CDSetcom: TADOQuery;
      CDSetcomCOMM_CD: TStringField;
      CDSetcomCOMM_NM: TStringField;
      CDSetcomMOFCOMM_CAP: TStringField;
      CDSetcomMOFCOMM_1: TStringField;
      CDSetcomMOFCOMM_2: TStringField;
      CDSetcomMOFCOMM_3: TStringField;
      CDSetcomMOFCOMM_4: TStringField;
      CDSetcomMOFCOMM_5: TStringField;
      CDSetcomMOFCOMM_6: TStringField;
      CDSetcomMOFCOMM_7: TStringField;
      CDSetcomMOFCOMM_8: TStringField;
      CDSetcomMOFCOMM_9: TStringField;
      CDSetcomMOFCOMM_10: TStringField;
      CDSetcomOUTCOMM_1: TStringField;
      CDSetcomOUTCOMM_2: TStringField;
      CDSetcomCOMMENTS: TStringField;
      CDSetcomMNGR: TStringField;
      ADOConn: TADOConnection;
      CDSet001: TADOQuery;
      CDSet001CCD: TStringField;
      CDSet001CODEGUBN: TStringField;
      CDSet001CODNAME: TStringField;
      CDSet001ETC: TStringField;
      CDSet005: TADOQuery;
      CDSet005CCD: TStringField;
      CDSet005CODEGUBN: TStringField;
      CDSet005CODNAME: TStringField;
      CDSet005ETC: TStringField;
      CDSet0507: TADOQuery;
      CDSet0507POSRK_CD: TStringField;
      CDSet0507NM: TStringField;
      CDSet007: TADOQuery;
      CDSet007CCD: TStringField;
      CDSet007CODEGUBN: TStringField;
      CDSet007CODNAME: TStringField;
      CDSet007ETC: TStringField;
      CDSet007YN: TStringField;
      CDSet007CODNM2: TStringField;
      CDSet008: TADOQuery;
      CDSet008CCD: TStringField;
      CDSet008CODEGUBN: TStringField;
      CDSet008CODNAME: TStringField;
      CDSet008ETC: TStringField;
      CDSet008YN: TStringField;
      CDSet008CODNM2: TStringField;
      CDSet: TADOQuery;
      CDSetCCD: TStringField;
      CDSetCODEGUBN: TStringField;
      CDSetCODNAME: TStringField;
      CDSetETC: TStringField;
      CDSetYN: TStringField;
      CDSetCODNM2: TStringField;
      CDSet003: TADOQuery;
      CDSet003CCD: TStringField;
      CDSet003CODEGUBN: TStringField;
      CDSet003CODNAME: TStringField;
      CDSet003ETC: TStringField;
      CDSet003YN: TStringField;
      CDSetga7code: TADOQuery;
      CDSetga7codeCODEGUBN: TStringField;
      CDSetga7codeCODNAME: TStringField;
      CDSetga7codeCLASS: TStringField;
      CDSetga7codeJOBID: TStringField;
      CDSet003r: TADOQuery;
      CDSet003rCLS_CD: TStringField;
      CDSet003rRSN_CD: TStringField;
      CDSet003rRSN_NM: TStringField;
      CDSet003rKYUNGJO_NM: TStringField;
      CDSet005Z: TADOQuery;
      CDSet005ZCCD: TStringField;
      CDSet005ZCODEGUBN: TStringField;
      CDSet005ZCODNAME: TStringField;
      CDSet005ZETC: TStringField;
      CDSet005ZYN: TStringField;
      CDSet023: TADOQuery;
      CDSetZIP: TADOQuery;
      CDSet_Sysdate: TADOQuery;
      CDSet_SysdateSYS_DATE: TStringField;
      CDSet_SysdateSYS_Y: TStringField;
      CDSet_SysdateSYS_M: TStringField;
      CDSet_SysdateSYS_D: TStringField;
      CDSetLogDept: TADOQuery;
      CDSetLogDeptNM: TStringField;
      CDSetLogDeptDEPT_CD: TStringField;
      CDSetLogDeptPWD: TStringField;
      CDSetLogDeptINSA_CLS: TStringField;
      CDSetLogDeptID: TStringField;
      CDSetLogDeptLu_DEPT_CD: TStringField;
      CDSet099: TADOQuery;
      CDSet099CCD: TStringField;
      CDSet099CODNAME: TStringField;
      CDSet_dept: TADOQuery;
      CDSet_deptCCD: TStringField;
      CDSet_deptCODNAME: TStringField;
      CDSet_deptYN: TStringField;
      CDSet_jobtype: TADOQuery;
      CDSet_jobtypeCCD: TStringField;
      CDSet_jobtypeCODEGUBN: TStringField;
      CDSet_jobtypeCODNAME: TStringField;
      CDSet_jobtypeETC: TStringField;
      CDSet_jobtypeYN: TStringField;
      CDSet006: TADOQuery;
      CDSet006CCD: TStringField;
      CDSet006CODEGUBN: TStringField;
      CDSet006CODNAME: TStringField;
      CDSet006ETC: TStringField;
      CDSet006YN: TStringField;
      CDSet009: TADOQuery;
      CDSet009CCD: TStringField;
      CDSet009CODEGUBN: TStringField;
      CDSet009CODNAME: TStringField;
      CDSet009ETC: TStringField;
      CDSet009YN: TStringField;
      CDSet010: TADOQuery;
      CDSet010CCD: TStringField;
      CDSet010CODEGUBN: TStringField;
      CDSet010CODNAME: TStringField;
      CDSet010ETC: TStringField;
      CDSet010YN: TStringField;
      CDSet011: TADOQuery;
      CDSet011CCD: TStringField;
      CDSet011CODEGUBN: TStringField;
      CDSet011CODNAME: TStringField;
      CDSet011ETC: TStringField;
      CDSet011YN: TStringField;
      CDSet012: TADOQuery;
      CDSet012CCD: TStringField;
      CDSet012CODEGUBN: TStringField;
      CDSet012CODNAME: TStringField;
      CDSet012ETC: TStringField;
      CDSet012YN: TStringField;
      CDSet013: TADOQuery;
      CDSet013CCD: TStringField;
      CDSet013CODEGUBN: TStringField;
      CDSet013CODNAME: TStringField;
      CDSet013ETC: TStringField;
      CDSet013YN: TStringField;
      CDSet014: TADOQuery;
      CDSet014CCD: TStringField;
      CDSet014CODEGUBN: TStringField;
      CDSet014CODNAME: TStringField;
      CDSet014ETC: TStringField;
      CDSet014YN: TStringField;
      CDSet015: TADOQuery;
      CDSet015CCD: TStringField;
      CDSet015CODEGUBN: TStringField;
      CDSet015CODNAME: TStringField;
      CDSet015ETC: TStringField;
      CDSet015YN: TStringField;
      CDSet016: TADOQuery;
      CDSet016CCD: TStringField;
      CDSet016CODEGUBN: TStringField;
      CDSet016CODNAME: TStringField;
      CDSet016ETC: TStringField;
      CDSet016YN: TStringField;
      CDSet017: TADOQuery;
      CDSet017CCD: TStringField;
      CDSet017CODEGUBN: TStringField;
      CDSet017CODNAME: TStringField;
      CDSet017ETC: TStringField;
      CDSet017YN: TStringField;
      CDSet018: TADOQuery;
      CDSet018CCD: TStringField;
      CDSet018CODEGUBN: TStringField;
      CDSet018CODNAME: TStringField;
      CDSet018ETC: TStringField;
      CDSet018YN: TStringField;
      CDSet019: TADOQuery;
      CDSet019CCD: TStringField;
      CDSet019CODEGUBN: TStringField;
      CDSet019CODNAME: TStringField;
      CDSet019ETC: TStringField;
      CDSet019YN: TStringField;
      CDSet021: TADOQuery;
      CDSet021CCD: TStringField;
      CDSet021CODEGUBN: TStringField;
      CDSet021CODNAME: TStringField;
      CDSet021ETC: TStringField;
      CDSet021YN: TStringField;
      CDSet022: TADOQuery;
      CDSet022CCD: TStringField;
      CDSet022CODEGUBN: TStringField;
      CDSet022CODNAME: TStringField;
      CDSet022ETC: TStringField;
      CDSet022YN: TStringField;
      CDSet024: TADOQuery;
      CDSet024CCD: TStringField;
      CDSet024CODEGUBN: TStringField;
      CDSet024CODNAME: TStringField;
      CDSet024ETC: TStringField;
      CDSet024YN: TStringField;
      CDSet025: TADOQuery;
      CDSet025CCD: TStringField;
      CDSet025CODEGUBN: TStringField;
      CDSet025CODNAME: TStringField;
      CDSet025ETC: TStringField;
      CDSet025YN: TStringField;
      CDSet026: TADOQuery;
      CDSet026CCD: TStringField;
      CDSet026CODEGUBN: TStringField;
      CDSet026CODNAME: TStringField;
      CDSet026ETC: TStringField;
      CDSet026YN: TStringField;
      CDSet027: TADOQuery;
      CDSet027CCD: TStringField;
      CDSet027CODEGUBN: TStringField;
      CDSet027CODNAME: TStringField;
      CDSet027ETC: TStringField;
      CDSet027YN: TStringField;
      CDSet028: TADOQuery;
      CDSet028CCD: TStringField;
      CDSet028CODEGUBN: TStringField;
      CDSet028CODNAME: TStringField;
      CDSet028ETC: TStringField;
      CDSet028YN: TStringField;
      CDSet029: TADOQuery;
      CDSet029CCD: TStringField;
      CDSet029CODEGUBN: TStringField;
      CDSet029CODNAME: TStringField;
      CDSet029ETC: TStringField;
      CDSet029YN: TStringField;
      CDSet030: TADOQuery;
      CDSet030CCD: TStringField;
      CDSet030CODEGUBN: TStringField;
      CDSet030CODNAME: TStringField;
      CDSet030ETC: TStringField;
      CDSet030YN: TStringField;
      CDSet031: TADOQuery;
      CDSet033: TADOQuery;
      CDSet031CCD: TStringField;
      CDSet031CODEGUBN: TStringField;
      CDSet031CODNAME: TStringField;
      CDSet031ETC: TStringField;
      CDSet031YN: TStringField;
      CDSet032: TADOQuery;
      CDSet032CCD: TStringField;
      CDSet032CODEGUBN: TStringField;
      CDSet032CODNAME: TStringField;
      CDSet032ETC: TStringField;
      CDSet032YN: TStringField;
      CDSet033CCD: TStringField;
      CDSet033CODEGUBN: TStringField;
      CDSet033CODNAME: TStringField;
      CDSet033ETC: TStringField;
      CDSet033YN: TStringField;
      CDSet034: TADOQuery;
      CDSet034CCD: TStringField;
      CDSet034CODEGUBN: TStringField;
      CDSet034CODNAME: TStringField;
      CDSet034ETC: TStringField;
      CDSet034YN: TStringField;
      CDSet036: TADOQuery;
      CDSet036CCD: TStringField;
      CDSet036CODEGUBN: TStringField;
      CDSet036CODNAME: TStringField;
      CDSet036ETC: TStringField;
      CDSet036YN: TStringField;
      CDSet037: TADOQuery;
      CDSet037CCD: TStringField;
      CDSet037CODEGUBN: TStringField;
      CDSet037CODNAME: TStringField;
      CDSet037ETC: TStringField;
      CDSet037YN: TStringField;
      CDSet035: TADOQuery;
      CDSet035CCD: TStringField;
      CDSet035CODEGUBN: TStringField;
      CDSet035CODNAME: TStringField;
      CDSet035ETC: TStringField;
      CDSet035YN: TStringField;
      CDSet038: TADOQuery;
      CDSet038CCD: TStringField;
      CDSet038CODEGUBN: TStringField;
      CDSet038CODNAME: TStringField;
      CDSet038ETC: TStringField;
      CDSet038YN: TStringField;
      CDSet039: TADOQuery;
      CDSet039CCD: TStringField;
      CDSet039CODEGUBN: TStringField;
      CDSet039CODNAME: TStringField;
      CDSet039ETC: TStringField;
      CDSet039YN: TStringField;
      CDSet040: TADOQuery;
      CDSet040CCD: TStringField;
      CDSet040CODEGUBN: TStringField;
      CDSet040CODNAME: TStringField;
      CDSet040ETC: TStringField;
      CDSet040YN: TStringField;
      CDSet_edu: TADOQuery;
      CDSet_eduEDU_CRSE_CD: TStringField;
      CDSet_eduEDU_CRSE_NM: TStringField;
      CDSetNM: TADOQuery;
      CDSetNMID: TStringField;
      CDSetNMNM: TStringField;
      CDSet041: TADOQuery;
      CDSet043: TADOQuery;
      CDSet044: TADOQuery;
      CDSet045: TADOQuery;
      CDSet047: TADOQuery;
      CDSet048: TADOQuery;
      CDSet049: TADOQuery;
      CDSet050: TADOQuery;
      CDSet042: TADOQuery;
      CDSet041CCD: TStringField;
      CDSet041CODEGUBN: TStringField;
      CDSet041CODNAME: TStringField;
      CDSet041ETC: TStringField;
      CDSet041SORT: TIntegerField;
      CDSet041YN: TStringField;
      CDSet042CCD: TStringField;
      CDSet042CODEGUBN: TStringField;
      CDSet042CODNAME: TStringField;
      CDSet042ETC: TStringField;
      CDSet042YN: TStringField;
      CDSet043CCD: TStringField;
      CDSet043CODEGUBN: TStringField;
      CDSet043CODNAME: TStringField;
      CDSet043ETC: TStringField;
      CDSet043YN: TStringField;
      CDSet044CCD: TStringField;
      CDSet044CODEGUBN: TStringField;
      CDSet044CODNAME: TStringField;
      CDSet044ETC: TStringField;
      CDSet044YN: TStringField;
      CDSet045CCD: TStringField;
      CDSet045CODEGUBN: TStringField;
      CDSet045CODNAME: TStringField;
      CDSet045ETC: TStringField;
      CDSet045YN: TStringField;
      CDSet047CCD: TStringField;
      CDSet047CODEGUBN: TStringField;
      CDSet047CODNAME: TStringField;
      CDSet047ETC: TStringField;
      CDSet047YN: TStringField;
      CDSet048CCD: TStringField;
      CDSet048CODEGUBN: TStringField;
      CDSet048CODNAME: TStringField;
      CDSet048ETC: TStringField;
      CDSet048YN: TStringField;
      CDSet050CCD: TStringField;
      CDSet050CODEGUBN: TStringField;
      CDSet050CODNAME: TStringField;
      CDSet050ETC: TStringField;
      CDSet050YN: TStringField;
      CDSet051: TADOQuery;
      CDSet051CCD: TStringField;
      CDSet051CODEGUBN: TStringField;
      CDSet051CODNAME: TStringField;
      CDSet051ETC: TStringField;
      CDSet051YN: TStringField;
      CDSet007SORT: TBCDField;
      CDSet003SORT: TBCDField;
      CDSet008SORT: TFloatField;
      CDSet003rMONY: TBCDField;
      CDSet042SORT: TBCDField;
      CDSet043SORT: TBCDField;
      CDSet044CODNM2: TStringField;
      CDSet044SORT: TBCDField;
      CDSet043CODNM2: TStringField;
      CDSet042CODNM2: TStringField;
      CDSet045SORT: TBCDField;
      CDSet045CODNM2: TStringField;
      CDSet047SORT: TBCDField;
      CDSet047CODNM2: TStringField;
      CDSet048SORT: TBCDField;
      CDSet048CODNM2: TStringField;
      CDSet050SORT: TBCDField;
      CDSet050CODNM2: TStringField;
      CDSet051SORT: TBCDField;
      CDSet051CODNM2: TStringField;
      CDSet040SORT: TBCDField;
      CDSet040CODNM2: TStringField;
      CDSet039SORT: TBCDField;
      CDSet039CODNM2: TStringField;
      CDSet038SORT: TBCDField;
      CDSet037SORT: TBCDField;
      CDSet037CODNM2: TStringField;
      CDSet036SORT: TBCDField;
      CDSet036CODNM2: TStringField;
      CDSet035SORT: TBCDField;
      CDSet035CODNM2: TStringField;
      CDSet034SORT: TBCDField;
      CDSet034CODNM2: TStringField;
      CDSet033SORT: TBCDField;
      CDSet033CODNM2: TStringField;
      CDSet032SORT: TBCDField;
      CDSet032CODNM2: TStringField;
      CDSet031SORT: TBCDField;
      CDSet031CODNM2: TStringField;
      CDSet030SORT: TBCDField;
      CDSet030CODNM2: TStringField;
      CDSet029SORT: TBCDField;
      CDSet029CODNM2: TStringField;
      CDSet028SORT: TBCDField;
      CDSet028CODNM2: TStringField;
      CDSet027SORT: TBCDField;
      CDSet027CODNM2: TStringField;
      CDSet026SORT: TBCDField;
      CDSet026CODNM2: TStringField;
      CDSet025SORT: TBCDField;
      CDSet025CODNM2: TStringField;
      CDSet024SORT: TBCDField;
      CDSet024CODNM2: TStringField;
      CDSet022SORT: TBCDField;
      CDSet022CODNM2: TStringField;
      CDSet021SORT: TBCDField;
      CDSet021CODNM2: TStringField;
      CDSet019SORT: TBCDField;
      CDSet019CODNM2: TStringField;
      CDSet018SORT: TBCDField;
      CDSet018CODNM2: TStringField;
      CDSet017SORT: TBCDField;
      CDSet017CODNM2: TStringField;
      CDSet016SORT: TBCDField;
      CDSet016CODNM2: TStringField;
      CDSet015SORT: TBCDField;
      CDSet015CODNM2: TStringField;
      CDSet014SORT: TBCDField;
      CDSet014CODNM2: TStringField;
      CDSet013SORT: TBCDField;
      CDSet013CODNM2: TStringField;
      CDSet012SORT: TBCDField;
      CDSet012CODNM2: TStringField;
      CDSet011SORT: TBCDField;
      CDSet011CODNM2: TStringField;
      CDSet010SORT: TFloatField;
      CDSet010CODNM2: TStringField;
      CDSet009SORT: TFloatField;
      CDSet009CODNM2: TStringField;
      CDSet006SORT: TBCDField;
      CDSet006CODNM2: TStringField;
      CDSet_jobtypeCODNM2: TStringField;
      CDSet_jobtypeSORT: TBCDField;
      CDSetSORT: TBCDField;
      CDSet003CODNM2: TStringField;
      CDSet023CCD: TStringField;
      CDSet023CODEGUBN: TStringField;
      CDSet023CODNAME: TStringField;
      CDSet023ETC: TStringField;
      CDSet023SORT: TBCDField;
      CDSet023YN: TStringField;
      CDSet005ZSORT: TBCDField;
      CDSet001SORT: TBCDField;
      CDSet001YN: TStringField;
      CDSet007Z: TADOQuery;
      StringField11: TStringField;
      StringField12: TStringField;
      StringField13: TStringField;
      StringField14: TStringField;
      IntegerField3: TIntegerField;
      StringField15: TStringField;
      DS007Z: TDataSource;
      CDSet055: TADOQuery;
      DS055: TDataSource;
      CDSet055CCD: TStringField;
      CDSet055CODEGUBN: TStringField;
      CDSet055CODNAME: TStringField;
      CDSet055ETC: TStringField;
      CDSet055SORT: TBCDField;
      CDSet055YN: TStringField;
      CDSet054: TADOQuery;
      DS054: TDataSource;
      CDSet054CCD: TStringField;
      CDSet054CODEGUBN: TStringField;
      CDSet054CODNAME: TStringField;
      CDSet054ETC: TStringField;
      CDSet054SORT: TBCDField;
      CDSet054YN: TStringField;
      CDSet049CCD: TStringField;
      CDSet049CODNAME: TStringField;
      CDSet049CDNM: TStringField;
      CDSet098: TADOQuery;
      DataSource098: TDataSource;
      Lockup_Query: TADOQuery;
      Lockup_QueryID: TStringField;
      Lockup_QueryNM: TStringField;
      Lockup_QuerySSN: TStringField;
      Lockup_QueryENG_NM: TStringField;
      Lockup_QueryHANMUN_NM: TStringField;
      Lockup_QueryJOBTYPE_CD: TStringField;
      Lockup_QueryJOBTYPE_NAME: TStringField;
      Lockup_QueryPOSRK_CD: TStringField;
      Lockup_QueryPOSRK_NAME: TStringField;
      Lockup_QueryDEPT_CD: TStringField;
      Lockup_QueryDEPT_NAME: TStringField;
      Lockup_QueryCOST_UNT_CD: TStringField;
      Lockup_QueryCOST_UNT_NAME: TStringField;
      Lockup_QueryZIPCODE: TStringField;
      Lockup_QueryZIPNAME: TStringField;
      CDSet_Comm: TADOQuery;
      CDSet_CommID: TStringField;
      CDSet_CommJOBTYPE_CD: TStringField;
      CDSet_CommNM: TStringField;
      CDSet_CommENG_NM: TStringField;
      CDSet_CommSSN: TStringField;
      CDSet_CommJOBTYPE1_CD: TStringField;
      CDSet_CommPOSRK_CD: TStringField;
      CDSet_CommNEW_PYSTEP: TStringField;
      CDSet_CommOLD_PYSTEP: TStringField;
      CDSet_CommCU_DUTY_CD: TStringField;
      CDSet_CommCOST_UNT_CD: TStringField;
      CDSet_CommIN_HOSPI_DT: TStringField;
      CDSet_CommSPSE: TStringField;
      CDSet_CommDTAX_SPRT: TIntegerField;
      CDSet_CommSPRT: TIntegerField;
      CDSet_CommROLD_SPRT: TIntegerField;
      CDSet_CommCRIPPLE: TIntegerField;
      CDSet_CommF_HUSEH: TStringField;
      CDSet_CommNO_HOUSE: TStringField;
      CDSet_CommDINCME_D: TStringField;
      CDSet_CommPY_BNK_CD1: TStringField;
      CDSet_CommPY_BOOK_1: TStringField;
      CDSet_CommADDR_ZIP: TStringField;
      CDSet_CommADDR2: TStringField;
      CDSet_CommADDR: TStringField;
      CDSet_CommRET_DT: TStringField;
      CDSet_CommLu_CostUntNm: TStringField;
      CDSet_CommLu_JikGub: TStringField;
      CDSet_CommLu_JikJong: TStringField;
      DS_Comm: TDataSource;
      CDSet_Lg_Job: TADOQuery;
      DS_Lg_Job: TDataSource;
      CDSet_Bank1: TADOQuery;
      DS_Bank1: TDataSource;
      CDSet_Cost_Unt_cd: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      DS_Cost_Unt_cd: TDataSource;
      Lockup_QueryADDR: TStringField;
      Lockup_QueryADDR_ZIP: TStringField;
      Lockup_QueryINTEL: TStringField;
      Lockup_QueryPAGER_NO: TStringField;
      Lockup_QueryHPHONE_NO: TStringField;
      Lockup_QueryADDR2: TStringField;
      Lockup_QueryEMAIL_ADDR: TStringField;
      Lockup_QueryPWD: TStringField;
    CDSet_Kjo: TADOQuery;
    DS_Kjo: TDataSource;
    ADOQuery1: TADOQuery;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    StringField9: TStringField;
    StringField10: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    StringField19: TStringField;
    StringField20: TStringField;
    StringField21: TStringField;
    StringField22: TStringField;
    StringField23: TStringField;
    CDSet_CommDEPT_CD: TStringField;
    CDSet0055: TADOQuery;
    StringField24: TStringField;
    StringField25: TStringField;
    StringField26: TStringField;
    StringField27: TStringField;
    CDSet0033: TADOQuery;
    StringField28: TStringField;
    StringField29: TStringField;
    StringField30: TStringField;
    StringField31: TStringField;
    BCDField1: TBCDField;
    StringField32: TStringField;
    StringField33: TStringField;
    DS0033: TDataSource;
    DB: TDatabase;
    Query: TQuery;
    ADOQueryCON: TADOQuery;
      procedure CDSetAfterOpen(DataSet: TDataSet);
      procedure GADMCOSCreate(Sender: TObject);
    procedure QRYAfterOpen(DataSet: TDataSet);
   private
    { Private declarations }
    procedure BDE_Connect(i_db_name: string);
    function GetDataBaseName: String;
    function GetADODatabaseName: string;
    function GetCurrentDateTime: TDateTime;
    function BDEInstalled(): Boolean;

   public
    { Public declarations }
      ADONAme: string;
      DBName: String;
      pub_ErrMsg: string;

      //g_db_name: string;
      procedure CDSet_Comm_Open_Procedure(ID: string);
   end;

var
   GADMCOS: TGADMCOS;
   s_UserId, s_PassWord, s_PassWrdInsa, s_UserDept, s_Insa_Cls, s_UserNm, s_UserDeptNm, s_SqlString: string;

var
  IsTerminate: Boolean = False;

implementation

uses  BDE, WinSock, GA0000T, mUtils, uDM;

resourcestring
  rs_ERROR_CONNECTION = '다음에서 오류가 발생하여 접속이 실패하였습니다.'#13#13'[ %s ]';
  rs_ERROR_CAPTION = '오류';


function GetIPAddress: string;
var
  HostName: PChar;
  pHostEnt_: PHostEnt;
  wVersionRequested: WORD;
  wsaData: TWSADATA;
  szAddr: string;
begin
  Result := '';
  wVersionRequested := MAKEWORD( 2, 2 );
  HostName := nil;
  if WSAStartup( wVersionRequested, wsaData) <> 0 then exit;
  // HostName을 얻어오기위해 반드시 수행해야함.
  try
    HostName := AllocMem( 255 );
    if Winsock.gethostname( Hostname, 255 ) <> 0 then exit;
    pHostEnt_ := Winsock.gethostbyname( HostName );
    if pHostEnt_ = nil then exit;
    szAddr := IntToStr( Ord( ( pHostEnt_^.h_addr_list^ )^ ) ) + '.';
    szAddr := szAddr + IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 1 )^ ) ) + '.';
    szAddr := szAddr + IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 2 )^ ) ) + '.';
    szAddr := szAddr + IntToStr( Ord( ( pHostEnt_^.h_addr_list^ + 3 )^ ) );
    Result := szAddr;
  finally
    if HostName <> nil then FreeMem( HostName );
  end;
end;

{$R *.DFM}

procedure TGADMCOS.CDSetAfterOpen(DataSet: TDataSet);
begin
{//------------------------------------------------------------------------------
   CDSet003.Filter := 'CODEGUBN = ''003''';   // 근태구분

   CDSet_jobtype.Filter := 'CODEGUBN = ''005''';   // 직종

   CDSet006.Filter := 'CODEGUBN = ''006''';   // 채용분야

   CDSet007.Filter := 'CODEGUBN = ''007''';   // 직급

   CDSet008.Filter := 'CODEGUBN = ''008''';   // 직책

   CDSet009.Filter := 'CODEGUBN = ''009''';   // 직무

   CDSet010.Filter := 'CODEGUBN = ''010''';   // 발령구분

   CDSet011.Filter := 'CODEGUBN = ''011''';   // 부문소속

   CDSet012.Filter := 'CODEGUBN = ''012''';   // 가족관계

   CDSet013.Filter := 'CODEGUBN = ''013''';   // 군별

   CDSet014.Filter := 'CODEGUBN = ''014''';   // 병과주특기

   CDSet015.Filter := 'CODEGUBN = ''015''';   // 계급

   CDSet016.Filter := 'CODEGUBN = ''016''';   // 제대구분

   CDSet017.Filter := 'CODEGUBN = ''017''';   // 역종

   CDSet018.Filter := 'CODEGUBN = ''018''';   // 병역미필사유

   CDSet019.Filter := 'CODEGUBN = ''019''';   // 휴직사유

   CDSet021.Filter := 'CODEGUBN = ''021''';   // 학력구분

   CDSet022.Filter := 'CODEGUBN = ''022''';   // 학위구분

   CDSet024.Filter := 'CODEGUBN = ''024''';   // 자격면허

   CDSet025.Filter := 'CODEGUBN = ''025''';   // 외국어

   CDSet026.Filter := 'CODEGUBN = ''026''';   // 시험과목

   CDSet027.Filter := 'CODEGUBN = ''027''';   // 종교

   CDSet028.Filter := 'CODEGUBN = ''028''';   // 취미

   CDSet029.Filter := 'CODEGUBN = ''029''';   // 직업

   CDSet031.Filter := 'CODEGUBN = ''031''';   // 위원회직위

   CDSet032.Filter := 'CODEGUBN = ''032''';   // 수여기관

   CDSet033.Filter := 'CODEGUBN = ''033''';   // 징계명

   CDSet034.Filter := 'CODEGUBN = ''034''';   // 자격면허

   CDSet035.Filter := 'CODEGUBN = ''035''';   // 민방위동원인력용직종

   CDSet036.Filter := 'CODEGUBN = ''036''';   // 민방위부대편성

   CDSet037.Filter := 'CODEGUBN = ''037''';   // 교육구분

   CDSet038.Filter := 'CODEGUBN = ''038''';   // 연수종류

   CDSet039.Filter := 'CODEGUBN = ''039''';   // 경비부담

   CDSet040.Filter := 'CODEGUBN = ''040''';   // 원적

   CDSet041.Filter := 'CODEGUBN = ''041''';   // 파견지명

   CDSet042.Filter := 'CODEGUBN = ''042''';   // 보훈대상자등급

   CDSet043.Filter := 'CODEGUBN = ''043''';   // 장애대상자등급

   CDSet044.Filter := 'CODEGUBN = ''044''';   // 상훈

   CDSet045.Filter := 'CODEGUBN = ''045''';   // 장애유형

   CDSet047.Filter := 'CODEGUBN = ''047''';   // 국외여행목적

   CDSet048.Filter := 'CODEGUBN = ''048''';   // 과구분

   CDSet049.Filter := 'CODEGUBN = ''049''';   // 인턴배치과구분

   CDSet050.Filter := 'CODEGUBN = ''050''';   // 수련과목구분

   CDSet051.Filter := 'CODEGUBN = ''051''';   // 인력자원동원구분
-----------------------------------------------------------------------------//}

end;

procedure TGADMCOS.GADMCOSCreate(Sender: TObject);
var
  db_name: String;
begin


  DBName := 'NOTCONNECTED';

  //db_name := DataBaseString_Returnn_Value;
  db_name := 'jmis';

  if (BDEInstalled()) then begin
    BDE_Connect(db_name);
    //Application.Terminate();
    //Exit;
  end;

  try
    ADOConn.Connected := False;
    ADOConn.ConnectionString := '';
    ADOConn.DefaultDatabase := db_name;

    ADOConn.ConnectionString := DataBaseString_Returnn_Value2(servername); //dev or snudh

     ADOConn.LoginPrompt := False;
     ADOConn.Connected := True;

   except
      on E: Exception do begin
         pub_ErrMsg := E.Message;
         ShowMessage('데이타 베이스 접속 에러...' + #13 + #13 + '프로그램 관리자에게 연락하시기 바랍니다.');
         Application.Terminate;
      end;
   end;

   ADOName := GetADODatabaseName;

  CDSetLogDept.Active := False; // 공통부서
  CDSetLogDept.Parameters.ParamByName('IN_ID').Value := s_Userid;
  CDSetLogDept.Active := True;
  s_UserDept := CDSetLogDept.FieldByName('DEPT_CD').AsString;
  s_PassWrdInsa := CDSetLogDept.FieldByName('PWD').AsString;
  s_Insa_Cls := CDSetLogDept.FieldByName('INSA_CLS').AsString;
  s_UserNm := CDSetLogDept.FieldByName('NM').AsString;
  s_UserDeptNm := CDSetLogDept.FieldByName('Lu_DEPT_CD').AsString;


  CDSet_Sysdate.Active := False;
  CDSet_Sysdate.Active := True;

  CDSet.Active := False; // 인사공통코드
  CDSet.Active := True;

  CDSet099.Active := False; //공통부서 (인사 사용중인것만 가져온다)
  CDSet099.Active := True;

  CDSet_dept.Active := False; //공통부서 (전부 join 할때 사용 해야한다)
  CDSet_dept.Active := True;

  CDSet005.Active := False; // 직원직종
  CDSet005.Active := True;

  CDSet0507.Active := False; // 직종직급
  CDSet0507.Active := True;
end;

procedure TGADMCOS.CDSet_Comm_Open_Procedure(ID: string);
begin
   with GADMCOS.CDSet_Comm do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                                               ');
      Sql.Add(' 		/*개인번호        */	A.ID		ID,                ');
      Sql.Add(' 		/*직종코드        */	A.JOBTYPE_CD	JOBTYPE_CD,  ');
      Sql.Add(' 		/*성명            */	B.NM		NM,                ');
      Sql.Add(' 		/*성명(영문)      */	B.ENG_NM	ENG_NM,          ');
      Sql.Add(' 		/*주민등록번호    */	B.SSN		SSN,               ');
      Sql.Add(' 		/*직종구분        */	A.JOBTYPE1_CD	JOBTYPE1_CD, ');
      Sql.Add(' 		/*직급코드        */	A.POSRK_CD	POSRK_CD,      ');
      Sql.Add(' 		/*최신호봉        */	A.NEW_PYSTEP	NEW_PYSTEP,  ');
      Sql.Add(' 		/*구호봉          */	A.OLD_PYSTEP	OLD_PYSTEP,  ');
      Sql.Add(' 		/*현재직책코드    */	A.CU_DUTY_CD	CU_DUTY_CD,  ');
      Sql.Add(' 		/*책임회계단위코드*/	B.DEPT_CD	    DEPT_CD,     ');
      Sql.Add(' 		/*책임회계단위코드*/	A.COST_UNT_CD	COST_UNT_CD, ');
      Sql.Add(' 		/*입사일자        */	A.IN_HOSPI_DT	IN_HOSPI_DT, ');
      Sql.Add(' 		/*퇴직일자        */	A.RET_DT	RET_DT,          ');
      Sql.Add(' 		/*배우자          */	A.SPSE		SPSE,            ');
      Sql.Add(' 	  /*세공제부양가족  */	A.DTAX_SPRT	DTAX_SPRT,     ');
      Sql.Add(' 	  /*부양가족        */	A.SPRT		SPRT,            ');
      Sql.Add(' 	  /*경로부양        */	A.ROLD_SPRT	ROLD_SPRT,     ');
      Sql.Add(' 	  /*장애자          */	A.CRIPPLE	CRIPPLE,         ');
      Sql.Add(' 		/*여자세대주      */	A.F_HUSEH	F_HUSEH,         ');
      Sql.Add(' 		/*무주택          */	A.NO_HOUSE	NO_HOUSE,      ');
      Sql.Add(' 		/*맞벌이          */	A.DINCME_D	DINCME_D,      ');
      Sql.Add(' 		/*은행코드1       */	A.PY_BNK_CD1	PY_BNK_CD1,  ');
      Sql.Add(' 		/*통장번호1       */	A.PY_BOOK_1	PY_BOOK_1,     ');
      Sql.Add(' 		/*우편번호        */	B.ADDR_ZIP	ADDR_ZIP,      ');
      Sql.Add(' 		/*주소(시구동)    */	C.ZIPNM		ADDR2,           ');
      Sql.Add(' 		/*주소(번지)      */	B.ADDR		ADDR             ');
      Sql.Add('  FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C             ');
      Sql.Add(' WHERE A.ID       = ' + '''' + Trim(ID) + '''     ');
      Sql.Add('   AND A.ID       *= B.ID      ');
      Sql.Add('   AND B.ADDR_ZIP *= C.ZIPCODE ');
      Open;
   end;
end;

procedure TGADMCOS.QRYAfterOpen(DataSet: TDataSet);
begin
     TQuery(DataSet).FetchAll;
end;


procedure TGADMCOS.BDE_Connect(i_db_name: string);
  // IP에서 첫번째 자리를 삭제한다. ex) 172.16.95.70 -> 16.95.70
  function IPConvert(const IPAddress: string): string;
  begin
       if Trim(IPAddress) = '' then
          raise Exception.Create('IP ADDRESS가 지정되지 않았습니다.');

       Result := IPAddress;

       while Length(Result) > 0 do begin
             if Result[1] = '.' then begin
                Delete(Result, 1, 1);
                Break;
             end
             else
                 Delete(Result, 1, 1);
       end;
    
       if Trim(Result) = '' then
          raise Exception.Create('IP ADDRESS가 정상적이지 않습니다.');
  end;
var
  FilePath: String;
  SIniFile: TIniFile;
  SDataBaseName: string;
begin
  DB.Close();
  DB.Params.Clear();

  DB.Params := DM.sybdb.Params;

    try
      DB.Open();

      query.DatabaseName := DB.DatabaseName;
      self.DBName := GetDataBaseName();
      //2017.10.18 -start test로 붙일때
       SIniFile := TIniFile.Create ('..\cfg\SNUDH.INI');
       with SIniFile do
       begin
       SDataBaseName := ReadString('CONNECT', 'DATABASE', 'jmis');
       SDataBaseName := LowerCase(SDataBaseName);
       end;
      if  (GetUserIP ='192.168.2.204') and (SDataBaseName ='jmis1') then    self.DBName :='DEV';
      //2017.10.18 -end test로 붙일때


    except
      on E: Exception do begin
        Application.MessageBox(PChar(Format(rs_ERROR_CONNECTION, [E.Message])), PChar(rs_ERROR_CAPTION), MB_OK + MB_ICONERROR);
        //IsTerminate := True;
        if (DB.Connected) then DB.Close;
        DBName := 'NOTCONNECTED';
      end;
    end;
end;

function TGADMCOS.GetDataBaseName(): String;
const
  qry_00: String = 'SELECT @@SERVERNAME';
begin
  Result := '';
  if query.Active then query.Close;
  query.SQL.Text := qry_00;
  try
    query.Open();
    Result := query.Fields[0].AsString;
  finally
    query.Close();
  end;
end;

function TGADMCOS.GetCurrentDateTime: TDateTime;
const
  qry_00: String = 'SELECT GetDate()';
begin
  Result := 0;
  if query.Active then query.Close;
  query.SQL.Text := qry_00;
  try
    query.Open();
    Result := query.Fields[0].AsDateTime;
  finally
    query.Close();
  end;
end;


function TGADMCOS.BDEInstalled: Boolean;
begin
  Result := (dbiInit(nil) = 0);
end;


function TGADMCOS.GetADODatabaseName: string;
begin
  //
  with ADOQueryCon do begin
    Active := False;
    SQL.Clear;
    SQL.Add('select @@servername');
    Active := True;
    try
       if ADOQueryCon.RecordCount <= 0 then begin
         result := '';
         Exit;
       end
       else
           result := ADOQueryCon.Fields[0].AsString;
    finally
           Active := False;
    end;
    
  end;
end;

end.

