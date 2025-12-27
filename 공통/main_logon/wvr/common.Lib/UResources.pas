unit UResources;

interface

uses Controls;

type TOcsDate = record
     mDateTime: TDateTime;
     mDate: TDate;
     mTime: TTime;
     mYear,
     mMonth,
     mDay,
     mHour,
     mMin,
     mSec,
     mMSec: Word;
end;

type TMsg1 = record
     PatientName,         //수진자명
     RecvPattype,         //자격
     RecvPatname,         //자격명칭
     InsuredName,         //피보험자,세대주명
     InsurNo,             //시설시호,증번호
     CorpNo,              //보장기관기호,기관코드
     LicDate,             //자격취득일자
     RemainHealthMoney,   //건강생활유지비잔액
     AbroardYN,           //출국자여부
     DisabledDate,        //장애인등록일
     OwnCode,             //본인부담코드
     OwnName,             //본인부담명칭
     RestrictDate,        //급여제안일자
     SelectHospDate,      //선택의료기관 지정일
     SelectHospName1,     //선택의료기관명1
     SelectHospName2,     //선택의료기관명2
     SelectHospName3,     //선택의료기관명3
     SelectHospName4,     //선택의료기관명4
     HardCureType,        //중증등록대상 특정기호
     HardCureNo,          //중증등록대상 등록번호
     HardCureDate,        //중증등록대상 등록일
     HardCureFinish,      //중증등록대상 종료일
     HardCureICDT,        //중증등록대상 상병기호
     ResultMsgCode,       //결과 메시지 코드
     ResultMsg: string;   //결과 메시지
     ResultCode: Integer; //결과코드 negative is error     
end;

type TMsg2 = record
     ApproveResult: Boolean;
     ResultCode,
     ApproveNumber,
     OwnAmount,
     RequestHealth,
     RemainHealth,
     MsgCode,
     MsgData,
     MsgType,
     UniqData: string;
end;

type TMsg3 = record
     CancelResult: Boolean;
     CancelCode,
     MsgCode,
     MsgData: string;
end;

//uses udMDO_Lib;

var
   G_HOSPTYPE,
   G_HOSPNAME,
   G_HOSPADDRESS,
   G_HOSPNO,
   G_BUSSINESSNO,
   G_BOSS: string;

   g_userid,
   g_username,
   g_password,

   g_Groupw,
   g_Groupb,

   g_Secret,

   g_IpAddr,
   g_WorkGroup,
   g_ComputerName,

   g_workdept: string;

   g_ServerName: string;

   g_patgubn : String;
   g_LoginTime : String;

   g_ExecName : Variant;
   g_ExecDesc : Variant;

   msg_error: string;

   G_COUNT1,
   G_USEDAY: string;

   g_PREVIEW: Boolean;

   g_USE_DUR: Boolean;    //DUR 사용여부

const
     DEPT_DENTAL_TECH = '42';
     INI_FILE_NAME = '..\cfg\OCS.INI';     

{ 엑셀 저장 타입 포팅 }
const
  xlNone = $FFFFEFD2;

  xlLeft = $FFFFEFDD;
  xlRight = $FFFFEFC8;  
  xlCenter = $FFFFEFF4;

  xlInsideHorizontal = $0000000C;
  xlInsideVertical = $0000000B;
  xlDiagonalDown = $00000005;
  xlDiagonalUp = $00000006;  
  xlEdgeBottom = $00000009;
  xlEdgeLeft = $00000007;
  xlEdgeRight = $0000000A;
  xlEdgeTop = $00000008;

  xlContinuous = $00000001;
    
  xlHairline = $00000001;
  xlMedium = $FFFFEFD6;
  xlThick = $00000004;
  xlThin = $00000002;

  xlAutomatic = $FFFFEFF7;
  xlSolid = $00000001;

  ASK_COMPUTER_MANAGER = '전산 담당자에게 문의하세요.';
  ASK_SUGA_MANAGER     = '수가 담당자에게 문의하세요.';
     

implementation

end.
