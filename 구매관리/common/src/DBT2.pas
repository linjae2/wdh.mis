unit DBT2;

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

     TDM2 = class (TDataModule)
          CDSet0: TADOQuery;
          CDSet01: TADOQuery;
          CDSet02: TADOQuery;
          CDSet03: TADOQuery;
          CDSet1: TADOQuery;
          CDSet2: TADOQuery;
          CDSet3: TADOQuery;
          CDS_Maker: TADOQuery;
          CDS_Vend: TADOQuery;
          CDS_Dept: TADOQuery;
          CDS_MgtDept: TADOQuery;
          CDS_MgtMaker: TADOQuery;
          CDS_MgtVend: TADOQuery;
          DS0: TDataSource;
          DS01: TDataSource;
          DS02: TDataSource;
          DS03: TDataSource;
          DS1: TDataSource;
          DS2: TDataSource;
          DS3: TDataSource;
          DS_MgtVend: TDataSource;
          DS_MgtMaker: TDataSource;
          DS_MgtDept: TDataSource;
          DS_Dept: TDataSource;
          DS_Vend: TDataSource;
          DS_Maker: TDataSource;
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     DM2: TDM2;

     // s_UserId, s_PassWord : String;
implementation
uses DBT0;

{$R *.DFM}

end.
