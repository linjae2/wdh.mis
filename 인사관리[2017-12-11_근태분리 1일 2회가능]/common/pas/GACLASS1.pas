////////////////////////////////////////////////////////////////////////////////
//  프로그램 설명 : 코드관리, 신상기록관리, 발령관리, 근무상황관리,           //
//                  정원관리, 기타  [인사]                                    //
//  작성일자      : 2004년 03월                                               //
//  변경일자      : 2004년 03월                                               //
//  FUNCTION 설명 : TABLE-ID_S SINGLE SELECT                                  //
//                           L MULTY  SELECT                                  //
//                           I TABLE  INSERT                                  //
//                           U TABLE  UPDATE                                  //
//                           D TABLE  DELETE                                  //
////////////////////////////////////////////////////////////////////////////////
unit GACLASS1;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Buttons, Grids,    ExtCtrls, StdCtrls,ComCtrls, DB, Variants;

type

    HCCCODEST = Class            { 공통코드 }
        sYN          ,           // varchar(20),
        sETC         ,           // varchar(20),
        sCODNAME     ,           // varchar(20),
        sCODEGUBN    ,           // varchar(20),
        sCCD         ,           // varchar(20),
        sSORT        ,           // numeric(18, 0),
        sCODNM2      : Variant;  // varchar(20)


    end;


    HCCCODELT = Class            { 공통코드구분 }
        sJOBID       ,           // varchar(20),
        sCLASS       ,           // varchar(20),
        sCODNAME     ,           // varchar(20),
        sCODEGUBN    : Variant;  // varchar(20)

    end;

    HGAJOBPOT = Class            { 직종직급코드 }
        sJOBTYPE_CD  ,           // varchar(20)
        sPOSRK_CD    ,           // varchar(20),
        sNM          : Variant;  // varchar(20),

        function GAJOBPOT_D01(IsJOBTYPE_CD, IsPOSRK_CD : String) : Integer;
    end;


    HCCDEPART = Class            { 공통부서코드 }
        sGAR_DTE      ,          // varchar(20),
        sDEPT_NM      ,          // varchar(20),
        sDEPT_CD      ,          // varchar(20),
        sROOT_GROUP   ,          // numeric(18, 0),
        sROW_SPACE    ,          // numeric(18, 0),
        sROOT_FLAG    ,          // varchar(20),
        sNEXT_SEQ     ,          // numeric(18, 0),
        sCURR_SEQ     ,          // numeric(18, 0),
        sPREV_SEQ     ,          // numeric(18, 0),
        sRELAT_DEPT_CD,          // varchar(20),
        sEDIT_ID      ,          // varchar(20),
        sEDIT_DT      ,          // varchar(20),
        sREG_USR      ,          // varchar(20),
        sREGDTE       ,          // varchar(20),
        sSEQ6         ,          // varchar(20),
        sSEQ5         ,          // varchar(20),
        sSEQ4         ,          // varchar(20),
        sSEQ3         ,          // varchar(20),
        sSEQ2         ,          // varchar(20),
        sSEQ1         ,          // varchar(20),
        sARTICLE_YN   ,          // varchar(20),
        sINSPECT_YN   ,          // varchar(20),
        sORDPRF_YN    ,          // varchar(20),
        sORDIS_YN     ,          // varchar(20),
        sREQ_YN       ,          // varchar(20),
        sCONS_YN      ,          // varchar(20),
        sWARD_YN      ,          // varchar(20),
        sOUT_YN       ,          // varchar(20),
        sCOST_YN      ,          // varchar(20),
        sGE_YN        ,          // varchar(20),
        sGC_YN        ,          // varchar(20),
        sGA_YN        ,          // varchar(20),
        sFACOM_CD     ,          // varchar(20),
        sCHA_DTE      ,          // varchar(20),
        sCHA_DEPT_CD  ,          // varchar(20),
        sPHONE        ,          // varchar(20),
        sPRTH_SEQ     ,          // numeric(18, 0),
        sAS_FC_CL     ,          // varchar(20),
        sAS_DP_SEQ    ,          // numeric(18, 0),
        sAS_DPCD      ,          // varchar(20),
        sTRND_YN      ,          // varchar(20),
        sPRSGWCD      ,          // varchar(20),
        sDPCD         ,          // varchar(20),
        sDP_YN        ,          // varchar(20),
        sACT_UNT_YN   ,          // varchar(20),
        sDEPT_LEVEL   ,          // numeric(18, 0),
        sSUP_DEPT_CD  ,          // varchar(20),
        sDEPT_PLACE   ,          // varchar(20),
        sDEPT_RNK     ,          // numeric(18, 0),
        sHSP_CLS      ,          // varchar(20),
        sDEPT_ENGNM   : Variant; // varchar(20)

    end;


    HGACOMMIT = Class            { 위원회코드 }
        sCOMMENTS     ,          // varchar(20),
        sMNGR2        ,          // varchar(20),
        sMNGR         ,          // varchar(20),
        sOUTCOMM_2    ,          // varchar(20),
        sOUTCOMM_1    ,          // varchar(20),
        sMOFCOMM_10   ,          // varchar(20),
        sMOFCOMM_9    ,          // varchar(20),
        sMOFCOMM_8    ,          // varchar(20),
        sMOFCOMM_7    ,          // varchar(20),
        sMOFCOMM_6    ,          // varchar(20),
        sMOFCOMM_5    ,          // varchar(20),
        sMOFCOMM_4    ,          // varchar(20),
        sMOFCOMM_3    ,          // varchar(20),
        sMOFCOMM_2    ,          // varchar(20),
        sMOFCOMM_1    ,          // varchar(20),
        sMOFCOMM_CAP  ,          // varchar(20),
        sCOMM_NM      ,          // varchar(20),
        sCOMM_CD      ,          // varchar(20),
        sEDIT_ID      ,          // varchar(20),
        sEDIT_DTE     : Variant; // varchar(20)

    end;


    HGAVACCDT = Class            { 근태사유코드 }
        KYUNGJO_MONY  ,          // varchar(20),
        KYUNGJO_NM    ,          // varchar(20),
        RSN_NM        ,          // varchar(20),
        RSN_CD        ,          // varchar(20),
        CLS_CD        ,          // varchar(20),
        EDIT_ID       ,          // varchar(20),
        EDIT_DTE      : Variant; // varchar(20)


    end;


    HGAINSAMT = Class            { 인사기본정보 }
        sSEX_CLS      ,          // varchar(20),
        sNM           ,          // varchar(20),
        sID           ,          // varchar(20),
        sIN_DTE       ,          // varchar(20),
        sDEPT_CD      ,          // varchar(20),
        sCOST_UNT_CD  ,          // varchar(20),
        sBRANCH_CD    ,          // varchar(20),
        sJOB_CD       ,          // varchar(20),
        sPOSRK_CD     ,          // varchar(20),
        sJOBTYPE_CD   ,          // varchar(20),
        sSSN          ,          // varchar(20),
        sPOS_EDTE2    ,          // varchar(20),
        sPOS_EDTE1    ,          // varchar(20),
        sPOS_DTE5     ,          // varchar(20),
        sPOS_DTE4     ,          // varchar(20),
        sPOS_DTE3     ,          // varchar(20),
        sPOS_DTE2     ,          // varchar(20),
        sPOS_DTE1     ,          // varchar(20),
        sDUTY_CD5     ,          // varchar(20),
        sDUTY_CD4     ,          // varchar(20),
        sDUTY_CD3     ,          // varchar(20),
        sDUTY_CD2     ,          // varchar(20),
        sDUTY_CD1     ,          // varchar(20),
        sPYSTEP       ,          // varchar(20),
        sBRTH_CLS     ,          // varchar(20),
        sBRTH         ,          // varchar(20),
        sHANMUN_NM    ,          // varchar(20),
        sENG_NM       ,          // varchar(20),
        sEMAIL_ADDR   ,          // varchar(20),
        sREGIT_NO     ,          // varchar(20),
        sLICNO        ,          // varchar(20),
        sPTM_WKTM     ,          // numeric(18, 0),
        sUNION_YN     ,          // varchar(20),
        sPREV_ID      ,          // varchar(20),
        sADDR2        ,          // varchar(20),
        sHPHONE_NO    ,          // varchar(20),
        sPAGER_NO     ,          // varchar(20),
        sINTEL        ,          // varchar(20),
        sPPTIME_TO    ,          // varchar(20),
        sPPTIME_FROM  ,          // varchar(20),
        sSUSPN_TO     ,          // varchar(20),
        sSUSPN_FROM   ,          // varchar(20),
        sSUSPN_YN     ,          // varchar(20),
        sPA_TO        ,          // varchar(20),
        sPA_FROM      ,          // varchar(20),
        sPA_PLACE_CD  ,          // varchar(20),
        sPA_DUTY_YN   ,          // varchar(20),
        sHOUSE_TEL    ,          // varchar(20),
        sADDR_ZIP     ,          // varchar(20),
        sADDR         ,          // varchar(20),
        sABO          ,          // varchar(20),
        sBWT          ,          // numeric(18, 0),
        sHGHT         ,          // numeric(18, 0),
        sMRY          ,          // varchar(20),
        sHOUSING_YN   ,          // varchar(20),
        sHOBBY_CD     ,          // varchar(20),
        sRLIGN_NM     ,          // varchar(20),
        sBONKWAN      ,          // varchar(20),
        sHOUSEH_NAM   ,          // varchar(20),
        sRELA_HCD     ,          // varchar(20),
        sHOUSE_HNM    ,          // varchar(20),
        sADDR1_CD     ,          // varchar(20),
        sRET_DTE      ,          // varchar(20),
        sHDC_TYPE     ,          // varchar(20),
        sHDC_CD       ,          // varchar(20),
        sBOHUN_ORG    ,          // varchar(20),
        sBOHUN_NO     ,          // varchar(20),
        sBOHUN_CD     ,          // varchar(20),
        sPOSRK_DTE    ,          // varchar(20),
        sBLN_DTE      ,          // varchar(20),
        sPYSTEP_DTE   ,          // varchar(20),
        sENTR_CLS_CD  ,          // varchar(20),
        sJIK_CD       ,          // varchar(20),
        sPOS_EDTE5    ,          // varchar(20),
        sPOS_EDTE4    ,          // varchar(20),
        sPOS_EDTE3    ,          // varchar(20),
        sEDIT_ID      ,          // varchar(20),
        sEDIT_DTE     : Variant; // varchar(20)


    end;

var
   CCCODEST : HCCCODEST; // 공통코드 //
   CCCODELT : HCCCODELT; // 공통코드구분 //
   CCDEPART : HCCDEPART; // 공통부서코드 //
   GACOMMIT : HGACOMMIT; // 위원회코드 //
   GAVACCDT : HGAVACCDT; // 근태사유코드 //
   GAINSAMT : HGAINSAMT; // 인사기준정보 //
   GAJOBPOT : HGAJOBPOT; // 직급직종코드


implementation


uses
    GADBCONN
    ;

// 공통코드테이블(CCCODEST)을 조회한다.(직종)
function HGAJOBPOT.GAJOBPOT_D01(IsJOBTYPE_CD, IsPOSRK_CD : String) : Integer;
begin
    Result := -1;
    Query1 := GAADOQRY.Create(Application);

    with Query1 do
    begin
      Close; Sql.Clear;
      Sql.Add('DELETE GAJOBPOT                ');
      Sql.Add('WHERE JOBTYPE_CD = :JOBTYPE_CD ');
      Sql.Add('AND   POSRK_CD   = :POSRK_CD   ');
      Parameters.ParamByName('JOBTYPE_CD').Value := IsJOBTYPE_CD;
      Parameters.ParamByName('POSRK_CD').Value   := IsPOSRK_CD;

      Open;
      if RecordCount <= 0 Then
      begin
        Close; Free; Exit;
      end;

      Result  := RecordCount;

      Close; Free;
    end;
end;
{
function HPDSS010T.PDSS010T_L1(IsLocate : String) : Integer;
var II : LongInt;
begin
     Result := -1;
     Query9 := TOraQuery.Create(Application);
     with Query9 do begin
          FetchAll := True;
          Session  := SERPDBMF.OraSession1;
          Close; Sql.Clear;
          Sql.Add('SELECT /*+ RULE */            ');
          Sql.Add('      LOCATE,YMTYPE,MONCOD,   ');
          Sql.Add('      MEDCOD,PERCOD,SEXCOD,   ');
          Sql.Add('      SEXAMT                  ');
          Sql.Add('FROM  PDSS010T                ');
          Sql.Add('WHERE LOCATE LIKE :LOCATE     ');
          ParamByName('LOCATE').AsString := IsLocate;
          Open; First;
          if RecordCount <= 0 Then begin
             Close; Free; Exit;
          end;

          sMedcod := VarArrayCreate([0, RecordCount-1], varVariant);
          sPercod := VarArrayCreate([0, RecordCount-1], varVariant);
          sSexcod := VarArrayCreate([0, RecordCount-1], varVariant);
          sSexamt := VarArrayCreate([0, RecordCount-1], varVariant);
          sMdfdat := VarArrayCreate([0, RecordCount-1], varVariant);

          Result  := RecordCount; II := 0;
          Repeat
                sLocate[II] := FieldByName('LOCATE').AsString;
                sSexamt[II] := FieldByName('SEXAMT').AsString;
                sMdfdat[II] := FieldByName('MDFDAT').AsString;
                Inc(II); Next;
          Until EOF;
          Close; Free;
     end;
end;

function HPDSS010T.PDSS010T_I1(IsLocate,
                               IsMdfdat : String) : Integer;
begin
     Result := 0; pub_ErrMsg := '';
     Query9 := TOraQuery.Create(Application);
     with Query9 do begin
          Session  := SERPDBMF.OraSession1;
          Try
             Close; Sql.Clear;
             Sql.Add('INSERT INTO PDSS010T (        ');
             Sql.Add('      MEDCOD,PERCOD,SEXCOD,   ');
             Sql.Add('      SEXAMT                 )');
             Sql.Add('VALUES (                      ');
             Sql.Add('      :LOCATE,:YMTYPE,:MONCOD,');
             Sql.Add('      :MEDCOD,:PERCOD,:SEXCOD,');
             Sql.Add('      :SEXAMT                 )');
             ParamByName('MONCOD').AsString := IsMoncod;
             ParamByName('YJANCD').AsString := IsYjancd;
             ParamByName('YAMT01').AsFloat  := StrToFloat(IsYamt01);
             ParamByName('YAMT02').AsFloat  := StrToFloat(IsYamt02);
             ParamByName('YAMT03').AsFloat  := StrToFloat(IsYamt03);
             ExecSql; Session.Commit;
          Except
             on e : EDAError do begin
                    Session.Rollback;
                    pub_ErrMsg := E.Message;
                    Result := -1;
                    Close; Free;
             end;
          end;
     end;
end;

function HPDSS010T.PDSS010T_U1(IsLocate,
                               IsYmtype,
                               IsMoncod,
                               IsYjancd,
                               IsYamt01,
                               IsYamt02,
                               IsYamt03,
                               IsSexamt,
                               IsMdfdat : String) : Integer;
begin
     Result := 0; pub_ErrMsg := '';
     Query9 := TOraQuery.Create(Application);
     with Query9 do begin
          Session  := SERPDBMF.OraSession1;
          Try
             Close; Sql.Clear;
             Sql.Add('UPDATE PDSS010T SET        ');
             Sql.Add('       YMTYPE = :YMTYPE,   ');
             Sql.Add('       MDFDAT = :MDFDAT    ');
             Sql.Add('WHERE  LOCATE = :LOCATE    ');
             ParamByName('LOCATE').AsString := IsLocate;
             ParamByName('YMTYPE').AsString := IsYmtype;
             ParamByName('MONCOD').AsString := IsMoncod;
             ParamByName('YJANCD').AsString := IsYjancd;
             ParamByName('YAMT01').AsFloat  := StrToFloat(IsYamt01);
             ParamByName('YAMT02').AsFloat  := StrToFloat(IsYamt02);
             ExecSql; Session.Commit;
          Except
             on e : EDAError do begin
                    Session.Rollback;
                    pub_ErrMsg := E.Message;
                    Result := -1;
                    Close; Free;
             end;
          end;
     end;
end;

function HPDSS010T.PDSS010T_D1(IsLocate : String) : Integer;
begin
     Result := 0; pub_ErrMsg := '';
     Query9 := TOraQuery.Create(Application);
     with Query9 do begin
          Session  := SERPDBMF.OraSession1;
          Try
             Close; Sql.Clear;
             Sql.Add('DELETE                        ');
             Sql.Add('FROM  PDSS010T                ');
             Sql.Add('WHERE LOCATE = :LOCATE        ');
             ParamByName('LOCATE').AsString := IsLocate;
             ExecSql; Session.Commit;
          Except
             on e : EDAError do begin
                    Session.Rollback;
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
             end;
          end;
     end;
end;
}


end.

