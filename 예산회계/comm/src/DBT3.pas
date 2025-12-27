unit DBT3;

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
   DBClient,
   ADODB;

type
   TDM3 = class(TDataModule)
      CDSet1 : TADOQuery;
      CDSet2 : TADOQuery;
      CDCCDept : TADOQuery;
      CDDept : TADOQuery;
      CDTact : TADOQuery;
      CDGcc : TADOQuery;
      CDPrc : TADOQuery;
      CDDeptNM : TADOQuery;
      CDAcctNM : TADOQuery;
      CDVen : TADOQuery;
      CDMaker : TADOQuery;
      CDS178 : TADOQuery;
      CDInsa : TADOQuery;
      CDStck : TADOQuery;
      CDSet_IdDept : TADOQuery;
      CDSet_Eqal : TADOQuery;
      CDSet_Dept : TADOQuery;
      CDSet3 : TADOQuery;
      CDSet4 : TADOQuery;
      CDStock : TADOQuery;
      CDSet2203 : TADOQuery;
      CDSet2203_1 : TADOQuery;
      CDSet6316 : TADOQuery;
      CD630 : TADOQuery;
      CDSet3509 : TADOQuery;
      CDSet4619 : TADOQuery;
      CDSet1107 : TADOQuery;
      CDSet4502 : TADOQuery;
      CDSet_FrcClsNm : TADOQuery;
      CDSet_FrctCls : TADOQuery;
      DS1 : TDataSource;
      DS2 : TDataSource;
      DSCCDept : TDataSource;
      DSDept : TDataSource;
      DSTact : TDataSource;
      DSAcctNM : TDataSource;
      DS178 : TDataSource;
      DSMaker : TDataSource;
      CDS_Unit : TADOQuery;
      procedure CDSet6316CalcFields(DataSet : TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   DM3 : TDM3;

implementation
uses DBT0;

{$R *.DFM}

procedure TDM3.CDSet6316CalcFields(DataSet : TDataSet);
var
   i : Integer;
   fSum : Real;
begin
   with CDSet6316 do
   begin
      fSum := 0;
      for i := 5 to 16 do
         fSum := fSum + Fields[i].AsFloat;
      FieldByName('yMon').AsFloat := fSum;

      fSum := 0;
      for i := 17 to 28 do
         fSum := fSum + Fields[i].AsFloat;
      FieldByName('yCou').AsFloat := fSum;
   end;
end;

end.
