unit UserInfo;

interface
Type
  IUserInfo = class
    private
    { private declarations }

    protected
    { protected declarations }
      constructor create; virtual; abstract;
      function getUserId: String; virtual; abstract;
      procedure setUserId(const Value: String); virtual; abstract;
      function getPassWord: String; virtual; abstract;
      procedure setPassWord(const Value: String); virtual; abstract;
      function getUserName: String; virtual; abstract;
      procedure setUserName(const Value: String); virtual; abstract;

    public
    { public declarations }
      function UserCheck: Boolean; virtual; abstract;

    published
    { published declarations }
    property UserId: String read getUserId write setUserId;
    property PassWord: String read getPassWord write setPassWord;
    property UserName: String read getUserName write setUserName;
  end;
implementation

end.
