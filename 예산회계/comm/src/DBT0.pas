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
   myDialogs,
   Db,
   ADODB{,
   DBAccess,
   Ora};

type
   TDM0 = class(TDataModule)
      ADOConnection1 : TADOConnection;
      CDS151 : TADOQuery;
      CDS152 : TADOQuery;
      CDS153 : TADOQuery;
      CDS154 : TADOQuery;
      CDS155 : TADOQuery;
      CDS159 : TADOQuery;
      CDS160 : TADOQuery;
      CDS156 : TADOQuery;
      CDS157 : TADOQuery;
      CDS158 : TADOQuery;
      CDS161 : TADOQuery;
      CDS162 : TADOQuery;
      CDS163 : TADOQuery;
      CDS164 : TADOQuery;
      CDS165 : TADOQuery;
      CDS169 : TADOQuery;
      CDS170 : TADOQuery;
      CDS166 : TADOQuery;
      CDS167 : TADOQuery;
      CDS168 : TADOQuery;
      CDS171 : TADOQuery;
      CDS172 : TADOQuery;
      CDS173 : TADOQuery;
      CDS174 : TADOQuery;
      CDS175 : TADOQuery;
      CDS179 : TADOQuery;
      CDS180 : TADOQuery;
      CDS176 : TADOQuery;
      CDS177 : TADOQuery;
      CDS178 : TADOQuery;
      CDS181 : TADOQuery;
      CDS182 : TADOQuery;
      CDS_EXEC : TADOQuery;
      DS151 : TDataSource;
      DS152 : TDataSource;
      DS153 : TDataSource;
      DS154 : TDataSource;
      DS155 : TDataSource;
      DS156 : TDataSource;
      DS157 : TDataSource;
      DS158 : TDataSource;
      DS159 : TDataSource;
      DS160 : TDataSource;
      DS170 : TDataSource;
      DS169 : TDataSource;
      DS168 : TDataSource;
      DS167 : TDataSource;
      DS166 : TDataSource;
      DS165 : TDataSource;
      DS164 : TDataSource;
      DS163 : TDataSource;
      DS162 : TDataSource;
      DS161 : TDataSource;
      DS171 : TDataSource;
      DS172 : TDataSource;
      DS173 : TDataSource;
      DS174 : TDataSource;
      DS175 : TDataSource;
      DS176 : TDataSource;
      DS177 : TDataSource;
      DS178 : TDataSource;
      DS179 : TDataSource;
      DS180 : TDataSource;
      DS182 : TDataSource;
      DS181 : TDataSource;
      CDGee : TADOQuery;
      CDMaker : TADOQuery;
      CDInfo : TADOQuery;
      CDSetEm : TADOQuery;
      DS117 : TDataSource;
      CDS117 : TADOQuery;
      { OraSession1 : TOraSession; }
      procedure DM0Create(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   DM0 : TDM0;

implementation
uses
   GeCommon,
   GCCommon;
{$R *.DFM}

procedure TDM0.DM0Create(Sender : TObject);
begin
     with ADOConnection1 do begin
          try
             ADOConnection1.Connected := False;
             ADOConnection1.ConnectionString := '';
             ADOConnection1.DefaultDatabase := DataBaseString_Returnn_Value;
             ADOConnection1.ConnectionString := OleProvider_Returnn_Value;
             ADOConnection1.LoginPrompt := False;
             ADOConnection1.Connected := True;
          except on err : exception do begin
                    MessageDlgTimer('SQL Server 에 접속 할 수 없습니다.관리자에게 문의 바랍니다.!!');
                    Exit;
                 end;
          end;
     end;


     {
     with OraSession1 do begin
          OraSession1.Connected := False;
          OraSession1.AutoCommit := False;
          OraSession1.ConnectPrompt := False;

          OraSession1.ConnectString := 'mdvan/medilinx00@172.16.90.1:1521:ORCL';
          try
             OraSession1.Connected := True;
          except
                MessageDlgTimer('MDVAN Server 에 접속 할 수 없습니다.관리자에게 문의 바랍니다.!!');
                Exit;
          end;
     end;
     }
end;

end.
