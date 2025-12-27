unit DBT0;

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
     ADODB,
     DBAccess,
     Ora,
     DBTables;

type
     TDM0 = class (TDataModule)
          ADOConnection1: TADOConnection;
          CDS151: TADOQuery;
          CDS152: TADOQuery;
          CDS153: TADOQuery;
          CDS154: TADOQuery;
          CDS155: TADOQuery;
          CDS159: TADOQuery;
          CDS160: TADOQuery;
          CDS156: TADOQuery;
          CDS157: TADOQuery;
          CDS158: TADOQuery;
          CDS161: TADOQuery;
          CDS162: TADOQuery;
          CDS163: TADOQuery;
          CDS164: TADOQuery;
          CDS165: TADOQuery;
          CDS169: TADOQuery;
          CDS170: TADOQuery;
          CDS166: TADOQuery;
          CDS167: TADOQuery;
          CDS168: TADOQuery;
          CDS171: TADOQuery;
          CDS172: TADOQuery;
          CDS173: TADOQuery;
          CDS174: TADOQuery;
          CDS175: TADOQuery;
          CDS179: TADOQuery;
          CDS180: TADOQuery;
          CDS176: TADOQuery;
          CDS177: TADOQuery;
          CDS178: TADOQuery;
          CDS181: TADOQuery;
          CDS182: TADOQuery;
          CDS_EXEC: TADOQuery;
          DS151: TDataSource;
          DS152: TDataSource;
          DS153: TDataSource;
          DS154: TDataSource;
          DS155: TDataSource;
          DS156: TDataSource;
          DS157: TDataSource;
          DS158: TDataSource;
          DS159: TDataSource;
          DS160: TDataSource;
          DS170: TDataSource;
          DS169: TDataSource;
          DS168: TDataSource;
          DS167: TDataSource;
          DS166: TDataSource;
          DS165: TDataSource;
          DS164: TDataSource;
          DS163: TDataSource;
          DS162: TDataSource;
          DS161: TDataSource;
          DS171: TDataSource;
          DS172: TDataSource;
          DS173: TDataSource;
          DS174: TDataSource;
          DS175: TDataSource;
          DS176: TDataSource;
          DS177: TDataSource;
          DS178: TDataSource;
          DS179: TDataSource;
          DS180: TDataSource;
          DS182: TDataSource;
          DS181: TDataSource;
          CDGee: TADOQuery;
          CDMaker: TADOQuery;
          CDInfo: TADOQuery;
          CDSetEm: TADOQuery;
          DS117: TDataSource;
          CDS117: TADOQuery;
          OraSession1: TOraSession;
          CDSCode: TADOQuery;
    OraSession2: TOraSession;
          procedure DM0Create (Sender: TObject);
          procedure DataModuleDestroy (Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     DM0: TDM0;

implementation
uses GeCommon, GeFunc;
{$R *.DFM}

procedure TDM0.DM0Create (Sender: TObject);
begin
  with ADOConnection1 do begin
    try
      ADOConnection1.Connected := False;
      ADOConnection1.ConnectionString := '';
               ADOConnection1.DefaultDatabase  := 'jmis';
               ADOConnection1.ConnectionString := OleProvider_Returnn_Value;
               ADOConnection1.LoginPrompt := False;
               ADOConnection1.Connected := True;

          except
               on err: exception do
               begin
                    showmessage ('SQL Server 에 접속 할 수 없습니다.관리자에게 문의 바랍니다.!!');
                    Application.Terminate;
                    exit;
               end;
          end;
     end;
     if (gsSERVERNAME <> 'jmis') then begin
      OraSession1.Username := 'tester';
      OraSession1.Password := 'tester';
     end;
     st_ApprovalA := TStringList.Create;
     st_ApprovalB := TStringList.Create;
end;

procedure TDM0.DataModuleDestroy (Sender: TObject);
begin
     if st_ApprovalA <> nil then
          st_ApprovalA.Destroy;
     if st_ApprovalB <> nil then
          st_ApprovalB.Destroy;
end;
end.

