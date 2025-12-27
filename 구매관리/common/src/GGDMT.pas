unit GGDMT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Db,   ADODB ;

type
  TGGDMS = class(TDataModule)
    DS_B: TDataSource;
    DS_CHK: TDataSource;
    DS_CHKDTE: TDataSource;
    DS_PRE: TDataSource;
    DS_DEPT: TDataSource;
    DS_PS: TDataSource;
    DS_1040_02: TDataSource;
    DS_RCHK: TDataSource;
    DS_1040_04: TDataSource;
    DS_USER: TDataSource;
    DS_USE: TDataSource;
    DS1: TDataSource;
    ADOConnection1: TADOConnection;
    CDSet_B: TADOQuery;
    CDSET_CHK: TADOQuery;
    CDSET_DEPT: TADOQuery;
    CDSET_PS: TADOQuery;
    CDSET_1040_04: TADOQuery;
    CDSET_1040_02: TADOQuery;
    CDSET_CHKDTE: TADOQuery;
    CDSET_PRE: TADOQuery;
    CDSET_RCHK: TADOQuery;
    CDSET_USER: TADOQuery;
    CDSET_USE: TADOQuery;
    CDSET1: TADOQuery;
    CDSet_Cloned1: TADOQuery;
    CDSet_Cloned: TADOQuery;
    CDSET_PRE1: TADOQuery;
    CDSET_DEPT_1: TADOQuery;
    procedure CDSET_PRE1BeforeInsert(DataSet: TDataSet);
    procedure CDSET_PRE1NewRecord(DataSet: TDataSet);
    procedure GGDMSCreate(Sender: TObject);



  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GGDMS: TGGDMS;
  s_UserId, s_PassWord, s_DeptCd : String;

implementation
uses GEWait; //GG1030T, odet3020, GG1040T, GG1050T, GG1040T3;
{$R *.DFM}

procedure TGGDMS.CDSET_PRE1BeforeInsert(DataSet: TDataSet);
begin
//  if Length(Trim(GG1040S0.st_mgtno.Text)) = 0 then
//  begin
//    ShowMessage('장비번호가 입력되지 않았습니다');
//    GGDMS.CDSET_PRE1.Cancel;
//  end;
end;


procedure TGGDMS.CDSET_PRE1NewRecord(DataSet: TDataSet);
begin
     //CDSet_PRE1.Edit;
//     CDSet_PRE1.FieldByName('EQUIP_MGTNO').value := GG1040S0.st_mgtno.Text; //장비관리번호
        //CDSet_PRE1.FieldByName('PM_CD').value     := GG1050S0.ed_code.Text; //장비관리번호
end;

procedure TGGDMS.GGDMSCreate(Sender: TObject);
begin
     with ADOConnection1 do
     begin
       try
         ADOConnection1.Connected := False;
         ADOConnection1.ConnectionString := 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis;Password=mis123;User ID=mis;Data Source=mis;Persist Security Info=True';
         ADOConnection1.LoginPrompt := False;
         ADOConnection1.Connected := True;
       except
       on err:exception do
       begin
         showmessage('SQL Server 에 접속 할 수 없습니다.관리자에게 문의 바랍니다.!!');
         exit;
       end;
      end;
    end;

 with CDSet_USE do
 begin
    if not(Active) then OPEN;
  end;
end;
end.
