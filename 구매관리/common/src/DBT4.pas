unit DBT4;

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
     ADODB;

type
     TDM4 = class (TDataModule)
          CDSet_IdDept: TADOQuery;
          CDSet_VndrCdNm: TADOQuery;
          CDSet_MakerNmQry: TADOQuery;
          CDSet_MgtQry: TADOQuery;
          CDSet_onlyMgtDept: TADOQuery;
          CDPrc: TADOQuery;
          CDSet_VendorNm: TADOQuery;
          CDSet_Eqal: TADOQuery;
          CDSet_CdQry: TADOQuery;
          CDSet_CdNmQry: TADOQuery;
          CDTact: TADOQuery;
          CDAcctNM: TADOQuery;
          CDSet_MGT_Dept: TADOQuery;
          CDSet_ACCT_CD: TADOQuery;
          CDSet_Vendor: TADOQuery;
          CDSet_Maker: TADOQuery;
          CDSet_Dept: TADOQuery;
          CDSet_Maker_Nm: TADOQuery;
          CDSet_IDNM: TADOQuery;
          DS_MGT_Dept: TDataSource;
          DS_ACCT_CD: TDataSource;
          DS_Vendor: TDataSource;
          DS_Maker: TDataSource;
          DS_Dept: TDataSource;
          DS_Maker_Nm: TDataSource;
          DS_IDNM: TDataSource;
          DSAcctNM: TDataSource;
          DSTact: TDataSource;
          DS_CdNmQry: TDataSource;
          DS_CdQry: TDataSource;
          DS_Eqal: TDataSource;
          DS_VendorNm: TDataSource;
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     DM4: TDM4;

implementation

uses DBT0;
{$R *.DFM}

end.
