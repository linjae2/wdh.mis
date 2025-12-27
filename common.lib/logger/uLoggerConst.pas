unit uLoggerConst;

interface

type
  TLogLevel =
  (
      OffValue   = High(Integer)
    , FatalValue =      50000
    , ErrorValue =      40000
    , WarnValue  =      30000
    , InfoValue  =      20000
    , DebugValue =      10000
    , TraceValue =       5000
    , AllValue   = Low(Integer)
//#define INT_MIN     (-2147483647 - 1) /* minimum (signed) int value */
//#define INT_MAX       2147483647    /* maximum (signed) int value */
  );
  TLogWriter = procedure (const logLevel: TLogLevel; const logClassName, logMessage: String);

const
  LCRLF = #13#10;

implementation

end.
