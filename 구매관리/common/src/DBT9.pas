//--------------------------------------------------------------------------------//
//  Form Id     : GEDBT9
//  Description :  구매재고 공통 모듈
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 6, 17
//  AUTHOR      : 박 선 미
//--------------------------------------------------------------------------------//

unit DBT9;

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
     TDM9 = class (TDataModule)
          CDSet_OnlyMgtDept: TADOQuery;
          CDSet_Eqal: TADOQuery;
          CDSet_Dept: TADOQuery;
          CDSET_ACC: TADOQuery;
          DS_OnlyMgtDept: TDataSource;
          DS_Eqal: TDataSource;
          DS_Dept: TDataSource;
          DS_ACC: TDataSource;
          ADOQuery1: TADOQuery;
     private
          { Private declarations }
     public
          { Public declarations }
     end;

var
     DM9: TDM9;

implementation

uses DBT0;
{$R *.DFM}

end.
