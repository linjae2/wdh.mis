unit DBT7;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     Db,
     ADODB;

type
     TDM7 = class (TDataModule)
          CDS_Vend: TADOQuery;
          CDSet_Vendor: TADOQuery;
          CDS_Cds: TADOQuery;
          CDDept: TADOQuery;
          CDAcctNM: TADOQuery;
          DS_Vend: TDataSource;
          DS_Vendor: TDataSource;
          DSDept: TDataSource;
          DSAcctNM: TDataSource;
          procedure DM7Create (Sender: TObject);
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     DM7: TDM7;

     //  s_UserId, s_PassWord : String;
implementation

uses DBT0;
{$R *.DFM}

procedure TDM7.DM7Create (Sender: TObject);
begin
     //  s_UserId := ParamStr(1);
end;

end.
