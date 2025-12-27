unit GA0900T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, DBClient,StdCtrls,DBCtrls, Buttons, Mask, ComCtrls,
  ADODB, RzPanel, ExtCtrls;

type
  TGA0900S = class(TForm)
    DS1: TDataSource;
    DSga1code: TDataSource;
    StatusBar1: TStatusBar;
    CDSetga1code: TADOQuery;
    CDSetga1codeCODEGUBN: TStringField;
    CDSetga1codeCODNAME: TStringField;
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODEGUBN: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1ETC: TStringField;
    CDSet1YN: TStringField;
    CDSet1CODNM2: TStringField;
    CDSet1SORT: TBCDField;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    DBGrid2: TDBGrid;
    DBEditCCD: TDBEdit;
    DBEditCODNAME: TDBEdit;
    BitBtn6: TBitBtn;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    RzPanel2: TRzPanel;
    RzPanel1: TRzPanel;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure BitBtn6Click(Sender: TObject);
  private
    { Private declarations }
    procedure MasterTableSelect_Routine;
    procedure DetailDataSelect_Routine(IN_CODE : String);
  public
    { Public declarations }
  end;

var
  GA0900S: TGA0900S;

implementation

uses GBDMT,mUtils;

{$R *.DFM}


procedure TGA0900S.MasterTableSelect_Routine;
begin
     CDSetga1code.Open;
(*
     with CDSetga1code do begin
          Sql.Clear;
          //Sql.Add(' SELECT CODEGUBN,CODNAME,CLASS,JOBID FROM CCCODELT');
          Sql.Add(' SELECT DISTINCT CODEGUBN,CODNAME FROM CCCODELT');
          Sql.Add(' WHERE CODEGUBN in (''003'',''005'',''006'',''007'',''008'',''009'',''010'',');
          Sql.Add(' ''012'',''013'',''014'',''015'',''016'',''017'',''018'',''019'',');
          Sql.Add(' ''021'',''022'',''023'',''024'',''025'',''026'',''027'',''028'',''029'',''030'',');
          Sql.Add(' ''031'',''032'',''033'',''040'',''041'',''042'',''043'',''044'',''045'',''054'',''055'')');
          Sql.Add(' ORDER BY CODNAME ');
          open;
     end;
     with CDSet1 do  begin
          Sql.Clear;
          Sql.Add(' SELECT CCD,  /*Y*/ /*공통코드*/ CODEGUBN,  /*Y*/	/*공통코드구분*//*공통코드명칭*/');
          Sql.Add(' CODNAME,	ETC,	ISNULL(SORT,0) SORT, YN, CODNM2 FROM CCCODEST');
          Sql.Add(' WHERE CODEGUBN BETWEEN ''002'' AND ''097''');
          //Sql.Add(' AND CODEGUBN =:CODEGUBN ');
          Sql.Add(' ORDER BY SORT,CCD, CODNAME ');
          //Parameters.ParamByName('CODEGUBN').Value    :=  IN_CODE;
          open;
          CDSet1.IndexName :=  'CODEGUBN;CCD';
     end;
*)
     CDSet1.Open;
end;

procedure TGA0900S.DetailDataSelect_Routine(IN_CODE : String);
begin
     CDSet1.Filter := 'CODEGUBN = ' +  IN_CODE;
     CDSet1.Filtered := True;
end;


procedure TGA0900S.FormShow(Sender: TObject);
begin

  Screen.Cursor := crHourGlass; //모래시계시작
  Try
     MasterTableSelect_Routine;
     DBGrid1CellClick(DBGrid1.Columns.Items[0]);
  finally
     Screen.Cursor := crDefault;  //모래시계끝
  end;
end;

procedure TGA0900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0900S := nil;
   Action := caFree;
end;

procedure TGA0900S.DBGrid1CellClick(Column: TColumn);
begin
     if Trim(DBGrid1.SelectedField.AsString) <> '' then
          DetailDataSelect_Routine(CDSetga1code.Fields[0].AsString);
end;

procedure TGA0900S.BitBtn6Click(Sender: TObject);
begin
   GA0900S.Close;
end;

end.
