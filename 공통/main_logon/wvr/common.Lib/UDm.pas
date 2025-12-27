unit UDm;

interface

uses
  SysUtils, Classes, Dialogs, Forms, Windows, IniFiles, ADODB, DB;

type
  TDM = class(TDataModule)
    ADOConnection1: TADOConnection;
    ADOQuery1: TADOQuery;
    ADOQuery0: TADOQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);

  private
    { Private declarations }

  public
    { Public declarations }
    dm_servername: string;

    procedure Connect;
    procedure Disconnect;

    function GetErrorMessage(Category, SubCode: Integer): string;
    function GetErrorCode(Category, SubCode: Integer): string;

  end;

var
  DM: TDM;

const
   MIS_DATABASE = 'Provider=Sybase.ASEOLEDBProvider.2;Password=jmis123;User ID=jmis;Persist Security Info=True;Server Name=192.168.2.168;Server Port Address=3000';


implementation

//uses UResources; //, comfunc;

{$R *.dfm}

resourcestring
  rs_ERROR_CONNECTION = '다음에서 오류가 발생하여 접속이 실패하였습니다.'#13#13'[ %s ]';
  rs_ERROR_CAPTION = '오류';

procedure TDM.Connect;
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

begin
     with ADOConnection1 do begin
          try
             Close;

             ADOConnection1.Connected := False;
             //ADOConnection1.ConnectionString := '';
             ADOConnection1.DefaultDatabase := 'jmis';
             ADOConnection1.ConnectionString := MIS_DATABASE;
             ADOConnection1.LoginPrompt := False;
             ADOConnection1.Connected := True;

          except on E: Exception do begin
                    MessageDlg(Format(rs_ERROR_CONNECTION, [E.Message]), mtError, [mbOk], 0);
                 end;
          end;
     end;
end;

procedure TDM.Disconnect;
begin

end;

procedure TDM.DataModuleCreate(Sender: TObject);
begin
     Connect;
end;

procedure TDM.DataModuleDestroy(Sender: TObject);
begin
     Disconnect;
end;

function TDM.GetErrorMessage(Category, SubCode:Integer): string;
var
   Msg: string;
const
  ERRCAT_NONE                   = 0;      {  0   No error }
  ERRCAT_SYSTEM                 = $21;    {  33  System related (Fatal Error) }
  ERRCAT_NOTFOUND               = $22;    {  34  Object of interest Not Found }
  ERRCAT_DATACORRUPT            = $23;    {  35  Physical Data Corruption }
  ERRCAT_IO                     = $24;    {  36  I/O related error }
  ERRCAT_LIMIT                  = $25;    {  37  Resource or Limit error }
  ERRCAT_INTEGRITY              = $26;    {  38  Integrity Violation }
  ERRCAT_INVALIDREQ             = $27;    {  39  Invalid Request }
  ERRCAT_LOCKCONFLICT           = $28;    {  40  Locking/Contention related }
  ERRCAT_SECURITY               = $29;    {  41  Access Violation - Security related }
  ERRCAT_INVALIDCONTEXT         = $2A;    {  42  Invalid context }
  ERRCAT_OS                     = $2B;    {  43  Os Error not handled by Idapi }
  ERRCAT_NETWORK                = $2C;    {  44  Network related }
  ERRCAT_OPTPARAM               = $2D;    {  45  Optional parameter related }
  ERRCAT_QUERY                  = $2E;    {  46  Query related }
  ERRCAT_VERSION                = $2F;    {  47  Version Mismatch Category }
  ERRCAT_CAPABILITY             = $30;    {  48  Capability not supported }
  ERRCAT_CONFIG                 = $31;    {  49  System configuration error }
  ERRCAT_WARNING                = $32;    {  50 }
  ERRCAT_OTHER                  = $33;    {  51  Miscellaneous }
  ERRCAT_COMPATIBILITY          = $34;    {  52  Compatibility related }
  ERRCAT_REPOSITORY             = $35;    {  53  Data Repository related }
  ERRCAT_DRIVER                 = $3E;    {  62  Driver related }
  ERRCAT_RC                     = $3F;    {  63  Internal }

  ERRCODE_SYSFILEOPEN           = 1;      { Cannot open a system file }
  ERRCODE_SYSFILEIO             = 2;      { I/O error on a system file }
  ERRCODE_SYSCORRUPT            = 3;      { Data structure corruption }
  ERRCODE_NOCONFIGFILE          = 4;      { Cannot find config file }
  ERRCODE_CFGCANNOTWRITE        = 5;      { Cannot write config file (READONLY) }
  ERRCODE_CFGMULTIFILE          = 6;      { Initializing with different ini file }
  ERRCODE_REENTERED             = 7;      { System has been illegally re-entered }
  ERRCODE_CANTFINDIDAPI         = 8;      { Cannot locate IDAPIxx.DLL }
  ERRCODE_CANTLOADIDAPI         = 9;      { Cannot load IDAPIxx.DLL }
  ERRCODE_CANTLOADLIBRARY       = 10;     { Cannot load a service DLL }
  ERRCODE_TEMPFILEERR           = 11;     { Cannot create or open temporary file }
  ERRCODE_MULTIPLEIDAPI         = 12;     { Trying to load multiple IDAPIxx.DLL }
  ERRCODE_SHAREDMEMCONFLICT     = 13;     { Shared memory conflict. }

  ERRCODE_BOF                   = 1;      { Beginning of Virtual table }
  ERRCODE_EOF                   = 2;      { End of Virtual table }
  ERRCODE_RECMOVED              = 3;      { Fly-away }
  ERRCODE_KEYORRECDELETED       = 4;      { Record Deleted/Key Modified }
  ERRCODE_NOCURRREC             = 5;      { No current record }
  ERRCODE_RECNOTFOUND           = 6;      { Record was not found }
  ERRCODE_ENDOFBLOB             = 7;      { End of Blob reached }
  ERRCODE_OBJNOTFOUND           = 8;      { Generic Not found }
  ERRCODE_FMLMEMBERNOTFOUND     = 9;      { Family member not found }
  ERRCODE_BLOBFILEMISSING       = 10;     { 0x0a Blob file for table is missing }
  ERRCODE_LDNOTFOUND            = 11;     { 0x0b Language driver not found }

  ERRCODE_HEADERCORRUPT         = 1;      { Corrupt Header }
  ERRCODE_FILECORRUPT           = 2;      { File corrupt - other than header }
  ERRCODE_MEMOCORRUPT           = 3;      { Memo file corrupted }
  ERRCODE_BMPCORRUPT            = 4;      { BitMap is corrupt (Internal error) }
  ERRCODE_INDEXCORRUPT          = 5;      { Index is corrupt }
  ERRCODE_CORRUPTLOCKFILE       = 6;      { Corrupt lock file }
  ERRCODE_FAMFILEINVALID        = 7;      { Corrupt family file }
  ERRCODE_VALFILECORRUPT        = 8;      { Val file is missing or corrupt }
  ERRCODE_FOREIGNINDEX          = 9;      { Index is in a foreign format - import first }

  ERRCODE_READERR               = 1;      { Read failure (not expected) }
  ERRCODE_WRITEERR              = 2;      { Write failure (not expected) }
  ERRCODE_DIRNOACCESS           = 3;      { No access to dir }
  ERRCODE_FILEDELETEFAIL        = 4;      { File delete failed }
  ERRCODE_FILENOACCESS          = 5;      { No access to file }
  ERRCODE_ACCESSDISABLED        = 6;      { Access to table disabled (previous error) }

  ERRCODE_NOMEMORY              = 1;      { Not enough Memory for this op }
  ERRCODE_NOFILEHANDLES         = 2;      { Not enough File handles }
  ERRCODE_NODISKSPACE           = 3;      { Not enough Disk space }
  ERRCODE_NOTEMPTBLSPACE        = 4;      { Temporary Table resource limit }
  ERRCODE_RECTOOBIG             = 5;      { Too big a record size for table }
  ERRCODE_CURSORLIMIT           = 6;      { Too many open cursors }
  ERRCODE_TABLEFULL             = 7;      { Table is full }
  ERRCODE_WSSESLIMIT            = 8;      { Too many sessions from this WS }
  ERRCODE_SERNUMLIMIT           = 9;      { Serial number limit (paradox) }
  ERRCODE_INTERNALLIMIT         = 10;     { 0x0a Some internal limit (see context) }
  ERRCODE_OPENTBLLIMIT          = 11;     { 0x0b Too many open tables }
  ERRCODE_TBLCURSORLIMIT        = 12;     { 0x0c Too many cursors per table }
  ERRCODE_RECLOCKLIMIT          = 13;     { 0x0d Too many record locks on table }
  ERRCODE_CLIENTSLIMIT          = 14;     { 0x0e Too many clients }
  ERRCODE_INDEXLIMIT            = 15;     { 0x0f Too many indexes (also in Table Create) }
  ERRCODE_SESSIONSLIMIT         = 16;     { 0x10 Too many sessions }
  ERRCODE_DBLIMIT               = 17;     { 0x11 Too many databases }
  ERRCODE_PASSWORDLIMIT         = 18;     { 0x12 Too many passwords }
  ERRCODE_DRIVERLIMIT           = 19;     { 0x13 Too many active drivers }
  ERRCODE_FLDLIMIT              = 20;     { 0x14 Too many Fields in Table Create }
  ERRCODE_TBLLOCKLIMIT          = 21;     { 0x15 Too many table locks }
  ERRCODE_OPENBLOBLIMIT         = 22;     { 0x16 Too many open blobs }
  ERRCODE_LOCKFILELIMIT         = 23;     { 0x17 Lock file has grown too big }
  ERRCODE_OPENQRYLIMIT          = 24;     { 0x18 Too many open queries }
  ERRCODE_THREADLIMIT           = 25;     { 0x19 Too many threads for client }
  ERRCODE_BLOBLIMIT             = 26;     { 0x1a Too many blobs }
  ERRCODE_PDX50NAMELIMIT        = 27;     { 0x1b Pathname is too long for a Paradox 5.0 or less table }
  ERRCODE_ROWFETCHLIMIT         = 28;     { 0x1c Row fetch limit }
  ERRCODE_LONGNAMENOTALLOWED    = 29;     { 0x1d Long name is not allowed for this tableversion }
  ERRCODE_NOSHAREDMEMORY        = 30;     { 0x1e Not enough shared Memory for this operation }

  ERRCODE_KEYVIOL               = 1;      { Key violation }
  ERRCODE_MINVALERR             = 2;      { Min val check failed }
  ERRCODE_MAXVALERR             = 3;      { Max val check failed }
  ERRCODE_REQDERR               = 4;      { Field value required }
  ERRCODE_FORIEGNKEYERR         = 5;      { Master record missing }
  ERRCODE_DETAILRECORDSEXIST    = 6;      { Cannot MODIFY or DELETE this Master record }
  ERRCODE_MASTERTBLLEVEL        = 7;      { Master Table Level is incorrect }
  ERRCODE_LOOKUPTABLEERR        = 8;      { Field value out of lookup tbl range }
  ERRCODE_LOOKUPTBLOPENERR      = 9;      { Lookup Table Open failed }
  ERRCODE_DETAILTBLOPENERR      = 10;     { 0x0a Detail Table Open failed }
  ERRCODE_MASTERTBLOPENERR      = 11;     { 0x0b Master Table Open failed }
  ERRCODE_FIELDISBLANK          = 12;     { 0x0c Field is blank }
  ERRCODE_MASTEREXISTS          = 13;     { 0x0d Master Table exists }
  ERRCODE_MASTERTBLOPEN         = 14;     { 0x0e Master Table is open }
  ERRCODE_DETAILTABLESEXIST     = 15;     { 0x0f Detail Tables exist ( cannot delete, rename ... ) }
  ERRCODE_DETAILRECEXISTEMPTY   = 16;     { 0x10 Cannot empty because details exist }
  ERRCODE_MASTERREFERENCEERR    = 17;     { 0x11 Cannot modify while adding self referencing Referential Integrity }
  ERRCODE_DETAILTBLOPEN         = 18;     { 0x12 Detail Table is opened }
  ERRCODE_DEPENDENTSMUSTBEEMPTY = 19;     { 0x13 Cannot make a master a detail of another table if its details are not empty. }
  ERRCODE_RINTREQINDEX          = 20;     { 0x14 Ref. integrity fields must be indexed }
  ERRCODE_LINKEDTBLPROTECTED    = 21;     { 0x15 Master Table is protected ( requires password to open) }
  ERRCODE_FIELDMULTILINKED      = 22;     { 0x16 Field has more than one master }
  ERRCODE_EXPRVALERR            = 23;     { 0x17 Expr val check failed }

  ERRCODE_OUTOFRANGE            = 1;      { Number out of range (e.g field no) }
  ERRCODE_INVALIDPARAM          = 2;      { Generic invalid parameter }
  ERRCODE_INVALIDFILENAME       = 3;      { Invalid file name }
  ERRCODE_NOSUCHFILE            = 4;      { No such file }
  ERRCODE_INVALIDOPTION         = 5;      { Invalid option for a parameter }
  ERRCODE_INVALIDHNDL           = 6;      { Invalid handle to the function }
  ERRCODE_UNKNOWNTBLTYPE        = 7;      { Table type given not known }
  ERRCODE_UNKNOWNFILE           = 8;      { Dont know how to open file }
  ERRCODE_PRIMARYKEYREDEFINE    = 9;      { Cannot redefine primary key }
  ERRCODE_INVALIDRINTDESCNUM    = 10;     { 0x0a Cannot change this RINTDesc }
  ERRCODE_KEYFLDTYPEMISMATCH    = 11;     { 0x0b Foreign & Primary Key Mismatch }
  ERRCODE_INVALIDMODIFYREQUEST  = 12;     { 0x0c Invalid modify request }
  ERRCODE_NOSUCHINDEX           = 13;     { 0x0d Index does not exist }
  ERRCODE_INVALIDBLOBOFFSET     = 14;     { 0x0e Invalid Offset into the Blob }
  ERRCODE_INVALIDDESCNUM        = 15;     { 0x0f Invalid descriptor number }
  ERRCODE_INVALIDFLDTYPE        = 16;     { 0x10 Invalid field type }
  ERRCODE_INVALIDFLDDESC        = 17;     { 0x11 Invalid field descriptor }
  ERRCODE_INVALIDFLDXFORM       = 18;     { 0x12 Invalid field transform }
  ERRCODE_INVALIDRECSTRUCT      = 19;     { 0x13 Invalid record structure }
  ERRCODE_INVALIDDESC           = 20;     { 0x14 Generic: invalid descriptor }
  ERRCODE_INVALIDINDEXSTRUCT    = 21;     { 0x15 Invalid array of indexes descriptors }
  ERRCODE_INVALIDVCHKSTRUCT     = 22;     { 0x16 Invalid array of  val. check descriptors }
  ERRCODE_INVALIDRINTSTRUCT     = 23;     { 0x17 Invalid array of ref. integrity descriptors }
  ERRCODE_INVALIDRESTRTBLORDER  = 24;     { 0x18 Invalid ordering of tables during restructure }
  ERRCODE_NAMENOTUNIQUE         = 25;     { 0x19 Name not unique in this context }
  ERRCODE_INDEXNAMEREQUIRED     = 26;     { 0x1a Index name required }
  ERRCODE_INVALIDSESHANDLE      = 27;     { 0x1b Invalid ses handle }
  ERRCODE_INVALIDRESTROP        = 28;     { 0x1c Invalid restructure operation }
  ERRCODE_UNKNOWNDRIVER         = 29;     { 0x1d Driver not known to system }
  ERRCODE_UNKNOWNDB             = 30;     { 0x1e Unknown db }
  ERRCODE_INVALIDPASSWORD       = 31;     { 0x1f Invalid password given }
  ERRCODE_NOCALLBACK            = 32;     { 0x20 No callback function }
  ERRCODE_INVALIDCALLBACKBUFLEN = 33;     { 0x21 Invalid callback buffer length }
  ERRCODE_INVALIDDIR            = 34;     { 0x22 Invalid directory }
  ERRCODE_INVALIDXLATION        = 35;     { 0x23 Translate Error - Translate DID NOT happen }
  ERRCODE_DIFFERENTTABLES       = 36;     { 0x24 Cannot Set Cursor of one Table to another }
  ERRCODE_INVALIDBOOKMARK       = 37;     { 0x25 Bookmarks does not match table, etc. }
  ERRCODE_INVALIDINDEXNAME      = 38;     { 0x26 Index/Tag Name is invalid }
  ERRCODE_INVALIDIDXDESC        = 39;     { 0x27 Invalid index descriptor }
  ERRCODE_NOSUCHTABLE           = 40;     { 0x28 No such table }
  ERRCODE_USECOUNT              = 41;     { 0x29 Table has too many users }
  ERRCODE_INVALIDKEY            = 42;     { 0x2a Key does not pass filter condition }
  ERRCODE_INDEXEXISTS           = 43;     { 0x2b Index already exists }
  ERRCODE_INDEXOPEN             = 44;     { 0x2c Index is open }
  ERRCODE_INVALIDBLOBLEN        = 45;     { 0x2d Invalid Blob Length }
  ERRCODE_INVALIDBLOBHANDLE     = 46;     { 0x2e Invalid Blob handle (in record buffer) }
  ERRCODE_TABLEOPEN             = 47;     { 0x2f Table is open }
  ERRCODE_NEEDRESTRUCTURE       = 48;     { 0x30 Need to do (hard) restructure }
  ERRCODE_INVALIDMODE           = 49;     { 0x31 Invalid mode }
  ERRCODE_CANNOTCLOSE           = 50;     { 0x32 Cannot close index }
  ERRCODE_ACTIVEINDEX           = 51;     { 0x33 Index is being used to order tbl }
  ERRCODE_INVALIDUSRPASS        = 52;     { 0x34 Bad user name or password }
  ERRCODE_MULTILEVELCASCADE     = 53;     { 0x35 Multi level Cascade not supported }
  ERRCODE_INVALIDFIELDNAME      = 54;     { 0x36 Invalid field name }
  ERRCODE_INVALIDTABLENAME      = 55;     { 0x37 Invalid table name }
  ERRCODE_INVALIDLINKEXPR       = 56;     { 0x38 Invalid linked cursor expression }
  ERRCODE_NAMERESERVED          = 57;     { 0x39 Name is reserved }
  ERRCODE_INVALIDFILEEXTN       = 58;     { 0x3a Invalid file extention }
  ERRCODE_INVALIDLANGDRV        = 59;     { 0x3b Invalid language driver }
  ERRCODE_ALIASNOTOPEN          = 60;     { 0x3c Requested alias in not open }
  ERRCODE_INCOMPATRECSTRUCTS    = 61;     { 0x3d Incompatible record structures }
  ERRCODE_RESERVEDDOSNAME       = 62;     { 0x3e Reserved dos name }
  ERRCODE_DESTMUSTBEINDEXED     = 63;     { 0x3f Destination must be indexed }
  ERRCODE_INVALIDINDEXTYPE      = 64;     { 0x40 Invalid index type }
  ERRCODE_LANGDRVMISMATCH       = 65;     { 0x41 Language driver of table and index do not match }
  ERRCODE_NOSUCHFILTER          = 66;     { 0x42 Filter handle is invalid }
  ERRCODE_INVALIDFILTER         = 67;     { 0x43 Invalid filter }
  ERRCODE_INVALIDTABLECREATE    = 68;     { 0x44 Bad table create request (exact prob unknown) }
  ERRCODE_INVALIDTABLEDELETE    = 69;     { 0x45 Bad table delete request (exact prob unknown) }
  ERRCODE_INVALIDINDEXCREATE    = 70;     { 0x46 Bad index create request (exact prob unknown) }
  ERRCODE_INVALIDINDEXDELETE    = 71;     { 0x47 Bad index delete request (exact prob unknown) }
  ERRCODE_INVALIDTABLE          = 72;     { 0x48 Invalid table name specified }
  ERRCODE_MULTIRESULTS          = 73;     { 0X49 Multi results }
  ERRCODE_INVALIDTIME           = 74;     { 0X4A Multi results }
  ERRCODE_INVALIDDATE           = 75;     { 0X4B Multi results }
  ERRCODE_INVALIDTIMESTAMP      = 76;     { 0X4C Multi results }
  ERRCODE_DIFFERENTPATH         = 77;     { 0X4d Tables in different paths }
  ERRCODE_MISMATCHARGS          = 78;     { 0x4e MisMatch in the # of arguments }
  ERRCODE_FUNCTIONNOTFOUND      = 79;     { 0x4f Loaderlib cant find a func in the DLL (bad version?) }
  ERRCODE_MUSTUSEBASEORDER      = 80;     { 0x50 Must use baseorder for this operation }
  ERRCODE_INVALIDPROCEDURENAME  = 81;     { 0x51 Invalid procedure name }
  ERRCODE_INVALIDFLDMAP         = 82;     { 0x52 invalid field map }

  ERRCODE_LOCKED                = 1;
  ERRCODE_UNLOCKFAILED          = 2;
  ERRCODE_FILEBUSY              = 3;
  ERRCODE_DIRBUSY               = 4;
  ERRCODE_FILELOCKED            = 5;
  ERRCODE_DIRLOCKED             = 6;
  ERRCODE_ALREADYLOCKED         = 7;
  ERRCODE_NOTLOCKED             = 8;
  ERRCODE_LOCKTIMEOUT           = 9;
  ERRCODE_GROUPLOCKED           = 10;     { 0x0a }
  ERRCODE_LOSTTBLLOCK           = 11;     { 0x0b }
  ERRCODE_LOSTEXCLACCESS        = 12;     { 0x0c }
  ERRCODE_NEEDEXCLACCESS        = 13;     { 0x0d }
  ERRCODE_RECGROUPCONFLICT      = 14;     { 0x0e }
  ERRCODE_DEADLOCK              = 15;
  ERRCODE_ACTIVETRAN            = 16;
  ERRCODE_NOACTIVETRAN          = 17;
  ERRCODE_RECLOCKFAILED         = 18;
  ERRCODE_OPTRECLOCKFAILED      = 19;
  ERRCODE_OPTRECLOCKRECDEL      = 20;
  ERRCODE_LOCKEDRECS            = 21;
  ERRCODE_NEEDWRITELOCK         = 22;
  ERRCODE_ENLISTFAILED          = 23;

  ERRCODE_NOTSUFFFIELDRIGHTS    = 1;      { Not sufficient field  rights for operation }
  ERRCODE_NOTSUFFTABLERIGHTS    = 2;      { Not sufficient table  rights for operation }
  ERRCODE_NOTSUFFFAMILYRIGHTS   = 3;      { Not sufficient family rights for operation }
  ERRCODE_READONLYDIR           = 4;      { Is a read-only directory }
  ERRCODE_READONLYDB            = 5;      { Database is read-only }
  ERRCODE_READONLYFLD           = 6;      { Trying to modify read-only field }
  ERRCODE_TBLENCRYPTED          = 7;      { Table is encrypted (dBASE only) }
  ERRCODE_NOTSUFFSQLRIGHTS      = 8;      { Not sufficient sql rights for operation }

  ERRCODE_NOTABLOB              = 1;      { Field is not a blob }
  ERRCODE_BLOBOPENED            = 2;      { Blob already opened }
  ERRCODE_BLOBNOTOPENED         = 3;      { Blob not opened }
  ERRCODE_NA                    = 4;      { Operation not applicable }
  ERRCODE_NOTINDEXED            = 5;      { Table is not indexed }
  ERRCODE_NOTINITIALIZED        = 6;      { Engine not initialized }
  ERRCODE_MULTIPLEINIT          = 7;      { Attempt to re-initialize engine }
  ERRCODE_NOTSAMESESSION        = 8;      { Attempt to mix objs from diff ses }
  ERRCODE_PDXDRIVERNOTACTIVE    = 9;      { Paradox driver not active }
  ERRCODE_DRIVERNOTLOADED       = 10;     { 0x0a Driver not loaded }
  ERRCODE_TABLEREADONLY         = 11;     { 0x0b Table is read only }
  ERRCODE_NOASSOCINDEX          = 12;     { 0x0c No index associated with the cursor }
  ERRCODE_HASOPENCURSORS        = 13;     { 0x0d Has open cursors }
  ERRCODE_NOTABLESUPPORT        = 14;     { 0x0e Op cannot be done on this table }
  ERRCODE_INDEXREADONLY         = 15;     { 0x0f Index is read only }
  ERRCODE_NOUNIQUERECS          = 16;     { 0x10 Records are not unique }
  ERRCODE_NOTCURSESSION         = 17;     { 0x11 Not the current/active session }
  ERRCODE_INVALIDKEYWORD        = 18;     { 0x12 Invalid use of keyword. }
  ERRCODE_CONNECTINUSE          = 19;     { 0x13 Connection in use }
  ERRCODE_CONNECTNOTSHARED      = 20;     { 0x14 Passthru SQL connection not share }

  ERRCODE_OSEINVFNC             = 1;      { Invalid function number }
  ERRCODE_OSENOENT              = 2;      { No such file or directory }
  ERRCODE_OSENOPATH             = 3;      { Path not found }
  ERRCODE_OSEMFILE              = 4;      { Too many open files }
  ERRCODE_OSEACCES              = 5;      { Permission denied }
  ERRCODE_OSEBADF               = 6;      { Bad file number }
  ERRCODE_OSECONTR              = 7;      { Memory blocks destroyed }
  ERRCODE_OSENOMEM              = 8;      { Not enough core }
  ERRCODE_OSEINVMEM             = 9;      { Invalid memory block address }
  ERRCODE_OSEINVENV             = 10;     { 0x0a Invalid environment }
  ERRCODE_OSEINVFMT             = 11;     { 0x0b Invalid format }
  ERRCODE_OSEINVACC             = 12;     { 0x0c Invalid access code }
  ERRCODE_OSEINVDAT             = 13;     { 0x0d Invalid data }
  ERRCODE_OSENODEV              = 15;     { 0x0f No such device }
  ERRCODE_OSECURDIR             = 16;     { 0x10 Attempt to remove curdir }
  ERRCODE_OSENOTSAM             = 17;     { 0x11 Not same device }
  ERRCODE_OSENMFILE             = 18;     { 0x12 No more files }
  ERRCODE_OSEINVAL              = 19;     { 0x13 Invalid argument }
  ERRCODE_OSE2BIG               = 20;     { 0x14 Arg list too long }
  ERRCODE_OSENOEXEC             = 21;     { 0x15 Exec format error }
  ERRCODE_OSEXDEV               = 22;     { 0x16 Cross-device link }
  ERRCODE_OSEDOM                = 33;     { 0x21 Math argument }
  ERRCODE_OSERANGE              = 34;     { 0x22 Result to large }
  ERRCODE_OSEEXIST              = 35;     { 0x23 File already exists }
  ERRCODE_OSUNKNOWN             = 39;     { 0x27 Unkown | illegal error from rtl }
  ERRCODE_OSSHAREVIOL           = 50;     { 0x32 Share viol, ext. err 0x20 }
  ERRCODE_OSLOCKVIOL            = 51;     { 0x33 Lock viol, ext. err 0x21 }
  ERRCODE_OSINT24FAIL           = 52;     { 0x34 INT24 called }
  ERRCODE_OSDRIVENOTREADY       = 53;     { 0x35 Drive not ready }

  ERRCODE_NOTEXACT              = 100;    { 0x64 Not exact read/write }
  ERRCODE_OSNETERR              = 101;    { 0x65 Generic network error }
  ERRCODE_OSUNKNOWNSRVERR       = 102;    { 0x66 Error from file server }
  ERRCODE_SERVERNOMEMORY        = 103;    { 0x67 Server out of memory }
  ERRCODE_OSALREADYLOCKED       = 104;    { 0x68 Record already locked (by you) }
  ERRCODE_OSNOTLOCKED           = 105;    { 0x69 Record not locked }
  ERRCODE_NOSERVERSW            = 106;    { 0x6a Server software not running the workstation/server }

  ERRCODE_NETINITERR            = 1;      { Net init failed }
  ERRCODE_NETUSERLIMIT          = 2;      { Net user limit exceeded }
  ERRCODE_NETFILEVERSION        = 3;      { Wrong net file version }
  ERRCODE_NETFILELOCKED         = 4;      { Not able to lock net file }
  ERRCODE_DIRNOTPRIVATE         = 5;
  ERRCODE_NETMULTIPLE           = 6;      { Multiple net files in use }
  ERRCODE_NETUNKNOWN            = 7;      { Unknown net error }
  ERRCODE_SHAREDFILE            = 8;      { Cannot access a shared file }
  ERRCODE_SHARENOTLOADED        = 9;      { Share not loaded }
  ERRCODE_NOTONANETWORK         = 10;     { 0x0a Not an Network }
  ERRCODE_SQLCOMMLOST           = 11;     { 0x0b Lost Communication with SQL server }
  ERRCODE_SERVERCOMMLOST        = 12;     { 0x0c Lost Communication with IDAPI server }
  ERRCODE_SQLSERVERNOTFOUND     = 13;     { 0x0d SQL Server not found }
  ERRCODE_SERVERNOTFOUND        = 14;     { 0x0e SQL Server not found }

  ERRCODE_WRONGDRVNAME          = 1;      { Wrong driver name }
  ERRCODE_WRONGSYSVER           = 2;      { Wrong system version }
  ERRCODE_WRONGDRVVER           = 3;      { Wrong driver version }
  ERRCODE_WRONGDRVTYPE          = 4;      { Wrong driver type }
  ERRCODE_CANNOTLOADDRV         = 5;      { Can not load driver }
  ERRCODE_CANNOTLOADLDDRV       = 6;      { Can not load language driver }
  ERRCODE_VENDINITFAIL          = 7;      { Vendor init failure }
  ERRCODE_DRIVERRESTRICTED      = 8;      { Client not enabled for this driver }

  ERRCODE_INTERFACEVER          = 1;      { Interface mismatch }
  ERRCODE_INDEXOUTOFDATE        = 2;      { Index is out of date }
  ERRCODE_OLDVERSION            = 3;      { Older version (see context) }
  ERRCODE_VALFILEINVALID        = 4;      { Val. file is out of date }
  ERRCODE_BLOBVERSION           = 5;      { Old Blob file version }
  ERRCODE_ENGQRYMISMATCH        = 6;      { Query and IDAPI are mismatched }
  ERRCODE_SERVERVERSION         = 7;      { Server is incompatible version }
  ERRCODE_TABLELEVEL            = 8;      { Higher table level required }

  ERRCODE_NOTSUPPORTED          = 1;      { Capability not supported }
  ERRCODE_NIY                   = 2;      { Not Implemented Yet }
  ERRCODE_TABLESQL              = 3;      { Cannot access SQL replica }
  ERRCODE_SEARCHCOLREQD         = 4;      { Searchable (Non-blob column) required }
  ERRCODE_NOMULTCONNECT         = 5;      { Multiple connections not supported }
  ERRCODE_NODBASEEXPR           = 6;      { Full dBASE Expressions not supported }
  ERRCODE_NONESTEDTRAN          = 7;      { Nested transactions not supported }

  ERRCODE_INVALIDDBSPEC         = 1;
  ERRCODE_UNKNOWNDBTYPE         = 2;
  ERRCODE_INVALIDSYSDATA        = 3;
  ERRCODE_UNKNOWNNETTYPE        = 4;
  ERRCODE_NOTONTHATNET          = 5;
  ERRCODE_INVALIDCFGPARAM       = 6;      { Generic invalid config param }

  ERRCODE_OBJIMPLICITLYDROPPED  = 1;
  ERRCODE_OBJMAYBETRUNCATED     = 2;
  ERRCODE_OBJIMPLICITLYMODIFIED = 3;
  ERRCODE_VALIDATEDATA          = 4;
  ERRCODE_VALFIELDMODIFIED      = 5;
  ERRCODE_TABLELEVELCHANGED     = 6;
  ERRCODE_COPYLINKEDTABLES      = 7;
  ERRCODE_OTHERSERVERLOADED     = 8;
  ERRCODE_OBJIMPLICITLYTRUNCATED = 9;
  ERRCODE_VCHKMAYNOTBEENFORCED  = 10;
  ERRCODE_MULTIPLEUNIQRECS      = 11;
  ERRCODE_FIELDMUSTBETRIMMED    = 12;

  ERRCODE_FILEEXISTS            = 1;      { File already exsits }
  ERRCODE_BLOBMODIFIED          = 2;      { Another user modified Blob }
  ERRCODE_UNKNOWNSQL            = 3;      { Unknown SQL error }
  ERRCODE_TABLEEXISTS           = 4;      { Table already exsits }
  ERRCODE_PDX10TABLE            = 5;      { Paradox 1.0 tables not supported }
  ERRCODE_UPDATEABORT           = 6;      { Update operation aborted }

  ERRCODE_DIFFSORTORDER         = 1;      { Sortorders not compatible }
  ERRCODE_DIRINUSEBYOLDVER      = 2;      { Directory in use by old version }
  ERRCODE_PDX35LDDRIVER         = 3;      { Needs Pdox 3.5 compatible language driver }

  ERRCODE_REQOPTPARAM           = 1;      { Required optional parameter missing }
  ERRCODE_INVALIDOPTPARAM       = 2;      { Optional param out-of-range or bad }

  ERRCODE_REPOSITORYCORRUPT     = 1;    { Data Repository is corrupt }
  ERRCODE_INFOBLOBCORRUPT       = 2;    { Info Blob corrupted }
  ERRCODE_SCHEMACORRUPT         = 3;    { DR Schema is corrupt }
  ERRCODE_ATTRTYPEEXISTS        = 4;    { Attribute Type exists }
  ERRCODE_INVALIDOBJTYPE        = 5;    { Invalid Object Type }
  ERRCODE_INVALIDRELATIONTYPE   = 6;    { Invalid Relation Type }
  ERRCODE_VIEWEXISTS            = 7;    { View already exists }
  ERRCODE_NOSUCHVIEW            = 8;    { No such View exists }
  ERRCODE_INVALIDRECCONSTRAINT  = 9;    { Invalid Record Constraint }
  ERRCODE_LDBCONNECTION         = 10;   { Object is in a Logical DB }
  ERRCODE_REPOSITORYEXISTS      = 11;   { Repository already exists }
  ERRCODE_NOSUCHREPOSITORY      = 12;   { Repository does not exist }
  ERRCODE_REPOSITORYDBMISSING   = 13;   { Repository database does not exist }
  ERRCODE_REPOSITORYOUTOFDATE   = 14;   { Repository info is out of date }
  ERRCODE_REPOSITORYVERSION     = 15;   { DR Version mismatch }
  ERRCODE_REPOSITORYNAME        = 16;   { Invalid Repository name }
  ERRCODE_DEPENDENTOBJECTS      = 17;   { Dependent Objects exist }
  ERRCODE_RELATIONLIMIT         = 18;   { Too many Relationships for this Object Type }
  ERRCODE_RELATIONSHIPSEXIST    = 19;   { Relationships to the Object exist }
  ERRCODE_EXCHANGEFILECORRUPT   = 20;   { Exchange File Corrupt }
  ERRCODE_EXCHANGEFILEVERSION   = 21;   { Exchange File Version Mismatch }
  ERRCODE_TYPEMISMATCH          = 22;   { Exchange File and Repository Types don't match }
  ERRCODE_OBJECTEXISTS          = 23;   { Object Exists in the Target Repository }
  ERRCODE_REPOSITORYACCESS      = 24;   { Access to Repository Denied }
  ERRCODE_REPOSITORYCREATE      = 25;   { Cannot Create Repository }
  ERRCODE_DATABASEOPENFAILED    = 26;   { Cannot Open a Database }
begin
     if Category = ERRCAT_SYSTEM then begin
        case SubCode of
             ERRCODE_SYSFILEOPEN           : Msg := GetErrorCode(Category, SubCode) +  'Cannot open a system file ';
             ERRCODE_SYSFILEIO             : Msg := GetErrorCode(Category, SubCode) +  'I/O error on a system file ';
             ERRCODE_SYSCORRUPT            : Msg := GetErrorCode(Category, SubCode) +  'Data structure corruption ';
             ERRCODE_NOCONFIGFILE          : Msg := GetErrorCode(Category, SubCode) +  'Cannot find config file ';
             ERRCODE_CFGCANNOTWRITE        : Msg := GetErrorCode(Category, SubCode) +  'Cannot write config file (READONLY) ';
             ERRCODE_CFGMULTIFILE          : Msg := GetErrorCode(Category, SubCode) +  'Initializing with different ini file ';
             ERRCODE_REENTERED             : Msg := GetErrorCode(Category, SubCode) +  'System has been illegally re-entered ';
             ERRCODE_CANTFINDIDAPI         : Msg := GetErrorCode(Category, SubCode) +  'Cannot locate IDAPIxx.DLL ';
             ERRCODE_CANTLOADIDAPI         : Msg := GetErrorCode(Category, SubCode) +  'Cannot load IDAPIxx.DLL ';
             ERRCODE_CANTLOADLIBRARY       : Msg := GetErrorCode(Category, SubCode) +  'Cannot load a service DLL ';
             ERRCODE_TEMPFILEERR           : Msg := GetErrorCode(Category, SubCode) +  'Cannot create or open temporary file ';
             ERRCODE_MULTIPLEIDAPI         : Msg := GetErrorCode(Category, SubCode) +  'Trying to load multiple IDAPIxx.DLL ';
             ERRCODE_SHAREDMEMCONFLICT     : Msg := GetErrorCode(Category, SubCode) +  'Shared memory conflict. ';
        else
        end;
        end
     else if Category = ERRCAT_NOTFOUND then begin
          case SubCode of
               ERRCODE_BOF                   : Msg := GetErrorCode(Category, SubCode) +  'Beginning of Virtual table ';
               ERRCODE_EOF                   : Msg := GetErrorCode(Category, SubCode) +  'End of Virtual table ';
               ERRCODE_RECMOVED              : Msg := GetErrorCode(Category, SubCode) +  'Fly-away ';
               ERRCODE_KEYORRECDELETED       : Msg := GetErrorCode(Category, SubCode) +  'Record Deleted/Key Modified ';
               ERRCODE_NOCURRREC             : Msg := GetErrorCode(Category, SubCode) +  'No current record ';
               ERRCODE_RECNOTFOUND           : Msg := GetErrorCode(Category, SubCode) +  'Record was not found ';
               ERRCODE_ENDOFBLOB             : Msg := GetErrorCode(Category, SubCode) +  'End of Blob reached ';
               ERRCODE_OBJNOTFOUND           : Msg := GetErrorCode(Category, SubCode) +  'Generic Not found ';
               ERRCODE_FMLMEMBERNOTFOUND     : Msg := GetErrorCode(Category, SubCode) +  'Family member not found ';
               ERRCODE_BLOBFILEMISSING       : Msg := GetErrorCode(Category, SubCode) +  '0x0a Blob file for table is missing ';
               ERRCODE_LDNOTFOUND            : Msg := GetErrorCode(Category, SubCode) +  '0x0b Language driver not found ';
          else
          end;
          end
     else if Category = ERRCAT_DATACORRUPT then begin
          case SubCode of
               ERRCODE_HEADERCORRUPT         : Msg := GetErrorCode(Category, SubCode) +  'Corrupt Header ';
               ERRCODE_FILECORRUPT           : Msg := GetErrorCode(Category, SubCode) +  'File corrupt - other than header ';
               ERRCODE_MEMOCORRUPT           : Msg := GetErrorCode(Category, SubCode) +  'Memo file corrupted ';
               ERRCODE_BMPCORRUPT            : Msg := GetErrorCode(Category, SubCode) +  'BitMap is corrupt (Internal error) ';
               ERRCODE_INDEXCORRUPT          : Msg := GetErrorCode(Category, SubCode) +  'Index is corrupt ';
               ERRCODE_CORRUPTLOCKFILE       : Msg := GetErrorCode(Category, SubCode) +  'Corrupt lock file ';
               ERRCODE_FAMFILEINVALID        : Msg := GetErrorCode(Category, SubCode) +  'Corrupt family file ';
               ERRCODE_VALFILECORRUPT        : Msg := GetErrorCode(Category, SubCode) +  'Val file is missing or corrupt ';
               ERRCODE_FOREIGNINDEX          : Msg := GetErrorCode(Category, SubCode) +  'Index is in a foreign format - import first ';
          else
          end;
          end
     else if Category = ERRCAT_IO then begin
          case SubCode of
               ERRCODE_READERR               : Msg := GetErrorCode(Category, SubCode) +  'Read failure (not expected) ';
               ERRCODE_WRITEERR              : Msg := GetErrorCode(Category, SubCode) +  'Write failure (not expected) ';
               ERRCODE_DIRNOACCESS           : Msg := GetErrorCode(Category, SubCode) +  'No access to dir ';
               ERRCODE_FILEDELETEFAIL        : Msg := GetErrorCode(Category, SubCode) +  'File delete failed ';
               ERRCODE_FILENOACCESS          : Msg := GetErrorCode(Category, SubCode) +  'No access to file ';
               ERRCODE_ACCESSDISABLED        : Msg := GetErrorCode(Category, SubCode) +  'Access to table disabled (previous error) ';
          else
          end;
          end
     else if Category = ERRCAT_LIMIT then begin
          case SubCode of
               ERRCODE_NOMEMORY              : Msg := GetErrorCode(Category, SubCode) +  '이 작업을 수행할 메모리가 부족합니다.';
               ERRCODE_NOFILEHANDLES         : Msg := GetErrorCode(Category, SubCode) +  '파일을 열 수 있는 HANDLE이 부족합니다.';
               ERRCODE_NODISKSPACE           : Msg := GetErrorCode(Category, SubCode) +  '디스크 용량이 부족합니다.';
               ERRCODE_NOTEMPTBLSPACE        : Msg := GetErrorCode(Category, SubCode) +  '임시 테이블을 사용할 수 있는 한계를 초과했습니다.';
               ERRCODE_RECTOOBIG             : Msg := GetErrorCode(Category, SubCode) +  '테이블에 입력될 수 있는 자료수를 초과하였습니다.';
               ERRCODE_CURSORLIMIT           : Msg := GetErrorCode(Category, SubCode) +  'Too many open cursors ';
               ERRCODE_TABLEFULL             : Msg := GetErrorCode(Category, SubCode) +  '테이블이 꽉 찼습니다.';
               ERRCODE_WSSESLIMIT            : Msg := GetErrorCode(Category, SubCode) +  'Too many sessions from this WS ';
               ERRCODE_SERNUMLIMIT           : Msg := GetErrorCode(Category, SubCode) +  'Serial number limit (paradox) ';
               ERRCODE_INTERNALLIMIT         : Msg := GetErrorCode(Category, SubCode) +  '0x0a Some internal limit (see context) ';
               ERRCODE_OPENTBLLIMIT          : Msg := GetErrorCode(Category, SubCode) +  '테이블을 열수 있는 한계를 초과하였습니다.';
               ERRCODE_TBLCURSORLIMIT        : Msg := GetErrorCode(Category, SubCode) +  '테이블 당 열수 있는 CURSOR를 초과하였습니다.';
               ERRCODE_RECLOCKLIMIT          : Msg := GetErrorCode(Category, SubCode) +  '테이블에 너무 많은 자료들이 LOCK 되어 있습니다.';
               ERRCODE_CLIENTSLIMIT          : Msg := GetErrorCode(Category, SubCode) +  '사용 가능한 CLIENT 수를 초과하였습니다';
               ERRCODE_INDEXLIMIT            : Msg := GetErrorCode(Category, SubCode) +  '테이블 생성시 너무 많은 인덱스가 설정되었습니다.';
               ERRCODE_SESSIONSLIMIT         : Msg := GetErrorCode(Category, SubCode) +  '세션이 너무 많습니다.';
               ERRCODE_DBLIMIT               : Msg := GetErrorCode(Category, SubCode) +  '데이타 베이스가 너무 많습니다.';
               ERRCODE_PASSWORDLIMIT         : Msg := GetErrorCode(Category, SubCode) +  '0x12 Too many passwords ';
               ERRCODE_DRIVERLIMIT           : Msg := GetErrorCode(Category, SubCode) +  '0x13 Too many active drivers ';
               ERRCODE_FLDLIMIT              : Msg := GetErrorCode(Category, SubCode) +  '테이블로 생성할 수 있는 필드 수가 너무 많습니다.';
               ERRCODE_TBLLOCKLIMIT          : Msg := GetErrorCode(Category, SubCode) +  '너무 많은 테이블이 LOCK 되어 있습니다.';
               ERRCODE_OPENBLOBLIMIT         : Msg := GetErrorCode(Category, SubCode) +  '0x16 Too many open blobs ';
               ERRCODE_LOCKFILELIMIT         : Msg := GetErrorCode(Category, SubCode) +  'LOCK 되어 있는 FILE이 너무 큽니다.';
               ERRCODE_OPENQRYLIMIT          : Msg := GetErrorCode(Category, SubCode) +  '열려져 있는 QUERY가 너무 많습니다.';
               ERRCODE_THREADLIMIT           : Msg := GetErrorCode(Category, SubCode) +  'CLIENT에 너무 많은 THREAD가 실행중입니다.';
               ERRCODE_BLOBLIMIT             : Msg := GetErrorCode(Category, SubCode) +  '0x1a Too many blobs ';
               ERRCODE_PDX50NAMELIMIT        : Msg := GetErrorCode(Category, SubCode) +  '0x1b Pathname is too long for a Paradox 5.0 or less table ';
               ERRCODE_ROWFETCHLIMIT         : Msg := GetErrorCode(Category, SubCode) +  '0x1c Row fetch limit ';
               ERRCODE_LONGNAMENOTALLOWED    : Msg := GetErrorCode(Category, SubCode) +  '0x1d Long name is not allowed for this tableversion ';
               ERRCODE_NOSHAREDMEMORY        : Msg := GetErrorCode(Category, SubCode) +  '이 작업을 수행할 공유 메모리 영역이 부족합니다.';
          else
          end;
          end
     else if Category = ERRCAT_INTEGRITY then begin
          case SubCode of
               ERRCODE_KEYVIOL               : Msg := GetErrorCode(Category, SubCode) +  '동일한 자료가 입력되어 있습니다.';
               ERRCODE_MINVALERR             : Msg := GetErrorCode(Category, SubCode) +  '너무 작은 값이 입력되었습니다.';
               ERRCODE_MAXVALERR             : Msg := GetErrorCode(Category, SubCode) +  '너무 큰 값이 입력되었습니다.';
               ERRCODE_REQDERR               : Msg := GetErrorCode(Category, SubCode) +  '필수 항목이 입력되지 않았습니다.';
               ERRCODE_FORIEGNKEYERR         : Msg := GetErrorCode(Category, SubCode) +  'Master record missing ';
               ERRCODE_DETAILRECORDSEXIST    : Msg := GetErrorCode(Category, SubCode) +  '다른 자료와 연결되어 있어 이 자료를 수정하거나 삭제할 수 없습니다.';
               ERRCODE_MASTERTBLLEVEL        : Msg := GetErrorCode(Category, SubCode) +  'Master Table Level is incorrect ';
               ERRCODE_LOOKUPTABLEERR        : Msg := GetErrorCode(Category, SubCode) +  '필드 값이 잘못 입력되었습니다.';
               ERRCODE_LOOKUPTBLOPENERR      : Msg := GetErrorCode(Category, SubCode) +  '테이블을 열 수 없습니다.';
               ERRCODE_DETAILTBLOPENERR      : Msg := GetErrorCode(Category, SubCode) +  '0x0a Detail Table Open failed ';
               ERRCODE_MASTERTBLOPENERR      : Msg := GetErrorCode(Category, SubCode) +  '0x0b Master Table Open failed ';
               ERRCODE_FIELDISBLANK          : Msg := GetErrorCode(Category, SubCode) +  '필수 항목이 입력되지 않았습니다.';
               ERRCODE_MASTEREXISTS          : Msg := GetErrorCode(Category, SubCode) +  '0x0d Master Table exists ';
               ERRCODE_MASTERTBLOPEN         : Msg := GetErrorCode(Category, SubCode) +  '0x0e Master Table is open ';
               ERRCODE_DETAILTABLESEXIST     : Msg := GetErrorCode(Category, SubCode) +  '0x0f Detail Tables exist ( cannot delete, rename ... ) ';
               ERRCODE_DETAILRECEXISTEMPTY   : Msg := GetErrorCode(Category, SubCode) +  '0x10 Cannot empty because details exist ';
               ERRCODE_MASTERREFERENCEERR    : Msg := GetErrorCode(Category, SubCode) +  '0x11 Cannot modify while adding self referencing Referential Integrity ';
               ERRCODE_DETAILTBLOPEN         : Msg := GetErrorCode(Category, SubCode) +  '0x12 Detail Table is opened ';
               ERRCODE_DEPENDENTSMUSTBEEMPTY : Msg := GetErrorCode(Category, SubCode) +  '0x13 Cannot make a master a detail of another table if its details are not empty';
               ERRCODE_RINTREQINDEX          : Msg := GetErrorCode(Category, SubCode) +  '0x14 Ref. integrity fields must be indexed ';
               ERRCODE_LINKEDTBLPROTECTED    : Msg := GetErrorCode(Category, SubCode) +  '테이블이 보호 상태에 있습니다.';
               ERRCODE_FIELDMULTILINKED      : Msg := GetErrorCode(Category, SubCode) +  '0x16 Field has more than one master ';
               ERRCODE_EXPRVALERR            : Msg := GetErrorCode(Category, SubCode) +  '0x17 Expr val check failed ';
          else
          end;
          end
     else if Category = ERRCAT_INVALIDREQ then begin
          case SubCode of
               ERRCODE_OUTOFRANGE            : Msg := GetErrorCode(Category, SubCode) +  '제한된 필드 범위를 벗어났습니다.';
               ERRCODE_INVALIDPARAM          : Msg := GetErrorCode(Category, SubCode) +  '파라메터가 잘못 정의 되었습니다.';
               ERRCODE_INVALIDFILENAME       : Msg := GetErrorCode(Category, SubCode) +  '파일 이름이 적절하지 않습니다.';
               ERRCODE_NOSUCHFILE            : Msg := GetErrorCode(Category, SubCode) +  '파일이 없습니다.';
               ERRCODE_INVALIDOPTION         : Msg := GetErrorCode(Category, SubCode) +  'Invalid option for a parameter ';
               ERRCODE_INVALIDHNDL           : Msg := GetErrorCode(Category, SubCode) +  'Invalid handle to the function ';
               ERRCODE_UNKNOWNTBLTYPE        : Msg := GetErrorCode(Category, SubCode) +  'Table type given not known ';
               ERRCODE_UNKNOWNFILE           : Msg := GetErrorCode(Category, SubCode) +  'Dont know how to open file ';
               ERRCODE_PRIMARYKEYREDEFINE    : Msg := GetErrorCode(Category, SubCode) +  'Cannot redefine primary key ';
               ERRCODE_INVALIDRINTDESCNUM    : Msg := GetErrorCode(Category, SubCode) +  '0x0a Cannot change this RINTDesc ';
               ERRCODE_KEYFLDTYPEMISMATCH    : Msg := GetErrorCode(Category, SubCode) +  '0x0b Foreign & Primary Key Mismatch ';
               ERRCODE_INVALIDMODIFYREQUEST  : Msg := GetErrorCode(Category, SubCode) +  '0x0c Invalid modify request ';
               ERRCODE_NOSUCHINDEX           : Msg := GetErrorCode(Category, SubCode) +  '0x0d Index does not exist ';
               ERRCODE_INVALIDBLOBOFFSET     : Msg := GetErrorCode(Category, SubCode) +  '0x0e Invalid Offset into the Blob ';
               ERRCODE_INVALIDDESCNUM        : Msg := GetErrorCode(Category, SubCode) +  '0x0f Invalid descriptor number ';
               ERRCODE_INVALIDFLDTYPE        : Msg := GetErrorCode(Category, SubCode) +  '0x10 Invalid field type ';
               ERRCODE_INVALIDFLDDESC        : Msg := GetErrorCode(Category, SubCode) +  '0x11 Invalid field descriptor ';
               ERRCODE_INVALIDFLDXFORM       : Msg := GetErrorCode(Category, SubCode) +  '0x12 Invalid field transform ';
               ERRCODE_INVALIDRECSTRUCT      : Msg := GetErrorCode(Category, SubCode) +  '0x13 Invalid record structure ';
               ERRCODE_INVALIDDESC           : Msg := GetErrorCode(Category, SubCode) +  '0x14 Generic: invalid descriptor ';
               ERRCODE_INVALIDINDEXSTRUCT    : Msg := GetErrorCode(Category, SubCode) +  '0x15 Invalid array of indexes descriptors ';
               ERRCODE_INVALIDVCHKSTRUCT     : Msg := GetErrorCode(Category, SubCode) +  '0x16 Invalid array of  val. check descriptors ';
               ERRCODE_INVALIDRINTSTRUCT     : Msg := GetErrorCode(Category, SubCode) +  '0x17 Invalid array of ref. integrity descriptors ';
               ERRCODE_INVALIDRESTRTBLORDER  : Msg := GetErrorCode(Category, SubCode) +  '0x18 Invalid ordering of tables during restructure ';
               ERRCODE_NAMENOTUNIQUE         : Msg := GetErrorCode(Category, SubCode) +  '0x19 Name not unique in this context ';
               ERRCODE_INDEXNAMEREQUIRED     : Msg := GetErrorCode(Category, SubCode) +  '0x1a Index name required ';
               ERRCODE_INVALIDSESHANDLE      : Msg := GetErrorCode(Category, SubCode) +  '0x1b Invalid ses handle ';
               ERRCODE_INVALIDRESTROP        : Msg := GetErrorCode(Category, SubCode) +  '0x1c Invalid restructure operation ';
               ERRCODE_UNKNOWNDRIVER         : Msg := GetErrorCode(Category, SubCode) +  '0x1d Driver not known to system ';
               ERRCODE_UNKNOWNDB             : Msg := GetErrorCode(Category, SubCode) +  '0x1e Unknown db ';
               ERRCODE_INVALIDPASSWORD       : Msg := GetErrorCode(Category, SubCode) +  '0x1f Invalid password given ';
               ERRCODE_NOCALLBACK            : Msg := GetErrorCode(Category, SubCode) +  '0x20 No callback function ';
               ERRCODE_INVALIDCALLBACKBUFLEN : Msg := GetErrorCode(Category, SubCode) +  '0x21 Invalid callback buffer length ';
               ERRCODE_INVALIDDIR            : Msg := GetErrorCode(Category, SubCode) +  '0x22 Invalid directory ';
               ERRCODE_INVALIDXLATION        : Msg := GetErrorCode(Category, SubCode) +  '0x23 Translate Error - Translate DID NOT happen ';
               ERRCODE_DIFFERENTTABLES       : Msg := GetErrorCode(Category, SubCode) +  '0x24 Cannot Set Cursor of one Table to another ';
               ERRCODE_INVALIDBOOKMARK       : Msg := GetErrorCode(Category, SubCode) +  '0x25 Bookmarks does not match table, etc. ';
               ERRCODE_INVALIDINDEXNAME      : Msg := GetErrorCode(Category, SubCode) +  '0x26 Index/Tag Name is invalid ';
               ERRCODE_INVALIDIDXDESC        : Msg := GetErrorCode(Category, SubCode) +  '0x27 Invalid index descriptor ';
               ERRCODE_NOSUCHTABLE           : Msg := GetErrorCode(Category, SubCode) +  '0x28 No such table ';
               ERRCODE_USECOUNT              : Msg := GetErrorCode(Category, SubCode) +  '0x29 Table has too many users ';
               ERRCODE_INVALIDKEY            : Msg := GetErrorCode(Category, SubCode) +  '0x2a Key does not pass filter condition ';
               ERRCODE_INDEXEXISTS           : Msg := GetErrorCode(Category, SubCode) +  '0x2b Index already exists ';
               ERRCODE_INDEXOPEN             : Msg := GetErrorCode(Category, SubCode) +  '0x2c Index is open ';
               ERRCODE_INVALIDBLOBLEN        : Msg := GetErrorCode(Category, SubCode) +  '0x2d Invalid Blob Length ';
               ERRCODE_INVALIDBLOBHANDLE     : Msg := GetErrorCode(Category, SubCode) +  '0x2e Invalid Blob handle (in record buffer) ';
               ERRCODE_TABLEOPEN             : Msg := GetErrorCode(Category, SubCode) +  '0x2f Table is open ';
               ERRCODE_NEEDRESTRUCTURE       : Msg := GetErrorCode(Category, SubCode) +  '0x30 Need to do (hard) restructure ';
               ERRCODE_INVALIDMODE           : Msg := GetErrorCode(Category, SubCode) +  '0x31 Invalid mode ';
               ERRCODE_CANNOTCLOSE           : Msg := GetErrorCode(Category, SubCode) +  '0x32 Cannot close index ';
               ERRCODE_ACTIVEINDEX           : Msg := GetErrorCode(Category, SubCode) +  '0x33 Index is being used to order tbl ';
               ERRCODE_INVALIDUSRPASS        : Msg := GetErrorCode(Category, SubCode) +  '0x34 Bad user name or password ';
               ERRCODE_MULTILEVELCASCADE     : Msg := GetErrorCode(Category, SubCode) +  '0x35 Multi level Cascade not supported ';
               ERRCODE_INVALIDFIELDNAME      : Msg := GetErrorCode(Category, SubCode) +  '0x36 Invalid field name ';
               ERRCODE_INVALIDTABLENAME      : Msg := GetErrorCode(Category, SubCode) +  '0x37 Invalid table name ';
               ERRCODE_INVALIDLINKEXPR       : Msg := GetErrorCode(Category, SubCode) +  '0x38 Invalid linked cursor expression ';
               ERRCODE_NAMERESERVED          : Msg := GetErrorCode(Category, SubCode) +  '0x39 Name is reserved ';
               ERRCODE_INVALIDFILEEXTN       : Msg := GetErrorCode(Category, SubCode) +  '0x3a Invalid file extention ';
               ERRCODE_INVALIDLANGDRV        : Msg := GetErrorCode(Category, SubCode) +  '0x3b Invalid language driver ';
               ERRCODE_ALIASNOTOPEN          : Msg := GetErrorCode(Category, SubCode) +  '0x3c Requested alias in not open ';
               ERRCODE_INCOMPATRECSTRUCTS    : Msg := GetErrorCode(Category, SubCode) +  '0x3d Incompatible record structures ';
               ERRCODE_RESERVEDDOSNAME       : Msg := GetErrorCode(Category, SubCode) +  '0x3e Reserved dos name ';
               ERRCODE_DESTMUSTBEINDEXED     : Msg := GetErrorCode(Category, SubCode) +  '0x3f Destination must be indexed ';
               ERRCODE_INVALIDINDEXTYPE      : Msg := GetErrorCode(Category, SubCode) +  '0x40 Invalid index type ';
               ERRCODE_LANGDRVMISMATCH       : Msg := GetErrorCode(Category, SubCode) +  '0x41 Language driver of table and index do not match ';
               ERRCODE_NOSUCHFILTER          : Msg := GetErrorCode(Category, SubCode) +  '0x42 Filter handle is invalid ';
               ERRCODE_INVALIDFILTER         : Msg := GetErrorCode(Category, SubCode) +  '0x43 Invalid filter ';

               ERRCODE_INVALIDTABLECREATE    : Msg := GetErrorCode(Category, SubCode) +  '0x44 Bad table create request (exact prob unknown) ';
               ERRCODE_INVALIDTABLEDELETE    : Msg := GetErrorCode(Category, SubCode) +  '0x45 Bad table delete request (exact prob unknown) ';
               ERRCODE_INVALIDINDEXCREATE    : Msg := GetErrorCode(Category, SubCode) +  '0x46 Bad index create request (exact prob unknown) ';
               ERRCODE_INVALIDINDEXDELETE    : Msg := GetErrorCode(Category, SubCode) +  '0x47 Bad index delete request (exact prob unknown) ';
               ERRCODE_INVALIDTABLE          : Msg := GetErrorCode(Category, SubCode) +  '0x48 Invalid table name specified ';
               ERRCODE_MULTIRESULTS          : Msg := GetErrorCode(Category, SubCode) +  '0X49 Multi results ';
               ERRCODE_INVALIDTIME           : Msg := GetErrorCode(Category, SubCode) +  '0X4A Multi results ';
               ERRCODE_INVALIDDATE           : Msg := GetErrorCode(Category, SubCode) +  '0X4B Multi results ';
               ERRCODE_INVALIDTIMESTAMP      : Msg := GetErrorCode(Category, SubCode) +  '0X4C Multi results ';
               ERRCODE_DIFFERENTPATH         : Msg := GetErrorCode(Category, SubCode) +  '0X4d Tables in different paths ';
               ERRCODE_MISMATCHARGS          : Msg := GetErrorCode(Category, SubCode) +  '0x4e MisMatch in the # of arguments ';
               ERRCODE_FUNCTIONNOTFOUND      : Msg := GetErrorCode(Category, SubCode) +  '0x4f Loaderlib cant find a func in the DLL (bad version?) ';
               ERRCODE_MUSTUSEBASEORDER      : Msg := GetErrorCode(Category, SubCode) +  '0x50 Must use baseorder for this operation ';
               ERRCODE_INVALIDPROCEDURENAME  : Msg := GetErrorCode(Category, SubCode) +  '0x51 Invalid procedure name ';
               ERRCODE_INVALIDFLDMAP         : Msg := GetErrorCode(Category, SubCode) +  '0x52 invalid field map ';
          else
          end;
          end
     else if Category = ERRCAT_LOCKCONFLICT then begin
          case SubCode of
               ERRCODE_LOCKED                : Msg := GetErrorCode(Category, SubCode) +  'LOCKED';
               ERRCODE_UNLOCKFAILED          : Msg := GetErrorCode(Category, SubCode) +  'UNLOCK FAILED';
               ERRCODE_FILEBUSY              : Msg := GetErrorCode(Category, SubCode) +  'FILE BUSY';
               ERRCODE_DIRBUSY               : Msg := GetErrorCode(Category, SubCode) +  'DIRECTORY BUSY';
               ERRCODE_FILELOCKED            : Msg := GetErrorCode(Category, SubCode) +  'FILE LOCKED';
               ERRCODE_DIRLOCKED             : Msg := GetErrorCode(Category, SubCode) +  'DIRECTORY LOCKED';
               ERRCODE_ALREADYLOCKED         : Msg := GetErrorCode(Category, SubCode) +  'ALREADYLOCKED';
               ERRCODE_NOTLOCKED             : Msg := GetErrorCode(Category, SubCode) +  'NOTLOCKED';
               ERRCODE_LOCKTIMEOUT           : Msg := GetErrorCode(Category, SubCode) +  'LOCK TIMEOUT';
               ERRCODE_GROUPLOCKED           : Msg := GetErrorCode(Category, SubCode) +  'GROUPLOCKED';
               ERRCODE_LOSTTBLLOCK           : Msg := GetErrorCode(Category, SubCode) +  'LOSTTBLLOCK';
               ERRCODE_LOSTEXCLACCESS        : Msg := GetErrorCode(Category, SubCode) +  'LOSTEXCLACCESS';
               ERRCODE_NEEDEXCLACCESS        : Msg := GetErrorCode(Category, SubCode) +  'NEEDEXCLACCESS';
               ERRCODE_RECGROUPCONFLICT      : Msg := GetErrorCode(Category, SubCode) +  'RECGROUPCONFLICT';
               ERRCODE_DEADLOCK              : Msg := GetErrorCode(Category, SubCode) +  'DEAD LOCK';
               ERRCODE_ACTIVETRAN            : Msg := GetErrorCode(Category, SubCode) +  'ACTIVETRAN';
               ERRCODE_NOACTIVETRAN          : Msg := GetErrorCode(Category, SubCode) +  'NOACTIVETRAN';
               ERRCODE_RECLOCKFAILED         : Msg := GetErrorCode(Category, SubCode) +  'RECLOCKFAILED';
               ERRCODE_OPTRECLOCKFAILED      : Msg := GetErrorCode(Category, SubCode) +  'OPTRECLOCKFAILED';
               ERRCODE_OPTRECLOCKRECDEL      : Msg := GetErrorCode(Category, SubCode) +  'OPTRECLOCKRECDEL';
               ERRCODE_LOCKEDRECS            : Msg := GetErrorCode(Category, SubCode) +  'LOCKEDRECS';
               ERRCODE_NEEDWRITELOCK         : Msg := GetErrorCode(Category, SubCode) +  'NEEDWRITELOCK';
               ERRCODE_ENLISTFAILED          : Msg := GetErrorCode(Category, SubCode) +  'ENLISTFAILED';
          else
          end;
          end
     else if Category = ERRCAT_SECURITY then begin
          case SubCode of
               ERRCODE_NOTSUFFFIELDRIGHTS    : Msg := GetErrorCode(Category, SubCode) +  'Not sufficient field  rights for operation ';
               ERRCODE_NOTSUFFTABLERIGHTS    : Msg := GetErrorCode(Category, SubCode) +  'Not sufficient table  rights for operation ';
               ERRCODE_NOTSUFFFAMILYRIGHTS   : Msg := GetErrorCode(Category, SubCode) +  'Not sufficient family rights for operation ';
               ERRCODE_READONLYDIR           : Msg := GetErrorCode(Category, SubCode) +  'Is a read-only directory ';
               ERRCODE_READONLYDB            : Msg := GetErrorCode(Category, SubCode) +  'Database is read-only ';
               ERRCODE_READONLYFLD           : Msg := GetErrorCode(Category, SubCode) +  'Trying to modify read-only field ';
               ERRCODE_TBLENCRYPTED          : Msg := GetErrorCode(Category, SubCode) +  'Table is encrypted (dBASE only) ';
               ERRCODE_NOTSUFFSQLRIGHTS      : Msg := GetErrorCode(Category, SubCode) +  'Not sufficient sql rights for operation ';
          else
          end;
          end
     else if Category = ERRCAT_INVALIDCONTEXT then begin
          case SubCode of
               ERRCODE_NOTABLOB              : Msg := GetErrorCode(Category, SubCode) +  'Field is not a blob ';
               ERRCODE_BLOBOPENED            : Msg := GetErrorCode(Category, SubCode) +  'Blob already opened ';
               ERRCODE_BLOBNOTOPENED         : Msg := GetErrorCode(Category, SubCode) +  'Blob not opened ';
               ERRCODE_NA                    : Msg := GetErrorCode(Category, SubCode) +  'Operation not applicable ';
               ERRCODE_NOTINDEXED            : Msg := GetErrorCode(Category, SubCode) +  'Table is not indexed ';
               ERRCODE_NOTINITIALIZED        : Msg := GetErrorCode(Category, SubCode) +  'Engine not initialized ';
               ERRCODE_MULTIPLEINIT          : Msg := GetErrorCode(Category, SubCode) +  'Attempt to re-initialize engine ';
               ERRCODE_NOTSAMESESSION        : Msg := GetErrorCode(Category, SubCode) +  'Attempt to mix objs from diff ses ';
               ERRCODE_PDXDRIVERNOTACTIVE    : Msg := GetErrorCode(Category, SubCode) +  'Paradox driver not active ';
               ERRCODE_DRIVERNOTLOADED       : Msg := GetErrorCode(Category, SubCode) +  '0x0a Driver not loaded ';
               ERRCODE_TABLEREADONLY         : Msg := GetErrorCode(Category, SubCode) +  '0x0b Table is read only ';
               ERRCODE_NOASSOCINDEX          : Msg := GetErrorCode(Category, SubCode) +  '0x0c No index associated with the cursor ';
               ERRCODE_HASOPENCURSORS        : Msg := GetErrorCode(Category, SubCode) +  '0x0d Has open cursors ';
               ERRCODE_NOTABLESUPPORT        : Msg := GetErrorCode(Category, SubCode) +  '0x0e Op cannot be done on this table ';
               ERRCODE_INDEXREADONLY         : Msg := GetErrorCode(Category, SubCode) +  '0x0f Index is read only ';
               ERRCODE_NOUNIQUERECS          : Msg := GetErrorCode(Category, SubCode) +  '0x10 Records are not unique ';
               ERRCODE_NOTCURSESSION         : Msg := GetErrorCode(Category, SubCode) +  '0x11 Not the current/active session ';
               ERRCODE_INVALIDKEYWORD        : Msg := GetErrorCode(Category, SubCode) +  '0x12 Invalid use of keyword. ';
               ERRCODE_CONNECTINUSE          : Msg := GetErrorCode(Category, SubCode) +  '0x13 Connection in use ';
               ERRCODE_CONNECTNOTSHARED      : Msg := GetErrorCode(Category, SubCode) +  '0x14 Passthru SQL connection not share ';
          else
          end;
          end
     else if Category = ERRCAT_OS then begin
          case SubCode of
               ERRCODE_OSEINVFNC             : Msg := GetErrorCode(Category, SubCode) +  'Invalid function number ';
               ERRCODE_OSENOENT              : Msg := GetErrorCode(Category, SubCode) +  'No such file or directory ';
               ERRCODE_OSENOPATH             : Msg := GetErrorCode(Category, SubCode) +  'Path not found ';
               ERRCODE_OSEMFILE              : Msg := GetErrorCode(Category, SubCode) +  'Too many open files ';
               ERRCODE_OSEACCES              : Msg := GetErrorCode(Category, SubCode) +  'Permission denied ';
               ERRCODE_OSEBADF               : Msg := GetErrorCode(Category, SubCode) +  'Bad file number ';
               ERRCODE_OSECONTR              : Msg := GetErrorCode(Category, SubCode) +  'Memory blocks destroyed ';
               ERRCODE_OSENOMEM              : Msg := GetErrorCode(Category, SubCode) +  'Not enough core ';
               ERRCODE_OSEINVMEM             : Msg := GetErrorCode(Category, SubCode) +  'Invalid memory block address ';
               ERRCODE_OSEINVENV             : Msg := GetErrorCode(Category, SubCode) +  '0x0a Invalid environment ';
               ERRCODE_OSEINVFMT             : Msg := GetErrorCode(Category, SubCode) +  '0x0b Invalid format ';
               ERRCODE_OSEINVACC             : Msg := GetErrorCode(Category, SubCode) +  '0x0c Invalid access code ';
               ERRCODE_OSEINVDAT             : Msg := GetErrorCode(Category, SubCode) +  '0x0d Invalid data ';
               ERRCODE_OSENODEV              : Msg := GetErrorCode(Category, SubCode) +  '0x0f No such device ';
               ERRCODE_OSECURDIR             : Msg := GetErrorCode(Category, SubCode) +  '0x10 Attempt to remove curdir ';
               ERRCODE_OSENOTSAM             : Msg := GetErrorCode(Category, SubCode) +  '0x11 Not same device ';
               ERRCODE_OSENMFILE             : Msg := GetErrorCode(Category, SubCode) +  '0x12 No more files ';
               ERRCODE_OSEINVAL              : Msg := GetErrorCode(Category, SubCode) +  '0x13 Invalid argument ';
               ERRCODE_OSE2BIG               : Msg := GetErrorCode(Category, SubCode) +  '0x14 Arg list too long ';
               ERRCODE_OSENOEXEC             : Msg := GetErrorCode(Category, SubCode) +  '0x15 Exec format error ';
               ERRCODE_OSEXDEV               : Msg := GetErrorCode(Category, SubCode) +  '0x16 Cross-device link ';
               ERRCODE_OSEDOM                : Msg := GetErrorCode(Category, SubCode) +  '0x21 Math argument ';
               ERRCODE_OSERANGE              : Msg := GetErrorCode(Category, SubCode) +  '0x22 Result to large ';
               ERRCODE_OSEEXIST              : Msg := GetErrorCode(Category, SubCode) +  '0x23 File already exists ';
               ERRCODE_OSUNKNOWN             : Msg := GetErrorCode(Category, SubCode) +  '0x27 Unkown | illegal error from rtl ';

               ERRCODE_OSSHAREVIOL           : Msg := GetErrorCode(Category, SubCode) +  '0x32 Share viol, ext. err 0x20 ';
               ERRCODE_OSLOCKVIOL            : Msg := GetErrorCode(Category, SubCode) +  '0x33 Lock viol, ext. err 0x21 ';
               ERRCODE_OSINT24FAIL           : Msg := GetErrorCode(Category, SubCode) +  '0x34 INT24 called ';
               ERRCODE_OSDRIVENOTREADY       : Msg := GetErrorCode(Category, SubCode) +  '0x35 Drive not ready ';

               ERRCODE_NOTEXACT              : Msg := GetErrorCode(Category, SubCode) +  '0x64 Not exact read/write ';
               ERRCODE_OSNETERR              : Msg := GetErrorCode(Category, SubCode) +  '0x65 Generic network error ';
               ERRCODE_OSUNKNOWNSRVERR       : Msg := GetErrorCode(Category, SubCode) +  '0x66 Error from file server ';
               ERRCODE_SERVERNOMEMORY        : Msg := GetErrorCode(Category, SubCode) +  '0x67 Server out of memory ';
               ERRCODE_OSALREADYLOCKED       : Msg := GetErrorCode(Category, SubCode) +  '0x68 Record already locked (by you) ';
               ERRCODE_OSNOTLOCKED           : Msg := GetErrorCode(Category, SubCode) +  '0x69 Record not locked ';
               ERRCODE_NOSERVERSW            : Msg := GetErrorCode(Category, SubCode) +  '0x6a Server software not running the workstation/server ';
          else
          end;
          end
     else if Category = ERRCAT_NETWORK then begin
          case SubCode of
               ERRCODE_NETINITERR            : Msg := GetErrorCode(Category, SubCode) +  'Net init failed ';
               ERRCODE_NETUSERLIMIT          : Msg := GetErrorCode(Category, SubCode) +  'Net user limit exceeded ';
               ERRCODE_NETFILEVERSION        : Msg := GetErrorCode(Category, SubCode) +  'Wrong net file version ';
               ERRCODE_NETFILELOCKED         : Msg := GetErrorCode(Category, SubCode) +  'Not able to lock net file ';
               ERRCODE_DIRNOTPRIVATE         : Msg := GetErrorCode(Category, SubCode) +  'ERROR Category[';
               ERRCODE_NETMULTIPLE           : Msg := GetErrorCode(Category, SubCode) +  'Multiple net files in use ';
               ERRCODE_NETUNKNOWN            : Msg := GetErrorCode(Category, SubCode) +  'Unknown net error ';
               ERRCODE_SHAREDFILE            : Msg := GetErrorCode(Category, SubCode) +  'Cannot access a shared file ';
               ERRCODE_SHARENOTLOADED        : Msg := GetErrorCode(Category, SubCode) +  'Share not loaded ';
               ERRCODE_NOTONANETWORK         : Msg := GetErrorCode(Category, SubCode) +  '0x0a Not an Network ';
               ERRCODE_SQLCOMMLOST           : Msg := GetErrorCode(Category, SubCode) +  '0x0b Lost Communication with SQL server ';
               ERRCODE_SERVERCOMMLOST        : Msg := GetErrorCode(Category, SubCode) +  '0x0c Lost Communication with IDAPI server ';
               ERRCODE_SQLSERVERNOTFOUND     : Msg := GetErrorCode(Category, SubCode) +  '0x0d SQL Server not found ';
               ERRCODE_SERVERNOTFOUND        : Msg := GetErrorCode(Category, SubCode) +  '0x0e SQL Server not found ';
          else
          end;
          end
     else if Category = ERRCAT_DRIVER then begin
          case SubCode of
               ERRCODE_WRONGDRVNAME          : Msg := GetErrorCode(Category, SubCode) +  'Wrong driver name ';
               ERRCODE_WRONGSYSVER           : Msg := GetErrorCode(Category, SubCode) +  'Wrong system version ';
               ERRCODE_WRONGDRVVER           : Msg := GetErrorCode(Category, SubCode) +  'Wrong driver version ';
               ERRCODE_WRONGDRVTYPE          : Msg := GetErrorCode(Category, SubCode) +  'Wrong driver type ';
               ERRCODE_CANNOTLOADDRV         : Msg := GetErrorCode(Category, SubCode) +  'Can not load driver ';
               ERRCODE_CANNOTLOADLDDRV       : Msg := GetErrorCode(Category, SubCode) +  'Can not load language driver ';
               ERRCODE_VENDINITFAIL          : Msg := GetErrorCode(Category, SubCode) +  'Vendor init failure ';
               ERRCODE_DRIVERRESTRICTED      : Msg := GetErrorCode(Category, SubCode) +  'Client not enabled for this driver ';
          else
          end;
          end
     else if Category = ERRCAT_QUERY then begin
          end
     else if Category = ERRCAT_CAPABILITY then begin
          case SubCode of
               ERRCODE_NOTSUPPORTED          : Msg := GetErrorCode(Category, SubCode) +  'Capability not supported ';
               ERRCODE_NIY                   : Msg := GetErrorCode(Category, SubCode) +  'Not Implemented Yet ';
               ERRCODE_TABLESQL              : Msg := GetErrorCode(Category, SubCode) +  'Cannot access SQL replica ';
               ERRCODE_SEARCHCOLREQD         : Msg := GetErrorCode(Category, SubCode) +  'Searchable (Non-blob column) required ';
               ERRCODE_NOMULTCONNECT         : Msg := GetErrorCode(Category, SubCode) +  'Multiple connections not supported ';
               ERRCODE_NODBASEEXPR           : Msg := GetErrorCode(Category, SubCode) +  'Full dBASE Expressions not supported ';
               ERRCODE_NONESTEDTRAN          : Msg := GetErrorCode(Category, SubCode) +  'Nested transactions not supported ';
          else
          end;
          end
     else if Category = ERRCAT_CONFIG then begin
          case SubCode of
               ERRCODE_INVALIDDBSPEC         : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_UNKNOWNDBTYPE         : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_INVALIDSYSDATA        : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_UNKNOWNNETTYPE        : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_NOTONTHATNET          : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_INVALIDCFGPARAM       : Msg := GetErrorCode(Category, SubCode) +  'Generic invalid config param ';
          else
          end;
          end
     else if Category = ERRCAT_WARNING then begin
          case SubCode of
               ERRCODE_OBJIMPLICITLYDROPPED  : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_OBJMAYBETRUNCATED     : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_OBJIMPLICITLYMODIFIED : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_VALIDATEDATA          : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_VALFIELDMODIFIED      : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_TABLELEVELCHANGED     : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_COPYLINKEDTABLES      : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_OTHERSERVERLOADED     : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_OBJIMPLICITLYTRUNCATED : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_VCHKMAYNOTBEENFORCED  : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_MULTIPLEUNIQRECS      : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
               ERRCODE_FIELDMUSTBETRIMMED    : Msg := GetErrorCode(Category, SubCode) +  'UNDEFINED ERROR - See ERROR CODE TABLE';
          else
          end;
          end
     else if Category = ERRCAT_OTHER then begin
          case SubCode of
               ERRCODE_FILEEXISTS            : Msg := GetErrorCode(Category, SubCode) +  'File already exsits ';
               ERRCODE_BLOBMODIFIED          : Msg := GetErrorCode(Category, SubCode) +  'Another user modified Blob ';
               ERRCODE_UNKNOWNSQL            : Msg := GetErrorCode(Category, SubCode) +  'Unknown SQL error ';
               ERRCODE_TABLEEXISTS           : Msg := GetErrorCode(Category, SubCode) +  'Table already exsits ';
               ERRCODE_PDX10TABLE            : Msg := GetErrorCode(Category, SubCode) +  'Paradox 1.0 tables not supported ';
               ERRCODE_UPDATEABORT           : Msg := GetErrorCode(Category, SubCode) +  'Update operation aborted ';
          else
          end;
          end
     else if Category = ERRCAT_COMPATIBILITY then begin
          case SubCode of
               ERRCODE_DIFFSORTORDER         : Msg := GetErrorCode(Category, SubCode) +  'Sortorders not compatible ';
               ERRCODE_DIRINUSEBYOLDVER      : Msg := GetErrorCode(Category, SubCode) +  'Directory in use by old version ';
               ERRCODE_PDX35LDDRIVER         : Msg := GetErrorCode(Category, SubCode) +  'Needs Pdox 3.5 compatible language driver ';
          else
          end;
          end
     else if Category = ERRCAT_OPTPARAM then begin
          case SubCode of
               ERRCODE_REQOPTPARAM           : Msg := GetErrorCode(Category, SubCode) +  'Required optional parameter missing ';
               ERRCODE_INVALIDOPTPARAM       : Msg := GetErrorCode(Category, SubCode) +  'Optional param out-of-range or bad ';
          else
          end;
          end
     else if Category = ERRCAT_REPOSITORY then begin
          case SubCode of
               ERRCODE_REPOSITORYCORRUPT     : Msg := GetErrorCode(Category, SubCode) +  'Data Repository is corrupt ';
               ERRCODE_INFOBLOBCORRUPT       : Msg := GetErrorCode(Category, SubCode) +  'Info Blob corrupted ';
               ERRCODE_SCHEMACORRUPT         : Msg := GetErrorCode(Category, SubCode) +  'DR Schema is corrupt ';
               ERRCODE_ATTRTYPEEXISTS        : Msg := GetErrorCode(Category, SubCode) +  'Attribute Type exists ';
               ERRCODE_INVALIDOBJTYPE        : Msg := GetErrorCode(Category, SubCode) +  'Invalid Object Type ';
               ERRCODE_INVALIDRELATIONTYPE   : Msg := GetErrorCode(Category, SubCode) +  'Invalid Relation Type ';
               ERRCODE_VIEWEXISTS            : Msg := GetErrorCode(Category, SubCode) +  'View already exists ';
               ERRCODE_NOSUCHVIEW            : Msg := GetErrorCode(Category, SubCode) +  'No such View exists ';
               ERRCODE_INVALIDRECCONSTRAINT  : Msg := GetErrorCode(Category, SubCode) +  'Invalid Record Constraint ';
               ERRCODE_LDBCONNECTION         : Msg := GetErrorCode(Category, SubCode) +  'Object is in a Logical DB ';
               ERRCODE_REPOSITORYEXISTS      : Msg := GetErrorCode(Category, SubCode) +  'Repository already exists ';
               ERRCODE_NOSUCHREPOSITORY      : Msg := GetErrorCode(Category, SubCode) +  'Repository does not exist ';
               ERRCODE_REPOSITORYDBMISSING   : Msg := GetErrorCode(Category, SubCode) +  'Repository database does not exist ';
               ERRCODE_REPOSITORYOUTOFDATE   : Msg := GetErrorCode(Category, SubCode) +  'Repository info is out of date ';
               ERRCODE_REPOSITORYVERSION     : Msg := GetErrorCode(Category, SubCode) +  'DR Version mismatch ';
               ERRCODE_REPOSITORYNAME        : Msg := GetErrorCode(Category, SubCode) +  'Invalid Repository name ';
               ERRCODE_DEPENDENTOBJECTS      : Msg := GetErrorCode(Category, SubCode) +  'Dependent Objects exist ';
               ERRCODE_RELATIONLIMIT         : Msg := GetErrorCode(Category, SubCode) +  'Too many Relationships for this Object Type ';
               ERRCODE_RELATIONSHIPSEXIST    : Msg := GetErrorCode(Category, SubCode) +  'Relationships to the Object exist ';
               ERRCODE_EXCHANGEFILECORRUPT   : Msg := GetErrorCode(Category, SubCode) +  'Exchange File Corrupt ';
               ERRCODE_EXCHANGEFILEVERSION   : Msg := GetErrorCode(Category, SubCode) +  'Exchange File Version Mismatch ';
               ERRCODE_TYPEMISMATCH          : Msg := GetErrorCode(Category, SubCode) +  'Exchange File and Repository Types don''t match ';
               ERRCODE_OBJECTEXISTS          : Msg := GetErrorCode(Category, SubCode) +  'Object Exists in the Target Repository ';
               ERRCODE_REPOSITORYACCESS      : Msg := GetErrorCode(Category, SubCode) +  'Access to Repository Denied ';
               ERRCODE_REPOSITORYCREATE      : Msg := GetErrorCode(Category, SubCode) +  'Cannot Create Repository ';
               ERRCODE_DATABASEOPENFAILED    : Msg := GetErrorCode(Category, SubCode) +  'Cannot Open a Database ';
          else
          end;
          end
     else
         Msg := GetErrorCode(Category, SubCode) +  '';

     GetErrorMessage := Msg;
end;

function TDM.GetErrorCode(Category, SubCode: Integer): string;
begin
     GetErrorCode := 'ERROR CODE: ' + IntToStr(Category) + '-' + IntToStr(SubCode) + #13;
end;

end.
