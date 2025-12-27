unit GEgValue;

interface

uses
     SysUtils, IniFiles;

function UserIPExistsINDevIP (asUserIP: string): Boolean;

const
     { gsAdmin: String = '36054';    //Power User
      gsAC   : String = 'AC';	 //경리과
      gsBE   : String = 'BE';	 //의공학과
      gsBU   : String = 'BU';	 //건축과
      gsCP   : String = 'CP';	 //임상병리과
      gsCRP4 : String = 'CRP4';	 //임상의학행정과
      gsCS   : String = 'CS';	 //중앙공급과
      gsDG   : String = 'DG';	 //치과행정과
      gsDR   : String = 'DR';	 //진단방사선과
      gsEQ   : String = 'EQ';	 //설비과
      gsFSNC : String = 'FSNC';	 //급식영양과
      gsGA   : String = 'GA';	 //총무과
      gsHIT  : String = 'HIT';	 //전산팀
      gsNM   : String = 'NM';	 //핵의학과
      gsPHM  : String = 'PHM';	 //약무과
      gsPU   : String = 'PU';       //구매팀

      gsPHMAM : String = 'SVPHC';   //임상약무계 (제제실)
      }

     {
     gsDG : string = '22BB'; //원무과
     gsHIT: string = '22CB'; //전산팀
     gsPHM: string = '14AA'; //약무과
     gsPU : string = '22BA'; //총무과
     gsBE : string = '21CA'; //의공실
     gsAdmin: string = 'US001'; //관리자
     }

     gsDG : string = '22BB'; //원무과
     gsHIT: string = '22BB'; //전산팀
     gsPHM: string = '22BB'; //약무과
     gsPU : string = '22BA'; //총무과        //전역변수라 선언하기 귀찮아서 원무팀장꺼만 하드코딩해서 박아넣어준다.업데이트 따윈 안받는걸로..
     gsBE : string = '22BB'; //의공실        //호진쌤은  gsPU =22BA  원무팀장은 gsPU =22BB로 강제로 하드 코딩
     gsAdmin: string = '2006034'; //관리자   //총무용으로는 22BA 컴파일해서 주고   원팀용으로는   22BB로 컴파일

     DEVELOPER_COUNT = 1;

     DEVELOPER_IP: array[1..DEVELOPER_COUNT] of string = ('');

implementation

function UserIPExistsINDevIP (asUserIP: string): Boolean;
var
     idx: integer;
begin
     Result := True;
     for idx := 1 to DEVELOPER_COUNT do
     begin
          if SameText (DEVELOPER_IP[idx], asUserIP) then
          begin
               Result := True;
               Exit;
          end;
     end;
end;

end.
